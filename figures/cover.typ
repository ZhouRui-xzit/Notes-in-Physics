#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let engraving() = canvas(length: 1mm, {
  import draw: *
  // 常时 AdS 截面上的半圆测地线，以端点交错的方式排成一族。
  for j in range(57) {
    let t = j/56
    let a = -79+77*calc.pow(t,1.75)
    let b = 79 - 77*calc.pow(1 - t,1.75)
    let c = (a+b)/2
    let r = (b - a)/2
    let pts = range(121).map(k=>(c+r*calc.cos(k*calc.pi/120),r*calc.sin(k*calc.pi/120)))
    line(..pts,stroke:(paint:if j==28 {accent} else {tone(t)},
      thickness:if j==28 {1.52pt} else if calc.rem(j,7)==0 {.78pt} else {.48pt},join:"round"))
  }
  line((-82,0),(82,0),stroke:.85pt+primary)
  for x in (-79,-40,0,40,79) {circle((x,0),radius:.73,fill:primary,stroke:none)}
})
