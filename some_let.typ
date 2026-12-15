#import "theme.typ": *

#import "@preview/hydra:0.6.3": * // 页眉

#import "@preview/physica:0.9.8": * // 物理符号库
#import "@preview/ytableausp:0.1.0": * // Young tableaux

#import "@preview/cetz:0.5.3" as cetz: canvas, draw // 示意图
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge // 避免导出旧版 CeTZ 的 draw
#import "@preview/lilaq:0.6.0" as lq // 科学绘图

#import "@preview/showybox:2.0.4": showybox // 美观的盒子环境
#import "@preview/theorion:0.6.0": make-frame, set-theorion-numbering

#let minical(it) = {
  show math.equation: set text(font: math-font)
  box(text(stylistic-set: 2, $cal(it)$))
}

#let stand(body) = {
  emph(body)
}

#let bf(body) = {
  vb(math.upright(body))
}

#let slashed(body) = {
  math.cancel(body, angle: 30deg)
}

// Theorion 负责计数和引用，模板单独绘制定理和题目的标题。
#let colored-theorem-render(colors, question: false) = {
  let render(prefix: none, title: "", full-title: auto, body) = {
    let named = title != "" and title != [] and title != [#""]
    let badge = text(font: display-font, weight: "semibold", size: 10.5pt)[#prefix]
    let caption = text(font: heading-font, weight: "bold", size: 11.5pt, fill: colors.title)[#title]
    set par(first-line-indent: 0pt)
    if question and named {
      // 标题跟随第一段，长题跨页只延续左侧的细线。
      block(
        width: 100%, breakable: true, above: 12pt, below: 10pt,
        stroke: (left: 0.9pt + colors.line.lighten(50%)),
        [
          #block(
            width: 100%, sticky: true, breakable: false, below: 8pt, fill: colors.fill,
            grid(
              columns: (auto, 1fr), align: horizon, column-gutter: 11pt,
              block(
                fill: colors.title, inset: (x: 11pt, y: 7.5pt),
                text(fill: white, badge),
              ),
              pad(right: 10pt, caption),
            ),
          )
          #block(width: 100%, breakable: true, inset: (left: 11pt, bottom: 3pt), body)
        ],
      )
    } else {
      block(
        width: 100%, breakable: true, above: 8pt, below: 8pt,
        inset: (x: 11pt, y: 8pt), fill: colors.fill,
        stroke: (left: 2pt + colors.line),
        if named {
          block(width: 100%, sticky: true, breakable: false, below: 8pt, grid(
            columns: (auto, auto, 1fr), column-gutter: 10pt, align: horizon,
            text(fill: colors.title, badge),
            line(angle: 90deg, length: 11pt, stroke: 0.75pt + colors.line),
            caption,
          ))
          body
        } else {
          [#box(text(fill: colors.title, badge))#h(1em)#body]
        },
      )
    }
  }
  render
}

#let (
  proposition-counter,
  proposition-box,
  proposition,
  show-proposition,
) = make-frame(
  "proposition",
  "命题",
  inherited-levels: 1,
  render: colored-theorem-render(theorem-colors.proposition),
)

#let (
  definition-counter,
  definition-box,
  definition,
  show-definition,
) = make-frame(
  "definition",
  "定义",
  inherited-levels: 1,
  render: colored-theorem-render(theorem-colors.definition),
)

#let (
  example-counter,
  example-box,
  example,
  show-example,
) = make-frame(
  "example",
  "例",
  inherited-levels: 1,
  render: colored-theorem-render(theorem-colors.example),
)

#let (
  exercise-counter,
  exercise-box,
  exercise-frame,
  show-exercise,
) = make-frame(
  "exercise",
  "练习",
  inherited-levels: 1,
  render: colored-theorem-render(theorem-colors.exercise, question: true),
)

#let (
  problem-counter,
  problem-box,
  problem-frame,
  show-problem,
) = make-frame(
  "problem",
  "习题",
  inherited-levels: 1,
  render: colored-theorem-render(theorem-colors.problem, question: true),
)

