# 从原讲义到本册

参照 [Notes-in-Physics 的 QFT 提交 bfff6ce](https://github.com/ZhouRui-xzit/Notes-in-Physics/tree/bfff6cecd9d6d8207180b24c765faddcd1c583ea)。下面比较的是该次提交中的源码。新工程可独立编译，没有把旧讲义的正文或附件搬入本分支。

## 先分清实际入口与计划

[原入口](https://github.com/ZhouRui-xzit/Notes-in-Physics/blob/bfff6cecd9d6d8207180b24c765faddcd1c583ea/main.typ) 在第一部实际引入 ch1、ch3、ch4、ch5。ch2 和附录的引入行被注释。原导言只留了前言环境，后四部在入口里只有分部标题。目录中某个主题有文件，并不意味着原书已经排出了对应的章。

[原模板](https://github.com/ZhouRui-xzit/Notes-in-Physics/blob/bfff6cecd9d6d8207180b24c765faddcd1c583ea/lib.typ) 以整书样式统筹封面、目录、页眉和编号。[记号库](https://github.com/ZhouRui-xzit/Notes-in-Physics/blob/bfff6cecd9d6d8207180b24c765faddcd1c583ea/some_let.typ) 把常用数学命令和定理环境集中导出。本册保留单一导入口、物理记号和从计算问题引出定义的叙述次序。用 Typst 原生计数器和可分页的正文块处理命题与习题，使长证明可以自然跨页。

## 内容如何衔接

| 原稿位置 | 新位置 | 取舍依据 |
| --- | --- | --- |
| [ch1 的 Lorentz 对称性、粒子态与离散变换](https://github.com/ZhouRui-xzit/Notes-in-Physics/blob/bfff6cecd9d6d8207180b24c765faddcd1c583ea/content/part1/ch1.typ#L219) | 《量子力学》第二部，本册第 1、3 章回顾 | 单粒子 Hilbert 空间中的幺正表示先讲。构造局域场时再引入场指标上的有限维表示，避免混淆两类空间。 |
| [渐近态、产生湮灭、集团分解与相移](https://github.com/ZhouRui-xzit/Notes-in-Physics/blob/bfff6cecd9d6d8207180b24c765faddcd1c583ea/content/part1/ch1.typ#L590) | 《量子力学》第 9 至 12 章，本册第 1、11、12 章 | 先会从振幅算计数率，再解释局域场怎样给出振幅。这里保留 S 矩阵约定、质量壳、孤立极点与共振的区别。 |
| [ch2 正则形式](https://github.com/ZhouRui-xzit/Notes-in-Physics/blob/bfff6cecd9d6d8207180b24c765faddcd1c583ea/content/part1/ch2.typ) | 《经典力学与场论》的 Noether 定理、约束与场，本册第 4、19 章 | 已有长篇源码，但未在原入口启用。经典约化与量子规范固定分开讲。群表示的预备知识回到《微积分与代数学》。 |
| [ch3 自由量子场](https://github.com/ZhouRui-xzit/Notes-in-Physics/blob/bfff6cecd9d6d8207180b24c765faddcd1c583ea/content/part1/ch3.typ) | 本册第 2 至 6 章 | 保留标量、旋量、矢量的构造。把 Maxwell 与 Proca 的自由度相邻比较，再集中说明因果性、统计与 CPT 所需条件。 |
| [ch4 路径积分与泛函形式](https://github.com/ZhouRui-xzit/Notes-in-Physics/blob/bfff6cecd9d6d8207180b24c765faddcd1c583ea/content/part1/ch4.typ#L1869) | 本册第 9 至 16 章 | 分开算符、泛函和谱三种描述。先拿到关联函数与散射的关系，再用同一个四次标量模型比较有效作用量、质量定义、尺度流和不同截断。 |
| [谱表示到 LSZ 的过渡](https://github.com/ZhouRui-xzit/Notes-in-Physics/blob/bfff6cecd9d6d8207180b24c765faddcd1c583ea/content/part1/ch4.typ#L2336) | 本册导论与第 11、12 章 | 原文已讨论单粒子与连续谱，LSZ 部分只开了头。新导论从两根相位指针算出能级的权重，再追踪零动量下一个稳定粒子在两点函数里留下的项。多点函数和波包极限留给第 12 章。 |
| ch5 的微扰与 Yukawa 例子，part2、part3 的规范理论提纲 | 本册第 7、8、17 至 20 章 | 让相互作用绘景和 Wick 定理先于路径积分。树图、圈图、Ward 恒等式和渐近自由按计算依赖逐层展开。 |
| part4 的对称性破缺、电弱理论与分散的热场论题目 | 本册第 21 至 24 章 | 先讨论全局对称性的破缺，再讨论规范冗余和反常抵消。有限温度与格点极限放入专题，热平衡和线性响应的基础由《热力学与统计力学》承担。 |

## 继续写作时的约定

1. 保留自然单位与时间正号。一个态用协变归一化，三动量积分测度含 `1/(2E)`。不要在换到另一套文献记号时单独改外线的因子。
2. 时间排序两点函数采用含分子 `i` 的约定。按复变量取留数会得到 `iZ`，除去 `i` 后才是谱权重。每条外线只除一次 `sqrt(Z)`。
3. 质量、留数和曲率质量应分别说明定义。复平面的 `i0` 是边界处方，有限寿命的共振另有物理宽度。
4. 保持 [物理记号入口](template/lib.typ)、[标签与编号](template/mathematics.typ) 和 [本册约定](book.typ) 一致。封面与图形用本地源码生成。没有使用原稿的封面照片、预编译 PDF 或机器路径。

上表中只有新导论属于已写正文。其余位置均为后续写作安排。
