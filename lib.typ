#import "some_let.typ": *
#import "fig/field.typ": field-art, field-mark
#import "fig/scattering.typ": scattering

#let cover(p, prefix, title, subtitle, authors, version, date, cover-image, formula) = {
  let photo = cover-image != ""
  let ink = if photo { white } else { p.cover-ink }
  let detail = if photo { p.glow } else { p.cover-detail }
  set page(paper: "a4", margin: 0pt, numbering: none, header: none, footer: none, fill: p.cover-paper)
  set par(first-line-indent: 0pt, justify: false, spacing: 0pt)
  set text(font: display-font, fill: ink, lang: "en", hyphenate: false)
  if photo {
    place(top + left, image(cover-image, width: 100%, height: 100%, fit: "cover"))
    place(top + left, rect(width: 100%, height: 100%, stroke: none, fill: gradient.linear(
      p.cover.transparentize(12%), p.cover.transparentize(66%), p.cover.transparentize(18%), angle: 90deg,
    )))
  } else {
    place(top + left, scattering(p, formula: formula))
  }
  place(top + center, dy: 76pt, block(width: 512pt)[
    #set align(center)
    #set text(font: cover-title-font)
    #if prefix != [] {
      text(size: 35pt, tracking: 0.03em)[#prefix]
      v(20pt)
    }
    #set par(leading: 0.34em)
    #text(size: 78pt, tracking: -0.02em)[#title]
    #if subtitle != [] {
      v(38pt)
      text(style: "italic", size: 24pt, tracking: 0.015em, fill: detail)[#subtitle]
    }
  ])
  let fields = (("Author", authors), ("Date", date), ("Version", version))
    .filter(((_, value)) => value not in (none, [], ""))
  if fields.len() > 0 {
    place(bottom + left, dx: 49pt, dy: -52pt, grid(
      columns: (auto, auto), column-gutter: 12pt, row-gutter: 11pt, align: bottom + left,
      ..fields.map(((label, value)) => (
        text(size: 10.5pt, weight: "medium", tracking: 0.045em, fill: detail)[#label:],
        text(font: cover-title-font, size: 13.5pt, tracking: 0.015em)[#value],
      )).flatten(),
    ))
  }
  pagebreak()
}

#let running-footer(p, numbering: "1") = context {
  align(center, grid(
    columns: (20pt, auto, 20pt), column-gutter: 8pt, align: horizon,
    line(length: 100%, stroke: 0.55pt + p.rule),
    text(font: display-font, size: 9pt, weight: "medium", fill: p.deep)[#counter(page).display(numbering)],
    line(length: 100%, stroke: 0.55pt + p.rule),
  ))
}

#let running-header(p) = context {
  // 章首用大标题定位，省去重复的通栏页眉。
  let next = query(selector(heading.where(level: 1)).after(here()))
  if next.len() > 0 and next.first().location().page() == here().page() { return }
  set text(font: heading-font, size: 8.6pt, fill: p.muted)
  set par(first-line-indent: 0pt, justify: false, spacing: 0pt)
  block(width: 100%, inset: (bottom: 6pt), stroke: (bottom: 0.55pt + p.rule))[
    #grid(
      columns: (1fr, auto), column-gutter: 1em, align: horizon,
      text(fill: p.deep)[#hydra(1)],
      text(fill: p.accent)[#hydra(2, skip-starting: false)],
    )
  ]
}

#let opening-title(title, p, number: none, tag: none) = block(
  width: 100%, breakable: false, below: 20pt, inset: (bottom: 12pt), stroke: (bottom: 0.7pt + p.rule),
  [
    #set par(justify: false, first-line-indent: 0pt, spacing: 0pt)
    #grid(
      columns: (auto, 1fr, auto), column-gutter: 16pt, align: horizon,
      if number != none {
        text(font: cover-title-font, size: 40pt, weight: "regular", fill: p.accent)[#number]
      } else {
        text(font: heading-font, size: 25pt, fill: p.night)[#title]
      },
      if number != none {
        text(font: heading-font, weight: "bold", size: 24pt, fill: p.night)[#title]
      } else if tag != none {
        text(font: cover-title-font, size: 18pt, weight: "regular", style: "italic", fill: p.accent)[#tag]
      } else { [] },
      field-mark(p),
    )
  ],
)

#let chapter-heading(it, p) = {
  pagebreak(weak: true)
  active-question.update(none)
  counter(math.equation).update(0)
  counter(figure.where(kind: image)).update(0)
  counter(figure.where(kind: table)).update(0)
  context {
    let n = counter(heading).get().first()
    let number = if appendix-mode.get() { numbering("A", n) } else if n < 10 { "0" + str(n) } else { str(n) }
    opening-title(it.body, p, number: number)
  }
}

#let section-heading(it, p) = {
  if it.level == 2 { counter(math.equation).update(0) }
  context {
    let size = (15pt, 12.8pt, 11.4pt).at(it.level - 2)
    let number = numbering(if appendix-mode.get() { "A.1" } else { "1.1" }, ..counter(heading).get())
    let primary = it.level == 2
    block(
      width: 100%, breakable: false, sticky: true,
      above: if primary { 17pt } else { 13pt },
      below: if primary { 10pt } else { 8pt },
      [
        #set par(justify: false, first-line-indent: 0pt, leading: 0.45em)
        #grid(
          columns: (auto, 1fr), column-gutter: 10pt, align: horizon,
          text(font: display-font, weight: "semibold", size: size * 0.93, fill: p.accent)[#number],
          text(font: heading-font, size: size, weight: "bold",
            fill: if primary { p.deep } else { p.ink })[#it.body],
        )
      ],
    )
  }
}

#let contents-entry(it, p) = context {
  let el = it.element
  let part = el.numbering == none
  let chapter = not part and it.level == 1
  let nums = counter(heading).at(el.location())
  let num = if not part {
    numbering(if el.supplement == [Appendix] or el.numbering == "A.1." { "A.1" } else { "1.1" }, ..nums)
  }
  let row = if part {
    grid(
      columns: (1fr, auto), align: horizon,
      text(font: heading-font, fill: p.night, weight: "bold", size: 13pt)[#it.body()],
      text(font: display-font, size: 10pt, weight: "semibold", fill: p.deep)[#it.page()],
    )
  } else {
    grid(
      columns: (if chapter { 24pt } else { 34pt }, 1fr, 23pt),
      align: (left + horizon, left + horizon, right + horizon),
      text(font: display-font, size: if chapter { 12pt } else { 9.5pt },
        weight: if chapter { "semibold" } else { "medium" }, fill: p.accent)[#num],
      [
        #if chapter {
          text(font: heading-font, size: 12pt, weight: "bold", fill: p.deep)[#it.body()]
        } else {
          text(size: 10.8pt)[#it.body()]
          h(5pt)
          box(width: 1fr, baseline: -0.29em, line(length: 100%,
            stroke: (paint: p.rule, thickness: 0.75pt, dash: "dotted")))
        }
      ],
      text(font: display-font, size: 10pt, fill: if chapter { p.deep } else { p.muted })[#it.page()],
    )
  }
  block(
    width: 100%, breakable: false, sticky: chapter,
    above: if part { 11pt } else if chapter { 12pt } else { 3.5pt },
    below: if part or chapter { 5pt } else { 3.5pt },
    inset: if part { (left: 9pt, y: 7pt, right: 7pt) } else if chapter { (y: 1pt, right: 7pt) } else { (left: 24pt, right: 7pt, y: 4.65pt) },
    fill: if part { p.panel },
    stroke: if part { (left: 2pt + p.blue) },
    link(el.location(), row),
  )
}

#let mybook(
  title: [],
  title-prefix: [],
  subtitle: [INTRODUCTION TO QUANTUM FIELD THEORY],
  authors: [],
  version: [],
  date: [],
  cover-image: "",
  cover-formula: none,
  mycolors: (:),
  doc,
) = {
  let p = book-palette(mycolors)
  active-palette.update(p)
  set document(title: [#title-prefix #title])
  set document(author: authors) if type(authors) == str
  set text(font: body-font, lang: "zh", region: "CN")
  show math.equation: set text(font: math-font)
  cover(p, title-prefix, title, subtitle, authors, version, date, cover-image, cover-formula)

  // Global typography and reusable environments.
  set align(left + top)
  set text(
    font: body-font,
    size: body-size,
    fill: p.ink,
    lang: "zh",
    region: "CN",
  )
  set par(
    justify: true,
    first-line-indent: (amount: 2em, all: true),
    leading: 0.78em,
  )
  // Invisible markers keep continuation detection independent of paragraph layout.
  show math.equation.where(block: true): it => {
    show <qft-tag>: set text(size: 0.85em, fill: p.muted)
    it
    metadata("qft-display-equation")
  }
  show par: it => {
    if it.at("label", default: none) == <qft-noindent> { return it }
    context {
      let preceding = query(
        selector(metadata.where(value: "qft-display-equation"))
          .or(metadata.where(value: "qft-paragraph"))
          .or(heading).or(figure).before(here(), inclusive: false),
      )
      let has-context(body) = {
        if repr(body.func()) == "context" { true } else if body.has("children") { body.children.any(has-context) } else { false }
      }
      if preceding.len() > 0 and preceding.last().func() == metadata and preceding.last().value == "qft-display-equation" and not has-context(it.body) {
        let fields = it.fields()
        let body = fields.remove("body")
        [#par(body, ..(fields + (first-line-indent: 0pt)))<qft-noindent>]
      } else {
        it
      }
      metadata("qft-paragraph")
    }
  }
  show strong: set text(font: heading-font, weight: "bold", fill: p.deep)
  show emph: text.with(
    font: emphasis-font,
    style: "normal",
  )
  show math.equation: set text(font: math-font)
  show math.equation.where(block: true): set text(size: body-size)
  show: show-colored-theorems

  set heading(numbering: "1.1.")
  show heading.where(level: 1): it => {
    if it.numbering == none { [] } else { chapter-heading(it, p) }
  }
  show heading.where(level: 2): it => section-heading(it, p)
  show heading.where(level: 3): it => section-heading(it, p)
  show heading.where(level: 4): it => section-heading(it, p)

  // Equation and figure numbering follow the chapter / section hierarchy.
  set figure(numbering: (..nums) => {
    let chapter = counter(heading).get().first()
    numbering("(1.1)", chapter, ..nums)
  })
  set math.equation(numbering: n => {
    let count = counter(heading).get()
    let chapter = count.first()
    let section = count.at(1, default: 0)
    equation-tag("(1.1.1)", chapter, section, n)
  })
  set math.equation(supplement: [式])
  set math.mat(row-gap: 0.85em, column-gap: 0.9em)

  show figure.caption: it => {
    set align(left)
    set text(font: emphasis-font, size: caption-size)
    show ref: set text(font: emphasis-font)
    it
  }
  show figure.where(kind: table): set figure(supplement: [表])
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure(supplement: [图])

  // Unresolved document references can occur when compiling selected chapters.
  show ref: set text(font: body-font, weight: "medium", fill: p.accent)
  show ref: it => context {
    if query(it.target).len() > 0 {
      it
    } else if it.form == "normal" and query(bibliography).len() > 0 {
      it.citation
    } else {
      [?]
    }
  }
  show cite: it => context {
    if query(bibliography).len() == 0 { [?] } else { it }
  }
  show footnote: set text(fill: p.accent)
  show footnote.entry: it => {
    set text(size: note-size, fill: p.muted)
    set math.equation(numbering: none)
    show math.equation: set text(size: note-size, font: math-font)
    it
  }

  set page(
    paper: "a4", fill: p.paper, margin: (x: 46pt, top: 58pt, bottom: 52pt),
    numbering: "1", header: running-header(p), footer: running-footer(p),
  )
  {
    set page(
      margin: (x: 48pt, top: 48pt, bottom: 46pt),
      numbering: "i", header: none, footer: running-footer(p, numbering: "i"),
    )
    counter(page).update(1)
    set par(first-line-indent: 0pt, justify: false)
    show outline: it => {
      show heading: title => opening-title(title.body, p, tag: [Contents])
      it
    }
    show outline.entry: it => contents-entry(it, p)
    outline(title: [目录], depth: 2)
    pagebreak()
  }
  counter(page).update(1)
  doc
}

#let part(number, title, mycolors) = {
  let scene = day-cycle.at(number - 1, default: day-cycle.last())
  let tint = scene.title
  pagebreak(weak: true)
  [
    #set page(paper: "a4", margin: 0pt, numbering: "1", header: none, footer: none, fill: book-palette(mycolors).paper)
    #set par(first-line-indent: 0pt, justify: false, spacing: 0pt)
    #heading(
      level: 1, outlined: true, bookmarked: true, numbering: none, supplement: [Part],
      [第 #numbering("I", number) 部分：#title],
    )
    #place(top + left, field-art(scene))
    #place(top + left, dx: 49pt, dy: 46pt,
      text(font: display-font, size: 9pt, weight: "medium", tracking: 0.18em, fill: tint)[QUANTUM FIELD THEORY],
    )
    #place(top + right, dx: -49pt, dy: 46pt, grid(
      columns: day-cycle.len(), column-gutter: 6pt,
      ..range(1, day-cycle.len() + 1).map(i => circle(
        radius: 2.6pt, fill: if i == number { tint }, stroke: 0.65pt + tint,
      )),
    ))
    #place(top + left, dx: 48pt, dy: 150pt, block(width: 499pt)[
      #text(font: cover-title-font, size: 27pt, style: "italic", fill: tint)[Part #numbering("I", number)]
      #v(25pt)
      #text(font: heading-font, size: 42pt, tracking: 0.045em, fill: tint)[#title]
    ])
    #place(bottom + left, dx: 49pt, dy: -48pt,
      text(font: heading-font, size: 10pt, tracking: 0.28em, fill: sky.cloud.first())[量子场论讲义],
    )
    #place(bottom + right, dx: -49pt, dy: -48pt,
      text(font: display-font, size: 10pt, fill: sky.cloud.first())[#context counter(page).display("1")],
    )
    #pagebreak(weak: true)
  ]
}

#let preface(title, body) = {
  // 空白占位不生成目录条目和空页，填入前言后自动显示。
  if body == [] or body == parbreak() { return }
  pagebreak(weak: true)
  heading(level: 1, outlined: true, bookmarked: true, numbering: none, title)
  context opening-title(title, active-palette.get())
  body
}
