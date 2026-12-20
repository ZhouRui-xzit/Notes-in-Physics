"""核对排版结果。直接读取 PDF 中正文首字的位置，不凭空行数推断排版成功。"""
from collections import defaultdict
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
from check import ROOT, BOOKS, WORK, targets, pypdf, typeset
import json, re, tempfile, shutil, pdfplumber

PT_PER_MM = 72 / 25.4
SIZE = 12
INDENT = 2 * SIZE
TOLERANCE = .18
# All comparisons are relative to the local left edge, including the theorem inset.
def lines(page, size=SIZE):
    margin = (22 if page.page_number % 2 else 18) * PT_PER_MM
    rows = defaultdict(list)
    for c in page.chars:
        if abs(c["size"] - size) < .04 and re.match(r"[\u3400-\u9fff]", c["text"]):
            rows[round(c["top"], 1)].append(c)
    for y, row in sorted(rows.items()):
        row.sort(key=lambda c:c["x0"])
        # 首字可能是外文、数字或引号，寻找这一行的实际起笔位置。
        start=min(c["x0"] for c in page.chars if abs(c["top"]-y)<2.8 and
                  abs(c["size"]-size)<.04 and c["text"].strip())
        yield ("".join(c["text"] for c in row), start - margin, page.page_number, y)

def verify(rows, tests, origin):
    rows=list(rows)
    report=[]
    for prefix, expected in tests:
        match=next((i for i,(s,*_) in enumerate(rows) if s.startswith(prefix)), None)
        if match is None:
            raise AssertionError((origin, prefix, "未找到对应行", [r[0][:8] for r in rows[:8]]))
        s, x, p, y=rows[match]
        rows=rows[match+1:]
        assert abs(x-expected)<TOLERANCE, (origin,p,prefix,round(x,2),expected)
        report.append(dict(page=p,y=y,start=prefix,x=round(x,3),expected=expected))
    return report

def chinese(s):
    s=re.sub(r'\$[^$]*\$', '', s)
    for key, label in (("fig","图"),("tab","表"),("eq","式"),("ex","习题")):
        s=re.sub("@"+key+r":[a-zA-Z0-9_-]+",label,s)
    return "".join(re.findall(r"[\u3400-\u9fff]",s))

def starts(path):
    # Our manuscripts use one source line per text paragraph; displayed math may span lines.
    state=None
    follows=False
    for line in path.read_text(encoding="utf8").splitlines():
        if line.startswith("#tabular("): state="table"
        if state=="table":
            if "<tab:" in line: state=None
            follows=False
            continue
        if line.startswith("$ "): state="display"
        if state=="display":
            if re.search(r' \$(?:\s*<[^>]+>)?\s*$',line): state=None; follows=True
            continue
        if line.startswith("#exercise["):
            line=line.split("][",1)[1]
            follows=False
        if line and not line.startswith(("#opening", "#topic", "#import", "#illustration",
                                         "#problems", "#leaf", "#hint", "#solution","//")):
            assert re.match(r'(?:[\u3400-\u9fffA-Za-z0-9“]|@(?:fig|tab|eq):|#term\[)',line), (path,line[:60])
            prefix=chinese(line)[:7]
            assert prefix, (path,line[:60])
            yield prefix, 0 if follows else INDENT
        follows=False
    assert state is None,(path,state)

SPECIMEN={
    2: (("设是在两个通道",24),("用还原时",35),("若则对任意",35),("当时在",35),
        ("最后一项非负",0),("最佳还原的误差",35),("如果仪器返回",24),("把换成",0)),
    3: (("设定理给出",35),("给定归一态",35),("若取则",35),("由公设",11),("对确定的线性",35),
        ("再取一对",24),("沿原来的",24)),
    4: (),  # 这一页的论述与图形逐册不同。
    5: (("取由式",24),("隐藏角度列",24),("把表中的",24)),
    6: (("这个段落",24),("小球沿直线",24),("其中时间",0),("再过同样",24),
        ("这时位移",0),("若小球随",24),("路程却是",24)),
    7: (("令均为",24),("对积分区间",0),("在一组固定",24),("以伸缩变换",0)),
}
def plate_tests(base):
    source=(base/"examples/local.typ").read_text(encoding="utf8").split("#let reading = [",1)[1]
    before,readout=source.strip().split("#eqfree[",1)
    continuation,fresh=readout.split("$]",1)[1].strip().split("\n\n")
    return [(chinese(s)[:7],x) for s,x in ((before,INDENT),(continuation,0),(fresh,INDENT))]

