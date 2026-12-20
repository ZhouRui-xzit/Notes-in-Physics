"""从书稿的真实封面、目录、索引与习题跳转目标生成离线书架。"""
import json, base64, subprocess
from html import escape
from concurrent.futures import ThreadPoolExecutor
from check import ROOT, WORK, BOOKS

def preview(path,key,page,width):
    folder=WORK/"shelf"
    folder.mkdir(exist_ok=True)
    dest=folder/key
    subprocess.run(["pdftoppm","-singlefile","-png","-scale-to-x",str(width),
                    "-scale-to-y","-1","-f",str(page),"-l",str(page),str(path),str(dest)],check=True)
    data=dest.with_suffix(".png").read_bytes()
    assert data.startswith(b"\x89PNG")
    return "data:image/png;base64,"+base64.b64encode(data).decode("ascii")

def seal():
    # 用二十个椭圆在同一圆心上绘制标记。
    strokes="".join(f'<ellipse cx="36" cy="36" rx="33" ry="12" transform="rotate({i*9} 36 36)"/>' for i in range(20))
    return f'<svg viewBox="0 0 72 72" width="60" height="60" fill="none" stroke="currentColor" stroke-width=".68" aria-hidden="true">{strokes}</svg>'

def make_card(b):
    key=b["id"]
    src="books/"+key+"/main.pdf"
    img=preview(ROOT/src,key,1,576)
    title=escape(b["title"])
    return f'''<article style="--book:{b['colors'][0]};--face:{b['colors'][3]}">
    <a href="{src}" class="cover" target="_blank" rel="noopener" aria-label="打开{title}全册 PDF">
    <img src="{img}" alt="{title}封面" id="face-{key}" width="576" height="815"></a>
    <h3 class="cap"><a href="#book={key}">{title}</a><span class="key">{b["volume"]}</span></h3>
    <div class="action">
    <a href="{src}#page={b["intro"]}" target="_blank" rel="noopener" aria-label="读{title}导论" title="{escape(b['question'])}">读导论 ↗</a>
    <a href="#book={key}" aria-label="查看{title}目录与源码">目录与源码 <span class="arrow">→</span></a>
    </div></article>'''

def build():
    books=json.loads((WORK/"catalog.json").read_text(encoding="utf8"))
    assert [b["id"] for b in books]==list(BOOKS)
    out=(ROOT/"studio/shelf.html").read_text(encoding="utf8")
    with ThreadPoolExecutor(max_workers=3) as ex:
        cards="\n".join(ex.map(make_card,books))
    demo=preview(ROOT/"books/MMP-II/examples/specimen.pdf","paragraphs",6,1100)
    # 这张实页也单独保留，便于在编辑器旁对照两字的长度。
    sheet=ROOT/"output"/"行间公式与分段.png"
    sheet.parent.mkdir(exist_ok=True)
    sheet.write_bytes((WORK/"shelf/paragraphs.png").read_bytes())
    data=json.dumps(books,ensure_ascii=False,separators=(",",":")).replace("<",r"\u003c")
    total=f'{sum(b["chapters"] for b in books)} 章、{sum(b["appendices"] for b in books)} 篇附录、{sum(b["sections"] for b in books)} 节规划'
    for key,value in (("MARK",seal()),("DEMO",demo),("TOTAL",total),("CARDS",cards),("DATA",data)):
        token=f"<!--{key}-->"
        assert out.count(token)==1,(key,out.count(token))
        out=out.replace(token,value)
    (ROOT/"index.html").write_text(out,encoding="utf8",newline="\n")
    print("index.html",len(out.encode()),"bytes")

if __name__=="__main__":build()
