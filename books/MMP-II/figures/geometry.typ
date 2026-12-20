#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let geometry() = canvas(length: 1.27mm, {
  import draw: *
  let tip = (end: "stealth", scale: .7)
  for (x, title, shape) in (
    (0, [初始弦形], ((0,0),(24,17),(48,0))),
    (62, [正弦曲线], range(61).map(i => (48*i/60,17*calc.sin(i*calc.pi/60)))),
  ) {
    let pts = shape.map(p => (x+p.first(),p.last()))
    line((x - 1,0),(x + 52,0),stroke: .55pt + muted,mark: tip)
    line((x+24,0),(x+24,17), stroke: (.55pt + accent), name: "height"+str(x))
    line(..pts, stroke: main-line)
    for k in (0,48) {
      circle((x + k,0),radius: .8,stroke: none,fill: ink)
      content((x+k,-3.75), if k==0 { $0$ } else { $1$ })
    }
    content((x+24,21.5),title)
    content((x+24,-3.75),$1 slash 2$)
    content((x+53,-3.75),$u$)
  }
})
