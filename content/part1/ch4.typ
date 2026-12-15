
#import "../../lib.typ": *
= 路径积分与泛函形式
我们已经看到量子场论可以用正则形式描述，本章将试图建立对于正则场论的路径积分方法，进一步的我们将发展泛函形式的量子场论. 这些方法不仅用于微扰求解，亦可给出更多的非微扰洞察.
== 高斯型泛函积分

在量子场论中, 我们通常需要对具有无穷多个自由度的场构型进行积分. 
这类积分被称为泛函积分. 为了理解泛函积分的基本性质, 我们首先考察有限维空间中的高斯积分, 并在此基础上将积分变量推广为场构型.

根据积分变量所满足的代数关系, 我们可以将高斯型泛函积分分为玻色型泛函积分与费米型泛函积分. 前者的积分变量为普通的实数或复数, 而后者的积分变量则为满足反对易关系的Grassmann变量.

=== 玻色型泛函

==== 实变量

我们首先考虑一维实变量的Gauss积分
$
    I = integral dd(x) exp(-1/2 a x^2 + b x)
    = sqrt((2pi)/a) exp(b^2/(2a))
$
其中 $a,b in bb(R)$, 且要求 $a>0$ 以保证积分的收敛性.

将其推广至 $N$ 维实变量的情形, 我们考虑积分
$
    I = integral dd(x,[N])
    exp(-1/2 x^T A x + J^T x)
$
其中 $x,J in bb(R)^N$, 而 $A$ 是一个 $N times N$ 的实对称正定矩阵, 即对于任意非零向量 $x$, 均有
$
    x^T A x > 0
$
根据实对称矩阵的谱定理, 存在正交矩阵 $P$, 使得
$
    A = P^(-1) D P = P^T D P
$
其中 $D$ 是由 $A$ 的本征值构成的对角矩阵. 由于 $A$ 是正定矩阵, 因此其所有本征值均为正数.

引入新的积分变量 $y=P x$, 注意到正交变换不改变积分测度, 我们可以将原积分分解为一系列相互独立的一维Gauss积分, 从而得到
$
    I &= integral dd(y,[N])
    exp(
      -1/2 y^T D y + J^T P^T y
    ) \
    &= sqrt((2pi)^N/det(A))
    exp(1/2 J^T A^(-1) J)
$<eq:gauss_integral_NR>

进一步, 我们考虑上述积分在 $N arrow.r infinity$ 下的推广. 此时, 有限维向量的离散指标被连续的时空坐标所取代, 积分变量 $x_i$ 相应地推广为场构型 $phi(x)$, 而矩阵 $A$ 则推广为作用在场构型上的积分核 $cal(D)(x,y)$.

由此, 我们可以定义高斯型泛函积分
$
    Z[J] = integral cal(D) phi
    exp[
      -1/2 integral dd(x,4) dd(y,4)
      phi(x) cal(D)(x,y) phi(y)
      + integral dd(x,4) J(x) phi(x)
    ]
$<eq:gauss_integral_FR>
其中 $cal(D) phi$ 表示对所有场构型进行积分的泛函测度, 而 $J(x)$ 是与场 $phi(x)$ 耦合的外源.

假设积分核 $cal(D)(x,y)$ 是对称正定的, 即
$
    cal(D)(x,y) = cal(D)(y,x)
$
且对于定义域内任意非零场构型 $phi$, 均有
$
    integral dd(x,4) dd(y,4)
    phi(x) cal(D)(x,y) phi(y) > 0
$
在适当的正则化与边界条件下, 仿照@eq:gauss_integral_NR, 我们可以形式地将上述泛函积分写作
$
    Z[J] = cal(N) exp[
      1/2 integral dd(x,4) dd(y,4)
      J(x) cal(D)^(-1) (x,y) J(y)
    ]
$
其中逆积分核 $cal(D)^(-1) (x,y)$ 满足
$
    integral dd(z,4)
    cal(D)(x,z) cal(D)^(-1) (z,y)
    = delta^((4)) (x-y)
$
而与外源无关的归一化因子可以形式地表示为
$
    cal(N) = lim_(N arrow.r infinity)
    sqrt((2pi)^N/det(A_N))
$
其中 $A_N$ 是积分核 $cal(D)$ 在有限维正则化下所对应的矩阵. 一般而言, 该无穷维极限需要通过适当的正则化来定义. 不过, 在计算归一化关联函数时, 这一与外源无关的因子通常可以被消去.

事实上, 除了将有限维高斯积分直接推广至无穷维空间之外, 我们还可以利用泛函变分的方法求解@eq:gauss_integral_FR.

为此, 我们引入泛函
$
    S[phi] =
    1/2 integral dd(x,4) dd(y,4)
    phi(x) cal(D)(x,y) phi(y)
    - integral dd(x,4) J(x) phi(x)
$
于是泛函积分可以简洁地表示为
$
    Z[J] = integral cal(D) phi e^(-S[phi])
$
注意到 $S[phi]$ 的驻点条件为
$
    pdv(S[phi], phi(x), d:delta)
    = integral dd(y,4) cal(D)(x,y) phi(y)
    - J(x) = 0
$
我们将满足这一驻点条件的场构型记作 $phi_"cl"$, 则有
$
    phi_"cl" (x) =
    integral dd(y,4) cal(D)^(-1) (x,y) J(y)
$
利用驻点条件, 我们可以将驻点处的泛函写作
$
    S[phi_"cl"]
    &= -1/2 integral dd(x,4)
    J(x) phi_"cl" (x) \
    &= -1/2 integral dd(x,4) dd(y,4)
    J(x) cal(D)^(-1) (x,y) J(y)
$

下面将任意场构型分解为驻点场构型及其涨落之和, 即
$
    phi(x) = phi_"cl" (x) + xi(x)
$
由于一阶变分在驻点处消失, 而 $S[phi]$ 关于 $phi$ 至多包含二次项, 因此其在驻点附近的泛函Taylor展开自然截断于二阶, 即
$
    S[phi_"cl" + xi]
    = S[phi_"cl"]
    + 1/2 integral dd(x,4) dd(y,4)
    xi(x) cal(D)(x,y) xi(y)
$
利用泛函积分测度的平移不变性, 我们得到
$
    Z[J] &= e^(-S[phi_"cl"])
    integral cal(D) xi exp[
      -1/2 integral dd(x,4) dd(y,4)
      xi(x) cal(D)(x,y) xi(y)
    ] \
    &= Z[0] e^(-S[phi_"cl"])
$
因此, 最终有
$
    Z[J] = Z[0] exp[
      1/2 integral dd(x,4) dd(y,4)
      J(x) cal(D)^(-1) (x,y) J(y)
    ]
$

由此可见, 高斯型泛函积分的外源依赖性完全由驻点处的泛函所决定, 而驻点附近的涨落仅贡献一个与外源无关的归一化因子. 这一计算方法可以看作_鞍点方法_在无穷维空间中的推广. 特别地, 由于这里的泛函仅包含二次项, 驻点附近的高斯展开是精确的, 而不是通常意义上的近似.


==== 复变量

与实变量的情形类似, 我们可以进一步考察复变量所构成的Gauss积分. 首先考虑一对复共轭变量 $z,overline(z)$, 并定义积分
$
    I = integral dd(z,2)
    e^(
      -a overline(z) z
      + overline(z) b
      + overline(b) z
    )
$
其中 $a,b in bb(C)$, 且要求 $Re(a)>0$ 以保证积分的绝对收敛性.

由于复平面可以看作一个二维实流形, 其积分测度可以由实坐标下的面积形式给出. 具体而言, 我们有
$
    z = x+i y, quad overline(z) = x-i y
$
从而
$
    dd(z) = dd(x)+i dd(y), quad
    dd(overline(z)) = dd(x)-i dd(y)
$
利用外积的反对称性, 我们得到
$
    dd(z) and dd(overline(z))
    = -2i dd(x) and dd(y)
$
因此, 复平面上的积分测度可以写作
$
    dd(z,2) =
    i/2 dd(z) and dd(overline(z))
$
在实坐标下, 该测度即为通常的二维实积分测度 $dd(x) dd(y)$.

令
$
    z=x+i y, quad b=u+i v
$
则有
$
    overline(z) z &= x^2+y^2 \
    overline(z) b+overline(b) z
    &= 2(u x+v y)
$
于是, 原来的复Gauss积分可以分解为两个相互独立的实Gauss积分, 即
$
    I &= integral dd(x) dd(y)
    e^(
      -a(x^2+y^2)+2(u x+v y)
    ) \
    &= pi/a exp((u^2+v^2)/a) \
    &= pi/a exp((overline(b) b)/a)
$

进一步, 我们将其推广至 $N$ 维复变量的情形, 考虑积分
$
    I = integral dd(z,[2 N])
    e^(
      -z^dagger A z
      +z^dagger b+b^dagger z
    )
$
其中 $z,b in bb(C)^N$, 而 $A$ 为 $N times N$ 的复矩阵. 为了保证积分的绝对收敛性, 我们要求对于任意非零向量 $z$, 均有
$
    Re(z^dagger A z)>0
$
或者等价地要求 $A$ 的Hermitian部分
$
    1/2 (A+A^dagger)
$
为正定矩阵.

特别地, 若我们进一步要求二次型 $z^dagger A z$ 为实数, 则 $A$ 应当是Hermitian正定矩阵. 此时, 利用酉变换可以将 $A$ 对角化, 从而将上述积分分解为一系列相互独立的复Gauss积分.

对于满足上述收敛条件的一般复矩阵 $A$, 高斯积分的结果为
$
    I = pi^N/det(A)
    exp(b^dagger A^(-1) b)
$<eq:gauss_integral_NC>

注意到一个复变量包含两个独立的实自由度, 因此复Gauss积分的归一化因子正比于 $det(A)^(-1)$, 而不是实Gauss积分中的 $det(A)^(-1/2)$.

与实变量的情形类似, 我们可以将有限维复向量推广为复场构型 $phi(x)$, 将矩阵 $A$ 推广为积分核 $cal(D)(x,y)$, 从而得到复变量的高斯型泛函积分
$
    Z[J] &= integral cal(D) phi
    cal(D) phi^dagger
    exp[
      - integral dd(x,4) dd(y,4)
      phi^dagger (x) cal(D)(x,y) phi(y)
      + integral dd(x,4) (
        J^dagger (x) phi(x)
        + phi^dagger (x) J(x)
      )
    ] \
    &= cal(N) exp[
      integral dd(x,4) dd(y,4)
      J^dagger (x) cal(D)^(-1) (x,y) J(y)
    ]
$<eq:gauss_integral_FC>
其中归一化因子可以形式地写作
$
    cal(N) = lim_(N arrow.r infinity)
    pi^N/det(A_N)
$

这里的泛函积分测度 $cal(D) phi cal(D) phi^dagger$ 表示对复场的所有独立实自由度进行积分. 尽管在泛函变分时我们可以形式地将 $phi$ 与 $phi^dagger$ 视为相互独立的变量, 但在通常的积分空间中, 二者仍然满足复共轭关系.


=== 费米型泛函

在此前的讨论中, 我们所考虑的积分变量均为满足交换关系的普通实变量或复变量. 然而, 在描述费米场的泛函积分时, 我们需要引入一类具有不同代数性质的积分变量, 即Grassmann变量.

考虑由一组Grassmann生成元 $theta_i$ 所生成的代数, 我们要求这些生成元满足反对易关系
$
    theta_i theta_j = -theta_j theta_i
$
特别地, 当 $i=j$ 时, 我们有
$
    theta_i^2 = 0
$
因此, Grassmann变量具有幂零性. 与普通变量的函数不同, Grassmann变量的函数可以表示为有限阶多项式. 例如, 对于单个Grassmann变量 $theta$, 任意函数 $f(theta)$ 均可以写作
$
    f(theta) = a+b theta
$
其中 $a,b in bb(C)$.

为了在Grassmann代数上引入积分运算, 我们定义Berezin积分
$
    integral dd(theta) = 0, quad
    integral dd(theta) theta = 1
$
由积分的线性性, 我们立即得到
$
    integral dd(theta) f(theta) = b
$

由此可见, Grassmann积分并不是通常意义上对连续变量进行求和的极限, 而是一种从Grassmann多项式中提取相应系数的代数运算.

下面考虑由 $N$ 个独立的Grassmann变量所构成的向量
$
    vb(theta) = mat(theta_1;dots.v;theta_N)
$
任意关于 $vb(theta)$ 的函数均可以表示为
$
    f(vb(theta)) =
    a + sum_i b_i theta_i
    + sum_(i<j) c_(i j) theta_i theta_j
    + dots.c + d theta_1 dots.c theta_N
$
由于Grassmann变量满足反对易关系, 在引入多变量积分时, 积分测度的排列次序是不可忽略的. 我们约定
$
    dd(vb(theta)) =
    dd(theta_N) dots.c dd(theta_1)
$
从而有
$
    integral dd(vb(theta))
    theta_1 dots.c theta_N = 1
$
因此, 多变量Grassmann积分可以写作
$
    integral dd(vb(theta)) f(vb(theta)) = d
$
即对所有Grassmann变量进行积分, 等价于提取多项式中最高阶项的系数.

下面考察Grassmann积分在线性变量变换下的性质. 考虑可逆的线性变换
$
    theta_i = M_(i j) eta_j
$
其中 $M$ 是由普通复数构成的可逆矩阵. 利用Grassmann变量的反对易关系, 我们有
$
    theta_1 dots.c theta_N
    = det(M) eta_1 dots.c eta_N
$
为了使积分的结果不依赖于积分变量的选取, 积分测度必须满足
$
    dd(vb(theta)) =
    (det M)^(-1) dd(vb(eta))
$
因此, Grassmann变量变换所对应的Jacobian因子为
$
    cal(J) = (det M)^(-1)
$

值得注意的是, Grassmann积分的Jacobian因子具有与普通积分相反的行列式幂次. 这一性质将直接导致费米型高斯积分与玻色型高斯积分在归一化因子上的差异.

现在我们可以考察Grassmann变量的Gauss积分. 首先引入两个相互独立的Grassmann变量 $theta,overline(theta)$, 它们满足
$
    theta^2 = overline(theta)^2 = 0, quad
    theta overline(theta)
    = -overline(theta) theta
$
这里的 $overline(theta)$ 仅用于标记另一组Grassmann生成元, 而不意味着它由 $theta$ 的取值所决定.

考虑积分
$
    I = integral dd(theta) dd(overline(theta))
    e^(a overline(theta) theta)
$
其中 $a in bb(C)$. 由于Grassmann变量具有幂零性, 指数函数的Taylor展开自然截断, 即
$
    e^(a overline(theta) theta)
    = 1+a overline(theta) theta
$
因此, 利用Berezin积分的定义, 我们立即得到
$
    I &= integral dd(theta) dd(overline(theta))
    (1+a overline(theta) theta) \
    &= a
$

与普通变量的Gauss积分不同, Grassmann变量的Gauss积分仅涉及有限阶多项式的系数提取, 因而不存在通常意义上的积分收敛性问题. 特别地, 我们不需要对参数 $a$ 施加任何正定性条件.

下面将其推广至 $N$ 维情形. 引入两组相互独立的Grassmann变量 $vb(theta)$ 与 $vb(overline(theta))$, 其中前者为列向量, 后者为行向量. 两组变量中的任意生成元均满足反对易关系.

我们考虑积分
$
    I = integral dd(vb(theta))
    dd(vb(overline(theta)))
    e^(vb(overline(theta)) A vb(theta))
$
其中 $A$ 为由普通复数组成的 $N times N$ 矩阵. 在这里, 我们将积分测度约定为
$
    dd(vb(theta)) dd(vb(overline(theta)))
    := product_(i=1)^N
    dd(theta_i) dd(overline(theta)_i)
$
即按照成对的Grassmann变量定义积分测度.

首先假设 $A$ 是可逆矩阵, 并引入新的积分变量
$
    vb(chi) = A vb(theta), quad
    vb(overline(chi)) = vb(overline(theta))
$
利用此前得到的Grassmann变量变换规则, 我们有
$
    dd(vb(theta)) dd(vb(overline(theta)))
    = det(A)
    dd(vb(chi)) dd(vb(overline(chi)))
$
由此, 原来的积分可以分解为一系列相互独立的Grassmann高斯积分, 即
$
    I &= det(A)
    integral dd(vb(chi)) dd(vb(overline(chi)))
    e^(vb(overline(chi)) vb(chi)) \
    &= det(A) product_(i=1)^N
    integral dd(chi_i) dd(overline(chi)_i)
    e^(overline(chi)_i chi_i) \
    &= det(A)
$
由于积分结果与 $det(A)$ 均为矩阵元素的多项式, 因此这一结果同样适用于不可逆矩阵. 于是我们最终得到
$
    integral dd(vb(theta)) dd(vb(overline(theta)))
    e^(vb(overline(theta)) A vb(theta))
    = det(A)
$<eq:gauss_integral_NG>

下面我们进一步引入与Grassmann积分变量相耦合的外源 $vb(eta)$ 与 $vb(overline(eta))$. 为了使指数中的各项均为Grassmann偶元素, 我们要求外源本身也是Grassmann奇变量, 并且与积分变量满足反对易关系.

由此, 我们可以定义含外源的Grassmann高斯积分
$
    I[vb(eta),vb(overline(eta))]
    = integral dd(vb(theta)) dd(vb(overline(theta)))
    e^(
      vb(overline(theta)) A vb(theta)
      + vb(overline(theta)) vb(eta)
      + vb(overline(eta)) vb(theta)
    )
$
假设 $A$ 可逆, 仿照普通高斯积分的处理方法, 我们可以将指数中的二次型重新组织为
$
    & vb(overline(theta)) A vb(theta)
    + vb(overline(theta)) vb(eta)
    + vb(overline(eta)) vb(theta) \
    &= (
      vb(overline(theta))
      + vb(overline(eta)) A^(-1)
    ) A (
      vb(theta)+A^(-1) vb(eta)
    )
    - vb(overline(eta)) A^(-1) vb(eta)
$
进一步引入新的Grassmann积分变量
$
    vb(chi) &= vb(theta)+A^(-1) vb(eta) \
    vb(overline(chi)) &=
    vb(overline(theta))+vb(overline(eta)) A^(-1)
