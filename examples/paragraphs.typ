#import "../template/lib.typ": *

#leaf()
#topic[行间公式与中文段落] <sec:paragraphs>

这个段落紧跟节标题，首行仍空两字。各例的短线恰好长两个汉字。公式之后若接写原段，首字与短线左端对齐。若另起一段，首字则与右端对齐。

#let source(label, code) = block(width:100%,above:19pt,below:12pt,sticky:true)[
  #set par(first-line-indent:0pt,justify:false)
  #hairline()
  #v(3mm)
  #sans-text(size:11.6pt,fill:primary)[#label]
  #v(2.5mm)
  #block(width:100%,inset:(x:10pt,y:7pt),fill:fog.lighten(52%))[
    #show raw: set text(font:("DejaVu Sans Mono",serif,sans),size:10pt,fill:muted)
    #set par(leading:.5em,spacing:.5em,first-line-indent:0pt)
    #raw(code,block:true)
  ]
  #v(2pt)
  #line(length:2em,stroke:.85pt+accent)
]

#source([一　句子尚未结束，下一行接着写],
  "小球沿直线做匀速运动，位移满足\n$ x = v t , $ <eq:example-x>\n其中时间从出发时算起。")
小球沿直线做匀速运动，位移满足
$ x = v t , $ <eq:example-x>
其中时间从出发时算起。

#source([二　句号结束这一句，下一句仍属原段],
  "再过同样长的时间，总位移满足\n$ x_2 = 2 v t . $\n这时位移恰好加倍。")
再过同样长的时间，总位移满足
$ x_2 = 2 v t . $
这时位移恰好加倍。

#source([三　公式之后留一空行，下一段空两字],
  "若小球随后以相反的速度走回原处，往返的总位移为\n$ x_3 = 2 v t - 2 v t = 0 . $\n\n路程却是正数。")
若小球随后以相反的速度走回原处，往返的总位移为
$ x_3 = 2 v t - 2 v t = 0 . $

路程却是正数。若 $v>0$ 且 $t>0$，由 @eq:example-x 可得这次往返的路程为 $4 v t$。在源码中，空行决定是否另起一段。公式的标签只负责引用。

#note[不编号的公式也按空行分段。需要手动指定时，可用 #raw("#resume[接写]") 或 #raw("#new-par[新段]")。]
