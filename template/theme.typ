// 胭脂紫与鸢尾蓝。正文、图形和封面分别调色。
#let primary = rgb("#64254D")
#let secondary = rgb("#A43774")
#let accent = rgb("#116B77")
#let paper = rgb("#FBF0F4")
#let fog = rgb("#F4D9E9")
#let tint = rgb("#5658A5")

#let ink = rgb("#182529")
#let muted = rgb("#43565C")
#let light = rgb("#B5C3C7")
#let rule = .48pt + light
#let main-line = (paint: primary, thickness: 1.36pt, cap: "round", join: "round")
#let alt-line = (paint: accent, thickness: 1.14pt, dash: (5.2pt, 2.6pt))
#let third-line = (paint: ink, thickness: 1.04pt, dash: (1.1pt, 2.2pt), cap: "round")
// 封面的线条依曲线参数取色，按感知明度较均匀的 OKLab 插值。
#let mix(a,b,t) = color.mix((a,1 - t),(b,t),space:color.oklab)
#let tone(t) = if t < .52 { mix(primary,secondary,t/.52) } else {
  mix(secondary,tint, (t - .52)/.48)
}