$
利用Berezin积分的平移不变性, 以及@eq:gauss_integral_NG, 我们得到
$
    I[vb(eta),vb(overline(eta))]
    = det(A)
    exp(
      -vb(overline(eta)) A^(-1) vb(eta)
    )
$<eq:gauss_integral_NG_source>

最后, 我们可以将有限维Grassmann变量推广为具有无穷多个自由度的Grassmann场 $psi(x)$ 与 $overline(psi)(x)$, 并将矩阵 $A$ 推广为作用于Grassmann场构型上的积分核 $cal(D)(x,y)$.

由此定义费米型高斯泛函积分
$
    Z[eta,overline(eta)]
    &= integral cal(D) psi cal(D) overline(psi)
    exp[
      integral dd(x,4) dd(y,4)
      overline(psi)(x) cal(D)(x,y) psi(y)
      + integral dd(x,4) (
        overline(eta)(x) psi(x)
        + overline(psi)(x) eta(x)
      )
    ] \
    &= cal(N) exp[
      -integral dd(x,4) dd(y,4)
      overline(eta)(x)
      cal(D)^(-1) (x,y) eta(y)
    ]
$<eq:gauss_integral_FG>
其中归一化因子可以形式地表示为
$
    cal(N) = lim_(N arrow.r infinity) det(A_N)
$
即积分核 $cal(D)$ 所对应的泛函行列式.

至此, 我们已经分别建立了实变量、复变量以及Grassmann变量的高斯型泛函积分. 尽管三类高斯积分均可以通过对二次型进行适当的变量变换来求解, 但由于积分变量所满足的代数关系不同, 它们所对应的归一化因子具有不同的形式.

特别地, 对于相同的积分核 $cal(D)$, 忽略与积分核无关的常数因子, 我们有
$
    Z_"real boson" [0]
    & #sym.prop (det cal(D))^(-1/2) \
    Z_"complex boson" [0]
    & #sym.prop (det cal(D))^(-1) \
    Z_"fermion" [0]
    & #sym.prop det cal(D)
$
其中 $det cal(D)$ 应当理解为经过适当正则化的泛函行列式.

这种行列式幂次上的差异反映了玻色变量与费米变量在积分结构上的根本区别. 在后续讨论相互作用场论时, 我们将看到这一差异与玻色子圈图和费米子圈图所具有的不同符号密切相关.


   == 路径积分量子化

在此前的讨论中，我们通过正则变量的算符化及其对易关系建立了量子理论.
在这一框架下，体系的动力学由 Hamilton 算符所决定，而物理过程则可以通过
不同量子态之间的跃迁振幅加以描述. 本节我们将从正则量子化出发，
建立跃迁振幅的路径积分表示，并由此给出量子理论的另一种描述方式.

=== 相空间路径积分

为了方便，我们首先考虑具有玻色型正则变量 $Q_a, P_a$ 的量子体系，
其正则对易关系为
$
    [Q_a,P_b] = i delta_(a b),\
    [Q_a,Q_b] = [P_a,P_b] = 0
$<eq:canonical_commutation_ab>
这里的指标 $a,b$ 可以是离散的，也可以是连续的.
对于连续指标，相应的求和与 Kronecker delta 函数应当理解为
积分与 Dirac delta 函数.

我们首先考虑 Schrödinger 绘景下正则坐标算符 $Q_a$ 的共同本征态
$ket(q)$，其满足
$
    Q_a ket(q) = q_a ket(q)
