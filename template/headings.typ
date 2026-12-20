#import "base.typ": *
#import "cover.typ": page-title

#let opening-style(title, kicker) = block(width: 100%, above: 3pt, below: 20pt, sticky: true)[
  #set par(first-line-indent: 0pt, justify: false)
  #eyebrow[#kicker]
  #v(4mm)
  #sans-text(size: 22pt, weight: 600)[#title]
]
#let titles(doc) = {
  set heading(numbering: "1.1", supplement: [节])
  show heading: it => {
    if it.numbering == none {
      if not it.has("label") { column-label(it.body) } else {
        let id = str(it.label)
        if id == "intro" { opening-style(it.body, [导论　 /　INTRODUCTION]) }
        else if id.starts-with("ch:") {
          context {
            let id = chapter-id.get()
            opening-style(it.body, if id.match(regex("^[A-Z]")) != none { [附录 #id] } else { [第 #id 章] })
          }
        }
      }
    } else if it.level == 2 {
      block(width: 100%, sticky: true, above: 16pt, below: 9.5pt)[
        #set par(first-line-indent: 0pt)
        #text(size: 14.8pt, weight: 600, fill: primary)[#context counter(heading).display(it.numbering)]
        #h(.66em)#sans-text(size: 14pt, fill: primary)[#it.body]
      ]
    } else {
      block(sticky: true, above: 11pt, below: 7pt)[
        #sans-text(size: 12.7pt)[#context counter(heading).display(it.numbering)　#it.body]
      ]
    }
  }
  doc
}

#let contents() = {
  leaf()
  marker([目录], "contents", listed: false)
  page-title([目录], [CONTENTS])
  set par(first-line-indent: 0pt)
  let entries() = query(heading).filter(el => el.outlined and el.level <= 2)
  context {
    let live = entries()
    let compact = live.len() > 10
    for h in live {
      let loc = h.location()
      let sub = h.level == 2
      let title = if h.has("label") and h.label == <intro> {
        [导论　#h.body]
      } else if h.has("label") and str(h.label).starts-with("ch:") {
        [#chapter-id.at(loc)　#h.body]
      } else { h.body }
      let num = if sub and h.numbering != none {
        numbering(h.numbering, ..counter(heading).at(loc))
      }
      block(width: 100%, sticky: not sub and h != live.last(),
        above: if compact { if sub {8pt} else {11pt} } else if sub { 16pt } else { 22pt }, below: 0pt)[
        #link(loc, grid(columns: (if sub { 13mm } else { 0mm }, 1fr, 10mm), align: horizon, column-gutter: 0pt,
          text(size: 11.5pt, fill: primary, if num == none {[]} else {num}),
          if sub {text(size: 12.2pt, h.body)} else {sans-text(size: 13.4pt, title)},
          align(right, text(fill: primary, size: 11pt)[#folio(loc)]),
        ))
      ]
    }
  }
  v(1fr)
  block(width: 100%, breakable: false)[
    #hairline()
    #column-label[全书规划 #h(1fr)#eyebrow[分部索引]]
    #for (i, part) in plan.enumerate() {
      let id = label("plan:" + str(i + 1))
      let items = chapters.filter(c => c.part == i)
      block(width: 100%, above: 18pt, below: 0pt)[
        #link(id,grid(columns: (13mm,1fr,auto), align: horizon,
          text(fill: primary)[#part-id(i+1)], text(size: 11.8pt,part-title(i+1)),
          small(if is-app(i) {[附录 #unit-id(items.first())–#unit-id(items.last())]} else {[第 #items.first().number–#items.last().number 章]}),
        ))
        #context if entries().len() <= 10 { v(2.5mm); pad(left: 13mm, small(part.lead)) }
      ]
    }
  ]
}

#let unit(c) = {
  let id = label("ch:" + c.id)
  let active(tag, title) = context {
    if query(tag).len() > 0 {
      link(tag, text(fill: primary, title))
    } else { title }
  }
  block(width: 100%, breakable: false, above: 8pt, below: 3pt)[
    #set par(first-line-indent: 0pt, justify: false)
    #grid(columns: (12mm,1fr), align: horizon,
      text(size: 14pt, fill: primary)[#if c.number < 10 and not is-app(c.part) [0]#unit-id(c)],
      sans-text(size: 12.9pt, active(id, c.title)),
    )
    #v(3.8mm)
    #set text(size: 11.25pt)
    #grid(columns: (1fr,1fr), column-gutter: 5mm, row-gutter: 3.4mm,
      ..c.sections.enumerate().map(((j, name)) => {
        let sec = label("sec:" + c.id + "-" + str(j+1))
        grid(columns: (12mm,1fr),align: horizon,
          text(fill: muted, size: 10.1pt)[#unit-id(c).#(j + 1)], active(sec, name))
      }))
  ]
}
#let roadmap() = {
  // 分部过长时可用 (分部号, 首章序号, 末章序号) 把它分排到相邻两页。
  let groups = sheets.map(sheet => sheet.map(item => {
    let split = type(item) == array
    let p = if split { item.first() } else { item }
    let group = chapters.filter(c => c.part == p - 1)
    if split { group = group.slice(item.at(1) - 1, item.at(2)) }
    (part: p, items: group, continuation: split and item.at(1) > 1)
  }))
  assert(groups.flatten().map(g => g.items).flatten() == chapters,
    message: "sheets 须按顺序覆盖所有章，每章恰好一次")
  for (n, sheet) in groups.enumerate() {
    leaf()
    if n == 0 {
      marker([全书规划], "plan", listed: false)
    }
    set par(first-line-indent: 0pt)
    for (j, section) in sheet.enumerate() {
      let p = section.part
      let part = plan.at(p - 1)
      if j > 0 { v(1fr) }
      if not section.continuation { marker(part.title, "plan:" + str(p), level: 2, listed: false) }
      block(width: 100%, above: 0pt, below: 7pt, sticky: true)[
        #grid(columns: (auto,1fr,auto), column-gutter: 4mm, align: horizon,
          text(size: 21pt, fill: primary)[#part-id(p)],
          sans-text(size: 16.2pt)[#part-title(p)#if section.continuation [（续）]],
          eyebrow[全书规划])
        #v(3mm)
        #hairline(stroke: .65pt + primary)
        #v(3mm)
        #small[#part.lead]
      ]
      let group = section.items
      for (k,c) in group.enumerate() {
        if k > 0 { v(1fr) }
        unit(c)
      }
    }
    v(.45fr)
  }
}
#let part-page(i) = {
  set par(first-line-indent:0pt)
  let part = plan.at(i)
  leaf()
  marker(if is-app(i) {part.title} else {[第#numbering("一",i + 1)部　#part.title]}, "part:" + str(i+1))
  v(14mm)
  text(size: 46pt, fill: primary)[#part-id(i+1)]
  v(5mm)
  sans-text(size: 25pt)[#part.title]
  v(8mm)
  part.lead
  v(1fr)
  hairline()
  for c in chapters.filter(c => c.part == i) {
    block(width: 100%, above: 10pt)[
      #text(fill: primary)[#unit-id(c)]　#context {
        let id = label("ch:" + c.id)
        if query(id).len() > 0 {
          link(id)[#c.title #h(1fr) #folio(query(id).first().location())]
        } else { text(fill: muted, c.title) }
      }
    ]
  }
}
#let publish(ready) = {
  for id in ready.keys() { assert(info(id) != none, message: "outline.typ 中找不到 " + id) }
  let part = none
  for c in chapters {
    if c.id in ready {
      if part != c.part { part-page(c.part); part = c.part }
      start-chapter(c.number, id: c.id)
      chapter-id.update(unit-id(c))
      marker(c.title, "ch:" + c.id)
      prose(ready.at(c.id))
    }
  }
}
#let appendix(title, body, n: 1) = {
  start-chapter(n)
  let letter = numbering("A", n)
  chapter-id.update(letter)
  marker([附录 #letter　#title], "appendix:" + letter)
  page-title(title, [APPENDIX　#letter])
  set heading(numbering: "A.1")
  prose(body)
}
