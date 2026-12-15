#import "../../lib.typ": *
= 自由量子场
本章我们将具体讨论几类常见的自由量子场. 在此之前,
我们首先考察场作为 Lorentz 群有限维表示所具有的数学结构.
这不仅决定了场在 Lorentz 变换下的变换规律,
也为后文构造具有不同自旋的自由量子场奠定了基础.

== Lorentz 群的有限维表示

记 $D(Lambda)$ 为正规正时 Lorentz 群 $S O_+(1,3)$ 或其双覆盖群在场分量空间上的有限维表示。沿用 @sec:lorentz-symmetry 的无穷小变换约定，在单位元附近展开
$
  D(1 + omega) = 1 + i/2 omega_(mu nu) S^(mu nu) + cal(O)(omega^2).
$
这里 $S^(mu nu) = -S^(nu mu)$ 是作用于场分量的生成元，满足 @eq:comm_Lorentz 给出的对易关系
$
  [S^(mu nu), S^(rho sigma)]
    = i [
      g^(mu sigma) S^(rho nu) - g^(nu rho) S^(mu sigma)
      + g^(nu sigma) S^(mu rho) - g^(mu rho) S^(sigma nu)
    ].
$

按第一章的约定，将六个生成元分为旋转生成元和 boost 生成元
$
  cal(J)^i = -1/2 epsilon^(i j k) S^(j k),
  quad cal(K)^i = S^(i 0).
$
三维指标用欧氏度规升降。与 @eq:comm_JK 一样，这两组生成元满足
$
  [cal(J)_i, cal(J)_j] &= i epsilon_(i j k) cal(J)_k, \
  [cal(J)_i, cal(K)_j] &= i epsilon_(i j k) cal(K)_k, \
  [cal(K)_i, cal(K)_j] &= -i epsilon_(i j k) cal(J)_k.
$

沿用 @eq:inf_rot 的转角和 @eq:boost-coordinate 的快度，记 $Lambda(vb(theta), vb(eta))$ 为相应李代数元素的指数。它在场分量空间上的表示为
$
  D(Lambda(vb(theta), vb(eta)))
    = exp[-i (vb(theta) dot.c vb(cal(J)) + vb(eta) dot.c vb(cal(K)))].
$
第一章的 $U(Lambda)$ 是量子态空间上的幺正表示。正规正时 Lorentz 群及其双覆盖群都是非紧致的，它们的非平凡有限维表示均为非幺正表示。旋转子群是紧致的，因而仍可以选取基底使 $cal(J)_i$ 为厄米矩阵。下文的 Weyl 表示给出了反厄米的 boost 生成元。

为了分类这些有限维表示，将 Lorentz 李代数复化，并引入两组生成元
$
  N_i &= 1/2 (cal(J)_i + i cal(K)_i), \
  tilde(N)_i &= 1/2 (cal(J)_i - i cal(K)_i).
$
原有生成元可以由它们恢复
$
  cal(J)_i &= N_i + tilde(N)_i, \
  cal(K)_i &= -i (N_i - tilde(N)_i).
$
将 $cal(J)_i$ 与 $cal(K)_i$ 的对易关系代入，得到
$
  [N_i, N_j] &= i epsilon_(i j k) N_k, \
  [tilde(N)_i, tilde(N)_j] &= i epsilon_(i j k) tilde(N)_k, \
  [N_i, tilde(N)_j] &= 0.
$
每一组生成元分别满足 $S U(2)$ 的对易关系，两组之间彼此对易。相应的复李代数同构为
$
  frak(s o)(1,3) times.o_RR CC
    tilde.equiv frak(s l)(2,CC) plus.o frak(s l)(2,CC).
$

因此，Lorentz 李代数的有限维不可约复表示可用一对 $S U(2)$ 自旋来标记
$
  (n_1,n_2),
  quad n_1,n_2 = 0, 1\/2, 1, 3\/2, dots.c.
$
$n_1$ 对应 $N_i$，$n_2$ 对应 $tilde(N)_i$。两个二阶 Casimir 算符分别给出
$
  vb(N)^2 &= n_1(n_1+1) 1, \
  vb(tilde(N))^2 &= n_2(n_2+1) 1.
$
对应的表示空间是两个 $S U(2)$ 表示空间的张量积
$
  cal(V)_((n_1,n_2)) = cal(V)_(n_1) times.o cal(V)_(n_2),
$
其维数为
$
  dim(n_1,n_2) = (2n_1+1)(2n_2+1).
$

这些表示首先给出双覆盖群 $S L(2,CC)$ 的表示。绕固定轴转过 $2pi$ 时，两个因子在各自的表示空间上分别作用为 $(-1)^(2n_1)$ 和 $(-1)^(2n_2)$。因此，当且仅当 $n_1+n_2$ 为整数时，表示可以下降为 $S O_+(1,3)$ 的单值表示。

此外，我们看到限制到空间旋转子群，即指考虑  $
    cal(vb(J)) = vb(N) + vb(tilde(N))
  $
这相当于计算自旋为 $n_1,n_2$ 两个粒子的_自旋之和_，因此可能的自旋数为  $
    j = abs(n_1-n_2), abs(n_1-n_2)+1, dots.c, n_1+n_2.
  $
  

具体来说，$(0,0)$ 是标量表示。两个因子均为平凡表示，所以 Lorentz 变换在标量场的分量上作用为恒等变换，其描述自旋 $s=0$的粒子. 维数最小的非平凡不可约复表示是左手 Weyl 表示 $(1\/2,0)$ 和右手 Weyl 表示 $(0,1\/2)$。两者限制到旋转子群时都给出 $S U(2)$ 的基本表示，boost 下的变换将在下文给出。作为 $S L(2,CC)$ 的表示，两者互为复共轭且彼此不等价。

用左右 Weyl 表示可以构造另外两种常用表示。它们的直和给出 Dirac 旋量表示
$
  (1\/2,0) plus.o (0,1\/2),
$
Weyl表示和Dirac表示都表示 $s=1$ 的粒子. 

它们的张量积给出 Lorentz 四矢量表示
$
  (1\/2,0) times.o (0,1\/2) = (1\/2,1\/2).
$
其描述 $s=0,1$ 的粒子.事实上，对于同时给出多个自旋的表示，动力学约束可能会要求其只能描述若干自旋的粒子. 


以上分类针对与单位元相连的 Lorentz 变换。若有限维表示可扩展到包含空间反演的群，记宇称变换在表示空间上的作用为
$
  D(cal(P)) = beta.
$
空间反演保持旋转生成元，并使 boost 生成元变号。这与 @eq:comm_PT 中的关系相同，在有限维表示中写为
$
  beta vb(cal(J)) beta^(-1) &= vb(cal(J)), \
  beta vb(cal(K)) beta^(-1) &= -vb(cal(K)).
$
代入 $N_i$ 和 $tilde(N)_i$ 的定义，可见宇称交换这两组生成元。
$
  beta vb(N) beta^(-1) &= vb(tilde(N)), \
  beta vb(tilde(N)) beta^(-1) &= vb(N).
$
这也交换了不可约表示的两个标签
$
  (n_1,n_2) arrow.l.r (n_2,n_1).
$

当 $n_1=n_2$ 时，宇称可在原来的不可约表示空间内实现。当 $n_1 != n_2$ 时，宇称连接两个不等价的表示，因而要在线性表示空间内实现它，就要同时纳入这两个表示
$
  (n_1,n_2) plus.o (n_2,n_1).
$
由此得到可以承载宇称的两种基本形式
$
  (n,n),
  quad (n_1,n_2) plus.o (n_2,n_1) quad (n_1 != n_2).
$
标量 $(0,0)$ 和四矢量 $(1\/2,1\/2)$ 都属于第一种情形。空间反演交换左手和右手 Weyl 旋量，它们组成的 Dirac 表示
$
  (1\/2,0) plus.o (0,1\/2)
$
属于第二种情形。

=== Weyl 表示

设 $vb(sigma) = (sigma_1,sigma_2,sigma_3)$ 是三块 Pauli 矩阵。左手 Weyl 表示 $(1\/2,0)$ 中，$N_i = sigma_i/2$，$tilde(N)_i = 0$，因此
$
  vb(cal(J))_L = 1/2 vb(sigma),
  quad vb(cal(K))_L = -i/2 vb(sigma).
$
将生成元代入有限变换的指数，得到
$
  D_L (Lambda) = exp[1/2 (-i vb(theta) - vb(eta)) dot.c vb(sigma)].
$

在右手表示 $(0,1\/2)$ 中，$N_i=0$，$tilde(N)_i=sigma_i/2$，因而
$
  vb(cal(J))_R = 1/2 vb(sigma),
  quad vb(cal(K))_R = i/2 vb(sigma).
$
对应的有限变换为
$
  D_R (Lambda) = exp[1/2 (-i vb(theta) + vb(eta)) dot.c vb(sigma)].
$
两种表示的旋转项相同，boost 项的符号相反。利用 Pauli 矩阵的厄米性，可将它们的关系写成
$
  D_R (Lambda) = [D_L (Lambda)^dagger]^(-1).
$

为了把右手表示与左手表示的复共轭联系起来，取反对称矩阵
$
  epsilon := i sigma_2 = mat(0, 1; -1, 0).
$
Pauli 矩阵满足
$
  epsilon vb(sigma)^* epsilon^(-1) = -vb(sigma).
$<eq:epsilon_sigma>
这体现了旋转子群 $S U(2)$ 基本表示的赝实性。这一恒等式将左手表示的复共轭与右手表示联系起来。
$
  epsilon D_L(Lambda)^* epsilon^(-1) = D_R(Lambda).
$

用 $chi_a$ 表示左手旋量，用 $eta^(dot(a))$ 表示右手旋量。无点指标 $a,b$ 与带点指标 $dot(a),dot(b)$ 均取 $1,2$。相应的 Lorentz 变换为
$
  chi'_a &= tensor((D_L (Lambda)), -a, +b) chi_b, \
  eta'^(dot(a)) &= tensor((D_R (Lambda)), +dot(a), -dot(b)) eta^(dot(b)).
$
两类旋量指标各有一个反对称的升降矩阵，称为_旋量度规_。这里取分量约定
$
  epsilon^(a b) &= -epsilon_(a b) = mat(0, 1; -1, 0), \
  epsilon^(dot(a) dot(b)) &= -epsilon_(dot(a) dot(b)) = mat(0, 1; -1, 0).
$
升起左手旋量的指标与降低右手旋量的指标分别写作
$
  chi^a &= epsilon^(a b) chi_b, \
  eta_(dot(a)) &= epsilon_(dot(a) dot(b)) eta^(dot(b)).
$

为简化后面的分量计算，记
$
  M := D_L (Lambda).
$
由于 Pauli 矩阵无迹，且 $det exp(A) = exp(tr A)$，上面的指数表示给出
$
  det M = 1.
$
对二阶矩阵有 $M^T epsilon M = (det M) epsilon$，从而
$
  M^T epsilon M = epsilon.
$
将上式移项，得到升降旋量指标时所需的关系
$
  epsilon M epsilon^(-1) = (M^T)^(-1).
$ <eq:epsilon_M>
取复共轭，并利用 $epsilon$ 是实矩阵，有
$
  epsilon M^* epsilon^(-1) = (M^dagger)^(-1).
$

现在升起 $chi'_a$ 的指标。代入 $chi_c = epsilon_(c d) chi^d$，再利用 @eq:epsilon_M，可得
$
  chi'^a
    &= epsilon^(a b) tensor(M, -b, +c) chi_c \
    &= epsilon^(a b) tensor(M, -b, +c) epsilon_(c d) chi^d \
    &= tensor(((M^T)^(-1)), +a, -b) chi^b.
$
同样，降低右手旋量的带点指标时，作用矩阵变为 $[D_R (Lambda)^T]^(-1)$。利用 $D_R (Lambda) = (M^dagger)^(-1)$，得到
$
  eta'_(dot(a))
    &= tensor(([D_R (Lambda)^T]^(-1)), -dot(a), +dot(b)) eta_(dot(b)) \
    &= tensor((M^*), -dot(a), +dot(b)) eta_(dot(b)).
$
将升降指标前后的矩阵作用并列写出
$
  chi'_a &= (M chi)_a, & quad
  chi'^a &= ((M^T)^(-1) chi)^a, \
  eta'^(dot(a)) &= ((M^dagger)^(-1) eta)^(dot(a)), & quad
  eta'_(dot(a)) &= (M^* eta)_(dot(a)).
$<eq:Weyl_transform>

=== 矢量表示

将左手旋量 $chi_a$ 与带下指标的右手旋量 $eta_(dot(a))$ 取张量积，得到 $(1\/2,1\/2)$ 表示的一个元素
$
  V_(a dot(a)) := chi_a eta_(dot(a)).
$
把 $a$ 看作行指标、$dot(a)$ 看作列指标，$V_(a dot(a))$ 就是一个 $2 times 2$ 矩阵 $V$ 的分量。将两类旋量的变换式代入，得到
$
  V'_(a dot(a))
    &= tensor(M, -a, +b) tensor((M^*), -dot(a), +dot(b)) V_(b dot(b)) \
    &= tensor(M, -a, +b) V_(b dot(b)) tensor((M^dagger), +dot(b), -dot(a)).
$
用矩阵记号写作
$
  V' = M V M^dagger.
$

为了从 $V$ 读出四矢量分量，取 $2 times 2$ 复矩阵空间的两组基
$
  sigma^mu &= (I_2, vb(sigma)), \
  overline(sigma)^mu &= (I_2, -vb(sigma)).
$
用第一组基展开 $V$，记展开系数为 $V_mu$
$
  V_(a dot(a)) = V_mu tensor((sigma^mu), -a, -dot(a)).
$
第二组基满足 $tr[overline(sigma)^mu sigma^nu] = 2g^(mu nu)$，所以可以利用迹提取分量
$
  tr[overline(sigma)^mu V]
    &= V_nu tr[overline(sigma)^mu sigma^nu] \
    &= 2g^(mu nu) V_nu = 2V^mu.
$
将迹写成分量形式即得
$
  V^mu = 1/2 tensor((overline(sigma)^mu), +dot(a), +a) V_(a dot(a)).
$

