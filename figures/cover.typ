#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let engraving() = canvas(length: 1mm, {
  import draw: *
  // 左侧为单极项的等模线和等相位线。
  // 下列半无限割线沿正实轴，从阈值出发。等模线取纯单极项。
  let center=(-23,0)
  for j in range(1,37) {
    let r=4.7*calc.pow(10,j/36)
    circle(center,radius:r,stroke:(paint:tone(1 - j/36),
      thickness:if calc.rem(j,9)==0 {.85pt} else {.50pt}))
  }
  for j in range(18) {
    let t=j*calc.pi/9
    line((-23+4*calc.cos(t),4*calc.sin(t)),(-23+47*calc.cos(t),47*calc.sin(t)),stroke:.43pt+primary)
  }
  line((-26,-3),(-20,3),stroke:1.56pt+accent)
  line((-26,3),(-20,-3),stroke:1.56pt+accent)
  // 以阈值为焦点的抛物坐标网由复平方映射给出。
  for j in range(1,20) {
    let v=j*.155
    for sign in (-1,1) {
      line(..range(81).map(i=>{
        let u=i/10
        (37+.85*(u*u - v*v),sign*1.7*u*v)
      }),stroke:.55pt+tone(j/19))
    }
  }
  line((37,0),(91,0),stroke:1.4pt+accent)
  circle((37,0),radius:1.35,fill:paper,stroke:1.15pt+accent)
})
