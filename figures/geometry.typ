#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let geometry() = canvas(length: 1.15mm, {
  import draw: *
  let tip = (end: "stealth", scale: .73)
  let axis = .6pt + muted
  let dash = (paint: muted, thickness: .6pt, dash: (2.8pt, 2.2pt))
  // 从下镜到上镜 的一程光路。三边为 3:4:5。
  let start = (-62,4)
  let hit = (-41,32)
  line((-68,4),(-56,4),stroke:1.6pt + muted)
  line((-47,32),(-35,32),stroke:1.6pt + muted)
  line(start,(-41,4),hit,stroke:dash)
  line((-44,4),(-44,7),(-41,7),stroke:axis)
  line(start,hit,stroke:1.2pt+accent,mark:tip)
  circle(start,fill:accent,radius:.87,stroke:none)
  content((-51.5,.5),$v t_1$)
  content((-37,18),$d$)
  content((-56.6,21),$c t_1$)
  content((-51,-5),[一程光路])
  for (dx,b) in ((0,10.2),(44,13.6)) {
    line((dx - 18,0),(dx+22,0),stroke:axis,mark:tip)
    line((dx,0),(dx,39),stroke:axis,mark:tip)
    content((dx+23,-2.6),$x$)
    content((dx - 4,39),$c t$)
    line((dx,0),(dx+b,17),(dx,34),stroke:alt-line)
    line((dx,0),(dx,34),stroke:main-line)
    for (y,t) in ((0,[$A$]),(34,[$B$])) {
      circle((dx,y),fill:primary,radius:.92,stroke:none)
      content((dx - 4,if y==0 {-2.35} else {y}),t)
    }
    line((dx,17),(dx+b,17),stroke:dash)
    circle((dx+b,17),fill:white,stroke:1pt+accent,radius:1)
    content((dx+b+4,17),$C$)
    content((dx,-5),if dx==0 {[$v slash c=3 slash 5$]} else {[$v slash c=4 slash 5$]})
  }
})