将矩阵变换 $V' = M V M^dagger$ 代入分量公式，再按 $V = V^nu sigma_nu$ 展开，其中 $sigma_nu = g_(nu rho) sigma^rho$。
$
  V'^mu
    &= 1/2 tr[overline(sigma)^mu V'] \
    &= 1/2 tr[overline(sigma)^mu M V M^dagger] \
    &= 1/2 tr[overline(sigma)^mu M sigma_nu M^dagger] V^nu.
$
由 $V^nu$ 的系数读出变换矩阵
$
  tensor(Lambda, +mu, -nu) := 1/2 tr[overline(sigma)^mu M sigma_nu M^dagger].
$
于是 $V^mu$ 按照四矢量的变换律变化。
$
  V'^mu = tensor(Lambda, +mu, -nu) V^nu.
$
由 $det M=1$ 可验证这一变换保持 Minkowski 度规，推导见 @prob:Lambda_metric。
$
  tensor(Lambda, +mu, -rho) tensor(Lambda, +nu, -sigma) g^(rho sigma)
    = g^(mu nu).
$ <eq:Lambda_metric>
此外，$M$ 与 $-M$ 给出同一个四矢量变换，这与四矢量表示可由 $S L(2,CC)$ 下降到 $S O_+(1,3)$ 的结论一致。


=== 张量表示

下面我们进一步从矢量表示 $V^mu$ 出发构造张量表示. 首先注意到, 由 Lorentz 群有限维表示的结构以及 $S U (2)$ 表示的 Clebsch--Gordan 分解, 我们可以得到一般的张量积规则
$
    (n_1, n_2) times.o (m_1, m_2)
    = plus.o.big_(k_1 = abs(n_1 - m_1))^(n_1 + m_1)
    plus.o.big_(k_2 = abs(n_2 - m_2))^(n_2 + m_2)
    (k_1, k_2).
$
由此, 我们可以通过两个矢量表示的张量积构造二阶张量表示
$
    (1\/2, 1\/2) times.o (1\/2, 1\/2)
    = (0, 0) plus.o (1, 1) plus.o (1, 0) plus.o (0, 1).
$
上述张量积表示具有 $16$ 个独立分量, 而右侧各个不可约表示的维数分别为 $1, 9, 3, 3$. 具体地, 我们用 $T^(mu nu)$ 表示二阶张量表示空间中的元素, 则其在 Lorentz 变换下满足
$
    T'^(mu nu) = tensor(Lambda,+mu,-rho)
    tensor(Lambda,+nu,-sigma) T^(rho sigma).
$
为了明确上述各个不可约表示所对应的张量结构, 我们首先将 $T^(mu nu)$ 分解为对称部分与反对称部分:
$
    T^(mu nu) &= S^(mu nu) + A^(mu nu), \
    S^(mu nu) &= 1/2 (T^(mu nu) + T^(nu mu)), \
    A^(mu nu) &= 1/2 (T^(mu nu) - T^(nu mu)).
$
不难验证, 张量的对称性与反对称性在 Lorentz 变换下保持不变, 即
$
    S'^(mu nu) &= tensor(Lambda,+mu,-rho)
    tensor(Lambda,+nu,-sigma) S^(rho sigma), \
    A'^(mu nu) &= tensor(Lambda,+mu,-rho)
    tensor(Lambda,+nu,-sigma) A^(rho sigma).
$
因此, 对称张量与反对称张量分别构成二阶张量表示空间中的两个不变子空间, 其维数分别为 $10$ 与 $6$.

进一步, 由于 Minkowski 度规是 Lorentz 群的不变张量, 二阶张量的迹
$
    tensor(T,+rho,-rho) = g_(rho sigma) T^(rho sigma)
$
在 Lorentz 变换下保持不变. 由此, 我们可以将对称张量进一步分解为纯迹部分与对称无迹部分:
$
    S^(mu nu) &= S_0^(mu nu)
    + 1/4 g^(mu nu) tensor(T,+rho,-rho), \
    g_(mu nu) S_0^(mu nu) &= 0.
$
其中, 纯迹部分 $1/4 g^(mu nu) tensor(T,+rho,-rho)$ 在 Lorentz 变换下保持不变, 因而构成一维标量表示 $(0, 0)$. 另一方面, 对称无迹张量 $S_0^(mu nu)$ 在 Lorentz 变换下封闭, 从而构成一个九维不变子空间. 注意到此前得到的二阶张量表示的不可约分解中, 除去 $(1, 1)$ 表示之外, 其余不可约表示的维数之和仅为 $7$. 因此, 这一九维不变子空间必然对应于不可约表示 $(1, 1)$. 综上所述, 对称张量表示具有如下不可约分解:
$
    (0, 0) plus.o (1, 1).
$

下面考虑反对称张量 $A^(mu nu)$. 由于其具有 $6$ 个独立分量, 而此前得到的二阶张量表示的不可约分解中并不存在六维不可约表示, 因此反对称张量表示并不是不可约的, 而是由两个三维不可约表示 $(1, 0)$ 与 $(0, 1)$ 构成. 为了显式构造这两个不可约表示所对应的不变子空间, 我们在反对称张量空间上引入 _Hodge 对偶_:
$
    (star A)^(mu nu)
    = 1/2 epsilon^(mu nu rho sigma) A_(rho sigma).
$
其中 $epsilon^(mu nu rho sigma)$ 是四维 Levi-Civita 张量. 在 Minkowski 时空的标准坐标系下, 我们取
$
    epsilon^(mu nu rho sigma) = cases(
        +1\, (mu, nu, rho, sigma) "是" (0, 1, 2, 3) "的偶排列",
        -1\, (mu, nu, rho, sigma) "是" (0, 1, 2, 3) "的奇排列",
        0\, "其他情况".
    )
$
注意到这里采用的度规为 $g_(mu nu) = "diag" (1, -1, -1, -1)$, 因此降低 Levi-Civita 张量的全部指标将产生一个额外的负号, 即 $epsilon_(0 1 2 3) = -1$. 进一步, 利用 Levi-Civita 张量的缩并关系
$
    epsilon^(mu nu rho sigma) epsilon_(rho sigma alpha beta)
    = -2 (
        tensor(delta,+mu,-alpha) tensor(delta,+nu,-beta)
        - tensor(delta,+mu,-beta) tensor(delta,+nu,-alpha)
    ),
$
我们得到
$
    (star star A)^(mu nu)
    &= 1/4 epsilon^(mu nu rho sigma)
    epsilon_(rho sigma alpha beta) A^(alpha beta) \
    &= -1/2 (A^(mu nu) - A^(nu mu)) \
    &= -A^(mu nu).
$
即在反对称张量空间上, Hodge 对偶算符满足
$
    star^2 = -I.
$
因此, 在复反对称张量空间上, Hodge 对偶算符的本征值为 $plus.minus i$. 为此, 我们引入两个投影算符
$
    P_(plus.minus) = 1/2 (I minus.plus i star).
$
利用 $star^2 = -I$, 不难验证上述投影算符满足
$
    P_+^2 &= P_+, quad P_-^2 = P_-, \
    P_+ P_- &= P_- P_+ = 0, \
    P_+ + P_- &= I.
$
由此, 任意反对称张量均可以唯一地分解为
$
    A^(mu nu) = A_+^(mu nu) + A_-^(mu nu),
$
其中
$
    A_(plus.minus)^(mu nu)
    &= (P_(plus.minus) A)^(mu nu) \
    &= 1/2 (A^(mu nu) minus.plus i (star A)^(mu nu)) \
    &= 1/2 (
        A^(mu nu)
        minus.plus i/2 epsilon^(mu nu rho sigma) A_(rho sigma)
    ).
$
进一步, 不难验证
$
    star A_+ &= i A_+, \
    star A_- &= -i A_-.
$<eq:star_eigen>
即 $A_+$ 与 $A_-$ 分别属于 Hodge 对偶算符的 $+i$ 与 $-i$ 本征子空间, 我们分别称其为_自对偶张量_与_反自对偶张量_. 由于 Hodge 对偶算符在实反对称张量空间上具有实矩阵形式, 其两个复本征子空间互为复共轭, 因而具有相同的维数. 又由于两个本征子空间的直和构成六维反对称张量空间, 因此它们分别具有三个独立复分量.

另一方面, 对于限制 Lorentz 群, 由于 $det (Lambda) = 1$, Levi-Civita 张量也是一个不变张量, 即
$
    tensor(Lambda,+mu,-alpha)
    tensor(Lambda,+nu,-beta)
    tensor(Lambda,+rho,-gamma)
    tensor(Lambda,+sigma,-delta)
    epsilon^(alpha beta gamma delta)
    = epsilon^(mu nu rho sigma).
$<eq:epsilon_invariant>
结合 Minkowski 度规的不变性, 我们可以进一步得到
$
    (star A')^(mu nu)
    = tensor(Lambda,+mu,-rho)
    tensor(Lambda,+nu,-sigma)
    (star A)^(rho sigma).
$
这意味着 Hodge 对偶算符与反对称张量表示的 Lorentz 变换相互对易, 即
$
    [star, D_A (Lambda)] = 0.
$
因此, Hodge 对偶算符的两个本征子空间在限制 Lorentz 变换下分别封闭, 从而将六维反对称张量表示分解为两个三维不变子空间. 结合此前得到的张量积不可约分解, 我们可以确定这两个子空间分别对应于 $(1, 0)$ 与 $(0, 1)$ 不可约表示.
    
== 自由标量场 
我们开始构造第一个量子场，它属于 $(0,0)$ 表示，于是我们有  $
    phi(x) = integral (dd(vb(p),3))/((2pi)^3 2 E_vb(p)) 
    [a(vb(p)) exp(-i p dot x) + a^dagger (vb(p)) exp(i p dot x)].
  $<eq:scalar_field>
我们将其称为自由标量场。在经典场论中，其由拉氏量密度  $
    cal(L) = 1/2 partial_mu phi partial^mu phi - 1/2 m^2 phi^2=
    -1/2 phi (partial^2+ m^2) phi
  $<eq:scalar_lagrangian>
给出，对应的运动方程为  $
    (partial^2+m^2) phi(vb(x),t) = 0 
  $
@eq:scalar_lagrangian 对应的正则共轭动量为  $
    pi(x) = pdv(cal(L), dot(phi)) = partial_t phi(x)  
  $
@eq:scalar_field 在经典场论中看作平面波展开的因子，而在量子化下视作产生湮灭算符，我们假设其满足对易关系：
  $
    [a_vb(p),a_vb(q)] = [a^dagger_vb(p),a^dagger_vb(q)] = 0\ 
    [a_vb(p),a^dagger_vb(q)] = (2pi)^3 2 E_vb(p) delta^(3)(vb(p)-vb(q)).
  $
于是我们有  $
    [phi(vb(x),t),pi(vb(y),t)] &=
    integral (dd(vb(p),3))/((2pi)^3 2 E_vb(p)) 
    (dd(vb(q),3))/((2pi)^3 2 )\ 
    & times [
a(vb(p)) e^(-i p dot x) + a^dagger (vb(p)) e^(i p dot x),(-i)
a(vb(q)) e^(-i q dot y) + i a^dagger (vb(q)) e^(i q dot y)
    ]\ 
    &= integral (dd(vb(p),3))/((2pi)^3 2 E_vb(p)) 
    (dd(vb(q),3))/((2pi)^3 2 )\ 
    & times {i[a_vb(p),a^dagger_vb(q)] e^(-i p dot x) e^(i q dot y) 
    +(-i) [a^dagger_vb(p),a_vb(q)] e^(i p dot x) e^(-i q dot y)}\ 
    &= i integral dd(vb(p),3)/((2pi)^3 2 ) 
   [ e^(-i vb(p) dot (vb(x)-vb(y))) + e^(i vb(p) dot (vb(x)-vb(y)))]\ 
   &= i delta^(3)(vb(x)-vb(y))
  $<eq:scalar_commutator>
类似地  $
    [phi(vb(x),t),phi(vb(y),t)] = [pi(vb(x),t),pi(vb(y),t)] = 0
  $
上式还给出 $phi(vb(x),t)$ 满足我们期望的微观因果因果性. 下面我们考察哈密顿密度  $
    cal(H) = pi partial_t phi - cal(L) = 1/2 pi^2 + 1/2 (nabla phi)^2 + 1/2 m^2 phi^2
  $
在固定时刻对哈密顿密度作空间积分，得到
$
  H = integral dd(vb(x),3) cal(H)
    = 1/2 integral dd(vb(x),3) [pi^2 + (nabla phi)^2 + m^2 phi^2].
$
下面将 @eq:scalar_field 代入上式。对于湮灭算符所乘的平面波，时间导数给出 $-i E_vb(p)$，空间梯度给出 $i vb(p)$。产生算符所乘的平面波则给出相反的符号。因此，两类算符乘积在空间积分中分别出现
$
  integral dd(vb(x),3) e^(i (vb(p) + vb(q)) dot.c vb(x))
    &= (2pi)^3 delta^(3)(vb(p) + vb(q)), \
  integral dd(vb(x),3) e^(i (vb(p) - vb(q)) dot.c vb(x))
    &= (2pi)^3 delta^(3)(vb(p) - vb(q)).
$
先考虑含有两个湮灭算符的项。第一式令 $vb(q) = -vb(p)$，此时 $E_vb(q) = E_vb(p)$。将 $pi^2$、$(nabla phi)^2$ 与 $m^2 phi^2$ 给出的系数依次相加，得到
$
  -E_vb(p) E_vb(q) - vb(p) dot.c vb(q) + m^2
    = -E_vb(p)^2 + vb(p)^2 + m^2 = 0.
$
最后一步利用了质壳关系。含有两个产生算符的项是这一项的厄米共轭，也随之消失。对于 $a_vb(p) a^dagger_vb(q)$ 和 $a^dagger_vb(p) a_vb(q)$，第二个 $delta$ 函数令 $vb(q) = vb(p)$，时间相位恰好抵消。此时三项系数之和为 $E_vb(p)^2 + vb(p)^2 + m^2 = 2 E_vb(p)^2$。完成 $vb(q)$ 积分后，哈密顿量化为
$
  H = 1/2 integral dd(vb(p),3)/((2pi)^3 2 E_vb(p)) E_vb(p)
    (a_vb(p) a^dagger_vb(p) + a^dagger_vb(p) a_vb(p)).
$
利用产生、湮灭算符的对易关系，将产生算符移到左边。记空间体积为 $V = (2pi)^3 delta^(3)(vb(0))$，则
$
  H &= integral dd(vb(p),3)/((2pi)^3 2 E_vb(p)) E_vb(p)
    a^dagger_vb(p) a_vb(p) + E_0, \
  E_0 &= V/2 integral dd(vb(p),3)/(2pi)^3 E_vb(p).
$
这里 $E_0$ 是真空的零点能，每个独立动量模式贡献 $E_vb(p)/2$。取真空能为零，相当于对自由场哈密顿量作正规排序。由此得到
$
  :H: = integral dd(vb(p),3)/((2pi)^3 2 E_vb(p)) E_vb(p)
    a^dagger_vb(p) a_vb(p).
$
再与 $a^dagger_vb(q)$ 取对易子，得到 $[:H:, a^dagger_vb(q)] = E_vb(q) a^dagger_vb(q)$。因此，产生一个动量为 $vb(q)$ 的粒子，就使体系的能量增加 $E_vb(q)$。
  
=== 传播子<sec:scalar-prop>
下面我们考虑场算符两点关联的期待值  $
    G^+ (x,y) = braket(0,phi(x) phi(y),0) = 
    G^- (x,y) = braket(0,phi(y) phi(x),0) 
  $
我们将 $G^(plus.minus) (x,y) $ 称为Wightman函数. 注意到  $
    phi (x) phi(y) &= 
    integral (dd(vb(p),3))/((2pi)^3 2 E_vb(p)) 
    (dd(vb(q),3))/((2pi)^3 2 E_vb(q))\
    & times [a_vb(p) e^(-i p dot x) + a^dagger_vb(p) e^(i p dot x)]
    [a_vb(q) e^(-i q dot y) + a^dagger_vb(q) e^(i q dot y)]\ 
    &= integral (dd(vb(p),3))/((2pi)^3 2 E_vb(p)) 
    (dd(vb(q),3))/((2pi)^3 2 E_vb(q)) a_vb(p) a^dagger_vb(q) e^(-i p dot x) e^(i q dot y)
    + dots.c
  $
注意它们的期望值只有第一项非 $0$,进一步，利用单粒子归一化：
  $
    braket(vb(p),vb(q)) = (2pi)^3 2 E_vb(p) delta^(3)(vb(p)-vb(q))
  $
我们得到  $
    G^plus.minus (x,y) = integral dd(vb(p),3)/((2pi)^3 2 E_vb(p)) e^(minus.plus i p dot (x-y))\  
  $
注意到  $
    integral dd(p^0) delta(p^2-m^2) theta(p^0) =1/(2 E_vb(p))
  $
上式进一步写作Lorentz不变的形式  $
    G^plus.minus (x, y) = 
    integral dd(vb(p),4)/(2pi)^4 
    [2pi theta(plus.minus p^0) delta^4 (p^2-m^2)  e^(-i p dot (x-y))]
  $
下面引入 $4-d$ Fourier变换  $
    f(x) &= integral dd(vb(p),4)/(2pi)^4 e^(-i p dot x) tilde(f) (p)\ 
    tilde(f) (p) &= integral dd(vb(x),4) e^(i p dot x) f(x)
  $
由此我们得到Wightman函数在动量空间的形式为  $
    tilde(G)^plus.minus (p) equiv 2pi theta(plus.minus p^0) delta^4 (p^2-m^2)
  $
即 $ tilde(G)^plus.minus (p)$ 分别分布在正能壳，和负能壳上. 

另一方面，注意到  $
    (partial_x^2+m^2)  G^plus.minus (x, y) = (-p^2+m^2)  G^plus.minus (x, y) = 0 
  $
于是 $G^plus.minus (x, y)$ 上Klein-Gordon方程的齐次解. 

下面引入Feynman传播子  $
    G_F (x-y) equiv braket(0,bf(T) phi(x) phi(y) 0) = 
    theta(x^0-y^0) G^+ (x,y) + theta(y^0-x^0) G^- (x,y)
  $
注意到  $
    theta(t) = - integral dd(p^0)/(2pi i) e^(-i p^0 t)/(p^0+i epsilon)
  $
我们取  $
    t = x^0-y^0, vb(r) = vb(x)-vb(y)
  $
则  $
    G_F (x,y) &= i integral dd(vb(p),4)/((2pi)^4  2 E_vb(p) ) 1/(p^0+i epsilon) 
   [
     e^(- i E_vb(p) t+i vb(p) dot.c vb(r) ) e^(-i p^0 t) + 
    e^( i E_vb(p) t-i vb(p) dot.c vb(r) ) e^(i p^0 t)
   ]\ 
   &=i integral dd(p,4)/((2pi)^4 2E_vb(p)) e^(-i p dot.c (x-y)) 
  [ 1/(p^0-E_vb(p)+ i epsilon) +
   1/(-p^0-E_vb(p)+ i epsilon)
  ]\
  &= i integral dd(p,4)/((2pi)^4) (e^(-i p dot.c (x-y)) )/(p^2-m^2+i epsilon)
  $
其中第二步做平移 $p^0 arrow.r p^0 + E_vb(p)$，且第二项作换元 $p arrow.r -p.$ 其满足  $
    (partial_x^2+m^2) G_F (x-y) = -i delta^4 (x-y)
  $
类似的，动量空间的Feynman传播子为  $
    tilde(G)_F (p) = i/(p^2-m^2+i epsilon)
  $ 

  
  
   
  
  
  
  
  



=== 离散对称性

先考察空间反演与时间反演对产生、湮灭算符的作用。在 @eq:fock-creation-discrete 中取 $s=sigma=0$，时间反演的自旋因子便等于一。对于本节的单一粒子种类，将第一章的相位 $eta_n$、$zeta_n$ 简记为 $eta$、$zeta$。两种变换都保持粒子能量并使三动量反向，因此产生算符满足
$
  bf(P)^(-1) a^dagger (vb(p)) bf(P) &= eta^* a^dagger (-vb(p)), \
  bf(T)^(-1) a^dagger (vb(p)) bf(T) &= zeta a^dagger (-vb(p)).
$
分别取厄米共轭，就得到湮灭算符的变换
$
  bf(P)^(-1) a(vb(p)) bf(P) &= eta a(-vb(p)), \
  bf(T)^(-1) a(vb(p)) bf(T) &= zeta^* a(-vb(p)).
$

下面将这些关系代入场展开 @eq:scalar_field。要求单个厄米场在变换后只乘一个内禀符号，产生项与湮灭项就必须具有相同的系数。由于 $abs(eta)=abs(zeta)=1$，相应的相位为 $eta=plus.minus 1$、$zeta=plus.minus 1$。

空间反演算符 $bf(P)$ 是线性的。它作用于场展开中的算符，保留平面波的相位。记 $tilde(p)=(E_vb(p),-vb(p))$，将积分变量 $vb(p)$ 换为 $-vb(p)$，并利用 $tilde(p) dot.c x = p dot.c (cal(P)x)$，得到
$
  bf(P)^(-1) phi(x) bf(P)
    &= eta integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
      [a(vb(p)) e^(-i tilde(p) dot.c x) + a^dagger (vb(p)) e^(i tilde(p) dot.c x)] \
    &= eta phi(cal(P)x) = eta phi(-vb(x),t).
$ <eq:scalar-field-parity>
取 $eta=+1$ 得到通常的标量场，取 $eta=-1$ 则得到赝标量场。二者在正规正时 Lorentz 群下都属于 $(0,0)$ 表示。

时间反演算符 $bf(T)$ 是反线性的。由 @eq:time-antiunitary，它还把平面波 $e^(-i p dot.c x)$ 变为 $e^(i p dot.c x)$。作同样的动量换元，这次利用 $-tilde(p) dot.c x = p dot.c (cal(T)x)$，便有
$
  bf(T)^(-1) phi(x) bf(T)
    &= zeta integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
      [a(vb(p)) e^(i tilde(p) dot.c x) + a^dagger (vb(p)) e^(-i tilde(p) dot.c x)] \
    &= zeta phi(cal(T)x) = zeta phi(vb(x),-t).
$ <eq:scalar-field-time-reversal>
对于时间反演偶的实标量场，取 $zeta=+1$。此时空间坐标保持原值，场的时间参数由 $t$ 变为 $-t$。

  
  
  
  

  
  
   





== Dirac 旋量

左手与右手 Weyl 表示的直和给出 Dirac 表示。在 Weyl 基底中，我们把两个二分量旋量排成一个四分量列向量。由于正规正时 Lorentz 变换分别作用于两个手征分量，相应的表示矩阵具有分块形式
$
  psi = mat(chi_a; eta^(dot(a))), quad
  D(Lambda) = mat(D_L (Lambda), 0; 0, D_R (Lambda)).
$
这里 $a$ 与 $dot(a)$ 各自在所属的二分量空间内取值。整个列向量只需一个取值为 $1,2,3,4$ 的 Dirac 指标。

相同的分块结构也出现在无穷小生成元中。用 Pauli 矩阵写出两个对角块，得到
$
  tensor((S_L^(mu nu)), -a, +b)
    &= -i/4 tensor((sigma^(mu nu)), -a, +b) \
    &= -i/4 [tensor((sigma^mu), -a, -dot(c)) tensor((overline(sigma)^nu), +dot(c), +b)
      - tensor((sigma^nu), -a, -dot(c)) tensor((overline(sigma)^mu), +dot(c), +b)], \
  tensor((S_R^(mu nu)), +dot(a), -dot(b))
    &= -i/4 tensor((overline(sigma)^(mu nu)), +dot(a), -dot(b)) \
    &= -i/4 [tensor((overline(sigma)^mu), +dot(a), +c) tensor((sigma^nu), -c, -dot(b))
      - tensor((overline(sigma)^nu), +dot(a), +c) tensor((sigma^mu), -c, -dot(b))].
$
每个生成元都带有一对反对称的时空指标 $mu,nu$。为了把两个旋量块写在同一个式子里，引入 Dirac 矩阵
$
  gamma^mu = mat(0, sigma^mu; overline(sigma)^mu, 0).
$ <eq:gamma_def>
两个 $gamma$ 矩阵的乘积是分块对角矩阵。取对易子得到 Dirac 表示的生成元，取反对易子则得到 Clifford 代数
$
  S^(mu nu) &= -i/4 mat(sigma^(mu nu), 0; 0, overline(sigma)^(mu nu))
    = -i/4 [gamma^mu, gamma^nu], \
  [gamma^mu, gamma^nu]_+ &= 2 g^(mu nu) I_4.
$

用李代数参数 $omega_(mu nu)$ 指定有限变换时，生成元的指数为
$
  D(Lambda) = exp[i/2 omega_(mu nu) S^(mu nu)]
    = exp[1/8 omega_(mu nu) [gamma^mu, gamma^nu]].
$
在 @eq:gamma_def 的基底中，由 $cal(J)^i = -1/2 epsilon^(i j k) S^(j k)$ 与 $cal(K)^i = S^(i 0)$ 直接读出
$
  vb(cal(J)) = 1/2 mat(vb(sigma), 0; 0, vb(sigma)), quad
  vb(cal(K)) = -i/2 mat(vb(sigma), 0; 0, -vb(sigma)).
$
在旋量空间中作相似变换时，四个 $gamma^mu$ 按四矢量变换。由对易子的定义随即得到 $S^(mu nu)$ 的反对称二阶张量变换律
$
  D^(-1) (Lambda) gamma^mu D(Lambda) &= tensor(Lambda, +mu, -nu) gamma^nu, \
  D^(-1) (Lambda) S^(mu nu) D(Lambda)
    &= tensor(Lambda, +mu, -rho) tensor(Lambda, +nu, -sigma) S^(rho sigma).
$

=== Grassmann 变量

两个左手 Weyl 旋量可以借助旋量度规缩并为 Lorentz 标量。由于 $epsilon_(a b)$ 反对称，移动缩并指标的位置会产生一个负号
$
  chi_a xi^a = epsilon_(a b) chi^b xi^a = -chi^a xi_a.
$
特别地，$chi_a chi^a = -chi^a chi_a$。若旋量分量彼此交换，这个自缩并恒为零。描述经典费米场时，我们取旋量分量为 Grassmann 奇变量。交换两个分量会再产生一个负号，于是可以定义对两个旋量对称的缩并
$
  chi xi := chi^a xi_a = -chi_a xi^a = xi^a chi_a = xi chi.
$

由 @eq:Weyl_transform，左手旋量的复共轭按右手表示变换。用 $chi^dagger_(dot(a))$ 和 $chi^(dagger dot(a))$ 分别表示 $chi_a$ 和 $chi^a$ 的共轭分量。对于右手旋量，我们约定将第一个旋量的带点指标放在下方
$
  eta zeta := eta_(dot(a)) zeta^(dot(a))
    = -eta^(dot(a)) zeta_(dot(a))
    = zeta_(dot(a)) eta^(dot(a)) = zeta eta.
$
这一约定使左右手缩并在厄米共轭下自然对应。对乘积取厄米共轭时因子次序反转，因此
$
  (chi xi)^dagger = (chi^a xi_a)^dagger
    = xi^dagger_(dot(a)) chi^(dagger dot(a)) = xi^dagger chi^dagger.
$

现在用两个独立的左手旋量 $chi$ 和 $xi$ 构造 Dirac 旋量。取 $xi$ 的共轭作为右手分量，则列向量及其厄米共轭为
$
  psi = mat(chi_a; xi^(dagger dot(a))), quad
  psi^dagger = mat(chi^dagger_(dot(a)), xi^a).
$
为了把行向量与列向量缩并为 Lorentz 标量，引入 _Dirac 度规_ $beta$，并定义 Dirac 共轭 $overline(psi) := psi^dagger beta$。在 Weyl 基底中，$beta$ 交换两个手征块
$
  beta = mat(0, I_2; I_2, 0).
$
因此标量双线性型可以直接用 Weyl 旋量写成
$
  overline(psi) psi
    &= mat(chi^dagger_(dot(a)), xi^a) mat(xi^(dagger dot(a)); chi_a) \
    &= chi^dagger xi^dagger + xi chi = (xi chi)^dagger + xi chi.
$

=== $gamma$ 矩阵

比较 $beta$ 与 @eq:gamma_def 的时间分量，可见 $beta = gamma^0$。由 Pauli 矩阵的厄米性，$gamma^0$ 为厄米矩阵，三个空间分量 $gamma^i$ 为反厄米矩阵。利用 $beta^2 = I_4$ 和 Clifford 代数，可以统一写成
$
  beta (gamma^mu)^dagger beta = gamma^mu.
$
对生成元的对易子取厄米共轭，再用上式，得到
$
  beta (S^(mu nu))^dagger beta = S^(mu nu).
$
对实参数 $omega_(mu nu)$ 指数化，便得到 Dirac 表示的_赝幺正性_
$
  beta D^dagger (Lambda) beta
    = exp[-i/2 omega_(mu nu) S^(mu nu)] = D^(-1) (Lambda).
$ <eq:Dirac_pseudo_unitary>
等价地，$D^dagger (Lambda) beta D(Lambda) = beta$。这正是 $overline(psi) psi$ 在 Lorentz 变换下保持不变的原因。对任意旋量空间矩阵 $Gamma$，也定义其 Dirac 共轭为
$
  overline(Gamma) := beta Gamma^dagger beta.
$

空间反演保持 $gamma^0$，并使三个 $gamma^i$ 变号。选取内禀宇称相位为 $1$，即可用 $beta$ 在旋量空间实现这一变换
$
  D(cal(P)) = beta, quad
  D^(-1) (cal(P)) gamma^mu D(cal(P)) = tensor(cal(P), +mu, -nu) gamma^nu.
$
为了区分左右手分量，引入手征矩阵
$
  gamma^5 := i gamma^0 gamma^1 gamma^2 gamma^3 = mat(-I_2, 0; 0, I_2).
$
由 Clifford 代数得到
$
  (gamma^5)^dagger = gamma^5, quad (gamma^5)^2 = I_4, quad
  [gamma^5, gamma^mu]_+ = 0.
$ <eq:gamma5_def>
利用这三条性质，可以依次确定下列矩阵的 Dirac 共轭
$
  overline(i gamma^5) = i gamma^5,
$ <eq:gamma5_scalar>
$
  overline(gamma^mu gamma^5) = gamma^mu gamma^5,
$ <eq:gamma5_vector>
$
  overline(i S^(mu nu) gamma^5) = i S^(mu nu) gamma^5.
$ <eq:gamma5_tensor>
在宇称变换下，$gamma^5$ 额外产生一个负号，因此含有 $gamma^5$ 的双线性型可以具有赝标量或轴矢量的变换性质
$
  beta gamma^5 beta &= -gamma^5, \
  beta gamma^mu gamma^5 beta &= -tensor(cal(P), +mu, -nu) gamma^nu gamma^5.
$
在全部 $4 times 4$ 复矩阵构成的空间中，可选取下列十六个矩阵作为基底，其中反对称指标对只取 $mu < nu$
$
  {I_4, gamma^5, gamma^mu, gamma^mu gamma^5, S^(mu nu)}.
$

由于 $gamma^5$ 的两个本征值为 $-1$ 和 $+1$，相应的投影算符可以从 Dirac 旋量中分别取出左手与右手分量
$
  P_L &= 1/2 (I_4 - gamma^5), & quad P_L psi &= mat(chi_a; 0), \
  P_R &= 1/2 (I_4 + gamma^5), & quad P_R psi &= mat(0; xi^(dagger dot(a))).
$

最后考虑电荷共轭。沿用 $epsilon = i sigma_2$，在 Weyl 基底中取电荷共轭矩阵
$
  cal(C) := i gamma^0 gamma^2
    = mat(-epsilon, 0; 0, epsilon)
    = mat(epsilon_(a b), 0; 0, epsilon^(dot(a) dot(b))).
$
这个矩阵满足 $cal(C)^(-1) = cal(C)^dagger = cal(C)^T = -cal(C)$。将 $gamma$ 矩阵转置后，有
$
  cal(C)^(-1) (gamma^mu)^T cal(C) &= -gamma^mu, \
  cal(C)^(-1) (gamma^5)^T cal(C) &= gamma^5.
$
记 $Gamma^C := cal(C)^(-1) Gamma^T cal(C)$。转置使乘积次序反转，例如 $(gamma^mu gamma^nu)^C = gamma^nu gamma^mu$。对上面的五类基矩阵，分别得到
$
  I_4^C &= I_4, & quad (i gamma^5)^C &= i gamma^5, \
  (gamma^mu)^C &= -gamma^mu, & quad (gamma^mu gamma^5)^C &= gamma^mu gamma^5, \
  (S^(mu nu))^C &= -S^(mu nu).
$<eq:dirac_bilinear_C>
对旋量本身，定义 $psi^C := cal(C) (overline(psi))^T$。将 Dirac 共轭转置后，两块旋量度规分别降低无点指标、升高带点指标，给出
$
  psi^C = mat(epsilon_(a b), 0; 0, epsilon^(dot(a) dot(b)))
    mat(xi^b; chi^dagger_(dot(b))) = mat(xi_a; chi^(dagger dot(a))).
$
从 $psi$ 到 $psi^C$，构造这两个四分量旋量的左手 Weyl 旋量 $chi$ 与 $xi$ 互换。

=== Dirac 双线性型

对任意 $4 times 4$ 复矩阵 $Gamma$，矩阵基底的展开给出了双线性型 $overline(psi) Gamma psi$ 的相应展开。按照 Lorentz 变换与空间反演下的行为，基底可归入 @tab:dirac_bilinears 所列的五类。赝标量一项取 $i gamma^5$，使相应的双线性型为厄米的。

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: center + horizon,
    inset: 10pt,
    stroke: none,
    table.hline(),
    table.header(
      [*记号*],
      [*名称*],
      [*双线性型*],
      [*Lorentz 表示*],
      [*分量数*],
    ),
    table.hline(),
    [$S$], [标量], 
    [$overline(psi) psi$], 
    [$(0, 0)$], [$1$],

    [$P$], [赝标量], 
    [$overline(psi) i gamma^5 psi$], 
    [$(0, 0)$], [$1$],

    [$V^mu$], [矢量], 
    [$overline(psi) gamma^mu psi$], 
    [$(1\/2, 1\/2)$], [$4$],

    [$A^mu$], [轴矢量], 
    [$overline(psi) gamma^mu gamma^5 psi$], 
    [$(1\/2, 1\/2)$], [$4$],

    [$T^(mu nu)$], [反对称张量], 
    [$overline(psi) S^(mu nu) psi$], 
    [$(1, 0) plus.o (0, 1)$], [$6$],
    table.hline(),
  ),
  caption: [Dirac 双线性型及其在正规正时 Lorentz 群下的表示。]
) <tab:dirac_bilinears>

