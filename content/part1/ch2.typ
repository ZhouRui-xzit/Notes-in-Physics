#import "../../lib.typ": *
= 正则形式
== 量子场的一般形式
在上一章中，我们已经确立了相互作用绘景下哈密顿量 $V_I (t) = integral dd(vb(x),3) cal(H)_I (vb(x), t)$ 的基本框架：为保证 $S$ 矩阵的 Poincaré 不变性与物理规律的局域性，相互作用密度 $cal(H)_I(x)$ 必须是 Lorentz 标量，满足微观因果性，并遵循集团分解原理.

为系统地构造满足上述要求的相互作用密度，我们引入*场算符*（Field Operators），将其定义为产生与湮灭算符的 Fourier 叠加：
$
  psi^+_l (x) &= sum_(sigma,n) integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) a_(vb(p),sigma,n) u_l (vb(p), sigma, n) e^(-i p dot.c x) \
  psi^-_l (x) &= sum_(sigma,n) integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) a^dagger_(vb(p),sigma,n) v_l (vb(p), sigma, n) e^(i p dot.c x)
$<eq:field-operator>
其中 $p dot.c x = E_(vb(p)) t - vb(p) dot.c vb(x)$，指数上的平面波因子 $e^(plus.minus i p dot.c x)$ 自动保证了场算符在时空平移下的协变性；指标 $l$ 则标记了场的内部自由度。

对于 Poincaré 变换 $x' = Lambda x+a$，全书在固定坐标处用逆共轭定义场的变换。场分量按 $D(Lambda)$ 混合，自变量取该点在变换前的坐标。
$
  U_0^(-1) (Lambda,a) psi^plus.minus_l (x) U_0 (Lambda,a) = sum_(l') D_(l l') (Lambda) psi^plus.minus_(l') (Lambda^(-1) (x-a)).
$
由群乘法的结合律不难验证，变换矩阵 $D_(l l')(Lambda)$ 必须构成 Lorentz 群的一个矩阵表示：
$
  D_(l l'') (Lambda_1) D_(l'' l') (Lambda_2) = D_(l l') (Lambda_1 Lambda_2)
$
这表明，场算符的内部指标 $l$ 本质上正是 Lorentz 群有限维表示的指标。在此基础上，若我们将相互作用密度 $cal(H)_I(x)$ 构造为场算符的多项式（并按正则序排列以保证集团分解）：
$
  cal(H)_I (x) = sum_(m_1,m_2,dots.c;n_1,n_2,dots.c) 
  g_(m_1,m_2,dots.c;n_1,n_2,dots.c)
  psi^-_(m_1) (x) psi^-_(m_2) (x) dots.c psi^+_(n_1) (x) psi^+_(n_2) (x) dots.c
$
那么，只要耦合系数张量 $g_(m_1,m_2,dots.c;n_1,n_2,dots.c)$ 满足 Lorentz 协变条件：
$
  &sum_(m_1,m_2,dots.c;n_1,n_2,dots.c) D_(m_1 m'_1) (Lambda) D_(m_2 m'_2) (Lambda) dots.c 
  D_(n_1 n'_1) (Lambda) D_(n_2 n'_2) (Lambda) dots.c \
  & times g_(m_1,m_2,dots.c;n_1,n_2,dots.c) = g_(m'_1,m'_2,dots.c;n'_1,n'_2,dots.c) 
$
即可严格保证相互作用密度作为标量场的变换律：
$
  U_0^(-1) (Lambda,a) cal(H)_I (x) U_0 (Lambda,a) = cal(H)_I (Lambda^(-1) (x-a)).
$

接下来，我们检验该构造是否满足集团分解原理。将场算符代入 $V_I(t)$ 并完成对全空间坐标 $vb(x)$ 的积分，利用平面波的正交完备性可得：
$
  integral dd(vb(x),3) e^(i t (E_(vb(q)_1) + dots.c - E_(vb(p)_1) - dots.c)) e^(i vb(x) dot.c (vb(p)_1 + dots.c - vb(q)_1 - dots.c))
  = (2pi)^3 delta^3 (vb(p)_1 + dots.c - vb(q)_1 - dots.c) e^(i t (E_(vb(q)_1) + dots.c - E_(vb(p)_1) - dots.c))
$
特别地，取 $t = 0$ 时刻，相互作用哈密顿量 $V$ 可展开为如下标准形式：
$
  V &= sum_(N, M) integral dd(vb(p)_1,3) dots.c dd(vb(p)_N,3) dd(vb(q)_1,3) dots.c dd(vb(q)_M,3) 
  sum_(sigma_1,dots.c,sigma_N,sigma'_1,dots.c,sigma'_M) 
  sum_(n_1,dots.c,n_N,n'_1,dots.c,n'_M) \
  & times a^dagger_(vb(q)_1,sigma'_1,n'_1) dots.c
  a^dagger_(vb(q)_M,sigma'_M,n'_M) a_(vb(p)_1,sigma_1,n_1) dots.c a_(vb(p)_N,sigma_N,n_N) \
  & times delta^3 (vb(p)_1 + dots.c + vb(p)_N - vb(q)_1 - dots.c - vb(q)_M) cal(V)_(N M)
$
其中动量空间顶点函数 $cal(V)_(N M)$ 具体形式为：
$
  cal(V)_(N M) &= 1/(2pi)^(3(N+M-1)) (product_(i=1)^N 1/(2 E_(vb(p)_i))) (product_(j=1)^M 1/(2 E_(vb(q)_j)))
  sum_(m_1,m_2,dots.c;n_1,n_2,dots.c) g_(m_1,m_2,dots.c;n_1,n_2,dots.c) \
  & times v_(m_1) (vb(q)_1, sigma'_1, n'_1) dots.c v_(m_M) (vb(q)_M, sigma'_M, n'_M)
  u_(n_1) (vb(p)_1, sigma_1, n_1) dots.c u_(n_N) (vb(p)_N, sigma_N, n_N)
$
由此可见，$V$ 的每一项仅包含一个与总三动量守恒相联系的整体 $delta^3$ 函数，除此之外不再含有强过 $delta$ 的奇异（非解析）因子。

然而，仅有 Lorentz 协变性与集团分解尚不足以确保理论的因果性。若场算符仅由单一的正频（湮灭）部分 $psi^+_l$ 或负频（产生）部分 $psi^-_l$ 构成，考虑它们的对易（或反对易）关系：
$
  [psi^+_l (x), psi^-_m (y)]_minus.plus &= sum_(sigma_1, sigma_2, n_1, n_2) 
  integral dd(vb(p),3) dd(vb(q),3) 1/((2pi)^6 4 E_(vb(p)) E_(vb(q))) 
  u_l (vb(p), sigma_1, n_1) v_m (vb(q), sigma_2, n_2) \
  & times [a_(vb(p), sigma_1, n_1), a^dagger_(vb(q), sigma_2, n_2)]_minus.plus e^(-i p dot.c x) e^(i q dot.c y) \
  &= sum_(sigma, n) integral dd(vb(p),3) 1/((2pi)^3 2 E_(vb(p)))
  u_l (vb(p), sigma, n) v_m (vb(p), sigma, n) e^(-i p dot.c (x-y))
$
由于积分区域仅限于正能质壳（$E_(vb(p)) > 0$），上述积分在类空间隔 $(x-y)^2 < 0$ 下通常并不为零，从而违背微观因果性。为消除类空区域的非零关联，我们必须将正频部分与负频部分进行线性叠加，构造出完整的局部场算符：
$
  psi_l (x) = kappa psi^+_l (x) + lambda psi^-_l (x)
$
正如后文在具体自旋表示下将要展示的，通过恰当选取叠加系数 $kappa, lambda$（以及满足自旋统计关系的对易/反对易规则），$psi^+_l$ 与 $psi^-_l$ 在类空间隔下的非局域贡献将精确抵消，从而使场算符及其厄米共轭 $psi^dagger_l(x)$ 严格满足微观因果性条件：
$
  [psi_l (x), psi_m (y)]_(minus.plus) = [psi_l (x), psi^dagger_m (y)]_(minus.plus) = 0, quad (x-y)^2 < 0
$

最后，当物理系统存在某种内部对称性时，必伴随着相应的守恒荷算符 $Q$，其与相互作用哈密顿量对易：
$
  [Q, cal(H)_I (x)] = 0
$
在粒子数表象中，设单粒子态携带荷 $q_n$，则 $Q$ 与产生、湮灭算符的对易关系定义为：
$
  [Q, a_(vb(p),sigma, n)] &= -q_n a_(vb(p),sigma, n) \
  [Q, a^dagger_(vb(p),sigma, n)] &= +q_n a^dagger_(vb(p),sigma, n)
$
为使由 $psi_l$ 与 $psi^dagger_m$ 构造的相互作用密度满足荷守恒（即要求相互作用项中的荷代数和为零：$q_(l_1) + dots.c + q_(l_N) - q_(m_1) - dots.c - q_(m_M) = 0$），场算符自身也必须是荷算符的本征算符：
$
  [Q, psi_l (x)] &= -q_l psi_l (x) \
  [Q, psi^dagger_l (x)] &= +q_l psi^dagger_l (x)
$
对比前后两式可以发现一个深刻的物理推论：在 $psi_l (x) = kappa psi^+_l (x) + lambda psi^-_l (x)$ 中，既然 $psi^+_l$ 湮灭荷为 $+q_l$ 的粒子，那么与它线性叠加并满足相同对易关系的 $psi^-_l$，就必须产生一个质量与自旋完全相同、但携带*相反荷* $-q_l$ 的粒子——这便是自然界中*反粒子*（Antiparticle）存在的理论必然性。
  

== 正则变量与 Lagrange 形式

对于一个 Hamilton 形式的动力学体系，除了描述体系动力学的 Hamiltonian 以外，我们还需要指定基本正则变量之间的代数关系。例如，在经典力学中，正则坐标与正则动量满足 Poisson 括号关系
$
  {q_i, p_j} = delta_(i j), quad
  {q_i, q_j} = {p_i, p_j} = 0.
$
而在量子力学中，与之对应的是正则对易关系
$
  [X_i, P_j] = i delta_(i j), quad
  [X_i, X_j] = [P_i, P_j] = 0.
$

在场论中，空间中的每一点都可以看作对应着一组动力学自由度。因此，我们可以将上述正则结构自然地推广到具有无穷多个自由度的场论体系。上一节中，我们已经引入了描述粒子的量子场算符 $phi_a$。现在，我们进一步假设体系允许引入与之对应的正则动量场 $pi_a$，从而使得场论能够具有 Hamilton 形式的描述。


我们要求场算符满足如下 *_等时正则关系_*#footnote[
  费米正则动量的定义依赖于我们采用左导数还是右导数。
  这里的符号约定是为了使玻色场与费米场具有统一的
  Hamilton 正则方程及有序变分形式。
]：
$
  [phi_a (t, vb(x)), pi_b (t, vb(y))]_minus.plus
  &= i 
  delta^3(vb(x)-vb(y)), \
  [phi_a (t, vb(x)), phi_b (t, vb(y))]_minus.plus
  &= 0, \
  [pi_a (t, vb(x)), pi_b (t, vb(y))]_minus.plus
  &= 0.
$

与量子力学中的情形类似，这些正则关系并不直接描述体系的动力学演化，而是规定了基本动力学变量所满足的算符代数。不同的物理体系则可以通过指定不同的 Hamiltonian 来描述。

=== 正则变量与泛函微分

利用正则变量 $phi_a$ 与 $pi_a$，我们可以在固定时刻构造关于这些变量的算符泛函 $F[phi, pi]$。下文在等时公式中可省略共同的时间自变量，例如将 $phi_a (t, vb(x))$ 简写为 $phi_a (vb(x))$。

我们特别关注具有偶 Grassmann 奇偶性的泛函，即其每一项仅包含玻色场，或者包含偶数个费米场（以及任意数目的玻色场）。我们将这类泛函称为 *_玻色型泛函_*（bosonic functional）。Hamiltonian 就是其中一个重要的例子。

对于这类泛函，利用基本场算符的正则代数，我们可以引入如下形式的泛函导数：
$
  pdv(F[phi, pi], phi^a (vb(x)), d:delta)
  &:= i [pi_a (vb(x)), F[phi, pi]], \
  pdv(F[phi, pi], pi^a (vb(x)), d:delta)
  &:= -i [phi_a (vb(x)), F[phi, pi]].
$ <eq:canonical-functional-derivative>

由于 $F$ 具有偶 Grassmann 奇偶性，无论基本场算符描述的是玻色子还是费米子，上述定义中的括号均为通常的对易子。

我们可以看到，这样定义泛函导数的一个重要好处是，它将泛函微分与基本算符的正则代数直接联系起来。对于玻色场，例如有
$
  pdv(phi_b (vb(y)), phi^a (vb(x)), d:delta)
  = i [pi_a (vb(x)), phi_b (vb(y))]
  = delta_(a b) delta^3(vb(x)-vb(y)),
$
这与我们通常理解的泛函导数是一致的。

然而，与经典场论中的情形有所不同，这里的基本变量是一般不相互对易的量子算符。因此，在讨论泛函变分时，我们需要进一步规定算符的排列顺序。为此，我们采用如下有序形式：在泛函的每一个单项式中，所有的场算符 $phi$ 均位于正则动量算符 $pi$ 的左侧。这里的排序仅指正则变量之间的排列顺序，而不是通常按照产生、湮灭算符定义的正规序。

进一步地，我们将泛函变分理解为满足如下分次交换关系的形式变分：
$
  [delta phi_a (vb(x)), phi_b (vb(y))]_minus.plus &= 0, \
  [delta pi_a (vb(x)), pi_b (vb(y))]_minus.plus &= 0.
$
在这一约定下，由于场算符与正则动量算符已经按照上述顺序排列，我们可以将 $delta phi_a$ 移至每一项的最左侧，而将 $delta pi_a$ 移至每一项的最右侧。

由此，我们可以将玻色型泛函的一阶变分写作
$
  delta F = sum_a integral dd(vb(x), 3)
  [
    delta phi^a
    pdv(F, phi^a, d:delta)
    +
    pdv(F, pi^a, d:delta)
    delta pi^a
  ].
$ <eq:delta_F_piphi>

换言之，我们分别采用关于场变量的左泛函导数，以及关于正则动量的右泛函导数。



=== Hamilton 正则运动方程

在建立了正则变量及其泛函微分的概念之后，我们便可以讨论量子场的动力学演化。

首先考虑相互作用绘景。在这一绘景中，量子场算符的时间演化由自由 Hamiltonian $H_0$ 生成，即
$
  phi_a (t, vb(x))
  &= e^(i H_0 t) phi_a (0, vb(x)) e^(-i H_0 t), \
  pi_a (t, vb(x))
  &= e^(i H_0 t) pi_a (0, vb(x)) e^(-i H_0 t).
$

对时间求导，并利用前面关于泛函导数的定义，我们立即得到
$
  dot(phi)_a (t, vb(x))
  &= i [H_0, phi_a (t, vb(x))]
  = pdv(H_0, pi^a, d:delta), \
  dot(pi)_a (t, vb(x))
  &= i [H_0, pi_a (t, vb(x))]
  = -pdv(H_0, phi^a, d:delta).
$

这一结果是值得注意的。尽管我们讨论的是满足非交换代数的量子场算符，而不是经典的动力学变量，其运动方程仍然可以写成与经典 Hamilton 正则方程完全相同的形式。

因此，从 Hamilton 形式来看，经典体系与量子体系之间的根本区别并不在于运动方程的形式，而在于基本正则变量所满足的代数结构。下一章中，我们将具体讨论如何构造不同类型自由量子场的 Hamiltonian $H_0$。

下面，我们进一步考虑 Heisenberg 绘景，从而将上述结果推广至包含相互作用的量子场论。为了区分两个绘景中的场算符，我们将 Heisenberg 绘景下的场变量及其正则动量分别记作 $Phi_a$ 与 $Pi_a$。#footnote[
  在此之前，本章讨论的量子场算符均处于相互作用绘景。
  我们选取 $t=0$ 作为两个绘景的共同参考时刻。
]

与相互作用绘景不同，在 Heisenberg 绘景中，场算符的时间演化由体系的全 Hamiltonian $H$ 生成：
$
  Phi_a (t, vb(x))
  &= e^(i H t) phi_a (0, vb(x)) e^(-i H t), \
  Pi_a (t, vb(x))
  &= e^(i H t) pi_a (0, vb(x)) e^(-i H t).
$

对于不显含时间的 Hamiltonian，我们有
$
  H[Phi(t), Pi(t)]
  &= e^(i H t) H[phi(0), pi(0)] e^(-i H t) \
  &= H[phi(0), pi(0)] \
  &= H.
$

这表明，在 Heisenberg 绘景中，全 Hamiltonian 不仅生成场算符的时间演化，而且可以用演化后的正则变量以相同的泛函形式表示。

这里应当注意，$H[phi(t), pi(t)]$ 表示的是全 Hamiltonian 在相互作用绘景中的表达，它一般具有非平凡的时间依赖，并不恒等于 $H$。

按照与自由场情形完全类似的方式，我们得到 Heisenberg 绘景下的 Hamilton 正则运动方程
$
  dot(Phi)_a &= pdv(H, Pi^a, d:delta), \
  dot(Pi)_a &= -pdv(H, Phi^a, d:delta).
$ <eq:hamilton-equations>

另一方面，由于时间演化由幺正变换生成，基本场算符之间的等时正则关系在时间演化下保持不变。例如，
$
  &[Phi_a (t, vb(x)), Pi_b (t, vb(y))]_g \
  &= e^(i H t)
  [phi_a (0, vb(x)), pi_b (0, vb(y))]_g
  e^(-i H t) \
  &= i (-1)^(epsilon_a) delta_(a b)
  delta^3(vb(x)-vb(y)).
$

类似地，我们还有
$
  [Phi_a (t, vb(x)), Phi_b (t, vb(y))]_g &= 0, \
  [Pi_a (t, vb(x)), Pi_b (t, vb(y))]_g &= 0.
$

因此，Hamiltonian 所生成的时间演化保持了量子场的正则算符代数。这与经典 Hamilton 流保持相空间的 Poisson 结构具有直接的对应关系。

=== 从 Hamilton 形式到 Lagrange 形式

至此，我们已经建立了量子场论的 Hamilton 形式。原则上，只要给定基本场算符的正则代数以及体系的 Hamiltonian，体系的动力学演化便已经确定。

然而，对于相对论性场论，Hamilton 形式存在着一个不太方便的地方：为了定义正则动量及时间演化，我们需要首先选取时间坐标，从而将时间方向与空间方向区别开来。因此，时空的 Lorentz 对称性在 Hamilton 形式中通常不是显式的。为了更加自然地讨论相对论性体系的时空对称性，我们希望寻找一种能够以更加对称的方式处理时间与空间的动力学描述。这便是我们引入 Lagrange 形式的主要动机之一。

类似于经典力学，我们可以尝试通过关于正则动量的 Legendre 变换，将 Hamilton 泛函 $H[Phi, Pi]$ 转化为关于场变量及其时间导数的 Lagrange 泛函 $L[Phi, dot(Phi)]$。

采用与前文变分公式相适应的乘积顺序，我们写作
$
  H[Phi, Pi]
  = sum_a integral dd(vb(x), 3)
  dot(Phi)^a (t, vb(x)) Pi_a (t, vb(x))
  - L[Phi, dot(Phi)],
$ <eq:legendre-transform>
其中，正则动量由 Lagrange 泛函关于场速度的左泛函导数给出：
$
  Pi_a (t, vb(x))
  = pdv(L[Phi, dot(Phi)], dot(Phi)^a (t, vb(x)), d:delta).
$

对于通常的经典玻色场，这一关系就是熟悉的 Legendre 变换。对于量子算符泛函，则需要进一步要求所选取的算符排序与泛函微分规则彼此相容。

以下我们假设体系允许进行这样的 Legendre 变换，并且在变换过程中能够使用相应的有序变分规则。对于一般的量子场论，这一条件不能仅由正则对易关系推出。

在经典场变量或相应的泛函符号层面，为了使 Hamilton 形式与 Lagrange 形式能够相互转化，我们还需要要求 Legendre 映射在局部是可逆的。

为此，我们引入关于场速度的 Hessian 算符
$
  W_(a b)(vb(x), vb(y))
  = pdv(
    L[Phi, dot(Phi)],
    dot(Phi)^a (vb(x)),
    dot(Phi)^b (vb(y)),
    d:delta
  ).
$

对于通常的局域玻色场论，这一要求可以归结为相应的局域 Hessian 矩阵非退化，即
$
  det(W) != 0.
$

如果这一条件成立，我们原则上就可以利用正则动量的定义，将场速度表示为正则变量的函数，从而在两种动力学描述之间进行局部转换。

然而，并非所有物理体系都满足这一条件。当 Legendre 映射发生退化时，场变量与正则动量之间可能存在额外的关系，从而使得它们不再是彼此独立的动力学变量。我们将这类体系称为 *_约束体系_*（constrained system）。

实际上，约束并不是相对论性场论中偶然出现的特殊情形。Dirac 场以及电磁场等重要的物理体系都具有这样的结构。在本章后续内容中，我们将从相空间的几何结构出发，系统地讨论约束体系的动力学。在本节剩余部分，我们暂时限制在 Legendre 变换正则、且上述变分规则相容的情形。


对于场论而言，我们通常希望体系的动力学能够由局域的物理规律描述。为此，我们进一步引入 Lagrange 密度 $cal(L)$，并将 Lagrange 泛函表示为空间积分：
$
  L[Phi, dot(Phi)]
  = integral dd(vb(x), 3)
  cal(L)(Phi_a, dot(Phi)_a, partial_i Phi_a).
$

与有限自由度的力学体系不同，场论中的动力学变量除了具有时间依赖之外，还具有空间依赖。因此，Lagrange 密度不仅可以依赖于场变量本身及其时间导数，也可以依赖于场变量的空间导数。正如我们稍后将看到的，将 $dot(Phi)_a$ 与 $partial_i Phi_a$ 同时纳入 Lagrange 密度，正是使 Lorentz 对称性得以显式体现的重要一步。

由于这里假设 $cal(L)$ 不包含场速度的空间导数，Lagrange 泛函关于场速度的泛函导数便可以化为 Lagrange 密度关于场速度的局域偏导数：
$
  &pdv(L[Phi, dot(Phi)],
    dot(Phi)^a (t, vb(x)), d:delta) \
  &= pdv(, dot(Phi)^a (t, vb(x)), d:delta)
  integral dd(vb(y), 3)
  cal(L)(Phi, dot(Phi), partial_i Phi) \
  &= integral dd(vb(y), 3)
  delta^3(vb(x)-vb(y)) delta_(a b)
  pdv(cal(L), dot(Phi)^b (t, vb(y))) \
  &= pdv(cal(L), dot(Phi)^a (t, vb(x))).
$

因此，正则动量可以更加简单地表示为
$
  Pi_a = pdv(cal(L), dot(Phi)^a).
$ <eq:canonical-momentum>

现在，我们希望将 Hamilton 正则运动方程转化为仅涉及场变量 $Phi_a$ 的运动方程。为此，在前述有序变分规则下，对 Legendre 变换 @eq:legendre-transform 进行变分，得到
$
  delta H
  &= sum_a integral dd(vb(x), 3)
  [
    dot(Phi)^a delta Pi_a
    +
    delta dot(Phi)^a
    (
      Pi_a - pdv(cal(L), dot(Phi)^a)
    )
    \
  &quad
    - delta Phi^a pdv(cal(L), Phi^a)
    - delta(partial_i Phi^a)
      pdv(cal(L), partial_i Phi^a)
  ].
$

首先，由正则动量的定义 @eq:canonical-momentum 可知，正比于 $delta dot(Phi)^a$ 的项恒等于零。