$
这些本征态构成 Hilbert 空间中的一组广义完备基底，
其正交归一关系与完备性关系分别为
$
    braket(q,q') &= product_a delta(q_a-q'_a)
    = delta(q-q'),\
    integral product_a dd(q_a) ket(q) bra(q) &= 1.
$
类似地，我们也可以引入正则动量算符 $P_a$ 的共同本征态 $ket(p)$，
其满足
$
    P_a ket(p) &= p_a ket(p),\
    braket(p,p') &= product_a delta(p_a-p'_a)
    = delta(p-p'),\
    integral product_a dd(p_a) ket(p) bra(p) &= 1.
$
根据正则对易关系 @eq:canonical_commutation_ab，
在适当选取本征态的相位约定后，
两组本征态之间的内积可以写作
$
    braket(q,p) = product_a 1/sqrt(2pi) e^(i q_a p_a).
$<eq:qp_inner_product>
这一关系建立了坐标表象与动量表象之间的联系，
也是我们随后构造相空间路径积分的基础.

为了讨论不同时刻之间的跃迁过程，下面进入 Heisenberg 绘景.
假设 Hamilton 算符 $H$ 不显含时间，则正则算符的时间演化为
$
    Q_a (t) &= e^(i H t) Q_a e^(-i H t),\
    P_a (t) &= e^(i H t) P_a e^(-i H t).
$
在任意时刻 $t$，我们均可以引入相应正则算符的共同本征态
$
    Q_a (t) ket(q\,t) &= q_a ket(q\,t),\
    P_a (t) ket(p\,t) &= p_a ket(p\,t).
$
由上述算符的演化关系，不难验证这些本征态可以选取为
$
    ket(q\,t) &= e^(i H t) ket(q),\
    ket(p\,t) &= e^(i H t) ket(p).
$
需要注意的是，尽管 Heisenberg 绘景下体系的物理态不随时间演化，
但由于正则算符本身依赖于时间，其相应的本征基底也随时间变化.

由于时间演化算符的幺正性，
$ket(q\,t)$ 与 $ket(p\,t)$ 分别满足与 Schrödinger 绘景下一致的
正交归一关系及完备性关系. 此外，两个等时本征态之间的内积满足
$
    braket(q\,t,p\,t)
    = braket(q,p)
    = product_a 1/sqrt(2pi) e^(i q_a p_a).
$
因此，体系在任意时刻均具有相同的正则结构，
而不同时刻本征态之间的内积则包含了体系的动力学信息.

下面考虑体系由初始时刻 $t_i$ 的构型 $q_i$
跃迁至末态时刻 $t_f$ 的构型 $q_f$ 的振幅
$
    K(q_f\,t_f\;q_i\,t_i)
    &= braket(q_f\,t_f,q_i\,t_i)\
    &= braket(q_f,e^(-i H(t_f-t_i)),q_i).
$<eq:scattering_amplitude>
我们也将这一跃迁振幅称为体系的传播核.

为了计算该振幅，我们将时间区间 $[t_i,t_f]$
等分为 $N+1$ 个足够小的时间间隔，并定义
$
    Delta t = (t_f-t_i)/(N+1), quad
    t_j = t_i + j Delta t,
$
其中 $j=0,1,dots,N+1$，相应地记
$
    q_0 = q_i, quad q_(N+1) = q_f.
$
在每一个中间时刻 $t_j$，
我们均可以利用正则坐标本征态的完备性关系构造单位算符
$
    1 = integral product_a dd(q_(j,a))
    ket(q_j\,t_j) bra(q_j\,t_j).
$
于是，在 @eq:scattering_amplitude 中依次插入 $N$ 个单位算符，
便可以将原本有限时间间隔内的跃迁振幅分解为一系列短时跃迁振幅
的乘积，并对所有可能的中间构型求和，即
$
    K(q_f\,t_f\;q_i\,t_i)
    &= integral product_(j=1)^N product_a dd(q_(j,a))\
    & times product_(j=0)^N
    braket(q_(j+1)\,t_(j+1),q_j\,t_j).
$<eq:scattering_amplitude_insert>
这一分解在任意有限的 $N$ 下均严格成立.
因此，问题归结为如何计算每一个时间间隔为 $Delta t$ 的短时跃迁振幅.

根据正则坐标本征态的时间演化关系，我们有
$
    &braket(q_(j+1)\,t_(j+1),q_j\,t_j)\
    &= braket(
        q_(j+1)\,t_j,
        e^(-i H Delta t),
        q_j\,t_j
    ).
$
为了进一步计算该矩阵元，我们首先约定 Hamilton 算符采用
坐标—动量排序，即其中每一项的正则坐标算符均位于正则动量算符的左侧.
在这一排序约定下，我们可以定义 Hamilton 算符所对应的函数
$
    H(q,p) = braket(q,H,p)/braket(q,p).
$
对于已经按照上述方式排序的 Hamilton 算符，
该函数可以通过将其中的正则算符分别替换为相应的本征值得到.

随后，在每一个短时跃迁振幅中插入动量本征态的完备性关系，
我们得到
$
    &braket(q_(j+1)\,t_(j+1),q_j\,t_j)\
    &= integral product_a dd(p_(j,a))
    braket(
        q_(j+1)\,t_j,
        e^(-i H Delta t),
        p_j\,t_j
    )
    braket(p_j\,t_j,q_j\,t_j).
$
当 $Delta t$ 足够小时，可以对时间演化算符作短时展开.
在上述排序约定下，有
$
    &braket(
        q_(j+1)\,t_j,
        e^(-i H Delta t),
        p_j\,t_j
    )\
    &= braket(q_(j+1)\,t_j,p_j\,t_j)
    [1-i H(q_(j+1),p_j) Delta t
    + cal(O)((Delta t)^2)].
$
因此，利用 @eq:qp_inner_product 所给出的坐标本征态与动量本征态
之间的内积，短时跃迁振幅可以进一步写作
$
    &braket(q_(j+1)\,t_(j+1),q_j\,t_j)\
    &approx integral product_a dd(p_(j,a))/(2pi)
    exp[-i H(q_(j+1),p_j) Delta t]\
    &quad times exp[
        i sum_a p_(j,a) (q_(j+1,a)-q_(j,a))
    ]\
    &= integral product_a dd(p_(j,a))/(2pi)
    exp[
        i Delta t (
            sum_a p_(j,a) dot(q)_(j,a)
            - H(q_(j+1),p_j)
        )
    ],
$
其中我们引入了正则坐标随时间变化的离散形式
$
    dot(q)_(j,a) = (q_(j+1,a)-q_(j,a))/(Delta t).
$
在这一表达式中，正则坐标描述了相邻时刻之间的构型变化，
而正则动量则作为独立的积分变量被引入.
由此，每一个短时跃迁过程都可以通过对相应的相空间变量积分来描述.

将上述结果代入 @eq:scattering_amplitude_insert，
并取连续极限 $N arrow.r infinity$，我们最终得到
$
    K(q_f\,t_f\;q_i\,t_i)
    &= lim_(N arrow.r infinity)
    integral product_(j=1)^N product_a dd(q_(j,a))\
    &quad times integral
    product_(j=0)^N product_a dd(p_(j,a))/(2pi)\
    &quad times exp[
        i sum_(j=0)^N Delta t (
            sum_a p_(j,a) dot(q)_(j,a)
            - H(q_(j+1),p_j)
        )
    ]\
    &= integral cal(D) q cal(D) p
    exp[
        i integral_(t_i)^(t_f) dd(t)
        (p_a dot(q)_a-H(q,p))
    ].
$<eq:path_phase_space>
这里我们约定重复的正则变量指标求和，并形式地引入泛函测度
$
    cal(D) q &=
    lim_(N arrow.r infinity)
    product_(j=1)^N product_a dd(q_(j,a)),\
    cal(D) p &=
    lim_(N arrow.r infinity)
    product_(j=0)^N product_a dd(p_(j,a))/(2pi).
$
其中，正则坐标的积分路径满足边界条件
$
    q(t_i) = q_i, quad q(t_f) = q_f,
$
而正则动量的积分路径则不受上述端点条件的限制.

我们将 @eq:path_phase_space 称为跃迁振幅的相空间路径积分表示.
与经典理论不同，量子体系由初始构型跃迁至末态构型的过程，
并不是由一条满足经典运动方程的相空间轨迹所决定的，
而是由所有可能的相空间路径 $(q(t),p(t))$ 的振幅叠加所给出的.
每一条路径所贡献的相位由其相空间作用量
$
    S_"ph" [q,p] =
    integral_(t_i)^(t_f) dd(t)
    (p_a dot(q)_a-H(q,p))
$
所决定.

至此，我们已经从正则量子化的基本关系出发，
建立了量子体系的相空间路径积分表示.


=== 构型空间路径积分

在经典 Hamilton 理论中，正则坐标与正则动量通过 Hamilton 方程
相互联系. 对于 Legendre 变换非退化的体系，
我们可以利用正则动量与广义速度之间的关系，
将相空间作用量转化为构型空间作用量.

然而，在相空间路径积分 @eq:path_phase_space 中，
正则坐标与正则动量是彼此独立的积分变量，
它们并不预先满足经典 Hamilton 方程.
因此，我们不能直接利用经典运动方程消去正则动量，
而需要真正执行关于正则动量的泛函积分.

事实上，在我们所考虑的许多物理体系中，
Hamilton 量关于正则动量至多为二次型，即
$
    H(q,p) = 1/2 p_a A_(a b) (q) p_b
    + B_a (q) p_a + V(q),
$
其中 $A_(a b)$ 为对称正定矩阵.
在这种情况下，相空间路径积分关于正则动量的部分恰好具有
Gauss 型泛函积分的结构，因而可以被精确地计算.

为了显式地执行这一积分，我们首先将相空间作用量的被积函数写作
$
    p_a dot(q)_a-H(q,p)
    &= -1/2 p_a A_(a b) (q) p_b\
    &quad + p_a (dot(q)_a-B_a (q))-V(q).
$
引入辅助变量
$
    v_a = dot(q)_a-B_a (q).
$
对于给定的构型路径 $q(t)$，
我们考察上述表达式关于正则动量的驻点条件
$
    frac(partial,partial p_a)
    (p_b dot(q)_b-H(q,p)) = 0,
$
即
$
    dot(q)_a = frac(partial H,partial p_a)
    = A_(a b) (q) p_b+B_a (q).
$
这一驻点条件恰好对应于经典 Hamilton 方程，
其解为
$
    p^"cl"_a = A^(-1)_(a b) (q) v_b.
$
于是，以该驻点为中心进行展开，可以得到
$
    p_a dot(q)_a-H(q,p)
    &= 1/2 v_a A^(-1)_(a b) (q) v_b-V(q)\
    &quad - 1/2
    (p_a-p^"cl"_a) A_(a b) (q) (p_b-p^"cl"_b).
$
由于 Hamilton 量关于正则动量为二次型，
这一展开在二阶处精确地终止，
因此上述表达式是严格的代数恒等式，
而并非通常意义下的鞍点近似.

另一方面，注意到上式中与正则动量无关的部分
恰好具有 Legendre 变换的形式，
我们可以定义
$
    L(q,dot(q))
    &= p^"cl"_a dot(q)_a-H(q,p^"cl")\
    &= 1/2 v_a A^(-1)_(a b) (q) v_b-V(q)\
    &= 1/2
    (dot(q)_a-B_a (q))
    A^(-1)_(a b) (q)
    (dot(q)_b-B_b (q))-V(q).
$
当 $H(q,p)$ 与经典 Hamilton 函数一致时，
上述结果正是经典理论中的 Lagrange 量.
对于一般的算符排序，Hamilton 函数中可能包含相应的量子修正，
这些修正也应当在所得的作用量中予以保留.

由此，相空间作用量可以分解为
$
    S_"ph" [q,p]
    = S[q]
    - 1/2 integral dd(t)
    (p_a-p^"cl"_a) A_(a b) (q) (p_b-p^"cl"_b),
$
其中
$
    S[q] = integral_(t_i)^(t_f) dd(t) L(q,dot(q))
$
为构型空间作用量.

将上述结果代入相空间路径积分，
我们得到
$
    K(q_f\,t_f\;q_i\,t_i)
    &= integral cal(D) q exp[i S[q]]\
    &quad times integral cal(D) p
    exp[
        -i/2 integral_(t_i)^(t_f) dd(t)
        (p_a-p^"cl"_a)
        A_(a b) (q)
        (p_b-p^"cl"_b)
    ].
$
现在，对于任意给定的构型路径 $q(t)$，
我们可以通过平移正则动量的积分变量
$
    tilde(p)_a = p_a-p^"cl"_a
$
将关于正则动量的泛函积分化为标准的 Gauss 型泛函积分.
由于泛函测度在这一平移下保持不变，
我们有
$
    integral cal(D) p
    exp[
        -i/2 integral dd(t)
        (p_a-p^"cl"_a)
        A_(a b) (q)
        (p_b-p^"cl"_b)
    ]\
    &= integral cal(D) tilde(p)
    exp[
        -i/2 integral dd(t)
        tilde(p)_a A_(a b) (q) tilde(p)_b
    ].
$
为了将这一积分写成此前讨论的 Gauss 型泛函积分的标准形式，
我们引入泛函算符
$
    cal(A)_(a b) (t,t';q)
    = A_(a b) (q(t)) delta(t-t').
$
于是，在适当的收敛性处方下，
利用 Gauss 型泛函积分的结果可得
$
    integral cal(D) tilde(p)
    exp[
        -i/2 integral dd(t)
        tilde(p)_a A_(a b) (q) tilde(p)_b
    ]
    = cal(N) (op("Det") cal(A)[q])^(-1/2),
$
其中 $op("Det")$ 表示泛函行列式，
而 $cal(N)$ 表示与构型路径无关的归一化因子.

由此，我们最终得到
$
    K(q_f\,t_f\;q_i\,t_i)
    = cal(N)
    integral (cal(D) q)/sqrt(op("Det") cal(A)[q])
    exp[i S[q]].
$<eq:path_int_space>
我们将这一表达式称为跃迁振幅的构型空间路径积分表示.

值得注意的是，在消去正则动量的过程中，
除了将相空间作用量转化为构型空间作用量之外，
我们还得到了一个由正则动量涨落所决定的泛函行列式.
一般而言，该行列式依赖于构型路径 $q(t)$，
因此不能被简单地吸收到归一化因子中，
而应当被视为构型空间泛函测度的一部分，即
$
    cal(D) mu[q] =
    (cal(D) q)/sqrt(op("Det") cal(A)[q]).
$
这种非平凡的泛函测度与构型空间自身的几何结构密切相关.
例如，对于具有构型依赖动能度规的体系，
其构型空间路径积分通常具有相应的非平凡测度.

不过，在我们随后主要考察的具有常系数二次型动能项的场理论中，
Hamilton 量关于正则动量的二次型系数并不依赖于场构型.
因此，$cal(A)$ 的泛函行列式仅贡献一个整体常数，
可以被吸收到归一化因子 $cal(N)$ 中.

在这一情形下，跃迁振幅可以进一步简化为
$
    K(q_f\,t_f\;q_i\,t_i)
    = cal(N) integral cal(D) q e^(i S[q]).
$
这便是通常意义下的 Feynman 路径积分表示.

在经典理论中，作用量通过变分原理决定体系的运动轨迹；
而在量子理论中，作用量则决定每一条可能路径所贡献的相位.
因此，经典理论与量子理论可以通过同一个作用量建立联系，
区别在于前者考察作用量的驻点，
而后者则对所有可能的构型路径进行振幅叠加.


=== 复合算符矩阵元的路径积分表示

此前我们建立了跃迁振幅的路径积分表示.
事实上，路径积分的意义并不仅限于计算量子态之间的跃迁振幅，
它还为任意算符的矩阵元以及不同时刻算符之间的关联提供了
一种统一的计算方式.

首先考虑定义在正则算符上的复合算符 $O(P,Q)$，
我们希望计算其在某一时刻 $t$ 的矩阵元
$
    braket(q_f\,t_f,O(P(t),Q(t)),q_i\,t_i),
    quad t_i < t < t_f.
$
与此前对 Hamilton 算符所采用的排序不同，
这里我们约定复合算符 $O(P,Q)$ 采用动量—坐标排序，
即每一项中的正则动量算符均位于正则坐标算符的左侧.
这一排序允许我们利用如下矩阵元关系
$
    braket(p\,t,O(P(t),Q(t)),q\,t)
    = O(p,q) braket(p\,t,q\,t).
$
因此，若将复合算符插入时刻选取为某一个离散时刻 $t_j$，
则相应的短时跃迁振幅可以写作
$
    &braket(
        q_(j+1)\,t_(j+1),
        O(P(t_j),Q(t_j)),
        q_j\,t_j
    )\
    &= integral product_a dd(p_(j,a))
    braket(q_(j+1)\,t_(j+1),p_j\,t_j)\
    &quad times
    braket(p_j\,t_j,O(P(t_j),Q(t_j)),q_j\,t_j)\
    &approx integral product_a dd(p_(j,a))/(2pi)
    O(p_j,q_j)\
    &quad times exp[
        i Delta t (
            p_(j,a) dot(q)_(j,a)
            - H(q_(j+1),p_j)
        )
    ].
$
与此前得到的短时跃迁振幅相比，
复合算符的插入仅在相应时间片上的积分中引入了
一个依赖于正则坐标与正则动量的因子 $O(p_j,q_j)$.

由此，取连续极限后，我们便可以得到
$
    &braket(q_f\,t_f,O(P(t),Q(t)),q_i\,t_i)\
    &= integral cal(D) q cal(D) p
    O(p(t),q(t))\
    &quad times exp[
        i integral_(t_i)^(t_f) dd(t)
        (p_a dot(q)_a-H(q,p))
    ].
$
这一结果表明，在适当的算符排序及时间离散化约定下，
复合算符的矩阵元可以通过在相空间路径积分中插入
相应的经典变量函数来计算.

进一步，我们考虑位于两个不同时刻的复合算符
$
    O_A (P(t_A),Q(t_A)),
    quad
    O_B (P(t_B),Q(t_B)),
$
并假设 $t_A>t_B$.
由于路径积分本身是按照时间演化的先后顺序所构造的，
因此我们只需要在相应的时间片上分别插入这两个算符，
便可以得到
$
    &braket(
        q_f\,t_f,
        O_A (P(t_A),Q(t_A))
        O_B (P(t_B),Q(t_B)),
        q_i\,t_i
    )\
    &= integral cal(D) q cal(D) p
    O_A (p(t_A),q(t_A))
    O_B (p(t_B),q(t_B))
    exp[i S_"ph" [q,p]].
$
如果 $t_B>t_A$，则在上述构造过程中，
算符 $O_B$ 将自然地出现在算符 $O_A$ 的左侧.

由此可见，路径积分并不直接给出任意排序下的算符乘积，
而是自然地给出按照时间先后排列的算符乘积.
为了统一描述任意时刻的算符插入，
我们引入编时算符 $bf(T)$，从而有
$
    &braket(
        q_f\,t_f,
        bf(T) [
            O_1 (P(t_1),Q(t_1))
            dots.c
            O_n (P(t_n),Q(t_n))
        ],
        q_i\,t_i
    )\
    &= integral cal(D) q cal(D) p
    product_(r=1)^n O_r (p(t_r),q(t_r))
    exp[i S_"ph" [q,p]].
$<eq:phase_space_operator_insertion>
这里假设所有算符的插入时刻均位于区间 $(t_i,t_f)$ 内，
并且对于等时算符的乘积，需要额外指定相应的算符排序处方.

特别地，如果所考察的复合算符仅依赖于正则坐标 $Q$，
而不显含正则动量 $P$，则复合算符的插入并不会改变
此前关于正则动量的 Gauss 型泛函积分.
因此，我们仍然可以精确地消去正则动量，从而得到
$
    &braket(
        q_f\,t_f,
        bf(T) [
            O_1 (Q(t_1))
            dots.c
            O_n (Q(t_n))
        ],
        q_i\,t_i
    )\
    &= cal(N) integral cal(D) mu[q]
    product_(r=1)^n O_r (q(t_r))
    exp[i S[q]].
$
对于具有平坦构型空间泛函测度的体系，
上述结果进一步简化为
$
    &braket(
        q_f\,t_f,
        bf(T) [
            O_1 (Q(t_1))
            dots.c
            O_n (Q(t_n))
        ],
        q_i\,t_i
    )\
    &= cal(N) integral cal(D) q
    product_(r=1)^n O_r (q(t_r))
    exp[i S[q]].
$<eq:configuration_space_operator_insertion>

因此，在正则算符的语言下，
我们通过编时算符乘积描述不同时刻物理量之间的关联；
而在路径积分的语言下，
这些关联则可以通过对相应的构型变量函数进行泛函积分来计算.


   

==  $S-$ 矩阵的路径积分表示
== 场论的路径积分表示

在上一节中, 我们从正则量子化出发, 建立了一般量子体系的路径积分表示.
这一形式不仅能够描述不同构型之间的跃迁振幅,
还能够用于计算任意编时算符乘积的矩阵元.
本节我们将上述讨论具体推广至量子场论,
并进一步考察路径积分与渐近态之间的联系.

=== 渐近态的路径积分表示

为了方便, 我们首先考虑具有标准动能项的实标量场理论.
沿用上一节的结果, 对于仅依赖于场算符 $Phi$ 的复合算符,
我们有
$
    &braket(
        phi_f\,t_f,
        bf(T) [
            O_1 (Phi(t_1))
            dots.c
            O_n (Phi(t_n))
        ],
        phi_i\,t_i
    )\
    &= cal(N) integral cal(D) phi
    product_(r=1)^n O_r (phi(t_r))
    exp[i S[phi]].
$<eq:path_integral_field_1>
其中作用量为
$
    S[phi] = integral_(t_i)^(t_f) dd(t)
    integral dd(vb(x),3)
    cal(L)(phi(x),partial_mu phi(x)).
$
在这里以及随后的讨论中, 我们用大写字母 $Phi(x)$
表示量子化后的场算符, 而用小写字母 $phi(x)$
表示路径积分中的经典场构型.

需要注意的是, @eq:path_integral_field_1 中的泛函积分
并非对所有可能的场构型进行积分,
而仅限于满足如下初末边界条件的场构型:
$
    phi(vb(x),t_i) &= phi_i (vb(x)),\
    phi(vb(x),t_f) &= phi_f (vb(x)).
$
因此, 这一表达式所描述的是具有确定初末场构型的跃迁过程.

然而, 在实际的散射问题中, 我们所关心的通常并不是
两个确定场构型之间的跃迁,
而是具有确定粒子内容的物理态之间的跃迁.
为了建立路径积分与这些物理态之间的联系,
我们需要进一步消去对于初末场构型的限制.

考虑任意两个 Heisenberg 绘景下的物理态
$ket(alpha)$ 与 $ket(beta)$.
在初末时刻分别插入场构型本征态的完备性关系, 我们得到
$
    &braket(
        beta,
        bf(T) [
            O_1 (Phi(t_1))
            dots.c
            O_n (Phi(t_n))
        ],
        alpha
    )\
    &= integral cal(D) phi_f cal(D) phi_i
    braket(beta,phi_f\,t_f)\
    &quad times braket(
        phi_f\,t_f,
        bf(T) [
            O_1 (Phi(t_1))
            dots.c
            O_n (Phi(t_n))
        ],
        phi_i\,t_i
    )\
    &quad times braket(phi_i\,t_i,alpha).
$
将 @eq:path_integral_field_1 代入上式,
并将对于初末场构型的积分纳入泛函测度之中,
我们得到
$
    &braket(
        beta,
        bf(T) [
            O_1 (Phi(t_1))
            dots.c
            O_n (Phi(t_n))
        ],
        alpha
    )\
    &= cal(N) integral cal(D) phi
    product_(r=1)^n O_r (phi(t_r))
    exp[i S[phi]]\
    &quad times braket(beta,phi_f\,t_f)
    braket(phi_i\,t_i,alpha).
$
与此前的路径积分不同,
这里初末时刻的场构型也作为独立的积分变量.
因此, 我们不再要求场构型满足固定的端点条件,
而初末物理态的信息则由边界处的波泛函
$braket(phi_i\,t_i,alpha)$ 与
$braket(beta,phi_f\,t_f)$ 所携带.

进一步, 取初始时刻与末态时刻分别趋于负无穷与正无穷,
并将 $ket(alpha)$ 与 $ket(beta)$ 分别理解为入射态与出射态,
我们便得到渐近态之间矩阵元的路径积分表示:
$
    &braket(
        beta\, "out",
        bf(T) [
            O_1 (Phi(t_1))
            dots.c
            O_n (Phi(t_n))
        ],
        alpha\, "in"
    )\
    &= cal(N) integral cal(D) phi
    product_(r=1)^n O_r (phi(t_r))
    exp[i S[phi]]\
    &quad times
    braket(beta\, "out",phi(+infinity)\,+infinity)
    braket(phi(-infinity)\,-infinity,alpha\, "in").
$<eq:path_integral_field_2>
特别地, 当我们不考虑任何复合算符的插入时,
上式便给出了散射矩阵元
$
    S_(beta alpha)
    = braket(beta\, "out",alpha\, "in")
$
的路径积分表示.

由此可见, 对于给定的场论,
不同散射过程具有相同的作用量,
而不同初末态之间的区别则体现在路径积分的边界波泛函之中.


=== 真空矩阵元的路径积分表示

虽然 @eq:path_integral_field_2 原则上给出了任意渐近态之间
矩阵元的路径积分表示,
但是对于一般的多粒子态, 其相应的边界波泛函并不容易确定.

为了建立一种更为系统的计算方式,
我们首先考虑初末态均为真空的情形.
在真空稳定且唯一的条件下,
可以选取适当的相位约定, 使得入射真空与出射真空一致, 即
$
    ket(0\, "in") = ket(0\, "out") = ket(0).
$
于是, 我们有
$
    &braket(
        0,
        bf(T) [
            O_1 (Phi(t_1))
            dots.c
            O_n (Phi(t_n))
        ],
        0
    )\
    &= cal(N) integral cal(D) phi
    product_(r=1)^n O_r (phi(t_r))
    exp[i S[phi]]\
    &quad times
    braket(0,phi(+infinity)\,+infinity)
    braket(phi(-infinity)\,-infinity,0).
$<eq:path_integral_field_3>
虽然我们暂时只考虑真空矩阵元,
但正如我们随后将会看到的,
这些真空矩阵元包含了计算一般散射矩阵元所需要的信息.
因此, 建立真空矩阵元的路径积分表示,
便成为我们进一步研究相互作用理论的基础.

现在的问题归结为如何确定路径积分中的真空边界波泛函.

为了确定散射理论中的真空边界条件,
我们利用渐近自由场的性质.
我们要求相互作用场在适当的渐近意义下
趋于相应的入射场与出射场.
在以下讨论中, 我们采用渐近自由场的正则归一化约定,
并以其真空波泛函规定路径积分的初末边界权重.

这里需要注意, 渐近自由场的真空波泛函为 Gauss 型,
并不意味着完整相互作用场在任意时刻的真空波泛函也是 Gauss 型.
在通常的微扰场论中,
这一边界处方可以通过在渐近时间绝热地关闭相互作用来实现.

对于渐近自由场, 我们具有如下形式的场算符展开:
$
    Phi_"as" (vb(x),t)
    &= integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
    [
        a_"as" (vb(p)) e^(-i p dot.c x)
        + a_"as"^dagger (vb(p)) e^(i p dot.c x)
    ],\
    Pi_"as" (vb(x),t)
    &= integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
    [
        -i E_vb(p) a_"as" (vb(p)) e^(-i p dot.c x)
        + i E_vb(p) a_"as"^dagger (vb(p)) e^(i p dot.c x)
    ],
$
其中下标 $"as"$ 分别表示 $"in"$ 或 $"out"$,
而 $E_vb(p) = sqrt(vb(p)^2+m^2)$.
这里的 $m$ 为渐近粒子所对应的物理质量.

类比自由场的讨论, 利用上述展开式,
我们可以反解出渐近湮灭算符:
$
    a_"as" (vb(p))
    = integral dd(vb(x),3) e^(i p dot.c x)
    [
        E_vb(p) Phi_"as" (vb(x),t)
        + i Pi_"as" (vb(x),t)
    ].
$
由于真空不包含任何渐近粒子, 因此有
$
    a_"in" (vb(p)) ket(0) = 0,
    quad
    a_"out" (vb(p)) ket(0) = 0.
$
这一关系虽然是关于量子态的算符方程,
但在场构型表象下, 它将转化为真空波泛函所满足的泛函微分方程.

事实上, 在渐近自由场的构型表象下,
场算符与正则动量算符分别具有如下表示:
$
    Phi_"as" (vb(x),t)
    arrow.r phi(vb(x),t),\
    Pi_"as" (vb(x),t)
    arrow.r -i frac(delta,delta phi(vb(x),t)).
$
我们将相应的真空波泛函记作 $Psi_0 [phi]$.
忽略与场构型无关的整体时间相位后,
真空所满足的湮灭条件可以写作
$
    0 = integral dd(vb(x),3)
    e^(-i vb(p) dot.c vb(x))
    [
        E_vb(p) phi(vb(x))
        + frac(delta,delta phi(vb(x)))
    ] Psi_0 [phi].
$<eq:vacuum_wavefunctional_eq>

由于这一泛函微分方程关于场构型是线性的,
我们尝试构造如下 Gauss 型波泛函:
$
    Psi_0 [phi] = cal(N)' exp[
        -1/2 integral dd(vb(x),3) dd(vb(y),3)
        phi(vb(x)) cal(E)(vb(x),vb(y)) phi(vb(y))
    ],
$
其中 $cal(E)(vb(x),vb(y))$ 为待定的对称积分核.

对上述波泛函作泛函微分, 我们得到
$
    frac(delta Psi_0 [phi],delta phi(vb(x)))
    = -integral dd(vb(y),3)
    cal(E)(vb(x),vb(y)) phi(vb(y)) Psi_0 [phi].
$
将其代入 @eq:vacuum_wavefunctional_eq, 有
$
    0 = integral dd(vb(x),3)
    e^(-i vb(p) dot.c vb(x))
    [
        E_vb(p) phi(vb(x))
        - integral dd(vb(y),3)
        cal(E)(vb(x),vb(y)) phi(vb(y))
    ].
$
由于上述关系对于任意场构型 $phi$ 均成立,
进一步对 $phi(vb(y))$ 作泛函微分, 可以得到
$
    integral dd(vb(x),3)
    e^(-i vb(p) dot.c vb(x))
    cal(E)(vb(x),vb(y))
    = E_vb(p) e^(-i vb(p) dot.c vb(y)).
$
这一关系给出了积分核 $cal(E)$ 的 Fourier 变换.
因此, 通过 Fourier 逆变换,
我们可以直接确定这一积分核:
$
    cal(E)(vb(x),vb(y))
    = integral dd(vb(p),3)/((2pi)^3)
    E_vb(p) e^(i vb(p) dot.c (vb(x)-vb(y))).
$<eq:vacuum_wavefunctional_kernel>

注意到平面波满足
$
    (-nabla^2+m^2) e^(i vb(p) dot.c vb(x))
    = E_vb(p)^2 e^(i vb(p) dot.c vb(x)),
$
上述积分核也可以看作微分算符
$
    cal(E) = sqrt(-nabla^2+m^2)
$
在坐标空间中的表示, 即
$
    cal(E)(vb(x),vb(y))
    = sqrt(-nabla_vb(x)^2+m^2)
    delta^(3)(vb(x)-vb(y)).
$
于是, 真空波泛函可以更加紧凑地写作
$
    Psi_0 [phi] = cal(N)' exp[
        -1/2 integral dd(vb(x),3)
        phi(vb(x)) cal(E) phi(vb(x))
    ].
$<eq:vacuum_wavefunctional>

这一结果与普通量子力学中谐振子的基态波函数具有相同的结构.
事实上, 自由场的每一个动量模式均可以看作一个具有频率
$E_vb(p)$ 的谐振子, 而上述 Gauss 型波泛函
正是所有这些谐振子基态波函数的乘积在场论中的推广.


=== 真空波泛函与渐近边界条件

现在, 我们已经确定了渐近自由场表象下的真空波泛函.
暂时保留有限的初末时刻 $t_i$ 与 $t_f$,
并以该波泛函作为路径积分的真空边界权重, 则有
$
    &Psi_0^* [phi_f] Psi_0 [phi_i]\
    &= abs(cal(N)')^2 exp[
        -1/2 integral dd(vb(x),3) dd(vb(y),3)
        cal(E)(vb(x),vb(y))\
        &quad times (
            phi_f (vb(x)) phi_f (vb(y))
            + phi_i (vb(x)) phi_i (vb(y))
        )
    ].
$
相应的真空矩阵元可以写作
$
    &braket(
        0,
        bf(T) [
            O_1 (Phi(t_1))
            dots.c
            O_n (Phi(t_n))
        ],
        0
    )\
    &= cal(N) integral cal(D) phi
    product_(r=1)^n O_r (phi(t_r))
    exp[i tilde(S)[phi]],
$<eq:vacuum_path_integral>
其中我们已经将与场构型无关的因子
$abs(cal(N)')^2$ 吸收到归一化因子 $cal(N)$ 中,
并引入包含真空边界项的作用量
$
    tilde(S)[phi]
    &= S[phi]\
    &quad + i/2 integral dd(vb(x),3) dd(vb(y),3)
    [
        phi_f (vb(x)) cal(E)(vb(x),vb(y)) phi_f (vb(y))\
    &quad + phi_i (vb(x)) cal(E)(vb(x),vb(y)) phi_i (vb(y))
    ].
$<eq:vacuum_boundary_action>
或者利用积分核的算符表示, 可以简写为
$
    tilde(S)[phi]
    = S[phi]
    + i/2 integral dd(vb(x),3)
    (
        phi_f cal(E) phi_f
        + phi_i cal(E) phi_i
    ).
$
由此可见, 真空波泛函的引入并没有改变作用量在时空内部的形式,
而是为作用量附加了两个定义在初末时间超曲面上的虚边界项.
这一边界项不仅决定了不同初末场构型的权重,
还将在确定自由场传播子的过程中发挥重要作用.

为了考察这一边界项的意义,
我们首先考虑作用量的自由部分
$
    S_0 [phi] = 1/2 integral_(t_i)^(t_f) dd(t)
    integral dd(vb(x),3)
    (
        partial_mu phi partial^mu phi-m^2 phi^2
    ).
$
由于真空边界项同样为场构型的二次型,
包含这一边界项的自由作用量
$
    tilde(S)_0 [phi]
    = S_0 [phi]
    + i/2 integral dd(vb(x),3)
    (
        phi_f cal(E) phi_f
        + phi_i cal(E) phi_i
    )
$
仍然具有二次型结构.

因此, 自由场的路径积分仍然是 Gauss 型泛函积分,
我们可以通过其驻点以及相应的二次型积分核
精确地确定这一泛函积分.

与通常固定初末场构型的变分问题不同,
这里初末时刻的场构型本身也是积分变量.
因此, 在考察作用量的驻点时,
我们不再要求边界处的场变分为零, 即允许
$
    delta phi_i != 0,
    quad
    delta phi_f != 0.
$
在空间方向采用适当的边界条件后,
对自由作用量作变分并进行分部积分, 我们得到
$
    delta S_0 [phi]
    &= -integral dd(x,4)
    (partial^2+m^2) phi delta phi\
    &quad + integral dd(vb(x),3)
    [
        partial_t phi_f delta phi_f
        - partial_t phi_i delta phi_i
    ].
$
另一方面, 由于 $cal(E)$ 为自伴算符,
真空边界项的变分为
$
    &delta (
        i/2 integral dd(vb(x),3)
        (
            phi_f cal(E) phi_f
            + phi_i cal(E) phi_i
        )
    )\
    &= i integral dd(vb(x),3)
    [
        (cal(E) phi_f) delta phi_f
        + (cal(E) phi_i) delta phi_i
    ].
$
由此, 包含真空边界项的自由作用量的变分可以写作
$
    delta tilde(S)_0 [phi]
    &= -integral dd(x,4)
    (partial^2+m^2) phi delta phi\
    &quad + integral dd(vb(x),3)
    (
        (partial_t+i cal(E)) phi_f
    ) delta phi_f\
    &quad - integral dd(vb(x),3)
    (
        (partial_t-i cal(E)) phi_i
    ) delta phi_i.
$
由于时空内部的场变分与初末边界处的场变分
可以独立选取, 驻点条件
$
    delta tilde(S)_0 [phi] = 0
$
要求上述体积分与边界积分分别为零.

由体积分为零, 我们得到熟悉的 Klein–Gordon 方程
$
    (partial^2+m^2) phi = 0.
$
然而, 由于真空波泛函的引入,
我们现在还需要满足两个自然边界条件:
$
    evaluated(
        (partial_t-i cal(E)) phi
    )_(t=t_i) &= 0,\
    evaluated(
        (partial_t+i cal(E)) phi
    )_(t=t_f) &= 0.
$<eq:vacuum_boundary_condition>

最后, 令初末时刻分别趋于负无穷与正无穷,
我们便得到了自由场所对应的渐近边界条件:
$
    cases(
        (partial_t-i cal(E)) phi arrow.r 0 quad t arrow.r -infinity,
        (partial_t+i cal(E)) phi arrow.r 0 quad t arrow.r +infinity,
    )
$<eq:vacuum_asymptotic_condition>
其中
$
    cal(E) = sqrt(-nabla^2+m^2).
$

值得注意的是, 这些边界条件并非人为地附加于作用量之上,
而是由路径积分初末真空态的性质所自然诱导的.
它们也不是对路径积分中每一条积分路径所施加的限制,
而是确定自由二次型积分核及其逆算符的边界条件.

由此可见, 单独的自由场作用量仅仅确定了
Klein–Gordon 微分算符的形式,
而真空波泛函则进一步确定了这一微分算符所对应的边界条件.
两者共同决定了自由场传播子的具体形式.

在下一节中, 我们将利用这些渐近边界条件,
进一步确定相应的 Green 函数所具有的频率结构,
并由此建立 Feynman 传播子与路径积分之间的联系.
  



== 生成泛函与配分函数
本节我们考虑自由场的路径积分，其结构一般写作  $
    Z[J] = integral cal(D) phi exp[i S_0[phi]+i integral dd(x,4) J(x) phi(x)],
  $
其中 $S_0$是自由场 $phi$ 的作用量，$J(x)$ 称为外源项，$Z[J]$ 称为生成泛函.为了方便，我们暂时取 $Z[0]=1$. 

利用泛函导出，我们有  $
    (1/i)^n evaluated(pdv(Z[J], delta J(x_1)\,dots\, delta J(x_n),d:delta,[n]))_(J=0) &= 
    integral cal(D) phi exp[i S_0[phi]]
    phi(x_1) dots phi(x_n)\
    &=braket(0,bf(T)[phi(x_1) dots phi(x_n)],0).
  $
这里我们不再区分场算符与路径积分中的经典场构型，直接用 $phi$ 表示. 我们称 $braket(0,bf(T)[phi(x_1) dots phi(x_n)],0)$ 为 $n$ 点关联函数. 由此可见，生成泛函 $Z[J]$ 包含了所有 $n$ 点关联函数的信息. 



=== 标量场
我们首先考虑标量场的生成泛函  $
    Z[J] &=  integral cal(D) phi exp{
        i [
            integral dd(x,4) [
               1/2 partial_mu phi partial^mu phi - 1/2 m^2 phi^2 + J phi
            ]
        ]
    }\ 
    &=
    integral cal(D) phi exp{
        i [
            integral dd(x,4) [
                -1/2 phi (partial^2+m^2)phi + J phi
            ]
        ]
    },
  $<eq:scalar_field_generating_functional>
这里我们定义算符 $partial^2+m^2$ 的逆为 $G(x,y)$:  $
    Z[J] = exp[i/2
    integral dd(x,4) dd(y,4) J(x) G(x,y) J(y)
    ]
  $
于是我们有  $
    (partial^2+m^2) G(x,y) = delta^4(x-y).
  $
对上式作空间傅立叶变换，取  $
    tilde(G) (vb(p)) = integral dd(vb(x),3) e^(i vb(p) dot.c vb(x)) G(t,vb(x))
  $
我们得到  $
    (partial_t^2 + E_vb(p)^2)  tilde(G)(t,t',vb(p)) = delta(t-t')
  $
下面我们需要确定边界条件. 注意到@eq:scalar_field_generating_functional 满足鞍点条件  $
    (partial^2+m^2) phi(x) &= J(x)\ 
        evaluated(
        (partial_t-i cal(E)) phi
    )_(t=t_i) &= 0,\
    evaluated(
        (partial_t+i cal(E)) phi
    )_(t=t_f) &= 0.
  $
而第一式给出  $
    phi(x) = integral dd(y,4) G(x,y) J(y)
  $
于是其等价于 $G(x,y)$ 满足边界条件  $
    evaluated(
        (partial_t-i cal(E)) G(x,y)
    )_(t=t_i) &= 0,\
    evaluated(
        (partial_t+i cal(E)) G(x,y)
    )_(t=t_f) &= 0.
  $
由此，我们可以确定 $G(t,t',vb(p))$ 的解  $
    tilde(G)(t,t',vb(p)) = i/(2 E_vb(p)) e^(-i E_vb(p) abs(t-t')).
  $
再对时间取Fourier变换得到  $
    tilde(G)(p) = -1/(p^2-m^2+i epsilon).
  $
其空间形式为  $
    G(x,y) =  - integral dd(p,4)/((2pi)^4)e^(-i p dot.c (x-y))/(p^2-m^2+i epsilon)
  $
其与标量场的Feynman传播子只相差一个因子:
  $
    Delta_F (x,y) = 1/i G(x,y)
  $
带回路径积分得到  $
    Z[J] = exp[
        -1/2 integral dd(x,4) dd(y,4) J(x) Delta_F (x,y) J(y)
    ]
  $
  


下面考察自由场关联函数  $
    braket(0,bf(T)[phi(x_1) dots phi(x_n)],0) &= (1/i)^n 
    pdv(, J(x_1),d:delta) dots.c pdv(, J(x_n),d:delta) exp[
        -1/2 integral dd(x,4) dd(y,4) J(x) Delta_F (x,y) J(y)
    ]\
  $
不难发现只有耦合个数为偶数的关联函数不为零, 其余为零. 简单地，我们有  $
    braket(0,bf(T)[phi(x_1)  phi(x_2)],0) &= Delta_F (x_1,x_2),\
     braket(0,bf(T)[phi(x_1)  phi(x_2) phi(x_(3)) phi(x_4)],0) &= Delta_F (x_1,x_2)
     Delta_F (x_3,x_4)\
     &+ Delta_F (x_1,x_3) Delta_F (x_2,x_4) + Delta_F (x_1,x_4) Delta_F (x_2,x_3).
  $
由此，一般地有  $
    braket(0,bf(T)[phi(x_1) dots phi(x_n)],0) &= sum_("pairings")
    product_(i,j) Delta_F (x_i,x_j)
  $
  
  
  


=== Dirac旋量场
对于旋量场，注意到  $
    Z[eta,overline(eta)] &= integral cal(D) psi cal(D) overline(psi) exp{
        i [
            integral dd(x,4) [
                overline(psi)(i gamma^mu partial_mu - m) psi
                + overline(eta) psi + overline(psi) eta
            ]
        ]
    }\
  $
而算符 $(i gamma^mu partial_mu - m)$ 的逆也记作 $G(x,y)$,于是我们有  $
    Z[eta,overline(eta)] = exp[-i
    integral dd(x,4) dd(y,4) overline(eta)(x) G(x,y) eta(y)
    ]
  $
其中  $
    (i gamma^mu partial_mu - m) G(x,y) = delta^4(x-y).
  $
这里 $G(x,y)$ 满足类似标量场Green函数边界条件. 不难得到  $
    G(x,y) =  integral dd(p,4)/((2pi)^4)e^(-i p dot.c (x-y))/(gamma^mu p_mu - m + i epsilon)
  $
而Dirac旋量场传播子(@eq:dirac_feynman_propagator)与其相差 $i$:
  $
    S_F (x,y) = i G(x,y)
  $
带入路径积分得到  $
    Z[eta,overline(eta)] = exp[
        - integral dd(x,4) dd(y,4) overline(eta)(x) S_F (x,y) eta(y)
    ]
  $
类似地，我们可以得到旋量场的关联函数  $
     braket(0,bf(T) psi(x_1) dots.c psi(x_n) overline(psi) (y_1) dots.c overline(psi) (y_n),0) &= sum_("pairings")
    product_(i,j) 
    (-1)^P
    S_F (x_i,y_j)
  $
其中 $P$ 为交换算符的奇偶性. 
  


=== Maxwell场
我们利用类似方法处理Maxwell场，事实上，我们可以取规范对称形式：
  $
    Z[J] = integral cal(D) A exp{
        i [
            integral dd(x,4) [
                -1/4 F_(mu nu) F^(mu nu) 
                -1/(2 xi) (partial_mu A^mu)^2
                + J_mu A^mu
            ]
        ]
    }\
  $
首先考虑规范固定下Maxwell场满足  $
    cal(L) &= -1/4 F_(mu nu) F^(mu nu) - 1/(2 xi) (partial_mu A^mu)^2\
    & = -1/2 (partial_mu A_nu) (partial^mu A^nu) +1/2 (partial_nu A_mu) partial^mu A^nu - 1/(2 xi) (partial_mu A^mu)^2\
    &=1/2 A_mu (partial^2 g^(mu nu) - (1-1/xi) partial^mu partial^nu) A_nu
  $
引入算符  $
    K^(mu nu) (x,y) = partial^2 g^(mu nu) - (1-1/xi) partial^mu partial^nu
  $
定义其逆为 $G^(mu nu) (x,y)$,于是我们得到  $
    tensor(K,+mu,-rho)(x,y) tensor(G,+rho,-nu)(x,y) = tensor(delta,+mu,-nu) delta^4(x-y)
  $
而路径积分满足  $
    Z[J] = exp[
        -i/2 integral dd(x,4) dd(y,4) J_mu (x) G^(mu nu) (x,y) J_nu (y)
    ]
  $
注意到 $K(x,y)$ 傅立叶变换得到  $
    tilde(K)^(mu nu) (p) = -p^2 g^(mu nu) + (1-1/xi) p^mu p^nu
  $
下面定义 $tilde(K)^(mu nu) (p)$ 横向和纵向部分为  $
    tilde(K)^(mu nu)_T = g^(mu nu) - (p^mu p^nu)/p^2\ 
    tilde(K)^(mu nu)_L =  (p^mu p^nu)/p^2
  $
它们确实为投影算符：  $
    [tilde(K)^(mu nu)_T]^2 = tilde(K)^(mu nu)_T,\
    [tilde(K)^(mu nu)_L]^2 = tilde(K)^(mu nu)_L,\
    tilde(K)^(mu nu)_T tilde(K)^(mu nu)_L = 0\ 
    tilde(K)^(mu nu)_T + tilde(K)^(mu nu)_L = g^(mu nu)
  $
注意前两式给出  $
    [tilde(K)^(mu nu)_T]^(-1) = tilde(K)^(mu nu)_T,\
    [tilde(K)^(mu nu)_L]^(-1) = tilde(K)^(mu nu)_L
  $
  
因此，我们有  $
    tilde(K) = -p^2 tilde(K)_T - p^2/xi tilde(K)_L
  $
现在它的逆是显然的  $
    tilde(K)^(-1) = -1/p^2 tilde(K)_T - xi/p^2 tilde(K)_L
  $
由此，我们给出动量空间Green函数  $
    G^(mu nu)  (p) = -1/(p^2 + i epsilon) [g^(mu nu) - (1- xi) p^mu p^nu/p^2]
  $
从而其给出Maxwell场的Feynman传播子为  $
    D_F^(mu nu) (x,y) =  i G^(mu nu) (x,y) = 
    integral dd(p,4)/((2pi)^4)  (-i e^(-i p dot.c (x-y)))/(p^2 + i epsilon) [g^(mu nu) - (1- xi) p^mu p^nu/p^2]
  $
从而路径积分给出  $
    Z[J] = exp[
        -1/2 J_mu D_F^(mu nu) J_nu
    ]
  $

=== 配分函数
利用路径积分的思想，我们可以进一步计算热平衡体系的_配分函数_。
首先利用场本征态的完备性
$
  integral cal(D) phi ketbra(phi) = I,
$
我们考虑如下形式
$
  Z(t) &= op("Tr") exp(-i H t) \
       &= integral cal(D) phi braket(phi, exp(-i H t), phi).
$
利用前面得到的路径积分表达式
$
  braket(phi_f, exp(-i H t), phi_i)
  =
  integral_(phi(0)=phi_i)^(phi(t)=phi_f)
  cal(D) phi exp(i S[phi]),
$
其中 $phi(0)$ 和 $phi(t)$ 分别表示初始与末态的场构型。
由此我们可以将演化算符的迹写为
$
  Z(t) =
  integral_(phi(t)=phi(0))
  cal(D) phi exp(i S[phi]).
$
注意到，取迹自然地要求路径积分中的场满足周期性边界条件。

为了得到热平衡体系的配分函数，我们将时间延拓至虚时间，
即进行 Wick 转动
$
  x^0 = -i tau, quad t = -i beta,
$
其中 $beta=1\/T$。于是有
$
  Z(beta) = op("Tr") exp(-beta H).
$

我们首先考虑自由实标量场，其作用量为
$
  S[phi] =
  integral_0^t dd(x^0) integral dd(vb(x),3)
  [
    1/2 (partial_0 phi)^2
    -1/2 (nabla phi)^2
    -1/2 m^2 phi^2
  ].
$
在 Wick 转动下，由于
$
  dd(x^0) = -i dd(tau), quad
  partial_0 = i partial_tau,
$
我们有
$
  i S [phi] -> -S_E [phi],
$
其中我们定义 Euclidean 作用量
$
  S_E [phi] =
  integral_0^beta dd(tau) integral dd(vb(x),3)
  [
    1/2 (partial_tau phi)^2
    +1/2 (nabla phi)^2
    +1/2 m^2 phi^2
  ].
$
因此，量子体系的配分函数可以表示为
$
  Z(beta)
  =
  integral_(phi(beta)=phi(0))
  cal(D) phi exp(-S_E [phi]).
$ <eq:thermal-path-integral>

其中场满足周期性边界条件
$
  phi(tau+beta, vb(x)) = phi(tau, vb(x)).
$
从几何上看，有限温度量子场论可以被描述为定义在
Euclidean 时空 $S^1_beta times RR^3$ 上的量子场论，
其中虚时间方向被紧致化为周长为 $beta$ 的圆周。
在零温极限 $beta -> infinity$ 下，虚时间方向恢复为非紧致的。
  

== 量子作用量

上一节中，我们在作用量里引入外源 $J(x)$，对生成泛函作了若干次泛函微分之后，便令 $J(x)=0$，由此得到真空中的各阶关联函数。现在我们不妨把外源保留下来，考察场的期望值如何随外源而改变。

在经典场论中，给定外源，我们可以由作用量的驻点条件求出相应的场构型。对于量子场，我们能否也找到一个作用量，使它的驻点条件直接给出场的期望值所满足的方程？下面我们仍以实标量场为例，这一次把相互作用也计入 $S[phi]$ 中。

沿用上一节的归一化约定 $Z[0]=1$，将无源时的 $n$ 点关联函数记作
$
    G^((n)) (x_1, dots, x_n)
    &equiv braket(0, bf(T)[phi(x_1) dots phi(x_n)], 0) \
    &= frac(
        integral cal(D) phi
        phi(x_1) dots phi(x_n) exp(i S[phi]),
        integral cal(D) phi exp(i S[phi])
    ).
$

回想一下，上一节算出的自由标量场的四点关联函数共有三项，每一项都是两个两点函数的乘积。这样一来，只要知道了两点函数，四点函数也就完全确定了。引入相互作用以后，若把四点函数中能由低阶关联函数确定的部分都扣除，还会剩下什么呢？

这个问题在 @prob:cumulant-wick 中已经遇到过。尽管 $exp(i S[phi])$ 不能解释为概率密度，关联函数与各阶矩在形式上仍有相同的生成方式。仿照由矩求累积量的做法，我们引入_连通生成泛函_
$
    W[J] = -i ln Z[J],
$
即
$
    Z[J] = e^(i W[J]).
$
对上式两边关于外源作 $n$ 次泛函微分，再令 $J=0$。右边有一项正比于 $W[J]$ 的 $n$ 阶导数，其余各项都是低阶导数的乘积。两边同除以 $i^n$，左边就给出 $G^((n))$，而右边含 $n$ 阶导数的那一项便是我们所要的_连通关联函数_
$
    G_c^((n)) (x_1, dots, x_n)
    = 1/i^(n-1)
    [
        frac(
            delta^n W[J],
            delta J(x_1) dots delta J(x_n)
        )
    ]_(J=0).
$
#block(sticky: true)[将前三阶的连通关联函数用原来的关联函数表示，得到]
$
    G_c^((1)) (x_1)
    &= G^((1)) (x_1), \
    G_c^((2)) (x_1, x_2)
    &= G^((2)) (x_1, x_2)
    - G^((1)) (x_1) G^((1)) (x_2), \
    G_c^((3)) (x_1, x_2, x_3)
    &= G^((3)) (x_1, x_2, x_3) \
    &quad - G^((1)) (x_1) G^((2)) (x_2, x_3) \
    &quad - G^((1)) (x_2) G^((2)) (x_1, x_3) \
    &quad - G^((1)) (x_3) G^((2)) (x_1, x_2) \
    &quad + 2 G^((1)) (x_1)
        G^((1)) (x_2) G^((1)) (x_3).
$
特别地，对于上一节的自由标量场，$Z[J]$ 的指数是 $J$ 的二次型，因而 $W[J]$ 的三阶及更高阶泛函导数均为零。这就解释了为什么自由场的四点关联函数中只剩下两两配对的贡献。

现在回到有外源的情形。对 $W[J]$ 作一次泛函微分，得到
$
    frac(delta W[J], delta J(x))
    &=
    frac(
        integral cal(D) phi phi(x)
        exp(i S[phi] + i integral dd(y,4) J(y) phi(y)),
        integral cal(D) phi
        exp(i S[phi] + i integral dd(y,4) J(y) phi(y))
    ) \
    &equiv Phi(x).
$
分母来自对 $ln Z[J]$ 求导时出现的因子 $1/Z[J]$。我们称 $Phi(x)$ 为_平均场_（mean field）。按本章选取的边界条件，对于一般的含时外源，$Phi(x)$ 是场算符在入、出真空之间的矩阵元除以真空跃迁振幅。令 $J=0$，它就回到场的真空期望值 $G^((1)) (x)$。

我们也可以反过来问，要得到给定的平均场 $Phi(x)$，需要施加怎样的外源？若能由 $Phi$ 局部地反解出 $J$，便可通过_勒让德变换_，把自变量由 $J$ 换成它的共轭变量 $Phi$，
$
    Gamma[Phi] = W[J] - integral dd(x,4) J(x) Phi(x).
$
我们称 $Gamma[Phi]$ 为_量子作用量_（quantum effective action）。求导时还要计及 $J$ 对 $Phi$ 的依赖，
$
    frac(delta Gamma[Phi], delta Phi(x))
    &= -J(x) + integral dd(y,4)
        [frac(delta W[J], delta J(y)) - Phi(y)]
        frac(delta J(y), delta Phi(x)) \
    &= -J(x).
$
由平均场的定义，方括号中的两项恰好抵消。于是撤去外源后，我们得到
$
    frac(delta Gamma[Phi], delta Phi(x)) = 0.
$<eq:quantum_eom>
这就是所要寻找的平均场运动方程。它与经典场的运动方程有相同的驻点形式。区别在于，求 $W[J]$ 时已经对各种场构型作了积分，因而量子涨落对平均场的影响也包含在 $Gamma[Phi]$ 中。

=== 能量诠释

在经典场论中，若场在空间各处取相同的值，又不随时间改变，我们便可以直接从作用量中读出势能密度。量子作用量一般是非局域的。对于同样的场构型，从中读出的量又有什么物理意义呢？

考虑均匀且静态的平均场
$
    Phi(x) = Phi_0 = "const."
$
由于平移不变性，略去边界的贡献后，量子作用量正比于时空体积。我们仿照经典场的情形定义_有效势_（effective potential）
$
    V_"eff" (Phi_0)
    equiv - Gamma[Phi_0]/cal(V)_4,
    quad
    cal(V)_4 = integral dd(x,4) = cal(T) cal(V),
$
其中 $cal(T)$ 和 $cal(V)$ 分别表示演化时间和空间体积。

为使平均场保持在 $Phi_0$，引入均匀且静态的外源 $J$，相应的 Hamilton 算符为
$
    hat(H)_J = hat(H) - J integral dd(vb(x),3) phi(vb(x)).
$
记它的基态为 $ket(0_J)$，基态能量为 $E_0 (J)$，即
$
    hat(H)_J ket(0_J) = E_0 (J) ket(0_J).
$
设外源绝热地引入和撤去，并在中间一段很长的时间 $cal(T)$ 内保持不变。这段时间内，基态的演化给出相位 $exp[-i cal(T) E_0 (J)]$。由于取了 $Z[0]=1$，还要除以无源真空在同一段时间内积累的相位，于是
$
    Z[J] tilde exp[-i cal(T) (E_0 (J) - E_0 (0))].
$
只保留随 $cal(T)$ 线性增长的项，便有
$
    W[J] = -cal(T) [E_0 (J) - E_0 (0)].
$
定义基态能量密度
$
    epsilon(J) = (E_0 (J))/cal(V).
$
这里改变常数 $J$，相当于使时空各点的外源都改变相同的量，因而 $dv(W, J) = integral dd(x,4) Phi(x) = cal(T) cal(V) Phi_0$。另一方面，$W[J] = -cal(T) cal(V) [epsilon(J)-epsilon(0)]$。比较两式便有 $Phi_0 = -dv(epsilon, J)$。将对应于这一平均场的 $J$ 代入勒让德变换，得到
$
    Gamma[Phi_0]
    &= W[J] - cal(T) cal(V) J Phi_0 \
    &= -cal(T) cal(V)
    [epsilon(J) - epsilon(0) + J Phi_0].
$
利用 $braket(0_J, phi(vb(x)), 0_J) = Phi_0$，我们得到
$
    V_"eff" (Phi_0)
    &= epsilon(J) + J Phi_0 - epsilon(0) \
    &= braket(0_J, hat(H), 0_J)/cal(V) - epsilon(0).
$<eq:Veff_energy>

请注意，最后一行取期望值的是原来的 $hat(H)$，而态仍是有源时的基态 $ket(0_J)$。为了看清这一点的意义，任取满足 $braket(Psi, phi(vb(x)), Psi) = Phi_0$ 的归一化态 $ket(Psi)$。由基态的定义，
#[
  #set math.equation(numbering: none)
  $
    braket(Psi, hat(H), Psi) - J cal(V) Phi_0
    = braket(Psi, hat(H)_J, Psi)
    >= E_0 (J).
  $
]
这些态的外源项都相同，而取 $ket(Psi)=ket(0_J)$ 时等号成立。因此，在所有平均场为 $Phi_0$ 的态中，$ket(0_J)$ 也使 $hat(H)$ 的期望值最低。由 @eq:Veff_energy 可知，$V_"eff" (Phi_0)$ 正是这一最低能量密度与无源真空能量密度之差。这里固定的只是场的期望值，场本身仍然可以有涨落。

=== 平均场对外源的响应

倘若只在 $y$ 附近稍微改变外源，另一点 $x$ 处的平均场会怎样改变？沿用前面计算编时关联函数的边界条件，把平均场写成
$
    Phi(x) = Phi_0 + eta(x).
$
以下用 $phi$ 表示常数 $Phi_0$ 的取值。将量子作用量按 $eta$ 的幂次展开，形式上有
$
    Gamma[Phi] = sum_(n=0)^infinity 1/n!
    integral dd(x_1,4) dots.c dd(x_n,4)
    Gamma_phi^((n)) (x_1, dots, x_n) eta(x_1) dots.c eta(x_n),
$
其中展开系数为
$
    Gamma_phi^((n)) (x_1, dots, x_n)
    = evaluated(
        frac(delta^n Gamma[Phi], delta Phi(x_1) dots delta Phi(x_n))
    )_(Phi=phi).
$
前两项的系数已经知道，即 $Gamma_phi^((0)) = -cal(T) cal(V) V_"eff" (phi)$，$Gamma_phi^((1)) (x) = -J(x)$。下面考察二阶项。为简洁起见，我们暂时略去背景下标，并把在对应外源 $J$ 处求得的连通两点函数仍记作 $G_c^((2))$。

由平均场的定义，再对外源作一次泛函微分，有
$
    frac(delta Phi(x), delta J(y))
    = frac(delta^2 W[J], delta J(y) delta J(x))
    = i G_c^((2)) (x,y).
$
另一方面，由勒让德变换得到
$
    frac(delta J(x), delta Phi(y))
    = -frac(delta^2 Gamma[Phi], delta Phi(y) delta Phi(x))
    = -Gamma^((2)) (x,y).
$
前一式给出改变外源所引起的平均场变化，后一式给出产生这一变化所需的外源改变量。将两次变分用链式法则联系起来，便有
$
    delta^4 (x-y)
    &= frac(delta J(x), delta J(y))
    = integral dd(z,4)
       frac(delta J(x), delta Phi(z)) frac(delta Phi(z), delta J(y)) \
    &= -i integral dd(z,4)
       Gamma^((2)) (x,z) G_c^((2)) (z,y).
$
因此，若把时空坐标看作连续的矩阵指标，上式便可简写为
$
    Gamma^((2)) = i (G_c^((2)))^(-1).
$<eq:Gamma_Gc>
这里的逆是积分核的逆，相乘时要对中间坐标 $z$ 积分。对于平移不变的背景，作 Fourier 变换就可以把这个卷积化为普通的乘积。

现在再把平均场限制在均匀且静态的构型上，考察二阶项中究竟哪一部分决定了有效势的曲率。由定义，
$
    Gamma[Phi]|_(Phi(x)=phi)
    = -cal(T) cal(V) V_"eff" (phi).
$
改变常数 $phi$ 时，每一点的 $Phi(x)$ 都改变相同的量，即 $dv(Phi(x), phi) = 1$。利用这一点，我们有
$
    -cal(T) cal(V) dv(V_"eff" (phi), phi)
    &= dv(Gamma[phi], phi) \
    &= integral dd(x,4)
        evaluated(frac(delta Gamma[Phi], delta Phi(x)))_(Phi=phi)
        dv(Phi(x), phi) \
    &= integral dd(x,4) Gamma_phi^((1)) (x)
    = -cal(T) cal(V) J.
$
可见，有效势在 $phi$ 处的斜率就是维持这一平均场所需的外源 $J$，它的曲率 $dv(J, phi)$ 则告诉我们，要使平均场再改变一点，外源需要改变多少。再对 $phi$ 求一次导数，得到
$
    -cal(T) cal(V) dv(V_"eff" (phi), phi, 2)
    = integral dd(x,4) dd(y,4) Gamma_phi^((2)) (x,y).
$
由于均匀背景下体系具有平移不变性，
$
    Gamma_phi^((2)) (x,y) = Gamma_phi^((2)) (x-y).
$
令 $z=x-y$，右边对 $y$ 的积分就给出时空体积。约去两边的这一因子，得到
$
    dv(V_"eff" (phi), phi, 2)
    = -integral dd(z,4) Gamma_phi^((2)) (z).
$<eq:Veff_2>
对 $phi$ 求导时，平均场的改变量在时空各处都相同，因而对 $z$ 的积分只选出了 $Gamma_phi^((2))$ 的零动量分量。结合 @eq:Gamma_Gc 可知，要确定有效势的曲率，只需考察连通两点函数在 $p=0$ 处的行为。

== Källén–Lehmann 谱表示

在 @sec:scalar-prop 中，我们得到自由实标量场的两点关联函数
$
    braket(0, bf(T)[phi(x) phi(y)], 0)
    = integral dd(p,4)/(2pi)^4
       i/(p^2-m^2+i epsilon) e^(-i p dot.c (x-y)).
$
设 $x^0>y^0$，则 $phi(y)$ 作用在自由真空上产生一个粒子，随后 $phi(x)$ 将它湮灭。无论这个粒子的三动量取何值，它的不变质量总是 $m$。这就对应于动量空间中 $p^2=m^2$ 处的一个极点。

有了相互作用，$phi(y)$ 还可以从真空产生多粒子态。即使给定总三动量，各粒子间的相对动量仍可改变，因而不变质量也可连续变化。怎样从两点函数中分辨出这两类中间态的贡献呢？

我们先考虑无源真空，并取真空的四动量为零。在两个场算符之间插入总四动量本征态 $ket(n)$ 的完备关系。若 $braket(0, phi(x), 0) = Phi_0$ 不为零，中间态为真空的一项恰好等于 $Phi_0^2$。它在动量空间中给出 $(2pi)^4 Phi_0^2 delta^4 (p)$，取连通部分时这一项正好被减去。

记 $P^mu ket(n) = p_n^mu ket(n)$。利用平移关系 $phi(x) = e^(i P dot.c x) phi(0) e^(-i P dot.c x)$，我们得到连通的 Wightman 函数
$
    G_c^+ (x,y)
    &equiv braket(0, phi(x) phi(y), 0) - Phi_0^2 \
    &= sum_(n != 0) braket(0,phi(x),n) braket(n,phi(y),0) \
    &= sum_(n != 0) e^(-i p_n dot.c (x-y))
        abs(braket(n,phi(0),0))^2 \
    &= integral dd(p,4) e^(-i p dot.c (x-y))
        sum_(n != 0) delta^4 (p-p_n) abs(braket(n,phi(0),0))^2 .
$
这里对 $n$ 的求和包含对连续量子数的积分。由于 $phi(0)$ 是厄米算符，提出相位后余下的两个矩阵元互为复共轭，每个中间态的权重都是非负的。真空具有 Lorentz 不变性，$phi$ 又是标量，故求和所得的权重也具有 Lorentz 不变性。再利用谱条件 $p_n^0 >= 0$，$p_n^2 >= 0$，便可写成
$
    sum_(n != 0) delta^4 (p-p_n) abs(braket(n,phi(0),0))^2
    = (theta(p^0))/(2pi)^3 rho(p^2).
$<eq:spectral_density>
这里 $rho$ 称为_谱密度_。代回 Wightman 函数，得到
$
    G_c^+ (x,y) = integral dd(p,4)/(2pi)^3
        theta(p^0) rho(p^2) e^(-i p dot.c (x-y)).
$<eq:Gc_wightman>

为了看清这个结果与自由场的关系，我们把具有相同不变质量的中间态归在一起。令 $s$ 表示不变质量的平方，写成
$
    rho(p^2) = integral_0^infinity dd(s) delta(s-p^2) rho(s).
$<eq:spec_ps>
将 @eq:spec_ps 代入 @eq:Gc_wightman，固定 $s$ 后，动量积分中便出现 $theta(p^0) delta(p^2-s)$。这恰好是质量为 $sqrt(s)$ 的自由粒子的正能量质量壳条件。交换 $x$ 与 $y$ 就得到另一种时间次序的贡献。像 @sec:scalar-prop 中那样将两项按时间排序，便有
$
    G_c^((2)) (x,y)
    &= braket(0, bf(T)[phi(x) phi(y)], 0) - Phi_0^2 \
    &= integral_0^infinity dd(s) rho(s)
       integral dd(p,4)/(2pi)^4
       i/(p^2-s+i epsilon) e^(-i p dot.c (x-y)).
$<eq:K-L_spec>
这就是两点函数的_Källén–Lehmann 谱表示_。相互作用理论的连通两点函数可以看作一系列不同质量的自由场传播子按谱密度所作的叠加。对相对坐标作 Fourier 变换，这一关系尤其简单，
$
    tilde(G)_c^((2)) (p)
    &= integral dd(x,4) e^(i p dot.c x) G_c^((2)) (x,0) \
    &= integral_0^infinity dd(s) rho(s) i/(p^2-s+i epsilon).
$<eq:Gc_spectral>

谱密度的归一化与场的归一化有关。若场满足正则等时对易关系 $[phi(t,vb(x)), dot(phi)(t,vb(y))] = i delta^3 (vb(x)-vb(y))$，则有
$
    integral_0^infinity dd(s) rho(s) = 1.
$<eq:norm_rhos>
这是因为无论质量取何值，自由场的等时对易关系都相同。将两个时间次序的 Wightman 函数相减，对 $y^0$ 求导后再令 $x^0=y^0$，便可比较两边 $delta^3 (vb(x)-vb(y))$ 的系数。具体推导留作练习。

=== 单粒子极点与多粒子连续谱

设体系中有一种质量为 $m>0$ 的稳定标量粒子，且 $braket(vb(q),phi(0),0) != 0$。这里的 $m$ 由相互作用体系中单粒子态的能量动量关系确定。将这类单粒子态从 @eq:spectral_density 的求和中单独挑出来，得到
$
    theta(p^0) rho(p^2)
    &= (2pi)^3 sum_(vb(q)) delta^4 (p-q)
       abs(braket(vb(q),phi(0),0))^2 \
    &quad + (2pi)^3 sum'_n delta^4 (p-p_n)
       abs(braket(n,phi(0),0))^2 .
$
其中撇号表示除真空和上述单粒子态以外的其余中间态。按照 @eq:one-particle-normalization 的归一化约定，第一项中的求和表示
$
    sum_(vb(q)) -> integral dd(vb(q),3)/((2pi)^3 2 E_vb(q))
    = integral dd(q,4)/(2pi)^3 delta(q^2-m^2) theta(q^0).
$
将这一测度代入第一项，利用 $delta^4 (p-q)$ 完成对 $q$ 的积分，得到
$
    &(2pi)^3 sum_(vb(q)) delta^4 (p-q) abs(braket(vb(q),phi(0),0))^2 \
    &quad = integral dd(q,4) delta(q^2-m^2) theta(q^0)
        delta^4 (p-q) abs(braket(vb(q),phi(0),0))^2 \
    &quad = theta(p^0) delta(p^2-m^2) abs(braket(vb(p),phi(0),0))^2 .
$
类似地，把其余中间态对谱密度的贡献记作 $hat(rho)$，即
$
    theta(p^0) hat(rho) (p^2)
    = (2pi)^3 sum'_n delta^4 (p-p_n) abs(braket(n,phi(0),0))^2 .
$
于是
$
    rho(s) = abs(braket(vb(p),phi(0),0))^2 delta(s-m^2) + hat(rho) (s).
$
由于 $phi(0)$ 是 Lorentz 标量，真空在 Lorentz 变换下不变，而同一质量壳上的单粒子态可由静止态作 boost 得到，所以上式中矩阵元的模平方与 $vb(p)$ 无关。我们把这个常数记作
$
    Z = abs(braket(vb(p),phi(0),0))^2,
$
称为_场强重整化常数_。选取适当的单粒子态相位，便有 $braket(0,phi(x),vb(p)) = sqrt(Z) e^(-i p dot.c x)$。与自由场相比，场算符在真空与单粒子态之间的矩阵元多了一个因子 $sqrt(Z)$。两个场算符各给出一个这样的因子，因而单粒子态在谱密度中的权重为 $Z$，
$
    rho(s) = Z delta(s-m^2) + hat(rho) (s).
$

为了看清两部分贡献的区别，暂且假设除这个孤立的单粒子态外，其余贡献均来自多粒子连续谱，最低阈值为 $s_0>m^2$。例如，若 $phi$ 所能产生的最轻多粒子态由两个质量均为 $m$ 的粒子组成，在质心系中它们的三动量分别为 $vb(k)$ 和 $-vb(k)$，于是 $s=4(m^2+vb(k)^2)$。随着 $abs(vb(k))$ 从零连续增大，$s$ 便从 $4m^2$ 起连续取值。

不过，阈值也取决于场的量子数。例如，若理论在 $phi -> -phi$ 下不变，真空也保持这一对称性，则上述两粒子态为偶，$phi(0) ket(0)$ 为奇，两者的内积为零。若此时最轻的允许通道是三个这样的粒子，连续谱便从 $s_0=9m^2$ 开始。

由 @eq:norm_rhos 得到
$
    1 = Z + integral_(s_0)^infinity dd(s) hat(rho) (s).
$
由于谱权重非负，在这里采用的正则归一化下有 $0 < Z <= 1$。将谱密度代入 @eq:Gc_spectral，便得到
$
    tilde(G)_c^((2)) (p)
    = (i Z)/(p^2-m^2+i epsilon)
    + integral_(s_0)^infinity dd(s) (i hat(rho) (s))/(p^2-s+i epsilon).
$<eq:Gc_pole>

当 $p^2$ 趋近于 $m^2$ 时，第二项的分母在整个积分区间内都不会为零，因而这一项在 $m^2$ 附近是解析的。第一项则在 $p^2=m^2$ 处给出一个孤立的一阶极点。按本书的约定，传播子包含分子中的 $i$，所以 $tilde(G)_c^((2))$ 关于 $p^2$ 的留数为 $i Z$。若将整体因子 $i$ 提出，余下的函数在该处的留数便是 $Z$。

换一个角度，固定三动量 $vb(p)$，令 $E_vb(p) = sqrt(vb(p)^2+m^2)$。把上式中的单粒子项按 $p^0$ 作部分分式展开，得到
#[
  #set math.equation(numbering: none)
  $
    (i Z)/(p^2-m^2+i 0^+)
    = (i Z)/(2 E_vb(p)) [
       1/(p^0-E_vb(p)+i 0^+) - 1/(p^0+E_vb(p)-i 0^+)
      ].
  $
]
可见，关于 $p^2$ 的同一个极点，在复 $p^0$ 平面上对应于两个极点。正能量极点位于实轴下方，留数为 $(i Z)/(2 E_vb(p))$。负能量极点位于实轴上方，留数恰好反号。

这两个极点分别在什么情形下有贡献呢？对单粒子项作 Fourier 逆变换时，若 $x^0>y^0$，因子 $e^(-i p^0 (x^0-y^0))$ 在下半平面衰减，我们在下半平面闭合围道，便取到正能量极点。若 $x^0<y^0$，则应在上半平面闭合围道，取到负能量极点。这时先作用在真空上的是 $phi(x)$，所产生的中间态仍具有正的能量 $E_vb(p)$。两种时间次序合起来，恰好给出我们在自由场论中熟悉的时间因子 $e^(-i E_vb(p) abs(x^0-y^0))$。

再看 @eq:Gc_pole 的第二项。固定 $s$ 时，积分核在 $p^2=s$ 处有一个极点。对 $s$ 积分后会发生什么呢？令 $p^2$ 从上下两侧趋近实轴上的一点 $u>s_0$，考察积分核在两侧的差，
#[
  #set math.equation(numbering: none)
  $
    i/(u-s+i epsilon) - i/(u-s-i epsilon)
    = (2 epsilon)/((u-s)^2+epsilon^2)
    arrow.r.long^(epsilon -> 0^+) 2pi delta(u-s).
  $
]
乘以 $hat(rho) (s)$ 再对 $s$ 积分，得到的差为 $2pi hat(rho) (u)$。因此，在连续谱上，传播子从实轴两侧取得的边界值一般不同。这就是从阈值 $s_0$ 沿正实轴延伸的支割线的由来。

