"""Exercise a partial manuscript, a long statement/proof, and references far from their targets."""
from check import ROOT, WORK, targets, typeset, bookmarks, squeeze, pypdf
from pathlib import Path
import shutil,tempfile

first = r'''#import "../template/lib.typ": *
#section(1)
#theorem[跨页检验][
  #for n in range(1, 20) {
    par[第 #n 项。每一组向量都可以在同一组基下展开，因而线性映射由它在基向量上的值唯一确定。]
  }
  定理末行。
] <thm:long>

#proof[
  #for n in range(1, 20) {
    par[第 #n 步。先写出未知向量在基下的坐标，再逐项应用线性性，比较所得系数。]
  }
  证明末行。]
$ a^2+b^2 = c^2 . $ <eq:test>
#eqfree[$ 1=1. $]
$ 2+2=4. $ <eq:second>
#section(3)
跳写节号。见 @thm:long、@eq:test 和 @eq:second。
'''

last=r'''#import "../template/lib.typ": *
#section(2)
#theorem[跨章引用][参见 @thm:long 和 @eq:second，另见 @sec:spaces-3。] <thm:tail>
$ integral_0^1 2 x dd(x)=1 . $ <eq:tail>
交叉引用 @thm:tail，参看 @eq:tail。
'''

def test():
    with tempfile.TemporaryDirectory(prefix="stress-",dir=WORK) as td:
        path=Path(td)/"example"
        shutil.copytree(ROOT/"books/MMP-II",path,ignore=shutil.ignore_patterns("*.pdf"))
        template=(path/"main.typ").read_text(encoding="utf-8")
        for f,s in (("one",first),("two",last)):
            (path/"chapters"/(f+".typ")).write_text(s,encoding="utf-8")
        # Register the chapters in reverse order and intentionally skip several chapters and sections.
        code=template.replace("#publish((:))",'''#publish((
  fourier: include "chapters/two.typ",
  spaces: include "chapters/one.typ",
))''')
        (path/"stress.typ").write_text(code,encoding="utf-8")
        pdf=typeset(path,("stress.typ",))
        shutil.copyfile(pdf,WORK/"stress.pdf")
        r=pypdf.PdfReader(pdf)
        marks=bookmarks(r)
        named,links=targets(r)
        print(*marks,sep="\n")
        items=[squeeze(p.extract_text()) for p in r.pages]
        ch1,ch2=named["ch:spaces"],named["ch:fourier"]
        assert ch1<ch2 and named["sec:spaces-3"]>ch1 and named["sec:fourier-2"]==ch2
        assert any(t.startswith("1.3 ") for t,p in marks)
        assert any(t.startswith("15.2 ") for t,p in marks)
        end=items[ch2-1]
        print(end)
        assert all(q in end for q in ("定理1.1","式(1.2)","节1.3","定理15.1","式(15.1)")), end
        for txt in ("定理末行","证明末行"):
            assert txt in "".join(items[ch1:ch2-1])
        print("PASS",ch1,ch2)
if __name__=="__main__":
    test()