其次，利用变分与空间微分的交换性
$
  delta(partial_i Phi^a)
  = partial_i delta Phi^a,
$
我们可以对最后一项进行空间分部积分。

假设场及其变分满足适当的边界条件，使分部积分所产生的边界项消失，于是
$
  delta H
  &= sum_a integral dd(vb(x), 3)
  [
    dot(Phi)^a delta Pi_a
    \
  &quad
    + delta Phi^a
    (
      partial_i pdv(cal(L), partial_i Phi^a)
      - pdv(cal(L), Phi^a)
    )
  ].
$

将这一结果与 Hamilton 泛函的一般变分形式 @eq:delta_F_piphi 进行比较，我们得到
$
  pdv(H, Pi^a, d:delta)
  &= dot(Phi)^a, \
  pdv(H, Phi^a, d:delta)
  &= partial_i pdv(cal(L), partial_i Phi^a)
  - pdv(cal(L), Phi^a).
$

第一个关系正是 Hamilton 正则方程中的第一式。另一方面，结合第二个 Hamilton 正则方程，我们有
$
  pdv(H, Phi^a, d:delta)
  &= -dot(Pi)_a \
  &= -partial_t pdv(cal(L), dot(Phi)^a).
$

由此，我们得到
$
  partial_t pdv(cal(L), dot(Phi)^a)
  + partial_i pdv(cal(L), partial_i Phi^a)
  - pdv(cal(L), Phi^a)
  = 0.
$

注意到时间导数与空间导数可以统一写成四维时空导数 $partial_mu$，上述运动方程便可以进一步写作
$
  partial_mu pdv(cal(L), partial_mu Phi^a)
  - pdv(cal(L), Phi^a) = 0.
$ <eq:euler-lagrange>

这就是场论中的 *_Euler--Lagrange 方程_*。我们看到，与 Hamilton 正则方程不同，Euler--Lagrange 方程不再显式包含正则动量，而是直接描述场变量在四维时空中的演化。

对于正则的经典体系，这两种形式在动力学上是等价的。对于量子场，以上推导则是在所假设的有序泛函微分及 Legendre 变换相容的条件下成立的；一般的算符排序、复合算符正规化与重正化问题仍需要进一步处理。



现在，我们可以更加清楚地理解 Lagrange 形式在相对论性场论中的意义。Hamilton 正则方程将时间作为演化参数，并通过空间上的正则结构描述体系的动力学；而 Euler--Lagrange 方程则将时间导数与空间导数统一包含在四维时空导数之中。

因此，如果基本场 $Phi_a$ 按照 Lorentz 群的某个表示变换，并且 Lagrange 密度 $cal(L)$ 被构造为 Lorentz 标量，那么由此得到的 Euler--Lagrange 方程便具有 Lorentz 协变性。

进一步地，注意到四维时空体积元 $dd(x, 4)$ 在 Lorentz 变换下保持不变，我们可以引入如下关于场变量的泛函：
$
  I[Phi]
  &= integral dd(t) L[Phi, dot(Phi)] \
  &= integral dd(x, 4)
  cal(L)(Phi_a, partial_mu Phi_a).
$ <eq:action>

我们将这一泛函称为体系的 *_作用量_*（action）。在适当的边界条件下，Euler--Lagrange 方程也可以通过作用量的驻值条件获得：
$
  delta I = 0.
$

因此，对于具有 Lagrange 形式的经典场论，我们不必首先给出场变量所满足的运动方程，而可以通过指定一个作用量，再由其变分导出相应的动力学方程。

作用量形式的一个重要优点在于，我们可以直接在作用量的层面引入对称性。例如，为了构造 Lorentz 协变的场论，我们只需要要求作用量在 Lorentz 变换下保持不变，而不必逐一检验由其产生的运动方程。#footnote()[
  Lagrange 密度为 Lorentz 标量是保证作用量具有 Lorentz
  不变性的一种充分条件。更一般地，Lagrange 密度在对称
  变换下也可以相差一个不影响动力学的全微分项。
]


== 整体对称性与 Noether 定理

在上一节中，我们引入了描述场论体系的作用量 $I[Phi]$，并建立了作用量、Lagrange 泛函与 Hamilton 泛函之间的联系。作用量形式的一个重要优点在于，它使得我们能够直接在理论的构造层面讨论体系的对称性，而不必首先求解体系的运动方程。

一般而言，如果我们对描述体系的场变量进行某种变换，而体系的动力学规律在这一变换下保持不变，我们便称该体系具有相应的对称性。需要注意的是，这里所说的对称性是理论本身的性质，而不是某个特定运动方程解的性质。一个具有某种对称性的理论，其具体的场构型并不一定具有相同的对称性。

=== 场的无穷小变换

记四维时空点为 $x=(t, vb(x))$，场分量 $Phi_l (t, vb(x))$ 简写为 $Phi_l (x)$。下面考虑场的一类连续变换。对于无穷小的变换参数 $epsilon$，我们可以将其写为
$
  Phi_l (x) &-> Phi'_l (x) = Phi_l (x) + i epsilon cal(S)_l (x), \
  delta Phi_l (x) &= i epsilon cal(S)_l (x).
$ <eq:global-transformation>

这里，$cal(S)_l (x)$ 描述场变量在无穷小变换下的变化方向。一般而言，它可以依赖于场变量、场的导数以及时空坐标，即
$
  cal(S)_l (x)
  = cal(S)_l (Phi, partial_mu Phi, x).
$

例如，对于通常的线性内部变换，我们可以取
$
  cal(S)_l (x) = sum_m T_(l m) Phi_m (x),
$
其中 $T$ 是相应变换的生成元。

如果变换参数 $epsilon$ 与时空坐标无关，即在整个时空中我们采用相同的变换参数，我们将这类变换称为 *_整体变换_*（global transformation）。与之相对，如果变换参数可以依赖于时空坐标，即 $epsilon = epsilon(x)$，我们则称之为 *_局域变换_*（local transformation）。

本节主要讨论整体变换。然而，为了研究整体对称性所蕴含的局域守恒规律，我们将暂时允许变换参数成为时空的任意函数，即
$
  delta Phi_l (x) = i epsilon(x) cal(S)_l (x).
$ <eq:localized-transformation>

这里需要强调的是，将整体变换的参数推广为局域函数只是一种研究对称性的数学手段，并不意味着体系在任意局域变换下也具有对称性。下面考察这一变换对作用量的影响。

对于由一阶时空导数构成的 Lagrange 密度
$
  cal(L) = cal(L)(Phi_l, partial_mu Phi_l),
$
其一阶变分为
$
  delta cal(L)
  = sum_l [
    delta Phi_l pdv(cal(L), Phi_l)
    + delta(partial_mu Phi_l)
      pdv(cal(L), partial_mu Phi_l)
  ].
$

这里沿用上一节关于泛函变分的约定。以下推导首先在经典场变量或相应的泛函符号层面成立，其向量子算符层面的推广需要进一步考虑算符排序以及可能存在的量子反常。

利用变分与时空微分的交换性，我们有
$
  delta(partial_mu Phi_l)
  &= partial_mu (delta Phi_l) \
  &= i epsilon(x) partial_mu cal(S)_l
  + i partial_mu epsilon(x) cal(S)_l.
$

因此，Lagrange 密度的变分可以写为
$
  delta cal(L)
  = epsilon(x) cal(A)(x)
  + partial_mu epsilon(x) cal(B)^mu (x),
$ <eq:general-symmetry-variation>
其中我们定义
$
  cal(A)(x)
  &:= i sum_l [
    cal(S)_l pdv(cal(L), Phi_l)
    + partial_mu cal(S)_l
      pdv(cal(L), partial_mu Phi_l)
  ], \
  cal(B)^mu (x)
  &:= i sum_l
    cal(S)_l pdv(cal(L), partial_mu Phi_l).
$ <eq:symmetry-AB>

对于整体变换，由于 $epsilon$ 是常数，上述变分退化为
$
  delta_epsilon cal(L) = epsilon cal(A)(x).
$

现在，我们可以分别讨论场论中三个不同层次的不变性：作用量 $I$ 的不变性、Lagrange 泛函 $L$ 的不变性，以及 Lagrange 密度 $cal(L)$ 的不变性。

=== 作用量的不变性

首先考虑最一般的情形，即要求体系的作用量在整体变换下保持不变：
$
  I[Phi'] = I[Phi].
$

对于无穷小变换，这一要求可以写为
$
  delta_epsilon I
  = integral dd(x, 4) delta_epsilon cal(L)
  = 0.
$

这里的不变性应当对任意允许的场构型成立，而不是仅仅对满足运动方程的场构型成立。由于作用量是 Lagrange 密度在整个时空上的积分，作用量的不变性并不要求 Lagrange 密度在每一个时空点都保持不变。

例如，只要 Lagrange 密度在整体变换下的变化可以表示为一个时空全导数，
$
  delta_epsilon cal(L)
  = epsilon partial_mu cal(K)^mu,
$ <eq:action-symmetry-condition>
那么在适当的边界条件下，便有
$
  delta_epsilon I
  = epsilon integral dd(x, 4)
  partial_mu cal(K)^mu
  = 0.
$

更一般地，即使上述边界积分并不为零，只要它不影响作用量的变分原理，我们仍然可以将这种变换视为动力学的对称变换。这种允许作用量相差一个边界项的对称性，有时也称为准对称性（quasi-symmetry）。

下面我们研究这一对称性所蕴含的动力学规律。根据 @eq:general-symmetry-variation 和 @eq:action-symmetry-condition，对于整体变换我们有
$
  cal(A)(x) = partial_mu cal(K)^mu (x).
$

现在重新允许变换参数依赖于时空坐标，于是
$
  delta cal(L)
  &= epsilon(x) partial_mu cal(K)^mu
  + partial_mu epsilon(x) cal(B)^mu \
  &= partial_mu (epsilon(x) cal(K)^mu)
  + partial_mu epsilon(x)
    (cal(B)^mu - cal(K)^mu).
$

因此，我们可以引入如下四矢量流：
$
  j^mu (x)
  &:= cal(B)^mu (x) - cal(K)^mu (x) \
  &= i sum_l cal(S)_l (x)
    pdv(cal(L), partial_mu Phi_l)
  - cal(K)^mu (x).
$ <eq:noether-current>

利用这一记号，作用量的变分可以写为
$
  delta I
  = integral dd(x, 4) [
    partial_mu (epsilon cal(K)^mu)
    + partial_mu epsilon j^mu
  ].
$

假设 $epsilon(x)$ 在时空边界处消失，则第一项不产生贡献。进一步对第二项进行分部积分，得到
$
  delta I
  = -integral dd(x, 4)
    epsilon(x) partial_mu j^mu (x).
$

另一方面，当场变量满足 Euler--Lagrange 方程时，作用量对于任意允许的无穷小变分均满足驻值条件 $delta I = 0$。由于这里的 $epsilon(x)$ 是任意的局域函数，因此我们得到
$
  partial_mu j^mu (x) = 0.
$ <eq:noether-continuity-equation>

我们将 $j^mu (x)$ 称为该整体对称性所对应的*_Noether 流_*（Noether current），而 @eq:noether-continuity-equation 则是相应的局域守恒方程。

为了进一步理解这一方程的物理意义，我们定义
$
  Q(t) := integral dd(vb(x), 3) j^0 (t, vb(x)).
$ <eq:noether-charge>

利用局域守恒方程，我们有
$
  dot(Q)(t)
  &= integral dd(vb(x), 3) partial_t j^0 \
  &= -integral dd(vb(x), 3) partial_i j^i \
  &= -integral_(partial Sigma) dd(S_i) j^i.
$

如果体系在空间边界处没有相应守恒流的流出，则有
$
  dot(Q)(t) = 0.
$

因此，尽管体系的场变量本身可能随时间不断演化，由它们构成的量 $Q$ 却在整个动力学演化过程中保持不变。我们将这一量称为相应整体对称性的*_Noether 荷_*（Noether charge）。

利用正则动量的定义
$
  Pi_l = pdv(cal(L), dot(Phi)_l),
$
Noether 荷还可以写成
$
  Q = integral dd(vb(x), 3) [
    i sum_l cal(S)_l Pi_l - cal(K)^0
  ].
$ <eq:noether-canonical-charge>

由此，我们建立了连续整体对称性与守恒规律之间的联系。这一结果称为 *_Noether 第一定理_*。

==== 例：时间平移与能量守恒

作为上述作用量对称性的一个重要例子，我们考虑体系在时间平移下的对称性。假设 Lagrange 密度不显式依赖于时间坐标，即
$
  cal(L) = cal(L)(Phi_l, partial_mu Phi_l).
$

考虑如下时间平移变换：
$
  Phi_l (t, vb(x))
  -> Phi_l (t + epsilon, vb(x)).
$

在无穷小变换下，
$
  delta Phi_l (x)
  = epsilon partial_t Phi_l (x).
$

与 @eq:global-transformation 比较，我们有
$
  i cal(S)_l (x) = partial_t Phi_l (x).
$

由于 Lagrange 密度不显式依赖于时间坐标，场变量的时间平移也会诱导 Lagrange 密度的时间平移，即
$
  delta_epsilon cal(L)
  = epsilon partial_t cal(L).
$

因此，这一变换并不要求 Lagrange 密度保持不变。事实上，Lagrange 泛函的变化为
$
  delta_epsilon L
  = epsilon integral dd(vb(x), 3)
    partial_t cal(L)
  = epsilon dv(L, t),
$
一般而言，它也并不为零。

然而，作用量的变化为
$
  delta_epsilon I
  = epsilon integral_(t_i)^(t_f) dd(t) dv(L, t)
  = epsilon [L(t_f) - L(t_i)].
$

这一变化仅仅是时间边界项。如果我们同时平移时间积分区间，或者采用适当的边界条件，则作用量具有时间平移不变性。因此，时间平移是作用量对称性的一类典型例子：它并不要求 Lagrange 泛函或 Lagrange 密度严格保持不变。

为了得到对应的 Noether 流，我们注意到
$
  cal(K)^mu = tensor(delta,+mu,-0) cal(L).
$

代入 @eq:noether-current，得到
$
  j^mu
  = sum_l partial_t Phi_l
    pdv(cal(L), partial_mu Phi_l)
  - tensor(delta,+mu,-0) cal(L).
$

特别地，其时间分量为
$
  j^0
  = sum_l dot(Phi)_l Pi_l - cal(L).
$

这正是我们在上一节中通过 Legendre 变换所引入的 Hamilton 密度
$
  cal(H) = sum_l dot(Phi)_l Pi_l - cal(L).
$

因此，时间平移对称性所对应的 Noether 荷为
$
  Q = integral dd(vb(x), 3) cal(H) = H.
$

根据 Noether 定理，我们便有
$
  dv(H, t) = 0.
$

由此可见，体系的能量守恒并不是一个独立于对称性的额外动力学假设，而是体系具有时间平移对称性的直接结果。

=== Lagrange 泛函的不变性

下面我们考虑一个更强的对称性条件，即要求 Lagrange 泛函在整体变换下保持不变：
$
  L[Phi', dot(Phi)'] = L[Phi, dot(Phi)].
$

与作用量的不变性不同，这一条件要求
$
  delta_epsilon L(t) = 0
$
在任意时刻均成立，而不仅仅要求其时间积分为零。

根据 Lagrange 泛函与 Lagrange 密度之间的关系，我们有
$
  delta_epsilon L(t)
  = integral dd(vb(x), 3)
    delta_epsilon cal(L).
$

因此，Lagrange 泛函的不变性仍然不要求 Lagrange 密度逐点保持不变。

例如，如果 Lagrange 密度在整体变换下的变化可以写为空间全导数，
$
  delta_epsilon cal(L)
  = epsilon partial_i cal(K)^i,
$
那么在适当的空间边界条件下，我们便有
$
  delta_epsilon L
  = epsilon integral dd(vb(x), 3)
    partial_i cal(K)^i
  = 0.
$

这一情形可以看作上一节作用量对称性的特殊情况，其中
$
  cal(K)^0 = 0.
$

因此，相应的 Noether 荷可以简化为
$
  Q = i sum_l integral dd(vb(x), 3)
    cal(S)_l Pi_l.
$ <eq:lagrangian-symmetry-charge>

值得注意的是，如果我们只关心守恒荷，那么可以直接从 Lagrange 泛函的不变性出发，而不必首先讨论四维时空中的局域守恒流。

为此，我们暂时将整体变换参数推广为时间的函数，即
$
  epsilon -> epsilon(t),
$
但仍然要求它不依赖于空间坐标。

根据 @eq:general-symmetry-variation，Lagrange 泛函的变分为
$
  delta L
  &= epsilon(t)
    integral dd(vb(x), 3) cal(A)(x) \
  &quad + dot(epsilon)(t)
    integral dd(vb(x), 3) cal(B)^0(x).
$

由于 Lagrange 泛函在整体变换下保持不变，第一项恒等于零，因此
$
  delta L = dot(epsilon)(t) Q(t).
$

进一步考虑作用量的变分，有
$
  delta I
  = integral dd(t) dot(epsilon)(t) Q(t)
  = -integral dd(t) epsilon(t) dot(Q)(t).
$

这里我们假设 $epsilon(t)$ 在时间边界处消失。当场满足运动方程时，由作用量的驻值条件以及 $epsilon(t)$ 的任意性，我们立即得到
$
  dot(Q)(t) = 0.
$

因此，从 Lagrange 泛函的不变性出发，我们同样能够直接建立整体对称性与守恒荷之间的联系。

==== 例：空间平移与动量守恒

作为 Lagrange 泛函不变性的一个典型例子，我们考虑体系的空间平移对称性。假设 Lagrange 密度不显式依赖于空间坐标，并考虑沿固定空间方向 $vb(n)$ 的平移：
$
  Phi_l (t, vb(x))
  -> Phi_l (t, vb(x) + epsilon vb(n)).
$

对于无穷小变换，有
$
  delta Phi_l
  = epsilon n^i partial_i Phi_l.
$

因此，
$
  i cal(S)_l = n^i partial_i Phi_l.
$

由于 Lagrange 密度不显式依赖于空间坐标，我们有
$
  delta_epsilon cal(L)
  = epsilon n^i partial_i cal(L)
  = epsilon partial_i (n^i cal(L)).
$

可见，Lagrange 密度在空间平移下一般并不保持逐点不变。然而，对于 Lagrange 泛函，我们有
$
  delta_epsilon L
  &= integral dd(vb(x), 3)
    delta_epsilon cal(L) \
  &= epsilon integral dd(vb(x), 3)
    partial_i (n^i cal(L)).
$

在适当的空间边界条件下，这一积分恒等于零，因此体系的 Lagrange 泛函具有空间平移不变性。

为了得到对应的 Noether 流，我们注意到
$
  cal(K)^0 = 0, quad
  cal(K)^i = n^i cal(L).
$

定义四矢量 $n^mu = (0, vb(n))$，则相应的 Noether 流可以写为
$
  j^mu
  = sum_l n^i partial_i Phi_l
    pdv(cal(L), partial_mu Phi_l)
  - n^mu cal(L).
$

结合此前时间平移的结果，我们发现时间平移与空间平移所对应的 Noether 流实际上具有非常相似的结构。因此，我们可以统一引入如下二阶张量：
$
  tensor(T,+mu,-nu)
  := sum_l
    partial_nu Phi_l
    pdv(cal(L), partial_mu Phi_l)
  - tensor(delta,+mu,-nu) cal(L).
$ <eq:canonical-energy-momentum-tensor>

我们将这一张量称为*_正则能量动量张量_*（canonical energy-momentum tensor）。

对于空间平移，相应的 Noether 流可以表示为
$
  j^mu = n^i tensor(T,+mu,-i).
$

由于空间平移方向 $vb(n)$ 可以任意选取，由 Noether 流的守恒性，我们得到
$
  partial_mu tensor(T,+mu,-i) = 0.
$

再结合时间平移对称性所对应的能量守恒，我们便可以将上述守恒方程统一写作
$
  partial_mu tensor(T,+mu,-nu) = 0.
$ <eq:energy-momentum-conservation>

进一步地，我们可以定义四维能量动量
$
  P_nu := integral dd(vb(x), 3) tensor(T,+0,-nu).
$

在适当的边界条件下，它们满足
$
  dv(P_nu, t) = 0.
$

特别地，
$
  P_0 = H, quad
  P_i = sum_l integral dd(vb(x), 3)
    partial_i Phi_l Pi_l.
$

因此，时间平移与空间平移分别对应能量守恒与空间动量守恒，而两者可以通过能量动量张量统一描述。#footnote[
  这里采用主动场变换
  $Phi(x) -> Phi(x + epsilon n)$ 的约定。
  在度规 $eta = upright("diag")(1,-1,-1,-1)$ 下，
  空间动量的上下指标相差一个负号，即 $P^i = -P_i$。
]空间动量对正则场算符的作用见 @prob:momentum-generator。

=== Lagrange 密度的不变性

最后，我们考虑上述三种对称性中最强的一种，即要求 Lagrange 密度在整体变换下逐点保持不变：
$
  cal(L)(Phi'_l, partial_mu Phi'_l)
  = cal(L)(Phi_l, partial_mu Phi_l).
$

对于无穷小的整体变换，这一要求可以写为
$
  delta_epsilon cal(L)(x) = 0.
$

显然，如果 Lagrange 密度具有这一性质，那么 Lagrange 泛函以及作用量也自然具有相应的不变性。

由于此时
$
  cal(A)(x) = 0,
$
我们不再需要引入描述边界项的 $cal(K)^mu$，即可以取
$
  cal(K)^mu = 0.
$

因此，Noether 流具有如下更加简单的形式：
$
  j^mu (x)
  = i sum_l cal(S)_l (x)
    pdv(cal(L), partial_mu Phi_l).
$<eq:noether-current-simplified>

重新将整体变换参数推广为局域函数，则有
$
  delta cal(L)
  = partial_mu epsilon(x) j^mu (x).
$ <eq:current-from-local-transformation>

这一结果提供了一种寻找 Noether 流的便捷方法：对于一个具有整体对称性的 Lagrange 密度，我们只需要将其整体变换参数推广为局域函数，便可以通过 Lagrange 密度变分中 $partial_mu epsilon$ 的系数读出相应的 Noether 流。特别地，在场论中，许多重要的整体内部对称性都可以通过这种方式来研究。


下面我们考虑一个具体的场论模型。设体系由复标量场 $Phi$ 及其共轭场 $Phi^*$ 描述，其 Lagrange 密度为
$
  cal(L)
  = partial_mu Phi^* partial^mu Phi
  - m^2 Phi^* Phi
  - V(Phi^* Phi).
$

其中，$V(Phi^* Phi)$ 是仅依赖于 $Phi^* Phi$ 的相互作用势。

考虑如下场变换：
$
  Phi(x) &-> e^(i epsilon) Phi(x), \
  Phi^* (x) &-> e^(-i epsilon) Phi^* (x).
$

由于这一变换仅改变复标量场的相位，而不改变场所在的时空坐标，我们将其称为内部变换（internal transformation）。进一步地，由于这些相位变换构成 $U(1)$ 群，如果 $epsilon$ 是与时空坐标无关的常数，我们便称这一变换为整体 $U(1)$ 变换。

对于整体变换，我们有
$
  Phi^* Phi -> Phi^* Phi,
$
并且由于 $epsilon$ 是常数，
$
  partial_mu Phi
  &-> e^(i epsilon) partial_mu Phi, \
  partial_mu Phi^*
  &-> e^(-i epsilon) partial_mu Phi^*.
$

因此，
$
  partial_mu Phi^* partial^mu Phi
  -> partial_mu Phi^* partial^mu Phi.
$

由此可见，Lagrange 密度中的每一项均在整体 $U(1)$ 变换下保持不变，即
$
  delta_epsilon cal(L) = 0.
