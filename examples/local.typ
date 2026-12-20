#import "../template/lib.typ": eqfree
#import "../figures/plot.typ" as curve
#let value(x) = calc.round(x,digits:4)

#let plate-caption = [保持坐标轴不动。主动平移与自由演化使初态中心抵达同一点，宽度不同。]
#let plot-caption = [在随波包移动的参考坐标中，曲线下的总面积保持为 1。]

#let reading = [
@fig:local 中，平移后的波包和自由演化后的波包有同一个中心。让标尺跟着中心走，再比较峰高。取 $s=t slash t_0$，记 @fig:graph 中 $u=0$ 处的纵坐标为 $H (s)$，则
#eqfree[$ H (s) = 1/sqrt(2 pi (1+s^2)), quad
          H (0) approx #value(curve.density(0,0)), quad H (2) approx #value(curve.density(0,2)) . $]
在 $2 t_0$ 时，峰高降到起初的 $1 slash sqrt(5)$，宽度却增至原来的 $sqrt(5)$ 倍。两个因子相乘恰好为一。

若有粒子离开探测范围，单看峰高也会发现下降。因此还要比较整条曲线下的面积。自由演化时，把探测范围扩展到整个实轴，三条曲线的面积都等于一。高斯波包的演化见 @shankar，平移与时间演化的关系见 @hall 和 @weinberg。
]