#figure(
  pad(y: 4pt)[#include "/fig/spectral-poles.typ"],
  kind: image,
  caption: [连通两点函数的谱密度与奇点。图 (a) 中竖直箭头表示权重为 $Z$ 的 $delta$ 函数，连续谱的形状仅作示意。图 (b)、(c) 中叉号表示极点，从空心圆所示的分支点引出的虚线表示支割线。图 (c) 放大了 Feynman 处方给出的无穷小位移。],
) <fig:spectral-poles>

对照 @fig:spectral-poles 的 (a)、(b) 两图，沿 $s$ 轴从零向右看，首先遇到的是 $m^2$ 处的一条孤立谱线，对应于传播子的单粒子极点。从 $m^2$ 到 $s_0$ 之间没有谱权重，传播子在这一开区间内是解析的。越过 $s_0$，连续谱开始有贡献，图中两支相向的箭头表示我们刚才取边界值的两个方向。

再看图 (c)。固定 $vb(p)$，由 $p^2=(p^0)^2-vb(p)^2$，令谱积分中的分母 $p^2-s+i epsilon$ 为零，解得
#[
  #set math.equation(numbering: none)
  $
    p^0 = plus.minus sqrt(vb(p)^2 + s - i epsilon)
    = plus.minus sqrt(vb(p)^2+s) minus.plus
      (i epsilon)/(2 sqrt(vb(p)^2+s)) + cal(O)(epsilon^2).
  $
]
取 $s=m^2$，就得到上面讨论的两个单粒子极点。对于连续谱，记 $E_"th" = sqrt(vb(p)^2+s_0)$。当 $s$ 从 $s_0$ 增大到无穷时，正根的实部从 $E_"th"$ 向右移动，负根的实部则从 $-E_"th"$ 向左移动。因而图 (b) 中的一条割线在复 $p^0$ 平面上分成了两条。由两根虚部的符号还可以看出，正能量一侧的割线略低于实轴，负能量一侧的割线略高于实轴。

