#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let engraving() = canvas(length: 1mm, {
  import draw: *
  // 两组各有 48 个二能级单元。逐层改变总激发数，画出条件概率。
  let n=48
  let choose(n,k) = range(1,k+1).fold(1.0,(w,i)=>w*(n - i+1)/i)
  for k in range(4,49) {
    let values=range(k+1).map(j=>choose(n,j)*choose(n,k - j)/choose(2*n,k))
    let pts=values.enumerate().map(((j,p))=>(2.75*(j - k/2),1.8*k+113*p))
    line(..pts,stroke:(paint:if k==24 {accent} else {tone((k - 4)/44)},
      thickness:if k==24 {1.4pt} else if calc.rem(k,8)==0 {.84pt} else {.55pt},join:"round"))
    for j in (0,k) {circle(pts.at(j),radius:.59,stroke:none,fill:primary)}
  }
})
