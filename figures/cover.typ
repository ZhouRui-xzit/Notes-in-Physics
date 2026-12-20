#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let engraving() = canvas(length: 1mm, {
  import draw: *
  // 逐层错开的右端点矩形和。相同面积在斜投影下仍可比较。
  for j in range(32) {
    let n = j + 3
    let q = j / 31
    let x = 36 * q
    let y = -39 * q
    let hue = tone(1 - q)
    let pts = ((x,y),)
    for i in range(n) {
      let h = 63 * calc.pow((i+1)/n,2)
      pts.push((x+107*i/n,y+h+13*i/n))
      pts.push((x+107*(i+1)/n,y+h+13*(i+1)/n))
    }
    line(..pts,stroke:(paint:hue,thickness:if j==0 or j==31 {.96pt} else {.63pt},join:"round"))
  }
  line(..range(131).map(i => (36+107*i/130,-39+63*calc.pow(i/130,2)+13*i/130)),
    stroke: 1.36pt + accent)
})
