#import "../lib.typ": *
#set text(font: body-font, lang: "zh")
#show math.equation: set text(font: math-font)
#set page(width: 16cm, height: auto)
= 绘图库校验
#canvas({
  import draw: *
  line((0, 0), (2, 1), stroke: blue)
  circle((2, 1), radius: .1)
})
#lq.diagram(
  title: [自由粒子色散关系],
  xlabel: $p$, ylabel: $E$,
  lq.plot((0, 1, 2, 3, 4), p => calc.sqrt(p*p + 1)),
)
#diagram($ A edge(->) & B $)
