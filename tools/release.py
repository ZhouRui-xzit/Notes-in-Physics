"""从本地校样构建全套与单册 ZIP。始终从 ZIP 取出源码隔离复编。"""
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path, PurePosixPath
import json
import posixpath
import re
import subprocess
import tempfile
from urllib.parse import unquote, urlsplit
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

from check import ROOT, BOOKS, COMMANDS, WORK, audit, bookmarks, targets, typeset, pypdf

OUTPUT = ROOT / "output"
ATLAS = OUTPUT / "pdf" / "系列设计与导读.pdf"
PLATE = OUTPUT / "行间公式与分段.png"
COLLECTION = "理论物理笔记集.zip"
REPORT = "校验记录.md"
STAMP = (2026, 12, 19, 0, 0, 0)


def read(path):
    return json.loads(path.read_text(encoding="utf8"))


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def safe_member(name):
    path = PurePosixPath(name)
    assert not path.is_absolute() and ".." not in path.parts and path.as_posix() == name, name
    assert not any(c in name for c in ("\\", ":", "\0", "\r", "\n")), name
    assert not {".git", ".aws", ".codex", "tmp", "__pycache__"} & set(path.parts), name


def checked_zip(archive, files, manifest=False):
    """按固定顺序和时间写入，核对成员、CRC 和每个文件的实际内容。"""
    assert len({n.casefold() for n in files})==len(files)
    expected={}
    with ZipFile(archive,"w",compression=ZIP_DEFLATED,compresslevel=7) as out:
        def put(name, data):
            safe_member(name)
            info=ZipInfo(name, date_time=STAMP)
            info.create_system=3
            info.external_attr=0o100644 << 16
            out.writestr(info, data, compress_type=ZIP_DEFLATED, compresslevel=7)
            expected[name]=sha256(data).hexdigest()
        for key,source in sorted(files.items()):
            assert not source.is_symlink() and source.is_file() and source.resolve().is_relative_to(ROOT)
            assert source.stat().st_size>0,source
            put(key,source.read_bytes())
        if manifest:
            listing="".join(f"{h}  {name}\n" for name,h in expected.items())
            put("SHA256SUMS.txt", listing.encode("utf8"))
    with ZipFile(archive) as z:
        assert z.namelist()==list(expected) and z.testzip() is None, archive
        for name,h in expected.items():
            assert sha256(z.read(name)).hexdigest()==h,(archive,name)
    return len(expected)


def volume_files(name):
    base=ROOT/"books"/name
    files={}
    for p in base.rglob("*"):
        rel=p.relative_to(base)
        assert not p.is_symlink(),p
        if not p.is_file() or any(k.startswith(".") for k in rel.parts):
            continue
        key=rel.as_posix()
        # 只收本册入口、书稿、图形、模板和指定的两个 PDF。
        if key in ("main.typ","book.typ","outline.typ","README.md","ORIGIN.md",
                   "references.bib","main.pdf","examples/specimen.pdf") or (
                rel.parts[0] in {"chapters","examples","figures","template","assets"}
                and p.suffix.lower() in {".typ",".bib",".svg",".csv",".png",".jpg",".jpeg",".json",".yaml"}):
            files[key]=p
    required={"main.typ","book.typ","outline.typ","README.md","references.bib","main.pdf",
              "template/lib.typ","template/paragraphs.typ","figures/plot.typ","figures/geometry.typ",
              "chapters/00-introduction.typ","examples/paragraphs.typ","examples/specimen.pdf",
              "examples/specimen.typ","examples/local.typ"}
    assert required<=files.keys(),(name,required-files.keys())
    return files


