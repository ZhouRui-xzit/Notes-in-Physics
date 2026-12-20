"""逐式核对真正排入 PDF 的编号留白，并列出 Typst 解析后的分数结构。"""
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
import json
import re
import subprocess

import pdfplumber

from check import BOOKS, ROOT, WORK

QUERY = """query(math.equation.where(block:true)).map(el=>(
  label:if el.has("label") {str(el.label)},position:el.location().position(),
  numbered:el.numbering!=none,body:el.body))"""


def formula_tree(root, source):
    run = subprocess.run(["typst","eval","--root",".","--in",source,QUERY],
                         cwd=root, text=True, encoding="utf8", capture_output=True)
    if run.returncode or run.stderr.strip():
        raise RuntimeError(run.stderr[:1400])
    return json.loads(run.stdout)


def walk(tree):
    if isinstance(tree, dict):
        yield tree
        for v in tree.values():
            yield from walk(v)
    elif isinstance(tree, list):
        for child in tree:
            yield from walk(child)


def describe(node):
    # 用简短的字符串展示语法树中的上下分组。只用于校对，不解析或执行源码。
    if isinstance(node, list):
        return "".join(describe(x) for x in node)
    if not isinstance(node,dict):
        return node if isinstance(node,str) else ""
    f=node.get("func")
    if f in ("symbol","text","op"):
        return describe(node["text"])
    if f=="attach":
        marks={"b":"_","t":"^","tr":"","tl":"","bl":"","br":""}
        return describe(node["base"])+"".join(
            key+describe(node[k]) for k,key in marks.items() if k in node)
    if f=="primes":
        return "′"*node["count"]
    if f=="frac":
        return "("+describe(node["num"])+")/("+describe(node["denom"])+")"
    if f in ("h","space","linebreak","v"):
        return ""
    body="".join(describe(node[k]) for k in ("child","children","body","radicand","base") if k in node)
    if f in ("root","sqrt"): return "√("+body+")"
    if f=="binom":return "binom("+describe(node["upper"])+","+describe(node["lower"])+")"
    return body


def tag_gap(page, pos):
    # 编号字号是 template/base.typ 中的 tag 设定。先找右侧的一组连续字形，
    # 然后测量与编号处在相同行高范围内的最右一个公式字形。
    right=(192 if page.page_number%2 else 188)*72/25.4
    top=float(pos["y"].removesuffix("pt"))
    tag=[c for c in page.chars if right-38<c["x0"]<right and
         abs(c["size"]-10.7)<.04 and top-4<c["top"]<top+64]
    assert tag,(pos,"未找到公式编号")
    first=min(c["top"] for c in tag)
    row=sorted([c for c in tag if abs(c["top"]-first)<1],key=lambda c:c["x0"])
    label="".join(c["text"] for c in row)
    assert re.fullmatch(r"\([A-Z0-9]+\.\d+\)",label), (pos,label)
    assert abs(row[-1]["x1"]-right)<.2,(pos,"编号靠右",label)
    others=[c for c in page.chars if c not in row and c["text"].strip()
            and first-1<c["bottom"] and c["top"]<first+11.7]
    assert others,(pos,label,"公式为空")
    gap=row[0]["x0"]-max(c["x1"] for c in others)
    assert gap>8,(pos,label,round(gap,2),"公式与编号间隔过小")
    return label,round(gap,2)


def inspect(name):
    root=ROOT/"books"/name
    data={}
    for entry in ("main","examples/specimen"):
        rows=[]
        with pdfplumber.open(root/(entry+".pdf")) as pdf:
            expressions=formula_tree(root,entry+".typ")
            for item in expressions:
                pos=item["position"]
                n=pos["page"]
                fractions=[[describe(node["num"]),describe(node["denom"])]
                           for node in walk(item["body"]) if node.get("func")=="frac"]
                row=dict(page=n,key=item["label"],fractions=fractions)
                if item["numbered"]:
                    tag,gap=tag_gap(pdf.pages[n-1],pos)
                    row.update(number=tag,clearance=gap)
                rows.append(row)
        data[entry]=rows
    return data


def main():
    with ProcessPoolExecutor(max_workers=3) as pool:
        fs={name:pool.submit(inspect,name) for name in BOOKS}
        data={name:f.result() for name,f in fs.items()}
    (WORK/"formulas.json").write_text(json.dumps(data,ensure_ascii=False,indent=2),encoding="utf8")
    # 此版已逐个复核的分子和分母。改公式后应对照语法树与实页再更新校样。
    approved=json.loads(Path(__file__).with_name("fractions.json").read_text(encoding="utf8"))
    for name,entries in data.items():
        main_rows=entries["main"]
        specimen=entries["examples/specimen"]
        actual={row["key"]:row["fractions"] for row in main_rows if row["fractions"]}
        actual["specimen:4"]=next(row["fractions"] for row in specimen if row["page"]==4)
        assert actual==approved[name],(name,"分数结构有变，请对照 tmp/formulas.json 与 tools/fractions.json")
        assert [row["fractions"] for row in specimen if row["page"]!=4 and row["fractions"]]==[
            [["x⋅v","v⋅v"]]], (name,"样张的分数结构有变")
        assert [r["number"] for r in main_rows if "number" in r]==[
            f"(0.{i+1})" for i,r in enumerate(main_rows)],(name,"导论式号")
        assert [r["number"] for r in specimen if "number" in r]==[
            f"({ch}.{n})" for ch in ("1","2","A") for n in (1,2,3)],(name,"样张式号")
        rows=[r for group in entries.values() for r in group]
        gaps=[row["clearance"] for row in rows if "number" in row]
        print(name,len(rows),"行间式",len(gaps),"处编号，最窄间隔",min(gaps),"pt",flush=True)


if __name__=="__main__":
    main()
