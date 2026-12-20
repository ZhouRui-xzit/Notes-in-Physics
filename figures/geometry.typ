#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

// 每列取同一时刻。指针只表示相位，权重写在正文中。
#let geometry() = canvas(length: 1.10mm, {
  import draw: *
  let axis = .49pt + light
  let tip = (end: "stealth", scale: .82)
  for (j, title) in ((0, $0$), (1, $pi slash 3$), (2, $2 pi slash 3$)) {
    let x = 29 + 35 * j
    content((x,33),title)
    for (i,y) in ((1,20),(4,0)) {
      let a = -i*j*60deg
      circle((x,y),radius:7.6,stroke:.67pt + muted)
      line((x - 7.6,y),(x + 7.6,y),stroke:axis)
      line((x,y - 7.6),(x,y + 7.6),stroke:axis)
      let col = if i==1 {primary} else {accent}
      line((x,y),(x+7.3*calc.cos(a),y+7.3*calc.sin(a)),stroke:1.2pt+col,mark:tip)
      circle((x,y),radius:.72,stroke:none,fill:col)
    }
    content((x,-13),if j==1 {[反向]} else {[同向]})
  }
  content((4,33),$epsilon t$)
  content((4,20),$epsilon$)
  content((4,0),$4 epsilon$)
  content((4,-13),[相位])
  line((-3,29),(113,29),stroke:axis)
})
