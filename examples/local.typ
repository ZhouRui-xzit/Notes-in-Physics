#import "../template/lib.typ": eqfree
#import "../figures/plot.typ" as curve

#let plate-caption = [等宽分割中的下和与上和。深色部分在曲线下方。]
#let plot-caption = [横轴为分段数。圆点标下和，方点标上和，点线为共同极限。]

#let reading = [
@fig:local 把时间等分。按每格左端或右端的速度估计路程，结果相差多少？如 @fig:graph 所示，先把时间 $T$ 分成两格。速度与时间的平方成正比，三个端点的速度依次为 $0,V slash 4,V$，于是
#eqfree[$ s_"下" / (V T) = (0+1/4)/2 = #curve.lower(2), quad
          s_"上" / (V T) = (1/4+1)/2 = #curve.upper(2) . $]
两点相距正好 $1 slash 2$。这里量出的是两种算法的差，还没有算出其中任何一种算法的误差。

把两格改为 $N$ 格，内部分点的速度在上下两次计算中各出现一次。相减之后，只剩末速和初速的差乘以格宽 $T slash N$。所以把格数加倍，图中上下两点的距离也就减半。上下和的构造见 @lebl，连续函数的可积性见 @mit。
]
