#opening[一根弦需要多少个坐标？]

把一根两端固定的弦从中点提起，停稳，松手。拨动之初的轮廓是一条有尖角的折线。若只听到一个纯音，我们很容易把弦想成半条正弦波。可是，无论把这条波放大多少，顶端总是圆的。要把那个角也记下来，需要多少个数？

#topic[把长度和振幅分开] <sec:shape>

设两支点间距为 $L$，中点抬高 $h>0$。取横坐标 $u=x slash L$，把初始位移除以 $h$。这样，大提琴弦和小提琴弦上的同一个形状就可以放在一起比较，
$ f (u) = y (L u,0) slash h = cases(2u & 0 <= u <= 1/2, 2 (1-u) & 1/2 < u <= 1). $ <eq:tent>

#illustration(geometry(), [把峰值都定为 1。折线在中点的左右斜率异号，正弦弧在这里的斜率为零。]) <fig:shape>

#term[简正模]的选择来自动力学。忽略弯曲刚度与阻尼，张力 $T$ 和线密度 $mu$ 取常数。在 $2 h slash L ≪ 1$ 的小斜率近似下，横向位移满足
$ pdv(y,t,2) = c^2 pdv(y,x,2), quad c=sqrt(T slash mu), quad y (0,t) = y (L,t) = 0. $ <eq:wave>

将 $sin(n pi x slash L) cos(omega_n t)$ 代进去，得到 $omega_n=n pi c slash L$，量纲是时间的倒数。每个正整数 $n$ 都给出一个独立振动的形状。现在的问题是，怎样把折线分给这些形状？

#leaf()
#topic[什么叫作最好的近似] <sec:projection>

先把动力学放在一旁。给定 $N$，允许使用前 $N$ 个形状 $s_n (u)=sin(n pi u)$。如果关心的是整根弦的平均偏差，一种可行的约定是把残差平方后沿弦取平均。于是有了#term[内积]和由它决定的距离，
$ chevron.l f,g chevron.r = integral_0^1 f (u) g (u) dd(u), quad
   norm(f)^2 = chevron.l f,f chevron.r . $ <eq:metric>

这里先用实函数。利用积化和差公式，在区间 $[0,1]$ 上积分即可验证 $chevron.l s_m,s_n chevron.r=delta_(m n) slash 2$。设 $f_N=sum_(n=1)^N b_n s_n$，把误差的平方展开并配方，
$ norm(f-f_N)^2
    &= norm(f)^2 - 2 sum_(n=1)^N b_n chevron.l f,s_n chevron.r
      + 1/2 sum_(n=1)^N b_n^2 \
    &= norm(f)^2 - 2 sum_(n=1)^N chevron.l f,s_n chevron.r^2
      + 1/2 sum_(n=1)^N (b_n-2 chevron.l f,s_n chevron.r)^2 . $ <eq:square>

最后一项非负，且每个平方都为零时才消失。有限维空间里的#term[正交投影]就这样给出了唯一答案。把 @eq:tent 代入，分别在两段上分部积分，端点贡献为零，中点两侧的导数相差 4。记 $k=n pi$，则
$ b_n &= 2 integral_0^1 f (u) sin(k u) dd(u) \
      &= 4/k (integral_0^(1/2) cos(k u) dd(u) - integral_(1/2)^1 cos(k u) dd(u)) \
      &= 8/(n pi)^2 sin((n pi)/2). $ <eq:coeff>

偶数模全部消失。事实上，在中点两侧配对，$f (1-u)=f (u)$，而 $s_n (1-u)=(-1)^(n+1) s_n (u)$。这条消失规律在做积分之前就能看出来。

#leaf()
#topic[尖角会被平均掉吗] <sec:error>

只保留第一项时，中点高度约为 $0.811 h$。加进第三模，中心升到 $0.901 h$，两边却有一小段下降。@fig:modes 中，虚线和实线交叉的地方提醒我们，误差整体变小，并不保证每一点都更接近原曲线。

#illustration(graph(), [按模的序号截断。细线为初始折线，长虚线、点线、粗实线依次保留到第 1、3、9 模；最后一条曲线实际只有五个非零系数。]) <fig:modes>

由 @eq:square 和 $norm(f)^2=1 slash 3$，即使不知道无穷级数的和，也能直接算出有限次投影的误差
$ E_N^2 = norm(f-f_N)^2 = 1/3 - 32/pi^4 sum_(1 <= n <= N \ n " 奇") 1/n^4 . $ <eq:error>

要断定 $E_N$ 趋于零，仍需证明正弦系在 $L^2 (0,1)$ 中完备。可将函数奇延拓到 $(-1,1)$，再用周期 Fourier 系的完备性 @fourier。此时 @eq:error 中的余量恰好等于被截去的系数平方和的一半。

对这个特定的折线，还可以走得更远。由 @eq:coeff 和 $abs(s_n) <= 1$，尾项绝对值的和不超过 $8 slash (pi^2 N)$。这给出一致收敛，连续极限与 $f$ 几乎处处相等，因而处处相等。可是每个有限和在中点的导数都为零，折线在那里连导数都没有。要比较斜率，就得另选误差尺度。

#leaf()
#topic[松手以后] <sec:release>

把时间放回去。松手时处处静止，于是各模的正弦时间项都为零。由 @eq:wave 得到位移
$ y (x,t) = h sum_(n=1)^infinity b_n sin((n pi x)/L) cos((n pi c t)/L). $ <eq:motion>

这条级数给出理想弦的有限能量解。折点沿特征线传播，那里要按弱解理解波动方程，不能凭一致收敛将级数逐项求两次导数。在 $t=L slash (2c)$ 时，所有奇数模的时间因子同时过零，整根弦恰好拉直；到 $t=L slash c$ 时，它变成倒置的折线。对称性决定了哪些声音缺席，也决定了整根弦何时第一次回到直线。

若容许的均方根偏差是 $0.01 h$，用 @eq:error 逐项计算可得 $E_7 approx 0.0102$，$E_9 approx 0.00733$。前五个非零坐标已经够用。若要求精确重现尖角，则任意有限个坐标都不够。坐标的数目取决于我们用什么办法衡量误差。

#problems()
#exercise[换一个拨弦点][把提起的位置移到 $x=a L$，保持高度 $h$。算出 $b_n$，并说明在 $a=1 slash 3$ 时哪些模必然缺席。]
#hint[两侧的斜率分别是 $1 slash a$ 和 $-1 slash (1-a)$。]
#exercise[漏掉的能量][比较截去高频模后位移与弹性势能的误差。为什么同样的 $N$ 对这两个量的精度差别很大？]
#hint[小斜率下势能为 $T slash 2$ 乘斜率平方的积分；求导使第 $n$ 模多出 $n pi slash L$。]
#exercise[在中点听弦][若传感器只测中点位移，能否由记录唯一恢复任意初始形状？给出两种有完全相同记录的弦形。]
