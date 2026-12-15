// A4 坐标以 pt 为单位。各分部页共用一组可变形的三次曲线。
#let at(x, y, body) = place(top + left, dx: x * 1pt, dy: y * 1pt, body)
#let dot(x, y, r, paint) = at(x - r, y - r, circle(radius: r * 1pt, fill: paint))
#let fade(c, a) = gradient.radial(c.transparentize(a), c.transparentize(100%))

#let sparkle(x, y, r, c) = {
  dot(x, y, r * 2.4, fade(c, 82%))
  for a in (0deg, 90deg) {
    at(x - r, y - r, rotate(a, box(width: 2 * r * 1pt, height: 2 * r * 1pt)[
      #place(horizon + center, ellipse(width: 2 * r * 1pt, height: r * 0.09pt, fill: c))
    ]))
  }
  dot(x, y, r * 0.15, c)
}

// 固定相位使星点在每次编译时位置相同。
#let stars(seed, tint, moon: none) = {
  let night = moon != none
  let sample(i) = calc.rem(calc.abs(calc.sin(i * 23.71 + seed) * 43758.54), 1)
  for i in range(if night { 555 } else { 58 }) {
    let x = 595 * sample(3 * i)
    let y = (if night { 560 } else { 335 }) * sample(3 * i + 1)
    if (x < 370 and y > 131 and y < 262) or (y > 35 and y < 65) { continue }
    if night {
      let (cx, cy, r) = moon
      if (x - cx) * (x - cx) + (y - cy) * (y - cy) < (r + 4) * (r + 4) { continue }
    }
    let f = calc.pow(sample(3 * i + 2), 5) * if night { 1 } else { 0.42 }
    dot(x, y, 0.21 + 0.66 * f, tint.transparentize((68 - 55 * f) * 1%))
  }
}

// 每个控制点保存 (x, y, 切线斜率)。相邻两段共用切线，波峰处也保持平滑。
#let profile(nodes) = {
  let (x, y, _) = nodes.first()
  let parts = (curve.move((x * 1pt, y * 1pt)),)
  for i in range(1, nodes.len()) {
    let (a, b, k) = nodes.at(i - 1)
    let (u, v, m) = nodes.at(i)
    let w = (u - a) / 3
    parts.push(curve.cubic(
      ((a + w) * 1pt, (b + k * w) * 1pt),
      ((u - w) * 1pt, (v - m * w) * 1pt),
      (u * 1pt, v * 1pt),
    ))
  }
  parts
}

#let wave(back, front, fill, tint, rows: 36) = {
  at(0, 0, curve(
    ..profile(back), curve.line((600pt, 845pt)), curve.line((-5pt, 845pt)), curve.close(),
    fill: fill, stroke: none,
  ))
  for i in range(rows) {
    let t = i / rows
    let nodes = back.zip(front).map(pair => {
      let (a, b) = pair
      a.zip(b).map(((u, v)) => u + (v - u) * t)
    })
    let pen = tint.transparentize((23 + 77 * t) * 1%)
    at(0, 0, curve(..profile(nodes), stroke: (if i == 0 { 0.82pt } else { 0.42pt }) + pen))
  }
}

// 一条固定的地平线串起五个时刻。夜晚用两段共端点的曲线切出月牙。
#let crescent(x, y, r, fill) = {
  let u = r * 1pt
  at(x, y, rotate(31deg, origin: top + left, curve(
    curve.move((0pt, -u)),
    curve.cubic((1.22 * u, -0.76 * u), (1.22 * u, 0.76 * u), (0pt, u)),
    curve.cubic((0.63 * u, 0.6 * u), (0.63 * u, -0.6 * u), (0pt, -u)),
    fill: fill, stroke: none,
  )))
}

// 白天使用暖色日轮。细光芒从日轮向外渐隐，保留晨昏的同心光环。
#let daylight(x, y, r, bright, shade, halo, noon: false) = {
  let glow = rgb("#FFFCE3")
  let outer = if noon { 94 } else { 124 }
  dot(x, y, if noon { 300 } else { 270 }, fade(halo, 25%))
  dot(x, y, outer * 1.45, fade(glow, 0%))
  let count = if noon { 120 } else { 96 }
  for i in range(count) {
    let a = 360deg * i / count
    let reach = if calc.even(i) { outer } else { outer * 0.84 }
    let ray(angle, distance) = (distance * calc.cos(angle) * 1pt, distance * calc.sin(angle) * 1pt)
    at(x, y, polygon(
      ray(a - 0.73deg, r), ray(a, reach), ray(a + 0.73deg, r),
      fill: glow.transparentize(19%), stroke: none,
    ))
  }
  for radius in (r + 6, outer * 0.79, outer) {
    at(x - radius, y - radius,
      circle(radius: radius * 1pt, stroke: 0.55pt + glow.transparentize(22%)))
  }
  dot(x, y, r, gradient.linear(bright, shade, angle: 90deg))
}

