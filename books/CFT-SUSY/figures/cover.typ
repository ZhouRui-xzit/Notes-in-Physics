#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let engraving() = canvas(length: 1mm, {
  import draw: *
  // 原像为两束相交成直角的平行直线，单位反演将它们映成圆。
  for i in range(23) {
    let r=37/(1+i*.135)
    for s in (-1,1) {
      circle((s*r,0),radius:r,stroke:(paint:tone(i/22),thickness:if calc.rem(i,6)==0 {.85pt} else {.5pt}))
      let v=.74*r
      circle((0,s*v),radius:v,stroke:(paint:if i==6 {accent} else {tone(1 - i/22)},
        thickness:if i==6 {1.13pt} else {.55pt}))
    }
  }
  circle((0,0),radius:1.1,fill:paper,stroke:.9pt+accent)
})
