#import "../template/lib.typ": eqfree
#import "../figures/plot.typ" as curve
#let value(x) = calc.round(x,digits:4)

#let plate-caption = [左侧一根弦的两端都落在上面那张膜上，另一根跨过间距 $d$。右侧两只钟对同一段信号计时，示例中 $Delta t=2 Delta tau$。]
#let plot-caption = [远处能量与静止的当地观察者测得的能量之比。虚线只在左端近似成立。]

#let reading = [
@fig:local 右侧让两只钟记录同一串信号。经过相同数目的周期，若远处用的时间是当地的两倍，远处测得的频率就是当地的一半。把 @fig:graph 的能量比记作 $w$，由 $E=h nu$ 得
#eqfree[$ w = E_infinity/E_"loc" = (Delta tau)/(Delta t)
             = x/(1+x^4)^(1 slash 4) , quad w (1) = 2^(-1/4) approx #value(curve.redshift(1)) . $]
示意图中的钟放在什么地方？在纵坐标 $1 slash 2$ 处作水平线，与实线相交。

从交点向下读，横坐标略大于 $0.5$。直接把上式取四次方，得到 $16x^4=1+x^4$，所以 $x=15^(-1 slash 4) approx 0.508$。低能极限的提出见 @malda，两种低能描述的比较见 @review。
]