// 只启用上面的彩色环境，不让 Theorion 接管 remark/proof/solution。
#let show-colored-theorems(body) = {
  show: show-proposition
  show: show-definition
  show: show-example
  show: show-problem
  show: show-exercise
  body
}

// 兼容原来的短名称和 label 参数；新正文也可以直接使用完整名称。
#let legacy-theorem(frame, title: "", label: none, body) = {
  let item = frame(title: title, body)
  if label == none { item } else { [#item #label] }
}

#let prop(title: "", label: none, body) = legacy-theorem(
  proposition,
  title: title,
  label: label,
  body,
)
#let def(title: "", label: none, body) = legacy-theorem(
  definition,
  title: title,
  label: label,
  body,
)
#let exm(title: "", label: none, body) = legacy-theorem(
  example,
  title: title,
  label: label,
  body,
)

// 公式编号保持完整，行间公式的字号单独由 lib.typ 调整。
#let equation-tag(pattern, ..nums) = [#box(numbering(pattern, ..nums))<qft-tag>]

// 两类题目分别按章计数；紧随其后的解答继承题型、题号和公式序列。
// 保存正文公式计数，避免题目及解答影响正文编号。
#let active-question = state("qft-active-question", none)
#let question-equations(kind: none, body) = context {
  let outer-count = counter(math.equation).get()
  let question = if kind == none { active-question.get() } else {
    let prefix = if kind == "exercise" {
      (exercise-counter.get)()
    } else {
      (problem-counter.get)()
    }
    let marker = if kind == "exercise" { "练" } else { "习" }
    let pattern = "(" + marker + if appendix-mode.get() { " A.1–1)" } else { " 1.1–1)" }
    (prefix: prefix, pattern: pattern, count: (0,))
  }
  if question == none {
    body
  } else {
    set math.equation(numbering: n => equation-tag(question.pattern, ..question.prefix, n))
    counter(math.equation).update(question.count)
    body
    context {
      active-question.update((..question, count: counter(math.equation).get()))
      counter(math.equation).update(outer-count)
    }
  }
}
#let problem(title: "", label: none, body) = legacy-theorem(
  problem-frame,
  title: title,
  label: label,
  question-equations(kind: "problem", body),
)
#let prob = problem
#let exercise(title: "", label: none, body) = legacy-theorem(
  exercise-frame,
  title: title,
  label: label,
  question-equations(kind: "exercise", body),
)
#let exc = exercise

#let remark(title: "注", body) = context {
  let c = theorem-colors.example
  set par(first-line-indent: 0pt)
  block(
    width: 100%, breakable: true, fill: c.fill, inset: (x: 11pt, y: 8pt),
    stroke: (left: 1.8pt + c.line),
    [#text(font: heading-font, weight: "bold", fill: c.title)[#title]#h(0.8em)#body],
  )
}

#let qed-environment(title, body) = context {
  let p = active-palette.get()
  set par(first-line-indent: 0pt)
  block(
    width: 100%, breakable: true, inset: (left: 11pt),
    stroke: (left: 0.9pt + p.rule),
    [
      #text(font: heading-font, weight: "bold", fill: p.accent)[#title]#h(0.8em)#body
      #h(1fr)#box(text(fill: p.accent)[$qed$])
    ],
  )
}

#let proof(title: "证明", body) = qed-environment(title, body)
#let solution(title: "解", body) = qed-environment(title, question-equations(body))
#let sol = solution

// 附录环境
#let appendix(body) = {
  appendix-mode.update(true)
  set heading(numbering: "A.1.", supplement: [Appendix])
  counter(heading).update(0)
  set-theorion-numbering("A.1")
  set figure(numbering: (..nums) => {
    numbering("(A.1)", counter(heading).get().first(), ..nums)
  })
  // Section headings reset equations: include the section to keep labels unique.
  set math.equation(numbering: n => {
    let count = counter(heading).get()
    equation-tag("(A.1.1)", count.first(), count.at(1, default: 0), n)
  })
  body
  appendix-mode.update(false)
}
