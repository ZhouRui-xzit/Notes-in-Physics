// 中文段落在排入页面之前按源码划分。行间式会打断 Typst 的自然段，
// 因而默认每个新段空两字，只有在同一段内接写公式时才取消缩进。
#let prose-indent = (amount: 2em, all: true)
#let resume(body) = par(first-line-indent: 0pt, body)
#let new-par(body) = par(first-line-indent: prose-indent, body)

// include、section、局部 set、show 都可能在段落外再包一层。
// 只展开无标签的序列与样式，保留公式、交叉引用及图表原有的标签。
#let sequence-kind = [].func()
#let style-kind = [#set text(size: 12pt); x].func()
#let flow-nodes(body) = {
  if not body.has("label") {
    if body.func() == sequence-kind {
      let nodes = ()
      for child in body.children { nodes += flow-nodes(child) }
      return nodes
    }
    if body.func() == style-kind {
      return flow-nodes(body.child).map(pair =>
        (pair.first(), style-kind(pair.last(), body.styles)))
    }
  }
  ((body,body),)
}
// 有人把标签放在 #eqfree[...] 本身上，也有人单独给公式加对齐或色彩。
// 保留原来的外层元素。只有包装中只含一条行间式时才把它当成公式。
#let display-math(el) = {
  let kind = el.func()
  if kind == math.equation { return el.at("block", default: false) }
  if kind == style-kind { return display-math(el.child) }
  if kind in (align, block) {
    let item = el.at("body", default: none)
    return type(item) == content and display-math(item)
  }
  if kind == sequence-kind {
    let items = el.children.filter(x => x.func() != [ ].func())
    return items.len() == 1 and display-math(items.first())
  }
  false
}

#let prose(body) = {
  if body.func() not in (sequence-kind,style-kind) { return body }
  let result = ()
  let tail = ()
  let pending = false
  for (el, painted) in flow-nodes(body) {
    let kind = el.func()
    let display = display-math(el)
    let boundary = display or kind in (parbreak, par, block, heading, figure, pagebreak,
      colbreak, list, enum, terms, list.item, enum.item, terms.item, v, place, grid, table,
      align, pad, stack, columns) or (kind in (quote,raw) and el.at("block", default: false))
    if boundary {
      if tail.len() > 0 {
        result.push(resume(tail.join()))
        tail = ()
      }
      result.push(painted)
      pending = display
    } else if pending {
      // 标签及源码换行常留下空格，不能把这些空格当成一段。
      if tail.len() > 0 or kind != [ ].func() { tail.push(painted) }
    } else { result.push(painted) }
  }
  if tail.len() > 0 { result.push(resume(tail.join())) }
  result.join(default: [])
}
