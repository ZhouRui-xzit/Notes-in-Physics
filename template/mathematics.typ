#import "base.typ": *
#let math-style(doc) = {
  set math.equation(numbering: tag, supplement: [式])
  show math.equation.where(block: true): set block(above: 1.02em, below: 1.02em)
  // 短行内式整体换行，长式仍可由排版引擎在运算符处分行。
  show math.equation.where(block: false): it => context {
    if measure(it).width <= 9 * text.size { box(it) } else { it }
  }
  // 编号按目标位置解析。跨章引用亦使用目标章号。
  show ref: it => context {
    let el = it.element
    set text(fill: primary)
    if el == none or it.form == "page" or it.supplement != auto {
      it
    } else if el.func() == math.equation or el.func() == figure {
      let loc = el.location()
      let eq = el.func() == math.equation
      let n = if eq { counter(math.equation).at(loc).first() } else { el.counter.at(loc).first() }
      let id = [#chapter-id.at(loc).#n]
      link(loc, if eq { [式~(#id)] } else { [#el.supplement~#id] })
    } else { it }
  }
  doc
}