def local_links(files):
    """按 ZIP 内的相对路径解析 Markdown。书内链接也在单册根单独检查。"""
    checks=0
    pages={}
    for key,p in files.items():
        if not key.endswith(".md"):
            continue
        body=p.read_text(encoding="utf8")
        body=re.sub(r"\x60{3}.*?\x60{3}|\x60[^\x60\n]*\x60","",body,flags=re.S)
        for ref in re.findall(r"\[[^\]\n]*\]\(([^)\n]+)\)",body):
            link=urlsplit(ref)
            if link.scheme in ("https","http"):
                continue
            assert not link.scheme and not link.netloc,(key,ref)
            dest=posixpath.normpath(posixpath.join(posixpath.dirname(key),unquote(link.path)))
            assert dest in files,(key,ref,dest)
            if link.fragment.startswith("page="):
                if dest not in pages:
                    pages[dest]=len(pypdf.PdfReader(files[dest]).pages)
                assert 1<=int(link.fragment[5:])<=pages[dest],(dest,ref)
            checks+=1
    return checks


def standalone(name,stage,stats):
    paths=volume_files(name)
    local_links(paths)
    archive=stage/"branches"/(name+".zip")
    count=checked_zip(archive,paths)
    with tempfile.TemporaryDirectory(dir=WORK,prefix="unzip-") as folder:
        dest=Path(folder)
        with ZipFile(archive) as z:
            # 只解压刚核对过的已知源码条目，使 Typst 必须重新生成两份校样。
            for key in paths:
                if not key.endswith(".pdf"):
                    z.extract(key,dest)
        for i,command in enumerate(COMMANDS):
            pdf=typeset(dest,command)
            key=pdf.relative_to(dest).as_posix()
            assert digest(pdf)==digest(paths[key]),(name,key,"复编结果不同，请用本机环境重排全套")
            report=audit(pdf,sample=bool(i))
            prev=stats["sample" if i else "book"]
            assert all(prev[k]==v for k,v in report.items()),(name,key,"校验数据过期")
    print(name,count,"files, both PDF builds identical",flush=True)
    return paths,archive


def validate_edition(edition):
    assert edition["compiler"]==subprocess.check_output(["typst","--version"],encoding="utf8").strip()
    books=edition["library"]
    assert [b["id"] for b in books]==list(BOOKS)
    text=(ROOT/"index.html").read_text(encoding="utf8")
    embedded=re.search(r'<script id="data" type="application/json">(.+?)</script>',text,re.S)
    assert embedded and json.loads(embedded[1])==read(WORK/"catalog.json"),"书架尚未刷新"
    assert "<!--DEMO-->" not in text and text.count('class="cover"')>=10
    pdf=pypdf.PdfReader(ATLAS)
    named,links=targets(pdf)
    assert len(pdf.pages)==24 and [n for t,n in bookmarks(pdf)]==list(range(1,25))
    for tag,n in (("paragraphs",20),("a4",21),("audit",23),("sources",24)):
        assert named[tag]==n,(tag,named)
    assert all(n>0 for a in books for n in a["starts"])
    for b in books:
        assert b["fallback"]==[b["pages"],b["samplePages"]]
    return sum(len(group) for group in links)