#let field-art(scene) = {
  let (high, mid, low, haze, rim) = scene.air
  let (far, hill, near, base) = scene.field
  let (x, y, r) = scene.disk-pos
  let sky-fill = gradient.linear(
    (high, 0%), (mid, 32%), (low, 48%), (haze, 58%), (rim, 67%), (base, 100%),
    angle: 90deg,
  )
  let twilight = scene.phase in ("dawn", "dusk")
  let night = scene.phase == "night"
  let dy = scene.shift
  let (bright, shade) = scene.disk
  let halo = scene.halo
  box(width: 100%, height: 100%, fill: sky-fill, clip: true)[
    #if night or scene.phase == "dusk" {
      stars(12, white, moon: if night { (x, y, r) })
    }
    #if night {
      for (cx, cy, size) in ((69, 394, 4), (528, 163, 4.5), (222, 412, 3), (290, 112, 3.6), (354, 341, 3.5)) {
        sparkle(cx, cy, size, white)
      }
      dot(x, y, 140, fade(halo, 88%))
      dot(x, y, 74, fade(halo, 82%))
      crescent(x - 18, y - 10, r, gradient.linear(bright, shade, angle: 90deg))
    } else if not twilight {
      daylight(x, y, r, bright, shade, halo, noon: scene.phase == "noon")
    } else {
      dot(x, y, 272, fade(halo, 12%))
      dot(x, y, r * 2.2, fade(bright, 21%))
      for (offset, alpha) in ((14, 40%), (39, 54%), (74, 63%)) {
        let radius = r + offset
        at(x - radius, y - radius, circle(radius: radius * 1pt, stroke: 0.48pt + bright.transparentize(alpha)))
      }
      for (offset, a, size) in ((74, 206deg, 1.8), (39, 305deg, 2.5), (14, 257deg, 1.3)) {
        dot(x + (r + offset) * calc.cos(a), y + (r + offset) * calc.sin(a), size, bright)
      }
      dot(x, y, r, gradient.linear(bright, shade, angle: 90deg))
    }
    #wave(
      ((-5, 518, 0.3), (110, 546 - dy * 0.4, 0), (230, 488 + dy, 0), (363, 544, 0), (600, 476, -0.28)),
      ((-5, 608, 0.1), (118, 630, 0), (270, 600, 0), (397, 634, 0), (600, 560, -0.45)),
      gradient.linear((far, 0%), (hill, 38%), (base, 100%), angle: 90deg), scene.edge.first(), rows: 30,
    )
    #wave(
      ((-5, 484 - dy, -0.28), (69, 466 - dy, 0), (280, 578, 0), (510, 517 + dy, 0), (600, 541, 0.4)),
      ((-5, 649, -0.22), (140, 608 + dy, 0), (320, 672, 0), (483, 642, 0), (600, 673, 0.32)),
      gradient.linear((hill, 0%), (near, 48%), (base, 100%), angle: 90deg), scene.edge.at(1), rows: 40,
    )
    #wave(
      ((-5, 621, -0.24), (140, 575, 0), (317, 636 - dy, 0), (561, 486, 0), (600, 492, 0.3)),
      ((-5, 778, -0.15), (90, 760, 0), (258, 785, 0), (492, 710, 0), (600, 748, 0.6)),
      gradient.linear((near, 0%), (base, 89%), (base, 100%), angle: 90deg), scene.edge.last(), rows: 57,
    )
  ]
}

// 将分部页的波面缩成章首的小图，始终与文字分开排版。
#let field-mark(p) = box(width: 106pt, height: 36pt, clip: true)[
  #dot(77, 12, 8, gradient.linear(p.glow, p.coral, angle: 90deg))
  #for i in range(13) {
    let t = i / 12
    at(0, 0, curve(
      ..profile(((0, 24, 0.05), (30 + 5 * t, 8 + 20 * t, 0), (66, 27 - 6 * t, 0), (107, 15 + 10 * t, -0.025))),
      stroke: 0.52pt + p.accent.transparentize(15% + t * 58%),
    ))
  }
]