这些分量的数目也可由旋量表示与其对偶表示的张量积读出。在正规正时 Lorentz 群下，相应的不可约分解为
$
    &[(1\/2, 0) plus.o (0, 1\/2)]
    times.o [(1\/2, 0) plus.o (0, 1\/2)] \
    &quad = 2 (0, 0) plus.o 2 (1\/2, 1\/2)
    plus.o (1, 0) plus.o (0, 1).
$
标量与赝标量各占一个 $(0,0)$，矢量与轴矢量各占一个 $(1\/2,1\/2)$。空间反演区分每一对中的两项。余下六个分量组成反对称张量。

== 自由Dirac场
为了描述一个由Dirac旋量构成的标量，且同时包含动力学与质量项的自由场，取拉氏量密度为
  $
    cal(L) = overline(psi) (i gamma^mu partial_mu - m) psi.
  $<eq:dirac_lagrangian>
按照@eq:field-operator 讨论的场算符的标准形式，我们将Dirac场写作  $
    psi(x) = sum_s integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
      [a_s (vb(p)) u_s (vb(p)) e^(-i p dot x)
      + b^dagger_s (vb(p)) v_s (vb(p)) e^(i p dot x)].
  $<eq:dirac_field>
其中 $u_s,v_s$ 是 $4-$ 分量的 Dirac 旋量，$s$ 是自旋指标. 此外，我们这里假设 $psi(x)$ 是一个复场，其存在整体 $U(1)$ 不变性，因此为了描述整体 $U(1)$ 荷守恒，我们引入了一组产生湮灭算符.


=== Dirac方程


@eq:dirac_field 带入@eq:dirac_lagrangian，给出的运动方程  $
    (i gamma^mu partial_mu - m) psi(x) = 0
  $<eq:dirac_equation>
其等价于  $
    (slashed(p) - m) u_s (vb(p))=0\
    (slashed(p) + m) v_s (vb(p))=0\
  $<eq:dirac_equation_momentum>
我们首先考虑静态解  $
    m gamma^0 u_s (vb(0)) = m u_s (vb(0))\
    m gamma^0 v_s (vb(0)) = -m v_s (vb(0))\
  $<eq:dirac_static>
不难发现这实际是矩阵 $E_vec(p) gamma^0$ 的本征值问题，而  $
    m gamma^0 = 
    mat(0, m I_2; m I_2, 0)
  $
为此，我们取 $m gamma^0$ 的本征矢量  $
    u_+ = sqrt(m)(1, 0; 1, 0)^T\ 
    u_- = sqrt(m)(0, 1; 0, 1)^T\
    v_+ = sqrt(m) (0,1,0, -1)^T\ 
    v_- = sqrt(m) (-1,0,1,0)^T
  $
