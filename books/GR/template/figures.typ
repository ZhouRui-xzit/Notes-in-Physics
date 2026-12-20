#import "base.typ": *
#let illustration(body, caption, alt: none) = figure(
  kind: image, supplement: [图], caption: caption, alt: alt, body,
)
#let tabular(body, caption) = figure(kind: table, supplement: [表], caption: caption, body)
#let paired(a, b, left-title: [], right-title: []) = grid(
  columns: (1fr,1fr), column-gutter: 5mm, row-gutter: 2.7mm, align: center + bottom,
  a, b, small[(a)　#left-title], small[(b)　#right-title],
)
#let book-table(columns: auto, align: center, ..rows) = {
  set text(size: 11pt)
  table(columns: columns, align: align, inset: (x: 5.5pt, y: 5.5pt), stroke: none,
    table.hline(stroke: .7pt + primary), ..rows, table.hline(stroke: .5pt + primary))
}
#let figure-style(doc) = {
  set figure(numbering: num, gap: 8.5pt)
  set figure.caption(separator: h(.85em))
  show figure.where(kind: image): set text(size: 10.4pt)
  show figure.where(kind: image): set block(above: 13pt, below: 13pt)
  show figure.where(kind: table): set block(above: 13pt, below: 13pt)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption: c => block(width: 93%, inset: (x: 2pt))[
    #set align(left)
    #set text(size: 10.2pt, fill: muted)
    #set par(first-line-indent: 0pt, leading: .63em, justify: true)
    #grid(columns: (auto,1fr), column-gutter: 9pt,
      text(font: title-font, weight: 560, fill: primary)[#c.supplement~#context c.counter.display(c.numbering)],
      c.body,
    )
  ]
  doc
}
