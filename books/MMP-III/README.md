# I.3　数学物理方法 · 微分几何

*Mathematical Methods of Physics III · Differential Geometry*

一条走回起点的路，能使角度增加多少？

[正式稿](main.pdf)　·　[排版样张](examples/specimen.pdf)　·　[导论原稿](chapters/00-introduction.typ)　·　[目录源文件](outline.typ)

本册完成了导论《走完一圈，势函数去了哪里？》和书前、书后部分。附录按 A、B、C 单独编号，共 21 章、3 篇附录、96 节。第 2 页合排扉页、前言和阅读指南，第 3 页的目录只列已排出的内容。规划页上的数字是章、节编号，未写的章节不占正文页。

会把位移投影到一个方向上，会求正弦和反正切的导数，就可以读导论。若熟悉《微积分与代数学》中的曲线积分，可直接把第二只表的读数看成一个积分。

## 从本目录编译

本目录可以整体取出，作为 `MMP-III` 分支的根。编译无需上级目录、生成脚本或另外九册。用 Typst 0.15.0（已测试 3ae52774）运行以下命令。

```sh
typst compile main.typ
typst compile examples/specimen.typ --root .
```

第一条生成 `main.pdf`，第二条生成 `examples/specimen.pdf`。从子目录编译样张时请仍以本册为根。本模板版本为 1.2.0，固定使用 [physica 0.9.8](https://typst.app/universe/package/physica/)、[CeTZ 0.5.2](https://typst.app/universe/package/cetz/) 与 [Lilaq 0.6.0](https://typst.app/universe/package/lilaq/)。尚未缓存依赖时，需要首次联网取包。

默认环境是 Windows 中文字体 SimSun（宋体）与 Noto Sans SC，西文正文和数学分别使用 Typst 内置 Libertinus Serif 与 New Computer Modern Math。工程不附带字体。用 `typst fonts` 查看本机的实际家族名。若另一台机器只装了 Noto Sans SC，可在两条命令末尾加 `--input "serif=Noto Sans SC"`。若要指定自己的宋体和黑体，可在 [字体配置](template/typography.typ) 中调整 `serif`、`sans`，或传入同名 `--input`。未安装的字体须先安装或通过 `--font-path` 指向本地字体目录。更换字体后请复查换行和页码。

## 第一次续写

在 [本册配置](book.typ) 中可填写 `author`、阅读说明和符号约定。默认署名为空。下面的演示把一小段测试文字挂在第一章《点集拓扑的语言》第 1 节《开集、基与连续映射》下。可随时用正式正文替换。

新建 `chapters/demo.typ`，放入以下内容。

```typst
#import "../template/lib.typ": *
#import "../figures/geometry.typ": geometry

#section(1)

设 $x,y$ 为实数，记两数之差为 $d$。
$ d^2 = x^2 - 2 x y + y^2 . $ <eq:demo-distance>

#theorem[平方非负][恒有 $x^2+y^2 >= 2 x y$。] <thm:demo-square>
#proof[由 @eq:demo-distance 和 $d^2 >= 0$ 即得。]

@thm:demo-square 的等号成立当且仅当 $x=y$。

#illustration(geometry(), [本册导论中的示意图。]) <fig:demo>
图形的调用方式见 @fig:demo。本册文献条目示例见 @eliashberg。
```

在 [入口](main.typ) 中用下一段替换 `#publish((:))`，重新编译正式稿。编译器会添加分部页、章首页、正文目录和书签。测试后可移除这一项，原有导论不受影响。

```typst
#publish((
  pointset: include "chapters/demo.typ",
))
```

- [规划](outline.typ) 中每行开头是本章的稳定键。括号内依次为章名和节名。改标题只改这一行。每个章节文件用 `#section(1)`、`#section(2)` 等取标题，可跳写。加入新章时在对应分部增加同样的条目，在 `#publish` 内登记同名键和章节文件。正文按规划顺序排，尚未登记的章只出现在规划页。
- 规划页末尾的 `sheets` 按分部号分组。一行 `(1, 2)` 让第一、二部合排。`(3, (4, 1, 2))` 表示排第三部和第四部的前两章，余下部分应在下一行列全。模板检查是否漏排或重复。较长标题和新增章节可能需要重分组。
- 常规章与节的跳转目标为 `<ch:pointset>` 和 `<sec:pointset-1>`。使用 `@sec:pointset-1` 引用已写的节。改节序时请一起调整该章的 `#section(n)` 和引用。顶层章标题由模板创建，章内不必重复写一级标题。
- 导论以 `#opening` 开始，使用 `#topic` 划分小节，按第 0 章计数。`#leaf()` 在排版需要时才另起一页。普通长正文可以让 Typst 自然分页。右下或左下的页码返回目录。

## 新段与公式续文

正文每个自然段首行空两字，包含章、节标题后的首段，图表后的首段，定理与习题里的首段。段首直接键入第一个字，无需另敲两个全角空格。目录、题号、图注、表格和索引按各自的栏位对齐。

**句号结束一句，空行开始一段。** 公式后面直接换行，下一句仍在原段内，排版时从左缘接写。公式后面留一整行空白，下一段首行就空两字。逗号、句号、公式编号、引用标签和自动翻页都不参与分段。

下例可接在上面的 `chapters/demo.typ` 末尾。第一个式子以句号结束，下一句仍接写。第二个式子之后换了讨论的对象，因而留一个空行。

```typst
小球沿直线匀速行驶，取出发点为原点，则
$ x=v t . $ <eq:demo-motion>
把时间加倍，位移也加倍，故
$ x(2t)=2 v t . $

若改为匀加速运动，这个比例还成立吗？
```

- 在导论、`#publish` 收录的章、附录和定理类环境中，模板已处理上述规则。空行也可写成 `#parbreak()`。不编号的 `#eqfree[$ x=v t . $]` 使用同一规则。只包一条公式的 `#align(center)[…]` 或 `#block[…]` 也可直接接写。若证明以行间式结束，证毕号跟在末式里。
- 需要覆盖默认行为时，把一整段普通文字交给 `#resume[同段接写。]` 或 `#new-par[另起一段。]`。它们只接受一个段落。手工创建的嵌套文本块可写作 `#block[#prose[正文内容]#parbreak()]`，使内部公式也按空行分段。
- 对照 [样张第 6 页](examples/specimen.pdf#page=6) 和 [对应源码](examples/paragraphs.typ)。彩色短线长两字。逻辑集中在 [段落规则](template/paragraphs.typ)，默认字号和行距在 [字体配置](template/typography.typ)。

## 公式、插图与引用

| 用途 | 书写方式 |
| --- | --- |
| 公式 | 行间式自动编号。用 `<eq:...>` 标注、`@eq:...` 引用。用 `#eqfree[...]` 包裹不编号的行间式。多行推导在等号前以 `&` 对齐。函数商写作 `$ (G (2r))/(G (r)) $`，含导数的分子同样要成组，如 `$ (s''(0))/(s(0)) $`。跨文件标签须全书唯一，建议把章节键写在标签里。 |
| 物理记号 | 直接使用 `dv`、`pdv`、`dd`、`bra`、`ket`、`braket`、`tensor`、`times.o`。如 `$ dv(x^3,x) = 3 x^2 $`。多项分子和分母请各自加括号，带下标的函数与参数间留空格。 |
| 论述 | `definition`、`theorem`、`lemma`、`proposition`、`corollary`、`postulate`、`principle`、`example` 共用一条编号，均按 `#theorem[题名][正文]` 书写。证明、注记与小结用 `proof`、`note`、`summary`。 |
| 习题 | `#problems()` 排习题标题，`#exercise[题名][题干]` 单独计数，`#hint[提示内容]` 可选。给题目加标签 `<ex:demo>`，再写 `#solution(<ex:demo>)[简答正文]`，题目会链接到书末简答，简答的题号点回原题。 |
| 插图与表格 | 用 `illustration`、`paired`、`tabular` 与 `book-table`，图注放图下、表题放表上。可直接复制 [样张源码](examples/specimen.typ) 中的调用。 |
| 索引与文献 | `#term[术语]` 显示并索引，`#key[术语]` 仅记录位置。索引按首次出现排列，同页合并。向 [文献库](references.bib) 增加条目，在正文用 `@键名` 引用。只排已引用条目。 |

## 本册图形与纸面

[封面](figures/cover.typ) 绘制“角坐标的螺旋覆盖”。[示意图](figures/geometry.typ) 和 [函数图](figures/plot.typ) 在编译时直接计算，调整参数后应同时核对正文、图注和 [样张中的读数计算](examples/local.typ)。

纸型为 A4（210 × 297 mm）。内侧 22 mm，外侧 18 mm，上 20 mm，下 19 mm。版心 170 × 258 mm，正文 12 pt，一行约 40 个汉字。内外边距随页码镜像，双面打印用原尺寸、长边翻转，封面计入物理页码。改纸张见 [封面尺寸](template/cover.typ) 和 [页边距](template/layout.typ)。

| 主色 | 辅色 | 强调 | 封面纸 | 浅填色 | 渐变终点 |
| --- | --- | --- | --- | --- | --- |
| `#413877` | `#5E62AF` | `#AB4B24` | `#F1F1F9` | `#DFE2F6` | `#209295` |

修改 [本地主题](template/theme.typ) 即可换色。封面线条按曲线参数由主色经辅色过渡到终点色。正文用 `#182529`，图注与辅助说明用 `#43565C`，链接和节标题用主色。对照曲线同时使用线型或点形，黑白打印时仍可按图例区分。
