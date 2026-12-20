#import "../template/lib.typ": eqfree
#import "../figures/plot.typ" as curve
#let value(x) = calc.round(x,digits:4)

#let plate-caption = [一快一慢的两根指针都从右方出发。看中间一列，快针转过了慢针的四倍角度，两根针正好反向。]
#let plot-caption = [横坐标为试探能量与低能级的比值。右端点按极限补入，标明低能级的权重。]

#let reading = [
@fig:local 的慢针代表能量 $epsilon$，快针代表 $4 epsilon$。若只想知道慢针所占的权重 $Z$，读数会受到快针的影响。令 $x=E slash epsilon$。在 @fig:graph 中取 $Z=0.8$，比较曲线的两端，
#eqfree[$ R (x) = Z + (1-Z)(x-1)/(x-4) , quad
          R (0) = #value(curve.reduced(0,.8)), quad R (1) = #value(curve.reduced(1,.8)) . $]
在左端多出来的 $0.05$ 正是快针的贡献。当 $x$ 趋近一时，分母 $x-4$ 仍远离零，分子却趋于零，故这个贡献消失。

如果两个能级相同，两根针始终同速。上述办法就只能得到两份权重之和。用这种办法单独测出一个权重，要求相应的能量能够分辨。相关函数和散射振幅之间的联系见 @corr 与 @lsz。
]
