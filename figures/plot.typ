#import "@preview/lilaq:0.6.0" as lq
#import "../template/theme.typ": *

// 用有理化后的精确式，避免小速率时两接近数相减。
#let exact(b) = {
  let q = calc.sqrt(1 - b*b)
  b*b/(q*(1+q))
}
#let quadratic(b) = b*b/2
#let quartic(b) = quadratic(b) + 3*calc.pow(b,4)/8
#let graph() = {
  let x = range(161).map(k=>k/200)
  lq.diagram(legend: (position:top+left, stroke:none, fill:white, pad:4pt),width: 93%, height: 54mm,xlim:(0,.8),ylim:(0,.72),
    xlabel:$beta = v slash c$,ylabel:$K slash (m c^2)$,
    xaxis:(mirror:false,ticks:(0,.2,.4,.6,.8)),yaxis:(mirror:false),
    grid:.35pt+light.lighten(42%),
    lq.plot(x,exact,stroke:main-line,mark:none,label:[相对论]),
    lq.plot(x,quadratic,stroke:alt-line,mark:none,label:[二阶]),
    lq.plot(x,quartic,stroke:third-line,mark:none,label:[四阶]),
  )
}