不妨假设静态解 $k^mu=(m,0,0,0)$,下面考虑Boost $L(vb(p))$,我们注意到 $gamma^mu$的矢量性：  $
    D^(-1) (L) gamma^mu D(L) = tensor(L,+mu,-nu) gamma^nu
  $
进一步，我们得到  $
   D^(-1) (L) slashed(p) D(L) = p_mu tensor(L,+mu,-nu)  gamma^nu = 
   g_(mu rho) p^rho tensor(L,+mu,-nu)  gamma^nu  = 
   g_(mu rho) tensor(L,rho,-sigma) tensor(L,+mu,-nu)  k^sigma gamma^nu
   = k_mu gamma^mu = m gamma^0 
  $
即  $
    slashed(p) D(L(p)) = D(L(p)) m gamma^0
  $<eq:dirac_boost>
带入到@eq:dirac_static , 我们得到@eq:dirac_equation_momentum 的解正是  $
    u_s (vb(p)) = D(L(vb(p))) u_s (vb(0))\
    v_s (vb(p)) = D(L(vb(p))) v_s (vb(0))
  $
注意到  $
    D(L(vb(p))) = exp[-i vb(cal(K)) dot.c vb(eta)] =
    mat(
      exp(-vb(sigma)/2 dot.c vb(eta)),0;

      0, exp(vb(sigma)/2 dot.c vb(eta)))
  $
至此，我们首先看到 $u_s (vb(p)), v_s (vb(p))$ 满足  $
    overline(u)_s' u_s = u^dagger_s' (0) D(L(vb(p)))^dagger beta D(L(vb(p))) u_s (0) =
    u^dagger_s' (0) beta u_s (0) = 2 m delta_(s' s)\
  $
这里我们利用了 $D(Lambda)$ 到赝幺正性.完整地，我们有  $
    overline(u)_s' (vb(p)) u_s (vb(p)) &= 2 m delta_(s' s)\
    overline(v)_s' (vb(p)) v_s (vb(p)) &= -2 m delta_(s' s)\
    overline(u)_s' (vb(p)) v_s (vb(p)) &= 0\ 
    overline(v)_s' (vb(p)) u_s (vb(p)) &= 0
  $
此外，注意到  $
    sum_s u_s (0) overline(u)_s (0) = m gamma_0 + m\
    sum_s v_s (0) overline(v)_s (0) = m gamma_0 - m
  $
由于  $
     u_s vb(p) overline(u)_s (vb(p)) = D(L(vb(p))) u_s (0) u^dagger_s (0) D(L(vb(p)))^dagger beta 
     =D(L(vb(p))) u_s (0) overline(u)_s (0)  D(L(vb(p)))^(-1) 
  $
而利用@eq:dirac_boost  $
    D(L(vb(p)))   m gamma_0 D(L(vb(p)))^(-1) =slashed(p)  D(L(vb(p))) D(L(vb(p)))^(-1) = slashed(p)
  $
则得到  $
     sum_s u_s (vb(p)) overline(u)_s (vb(p)) = slashed(p) + m\
      sum_s v_s (vb(p)) overline(v)_s (vb(p)) = slashed(p) - m
  $<eq:dirac_spinor_completeness>
我们将该结果称为旋量的_完备性_.
  



=== 传播子
现在，我们可以描述旋量场@eq:dirac_field 的正则性质.首先考虑Wightman函数  $
    G_(l m)^+ (x,y) = braket(0, psi_l (x) overline(psi)_m (y) ,0)
  $
这里Dirac共轭场满足 $
    overline(psi) (x) = 
    sum_s integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
      [b_s (vb(p)) overline(v)_s (vb(p)) e^(-i p dot x)
      + a^dagger_s (vb(p)) overline(u)_s (vb(p)) e^(i p dot x)]
  $
于是我们有  $
    G_(l m)^+ (x,y) &= sum_s integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
      u_(l s) (vb(p)) overline(u)_(m s) (vb(p)) e^(-i p dot (x-y))\
      &=integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
      (slashed(p)+m)_(l m)  e^(-i p dot (x-y))\
  $
类似地  $
    G_(l m)^- (x,y) & = braket(0, overline(psi)_m (y) psi_l (x)  ,0)= integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
      (slashed(p)-m)_(l m)  e^(i p dot (x-y))\
  $
特别地，我们记  $
    Delta_plus.minus (x,y) = integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
      e^(minus.plus i p dot (x-y))
  $
则有  $
   G_(l m)^+ (x,y) = (i slashed(partial)_x + m)_(l m) Delta_plus (x,y)\
   G_(l m)^- (x,y) = (-i slashed(partial)_x - m)_(l m) Delta_minus (x,y)
  $
此时对于对易子  $
    braket(0,[psi_l (x), overline(psi)_m (y)]_-,0) &=
     G_(l m)^+ (x,y) - G_(l m)^- (x,y) =
     (i slashed(partial)_x + m)_(l m) [Delta_plus (x,y) + Delta_minus (x,y)]\
  $
在类空条件下，不妨取 $x^0=y^0$,则  $
    Delta_plus (x,y) + Delta_minus (x,y) = 
    integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
      [e^(i vb(p) dot (vb(r))) + e^(-i vb(p) dot (vb(r)))] 
  $
不难发现其一般是非 $0$的. 我们再考虑反对易子  $
     braket(0,[psi_l (x), overline(psi)_m (y)]_+,0) &=
     G_(l m)^+ (x,y) + G_(l m)^- (x,y) =
     (i slashed(partial)_x + m)_(l m) [Delta_plus (x,y) - Delta_minus (x,y)]\
  $
其中  $
    Delta_"PJ" =Delta_plus (x,y) - Delta_minus (x,y)
  $
称为Pauli-Jordan函数.在类空条件下，$Delta_"PJ" =0$,因此我们有  $
     braket(0,[psi_l (x), overline(psi)_m (y)]_+,0) =0
  $
由此，我们看到Dirac场描述的是费米子,即产生湮灭算符满足  $
    [a_(vb(p),sigma), a^dagger_(vb(p'),sigma')]_+ =
     (2pi)^3 2 E_vb(p) delta_(sigma sigma') delta^(3) (vb(p)-vb(p'))\
    [b_(vb(p),sigma), b^dagger_(vb(p'),sigma')]_+ =
     (2pi)^3 2 E_vb(p) delta_(sigma sigma') delta^(3) (vb(p)-vb(p'))\
  $<eq:dirac_anticommutator>
下面考虑Dirac场的Feynman传播子  $
    S_F &= braket(0,bf(T) psi(x) overline(psi)(y),0)\ &=
     theta(x^0-y^0) G^+ (x,y) - theta(y^0-x^0) G^- (x,y)\
     &=(i slashed(partial)_x + m)
    D_F (x,y)\ &= 
    integral dd(vb(p),4)/((2pi)^4)
        ( i(slashed(p)+m)) /(p^2-m^2+i epsilon) e^(-i p dot (x-y))
  $
这里第二个等式右边的负号是因为Dirac场的反对易.

利用  $
    p^2-m^2 = (slashed(p)+m) (slashed(p)-m)
  $
Dirac场的Feynman传播子也写作  $
    S_F (x,y) =
    integral dd(vb(p),4)/((2pi)^4)
         i/(slashed(p)-m +i epsilon) e^(-i p dot (x-y))
  $<eq:dirac_feynman_propagator>
则动量空间的Feynman传播子为  $
    tilde(S)_F (p) =  i/(slashed(p)-m +i epsilon)
  $
且 $S_F (x,y)$ 满足  $
    (i slashed(partial) -m) S_F (x,y)= i delta^4 (x-y)
  $
=== 正则形式

由 @eq:dirac_lagrangian，场分量 $psi_l$ 的正则共轭动量为
$
  pi_l = pdv(cal(L), dot(psi)_l)
    = i overline(psi)_m (gamma^0)_(m l) = i psi^dagger_l.
$
这里我们看到 $psi$ 的共轭动量正是 $i psi^dagger$,因此我们不再把 $psi^dagger$ 看作独立变量.   

利用 @eq:dirac_anticommutator，Dirac 场的等时反对易关系写作
$
  {psi_l (vb(x),t), psi^dagger_m (vb(y),t)}
    &= delta_(l m) delta^(3)(vb(x)-vb(y)), \
  {psi_l (vb(x),t), psi_m (vb(y),t)}
    &= {psi^dagger_l (vb(x),t), psi^dagger_m (vb(y),t)} = 0.
$

下面考虑哈密顿量密度。将拉氏量中的时间导数与空间导数分开，并利用 $overline(psi) gamma^0 = psi^dagger$，有
$
  cal(L) = i psi^dagger dot(psi) + i overline(psi) gamma^i partial_i psi - m overline(psi) psi.
$
作 Legendre 变换时，第一项恰好被 $pi_l dot(psi)_l$ 抵消，因而
$
  cal(H) &= pi_l dot(psi)_l - cal(L) \
    &= -i overline(psi) gamma^i partial_i psi + m overline(psi) psi \
    &= psi^dagger (-i vb(alpha) dot.c nabla + beta m) psi,
$ <eq:dirac-hamiltonian-density>
其中 $alpha^i := gamma^0 gamma^i$，$beta = gamma^0$。记括号中的单粒子 Dirac 哈密顿算符为 $h_D$。它在三动量为 $vb(p)$ 的平面波上作用为 $h(vb(p)) := vb(alpha) dot.c vb(p) + beta m$。

为了计算 $H = integral dd(vb(x),3) cal(H)$，先让 $h_D$ 作用在 @eq:dirac_field 的两个平面波上。由于 $p dot.c x = E_vb(p) t - vb(p) dot.c vb(x)$，空间微分 $-i nabla$ 在 $e^(-i p dot.c x)$ 上给出 $vb(p)$，在 $e^(i p dot.c x)$ 上则给出 $-vb(p)$。将 @eq:dirac_equation_momentum 左乘 $gamma^0$，正好得到
$
  h(vb(p)) u_s (vb(p)) &= E_vb(p) u_s (vb(p)), \
  h(-vb(p)) v_s (vb(p)) &= -E_vb(p) v_s (vb(p)).
$
因此，将场展开代入 $psi^dagger h_D psi$ 时，右边的粒子模带有系数 $+E_vb(p)$，反粒子模带有系数 $-E_vb(p)$。

先看含 $a^dagger b^dagger$ 的交叉项。空间积分给出 $(2pi)^3 delta^(3)(vb(p)+vb(q))$，留下的旋量因子为 $u_r^dagger (vb(p)) v_s (-vb(p))$。这两个旋量是同一厄米矩阵 $h(vb(p))$ 的本征矢量，本征值分别是 $+E_vb(p)$ 和 $-E_vb(p)$，所以
$
  u_r^dagger (vb(p)) v_s (-vb(p)) = 0.
$<eq:dirac-spinor-orthogonality>
含 $b a$ 的交叉项同理消失。其余两项的空间积分给出 $(2pi)^3 delta^(3)(vb(p)-vb(q))$，时间相位随之抵消。用本节的旋量归一化
$
  u_r^dagger (vb(p)) u_s (vb(p))
    = v_r^dagger (vb(p)) v_s (vb(p)) = 2 E_vb(p) delta_(r s),
$<eq:dirac-spinor-normalization>
其中 $2 E_vb(p)$ 抵消一份动量测度的分母，$delta_(r s)$ 消去一个自旋求和。于是哈密顿量化为
$
  H = sum_s integral dd(vb(p),3)/((2pi)^3 2 E_vb(p)) E_vb(p)
    [a_s^dagger (vb(p)) a_s (vb(p)) - b_s (vb(p)) b_s^dagger (vb(p))].
$
最后将反粒子产生算符移至左边。由费米反对易关系，对固定的 $s$ 有
$
  -b_s (vb(p)) b_s^dagger (vb(p))
    = b_s^dagger (vb(p)) b_s (vb(p)) - (2pi)^3 2 E_vb(p) delta^(3)(vb(0)).
$
交换次序产生的负号使反粒子数算符前的系数变为正。写成 $H = :H: + E_0$，并沿用标量场一节的体积记号 $V = (2pi)^3 delta^(3)(vb(0))$，得到
$
  :H: &= sum_s integral dd(vb(p),3)/((2pi)^3 2 E_vb(p)) E_vb(p)
    [a_s^dagger (vb(p)) a_s (vb(p)) + b_s^dagger (vb(p)) b_s (vb(p))], \
  E_0 &= -V sum_s integral dd(vb(p),3)/(2pi)^3 E_vb(p).
$ <eq:dirac-normal-hamiltonian>
正规排序将真空能取为零。由上式，$a_s^dagger (vb(p))$ 和 $b_s^dagger (vb(p))$ 作用在真空上所得的粒子态与反粒子态都具有正能量 $E_vb(p)$。

自由 Dirac 场还具有整体 $U(1)$ 对称性。取 $q$ 为粒子的电荷，并沿用第二章 @eq:noether-current-simplified 的流定义。为使粒子产生算符携带电荷 $q$，选取相位变换 $psi(x) arrow.r e^(-i epsilon q) psi(x)$。场与共轭场的无穷小变换分别为
$
  delta psi = -i epsilon q psi, quad
  delta overline(psi) = i epsilon q overline(psi).
$
两者都参与变分，但 @eq:dirac_lagrangian 中只有 $psi$ 带有导数。将 $epsilon$ 暂时推广为 $epsilon(x)$，不含 $partial_mu epsilon$ 的项因整体相位不变性而抵消，余下
$
  delta cal(L) = i overline(psi) gamma^mu (-i q psi) partial_mu epsilon
    = (partial_mu epsilon) j^mu, quad
  j^mu = q overline(psi) gamma^mu psi.
$
这里的正号来自 $i(-i)=1$。在运动方程成立时，$partial_mu j^mu=0$。利用 $overline(psi) gamma^0 = psi^dagger$，守恒荷在正规排序前写成
$
  Q_"bare" = integral dd(vb(x),3) j^0 (x)
    = q integral dd(vb(x),3) psi^dagger (x) psi(x).
$

将 @eq:dirac_field 代入上式。空间积分使交叉项 $a^dagger b^dagger$ 与 $b a$ 中的两个三动量互为相反数，故由 @eq:dirac-spinor-orthogonality，这两项均为零。对角项中两个三动量相等，由 @eq:dirac-spinor-normalization 得到因子 $2 E_vb(p) delta_(r s)$。完成一个动量积分和一个自旋求和后，有
$
  Q_"bare" = q sum_s integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
    [a_s^dagger (vb(p)) a_s (vb(p)) + b_s (vb(p)) b_s^dagger (vb(p))].
$
此处 $b_s b_s^dagger$ 前为正号。将它写成 $-b_s^dagger b_s + {b_s,b_s^dagger}$，其中反对易子给出真空常数。以真空电荷为零作正规排序，就得到守恒荷
$
  Q = q sum_s integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
    [a_s^dagger (vb(p)) a_s (vb(p)) - b_s^dagger (vb(p)) b_s (vb(p))].
$
将粒子数与反粒子数之差记为_净粒子数算符_ $N$，即
$
  N := sum_s integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
    [a_s^dagger (vb(p)) a_s (vb(p)) - b_s^dagger (vb(p)) b_s (vb(p))].
$
于是 $Q=q N$。与 @eq:dirac-normal-hamiltonian 对照，同一动量的粒子与反粒子都使能量增加 $E_vb(p)$，它们使电荷分别改变 $+q$ 和 $-q$。

=== 离散变换
本节我们考虑旋量场的几类离散变换，不同于标量场，旋量场同时描述正反粒子，为此我们引入电荷共轭变换，它将粒子与反粒子相互交换。记粒子产生算符变为反粒子产生算符时的相位为 $xi$，则
  $
    C^(-1) a_(vb(p),s) C &= xi^* b_(vb(p),s), C^(-1) a^dagger_(vb(p),s) C &= xi b^dagger_(vb(p),s), \
    C^(-1) b_(vb(p),s) C &= xi a_(vb(p),s), C^(-1) b^dagger_(vb(p),s) C &= xi^* a^dagger_(vb(p),s).
  $
由此，我们考虑电荷共轭变换对旋量场的影响  $
    C^(-1) psi(x) C = 
    xi^* sum_(s=plus.minus) integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
      [b_s (vb(p)) u_s (vb(p)) e^(-i p dot x)
      + a^dagger_s (vb(p)) v_s (vb(p)) e^(i p dot x)].
  $
另一方面，前文给出  $
    psi^C (x) = cal(C) (overline(psi)(x))^T &= 
    cal(C) sum_(s=plus.minus) integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
      [
        a_s^dagger (vb(p)) overline(u)_s (vb(p))^T e^(i p dot x)
        + b_s (vb(p)) overline(v)_s (vb(p))^T e^(-i p dot x)
      ]
  $
注意到  $
    cal(C) overline(u)_s (vb(0))^T  = v_s (vb(0))\
    cal(C) overline(v)_s (vb(0))^T  = u_s (vb(0))
  $
等式两边同时Boost，我们有  $
    cal(C) overline(u)_s (vb(p))^T  = v_s (vb(p))\
    cal(C) overline(v)_s (vb(p))^T  = u_s (vb(p))
  $<eq:dirac_spinor_charge_conjugation>
