"""Read the plans through the Typst interface. Resolve search destinations against each actual PDF."""
from concurrent.futures import ThreadPoolExecutor
import json, re, argparse, subprocess
from check import ROOT, WORK, BOOKS, targets, bookmarks, squeeze, pypdf
from numerics import eval_in_book

EXPORT=r'''{
  import "template/lib.typ": *
  (volume:book.volume,title:book.title,english:book.english,subseries:book.subseries,
    motif:book.motif.text,tagline:book.tagline.text,version:version,
    colors:(primary,secondary,accent,paper,fog,tint).map(c=>upper(c.to-hex())),
    parts:plan.enumerate().map(((i,p))=>(title:p.title,lead:p.lead,app:is-app(i))),
    units:chapters.map(c=>c+(unit:unit-id(c),)),sheets:sheets)
}'''

INDEX=r'''{
  let plain(c)=if c.has("text") { c.text } else if c.has("children") {
    c.children.map(plain).join()
  } else if c==[ ] {" "} else {repr(c)}
  let t=query(metadata).filter(el=>type(el.value)==dictionary and el.value.at("type",default:none)=="entry")
  (terms:t.map(el=>(term:plain(el.value.term),page:el.location().page())),
   problems:query(figure.where(kind:"problem")).map(el=>(
     title:plain(el.caption.body),page:el.location().page(),
     answer:if el.has("label") {let sol=query(label("answer-"+str(el.label)))
       if sol.len()==1 { sol.first().location().page() }})))
}'''

def read(path):
    return json.loads(path.read_text(encoding="utf-8"))

def write(path, obj):
    path.write_text(json.dumps(obj,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")

def load(name):
    item=eval_in_book(name,EXPORT)
    item["id"]=name
    book=ROOT/"books"/name
    r=pypdf.PdfReader(book/"main.pdf")
    named,_=targets(r)
    marks=bookmarks(r)
    pages=[squeeze(p.extract_text()) for p in r.pages]
    def title_on(num):
        return next(t for t,p in marks if p==num)
    item.update(intro=named["intro"],question=title_on(named["intro"]),pages=len(pages))
    units=item["units"]
    plan=item["parts"]
    planned=[]
    for offset,sheet in enumerate(item.pop("sheets")):
        page=named["plan"]+offset
        for part in sheet:
            i=part[0] if isinstance(part,list) else part
            pieces=[u for u in units if u["part"]==i-1]
            if isinstance(part,list): pieces=pieces[part[1]-1:part[2]]
            for u in pieces:
                assert squeeze(u["title"]) in pages[page-1],(name,u["title"],page)
                for section in u["sections"]:
                    assert squeeze(section) in pages[page-1],(name,u["id"],section,page)
                u["page"]=page
                u["live"]=named.get("ch:"+u["id"])
                u["written"]=[named.get(f'sec:{u["id"]}-{j+1}') for j in range(len(u["sections"]))]
                planned.append(u["id"])
    assert [u["id"] for u in units]==planned
    item["appendices"]=sum(plan[u["part"]]["app"] for u in units)
    item["chapters"]=len(units)-item["appendices"]
    item["sections"]=sum(len(u["sections"]) for u in units)
    topics=[]
    for t,p in marks:
        m=re.fullmatch(r"0\.(\d+)\s*(.+)",t)
        if m: topics.append({"n":m[1],"title":m[2],"page":p})
    assert len(topics)==3, name
    item["topics"]=topics
    result=subprocess.run(["typst","eval","--in","main.typ",INDEX],cwd=book,
                          text=True,encoding="utf8",capture_output=True,check=True)
    if result.stderr.strip(): raise RuntimeError(result.stderr)
    item.update(json.loads(result.stdout))
    meta=(book/"book.typ").read_text(encoding="utf8")
    item["read"]=re.search(r'  read: \[(.*?)\],\n',meta,re.S)[1]
    item["destinations"]={k:v for k,v in named.items() if k in
                          {"guide","contents","sources","answers","index","plan"}}
    for el in item["terms"]+item["problems"]:
        assert 1<=el["page"]<=len(pages)
        if el.get("answer"): assert 1<=el["answer"]<=len(pages)
    for idx,part in enumerate(plan):
        part["page"]=named[f"plan:{idx+1}"]
    return item

def projection(library):
    audit,press,numbers,indent,palette=[read(WORK/(name+".json")) for name in ("audit","press","numerics","indent","palette")]
    formulae=read(WORK/"formulas.json")
    edition=[]
    for data in library:
        name=data["id"]
        a=audit[name]
        assert a["chapter_demo"] and "fallback" in a and a["book"]["inputs"] and a["sample"]["inputs"]
        assert a["book"]["pages"]==data["pages"] and a["book"]["intro"]==data["intro"]
        assert not press[name]["margin"] and not press[name]["short"],name
        assert name in numbers
        out={k:v for k,v in data.items() if k not in {"parts","units","topics","terms","read","destinations","problems"}}
        out["partCount"]=len(data["parts"])
        out["samplePages"]=a["sample"]["pages"]
        out["links"]=[a[k]["internal"] for k in ("book","sample")]
        out["marks"]=[a[k]["bookmarks"] for k in ("book","sample")]
        out["fallback"]=a["fallback"]
        out["probes"]=numbers[name]
        out["starts"]=[len(indent["library"][name][key]) for key in ("book","sample")]
        displayed=[row for group in formulae[name].values() for row in group]
        out["equations"]=len(displayed)
        out["numbered"]=sum("number" in row for row in displayed)
        out["fractions"]=sum(len(row["fractions"]) for row in displayed)
        out["contrast"]=palette[name]
        assert all(q["answer"] for q in data["problems"])
        out["solutions"]=len(data["problems"])
        edition.append(out)
    return {"compiler":subprocess.check_output(["typst","--version"],encoding="utf-8").strip(),
            "packages":audit["QFT"]["packages"],"library":edition,"boundaries":len(indent["boundary"])}

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--edition",action="store_true",help="Record a new design proof after a full audit.")
    opts=parser.parse_args()
    with ThreadPoolExecutor(max_workers=3) as ex:
        library=list(ex.map(load,BOOKS))
    for b in library:
        print(b["id"],len(b["parts"]),b["chapters"],b["appendices"],b["sections"],b["question"])
    print({k:sum(v[k] for v in library) for k in ("chapters","appendices","sections","pages")})
    write(WORK/"catalog.json",library)
    if opts.edition: write(ROOT/"studio/edition.json",projection(library))

if __name__=="__main__": main()
