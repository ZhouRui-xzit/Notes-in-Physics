"""Check the actual Typst plotting functions against independent calculations."""
from concurrent.futures import ThreadPoolExecutor
import json, math as m, subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
EXPRESSIONS = {
    "MMP-I": "range(1,21).map(n => (lower(n), upper(n)))",
    "MMP-II": """(
        range(1,10).map(n => amplitude(n)),
        range(1601).map(j => (triangle(j/1600), approx(j/1600,7), approx(j/1600,9)))
    )""",
    "MMP-III": "(-1, 0, .5, 1, 1.00001, 1.5, 2, 2.5, 3, 4).map(principal)",
    "CM": "(0,1e-8,.01,.1,.25,.5,.8).map(b => (exact(b), quadratic(b), quartic(b)))",
    "GR": "range(101).map(j => (radial(j/200),transverse(j/200)))",
    "QM": "(0,1,2).map(s => range(-600,601).map(j=>density(j/30,s)))",
    "SM": "range(13).map(prob)",
    "QFT": "(.8,.5).map(z => range(121).map(k=>reduced(k/120,z)))",
    "CFT-SUSY": "(1,2).map(d => range(121).map(k=>ratio(1+k/40,d)))",
    "String-AdS-CFT": "range(241).map(i => redshift(i/80))",
}

def eval_in_book(name, code):
    r = subprocess.run(["typst","eval",code],cwd=ROOT/"books"/name,encoding="utf-8",
                       stdout=subprocess.PIPE,stderr=subprocess.PIPE)
    if r.returncode or r.stderr.strip():
        raise RuntimeError(name + "\n" + r.stderr)
    return json.loads(r.stdout)

def get_data(name):
    return eval_in_book(name, '{import "figures/plot.typ": *; '+EXPRESSIONS[name]+'}')

def close(x,y,eps=2e-12):
    if not m.isclose(x,y,rel_tol=eps,abs_tol=eps):
        raise AssertionError(f"{x!r} vs. {y!r} (tolerance {eps})")

def simpson(ys,step):
    assert len(ys)%2==1
    return (ys[0]+ys[-1]+4*m.fsum(ys[1:-1:2])+2*m.fsum(ys[2:-1:2]))*step/3

def check():
    with ThreadPoolExecutor(max_workers=3) as ex:
        data=dict(zip(EXPRESSIONS,ex.map(get_data,EXPRESSIONS)))
    stats = {}
    for n,(lo,hi) in enumerate(data["MMP-I"],1):
        close(lo, sum(i*i for i in range(n))/n**3)
        close(hi, sum(i*i for i in range(1,n+1))/n**3)
        close(hi-lo,1/n)
        assert lo<1/3<hi
    stats["MMP-I"]=[v*30 for v in data["MMP-I"][3]]
    close(stats["MMP-I"][0],6.5625)
    close(stats["MMP-I"][1],14.0625)

    coef,rows=data["MMP-II"]
    for n,c in enumerate(coef,1):
        # Split the quadrature at the tent's corner.
        integrand=[2*r[0]*m.sin(n*m.pi*i/1600) for i,r in enumerate(rows)]
        close(simpson(integrand[:801],1/1600)+simpson(integrand[800:],1/1600),c,2e-9)
    rms=[]
    for k,n in ((1,7),(2,9)):
        err=[r[0]-r[k] for r in rows]
        norm=m.sqrt(1/3-m.fsum(v*v for v in coef[:n])/2)
        close(m.sqrt(simpson([v*v for v in err],1/1600)),norm,1e-6)
        close(max(map(abs,err)),err[800])
        rms.append(norm)
    assert rms[0]>.01>rms[1]
    close(1-rows[800][2],.0403952,1e-7)
    stats["MMP-II"]=[*rms,1-rows[800][2]]

    for x,y in zip((-1,0,.5,1,1.00001,1.5,2,2.5,3,4),data["MMP-III"],strict=True):
        assert -1<y<=1
        close(m.cos(x*m.pi),m.cos(y*m.pi))
        close(m.sin(x*m.pi),m.sin(y*m.pi))
    stats["MMP-III"]=data["MMP-III"][3:5]

    from decimal import Decimal, localcontext
    for b,(k,q,w) in zip((0,1e-8,.01,.1,.25,.5,.8),data["CM"],strict=True):
        with localcontext() as ctx:
            ctx.prec=60
            high=1/(1-Decimal(str(b))**2).sqrt()-1
            if b: close(k/float(high),1)
            else: close(k,0)
        close(q,b*b/2)
        close(w,q+3*b**4/8)
        assert q<=w<=k+1e-15
    stats["CM"]=data["CM"][-1]
    close(stats["CM"][0],2/3)

    for i,(r,t) in enumerate(data["GR"]):
        q=i/200
        close(r,(1-1/(1+q)**2)/(2*q) if q else 1)
        close(t,1/m.hypot(1,q)**3)
    stats["GR"]=data["GR"][20]

    variance=[]
    for s,ys in enumerate(data["QM"]):
        xs=[j/30 for j in range(-600,601)]
        close(simpson(ys,1/30),1)
        close(simpson([x*y for x,y in zip(xs,ys,strict=True)],1/30),0)
        var=simpson([x*x*y for x,y in zip(xs,ys,strict=True)],1/30)
        close(var,1+s*s)
        variance.append(var)
    stats["QM"]=variance

    ps=data["SM"]
    close(m.fsum(ps),1)
    close(m.fsum(i*p for i,p in enumerate(ps)),6)
    for i,p in enumerate(ps):
        close(p,m.comb(20,i)*m.comb(20,12-i)/m.comb(40,12))
    assert ps.index(max(ps))==6
    stats["SM"]=[ps[6],ps[8]]

    for z,ys in zip((.8,.5),data["QFT"],strict=True):
        for k,y in enumerate(ys[:-1]):
            x=k/120
            close(y,(x-1)*(z/(x-1)+(1-z)/(x-4)))
        close(ys[-1],z)
    stats["QFT"]=[v[-1] for v in data["QFT"]]

    for d,ys in enumerate(data["CFT-SUSY"],1):
        for k,y in enumerate(ys):
            x=1+k/40
            close(y*x**(2*d),1)
    stats["CFT-SUSY"]=[v[40] for v in data["CFT-SUSY"]]
    for i,w in enumerate(data["String-AdS-CFT"]):
        x=i/80
        close(w,(1+1/x**4)**(-.25) if x else 0)
        assert 0<=w<1 and w<=x
    stats["String-AdS-CFT"]=[data["String-AdS-CFT"][80]]
    return stats

if __name__=="__main__":
    stats=check()
    for k,v in stats.items(): print(k,*(f"{x:.9g}" for x in v))
    (ROOT/"tmp").mkdir(exist_ok=True)
    (ROOT/"tmp/numerics.json").write_text(json.dumps(stats,indent=2),encoding="utf-8")