$

因此，这一复标量场理论具有整体 $U(1)$ 对称性。下面我们考察该对称性所对应的守恒流。

对于无穷小变换，
$
  delta Phi = i epsilon Phi, quad
  delta Phi^* = -i epsilon Phi^*.
$

与 @eq:global-transformation 比较，我们得到
$
  cal(S)_Phi = Phi, quad
  cal(S)_(Phi^*) = -Phi^*.
$

在进行泛函变分时，我们将 $Phi$ 和 $Phi^*$ 视为彼此独立的变分变量。

由于
$
  pdv(cal(L), partial_mu Phi)
  = partial^mu Phi^*, quad
  pdv(cal(L), partial_mu Phi^*)
  = partial^mu Phi,
$
相应的 Noether 流为
$
  j^mu
  &= i [
    Phi pdv(cal(L), partial_mu Phi)
    - Phi^* pdv(cal(L), partial_mu Phi^*)
  ] \
  &= i (
    Phi partial^mu Phi^*
    - Phi^* partial^mu Phi
  ).
$ <eq:u1-noether-current>

根据 Noether 定理，这一流满足局域守恒方程
$
  partial_mu j^mu = 0.
$

当然，我们也可以直接通过 Euler--Lagrange 方程验证这一结果。对于复标量场，运动方程分别为
$
  (square + m^2 + V'(Phi^* Phi)) Phi &= 0, \
  (square + m^2 + V'(Phi^* Phi)) Phi^* &= 0.
$

因此，
$
  partial_mu j^mu
  &= i (Phi square Phi^* - Phi^* square Phi) \
  &= 0.
$

相应的 Noether 荷为
$
  Q
  = i integral dd(vb(x), 3)
    (Phi dot(Phi)^* - Phi^* dot(Phi)).
$

进一步引入正则动量
$
  Pi := pdv(cal(L), dot(Phi)) = dot(Phi)^*, \
  Pi^* := pdv(cal(L), dot(Phi)^*) = dot(Phi),
$
则守恒荷可以表示为
$
  Q = i integral dd(vb(x), 3)
    (Phi Pi - Phi^* Pi^*).
$

值得注意的是，与时间平移和空间平移不同，整体 $U(1)$ 对称性并不涉及时空坐标的变换，因而它所对应的守恒量并不是能量或动量，而是一个与体系内部自由度相关的守恒荷。在后续量子场论的讨论中，我们将看到，这一守恒荷可以进一步与粒子和反粒子所携带的量子数联系起来。

=== 整体对称性与守恒荷算符

现在，我们已经从 Lagrange 形式出发，建立了连续整体对称性与守恒荷之间的联系。然而，在量子理论中，对称性还具有另一层重要的意义：它可以通过作用于 Hilbert 空间的幺正算符来实现。

假设一个连续整体对称性由如下幺正算符实现：
$
  U(epsilon) = e^(-i epsilon Q),
$
这里 $Q$ 取前文 Noether 荷的符号，使场的无穷小变分为 $i epsilon [Q,Phi_l (x)]$。

场算符在这一变换下满足
$
  Phi'_l (x)
  &= U^(-1) (epsilon) Phi_l (x) U(epsilon) \
  &= Phi_l (x)
  + i epsilon [Q, Phi_l (x)]
  + cal(O)(epsilon^2).
$

与我们此前所引入的无穷小变换
$
  delta Phi_l (x) = i epsilon cal(S)_l (x)
$
进行比较，我们得到
$
  cal(S)_l (x) = [Q, Phi_l (x)].
$

因此，在量子理论中，对称性所对应的守恒荷不仅是一个在动力学演化过程中保持不变的物理量，同时也是相应连续变换的生成元。

对于没有显式时间依赖的守恒荷，根据 Heisenberg 运动方程，我们有
$
  dot(Q) = i [H, Q].
$

因此，守恒荷的守恒性等价于
$
  [H, Q] = 0.
$

这一关系也可以直接从 Hamiltonian 的对称性得到。事实上，如果体系的 Hamiltonian 在幺正变换下保持不变，即
$
  U^(-1) (epsilon) H U(epsilon) = H,
$
那么对于无穷小变换，我们有
$
  delta H = i epsilon [Q, H] = 0,
$
从而得到
$
  [Q, H] = 0.
$



最后，我们总结本节所讨论的三种对称性。

对于整体变换，Lagrange 密度的不变性能够推出 Lagrange 泛函的不变性，而 Lagrange 泛函的不变性又能够推出作用量的不变性，即
$
  delta_epsilon cal(L) = 0
  ==> delta_epsilon L = 0
  ==> delta_epsilon I = 0.
$

然而，在一般情况下，反向关系并不成立。这是因为 Lagrange 密度可以在变换下相差一个空间全导数，而不改变 Lagrange 泛函；Lagrange 泛函也可以在变换下相差一个时间全导数，而不改变作用量所描述的体内动力学。





== Lorentz 对称性与能量动量张量

上一节由时空平移得到正则能量动量张量 @eq:canonical-energy-momentum-tensor。时空平移在各点产生相同的位移，而空间旋转和 boost 所产生的位移随坐标而变。因此，Lorentz 变换的守恒荷会涉及能量动量密度的空间一阶矩。对于带自旋的场，还要考虑场分量本身在变换下的混合。下面先把这两种贡献分开，再用它们构造对称的能量动量张量。

=== Lorentz 变换的 Noether 荷

记 $x=(t, vb(x))$。沿用第一章的无穷小 Lorentz 参数 $omega_(rho sigma)=-omega_(sigma rho)$，坐标的变化为 $delta x^mu=tensor(omega,+mu,-nu)x^nu$。场分量的表示矩阵 $D(Lambda)$ 也可在单位元附近展开。我们沿用第一章 $U(Lambda)$ 展开式中的正号，由此定义场分量的生成元 $Sigma^(rho sigma)$。
$
  Phi'_l (x') &= sum_m D_(l m)(Lambda) Phi_m (x), \
  D(Lambda) &= 1+i/2 omega_(rho sigma) Sigma^(rho sigma)+cal(O)(omega^2).
$
$Sigma^(rho sigma)$ 作用于场分量的指标 $l$，第一章的 $J^(rho sigma)$ 则作用于态空间。为了使用上一节的 Noether 公式，需要在同一时空点比较变换前后的场。将 $Phi'_l (x')$ 在 $x$ 处展开，并从总变化中扣除坐标位移带来的 $delta x^mu partial_mu Phi_l (x)$，便得到固定坐标的变分
$
  delta Phi_l (x) &:= Phi'_l (x)-Phi_l (x) \
  &= 1/2 omega_(rho sigma) [
    (x^rho partial^sigma - x^sigma partial^rho) Phi_l (x)
    + i sum_m (Sigma^(rho sigma))_(l m) Phi_m (x)
  ].
$ <eq:infinitesimal-lorentz-transformation>
第一项由坐标位移给出，称为轨道部分。第二项由 $D(Lambda)$ 给出，称为自旋部分。以四矢量场为例，沿某一方向的 boost 会把时间分量与沿该方向的空间分量混合。

若 Lagrange 密度是 Lorentz 标量，则 $cal(L)' (x')=cal(L)(x)$。变换保持四维体积元，因而也保持作用量。移回原坐标 $x$ 时，密度的变化为 $-delta x^mu partial_mu cal(L)$。由于 $partial_mu delta x^mu=0$，这一变化可写成时空全导数
$
  delta cal(L)
  = -partial_mu (delta x^mu cal(L))
  = 1/2 omega_(rho sigma) partial_mu [
    (x^rho eta^(mu sigma) - x^sigma eta^(mu rho)) cal(L)
  ].
$ <eq:lorentz-lagrangian-variation>

将场的变分和密度的全导数项代入 @eq:noether-current，再按 $omega_(rho sigma)/2$ 取系数。轨道部分中的场导数项与密度的边界项合在一起，给出正则能量动量张量 $T^(mu nu)$ 乘以坐标。场分量的变换则给出自旋流。于是
$
  M^(mu,rho sigma)
  &= x^rho T^(mu sigma) - x^sigma T^(mu rho) + S^(mu,rho sigma), \
  S^(mu,rho sigma)
  &= i sum_(l,m) (Sigma^(rho sigma))_(l m) Phi_m
     pdv(cal(L), partial_mu Phi_l).
$ <eq:lorentz-noether-current>
这里 $T^(mu nu)$ 由 @eq:canonical-energy-momentum-tensor 升起第二个指标得到。场满足运动方程时，$partial_mu M^(mu,rho sigma)=0$。最后两个指标反对称，三个纯空间分量对应旋转，三个含时间指标的分量对应 boost。在空间边界项消失的条件下，相应的六个守恒荷为
$
  Q^(rho sigma) = integral dd(vb(x), 3) M^(0,rho sigma).
$ <eq:lorentz-noether-charge>

把守恒荷认作量子理论的生成元时，需要留意幺正算符的作用方向。由本章开头的场协变关系，在固定坐标下有
$
  Phi'_l (x)
  = sum_m D_(l m)(Lambda) Phi_m (Lambda^(-1)x)
  = U(Lambda)^(-1) Phi_l (x) U(Lambda).
$
按上一节的生成元约定，$omega_(rho sigma)/2$ 在场变分中的系数是 $i[Q^(rho sigma),Phi_l]$。用第一章的 $U(Lambda)$ 展开上述共轭，同一系数为 $-i[J^(rho sigma),Phi_l]$，所以 $J^(rho sigma)=-Q^(rho sigma)$。以下假定量子理论中复合算符的定义保持时空对称性。

=== Belinfante--Rosenfeld 能量动量张量

角动量流的散度中，导数打在 $T^(mu nu)$ 上的各项由平移守恒消去。导数打在坐标 $x^rho$ 和 $x^sigma$ 上则留下 $T^(rho sigma)-T^(sigma rho)$，因此
$
  T^(rho sigma)-T^(sigma rho)
  = -partial_mu S^(mu,rho sigma).
$ <eq:antisymmetric-energy-momentum>
这个关系给出了吸收自旋流的办法。我们希望用同一个张量表示平移荷和 Lorentz 荷，因此在正则张量上加一个散度，令 $T_"B"^(mu nu)=T^(mu nu)+partial_lambda B^(lambda mu nu)$，其中 $B^(lambda mu nu)=-B^(mu lambda nu)$，以保持平移流的守恒。将 $T_"B"$ 代入轨道部分，有
$
  x^rho T_"B"^(mu sigma)-x^sigma T_"B"^(mu rho)
  &= x^rho T^(mu sigma)-x^sigma T^(mu rho) \
  &quad + B^(mu rho sigma)-B^(mu sigma rho) \
  &quad + partial_lambda (
    x^rho B^(lambda mu sigma)-x^sigma B^(lambda mu rho)
  ).
$
坐标因子与改进项相乘时，移出全导数会留下两项 $B$。只要它们的差 $B^(mu rho sigma)-B^(mu sigma rho)$ 等于 $S^(mu,rho sigma)$，改进后的轨道表达式就会给出原来的总角动量流，二者相差一个全导数。利用自旋流对最后两个指标的反对称性，可取
$
  B^(lambda mu nu)
  = 1/2 (S^(lambda,mu nu)+S^(mu,nu lambda)+S^(nu,mu lambda)).
$ <eq:belinfante-superpotential>
这个 $B$ 满足上述两个条件。由此构造的 *_Belinfante--Rosenfeld 能量动量张量_* 为
$
  T_"B"^(mu nu) = T^(mu nu) + partial_lambda B^(lambda mu nu).
$ <eq:belinfante-energy-momentum-tensor>
$B$ 的前两个指标反对称，因而 $partial_mu partial_lambda B^(lambda mu nu)=0$。另一方面，交换 $T_"B"^(mu nu)$ 的两个指标时，改进项之差正好是 $partial_lambda S^(lambda,mu nu)$，与 @eq:antisymmetric-energy-momentum 中正则张量的反对称部分相消。所以在运动方程成立时，$T_"B"$ 既守恒又对称。自旋流为零时，正则张量本身已有这两个性质。

在固定时刻，$B^(0 0 nu)=0$，两种流的时间分量只增加了空间散度。若场衰减得足够快，使带坐标权重的边界项也消失，便可用 $T_"B"$ 写出原来的平移和 Lorentz 生成元
$
  P^mu &= integral dd(vb(x), 3) T_"B"^(0 mu), \
  J^(rho sigma) &= integral dd(vb(x), 3) [
    x^sigma T_"B"^(0 rho)-x^rho T_"B"^(0 sigma)
  ].
$ <eq:belinfante-lorentz-charge>

=== Boost 生成元与能量密度

第一章的 Poincaré 代数 @eq:comm_Poincare 和 @eq:comm_JK 已经给出这些生成元的对易关系。在场论里，$T_"B"$ 还给出了它们的局域表达。以 boost 为例，取 $H=P^0$ 与 $K^i=J^(i 0)$，由 @eq:belinfante-lorentz-charge 得
$
  H &= integral dd(vb(x), 3) T_"B"^(0 0), \
  K^i &= t P^i - integral dd(vb(x), 3) x^i T_"B"^(0 0) (t, vb(x)).
$ <eq:boost-generator>
Hamiltonian 是能量密度的空间积分，boost 还取决于能量在空间中的分布。用 $partial_t T_"B"^(0 0)=-partial_j T_"B"^(j 0)$ 分部积分，再由张量的对称性把能流 $T_"B"^(i 0)$ 写成动量密度 $T_"B"^(0 i)$，便得
$
  dv(,t) integral dd(vb(x), 3) x^i T_"B"^(0 0)
  = integral dd(vb(x), 3) T_"B"^(i 0)
  = P^i.
$
能量密度的一阶矩的变化率为 $P^i$，恰好抵消 $t P^i$ 的变化。在 Heisenberg 绘景中，这个抵消要计入 $K^i$ 的显式时间依赖
$
  dv(K^i,t) = pdv(K^i,t) + i[H,K^i] = P^i+i[H,K^i] = 0.
$
这给出 @eq:comm_H 中的 $[H,K^i]=i P^i$，也说明了该对易关系如何与 boost 荷的守恒相容。

在参考时刻 $t=0$，$K^i$ 是能量密度空间一阶矩的负值。若将全能量密度与自由能量密度之差记为 $cal(H)_I$，同一个公式便给出第一章 @eq:interaction-generators 的 boost 修正 $W^i=-integral dd(vb(x), 3) x^i cal(H)_I (0, vb(x))$。

== 相空间的几何结构

本节我们尝试利用微分几何的语言，重新认识经典力学中的相空间及其动力学结构. 在此基础上，我们将进一步讨论约束的来源，以及存在约束时如何建立哈密顿形式的动力学.

=== 相空间与辛几何

设 $M$ 是描述物理体系的位形流形 (configuration manifold)，且 $dim M=n$. 我们用 ${q^i}$ 表示 $M$ 上的一组局部坐标. 对于任意一点 $q in M$，其上的余切矢量可以写成
$
    p = p_i dd(q^i)
$
其中 $p_i$ 是余切矢量在局部坐标基底下的分量. 在经典力学中，我们将其解释为与广义坐标 $q^i$ 共轭的广义动量.

因此，体系的相空间可以自然地看作位形流形 $M$ 的_余切丛_ $T^* M$，其局部坐标为 $(q^i,p_i)$，且
$
    dim T^* M = 2n
$

余切丛的一个重要性质是，它自身就具有一种天然的几何结构. 首先，我们可以在 $T^* M$ 上构造如下的 $1$-形式
$
    theta_a = p_i (dd(q^i))_a
$
我们将其称为_正则一形式_ (canonical one-form). 进一步对其取外微分，定义一个 $2$-形式
$
    omega = -dd(theta)
    = dd(q^i) and dd(p_i)
$
或者采用抽象指标记号，
$
    omega_(a b)
    = (dd(q^i))_a (dd(p_i))_b
    - (dd(q^i))_b (dd(p_i))_a
$

由于外微分满足 $dd(dd(theta))=0$，因此我们立刻得到
$
    dd(omega) = 0
$
即 $omega$ 是一个闭二形式. 下面我们进一步考察它的非退化性.

在局部坐标 $(q^i,p_i)$ 下，相空间上的任意矢量场可以写成
$
    X = a^i pdv(, q^i) + b_i pdv(, p_i)
$<eq:vector-field>

利用二形式 $omega$，我们可以将矢量场 $X$ 转化为一个一形式
$
    iota_X (omega)
    := omega(X, dot.c)
    = a^i dd(p_i) - b_i dd(q^i)
$<eq:interior-product>

其中 $iota_X$ 称为由矢量场 $X$ 诱导的_内乘_ (interior product). 具体来说，对于任意矢量场 $Y$，我们有
$
    (iota_X (omega))(Y) = omega(X,Y)
$

注意到 ${dd(q^i),dd(p_i)}$ 是一组线性独立的余切空间基底，因此
$
    iota_X (omega) = 0
    quad arrow.r.double quad
    a^i = b_i = 0
$
即
$
    iota_X (omega) = 0
    quad arrow.r.double quad
    X = 0
$

这一性质意味着 $omega$ 是非退化的. 一般而言，我们将一个具有非退化闭二形式的流形称为_辛流形_ (symplectic manifold)，而相应的二形式称为_辛形式_ (symplectic form). 因此，相空间 $(T^* M,omega)$ 自然地构成一个辛流形.

值得注意的是，这一辛结构并不依赖于具体的哈密顿量，也就是说，在给出体系的动力学之前，相空间本身就已经具有了这样的几何结构.

下面考虑相空间上的任意光滑函数
$
    f : T^* M arrow.r bb(R)
$
其外微分 $dd(f)$ 是相空间上的一个一形式. 由于辛形式 $omega$ 是非退化的，因此我们总能找到唯一的矢量场 $X_f$，使得
$
    iota_(X_f) (omega) = dd(f)
$
我们将 $X_f$ 称为由函数 $f$ 诱导的_哈密顿矢量场_ (Hamiltonian vector field).

在局部坐标下，函数 $f$ 的外微分为
$
    dd(f)
    = pdv(f, q^i) dd(q^i)
    + pdv(f, p_i) dd(p_i)
$
将其与@eq:interior-product 进行比较，我们得到
$
    X_f
    = pdv(f, p_i) pdv(, q^i)
    - pdv(f, q^i) pdv(, p_i)
$

特别地，如果我们选取 $f=H$，其中 $H$ 是体系的哈密顿量，则相应的哈密顿矢量场为
$
    X_H
    = pdv(H, p_i) pdv(, q^i)
    - pdv(H, q^i) pdv(, p_i)
$<eq:hamiltonian-vector-field>

至此，我们已经建立了相空间上的函数与矢量场之间的联系. 下面我们进一步利用这一联系来描述物理体系的运动.

考虑相空间上的一条曲线
$
    C : I arrow.r T^* M, quad
    t mapsto (q^i (t),p_i (t))
$
其中 $I subset bb(R)$ 是描述曲线的参数区间. 曲线在每一点上的切矢量可以写成
$
    dot(C) (t)
    = dv(q^i (t), t) pdv(, q^i)
    + dv(p_i (t), t) pdv(, p_i)
$

如果曲线在每一点上的切矢量都与哈密顿矢量场 $X_H$ 一致，即
$
    dot(C) (t) = X_H (C(t))
$
则称 $C$ 是哈密顿矢量场 $X_H$ 的一条积分曲线 (integral curve).

在哈密顿力学中，我们假设物理体系在相空间中的运动恰好由哈密顿矢量场 $X_H$ 的积分曲线所描述. 将上述条件与@eq:hamiltonian-vector-field 进行比较，我们自然地得到熟悉的正则运动方程
$
    dot(q)^i = pdv(H, p_i),
    quad
    dot(p)_i = -pdv(H, q^i)
$

因此，从几何上看，哈密顿正则运动方程实际上描述的是辛流形上由哈密顿量所诱导的积分曲线.

一般地，考虑一个可能显含时间的相空间函数 $f(q,p;t)$. 沿着体系的动力学轨迹，我们有
$
    dv(f, t)
    &= pdv(f, t)
    + pdv(f, q^i) dot(q)^i
    + pdv(f, p_i) dot(p)_i \
    &= pdv(f, t)
    + pdv(f, q^i) pdv(H, p_i)
    - pdv(f, p_i) pdv(H, q^i)
$

为了更加简洁地描述相空间上函数的演化，我们引入由两个相空间函数 $f,g$ 所定义的 _Poisson 括号_
$
    {f,g} := omega(X_f,X_g)
$
利用哈密顿矢量场的定义，我们有
$
    {f,g}
    = dd(f)(X_g)
    = X_g (f)
$
因此，在局部坐标下，Poisson 括号可以写成
$
    {f,g}
    = pdv(f, q^i) pdv(g, p_i)
    - pdv(f, p_i) pdv(g, q^i)
$

于是，任意相空间函数的动力学演化可以统一地写成
$
    dv(f, t) = pdv(f, t) + {f,H}
$

特别地，当我们分别选取 $f=q^i$ 与 $f=p_i$ 时，便重新得到哈密顿正则运动方程
$
    dot(q)^i = {q^i,H},
    quad
    dot(p)_i = {p_i,H}
$

另一方面，由于辛形式 $omega$ 具有反对称性，Poisson 括号自然满足
$
    {f,g} = -{g,f}
$
因此，对于一个不显含时间的哈密顿量 $H$，我们有
$
    dv(H, t) = {H,H} = 0
$
这就是哈密顿力学中的能量守恒.

我们看到，相空间中的正则运动方程、Poisson 括号以及能量守恒，都可以自然地从余切丛的辛几何结构出发得到. 其中，辛形式决定了相空间的基本几何结构，而哈密顿量则进一步决定了体系在这一相空间中的具体运动.

// Poisson 括号的例子与 Lie 代数结构
// Jacobi 恒等式
// Liouville 定理


=== 约束的由来

在拉氏形式的经典力学中，我们利用广义坐标及其速度描述物理体系. 从几何上看，广义速度是位形流形 $M$ 上的切矢量，因此拉氏量可以看作定义在切丛 $T M$ 上的一个函数
$
    L : T M arrow.r bb(R)
$
其中，切丛 $T M$ 的局部坐标为 $(q^i,v^i)$，且
$
    dim T M = dim T^* M = 2n
$

为了从拉氏形式过渡到哈密顿形式，我们需要建立广义速度与广义动量之间的联系. 为此，我们首先定义如下的_勒让德映射_ (Legendre map)
$
    FF L : T M arrow.r T^* M,
    quad
    (q^i,v^i) arrow.r (q^i,p_i)
$<eq:legendre-transform2>

其中
$
    p_i = pdv(L,v^i)
$

如果我们能够利用这一关系将所有的广义速度 $v^i$ 表示为广义坐标与广义动量的函数，则可以进一步定义哈密顿量
$
    H(q,p) = p_i v^i - L(q,v)
$
其中右端的 $v^i$ 应当理解为 $q,p$ 的函数.

然而，并不是所有的拉氏量都允许我们从广义动量唯一地确定广义速度. 因此，在构造哈密顿形式的动力学之前，我们首先需要考察勒让德映射的可逆性.

为此，在局部坐标下考虑勒让德映射的推前映射
$
    D(FF L) :=
    frac(partial(q^i,p_i),partial(q^j,v^j))
    = mat(I_n,0;A,W)
$
其中 $I_n$ 是 $n$ 维单位矩阵，而
$
    A_(i j)
    = pdv(p_i,q^j)
    = frac(partial^2 L,partial v^i partial q^j)
$
以及
$
    W_(i j)
    = pdv(p_i,v^j)
    = frac(partial^2 L,partial v^i partial v^j)
$

这里，$D(FF L)$ 是勒让德映射的 Jacobian 矩阵，而 $W$ 是拉氏量关于广义速度的 Hessian 矩阵. 利用分块矩阵的性质，我们有
$
    det(D(FF L)) = det(W)