图 (c) 中极点偏离实轴的距离容易使人联想到 @sec:breit-wigner 中的共振宽度。这里应当注意，$epsilon$ 来自编时乘积的边界条件。令 $epsilon -> 0^+$，这两个极点都回到实轴上，只需记住作积分时围道从极点的哪一侧通过。

若阈值以下还有与 $phi$ 耦合的稳定束缚态，谱密度中就会多出相应的 $delta$ 函数，每一项都给出一个孤立极点。具有有限宽度的共振则可以在连续谱中形成峰。穿过割线作解析延拓之后，即使令 $epsilon -> 0^+$，共振极点仍然偏离实轴。因此在插入完备关系时，共振的贡献已经包含在连续谱中，无须再单独加上一项。

=== 极点质量与曲率质量

现在回到上一节的量子作用量。我们已经从两点函数的极点位置读出了粒子的物理质量 $m$，通常也称为_极点质量_。另一方面，有效势在真空处的曲率也具有质量平方的量纲。这两个量之间有什么联系呢？

对量子作用量的二阶泛函导数作 Fourier 变换，记
$
    tilde(Gamma)^((2)) (p)
    = integral dd(x,4) e^(i p dot.c x) Gamma^((2)) (x,0).
$
将 @eq:Gamma_Gc 写成积分的形式，
$
    integral dd(z,4) Gamma^((2)) (x,z) G_c^((2)) (z,y)
    = i delta^4 (x-y).
