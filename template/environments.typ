#import "base.typ": *
// 利用原生 figure 提供计数和引用，正文允许自然跨页。
#let statement(kind, title, body, category: "statement") = figure(
  kind: category, supplement: kind, outlined: false, numbering: num,
  caption: title, body,
)
#let definition = statement.with([定义])
#let theorem = statement.with([定理])
#let lemma = statement.with([引理])
#let proposition = statement.with([命题])
#let corollary = statement.with([推论])
#let postulate = statement.with([公设])
#let principle = statement.with([原理])
#let example = statement.with([例])
#let exercise = statement.with([习题], category: "problem")
// 若以公式收束证明，证毕号跟在最后的算式内，避免另占一行或单独翻页。
// 重建末式时保留标签、局部样式和编号设置，其他正文不变。
#let proof-end(body, mark) = {
  let kind = body.func()
  let result = if kind == sequence-kind {
    let items = body.children
    while items.len() > 0 and items.last().func() in ([ ].func(), parbreak) {
      let _ = items.pop()
    }
    if items.len() == 0 { return mark }
    let last = items.pop()
    items.join(default: []) + proof-end(last, mark)
  } else if kind == style-kind {
    style-kind(proof-end(body.child, mark), body.styles)
  } else if display-math(body) {
    let args = body.fields()
    let _ = args.remove("label", default: none)
    let inside = args.remove("body")
    if kind == math.equation {
      math.equation(..args, inside + [#h(.9em)#mark])
    } else if kind == align {
      align(args.alignment, proof-end(inside, mark))
    } else {
      block(..args, proof-end(inside, mark))
    }
  } else {
    return body + [#h(1fr)#mark]
  }
  if body.has("label") { [#result#(body.label)] } else { result }
}
#let proof(body) = block(width: 100%, above: 9pt, below: 10pt, breakable: true)[
  #set par(first-line-indent: prose-indent)
  #let qed = box(stroke: .6pt + primary, width: .58em, height: .58em)
  #prose([#sans-text(size: 11pt)[证明] #h(.5em)] + proof-end(body, qed))#parbreak()
]
#let note(body) = block(width: 100%, above: 11pt, below: 10pt, breakable: true)[
  #set par(first-line-indent: prose-indent)
  #prose([#sans-text(size: 11pt, fill: accent)[注]　] + body)#parbreak()
]
#let summary(body) = block(width: 100%, above: 15pt, below: 11pt, stroke: (top: rule), inset: (top: 10pt))[
  #set par(first-line-indent: prose-indent)
  #prose([#sans-text(size: 11.5pt, fill: primary)[小结]　] + body)#parbreak()
]
#let problems() = block(above: 17pt, below: 10pt, width: 100%, sticky: true, stroke: (top: rule), inset: (top: 10pt))[
  #set par(first-line-indent:0pt)
  #sans-text(size: 13.5pt)[习题]
]
#let hint(t) = block(width: 100%, above: 8pt, below: 12pt)[
  #small[#sans-text(size: 10.2pt, fill: primary)[提示]　#t]
]
// 将编号、标题和返答链接放在同一个不可分割的标题行内。
// 标题与正文第一行同页，长题、长证明仍可自然分页。
#let statement-body(it) = context {
  let n = it.counter.at(it.location()).first()
  let title = it.caption.body
  let dest = if it.kind == "problem" and it.has("label") { label("answer-" + str(it.label)) }
  let answer = if dest != none and query(dest).len() == 1 {
    link(dest, sans-text(size: 10pt, fill: primary)[核对简答])
  }
  set align(left)
  set par(first-line-indent: 0pt, spacing: leading)
  block(width: 100%, sticky: true, breakable: false, below: 9pt)[
    #grid(columns: (auto,1fr,auto), align: horizon, column-gutter: .9em,
      sans-text(size: 11.6pt, fill: primary)[#it.supplement~#num(n)],
      sans-text(size: 11.8pt, title),
      if answer == none { [] } else { answer },
    )
  ]
  set par(first-line-indent: prose-indent)
  prose(it.body)
  parbreak()
}
#let environments(doc) = {
  show figure.where(kind: "statement"): it => block(
    width: 100%, above: 15pt, below: 13pt, breakable: true, inset: (left: 11pt),
    stroke: (left: .95pt + secondary), statement-body(it))
  show figure.where(kind: "problem"): it => block(
    width: 100%, above: 15pt, below: 8pt, breakable: true, statement-body(it))
  doc
}
