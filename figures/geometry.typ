#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let geometry() = canvas(length: 1.27mm, {
  import draw: *
  let tip = (end: "stealth", scale: .73)
  let axis = .6pt + muted
  let dash = (paint: muted, thickness: .6pt, dash: (2.8pt, 2.2pt))
  let path(x,r,t) = (x+r*calc.cos(t),r*calc.sin(t))
  line((-23,0),(87,0),stroke:axis,mark:tip)
  line((0,-18),(0,20),stroke:axis,mark:tip)
  content((89,0),$x$)
  content((0,23),$y$)
  line((-21,0),(0,0),stroke:alt-line)
  circle((0,0),radius:1,fill:white,stroke:1pt+accent)
  content((-3,-3),$O$)
  for (x,r,label) in ((0,15, $C_1$),(54,12, $C_0$)) {
    line(..range(121).map(k=>path(x,r,k*2*calc.pi/120)),stroke:main-line)
    line(..range(13).map(k=>path(x,r,.45+.045*k)),stroke:main-line,mark:tip)
    content((x+r+5,6),label)
  }
  circle((15,0),radius:.9,fill:ink,stroke:none)
  content((18,-3),$P$)
  content((-20,-4),[割线])
  content((52,-17),[不包围原点])
})
