#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let geometry() = canvas(length: 1.27mm, {
  import draw: *
  let tip = (end: "stealth", scale: .73)
  let axis = .6pt + muted
  let dash = (paint: muted, thickness: .6pt, dash: (2.8pt, 2.2pt))
  for (x,a,b,t,u) in ((0,32,24,$x_1$,$x_2$),(66,8,16*2/3,$x'_1$,$x'_2$)) {
    line((x - 18,0),(x+36,0),stroke:axis,mark:tip)
    line((x,-17),(x,28),stroke:axis,mark:tip)
    circle((x,0),radius:16,stroke:dash)
    circle((x,0),radius:.8,stroke:axis,fill:white)
    line((x+a,0),(x,b),stroke:main-line)
    for p in ((x+a,0),(x,b)) { circle(p,radius:1,stroke:none,fill:accent) }
    content((x+a,-4),t)
    content((x - 4,b),u)
    content((x - 3,-3),$O$)
    content((x,-21),if x==0 {[反演前]} else {[反演后]})
  }
})