由此我们得到  $
    psi^C (x) = sum_(s=plus.minus) integral dd(vb(p),3)/((2pi)^3 2 E_vb(p))
    [
      b_s (vb(p)) u_s (vb(p)) e^(-i p dot x)
      + a^dagger_s (vb(p)) v_s (vb(p)) e^(i p dot x)
    ]
  $
因此  $
    C^(-1) psi(x) C = xi^* psi^C (x)
  $
即电荷共轭变换使得旋量场 $psi(x)$  变为其电荷共轭场. 等式两边取Dirac共轭，我们得到  $
    C^(-1) overline(psi) (x) C = 
    xi [cal(C) overline(psi)^T (x)]^dagger gamma^0 = xi psi^T (x) cal(C)
  $
现在，我们可以考察标量双线性型：  $
    C^(-1) overline(psi) (x) psi(x) C &= 
    (C^(-1) overline(psi) (x) C) (C^(-1) psi(x) C) \ 
    &=
    xi xi^* psi^T (x) cal(C) cal(C) overline(psi)^T (x)\
    &=-psi^T (x)overline(psi)^T (x)\
    &= [overline(psi) (x) psi(x)]^T = overline(psi) (x) psi(x)
  $
其中第三步因为 $cal(C)^2 =-1$，第四步因为费米子反对易.

类似的，利用@eq:dirac_bilinear_C 我们可以得到 $"SPVAT"$ 型旋量双线性型的 $C$ 宇称为:

#figure(
  table(
    columns: (auto, auto, auto),
    align: center + horizon,
    inset: 10pt,
    stroke: none,
    table.hline(),
    table.header(
      [*记号*],
      [*双线性型*],
      [*C 宇称*],
    ),
    table.hline(),
    [$S$], 
    [$overline(psi) psi$],  [$1$],

    [$P$],
    [$overline(psi) i gamma^5 psi$],  [$1$],

    [$V^mu$], 
    [$overline(psi) gamma^mu psi$], 
    [$-1$],

    [$A^mu$], 
    [$overline(psi) gamma^mu gamma^5 psi$], 
   [$1$],

    [$T^(mu nu)$], 
    [$overline(psi) S^(mu nu) psi$], 
    [$-1$],
    table.hline(),
  ),
  caption: [Dirac 双线性型的C宇称。]
) <tab:C_parity>

下面考虑空间反演。沿用第一章的记号，以 $bf(P)$ 表示 Fock 空间上的宇称算符，记 $cal(P)x=(t,-vb(x))$。先分别以 $eta$ 和 $eta_b$ 表示粒子和反粒子的内禀宇称相位。由 @eq:fock-creation-discrete 及其厄米共轭，产生、湮灭算符满足
$
  bf(P)^(-1) a^dagger_s (vb(p)) bf(P) &= eta^* a^dagger_s (-vb(p)), &
  bf(P)^(-1) a_s (vb(p)) bf(P) &= eta a_s (-vb(p)), \
  bf(P)^(-1) b^dagger_s (vb(p)) bf(P) &= eta_b^* b^dagger_s (-vb(p)), &
  bf(P)^(-1) b_s (vb(p)) bf(P) &= eta_b b_s (-vb(p)).
$

要把变换后的模展开重新写成场算符，先考察动量反向时的旋量。由 @eq:dirac_static，静止旋量 $u_s (vb(0))$ 和 $v_s (vb(0))$ 分别是 $gamma^0$ 对应于 $+1$ 和 $-1$ 的本征矢。在 Weyl 基底中，$gamma^0$ 交换左右两个手征块，而标准 boost 在这两块上的快度符号相反。因此 $gamma^0 D(L(vb(p))) gamma^0 = D(L(-vb(p)))$。将此式作用于静止旋量，得到
$
  u_s (-vb(p)) = gamma^0 u_s (vb(p)), quad
  v_s (-vb(p)) = -gamma^0 v_s (vb(p)).
$
现在将产生、湮灭算符的变换代入 $psi(x)$，再把积分变量 $vb(p)$ 换为 $-vb(p)$。利用 $(cal(P)p) dot.c x = p dot.c (cal(P)x)$，得到
$
  bf(P)^(-1) psi(x) bf(P)
    &= gamma^0 sum_s integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p)))
      lr([ eta a_s (vb(p)) u_s (vb(p)) e^(-i p dot.c (cal(P)x))
        - eta_b^* b_s^dagger (vb(p)) v_s (vb(p)) e^(i p dot.c (cal(P)x)) ]).
$
与 $psi(cal(P)x)$ 的模展开比较，两项必须具有相同的系数。因此 $eta=-eta_b^*$，即 $eta eta_b=-1$。若取 $bf(P)^2=1$，两个内禀宇称均取实值，此时粒子与反粒子的内禀宇称相反。旋量场的变换律及其 Dirac 共轭为
$
  bf(P)^(-1) psi(x) bf(P) &= eta gamma^0 psi(cal(P)x), \
  bf(P)^(-1) overline(psi)(x) bf(P) &= eta^* overline(psi)(cal(P)x) gamma^0.
$ <eq:dirac-field-parity>

先考察标量双线性型。在两个场之间插入 $bf(P) bf(P)^(-1)$，利用 @eq:dirac-field-parity 得到
$
  bf(P)^(-1) [overline(psi)(x) psi(x)] bf(P)
    &= eta^* eta overline(psi)(cal(P)x) gamma^0 gamma^0 psi(cal(P)x) \
    &= overline(psi)(cal(P)x) psi(cal(P)x).
$
这里两场的次序始终相同，最后一步只用到 $abs(eta)^2=1$ 和 $(gamma^0)^2=1$。对于一般的双线性型，同一计算给出
$
  bf(P)^(-1) [overline(psi)(x) Gamma psi(x)] bf(P)
    = overline(psi)(cal(P)x) (gamma^0 Gamma gamma^0) psi(cal(P)x).
$
例如，由 $gamma^0$ 与 $gamma^5$ 的反对易关系，$gamma^0 (i gamma^5) gamma^0=-i gamma^5$，故赝标量在空间反演下变号。对于轴矢量的空间分量，$gamma^i$ 和 $gamma^5$ 分别贡献一个负号，故 $gamma^0 (gamma^i gamma^5) gamma^0=gamma^i gamma^5$。其余分量可逐一求得，结果见 @tab:P_parity。

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: center + horizon,
    inset: 8pt,
    stroke: none,
    table.hline(),
    table.header([*记号*], [*双线性型*], [*$P$ 偶分量*], [*$P$ 奇分量*]),
    table.hline(),
    [$S$], [$overline(psi) psi$], [$S$], [—],
    [$P$], [$overline(psi) i gamma^5 psi$], [—], [$P$],
    [$V^mu$], [$overline(psi) gamma^mu psi$], [$V^0$], [$V^i$],
    [$A^mu$], [$overline(psi) gamma^mu gamma^5 psi$], [$A^i$], [$A^0$],
    [$T^(mu nu)$], [$overline(psi) S^(mu nu) psi$], [$T^(i j)$], [$T^(0 i)$],
    table.hline(),
  ),
  caption: [Dirac 双线性型各分量的 $P$ 宇称。偶、奇分别表示空间反演后等于反演点 $cal(P)x$ 处同一分量的正、负值。],
) <tab:P_parity>

以守恒流 $j^mu=q overline(psi) gamma^mu psi$ 为例，电荷密度 $j^0$ 为 $P$ 偶，电流 $j^i$ 为 $P$ 奇。对变换后的电荷密度作全空间积分，并将 $vb(x)$ 换为 $-vb(x)$，即得 $bf(P)^(-1) Q bf(P)=Q$。这也与产生、湮灭算符的变换一致：空间反演保留粒子数与反粒子数，电荷共轭则将二者交换。

最后考虑时间反演，记 $cal(T)x=(-t,vb(x))$。时间反演保持能量，同时反转三动量和自旋。沿用 @eq:fock-creation-discrete 的相位约定，记 $h_s=(-1)^(1/2+s)$，因此 $h_(+1/2)=-1$，$h_(-1/2)=+1$。分别以 $zeta$ 和 $zeta_b$ 表示粒子与反粒子的时间反演相位，产生、湮灭算符满足
$
  bf(T)^(-1) a_s^dagger (vb(p)) bf(T) &= zeta h_s a_(-s)^dagger (-vb(p)), &
  bf(T)^(-1) a_s (vb(p)) bf(T) &= zeta^* h_s a_(-s) (-vb(p)), \
  bf(T)^(-1) b_s^dagger (vb(p)) bf(T) &= zeta_b h_s b_(-s)^dagger (-vb(p)), &
  bf(T)^(-1) b_s (vb(p)) bf(T) &= zeta_b^* h_s b_(-s) (-vb(p)).
$
由 @eq:time-antiunitary，$bf(T)$ 是反幺正算符。连续作两次时间反演时，第一次变换产生的相位在第二次变换中被复共轭，故 $zeta^* zeta=1$，而两次自旋翻转给出 $h_s h_(-s)=-1$。这就恢复了时间反演平方在自旋 $1/2$ 单粒子态上的负号。

现在将时间反演作用于场的模展开。先看粒子湮灭项，反线性要求同时对数值旋量和平面波取复共轭，因而
$
  bf(T)^(-1) [a_s (vb(p)) u_s (vb(p)) e^(-i p dot.c x)] bf(T)
    = zeta^* h_s a_(-s) (-vb(p)) u_s^* (vb(p)) e^(i p dot.c x).
$
在积分中作 $vb(p) -> -vb(p)$，并在求和中令 $s -> -s$。记 $tilde(p)=(E_(vb(p)),-vb(p))$，由 $tilde(p) dot.c x = -p dot.c (cal(T)x)$，平面波化为 $e^(-i p dot.c (cal(T)x))$。下面只需将系数 $h_(-s) u_(-s)^* (-vb(p))$ 写回原来的旋量基底。

沿用 $epsilon=i sigma_2$，在 Weyl 基底中取 $B_T=mat(-epsilon,0;0,-epsilon)$。由前文的静止旋量直接得到 $B_T u_+ (vb(0))=u_- (vb(0))$ 和 $B_T u_- (vb(0))=-u_+ (vb(0))$，对 $v_s$ 也有相同的关系。再由 $epsilon sigma_i epsilon^(-1)=-sigma_i^*$，标准 boost 满足 $B_T D(L(vb(p))) B_T^(-1)=D(L(-vb(p)))^*$。将静止系中的结果推广到任意动量，便有
$
  h_(-s) u_(-s)^* (-vb(p)) &= B_T u_s (vb(p)), \
  h_(-s) v_(-s)^* (-vb(p)) &= B_T v_s (vb(p)).
$<eq:dirac_spinor_time_reversal>
于是，变换后的粒子项和反粒子项分别为
$
  bf(T)^(-1) psi(x) bf(T)
    &= B_T sum_s integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p)))
       lr([ zeta^* a_s (vb(p)) u_s (vb(p)) e^(-i p dot.c (cal(T)x))
            + zeta_b b_s^dagger (vb(p)) v_s (vb(p)) e^(i p dot.c (cal(T)x)) ]).
$
与 $psi(cal(T)x)$ 比较，两个系数必须相同，故 $zeta_b=zeta^*$。由于 Weyl 基底中的 $gamma^0$ 为实矩阵，且与幺正矩阵 $B_T$ 对易，取 Dirac 共轭后得到第二式：
$
  bf(T)^(-1) psi(x) bf(T) &= zeta^* B_T psi(cal(T)x), \
  bf(T)^(-1) overline(psi)(x) bf(T) &= zeta overline(psi)(cal(T)x) B_T^(-1).
$ <eq:dirac-field-time-reversal>
再对第一式作一次时间反演，场所乘的矩阵为 $abs(zeta)^2 B_T^* B_T=-I_4$，与产生、湮灭算符的结果一致。

考察双线性型时，还须对两个场之间的数值矩阵 $Gamma$ 逐分量取复共轭。由 @eq:dirac-field-time-reversal，场的相位相消，留下
$
  bf(T)^(-1) [overline(psi)(x) Gamma psi(x)] bf(T)
    = overline(psi)(cal(T)x) (B_T^(-1) Gamma^* B_T) psi(cal(T)x).
$
例如，由 Weyl 基底中的显式矩阵可得 $B_T^(-1) (gamma^0)^* B_T=gamma^0$ 和 $B_T^(-1) (gamma^i)^* B_T=-gamma^i$。将它们代入 $gamma^5=i gamma^0 gamma^1 gamma^2 gamma^3$，三个空间矩阵产生的负号恰与 $i^*=-i$ 抵消，故 $B_T^(-1) (gamma^5)^* B_T=gamma^5$。赝标量中还含有一个 $i$，因而 $B_T^(-1) (i gamma^5)^* B_T=-i gamma^5$。同理，对张量双线性型还须将 $S^(mu nu)$ 定义中对易子前的 $i$ 取复共轭。五类双线性型的结果列于 @tab:T_parity。

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: center + horizon,
    inset: 8pt,
    stroke: none,
    table.hline(),
    table.header([*记号*], [*双线性型*], [*$T$ 偶分量*], [*$T$ 奇分量*]),
    table.hline(),
    [$S$], [$overline(psi) psi$], [$S$], [—],
    [$P$], [$overline(psi) i gamma^5 psi$], [—], [$P$],
    [$V^mu$], [$overline(psi) gamma^mu psi$], [$V^0$], [$V^i$],
    [$A^mu$], [$overline(psi) gamma^mu gamma^5 psi$], [$A^0$], [$A^i$],
    [$T^(mu nu)$], [$overline(psi) S^(mu nu) psi$], [$T^(0 i)$], [$T^(i j)$],
    table.hline(),
  ),
  caption: [Dirac 双线性型各分量的 $T$ 宇称。偶、奇分别表示变换后等于 $cal(T)x$ 处同一分量的正、负值。],
) <tab:T_parity>

对于守恒流 $j^mu=q overline(psi) gamma^mu psi$，时间反演保持电荷密度并反转电流方向，因此 $bf(T)^(-1) Q bf(T)=Q$。轴矢量的空间分量 $A^i$ 与自旋密度成正比，在空间反演下为偶，在时间反演下为奇，与自旋在两种变换下的行为一致。

== 自由矢量场(有质量)
本节我们考察有质量矢量场，其经典拉式量密度我们已经给出:
  $
    cal(L) = -1/4 F_(mu nu) F^(mu nu) + 1/2 m^2 A_mu A^mu,
  $

运动方程@eq:proca-eom 进一步要求  $
    partial_mu A^mu = 0
  $<eq:proca-gauge>
我们进一步假设 $A^mu (x)$ 满足实条件， 由此，我们要求其正则展开式满足  $
    A^(mu) (x) = 
    sum_(s=-1,0,1) 
    integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) 
    [
      e^(mu) (vb(p),s) a_(vb(p),s) e^(-i p dot.c x)
      + e^(mu *)(vb(p),s) a^dagger_(vb(p),s) e^(i p dot.c x)
    ]
  $
@eq:proca-gauge 要求展开式满足  $
    e^mu (vb(p),s) p_mu = 0\ 
  $<eq:proca-gauge-momentum>
我们这里将 $e^mu (vb(p),s)$ 称为极化矢量，而@eq:proca-gauge-momentum 称为四维横向条件. 对于 $k^mu =(m,vb(0))$,我们取  $
    e^mu (vb(0),+1) &= -1/sqrt(2) (0,1,i,0)\ 
    e^mu (vb(0), 0) &= (0,0,0,1)\
    e^mu (vb(0),-1) &= 1/sqrt(2) (0,1,-i,0)
  $
不难验证 $e^mu (vb(0),s)$ 满足归一化条件  $
    e_mu^* (vb(0),s') e^mu (vb(0),s) = -delta_(s s')
  $
以及完备性条件：  $
    sum_(s) e^mu (vb(0),s) e^(nu *)(vb(0),s) = -g^(mu nu) + (k^mu k^nu) / m^2
  $
经过Lorentz boost, 我们得到任意动量下的极化矢量  $
    e^mu (vb(p),s) = tensor(L,+mu,-nu) e^nu (vb(0),s)
  $
由此，我们得到任意极化矢量满足  $
    e^(mu) (vb(p),s) e_mu^* (vb(p),s') &= -delta_(s s')\
    sum_(s) e^mu (vb(p),s) e^(nu *)(vb(p),s) &= -g^(mu nu) + (p^mu p^nu) / m^2
  $
这里我们看到对于每个模式 $(vb(p),s)$, 极化矢量只有三个独立分量，以及我们矢量场只有 $A^mu $ 的三个独立分量. 

