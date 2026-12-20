#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let geometry() = canvas(length: 1.27mm, {
  import draw: *
  let tip = (end: "stealth", scale: .73)
  let axis = .6pt + muted
  let dash = (paint: muted, thickness: .6pt, dash: (2.8pt, 2.2pt))
  for (cx,rx,ry,title) in ((0,15,15,[释放时]),(66,21,12,[稍后])) {
    line((cx - 24,0),(cx+26,0),stroke:axis,mark:tip)
    line((cx,-18),(cx,19),stroke:axis,mark:tip)
    content((cx+27,-3),$r$)
    content((cx,-23),title)
    circle((cx,0),radius:15,stroke:dash)
    circle((cx,0),radius:.85,fill:ink,stroke:none)
    for k in range(12) {
      let t = k*calc.pi/6
      let x = cx+rx*calc.cos(t)
      let y = ry*calc.sin(t)
      circle((x,y),radius:1,fill:if calc.rem(k,3)==0 {accent} else {primary},stroke:none)
    }
  }
  line((29,5),(38,5),stroke:1pt+primary,mark:tip)
})
