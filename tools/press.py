"""Page geometry checks. Use after check.py --write. Requires pdfplumber."""
from check import ROOT, BOOKS, WORK
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
import json, pdfplumber, re
PUNCT="。、，．；：？！》」）’”】〕)›.,；"
def inspect(name):
    base=ROOT/"books"/name
    errors,short,fonts=[],[],Counter()
    result={}
    for sample,entry in ((False,"main.pdf"),(True,"examples/specimen.pdf")):
        pages=[]
        with pdfplumber.open(base/entry) as reader:
            for p,page in enumerate(reader.pages,1):
                chars=[c for c in page.chars if c["text"].strip()]
                bw=page.width
                left=(22 if p%2 else 18)*72/25.4
                right=left+170*72/25.4
                if not sample and p==1:
                    left=18*72/25.4
                    right=bw-left
                m=[c for c in chars if 48<c["top"]<791]
                if not m: raise ValueError((name,entry,p,"Empty text area"))
                # 标点占全角字框，行末可悬挂半字。容许 PDF 小数坐标的千分之一磅舍入。
                bad=[(c["text"],round(c["x0"]),round(c["x1"])) for c in chars
                     if c["x0"]<left-4 or c["x1"]>right+.001+(.5*c["size"] if c["text"] in PUNCT else 4)
                     or c["top"]<9 or c["bottom"]>page.height-9]
                if bad: errors.append((entry,p,bad[:12]))
                for c in chars:
                    fonts[c["fontname"].split("+")[-1]]+=1
                top,bottom=min(c["top"] for c in m),max(c["bottom"] for c in m)
                pages.append([round(top),round(bottom),len(chars)])
                if not (2<=p<=7 if sample else len(reader.pages)-3<=p<len(reader.pages)): continue
                # 本版书稿与样张的 12 pt 中文行。留在行首的极短段尾须按语义复读。
                for row in page.extract_text_lines():
                    if abs(row["x0"]-left)>2 or row["x1"]-left>72 or not 44<row["top"]<789: continue
                    if any(abs(c["size"]-12)<.05 and re.match(r"[\u3400-\u9fff]",c["text"]) for c in row["chars"]):
                        short.append([entry,p,round(row["top"]),row["text"]])
        result[entry]=pages
    return {"pages": result,"fonts":dict(fonts),"margin":errors,"short":short}

if __name__=="__main__":
    with ProcessPoolExecutor(max_workers=4) as ex:
        data=dict(zip(BOOKS,ex.map(inspect,BOOKS)))
    for k,r in data.items():
        print(k,"intro bottoms",[v[1] for v in r["pages"]["main.pdf"][-4:-1]],"margin",r["margin"],"isolated",r["short"])
    print("fonts",sorted(set(f for r in data.values() for f in r["fonts"])))
    (WORK/"press.json").write_text(json.dumps(data,ensure_ascii=False,indent=2),encoding="utf-8")