=== 正则形式
下面考虑正则量子化，首先我们将产生湮灭算符的正则对易关系写作  $
    [a_(vb(p),s), a^dagger_(vb(p'),s')] = (2pi)^3 2 E_(vb(p)) delta^(3)(vb(p)-vb(p')) delta_(s s')\ 
    [a_(vb(p),s), a_(vb(p'),s')] = [a^dagger_(vb(p),s), a^dagger_(vb(p'),s')] = 0\ 
  $
注意相空间只有 $vb(A),vb(Pi)$ 是正则独立变量，为此我们只要计算它们的关系.首先注意到  $
    Pi^i (x) = -F^(0 i) =-partial^0 A^i + partial^i A^0
  $
为了方面，引入  $
    K^i (vb(p),s) = E_vb(p) e^i (vb(p),s) - p^i e^0 (vb(p),s)
  $
于是  $
    Pi^i (x) = i sum_s integral (dd(vb(p),3))/((2pi)^3 2 E_vb(p)) [
      K^i (vb(p),s) a_(vb(p),s) e^(-i p dot.c x) - 
      K^(i *) (vb(p),s) a^dagger_(vb(p),s) e^(i p dot.c x)
    ]
  $
下面利用计算和式  $
    sum_s e^i (vb(p),s) K^(j *) (vb(p),s) = E_vb(p) sum_s e^i (vb(p),s) e^(j *)(vb(p),s) - 
    p^j sum_s e^i (vb(p),s) e^(0 *) (vb(p),s)= E_vb(p) delta^(i j)
  $
于是我们看到  $
    [A^i (t,vb(x)), Pi^j (t,vb(y))] & = - i delta^(i j) delta^(3)(vb(x)-vb(y))\
    [A^i (t,vb(x)), A^j (t,vb(y))] & = 0\ 
    [Pi^i (t,vb(x)), Pi^j (t,vb(y))] & = 0
  $
下面计算体系的哈密顿量。取 $A_mu$ 为正则场变量，则 $Pi^0=0$，而 $Pi^i=F_(0 i)=dot(A)_i-partial_i A_0$。将拉氏量密度中的时间分量与空间分量分开，作 Legendre 变换，得到
$
  cal(H)_"c" &= Pi^i dot(A)_i - cal(L) \
    &= frac(1,2) sum_i (Pi^i)^2 + frac(1,4) sum_(i,j) (F_(i j))^2
       + frac(m^2,2) sum_i (A_i)^2
       + Pi^i partial_i A_0 - frac(m^2,2) A_0^2 .
$
对空间积分中的 $Pi^i partial_i A_0$ 作分部积分，设无穷远处的边界项为零。此时对 $A_0$ 变分给出 $partial_i Pi^i + m^2 A_0=0$，这正是 Proca 方程的时间分量。由于 $m>0$，可解出 $A_0$ 并代回，得到
$
  H = integral dd(vb(x),3) lr([
    frac(1,2) sum_i (Pi^i)^2 + frac(1,4) sum_(i,j) (F_(i j))^2
    + frac(m^2,2) sum_i (A_i)^2 + frac(1,2m^2) (partial_i Pi^i)^2
  ]).
$ <eq:proca-reduced-hamiltonian>
最后一项来自消去 $A_0$，四项均为非负。下面沿用标量场的做法，把场与动量的模展开代入此式，分别考察含两个湮灭算符和含一个产生、一个湮灭算符的项。

为看清各项的极化因子，记 $vb(e)_s$ 为 $e^i (vb(p),s)$ 构成的三维列向量，空间内积取欧氏内积。四维横向条件给出 $e^0 (vb(p),s)
=vb(p)^T vb(e)_s (1\/E_(vb(p)))$。引入实对称矩阵
$
  M = I_3 - (vb(p) vb(p)^T)/E_(vb(p))^2, quad
  M^(-1) = I_3 + (vb(p) vb(p)^T)/m^2 .
$
于是前面定义的动量系数满足 $vb(K)_s=E_(vb(p)) M vb(e)_s$。极化矢量的四维归一化也可以用同一个矩阵表示：
$
  vb(e)_r^dagger M vb(e)_s
    = vb(e)_r^dagger vb(e)_s - e^(0 *) (vb(p),r) e^0 (vb(p),s)
    = delta_(r s).
$
在 @eq:proca-reduced-hamiltonian 中，$Pi^i$ 的平方与散度平方合起来，在空间 Fourier 展开中给出矩阵 $M^(-1)$。同样，$F_(i j)$ 的平方给出 $vb(p)^2 I_3-vb(p)vb(p)^T$，加上质量项的 $m^2 I_3$，便得到 $E_(vb(p))^2 M$。这两个矩阵在 $vb(p) -> -vb(p)$ 下都不变。

先看 $a a$ 项。空间积分给出 $(2pi)^3 delta^(3) (vb(p)+vb(q))$。令 $vb(q)=-vb(p)$，并用撇号表示在 $(-vb(p),r)$ 取值的极化系数。略去公共因子后，动量项与场项之和为
$
  -vb(K)_s^T M^(-1) vb(K)'_r + E_(vb(p))^2 vb(e)_s^T M vb(e)'_r = 0 .
$
第一项的负号来自两个湮灭项各自所带的 $i$，等号则来自 $vb(K)=E_(vb(p)) M vb(e)$。取厄米共轭可知 $a^dagger a^dagger$ 项也消失。对于 $a^dagger a$ 项，空间积分要求 $vb(q)=vb(p)$，动量项的系数变为 $(-i)i=1$，于是两个贡献相加：
$
  vb(K)_r^dagger M^(-1) vb(K)_s + E_(vb(p))^2 vb(e)_r^dagger M vb(e)_s
     = 2 E_(vb(p))^2 delta_(r s).
$
$a a^dagger$ 项给出相同的系数。将哈密顿量中的 $1/2$ 与一次动量积分留下的 $1/(2 E_(vb(p)))$ 一并计入，得到
$
  H = frac(1,2) sum_s integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) E_(vb(p))
    lr([ a^dagger_(vb(p),s) a_(vb(p),s) + a_(vb(p),s) a^dagger_(vb(p),s) ]).
$
用玻色对易关系将产生算符移到左侧，每种极化的每个独立动量模式都贡献零点能 $E_(vb(p))/2$。与标量场一样，取真空能为零，正规排序后的结果为
$
  :H: = sum_(s=-1,0,1) integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) E_(vb(p))
    a^dagger_(vb(p),s) a_(vb(p),s).
$ <eq:proca-normal-hamiltonian>
因此 $a^dagger_(vb(p),s)$ 每产生一个动量为 $vb(p)$ 的矢量粒子，体系的能量就增加 $E_(vb(p))$，三个物理极化的能量相同。


=== 传播子
下面我们考虑矢量场的Wightman函数  $
    G^(+ mu nu) (x,y) = braket(0,A^mu (x) A^nu (y),0) & = sum_s 
    integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) e^mu (vb(p),s) e^(nu *)(vb(p),s) e^(-i p dot.c (x-y))\  
    &= integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) (-g^(mu nu) + (p^mu p^nu)/m^2) e^(-i p dot.c (x-y))\
  $
类似的，我们有  $
    G^(- mu nu) (x,y) =  braket(0,A^mu (y) A^nu (x),0)
    =integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) (-g^(mu nu) + (p^mu p^nu)/m^2) e^(+i p dot.c (x-y))\
  $
下面我们得到Feynman传播子  $
    D^(mu nu)_(F,V) (x,y) &=  braket(0,bf(T) A^mu (x) A^nu (y),0)  = 
    theta(x^0-y^0) G^(+ mu nu) (x,y) + theta(y^0-x^0) G^(- mu nu) (x,y) \
    &=-g^(mu nu) D_F (x,y) \ 
    &+ integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) (p^mu p^nu)/m^2 
    [theta(x^0-y^0) e^(-i p dot.c (x-y)) + theta(y^0-x^0) e^(+i p dot.c (x-y))] \
  $
记 $z=x-y$，$t=z^0$，$E=E_(vb(p))$。将两个质壳极点处的四动量记为
$
  p_+^mu = (E,vb(p)), quad p_-^mu = (-E,vb(p)).
$
在含 $theta(-t)$ 的一项中作 $vb(p) -> -vb(p)$。此时原来的正能量四动量
变为 $(E,-vb(p))=-p_-$，故两个动量因子的负号相消。于是
$
  f_1^(mu nu) (z)
  &= integral dd(vb(p),3)/((2pi)^3 2 E)
     (p_+^mu p_+^nu)/m^2
     [theta(t) e^(-i p_+ dot.c z) + theta(-t) e^(i p_+ dot.c z)] \
  &= integral dd(vb(p),3)/((2pi)^3 2 E)
     e^(i vb(p) dot.c vb(z))/m^2
     [theta(t) p_+^mu p_+^nu e^(-i E t)
      + theta(-t) p_-^mu p_-^nu e^(i E t)].
$

利用阶跃函数的积分表示，
$
  theta(t) e^(-i E t)
    &= integral dd(p^0)/(2pi) (i e^(-i p^0 t))/(p^0-E+i epsilon), \
  theta(-t) e^(i E t)
    &= integral dd(p^0)/(2pi) (-i e^(-i p^0 t))/(p^0+E-i epsilon).
$
代回上式，令 $p^mu=(p^0,vb(p))$，得到
$
  f_1^(mu nu) (z)
  = integral dd(p,4)/((2pi)^4) (i e^(-i p dot.c z))/(2 E m^2)
    lr([ (p_+^mu p_+^nu)/(p^0-E+i epsilon)
       - (p_-^mu p_-^nu)/(p^0+E-i epsilon) ]).
$

在 $epsilon -> 0^+$ 的意义下通分。先将分子按指标写开：
$
  N^(mu nu)
    &:= ((p^0+E) p_+^mu p_+^nu - (p^0-E) p_-^mu p_-^nu)/(2 E), \
  N^(i j)
    &= ((p^0+E) p^i p^j - (p^0-E) p^i p^j)/(2 E)
     = p^i p^j, \
  N^(0 i) = N^(i 0)
    &= ((p^0+E) E p^i + (p^0-E) E p^i)/(2 E)
     = p^0 p^i, \
  N^(0 0)
    &= ((p^0+E) E^2 - (p^0-E) E^2)/(2 E)
     = E^2 = (p^0)^2 - (p^2-m^2).
$
因此
$
  N^(mu nu) = p^mu p^nu - g^(mu 0) g^(nu 0) (p^2-m^2).
$
将四个分量合并，并利用 Fourier 积分
$integral dd(p,4)/((2pi)^4) e^(-i p dot.c z)=delta^(4) (z)$，得到
$
  f_1^(mu nu) (z)
    &= integral dd(p,4)/((2pi)^4)
       (i e^(-i p dot.c z))/m^2
       (p^mu p^nu - g^(mu 0) g^(nu 0) (p^2-m^2))/(p^2-m^2+i epsilon) \
    &= integral dd(p,4)/((2pi)^4)
       (p^mu p^nu)/m^2
       (i e^(-i p dot.c z))/(p^2-m^2+i epsilon)
       - i/m^2 g^(mu 0) g^(nu 0) delta^(4) (z).
$
因此，我们得到  $
     D^(mu nu)_(F,V) (x,y) &=integral dd(p,4)/((2pi)^4) 
     (i (-g^(mu nu) + (p^mu p^nu)\/m^2))/(p^2-m^2+i epsilon) e^(-i p dot.c (x-y)) 
    - i / m^2 g^(mu 0) g^(nu 0) delta^(4) (x-y).
  $ <eq:proca-time-ordered-propagator>
第二项是普通时间排序产生的非协变_接触项_。在 @prob:proca-source-contact 中，我们将验证它在外源耦合的二阶振幅中如何抵消。
  

=== 离散变换

沿用第一章的正则自旋基底，记 $cal(P)x=(t,-vb(x))$、$cal(T)x=(-t,vb(x))$，并记 $tilde(p)=(E_(vb(p)),-vb(p))$。空间反演和时间反演都使三动量反向，时间反演还使自旋投影反号。在 @eq:fock-creation-discrete 中取自旋为 $1$，令 $h_s=(-1)^(1+s)$，即 $h_(+1)=h_(-1)=1$、$h_0=-1$。于是产生、湮灭算符满足
$
  bf(P)^(-1) a^dagger_(vb(p),s) bf(P) &= eta^* a^dagger_(-vb(p),s), &
  bf(P)^(-1) a_(vb(p),s) bf(P) &= eta a_(-vb(p),s), \
  bf(T)^(-1) a^dagger_(vb(p),s) bf(T) &= zeta h_s a^dagger_(-vb(p),-s), &
  bf(T)^(-1) a_(vb(p),s) bf(T) &= zeta^* h_s a_(-vb(p),-s).
$
这里 $eta$ 和 $zeta$ 为单位模相位。连续作两次时间反演，给出 $zeta^* zeta h_s h_(-s)=1$，与整数自旋单粒子态上 $bf(T)^2=1$ 一致。

先看空间反演。静止极化矢量的时间分量为零，故 $cal(P)e(vb(0),s)=-e(vb(0),s)$。对于本节采用的无旋转标准 boost，有 $L(tilde(p))=cal(P) L(p) cal(P)$，从而
$
  e^mu (-vb(p),s) = -tensor(cal(P),+mu,-nu) e^nu (vb(p),s).
$
在场展开中作 $vb(p) -> -vb(p)$，利用 $tilde(p) dot.c x=p dot.c (cal(P)x)$，湮灭项的极化系数变为 $-eta tensor(cal(P),+mu,-nu) e^nu (vb(p),s)$，产生项则带有 $-eta^*$。要求变换后的场仍由同一个厄米场 $A^mu$ 表示，两项的系数必须相同，即 $eta=eta^*=plus.minus 1$。因此
$
  bf(P)^(-1) A^mu (x) bf(P)
    = -eta tensor(cal(P),+mu,-nu) A^nu (cal(P)x).
$ <eq:proca-field-parity>
对于通常的极矢量场，取 $eta=-1$。于是 $A^0$ 在空间反演下为偶，$A^i$ 为奇。这个选择也说明，由空间分量在静止系中产生的自旋 $1$ 粒子具有负内禀宇称。

再看时间反演。由 @eq:time-antiunitary，$bf(T)$ 同时对极化矢量和平面波取复共轭。对本节的静止极化基，直接取共轭便有
$
  e^(mu *) (vb(0),-1) &= -e^mu (vb(0),+1), &
  e^(mu *) (vb(0),0) &= e^mu (vb(0),0).
$
所以对三个 $s$ 都有 $h_(-s) e^(mu *) (vb(0),-s)=-e^mu (vb(0),s)$。特别地，$s=0$ 的极化矢量为实，其负号来自 $h_0$。由于四矢量表示中的 boost 矩阵为实，结合上面的动量反向关系，得到
$
  h_(-s) e^(mu *) (-vb(p),-s)
    = -e^mu (-vb(p),s)
    = tensor(cal(P),+mu,-nu) e^nu (vb(p),s).
$
为看清坐标如何变换，考察模展开中的湮灭项：
$
  bf(T)^(-1) [e^mu (vb(p),s) a_(vb(p),s) e^(-i p dot.c x)] bf(T)
    = zeta^* h_s e^(mu *) (vb(p),s) a_(-vb(p),-s) e^(i p dot.c x).
$
将积分变量 $vb(p)$ 换成 $-vb(p)$，并在极化求和中令 $s -> -s$。此时 $e^(i tilde(p) dot.c x)=e^(-i p dot.c (cal(T)x))$。湮灭项与产生项的共同矩阵均为 $cal(P)="diag" (1,-1,-1,-1)$，两项所乘的相位分别为 $zeta^*$ 和 $zeta$。对单一厄米场同样要求 $zeta=zeta^*=plus.minus 1$，故
$
  bf(T)^(-1) A^mu (x) bf(T)
    = zeta tensor(cal(P),+mu,-nu) A^nu (cal(T)x).
$ <eq:proca-field-time-reversal>
选取与四矢量电流 $j^mu$ 相同的时间反演性质，即 $zeta=+1$。将 @eq:proca-field-parity 和 @eq:proca-field-time-reversal 按分量写出，便有
$
  bf(P)^(-1) A^0 (t,vb(x)) bf(P) &= A^0 (t,-vb(x)), &
  bf(P)^(-1) A^i (t,vb(x)) bf(P) &= -A^i (t,-vb(x)), \
  bf(T)^(-1) A^0 (t,vb(x)) bf(T) &= A^0 (-t,vb(x)), &
  bf(T)^(-1) A^i (t,vb(x)) bf(T) &= -A^i (-t,vb(x)).
$
两种变换引起的分量符号相同，反演的坐标各异。连续施加两者，空间分量的两个负号相消，因而 $(bf(P)bf(T))^(-1) A^mu (x) (bf(P)bf(T))=A^mu (-x)$。这也使耦合 $A^mu j_mu$ 在 $P$、$T$ 下都按标量变换。



== CPT定理
本节我们考虑场算符在连续的三类离散变换的结果，我们引入CPT变换：
  $
    Theta=C bf(P) bf(T)
  $
注意 $Theta$ 是反线性反幺正算符. 将其分别作用到标量场，矢量场(或者由标量场导数生成的矢量场)
$
  Theta^(-1) phi(x) Theta &= xi eta zeta phi^dagger (-x), \
  Theta^(-1) phi_mu (x) Theta &= -xi eta zeta phi_mu^dagger (-x), \
  Theta^(-1) psi(x) Theta &= xi eta zeta gamma^5 psi^* (-x).
$
下面我们假设我们允许相位的选取满足  $
    xi eta zeta =1
  $
则对于任意任意一组标量场，矢量场构成的 $n-$ 型张量场 $phi_(mu_1 dots.c mu_n) (x)$，我们就有  $
    Theta^(-1) phi_(mu_1 dots.c mu_n) (x) Theta &= (-1)^n  phi_mu^dagger (-x)
  $<eq:CPT_tensor>
