// 同文试印。由 tools/trials.py 将初轮振动弦导论接在这份排版试验之后。
#import "@preview/physica:0.9.8": dv, pdv, dd
#import "../books/MMP-II/template/theme.typ": *
#import "../books/MMP-II/template/paragraphs.typ": prose, prose-indent
#import "../books/MMP-II/figures/cover.typ": engraving
#import "../books/MMP-II/figures/geometry.typ": geometry
#import "../books/MMP-II/figures/plot.typ": graph

#let id = sys.inputs.at("trial", default:"A")
#let a = id == "A"
#let b = id == "B"
#let song = ("Libertinus Serif", "SimSun")
#let gothic = ("Libertinus Serif", "Noto Sans SC")
#let alt = ("New Computer Modern", "LXGW Neo ZhiSong", "SimSun")
#let hf = if a { song } else { gothic }
#let bf = if a { song } else if b { ("Cambria", "Noto Sans SC") } else { alt }
#let mf = if b { "Cambria Math" } else { "New Computer Modern Math" }
#let size = if a { 10.65pt } else if b { 10.1pt } else { 11pt }
#let gap = if a { .7em } else if b { .56em } else { .81em }
#let inside = if a { 24mm } else if b { 20mm } else { 25mm }
#let outside = if a { 21mm } else if b { 17mm } else { 30mm }
#let small(t) = text(font:gothic,size:8pt,fill:primary,tracking:.08em,t)
#let leaf() = pagebreak(weak:true)
#let opening(title) = {
  if a {
    align(center)[
      #v(6mm)
      #small[导　论]
      #v(4mm)
      #text(size:21pt,font:hf,fill:primary)[#title]
      #v(6mm)
    ]
  } else if b {
    block(stroke:(top:2pt+primary),inset:(top:3mm),width:100%)[
      #text(size:21pt,font:hf,weight:670)[#title]
      #h(1fr) #small[导论]
    ]
  } else {
    v(8mm)
    small[导论　/　P R O L O G U E]
    v(4mm)
    text(size:19pt,font:hf,weight:580)[#title]
    v(6mm)
  }
}
#let topic(title) = heading(level:2,title)
#let term(t) = text(fill:primary,t)
#let illustration(it,caption) = figure(it,caption:caption)
#let problems() = block(above:5mm)[*习题*]
#let exercise(t,q) = block(above:3mm)[*#t*　#q]
#let hint(t) = text(size:9pt,fill:muted)[提示　#t]
#set document(title:"试排 "+id,date:none)
#set text(font:bf, lang:"zh", region:"CN",fill:ink,size:size)
#show math.equation: set text(font: (mf, "SimSun"))
#set page(width:176mm,height:244mm,margin:0pt,fill:if b {white} else {paper})
#let title = [微积分与代数学]
#let eng = [Calculus and Algebra]
#let art(width) = context scale(x:width/measure(engraving()).width*100%,y:auto,reflow:true,engraving())
#if a {
  align(center)[
    #v(20mm)
    #small[理论物理笔记集　·　I.2]
    #v(17mm)
    #text(font:hf,size:15pt,tracking:.25em)[数学物理方法]
    #v(6mm)
    #text(font:hf,size:31pt,fill:primary,tracking:.04em)[#title]
    #v(4mm)
    #text(size:16pt,style:"italic")[#eng]
    #v(18mm)
    #art(143mm)
    #v(1fr)
    #small[NOTES IN THEORETICAL PHYSICS]
    #v(15mm)
  ]
} else if b {
  pad(x:17mm, y:16mm)[
    #small[理论物理笔记集] #h(1fr) #text(size:21pt,weight:"bold",fill:primary)[I.2]
    #line(length:100%,stroke:1.5pt+primary)
    #v(6mm)
    #text(font:hf,size:17pt,weight:520)[数学物理方法]\
    #text(font:hf,size:33pt,weight:760)[#title]
    #v(5mm)
    #text(size:19pt,fill:primary)[#eng]
    #v(20mm)
    #art(142mm)
    #v(1fr)
    #line(length:100%,stroke:.7pt+primary)
    #small[NOTES IN THEORETICAL PHYSICS]
  ]
} else {
  pad(x:20mm,y:18mm)[
    #small[理论物理笔记集] #h(1fr) #small[第一卷　第二分册]
    #v(16mm)
    #text(size:14pt,fill:primary,tracking:.16em)[数学物理方法]
    #v(4mm)
    #text(size:28pt,tracking:.02em)[#title]
    #v(2.5mm)
    #text(size:14pt,style:"italic")[#eng]
    #v(1fr)
    #align(center,art(136mm))
    #v(1fr)
    #text(size:24pt,fill:primary)[I.2] #h(1fr) #small[NOTES IN THEORETICAL PHYSICS]
  ]
}
#set page(fill:white,margin:(inside:inside,outside:outside,top:if b {18mm} else {23mm},bottom:if b {17mm} else {22mm}),
  header:context {
    let odd = calc.odd(here().page())
    let txt = if odd { [导论　 一根弦需要多少个坐标？] } else {[I.2　 微积分与代数学]}
    align(if a {center} else if odd {right} else {left},small(txt))
    if b {line(length:100%,stroke:rule)}
  },footer:context {
    align(if a {center} else if calc.odd(here().page()) {right} else {left},text(size:10pt)[#counter(page).display()])
  })
#set par(justify:true,first-line-indent:if b {0pt} else {prose-indent},leading:gap,spacing:if b {1em} else {gap})
#set heading(numbering:"1.1")
#show heading: it => block(above:if b {10pt} else {15pt},below:9pt,sticky:true)[
  #set par(first-line-indent:0pt)
  #text(font:hf,size:if b {15pt} else {13pt},weight:if a {400} else {600},fill:primary)[#if it.numbering != none [#context counter(heading).display(it.numbering)　]#it.body]
]
#set math.equation(numbering:"(1)",supplement:[式])
#show math.equation.where(block:true):set block(above:.85em, below:.85em)
#show figure: set text(size:9pt)
#show figure.caption: set text(size:8.8pt,fill:muted)
#show figure.caption: set par(leading:.55em,first-line-indent:0pt)
#show ref: set text(fill:primary)
#counter(heading).update(0)
#show: prose
