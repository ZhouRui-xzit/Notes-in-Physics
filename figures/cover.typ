#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let engraving() = canvas(length: 1mm, {
  import draw: *
  // Flamm 抛物面的一叶。r_s 为 1，z^2 = 4(r-1)。
  let coord(z,t) = {
    let r=1+z*z/4
    (11*r*calc.cos(t), 11*(.37*r*calc.sin(t)+.929*z))
  }
  for i in range(46) {
    let z = i/10
    line(..range(137).map(k=>coord(z,k*calc.pi/68)),
      stroke:(paint:if i==0 {accent} else {tone(i/45)},
        thickness:if i==0 {1.35pt} else if calc.rem(i,9)==0 {.86pt} else {.48pt},join:"round"))
  }
  for i in range(56) {
    line(..range(61).map(k=>coord(k*.075,i*calc.pi/28)),stroke:.45pt+primary)
  }
  line(..range(61).map(k=>coord(k*.075,-calc.pi/3)),stroke:1.22pt+accent)
})