def report_text(edition,atlas_links,stats,archives):
    books=edition["library"]
    def total(key):
        return sum(b[key] for b in books)
    def both(key):
        return sum(sum(b[key]) for b in books)
    lines=[
        "# 本版校验记录","",
        f"模板 {books[0]['version']}，使用 {edition['compiler']}。对应 [导读第 23 页](pdf/系列设计与导读.pdf#page=23)。",
        "",
        f"正式稿 {total('pages')} 页，样张 {total('samplePages')} 页。核对了 {both('marks')} 个书签、"
        f"{both('links')} 个 PDF 内部跳转和 {total('solutions')} 组题目与简答。"
        f"另查全套导读的 24 个书签与 {atlas_links} 个链接。下表用斜线分开正式稿与样张。",
        "",
        "| 册 | 页数 | 首字实测 | 书签 | 内部跳转 | 带编号式 / 行间式 | ZIP 复编 |",
        "| --- | --- | --- | --- | --- | --- | --- |",
    ]
    for b in books:
        k=b["id"]
        a=stats[k]
        assert a["chapter_demo"] and a["fallback"]==b["fallback"]
        assert a["book"]["inputs"]>0 and a["sample"]["inputs"]>0
        paired=[" / ".join(str(x) for x in b[q]) for q in ("starts","marks","links")]
        lines.append(f"| [{k}](branches/{k}.zip) | {b['pages']} / {b['samplePages']} | "
                     +" | ".join(paired)+f" | {b['numbered']} / {b['equations']} | 两份一致 |")
    lines += [
        "", "## 检查方法", "",
        f"- 在正文、定理和样张中测了 {both('starts')} 处首字。普通自然段首行空两字，"
        f"公式续文顶格。另用 {edition['boundaries']} 项检查核对跨页、连续公式、外层标签和局部样式。"
        "每册续写示例另测五个起笔位置。",
        f"- 对照 Typst 的公式结构核对 {total('fractions')} 个分式。检查 {total('numbered')} 个编号与所在行的字形间隙。"
        "数值核验覆盖十册的定量图，包含概率归一化、函数极限、振动弦截断误差等。",
        "- 每册分别在新目录中编译正式稿和样张，再换用 Noto Sans SC 检查两份输出。"
        "默认和替代环境均无编译警告。依赖检查只允许各册内部文件及缓存的公开包。",
        "- 每个 ZIP 只解压源码和文献等输入文件到空目录，再运行单册 README 的两条编译命令。"
        "本次所有复编结果均与 ZIP 中的 PDF 逐字节相同。更换机器、字体或编译器后不保证字节相同。",
        "- 已核对本地链接和 PDF 页码范围。外部链接未逐一检查实时可用性。"
        "本轮纸面观感来自彩色与灰度数字校样，尚未进行实体印刷和装订测试。",
        "", "## 单册 ZIP 的 SHA-256", "", "```text",
        *(f"{digest(path)}  {path.name}" for path in archives),
        "```", "",
    ]
    return "\n".join(lines)


def main():
    if not __debug__:
        raise RuntimeError("请使用默认 Python 选项，以保留全部校验")
    edition=read(ROOT/"studio/edition.json")
    stats=read(WORK/"audit.json")
    atlas_links=validate_edition(edition)
    with tempfile.TemporaryDirectory(prefix="release-",dir=WORK) as folder:
        stage=Path(folder)
        (stage/"branches").mkdir()
        with ThreadPoolExecutor(max_workers=3) as pool:
            fs={name:pool.submit(standalone,name,stage,stats[name]) for name in BOOKS}
            ready={name:job.result() for name,job in fs.items()}
        archives=[zip_path for _,zip_path in ready.values()]
        report=stage/REPORT
        report.write_text(report_text(edition,atlas_links,stats,archives),encoding="utf8",newline="\n")
        files={key:ROOT/key for key in ("README.md","index.html",".gitignore")}
        for pattern in ("studio/*.typ","studio/edition.json","studio/shelf.html","studio/proofs/*.pdf",
                        "tools/*.py","tools/*.cjs","tools/fractions.json","tools/requirements.txt"):
            selection=list(ROOT.glob(pattern))
            assert selection,pattern
            for p in selection:
                files[p.relative_to(ROOT).as_posix()]=p
        for name,(paths,archive) in ready.items():
            files.update({f"books/{name}/{k}":src for k,src in paths.items()})
            files["output/branches/"+archive.name]=archive
        files[ATLAS.relative_to(ROOT).as_posix()]=ATLAS
        files[PLATE.relative_to(ROOT).as_posix()]=PLATE
        files[f"output/{REPORT}"]=report
        links=local_links(files)
        collection=stage/COLLECTION
        members=checked_zip(collection,files,manifest=True)
        sums=stage/"SHA256SUMS.txt"
        sums.write_text("".join(f"{digest(path)}  {key}\n" for key,path in (
            (COLLECTION,collection),(f"pdf/{ATLAS.name}",ATLAS),(PLATE.name,PLATE),(REPORT,report),
            *((f"branches/{a.name}",a) for a in archives))), encoding="utf8",newline="\n")
        (OUTPUT/"branches").mkdir(exist_ok=True,parents=True)
        for path in [*archives,report,collection,sums]:
            path.replace(OUTPUT/path.relative_to(stage))
        print("Verified",members,"members,",links,"local Markdown links")
        print(COLLECTION,(OUTPUT/COLLECTION).stat().st_size,"bytes")


if __name__=="__main__":
    main()
