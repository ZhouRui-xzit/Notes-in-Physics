#import "paragraphs.typ": *
// Windows 中文版默认字体。可用 --input serif=... --input sans=... 切换。
#let serif = sys.inputs.at("serif", default: "SimSun")
#let sans = sys.inputs.at("sans", default: "Noto Sans SC")
#let body-font = ("Libertinus Serif", serif, sans)
#let title-font = ("Libertinus Serif", sans, serif)
#let math-font = "New Computer Modern Math"
#let body-size = 12pt
#let leading = .89em
#let small-size = 10.7pt
#let sans-text = text.with(font: title-font, weight: 560)
#let latin(body) = text(font: "Libertinus Serif", lang: "en", body)

#let typeset(doc) = {
  set text(font: body-font, size: body-size, lang: "zh", region: "CN")
  set par(leading: leading, spacing: leading, first-line-indent: prose-indent, justify: true)
  show math.equation: set text(font: (math-font, serif, sans), weight: 450)
  show strong: set text(font: title-font, weight: 600)
  show emph: set text(font: title-font, weight: 500, style: "normal")
  doc
}
