#import "../../lib.typ": *
= 对称性与量子力学
本文将介绍量子场论的基本原理，主要内容包括：
== Lorentz 对称性<sec:lorentz-symmetry>
四维 Minkowski 时空的 Lorentz 对称性要求时空间隔在变换下保持不变。本节采用自然单位 $c = hbar = 1$，并取度规 $g_(mu nu) = diag(1,-1,-1,-1)$。对于线性变换 $x' ^mu = tensor(Lambda,+mu,-nu) x^nu$，这一要求等价于
$
  tensor(Lambda,+mu,-rho) tensor(Lambda,+nu,-sigma) g^(rho sigma) = g^(mu nu).
$ <eq:def_Lambda>
满足这一条件的实矩阵在矩阵乘法下构成 Lorentz 群 $O(1,3)$。将 @eq:def_Lambda 的一个自由指标降低，得到
$
  tensor(Lambda,+mu,-sigma) tensor(Lambda,-nu,+sigma) = tensor(delta,+mu,-nu),
$
其中 $tensor(Lambda,-nu,+sigma) := g_(nu alpha) g^(sigma beta) tensor(Lambda,+alpha,-beta)$。用矩阵记号表示，上式为
$
  Lambda g^(-1) Lambda^T g = I.
$
这里 $Lambda^T$ 表示普通矩阵转置。对等式两边取行列式，并利用 $det(g^(-1)) det(g) = 1$，可得
$
  (det Lambda)^2 = 1, quad det Lambda = plus.minus 1.
$

因此，可以先按行列式的正负将 Lorentz 群分为两类，其中 $det Lambda = 1$ 的变换构成一个子群。另一方面，取 @eq:def_Lambda 中 $mu = nu = 0$，得到
$
  (tensor(Lambda,+0,-0))^2 = 1 + sum_(i=1)^3 (tensor(Lambda,+0,-i))^2.
$
于是 $tensor(Lambda,+0,-0) >= 1$ 或 $tensor(Lambda,+0,-0) <= -1$，这又给出一种分类。下面验证保持时间定向的变换，即满足 $tensor(Lambda,+0,-0) >= 1$ 的变换，在复合下封闭。对于两个这样的变换，有
$
  tensor((Lambda_1 Lambda_2),+0,-0)
    = tensor((Lambda_1),+0,-0) tensor((Lambda_2),+0,-0)
      + sum_(i=1)^3 tensor((Lambda_1),+0,-i) tensor((Lambda_2),+i,-0).
$
利用 Cauchy–Schwarz 不等式以及 Lorentz 变换的保度规条件，得到
$
  abs(sum_(i=1)^3 tensor((Lambda_1),+0,-i) tensor((Lambda_2),+i,-0))
    &<= sqrt(sum_(i=1)^3 (tensor((Lambda_1),+0,-i))^2)
        sqrt(sum_(i=1)^3 (tensor((Lambda_2),+i,-0))^2) \
    &= sqrt((tensor((Lambda_1),+0,-0))^2-1)
       sqrt((tensor((Lambda_2),+0,-0))^2-1).
$
这里对 $Lambda_2$ 的列向量使用了等价条件 $Lambda_2^T g Lambda_2 = g$。因此
$
  tensor((Lambda_1 Lambda_2),+0,-0)
    &>= tensor((Lambda_1),+0,-0) tensor((Lambda_2),+0,-0) \
    &quad - sqrt((tensor((Lambda_1),+0,-0))^2-1)
       sqrt((tensor((Lambda_2),+0,-0))^2-1) \
    &>= 1.
$ <eq:subgroup_Lambda>
最后一步可令两个时间分量分别为 $cosh alpha$ 和 $cosh beta$，其中 $alpha,beta >= 0$，将下界写成 $cosh(alpha-beta) >= 1$。单位元属于这一集合，而逆变换满足 $tensor((Lambda^(-1)),+0,-0) = tensor(Lambda,+0,-0)$，故这一集合确实构成子群。

同时满足 $det Lambda = 1$ 和 $tensor(Lambda,+0,-0) >= 1$ 的变换构成_正规正时 Lorentz 群_，记为 $S O_+(1,3)$。它是包含单位元的连通分支。完整的 Lorentz 群共有四个连通分支，可由上述两个符号区分。为联系这些分支，引入空间反演和时间反演矩阵
$
  cal(P) = diag(1,-1,-1,-1), quad cal(T) = diag(-1,1,1,1).
$
左乘 $cal(P)$ 会改变行列式的符号，但保持时间分量的符号；左乘 $cal(T)$ 则同时改变这两个符号。因此，四个分支可以写成 $S O_+(1,3)$、$cal(P) S O_+(1,3)$、$cal(T) S O_+(1,3)$ 和 $cal(P) cal(T) S O_+(1,3)$。