$
以及
$
    rank(D(FF L)) = n + r,
    quad r = rank(W)
$

当 $det(W)!=0$ 时，由逆函数定理可知，勒让德映射在局部是可逆的. 因此，我们可以利用广义坐标与广义动量唯一地确定广义速度，并在局部构造通常的哈密顿量 $H(q,p)$. 我们将具有这一性质的拉氏量称为_正则拉氏量_ (regular Lagrangian).

下面我们主要关注 $det(W)=0$ 的情形. 此时，勒让德映射发生退化，我们不能再直接利用广义动量唯一地确定所有的广义速度.

为了理解这种退化的几何意义，考虑切丛 $T M$ 上的一点 $(q,v)$，以及该点处的任意切矢量
$
    X^a
    = a^i (pdv(,q^i))^a
    + b^i (pdv(,v^i))^a
$
利用勒让德映射的推前，我们得到
$
    D(FF L)(X)
    = mat(I_n,0;A,W) mat(a;b)
    = mat(a;A a + W b)
$

因此，$D(FF L)(X)=0$ 当且仅当
$
    a=0, quad W b=0
$
即勒让德映射的推前映射具有如下的核空间
$
    ker(D(FF L))
    = {b^i pdv(,v^i) | W b=0}
$

注意，这一核空间中的切矢量均沿着广义速度的方向，而不包含广义坐标方向的变化. 换句话说，勒让德映射的退化意味着，在保持广义坐标不变的情况下，存在某些广义速度的无穷小变化不会引起广义动量的一阶变化.

为了进一步理解这一结果，考虑位于切丛纤维 $T_q M$ 上的一条曲线
$
    C : I arrow.r T M,
    quad
    s mapsto (q^i,v^i (s))
$
其中广义坐标 $q^i$ 保持不变，而广义速度 $v^i (s)$ 随参数 $s$ 发生变化. 经过勒让德映射，我们得到余切丛上的相应曲线
$
    (FF L compose C)(s)
    = (q^i,p_i (s))
$

利用链式法则，我们有
$
    dv(p_i,s)
    = pdv(p_i,v^j) dv(v^j,s)
    = W_(i j) dv(v^j,s)
$

如果在整条曲线上，其切矢量始终属于勒让德映射的核空间，即
$
    W_(i j) (q,v(s)) dv(v^j,s) = 0
$
则有
$
    dv(p_i,s) = 0
$
因此
$
    p_i (q,v(s)) = p_i (q,v(0))
$

我们看到，尽管切丛上的广义速度不断发生变化，但其经过勒让德映射后所对应的广义动量却始终保持不变. 也就是说，切丛上的多个点可能对应于余切丛上的同一个点.

这里需要注意，Hessian 矩阵在某一点上的退化仅仅意味着推前映射在该点存在非平凡的核空间，而不一定意味着存在有限的速度变化使动量保持不变. 为了进一步讨论约束曲面的几何结构，下面我们假设 Hessian 矩阵在所考虑的区域内具有恒定的秩
$
    rank(W) = r < n
$

在这一假设下，由常秩定理可知，勒让德映射的等值纤维在局部构成一个维数为 $n-r$ 的子流形. 其切空间恰好对应于推前映射的核空间.

另一方面，我们考察勒让德映射在余切丛中的像
$
    cal(C)_0 = Im(FF L) subset T^* M
$
由常秩定理可知，该映射的像在局部构成余切丛中的一个子流形. 下文假设在所考虑的区域内，$cal(C)_0$ 是一个嵌入子流形. 其维数为
$
    dim cal(C)_0
    = rank(D(FF L))
    = n+r
    = 2n-m
$
其中我们定义
$
    m = n-r
$

因此，与通常的正则拉氏体系不同，对于一个退化的拉氏体系，经过勒让德映射所得到的相空间点并不能遍历整个余切丛，而只能位于一个维数较低的子流形 $cal(C)_0$ 上.

我们将这一子流形称为_初级约束曲面_ (primary constraint surface). 由于它在余切丛中的余维为 $m$，因此我们可以在局部引入 $m$ 个独立的光滑函数
$
    chi_a : T^* M arrow.r bb(R),
    quad a=1,2,dots,m
$
使得
$
    cal(C)_0
    = {(q,p) | chi_a (q,p)=0,
    quad a=1,2,dots,m}
$

其中约束函数的独立性要求
$
    dd(chi_1) and dd(chi_2) and dots.c
    and dd(chi_m) != 0
$
在约束曲面上成立.

我们将由勒让德映射直接产生的这些约束称为_初级约束_ (primary constraints). 为了强调这些等式仅仅在约束曲面上成立，而并不是整个余切丛上的恒等式，我们引入 Dirac 的弱等号记号
$
    chi_a (q,p) approx 0
$

下面我们进一步考察退化的勒让德映射如何影响哈密顿动力学的构造.

首先，在切丛 $T M$ 上，我们仍然可以定义能量函数
$
    E_L (q,v) = p_i v^i - L(q,v)
$
其中 $p_i=pdv(L,v^i)$.

尽管勒让德映射不再可逆，但我们可以考察能量函数沿着其核空间方向的变化. 对于任意满足 $W b=0$ 的切矢量
$
    X = b^i pdv(,v^i)$
我们有
$
    X(E_L)
    &= b^i pdv(E_L,v^i) \
    &= b^i (p_i + v^j W_(j i)
        - pdv(L,v^i)) \
    &= v^j W_(j i) b^i \
    &= 0
$

因此，能量函数沿着勒让德映射的等值纤维保持不变. 在适当的正则性条件下，例如勒让德映射的等值纤维是连通的，我们可以在初级约束曲面上定义一个函数
$
    H_0 : cal(C)_0 arrow.r bb(R)
$
使得
$
    E_L = H_0 compose FF L
$

我们将 $H_0$ 称为体系的正则哈密顿量. 与正则拉氏体系不同，此时由勒让德映射所确定的哈密顿量天然地只定义在初级约束曲面 $cal(C)_0$ 上，而不是整个余切丛 $T^* M$ 上.

为了利用余切丛上的正则辛结构以及 Poisson 括号描述体系的动力学，我们需要将 $H_0$ 延拓到约束曲面附近的相空间中. 然而，这样的延拓并不是唯一的. 例如，我们可以在哈密顿量中加入任意约束函数的线性组合，而不改变它在初级约束曲面上的取值.

为此，我们引入_总哈密顿量_ (total Hamiltonian)
$
    H_T = H_0 + u^a (t) chi_a
$<eq:total-hamiltonian>
其中我们仍然用 $H_0$ 表示正则哈密顿量的一种光滑延拓，而 $u^a (t)$ 是尚未确定的拉格朗日乘子.

下面考虑由总哈密顿量 $H_T$ 所诱导的哈密顿矢量场 $X_(H_T)$，以及它所生成的积分曲线
$
    z : I arrow.r T^* M,
    quad
    t mapsto (q^i (t),p_i (t))
$

由于初级约束的存在，物理体系并不能在整个余切丛中任意地演化. 我们要求，如果体系在初始时刻位于初级约束曲面上，那么在之后的动力学演化中，它也必须始终满足这些初级约束，即
$
    z(t) in cal(C)_0
$

从几何上看，这意味着哈密顿矢量场必须与初级约束曲面相切
$
    X_(H_T) (z) in T_z cal(C)_0,
    quad z in cal(C)_0
$

注意到，初级约束曲面是由一组约束函数 $chi_a$ 的零点共同定义的，因此其在任意一点 $z$ 处的切空间可以写成
$
    T_z cal(C)_0
    = inter_(a=1)^m ker ((dd(chi_a))_z)
$

因此，为了保证动力学矢量场与初级约束曲面相切，我们需要
$
    dd(chi_a)(X_(H_T)) approx 0,
    quad a=1,2,dots,m
$

利用哈密顿矢量场与 Poisson 括号之间的关系，上述条件等价于
$
    dot(chi)_a = {chi_a,H_T} approx 0
$
即
$
    {chi_a,H_0}
    + u^b (t) {chi_a,chi_b}
    approx 0
$

我们将这些条件称为初级约束的_动力学相容性条件_ (consistency conditions).

值得注意的是，这些相容性条件并不一定会产生新的约束. 对于某些体系，它们可以用来确定原本未知的拉格朗日乘子 $u^a (t)$；对于另一些体系，它们可能在初级约束曲面上自动成立. 然而，如果其中某些条件无法通过选取拉格朗日乘子来满足，而是进一步限制了广义坐标与广义动量，那么我们便得到了新的约束.

我们将由初级约束的动力学相容性所产生的新约束称为_次级约束_ (secondary constraints).

假设我们由此得到一组新的独立约束
$
    psi_A (q,p) approx 0
$
则可以进一步定义约束曲面
$
    cal(C)_1
    = {z in cal(C)_0 | psi_A (z)=0}
$

显然，我们还需要要求这些新的约束在动力学演化中保持成立. 如此反复进行，直到不再产生新的独立约束，我们便得到最终的约束曲面 $cal(C)_f$. 整个过程可以表示为
$
    T^* M supset.eq cal(C)_0
    supset.eq cal(C)_1
    supset.eq dots.c
    supset.eq cal(C)_f
$

我们看到，初级约束与次级约束的来源实际上是不同的. 初级约束来自勒让德映射本身的退化，是拉氏体系在向哈密顿体系过渡时所产生的限制；而次级约束则来自哈密顿动力学与已有约束之间的相容性，是为了保证物理体系的演化始终发生在允许的相空间区域中而产生的进一步限制.

这一逐步确定约束的过程称为 _Dirac--Bergmann 约束算法_.

至此，我们已经说明了约束如何从拉氏量的结构以及动力学演化中自然产生. 然而，约束的存在不仅限制了相空间中的允许状态，也可能改变相空间原有的辛几何结构. 为了进一步理解有约束体系的物理自由度，我们还需要考察约束曲面本身的几何性质.


=== 约束曲面的几何结构与约束的分类

经过上一节所讨论的约束算法，我们最终得到一个约束曲面
$
    cal(C)_f subset T^* M
$
为了方便，下面我们将所有的独立约束函数统一记为
$
    chi_a : T^* M arrow.r bb(R),
    quad a=1,2,dots,k
$
其中既包括初级约束，也包括由动力学相容性所产生的其他约束. 因此，最终约束曲面可以写成
$
    cal(C)_f = {
        z in T^* M | chi_a (z)=0,
        quad a=1,2,dots,k
    }
$
在约束函数彼此独立的条件下，我们有
$
    dim cal(C)_f = 2n-k
$

下面我们希望进一步考察这一约束曲面本身的几何结构. 我们已经知道，原始相空间 $T^* M$ 是一个辛流形，那么作为其子流形的约束曲面 $cal(C)_f$ 是否仍然是一个辛流形？

为此，首先考虑约束曲面的嵌入映射
$
    j : cal(C)_f arrow.r  T^* M
$
通过拉回映射，我们可以自然地在约束曲面上定义一个二形式
$
    omega_f = j^* omega
$
具体来说，对于约束曲面上一点 $z$ 处的任意两个切矢量
$
    X,Y in T_z cal(C)_f
$
我们有
$
    omega_f (X,Y)
    = omega(D j(X),D j(Y))
$
由于嵌入映射的推前允许我们将 $T_z cal(C)_f$ 自然地看作 $T_z T^* M$ 的一个线性子空间，因此也可以简单地理解为
$
    omega_f (X,Y) = omega(X,Y),
    quad X,Y in T_z cal(C)_f
$

由于外微分与拉回映射可以交换，因此
$
    dd(omega_f)
    = dd(j^* omega)
    = j^* dd(omega)
    = 0
$
即约束曲面上的诱导二形式仍然是闭的.

然而，尽管原始辛形式 $omega$ 是非退化的，它在约束曲面上的限制却未必仍然是非退化的. 因此，约束曲面未必构成一个辛流形. 为了理解这一问题，我们需要进一步考察约束曲面的切空间与辛形式之间的关系.

==== 约束曲面的辛正交补

在通常的度规几何中，我们可以利用度规来定义两个矢量之间的正交关系. 类似地，在辛几何中，我们也可以利用辛形式定义一种正交关系.

对于相空间切空间 $T_z T^* M$ 的任意线性子空间 $V$，我们定义其_辛正交补_ (symplectic orthogonal complement) 为
$
    V^(omega)
    = {
        X in T_z T^* M |
        omega(X,Y)=0,
        quad forall Y in V
    }
$
由于辛形式是非退化的，因此有
$
    dim V + dim V^(omega) = 2n
$

这里需要注意，辛正交补与通常度规意义下的正交补有所不同. 对于辛形式，由于其反对称性，任意矢量均满足
$
    omega(X,X)=0
$
因此，一个非零矢量完全可能同时属于 $V$ 与 $V^(omega)$. 换句话说，一般而言，我们并没有
$
    V inter V^(omega) = {0}
$

下面将这一结构应用于约束曲面. 由于约束曲面由 $k$ 个独立的约束函数所定义，其切空间为
$
    T_z cal(C)_f
    = inter_(a=1)^k ker ((dd(chi_a))_z)
$
也就是说，对于任意 $Y in T_z cal(C)_f$，我们均有
$
    dd(chi_a)(Y)=0,
    quad a=1,2,dots,k
$

另一方面，每一个约束函数 $chi_a$ 都是原始相空间上的一个光滑函数. 因此，我们可以利用原始相空间的辛形式定义相应的哈密顿矢量场
$
    iota_(X_(chi_a)) (omega)
    = dd(chi_a)
$
于是，对于任意 $Y in T_z cal(C)_f$，我们有
$
    omega(X_(chi_a),Y)
    = dd(chi_a)(Y)
    = 0
$
因此
$
    X_(chi_a) in (T_z cal(C)_f)^(omega)
$

我们看到，每一个约束函数所诱导的哈密顿矢量场都与约束曲面的切空间辛正交.

进一步，由于约束函数的微分 $dd(chi_a)$ 彼此线性独立，而辛形式是非退化的，因此相应的哈密顿矢量场 $X_(chi_a)$ 也彼此线性独立. 同时，
$
    dim (T_z cal(C)_f)^(omega)
    = 2n - dim T_z cal(C)_f
    = k
$
因此，这些哈密顿矢量场恰好构成了约束曲面切空间的辛正交补，即
$
    (T_z cal(C)_f)^(omega)
    = "span" {
        X_(chi_1), X_(chi_2), dots.c, X_(chi_k)
    }
$

这一结果建立了约束函数与约束曲面几何结构之间的联系：约束函数的微分决定了约束曲面的切空间，而约束函数所诱导的哈密顿矢量场则决定了这一切空间的辛正交补.

==== 诱导二形式的退化性

下面我们回到约束曲面上的诱导二形式 $omega_f$. 考虑任意切矢量 $X in T_z cal(C)_f$，如果它满足
$
    omega_f (X,Y)=0,
    quad forall Y in T_z cal(C)_f
$
那么我们称 $X$ 属于诱导二形式的核空间.

根据辛正交补的定义，上述条件意味着
$
    X in (T_z cal(C)_f)^(omega)
$
然而，由于 $omega_f$ 是定义在约束曲面上的二形式，我们同时要求 $X in T_z cal(C)_f$. 因此，我们得到
$
    ker (omega_f)_z
    = T_z cal(C)_f
    inter (T_z cal(C)_f)^(omega)
$

这一结果具有重要的几何意义. 约束曲面上的诱导二形式是否退化，取决于其切空间与辛正交补是否存在非平凡的交集.

如果
$
    T_z cal(C)_f
    inter (T_z cal(C)_f)^(omega)
    = {0}
$
则 $omega_f$ 是非退化的，因此约束曲面仍然是一个辛流形.

反之，如果
$
    T_z cal(C)_f
    inter (T_z cal(C)_f)^(omega)
    != {0}
$
则 $omega_f$ 是退化的. 在其秩保持恒定的条件下，我们将具有这种退化闭二形式的流形称为_预辛流形_ (presymplectic manifold).

下面我们将看到，第一类约束与第二类约束之间的区别，恰好对应于这一几何结构的不同情形.

==== 第一类约束与第二类约束

我们已经知道，对于任意约束函数 $chi_a$，其哈密顿矢量场满足
$
    X_(chi_a) in (T_z cal(C)_f)^(omega)
$
现在的问题是，这一矢量场是否同时属于约束曲面自身的切空间？

根据约束曲面切空间的定义，要求
$
    X_(chi_a) in T_z cal(C)_f
$
等价于要求
$
    dd(chi_b)(X_(chi_a)) approx 0,
    quad b=1,2,dots,k
$

利用哈密顿矢量场与 Poisson 括号之间的关系，我们有
$
    dd(chi_b)(X_(chi_a))
    = omega(X_(chi_b),X_(chi_a))
    = {chi_b,chi_a}
$
因此，上述条件等价于
$
    {chi_b,chi_a} approx 0,
    quad b=1,2,dots,k
$

如果一个约束函数与体系中所有约束函数的 Poisson 括号都在最终约束曲面上消失，那么我们将其称为_第一类约束_ (first-class constraint).

对于第一类约束 $chi_a$，其哈密顿矢量场同时满足
$
    X_(chi_a) &in T_z cal(C)_f \
    X_(chi_a) &in (T_z cal(C)_f)^(omega)
$
因此
$
    X_(chi_a) in ker (omega_f)_z
$

从几何上看，第一类约束所诱导的哈密顿矢量场恰好沿着约束曲面上的预辛退化方向. 由这些矢量场生成的局部积分曲线不仅不会离开约束曲面，而且沿着这些方向的变化无法被诱导二形式所区分.

为了进一步理解这一几何性质的物理意义，我们重新考虑之前所引入的总哈密顿量(@eq:total-hamiltonian)
$
    H_T = H_0 + u^a chi_a
$
下面假设体系中的约束均为第一类约束. 将原始相空间上的哈密顿动力学限制在最终约束曲面 $cal(C)_f$ 上，我们得到
$
    iota_(X_H) (omega_f) = dd(H_f)
$
其中 $H_f$ 是总哈密顿量在约束曲面上的限制，而 $X_H$ 是相应的动力学矢量场.

与通常的辛流形不同，由于诱导二形式 $omega_f$ 是退化的，上述动力学方程并不能唯一地确定矢量场 $X_H$. 具体来说，我们可以利用第一类约束所诱导的哈密顿矢量场构造另一个动力学矢量场
$
    X'_H = X_H + lambda^a X_(chi_a)