def check(name):
    base=ROOT/"books"/name
    named,_=targets(pypdf.PdfReader(base/"main.pdf"))
    with pdfplumber.open(base/"main.pdf") as rd:
        meta=(base/"book.typ").read_text(encoding="utf8")
        pre=re.search(r'  pre: \[(.*?)\],\n',meta,re.S)[1]
        preface=verify(lines(rd.pages[1]),[(chinese(s)[:6],INDENT) for s in pre.split("\n\n")],(name,"前言"))
        samples=starts(base/"chapters/00-introduction.typ")
        prose=verify((line for page in rd.pages[named["intro"]-1:named["sources"]-1]
                      for line in lines(page)), samples,(name,"导论"))
        after=re.search(r'  after: \[(.*?)\],\n',meta,re.S)[1]
        extension=verify(lines(rd.pages[-1],11.4),[(chinese(after)[:6],22.8)],(name,"延伸阅读"))
    with pdfplumber.open(base/"examples/specimen.pdf") as rd:
        tests_by_page=SPECIMEN | {4:plate_tests(base)}
        checks=[c for n,tests in tests_by_page.items() for c in verify(lines(rd.pages[n-1]),tests,(name,n))]
    return dict(book=preface+prose+extension,sample=checks)

PROBE=r'''#import "template/lib.typ": *
#show: edition.with(sample:true)
#show: prose
#start-chapter(1)
#topic[常规段落]
首段从这里开始。单纯换一行
不会另起一段。

第二段显式引出带标签的公式，
$ x=0 , $ <eq:first>
这句话仍未结束，且后面接了两个相邻公式，
$ a = 0 , $
$ b = 0 . $
这句话紧随末式的句号。

空行另起一段。无编号公式的句末也有句号，
#eqfree[$ c=0 . $]
所以依旧接写。
#parbreak()
显式分段也空两字。
$ d=1. $
#new-par[手动指定另起一段。]
$ e=2. $

#resume[手动指定接写原段，此处保留空行。]

#theorem[测试][第一句引出公式，
$ z=0 , $
由此接写。

新的论证另起一段。]
#proof[假设成立，则
$ y=1. $ <eq:proof>
代回原式即得结论。]
#leaf()
#block(height:246mm,width:100%,below:0pt)[
  这段仅作定位，令紧随其后的公式到达页尾。#parbreak()
]
$ w=1. $ <eq:boundary>
跨页仍在同段。式末虽有句号，也不能自动多空两字。

重新开始的段落。
#leaf()
#block(height:246mm,width:100%,below:0pt)[
  同样使公式落到页末。#parbreak()
]
$ w=2. $

跨页时空行另起一段。

无编号公式允许分行书写，
#eqfree[
  $ a=1. $
]
此处仍在同一段。

局部样式下的例子。

#set text(fill: primary)
#show emph: set text(fill: accent)
局部样式的段首。
$ a=b . $ <eq:styled>
同一段内#emph[保留强调]。
$ c=d . $

下一段回到两字的位置。
$ e=f, $
@eq:styled 也可作为续文的第一个引用。

#term[术语]可以放在段首。

#leaf()
#topic[嵌套公式与证毕号]
新节的首段。
#eqfree[$ x = 2 . $] <eq:enclosed>
外层有标签也要接写。

带对齐的公式，
#align(center)[$ z=8 . $]
居中之后接写。

独立的公式块，
#block[$ y=9 . $]
块内只有一条公式，仍在同段。

局部换色后再加标签，
#text(fill:accent)[$ q=3 . $] <eq:color>
标签仍在外层，同一段。

#align(center)[$ g=0 . $]

居中公式后也可以另起一段。

#block[#prose[
自行组织的文本块。
$ m=4 . $
块内接着陈述结论。

块内另起一段。
]#parbreak()]
段落现在回到框外。
$ t=1. $
#key[时间]
索引记录不多占一行。

#proof[从右边开始，
$ x=17 . $ <eq:qed-one>]
#proof[不标式号，
#eqfree[$ x=18 . $]]
#proof[单独居中，
#align(center)[$ x=19 . $ <eq:qed-end>]]
引用 @eq:qed-one 与 @eq:qed-end，式号仍须连续。

'''

