// 两条边界各给出三次 Bézier 曲线的两个控制点和终点，起点共用。
// 在对应控制点间插值，逐条排出线束。坐标从 A4 页左上角起算，单位为 pt。
#let ribbon(paint, start, inner, outer, steps) = {
  let point((x, y)) = (x * 1pt, y * 1pt)
  let controls = inner.zip(outer)
  for i in range(steps + 1) {
    let t = i / steps
    let lerp(u, v) = u + (v - u) * t
    let path = controls.map(pair => {
      let ((x, y), (u, v)) = pair
      point((lerp(x, u), lerp(y, v)))
    })
    place(top + left, curve(
      curve.move(point(start)), curve.cubic(..path), stroke: 0.7pt + paint,
    ))
  }
}

#let scattering(p, formula: none) = {
  let (left-edge, blue, violet, peach, right-edge) = p.beams
  let loop = gradient.linear(blue, violet, peach)
  let incoming = gradient.linear(left-edge, blue)
  let outgoing = gradient.linear(peach, right-edge)
  let a = (180, 556)
  let b = (397, 442)

  box(width: 100%, height: 100%, clip: true, {
    // 交点左低右高。下弧略向右偏，收窄线束，留出与署名之间的空白。
    ribbon(loop, a, ((237, 447), (322, 418), b), ((187, 325), (333, 296), b), 27)
    ribbon(loop, a, ((290, 590), (371, 536), b), ((397, 726), (459, 556), b), 21)

    ribbon(incoming, a, ((71, 533), (92, 346), (-14, 470)), ((146, 346), (44, 537), (-14, 248)), 33)
    ribbon(incoming, a, ((88, 565), (37, 693), (-14, 581)), ((101, 712), (88, 503), (-14, 754)), 28)
    ribbon(outgoing, b, ((486, 427), (524, 303), (611, 438)), ((465, 288), (503, 525), (611, 240)), 28)
    ribbon(outgoing, b, ((549, 480), (482, 733), (611, 608)), ((545, 626), (550, 432), (611, 853)), 35)
    if formula != none {
      place(center + horizon, dy: 78pt, text(size: 16pt, fill: p.cover-ink, formula))
    }
  })
}