$
其中 $lambda^a$ 是任意光滑函数. 于是有
$
    iota_(X'_H) (omega_f)
    &= iota_(X_H) (omega_f)
    + lambda^a iota_(X_(chi_a)) (omega_f) \
    &= dd(H_f)
$
最后一步来自于第一类约束所诱导的哈密顿矢量场满足
$
    X_(chi_a) in ker(omega_f)
$

因此，尽管 $X_H$ 与 $X'_H$ 是两个不同的矢量场，它们却满足完全相同的预辛动力学方程. 换句话说，哈密顿量只能确定体系在非退化方向上的运动，而无法确定其沿预辛退化方向的运动.

在通常的正则规范体系中，我们将这种不确定性理解为物理描述上的冗余，并将第一类约束所诱导的哈密顿矢量场方向称为_规范方向_ (gauge direction). 相应地，沿着这些方向所生成的变换称为_规范变换_ (gauge transformation).

进一步地，由所有规范方向所生成的连通积分子流形称为_规范轨道_ (gauge orbit). 同一规范轨道上的不同相空间点虽然具有不同的坐标与动量，却描述着同一个物理状态.

因此，为了消除这种描述上的冗余，我们并不需要保留规范轨道上的所有相空间点，而只需要从每一条规范轨道中选取一个代表点来描述相应的物理状态. 这一过程称为_规范固定_ (gauge fixing). 如 @fig:gauge-orbits 所示，横截面 $Sigma$ 在图示区域内与每条轨道恰好相交一次，同一轨道上的 $z$ 与 $z'$ 便由同一个交点 $z_0$ 代表。

#figure(
  [#include "/fig/gauge-orbits.typ"],
  kind: image,
  caption: [规范轨道与局部规范固定：取局部坐标 $(q,p,s)$ 与预辛形式 $omega_f = dd(q) and dd(p)$，在 $p=p_0$ 切片处，沿着规范轨道 $X_(chi_a)$ 的积分曲线描述同一物理状态.取定规范条件，即选择截面 $Sigma(s=0)$, 使得每条轨道在图示区域内与 $Sigma$ 恰好相交一次. 这样，同一轨道上的 $z$ 与 $z'$ 便由同一个交点 $z_0$ 代表.],
) <fig:gauge-orbits>

为了进一步理解一般的约束体系，我们引入_约束矩阵_
$
    C_(a b) (z)
    = {chi_a,chi_b}(z)
$
其中 $z in cal(C)_f$. 由于 Poisson 括号的反对称性，我们有
$
    C_(a b) = -C_(b a)
$

考虑约束函数所诱导的哈密顿矢量场的任意线性组合
$
    X = lambda^a X_(chi_a)
$
由于这些哈密顿矢量场张成了约束曲面切空间的辛正交补，因此 $X$ 必然属于 $(T_z cal(C)_f)^(omega)$.

下面要求 $X$ 同时属于约束曲面的切空间，即
$
    dd(chi_b)(X)
    = lambda^a {chi_b,chi_a}
    = C_(b a) lambda^a
    approx 0
$
因此有
$
    X in ker (omega_f)_z
    quad arrow.l.r.double quad
    C lambda = 0
$

这意味着，约束曲面上诱导二形式的核空间与约束矩阵的核空间具有自然的对应关系
$
    ker (omega_f)_z tilde.eq ker C(z)
$

特别地，如果约束矩阵是非退化的，即
$
    det C != 0
$
那么
$
    ker C = {0}
$
从而
$
    ker (omega_f)_z = {0}
$

此时，约束函数所诱导的任何非零哈密顿矢量场的线性组合都不可能与约束曲面相切. 我们将这样一组具有非退化 Poisson 括号矩阵的约束称为_第二类约束_ (second-class constraints).

因此，如果一个体系中的约束全部是第二类约束，那么尽管约束限制了相空间的维数，但约束曲面本身仍然是一个辛流形.

==== 一般约束体系的几何结构

一般情况下，一个体系可以同时具有第一类约束与第二类约束. 假设约束矩阵在最终约束曲面上具有恒定的秩
$
    rank C = s
$
由于 $C$ 是一个实反对称矩阵，因此 $s$ 必然是偶数.

在适当的正则性条件下，我们可以通过重新选取约束函数，将原本的 $k$ 个独立约束局部分为两组
$
    chi_a arrow.r
    {
        phi_alpha, quad alpha=1,2,dots,f;
        psi_A, quad A=1,2,dots,s
    }
$
其中
$
    f+s=k
$

这里，$phi_alpha$ 是第一类约束，满足
$
    {phi_alpha,phi_beta} &approx 0 \
    {phi_alpha,psi_A} &approx 0
$
而 $psi_A$ 构成一组第二类约束，其 Poisson 括号矩阵
$
    Delta_(A B) = {psi_A,psi_B}
$
在约束曲面上是非退化的.

因此，重新选取约束函数之后，约束矩阵可以写成如下的分块形式
$
    C approx mat(
        0_(f times f), 0;
        0, Delta
    )
$
其中
$
    det Delta != 0
$

于是，约束曲面上诱导二形式的核空间为
$
    ker (omega_f)_z
    = "span" {
        X_(phi_1), X_(phi_2), dots.c, X_(phi_f)
    }
$
其维数为
$
    dim ker (omega_f)_z
    = k - rank C
    = f
$

另一方面，约束曲面自身的维数为
$
    dim cal(C)_f = 2n-f-s
$
因此，诱导二形式的秩为
$
    rank omega_f
    = dim cal(C)_f - dim ker (omega_f)
    = 2n-2f-s
$

至此，我们可以从几何上理解两类约束之间的区别.

第二类约束限制了相空间中允许的状态，但不会额外产生预辛退化方向；第一类约束不仅限制了相空间中允许的状态，还会在约束曲面上产生相应的预辛退化方向.

特别地，如果体系中的约束全部是第一类约束，则有
$
    (T_z cal(C)_f)^(omega)
    subset.eq T_z cal(C)_f
$
我们将具有这种性质的子流形称为_余各向同性子流形_ (coisotropic submanifold).

反之，如果体系中的约束全部是第二类约束，则有
$
    T_z cal(C)_f
    inter (T_z cal(C)_f)^(omega)
    = {0}
$
此时约束曲面是原始相空间的一个_辛子流形_ (symplectic submanifold).


=== 自由粒子的约束
在许多实际的物理问题中，约束的出现与体系内部的局域对称性有关. 特别地，第一类约束往往对应于体系的_规范对称性_，即不同的动力学变量可能描述同一个物理状态. 为了消除这种描述上的冗余，我们可以进一步引入_规范固定_，从而显式地求解冗余变量，并得到真正独立的物理自由度.

本节我们考虑自由相对论粒子的例子. 对于一个质量为 $m$ 的粒子，其作用量可以写为
$
    S = m integral dif s
      = m integral dif tau sqrt(
          frac(d x^mu, d tau)
          frac(d x_mu, d tau)
      )
$
其中 $tau$ 是描述粒子世界线的任意参数，而不一定是粒子的固有时.

我们首先考察如下的重参数变换
$
    tau arrow.r tau' = f (tau)
$
其中要求 $f$ 是光滑可逆的，并且满足
$
    frac(d tau', d tau) > 0
$
即重参数变换保持世界线的定向. 在这一变换下，世界线上的时空点并不发生改变，我们仅仅改变了描述这些时空点所使用的参数. 因此有
$
    S &= m integral dif tau sqrt(
        frac(d x^mu, d tau)
        frac(d x_mu, d tau)
    ) \
    &= m integral dif tau' frac(d tau, d tau')
        sqrt(
            frac(d x^mu, d tau')
            frac(d x_mu, d tau')
            (frac(d tau', d tau))^2
        ) \
    &= m integral dif tau' sqrt(
        frac(d x^mu, d tau')
        frac(d x_mu, d tau')
    )
$
我们发现，作用量并不依赖于世界线参数的具体选取. 这种对称性被称为_重参数不变性_ (reparametrization invariance).

为了进一步理解这种对称性的几何意义，我们将粒子的世界线看作两个流形之间的映射
$
    x : I arrow.r M, quad
    tau arrow.r.bar x^mu (tau)
$
其中 $I$ 是一维参数流形，而 $M$ 是四维时空流形，即
$
    dim I = 1, quad dim M = 4
$

所有保持定向的重参数变换构成一个群
$
    op("Diff")^+ (I)
    = {
        f : I arrow.r I |
        f "是微分同胚且" f' > 0
    }
$
其中群乘法由映射的复合给出. 我们将其称为保持定向的_微分同胚群_ (diffeomorphism group).

对于任意的 $f in op("Diff")^+ (I)$，我们可以通过映射的复合定义其在世界线上的作用
$
    x arrow.r x compose f
$
即
$
    x^mu (tau) arrow.r x^mu (f (tau))
$
显然，$x$ 与 $x compose f$ 描述的是同一条具有相同定向的物理世界线. 因此，重参数变换并没有改变粒子的物理运动，而只是改变了我们描述这一运动的方式. 从这个意义上说，微分同胚群构成了自由相对论粒子的规范群.

下面考虑单位元附近的无穷小微分同胚
$
    f_epsilon (tau)
    = tau + epsilon xi (tau) + O (epsilon^2)
$
其中 $xi (tau)$ 是满足适当边界条件的任意光滑函数. 对应的无穷小生成元为参数流形 $I$ 上的矢量场
$
    xi = xi (tau) frac(partial, partial tau)
$

值得注意的是，尽管参数流形 $I$ 只有一维，但其上的光滑矢量场构成了一个无穷维的线性空间. 因此，微分同胚群是一个无穷维的 Lie 群，其 Lie 代数可以与参数流形上的矢量场空间相联系
$
    frak(g) tilde.eq Gamma (T I)
$

这里需要区分规范群的维数与独立局域规范参数的数目. 对于自由相对论粒子，尽管其规范群是无穷维的，但无穷小规范变换仅由一个任意函数 $xi (tau)$ 所决定. 在参数流形的每一点上，只有一个独立的规范变换方向.

进一步考虑世界线映射所诱导的推前映射
$
    (D x)_tau :
    T_tau I arrow.r T_(x (tau)) M
$
它将参数流形上的切矢量映射为时空流形上的切矢量. 于是我们得到
$
    (D x)_tau (
        xi (tau) frac(partial, partial tau)
    )
    =
    xi (tau) frac(d x^mu, d tau)
    frac(partial, partial x^mu)
$
因此，无穷小重参数变换可以写成
$
    delta_xi x^mu (tau)
    = xi (tau) frac(d x^mu, d tau)
$
这一结果具有十分直观的几何意义：重参数变换仅仅使时空点沿着世界线的切线方向发生无穷小移动，而不会改变世界线本身的几何形状.

下面我们考察这一规范对称性在哈密顿形式下的体现. 为方便起见，我们将关于任意世界线参数的导数记为
$
    dot(x)^mu = frac(d x^mu, d tau)
$
相应的拉格朗日量为
$
    L = m sqrt(dot(x)^mu dot(x)_mu)
$
由此定义正则动量
$
    p_mu
    = frac(partial L, partial dot(x)^mu)
    = frac(
        m dot(x)_mu,
        sqrt(dot(x)^nu dot(x)_nu)
    )
$
或者等价地
$
    p^mu = frac(
        m dot(x)^mu,
        sqrt(dot(x)^nu dot(x)_nu)
    )
$

我们立刻发现，正则动量的四个分量并不是彼此独立的，而是恒满足
$
    p_mu p^mu = m^2
$
因此，Legendre 映射的像并不是整个余切丛 $T^* M$，而是由如下初级约束所定义的子流形
$
    Phi = frac(1, 2) (p_mu p^mu - m^2)
    approx 0
$
即
$
    cal(C)_0
    = { (x, p) in T^* M | Phi = 0 }
$
由于 $dim T^* M = 8$，且体系具有一个独立的初级约束，因此 $dim cal(C)_0 = 7$.

另一方面，由于拉格朗日量关于速度是一次齐次函数，我们得到正则哈密顿量
$
    H_c = p_mu dot(x)^mu - L = 0
$
因此，总哈密顿量可以写为
$
    H_T = u (tau) Phi
$
其中 $u (tau)$ 是任意的拉格朗日乘子. 考察初级约束的动力学相容性，我们发现
$
    dot(Phi) = {Phi, H_T}
    = u {Phi, Phi} = 0
$
这一条件自动满足，并没有产生新的约束，也没有确定拉格朗日乘子 $u (tau)$. 因此，$Phi$ 是一个第一类约束.

事实上，我们可以利用这一约束生成无穷小正则变换
$
    delta_alpha x^mu
    = {x^mu, alpha Phi}
    = alpha p^mu \
    delta_alpha p_mu
    = {p_mu, alpha Phi}
    = 0
$
另一方面，哈密顿方程给出
$
    dot(x)^mu = {x^mu, H_T}
    = u p^mu
$
因此，若取 $alpha = u xi$，则有
$
    delta_alpha x^mu
    = xi dot(x)^mu
$
这恰好与我们之前得到的无穷小重参数变换一致. 由此我们看到，拉格朗日形式下的重参数对称性，在哈密顿形式下体现为由第一类约束生成的规范变换.

为了消除这一规范自由度，我们可以进一步引入一个规范固定条件. 一个自然的选择是直接利用某个惯性参考系中的坐标时间来描述粒子的运动. 将世界线参数记为 $t$，并要求
$
    x^0 (t) = t
$
我们将其称为_坐标时规范_.

于是，现在体系具有如下两个约束条件
$
    chi_1 &= t - x^0 approx 0 \
    chi_2 &= frac(1, 2) (
        p_0^2 - bold(p)^2 - m^2
    ) approx 0
$
其中 $chi_1$ 是我们主动引入的规范固定条件，而 $chi_2$ 则是由 Legendre 映射的退化性所产生的初级约束.

利用基本的 Poisson 括号关系
$
    {x^mu, p_nu} = delta^mu_nu
$
我们得到
$
    {chi_1, chi_2} = -p^0
$
因此，约束的 Poisson 括号矩阵为
$
    C_(a b)
    = {chi_a, chi_b}
    = mat(
        0, -p^0;
        p^0, 0
    )
$
对于有质量的粒子，在质量壳上始终有 $p^0 != 0$，因此
$
    det C = (p^0)^2 != 0
$
也就是说，原来的第一类约束与我们所引入的规范固定条件共同构成了一组第二类约束.

此时，我们可以显式地求解这两个约束. 对于正能量分支，有
$
    x^0 &= t \
    p_0 &= sqrt(bold(p)^2 + m^2)
$
因此，原本八维的相空间中仅剩下六个独立的相空间变量
$
    (x^i, p_i), quad i = 1, 2, 3
$

从几何上看，第一类约束首先将原始的八维辛流形限制在七维的约束曲面上. 然而，这一约束曲面仍然存在由规范变换所生成的一维规范轨道. 规范固定的作用，正是在每一条规范轨道中选取一个代表元，从而得到六维的物理相空间.

在固定时刻，原有的辛形式
$
    omega = dif x^mu and dif p_mu
$
限制在规范截面上，得到约化后的辛形式
$
    omega_"phys"
    = sum_(i=1)^3 dif x^i and dif p_i
$
它是非退化的闭二形式. 因此，我们最终得到了一个六维的物理辛流形.

通过自由相对论粒子的例子，我们可以看到，一个第一类约束实际上消除了两个相空间自由度：其中一个来自约束方程本身，而另一个则来自规范固定. 这也是为什么规范对称性不仅意味着动力学变量之间存在约束关系，还意味着不同的动力学变量可能对应于同一个物理状态.
  
   
  
  
  


  
  
  

 //S= int ds^2 //. Polykov
== 规范对称性 
现在我 们将目光从有限维分析力学转向经典场论，考察奇异拉氏量与规范对称性在相空间中的具体表现。首先以自由电磁场为例，其拉氏量密度为
$
  cal(L) = -1/4 F_(mu nu) F^(mu nu)
$
其中电磁场强张量定义为 $F_(mu nu) = partial_mu A_nu - partial_nu A_mu$。对作用量变分，可直接得到麦克斯韦方程组（齐次部分已由 Bianchi 恒等式自动满足）：
$
  partial_mu F^(mu nu) = 0
$ <eq:em-eom>
自由电磁场的 Belinfante--Rosenfeld 能量动量张量可由四维势的 Lorentz 变换构造，见 @prob:belinfante-maxwell。

为了过渡到哈密顿正则形式，我们需要计算四维势 $A^mu$ 对应的正则共轭动量 $Pi_mu = pdv(cal(L), partial_0 A^mu)$（此处采用度规符号 $(+,-,-,-)$）。展开各分量后可以发现：
$
  Pi^0 &= pdv(cal(L), partial_0 A^0) equiv 0 \
  Pi^i &= -Pi_i = -pdv(cal(L), partial_0 A^i) = -F^(0 i) = -partial_t A^i - partial_i A^0 = E^i
$
由于拉氏量中完全不包含时间导数项 $partial_0 A^0$，零分量的正则动量恒为零，这直接给出了系统的一条_初级约束_ $Pi^0 approx 0$。另一方面，考察运动方程 @eq:em-eom 的时间分量（即取 $nu = 0$）：
$
  0 &= partial_mu F^(mu 0) = partial^2 A^0 - partial^0 (partial_mu A^mu) \
    &= (partial_t^2 - nabla^2) A^0 - partial_t (partial_t A^0 + div vb(A)) \
    &= -nabla^2 A^0 - partial_t div vb(A) = partial_i Pi^i
$
这一结果恰恰是经典电动力学中的高斯定律。在哈密顿体系下，它并非由正则方程自动给出，而是源于初级约束 $Pi^0 approx 0$ 在时间演化下保持不变的相容性条件（即 $dot(Pi)^0 = {Pi^0, H} approx 0$），因此被称为_次级约束_。至此，自由电磁场在相空间中受限于两条约束条件：
$
  Pi^0 approx 0, quad partial_i Pi^i approx 0
$
直接计算它们之间的等时 Poisson 括号，可得：
$
  {Pi^0(x), Pi^0(y)} = 0, quad {Pi^0(x), partial_i Pi^i (y)} = 0, quad {partial_i Pi^i (x), partial_j Pi^j (y)} = 0
$
所有约束之间的 Poisson 括号均弱为零，这表明它们全都是_第一类约束_。为了消除这种冗余，我们在求解动力学时必须额外引入规范固定条件（这一步将在下一章详细展开）。在每个时空点上，原始相空间为 $8$ 维，扣除 $2$ 个第一类约束各自削减的 $2$ 维自由度，约化后的物理相空间维度为：
$
  dim (cal(H)\/~) = 8 - 2 times 2 = 4
$
即四维势 $A^mu$ 仅承载 $2$ 个独立的物理自由度。在量子层面，这精确对应于螺旋度为 $h = plus.minus 1$ 的无质量自旋-$1$ 粒子（光子）。


我们进一步考察描述有质量矢量场的 Proca 理论：
$
  cal(L) = -1/4 F_(mu nu) F^(mu nu) + 1/2 m^2 A_mu A^mu
$
由于新加入的质量项同样不涉及场的时间导数 $partial_0 A^mu$，正则动量的形式与电磁场完全一致，因此系统依然存在初级约束 $Pi^0 approx 0$（以及 $Pi^i = -F^(0 i)$）。然而，质量项修改了系统的动力学，使运动方程变为：
$
  partial_mu F^(mu nu) + m^2 A^nu = 0
$<eq:proca-eom>
再次取 $nu = 0$ 分量，得到的次级约束不再是纯粹的高斯定律，而是多出了一个与 $A^0$ 成正比的项：
$
  partial_i Pi^i + m^2 A^0 approx 0
$
现在将两条约束记为：
$
  chi_1 (t, vb(x)) &= Pi^0 (t, vb(x)) \
  chi_2 (t, vb(x)) &= partial_i Pi^i (t, vb(x)) + m^2 A^0 (t, vb(x))
$
计算它们之间的等时 Poisson 括号，可以发现质量项打破了约束代数的对易性：
$
  {chi_1 (t, vb(x)), chi_2 (t, vb(y))} &= -{chi_2 (t, vb(y)), chi_1 (t, vb(x))} = -m^2 delta^3 (vb(x)-vb(y)) \
  {chi_1 (t, vb(x)), chi_1 (t, vb(y))} &= 0, quad {chi_2 (t, vb(x)), chi_2 (t, vb(y))} = 0
$
由此构成的约束矩阵
$
  C_(a b)(vb(x), vb(y)) = m^2 mat(0, -1; 1, 0) delta^3 (vb(x)-vb(y))
$
只要 $m != 0$ 便是严格可逆的。这说明 Proca 场的约束属于_第二类约束_：规范冗余不复存在，$A^0$ 不再是任意的规范自由度，而是被次级约束死死锁定为 $A^0 = -1/m^2 partial_i Pi^i$。此时两条约束成对地从相空间中削减掉 $2$ 维坐标，约化后的物理相空间维度为：
$
  dim (cal(H)\/~) = 8 - 2 = 6
$
即 $A^mu$ 拥有 $3$ 个独立的物理自由度。相比无质量光子，多出来的 $1$ 个自由度正是纵向极化模式；在量子层面，这恰恰匹配于自旋 $j=1$ 的有质量粒子（包含 $2j+1 = 3$ 个自旋投影态）。


我们进一步探讨规范场如何与物质场建立相互作用。考虑一个带电复标量场与电磁场耦合的系统，其初始拉氏量可写为：
$
  cal(L) = -1/4 F_(mu nu) F^(mu nu) + partial_mu Phi^* partial^mu Phi - m^2 Phi^* Phi + cal(L)_I
$
其中 $cal(L)_I$ 代表待定的相互作用项。在无耦合时，自由电磁场在规范变换 $A^mu (x) arrow.r A^mu (x) + partial^mu theta (x)$ 下保持不变，而复标量场则具有整体 $U(1)$ 相位旋转对称性。遵循规范原理（Gauging），我们将这一整体对称性推广为依赖时空坐标的_局域 $U(1)$ 变换_：
$
  Phi(x) &arrow.r e^(i q theta(x)) Phi(x) \
  Phi^* (x) &arrow.r e^(-i q theta(x)) Phi^* (x)
$
取变换参数为无穷小量 $theta(x) = epsilon(x)$，各场量的一阶变分为：
$
  delta A^mu (x) = partial^mu epsilon(x), quad delta Phi(x) = i q epsilon(x) Phi(x), quad delta Phi^* (x) = -i q epsilon(x) Phi^* (x)
$
此时，复标量场的自由动能项在局域变换下不再保持不变，而是会多出一项包含局域参数导数 $partial_mu epsilon(x)$ 的余项：
$
  delta (partial_mu Phi^* partial^mu Phi) &= partial_mu (delta Phi^*) partial^mu Phi + partial_mu Phi^* partial^mu (delta Phi) \
  &= -i q partial_mu epsilon(x) [Phi^* partial^mu Phi - Phi partial^mu Phi^*]
$
为了抵消这一局域变分余项，电磁场 $A_\mu$ 必须充当补偿场与物质流耦合。我们引入如下_最小耦合项（Minimal Coupling）_：
$
  cal(L)_I = i q A^mu [Phi^* partial_mu Phi - Phi partial_mu Phi^*] + q^2 A_mu A^mu Phi^* Phi
$
利用无穷小变换规则逐项检验其变分：
$
  delta [A_mu A^mu] &= 2 A^mu partial_mu epsilon(x) \
  delta [Phi^* Phi] &= 0 \
  delta [Phi^* partial_mu Phi - Phi partial_mu Phi^*] &= 2 delta (Phi^* partial_mu Phi) \
  &= 2 i q [-epsilon(x) Phi^* partial_mu Phi + Phi^* partial_mu (epsilon(x) Phi)] \
  &= 2 i q partial_mu epsilon(x) Phi^* Phi
$
将上述两项的变分合并，不难验证相互作用项的变分恰好与自由动能项的余项精确抵消：
$
  delta cal(L)_0 + delta cal(L)_I equiv 0
$
从几何上看，这一补偿机制可以极其自然地吸收进_规范协变导数_的定义之中：
$
  D_mu equiv partial_mu - i q A_mu
$
借助协变导数，整个理论的拉氏量紧凑地写为：
$
  cal(L) = -1/4 F_(mu nu) F^(mu nu) + (D_mu Phi)^* D^mu Phi - m^2 Phi^* Phi
$
这便是描述自旋-$0$ 带电粒子与电磁场相互作用的_标量 QED（Scalar QED）_。



上述“局域化整体对称性以诱导相互作用”的思想具有极强的普适性，可以直接推广至非阿贝尔李群。假设多重态标量场 $Phi = (Phi_1, dots.c, Phi_N)^T$ 在内部空间中满足局域 $S U(N)$ 规范不变性：
$
  Phi_i (x) arrow.r U_(i j)(x) Phi_j (x), quad U(x) = exp(i g theta^a (x) T_a)
$
其中 $T_a$（$a = 1, 2, dots.c, N^2-1$）为 $S U(N)$ 李代数的厄米生成元，满足对易关系 $[T_a, T_b] = i f_(a b c) T_c$，见 @eq:suN-algebra。为了使协变导数 $D_mu Phi = (partial_mu - i g A_mu) Phi$ 在局域 $S U(N)$ 变换下保持协变性（即 $D'_mu (U Phi) = U D_mu Phi$），我们必须引入取值为 $S U(N)$ 李代数的矩阵形式_非阿贝尔规范场_：
$
  A_mu (x) = sum_(a=1)^(N^2-1) A^a_mu (x) T_a
$
并要求其在局域变换下按非齐次方式变换：
$
  A_mu (x) arrow.r U A_mu U^(-1) - i/g (partial_mu U) U^(-1)
$
与阿贝尔情形不同，由于生成元 $T_a$ 之间互不对易，单纯的 $partial_mu A_nu - partial_nu A_mu$ 已不再是规范协变的。通过考察协变导数的对易子 $[D_mu, D_nu] = -i g F_(mu nu)$，我们可以自然诱导出非阿贝尔规范场强张量：
$
  F_(mu nu) &= partial_mu A_nu - partial_nu A_mu - i g [A_mu, A_nu] \
  F^a_(mu nu) &= partial_mu A^a_nu - partial_nu A^a_mu + g f_(a b c) A^b_mu A^c_nu
$
展开分量时利用了 $[A_mu, A_nu] = A^b_mu A^c_nu [T_b, T_c] = i f_(b c a) A^b_mu A^c_nu T_a$。在基本表示的迹归一化 @eq:generator-normalization 下，结构常数全反对称，故 $f_(b c a)=f_(a b c)$。耦合了 $S U(N)$ 规范场的标量场论拉氏量为
$
  cal(L) = -1/4 F^a_(mu nu) F^(a mu nu) + (D_mu Phi)^dagger D^mu Phi - m^2 Phi^dagger Phi
$ <eq:ym-scalar-lagrangian>
这里的(物质)协变导数具体形式为 $D_mu = partial_mu - i g A^a_mu T_a$。各项的规范不变性留作 @prob:ym-gauge-invariance。

== $S U(N)$ 群及其表示

上一节中，标量多重态按 $Phi (x) arrow.r U(x) Phi (x)$ 变换，而场强矩阵按 $F_(mu nu) arrow.r U F_(mu nu) U^(-1)$ 变换。这两种作用分别给出 $S U(N)$ 的基本表示和伴随表示。下面从群与李代数的约定出发，构造这些表示，并推导计算规范理论群因子时所需的完备性关系、Casimir 算符和张量积分解。

=== $S U(N)$ 及其李代数

对 $N >= 2$，所有幺正且行列式为一的 $N times N$ 复矩阵组成*_特殊幺正群_*（special unitary group）
$
  S U(N) := Set(U in G L(N, CC); U^dagger U = bold(1)_N "," det(U) = 1).
$
在单位元附近，可以用指数映射写出群元素
$
  U(alpha) = exp(i sum_a alpha^a T_a),
$
这里 $alpha^a$ 是群元素的无量纲坐标，上一节的局域变换对应 $alpha^a=g theta^a(x)$。生成元沿用上一节的记号 $T_a$，伴随指标由 $delta_(a b)$ 升降。由幺正性条件与矩阵恒等式 $det(exp(A)) = exp(tr (A))$，我们得到
$
  (T_a)^dagger = T_a, quad tr (T_a) = 0.
$
因此，$S U(N)$ 的生成元可以取为无迹厄米矩阵。一般的 $N times N$ 厄米矩阵具有 $N^2$ 个独立的实参数，而无迹条件进一步减少了一个自由度，因此
$
  dim(S U(N)) = N^2 - 1.
$
严格数学意义下的李代数 $upright("su") (N)$ 由无迹反厄米矩阵构成。这里按照物理学中的约定提出虚数单位，因而以 $i T_a$ 张成李代数，以 $T_a$ 表示物理学中的生成元。

两个无迹厄米矩阵的对易子是无迹反厄米矩阵，因此我们可以写作
$
  [T_a, T_b] = i sum_c f_(a b c) T_c.
$ <eq:suN-algebra>
这里的实数 $f_(a b c)$ 称为李代数的*_结构常数_*（structure constants）。由对易子的反对称性，我们有 $f_(a b c) = -f_(b a c)$。另一方面，矩阵对易子满足 Jacobi 恒等式
$
  [T_a, [T_b, T_c]] + [T_b, [T_c, T_a]] + [T_c, [T_a, T_b]] = 0,
$
从而得到
$
  sum_e (f_(a b e) f_(e c d) + f_(b c e) f_(e a d) + f_(c a e) f_(e b d)) = 0.
$
本书在_基本表示_中取如下迹归一化
$
  tr (T_a T_b) = 1/2 delta_(a b).
$ <eq:generator-normalization>
利用这一条件，我们可以将结构常数写成
$
  f_(a b c) = -2i tr ([T_a, T_b] T_c).
$
由于矩阵迹满足循环性，
$
  tr ([T_a, T_b] T_c) = tr (T_a [T_b, T_c]),
$
因此 $f_(a b c) = f_(b c a) = f_(c a b)$。结合此前的反对称性，可以证明结构常数关于三个指标完全反对称。

==== 群的维数、秩与中心

除了群的维数之外，我们还需要关注群中可以同时选取多少个彼此独立且相互对易的生成元。由于相互对易的厄米矩阵可以同时对角化，而无迹对角矩阵具有 $N-1$ 个独立的实参数，因此
$
  rank (S U(N)) = N - 1.
$
这一数值称为群的*_秩_*（rank）。与之相应，$S U(N)$ 的最大环面同构于 $U(1)^(N-1)$。

对于一般的群 $G$，我们定义其中心为
$
  Z(G) := Set(z in G; z g = g z "," forall g in G).
$
由于 $S U(N)$ 的基本表示是不可约的，根据 Schur 引理，与所有群元素对易的矩阵必然正比于单位矩阵，即 $z = e^(i phi.alt) bold(1)_N$。利用行列式条件 $e^(i N phi.alt) = 1$，我们得到
$
  Z(S U(N)) = Set(e^((2 pi i k)/N) bold(1)_N; k = 0, dots.c, N-1) ≃ ZZ_N.
$
对于 $N >= 2$，$S U(N)$ 是连通、单连通的紧致李群，其李代数是单李代数。尽管 $S U(N)$ 与商群 $S U(N)\/ZZ_N$ 具有相同的李代数，它们却具有不同的整体群结构。因此，仅仅给定李代数，并不足以完全确定相应的群及其所有允许的表示。

=== $S U(N)$ 的表示

对于一个群 $G$，如果存在从群元素到线性空间 $V$ 上可逆线性算符的映射
$
  D: G -> G L(V), quad D(g_1 g_2) = D(g_1) D(g_2),
$
我们便称 $D$ 为群 $G$ 在空间 $V$ 上的一个表示。对于连续李群，用 $T_(R,a)$ 表示生成元 $T_a$ 在表示 $R$ 中的矩阵，则
$
  D_R (U(alpha)) = exp(i sum_a alpha^a T_(R,a)).
$
由于群的乘法结构在表示映射下保持不变，不同表示下的生成元满足相同的李代数关系
$
  [T_(R,a), T_(R,b)] = i sum_c f_(a b c) T_(R,c).
$
因此，改变群的表示并不会改变李代数的结构常数，而只会改变生成元作用的空间及其具体的矩阵形式。由于 $S U(N)$ 是紧致群，其有限维复表示均可以通过适当选取内积而写成幺正表示。

==== 基本表示

根据 $S U(N)$ 群本身的定义，其群元素就是作用在 $CC^N$ 上的幺正矩阵。因此，我们可以直接定义群的作用
$
  Phi (x) arrow.r Phi' (x) = U Phi (x), quad Phi (x) = vec(Phi_1 (x), Phi_2 (x), dots.v, Phi_N (x)).
$
这构成了 $S U(N)$ 的*_基本表示_*（fundamental representation），记作 $F$，也写作 $bold(N)$，其表示空间的维数为 $d_F = N$。在无穷小群变换下，
$
  delta Phi_i = i sum_(a,j) alpha^a (T_a)_(i j) Phi_j.
$
在 $S U(2)$ 的基本表示中取 $T_a=sigma_a/2$。三个 Pauli 矩阵为
$
  sigma_1 = mat(0, 1; 1, 0), quad
  sigma_2 = mat(0, -i; i, 0), quad
  sigma_3 = diag(1,-1).
$ <eq:pauli-matrices>

在 $S U(3)$ 中，记 $e_i$ 为 $CC^3$ 的标准基，$E_(i j)=e_i e_j^dagger$ 为第 $i$ 行第 $j$ 列等于 $1$、其余元素为零的矩阵单位。用它们写出八个 Gell-Mann 矩阵
$
  lambda_1 &= E_12+E_21, & quad
  lambda_2 &= -i(E_12-E_21), \
  lambda_4 &= E_13+E_31, & quad
  lambda_5 &= -i(E_13-E_31), \
  lambda_6 &= E_23+E_32, & quad
  lambda_7 &= -i(E_23-E_32), \
  lambda_3 &= diag(1,-1,0), & quad
  lambda_8 &= 1/sqrt(3) diag(1,1,-2).
$ <eq:gell-mann-matrices>
三对非对角矩阵分别混合第 $(1,2)$、$(1,3)$ 和 $(2,3)$ 个分量。两个对角矩阵彼此对易，张成无迹对角矩阵空间。取 $T_a=lambda_a/2$ 即满足 @eq:generator-normalization。下文不带表示标签的 $T_a$ 均指基本表示的生成元。

==== 共轭表示

假设一个场 $Phi$ 按照基本表示进行变换，即 $Phi -> U Phi$。对这一关系取复共轭，我们得到 $Phi^* -> U^* Phi^*$。因此，可以定义一个新的表示 $D_(overline(F)) (U) := U^*$，称为基本表示的*_共轭表示_*（conjugate representation），记作 $overline(bold(N))$。

由于 $U^* = exp(-i sum_a alpha^a (T_a)^*)$，共轭表示下的生成元为
$
  T_(overline(F),a) = -(T_a)^*.
$ <eq:conjugate-representation-generator>
一般地，对于任意表示 $R$，其共轭表示满足
$
  D_(overline(R)) (g) = D_R (g)^*, quad T_(overline(R),a) = -(T_(R,a))^*.
$
对于不可约幺正表示，我们可以根据表示与其共轭表示之间的关系，将其分为实表示、赝实表示以及复表示。若存在与群元素无关的可逆矩阵 $C$，使得
$
  D_R (g)^top C D_R (g) = C,
$
则 $C$ 给出了一个非退化的不变双线性型。根据 Schur 引理，这一双线性型可以取为对称或反对称的。据此可分为以下三种情形。

- *_实表示_*（real representation）$R ≃ overline(R)$，且存在对称的不变双线性型 $C^top = C$。
- *_赝实表示_*（pseudoreal representation）$R ≃ overline(R)$，且存在反对称的不变双线性型 $C^top = -C$。
- *_复表示_*（complex representation）$R$ 与 $overline(R)$ 不等价。

对于 $S U(2)$ 的基本表示，利用 Pauli 矩阵的性质可以得到
$
  sigma_2 (T_a)^* sigma_2 = -T_a, quad U^* = sigma_2 U sigma_2.
$
因此，$S U(2)$ 的基本表示与其共轭表示等价。然而，相应的不变双线性型可以取为 $C = i sigma_2$，满足 $C^top = -C$，因此它属于赝实表示。

对于 $S U(N)$（$N >= 3$），考虑中心元素 $z = e^((2 pi i)/N) bold(1)_N$，它在基本表示与共轭表示中的作用分别为
$
  D_F (z) = e^((2 pi i)/N) bold(1)_N, quad D_(overline(F)) (z) = e^(-(2 pi i)/N) bold(1)_N.
$
由于正比于单位矩阵的矩阵在相似变换下保持不变，这两个不同的矩阵不可能通过相似变换联系起来。因此，$S U(N)$（$N >= 3$）的基本表示与共轭表示不等价。在量子场论中，如果一个粒子的内部量子数按照表示 $R$ 变换，那么其反粒子的相应内部量子数通常按照共轭表示 $overline(R)$ 变换。

==== 伴随表示

除了作用在基本表示空间上的群变换之外，我们还可以考虑群对其自身李代数的作用。设 $X = sum_a X_a T_a$，对于任意 $U in S U(N)$，我们定义
$
  X -> X' = U X U^(-1).
$ <eq:adjoint-transformation>
由于共轭变换保持矩阵的迹及厄米性，变换后的 $X'$ 仍然可以写成生成元的线性组合。因此，我们可以定义
$
  U T_a U^(-1) = sum_b T_b (D_A (U))_(b a).
$
由群乘法的性质，可以直接验证 $D_A (U V) = D_A (U) D_A (V)$。这构成了 $S U(N)$ 的另一个表示，称为*_伴随表示_*（adjoint representation），其维数为 $d_A = N^2-1$。

对于无穷小群变换，$U = bold(1)_N + i sum_a alpha^a T_a + Order(alpha^2)$，我们有
$
  U T_c U^(-1) &= T_c + i sum_a alpha^a [T_a, T_c] + Order(alpha^2) \
  &= T_c + sum_(a,b) alpha^a f_(a b c) T_b + Order(alpha^2).
$
另一方面，根据伴随表示的定义，
$
  U T_c U^(-1) = sum_b T_b (delta_(b c) + i sum_a alpha^a (T_(A,a))_(b c)) + Order(alpha^2).
$
比较上述两个表达式，我们得到
$
  (T_(A,a))_(b c) = -i f_(a b c).
$ <eq:adjoint-representation-generator>
因此，伴随表示下生成元的矩阵元完全由李代数的结构常数决定。利用 Jacobi 恒等式，可以进一步验证 $[T_(A,a), T_(A,b)] = i sum_c f_(a b c) T_(A,c)$。

由于基本表示中的生成元满足 @eq:generator-normalization，且矩阵迹在相似变换下保持不变，我们得到
$
  D_A (U)^top D_A (U) = bold(1)_(N^2-1).
$
由于 $D_A (U)$ 的矩阵元为实数，伴随表示是一个实表示。此外，群中心中的元素满足 $z X z^(-1) = X$，因此 $D_A (z) = bold(1)_(N^2-1)$。伴随表示无法区分仅相差一个中心元素的群元素，因此也是商群 $(S U(N))\/ZZ_N$ 的表示。

=== 生成元的乘积与不变张量

此前我们主要关注生成元之间的对易关系。然而，在具体的场论计算中，我们还经常需要处理多个生成元的乘积以及相应的矩阵迹。对于基本表示，单位矩阵与所有无迹厄米生成元共同构成整个厄米矩阵空间的基底，而将这一空间复化便得到全部 $N times N$ 复矩阵。

==== 对易子与反对易子

对于任意两个生成元，其乘积可以分解为
$
  T_a T_b = 1/2 [T_a,T_b] + 1/2 {T_a,T_b}.
$
对易子的结构已经由李代数确定。由于反对易子是厄米矩阵，我们可以将其展开为
$
  {T_a,T_b} = c^(a b) bold(1)_N + sum_c d_(a b c) T_c.
$
对等式取迹，并利用 @eq:generator-normalization，得到 $N c^(a b) = delta_(a b)$。因此
$
  {T_a,T_b} = 1/N delta_(a b) bold(1)_N + sum_c d_(a b c) T_c.
$ <eq:generator-anticommutator>
进一步在等式两边乘以 $T_c$ 后取迹，可以得到
$
  d_(a b c) = 2 tr ({T_a,T_b} T_c).
$
利用反对易子的对称性以及矩阵迹的循环性，可以证明 $d_(a b c)$ 关于三个指标完全对称。结合对易子与反对易子的表达式，得到
$
  T_a T_b = 1/(2N) delta_(a b) bold(1)_N + 1/2 sum_c (d_(a b c) + i f_(a b c)) T_c.
$ <eq:generator-product>
需要注意的是，这一乘积分解是_基本表示_中特有的结果。对于一般的表示 $R$，单位矩阵与所有生成元 $T_(R,a)$ 未必能够张成整个表示空间上的矩阵空间。因此，尽管任意表示中的生成元都满足相同的李代数关系，其反对易子却不一定具有 @eq:generator-anticommutator 所给出的形式。

==== 生成元的三阶迹

利用 @eq:generator-product，我们可以进一步计算三个生成元乘积的矩阵迹
$
  tr (T_a T_b T_c) &= 1/(2N) delta_(a b) tr (T_c) \
  &quad + 1/2 sum_d (d_(a b d) + i f_(a b d)) tr (T_d T_c) \
  &= 1/4 (d_(a b c) + i f_(a b c)).
$ <eq:generator-cubic-trace>
因此，生成元三阶迹的实部与虚部分别由完全对称张量 $d_(a b c)$ 和完全反对称张量 $f_(a b c)$ 决定。对于 $S U(2)$，利用 Pauli 矩阵恒等式
$
  sigma_a sigma_b = delta_(a b) bold(1)_2 + i sum_c epsilon_(a b c) sigma_c,
$
我们得到 $f_(a b c) = epsilon_(a b c)$，且 $d_(a b c) = 0$，所以 $tr(T_a T_b T_c) = i/4 epsilon_(a b c)$。对于 $S U(N)$（$N >= 3$），$d_(a b c)$ 可以给出非零的三阶对称不变量。

==== 张量的不变性

利用伴随表示的定义以及矩阵迹在相似变换下的不变性，可以证明 $delta_(a b)$、$f_(a b c)$ 和 $d_(a b c)$ 均为 $S U(N)$ 的伴随不变张量。例如，对 $d_(a b c)$ 考察无穷小伴随变换，我们有
$
  sum_e (f_(r a e) d_(e b c) + f_(r b e) d_(a e c) + f_(r c e) d_(a b e)) = 0.
$ <eq:d-tensor-invariance>
这一恒等式将在构造三阶 Casimir 算符时发挥重要作用。

==== 生成元的完备性关系

为了使单位矩阵与其余生成元具有相同的归一化方式，我们定义
$
  T_0 := 1/sqrt(2N) bold(1)_N.
$
于是 $N^2$ 个矩阵 $T_A$（$A = 0,1,dots.c,N^2-1$）满足 $tr (T_A T_B) = delta_(A B)/2$，并且构成整个复矩阵空间的一组正交基底。因此，任意矩阵 $X$ 均可以展开为
$
  X &= 2 sum_A T_A tr (T_A X) \
  &= 1/N tr (X) bold(1)_N + 2 sum_a T_a tr (T_a X).
$ <eq:matrix-basis-expansion>
将这一等式写成矩阵分量，并比较任意矩阵 $X$ 的各分量系数，得到
$
  sum_a (T_a)_(i j) (T_a)_(k l) = 1/2 (delta_(i l) delta_(j k) - 1/N delta_(i j) delta_(k l)).
$ <eq:suN-completeness>
这一恒等式称为_基本表示_生成元的*_完备性关系_*（completeness relation），在场论中也称为内部指标的 Fierz 恒等式。

利用这一恒等式，我们可以计算任意矩阵 $X$ 与生成元之间的如下组合
$
  sum_a T_a X T_a = 1/2 tr (X) bold(1)_N - 1/(2N) X.
$ <eq:generator-matrix-contraction>
特别地，分别取 $X = bold(1)_N$ 与 $X = T_b$，我们得到
$
  sum_a T_a T_a &= (N^2-1)/(2N) bold(1)_N, \
  sum_a T_a T_b T_a &= -1/(2N) T_b.
$ <eq:fundamental-generator-contraction>
这些恒等式将在后续非阿贝尔规范场论的微扰计算中被反复使用。

==== 结构常数的缩并关系

下面我们利用生成元的完备性关系进一步推导 $f_(a b c)$ 与 $d_(a b c)$ 的缩并公式。首先考虑双重对易子
$
  sum_a [T_a,[T_a,T_b]] &= sum_a (T_a T_a T_b - 2 T_a T_b T_a + T_b T_a T_a) \
  &= (N^2-1)/N T_b + 1/N T_b = N T_b.
$
另一方面，直接利用李代数关系，我们有
$
  sum_a [T_a,[T_a,T_b]] = -sum_(a,c,d) f_(a b c) f_(a c d) T_d.
$
比较上述两个表达式，并利用结构常数的完全反对称性，得到
$
  sum_(c,d) f_(a c d) f_(b c d) = N delta_(a b).
$ <eq:f-contraction>
类似地，利用 @eq:fundamental-generator-contraction 计算双重反对易子，我们得到
$
  sum_a {T_a,{T_a,T_b}} &= sum_a (T_a T_a T_b + 2 T_a T_b T_a + T_b T_a T_a) \
  &= (N^2-2)/N T_b.
$
直接代入生成元的反对易关系，则有
$
  sum_a {T_a,{T_a,T_b}} &= 2/N T_b + 1/N sum_a d_(a b a) bold(1)_N \
  &quad + sum_(a,c,d) d_(a b c) d_(a c d) T_d.
$
由于 $sum_a d_(a a b) = 4 tr ((sum_a T_a T_a) T_b) = 0$，比较各生成元的系数便可得到
$
  sum_(c,d) d_(a c d) d_(b c d) = (N^2-4)/N delta_(a b).
$ <eq:d-contraction>
最后，由于 $f_(a c d)$ 关于 $c,d$ 完全反对称，而 $d_(b c d)$ 关于 $c,d$ 完全对称，我们还有
$
  sum_(c,d) f_(a c d) d_(b c d) = 0.
$
这些关系表明，尽管结构常数具有大量分量，但在许多涉及内部指标求和的场论计算中，最终结果可以化为仅依赖于群参数 $N$ 的简单表达式。

=== Casimir 算符与表示的不变量

在此前的讨论中，我们看到同一个李代数可以在不同的表示空间中得到不同的矩阵实现。因此，一个自然的问题是，我们能否利用生成元本身构造一些与表示空间基底无关的量，从而刻画不同的不可约表示？为此，我们引入 Casimir 算符的概念。

严格来说，Casimir 算符是李代数的普适包络代数中心中的元素。因此，其在任意表示空间中的实现均与所有生成元对易
$
  [cal(C), T_(R,a)] = 0, quad forall a.
$
根据 Schur 引理，在不可约表示 $R$ 中，这样的算符必然正比于单位算符，即 $cal(C) = C(R) bold(1)_R$。这里的 $C(R)$ 是一个仅依赖于表示 $R$ 的数值，与表示空间中具体的基底无关。

==== 二阶 Casimir 算符

利用 $S U(N)$ 的二阶不变张量 $delta_(a b)$，我们可以构造如下算符
$
  cal(C)_2 := sum_a T_(R,a) T_(R,a).
$
利用对易子的 Leibniz 法则，有
$
  [T_(R,b), cal(C)_2] &= i sum_(a,c) f_(b a c) (T_(R,c) T_(R,a) + T_(R,a) T_(R,c)) \
  &= i sum_(a,c) f_(b a c) {T_(R,a),T_(R,c)} = 0.
$
最后一步是因为结构常数关于 $a,c$ 反对称，而反对易子关于这两个指标对称。因此，对于任意不可约表示 $R$，
$
  sum_a T_(R,a) T_(R,a) = C_2 (R) bold(1)_R.
$ <eq:quadratic-casimir>
其中 $C_2 (R)$ 称为该表示的二阶 Casimir 本征值。由于有限维幺正表示中的生成元可以取为厄米算符，对于任意向量 $v$，我们有 $v^dagger cal(C)_2 v = sum_a norm(T_(R,a) v)^2 >= 0$，因此 $C_2 (R) >= 0$。对于平凡表示，所有生成元均为零，因此 $C_2 (bold(1)) = 0$。

==== Dynkin 指标

除了二阶 Casimir 之外，我们还可以考虑任意表示下两个生成元乘积的矩阵迹。对于单李代数 $upright("su") (N)$，不变对称双线性型在相差一个整体归一化系数的意义下是唯一的。因此，可以写作
$
  tr_R (T_(R,a) T_(R,b)) = T(R) delta_(a b).
$ <eq:dynkin-index>
这里的 $T(R)$ 称为表示 $R$ 的*_Dynkin 指标_*，也称为迹归一化指标。对 @eq:quadratic-casimir 取迹，并记表示空间维数为 $d_R$，我们得到
$
  d_R C_2 (R) = (N^2-1) T(R).
$ <eq:casimir-index-relation>
这一关系表明，表示空间的维数、二阶 Casimir 本征值以及 Dynkin 指标并不是彼此独立的。这里的迹归一化采用 $T(F)=1/2$。其他数学文献中也可能采用不同的整体归一化。

==== 基本表示、共轭表示与伴随表示的二阶 Casimir

对于基本表示，由于 $T(F)=1/2$，且 $d_F=N$，利用 @eq:casimir-index-relation 便得到
$
  C_F := C_2 (F) = (N^2-1)/(2N).
$
这一结果与此前通过生成元完备性关系得到的结果一致。对于任意表示 $R$，其共轭表示下的生成元满足 $T_(overline(R),a) = -(T_(R,a))^*$，因此
$
  sum_a T_(overline(R),a) T_(overline(R),a) = (sum_a T_(R,a) T_(R,a))^*.
$
对于不可约表示，由此得到
$
  C_2 (overline(R)) = C_2 (R), quad T(overline(R)) = T(R).
$
这说明二阶 Casimir 与 Dynkin 指标均无法区分一个不可约表示与其共轭表示。

对于伴随表示，由于 $(T_(A,a))_(b c) = -i f_(a b c)$，利用 @eq:f-contraction 可以得到
$
  tr_A (T_(A,a) T_(A,b)) &= -sum_(c,d) f_(a c d) f_(b d c) \
  &= sum_(c,d) f_(a c d) f_(b c d) = N delta_(a b).
$
因此 $T(A)=N$。又由于 $d_A=N^2-1$，我们进一步得到 $C_A := C_2 (A) = N$。综上所述，
$
  C_F = (N^2-1)/(2N), quad C_A = N, quad T(F) = 1/2.
$
这三个量是后续非阿贝尔规范场论中最常见的群论因子。特别地，对于 $S U(3)$，有 $C_F=4/3$、$C_A=3$ 和 $T(F)=1/2$。

==== 三阶 Casimir 算符

对于 $S U(N)$（$N >= 3$），除了二阶不变张量之外，还存在完全对称的三阶不变张量 $d_(a b c)$。利用这一张量，我们可以构造
$
  cal(C)_3 := sum_(a,b,c) d_(a b c) T_(R,a) T_(R,b) T_(R,c).
$
利用对易子的 Leibniz 法则，有
$
  [T_(R,r), cal(C)_3] &= i sum_(a,b,c,e) d_(a b c) (f_(r a e) T_(R,e) T_(R,b) T_(R,c) \
  &quad + f_(r b e) T_(R,a) T_(R,e) T_(R,c) + f_(r c e) T_(R,a) T_(R,b) T_(R,e)).
$
通过重新排列求和指标，并利用 $d_(a b c)$ 的不变性 @eq:d-tensor-invariance，可以得到 $[T_(R,r), cal(C)_3] = 0$。因此，对于任意不可约表示 $R$，有
$
  sum_(a,b,c) d_(a b c) T_(R,a) T_(R,b) T_(R,c) = C_3 (R) bold(1)_R.
$ <eq:cubic-casimir>
其中 $C_3 (R)$ 称为三阶 Casimir 本征值。由于 $S U(2)$ 的 $d_(a b c)$ 恒等于零，这一三阶 Casimir 算符在 $S U(2)$ 中是平凡的。

对于基本表示，利用生成元的乘积关系与 @eq:d-contraction，我们可以计算
$
  sum_(a,b) d_(a b c) T_a T_b &= 1/2 sum_(a,b) d_(a b c) {T_a,T_b} \
  &= 1/(2N) sum_a d_(a a c) bold(1)_N + 1/2 sum_(a,b,e) d_(a b c) d_(a b e) T_e \
  &= (N^2-4)/(2N) T_c.
$
因此
$
  C_3 (F) = (N^2-4)/(2N) C_F = ((N^2-1)(N^2-4))/(4N^2).
$ <eq:fundamental-cubic-casimir>
与二阶 Casimir 不同，由于共轭表示的生成元包含一个负号，且三阶 Casimir 算符是厄米的，我们得到
$
  C_3 (overline(R)) = -C_3 (R).
$
如果表示 $R$ 与其共轭表示等价，那么 $C_3 (R) = 0$。因此，伴随表示的三阶 Casimir 恒为零。特别地，对于 $S U(3)$ 的基本表示与共轭表示，有
$
  C_2 (bold(3)) = C_2 (overline(bold(3))) = 4/3, \
  C_3 (bold(3)) = 10/9, quad C_3 (overline(bold(3))) = -10/9.
$
由此可见，虽然二阶 Casimir 无法区分这两个不同的不可约表示，但三阶 Casimir 可以对它们加以区分。

==== 任意表示下的三阶迹

类似于基本表示中的定义，对于任意表示 $R$，可以引入完全对称的不变张量
$
  d_(R,a b c) := 2 tr_R ({T_(R,a),T_(R,b)} T_(R,c)).
$ <eq:symmetric-cubic-trace>
利用矩阵迹的循环性以及 @eq:dynkin-index，我们得到
$
  tr_R (T_(R,a) T_(R,b) T_(R,c)) = 1/4 d_(R,a b c) + i/2 T(R) f_(a b c).
$ <eq:representation-cubic-trace>
对于基本表示，$d_(F,a b c)=d_(a b c)$。而对于共轭表示，$d_(overline(R),a b c)=-d_(R,a b c)$。因此，实表示与赝实表示中的三阶对称迹均为零。在后续讨论手征规范理论时，我们将看到这一三阶对称迹与微扰规范反常密切相关。

一般而言，$S U(N)$ 的李代数具有 $N-1$ 个代数独立的基本 Casimir 不变量，其阶数分别为 $2,3,dots.c,N$。不过，在本书后续的场论计算中，二阶与三阶 Casimir 已经能够满足大部分讨论的需要，因此暂时不再引入更高阶的 Casimir 算符。

=== 张量积表示与不可约表示分解

此前我们主要讨论了单个表示空间中的群作用。然而，在量子场论中，我们不仅需要描述单个粒子或单个场的变换性质，还经常需要讨论多个粒子构成的复合体系，以及由多个场构成的复合算符。因此，我们需要进一步研究如何利用已有的表示构造新的表示，其中一种最重要的方法就是构造表示空间的张量积。

==== 张量积表示

设 $R_1$ 与 $R_2$ 是群 $G$ 的两个表示，其表示空间分别为 $V_1$ 与 $V_2$。在张量积空间 $V_1 ⊗ V_2$ 中，我们定义群的作用为
$
  v_1 ⊗ v_2 -> (D_1 (g) v_1) ⊗ (D_2 (g) v_2).
$
于是得到一个新的表示
$
  D_(1 ⊗ 2) (g) = D_1 (g) ⊗ D_2 (g),
$
称为表示 $R_1$ 与 $R_2$ 的*_张量积表示_*（tensor product representation）。对于单位元附近的群元素，将 $D_1 (g)$ 与 $D_2 (g)$ 展开到变换参数的一阶，可以得到张量积表示中的生成元
$
  T_(1 ⊗ 2,a) = T_(1,a) ⊗ bold(1)_2 + bold(1)_1 ⊗ T_(2,a).
$ <eq:tensor-product-generator>
这一表达式具有十分直观的意义：复合体系中的生成元等于各个子系统生成元之和。如果两个表示空间的维数分别为 $d_1$ 与 $d_2$，那么张量积表示空间的维数为 $d_1 d_2$。

不过，即使 $R_1$ 与 $R_2$ 本身均为不可约表示，它们的张量积一般也不再是不可约表示。由于 $S U(N)$ 是紧致群，其有限维表示是完全可约的，因此可以将张量积表示分解为不可约表示的直和
$
  R_1 ⊗ R_2 ≃ ⊕_R m_R R.
$
其中 $m_R$ 表示不可约表示 $R$ 在分解中出现的次数。

==== 基本表示与共轭表示的张量积

设 $u$ 与 $v$ 均为基本表示空间中的向量，满足 $u -> U u$ 与 $v -> U v$。由它们构成的矩阵 $M = u v^dagger$ 满足 $M -> U M U^(-1)$。因此，基本表示与共轭表示的张量积空间可以等价地理解为整个 $N times N$ 复矩阵空间。

对于任意矩阵 $M$，我们可以将其唯一地分解为正比于单位矩阵的部分以及无迹部分
$
  M = 1/N tr (M) bold(1)_N + (M - 1/N tr (M) bold(1)_N).
$
第一项在群变换下保持不变，因此构成一维平凡表示。第二项按照 $M_A -> U M_A U^(-1)$ 进行变换，这正是伴随表示的变换方式。由于 $upright("su") (N)$ 的复化是单李代数，其伴随表示是不可约的。因此
$
  bold(N) ⊗ overline(bold(N)) ≃ bold(1) ⊕ bold(N^2-1).
$ <eq:fundamental-antifundamental-product>
特别地，对于 $S U(2)$ 与 $S U(3)$，分别有
$
  bold(2) ⊗ overline(bold(2)) &≃ bold(1) ⊕ bold(3), \
  bold(3) ⊗ overline(bold(3)) &≃ bold(1) ⊕ bold(8).
$
在 @fig:suN-matrix-channels 中，这两个通道由取迹和去迹两个投影给出。

#figure(
  context {
    let palette = active-palette.get()
    diagram(
      spacing: (4.4em, 1.1em),
      node-stroke: 0.65pt + palette.deep,
      node-fill: palette.panel,
      edge-stroke: 0.75pt + palette.deep,
      node((0, 1), [$M in F ⊗ overline(F)$]),
      node((1, 0), [$tr(M)/N bold(1)_N$], name: <trace>),
      node((1, 2), [$M-tr(M)/N bold(1)_N$], name: <traceless>),
      node((2, 0), [$bold(1)$], stroke: none, fill: none),
      node((2, 2), [$bold(N^2-1)$], stroke: none, fill: none),
      edge((0, 1), <trace>, "->"),
      edge((0, 1), <traceless>, "->"),
      edge(<trace>, (2, 0), "->"),
      edge(<traceless>, (2, 2), "->"),
    )
  },
  kind: image,
  caption: [$F ⊗ overline(F)$ 的两个投影。迹部分是单态，无迹部分按伴随表示变换。],
) <fig:suN-matrix-channels>

==== 两个基本表示的张量积

下面考虑两个基本表示的张量积。其表示空间中的元素可以写作二阶张量 $X_(i j)$，满足群变换关系
$
  X_(i j) -> sum_(k,l) U_(i k) U_(j l) X_(k l).
$
对于任意二阶张量，我们可以将其分解为对称部分与反对称部分
$
  X_(i j) &= X_(S_2,i j) + X_(A_2,i j), \
  X_(S_2,i j) &:= 1/2 (X_(i j) + X_(j i)), \
  X_(A_2,i j) &:= 1/2 (X_(i j) - X_(j i)).
$
由于群变换在两个张量指标上具有相同的形式，这两个部分在群变换下不会彼此混合，因此分别构成不变子空间。将这两个子空间分别记为 $S_2$ 与 $A_2$，维数为 $N(N+1)/2$ 与 $N(N-1)/2$。对于 $S U(N)$，对称二阶张量表示与反对称二阶张量表示均是不可约的，因此
$
  bold(N) ⊗ bold(N) ≃ bold(frac(N(N+1),2))_S ⊕ bold(frac(N(N-1),2))_A.
$ <eq:fundamental-fundamental-product>
特别地，对于 $S U(2)$，有 $bold(2) ⊗ bold(2) ≃ bold(3)_S ⊕ bold(1)_A$。这一结果与量子力学中两个自旋 $1/2$ 体系的角动量耦合具有相同的数学结构。

==== 完全反对称张量与共轭表示

对于任意 $U in S U(N)$，由行列式条件可以得到
$
  sum_(j_1,dots.c,j_N) epsilon_(j_1 dots.c j_N) U_(j_1 i_1) dots.c U_(j_N i_N) = epsilon_(i_1 dots.c i_N).
$
因此，完全反对称张量 $epsilon_(i_1 dots.c i_N)$ 是 $S U(N)$ 的不变张量。对于一个完全反对称的 $(N-1)$ 阶张量 $X_(i_1 dots.c i_(N-1))$，我们可以利用 epsilon 张量定义
$
  Y_i := 1/((N-1)!) sum_(i_1,dots.c,i_(N-1)) epsilon_(i i_1 dots.c i_(N-1)) X_(i_1 dots.c i_(N-1)).
$
利用 epsilon 张量的不变性，可以证明 $Y_i -> sum_j (U^*)_(i j) Y_j$。因此，$N-1$ 个基本表示的完全反对称子空间恰好构成基本表示的共轭表示，即
$
  and^(N-1) bold(N) ≃ overline(bold(N)).
$
另一方面，完全反对称的 $N$ 阶张量只有一个独立分量，且由于 $det(U)=1$，该分量在群变换下保持不变。因此 $and^N bold(N) ≃ bold(1)$。

对于 $S U(3)$，由于 $N-1=2$，我们得到 $and^2 bold(3) ≃ overline(bold(3))$，从而
$
  bold(3) ⊗ bold(3) ≃ bold(6)_S ⊕ overline(bold(3))_A.
$
两个基本表示的反对称部分与共轭基本表示等价这一关系只在 $N=3$ 时成立。

==== 三个基本表示的张量积

对于 $S U(3)$，我们还经常需要考虑三个基本表示的张量积。利用此前得到的二阶张量积分解，可以写作
$
  bold(3) ⊗ bold(3) ⊗ bold(3) ≃ (bold(6) ⊗ bold(3)) ⊕ (overline(bold(3)) ⊗ bold(3)).
$
其中第二项已经由此前的讨论得到，即 $overline(bold(3)) ⊗ bold(3) ≃ bold(1) ⊕ bold(8)$。下面考虑第一项 $bold(6) ⊗ bold(3)$。由于 $bold(6)$ 对应对称的二阶张量，该张量积可以用关于前两个指标对称的三阶张量 $X_(i j k)=X_(j i k)$ 表示。

我们首先可以取出其中完全对称的部分
$
  X_(S,i j k) := 1/3 (X_(i j k) + X_(i k j) + X_(j k i)).
$
完全对称的三阶张量空间具有 $binom(5,3)=10$ 个独立分量，并构成十维不可约表示。另一方面，我们可以利用 epsilon 张量定义
$
  tensor(M,+i,-j) := sum_(k,l) epsilon_(j k l) X_(i k l).
$
由于 $X_(i k l)$ 关于前两个指标对称，$tr (M)=0$。利用 epsilon 张量的不变性，还可以验证 $M -> U M U^(-1)$。这一映射的核恰好对应完全对称的三阶张量子空间，因此其像为八维无迹矩阵空间，构成伴随表示。由完全可约性，我们得到 $bold(6) ⊗ bold(3) ≃ bold(10) ⊕ bold(8)$。最终，
$
  bold(3) ⊗ bold(3) ⊗ bold(3) ≃ bold(10) ⊕ bold(8) ⊕ bold(8) ⊕ bold(1).
$ <eq:three-fundamental-product>
其中完全对称的部分给出十重态，完全反对称的部分给出单态。两个八重态来自前两个因子的不同耦合通道，如 @fig:su3-three-fundamentals 所示。

#figure(
  context {
    let palette = active-palette.get()
    diagram(
      spacing: (4.5em, 1.05em),
      node-stroke: 0.65pt + palette.deep,
      node-fill: palette.panel,
      edge-stroke: 0.75pt + palette.deep,
      node((0, 1.5), [$bold(3) ⊗ bold(3) ⊗ bold(3)$]),
      node((1, 0.5), align(center)[$bold(6) ⊗ bold(3)$ \ 前两个指标对称]),
      node((1, 2.5), align(center)[$overline(bold(3)) ⊗ bold(3)$ \ 前两个指标反对称]),
      node((2, 0), [$bold(10)$], stroke: none, fill: none),
      node((2, 1), [$bold(8)$], stroke: none, fill: none),
      node((2, 2), [$bold(8)$], stroke: none, fill: none),
      node((2, 3), [$bold(1)$], stroke: none, fill: none),
      edge((0, 1.5), (1, 0.5), "->"),
      edge((0, 1.5), (1, 2.5), "->"),
      edge((1, 0.5), (2, 0), "->"),
      edge((1, 0.5), (2, 1), "->"),
      edge((1, 2.5), (2, 2), "->"),
      edge((1, 2.5), (2, 3), "->"),
    )
  },
  kind: image,
  caption: [$S U(3)$ 的三个基本表示先耦合前两个因子，再与第三个因子相乘。两条分支各产生一个八重态。],
) <fig:su3-three-fundamentals>

==== 张量积表示中的 Casimir 算符

最后，我们将张量积表示与此前讨论的二阶 Casimir 联系起来。根据 @eq:tensor-product-generator，张量积表示中的二阶 Casimir 算符为
$
  cal(C)_2^(1 ⊗ 2) &= sum_a (T_(1,a) ⊗ bold(1)_2 + bold(1)_1 ⊗ T_(2,a))^2 \
  &= cal(C)_2^1 ⊗ bold(1)_2 + bold(1)_1 ⊗ cal(C)_2^2 + 2 sum_a T_(1,a) ⊗ T_(2,a).
$
假设 $R_1$ 与 $R_2$ 均为不可约表示，而它们的张量积包含不可约表示 $R$，那么将上述关系限制在 $R$ 所对应的子空间上，我们便得到
$
  (sum_a T_(1,a) ⊗ T_(2,a))|_R = 1/2 (C_2 (R) - C_2 (R_1) - C_2 (R_2)) bold(1)_R.
$ <eq:tensor-product-casimir>
这一结果表明，当我们已知两个表示的张量积分解及各个不可约表示的二阶 Casimir 时，便可以直接得到两个生成元之间的缩并算符在不同不可约子空间中的本征值。

例如，对于两个基本表示的张量积，利用 @eq:suN-completeness 可以得到
$
  sum_a T_a ⊗ T_a = 1/2 (P_12 - 1/N bold(1)),
$
其中交换算符 $P_12$ 的作用定义为 $P_12 (u ⊗ v) = v ⊗ u$。该算符在对称子空间与反对称子空间中的本征值分别为 $+1$ 与 $-1$。因此，
$
  (sum_a T_a ⊗ T_a)|_(S_2) &= (N-1)/(2N) bold(1)_(S_2), \
  (sum_a T_a ⊗ T_a)|_(A_2) &= -(N+1)/(2N) bold(1)_(A_2).
$
代入 @eq:tensor-product-casimir，得到两个基本表示的对称与反对称二阶张量表示的二阶 Casimir 本征值
$
  C_2 (S_2) &= 2 C_F + (N-1)/N = ((N-1)(N+2))/N, \
  C_2 (A_2) &= 2 C_F - (N+1)/N = ((N+1)(N-2))/N.
$
特别地，对于 $S U(3)$，我们有 $C_2 (bold(6))=10/3$ 与 $C_2 (overline(bold(3)))=4/3$。因此，我们不必首先构造高维表示中每一个生成元的具体矩阵，就可以利用张量积分解与完备性关系计算相应的 Casimir 本征值。

对于 $S U(3)$ 中基本表示与共轭表示的张量积，同样利用 @eq:tensor-product-casimir，可以得到单态与八重态通道中的生成元缩并本征值分别为 $-4/3$ 与 $1/6$。而对于两个基本表示，色反三重态与色六重态通道中的本征值分别为 $-2/3$ 与 $1/3$。在后续非阿贝尔规范场论的讨论中，我们将看到这些数值与不同内部表示通道中的相互作用密切相关。

用显式矩阵构造 $S U(2)$ 的低维表示，见 @prob:su2-representations。用 $S U(3)$ 的生成元矩阵计算 Dynkin 指标、对称迹与 Casimir，见 @prob:su3-representations。

== 练习


#exercise(title: "")[证明：@eq:delta_F_piphi]


== 习题


#problem(title: "从顶点的三动量守恒到连通散射的四动量守恒", label: <prob:connected-dyson-delta>)[
  设 $V=V_I (0)$ 的每个正规序核只含一个整体三动量守恒因子，其余部分不含任何子集团独立守恒的 $delta$ 函数。在 @eq:dyson-series 中，每插入一次 $V_I (t)$ 就多一个顶点。为什么把若干顶点连起来以后，对外态只留下一份整体守恒条件？以下令 $P_alpha,P_beta$ 分别为入态和出态的总四动量。

  + 先看两个顶点通过一条三动量为 $vb(k)$ 的内部线相连的项。记 $vb(Q)_1,vb(Q)_2$ 为分别从外线净流入两个顶点的三动量。计算
    $
      integral dd(vb(k),3) delta^3 (vb(Q)_1-vb(k)) delta^3 (vb(Q)_2+vb(k)).
    $
    指出哪一个条件确定内部动量，哪一个条件留下来约束外态。

  + 在二阶项的两个顶点间插入能量为 $E_gamma$ 的自由中间态。由 $V_I (t)=e^(i H_0 t)V e^(-i H_0 t)$ 写出 $t_1<t_2$ 时两个矩阵元的时间相位。换元 $T=t_1$、$tau=t_2-t_1$，分别对共同时间与时间间隔积分。对后一个积分加入 $e^(-epsilon tau)$，最后令 $epsilon -> 0^+$，验证时间积分给出
    $
      2pi delta(E_beta-E_alpha) i/(E_beta-E_gamma+i 0^+).
    $
    为什么把对 $tau$ 的积分也写成能量守恒 $delta$ 函数会改变结果？

  + 推广到有 $n$ 个顶点、$I$ 条内部线的连通项。从内部线中选出一棵生成树，即用 $n-1$ 条线连通全部顶点而不形成闭圈。以树外动量为积分变量，从树的叶节点开始，逐个用顶点条件消去树线动量。证明最后一个条件只涉及 $vb(P)_beta-vb(P)_alpha$，并数出剩余的独立圈动量。再对任一固定时间排序取 $T=t_1$、$tau_j=t_(j+1)-t_j$，证明共同时间的系数恰为 $E_beta-E_alpha$。采用 @eq:problem-invariant-amplitude 的约定，把空间与时间两部分合并，得到
    $
      S^C_(beta alpha)=i(2pi)^4 delta^4 (P_beta-P_alpha) cal(M)_(beta alpha).
    $
    说明这里的“一个”指整体外部守恒因子的个数。中间态上壳时，余下的振幅还可能出现什么奇异性？

  + 最后把图拆成互不相连的 $A,B$ 两组。固定每组内部的时间顺序，列出或画出两组顶点的所有交错排序。说明为什么对这些排序求和后，两组时间积分的区域恰好拼成直积。由此证明每组都有独立的共同时间积分和整体三动量约束，并将结果与 @sec:cluster-decomposition 中两个独立散射实验的因子化联系起来。
]

#problem(title: "空间动量作为平移生成元", label: <prob:momentum-generator>)[
  考虑具有空间平移对称性的实标量场 $Phi$ 及其正则动量 $Pi$。取度规 $eta = diag(1,-1,-1,-1)$，并假定空间分部积分的边界项为零。

  + 从正则能量动量张量 @eq:canonical-energy-momentum-tensor 出发，用 $Pi = pdv(cal(L), dot(Phi))$ 写出 $tensor(T,+0,-i)$。先在经典场层面验证
    $
      P_i = integral dd(vb(x), 3) Pi (t, vb(x)) partial_i Phi (t, vb(x)).
    $
    再将指标升起，用三维梯度 $nabla$ 写出三动量 $vb(P)=(P^1,P^2,P^3)$，注意 $partial^i=-partial_i$。

  + 正则量子化后，将被积式中的乘积取为对称序 $(Pi partial_i Phi + (partial_i Phi) Pi)/2$。由等时正则对易关系逐项验证
    $
      [P_i, Phi (t, vb(y))] &= -i partial_i Phi (t, vb(y)), \
      [P_i, Pi (t, vb(y))] &= -i partial_i Pi (t, vb(y)).
    $
    在第二式中，先写出对积分变量 $vb(x)$ 求导的 $delta$ 函数，再作分部积分。

  + 取常量位移 $vb(a)$，令 $U(vb(a))=exp(i a^i P_i)$。将 $U(vb(a))^(-1) O U(vb(a))$ 展开到位移的一阶，对 $O=Phi (t, vb(y))$ 和 $O=Pi (t, vb(y))$ 分别验证，上式给出的正是把场的自变量从 $vb(y)$ 平移到 $vb(y)-vb(a)$ 所产生的变化。
]

#problem(title: "自由电磁场的 Belinfante–Rosenfeld 能量动量张量", label: <prob:belinfante-maxwell>)[
  考虑无源经典电磁场，取度规 $eta=diag(1,-1,-1,-1)$，以 $A_alpha$ 为场变量。Lagrange 密度为 $cal(L)=-1\/4 F_(mu nu) F^(mu nu)$，其中 $F_(mu nu)=partial_mu A_nu-partial_nu A_mu$。

  + 计算 $pdv(cal(L), partial_mu A_alpha)$ 并写出正则张量 $T^(mu nu)$。将 $A'_alpha (x') = tensor((Lambda^(-1)),+beta,-alpha) A_beta (x)$ 展开到一阶，按 @eq:infinitesimal-lorentz-transformation 提取自旋项，再用 @eq:lorentz-noether-current 求自旋流 $S^(mu,rho sigma)$。

  + 将自旋流代入 @eq:belinfante-superpotential，化简 $B^(lambda mu nu)$，再按 @eq:belinfante-energy-momentum-tensor 改进正则张量。展开散度，指出哪一项借助无源 Maxwell 方程 @eq:em-eom 消失，并验证其余各项合成
    $
      T_"B"^(mu nu)
      = -F^(mu lambda) tensor(F,+nu,-lambda)
        + 1/4 eta^(mu nu) F_(rho sigma) F^(rho sigma).
    $

  + 验证所得张量在 $mu,nu$ 互换下对称，并在规范变换 $A_mu arrow.r A_mu+partial_mu chi$ 下保持不变。采用 $F^(0 i)=-E^i$ 和 $F^(i j)=-epsilon^(i j k) B^k$，求出 $T_"B"^(0 0)$ 和 $T_"B"^(0 i)$，分别与电磁场的能量密度和 Poynting 矢量比较。
]

#problem(title: "SU(2) 的二重态、单态与三重态", label: <prob:su2-representations>)[
  取 $V=CC^2$，用 @eq:pauli-matrices 中的 Pauli 矩阵定义 $T_a=sigma_a/2$。令 $e_+=vec(1,0)$、$e_-=vec(0,1)$。

  + 直接计算 $[T_1,T_2]$ 及其循环置换，验证 $[T_a,T_b]=i sum_c epsilon_(a b c) T_c$ 和 $tr(T_a T_b)=delta_(a b)/2$。写出 $T_3$ 以及 $T_1 plus.minus i T_2$ 对 $e_+$、$e_-$ 的作用，并据此验证 $sum_a T_a T_a=3/4 bold(1)_2$。

  + 写出 $C=i sigma_2$ 的矩阵。检查 $C T_a C^(-1)=-(T_a)^*$，再对 $U=exp(i sum_a alpha^a T_a)$ 验证 $C U C^(-1)=U^*$。直接展开 $U^top C U$ 并提取 $det(U)$，说明 $C$ 给出的双线性型为何不变。结合 $C^top=-C$，判断二重态属于实、赝实还是复表示。

  + 按 @eq:tensor-product-generator 在 $V ⊗ V$ 上构造生成元
    $
      cal(T)_a = T_a ⊗ bold(1)_2 + bold(1)_2 ⊗ T_a.
    $
    先对四个乘积基矢交换两个因子。对 $e_+ ⊗ e_-$ 与 $e_- ⊗ e_+$ 分别取归一化的和与差，就得到两个 $cal(T)_3$ 本征值为零的态。求四个态的 $cal(T)_3$ 本征值，并逐一作用 $cal(T)_1 plus.minus i cal(T)_2$。验证反对称态被全部生成元湮灭，三个对称态由升降算符相互连接，从而得到 $bold(2) ⊗ bold(2) ≃ bold(1) ⊕ bold(3)$。

  + 用第二问的等价映射将 $V ⊗ V$ 化为 $V ⊗ overline(V)$，再用 $u ⊗ overline(v) arrow.r u v^dagger$ 将其写成 $2 times 2$ 矩阵空间。把矩阵分为迹部分与由 $sigma_1,sigma_2,sigma_3$ 张成的无迹部分。写出无穷小共轭对这三个基矩阵的作用，说明三重态就是伴随表示。利用第三问的升降算符结果，计算单态和三重态上 $sum_a cal(T)_a^2$ 的本征值。
]

