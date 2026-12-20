"""Measure sRGB contrast of the actual Typst color functions in all volumes."""
from concurrent.futures import ThreadPoolExecutor
import json
from check import BOOKS, WORK
from numerics import eval_in_book

def luminance(code):
    components=bytes.fromhex(code.lstrip("#"))
    assert len(components)==3
    def linear(value):
        value/=255
        return value/12.92 if value<=.04045 else ((value+.055)/1.055)**2.4
    return sum(weight*linear(x) for weight,x in zip((.2126,.7152,.0722),components))

def contrast(a,b):
    l1,l2=sorted((luminance(a),luminance(b)))
    return (l2+.05)/(l1+.05)

def check(name):
    paper,primary,accent,ink,muted,tones=eval_in_book(name,r'''{
      import "template/theme.typ": *
      (..(paper,primary,accent,ink,muted).map(c=>c.to-hex()),range(101).map(i=>tone(i/100).to-hex()))
    }''')
    assert len(tones)==101 and tones[0]==primary
    ratios={
        "cover":contrast(primary,paper),
        "heading":contrast(primary,"ffffff"),
        "accent":contrast(accent,"ffffff"),
        "prose":contrast(ink,"ffffff"),
        "muted":contrast(muted,"ffffff"),
        "drawing":min(contrast(c,paper) for c in tones)
    }
    # Series design goals for the digital palette. Printed proofs still need to be judged on paper.
    for k,v in ratios.items():
        assert v >= (3 if k=="drawing" else 4.5),(name,k,v)
    return {k:round(v,3) for k,v in ratios.items()}

if __name__=="__main__":
    with ThreadPoolExecutor(max_workers=3) as executor:
        rows=dict(zip(BOOKS,executor.map(check,BOOKS)))
    for name,r in rows.items(): print(name,*r.values())
    (WORK/"palette.json").write_text(json.dumps(rows,indent=2),encoding="utf8")