$
由于左边是两个平移不变的积分核的卷积，作 Fourier 变换后便有
$
    tilde(Gamma)^((2)) (p) = i [tilde(G)_c^((2)) (p)]^(-1).
$
在 @eq:Gc_pole 中，连续谱的贡献在单粒子极点附近是有限的。因而在这一邻域内取逆，便得到
#[
  #set math.equation(numbering: none)
  $
    tilde(Gamma)^((2)) (p)
    = (p^2-m^2)/Z + cal(O)((p^2-m^2)^2).
  $
]
这里略去了指明边界值的 $i epsilon$。可见，传播子的极点对应于 $tilde(Gamma)^((2))$ 的零点。零点的位置给出 $m^2$，而函数在这一点对 $p^2$ 的斜率给出 $1/Z$。

要考察有效势的曲率，我们却需要把 $p$ 取为零。由 @eq:Gc_spectral 得到
$
    tilde(Gamma)^((2)) (p)
    = [integral_0^infinity dd(s) rho(s)/(p^2-s+i epsilon)]^(-1).
$
假定谱有质量隙，取 $p=0$，便有
$
    tilde(Gamma)^((2)) (0)
    = -[integral_0^infinity dd(s) rho(s)/s]^(-1) <= 0.
$
#block(sticky: true)[结合 @eq:Veff_2，我们得到]
$
    V_"eff"^((2)) (Phi_0)
    = -tilde(Gamma)^((2)) (0)
    = [integral_0^infinity dd(s) rho(s)/s]^(-1) >= 0.
$<eq:Veff_spectral>
这里 $Phi_0$ 是无源真空中的平均场。若保持一个常数外源 $J$，在相应的平移不变基态 $ket(0_J)$ 上重复以上推导，便得到该背景处的曲率，此时谱密度也应当取在同一外源下。可见，由谱权重的非负性就能确定曲率的符号。这里用到的只是 $tilde(Gamma)^((2)) (0) <= 0$，从前面极点附近的展开还可以看出，$tilde(Gamma)^((2))$ 在 $p^2$ 穿过 $m^2$ 时会改变符号。

从 @eq:Veff_energy 还可以直接看出有效势的凸性。对于给定的平均场 $phi$，任意常数外源 $J$ 都给出能量密度的一个下界 $epsilon(J)+J phi-epsilon(0)$。当这一外源恰好使基态的平均场等于 $phi$ 时，下界便可达到。一般地，取这些下界的上确界，得到
#[
  #set math.equation(numbering: none)
  $
    V_"eff" (phi) = sup_J [epsilon(J) + J phi - epsilon(0)].
  $
]
固定 $J$，方括号内的量随 $phi$ 描出一条斜率为 $J$ 的直线。取所有这些直线的上包络，得到的函数必定是凸的。即使在不能由 $phi$ 唯一反解出 $J$ 的地方，这个定义也仍然适用。

最后，我们回到无源真空，比较两种质量。设对连通两点函数有贡献的中间态中，最低的不变质量为 $m_0>0$。由于谱密度只在 $s>=m_0^2$ 时才有贡献，利用 @eq:norm_rhos，有
$
    integral_0^infinity dd(s) rho(s)/s
    <= 1/m_0^2 integral_0^infinity dd(s) rho(s)
    = 1/m_0^2 .
$
在上述场的归一化下，我们把有效势在真空处的曲率记作_曲率质量_的平方。由 @eq:Veff_spectral 便有
$
    m_"curv"^2 equiv V_"eff"^((2)) (Phi_0) >= m_0^2 .
$
#block(sticky: true)[在 @eq:Gc_pole 所讨论的情形下，$m_0=m$。把两部分谱权重分别写出，便有]
#[
  #set math.equation(numbering: none)
  $
    1/m_"curv"^2 = Z/m^2 + integral_(s_0)^infinity dd(s) frac(hat(rho) (s), s).
  $
]
自由场的全部谱权重都集中在 $s=m^2$ 处，因而 $m_"curv" = m$。若有一部分谱权重分布在连续谱上，这部分权重在积分中所乘的 $1/s$ 就小于 $1/m^2$，从而 $m_"curv" > m$。由此可见，极点质量由单粒子极点的位置确定，而曲率质量还依赖于其余中间态的贡献。

回到散射问题。既然 $phi$ 作用在真空上可以产生许多不同的态，我们怎样从关联函数中单独选出所要的渐近粒子呢？由 @eq:Gc_pole 可以看出，先乘以 $p^2-m^2$ 再令 $p^2$ 趋近于 $m^2$，连续谱的贡献便消失，单粒子项却留下 $i Z$。这里的 $Z$ 来自两端的场算符各自贡献的 $sqrt(Z)$。下一节我们将把这一想法用于多点关联函数，逐个取出与入射和出射粒子相应的单粒子极点，从而得到散射矩阵元。

== LSZ约化公式
本节我们讨论 $N$ 点关联函数的性质:
  $
    G^((n)) (x_1,...,x_n) = 
    braket(0, bf(T)[psi_1 (x_1)... psi_n(x_n)], 0) 
  $
其中我们讨论一般性量子场  $
    psi_l (x) = 
    sum_sigma integral dd(vb(p),3)/((2pi)^3 2 E_vb(p)) 
    u_l (vb(p),sigma) a_l (vb(p),sigma) e^(-i p dot.c x) + ...
  $
仿照上一节的结构， $psi_l$ 激发的单粒子态满足  $
    braket(0,psi_l (x),vb(p)) = sqrt(Z_l) u_l (vb(p),sigma) e^(-i p dot.c x)
  $
   
  
   

== 重正化群方程
== Dyson-Schwinger方程
== 泛函重整化 


== 练习
#exercise()[
  证明@eq:qp_inner_product.
]


#exercise()[
  引入Wightman函数，结合等时对易关系，证明@eq:norm_rhos.
]
== 习题

#problem(title: "四次势中的瞬子解", label: <prob:instanton_double_well>)[
考虑一个质量为 $m$ 的单粒子体系, 其 Lagrange 量为
$
    L(q,dot(q)) = 1/2 m dot(q)^2 - V(q),
$
其中势能取为
$
    V(q) = lambda/4 (q^2-v^2)^2,
    quad lambda > 0, quad v > 0.
$
这一势能具有两个简并的经典基态 $q = plus.minus v$.
我们希望通过路径积分考察两个经典基态之间的量子隧穿过程.

+ 利用 Wick 转动
  $
      t = -i tau,
  $
  将 Minkowski 时间下的路径积分转化为 Euclidean 时间下的路径积分.
  证明
  $
      K_E (q_f,tau_f\;q_i,tau_i)
      = cal(N) integral cal(D) q e^(-S_E [q]),
  $
  其中 Euclidean 作用量为
  $
      S_E [q] = integral dd(tau) [
          m/2 (frac(d q,d tau))^2
          + lambda/4 (q^2-v^2)^2
      ].
  $
  写出 Euclidean 作用量所对应的 Euler–Lagrange 方程,
  并解释该方程为何可以看作粒子在反转势能 $-V(q)$
  中的经典运动方程.

+ 由于 Euclidean Lagrange 量不显含时间 $tau$,
  利用运动方程证明如下物理量守恒:
  $
      E_E = m/2 (frac(d q,d tau))^2 - V(q).
  $
  我们考虑满足边界条件
  $
      lim_(tau arrow.r -infinity) q(tau) = -v,
      quad
      lim_(tau arrow.r +infinity) q(tau) = v
  $
  的有限作用量解.
  利用上述边界条件证明 $E_E = 0$,
  从而将二阶运动方程化为一阶微分方程
  $
      frac(d q,d tau) = sqrt((2 V(q))/m).
  $

+ 求解上述一阶微分方程, 证明存在如下非平凡的经典解:
  $
      q_"inst" (tau)
      = v tanh[
          v sqrt(lambda/(2m)) (tau-tau_0)
      ],
  $
  其中 $tau_0$ 为任意积分常数.
  我们将这一满足 Euclidean 运动方程的有限作用量解称为瞬子.

  进一步, 考察反向的边界条件
  $
      lim_(tau arrow.r -infinity) q(tau) = v,
      quad
      lim_(tau arrow.r +infinity) q(tau) = -v,
  $
  并给出相应的反瞬子解 $q_"anti" (tau)$.
  绘制瞬子与反瞬子在 Euclidean 时间方向上的轨迹,
  并解释参数 $tau_0$ 的物理意义.

+ 将瞬子解代入 Euclidean 作用量.
  利用 $E_E = 0$ 所给出的关系, 证明瞬子作用量可以写作
  $
      S_"inst"
      = integral_(-v)^v dd(q) sqrt(2m V(q)).
  $
  进一步, 直接计算上述积分, 证明
  $
      S_"inst" = (2 sqrt(2m lambda))/3 v^3.
  $
  验证瞬子与反瞬子具有相同的 Euclidean 作用量,
  且该作用量不依赖于 $tau_0$.

