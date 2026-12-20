#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let geometry() = canvas(length: 1.27mm, {
  import draw: *
  let tip = (end: "stealth", scale: .73)
  let axis = .6pt + muted
  let dash = (paint: muted, thickness: .6pt, dash: (2.8pt, 2.2pt))
  for (offset,n) in ((0,4),(61,8)) {
    let xy(u,v) = (offset+43*u, 27*v)
    line((offset,0),(offset,31),mark:tip,stroke:axis)
    line((offset,0),(offset+48,0),mark:tip,stroke:axis)
    content((offset - 2.2,31),$v slash V$,anchor:"east")
    content((offset+48,-3.8),$u$)
    for i in range(n) {
      let x=i/n
      let b=(i+1)/n
      rect(xy(x,0),xy(b,b*b),fill:fog,stroke:.48pt + secondary)
      if i > 0 {rect(xy(x,0),xy(b,x*x),fill:secondary,stroke:.5pt + primary)}
    }
    line(..range(81).map(i=>xy(i/80,(i/80)*(i/80))),stroke: 1.1pt + accent)
    content((offset+21.5,32),$N=#n$)
    content((offset - 2.5,-3.7),$0$)
    content((offset+43,-3.7),$1$)
    content((offset - 3,27),$1$)
  }
})
