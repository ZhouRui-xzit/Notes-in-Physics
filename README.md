# 理论物理笔记集

**八卷十册　·　Typst 模板 1.2.0　·　A4 双面稿**

解压整套文件，在浏览器打开 [本地书架](index.html)。点击封面读全册，点击书名查看章节、习题与源码。按 `/` 搜索，按 `Esc` 返回。检索覆盖书名、导论标题、主题索引、习题和规划目录。例如，搜“波包”能找到量子力学的推导，搜“LSZ”能定位到量子场论的规划页。书架及其缩略图可离线查看。

[系列设计与导读](output/pdf/系列设计与导读.pdf) 收录十张封面、色板、三种试排、正文跨页和逐册检验。关心公式分段可直接看 [第 20 页](output/pdf/系列设计与导读.pdf#page=20)，比较页边距看 [第 21 页](output/pdf/系列设计与导读.pdf#page=21)。有些阅读器会忽略链接中的页码，这时可直接输入对应的物理页码。

## 读哪一册

每册已经写完整一篇导论，另有前言、阅读指南、习题简答、参考文献与索引。十册合计 23 道导论习题。第 3 页的“目录”只列已经排出的正文。“全书规划”列出后续拟写的 225 章、3 篇附录及合计 912 节，正文留给作者续写。第一卷由前三册合成。

| 卷 | 正式稿 | 直接读导论 | 续写 | 单册 ZIP |
| --- | --- | --- | --- | --- |
| I.1 | [实数上的数学结构](books/MMP-I/main.pdf) | [只看速度表，能知道走了多远吗？](books/MMP-I/main.pdf#page=6) | [写作指南](books/MMP-I/README.md) | [MMP-I](output/branches/MMP-I.zip) |
| I.2 | [微积分与代数学](books/MMP-II/main.pdf) | [一根弦需要多少个坐标？](books/MMP-II/main.pdf#page=8) | [写作指南](books/MMP-II/README.md) | [MMP-II](output/branches/MMP-II.zip) |
| I.3 | [微分几何](books/MMP-III/main.pdf) | [走完一圈，势函数去了哪里？](books/MMP-III/main.pdf#page=8) | [写作指南](books/MMP-III/README.md) | [MMP-III](output/branches/MMP-III.zip) |
| II | [经典力学与场论](books/CM/main.pdf) | [两次相遇之间，哪只钟走得快？](books/CM/main.pdf#page=8) | [写作指南](books/CM/README.md) | [CM](output/branches/CM.zip) |
| III | [广义相对论](books/GR/main.pdf) | [关上舷窗，怎样发现地球？](books/GR/main.pdf#page=8) | [写作指南](books/GR/README.md) | [GR](output/branches/GR.zip) |
| IV | [量子力学](books/QM/main.pdf) | [把波包移过去，还是等它走过去？](books/QM/main.pdf#page=8) | [写作指南](books/QM/README.md) | [QM](output/branches/QM.zip) |
| V | [热力学与统计力学](books/SM/main.pdf) | [热平衡是否意味着平分能量？](books/SM/main.pdf#page=8) | [写作指南](books/SM/README.md) | [SM](output/branches/SM.zip) |
| VI | [量子场论](books/QFT/main.pdf) | [一颗粒子在信号里留下什么？](books/QFT/main.pdf#page=8) | [写作指南](books/QFT/README.md) | [QFT](output/branches/QFT.zip) |
| VII | [共形场论与超对称](books/CFT-SUSY/main.pdf) | [距离加倍，关联还剩多少？](books/CFT-SUSY/main.pdf#page=8) | [写作指南](books/CFT-SUSY/README.md) | [CFT-SUSY](output/branches/CFT-SUSY.zip) |
| VIII | [弦论与全息对偶](books/String-AdS-CFT/main.pdf) | [远处看去，哪一种运动算低能？](books/String-AdS-CFT/main.pdf#page=8) | [写作指南](books/String-AdS-CFT/README.md) | [String-AdS-CFT](output/branches/String-AdS-CFT.zip) |

任意一行的 ZIP 解压后，`main.typ` 就在根目录。也可直接取走 `books/` 下相应的一整个目录。每册有自己的模板、图形、文献库与样张，编译时只需这一册。ZIP 名称对应建议的分支名，发布工具只处理本地文件。[量子场论与原稿的对应关系](books/QFT/ORIGIN.md) 记录了旧工程的入口、章节和记号。作者栏在各册的 `book.typ` 中，默认留空。

## 写一个自然段

**句号结束一句，空行开始一段。** 标题、图表后的第一段和普通新段一律空两个汉字。初始正文为 12 pt，因而缩进为 24 pt。在定理框内从框内的正文左缘算起。目录、题号、图注、表格与简答题号各自按栏位对齐。

```typst
从原点出发做匀速直线运动，位移满足
$ x = v t . $ <eq:motion>
把时间加倍，位移也加倍，故
$ x (2t) = 2 v t . $

若小球随后沿原路返回，应该怎样计算路程？
```

“把时间加倍”与上文同段，顶格接写。“若小球随后”另起一段，空两字。式末标点、标签、编号与自动翻页都不决定是否另起一段。无需键入全角空格。用 [样张第 6 页](books/MMP-II/examples/specimen.pdf#page=6) 的两字短线核对三种写法，也可打开 [实页图片](output/行间公式与分段.png)。另见 [同页源码](books/MMP-II/examples/paragraphs.typ) 和 [段落处理](books/MMP-II/template/paragraphs.typ)。

- 常用入口已处理导论、`#publish` 接入的章、附录、定理和证明。`#eqfree[$ x = v t . $]` 可排不编号的行间式，分段规则相同。
- `#parbreak()` 与留一空行等效。需要单独指定位置时使用 `#resume[同段接写。]` 或 `#new-par[新段。]`，一个命令包一段普通文字。
- 自建的长文本块可以写成 `#block[#prose[正文内容]#parbreak()]`，使其内部也按空行处理公式续文。只包一条行间式的 `#align(center)[…]` 和 `#block[…]` 已能直接识别。
- 写函数商时把分子、分母分别括起来，如 `$ (s''(0))/(s(0)) $`。导数、函数及自变量共同组成分子。证明最后只剩公式时，证毕号排在末式里。

## 从任一册的根目录编译

```sh
typst compile main.typ
typst compile examples/specimen.typ --root .
```

以上命令分别生成 `main.pdf` 与 `examples/specimen.pdf`。已用 Typst 0.15.0（3ae52774）检验。直接依赖为 [physica 0.9.8](https://typst.app/universe/package/physica/)、[CeTZ 0.5.2](https://typst.app/universe/package/cetz/) 和 [Lilaq 0.6.0](https://typst.app/universe/package/lilaq/)，初次使用时需要联网取未缓存的包。日常编译不需要 Python、Node.js 或整套工程。

- 中文默认使用 SimSun（宋体）与 Noto Sans SC。西文与数学使用 Typst 内置 Libertinus Serif 与 New Computer Modern Math。工程不附加字体文件。用 `typst fonts` 检查字体，只有 Noto Sans SC 时在两条命令末尾追加 `--input "serif=Noto Sans SC"`。更换字体后需再核对换行与页码。
- 源码从 `main.typ` 进入。日常写作在 `chapters/`，章、节标题与稳定键在 `outline.typ`。每册写作指南给出从添加 `chapters/demo.typ` 到用 `#publish` 收录的完整例子。示范图、表、证明、跨章引用和附录可从 [八页样张](books/MMP-II/examples/specimen.pdf) 和 [样张源码](books/MMP-II/examples/specimen.typ) 对读。
- 纸张 210 × 297 mm，内侧 22 mm、外侧 18 mm，上 20 mm、下 19 mm。版心 170 × 258 mm，每行约 40 个汉字。封面算第一页，双面打印请用原尺寸、长边翻转。内外边距随奇偶页交换。当前检查依据是数字校样，装订与实际油墨效果仍需以所用纸张试印。

## 试排与取舍

读者可以直接查看 [初稿 A](studio/proofs/A.pdf)、[初稿 B](studio/proofs/B.pdf)、[初稿 C](studio/proofs/C.pdf)，它们同用一篇弦振动讲稿。初稿 B 故意让自然段齐头，作为早期对照。正式稿和写作模板全部使用两字缩进。第二轮在 A4 上固定正文、字号与插图，比较 [160 mm](studio/proofs/A4-A.pdf)、[170 mm](studio/proofs/A4-B.pdf) 和 [177 mm](studio/proofs/A4-C.pdf) 三档行宽，采用中间一档。

第一卷从有限次读数引出上下和。经典力学让两只钟在同一地点再次相遇。量子力学给出两批中心相同的落点，再讨论怎样分辨平移与自由演化。如此安排，是希望先弄清手里的记录到底能回答什么。几处参考段落见朗道、栗弗席兹俄文版 [《力学》§ 1–2](https://radfiz.org.ua/files/k2/s3/TeopMex/Landau%2CLifshic/Landay_I.pdf)、[《场论》§ 2–3、§ 8–9](https://inp.nsk.su/~telnov/mech/uchebniki/Landau-TeorFiz_t2_Pole.pdf) 与 [《量子力学》§ 1](https://ikfia.ysn.ru/wp-content/uploads/2018/01/LandauLifshic_t5_ch1_1948ru-1.pdf)。

十册各有六种主题色，色值和使用位置列在单册指南与 [色板](output/pdf/系列设计与导读.pdf#page=3)。封面的线按曲线参数在 OKLab 中过渡。图表用实线、虚线、点形配合颜色辨认。方案参考了 [Paul Tol](https://sronpersonalpages.nl/`pault/)、[ColorBrewer](https://colorbrewer2.org/learnmore/schemes_full.html) 和 [Okabe 与 Ito](https://jfly.uni-koeln.de/color/) 的色彩选取与辨识方法。中文排版参照 [中文排版需求](https://www.w3.org/TR/clreq/) 和 [Typst 首行缩进](https://typst.app/docs/reference/model/par/#parameters-first-line-indent)。本套的毫米数与字号来自试排。

## 维护整套预览

这些操作供整套书的编校使用。单册写作只需要前面的两条 Typst 命令。导论和规划更改后，从整套根目录依次运行以下两条命令，即可根据各册已生成的正式稿、样张刷新书架。

```sh
python tools/catalog.py
python tools/shelf.py
```

全套验收采用 Python 3.12、pypdf、pdfplumber、Pillow 和 Poppler 的 `pdftoppm`。可用 `python -m pip install -r tools/requirements.txt` 安装 Python 依赖。以下命令以这次导论稿为基准，其中 `--write` 会更新各册的两份 PDF。加入新正文后若页数、例句或分式发生变化，需对照实际书页更新相应的验收用例。

```sh
python tools/check.py --write --deps --demo --fallback
python tools/press.py
python tools/indent.py
python tools/formulas.py
python tools/numerics.py
python tools/stress.py
python tools/palette.py
python tools/catalog.py --edition
python tools/shelf.py
typst compile --root . studio/atlas.typ output/pdf/系列设计与导读.pdf
python tools/release.py
```

- `check.py` 在空目录里检查独立来源、目录、书签、链接、题目和简答、字体替换与续写示例。`press.py` 查看实际字框。`indent.py` 测量新段与公式续文的首字，并另排跨页和嵌套情形。`formulas.py` 核对编号和分数结构。读数、图形和页码只从本册源码或对应 PDF 取得。
- `numerics.py` 以独立计算核对绘图函数。`stress.py` 试写跨页定理与证明、跳节与跨章引用。`palette.py` 采样实际配色。`catalog.py --edition` 汇总检查结果，更新 [本版数据](studio/edition.json)。这些步骤的中间记录写在 `tmp/` 下。
- 查看 [编校记录](output/校验记录.md) 或 [导读第 23 页](output/pdf/系列设计与导读.pdf#page=23)。`release.py` 打包每册，再解压到空目录，分别重编两份 PDF，核对本地链接、ZIP 成员与校验值。整套 ZIP 里包含各册独立 ZIP，解压后书架仍能直接取出单册。脚本不执行 Git 操作。
- 如需重做历史试排，在编译导读之前运行 `python tools/trials.py`。初稿 B 使用 Cambria 和 Cambria Math，初稿 C 需要 [霞鹜新致宋 v1.071](https://github.com/lxgw/LxgwNeoZhiSong/releases/tag/v1.071)，可放在 `tmp/fonts/` 或用 `--font-path` 指定字体目录。只更新三档 A4 试排可运行 `python tools/trials.py --a4`。现成的试排 PDF 已随套装保存。
- 渲染实页可运行 `python tools/pages.py books/MMP-II/examples/specimen.pdf -p 4-6 -w 640 -c 3 -o sample`。加 `--gray` 检查灰度。可选的离线浏览测试使用 Node.js、Playwright 和本机 Chrome，运行 `node tools/shelf-test.cjs`。生成单册或书架均不需要浏览器测试环境。
