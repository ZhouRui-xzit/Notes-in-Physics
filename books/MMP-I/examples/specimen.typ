#import "../template/lib.typ": *
#import "../figures/geometry.typ": geometry
#import "../figures/plot.typ": graph
#import "local.typ": plate-caption, plot-caption, reading
#show: edition.with(sample: true)
#show: prose

// 第一页采用本册的真实分部，后面的短章独立演示写法，均不进入正式正文。
#part-page(0)
#start-chapter(1)
#marker([怎样从观测中挑出一个方向], "ch:sample")
#topic[内积与最近点] <sec:project>

设 $x$ 是在两个通道中读出的实向量。#key[欧氏长度]若仪器只能沿着单位方向 $u$ 返回一个实数，怎样选择这个读数，才能使还原向量与输入尽可能接近？

#definition[残差][用 $a u$ 还原 $x$ 时，向量 $r=x-a u$ 称为#term[残差]。这里先用欧氏长度衡量误差。] <def:residual>

#lemma[直角分解][若 $u dot r = 0$，则对任意实数 $b$ 都有 $norm(r + b u)^2=norm(r)^2+b^2$。] <lem:perp>
#proof[将内积展开，交叉项为 $2 b (r dot u)$，它恰好为零。]

#key[正交投影]
#theorem[一维正交投影][当 $norm(u)=1$ 时，$norm(x-a u)$ 在 $a=x dot u$ 处取得唯一最小值。] <thm:project>

#proof[取 $a_0=x dot u$，把 @def:residual 中的残差写成 $r_0=x-a_0 u$。它垂直于 $u$，于是由 @lem:perp 得
$ norm(x-a u)^2 &= norm(r_0+(a_0-a)u)^2 \
    &= norm(r_0)^2+(a-a_0)^2. $ <eq:square>
最后一项非负，且仅在 $a=a_0$ 时消失。]

#corollary[误差的上界][最佳还原的误差不大于 $norm(x)$。取 $a=0$ 即可检验。]

如果仪器返回的是沿一个非零向量 $v$ 的系数，怎样改变刻度？把 $u=v slash norm(v)$ 代回 @thm:project，再除掉长度，最佳还原向量就是
#eqfree[$ (x dot v)/(v dot v) v . $]
把 $v$ 换成 $-v$，系数与方向各反一次号，最终的还原向量保持不变。

#leaf()
#topic[算符与测量] <sec:ops>

#example[一组读数][设 $x=(3,4)$，$u=(1,0)$。@thm:project 给出 $a=3$，最小距离等于 4。若允许的方向换成 $x slash 5$，误差立刻降为零。] <ex:read>

#key[概率解释]
#postulate[纯态的概率解释][给定归一态 $ket(psi)$ 和正交投影 $P$，相应事件的概率取为 $braket(psi,P,psi)$。这是对物理测量的额外规定。] <post:born>

#proposition[秩一投影][若 $braket(u,u)=1$，取 $P=ket(u) bra(u)$，则
$ P^2=P, quad P^dagger=P, quad braket(psi,P,psi)=abs(braket(u,psi))^2. $ <eq:rank>
由 @post:born，最后一项正是沿 $u$ 的测量概率。] <prop:rank>

#key[叠加原理]
#principle[叠加原理][对确定的线性齐次演化方程，解的线性组合仍满足同一方程。用来表示量子态时，还需除去零向量并归一化。]

#note[在复空间约定内积对右槽线性。两个系统的联合空间写作 $cal(H)_A times.o cal(H)_B$。在其中，$P times.o I$ 只投影第一个因子。]

再取一对正交归一的态 $ket(0),ket(1)$，令 $ket(+)=(ket(0)+ket(1)) slash sqrt(2)$。下面这族态只改变相对相位，
$ ket(psi_phi) = (ket(0) + e^(i phi) ket(1)) slash sqrt(2),
  quad abs(braket(+,psi_phi))^2 = cos^2 (phi slash 2) . $ <eq:phase>

沿原来的两个方向测量，概率始终各占一半。改为沿 $ket(+)$ 测量，读数却能从零连续变化到一。换一个测量方向，就能把相对相位的影响显现出来。

#summary[在 @eq:square 中，正交性消去交叉项。在 @eq:rank 中，同一结构保证了事件的概率为非负实数。概率解释来自物理公设。]

