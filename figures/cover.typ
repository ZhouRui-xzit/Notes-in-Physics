// 各条线是前三个非零简正模合成的弦在不同时刻的位移，沿时间轴作斜投影。
#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let engraving() = canvas(length: 1mm, {
  import draw: *
  for j in range(55) {
    let t = j / 54
    let pts = range(101).map(i => {
      let u = i / 100
      let y = (1,3,5).map(n => calc.sin(n * calc.pi / 2)
        * calc.sin(n * calc.pi * u) * calc.cos(n * calc.pi * t) / (n * n)).sum()
      (u * 143 + 32 * t, 21 * u - 48 * t + 31 * y)
    })
    let shade = if j == 27 { accent } else { tone(t) }
    line(..pts,stroke: (paint: shade, thickness: if j==27 {1.56pt} else if calc.rem(j,9)==0 { 1.14pt } else { .55pt },join: "round"))
  }
})
