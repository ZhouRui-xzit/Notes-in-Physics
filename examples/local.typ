#import "../template/lib.typ": eqfree
#import "../figures/plot.typ" as curve
#let value(x) = calc.round(x,digits:4)

#let plate-caption = [导热壁两边各有二十个单元，实心点表示占据高能级。]
#let plot-caption = [共有十二份激发能，方点表示两侧各分到六份的概率。]

#let reading = [
@fig:local 画出左侧有八份激发、右侧有四份的一种排法。@fig:graph 中横坐标为八的点，要把所有给出这个读数的排法都算进去。左边在二十个位置里挑八个，右边挑四个，因而
#eqfree[$ P (8) = (binom(20,8) binom(20,4))/binom(40,12) approx #value(curve.prob(8)), quad
          P (6) = binom(20,6)^2/binom(40,12) approx #value(curve.prob(6)) . $]
两边各六份的确最常见。不过把这个点单独取出来，所占的概率还不到三成。

交换左右两侧，排法总数不变，因此 $P (4)=P (8)$。把图上的十三个概率相加也应恰好为一。前者检查对称性，后者检查归一化。两能级计数见 @schroeder，熵与平衡见 @callen。
]