+ 考虑瞬子解附近的微小涨落
  $
      q(tau) = q_"inst" (tau) + eta(tau).
  $
  将 Euclidean 作用量关于 $eta$ 展开至二阶,
  证明
  $
      S_E [q] = S_"inst"
      + 1/2 integral dd(tau)
          eta(tau) cal(M) eta(tau)
      + cal(O)(eta^3),
  $
  其中涨落算符为
  $
      cal(M) = -m frac(d^2,d tau^2)
      + V''(q_"inst" (tau)).
  $
  进一步, 利用瞬子所满足的运动方程证明
  $
      cal(M) frac(d q_"inst",d tau) = 0.
  $
  解释这一零模与 Euclidean 时间平移对称性之间的关系,
  并说明为何在计算瞬子附近的 Gauss 型泛函积分时,
  需要将 $tau_0$ 作为一个独立的集体坐标加以处理.

+ 恢复 Planck 常数 $hbar$.
  在半经典近似下, 瞬子对两个经典基态之间的跃迁振幅
  所贡献的指数因子为
  $
      exp(-S_"inst"/hbar).
  $
  讨论这一贡献在经典极限 $hbar arrow.r 0$ 下的行为,
  并解释为何它不能通过围绕任意一个经典基态
  所建立的有限阶微扰展开得到.

  由此说明, 瞬子为路径积分中描述量子隧穿过程的
  一类非微扰构型.
]


#problem(title: "Yang–Mills 理论中的瞬子解", label: <prob:instanton_YM>)[
考虑四维 Euclidean 时空中的 $S U(2)$ Yang–Mills 理论.
我们将规范耦合常数 $g$ 提取至作用量的整体因子中,
从而将 Euclidean 作用量写作
$
    S_E [A] = 1/(4g^2) integral dd(x,4)
    F^a_(mu nu) F^a_(mu nu),
$
其中规范场强为
$
    F^a_(mu nu) = partial_mu A^a_nu
    - partial_nu A^a_mu
    + epsilon^(a b c) A^b_mu A^c_nu.
$
在本题中, 时空指标通过 Euclidean 度规
$delta_(mu nu)$ 升降, 并约定 $epsilon_(1234) = 1$.

我们希望寻找满足 Euclidean Yang–Mills 方程的
非平凡有限作用量解, 并考察这些解所具有的拓扑性质.

+ 首先定义规范场强的对偶张量
  $
      tilde(F)^a_(mu nu)
      = 1/2 epsilon_(mu nu rho sigma)
      F^a_(rho sigma).
  $
  利用 Levi-Civita 张量的缩并关系, 证明
  $
      tilde(tilde(F))^a_(mu nu) = F^a_(mu nu),
  $
  以及
  $
      tilde(F)^a_(mu nu) tilde(F)^a_(mu nu)
      = F^a_(mu nu) F^a_(mu nu).
  $

  进一步, 证明任意规范场强均可以唯一地分解为
  自对偶部分与反自对偶部分
  $
      F^a_(mu nu) = F^(a,+)_(mu nu)
      + F^(a,-)_(mu nu),
  $
  其中
  $
      F^(a,plus.minus)_(mu nu)
      = 1/2 (F^a_(mu nu) plus.minus tilde(F)^a_(mu nu)).
  $
  并验证
  $
      tilde(F)^(a,plus.minus)_(mu nu)
      = plus.minus F^(a,plus.minus)_(mu nu).
  $

+ 定义规范场的拓扑荷
  $
      nu = 1/(32pi^2) integral dd(x,4)
      F^a_(mu nu) tilde(F)^a_(mu nu).
  $
  利用上一问所得到的对偶张量性质, 证明
  Euclidean Yang–Mills 作用量可以写作
  $
      S_E [A] &= 1/(8g^2) integral dd(x,4)
      (F^a_(mu nu) minus.plus tilde(F)^a_(mu nu))^2\
      &quad plus.minus (8pi^2)/g^2 nu.
  $
  由于 Euclidean 度规下平方项非负, 由此证明
  $
      S_E [A] >= (8pi^2)/g^2 abs(nu).
  $
  我们将这一关系称为 Yang–Mills 作用量的拓扑下界.

  进一步, 讨论上述不等式取等号的条件,
  并证明具有正拓扑荷的自对偶构型
  与具有负拓扑荷的反自对偶构型分别满足
  $
      F^a_(mu nu) = plus.minus tilde(F)^a_(mu nu).
  $

+ Euclidean Yang–Mills 方程与 Bianchi 恒等式分别为
  $
      (D_mu F_(mu nu))^a &= 0,\
      (D_mu tilde(F)_(mu nu))^a &= 0.
  $
  利用 Bianchi 恒等式证明, 任意满足自对偶方程
  或反自对偶方程的规范场构型均自动满足
  Euclidean Yang–Mills 方程.

  由此说明, 为了寻找具有非零拓扑荷的经典解,
  我们可以将原本的二阶 Yang–Mills 方程
  转化为一阶自对偶方程.

+ 为了显式构造自对偶解, 我们引入 't Hooft 符号
  $eta^a_(mu nu)$, 其定义为
  $
      eta^a_(i j) &= epsilon_(a i j),\
      eta^a_(i 4) &= delta_(a i),\
      eta^a_(4 i) &= -delta_(a i),\
      eta^a_(4 4) &= 0,
  $
  其中 $a,i,j = 1,2,3$.

  利用上述定义直接证明
  $
      eta^a_(mu nu)
      = 1/2 epsilon_(mu nu rho sigma)
      eta^a_(rho sigma),
  $
  以及
  $
      eta^a_(mu nu) eta^b_(mu nu)
      = 4 delta^(a b).
  $
  进一步, 对于任意 Euclidean 四矢量 $y_mu$, 证明
  $
      &epsilon^(a b c)
      eta^b_(mu rho) eta^c_(nu sigma)
      y_rho y_sigma\
      &= y^2 eta^a_(mu nu)
      + y_mu eta^a_(nu rho) y_rho
      - y_nu eta^a_(mu rho) y_rho.
  $
  这些恒等式将在下面构造规范场的自对偶解时使用.

+ 考虑具有如下形式的规范场构型:
  $
      A^a_mu (x)
      = 2 eta^a_(mu nu) y_nu f(s),
  $
  其中
  $
      y_mu = x_mu-x_(0,mu),
      quad s = y_mu y_mu.
  $
  这里 $x_0$ 为任意固定的 Euclidean 时空点,
  而 $f(s)$ 为待定的径向函数.

  将上述构型代入规范场强的定义,
  并利用 't Hooft 符号的恒等式, 证明
  $
      F^a_(mu nu) (x)
      &= 4 (s f^2-f) eta^a_(mu nu)\
      &quad + 4 (f'+f^2) (
          y_mu eta^a_(nu rho) y_rho
          - y_nu eta^a_(mu rho) y_rho
      ),
  $
  其中 $f' = d f/d s$.

  注意到第一项本身已经满足自对偶关系,
  进一步证明自对偶条件要求
  $
      frac(d f,d s) + f^2 = 0.
  $
  提示: 可以首先考察 $y_mu = (0,0,0,r)$ 时的场强分量,
  并比较 $F^a_(i j)$ 与 $F^a_(i 4)$ 之间的关系.

  求解这一微分方程, 选取处处正则的非平凡解
  $
      f(s) = 1/(s+rho^2),
      quad rho > 0.
  $
  由此得到规范场构型
  $
      A^a_mu (x)
      = (2 eta^a_(mu nu) (x-x_0)_nu)/
      ((x-x_0)^2+rho^2).
  $
  这一解称为 BPST 瞬子解.

+ 将 BPST 瞬子解代入规范场强, 证明
  $
      F^a_(mu nu) (x)
      = -(4rho^2 eta^a_(mu nu))/
      (((x-x_0)^2+rho^2)^2).
  $
  利用 't Hooft 符号的自对偶性质,
  直接验证上述场强满足
  $
      F^a_(mu nu) (x) = tilde(F)^a_(mu nu) (x).
  $
  因此, BPST 瞬子解确实满足 Euclidean Yang–Mills 方程.

+ 利用 't Hooft 符号的缩并关系, 证明
  $
      F^a_(mu nu) (x) F^a_(mu nu) (x)
      = (192rho^4)/(((x-x_0)^2+rho^2)^4).
  $
  在四维 Euclidean 时空中引入径向坐标
  $
      r = sqrt((x-x_0)^2),
      quad dd(x,4) = r^3 dd(r) dd(Omega_3),
  $
  并利用
  $
      integral dd(Omega_3) = 2pi^2,
  $
  直接计算 BPST 瞬子的 Euclidean 作用量, 证明
  $
      S_"inst" = (8pi^2)/g^2.
  $
  进一步, 利用场强的自对偶性质, 计算其拓扑荷,
  并证明
  $
      nu_"inst" = 1.
  $
  若将 't Hooft 符号替换为满足反自对偶关系的
  $overline(eta)^a_(mu nu)$, 写出相应的反瞬子解,
  并证明
  $
      S_"anti" = (8pi^2)/g^2,
      quad nu_"anti" = -1.
  $

+ 注意到 BPST 瞬子的作用量既不依赖于中心位置 $x_0$,
  也不依赖于尺度参数 $rho$.

  考虑 Euclidean 时空中的尺度变换
  $
      A^a_mu (x) arrow.r A'^a_mu (x)
      = alpha A^a_mu (alpha x),
      quad alpha > 0.
  $
  证明四维经典 Yang–Mills 作用量在这一变换下保持不变.
  进一步, 解释瞬子中心位置 $x_0$ 与尺度参数 $rho$
  分别与体系的平移对称性及尺度对称性之间的关系.

  类比四次势中的瞬子解, 讨论为何这些连续参数
  需要在半经典路径积分中作为集体坐标加以处理.

+ 在半经典近似下, 单个瞬子所贡献的指数因子为
  $
      exp(-(8pi^2)/g^2).
  $
  证明将这一函数在 $g = 0$ 处连续延拓后,
  其任意阶导数均为零.

  由此解释, 瞬子为何不能通过围绕平凡真空
  $A^a_mu = 0$ 所建立的有限阶微扰展开得到,
  并讨论 Yang–Mills 理论中的瞬子与普通量子力学中隧穿现象之间的联系.
]


#problem(title: "有限温度泛函积分的数学预备", label: <prob:thermal-math>)[
  考虑定义在 Euclidean 时空
  $
    cal(M)_beta = S^1_beta times TT_L^3
  $
  上的场，其中虚时间方向的长度为 $beta$，
  空间方向取边长为 $L$ 的立方体并施加周期性边界条件，
  空间体积为 $V=L^3$。最后可以取热力学极限 $V -> infinity$。

  对于定义在该时空上的复函数，引入内积
  $
    braket(f,g) =
    integral_0^beta dd(tau)
    integral_V dd(vb(x),3)
    f^*(tau,vb(x)) g(tau,vb(x)).
  $

  + 考虑满足边界条件
    $
      f(tau+beta,vb(x)) = eta f(tau,vb(x)),
      quad eta = plus.minus 1
    $
    的函数空间。证明函数
    $
      u_(n,vb(p))(tau,vb(x))
      = 1/sqrt(beta V)
        exp(i omega_n tau + i vb(p) dot.c vb(x))
    $
    满足上述边界条件的必要条件为
    $
      omega_n =
      cases(
        2n pi T & quad eta=1,
        (2n+1) pi T & quad eta=-1,
      )
    $
    其中 $n in ZZ$，$T=1/beta$，而空间动量满足
    $
      vb(p) = (2pi)/L vb(k),
      quad vb(k) in ZZ^3.
    $
    证明这些函数满足正交归一关系
    $
      braket(u_(n,vb(p)),u_(m,vb(q)))
      = delta_(n m) delta_(vb(p),vb(q)).
    $
    进一步写出其完备性关系，并证明在热力学极限下
    $
      1/V sum_(vb(p)) -> integral dd(vb(p),3)/((2pi)^3).
    $
    结合零温 Fourier 变换，说明为什么有限温度下
    可以作如下替换
    $
      integral dd(p^0)/(2pi)
      -> T sum_(n in ZZ).
    $

  + 考虑一个满足周期性边界条件的实函数 $phi$，
    将其展开为
    $
      phi(tau,vb(x))
      = sum_(n,vb(p)) tilde(phi)_(n,vb(p))
        u_(n,vb(p))(tau,vb(x)).
    $
    证明其实性条件要求
    $
      tilde(phi)_(n,vb(p))^*
      = tilde(phi)_(-n,-vb(p)).
    $
    进一步证明
    $
      integral_0^beta dd(tau)
      integral_V dd(vb(x),3) phi^2
      = sum_(n,vb(p)) abs(tilde(phi)_(n,vb(p)))^2.
    $

  + 设线性算符 $cal(K)$ 具有完备的正交归一本征函数，
    满足
    $
      cal(K) u_a = lambda_a u_a,
      quad braket(u_a,u_b)=delta_(a b).
    $
    假定实玻色场的二次型正定，并采用适当的积分测度归一化。
    利用此前得到的高斯型泛函积分，证明
    $
      Z_"R" &= integral cal(D) phi
        exp[-1/2 braket(phi,cal(K),phi)] \
      & #sym.prop (det cal(K))^(-1/2).
    $
    类似地，对于复玻色场和 Grassmann 场分别证明
    $
      Z_"C" &= integral cal(D) Phi^* cal(D) Phi
        exp[-braket(Phi,cal(K),Phi)] \
      & #sym.prop (det cal(K))^(-1), \
      Z_"F" &= integral cal(D) overline(psi) cal(D) psi
        exp[-integral dd(x,4) overline(psi) cal(D) psi] \
      & #sym.prop det cal(D).
    $
    证明泛函行列式可以表示为
    $
      ln det cal(K)
      = op("Tr") ln cal(K)
      = sum_a ln lambda_a.
    $
    讨论上述表达式在无限维函数空间中为什么需要正则化。

  + 定义玻色与费米分布函数
    $
      n_eta(E) = 1/(exp(beta E)-eta),
      quad eta=plus.minus 1.
    $
    其中 $eta=1$ 对应玻色场，
    $eta=-1$ 对应费米场。证明 Matsubara 求和公式
    $
      T sum_(n in ZZ)
      1/((omega_n+i mu)^2+E^2)
      =
      1/(2E) [
        1+eta n_eta (E-mu)+eta n_eta (E+mu)
      ].
    $ <eq:thermal-matsubara-sum>

    对于玻色情形，假定 $abs(mu)<E$；
    对于费米情形，取 $E>0$，$mu in RR$。

    _提示：_ 可以利用留数定理，或者先计算相应的
    虚时间 Green 函数再取等时极限。

    利用
    $
      pdv(,E) ln[(omega_n+i mu)^2+E^2]
      = (2E)/((omega_n+i mu)^2+E^2),
    $
    进一步证明
    $
      & T sum_(n in ZZ)
        ln[(omega_n+i mu)^2+E^2] \
      &= E
      + T ln[1-eta exp(-beta(E-mu))] \
      &quad
      + T ln[1-eta exp(-beta(E+mu))]
      + C,
    $ <eq:thermal-matsubara-log>
    其中 $C$ 是与 $E$ 无关的积分常数。

    说明为什么对数求和应当在适当的正则化下理解，
    并讨论如何利用配分函数的归一化确定其热力学贡献。
]


#problem(title: "自由实标量场的配分函数", label: <prob:thermal-real-scalar>)[
  考虑质量为 $m>0$ 的自由实标量场，其 Minkowski 拉式量为
  $
    cal(L) =
    1/2 partial_mu phi partial^mu phi - 1/2 m^2 phi^2.
  $
  我们希望利用路径积分计算其热平衡配分函数
  $
    Z(beta) = op("Tr") exp(-beta H).
  $

  + 对实时间路径积分进行 Wick 转动，证明其配分函数可以写为
    $
      Z(beta) =
      integral_(phi(beta)=phi(0))
      cal(D) phi exp(-S_E[phi]),
    $
    其中 Euclidean 作用量为
    $
      S_E[phi] =
      integral_0^beta dd(tau)
      integral_V dd(vb(x),3)
      [
        1/2 (partial_tau phi)^2
        + 1/2 (nabla phi)^2
        + 1/2 m^2 phi^2
      ].
    $
    利用周期性边界条件进行分部积分，将作用量写为
    $
      S_E[phi] = 1/2 braket(phi,cal(K),phi),
    $
    并给出二次型算符 $cal(K)$ 的具体形式。

  + 利用 @prob:thermal-math 中建立的正交完备基，
    求算符 $cal(K)$ 的本征值，并证明
    $
      cal(K) u_(n,vb(p))
      = (omega_n^2+E_(vb(p))^2) u_(n,vb(p)),
    $
    其中
    $
      E_(vb(p)) = sqrt(vb(p)^2+m^2).
    $
    利用高斯型泛函积分，证明
    $
      Z(beta) #sym.prop (det cal(K))^(-1/2),
    $
    从而在适当的正则化与归一化下有
    $
      ln Z =
      -1/2 sum_(n,vb(p))
      ln(omega_n^2+E_(vb(p))^2).
    $

  + 利用 @eq:thermal-matsubara-log 计算 Matsubara 求和，
    并证明配分函数可以写为
    $
      ln Z =
      - beta/2 sum_(vb(p)) E_(vb(p))
      - sum_(vb(p)) ln[1-exp(-beta E_(vb(p)))].
    $
    利用正则量子化独立计算
    $
      Z = op("Tr") exp(-beta H),
    $
    以确定路径积分的归一化。
    解释上述结果中两项各自的物理意义，
    并说明对 Hamilton 算符取正规序将如何改变配分函数。

  + 在扣除真空贡献之后，取热力学极限，
    证明自由能密度为
    $
      f(T) = -T/V ln Z
      = T integral dd(vb(p),3)/((2pi)^3)
        ln[1-exp(-beta E_(vb(p)))].
    $
    进一步利用热力学关系计算压强 $P$、
    能量密度 $epsilon$ 和熵密度 $s$，证明
    $
      epsilon =
      integral dd(vb(p),3)/((2pi)^3)
      E_(vb(p)) n_B (E_(vb(p))),
    $
    其中
    $
      n_B (E) = 1/(exp(beta E)-1).
    $
    通过分部积分证明
    $
      P =
      integral dd(vb(p),3)/((2pi)^3)
      vb(p)^2/(3E_(vb(p))) n_B (E_(vb(p))).
    $

  + 考虑热力学极限下的无质量情形 $m -> 0$，
    证明
    $
      P = pi^2/90 T^4,
      quad epsilon = pi^2/30 T^4,
      quad s = (2pi^2)/45 T^3.
    $
    解释为什么此时满足 $epsilon=3P$，
    并讨论其与理论的尺度不变性之间的关系。
]