下面考虑Dirac双线性型的CPT变换  $
    Theta^(-1) [overline(psi)_1 (x) Gamma psi_2 (x)] Theta &=
   ( Theta^(-1) overline(psi)_1 (x) Theta) 
   (Theta^(-1) Gamma Theta) 
   (Theta^(-1) psi_2 (x) Theta) \
   &= psi_1^T (-x) gamma^5 beta Gamma^* gamma^5 psi_2^* (-x) \
   &= [overline(psi_1) (-x) gamma^5 Gamma gamma^5 psi_2 (-x)]^dagger.
      $
最后一个等式交换费米子场顺序和 $beta,gamma^5$.如果 $M$ 是 $n-$ 秩Lorentz张量，则按照 $gamma^5$ 的性质，我们得到  $
    gamma^5 Gamma gamma^5  = (-1)^n M
  $
由此Dirac 双线型也按 @eq:CPT_tensor 变换。另一方面，进入相互作用密度的场算符总是有偶数个张量指标，因此我们得到  $
    Theta^(-1) cal(H)_I (x) Theta = cal(H)_I (-x)
  $
进一步，相互作用 $V = integral  dd(vb(x),3) cal(H)_I (x) $,则有  $
    Theta^(-1) V Theta = V
  $
由此我们验证了CPT定理：任何局域、洛伦兹协变的量子场论都具有CPT不变性.

CPT 不变性对不稳定粒子有一个可以直接检验的推论。设在 $t=0$ 制备一个静止的不稳定粒子，其归一化初态记为 $ket(a)$。再以相同方式考虑它的 CPT 共轭态 $ket(overline(a))=Theta ket(a)$。要比较二者的寿命，可以先问：经过同一段时间，粒子和反粒子各以多大的概率仍处于各自的初态？

记完整哈密顿量生成的时间演化为 $U(t)=e^(-i H t)$，则粒子的存活振幅为 $cal(A)_a (t)=braket(a,U(t),a)$。由 CPT 不变性，$Theta^(-1) H Theta=H$，而 $Theta$ 的反线性使 $i$ 变为 $-i$，因此
$
  Theta^(-1) U(t) Theta = e^(i H t) = U^dagger (t).
$
现在计算反粒子的存活振幅。利用反幺正算符的内积性质，把 $Theta$ 从初末态移到演化算符上，矩阵元随之取复共轭，得到
$
  cal(A)_(overline(a)) (t)
    &= braket(overline(a),U(t),overline(a)) \
    &= [braket(a,Theta^(-1) U(t) Theta,a)]^*
     = [braket(a,U^dagger (t),a)]^*
     = cal(A)_a (t).
$
最后一步用到了初态和末态都是 $ket(a)$。取模平方可见，粒子与反粒子的存活概率具有相同的时间依赖。回顾第一章对共振宽度的讨论，在静止系的指数衰减区间，两条衰减曲线分别写成 $e^(-Gamma_a t)$ 和 $e^(-Gamma_(overline(a)) t)$。比较指数，并利用 $tau=1/Gamma$，便有
$
  Gamma_a = Gamma_(overline(a)), quad tau_a = tau_(overline(a)).
$ <eq:cpt-particle-lifetime>

这里相等的是总衰变宽度。若实验只记录某个末态 $ket(f)$，同样的推导给出 $braket(f,U(t),a)=braket(Theta a,U(t),Theta f)$。右边描述的是共轭末态 $Theta ket(f)$ 演化到反粒子态 $ket(overline(a))$ 的逆过程。因此，粒子和反粒子可以有不同的共轭分道衰变率，而对所有衰变道求和后，二者的总宽度相等。

== Maxwell场
本节我们尝试对无质量矢量场，即Maxwell场量子化.其经典拉式量密度为  $
    cal(L) = -1/4 F_(mu nu) F^(mu nu)
  $
我们已经验证，其属于第一类_约束_，存在规范对称性.一般地，我们可以考虑两类规范，首先是Coulomb规范：
  $
    A^0 = 0, div (vb(A)) = 0
  $
但是其显式破坏了洛伦兹协变性。另一类是Lorentz规范：
  $
    partial_mu A^mu = 0
  $
但是其在量子化后仍然存在规范自由度。为此，我们引入一个新方法，考虑 $R_xi$ 规范固定项：
  $
    cal(L) = -1/4 F_(mu nu) F^(mu nu) - 1/(2 xi) (partial_mu A^mu)^2
  $<eq:Maxwell-Lagrangian-Rxi>
因此，共轭动量为
$
  Pi^mu &= pdv(cal(L), dot(A)_mu) \
        &= -F^(0 mu) - 1/xi g^(0 mu) partial_nu A^nu.
$
分别取时间分量和空间分量，得到
$
  Pi^0 &= -1/xi (dot(A)^0 + partial_i A^i), \
  Pi^i &= -F^(0 i) = F_(0 i).
$
对于有限且非零的 $xi$，第一式可以反解为
$dot(A)^0 = -xi Pi^0 - partial_i A^i$。
由此可见，加入规范固定项后，原先的初级约束 $Pi^0=0$ 随之解除。

现在，体系的运动方程为  $
    partial_mu F^(mu nu) + 1/xi partial^nu (partial_mu A^mu) = 0
  $<eq:Maxwell-eom-Rxi1>
即  $
    partial^2 A^mu - (1-1/xi)partial^mu (partial_nu A^nu) = 0
   $<eq:Maxwell-eom-Rxi2>
为了方便，我们取 $xi=1$,我们将该条件称为_Feynman规范_。此时拉式量等价于
  $
    cal(L) &= -1/4 F_(mu nu) F^(mu nu) - 1/2 (partial_mu A^mu)^2\
    &=-1/2 partial_mu A_nu partial^mu A^nu +1/2 (partial_nu A_mu) partial^mu A^nu - 1/2 (partial_mu A^mu)^2\
    &=-1/2 (partial_mu A_nu) (partial^mu A^nu) 
    +1/2 partial_mu (A_nu partial^nu A^mu - A^mu partial_nu A^nu) \
  $<eq:Maxwell-Lagrangian-Feynman>
上式最后一个时全散度项，可以略去.

此时运动方程为
  $
      partial^2 A^mu = 0 
  $
它的解正是自由波动方程  $
    A^mu (x) = sum_(lambda=0)^3 integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p)))
    [
      e^mu (vb(p),lambda) a_(vb(p),lambda) e^(-i p dot.c x)
      + e^(mu *)(vb(p),lambda) a^dagger_(vb(p),lambda) e^(i p dot.c x)
    ]
  $<eq:Maxwell-field-expansion>
注意我们在 $R_xi$ 规范中将Maxwell场的自由度释放到 $4$,因此我们已经允许 $4$ 个极化态. 在静止系，取 $k^mu = 
(omega,0,0,omega)$,则我们引入极化矢量  $
    e^mu (vb(k),0) &= (1,0,0,0)\ 
    e^mu (vb(k),1) &= -1/sqrt(2)(0,1,i,0)\ 
    e^mu (vb(k),2) &= 1/sqrt(2) (0,1,-i,0)\ 
    e^mu (vb(k),3) &=  (0,0,0,1)
  $
进一步，对于一般的动量 $vb(p)$,我们取类时方向为  $
    n^mu = (1,0,0,0)
  $
而纵向极化矢量为动量的空间方向：
  $
    e^mu (vb(p),3) = (p^mu - (p dot.c n) n^mu)/(p dot.c n) = 
    (0,hat(vb(p)))
  $
而横向极化矢量仍由空间基 ${hat(vb(e))_1,hat(vb(e)_2),hat(vb(p))}$ 构成，其中 $hat(vb(e))_1,hat(vb(e)_2)$ 便可如静止系那样定义. 

由此不难验证计划矢量满足  $
    e_mu (vb(p),lambda) e^(mu *)(vb(p),lambda') = g_(lambda lambda')
  $
