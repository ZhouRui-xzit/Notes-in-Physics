"""Render proof sheets from PDFs using Poppler. No system configuration is changed."""
import argparse
from pathlib import Path
import subprocess
from PIL import Image, ImageDraw, ImageFont
from concurrent.futures import ThreadPoolExecutor
from pypdf import PdfReader

def label_font():
    for path in ("msyh.ttc","simsun.ttc","NotoSansCJK-Regular.ttc"):
        try:
            return ImageFont.truetype(path,11)
        except OSError:
            continue
    return None

def render(job):
    pdf, page, tag, width, gray = job
    png = Path("tmp/pdfs") / tag
    png.parent.mkdir(exist_ok=True, parents=True)
    subprocess.run(["pdftoppm", "-scale-to-x",str(width),"-scale-to-y","-1",
                    "-f",str(page),"-l",str(page),"-singlefile","-png",
                    *(["-gray"] if gray else []),str(pdf),str(png)],check=True)
    pic=Image.open(str(png)+".png").convert("RGB")
    return pic

def sheet(files, spec, w, cols, name, gray=False):
    jobs=[]
    for f in files:
        f=Path(f)
        n=len(PdfReader(f).pages)
        parts=spec.split(",") if spec!="all" else [f"1-{n}"]
        pages=[]
        for p in parts:
            lo,_,hi=p.partition("-")
            pages.extend(range(int(lo),int(hi or lo)+1))
        for p in pages:
            if p<=n:
                jobs.append((f,p,f"{name}-{len(jobs)+1:03}",w,gray))
    if not jobs: raise ValueError("No pages found")
    with ThreadPoolExecutor(max_workers=4) as pool:
        pics=list(pool.map(render,jobs))
    W=max(p.width for p in pics)
    H=max(p.height for p in pics)
    cols=min(cols,len(pics))
    m=14
    height=((len(pics)+cols-1)//cols)*(H+36)+m
    out=Image.new("RGB",(cols*(W+m)+m,height),"#d5d7d8")
    d=ImageDraw.Draw(out)
    font=label_font()
    for i,((pdf,page,tag,_,_),pic) in enumerate(zip(jobs,pics)):
        x=m+(i%cols)*(W+m); y=m+(i//cols)*(H+36)
        out.paste(pic,(x,y))
        series=pdf.parent.parent.name if pdf.parent.name=="examples" else pdf.parent.name
        title=f"{series} / {pdf.stem}   {page}"
        if font is None and not title.isascii():
            title=f"PDF   {page}"
        d.text((x,y+H+2),title,fill="#354454",font=font)
    out.save(f"tmp/pdfs/{name}.png")
    print(f"{len(jobs)} pages -> tmp/pdfs/{name}.png")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("files",nargs="+")
    p.add_argument("-p",default="all")
    p.add_argument("-w",type=int,default=350)
    p.add_argument("-c",type=int,default=4)
    p.add_argument("-o",default="review")
    p.add_argument("--gray",action="store_true")
    a=p.parse_args()
    sheet(a.files,a.p,a.w,a.c,a.o,a.gray)
