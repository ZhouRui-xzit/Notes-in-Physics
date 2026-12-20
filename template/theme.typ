// 松石绿与深海蓝。正文、图形和封面分别调色。
#let primary = rgb("#0B5249")
#let secondary = rgb("#147969")
#let accent = rgb("#B04727")
#let paper = rgb("#EDF5EF")
#let fog = rgb("#D1E8DC")
#let tint = rgb("#256BA6")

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