以及  $
    sum_(lambda lambda') 
    g_(lambda lambda') 
     e^(mu) (vb(p),lambda) e^(nu *)(vb(p),lambda') = g^(mu nu)
  $
进一步，我们得到横向极化矢量满足  $
    sum_(lambda=1,2)  e^(mu) (vb(p),lambda) e^(nu *)(vb(p),lambda) 
    &= -g^(mu nu) + n^mu n^nu -e^(mu) (vb(p),3) e^(nu )(vb(p),3)\
    &= -g^(mu nu) + (p^mu n^nu + p^nu n^mu)/(p dot.c n) - (p^mu p^nu)/(p dot.c n)^2
  $
注意到  $
    p_mu sum_(lambda=1,2)  e^(mu) (vb(p),lambda) e^(nu *)(vb(p),lambda)  equiv 0
  $
因此我们实际有  $
    p^mu e_mu (vb(p),lambda = 1,2) = 0
  $
这也是我们将它们称为横向极化矢量的原因.

=== 正则形式
注意到极化矢量的特别关系，我们把@eq:Maxwell-field-expansion 中产生湮灭算符的正则对易关系写作  $
    [a_(vb(p),lambda),a^dagger_(vb(q),lambda')] = 
    -g_(lambda lambda') (2pi)^3 2 E_(vb(p)) delta^(3) (vb(p)-vb(q))\ 
    [a_(vb(p),lambda),a_(vb(q),lambda')] = 
    [a^dagger_(vb(p),lambda),a^dagger_(vb(q),lambda')] = 0
  $
@eq:Maxwell-Lagrangian-Feynman 给出Feynman规范下共轭动量为  $
    pi_mu = - partial_0 A_mu
  $
由此，场算符正则对易满足  $
    [A^mu (t,vb(x)), pi_nu (t,vb(y))] &= 
   sum_(lambda lambda') integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) 
   dd(vb(q),3)/((2pi)^3 2 E_(vb(q))) \
   & times
   [[
    e^mu (vb(p),lambda) a_(vb(p),lambda) e^(-i p dot.c x)
    + e^(mu *)(vb(p),lambda) a^dagger_(vb(p),lambda) e^(i p dot.c x) ],\  
    &[
      i E_(vb(p)) e_nu (vb(q),lambda') a_(vb(q),lambda') e^(-i q dot.c y)
      - i E_(vb(p)) e^*_(nu)(vb(q),lambda') a^dagger_(vb(q),lambda') e^(i q dot.c y) ]]\
  &= i tensor(delta,+mu,-nu) delta^(3) (vb(x)-vb(y))
  $
类似的，我们有  $
    [A^mu (t,vb(x)), A^nu (t,vb(y))] = 0, quad
    [pi_mu (t,vb(x)), pi_nu (t,vb(y))] = 0
  $
下面我们考虑体系的哈密顿量密度  $
    cal(H) &= pi_mu dot(A)^mu - cal(L) =
    - dot(A)_mu dot(A)^mu -[
      -1/2 dot(A)_mu dot(A)^mu + 1/2 (partial_i A_mu) (partial_i A^mu) ]\
    &=-1/2 dot(A)_mu dot(A)^mu - 1/2 (partial_i A_mu) (partial_i A^mu)
  $
由此得到哈密顿量为  $
    H &= integral dd(vb(x),3) cal(H)  = sum_(lambda lambda')
    integral dd(vb(x),3) integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) 
     integral dd(vb(q),3)/((2pi)^3 2 E_(vb(q))) \ 
     & times (-1/2) [ 
      (-i E_vb(p)+ i p_j) e^mu (vb(p),lambda) a_(vb(p),lambda) e^(-i p dot.c x)
      + (i E_vb(p) - i p_j) e^(mu *)(vb(p),lambda) a^dagger_(vb(p),lambda) e^(i p dot.c x) ]\
     & times [
      (-i E_vb(p)+ i q_j)  e_mu (vb(q),lambda') a_(vb(q),lambda') e^(-i q dot.c x)
      + (i E_vb(p) - i q_j) e^*_(mu)(vb(q),lambda') a^dagger_(vb(q),lambda') e^(i q dot.c x) ]\
  $
不难发现 $a a,a^dagger a^dagger$ 的贡献都是 $0$， 于是我们有  $
    H &=   sum_(lambda lambda') integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) 1/(2 E_(vb(p)))\ 
    & times (-1/2)(2 E_vb(p)^2)
    [
         e^(mu *)(vb(p),lambda)  e_mu (vb(p),lambda') a^dagger_(vb(p),lambda) a_(vb(p),lambda')
        + 
          e^mu (vb(p),lambda) e^*_(mu)(vb(p),lambda') a_(vb(p),lambda) a^dagger_(vb(p),lambda') 
    ]\ 
    &= sum_(lambda lambda') integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) 
    (-g_(lambda lambda')) E_(vb(p))
     a^dagger_(vb(p),lambda) a_(vb(p),lambda') + (2pi)^3  delta^3 (vb(0)) integral dd(vb(p),3)/((2pi)^3)  (2 E_vb(p))
  $
其中第二项是真空能.
  
注意此时哈密顿描述了两个冗余的自由度，为了限制到物理自由度，我们引入Gupta-Bleuler条件：
  $
    partial_mu A^(mu) (x) ket("phys") = 0
  $
而注意到  $
    partial_mu A^(mu +) &= 
    sum_(lambda=0)^3 integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) 
    (-i p_mu) e^(mu) (vb(p),lambda) a_(vb(p),lambda) e^(-i p dot.c x)\
    &=integral dd(vb(p),3) (-i e^(-i p dot.c x))/((2pi)^3 2 E_(vb(p))) 
    E_vb(p) (a_(vb(p),0) - a_(vb(p),3)) 
  $ 
这里我们利用了  $
    p^mu e_mu (vb(p),0) = E_vb(p)\ 
    p_mu e^mu (vb(p),3) = -E_vb(p)
  $
因此Gupta-Bleuler条件要求物理态满足  $
    (a_(vb(p),0) - a_(vb(p),3)) ket("phys") = 0
  $
因此当 $H$ 限制到物理态时，其实际可以写作  $
    :H: = sum_(lambda = 1,2) integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) 
    E_vb(p) a^dagger_(vb(p),lambda) a_(vb(p),lambda)
  $
这正是我们期望Maxwell场给出的两个横向自由度贡献的哈密顿量.
  

=== 传播子
我们首先考虑Wightman函数  $
   G^(+ mu nu) (x,y) braket(0,A^mu (x) A^nu (y),0) &= 
    sum_(lambda lambda') integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p)))
    integral dd(vb(q),3)/((2pi)^3 2 E_(vb(q))) \
    & times e^(mu) (vb(p),lambda) e^(nu *) (vb(q),lambda') 
   braket(0,[ a_(vb(p),lambda) a^dagger_(vb(q),lambda') ],0)
    e^(-i p dot.c x) e^(i q dot.c y) \
    &=-g^(mu nu) integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) e^(-i p dot.c (x-y)) \
  $
类似的，我们有  $
    G^(plus.minus mu nu) (x,y) = -g^(mu nu) 
    integral dd(vb(p),3)/((2pi)^3 2 E_(vb(p))) e^(minus.plus i p dot.c (x-y)) \
  $
进一步不难得到Maxwell场的Feynman传播子  $
    D^(mu nu)_(F) (x,y) = 
    integral dd(vb(p),4)/((2pi)^4) (-i g^(mu nu) )/(p^2+i epsilon) e^(-i p dot.c (x-y))
  $

  



== 练习

#exercise()[
  证明@eq:gamma5_def - @eq:gamma5_tensor.
]

#exercise()[
  证明@eq:dirac_spinor_charge_conjugation.
]

#exercise()[
  证明@eq:dirac_spinor_time_reversal.
]

== 习题

#problem(title: "Pauli不变性", label: <prob:Lambda_metric>)[
证明：@eq:Lambda_metric
+ 利用 Pauli 矩阵的性质, 验证
  $
      1/2 tr [overline(sigma)^mu sigma_nu]
      = tensor(delta,+mu,-nu).
  $
  进一步, 利用 $overline(sigma)^mu$ 构成 $2 times 2$
  复矩阵空间的一组完备基底, 证明任意矩阵
  $X in "Mat" (2, CC)$ 均可以展开为
  $
      X = 1/2 tr [X sigma_rho] overline(sigma)^rho.
  $

+ 利用上一步得到的完备性关系以及矩阵迹的循环性质, 证明
  $
      M^dagger overline(sigma)^mu M
      = tensor(Lambda,+mu,-rho) overline(sigma)^rho.
  $<prob:Lambda_sigma>

+ 考虑任意实协变四矢量 $k_mu$, 并定义矩阵
  $
      X = k_mu overline(sigma)^mu.
  $
  将该矩阵的各个分量显式写出, 直接计算其行列式, 证明
  $
      det X = g^(mu nu) k_mu k_nu.
  $

+ 由于 $M in S L (2, CC)$, 我们有
  $det M = det (M^dagger) = 1$.
  利用行列式的乘法性质, 证明
  $
      det (M^dagger X M) = det X.
  $
  进一步, 利用第 2 步的结果, 将矩阵 $M^dagger X M$ 写作
  $
      M^dagger X M
      = k_mu tensor(Lambda,+mu,-rho) overline(sigma)^rho.
  $
  结合第 3 步的结果, 证明
  $
      tensor(Lambda,+mu,-rho)
      tensor(Lambda,+nu,-sigma)
      g^(rho sigma) k_mu k_nu
      = g^(mu nu) k_mu k_nu.
  $

+ 注意到上述等式对于任意实协变四矢量 $k_mu$ 均成立,
  且等式两侧二次型的系数均关于 $mu, nu$ 对称, 证明
  $
      tensor(Lambda,+mu,-rho)
      tensor(Lambda,+nu,-sigma)
      g^(rho sigma) = g^(mu nu).
  $
  由此说明, 我们从 Weyl 旋量表示所构造的矢量变换
  确实满足 Lorentz 变换所要求的度规不变性.
]



#problem(title: "Lorentz 群表示中的不变张量", label: <prob:invariant_tensors>)[

+ *旋量度规.*

  考虑任意 $M in S L (2, CC)$, 以及此前定义的旋量度规
  $
      epsilon^(a b) = mat(0, 1; -1, 0),
      quad
      epsilon_(a b) = mat(0, -1; 1, 0).
  $
  利用 $det M = 1$, 通过直接的矩阵乘法证明
  $
      M epsilon M^T = epsilon,
      quad
      M^T epsilon M = epsilon.
  $
  进一步, 将上述关系写作旋量指标的形式, 证明
  $
      M_a^c M_b^d epsilon_(c d) = epsilon_(a b).
  $
  类似地, 对于带点旋量指标, 我们有
  $
      (M^*)_(dot(a))^(dot(c))
      (M^*)_(dot(b))^(dot(d))
      epsilon_(dot(c) dot(d))
      = epsilon_(dot(a) dot(b)).
  $
  由此说明旋量度规是 Lorentz 群旋量表示中的不变张量.

  进一步思考, 为什么旋量度规是反对称的,
  而不是类似于 Minkowski 度规的对称张量?
  提示: 考虑如下张量积表示的分解
  $
      (1\/2, 0) times.o (1\/2, 0)
      = (0, 0) plus.o (1, 0).
  $

+ *Minkowski 度规.*

  利用上一习题中得到的结果
  $
      tensor(Lambda,+mu,-rho)
      tensor(Lambda,+nu,-sigma)
      g^(rho sigma) = g^(mu nu),
  $
  说明 $g^(mu nu)$ 是 Lorentz 四矢量表示中的不变张量.

  进一步, 证明其逆度规同样满足
  $
      g_(mu nu)
      tensor(Lambda,+mu,-rho)
      tensor(Lambda,+nu,-sigma)
      = g_(rho sigma).
  $
  考虑两个四矢量表示的张量积
  $
      (1\/2, 1\/2) times.o (1\/2, 1\/2)
      = (0, 0) plus.o (1, 0)
      plus.o (0, 1) plus.o (1, 1).
  $
  说明上述各个不可约表示分别对应于二阶 Lorentz 张量的
  哪些分量, 并指出 Minkowski 度规所对应的不可约表示.

+ *连接旋量指标与矢量指标的不变张量.*

  回顾此前定义的 Lorentz 变换矩阵
  $
      tensor(Lambda,+mu,-nu)
      = 1/2 tr [overline(sigma)^mu M sigma_nu M^dagger].
  $
  利用 Pauli 矩阵的完备性, 证明
  $
      M sigma_nu M^dagger
      = tensor(Lambda,+rho,-nu) sigma_rho.
  $
  进一步, 利用 Minkowski 度规的不变性以及
  $sigma^mu = g^(mu nu) sigma_nu$, 证明
  $
      M sigma^mu M^dagger
      = tensor(Lambda^(-1),+mu,-nu) sigma^nu.
  $
  将上式写作旋量指标的形式, 我们得到
  $
      tensor(Lambda,+mu,-nu)
      M_a^c
      (M^*)_(dot(b))^(dot(d))
      sigma^nu_(c dot(d))
      = sigma^mu_(a dot(b)).
  $
  由此说明 $sigma^mu_(a dot(b))$ 同样是一个不变张量.
  与此前的两类不变度规不同, 该张量同时携带
  Lorentz 矢量指标与两类旋量指标,
  从而建立了不同表示空间之间的联系.

+ *三类不变张量之间的关系.*

  利用 Pauli 矩阵的显式形式以及旋量度规的定义, 验证
  $
      overline(sigma)^(mu dot(b) a)
      =
      epsilon^(a c)
      epsilon^(dot(b) dot(d))
      sigma^mu_(c dot(d)).
  $
  进一步, 利用迹恒等式
  $
      1/2 tr [overline(sigma)^mu sigma^nu]
      = g^(mu nu),
  $
  证明
  $
      g^(mu nu)
      = 1/2
      epsilon^(a c)
      epsilon^(dot(b) dot(d))
      sigma^mu_(a dot(b))
      sigma^nu_(c dot(d)).
  $
  由此说明, Minkowski 度规可以由两类旋量度规
  与连接旋量指标及矢量指标的不变张量构造得到.
]

#problem(title: "四维 Levi-Civita 张量的性质", label: <prob:epsilon_properties>)[
  在四维 Minkowski 时空的标准坐标系中，取度规 $g_(mu nu) = "diag" (1, -1, -1, -1)$，定义 Levi-Civita 张量的分量为
  $
    epsilon^(mu nu rho sigma) = cases(
      +1 & quad (mu, nu, rho, sigma) "是" (0, 1, 2, 3) "的偶排列",
      -1 & quad (mu, nu, rho, sigma) "是" (0, 1, 2, 3) "的奇排列",
      0 & quad "其他情况",
    ).
  $

  + 利用定义，证明交换任意两个指标均会使 Levi-Civita 张量改变符号。例如
    $
      epsilon^(mu nu rho sigma)
        = -epsilon^(nu mu rho sigma)
        = -epsilon^(mu nu sigma rho).
    $
    进一步证明
    $
      epsilon^(mu nu rho sigma) = epsilon^(rho sigma mu nu).
    $
    考虑任意对称张量 $S_(rho sigma)$ 与反对称张量 $A_(rho sigma)$，证明
    $
      epsilon^(mu nu rho sigma) S_(rho sigma) &= 0, \
      epsilon^(mu nu rho sigma) A_(rho sigma)
        &= -epsilon^(nu mu rho sigma) A_(rho sigma).
    $

  + 利用 Minkowski 度规降低 Levi-Civita 张量的全部指标
    $
      epsilon_(mu nu rho sigma)
        = g_(mu alpha) g_(nu beta) g_(rho gamma) g_(sigma delta)
          epsilon^(alpha beta gamma delta).
    $
    证明 $epsilon_(0 1 2 3) = -1$，进而证明在上述坐标系中，对任意指标组合均有
    $
      epsilon_(mu nu rho sigma) = -epsilon^(mu nu rho sigma).
    $
    如果改用四维 Euclidean 度规 $g_(mu nu) = delta_(mu nu)$，上述关系将如何改变？

  + 利用完全反对称性，证明两个 Levi-Civita 张量的乘积满足
    $
      epsilon^(mu nu rho sigma) epsilon_(alpha beta gamma delta)
        = -det mat(
          tensor(delta, +mu, -alpha), tensor(delta, +mu, -beta),
          tensor(delta, +mu, -gamma), tensor(delta, +mu, -delta);
          tensor(delta, +nu, -alpha), tensor(delta, +nu, -beta),
          tensor(delta, +nu, -gamma), tensor(delta, +nu, -delta);
          tensor(delta, +rho, -alpha), tensor(delta, +rho, -beta),
          tensor(delta, +rho, -gamma), tensor(delta, +rho, -delta);
          tensor(delta, +sigma, -alpha), tensor(delta, +sigma, -beta),
          tensor(delta, +sigma, -gamma), tensor(delta, +sigma, -delta)
        ).
    $
    提示可分别考虑至少一组指标有重复，以及两组指标各自都没有重复的情形。

  + 利用上一问的结果，依次缩并一对、两对、三对和四对指标，证明
    $
      epsilon^(mu nu rho sigma) epsilon_(alpha beta gamma sigma)
        = -det mat(
          tensor(delta, +mu, -alpha), tensor(delta, +mu, -beta), tensor(delta, +mu, -gamma);
          tensor(delta, +nu, -alpha), tensor(delta, +nu, -beta), tensor(delta, +nu, -gamma);
          tensor(delta, +rho, -alpha), tensor(delta, +rho, -beta), tensor(delta, +rho, -gamma)
        ),
    $
    $
      epsilon^(mu nu rho sigma) epsilon_(alpha beta rho sigma)
        = -2 (
          tensor(delta, +mu, -alpha) tensor(delta, +nu, -beta)
          - tensor(delta, +mu, -beta) tensor(delta, +nu, -alpha)
        ),
    $
    $
      epsilon^(mu nu rho sigma) epsilon_(alpha nu rho sigma)
        = -6 tensor(delta, +mu, -alpha),
    $
    $
      epsilon^(mu nu rho sigma) epsilon_(mu nu rho sigma) = -24.
    $
    解释上述缩并关系中的系数为何分别为 $1!$、$2!$、$3!$ 与 $4!$。

  + 考虑任意四维非奇异实矩阵 $L in G L (4, RR)$。利用行列式的定义，证明
    $
      tensor(L, +mu, -alpha) tensor(L, +nu, -beta)
        tensor(L, +rho, -gamma) tensor(L, +sigma, -delta)
        epsilon^(alpha beta gamma delta)
        = det (L) epsilon^(mu nu rho sigma).
    $
    特别地，当 $L = Lambda$ 为 Lorentz 变换时，利用 @eq:def_Lambda 所给出的度规不变性证明
    $
      det (Lambda) = plus.minus 1.
    $
    由此说明 Levi-Civita 张量在正规 Lorentz 群下不变，并验证 $det (Lambda) = -1$ 的变换使其改变符号。

  + 考虑空间反演与时间反演所对应的 Lorentz 变换矩阵
    $
      cal(P) &= "diag" (1, -1, -1, -1), \
      cal(T) &= "diag" (-1, 1, 1, 1).
    $
    利用上一问的结果，讨论 Levi-Civita 张量在 $cal(P)$、$cal(T)$ 和 $cal(P) cal(T)$ 变换下的性质。

  + 对于任意反对称张量 $A^(mu nu)$，定义其 Hodge 对偶
    $
      (star A)^(mu nu) = 1/2 epsilon^(mu nu rho sigma) A_(rho sigma).
    $
    利用此前得到的缩并关系，证明
    $
      (star star A)^(mu nu) = -A^(mu nu).
    $
    设 $D_A (Lambda)$ 为 Lorentz 群在反对称张量空间上的表示。利用 Levi-Civita 张量在正规 Lorentz 变换下的不变性，证明
    $
      star D_A (Lambda) = D_A (Lambda) star,
      quad Lambda in S O (1, 3).
    $
    进一步考虑空间反演，证明
    $
      star D_A (cal(P)) = -D_A (cal(P)) star.
    $
    由此说明，在复反对称张量空间中，空间反演将交换自对偶与反自对偶张量对应的两个不可约表示 $(1, 0)$ 与 $(0, 1)$。
]

#problem(title: "复标量场", label: <prob:com_scalar>)[
  将 @eq:scalar_field 中的实标量场推广为质量为 $m$ 的自由复标量场。取
  $
    cal(L) = (partial_mu phi^dagger)(partial^mu phi)-m^2 phi^dagger phi, quad
    dd(Pi_p) = dd(vb(p),3)/((2pi)^3 2 E_(vb(p))).
  $
  在模展开中分别用 $a^dagger$ 和 $b^dagger$ 产生粒子和反粒子。令 $p^0=E_(vb(p))$，写成
  $
    phi(x) = integral dd(Pi_p)
      [a(vb(p)) e^(-i p dot.c x) + b^dagger (vb(p)) e^(i p dot.c x)].
  $

  + 写出 $phi^dagger (x)$ 的模展开。把 $phi$ 和 $phi^dagger$ 视为独立的正则坐标，求出各自的共轭动量 $pi$ 和 $pi^dagger$。设两组玻色算符彼此对易，每一组中同为产生或同为湮灭的算符也对易，并取
    $
      [a(vb(p)),a^dagger (vb(q))]=[b(vb(p)),b^dagger (vb(q))]
        =(2pi)^3 2 E_(vb(p)) delta^(3) (vb(p)-vb(q)).
    $
    代入模展开验证等时关系
    $
      [phi(t,vb(x)),pi(t,vb(y))]
      =[phi^dagger (t,vb(x)),pi^dagger (t,vb(y))]
      =i delta^(3) (vb(x)-vb(y)).
    $
    写出 $[phi(t,vb(x)),phi^dagger (t,vb(y))]$ 中来自 $a$ 和 $b$ 的两项，说明它们为何相消，并验证其余独立的等时对易子均为零。

  + 对两个正则坐标作 Legendre 变换，写出哈密顿量密度。把模展开代入 $H=integral dd(vb(x),3) cal(H)$。对于 $b a$ 项，先用空间积分给出的 $vb(q)=-vb(p)$，再将时间导数项、梯度项与质量项的系数相加。利用 $E_(vb(p))^2=vb(p)^2+m^2$ 验证该项及其厄米共轭均消失。求出正规排序后的哈密顿量
    $
      :H: = integral dd(Pi_p) E_(vb(p))
        [a^dagger (vb(p)) a(vb(p))+b^dagger (vb(p)) b(vb(p))].
    $

  + 分别用 $a^dagger a$ 和 $b^dagger b$ 构造粒子数算符 $N_a$ 与反粒子数算符 $N_b$。计算它们与两类产生算符的对易子，说明 $N_a+N_b$ 和 $N_a-N_b$ 在单粒子态、单反粒子态上分别取何值。取整体变换 $phi -> e^(-i q alpha) phi$，求出 Noether 流，并将正规排序后的荷写成 $Q=q(N_a-N_b)$。比较产生一个反粒子给能量和电荷带来的变化。

  + 沿用正文的相位约定，对粒子产生算符取
    $
      C^(-1) a^dagger (vb(p)) C &= xi b^dagger (vb(p)), \
      bf(P)^(-1) a^dagger (vb(p)) bf(P) &= eta^* a^dagger (-vb(p)), \
      bf(T)^(-1) a^dagger (vb(p)) bf(T) &= zeta a^dagger (-vb(p)).
    $
    取 $C^2=1$，求出 $b^dagger$ 的电荷共轭变换，并取厄米共轭得到湮灭算符的变换。代入场展开，验证 $C^(-1) phi(x) C=xi^* phi^dagger (x)$。对 $P$、$T$，先给 $b^dagger$ 的变换各留一个待定相位，再要求变换后的两项重新组成同一个 $phi$，证明
    $
      bf(P)^(-1) phi(x) bf(P) &= eta phi(cal(P)x), \
      bf(T)^(-1) phi(x) bf(T) &= zeta^* phi(cal(T)x).
    $
    时间反演时须同时复共轭平面波。最后用 $N_a$、$N_b$ 的变换验证：三种变换都保持 $H$，其中只有 $C$ 使 $Q$ 变号。
]





#problem(title: "Proca 场与外源耦合时接触项的抵消", label: <prob:proca-source-contact>)[
  设 $J^mu (x)$ 为给定的光滑实四矢量外源，具有紧支集。取 $cal(L)=cal(L)_0+g A^mu J_mu$，其中 $cal(L)_0$ 为自由 Proca 拉氏量密度。以 $g$ 计微扰阶数，考察真空振幅 $braket(0,S[J],0)$ 中的 $g^2$ 项。

  + 取 $A_mu$ 为正则变量，求 $Pi^0$ 和 $Pi^i$。对 $Pi^i partial_i A_0$ 作空间分部积分，写出哈密顿量密度中所有含 $A_0$ 的项。由 $dot(Pi)^0 approx 0$ 导出约束
    $
      partial_i Pi^i + m^2 A_0 + g J^0 = 0.
    $
    消去 $A_0$，验证 @eq:proca-reduced-hamiltonian 中的散度平方项变为 $(partial_i Pi^i+g J^0)^2/(2m^2)$，并写出余下的空间耦合项。

  + 从约化哈密顿量中减去自由部分 $H_0$，再用 $H_0$ 将独立正则变量演化到相互作用绘景。注意自由场满足 $A_I^0=-partial_i Pi_I^i/m^2$。展开上一问的平方，将一次项与空间耦合项合并，证明
    $
      H_I (t) = integral dd(vb(x),3)
        lr([ -g A_I^mu (x) J_mu (x) + g^2/(2m^2) (J^0 (x))^2 ]).
    $
    指出这里的 $A_I^0$ 与第一问带源约束所确定的 $A_0$ 相差哪一项。

  + 将 $H_I$ 代入 Dyson 展开 @eq:dyson-series。分别取一次插入中的 $g^2$ 项和两次插入中的 $g times g$ 项，验证二者对真空振幅的贡献为
    $
      - (i g^2)/(2m^2) integral dd(x,4) (J^0 (x))^2,       (-i)^2/2 g^2 integral dd(x,4) dd(y,4)
        J_mu (x) D^(mu nu)_(F,V) (x,y) J_nu (y).
    $
    将 @eq:proca-time-ordered-propagator 的接触项代入第二式，先缩并指标，再用 $delta^(4) (x-y)$ 完成对 $y$ 的积分。比较两个局域项的符号与系数，验证它们恰好抵消。

  + 记 @eq:proca-time-ordered-propagator 中的四动量积分为 $D_"cov"^(mu nu) (x-y)$。将剩余的二阶振幅写成
    $
      -g^2/2 integral dd(x,4) dd(y,4) J_mu (x) D_"cov"^(mu nu) (x-y) J_nu (y).
    $
    上述接触项的抵消是否需要外源守恒？若进一步令 $partial_mu J^mu=0$，说明此时传播子分子中的 $p^mu p^nu/m^2$ 项为何也不贡献。
]
