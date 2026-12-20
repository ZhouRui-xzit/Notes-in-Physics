#import "@preview/lilaq:0.6.0" as lq
#import "../template/theme.typ": *

#let triangle(u) = 2 * calc.min(u,1-u)
#let amplitude(n) = 8 * calc.sin(n*calc.pi/2) / calc.pow(n*calc.pi,2)
#let approx(u,n) = range(1,n+1,step:2).map(k => amplitude(k)*calc.sin(k*calc.pi*u)).sum()
#let graph() = {
  let us = range(201).map(i => i / 200)
  lq.diagram(legend: (position:top+right, stroke:none, fill:white, pad:4pt),
    width: 93%, height: 58mm, xlim: (0,1), ylim: (0,1.04),
    xlabel: $u=x slash L$, ylabel: $y slash h$,
    grid: .35pt + light.lighten(42%),
    xaxis:(mirror:false,ticks:(0,.25,.5,.75,1)),
    yaxis:(mirror:false,ticks:(0,.25,.5,.75,1)),
    lq.plot(us, triangle, mark:none, stroke: .75pt + muted, label:[原弦形]),
    lq.plot(us, x => approx(x,1),mark:none,stroke:alt-line,label:[$N=1$]),
    lq.plot(us, x => approx(x,3),mark:none,stroke:third-line,label:[$N=3$]),
    lq.plot(us, x => approx(x,9),mark:none,stroke:main-line,label:[$N=9$]),
  )
}
