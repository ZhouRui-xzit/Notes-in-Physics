#import "../template/lib.typ": eqfree
#import "../figures/plot.typ" as curve
#let value(x) = calc.round(x,digits:4)

#let plate-caption = [虚线为单位圆，反演将每个点送到同一条射线上。]
#let plot-caption = [四维标量两点函数的比值。圆点与方点对应距离加倍。]

#let reading = [
@fig:local 画的是反演，点离圆心越远，它的像就越靠近圆心。@fig:graph 另做一个较简单的试验，把两点的距离 $r$ 统一放大到 $lambda r$，读出相关函数的比值。设 $G (r)$ 正比于 $r^(-2 Delta)$，则放大一倍给出
#eqfree[$ (G (2r))/(G (r)) = 2^(-2 Delta)
      = cases(#value(curve.ratio(2,1)) quad & Delta=1 , #value(curve.ratio(2,2)) quad & Delta=2 .) $]
两条线在 $lambda=1$ 处都从一出发。只须再读一个点，例如横坐标二处的圆点与方点，就能把这两个指数区别开来。

两次测量若使用同一把标尺，未知的整体倍数在相除时自动消去。这个检验只能确定距离的幂次。要判断反演下如何变化，还得追踪两个点各自的位置 @tasi @rychkov。
]
