#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let engraving() = canvas(length: 1mm, {
  import draw: *
  // (x, ct) 平面的双曲坐标网。粗线标等时曲线与一条惯性轨迹。
  for j in range(1,46) {
    let a = 1.75 * j
    let extent = calc.sqrt(85*85 - a*a)
    let pts = range(137).map(i=>{
      let x = extent * (i/68 - 1)
      (x,calc.sqrt(x*x+a*a))
    })
    line(..pts,stroke:(paint:tone(j/45),thickness:if calc.rem(j,9)==0 {.92pt} else {.51pt}))
  }
  for i in range(-13,14) {
    let v = i/13
    line((0,0),(85*v,85),stroke:(paint:if i==5 {accent} else {primary},thickness:if i==5 or calc.abs(i)==13 {1.42pt} else {.42pt}))
  }
  for j in range(1,6) {
    let t = 1.75*9*j/calc.sqrt(1 - 25/169)
    if t <= 85 {circle((t * 5/13,t), radius:.84,fill:paper,stroke:.82pt+accent)}
  }
})
