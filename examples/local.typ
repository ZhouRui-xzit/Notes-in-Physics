#import "../template/lib.typ": eqfree
#import "../figures/plot.typ" as curve
#let value(x) = calc.round(x,digits:4)

#let plate-caption = [两端固定，令两个候选弦形的峰高相等。]
#let plot-caption = [以弦长和初始峰高无量纲化。折线与第 1、3、9 模截断作比较。]

#let reading = [
@fig:local 的两个峰都在正中。若只检验这一个点，取同样的峰高就够了。@fig:graph 的三条近似曲线却都低了一点。记第 $N$ 模截断在中点的高度与原峰高之比为 $H_N$。从第一项算起，非零项在中点全取正号，
#eqfree[$ H_1=8/pi^2 approx #value(curve.approx(.5,1)), quad
          H_3=8/pi^2 (1+1/9) approx #value(curve.approx(.5,3)), quad
          H_9 approx #value(curve.approx(.5,9)) . $]
每加一项，中点就升高一点。这里的 $N=9$ 表示已经计入第九模，由于偶数模没有贡献，实际只用了五项。

把误差限订为峰高的百分之一。第九模截断已经能使整根弦的均方根误差达标，但在中点还差约百分之四。传感器只装在中点时，第一种检验就不能代替第二种。振动弦的例子见 @pluck，正交展开见 @fourier。
]
