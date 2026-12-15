#import "../some_let.typ": canvas, draw, active-palette, body-font, heading-font, math-font, vb

#context {
  let p = active-palette.get()
  set text(font: body-font, size: 9.8pt, fill: p.ink)
  set par(first-line-indent: 0pt, justify: false)
  show math.equation: set text(font: math-font)

  canvas(length: 1cm, {
    import draw: *
    let pole = p.deep
    let cut = p.coral.darken(43%)
    let axis = p.muted
    let tip(color) = (end: "stealth", fill: color, scale: 0.8)
    let label(x, y, body, color: p.ink, anchor: "center") = {
      content((x, y), text(fill: color, body), anchor: anchor)
    }
    let title(y, body) = {
      content((0, y), text(font: heading-font, weight: "bold", fill: p.ink, body), anchor: "west")
    }
    let axes(x, y, xlabel, ylabel, top: 1.28, bottom: 1.1) = {
      line((2.96, y), (16.55, y), stroke: 0.6pt + axis, mark: tip(axis))
      line((x, y - bottom), (x, y + top), stroke: 0.6pt + axis, mark: tip(axis))
      label(x + 0.14, y + top - 0.13, ylabel, anchor: "west")
      label(16.54, y + 0.31, xlabel, anchor: "east")
      label(x - 0.19, y - 0.24, $0$, color: axis)
    }
    let cross(x, y) = {
      for k in (-1, 1) {
        line((x - 0.105, y - k * 0.105), (x + 0.105, y + k * 0.105),
          stroke: (thickness: 1.65pt, paint: pole, cap: "round"))
      }
    }
    let branch(x, y, end) = {
      line((x, y), (end, y), stroke: (paint: cut, thickness: 1.65pt, dash: (4pt, 2.3pt)))
      circle((x, y), radius: 0.095, fill: p.paper, stroke: 1.2pt + cut)
    }

    // 谱线和奇点共用同一横坐标。连续谱的轮廓只示意支集。
    let m2 = 6.35
    let s0 = 10.1
    let a = 5.48
    let b = 2.8
    let c = -0.25
    title(a, [(a)  谱密度])
    title(b, [(b)  复 $p^2$ 平面])
    title(c, [(c)  复 $p^0$ 平面])
    for x in (m2, s0) {
      line((x, b + 0.18), (x, a - 0.49),
        stroke: (thickness: 0.65pt, paint: axis.lighten(40%), dash: "dashed"))
    }
    let curve = range(101).map(k => {
      let t = calc.pow(k / 100, 2) * 5.38
      (s0 + t, a + 1.32 * calc.sqrt(t) * calc.exp(-0.42 * t))
    })
    line(..curve, (curve.last().first(), a), close: true, stroke: none,
      fill: gradient.linear(cut.lighten(78%), p.paper, angle: 0deg))
    axes(3.96, a, $s$, $rho(s)$, top: 1.72, bottom: 0.12)
    line(..curve, stroke: 1.25pt + cut)
    line((m2, a), (m2, a + 1.52), stroke: 1.5pt + pole, mark: tip(pole))
    label(m2, a - 0.26, $m^2$, color: pole)
    label(s0, a - 0.26, $s_0$, color: cut)
    label(m2 + 0.24, a + 1.18, $Z delta(s-m^2)$, color: pole, anchor: "west")
    label(12.28, a + 1.28, [连续谱 $hat(rho) (s)$], color: cut)

    axes(3.96, b, $op("Re") p^2$, $op("Im") p^2$)
    cross(m2, b)
    branch(s0, b, 16.21)
    label(m2, b - 0.36, $m^2$, color: pole)
    label(s0, b - 0.36, $s_0$, color: cut)
    label(m2 + 0.26, b + 0.44, [单粒子极点], color: pole, anchor: "west")
    label(s0 + 0.25, b + 0.44, [支割线], color: cut, anchor: "west")
    for sign in (-1, 1) {
      line((12.78, b + sign * 0.87), (12.78, b + sign * 0.12),
        stroke: 0.76pt + p.ink, mark: tip(p.ink))
      label(13.03, b + sign * 0.72, if sign == 1 { $u+i 0^+$ } else { $u-i 0^+$ }, anchor: "west")
    }

    // 固定三动量。正能量一侧向下，负能量一侧向上，虚部仅示意符号。
    let origin = 9.75
    axes(origin, c, $op("Re") p^0$, $op("Im") p^0$, top: 1.39, bottom: 1.32)
    for sign in (-1, 1) {
      let xp = origin + sign * 2.25
      let xt = origin + sign * 4.43
      let y = c - sign * 0.36
      for x in (xp, xt) {
        line((x, c), (x, y), stroke: (paint: axis.lighten(25%), thickness: 0.6pt, dash: "dotted"))
      }
      cross(xp, y)
      branch(xt, y, origin + sign * 6.63)
      label(xp, y - sign * 0.45,
        if sign == 1 { $E_vb(p) - i 0^+$ } else { $-E_vb(p) + i 0^+$ }, color: pole)
      label(xt, c + sign * 0.32,
        if sign == 1 { $E_"th"$ } else { $-E_"th"$ }, color: cut)
    }
  })
}