#problem(title: "SU(3) 的显式生成元与 Casimir 算符", label: <prob:su3-representations>)[
  使用 @eq:gell-mann-matrices 的 Gell-Mann 基底与 @eq:generator-normalization 的迹归一化。记 $F=bold(3)$、$overline(F)=overline(bold(3))$、$A=bold(8)$。

  + 把 $T_(F,a)=lambda_a/2$ 写成八个显式的 $3 times 3$ 矩阵。再用 @eq:conjugate-representation-generator 写出 $T_(overline(F),a)$ 的八个矩阵，说明哪些矩阵相对于基本表示变号。

  + 在基底 $(T_1,dots.c,T_8)$ 上计算 $T_(A,a)$。先用 $f_(a b c)=-2i tr([T_a,T_b]T_c)$ 计算九个独立的非零分量 $f_123,f_147,f_156,f_246,f_257,f_345,f_367,f_458,f_678$，再用全反对称性和 @eq:adjoint-representation-generator 写出八个 $8 times 8$ 矩阵。可只列非零元的行、列与数值，并用 $(T_(A,3))_(1 2)=-i$ 检查行列顺序。由两问所得的生成元，写出 $U(alpha)$ 在三个表示中的矩阵指数形式。

  + 对 $R=F,overline(F),A$ 分别计算 $tr_R(T_(R,3)^2)$，利用 @eq:dynkin-index 得到 $T(R)$，再由 @eq:casimir-index-relation 求 $C_2(R)$。

  + 由 @eq:symmetric-cubic-trace 直接计算 $d_(F,1 1 8)$、$d_(F,1 4 6)$ 和 $d_(F,8 8 8)$。用共轭基本表示的矩阵重算这三个分量，并说明变号规律。对于伴随表示，先求 $T_(A,a)^top$，再对定义 $d_(A,a b c)$ 的迹取转置，证明它的所有分量为零。

  + 对 @eq:cubic-casimir 取迹，用 @eq:representation-cubic-trace 将结果写成 $d_(a b c)$ 与 $d_(R,a b c)$ 的缩并。指出为何含 $f_(a b c)$ 的项消失，再用 @eq:d-contraction 求三个表示的 $C_3(R)$。比较 $C_2$ 和 $C_3$ 对三重态与反三重态的区分能力。
]


