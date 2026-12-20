#import "../template/lib.typ": eqfree
#import "../figures/plot.typ" as curve
#let value(x) = calc.round(x,digits:4)

#let plate-caption = [沿正向分别绕行两个圆。左圆包围挖去的点，右圆不包围。]
#let plot-caption = [累计转角和方向角在前半周重合。实心点表示半周处的取值，空心点表示右极限。]

#let reading = [
@fig:local 中的两个圆都从各自最右端出发。先看左圆。走到负横轴时，@fig:graph 的两条线还在同一点。设 $t$ 为累计转角，方向角 $theta$ 限制在 $(-pi,pi]$ 内。在半周的前后各读一次，
#eqfree[$ theta(0.99 pi) = #value(curve.principal(.99)) pi , quad
          theta(pi) = pi , quad theta(1.01 pi) = #value(curve.principal(1.01)) pi . $]
指针只向前转了 $0.02 pi$。若把方向角的末值减去初值，却得到 $-1.98 pi$。加上 $2 pi$ 就对了。

沿右圆走时，指针始终指向右半平面。它会先朝一个方向转，再朝相反的方向转。回到出发点，累计转角为零。这一区别也可以直接用环路积分算出 @eliashberg @bott。
]
