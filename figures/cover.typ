#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let engraving() = canvas(length: 1mm, {
  import draw: *
  // 共动系内，固定无量纲时刻的高斯密度。斜置的基线表示时间。
  for i in range(57) {
    let t = (i - 28)/11
    let w = calc.sqrt(1+t*t)
    let path = range(145).map(k=>{
      let x = (k - 72)/9
      (7.4*x+9*t, 13*t+45*calc.exp(-x*x/(2*w*w))/w+1.3*x)
    })
    line(..path,stroke:(paint:if i==28 {accent} else {tone(i/56)},
      thickness:if i==28 {1.56pt} else if calc.rem(i,7)==0 {.86pt} else {.48pt},join:"round"))
  }
})