#problem(title: "验证经典 Yang–Mills 拉氏量的规范不变性", label: <prob:ym-gauge-invariance>)[
  考虑 @eq:ym-scalar-lagrangian 中与标量多重态耦合的规范场，沿用生成元的迹归一化 @eq:generator-normalization。在有限局域变换 $Phi'=U(x)Phi$ 下，逐项验证 $cal(L)'(x)=cal(L)(x)$。

  + 将 $A'_mu=U A_mu U^(-1)-i/g (partial_mu U) U^(-1)$ 代入 $D'_mu Phi'$，写出两个含 $partial_mu U$ 的项，验证它们抵消。再利用 $U^dagger U=1$，分别验证标量场的动能项和质量项保持不变。

  + 对任意标量多重态 $chi(x)$，利用上一问计算 $[D'_mu,D'_nu](U chi)$。由 $[D_mu,D_nu]=-i g F_(mu nu)$ 推出场强的变换律 $F'_(mu nu)=U F_(mu nu) U^(-1)$。

  + 将 $F_(mu nu)=F^a_(mu nu) T_a$ 代入 $tr(F_(mu nu) F^(mu nu))$，确定它与 $F^a_(mu nu) F^(a mu nu)$ 的比例系数。利用场强的变换律和迹的循环性，验证规范场动能项在每个时空点保持不变。
]

