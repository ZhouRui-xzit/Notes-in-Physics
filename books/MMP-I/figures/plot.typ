#import "@preview/lilaq:0.6.0" as lq
#import "../template/theme.typ": *

#let lower(n) = (n - 1) * (2*n - 1) / (6*n*n)
#let upper(n) = lower(n) + 1/n
#let graph() = {
  let ns = range(2,21)
  lq.diagram(legend: (position:top+right, stroke:none, fill:white, pad:4pt),width: 93%, height: 54mm, xlim:(1.6,20.4), ylim:(.1,.66),
    xlabel:$N$, ylabel: [路程 $slash (V T)$],
    xaxis:(mirror:false,ticks:(2,4,8,12,16,20)), yaxis:(mirror:false),
    grid: .35pt + light.lighten(42%),
    lq.plot(ns,x=>1/3,stroke:third-line,mark:none,label:[$1 slash 3$]),
    lq.plot(ns,lower,stroke:main-line,color:primary,mark:"o",mark-size:1.5pt,label:[下和]),
    lq.plot(ns,upper,stroke:alt-line,color:accent,mark:"s",mark-size:1.6pt,label:[上和]),
  )
}
