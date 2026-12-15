#import "../some_let.typ": canvas, draw, active-palette, body-font, heading-font, math-font

#context {
  let palette = active-palette.get()
  set text(font: body-font, size: 9.5pt, fill: palette.ink)
  set par(first-line-indent: 0pt, justify: false)
  show math.equation: set text(font: math-font)

  canvas(length: 1cm, {
    import draw: *

    // 两幅图共用同一坐标片。沿 s 画轨道，沿 q 画横截线。
    let point(s, q) = (
      2.8 * s + 0.65 * q + 0.23 * (1 - q * q),
      1.45 * q + 0.53 * calc.sin(155deg * s) + 0.28 * s,
    )
    let samples = range(65).map(i => i / 32 - 1)
    let orbit(q) = samples.map(s => point(s, q))
    let transverse(s) = samples.map(q => point(s, q))
    let outline = (
      ..orbit(-1), ..transverse(1).slice(1),
      ..orbit(1).rev().slice(1), ..transverse(-1).rev().slice(1, -1),
    )
    let leaves = (-0.76, -0.38, 0, 0.38, 0.76)

    for fixed in (false, true) {
      scope({
        if fixed { translate(x: 8.1) }
        line(..outline, close: true,
          fill: gradient.linear(palette.panel, palette.paper, angle: 65deg),
          stroke: 0.6pt + palette.muted.lighten(30%),
        )
        for q in leaves {
          let pen = if q == 0 {
            if fixed { (paint: palette.deep.lighten(30%), thickness: 0.85pt, dash: "dashed") }
            else { 1.5pt + palette.deep }
          } else {
            0.7pt + palette.muted.lighten(if fixed { 49% } else { 20% })
          }
          line(..orbit(q), stroke: pen)
        }

        if fixed {
          line(..transverse(0), stroke: 2pt + palette.deep)
          for q in leaves {
            circle(point(0, q), radius: if q == 0 { 0.095 } else { 0.075 },
              stroke: 0.7pt + palette.paper, fill: palette.deep)
          }
          content((0.55, -0.015), $z_0$)
          content((0.25, 1.91), text(fill: palette.deep)[$p = p_0, quad s = 0$], anchor: "south")
        } else {
          let s = -0.63
          let (x, y) = point(s, 0)
          // ∂ point / ∂ s 在 z 处的方向。
          let dy = 0.53 * (155deg / 1rad) * calc.cos(155deg * s) + 0.28
          line((x, y), (x + 0.34 * 2.8, y + 0.34 * dy),
            stroke: 1.15pt + palette.ink,
            mark: (end: "stealth", fill: palette.ink, scale: 0.82))
          for pos in ((x, y), point(0.62, 0)) {
            circle(pos, radius: 0.077, stroke: 1.05pt + palette.deep, fill: palette.paper)
          }
          content((x - 0.06, y + 0.22), $z$)
          content((x + 0.24, y - 0.22), $X_(chi_a)$)
          let (xx, yy) = point(0.62, 0)
          content((xx + 0.06, yy + 0.22), $z'$)
        }

        let title = if fixed { [规范固定后的代表点] } else { [规范轨道] }
        content((0, -2.56), text(font: heading-font, size: 10pt, fill: palette.deep, title))
      })
    }
  })
}