#problem(title: "Wilson 环的规范不变性", label: <prob:wilson-loop>)[
  在 $S U(N)$ 的基本表示中，沿用 @prob:ym-gauge-invariance 的约定 $D_mu = partial_mu - i g A_mu$。设有向曲线 $C$ 由 $z(s)$ 参数化，$0 <= s <= 1$，起点为 $x$，终点为 $y$。将内部态 $v(0)$ 沿曲线平行移动到 $z(s)$，记所得向量为 $v(s) = V(s) v(0)$。

  + 将平行移动条件 $dot(z)^mu D_mu v = 0$ 写成矩阵 $V(s)$ 的微分方程，并给出 $V(0)$。沿路径迭代积分至 $g^2$ 阶，说明为什么较大参数处的规范场矩阵应排在左边。由此解释平行移动矩阵（Wilson 线）中路径排序符号 $cal(P)$ 的含义：
    $
      V_C (y,x) = V(1) = cal(P) exp (i g integral_C A_mu (z) dd(z^mu)).
    $

  + 作有限规范变换 $A'_mu = U A_mu U^(-1) - i/g (partial_mu U) U^(-1)$。对 $U(z(s)) V(s) U^(-1) (x)$ 求导，利用链式法则验证它满足由 $A'_mu$ 决定的平行移动方程和初始条件。由此写出 $V_C (y,x)$ 的变换律，指出起点和终点处的两个群矩阵分别作用在哪一侧。

  + 令 $C$ 闭合，即 $y=x$，并在基本表示中定义 Wilson 环 $W(C) = (1/N) tr (V_C (x,x))$。利用上一问的端点变换律，证明 $W'(C)=W(C)$。若省去迹，绕闭合曲线一周得到的矩阵本身又怎样变换？
]

#problem(title: "Poisson 括号与 Lie 导数", label: <prob:Lie_derv>)[


在本节中，我们已经看到，辛形式 $omega$ 的非退化性使得相空间上的每一个光滑函数 $f$ 都可以诱导出一个哈密顿矢量场 $X_f$，即
$
    iota_(X_f) (omega) = dd(f)
$
因此，我们可以通过辛形式定义两个函数之间的 Poisson 括号
$
    {f,g} := omega(X_f,X_g)
$

下面我们将进一步考察 Poisson 括号的几何意义，并讨论它与矢量场之间的 Lie 括号的关系. 为此，我们首先介绍微分几何中的另一个重要概念，即 _Lie 导数_ (Lie derivative).

设 $X$ 是流形 $M$ 上的一个光滑矢量场，其所生成的局部流记作
$
    phi_s : M arrow.r M
$
其中 $phi_0 = upright(id)$，并且满足
$
    frac(d phi_s (q), d s) = X(phi_s (q))
$
因此，$phi_s (q)$ 描述了从流形上的一点 $q$ 出发，沿着矢量场 $X$ 的积分曲线运动参数距离 $s$ 后所到达的点.


#figure(
  canvas(length: 1.5cm, {
    import draw: *

    let field-color = rgb("#94a3b8")
    let curve-color = rgb("#2563eb")
    let vector-color = rgb("#c2413b")

    // 积分曲线 y = 1 + 0.06 x^2
    let curve-y(x) = 1 + 0.06 * x * x

    // 矢量场 X = (1, 0.12 x)
    let field(x, y, scale) = (
      x + scale,
      y + scale * 0.12 * x,
    )

    // 流形的局部区域
    rect(
      (0, 0), (6.7, 4.0),
      stroke: gray + 0.1pt,
      fill: rgb("#fafafa"),
    )

    // 绘制背景矢量场
    for i in range(6) {
      for j in range(4) {
        let x = 0.6 + i
        let y = 0.5 + 0.85 * j

        line(
          (x, y),
          field(x, y, 0.55),
          stroke: field-color + 0.7pt,
          mark: (
            end: "stealth",
            fill: field-color,
            scale: 0.65,
          ),
        )
      }
    }

    // 积分曲线上的采样点
    let points = range(101).map(i => {
      let x = 0.4 + 5.7 * i / 100
      (x, curve-y(x))
    })

    // 绘制积分曲线
    line(
      ..points,
      stroke: curve-color + 1.5pt,
    )

    // 初始点 q
    let q = (1.2, curve-y(1.2))

    // 流映射 phi_s(q)
    let qs = (4.0, curve-y(4.0))

    // 绘制两个点处的矢量场
    for point in (q, qs) {
      line(
        point,
        field(point.at(0), point.at(1), 0.96),
        stroke: vector-color + 1.2pt,
        mark: (
          end: "stealth",
          fill: vector-color,
        ),
      )

      circle(
        point,
        radius: 0.065,
        fill: curve-color,
        stroke: none,
      )
    }

    // 标记流形和积分曲线
    content((0.3, 3.7), $M$)
    content((5.7, 3.5), $C_q$)

    // 标记积分曲线上的点
    content(
      (q.at(0), q.at(1) - 0.28),
      $q$,
    )

    content(
      (qs.at(0), qs.at(1) - 0.28),
      $phi_s (q)$,
    )

    // 标记切矢量
    content(
      (2.15, 1.0),
      text(fill: vector-color)[$X_q$],
    )

    content(
      (5.15, 2.10),
      text(fill: vector-color)[$X_(phi_s (q))$],
    )
  }),
  caption: [
    矢量场及其积分曲线.
    从初始点 $q$ 出发，沿矢量场 $X$ 运动，
    经过流参数 $s$ 后到达 $phi_s (q)$.
    积分曲线上每一点的切矢量均等于
    矢量场在该点处的取值.
  ],
)<fig:integral-curve>




对于流形上的一个张量场 $A$，我们希望考察它沿着矢量场 $X$ 发生的变化. 然而，不同点处的张量一般属于不同的张量空间，因此不能直接进行比较. 为此，我们利用流映射的拉回，将不同点处的张量拉回到同一点，并定义
$
    cal(L)_X A
    := evaluated(
        frac(d, d s) phi_s^* A
    )_(s=0)
$
我们将其称为张量场 $A$ 沿矢量场 $X$ 的 Lie 导数.

特别地，对于一个光滑函数 $f$，由于
$
    phi_s^* f = f compose phi_s
$
因此有
$
    cal(L)_X f
    = evaluated(
        frac(d, d s) f(phi_s (q))
    )_(s=0)
    = X(f)
    = dd(f)(X)
$
即函数的 Lie 导数就是该函数沿矢量场方向的方向导数.

对于另一个矢量场 $Y$，其 Lie 导数可以写成
$
    cal(L)_X Y = [X,Y]
$
其中 $[X,Y]$ 称为两个矢量场之间的 _Lie 括号_ (Lie bracket). 将矢量场看作作用于光滑函数上的微分算符，则 Lie 括号可以通过算符的对易关系定义
$
    [X,Y](f) = X(Y(f)) - Y(X(f))
$
在局部坐标下，若有
$
    X = X^i pdv(,q^i),
    quad
    Y = Y^i pdv(,q^i)
$
则其 Lie 括号为
$
    [X,Y]
    = (
        X^j pdv(Y^i,q^j)
        - Y^j pdv(X^i,q^j)
    ) pdv(,q^i)
$

另一方面，对于流形上的任意微分形式 $alpha$，Lie 导数、内乘与外微分之间满足如下的 Cartan 恒等式
$
    cal(L)_X alpha
    = dd(iota_X alpha) + iota_X dd(alpha)
$
此外，Lie 导数与内乘之间还满足
$
    cal(L)_X (iota_Y alpha)
    - iota_Y (cal(L)_X alpha)
    = iota_([X,Y]) alpha
$
利用这些结果，我们可以进一步研究哈密顿力学中的几何结构.

(1) *Poisson 括号的局部坐标表示.*

考虑相空间 $(T^* M,omega)$，其中正则辛形式为
$
    omega = dd(q^i) and dd(p_i)
$
利用哈密顿矢量场的定义，证明
$
    X_f
    = pdv(f,p_i) pdv(,q^i)
    - pdv(f,q^i) pdv(,p_i)
$
进一步证明，Poisson 括号可以写成
$
    {f,g}
    = pdv(f,q^i) pdv(g,p_i)
    - pdv(f,p_i) pdv(g,q^i)
$
特别地，计算如下三个 Poisson 括号
$
    {q^i,q^j},
    quad
    {p_i,p_j},
    quad
    {q^i,p_j}
$
并说明为什么我们将 $(q^i,p_i)$ 称为一组正则坐标.

(2) *Poisson 括号与 Lie 导数.*

利用哈密顿矢量场的定义
$
    iota_(X_f) omega = dd(f)
$
证明
$
    {f,g}
    = dd(f)(X_g)
    = cal(L)_(X_g) f
$
因此，两个函数之间的 Poisson 括号可以理解为一个函数沿另一个函数所诱导的哈密顿矢量场的 Lie 导数.

特别地，证明对于任意不显含时间的相空间函数 $f$，其动力学演化可以写成
$
    frac(d f,d t)
    = cal(L)_(X_H) f
    = {f,H}
$

(3) *哈密顿流与辛结构.*

利用 Cartan 恒等式以及辛形式的闭性
$
    dd(omega) = 0
$
证明任意哈密顿矢量场 $X_f$ 均满足
$
    cal(L)_(X_f) omega = 0
$
若将 $X_f$ 所生成的局部流记为 $phi_s$，进一步说明
$
    phi_s^* omega = omega
$
即哈密顿矢量场所生成的流保持相空间上的辛结构不变.

特别地，当 $f=H$ 时，说明为什么体系的动力学演化可以看作相空间上的一个保持辛结构的变换.

(4) *Poisson 括号与 Lie 括号.*

对于两个相空间函数 $f,g$，我们可以分别考察它们之间的 Poisson 括号 ${f,g}$，以及相应哈密顿矢量场之间的 Lie 括号 $[X_f,X_g]$.

利用 Lie 导数与内乘之间的关系
$
    iota_([X_f,X_g]) omega
    = cal(L)_(X_f) (iota_(X_g) omega)
    - iota_(X_g) (cal(L)_(X_f) omega)
$
以及第 (3) 问的结果，证明
$
    iota_([X_f,X_g]) omega
    = -dd({f,g})
$
进一步利用辛形式的非退化性，证明
$
    [X_f,X_g] = -X_({f,g})
$

这一结果说明，相空间上的 Poisson 括号与哈密顿矢量场之间的 Lie 括号具有直接的对应关系.

(5) *Poisson 括号的基本性质.*

利用前面得到的结果，证明 Poisson 括号满足如下性质.

- 双线性 (bilinearity)：
  $
      {a f+b g,h} = a {f,h}+b {g,h}
  $
  $
      {f,a g+b h} = a {f,g}+b {f,h}
  $
  其中 $a,b in bb(R)$.

- 反对称性 (antisymmetry)：
  $
      {f,g} = -{g,f}
  $

- Leibniz 法则 (Leibniz rule)：
  $
      {f,g h} = {f,g} h + g {f,h}
  $

- Jacobi 恒等式 (Jacobi identity)：
  $
      {f,{g,h}}
      + {g,{h,f}}
      + {h,{f,g}} = 0
  $

提示：对于 Jacobi 恒等式，可以考虑 Lie 括号作用于任意相空间函数 $h$ 的结果
$
    [X_f,X_g](h)
    = X_f(X_g(h)) - X_g(X_f(h))
$
并利用第 (4) 问中得到的 Lie 括号与 Poisson 括号之间的关系.

由此说明，相空间上的光滑函数空间 $C^infinity (T^* M)$ 在 Poisson 括号下构成一个 Lie 代数. 此外，由于 Poisson 括号还满足关于普通函数乘法的 Leibniz 法则，因此这一结构又被称为 _Poisson 代数_ (Poisson algebra).

(6) *守恒量与 Poisson 括号.*

假设相空间函数 $f,g$ 均不显含时间，并且都是体系的守恒量，即
$
    {f,H} = 0,
    quad
    {g,H} = 0
$
利用 Jacobi 恒等式，证明
$
    {{f,g},H} = 0
$
即两个守恒量之间的 Poisson 括号仍然是一个守恒量.

因此，体系中所有不显含时间的守恒量在 Poisson 括号下也构成一个 Lie 代数.

(7) *Liouville 定理.*

对于一个 $2n$ 维辛流形，我们可以利用辛形式构造一个最高阶微分形式
$
    Omega
    = frac(1,n!) omega^(and n)
    = frac(1,n!)
    underbrace(
        omega and omega and dots.c and omega,
        n "个"
    )
$
我们将其称为 _Liouville 体积形式_ (Liouville volume form).

利用 Lie 导数关于外积的 Leibniz 法则
$
    cal(L)_X (alpha and beta)
    = (cal(L)_X alpha) and beta
    + alpha and (cal(L)_X beta)
$
以及第 (3) 问的结果，证明
$
    cal(L)_(X_H) Omega = 0
$
即哈密顿流不仅保持相空间的辛结构，而且保持由辛结构所诱导的相空间体积.

这一结果被称为 _Liouville 定理_. 试着从相空间中一族动力学轨迹的角度解释这一结果的物理意义.
]



#problem(title: "经典弦的规范对称性", label: <prob:cl_string-gauge-invariance>)[
在本节中，我们已经讨论了自由相对论粒子的重参数不变性及其所导致的约束结构. 下面我们将这一问题推广到经典相对论弦. 与粒子不同，弦是一个一维的空间延展对象，因此它在时空中的运动不再由一条世界线描述，而是由一个二维的_世界面_ (worldsheet) 描述.

我们将世界面看作如下的流形映射
$
    X : Sigma arrow.r M, quad
    zeta^a arrow.r.bar X^mu (zeta)
$
其中 $Sigma$ 是二维世界面，$M$ 是 $D$ 维 Minkowski 时空. 世界面上的局部坐标记为
$
    zeta^0 = tau, quad zeta^1 = sigma
$
此外，我们在世界面上引入一个独立的 Lorentz 度规 $h_(a b) (zeta)$，并考虑如下的 _Polyakov 作用量_
$
    S[X, h] = - frac(T_s, 2)
    integral dd(tau) dd(sigma)
    sqrt(-h) h^(a b)
    partial_a X^mu partial_b X_mu
$
其中 $T_s$ 是弦张力，$h = det(h_(a b))$，而 $h^(a b)$ 是世界面度规的逆矩阵. 这里 $X^mu$ 与 $h_(a b)$ 均视为独立的动力学变量.

为避免边界条件带来的额外问题，我们考虑闭弦，并要求所有动力学变量关于 $sigma$ 满足周期性边界条件.

(1) 首先考虑世界面的重参数变换
$
    zeta^a arrow.r zeta'^a = f^a (zeta)
$
其中 $f : Sigma arrow.r Sigma$ 是一个保持定向的微分同胚. 注意 $X^mu$ 在世界面上是标量场，而 $h_(a b)$ 是二阶协变张量场. 写出它们在重参数变换下的变换规律，并证明 Polyakov 作用量具有重参数不变性.

进一步考虑无穷小微分同胚
$
    f_epsilon^a (zeta)
    = zeta^a + epsilon xi^a (zeta)
    + O (epsilon^2)
$
试着利用世界面映射 $X$ 的推前映射，得到 $X^mu$ 的无穷小规范变换
$
    delta_xi X^mu = xi^a partial_a X^mu
$
并利用 Lie 导数写出 $h_(a b)$ 的无穷小变换. 这一规范对称性由几个独立的局域函数所描述？相应的规范群是否是有限维的？

(2) 与自由相对论粒子不同，Polyakov 作用量还具有另一种局域规范对称性. 考虑如下的世界面度规变换
$
    h_(a b) (zeta) arrow.r
    e^(2 omega (zeta)) h_(a b) (zeta)
$
同时保持 $X^mu (zeta)$ 不变，其中 $omega (zeta)$ 是任意光滑函数.

分别考察 $h^(a b)$ 与 $sqrt(-h)$ 的变换规律，并证明 Polyakov 作用量在上述变换下保持不变. 我们将这一对称性称为 _Weyl 对称性_ (Weyl symmetry).

试着解释为什么这一对称性的存在与世界面的维数 $dim Sigma = 2$ 密切相关.

(3) 分别对 $X^mu$ 与 $h^(a b)$ 作变分，从而得到相应的 Euler--Lagrange 方程
$
    frac(delta S, delta X^mu) = 0, quad
    frac(delta S, delta h^(a b)) = 0
$
为了方便，我们定义世界面上的能量动量张量
$
    T_(a b) = - frac(2, sqrt(-h))
    frac(delta S, delta h^(a b))
$
试着给出 $T_(a b)$ 的具体形式，并证明其迹恒等地为零，即
$
    h^(a b) T_(a b) equiv 0
$
这一恒等式是否需要使用运动方程？它与 Weyl 对称性有什么关系？

(4) 下面考虑规范固定. 注意世界面度规 $h_(a b)$ 是一个对称的二阶张量，因此具有三个独立分量. 另一方面，体系同时具有重参数不变性和 Weyl 对称性.

利用这些规范自由度，我们可以在局部选取如下的度规
$
    h_(a b) = eta_(a b)
    = mat(1, 0; 0, -1)
$
我们将其称为_共形规范_ (conformal gauge).

在共形规范下，写出 Polyakov 作用量以及 $X^mu$ 所满足的运动方程. 此外，证明原本由世界面度规的变分得到的运动方程可以写为
$
    dot(X)^2 + (X')^2 &= 0 \
    dot(X) dot.op X' &= 0
$
其中我们约定
$
    dot(X)^mu = frac(partial X^mu, partial tau),
    quad
    (X')^mu = frac(partial X^mu, partial sigma)
$
上述两个条件是经典弦的约束条件. 注意，即使我们已经选择了共形规范，这些约束也不能被丢弃.

(5) 共形规范是否已经完全消除了体系的规范自由度？为了回答这一问题，引入世界面上的光锥坐标
$
    zeta^+ = tau + sigma, quad
    zeta^- = tau - sigma
$
考察如下的重参数变换
$
    zeta^+ arrow.r f^+ (zeta^+), quad
    zeta^- arrow.r f^- (zeta^-)
$
证明在适当的 Weyl 变换下，这一变换仍然能够保持共形规范. 因此，共形规范仍然存在剩余的规范对称性.

(6) 最后，我们考虑经典弦的哈密顿形式. 定义正则动量
$
    P_mu = frac(partial cal(L), partial dot(X)^mu)
$
以及等时 Poisson 括号
$
    {X^mu (tau, sigma), P_nu (tau, sigma')}
    = delta^mu_nu delta (sigma - sigma')
$
试着将第 (4) 问中得到的两个约束写成关于 $X^mu$ 与 $P_mu$ 的相空间函数，并通过计算其 Poisson 括号，判断它们是第一类约束还是第二类约束.

在消除约束以及剩余的规范自由度之后，经典相对论弦在世界面的每一个空间点上具有多少个独立的物理构型自由度？

试着将这一结果与本节讨论的自由相对论粒子进行比较.

]