def challenge():
    with tempfile.TemporaryDirectory(dir=WORK,prefix="paragraph-") as tmp:
        base=Path(tmp)/"book"
        shutil.copytree(ROOT/"books/MMP-II",base,ignore=shutil.ignore_patterns("*.pdf"))
        (base/"regression.typ").write_text(PROBE,encoding="utf8")
        pdf=typeset(base,("regression.typ",))
        shutil.copyfile(pdf,WORK/"paragraph-regression.pdf")
        with pdfplumber.open(pdf) as rd:
            tests=(("首段",24),("第二段",24),("这句话仍",0),("这句话紧",0),("空行另",24),
                   ("所以依",0),("显式分段",24),("手动指定另",24),("手动指定接",0),
                   ("第一句",35),("由此",11),("新的论证",35),("代回",0),
                   ("这段仅",24),("跨页仍",0),("重新开始",24),("同样使",24),("跨页时",24),("无编号公式",24),
                   ("此处仍",0),("局部样式下",24),("局部样式的",24),("同一段内",0),
                   ("下一段回",24),("式也可",0),("术语可以",24),
                   ("新节的首",24),("外层有",0),("带对齐",24),("居中之后",0),("独立的公式",24),
                   ("块内只",0),("局部换色",24),("标签仍",0),("居中公式后",24),
                   ("自行组织",24),("块内接",0),("块内另",24),("段落现在",24),("索引记录",0),
                   ("引用式",24))
            results=verify((line for page in rd.pages for line in lines(page)),tests,"paragraph-regression")
            pages=[p.extract_text() for p in rd.pages]
            assert len(pages)==6 and "跨页仍" in pages[2] and "跨页时" in pages[4],pages
            assert "𝑤" in pages[1] and "𝑤" in pages[3],pages
            last=rd.pages[-1]
            squares=[r for r in last.rects if abs(r["width"]-6.96)<.05 and abs(r["height"]-6.96)<.05]
            assert len(squares)==3
            for square in squares:
                assert any(c["text"]=="=" and abs(c["top"]-square["top"])<5 for c in last.chars)
            _,links=targets(pypdf.PdfReader(pdf))
            assert [n for k,n,t in links[-1] if t.strip()=="式"]==[6,6]
            matches=re.findall(r"式\s*\(1\.(\d+)\)",pages[5])
            assert len(matches)==2 and int(matches[0])+1==int(matches[1]),matches
        return results

def main():
    extra=challenge()
    print(f"Boundary cases {len(extra)} OK",flush=True)
    data={}
    with ProcessPoolExecutor(max_workers=3) as pool:
        jobs={n:pool.submit(check,n) for n in BOOKS}
        for name,item in jobs.items():
            try:
                row=item.result()
                data[name]=row
                print(name,len(row["book"]),"book",len(row["sample"]),"specimen",flush=True)
            except Exception as e:
                print(name,"FAIL",str(e)[:300],flush=True)
    assert len(data)==len(BOOKS),"段落起笔检查失败"
    (WORK/"indent.json").write_text(json.dumps({"library":data,"boundary":extra},
        ensure_ascii=False,indent=2),encoding="utf8")

if __name__=="__main__": main()
