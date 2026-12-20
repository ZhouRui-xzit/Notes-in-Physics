#import "base.typ": *
#import "cover.typ": *
#import "headings.typ": *
#import "environments.typ": *
#import "figures.typ": *
#import "mathematics.typ": *

#let running = context {
  let p = here().page()
  let odd = calc.odd(p)
  let heads = query(heading.where(level: 1)).filter(h => h.location().page() <= p)
  // 章首页和书前单页已有完整标题。普通跨页左列书名，右列本章章名。
  if p > 4 and heads.len() > 0 and heads.last().location().page() < p and heads.last().at("label", default: none) != <plan> {
    let last = heads.last()
    let title = if not odd { book.title } else if last.has("label") and last.label == <intro> {
      [导论　#last.body]
    } else { last.body }
    let home = if query(<contents>).len() > 0 {<contents>} else {last.location()}
    set text(size: 9.2pt, font: title-font, weight: 430, fill: muted)
    set par(first-line-indent: 0pt)
    align(if odd {right} else {left})[
      #if odd {
        link(last.location(), title)
      } else {
        link(home)[#text(size: 9.5pt, fill: primary)[#book.volume]　#title]
      }
    ]
  }
}
#let foot = context {
  let p = here().page()
  let odd = calc.odd(p)
  if p > 1 {
    let n = text(size: 11.5pt, fill: primary)[#counter(page).display("1")]
    align(if odd {right} else {left}, if query(<contents>).len() > 0 {link(<contents>, n)} else {n})
  }
}
#let edition(doc, sample: false) = {
  set document(title: if sample {full-title + " · 排版样张"} else {full-title},
    author: if book.author == "" {()} else {book.author}, date: none)
  set page(width: page-width, height: page-height,
    margin: (inside: 22mm, outside: 18mm, top: 20mm, bottom: 19mm),
    header: if sample {
      context align(if calc.odd(here().page()) {right} else {left}, eyebrow[排版样张　 /　#book.volume])
    } else { running },
    footer: if sample {
      context align(if calc.odd(here().page()) {right} else {left}, text(size: 11.5pt, fill: primary, counter(page).display()))
    } else { foot },
    header-ascent: 38%, footer-descent: 38%, numbering: "1")
  set text(fill: ink)
  show: typeset
  show: titles
  show: math-style
  show: figure-style
  show: environments
  doc
}
#let frontmatter() = {
  cover()
  titlepage()
  guide()
  contents()
  roadmap()
}

#let index-list() = context {
  let all = query(metadata).filter(el => type(el.value) == dictionary and el.value.at("type",default: none) == "entry")
  let words = all.map(el => el.value.term).dedup()
  if words.len() > 0 {
    marker([主题索引], "index")
    page-title([主题索引], [INDEX])
    set text(size: 11.2pt)
    set par(first-line-indent: 0pt)
    grid(columns: (1fr,1fr), column-gutter: 9mm, row-gutter: 11pt,
      ..words.map(word => {
        let items = all.filter(el => el.value.term == word)
        let pages = (:)
        for el in items { pages.insert(str(folio(el.location())), el.location()) }
        [#link(items.first().location(), word) #h(1fr)#text(fill:primary)[#pages.pairs().map(((p,loc)) => link(loc,p)).join([，])]]
      }))
  }
}
#let solution(problem, body) = metadata((type: "answer", problem: problem, body: body))
#let exercises-key() = context {
  let entries = query(metadata).filter(el => type(el.value) == dictionary and el.value.at("type",default:none) == "answer")
  if entries.len() > 0 {
    marker([习题简答], "answers")
    page-title([习题简答], [ANSWERS])
    set par(first-line-indent:0pt,leading:.82em)
    for el in entries {
      let dest = el.value.problem
      let found = query(dest)
      assert(found.len()==1 and found.first().func()==figure and found.first().kind=="problem",
        message:"简答需对应唯一的习题标签 " + str(dest))
      let key=label("answer-"+str(dest))
      block(width:100%,above:12pt,below:10pt)[
        #metadata("answer-start")#key
        #grid(columns:(27mm,1fr),align:top,
          sans-text(size:11.3pt,fill:primary,ref(dest)),
          text(size:11.6pt,el.value.body))
      ]
    }
    v(.7fr)
  }
}
#let endmatter() = {
  leaf()
  exercises-key()
  marker([参考文献], "sources")
  page-title([参考文献], [REFERENCES])
  set par(first-line-indent: 0pt, justify: false, leading: .7em, spacing: .78em)
  set text(size: 11.4pt)
  bibliography("../references.bib", title: none, style: "ieee")
  v(5mm)
  column-label[延伸阅读]
  block(width:100%)[
    #set par(first-line-indent:prose-indent)
    #prose(book.after)#parbreak()
  ]
  v(.8fr)
  index-list()
  v(.28fr)
}