下面讨论 Lorentz 对称性在量子态空间上的实现，并将范围限制在与单位元连通的 $S O_+(1,3)$；离散变换留待后文讨论。态矢量的变换写为
$
  ket(psi') = U(Lambda) ket(psi).
$
量子对称性要求保持态之间的跃迁概率。根据 Wigner 定理，这类对称性可由幺正或反幺正算符实现；与单位元连续相连的变换由幺正算符实现。因此，我们考虑满足
$
  U^dagger (Lambda) U(Lambda) = I
$
的连续表示。严格说来，量子态允许投影表示；对于半整数自旋，应在 $S O_+(1,3)$ 的双覆盖群 $S L(2,CC)$ 上讨论普通表示。下文沿用 $U(Lambda)$ 的记号，涉及群乘法时理解为相应覆盖群上的表示，并写作
$
  U(Lambda_1 Lambda_2) &= U(Lambda_1) U(Lambda_2), \
  U(Lambda^(-1)) &= U^(-1)(Lambda).
$
非平凡的连续幺正表示必须是无穷维的，但无穷维本身并不保证幺正性；这里的幺正性来自量子对称性对跃迁概率的要求。

为了研究表示的局部结构，考虑无穷小 Lorentz 变换
$
  tensor(Lambda,+mu,-nu) = tensor(delta,+mu,-nu)
    + tensor(omega,+mu,-nu) + cal(O)(omega^2).
$
代入 @eq:def_Lambda 并保留一阶项，得到
$
  omega_(mu nu) + omega_(nu mu) = 0.
$
因此，$omega_(mu nu)$ 只有六个独立分量。相应地，将幺正表示在单位元附近展开为
$
  U(1+omega) = 1 + i/2 omega_(mu nu) J^(mu nu) + cal(O)(omega^2).
$
这里 $U(1+omega)$ 是保留至一阶的简写。我们取 $J^(mu nu) = -J^(nu mu)$；由幺正性可知这些生成元是厄米的。系数 $1/2$ 用来消除反对称指标求和的重复计数。

利用表示的乘法性质，以下各式均保留至 $omega$ 的一阶，有
$
  U^(-1)(Lambda) U(1+omega) U(Lambda)
    &= 1 + i/2 omega_(mu nu) U^(-1)(Lambda) J^(mu nu) U(Lambda) \
    &= U(1+Lambda^(-1) omega Lambda) \
    &= 1 + i/2 tensor((Lambda^(-1) omega Lambda))_(mu nu) J^(mu nu).
$
为比较两边的系数，先计算
$
  tensor((Lambda^(-1) omega Lambda))_(mu nu)
    &= g_(mu rho) tensor((Lambda^(-1)),+rho,-alpha)
       tensor(omega,+alpha,-beta) tensor(Lambda,+beta,-nu) \
    &= g_(mu rho) g^(rho delta) g_(alpha gamma)
       tensor(Lambda,+gamma,-delta) tensor(omega,+alpha,-beta)
       tensor(Lambda,+beta,-nu) \
    &= omega_(gamma beta) tensor(Lambda,+gamma,-mu) tensor(Lambda,+beta,-nu),
$
其中第二步使用了
$
  tensor((Lambda^(-1)),+rho,-alpha)
    = tensor(Lambda,-alpha,+rho)
    = g_(alpha gamma) g^(rho delta) tensor(Lambda,+gamma,-delta).
$
比较任意反对称参数 $omega_(mu nu)$ 的系数，得到
$
  U^(-1)(Lambda) J^(mu nu) U(Lambda)
    = tensor(Lambda,+mu,-rho) tensor(Lambda,+nu,-sigma) J^(rho sigma).
$ <eq:trans_J>
这表明生成元 $J^(mu nu)$ 在共轭作用下按反对称的 $(2,0)$ 型 Lorentz 张量变换。

接下来，在 @eq:trans_J 中取 $Lambda = 1+omega$，并保留一阶项：
$
  (1-i/2 omega_(rho sigma) J^(rho sigma)) J^(mu nu)
    (1+i/2 omega_(alpha beta) J^(alpha beta)) 
    = (tensor(delta,+mu,-rho) + tensor(omega,+mu,-rho))
      (tensor(delta,+nu,-sigma) + tensor(omega,+nu,-sigma)) J^(rho sigma)
      + cal(O)(omega^2).
$
左边的一阶项为 $i/2 omega_(rho sigma) [J^(mu nu),J^(rho sigma)]$。右边的一阶项可以整理为
$
  tensor(omega,+nu,-sigma) J^(mu sigma)
    + tensor(omega,+mu,-rho) J^(rho nu)
    &= omega_(alpha sigma) g^(nu alpha) J^(mu sigma)
       + omega_(alpha rho) g^(mu alpha) J^(rho nu) \
    &= omega_(rho sigma) (g^(nu rho) J^(mu sigma) + g^(mu rho) J^(sigma nu)) \
    &= omega_(rho sigma)/2 (g^(nu rho) J^(mu sigma) + g^(mu rho) J^(sigma nu) \
    &quad - g^(nu sigma) J^(mu rho) - g^(mu sigma) J^(rho nu)).
$
最后一步利用了 $omega_(rho sigma)$ 的反对称性。比较两边的系数，便得到 Lorentz 代数
$
  [J^(mu nu),J^(rho sigma)] = i [
    g^(mu sigma) J^(rho nu) - g^(nu rho) J^(mu sigma)
    + g^(nu sigma) J^(mu rho) - g^(mu rho) J^(sigma nu)
  ].
$<eq:comm_Lorentz>

进一步考虑时空平移 $x^mu arrow.r x^mu+a^mu$。将其与 Lorentz 变换结合，得到
$
  x^mu arrow.r tensor(Lambda,+mu,-nu) x^nu+a^mu.
$
用 $(Lambda,a)$ 表示这一变换，则复合规律为
$
  (Lambda_1,a_1)(Lambda_2,a_2) = (Lambda_1 Lambda_2,a_1+Lambda_1 a_2).
$
可见，四维平移群 $T^4$ 与 Lorentz 群组成半直积群，称为 Poincaré 群，记为 $P^4$。取完整 Lorentz 群时，$P^4 = T^4 ⋊ O(1,3)$；以下讨论其单位元连通分支的表示。无穷小 Poincaré 变换写为
$
  U(1+omega,epsilon) = 1 + i/2 omega_(mu nu) J^(mu nu)
    + i epsilon_(mu) P^mu + cal(O)(omega^2,omega epsilon,epsilon^2),
$
其中 $P^mu$ 是四个厄米的平移生成元。由群的复合规律可得
$
  U^(-1)(Lambda,a) P^mu U(Lambda,a)
    &= tensor(Lambda,+mu,-nu) P^nu, \
  [P^mu,P^nu] &= 0, \
  [J^(mu nu),P^rho] &= i (g^(mu rho) P^nu-g^(nu rho) P^mu).
$ <eq:comm_Poincare>
第一式说明平移生成元在 Lorentz 变换下按四矢量变换；第二式反映平移群的交换性；第三式可由第一式在单位元附近展开得到。这些关系与前面的 Lorentz 代数一起构成 Poincaré 代数。

为简化记号，将六个 Lorentz 生成元分为旋转生成元和 boost 生成元：
$
  J^i = -1/2 epsilon^(i j k) J^(j k), quad K^i = J^(i 0).
$
这里 $i,j,k = 1,2,3$，$epsilon^(1 2 3) = +1$；三维矢量的指标用欧氏度规 $delta_(i j)$ 升降，与四维 Minkowski 指标的升降相区别。由前面的 Lorentz 代数得到
$
  [J^i,J^j] &= i epsilon^(i j k) J^k, \
  [J^i,K^j] &= i epsilon^(i j k) K^k, \
  [K^i,K^j] &= -i epsilon^(i j k) J^k.
$ <eq:comm_JK>
旋转生成元构成封闭的子代数，而两个 boost 生成元的对易子给出旋转生成元，因此 boost 本身不构成子群。再令 $P^mu = (H,vb(P))$，则有
$
  [H,P^i] &= [H,J^i] = 0, \
  [H,K^i] &= i P^i.
$ <eq:comm_H>

下面将无穷小变换指数化。由于平移生成元彼此对易，对于有限平移参数 $a^mu = (a^0,vb(a))$，有
$
  U(1,a) = exp(i P^mu a_mu)
    = exp(i H a^0-i vb(P) dot.c vb(a)).
$
对于空间旋转，首先引入无穷小转角
$
  delta theta^i = 1/2 epsilon^(i j k) omega_(j k).
$
利用旋转生成元的定义，无穷小旋转的表示为
$
  U(1+omega,0) = 1-i delta vb(theta) dot.c vb(J) + cal(O)(delta theta^2).
$ <eq:inf_rot>
对于绕单位矢量 $vb(n)$ 指定的转轴、按右手定则旋转角度 $theta$ 的有限旋转，令 $vb(theta) = theta vb(n)$。沿固定转轴指数化，得到
$
  U(R(vb(theta)),0) = exp(-i vb(theta) dot.c vb(J)).
$

最后考虑沿 $vb(n)$ 方向的 boost。引入快度 $eta$，使速度参数满足 $v = tanh eta$，因而 $gamma = cosh eta$、$gamma v = sinh eta$。记 $x_parallel = vb(n) dot.c vb(x)$，并约定坐标变换为
$
  t' &= cosh eta t+sinh eta x_parallel, \
  x'_parallel &= sinh eta t+cosh eta x_parallel,
$ <eq:boost-coordinate>
垂直于 $vb(n)$ 的空间分量保持不变。按 @eq:boost-coordinate 的约定，正快度将静止四动量变为沿 $vb(n)$ 方向运动的四动量。在无穷小情形下，令 $delta vb(eta) = delta eta vb(n)$，则 $omega_(i 0) = -delta eta_i$。利用反对称性，有
$
  1/2 omega_(mu nu) J^(mu nu)
    = 1/2 (omega_(0 i) J^(0 i)+omega_(i 0) J^(i 0))
    = -delta eta_i K^i.
$
于是，无穷小 boost 的表示为
$
  U(1+omega,0) = 1-i delta eta_i K^i + cal(O)(delta eta^2).
$
令 $vb(eta) = eta vb(n)$，沿固定方向指数化，得到有限 boost
$
  U(B(vb(eta)),0) = exp(-i vb(eta) dot.c vb(K)).
$ <eq:boost-unitary>
@eq:boost-unitary 中指数的负号由 @eq:boost-coordinate 和 $K^i = J^(i 0)$ 的定义共同确定；逆变换对应 $eta arrow.r -eta$。

== 粒子态
本节考察单粒子态在 Poincaré 变换下的行为。我们先讨论自由理论，并假定真空保持 Poincaré 对称性，即
$
  U(Lambda,a) ket(0) = ket(0).
$
以下仍限于与单位元连通的变换，并沿用上一节的度规和生成元约定。对于相互作用理论，这一表示论分析也适用于稳定粒子的渐近单粒子态。

由于四个平移生成元彼此对易，可以用其共同本征值标记单粒子态：
$
  P^mu ket(p\,sigma\,n) = p^mu ket(p\,sigma\,n).
$
这里 $n$ 标记粒子种类或彼此不混合的表示空间，$sigma$ 标记固定动量下的内部自由度。对质量为 $m$ 的正能量粒子，动量满足 $p_mu p^mu = m^2$，且 $p^0 = sqrt(vb(p)^2+m^2)>0$，所以四个动量分量并不独立。本节采用 Lorentz 协变归一化：
$
  braket(p'\,sigma'\,n',p\,sigma\,n)
    = (2pi)^3 2p^0 delta_(n' n) delta_(sigma' sigma) delta^(3)(vb(p')-vb(p)).
$ <eq:one-particle-normalization>
这些动量本征态是广义态；可归一化的物理态由它们叠加成波包。

平移只改变动量本征态的相位：
$
  U(1,a) ket(p\,sigma\,n) = e^(i p^mu a_mu) ket(p\,sigma\,n).
$
因此，关键在于确定齐次 Lorentz 变换 $U(Lambda)$ 的作用。由 @eq:comm_Poincare，
$
  P^mu U(Lambda) ket(p\,sigma\,n)
    &= U(Lambda) (U^(-1)(Lambda) P^mu U(Lambda)) ket(p\,sigma\,n) \
    &= tensor(Lambda,+mu,-nu) p^nu U(Lambda) ket(p\,sigma\,n).
$
可见，变换后的态具有动量 $Lambda p$，但内部指标可能混合。因此，在固定粒子种类 $n$ 的空间内，可写成
$
  U(Lambda) ket(p\,sigma\,n)
    = sum_(sigma') C_(sigma' sigma)(Lambda,p) ket(Lambda p\,sigma'\,n).
$
这里 $C(Lambda,p)$ 描述内部态之间的混合，其具体形式由群的复合规律和态的归一化共同确定。

为求出这些系数，在每个正能量质量壳上选定一个_标准动量_ $k$。对于有质量和无质量粒子，分别取
$
  k^mu = (m,0,0,0) quad (m>0), \
  k^mu = (kappa,0,0,kappa) quad (kappa>0).
$
其中 $kappa$ 是任意选定的参考能量。对于同一质量壳上的任意动量 $p$，选定一个标准 Lorentz 变换 $L(p)$，使得
$
  p^mu = tensor(L(p),+mu,-nu) k^nu.
$
由此定义各动量处的内部态基底：
$
  ket(p\,sigma\,n) = N(p) U(L(p)) ket(k\,sigma\,n),
$ <eq:standard-momentum-state>
其中取 $N(p)>0$，其具体形式稍后由归一化条件确定。将任意 Lorentz 变换作用于此态，并插入 $L(Lambda p)L^(-1)(Lambda p)=1$，得到
$
  U(Lambda) ket(p\,sigma\,n)
    &= N(p) U(Lambda L(p)) ket(k\,sigma\,n) \
    &= N(p) U(L(Lambda p)) U(W(Lambda,p)) ket(k\,sigma\,n),
$
其中
$
  W(Lambda,p) := L^(-1)(Lambda p) Lambda L(p).
$ <eq:wigner-element>
它满足 $W(Lambda,p)k=k$。保持标准动量不变的所有 Lorentz 变换构成_小群_：
$
  G_k = {W in S O_+(1,3) | W k = k}.
$
单位元、两个小群元素的乘积及其逆都保持 $k$ 不变，因而 $G_k$ 确实是子群。$W(Lambda,p)$ 是其中的一个元素；在有质量情形，它是空间旋转，通常称为 Wigner 旋转。

小群作用不改变动量，只作用于内部指标：
$
  U(W) ket(k\,sigma\,n)
    = sum_(sigma') D_(sigma' sigma)(W) ket(k\,sigma'\,n).
$
由 $U(W_1 W_2)=U(W_1)U(W_2)$，比较标准动量基底的系数可得
$
  D_(sigma' sigma)(W_1 W_2)
    = sum_(sigma'') D_(sigma' sigma'')(W_1) D_(sigma'' sigma)(W_2).
$
因此 $D(W)$ 是小群的表示。在内部态基底正交归一的约定下，$U(W)$ 的幺正性意味着 $D^dagger (W) D(W)=I$。代回一般变换，得到
$
  U(Lambda) ket(p\,sigma\,n)
    = N(p)/N(Lambda p) sum_(sigma') D_(sigma' sigma)(W(Lambda,p))
      ket(Lambda p\,sigma'\,n).
$ <eq:induced-state-transform>
由小群表示 $D$ 构造出的完整单粒子表示 $U$ 才是这里所说的_诱导表示_。此外，由 @eq:wigner-element 可以直接验证
$
  W(Lambda_2 Lambda_1,p)
    = W(Lambda_2,Lambda_1 p) W(Lambda_1,p),
$
这保证了上述态变换满足群的复合规律。标准变换 $L(p)$ 的选择并不唯一；将它改为 $L(p)S(p)$，其中 $S(p) in G_k$，只是在每个动量处重新选择内部态基底。

最后确定归一化因子。正能量质量壳上的测度 $dd(vb(p),3)/(2p^0)$ 是 Lorentz 不变的，因而
$
  delta^(3)(vb((Lambda p'))-vb((Lambda p)))
    = p^0/(Lambda p)^0 delta^(3)(vb(p')-vb(p)).
$
将 @eq:induced-state-transform 代入 @eq:one-particle-normalization，并利用 $D$ 的幺正性，得到
$
  (N(p)/N(Lambda p))^2 = 1.
$
其中 $2(Lambda p)^0$ 恰好抵消 $delta$ 函数变换产生的 Jacobian。因此，$N(p)$ 在同一质量壳上为常数。取 $N(k)=1$，便有
$
  N(p) = 1, quad
  U(Lambda) ket(p\,sigma\,n)
    = sum_(sigma') D_(sigma' sigma)(W(Lambda,p)) ket(Lambda p\,sigma'\,n).
$ <eq:normalized-induced-transform>

=== 有质量粒子
对于 $m>0$，标准动量 $k=(m,0,0,0)$ 对应粒子的静止系。条件 $W k=k$ 给出 $tensor(W,+mu,-0)=tensor(delta,+mu,-0)$；再利用保度规条件可知
$
  W = mat(1,0;0,R), quad R^T R=I_3, quad det R=1.
$
这里采用时间与三维空间的分块记号。因此有质量粒子的小群是 $S O(3)$；为包含半整数自旋，量子态上应使用它的双覆盖群 $S U(2)$。

小群的不可约幺正表示由自旋 $s=0,1/2,1,...$ 标记，其维数为 $2s+1$。在静止系选取共同本征态，使
$
  vb(J)^2 ket(k\,sigma\,n) &= s(s+1) ket(k\,sigma\,n), \
  J^3 ket(k\,sigma\,n) &= sigma ket(k\,sigma\,n),
$
其中 $sigma=-s,-s+1,...,s$，而自旋 $s$ 与质量 $m$ 由粒子种类 $n$ 确定。记这一表示中的自旋矩阵为 $vb(S)$，则绕 $vb(theta)$ 指定的轴旋转时，
$
  D^((s))(R(vb(theta))) = exp(-i vb(theta) dot.c vb(S)).
$
这与上一节旋转算符的指数符号一致。

一种常用的标准变换是将静止动量直接送到 $p$ 的无旋转 boost。令 $E= p^0$，其矩阵分量为
$
  tensor(L(p),+0,-0) &= E/m, quad
  tensor(L(p),+0,-j) = p^j/m, \
  tensor(L(p),+i,-0) &= p^i/m, quad
  tensor(L(p),+i,-j) = delta_(i j) + (p^i p^j)/(m(E+m)).
$ <eq:massive-standard-boost>
按 $(0,1,2,3)$ 排列时空分量，@eq:massive-standard-boost 的分块矩阵形式为
$
  L(p) = mat(
    E\/m, vb(p)^T\/m;
    vb(p)\/m, I_3 + (vb(p) vb(p)^T)/(m(E+m))
  ).
$ <eq:massive-L-matrix>
这里 $vb(p)$ 视为三维列向量，$E=sqrt(m^2+vb(p)^2)$。矩阵的第一列乘以 $m$ 就是 $p$，因此它将标准动量 $(m,0,0,0)$ 变为目标动量。
它满足 $L(p)k=p$。按照 @eq:boost-coordinate 的约定，@eq:massive-standard-boost 对应 $L(p)=B(eta vb(n))$，其中 $vb(p)=m sinh eta vb(n)$、$E=m cosh eta$。将静止动量 $k=(m,vb(0))$ 代入 @eq:boost-coordinate，即可直接验证这一关系；相应的态空间算符由 @eq:boost-unitary 给出。

代入 @eq:normalized-induced-transform，便得到有质量单粒子态的变换规律：
$
  U(Lambda) ket(p\,sigma\,n)
    = sum_(sigma'=-s)^s D^((s))_(sigma' sigma)(W(Lambda,p))
      ket(Lambda p\,sigma'\,n).
$ <eq:massive-particle-transform>
一般 Lorentz 变换既改变动量，也通过 Wigner 旋转混合自旋投影。对于上述无旋转标准 boost，有 $L(R p)=R L(p)R^(-1)$，故纯空间旋转满足 $W(R,p)=R$。不同方向的 boost 复合则通常产生非平凡的 Wigner 旋转。

因此，一个正能量、有质量的不可约单粒子表示由质量 $m$ 和自旋 $s$ 分类。这里有限维的是固定标准动量处的小群表示 $D^((s))$；完整表示 $U$ 还作用于连续动量，仍是无穷维的。

=== 无质量粒子
对于 $m=0$，非零正能量动量没有静止系。我们取 $k=(kappa,0,0,kappa)$，其小群与有质量情形不同。沿用 @eq:comm_JK 的约定，定义
$
  A = K^1-J^2, quad B = K^2+J^1.
$
这两个组合以及 $J^3$ 都生成保持 $k$ 不变的无穷小变换。例如，由 Poincaré 代数有
$
  [A,P^1] = -i(H-P^3), quad
  [A,H] = [A,P^3] = -i P^1,
$
而在标准动量态上 $p^0=p^3=kappa$、$p^1=p^2=0$，故这些动量变化均为零。对 $B$ 和 $J^3$ 也可作同样检查。它们满足
$
  [J^3,A] = i B, quad [J^3,B] = -i A, quad [A,B]=0.
$ <eq:massless-little-algebra>
这正是二维平面 Euclid 群 $I S O(2)=RR^2 ⋊ S O(2)$ 的 Lie 代数。因此，无质量粒子的小群是 $I S O(2)$，量子态上还需考虑相应的覆盖群。这里由 $A,B$ 生成的“平移”是小群内部的零旋转，并非由 $P^mu$ 生成的时空平移。

下面限制于固定动量下只有有限个内部自由度的普通粒子。由于 $A,B$ 在内部空间中的表示是相互对易的厄米矩阵，可以同时对角化；若存在非零共同本征值 $(a,b)$，绕 $J^3$ 的连续旋转就会将其变成平面上一整圈不同的本征值。这与有限维内部空间矛盾。因此，小群的这两个生成元必须平凡地作用：
$
  A ket(k\,h\,n) = B ket(k\,h\,n) = 0.
$
若放弃有限内部自由度这一条件，还存在小群平移作用非平凡的连续自旋表示；本书不讨论这一类表示。

剩下的旋转由 $J^3$ 生成，其不可约表示是一维的。定义
$
  J^3 ket(k\,h\,n) = h ket(k\,h\,n),
$
则绕标准动量方向旋转角度 $theta$ 时，
$
  U(R_(3)(theta)) ket(k\,h\,n) = e^(-i h theta) ket(k\,h\,n).
$
在 Lorentz 群双覆盖的表示中，$4pi$ 旋转为单位元，因而 $e^(-4pi i h)=1$，即 $h$ 为整数或半整数。这个量就是_螺旋度_：角动量沿动量方向的投影。

具体地，可取标准变换
$
  L(p)=R(vb(p)) B_(3)(ln(p^0/kappa)),
$
其中 $R(vb(p))$ 将正 $z$ 轴转到 $vb(p)/abs(vb(p))$，而 $B_3$ 是 @eq:boost-coordinate 中沿正 $z$ 轴的 boost。对标准动量 $k=(kappa,0,0,kappa)$，该变换将能量变为 $kappa e^eta$，故取 $eta=ln(p^0/kappa)$。

为写出显式矩阵，令 $E=p^0=abs(vb(p))$，并用球坐标角表示动量方向：
$
  vb(p) = E (sin theta cos phi, sin theta sin phi, cos theta)^T.
$
选取 $R(vb(p))=R_(3)(phi)R_(2)(theta)$，即先绕 $y$ 轴旋转，再绕 $z$ 轴旋转，则
$
  R(vb(p)) = mat(
    1,0,0,0;
    0,cos phi cos theta,-sin phi,cos phi sin theta;
    0,sin phi cos theta,cos phi,sin phi sin theta;
    0,-sin theta,0,cos theta
  ),
$
$
  B_(3)(eta) = mat(
    cosh eta,0,0,sinh eta;
    0,1,0,0;
    0,0,1,0;
    sinh eta,0,0,cosh eta
  ).
$
相乘后，记 $c_eta=cosh eta$、$s_eta=sinh eta$，得到
$
  L(p) = mat(
    c_eta,0,0,s_eta;
    s_eta sin theta cos phi,cos theta cos phi,-sin phi,c_eta sin theta cos phi;
    s_eta sin theta sin phi,cos theta sin phi,cos phi,c_eta sin theta sin phi;
    s_eta cos theta,-sin theta,0,c_eta cos theta
  ),
$ <eq:massless-L-matrix>
其中
$
  c_eta = 1/2 (E/kappa+kappa/E), quad
  s_eta = 1/2 (E/kappa-kappa/E).
$
利用 $kappa(c_eta+s_eta)=E$，可直接验证 @eq:massless-L-matrix 满足 $L(p)k=(E,vb(p))$。在动量沿 $z$ 轴时，方位角可以约定为零；不同的角度约定对应不同的内部态基底。与 @eq:massive-L-matrix 不同，这一构造从非零的类光标准动量出发，不能通过对有质量矩阵直接取 $m=0$ 得到。

这一标准变换先调整能量，再改变方向，并使一般动量态满足
$
  (vb(J) dot.c vb(P))/abs(vb(P)) ket(p\,h\,n) = h ket(p\,h\,n).
$ <eq:helicity-eigenstate>
将小群元素分解为二维“平移”与旋转后，前者在这些态上作用平凡，后者贡献相位。因此
$
  U(Lambda) ket(p\,h\,n)
    = e^(-i h theta(Lambda,p))
      ket(Lambda p\,h\,n),
$ <eq:massless-particle-transform>
其中 $theta(Lambda,p)$ 是 $W(Lambda,p)$ 的旋转参数，依赖于所选的标准变换 $L(p)$。与有质量情形相比，单个不可约表示中的内部指标不再混合，而只产生一个螺旋度相关的相位。

由此，普通无质量单粒子表示由螺旋度 $h$ 分类。在正规正时 Lorentz 变换下，螺旋度保持不变；空间反演则使动量反向而角动量不变，从而将 $h$ 变为 $-h$。因此，对于非零螺旋度，$h$ 和 $-h$ 是连通群的不同表示。

== 离散对称性
本节讨论空间反演 $cal(P)$ 与时间反演 $cal(T)$。它们不属于 Lorentz 群中与单位元连通的分支，不能由 Poincaré 代数的生成元连续生成。因而，前面构造的连通群表示并未自动包含这两个变换；一个具体理论是否具有相应的离散对称性，还需要另行判断。以下假定所讨论的态空间允许实现这些对称性，并记
$
  U(cal(P))=bf(P), quad U(cal(T))=bf(T).
$
为区别时空变换矩阵与态空间上的算符，我们保留上述两种字体。它们应满足群的共轭关系
$
  bf(P)^(-1) U(Lambda,a) bf(P)
    &= U(cal(P)^(-1) Lambda cal(P),cal(P) a), \
  bf(T)^(-1) U(Lambda,a) bf(T)
    &= U(cal(T)^(-1) Lambda cal(T),cal(T) a).
$ <eq:discrete-group-action>
对无穷小变换展开，可得
$
  bf(P)^(-1) (i J^(mu nu)) bf(P)
    &= i tensor(cal(P),+mu,-rho) tensor(cal(P),+nu,-sigma) J^(rho sigma), \
  bf(T)^(-1) (i J^(mu nu)) bf(T)
    &= i tensor(cal(T),+mu,-rho) tensor(cal(T),+nu,-sigma) J^(rho sigma), \
  bf(P)^(-1) (i P^mu) bf(P) &= i tensor(cal(P),+mu,-nu) P^nu, \
  bf(T)^(-1) (i P^mu) bf(T) &= i tensor(cal(T),+mu,-nu) P^nu.
$
这里暂时保留生成元前的 $i$，因为它能否移过算符，取决于算符是线性还是反线性的。特别地，时间平移部分给出
$
  bf(P)^(-1) (i H) bf(P)=i H, quad
  bf(T)^(-1) (i H) bf(T)=-i H.
$
在具有非零正能量态、能谱满足 $E>=0$ 的表示中，若将 $bf(P)$ 取为反幺正算符，或将 $bf(T)$ 取为幺正算符，都会得到 $H$ 与 $-H$ 相似的结果，从而把正能量态映为负能量态。因此，空间反演应由线性幺正算符实现，时间反演则应由反线性反幺正算符实现。后者满足
$
  bf(T)(c_1 ket(psi)+c_2 ket(phi))
    =c_1^* bf(T)ket(psi)+c_2^* bf(T)ket(phi), \
  braket(bf(T)psi,bf(T)phi)=braket(phi,psi).
$ <eq:time-antiunitary>
于是 $bf(T)^(-1) i bf(T)=-i$，而两种变换都保持能量不变：
$
  bf(P)^(-1) H bf(P)=H, quad bf(T)^(-1) H bf(T)=H.
$ <eq:discrete-energy>
结合 @eq:comm_JK 中采用的旋转与 boost 生成元约定，其余变换性质为
$
  bf(P)^(-1) vb(J) bf(P)=+vb(J), quad bf(T)^(-1) vb(J) bf(T)=-vb(J), \
  bf(P)^(-1) vb(K) bf(P)=-vb(K), quad bf(T)^(-1) vb(K) bf(T)=+vb(K), \
  bf(P)^(-1) vb(P) bf(P)=-vb(P), quad bf(T)^(-1) vb(P) bf(T)=-vb(P).
$ <eq:comm_PT>
空间反演和时间反演都使三动量反向，但只有后者同时使角动量反向。下面先讨论有质量单粒子态；无质量粒子的螺旋度变换留作 @prob:massless-discrete。

=== 空间反演算符
考虑质量为 $m>0$、自旋为 $s$ 的单粒子表示，取标准动量 $k=(m,0,0,0)$。由 @eq:discrete-energy 与 @eq:comm_PT，空间反演保持静止态的能量和自旋投影不变。如果相同质量、自旋的粒子种类之间存在混合，可先在这一简并空间中选取空间反演的本征基，并以 $n$ 标记。于是
$
  bf(P)ket(k\,sigma\,n)=eta_(sigma,n)ket(k\,sigma\,n),
  quad abs(eta_(sigma,n))=1.
$
相位是否依赖 $sigma$，可以由升降算符判断。采用通常的自旋基底相位约定，有
$
  J_plus.minus ket(k\,sigma\,n)
    =sqrt(s(s+1)-sigma(sigma plus.minus 1))ket(k\,sigma plus.minus 1\,n),
  quad J_plus.minus=J_1 plus.minus i J_2.
$ <eq:spin-ladder-discrete>
由于 $[bf(P),J_plus.minus]=0$，相邻自旋投影对应的相位相同，故
$
  bf(P)ket(k\,sigma\,n)=eta_n ket(k\,sigma\,n).
$
$eta_n$ 称为该粒子的_内禀宇称_。若进一步约定在这一态空间上 $bf(P)^2=1$，便有 $eta_n=plus.minus 1$；仅凭幺正性，只能得到其模长为一。

对一般动量，沿用 @eq:massive-standard-boost 的无旋转标准 boost。由其显式形式 @eq:massive-L-matrix 可验证
$
  cal(P)^(-1) L(p) cal(P)=L(cal(P)p).
$ <eq:parity-standard-boost>
结合 @eq:standard-momentum-state 中的态定义及已选定的 $N(p)=1$，得到
$
  bf(P)ket(p\,sigma\,n)
    &=bf(P)U(L(p))ket(k\,sigma\,n) \
    &=U(L(cal(P)p))bf(P)ket(k\,sigma\,n) \
    &=eta_n ket(cal(P)p\,sigma\,n).
$ <eq:parity-massive-state>
因此，在这一自旋基底中，空间反演使三动量反向，保持自旋投影不变，并乘以内禀宇称相位。

=== 时间反演算符
时间反演与空间反演的区别，首先体现在它对自旋的作用上。由 @eq:comm_PT，$bf(T)$ 将 $J_3$ 的本征值 $sigma$ 变为 $-sigma$。以下假设时间反演不混合粒子种类 $n$；若存在额外的内部简并，下面的相位应推广为作用于该空间的矩阵。

在静止系中，先写作
$
  bf(T)ket(k\,sigma\,n)=c_(sigma,n)ket(k\,-sigma\,n),
  quad abs(c_(sigma,n))=1.
$
注意时间反演不仅使 $J_1,J_2$ 变号，还会将系数 $i$ 复共轭。因此
$
  bf(T)J_plus.minus bf(T)^(-1)=-J_minus.plus.
$
将此式作用于 @eq:spin-ladder-discrete，并利用升降系数为实数，得到 $c_(sigma+1,n)=-c_(sigma,n)$。选取 $c_(s,n)=zeta_n$，便有
$
  bf(T)ket(k\,sigma\,n)
    =zeta_n (-1)^(s-sigma)ket(k\,-sigma\,n),
  quad abs(zeta_n)=1.
$ <eq:time-rest-state>

对运动粒子，定义反向三动量对应的正能量四动量
$
  tilde(p)=(p^0,-vb(p))=cal(P)p=-cal(T)p.
$ <eq:time-reversed-momentum>
它不是 $cal(T)p=(-p^0,vb(p))$。后者是时空矩阵对四矢量的直接作用，而态的动量本征值还受到时间反演反线性的影响；由 @eq:discrete-energy 与 @eq:comm_PT 可知，物理态的能量保持不变。

对 @eq:massive-L-matrix 中的标准 boost，同样有
$
  cal(T)^(-1)L(p)cal(T)=L(tilde(p)).
$
利用 @eq:discrete-group-action 和 @eq:time-rest-state，可得
$
  bf(T)ket(p\,sigma\,n)
    &=U(L(tilde(p)))bf(T)ket(k\,sigma\,n) \
    &=zeta_n (-1)^(s-sigma)ket(tilde(p)\,-sigma\,n).
$ <eq:time-massive-state>
连续作用两次时，第一次产生的相位必须复共轭：
$
  bf(T)^2 ket(p\,sigma\,n)
    =zeta_n^* zeta_n (-1)^(s-sigma+s+sigma)ket(p\,sigma\,n)
    =(-1)^(2s)ket(p\,sigma\,n).
$ <eq:time-square-spin>
因此，在上述不混合粒子种类的表示中，整数自旋对应 $bf(T)^2=+1$，半整数自旋对应 $bf(T)^2=-1$。这一区别不能通过重定义 $bf(T)$ 的整体相位消去，因为 $(e^(i alpha)bf(T))^2=bf(T)^2$。

这一性质进一步导出_Kramers 简并_。设时间无关的 Hamiltonian 满足 $bf(T)^(-1)H bf(T)=H$，且在所讨论的态空间上 $bf(T)^2=-1$。若 $ket(psi)$ 是能量为 $E$ 的可归一化本征态，则
$
  H bf(T)ket(psi)=bf(T)H ket(psi)=E bf(T)ket(psi).
$
两态具有相同能量。再由 @eq:time-antiunitary，
$
  braket(bf(T)psi,bf(T)^2 psi)=braket(bf(T)psi,psi).
$
左边又等于 $-braket(bf(T)psi,psi)$，故
$
  braket(bf(T)psi,psi)=0.
$ <eq:kramers-orthogonality>
于是每个这样的能级至少二重简并。证明不要求旋转对称性，但同时需要时间反演对称性与 $bf(T)^2=-1$；只有前者，或只有半整数自旋标签，都不足以直接断言一个给定 Hamiltonian 的能级必然简并。其二能级应用见 @prob:kramers。

综上，时间反演以反幺正方式保持正能量谱，同时反转三动量和角动量；其平方则决定是否存在上述 Kramers 保护。

== 渐近态与散射矩阵
在一次散射实验中，我们知道碰撞前制备了哪些粒子，也可以记录碰撞后探测到哪些粒子。若这些粒子相距足够远时可以按自由波包处理，就可以用每个粒子的动量 $p_r$、自旋投影 $sigma_r$ 和种类 $n_r$ 来标记入射和出射通道。

对多粒子态作 Poincaré 变换 $U_(0)(Lambda, a)$ 时，先将 @eq:massive-particle-transform 中的齐次 Lorentz 变换逐个作用于每个粒子，再整体作空间与时间平移：
$
  U_(0)(Lambda,a) ket(p_1\,sigma_1\,n_1\; dots.c\; p_N\,sigma_N\,n_N)
  &= e^(i a dot.c sum_r Lambda p_r)
     sum_(sigma'_1,dots.c,sigma'_N) product_(r=1)^N
     D_(sigma'_r sigma_r)(W(Lambda,p_r)) \
  &quad times ket(Lambda p_1\,sigma'_1\,n_1\; dots.c\; Lambda p_N\,sigma'_N\,n_N).
$
式中每个小群表示矩阵 $D(W(Lambda,p_r))$ 均取对应粒子的小群表示。由于平移操作作用在 Lorentz 变换*之后*的态上，相位因子中出现的是变换后的总四动量 $sum_r Lambda p_r$。

为使后续推导简洁，我们用单一复合指标 $alpha$ 统记某个渐近通道（channel）中所有粒子的动量、自旋与种类标签。自由多粒子态的正交归一关系与波包展开可简写为：
$
  braket(phi_alpha,phi_beta)=delta(alpha-beta), quad H_0 ket(phi_alpha)=E_alpha ket(phi_alpha), \
  ket(Phi)=integral dd(alpha) c_alpha ket(phi_alpha), quad c_alpha=braket(phi_alpha,Phi).
$
这里对 $alpha$ 的积分包含对离散指标（自旋、粒子种类等）的求和，积分测度与 $delta(alpha-beta)$ 按照单粒子归一化 @eq:one-particle-normalization 配对选取，且态矢量已按全同粒子的统计性质作了相应的对称化或反对称化。

考虑完整的相互作用系统，其总哈密顿量为 $H = H_0 + H_I$。需要注意的是，自由哈密顿量 $H_0$ 中的粒子必须取其*物理质量*（而非裸质量）；如果理论中存在稳定的束缚态且它们可以作为入射或出射粒子，也应当一并计入对应的渐近自由通道中。

给定一个自由波包 $ket(Phi)$，如何找到具有这一入射条件的散射态？我们假定两者的演化能在远过去按范数匹配。若用同一波包指定出射条件，则把匹配时刻移到远未来。为比较自由理论与完整理论的时间平移，定义
$
  Omega(t)=e^(i H t)e^(-i H_0 t).
$ <eq:moller-operator>
Møller 波算符定义为 @eq:moller-operator 在远过去和远未来的强算符极限。我们分别用这两个极限定义海森堡绘景下的*入态*（in-state）$ket(Psi^+)$ 与*出态*（out-state）$ket(Psi^-)$：
$
  ket(Psi^+) = lim_(t -> -infinity) Omega(t)ket(Phi), quad
  ket(Psi^-) = lim_(t -> +infinity) Omega(t)ket(Phi).
$
这里的极限均按希尔伯特空间中波包态的范数收敛来理解。所得的 $ket(Psi^+)$ 与 $ket(Psi^-)$ 都是不随时间变化的海森堡态，上标 $plus.minus$ 仅用于区分它们各自满足的渐近边界条件。由于在任意有限时刻 $Omega(t)$ 都是幺正算符，沿同一时间方向取极限保持内积不变，因此入态之间、出态之间各自保持与自由波包相同的内积：
$
  braket(Psi'^plus.minus,Psi^plus.minus)=braket(Phi',Phi).
$

散射实验的核心观测量是从入射通道 $alpha$ 跃迁到出射通道 $beta$ 的概率幅，即 $S$ 矩阵元：
$
  S_(beta alpha) := braket(Psi_beta^-,Psi_alpha^+).
$ <eq:scattering-matrix>
以下假定入态集合 ${ket(Psi_alpha^+)}$ 与出态集合 ${ket(Psi_beta^-)}$ 各自完备地张成同一个散射子空间。在两个入态之间插入出态的完备性关系，立即可得：
$
  integral dd(beta) S_(beta alpha')^* S_(beta alpha)
  &= integral dd(beta) braket(Psi_(alpha')^+,Psi_beta^-) braket(Psi_beta^-,Psi_alpha^+) \
  &= braket(Psi_(alpha')^+,Psi_alpha^+) = delta(alpha'-alpha),
$
即 $S^dagger S = 1$。同理，在两个出态之间插入入态的完备性关系，可得到 $S S^dagger = 1$。这保证了散射过程中的总概率守恒（$S$ 矩阵的幺正性）。

为了在统一的自由通道空间中计算矩阵元，我们定义作用于自由态上的散射算符 $S$，使其满足：
$
  braket(phi_beta,S,phi_alpha) := S_(beta alpha).
$ <eq:S-operator>
对照 @eq:scattering-matrix 与 Møller 波算符的定义，散射算符可以写为两个极限波算符的乘积：
$
  S=Omega^(dagger)(+infinity)Omega(-infinity).
$

为了计算这两个极限之间的散射振幅，我们先保留有限的 $t_0$ 和 $t$，构造算符
$
  U(t,t_0) := Omega^(dagger)(t) Omega(t_0)
    = e^(i H_0 t) e^(-i H (t-t_0)) e^(-i H_0 t_0).
$ <eq:time-evolution-operator>
对 @eq:time-evolution-operator 中的 $t$ 求导。前两个指数因子的导数合并后，恰好出现 $H-H_0=H_I$。把余下的自由时间平移记入 $V_(I)(t):=e^(i H_0 t)H_I e^(-i H_0 t)$，便得到
$
  i dv(,t) U(t,t_0)=V_I (t) U(t,t_0), quad U(t_0,t_0)=1.
$
在 $t >= t_0$ 的情况下，将上述微分方程对时间积分，转化为等价的积分方程：
$
  U(t,t_0)=1-i integral_(t_0)^t dif t_1 V_I (t_1) U(t_1,t_0).
$
右端仍含有 $U(t_1,t_0)$。把同一积分方程代入一次，就多出一个 $V_I$ 因子，新的积分上限也由 $t$ 变为 $t_1$。逐次代入便得到 Dyson 级数
$
  U(t,t_0) = 1 + sum_(n=1)^infinity (-i)^n
    integral_(t_0)^t dif t_1
    integral_(t_0)^(t_1) dif t_2 dots.c
    integral_(t_0)^(t_(n-1)) dif t_n thin
    V_I (t_1) dots.c V_I (t_n).
$ <eq:dyson-series>
其中 $n=1$ 阶项为 $-i integral_(t_0)^t dif t_1 V_(I)(t_1)$。

观察多重积分的上下限可以发现，积分区域严格满足 $t_1 >= t_2 >= dots.c >= t_n$，这意味着在算符乘积中，时刻越晚的算符总是排在越左侧。引入时间排序算符 $bf(T)$（将算符按时间参数从右到左递增排列），可以把嵌套积分对称化，从而将 @eq:dyson-series 紧凑地写成时间排序指数的形式：
$
  U(t,t_0)=bf(T) exp(-i integral_(t_0)^t dif tau V_I (tau)).
$
最后取散射极限 $t_0 -> -infinity$ 与 $t -> +infinity$，便获得了 $S$ 算符的微扰展开。

为使 Lorentz 协变性在形式上显现出来，我们将相互作用 $V_(I)(t)$ 写成相互作用哈密顿量密度 $cal(H)(x)$（其中 $x = (t, vb(x))$）在三维空间上的积分：
$
  V_(I)(t)=integral dd(x,3) cal(H)(vb(x),t).
$
将其代入 Dyson 级数，每个时间积分都会与对应的空间积分合并为四维时空积分 $integral dd(x,4)$，于是 $S$ 算符展开为：
$
  S &= bf(T) exp(-i integral dd(x,4) cal(H)(x)) \
    &= 1+sum_(n=1)^infinity (-i)^n/n!
       integral dd(x_1,4) dots.c dd(x_n,4)
       bf(T)[cal(H)(x_1) dots.c cal(H)(x_n)].
$

散射振幅的相对论不变性要求：当同时对入射和出射通道作 Poincaré 变换时，@eq:S-operator 给出的矩阵元保持不变，即 $S$ 必须与自由态上的 Poincaré 变换算符对易：
$
  [S, U_(0)(Lambda, a)] = 0.
$
现在逐项考察 Dyson 展开。每一项都包含四维积分测度、相互作用密度和时间排序。四维积分测度保持不变。
对密度，我们假定它在自由态的 Poincaré 变换下按标量变换，
  $
    U_0^(-1) (Lambda,a) cal(H)(x) U_0 (Lambda,a) = cal(H)(Lambda^(-1) (x-a)).
  $ <eq:interaction-density_scalar>
还需检查时间排序。正时 Lorentz 变换保持类时或类光分离的两个不同事件的先后次序。对于类空分离的两个事件，一个惯性系中较早的事件，在另一个惯性系中却可能较晚。

若类空分离的相互作用密度彼此对易，那么在时间排序中交换这两个算符的位置就不会改变乘积的值，从而使 $bf(T)[cal(H)(x_1) dots.c cal(H)(x_n)]$ 在所有惯性系中保持一致。本节暂将这一微观因果律条件延拓至光锥边界上：
$
  [cal(H)(x),cal(H)(x')]=0, quad (x-x')^2 <= 0, quad x != x'.
$ <eq:microcausality>
等号对应不同事件的类光分离。重合点处的接触项需要单独处理。

除了直接考察有限变换下的 $S$ 矩阵外，我们还可以从无穷小生成元的李代数层面来检验相互作用理论的相对论协变性。采用 Dirac 的*等时动力学形式*（instant form），我们将相互作用对时间平移（能量）和 Lorentz boost 生成元的修正分别记为 $H_I$ 和 $vb(W)$：
$
  H=H_0+H_I, quad vb(K)=vb(K)_0+vb(W),
$ <eq:interaction-generators>
同时保持空间旋转与空间平移的生成元不受相互作用影响：
$
  vb(J)=vb(J)_0, quad vb(P)=vb(P)_0.
$ <eq:interaction-generators-2>

由标量变换性质 @eq:interaction-density_scalar 可知，$H_I = V_(I)(0) = integral dd(x,3) cal(H)(vb(x),0)$ 在等时超平面上的空间积分具有三维旋转和平移不变性，因此自动满足 $[H_I, vb(J)_0] = [H_I, vb(P)_0] = 0$。

然而，*boost 生成元 $vb(K)$ 必须包含相互作用修正项 $vb(W)$*。原因在于 Poincaré 代数中的对易关系 @eq:comm_Poincare 要求：
$
  [K^i, P^j] = -i delta^(i j) H.
$
如果在 @eq:interaction-generators-2 的前提下强行取 $vb(K) = vb(K)_0$，那么对易子左边将退化为 $[K_0^i, P_0^j] = -i delta^(i j) H_0$，从而迫使 $H = H_0$，即只能描述无相互作用的自由理论。

为求出 $vb(W)$ 的具体形式，我们对标量变换式 @eq:interaction-density_scalar 作无穷小 boost 展开（结合 @eq:boost-coordinate 与 @eq:boost-unitary）。坐标空间分量与时间分量的无穷小变化分别贡献右侧的两项导数：
$
  i[cal(H)(vb(x),t),vb(K)_0]
    =t nabla cal(H)(vb(x),t)+vb(x) pdv(,t) cal(H)(vb(x),t).
$
定义相互作用密度的空间一阶矩：
$
  vb(D)(t) := integral dd(x,3) vb(x) cal(H)(vb(x),t).
$
在固定时刻对上述对易关系作全空间积分，并假定场在空间无穷远处的表面项为零（从而 $integral dd(x,3) nabla cal(H) = 0$），可得：
$
  i[V_(I)(t),vb(K)_0] = dv(,t) vb(D)(t).
$
另一方面，由 @eq:interaction-density_scalar 对纯时间平移的变换规律可知 $vb(D)(t) = e^(i H_0 t) vb(D)(0) e^(-i H_0 t)$，求导后给出 $dot(vb(D))(0) = i[H_0, vb(D)(0)]$。在 $t = 0$ 处联立这两个结果，便得到关键恒等式：
$
  i[H_I,vb(K)_0]=dot(vb(D))(0)=i[H_0,vb(D)(0)].
$ <eq:dv_xH>

对比 $[H_0, vb(W)] + [H_I, vb(K)_0] = 0$ 的消去条件，我们恰好可以选取：
$
  vb(W) = -vb(D)(0) = -integral dd(x,3) vb(x) cal(H)(vb(x),0).
$
由 @eq:dv_xH 立即有 $[H_I, vb(K)_0] = -[H_0, vb(W)]$。将 @eq:interaction-generators 代入待检验的 Poincaré 对易关系 @eq:comm_H 中，交叉项恰好完全抵消：
$
  [H,vb(K)] &= [H_0,vb(K)_0]+[H_0,vb(W)]+[H_I,vb(K)_0]+[H_I,vb(W)] \
             &= i vb(P)_0+[H_I,vb(W)].
$
展开余下的双积分对易子：
$
  [H_I,vb(W)]=integral dd(x,3) dd(y,3) vb(x)
       [cal(H)(vb(x),0),cal(H)(vb(y),0)].
$
当 $vb(x) != vb(y)$ 时，等时面上的两点 $(0, vb(x))$ 与 $(0, vb(y))$ 严格类空分离，根据微观因果律 @eq:microcausality，被积对易子恒为零。若重合点 $vb(x) = vb(y)$ 处的接触项对该积分也无贡献，就有 $[H_I, vb(W)] = 0$。结合 @eq:interaction-generators-2 中的 $vb(P) = vb(P)_0$，这就验证了能量与 boost 生成元之间的对易关系：
$
  [H,vb(K)] = i vb(P).
$

== 产生湮灭算符
上一节用一串动量、自旋和粒子种类标记一个散射通道。现在想把一个粒子添到这个通道里，或者从中移走一个粒子。由于粒子数会改变，我们把真空、单粒子态、双粒子态等放在同一个空间中，各个粒子数扇区彼此正交。这就是自由粒子（或渐近粒子）的 Fock 空间。

先看两个全同粒子。交换它们的标签两次，就回到原来的排列。在三维空间中，对服从通常玻色或费米统计的粒子，一次交换由一个固定因子 $epsilon$ 表示，于是 $epsilon^2=1$。玻色子取 $epsilon=+1$，费米子取 $epsilon=-1$。对含有多种粒子的态，我们约定任意两个费米产生算符交换时都带负号，其余交换带正号。记这个因子为 $epsilon_(q r)$，其中 $q=(p,sigma,n)$ 是一个粒子的全部标签。

*添上一个粒子。* 先取归一化真空 $ket(0)$。沿用本节的记号，将产生算符定义为
$
  ket(q)=sqrt(2p^0) a^(dagger)(q) ket(0), quad
  ket(q_1\; q_2\; dots.c\; q_N)
  = (product_(r=1)^N sqrt(2p_r^0)) a^(dagger)(q_1) dots.c a^(dagger)(q_N)ket(0).
$ <eq:fock-creation>
这里态矢采用 @eq:one-particle-normalization 的协变归一化。每添一个粒子，态与算符之间就多一个相应的 $sqrt(2p^0)$。为看清交换符号，以下用 $ket(q_1 dots.c q_N)_a$ 简记裸算符乘积 $a^(dagger)(q_1) dots.c a^(dagger)(q_N)ket(0)$。于是 $a^(dagger)(q)$ 的作用很简单，就是把 $q$ 放在这串标签的最左边。

*两个多粒子态的内积。* 先从一个粒子读出归一化因子。由 @eq:fock-creation 与 @eq:one-particle-normalization，
$
  Delta(q',q) := bra(0)a(q')a^(dagger)(q)ket(0)
   = (2pi)^3 delta^(3)(vb(p')-vb(p)) delta_(sigma' sigma) delta_(n' n),
$ <eq:fock-delta>
其中 $a(q)=(a^(dagger)(q))^dagger$。两个粒子时，左边态的第一个粒子既可能与右边态的第一个粒子配对，也可能与第二个配对。后一种配对要交换一次标签，所以
$
  braket(q'_1 q'_2,q_1 q_2)_a
  &= Delta(q'_1,q_1)Delta(q'_2,q_2) \
  &quad +epsilon_(q_1 q_2) Delta(q'_1,q_2)Delta(q'_2,q_1).
$
对 $N$ 个粒子重复这个配对过程，便得到对所有排列的求和，
$
  braket(q'_1 dots.c q'_M,q_1 dots.c q_N)_a
  = delta_(M N) sum_(pi in S_N) epsilon(pi;q)
    product_(r=1)^N Delta(q'_r,q_(pi(r))).
$ <eq:fock-inner-product>
这里不同粒子数时内积直接取零。$epsilon(pi;q)$ 是把右边的标签排成 $q_(pi(1)),dots.c,q_(pi(N))$ 时各次交换因子的乘积。对同种玻色子，每个排列都贡献正号；对同种费米子，这就是排列的奇偶符号。若用 @eq:fock-creation 中的协变态来写内积，每一对匹配的标签还要乘上 $2p^0$，正好恢复单粒子的协变内积。

*移走一个粒子。* 由于湮灭算符是产生算符的伴随，在内积中把 $a(q)$ 移到另一侧，就相当于在那一侧添上一个标签 $q$。由 @eq:fock-inner-product，这个新标签必须与原态中的某个粒子配对。因此
$
  a(q)ket(q_1 dots.c q_N)_a =
  sum_(r=1)^N (product_(j<r) epsilon_(q q_j)) Delta(q,q_r)
  ket(q_1 dots.c hat(q)_r dots.c q_N)_a .
$ <eq:fock-annihilation>
帽号表示删去第 $r$ 个标签。要移走这个粒子，$a(q)$ 先越过左边的 $r-1$ 个产生算符，这就说明了乘积中的每一个符号。真空中没有可配对的粒子，故 $a(q)ket(0)=0$。

现在让 $a(q)a^(dagger)(r)$ 作用在任意有限粒子态上。按 @eq:fock-annihilation，若移走的是刚添上的粒子，便留下 $Delta(q,r)$ 乘原态。若移走的是原来就有的粒子，结果等于先移走它，再添上 $r$，并乘交换因子 $epsilon_(q r)$。记 $[A(q),B(r)]_epsilon := A(q)B(r)-epsilon_(q r)B(r)A(q)$，就有
$
  [a(q),a^(dagger)(r)]_epsilon &= Delta(q,r) 1, \
  [a^(dagger)(q),a^(dagger)(r)]_epsilon &= [a(q),a(r)]_epsilon=0.
$ <eq:fock-algebra>
第二行来自态的交换性质及其伴随。这样，玻色模式满足对易关系，费米模式满足反对易关系。特别地，对同一个归一化费米波包，连续产生两次所得的态为零。这里动量标签上的等式均按分布理解，乘波包并积分后即为波包算符的关系。

*用产生、湮灭算符展开一般算符。* 在散射问题中，一个算符 $A$ 的作用由它在各入射和出射通道之间的矩阵元决定。我们要证明，所有这些矩阵元都能用正规序乘积重建。所谓正规序，就是把产生算符排在左边、湮灭算符排在右边。记 $dif q$ 表示对离散标签求和并按 $dd(vb(p),3)/(2pi)^3$ 积分，它与 @eq:fock-delta 配对。所求展开形式为
$
  A = sum_(m,n>=0) 1/(m! n!) integral
     dif q'_1 dots.c dif q'_m dif q_1 dots.c dif q_n
     C_(m n)(q'_1,dots.c,q'_m\; q_1,dots.c,q_n) \
  quad times a^(dagger)(q'_1) dots.c a^(dagger)(q'_m) a(q_n) dots.c a(q_1).
$ <eq:fock-normal-expansion>
没有标签的一组省去相应的积分和算符。$C_(0 0)$ 因而是单位算符的系数，取真空期望值便确定了它：$C_(0 0)=bra(0)A ket(0)$。

下一步看一个粒子到一个粒子的矩阵元。单位算符已经贡献了 $C_(0 0)Delta(q',q)$。从 $braket(q',A,q)_a$ 中减去这一项，剩下的正是 $C_(1 1)(q'\;q)$。这个减法很重要，因为多粒子矩阵元中也可能有粒子原样通过，只贡献内积中的 $Delta$ 因子。

一般情形可按外态的总粒子数 $m+n$ 归纳。取 $n$ 个粒子到 $m$ 个粒子的矩阵元。含 $s$ 个湮灭算符、$r$ 个产生算符的正规序项先移走 $s$ 个粒子，再添上 $r$ 个，因而只有 $n-s=m-r>=0$ 才能贡献。若这个差为正，便有粒子原样通过，而该项的阶数 $r+s<m+n$，其核已在前一步确定。减去所有这些已知贡献后，只剩 $r=m,s=n$ 的项。此时所有外线粒子都参加配对，@eq:fock-inner-product 对出、入标签分别给出 $m!$ 和 $n!$ 个等价配对（核对每组标签取相应的交换对称性）。它们恰好抵消 @eq:fock-normal-expansion 的分母。因此把剩余矩阵元取作 $C_(m n)$，就完成了这一步归纳。

对于一些可加性算符，即  $
    F ket(q_1\, q_2\, dots.c\, q_N) = 
    (f(q_1)+ dots.c + f(q_N)) ket(q_1\, q_2\, dots.c\, q_N),
  $
比如 $H,vb(P)$, 我们可以将其写作  $
    F = integral dd(q) f(q) a^(dagger)(q) a(q). 
  $

下面我们考虑*产生算符怎样随参考系变换？* 在自由 Fock 空间中，对称变换逐个作用于粒子，并取真空不变。于是“先添一个粒子，再变换整个态”等于“先变换原态，再添上变换后的粒子”。这把单粒子态的变换律直接提升为算符恒等式。沿用 @eq:normalized-induced-transform，将逆群元 $(Lambda^(-1),-Lambda^(-1)b)$ 作用于态，即得到产生算符的逆共轭变换。记 $q=Lambda^(-1)p$，则
$
  U_0^(-1) (Lambda,b) a^dagger (p,sigma,n) U_0 (Lambda,b)
    = e^(-i b dot.c p) sqrt(q^0/p^0)
      sum_(sigma') D_(sigma' sigma) (W(Lambda^(-1),p)) a^dagger (q,sigma',n).
$ <eq:fock-creation-poincare>
这里用 $b$ 标记时空平移，以免与湮灭算符混淆。能量比来自 @eq:fock-creation：变换前须除以 $sqrt(2p^0)$，将变换后的态写回产生算符时又乘上 $sqrt(2q^0)$。平移相位由 $(-Lambda^(-1)b) dot.c q=-b dot.c p$ 给出。

对有质量粒子，仍用无旋转标准 boost 定义自旋投影，并假定离散对称性保持粒子种类 $n$。由 @eq:parity-massive-state 和 @eq:time-massive-state，记 $tilde(p)=(p^0,-vb(p))$，得到
$
  bf(P)^(-1) a^(dagger)(p,sigma,n) bf(P)
    &= eta_n^* a^(dagger)(tilde(p),sigma,n), \
  bf(T)^(-1) a^(dagger)(p,sigma,n) bf(T)
    &= zeta_n (-1)^(s+sigma) a^(dagger)(tilde(p),-sigma,n).
$ <eq:fock-creation-discrete>
两种操作都保持能量，因此这里的能量比为一。时间反演还使自旋投影反号。对波包使用第二式时，须按 @eq:time-antiunitary 同时复共轭波包系数。

对于 @eq:massless-particle-transform 中的无质量有限螺旋度态，@eq:fock-creation-poincare 中的小群矩阵化为相位 $e^(-i h theta(Lambda,p))$。若态空间支持相应的离散对称性，采用 @prob:massless-discrete 中的相位约定并省略粒子种类指标，有
$
  bf(P)^(-1) a^(dagger) (p,h) bf(P)=eta_(-h)^* (tilde(p)) a^(dagger) (tilde(p),-h), \
  bf(T)^(-1) a^(dagger) (p,h) bf(T)=tau_h (tilde(p)) a^(dagger) (tilde(p),h).
$
这里空间反演翻转螺旋度，时间反演同时翻转动量和角动量，因而保持螺旋度。对这些产生算符恒等式取伴随，即得到湮灭算符的变换律。

== 集团分解原理 <sec:cluster-decomposition>
我们已经看到，$S$ 矩阵满足幺正性、Lorentz 协变性以及因果性。本节我们引入另一条朴素的物理原理——*集团分解原理（Cluster Decomposition Principle）*：_如果两个相互作用的子系统在空间上分离得足够远，那么它们的散射过程应当彼此独立，互不干涉。_

具体而言，以散射过程 $S_(beta_1 beta_2, alpha_1 alpha_2)$ 为例，当我们将第一组粒子态 $(alpha_1, beta_1)$ 与第二组粒子态 $(alpha_2, beta_2)$ 在空间上拉得足够远时，$S$ 矩阵应当退化为两个独立子过程的乘积：
$
  S_(beta_1 beta_2, alpha_1 alpha_2) arrow.r S_(beta_1, alpha_1) S_(beta_2, alpha_2).
$

为了在一般多粒子散射中细致考察这一性质，我们引入 $S$ 矩阵的*连通部分（Connected Part）* $S^C$，并将一般的 $S$ 矩阵元 $S_(beta alpha)$ 展开为所有可能“集团”分解之和：
$
  S_(beta alpha) = sum_("PART") (plus.minus) S^C_(beta_1 alpha_1) S^C_(beta_2 alpha_2) dots.c
$
这里，我们将初态 $alpha$ 和末态 $beta$ 分别划分为若干个互不相交的_集团_：
$
  alpha = alpha_1 alpha_2 dots.c, quad beta = beta_1 beta_2 dots.c.
$
求和号 $sum_("PART")$ 遍历所有可能的集团划分方式（注意：集团内部的粒子重排以及不同集团之间的整体置换不计为新的划分，以避免重复计算）；符号 $(plus.minus)$ 取决于将初、末态重排为各集团顺序时，全同费米子所经历的置换奇偶性（偶置换取正，奇置换取负）。

上述展开式实际上给出了连通部分 $S^C$ 的*递推定义*。为了看清这一点，我们从最简单的单粒子情形出发。假设单粒子态是稳定的（即单粒子既不会衰变为多粒子态，也不会跃迁到真空），则对于初、末态均只有一个粒子的过程，有：
$
  S_(beta alpha) = S^C_(beta alpha) = delta(beta - alpha).
$
在此基础上，我们可以逐阶写出多粒子散射的集团分解：
- 对于 $2 arrow.r 2$ 散射：
  $
    S_(beta_1 beta_2, alpha_1 alpha_2) &= S^C_(beta_1 beta_2, alpha_1 alpha_2) + S^C_(beta_1 alpha_1) S^C_(beta_2 alpha_2) plus.minus S^C_(beta_1 alpha_2) S^C_(beta_2 alpha_1)\ 
    &= S^C_(beta_1 beta_2, alpha_1 alpha_2) + delta(beta_1 - alpha_1) delta(beta_2 - alpha_2) plus.minus delta(beta_1 - alpha_2) delta(beta_2 - alpha_1).
  $
- 对于 $3 arrow.r 3$ 散射：
  $
    S_(beta_1 beta_2 beta_3, alpha_1 alpha_2 alpha_3) &= S^C_(beta_1 beta_2 beta_3, alpha_1 alpha_2 alpha_3)\ 
    & + delta(beta_1 - alpha_1) S^C_(beta_2 beta_3, alpha_2 alpha_3) plus.minus "置换"\ 
    & + delta(beta_1 - alpha_1) delta(beta_2 - alpha_2) delta(beta_3 - alpha_3) plus.minus "置换".
  $
- 对于 $4 arrow.r 4$ 散射：
  $
    S_(beta_1 beta_2 beta_3 beta_4, alpha_1 alpha_2 alpha_3 alpha_4) &= S^C_(beta_1 beta_2 beta_3 beta_4, alpha_1 alpha_2 alpha_3 alpha_4)\ 
    & + delta(beta_1 - alpha_1) S^C_(beta_2 beta_3 beta_4, alpha_2 alpha_3 alpha_4) plus.minus "置换"\ 
    & + delta(beta_1 - alpha_1) delta(beta_2 - alpha_2) S^C_(beta_3 beta_4, alpha_3 alpha_4) plus.minus "置换"\ 
    & + S^C_(beta_1 beta_2, alpha_1 alpha_2) S^C_(beta_3 beta_4, alpha_3 alpha_4) plus.minus "置换"\
    & + delta(beta_1 - alpha_1) delta(beta_2 - alpha_2) delta(beta_3 - alpha_3) delta(beta_4 - alpha_4) plus.minus "置换".
  $
依此类推，任意高阶的连通部分 $S^C_(beta alpha)$ 均可由低阶项唯一地递推确定。

现在回到集团分解原理。当初、末态中的一部分粒子在空间上远离其余粒子时，它们之间不应发生真实的物理相互作用，这在数学上等价于要求*所有跨越两个分离集团的连通部分均趋于零*，即 $S^C_(beta' alpha') arrow.r 0$。以 $4 arrow.r 4$ 散射为例，若令第一组粒子 $(beta_1 beta_2, alpha_1 alpha_2)$ 远离第二组粒子 $(beta_3 beta_4, alpha_3 alpha_4)$，则所有同时包含两组粒子的连通部分 $S^C$ 全部消失，原式自然退化为：
$
  S_(beta_1 beta_2 beta_3 beta_4, alpha_1 alpha_2 alpha_3 alpha_4) &arrow.r S^C_(beta_1 beta_2, alpha_1 alpha_2) S^C_(beta_3 beta_4, alpha_3 alpha_4) \ 
  & + (delta(beta_1 - alpha_1) delta(beta_2 - alpha_2) plus.minus delta(beta_1 - alpha_2) delta(beta_2 - alpha_1))
  S^C_(beta_3 beta_4, alpha_3 alpha_4) \ 
  & + (delta(beta_3 - alpha_3) delta(beta_4 - alpha_4) plus.minus delta(beta_3 - alpha_4) delta(beta_4 - alpha_3))
  S^C_(beta_1 beta_2, alpha_1 alpha_2)\ 
  & + (delta(beta_1 - alpha_1) delta(beta_2 - alpha_2) plus.minus delta(beta_1 - alpha_2) delta(beta_2 - alpha_1))\ 
  & quad times (delta(beta_3 - alpha_3) delta(beta_4 - alpha_4) plus.minus delta(beta_3 - alpha_4) delta(beta_4 - alpha_3))\
  &= S_(beta_1 beta_2, alpha_1 alpha_2) S_(beta_3 beta_4, alpha_3 alpha_4).
$
这正是集团分解原理所期望的因子化形式。

为了揭示集团分解原理对相互作用结构的深层限制，我们进一步将 $S^C_(beta alpha)$ 变换到坐标空间进行考察：
$
  S^C_(vb(x_1') vb(x_2') dots.c ; vb(x_1) vb(x_2) dots.c) &= 
  integral dd(vb(p_1'), 3) dd(vb(p_2'), 3) dots.c dd(vb(p_1), 3) dd(vb(p_2), 3) dots.c\
  & quad times
  e^(i vb(p_1') dot.c vb(x_1')) e^(i vb(p_2') dot.c vb(x_2')) dots.c e^(-i vb(p_1) dot.c vb(x_1)) e^(-i vb(p_2) dot.c vb(x_2)) 
  S^C_(vb(p_1') vb(p_2') dots.c ; vb(p_1) vb(p_2) dots.c).
$
首先分析动量空间矩阵元 $S^C_(vb(p_1') vb(p_2') dots.c ; vb(p_1) vb(p_2) dots.c)$ 的结构。由于完整的 $S$ 矩阵具有时空平移不变性，由 $S^C$ 的递推定义不难归纳出，$S^C_(beta alpha)$ 同样保持平移不变性。这意味着动量空间的 $S^C$ 必然包含一个整体四维动量守恒的 $delta$ 函数因子：
$
  S^C_(vb(p_1') vb(p_2') dots.c ; vb(p_1) vb(p_2) dots.c) = (2pi)^4 delta^(4)(sum p_f - sum p_i) M_(vb(p_1') vb(p_2') dots.c ; vb(p_1) vb(p_2) dots.c).
$

现在考虑将粒子 $1$ 的初、末态坐标同时平移一个大矢量 $vb(a)$（即 $vb(x_1) arrow.r vb(x_1) + vb(a)$，$vb(x_1') arrow.r vb(x_1') + vb(a)$，且 $abs(vb(a)) arrow.r oo$），使其远离其余所有粒子。此时积分中将出现一个快速振荡的相位因子 $e^(i (vb(p_1') - vb(p_1)) dot.c vb(a))$：
$
  S^C_(vb(x_1') + vb(a), vb(x_2') dots.c ; vb(x_1) + vb(a), vb(x_2) dots.c) &= 
  integral dd(vb(p_1'), 3) dd(vb(p_2'), 3) dots.c dd(vb(p_1), 3) dd(vb(p_2), 3) dots.c \,
  e^(i (vb(p_1') - vb(p_1)) dot.c vb(a))\ 
  & quad times
  e^(i vb(p_1') dot.c vb(x_1')) e^(i vb(p_2') dot.c vb(x_2')) dots.c e^(-i vb(p_1) dot.c vb(x_1)) e^(-i vb(p_2) dot.c vb(x_2)) 
  S^C_(vb(p_1') vb(p_2') dots.c ; vb(p_1) vb(p_2) dots.c).
$
如果散射振幅 $M_(vb(p_1') vb(p_2') dots.c ; vb(p_1) vb(p_2) dots.c)$ 中只包含弱于 $delta$ 函数的非解析性（例如极点或支割线），那么在积分掉整体的 $delta^(4)(sum p_f - sum p_i)$ 后，余下的动量（包括 $vb(p_1')$ 与 $vb(p_1)$）仍可独立连续变化。根据 *Riemann–Lebesgue 引理*，当 $abs(vb(a)) arrow.r oo$ 时，高频振荡因子 $e^(i (vb(p_1') - vb(p_1)) dot.c vb(a))$ 的积分必定趋于零：
$
  lim_(abs(vb(a)) arrow.r oo) S^C_(vb(x_1') + vb(a), vb(x_2') dots.c ; vb(x_1) + vb(a), vb(x_2) dots.c) = 0.
$
反之，倘若 $M_(vb(p_1') vb(p_2') dots.c ; vb(p_1) vb(p_2) dots.c)$ 中额外包含了一个诸如 $delta^(4)(p_1' - p_1)$ 的奇异因子，它就会强制锁定 $vb(p_1') = vb(p_1)$，从而消除振荡相位，导致上述积分在 $abs(vb(a)) arrow.r oo$ 时不再为零，直接违背集团分解原理。

综上所述，*集团分解原理在动量空间中的等价表述为*：连通部分 $S^C_(beta alpha)$ 包含且仅包含一个整体的四维动量守恒因子 $(2pi)^4 delta^(4)( sum p_f - sum p_i)$，而剥离该因子后的振幅 $M_(beta alpha)$ 中不再含有任何额外的 $delta$ 函数奇异性。
   






== 弹性散射的相移与 Breit–Wigner 共振 <sec:breit-wigner>
在散射实验中，除了改变探测器的角度，还可以连续调节束流能量。有时初、末态的粒子种类始终不变，散射截面却在某一窄能量区间内显著隆起，形成尖锐的峰。为了理解这类共振峰的起源，我们从最简单的情形出发：两个可区分的无自旋粒子在质心系中发生弹性散射，且所考察的能区仅开放这一个散射通道。

记质心系总能量为 $E = sqrt(s)$，初、末态相对三动量的大小均为 $k$，散射角为 $theta$。采用 @eq:problem-invariant-amplitude 的不变振幅约定，@eq:problem-cross-section 在此给出
$
  (dif sigma)/(dif Omega) = abs(cal(M)(s,theta))^2/(64pi^2 s)
    = abs(f(E,theta))^2, quad f(E,theta) := (cal(M)(s,theta))/(8pi E).
$ <eq:elastic-cm-amplitude>

*从动量态到分波态。* 记总四动量为 $P = p_1 + p_2$。由 @eq:one-particle-normalization 与 @eq:problem-invariant-amplitude，平面波基底下 $S = 1 + i T$ 的矩阵元写作
$
  braket(p'_1 p'_2,S,p_1 p_2) = braket(p'_1 p'_2,p_1 p_2)
    + i(2pi)^4 delta^(4)(P' - P) cal(M)(s,z),
$
其中 $z = vb(n)' dot.c vb(n) = cos theta$，$vb(n)$ 与 $vb(n)'$ 分别是质心系中第一粒子的入射与出射方向。时空平移不变性守恒了总四动量 $P$；一旦固定 $P$，质心能量 $E$ 随之确定，而能量关系 $E = E_1 + E_2$（$E_j = sqrt(k^2 + m_j^2)$）又唯一固定了动量大小 $k$。因此，双粒子平面波态剩余的自由度仅为球面上的方向矢量。

为了将平面波基变换到角动量基，需先确定单位立体角在两体完备关系中的测度权重。记单粒子洛伦兹不变测度 $dif pi_j = dd(vb(p)_j,3)/((2pi)^3 2E_j)$，插入总四动量的恒等积分，由 @eq:problem-invariant-phase-space 得
$
  dif pi_1 dif pi_2 = (dd(P,4))/((2pi)^4) dif Phi_2, quad
  dif Phi_2 = (k^2 dif k dif Omega)/(16pi^2 E_1 E_2) delta(E - E_1 - E_2).
$
在质心系中利用 $dv(E_1 + E_2, k) = (k E)/(E_1 E_2)$ 积去径向自由度，即得 $dif Phi_2 = w(E) dif Omega$，其中相空间权重为 $w(E) = k/(16pi^2 E)$。将 $ket(p_1 p_2)$ 简记为 $ket(P\,vb(n))$，其归一化内积必须与上述测度对偶：
$
  braket(P'\,vb(n)',P\,vb(n)) = (2pi)^4 delta^(4)(P' - P)
    (delta_(Omega)(vb(n)',vb(n)))/(w(E)),
$
其中 $delta_Omega$ 为相对于立体角测度 $dif Omega$ 的球面 $delta$ 函数。据此，用球谐函数对不同方向的平面波态作线性叠加，便构造出确定角动量的分波态：
$
  ket(P\,ell m) = sqrt(w(E)) integral dif Omega Y_(ell m)(vb(n)) ket(P\,vb(n)).
$ <eq:elastic-partial-state>
将 @eq:elastic-partial-state 代入内积，两个平方根因子恰好抵消方向态归一化中的 $1/w(E)$，球谐函数的正交归一性随即给出 $braket(P'\,ell' m', P\,ell m) = (2pi)^4 delta^(4)(P' - P) delta_(ell' ell) delta_(m' m)$。由于 $S$ 与质心系空间旋转对易，且当前只有一个无自旋双粒子通道，每个轨道角动量 $ell$ 对应的不可约表示仅出现一次；由 Schur 引理，$S$ 在分波基下必为对角矩阵，其对角元 $S_(ell)(E)$ 与磁量子数 $m$ 无关。

现在显式计算本征值 $S_(ell)(E)$。恒等算符贡献 $1$；对相互作用项 $i T$，剥离总四动量守恒因子 $(2pi)^4 delta^(4)(P' - P)$ 后，按 @eq:elastic-partial-state 得到 $i w(E)$ 乘以角积分
$
  I = integral dif Omega' dif Omega
    Y_(ell' m')^* (vb(n)') cal(M)(s,z) Y_(ell m)(vb(n)).
$
将不变振幅按 Legendre 多项式展开：
$
  cal(M)(s,z) = 16pi sum_(L=0)^infinity (2L+1) t_(L)(E) P_(L)(z), \
  t_(ell)(E) = 1/(32pi) integral_(-1)^1 dif z P_(ell)(z) cal(M)(s,z).
$ <eq:elastic-invariant-partials>
代入球谐函数加法定理 $P_(L)(z) = (4pi)/(2L+1) sum_M Y_(L M)(vb(n)') Y_(L M)^* (vb(n))$，入射方向积分选出 $L = ell, M = m$，出射方向积分再给出 $ell' = ell, m' = m$，从而 $I = 64pi^2 t_(ell)(E) delta_(ell' ell) delta_(m' m)$。乘回 $i w(E)$ 并加上恒等项，便得到分波 $S$ 矩阵元：
$
  S_(ell)(E) = 1 + 2i rho(E) t_(ell)(E), quad rho(E) = (2k)/E .
$ <eq:elastic-s-eigenvalue>
由于所考虑能区只有弹性通道开放，幺正性 $S^dagger S = 1$ 直接归结为 $abs(S_ell) = 1$。引入实参数 $delta_ell (E)$ 参数化其相位，@eq:elastic-s-eigenvalue 化为
$
  S_(ell)(E) = e^(2i delta_ell) = 1 + 2i rho(E) t_(ell)(E),
  quad t_(ell)(E) = (e^(i delta_ell) sin delta_ell)/(rho(E)).
$
这里的 $delta_ell$ 称为第 $ell$ 分波的_相移_。相位中的因子 $2$ 源于径向波的渐近行为：对短程相互作用，记 $chi = k r - ell pi/2$，自由径向波正比于 $sin(chi)/r$。散射不改变入射球面波振幅，只给出射球面波乘上因子 $S_ell$，于是渐近径向波变为
$
  (S_ell e^(i chi) - e^(-i chi))/(2i r)
    = e^(i delta_ell) sin(chi + delta_ell)/r ,
$
相比于自由解，其径向振荡相位恰好平移了 $delta_ell$。

将 @eq:elastic-invariant-partials 代入 @eq:elastic-cm-amplitude（这等价于将入射平面波沿束流轴作分波展开并扣除自由出射波），立即得到散射振幅 $f(E,theta)$ 的分波展开：
$
  f(E,theta) &= 1/k sum_(ell=0)^infinity (2ell+1) a_(ell)(E) P_(ell)(cos theta), \
  a_(ell)(E) &:= (S_ell - 1)/(2i)
      = e^(i delta_ell) sin delta_ell = 1/(cot delta_ell - i).
$ <eq:elastic-partial-waves>
对照 @eq:elastic-s-eigenvalue 可见 $a_(ell)(E) = rho(E) t_(ell)(E)$。对全立体角积分时，Legendre 多项式的正交性消去不同分波之间的干涉项，总弹性截面分解为各分波截面之和：
$
  sigma_"el" = sum_(ell=0)^infinity sigma_ell, quad
  sigma_(ell)(E) = (4pi)/(k^2)(2ell+1) sin^2 delta_(ell)(E).
$ <eq:elastic-partial-cross-section>
当某个分波的相移穿过 $delta_ell = pi/2$（模 $pi$）时，该分波截面达到幺正性允许的上限 $(4pi)/(k^2)(2ell+1)$。相移随能量变化的快慢，直接决定了这一增强表现为宽缓的起伏，还是集中在极窄能区内的尖锐峰。

物理散射中相对动量取正实值。若将能量 $E = sqrt(s)$ 解析延拓到复平面，则必须指明平方根函数的分支选取。由两体运动学关系解出 $k$，@eq:elastic-s-eigenvalue 中的相空间因子可写为
$
  rho(E) = (sqrt((s - s_+)(s - s_-)))/s, quad s_(plus.minus) = (m_1 plus.minus m_2)^2 .
$ <eq:elastic-rho-sheets>
以下聚焦于两有质量粒子的弹性阈值 $s_+$ 附近。我们沿实轴区间 $[s_+, +infinity)$ 切开弹性支割线。在第一黎曼面（_物理片_）上，从上半平面趋近物理散射区 $s + i 0^+$（$s > s_+$）时取 $k > 0$；绕过分支点 $s_+$ 穿过该割线后，$k$ 与 $rho$ 均改变符号，即进入第二黎曼面（_非物理片_）。例如，对阈下实能量 $s < s_+$，由上半平面绕行至阈下实轴给出物理片上的 $k = +i kappa$（$kappa > 0$），而第二片上则对应 $k = -i kappa$。

复平面上究竟哪一片会出现极点，取决于具体的相互作用动力学。由 @eq:elastic-s-eigenvalue，物理实轴上的逆分波振幅为 $1/t_ell = rho cot delta_ell - i rho$。记 $A_(ell) := rho cot delta_ell$。注意弹性散射幺正性完全锁定了逆振幅的虚部，而动力学信息则包含在实函数 $A_(ell)$ 中；在仅跨越弹性割线、避开其他左割线或非弹性奇点的邻域内，$A_(ell)$ 可光滑地跨割线解析延拓。将物理片上的相空间分支记为 $rho_"I"$，由于跨过弹性割线后有 $rho_"II" = -rho_"I"$，两张黎曼面上的逆振幅分别为
$
  1/t_(ell,"I") = A_(ell) - i rho_"I", quad
  1/t_(ell,"II") = A_(ell) + i rho_"I".
$ <eq:elastic-inverse-sheets>
求两者的零点位置，即可判别极点的物理属性：

- *束缚态与虚态*：在阈下实轴（$E < m_1 + m_2$），物理片上有 $rho_"I" = 2i kappa / E$。若某能量 $E_B$ 处满足 $A_(ell)(E_B) + 2kappa / E_B = 0$，则物理片分波振幅出现极点。此时出射径向波 $e^(i k r)\/r = e^(-kappa r)\/r$ 在无穷远处指数衰减，对应可归一化的稳定_束缚态_。若阈下实轴极点落在第二片（$k = -i kappa$），对应的径向波随 $r$ 指数增长，不可归一化，称为_虚态_（如核子自旋单态中的近阈虚态）。
- *共振态*：从物理散射区的上沿 $s + i 0^+$ 垂直向下穿过弹性割线，便进入第二片的下半能量平面。由于解析延拓保持割线上的连续性，$rho_"II"$ 在此区域与上沿物理值 $+rho(E)$ 连续相接（而 $rho_"I"$ 在下半平面则与上沿反号）。若第二片下半平面存在靠近实轴的极点 $E_p = E_R - i Gamma/2$（$Gamma > 0$），满足 $A_(ell) (E_p) + i rho_"I" (E_p) = 0$，它虽不位于物理片，却会在紧邻的实轴散射区留下显著的能量共振结构。

读 @fig:elastic-pole-map 时，先在左上图沿物理散射区的上沿移向阈值，再绕到阈下。此时 $k=+i kappa$，在右图中沿正虚轴寻找束缚态。若从散射区上沿直接向下穿过割线，则接到左下图的第二片。靠近实轴的共振极点位于 $E_R$ 下方，其纵向距离为 $Gamma\/2$。

#figure(
  image("/fig/rho-sheets.svg", width: 100%),
  caption: [正能量弹性阈值 $E_"th"=m_1+m_2$ 附近的两张能量片（左）及局部 $rho$ 平面（右）。虚线是割线，空心圆是阈值，对应 $rho=0$。叉号示意分波振幅可能出现的极点，位置由 @eq:elastic-inverse-sheets 决定。],
) <fig:elastic-pole-map>

现在从第二片的极点回到实验可测的实能量。设 @eq:elastic-inverse-sheets 给出一个孤立的简单极点 $E_p=E_R-i Gamma/2$，在约一个峰宽的范围内远离其他奇点和阈值。沿物理区上沿延拓至第二片，极点使 $S_ell$ 含有因子 $1/(E-E_p)$。另一方面，对实能量有 $abs(S_ell)=1$。由于实轴上 $E-E_p$ 和 $E-E_p^*$ 的模相等，可以把同时体现极点和弹性幺正性的因子提出，余下的平滑相位记为背景相移 $delta_"bg"$。于是物理实轴上有
$
  S_(ell)(E) = e^(2i delta_("bg")(E)) (E-E_p^*)/(E-E_p)
    = e^(2i delta_("bg")(E)) (E-E_R-i Gamma/2)/(E-E_R+i Gamma/2).
$ <eq:elastic-pole-phase>
忽略背景相移时，在 $E arrow.r E_R$ 处分子与分母恰好相反，故 $S_ell=-1$。由 $S_ell=e^(2i delta_ell)$ 可知，相移在这一点穿过 $pi/2$（模 $pi$）。要看它穿过得有多快，将 @eq:elastic-pole-phase 代入 $cot delta_ell=i(S_ell+1)/(S_ell-1)$，得到
$
  cot delta_(ell)(E) approx (E_R - E)/(Gamma\/2), quad
  (dif delta_ell)/(dif E) bar.v_(E_R) = 2/Gamma > 0.
$
可见，相移斜率中的 $Gamma$ 正是极点到实轴距离的两倍。若背景相移不可忽略，总相移穿过 $pi/2$ 的能量一般会偏离极点实部。将此线性近似代入 @eq:elastic-partial-waves 与 @eq:elastic-partial-cross-section，可得
$
  a_(ell)(E) approx (Gamma/2)/(E_R - E - i Gamma/2), \
  sigma_(ell)(E) approx (4pi)/(k_R^2)(2ell+1)
       (Gamma/2)^2/((E - E_R)^2 + (Gamma/2)^2), quad k_R = k(E_R).
$ <eq:breit-wigner-elastic>
这就是弹性散射中经典的_Breit–Wigner 线形_，其中峰附近缓慢变化的运动学因子 $1/k^2$ 已取在共振中心 $E_R$ 处。由上式可见，截面在 $E = E_R$ 处达到极大，在 $E = E_R plus.minus Gamma/2$ 处降至峰值的一半，故参数 $Gamma$ 即为共振峰的半高全宽（FWHM）。

#figure(
  image("/fig/breit-wigner-line.svg", width: 92%),
  caption: [孤立窄共振的 Breit–Wigner 线形。将 @eq:breit-wigner-elastic 的分波截面除以峰值，两侧半高点的能量差为 $Gamma$，对应 @fig:elastic-pole-map 中极点到实轴距离的两倍。],
) <fig:breit-wigner-line>

这一能量宽度同时具有清晰的时间含义。将 @eq:breit-wigner-elastic 中的振幅 $a_(ell)(E)$ 延拓至复能量平面，它恰在下半平面 $E_p = E_R - i Gamma/2$ 处具有一阶极点（正是前述第二片共振极点的局域近似）。作傅里叶变换回到时间域，对 $t > 0$ 在下半能量平面闭合围道拾取该极点，所得散射态的时间演化振幅正比于 $e^(-i E_R t) e^(-Gamma t/2)$，相应的存活概率按 $e^(-Gamma t)$ 指数衰减。因此在指数衰减近似下，共振中间态的平均寿命为 $tau = 1/Gamma$.
== 练习
#exercise(title: "")[证明：@eq:subgroup_Lambda]


#exercise(title: "")[证明：@eq:comm_Poincare]

#exercise(title: "")[证明：@eq:comm_JK 和 @eq:comm_H]



#exercise(title: "")[证明：@eq:inf_rot]

#exercise(title: "")[证明：对于有质量的单粒子表示，$W(R,p)=R$，其中 $R$ 是空间旋转。]
#exercise(title: "")[证明：@eq:massless-particle-transform。]
#exercise(title: "")[证明：@eq:comm_PT。]

#exercise(title: "")[证明：@eq:dv_xH。]


== 习题


#problem(title: "无质量粒子的空间反演与时间反演", label: <prob:massless-discrete>)[
  考虑 @eq:helicity-eigenstate 中的普通无质量有限螺旋度态，并假定所需离散变换可以在所讨论的态空间中实现。记螺旋度算符为 $hat(h)=vb(J) dot.c vb(P)/abs(vb(P))$，并沿用 @eq:time-reversed-momentum 中的 $tilde(p)$。为简化记号，省略粒子种类标签。

  + 由 @eq:comm_PT 证明
    $
      bf(P)^(-1)hat(h)bf(P)=-hat(h), quad
      bf(T)^(-1)hat(h)bf(T)=hat(h).
    $
    说明空间反演改变螺旋度的符号，而时间反演保持螺旋度。

  + 在不含额外内部简并的情形下，将态的变换写为
    $
      bf(P)ket(p\,h)=eta_h (p)ket(tilde(p)\,-h), quad
      bf(T)ket(p\,h)=tau_h (p)ket(tilde(p)\,h).
    $
    显式给出 $eta_h (p) ,tau_h (p)$. 


]

#problem(title: "Kramers 简并与二能级系统", label: <prob:kramers>)[
  在自旋 $1/2$ 的 $J_3$ 本征基中，以 $cal(C)$ 表示对态分量取复共轭，取
  $
    bf(T)=-i sigma_2 cal(C), quad
    H=epsilon_0 I+vb(d) dot.c vb(sigma),
  $
  其中 $sigma_i$ 为 Pauli 矩阵，$epsilon_0$ 与 $vb(d)$ 均为实数。

  + 直接计算 $bf(T)^2$ 和 $bf(T)^(-1)sigma_i bf(T)$。结合 @eq:time-square-spin.

  + 若这个二维子空间在时间反演下封闭，求 $bf(T)^(-1)H bf(T)=H$ 对 $vb(d)$ 的限制，并与 @eq:kramers-orthogonality 的一般论证比较。讨论保持时间反演对称性的扰动能否劈裂一个孤立的 Kramers 对。

  + 加入 Zeeman 项 $H_B=-mu vb(B) dot.c vb(sigma)$，其中 $mu$ 为实常数。证明时间反演将 $H(vb(B))$ 变为 $H(-vb(B))$。当非零外磁场作为固定参数时，为什么不能继续用 Kramers 定理保证简并？求此时二能级的能量差。

  + 对平移不变的自旋 $1/2$ 系统，改取
    $
      H(vb(p))=epsilon_(0)(vb(p))I+vb(d)(vb(p)) dot.c vb(sigma).
    $
    由 $bf(T)H(vb(p))bf(T)^(-1)=H(-vb(p))$ 求两个系数函数的奇偶性。以 $vb(d)(vb(p))=v vb(p)$ 为例，说明时间反演对称性为何不保证一般固定非零动量处的两条能带简并，并指出连续动量空间中时间反演不变的动量点。
]

#pagebreak(weak: true)

#problem(title: "从单粒子自旋矩阵到 Fock 空间的总自旋", label: <prob:fock-total-spin>)[
  考虑一种有质量、自旋为 $s$ 的粒子，取 $hbar=1$，并沿用 @eq:massive-particle-transform 中的自旋基底。单粒子自旋矩阵 $s_i$ 仅改变自旋状态而保持动量不变。如何利用 @eq:fock-normal-expansion 中的正规序产生与湮灭算符，在任意有限粒子态上实现各粒子自旋之和？

  + 先取 $s=1/2$，并只保留一个归一化的空间波包模式。记自旋向上（$u$）与向下（$d$）模式的湮灭算符分别为 $a_u,a_d$，粒子数算符为 $N_r=a_r^dagger a_r$。要将一个自旋向下的粒子翻转为向上，在算符乘积中应先湮灭哪个模式、再产生哪个模式？据此写出 $S_+$、$S_-$ 与 $S_z$ 的二次量子化表达式，并检验它们在两个单粒子态上的作用。

  + 回到一般自旋 $s$ 与连续动量的情形，考虑算符
    $
      S_i = sum_(sigma',sigma) integral dd(vb(p),3)/(2pi)^3
        a^(dagger)(vb(p),sigma') (s_i)_(sigma' sigma) a(vb(p),sigma).
    $ <eq:problem-fock-spin>
    利用 @eq:fock-algebra 计算普通对易子 $[S_i,a^(dagger)(vb(k),tau)]$，证明其结果为 $sum_(sigma') a^(dagger)(vb(k),sigma') (s_i)_(sigma' tau)$。请分别检验玻色子与费米子情形：在费米子情形中，将产生算符移过双线性算符乘积时，两个交换负号分别源自哪一步？并用 @eq:fock-delta 核对动量积分的归一化。

  + 将 $S_i$ 依次移过 @eq:fock-creation 中的 $N$ 个产生算符，再利用 $S_i ket(0)=0$。写出所得的 $N$ 项之和，说明每个粒子的自旋指标恰好被 $s_i$ 作用一次。由此解释为何 @eq:problem-fock-spin 仅由一对产生与湮灭算符构成，便足以给出任意粒子数态的总自旋。

  + 已知单粒子自旋矩阵满足 $[s_i,s_j]=i epsilon_(i j k)s_k$，利用上一问的结果证明 Fock 空间中的总自旋算符同样满足 $[S_i,S_j]=i epsilon_(i j k)S_k$。最后考虑一个动量波函数不具球对称性的单粒子波包：在空间旋转下，除了自旋指标外，波包还有什么部分发生了变化？据此区分此处构造的总自旋 $vb(S)$ 与 @eq:comm_JK 中的总角动量（旋转生成元）$vb(J)$。
]

#problem(title: "紧束缚链上的电子跃迁与自旋旋转", label: <prob:tight-binding>)[
  考虑一条由 $L>=3$ 个格点构成的开链（两端不相连），每个格点含有一个局域轨道，可容纳自旋向上或向下的电子。记 $c_(j sigma)^dagger$ 为在格点 $j$ 处产生自旋为 $sigma$ 的电子的算符，单电子态记为 $ket(j\,sigma)=c_(j sigma)^dagger ket(0)$。取局域轨道能量为零，假设电子仅在相邻格点间跃迁，且左右两个方向的单粒子跃迁矩阵元均为实数 $-t$；跃迁过程中电子自旋保持不变，并忽略电子间的相互作用。

  + 设一个自旋向下的电子初始位于内部格点 $j$。仿照 @prob:fock-total-spin 中翻转自旋的构造，写出将该电子从格点 $j$ 移至 $j+1$ 的算符，再通过取厄米共轭写出反向跃迁算符。据此构造整条开链的跃迁哈密顿量 $H_"hop"$，并说明每条最近邻键在求和中应出现几次，才能使双向跃迁矩阵元均为 $-t$。

  + 利用 @eq:fock-algebra 在离散正交基下的反对易关系，计算 $H_"hop" ket(j\,arrow.b)$。分别写出内部格点（$2 <= j <= L-1$）与左端点（$j=1$）的结果，核对所构造的算符是否准确还原了单粒子跃迁矩阵。若右邻格点 $j+1$ 已被另一个同自旋电子占据，向右跃迁项作用于该双电子态的结果是什么？

  + 写出整条链的总自旋升算符 $S_+$。先在单电子态上比较“先翻转自旋再跃迁”与“先跃迁再翻转自旋”两种操作顺序，再利用费米子反对易关系严格证明 $[H_"hop",S_+]=0$ 在整个 Fock 空间中成立。结合 $S_-=S_+^dagger$ 以及总自旋的角动量对易关系，说明该紧束缚模型具有怎样的全局自旋旋转对称性。

  + 保持自旋守恒的跃迁机制不变，但令自旋向上与自旋向下电子的跃迁矩阵元分别取不同的实数 $-t_u$ 与 $-t_d$。重新计算 $[H_"hop",S_+]ket(j\,arrow.b)$，找出完整自旋旋转对称性得以恢复的条件；并解释为何即使在 $t_u!=t_d$ 时，总自旋的 $z$ 分量 $S_z$ 仍然守恒。
]

#problem(title: "多变量概率中的矩、累积量、集团分解与 Wick 定理", label: <prob:cumulant-wick>)[
  在 @sec:cluster-decomposition 中，一个散射矩阵元可以写成若干连通部分 $S^C$ 的乘积，再对集团的划分求和。概率论中也有这样的展开。考虑实随机向量 $vb(X)=(X_1,dots.c,X_N)$，其联合概率密度为 $P(vb(X))$。记系综平均为
  $
    ⟨ f(vb(X)) ⟩ = integral dd(vb(X),N) P(vb(X))f(vb(X)).
  $
  为了把各阶矩收在同一个函数里，给每个 $X_i$ 配一个实参数 $J_i$，定义矩生成函数及累积量生成函数
  $
    Z(vb(J))=⟨ exp(sum_(i=1)^N J_i X_i) ⟩, quad W(vb(J))=ln Z(vb(J)).
  $
  假设 $Z$ 在原点的某个邻域内有限。记 $partial_i=partial/(partial J_i)$，尖括号的下标 $c$ 表示累积量。对源求导后取 $vb(J)=0$，分别得到
  $
    mu_(i_1 dots.c i_n) &= ⟨ X_(i_1) dots.c X_(i_n) ⟩
        = (partial_(i_1) dots.c partial_(i_n) Z)(0), \
    kappa_(i_1 dots.c i_n) &= ⟨ X_(i_1) dots.c X_(i_n) ⟩_c
        = (partial_(i_1) dots.c partial_(i_n) W)(0).
  $

  + *矩如何分解为集团？* 从 $Z=e^W$ 出发，分别写出一至四阶矩用累积量表示的展开式。以四阶为例，两个二阶累积量的乘积可以出现几种不同的配对？归纳证明
    $
      ⟨ product_(r=1)^n X_(i_r) ⟩ =
      sum_(pi in cal(P)_n) product_(B in pi)
      ⟨ product_(r in B) X_(i_r) ⟩_c .
    $ <eq:problem-moment-partitions>
    这里 $cal(P)_n$ 是位置集合 $\{1,dots.c,n\}$ 的所有无序分拆。即使两个位置取相同的指标 $i_r$，分拆时仍须区分这两个位置。实随机变量的乘积可以交换，每个分拆都取正号。

  + *两个独立集团之间还剩下哪些项？* 将变量分成两组 $A,B$，设联合密度分解为 $P_(A)(vb(X)_A)P_(B)(vb(X)_B)$。先求 $Z$ 如何分解，再说明为什么 $W$ 的任何同时涉及两组源的混合导数都为零。由此证明，只要一个累积量至少从每组各取一个变量，它就消失。回到 @eq:problem-moment-partitions，说明留下的分拆如何与两组各自的分拆一一配对，并由此推出两组单项式的平均因子化。进一步，直接用联合密度证明，对各自可积的可观测量有
    $
      ⟨ cal(O)_(A)(vb(X)_A) cal(O)_(B)(vb(X)_B) ⟩
        = ⟨ cal(O)_(A)(vb(X)_A) ⟩ ⟨ cal(O)_(B)(vb(X)_B) ⟩ .
    $
    将这里混合累积量的消失与 @sec:cluster-decomposition 中两个集团相距很远时连通散射部分的极限相比较。

  + *高斯分布为什么只留下两两配对？* 设 $vb(X)$ 服从零均值高斯分布，协方差矩阵 $Sigma$ 对称正定，
    $
      P(vb(X))=exp(-vb(X)^T Sigma^(-1) vb(X)/2)/sqrt((2pi)^N det Sigma).
    $
    在带源的高斯积分中配方，求 $Z$ 和 $W$，验证二阶累积量是 $Sigma_(i j)$，三阶及更高阶累积量均为零。结合零均值条件和 @eq:problem-moment-partitions，证明奇数阶矩为零，而偶数阶矩满足 Wick 定理（Isserlis 定理）
    $
      ⟨ X_(i_1) dots.c X_(i_(2m)) ⟩
        = sum_(pi in cal(M)_(2m)) product_(\{a,b\} in pi) Sigma_(i_a i_b).
    $
    这里 $cal(M)_(2m)$ 是把 $2m$ 个位置分成无序对的全部方式。先为位置 $1$ 选择搭档，再对剩余位置重复这一步，验证共有 $(2m-1)!!$ 种配对。
]

#problem(title: "从散射矩阵的幺正性到光学定理", label: <prob:optical-theorem>)[
  两束粒子碰撞后可以进入许多不同的末态。为什么只看前向弹性振幅，就能知道所有通道合起来的总截面？沿用 @eq:one-particle-normalization，令 $S=1+i T$，并在剥去恒等项和旁观粒子项后定义
  $
    braket(f,T,i)=(2pi)^4 delta^(4)(P_f-P_i) cal(M)_(f i).
  $ <eq:problem-invariant-amplitude>
  因而 @sec:cluster-decomposition 中直接从 $S^C$ 提出的振幅为 $M=i cal(M)$。以下取稳定的两粒子入态，固定入射自旋。

  + 从 $S^dagger S=1$ 导出 $T-T^dagger=i T^dagger T$。取同一入态的对角矩阵元，在右边插入所有物理末态的完备关系。为什么右边既包含弹性通道，也包含运动学允许的非弹性通道？

  + 定义 $N$ 体 Lorentz 不变相空间与全同粒子计数因子
    $
      dif Phi_N (P)=(2pi)^4 delta^(4)(P-sum_r k_r)
        product_(r=1)^N (dd(vb(k)_r,3))/((2pi)^3 2 E_r),
      quad C_f=product_a N_a! .
    $ <eq:problem-invariant-phase-space>
    其中 $N_a$ 为末态中第 $a$ 类全同粒子的数目，积分遍历带标签的全部末态动量。先对一般初末动量提出两边共有的四动量守恒因子，再取前向极限，证明
    $
      2 op("Im") cal(M)_(i i)=sum_f 1/C_f integral dif Phi_(N_f)(P_i) abs(cal(M)_(f i))^2 .
    $
    求和包括末态种类与自旋。这里“前向”要求出射动量和自旋标签逐一回到所选的入态。

  + 记 $F=sqrt((p_1 dot.c p_2)^2-m_1^2 m_2^2)$。用 @eq:problem-cross-section 中的不变通量 $4F$ 将右边改写为总截面，导出 $op("Im") cal(M)_(i i)=2 F sigma_"tot"$。在质心系验证 $F=sqrt(s) p_i^*$，其中 $p_i^*$ 是入射三动量的大小。若实验使用非极化粒子束，等式两边应怎样对入射自旋取平均？
]

#problem(title: "从跃迁概率到衰变率与散射截面", label: <prob:decay-cross-section>)[
  沿用 @eq:problem-invariant-amplitude 与 @eq:problem-invariant-phase-space，取 $c=hbar=1$。先把平面波放进体积 $V$ 的盒子，观察时长记为 $Delta t$。一个初态粒子的盒归一化因子为 $(2 E V)^(-1/2)$，一个末态粒子的动量求和为 $V dd(vb(k),3)/(2pi)^3$。可使用大盒、长时间极限中的替换 $[(2pi)^4 delta^(4)(Q)]^2 -> V Delta t (2pi)^4 delta^(4)(Q)$。

  + *从概率到率。* 对 $r$ 个入射粒子，先将所有外态换成单位归一化的盒态，再对末态计数。说明为何末态的体积因子消去，而单位时间的微分跃迁概率为
    $
      dif R_(r -> N)=V^(1-r)/C_f
        (product_(a=1)^r 1/(2 E_a)) abs(cal(M)_(f i))^2 dif Phi_(N)(P_i).
    $
    以下按需要对未观测的末态自旋求和，对非极化初态自旋取平均，用 $overline(abs(cal(M))^2)$ 表示结果。

  + *一个母粒子衰变为 $N$ 个粒子。* 令母粒子的质量为 $m_A$、四动量为 $P$，在窄宽度近似下用单粒子态制备它。取 $r=1$，写出静止系中的微分衰变宽度 $dif Gamma=overline(abs(cal(M))^2) dif Phi_(N)(P)/(2m_A C_f)$。在母粒子能量为 $E_A$ 的实验室系中，对同一批末态积分，证明单位实验室时间的总衰变率是静止系宽度的 $m_A/E_A$ 倍，并用固有时解释这一因子。

  + *两个粒子散射为两个粒子。* 对过程 $1+2 -> 3+4$ 取 $r=2$。把盒中的跃迁率除以入射通量 $F/(E_1 E_2 V)$，证明
    $
      dif sigma=overline(abs(cal(M))^2)/(4F C_f) dif Phi_(2)(p_1+p_2).
    $ <eq:problem-cross-section>
    引入 $s=(p_1+p_2)^2$、$t=(p_1-p_3)^2$、$u=(p_1-p_4)^2$，验证 $s+t+u=sum_(a=1)^4 m_a^2$。在质心系用四动量守恒消去 $vb(p)_4$ 和出射动量的大小，导出
    $
      (dif sigma)/(dif Omega^*)=1/(64pi^2 s C_f) (p_f^*)/(p_i^*) overline(abs(cal(M))^2).
    $
    星号标记质心系，$p_f^*$ 为出射三动量的大小。用 $lambda(x,y,z)=(x-y-z)^2-4y z$ 将 $p_i^*,p_f^*$ 写成 $s$ 与各粒子质量的函数。

  + *同一碰撞的两种描述。* 在固定靶实验室系中取 $p_2=(m_2,vb(0))$。证明 $s=m_1^2+m_2^2+2m_2 E_1$、$F=m_2 abs(vb(p)_1)$，并与 @prob:optical-theorem 的质心系通量比较。对非极化散射，先在质心系把 $t$ 写成散射角 $theta^*$ 的函数，再对方位角积分，导出
    $
      (dif sigma)/(dif t)=overline(abs(cal(M))^2)/(16pi C_f lambda(s,m_1^2,m_2^2)).
    $
    以可区分末态为例，在两个参考系中分别用实测四动量构造 $t$。
]

#problem(title: "量子体系的热平衡与配分函数", label: <prob:thermal-equilibrium>)[
  考虑一个量子体系，其 Hilbert 空间为 $cal(H)$，
  Hamilton 算符 $H$ 具有一组完备的正交归一本征态
  $
    H ket(r) = E_r ket(r), quad
    braket(r,s) = delta_(r s).
  $
  为简单起见，首先假定 $cal(H)$ 是有限维的。
  我们考虑由 $N$ 个相同但可区分的此类量子体系构成的孤立复合体系。
  假定各子体系之间存在微弱的相互作用，使得能量可以交换，
  但相互作用能本身可以忽略，因此复合体系的 Hamilton 算符近似为
  $
    H_"tot" = sum_(i=1)^N H_i.
  $
  设复合体系的总能量为 $E$，其中处于本征态 $ket(r)$ 的
  子体系数目为 $N_r$。假定给定能量壳内的所有微观态具有
  相同的统计权重，并取自然单位制 $k_B=1$。

  + 写出宏观分布 $Set(N_r)$ 所满足的归一化条件与能量约束，
    并证明与该宏观分布相对应的微观态数目为
    $
      Omega(Set(N_r)) = (N!)/(product_r N_r!).
    $
    在 $N >> 1$ 的极限下，利用 Stirling 公式证明
    $
      ln Omega approx -N sum_r p_r ln p_r,
      quad p_r = N_r/N.
    $

  + 利用 Lagrange 乘子法，在归一化条件与能量约束下
    极大化 $ln Omega$，证明最概然分布具有如下形式
    $
      p_r = 1/Z(beta) exp(-beta E_r),
    $
    其中
    $
      Z(beta) = sum_r exp(-beta E_r)
    $ <eq:quantum-partition-function>
    称为体系的配分函数。证明上述驻值对应于极大值。

  + 定义单个子体系的平衡熵与平均能量分别为
    $
      S = -sum_r p_r ln p_r, quad
      U = sum_r p_r E_r.
    $
    证明
    $
      S = ln Z + beta U, quad
      U = -dv(ln Z, beta).
    $
    在 Hamilton 算符保持不变的条件下，导出
    $
      dd(S) = beta dd(U).
    $
    结合热力学中温度的定义
    $
      1/T = dv(S, U),
    $
    说明 Lagrange 乘子 $beta$ 的物理意义。

  + 利用 Hamilton 算符的谱分解
    $
      H = sum_r E_r ketbra(r),
    $
    将配分函数 @eq:quantum-partition-function 写为
    $
      Z(beta) = op("Tr") exp(-beta H).
    $
    定义热平衡密度算符
    $
      rho_beta = sum_r p_r ketbra(r),
    $
    证明
    $
      rho_beta = exp(-beta H)/Z(beta),
    $ <eq:thermal-density-operator>
    并验证其 Hermitian 性、半正定性以及归一化条件
    $op("Tr") rho_beta = 1$。

  + 对于任意可观测量 $A$，定义其热平衡期望值为
    $
      expval(A)_beta = sum_r p_r braket(r, A, r).
    $
    证明
    $
      expval(A)_beta
      &= op("Tr")(rho_beta A) \
      &= (op("Tr")(exp(-beta H) A))/
        (op("Tr") exp(-beta H)).
    $ <eq:thermal-expectation-value>
    进一步证明平均能量及能量涨落满足
    $
      expval(H)_beta &= -dv(ln Z, beta), \
      expval(H^2)_beta - (expval(H)_beta)^2
        &= dv(ln Z, beta, 2).
    $

  + 假定体系具有非简并基态 $ket(0)$，证明在零温极限下
    $
      lim_(beta -> infinity) rho_beta = ketbra(0),
    $
    从而
    $
      lim_(beta -> infinity) expval(A)_beta
      = braket(0, A, 0).
    $
    若基态具有简并性，上述结果将如何改变？
    讨论将上述热平衡描述推广至无限维 Hilbert 空间时，
    配分函数需要满足什么条件。
]

#problem(title: "正频模、真空与 Bogoliubov 变换", label: <prob:bogoliubov>)[
  在一个给定的全局双曲时空上，考虑满足 $(square_g+m^2)phi=0$ 的自由实标量场，其中 $square_g=nabla_mu nabla^mu$。对两个复解定义 Klein–Gordon 内积
  $
    (f,g)_"KG" = i integral_Sigma dif Sigma^mu
      (f^* nabla_mu g-g nabla_mu f^*),
  $ <eq:problem-kg-product>
  其中 $Sigma$ 是类空 Cauchy 超曲面，法向取未来指向。假定解在空间无穷远充分衰减，或采用无通量边界条件。

  + 证明 @eq:problem-kg-product 与 $Sigma$ 的选择无关。解释这一内积在整个复解空间上不是正定的，并说明为什么还需要选择正频子空间才能定义粒子。

  + 选取两套完备模 $u_i$ 和 $v_r$，它们分别满足 $(u_i,u_j)_"KG"=delta_(i j)$、$(u_i^*,u_j^*)_"KG"=-delta_(i j)$、$(u_i,u_j^*)_"KG"=0$，$v_r$ 满足同样的关系。定义
    $
      v_r = sum_i (alpha_(r i) u_i+beta_(r i) u_i^*).
    $ <eq:problem-bogoliubov-modes>
    用内积表示 $alpha_(r i)$ 和 $beta_(r i)$，并证明
    $
      alpha alpha^dagger-beta beta^dagger=I, quad
      alpha beta^T-beta alpha^T=0.
    $
    _提示：_ 分别计算 $(v_r,v_s)_"KG"$ 和 $(v_r,v_s^*)_"KG"$，注意内积对第一个变量反线性。

  + 将同一个场算符展开为
    $
      phi = sum_i (a_i u_i+a_i^dagger u_i^*)
        = sum_r (b_r v_r+b_r^dagger v_r^*),
    $
    其中 $[a_i,a_j^dagger]=delta_(i j)$，其余对易子为零。求 $b_r$ 与 $a_i,a_i^dagger$ 的关系，并验证 $b_r$ 也满足玻色对易关系。定义 $a_i ket(0_u)=0$，计算 $bra(0_u) b_r^dagger b_r ket(0_u)$，证明其结果为 $sum_i abs(beta_(r i))^2$。

  + 当 $beta=0$ 时，两种模选择是否定义同一个真空？比较 @eq:problem-bogoliubov-modes 与 @eq:normalized-induced-transform：为什么一般 Bogoliubov 变换并非只对单粒子自旋指标作幺正混合？讨论一般非平稳时空缺少全局类时 Killing 对称性时，为什么不能直接照搬 Minkowski 真空和单粒子态的定义。
]


#problem(title: "膨胀背景中的粒子产生", label: <prob:cosmological-particles>)[
  考虑四维空间平直的 FLRW 背景
  $
    dif s^2 = a^(2)(eta)(dif eta^2-dif vb(x)^2),
  $
  其中 $a(eta)>0$ 是光滑尺度因子，$eta$ 是共形时间。取满足 $(square_g+m^2)phi=0$ 的最小耦合实标量场，并假定 $a(eta)$ 在遥远过去、未来分别趋于正常数 $a_- ,a_+$，其导数趋于零。

  + 对空间 Fourier 模写 $phi_(vb(k))(eta)=chi_(vb(k))(eta)/a(eta)$，推导
    $
      chi_vb(k)'' + Omega_vb(k)^(2)(eta) chi_vb(k)=0, quad
      Omega_vb(k)^2 = abs(vb(k))^2+m^2 a^2-a''/a.
    $ <eq:problem-flrw-mode>
    这里撇号表示对 $eta$ 求导。说明 $vb(k)$ 是共动波矢，物理动量为 $vb(k)/a$。

  + 定义渐近频率 $omega_+ = sqrt(abs(vb(k))^2+m^2 a_+^2)$、$omega_- = sqrt(abs(vb(k))^2+m^2 a_-^2)$，并限于二者非零的模。入射正频解满足
    $
      chi_vb(k)^"in"(eta) arrow.r e^(-i omega_- eta)/sqrt(2omega_-)
      quad (eta arrow.r -infinity).
    $
    将它在未来展开为
    $
      chi_vb(k)^"in"(eta) arrow.r
      (alpha_vb(k) e^(-i omega_+ eta)+beta_vb(k) e^(i omega_+ eta))/sqrt(2omega_+).
    $
    利用 Wronskian 守恒证明 $abs(alpha_vb(k))^2-abs(beta_vb(k))^2=1$。结合 @prob:bogoliubov，求入真空中出粒子的平均占据数，并解释空间平移不变性为何使产生的粒子具有相反的共动动量。

  + 为获得可解析的例子，单独考虑有效振子方程 $chi''+Omega^(2)(eta)chi=0$，令 $Omega=omega_-$（$eta<0$）、$Omega=omega_+$（$eta>0$）。匹配 $chi$ 与 $chi'$，求 $alpha,beta$，验证
    $
      abs(beta)^2 = (omega_+-omega_-)^2/(4omega_+ omega_-).
    $
    这一阶跃模型只用于模拟有效频率的快速变化，不将不连续的尺度因子直接代入 @eq:problem-flrw-mode。比较 $omega_+=omega_-$ 的极限，并说明对始终满足 $Omega^2>0$ 的光滑演化，绝热条件 $abs(Omega'/Omega^2) << 1$ 如何抑制正负频混合。

  + 讨论在曲时空中“粒子产生”的定义依赖哪些渐近条件。背景提供或吸收能量，与完整系统中的能量守恒是否矛盾？为什么不能由“曲率非零”直接推出每一种场、每一种背景都产生粒子？
]

#problem(title: "Rindler 坐标、加速与时间演化", label: <prob:rindler>)[
  在四维 Minkowski 时空的右楔区 $x>abs(t)$，引入坐标
  $
    t = rho sinh(a tau), quad x = rho cosh(a tau),
    quad rho>0, quad a>0,
  $ <eq:problem-rindler-map>
  横向坐标 $y,z$ 保持不变。参数 $a$ 具有逆长度量纲。

  + 由 @eq:problem-rindler-map 推导线元
    $
      dif s^2 = (a rho)^2 dif tau^2-dif rho^2-dif y^2-dif z^2.
    $
    求固定 $rho,y,z$ 的观察者的固有时与固有加速度。证明只有在 $rho=1/a$ 时，$tau$ 才等于固有时，固有加速度才等于参数 $a$。指出这一度规虽然分量依赖坐标，时空曲率仍为零。

  + 求时间流矢量 $partial_tau$，证明其等于 $a(x partial_t+t partial_x)$。结合 @eq:boost-coordinate，说明 $tau arrow.r tau+Delta tau$ 对应哪一个快度的 boost。该变换与 Minkowski 时间平移是否相同？

  + 在无质量场的右行波部分，令 $u=t-x$、$xi=a^(-1)ln(a rho)$。证明
    $
      u=-a^(-1)e^(-a(tau-xi)).
    $
    将惯性正频波 $e^(-i omega u)$ 写成 $tau,xi$ 的函数。解释它为何不是单一的 $tau$ 频率模，并说明仅有这一观察还不足以确定正负频混合的系数或温度。

  + 画出左右 Rindler 楔区及加速视界。结合本章真空的 Lorentz 不变性，解释以下两件事为何不矛盾：有限 boost 保持 Minkowski 真空不变；加速观察者以不同的时间演化和可观测区域定义粒子。
]

#problem(title: "Bogoliubov 关联与 Unruh 热谱", label: <prob:unruh>)[
  延续 @prob:rindler，考虑自由实标量场。右、左楔区分别按未来指向的 Rindler 时间定义湮灭算符 $b_R,b_L$。下面只考察一对匹配的频率为 $omega>0$ 的模，省略其余标签，并采用模离散化的双振子描述：$[b_R,b_R^dagger]=[b_L,b_L^dagger]=1$，左右算符彼此对易。连续频率情形中的表达式应按谱或波包理解。

  可使用以下模解析延拓的结果，而不必在本题中重做 Fourier 积分：定义正 Minkowski 频率的 Unruh 模湮灭算符
  $
    d_1 = (b_R-q b_L^dagger)/sqrt(1-q^2), quad
    d_2 = (b_L-q b_R^dagger)/sqrt(1-q^2), quad
    q=e^(-pi omega/a).
  $ <eq:problem-unruh-bogoliubov>
  此处 $omega$ 相对于 @eq:problem-rindler-map 中的 $tau$ 定义，且 $d_1 ket(0_M)=d_2 ket(0_M)=0$。$d_1,d_2$ 对应惯性正频模的线性组合，并非单个惯性平面波算符。

  + 验证 $d_1,d_2$ 的玻色对易关系。反解 $b_R$，直接计算 Minkowski 真空中的右楔区平均占据数，证明
    $
      bra(0_M) b_R^dagger b_R ket(0_M) = 1/(e^(2pi omega/a)-1).
    $ <eq:problem-unruh-number>
    将它与 @prob:bogoliubov 的结果联系起来，辨认其中的 Bogoliubov 系数。

  + 在双振子近似中展开 $ket(0_M)=sum_(n,m>=0) c_(n m) ket(n)_R ket(m)_L$。利用两个真空条件求系数和归一化，证明只有 $n=m$ 的项保留，且相邻非零系数之比为 $q$。

  + 对左楔区取偏迹，求右楔区约化密度矩阵 $rho_R$，并将其写成 $Z^(-1)exp(-H_R/T_tau)$ 的形式，其中 $H_R=omega b_R^dagger b_R$。求 $T_tau$，并由 @prob:rindler 中的固有时关系证明固定 $rho$ 处的局域温度满足
    $
      T_"loc" = 1/(2pi rho) = A/(2pi),
    $
    其中 $A$ 是该观察者的固有加速度。恢复单位，写出温度与 $hbar,c,k_B,A$ 的关系。

  + 比较全局纯态与约化热态，说明热性来自忽略哪一部分自由度。解释为什么 Unruh 效应既不要求非零时空曲率，也不表示对惯性真空实施一次有限 Lorentz 变换就产生了粒子。最后指出，@eq:problem-unruh-bogoliubov 中给定的 $q$ 才是将一般双模关联与具体 Unruh 温度联系起来的物理输入。
]

#remark()[进一步阅读：#link("https://arxiv.org/html/gr-qc/0308048v3")[Jacobson，曲时空量子场讲义，§4–5、§6.3.4]；#link("https://preskill.caltech.edu/ph236c/Preskill_QFT_curved_spacetime.pdf")[Preskill，曲时空量子场讲义，§3.5、§4]。以上习题采用本书的度规与模展开约定。
] 

