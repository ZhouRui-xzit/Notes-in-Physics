#import "typography.typ": *
#import "theme.typ": *
#import "../book.typ": book
#import "../outline.typ": plan, sheets
#import "@preview/physica:0.9.8": dv, pdv, dd, ket, bra, braket, tensor, hbar, vb

#let version = "1.2.0"
#let leaf() = pagebreak(weak: true)
#let hairline(stroke: rule) = block(width: 100%, height: .01pt, stroke: (top: stroke))
#let eyebrow(body) = text(font: title-font, size: 9.5pt, weight: 510, tracking: .1em, fill: primary, body)
#let small(body) = {
  set text(size: small-size, fill: muted)
  set par(leading: .72em, spacing: .72em, first-line-indent: 0pt)
  body
}
#let column-label(title) = block(width: 100%, sticky: true, above: 14pt, below: 8pt)[
  #sans-text(size: 12.3pt, fill: primary)[#title]
]
#let marker(title, key, level: 1, listed: true) = {
  // 非编号标题可分别控制目录和书签，视觉样式交给标题页和章节函数。
  let anchor = label(key)
  [#heading(level: level, numbering: none, outlined: listed, bookmarked: true, title)#anchor]
}
#let chapter-id = state("series.chapter-id", "0")
#let chapter-key = state("series.key", none)
#let num(n) = context [#chapter-id.get().#n]
#let tag(n) = context text(size: 10.7pt, fill: muted)[(#chapter-id.get().#n)]
#let topic(t) = heading(level: 2, t)
#let term(word, entry: auto) = {
  metadata((type: "entry", term: if entry == auto {word} else {entry}))
  text(fill: primary, word)
}
#let key(word) = metadata((type: "entry", term: word))
#let folio(loc) = counter(page).at(loc).first()

// outline.typ 中的顺序决定正式章号。章节可跳写。
#let chapters = {
  let all = ()
  for (p, part) in plan.enumerate() {
    for (id, entries) in part.chapters {
      assert(not all.any(c => c.id == id), message: "重复的章节键 " + id)
      assert(entries.len() > 1, message: "缺少节标题 " + id)
      all.push((id: id, number: all.len() + 1, part: p, title: entries.first(), sections: entries.slice(1)))
    }
  }
  all
}
#let info(id) = chapters.find(c => c.id == id)
#let is-app(i) = plan.at(i).title.starts-with("附录")
#let unit-id(c) = if is-app(c.part) {
  numbering("A", c.number - chapters.filter(x => x.part == c.part).first().number + 1)
} else { str(c.number) }
#let part-id(p) = if is-app(p - 1) { [附] } else { numbering("I", p) }
#let part-title(p) = plan.at(p - 1).title.trim("附录　", at: start)
#let start-chapter(n, id: none) = {
  leaf()
  chapter-key.update(id)
  chapter-id.update(str(n))
  counter(heading).update(n)
  counter(math.equation).update(0)
  for kind in (image, table, "statement", "problem") {
    counter(figure.where(kind: kind)).update(0)
  }
}
#let opening(title) = {
  start-chapter(0)
  marker(title, "intro")
}
// 节首必定开始新的正文段落。即使上一行以行间公式结束，也要先结束旧段。
#let section(n) = {
  parbreak()
  context {
    let c = info(chapter-key.get())
    assert(c != none, message: "section 需在 publish 收录的章内使用")
    assert(n > 0 and n <= c.sections.len(), message: "节号超出 outline.typ 的范围")
    let app = is-app(c.part)
    let ch = if app { c.number - chapters.filter(x => x.part == c.part).first().number + 1 } else { c.number }
    counter(heading).update((ch, n - 1))
    set heading(numbering: "A.1") if app
    [#topic(c.sections.at(n - 1))#label("sec:" + c.id + "-" + str(n))]
  }
  parbreak()
}
#let eqfree(body) = {
  set math.equation(numbering: none)
  body
}
