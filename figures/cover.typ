#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let engraving() = canvas(length: 1mm, {
  import draw: *
  // 在角坐标的覆盖空间内逐圈提升，以螺旋面表现多值分支。
  let p(r,t) = (r * calc.cos(t), t * 6.2 + .29 * r * calc.sin(t))
  for j in range(42) {
    let r = 12 + j * 1.33
    let pts = range(321).map(i => p(r,-.4 + 4.7 * calc.pi * i/320))
    line(..pts,stroke: (paint: if j==0 { accent } else {tone(j/41)},
        thickness: if j in (0,41) { .95pt } else { .40pt },join:"round"))
  }
  for j in range(57) {
    let t = -.4 + 4.7 * calc.pi * j/56
    line(p(12,t),p(66.53,t),stroke: .37pt + tone(j/56))
  }
  line(p(12,0),p(66.53,0),stroke:1.1pt + accent)
  line(p(12,2*calc.pi),p(66.53,2*calc.pi),stroke:1.1pt + accent)
})
