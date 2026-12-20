#import "base.typ": *
#import "../figures/cover.typ": engraving

#let page-width = 210mm
#let page-height = 297mm
#let series = "理论物理笔记集"
#let english-series = "NOTES IN THEORETICAL PHYSICS"
#let volume = book.volume
#let subseries = book.subseries != ""
#let full-title = if subseries { "数学物理方法 · " + book.title } else { book.title }

#let plate(width, height) = context {
  let drawing = engraving()
  let sz = measure(drawing)
  let zoom = calc.min(width / sz.width, height / sz.height) * 100%
  scale(zoom, reflow: true, drawing)
}
#let cover() = page(width: page-width, height: page-height, margin: (x: 18mm, y: 17mm),
  header: none, footer: none, fill: paper, numbering: none, [
    #set par(first-line-indent: 0pt, justify: false, leading: 0pt, spacing: 0pt)
    #set align(left)
    #grid(columns: (1fr,auto), align: horizon,
      text(font: title-font, size: 12pt, weight: 540, tracking: .22em, fill: primary)[#series],
      text(size: 9.8pt, tracking: .11em, fill: primary)[#english-series],
    )
    #v(5.5mm)
    #hairline(stroke: .9pt + primary)
    #v(15mm)
    #if subseries {
      text(size: 16pt, fill: primary, tracking: .16em)[数学物理方法]
      v(6mm)
    } else { v(10.2mm) }
    #text(size: if book.title.len() > 24 { 34pt } else if book.title.len() < 14 { 44pt } else { 39pt }, tracking: .046em, fill: primary)[#book.title]
    #v(5mm)
    #text(size: 18pt, style: "italic", fill: primary)[#book.english]
    #v(1fr)
    #align(center, plate(170mm, 122mm))
    #v(1fr)
    #grid(columns: (auto,1fr), column-gutter: 6mm, align: horizon,
      text(size: 38pt, fill: primary)[#volume],
      align(right)[
        #if book.author != "" { text(size: 11pt, book.author); v(2mm) }
        #text(size: 10.4pt, font: title-font, tracking: .08em, fill: muted)[#book.motif]
      ],
    )
  ],
)
#let titlepage() = {
  marker([扉页与前言], "foreword")
  set par(first-line-indent: 0pt)
  eyebrow[#series　 /　#volume]
  v(8mm)
  if subseries {
    text(size: 14.5pt, fill: primary, tracking: .12em)[数学物理方法]
    v(2.2mm)
  }
  text(size: 28pt, tracking: .02em)[#book.title]
  v(3mm)
  if subseries { text(size: 12.8pt, fill: muted)[#book.subseries　·　] }
  text(size: 15.4pt, style: "italic", fill: muted)[#book.english]
  if book.author != "" { v(3mm); sans-text(size: 11.6pt, book.author) }
  v(.8fr)
  hairline(stroke:.74pt+primary)
  v(5mm)
  sans-text(size: 14.3pt, fill: primary)[写在前面]
  v(3mm)
  block(width:100%)[
    #set par(first-line-indent: prose-indent)
    #prose(book.pre)#parbreak()
  ]
  v(1fr)
}
#let page-title(title, english) = {
  set par(first-line-indent: 0pt)
  block(width: 100%, below: 16pt, sticky: true)[
    #grid(columns: (1fr,auto), align: horizon,
      text(font: title-font, weight: 580, size: 22pt)[#title], eyebrow[#english])
    #v(4.3mm)
    #hairline(stroke: .65pt + primary)
  ]
}
#let guide() = {
  marker([阅读指南], "guide")
  set par(first-line-indent: 0pt)
  hairline()
  v(5mm)
  grid(columns:(auto,1fr),align:horizon,column-gutter:8mm,
    sans-text(size:14.3pt,fill:primary)[阅读指南],
    align(right,text(fill:muted,size:11.2pt,book.tagline)))
  v(.55fr)
  for (n, (t, txt)) in (([从哪里读起], book.read), ([记号与单位], book.conventions), ([前后衔接], book.bridge)).enumerate() {
    block(width: 100%)[
      #set par(first-line-indent: 0pt,leading:.86em)
      #grid(columns: (31mm,1fr), align: top,
        [#text(size: 11pt,fill:primary)[0#(n + 1)]#h(3mm)#sans-text(size:11.2pt)[#t]],
        text(size:11.7pt,txt),
      )
    ]
    v(.85fr)
  }
  hairline()
  v(4mm)
  small[
    #text(font: title-font, size: 10pt, weight: 530, fill: primary)[封面图]　#book.motif
    #h(1fr)#book.formula
  ]
}