#start-chapter(2)
#marker([两种图像怎样互相校验], "ch:plates")
#topic[先定对象，再看读数] <sec:plates>

#illustration(geometry(), plate-caption) <fig:local>
#illustration(graph(), plot-caption) <fig:graph>

#reading

#leaf()
#topic[分图、数据与误差] <sec:tables>

#key[投影误差]
#let directions = (0deg,30deg,60deg,90deg)
#let projection(t) = {
  import "@preview/cetz:0.5.2": canvas, draw
  canvas(length: 1mm, {
    import draw: *
    let a = 29 * calc.cos(t)
    let b = 29 * calc.sin(t)
    line((-3,0),(35,0),stroke: .6pt + muted,mark:(end:"stealth",scale:.7))
    line((0,0),(a,b),stroke:main-line,mark:(end:"stealth",scale:.8))
    line((a,b),(a,0),stroke:alt-line)
    line((0,0),(a,0),stroke:1.4pt + ink)
    content((35,-3),$u$)
    content((a+3,b+1),$x$)
  })
}
#illustration(paired(projection(30deg), projection(60deg),
    left-title: [$theta=30 degree$], right-title: [$theta=60 degree$]),
    [单位向量与水平轴的夹角变大，沿轴投影缩短，垂线段变长。]) <fig:compare>

取 $norm(x)=1$。由 @eq:square，$a=cos theta$ 时的最小误差为 $abs(sin theta)$。@fig:compare 给出其中两种取向。@tab:cos 列出了四组读数。
#tabular(book-table(columns: (auto,auto,auto,auto),
  table.header([夹角 $theta$],[投影 $a$],[残差 $norm(r)$],[$a^2+norm(r)^2$]),
  table.hline(stroke: rule),
  ..directions.map(t => ([#(int(calc.round(t / 1deg)))°],str(calc.round(calc.cos(t),digits:4)),
    str(calc.round(calc.sin(t),digits:4)),[1])).flatten(),
), [正交分解。最后一列先计算，后舍入。]) <tab:cos>

#problems()
#exercise[重读图形][隐藏角度列，能否由 @tab:cos 判断向量在横轴上方或下方？若不能，给出一组反例。] <ex:sign>
#hint[试把 $theta$ 换成 $-theta$，只比较投影和残差长度。]
#exercise[舍入的影响][把 @tab:cos 中的数四舍五入到百分位。平方和偏离 1 就说明量尺有误吗？]
#hint[分别把两项的最大舍入误差取为 0.005，给平方和估一个误差上界。]

#prose(include "paragraphs.typ")

#appendix([指标与微分])[
  #topic[曲线上的限制] <sec:path>
  令 $x,t$ 均为无量纲变量，取 $F (x,t)=x^2+t^2$。沿路径 $x=x (t)$ 观测。用#term[偏导数]保持另一变量不动，用#term[常导数]描述仪器实际记录的变化，
  $ dv(,t) F (x (t),t)
     &= pdv(F,x) dv(x,t) + pdv(F,t) \
     &= 2x dv(x,t) + 2t. $ <eq:chain>
  对积分区间 $[a,b]$，有
  $ integral_a^b (2 x (t) dv(x,t) + 2t) dd(t)
     = F (x (b),b) - F (x (a),a). $ <eq:fund>
  #topic[基变换的方向] <sec:indices>
  在一组固定的线性坐标变换下，向量和对偶向量的分量按互逆的规则变换。将一对上下指标#key[指标缩并]缩并，便能看出所得的量为什么与坐标无关，
  $ v'^i &= tensor(A,+i,-j) v^j, quad
     w'_i = w_k tensor((A^(-1)),+k,-i), \
     w'_i v'^i &= w_k tensor((A^(-1)),+k,-i) tensor(A,+i,-j) v^j = w_j v^j. $ <eq:index>
  以伸缩变换 $x'^1=2 x^1$、$x'^2=x^2$ 为例，向量的第一分量加倍，对偶向量的第一分量减半。若把二者都按向量变换，缩并的第一项便会多出四倍因子。这个算例也说明为什么要在指标的位置上区别协变和逆变。

  #note[把竖直轴反向，@fig:compare 中向量的竖直分量变号，长度照旧。@thm:project 和 @prop:rank 中的投影结果会变吗？可与 @ex:sign 对读。]
]
#endmatter()
