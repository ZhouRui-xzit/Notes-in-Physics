"""Build and audit independent source trees. Run from the series root with Python 3.11+."""
from pathlib import Path
import argparse, json, re, shutil, subprocess, tempfile, concurrent.futures, sys
import pypdf

ROOT = Path(__file__).resolve().parent.parent
BOOKS = ("MMP-I","MMP-II","MMP-III","CM","GR","QM","SM","QFT","CFT-SUSY","String-AdS-CFT")
COMMANDS = (("main.typ",), ("examples/specimen.typ","--root","."))
WORK = ROOT/"tmp"
WORK.mkdir(exist_ok=True)

def typeset(base, args, more=()):
    p = subprocess.run(["typst","compile",*args,*more],cwd=base,text=True,
                       encoding="utf-8",stdout=subprocess.PIPE,stderr=subprocess.PIPE)
    if p.returncode or p.stderr.strip():
        raise ValueError(" ".join(args)+"\n"+p.stderr[:1750])
    return base/Path(args[0]).with_suffix(".pdf")

def targets(reader):
    refs = {p.indirect_reference.idnum:i+1 for i,p in enumerate(reader.pages)}
    named = {k:reader.get_destination_page_number(v)+1 for k,v in reader.named_destinations.items()}
    all_links = []
    for num,p in enumerate(reader.pages,1):
        links = []
        for a in p.get("/Annots",[]):
            o=a.get_object()
            if o.get("/Subtype") != "/Link": continue
            action=o.get("/A",{})
            dest=o.get("/Dest",action.get("/D"))
            if dest is None:
                url=str(action.get("/URI",""))
                assert url.startswith(("https://","http://")), (num,url)
                links.append((url,0,o.get("/Contents","")))
                continue
            item=dest.get_object()
            if isinstance(item,str):
                n=named[item]
            else:
                n=refs[item[0].idnum]
            assert 1<=n<=len(refs),(num,dest,n)
            links.append((str(item) if isinstance(item,str) else "",n,str(o.get("/Contents",""))))
        all_links.append(links)
    return named,all_links

def bookmarks(reader):
    marks=[]
    def walk(x):
        for b in x:
            if isinstance(b,list): walk(b)
            else:
                p=reader.get_destination_page_number(b)+1
                assert 1<=p<=len(reader.pages),b.title
                marks.append((b.title,p))
    walk(reader.outline)
    return marks

def squeeze(t):
    return re.sub(r"\s+","",t)

def audit(pdf, sample=False, smoke=False):
    rd=pypdf.PdfReader(pdf)
    named,links=targets(rd)
    marks=bookmarks(rd)
    texts=[squeeze(p.extract_text()) for p in rd.pages]
    for k,p in enumerate(rd.pages):
        assert abs(float(p.mediabox.width)-595.276)<.2 and abs(float(p.mediabox.height)-841.89)<.2
        assert len(texts[k])>=18,(k+1,"short page",texts[k])
        assert "\ufffd" not in texts[k] and "\x00" not in texts[k],(k+1,"missing glyph")
    if sample:
        assert any(t.startswith("A.1") for t,p in marks),marks
        assert all(t in texts[4] for t in ("30°","60°","图2.3","表2.1")),texts[4][-400:]
        assert "定理1.3" in texts[2] and "公设1.6" in texts[2],texts[2][:300]
        assert "式(1.1)" in texts[4],texts[4]
        assert len(texts)==8 and named["sec:paragraphs"]==6,marks
        assert "行间公式与中文段落" in texts[5] and "路程却是正数" in texts[5]
        assert "命题1.7" in texts[6] and "习题2.1" in texts[6],texts[6][-250:]
        assert any(to==2 for _,to,_ in links[4]),links[4]
    else:
        toc=named["contents"]
        assert named["foreword"]==2 and named["guide"]==2 and toc==3,named
        assert named["intro"]>named["plan"] and named["sources"]<=named["index"]
        dest=[key for rows in links[toc-1:named["plan"]-1] for key,n,tx in rows if n]
        for key in ["intro","guide","foreword","answers","sources","index"]:
            assert key in dest,(key,dest)
        for key,n in named.items():
            if key.startswith(("plan:","sec:")):
                assert key in dest,(key,dest)
        assert all(any(k=="contents" for k,n,t in links[p]) for p in range(1,len(texts)))
        if not smoke:
            assert all(texts[named["intro"]-1+i].find("0."+str(i+1))>=0 for i in range(3)),marks
            assert len(texts)==named["intro"]+3,(len(texts),marks)
            assert named["answers"]==len(texts)
            assert "习题0.1" in texts[-2],texts[-2][-140:]
            count=texts[-2].count("核对简答")
            assert 2<=count<=4 and count==len(re.findall(r"习题0\.\d+",texts[-1])),(count,texts[-1][:250])
            assert sum(n==named["answers"] and t.startswith("页 ") for k,n,t in links[-2])==count,links[-2]
            assert sum(n==len(texts)-1 and t.startswith("习题") for k,n,t in links[-1])==count,links[-1]
            assert sum(1 for rows in links for k,n,t in rows if t.startswith("[") and n==named["sources"])>=2
    return dict(pages=len(rd.pages),bookmarks=len(marks),
      internal=sum(1 for row in links for _,n,_ in row if n),
      urls=sum(1 for row in links for _,n,_ in row if not n),
      intro=named.get("intro"),toc=named.get("contents"))

