#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let geometry() = canvas(length: 1.27mm, {
  import draw: *
  let tip = (end: "stealth", scale: .73)
  let axis = .6pt + muted
  let dash = (paint: muted, thickness: .6pt, dash: (2.8pt, 2.2pt))
  rect((-50,-14),(50,14),stroke:.86pt+ink)
  rect((-1,-14),(1,14),stroke:.68pt+muted,fill:fog)
  for (x,idx,label) in ((-43,8,$A$),(7,4,$B$)) {
    content((x+18,19),label)
    for j in range(20) {
      let a=x+9*calc.rem(j,5)
      let b=9.3 - calc.floor(j/5)*6.2
      let on=calc.rem(7*j+3,20) < idx
      circle((a,b),radius:1.65,fill:if on {primary} else {white},stroke:.75pt+primary)
    }
    content((x+18,-20),[$n=#idx$])
  }
  line((-5,17),(5,17),mark:tip,stroke:1.1pt+accent)
  content((0,21),$epsilon$)
})
