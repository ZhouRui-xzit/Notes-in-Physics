#import "../template/lib.typ": eqfree
#import "../figures/plot.typ" as curve
#let value(x) = calc.round(x,digits:4)

#let plate-caption = [左图为运动光钟去程的光路。中图和右图的两条折线路径有相同的起点和终点。越接近光速，旅行钟记录的固有时越短。]
#let plot-caption = [保留静能作纵轴单位，低速区内三种动能曲线贴合。]

#let reading = [
@fig:local 右图中，光钟以 $v=4c slash 5$ 离开，再以同样的速率返回。钟上走过的时间是出发地两次读数之差的 $3 slash 5$。取其倒数，便得到计算动能所需的因子 $5 slash 3$。所以在 @fig:graph 的右端，
#eqfree[$ K / (m c^2) = 5/3 - 1 = 2/3 , quad
          K_2 / (m c^2) = #value(curve.quadratic(.8)), quad
          K_4 / (m c^2) = #value(curve.quartic(.8)) . $]
下标标明把速度的幂保留到哪一项。加上四次项，估计值上升了，离精确值仍有一段距离。

若把速度降到 $0.1c$，只取二次项给出 $0.005$，精确值约为 $0.00504$。在同一张图上，两条线在这里几乎看不出差别。光钟和能量的讨论可参看 @tong 与 @ll。
]