def depcheck(base, args):
    report=base/"deps.json"
    typeset(base,args,("--deps",str(report)))
    file_list=json.loads(report.read_text(encoding="utf-8"))["inputs"]
    packages=set()
    count=0
    for raw in file_list:
        path=Path(raw.removeprefix("\\\\?\\"))
        normal=path.as_posix()
        # Check all imports and includes, allowing only this volume and cached public packages.
        m=re.search(r"/preview/([^/]+/[^/]+)/",normal)
        if m:
            packages.add(m[1])
        else:
            assert (base/path).resolve().is_relative_to(base.resolve()), normal
            count+=1
    assert {"physica/0.9.8","cetz/0.5.2","lilaq/0.6.0"}<=packages,packages
    return count,sorted(packages)

def smoke_test(base, name, report):
    text=(base/"README.md").read_text(encoding="utf-8")
    examples=re.findall(r"^\x60{3}typst\n(.*?)\n\x60{3}", text,re.S|re.M)
    assert len(examples)==3, "README examples"
    (base/"chapters/demo.typ").write_text(examples[0]+"\n\n"+examples[2]+"\n",encoding="utf-8")
    template=(base/"main.typ").read_text(encoding="utf-8")
    demo=template.replace("#publish((:))",examples[1])
    assert demo!=template
    (base/"demo.typ").write_text(demo,encoding="utf-8")
    p=typeset(base,("demo.typ",))
    audit(p,smoke=True)
    reader=pypdf.PdfReader(p)
    named,links=targets(reader)
    first=next(k for k in named if k.startswith("ch:"))
    assert named["part:1"]<named[first]
    chapter=named[first]
    page=squeeze(reader.pages[chapter-1].extract_text())
    assert "1.1" in page and "式(1.1)" in page and "定理1.1" in page, page[:350]
    assert "若改为匀加速运动" in "".join(squeeze(p.extract_text()) for p in reader.pages[chapter-1:])
    import pdfplumber
    from indent import lines, verify
    with pdfplumber.open(p) as preview:
        tests=(("设为实数",24),("图形的调用",24),("小球沿直线",24),("把时间加倍",0),("若改为匀加速",24))
        verify((r for page in preview.pages[chapter-1:] for r in lines(page)),tests,(name,"README"))
    assert any(key==first and dst==chapter for group in links for key,dst,_ in group)
    if name=="MMP-III":
        extra=template.replace("#publish((:))",'#publish((app-measure: [#section(2)\\n 单独试写附录。],))')
        (base/"extra.typ").write_text(extra,encoding="utf-8")
        r=pypdf.PdfReader(typeset(base,("extra.typ",)))
        assert any(s.startswith("A.2") for s,_ in bookmarks(r)),bookmarks(r)
    report["chapter_demo"]=True

def one(name,opts):
    origin=ROOT/"books"/name
    result={}
    assert not any(p.is_symlink() for p in origin.rglob("*"))
    with tempfile.TemporaryDirectory(prefix="isolated-",dir=WORK) as scratch:
        base=Path(scratch)/name
        shutil.copytree(origin,base,ignore=shutil.ignore_patterns("*.pdf",".git"))
        for ix,args in enumerate(COMMANDS):
            key="sample" if ix else "book"
            pdf=typeset(base,args)
            result[key]=audit(pdf,sample=bool(ix))
            if opts.deps:
                result[key]["inputs"],result["packages"]=depcheck(base,args)
            if opts.write:
                shutil.copyfile(pdf,origin/pdf.relative_to(base))
        if opts.demo: smoke_test(base,name,result)
        if opts.fallback:
            result["fallback"] = []
            for ix,args in enumerate(COMMANDS):
                pdf = typeset(base,args,("--input","serif=Noto Sans SC"))
                audit(pdf, sample=bool(ix))
                rd = pypdf.PdfReader(pdf)
                named,links = targets(rd)
                assert len(bookmarks(rd))==result["sample" if ix else "book"]["bookmarks"]
                assert all("\ufffd" not in page.extract_text() for page in rd.pages)
                assert (ix and any(t.startswith("A.1") for t,p in bookmarks(rd))) or "intro" in named
                result["fallback"].append(len(rd.pages))
    return result

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("volumes",nargs="*",default=list(BOOKS))
    parser.add_argument("--write",action="store_true",help="Also replace the built PDFs in each volume.")
    parser.add_argument("--deps",action="store_true",help="Verify all import paths with Typst --deps.")
    parser.add_argument("--demo",action="store_true",help="Compile the README example of each volume.")
    parser.add_argument("--fallback",action="store_true",help="Compile both entries using Noto Sans SC for Chinese body text.")
    parser.add_argument("--jobs",type=int,default=3)
    opts=parser.parse_args()
    if not set(opts.volumes)<=set(BOOKS):parser.error("Unknown volume")
    results={}
    errors={}
    print(subprocess.check_output(["typst","--version"],encoding="utf-8").strip(),flush=True)
    with concurrent.futures.ThreadPoolExecutor(max_workers=opts.jobs) as pool:
        jobs={n:pool.submit(one,n,opts) for n in opts.volumes}
        for n,job in jobs.items():
            try:
                r=job.result()
                results[n]=r
                print(n, r["book"]["pages"],r["sample"]["pages"],"links",r["book"]["internal"],r["sample"]["internal"],flush=True)
            except Exception as exc:
                import traceback
                errors[n]=traceback.format_exc()
                print(n, type(exc).__name__,str(exc)[:250],flush=True)
    if errors:
        (WORK/"errors.txt").write_text("\n".join(errors.values()),encoding="utf-8")
        print("See tmp/errors.txt for complete diagnostics.")
        return 1
    (WORK/"audit.json").write_text(json.dumps(results,indent=2,ensure_ascii=False),encoding="utf-8")
    return 0

if __name__=="__main__":
    sys.exit(main())
