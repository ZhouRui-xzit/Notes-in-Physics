#import "../template/lib.typ": eqfree
#import "../figures/plot.typ" as curve
#let value(x) = calc.round(x,digits:4)

#let plate-caption = [右图的变形作了放大，水平向右为径向外侧。虚线圆保留初始尺寸。]
#let plot-caption = [有限间距下两种分量的偏差。原点处的值按极限补入。]

#let reading = [
@fig:local 的右图把形变放大了。要使这幅图能代表中心附近的潮汐效应，邻近小球的初始间距 $ell$ 应比到引力中心的距离 $r$ 小得多。取 $q=ell slash r=0.1$，在 @fig:graph 上读数，
#eqfree[$ R_"径" = (2+q)/(2(1+q)^2) approx #value(curve.radial(.1)), quad
          R_"横" = 1/(1+q^2)^(3 slash 2) approx #value(curve.transverse(.1)) . $]
与线性估计相比，精确的径向分量约小 $13%$，横向分量只小约 $1.5%$。

两条曲线在原点都趋近一，斜率却不同。径向比值一开始就含有正比于 $q$ 的修正，横向比值只含 $q$ 的偶次幂。缩小测量装置时，横向的偏差消失得更快。相邻轨迹的偏离见 @tong 与 @mtw。
]