#problem(title: "自由复标量场、化学势与 Bose–Einstein 凝聚", label: <prob:thermal-complex-scalar>)[
  考虑自由复标量场，其 Minkowski 拉式量为
  $
    cal(L) =
    partial_mu Phi^* partial^mu Phi - m^2 Phi^* Phi,
    quad m>0.
  $
  该理论具有全局 $U(1)$ 对称性，其守恒荷取为
  $
    Q = i integral_V dd(vb(x),3)
    (Phi^* partial_0 Phi-Phi partial_0 Phi^*).
  $
  我们希望研究具有非零守恒荷密度的热平衡体系。

  + 利用 Noether 定理导出上述守恒荷，并证明
    $
      [H,Q]=0.
    $
    在此前热平衡最概然分布的推导中进一步引入
    总守恒荷约束，证明热平衡密度算符为
    $
      rho_(beta,mu) =
      exp[-beta(H-mu Q)]/Z(beta,mu),
    $
    其中
    $
      Z(beta,mu) = op("Tr") exp[-beta(H-mu Q)].
    $
    该系综称为_巨正则系综_，$mu$ 称为_化学势_。
    定义巨热力学势
    $
      Omega(T,mu,V) = -T ln Z(beta,mu),
    $
    并证明
    $
      dd(Omega) = -S dd(T)-P dd(V)-expval(Q) dd(mu).
    $

  + 定义正则共轭动量
    $
      Pi = partial_0 Phi^*,
      quad Pi^* = partial_0 Phi.
    $
    将 $H$ 与 $Q$ 表示为正则变量的泛函。
    利用相空间路径积分
    $
      Z &= integral
      cal(D) Phi^* cal(D) Phi
      cal(D) Pi^* cal(D) Pi \
      &quad times exp{
        integral_0^beta dd(tau)
        [
          i integral_V dd(vb(x),3)
          (Pi partial_tau Phi+Pi^* partial_tau Phi^*)
          -H+mu Q
        ]
      },
    $
    对正则动量进行高斯型泛函积分，证明
    $
      Z = integral_"PBC"
      cal(D) Phi^* cal(D) Phi exp(-S_E),
    $
    其中 $"PBC"$ 表示虚时间周期性边界条件，
    Euclidean 作用量为
    $
      S_E =
      integral_0^beta dd(tau)
      integral_V dd(vb(x),3)
      [
        ((partial_tau+mu)Phi^*)
        ((partial_tau-mu)Phi)
        + nabla Phi^* dot.c nabla Phi
        + m^2 Phi^* Phi
      ].
    $
    注意在非零实化学势下，
    第一项一般不能写为 $abs((partial_tau-mu)Phi)^2$。
    讨论此时 Euclidean 作用量是否一定为实数。

  + 利用周期性边界条件进行分部积分，证明
    $
      S_E = braket(Phi,cal(K)_mu,Phi),
    $
    其中
    $
      cal(K)_mu =
      -(partial_tau-mu)^2-nabla^2+m^2.
    $
    求该算符在 Fourier 基底下的本征值，并证明
    $
      lambda_(n,vb(p))
      = (omega_n+i mu)^2+E_(vb(p))^2.
    $
    由此解释为什么在有限温度场论中，
    化学势可以表现为 Matsubara 频率的平移
    $
      omega_n -> omega_n+i mu.
    $

  + 利用复玻色场的高斯型泛函积分，证明
    $
      Z prop (det cal(K)_mu)^(-1).
    $
    利用 @eq:thermal-matsubara-log，
    在扣除真空贡献后计算巨热力学势，证明
    $
      Omega/V =
      T integral dd(vb(p),3)/((2pi)^3)
      [
        ln(1-exp[-beta(E_(vb(p))-mu)])
        + ln(1-exp[-beta(E_(vb(p))+mu)])
      ].
    $
    解释为什么上述结果自然地包含了粒子与反粒子的贡献，
    并证明守恒荷密度为
    $
      n_Q &= expval(Q)/V
      = -1/V pdv(Omega,mu) \
      &= integral dd(vb(p),3)/((2pi)^3)
      [
        n_B (E_(vb(p))-mu)
        - n_B (E_(vb(p))+mu)
      ].
    $
    讨论该巨正则配分函数对化学势的取值范围有何要求，
    并从泛函积分的收敛性以及正则量子化两个角度解释
    为什么有限体积下必须满足 $abs(mu)<m$。

  + 考虑固定正守恒荷密度 $n_Q>0$ 的体系。
    定义激发态可以容纳的最大守恒荷密度
    $
      n_c(T) =
      integral dd(vb(p),3)/((2pi)^3)
      [
        n_B (E_(vb(p))-m)
        - n_B (E_(vb(p))+m)
      ].
    $
    证明该积分在三维空间中是收敛的。
    当 $n_Q>n_c(T)$ 时，证明在热力学极限下
    化学势趋于 $m$，而多余的守恒荷将由零动量模承担，
    即
    $
      n_Q = n_0+n_c (T),
    $
    其中
    $
      n_0 =
      lim_(V->infinity) 1/V expval(N_(vb(p)=0))
    $
    为凝聚态粒子数密度。

    _提示：_ 在有限体积下，应当首先将零动量模的贡献
    单独写出，再令 $mu -> m$ 并取热力学极限。
    讨论为什么不能直接令有限体积巨正则配分函数中的 $mu=m$。

  + 考虑二次型算符 $cal(K)_mu$ 的零频零动量模。
    证明其本征值为
    $
      lambda_(0,vb(0)) = m^2-mu^2.
    $
    讨论当 $mu -> m$ 时，该本征值的行为与
    Bose–Einstein 凝聚之间的关系。
    为什么在 $mu>m$ 时自由理论不能给出稳定的巨正则平衡态？

  + 在非相对论极限 $T << m$ 下，忽略反粒子贡献，
    并利用
    $
      E_(vb(p))-m approx vb(p)^2/(2m)
    $
    证明
    $
      n_c (T) =
      zeta(3/2)((m T)/(2pi))^(3/2).
    $
    由此求出给定守恒荷密度下的凝聚临界温度
    $
      T_c = (2pi)/m
      (n_Q/zeta(3/2))^(2/3),
    $
    并证明当 $T<T_c$ 时，凝聚态粒子数占比为
    $
      n_0/n_Q = 1-(T/T_c)^(3/2).
    $
]

#problem(title: "自由 Dirac 旋量场的配分函数", label: <prob:thermal-dirac>)[
  考虑自由 Dirac 旋量场，其 Minkowski 拉式量为
  $
    cal(L) =
    overline(psi)(i gamma^mu partial_mu-m)psi.
  $
  该理论具有全局 $U(1)$ 对称性，
  相应的守恒荷为
  $
    Q = integral_V dd(vb(x),3) psi^dagger psi,
  $
  其中真空守恒荷取为零。我们希望计算巨正则配分函数
  $
    Z(beta,mu) = op("Tr") exp[-beta(H-mu Q)].
  $

  + 考虑一组费米产生与湮灭算符
    $a_r^dagger$ 与 $a_r$，并引入 Grassmann 相干态
    $
      a_r ket(xi) = xi_r ket(xi).
    $
    利用费米相干态的完备性关系，证明对于玻色型算符 $A$，
    其迹可以写为
    $
      op("Tr") A =
      integral cal(D) overline(xi) cal(D) xi
      exp(-sum_r overline(xi)_r xi_r)
      braket(-xi,A,xi).
    $ <eq:fermionic-coherent-trace>
    比较该表达式与玻色情形下的迹公式，
    解释其中负号的来源。

    利用 @eq:fermionic-coherent-trace 及时间离散化，
    证明计算费米体系的热配分函数时，
    Grassmann 场满足反周期性边界条件
    $
      psi(beta,vb(x)) = -psi(0,vb(x)),
      quad
      overline(psi)(beta,vb(x))
        = -overline(psi)(0,vb(x)).
    $

  + 将自由 Dirac 场的 Hamilton 算符表示为
    $
      H = integral_V dd(vb(x),3) psi^dagger h_D psi,
    $
    其中
    $
      h_D = -i gamma^0 gamma^j partial_j+gamma^0 m.
    $
    利用 Grassmann 相干态路径积分，证明
    $
      Z = integral_"APBC"
      cal(D) psi^dagger cal(D) psi exp(-S_E),
    $
    其中 $"APBC"$ 表示虚时间反周期性边界条件，而
    $
      S_E =
      integral_0^beta dd(tau)
      integral_V dd(vb(x),3)
      psi^dagger (partial_tau+h_D-mu)psi.
    $
    在路径积分中，$psi$ 与 $psi^dagger$
    应当视为相互独立的 Grassmann 变量。

  + 定义 Euclidean Dirac 矩阵
    $
      gamma_E^0 = gamma^0,
      quad gamma_E^j = -i gamma^j.
    $
    证明其满足 Euclidean Clifford 代数
    $
      gamma_E^a gamma_E^b+gamma_E^b gamma_E^a
      = 2delta^(a b) I.
    $
    利用 $overline(psi)=psi^dagger gamma^0$，
    将 Euclidean 作用量写为
    $
      S_E =
      integral_0^beta dd(tau)
      integral_V dd(vb(x),3)
      overline(psi) cal(D)_mu psi,
    $
    并证明 Euclidean Dirac 算符为
    $
      cal(D)_mu =
      gamma_E^0(partial_tau-mu)
      + gamma_E^j partial_j + m.
    $

  + 利用满足反周期性边界条件的 Fourier 基底展开
    $psi$ 与 $overline(psi)$，证明 Matsubara 频率为
    $
      omega_n=(2n+1)pi T.
    $
    进一步证明 Euclidean Dirac 算符在动量空间中具有形式
    $
      cal(D)_mu (omega_n,vb(p))
      = i gamma_E^0(omega_n+i mu)
        + i gamma_E^j p_j + m.
    $
    利用 Clifford 代数证明其旋量空间上的行列式为
    $
      det_4 cal(D)_mu(omega_n,vb(p))
      = [(omega_n+i mu)^2+E_(vb(p))^2]^2.
    $
    _提示：_ 考虑矩阵 $i gamma_E^a k_a+m$
    与 $-i gamma_E^a k_a+m$ 的乘积。

  + 利用 Grassmann 型高斯泛函积分，证明
    $
      Z #sym.prop det cal(D)_mu,
    $
    以及
    $
      ln Z =
      2 sum_(n,vb(p))
      ln[(omega_n+i mu)^2+E_(vb(p))^2],
    $
    其中省略了由积分测度归一化确定的项。
    利用 @eq:thermal-matsubara-log 计算频率求和，
    在扣除真空贡献后证明
    $
      Omega/V =
      -2T integral dd(vb(p),3)/((2pi)^3)
      [
        ln(1+exp[-beta(E_(vb(p))-mu)])
        + ln(1+exp[-beta(E_(vb(p))+mu)])
      ].
    $
    解释整体因子 $2$ 的物理来源，
    并比较该结果与 @prob:thermal-complex-scalar 中
    复标量场的结果。

  + 定义 Fermi–Dirac 分布函数
    $
      n_F(E) = 1/(exp(beta E)+1).
    $
    利用巨热力学势计算守恒荷密度和能量密度，证明
    $
      n_Q =
      2 integral dd(vb(p),3)/((2pi)^3)
      [
        n_F (E_(vb(p))-mu)-n_F (E_(vb(p))+mu)
      ],
    $
    以及
    $
      epsilon =
      2 integral dd(vb(p),3)/((2pi)^3)
      E_(vb(p))
      [
        n_F (E_(vb(p))-mu)+n_F (E_(vb(p))+mu)
      ].
    $
    解释为什么与玻色体系不同，
    费米体系的化学势可以大于粒子质量，
    并且不会出现上述玻色凝聚现象。

  + 考虑零温极限 $T -> 0$，
    证明
    $
      lim_(T->0) n_F (E-mu) = theta(mu-E).
    $
    对于 $mu>m$ 的情形，定义 Fermi 动量
    $
      p_F = sqrt(mu^2-m^2),
    $
    并证明零温守恒荷密度为
    $
      n_Q = p_F^3/(3pi^2).
    $
    解释 Fermi 面的物理意义。

  + 考虑无质量极限 $m=0$，证明压强为
    $
      P(T,mu) =
      (7pi^2)/180 T^4
      + 1/6 mu^2 T^2
      + 1/(12pi^2) mu^4.
    $
    在 $mu=0$ 时，将该结果与自由实标量场的压强比较，
    解释其中统计因子 $7\/8$ 与自由度数目的来源。
]


#problem(title: "Maxwell 场的配分函数与黑体辐射", label: <prob:thermal-maxwell>)[
  考虑自由 Maxwell 场，其 Minkowski 拉式量为
  $
    cal(L) = -1/4 F_(mu nu) F^(mu nu),
    quad
    F_(mu nu) = partial_mu A_nu-partial_nu A_mu.
  $
  我们希望利用路径积分计算光子气体的热平衡性质。
  由于理论具有规范不变性，在计算泛函积分之前需要进行规范固定。

  为简单起见，在有限体积下仅考虑非零空间动量的传播模，
  不考虑空间常数规范场、全局电通量等零模的贡献。

  + 对 Maxwell 场进行 Wick 转动，证明 Euclidean 作用量为
    $
      S_E[A] =
      1/4 integral_0^beta dd(tau)
      integral_V dd(vb(x),3)
      F_(a b) F_(a b).
    $
    其中 $a,b=0,1,2,3$ 为 Euclidean 时空指标，
    并且
    $
      A_a (beta,vb(x)) = A_a (0,vb(x)).
    $
    证明该作用量在规范变换
    $
      A_a -> A_a+partial_a alpha
    $
    下保持不变，并说明规范参数 $alpha$
    在虚时间方向应当满足怎样的边界条件。

  + 选择协变规范固定条件
    $
      cal(G)[A] = partial_a A_a,
    $
    利用 Faddeev–Popov 方法及规范条件的高斯平均，
    证明规范固定后的配分函数可以表示为
    $
      Z_xi = cal(N)_xi det(-partial_E^2)
      integral_"PBC" cal(D) A exp(-S_(E,xi)[A]),
    $
    其中 $xi>0$ 为规范参数，$cal(N)_xi$ 为规范平均的归一化因子，
    而
    $
      S_(E,xi)[A] =
      integral_0^beta dd(tau)
      integral_V dd(vb(x),3)
      [
        1/4 F_(a b) F_(a b)
        + 1/(2xi) (partial_a A_a)^2
      ].
    $
    解释 Faddeev–Popov 行列式 $det(-partial_E^2)$ 的来源，
    并说明为什么在计算热配分函数时不能直接忽略该行列式。

  + 利用周期性边界条件进行分部积分，
    将规范固定后的作用量写为
    $
      S_(E,xi)[A] =
      1/2 integral_0^beta dd(tau)
      integral_V dd(vb(x),3)
      A_a cal(K)_(a b) A_b.
    $
    证明二次型算符为
    $
      cal(K)_(a b) =
      -delta_(a b) partial_E^2
      + (1-1/xi) partial_a partial_b,
    $
    其中
    $
      partial_E^2 = partial_tau^2+nabla^2.
    $

  + 利用 Fourier 展开，定义 Euclidean 四动量
    $
      k = (omega_n,vb(p)),
      quad k^2 = omega_n^2+vb(p)^2,
    $
    并证明二次型算符在动量空间中具有形式
    $
      cal(K)_(a b)(k)
      = k^2 delta_(a b)-(1-1/xi)k_a k_b.
    $
    定义纵向与横向投影算符
    $
      P^L_(a b) = (k_a k_b)/k^2,
      quad
      P^T_(a b) = delta_(a b)-(k_a k_b)/k^2.
    $
    证明
    $
      (P^L)^2=P^L,
      quad (P^T)^2=P^T,
      quad P^L P^T=0,
      quad P^L+P^T=I.
    $
    进一步证明
    $
      cal(K)(k) = k^2 P^T+k^2/xi P^L,
    $
    并求出 $cal(K)(k)$ 的全部本征值及其简并度。
    由此证明
    $
      det_4 cal(K)(k) = (k^2)^4/xi.
    $

  + 利用高斯型泛函积分，证明
    $
      Z_xi =
      cal(N)_xi
      det(-partial_E^2)
      (det cal(K))^(-1/2),
    $
    其中各行列式均限制在前面选取的传播模上，
    并采用一致的积分测度归一化。
    证明规范平均的归一化因子恰好消去规范参数的贡献，
    从而得到
    $
      Z prop [det(-partial_E^2)]^(-1).
    $
    将其与自由无质量实标量场的配分函数比较，
    解释为什么
    $
      Z_"Maxwell" = (Z_"scalar")^2
    $
    对于相同的传播模与真空能归一化成立。

    注意到 $P^T$ 的秩为 $3$，
    讨论为什么这并不意味着光子具有三个物理自由度。

  + 我们也可以引入一对 Grassmann 场
    $c$ 与 $overline(c)$，将 Faddeev–Popov 行列式表示为
    $
      det(-partial_E^2)
      = integral cal(D) overline(c) cal(D) c
      exp(-S_"gh"),
    $
    其中
    $
      S_"gh" =
      integral_0^beta dd(tau)
      integral_V dd(vb(x),3)
      overline(c)(-partial_E^2)c.
    $
    这些场称为 Faddeev–Popov 鬼场。
    讨论为什么尽管它们是 Grassmann 变量，
    却应当满足虚时间周期性边界条件，而非反周期性边界条件。

  + 利用 @eq:thermal-matsubara-log，
    计算 Maxwell 场的配分函数。
    在扣除真空贡献并取热力学极限后，证明自由能密度为
    $
      f(T) =
      2T integral dd(vb(p),3)/((2pi)^3)
      ln[1-exp(-beta abs(vb(p)))].
    $
    证明光子气体的压强、能量密度与熵密度分别为
    $
      P = pi^2/45 T^4,
      quad epsilon = pi^2/15 T^4,
      quad s = (4pi^2)/45 T^3.
    $
    进一步证明单位频率区间内的能量密度为
    $
      dv(epsilon,omega) =
      omega^3/pi^2 1/(exp(beta omega)-1).
    $
    这里 $omega$ 表示光子的角频率，而非 Matsubara 频率。
    该结果即为 Planck 黑体辐射定律。
    对其积分即可得到 Stefan–Boltzmann 定律对应的能量密度。
]