# 模板校验

在项目根目录执行：

```sh
typst compile main.typ output/pdf/main.pdf
typst compile --root . checks/template.typ /tmp/qft-template.pdf
typst compile --root . checks/packages.typ /tmp/qft-packages.pdf
typst compile --root . checks/exercises.typ /tmp/qft-exercises.pdf
```

`template.typ` 覆盖中文强调、数学、脚注、交叉引用、章首公式、习题与解答连续编号、正文计数恢复、跨页定理框和附录多节编号。`packages.typ` 验证 CeTZ、Lilaq、Fletcher 同时使用。

## 封面与内页

`theme.typ` 的 `sky` 记录了[天空配色参考](https://x.com/FinanceYF5/status/2128694672315109425)中选用的色标。`day-cycle` 按清晨、上午、正午、黄昏、深夜排列五组天色和波面颜色，也控制日月位置。`fig/field.typ` 绘制分部页和章首插图。`default-colors` 和 `theorem-colors` 分别控制内页与环境框。

总封面由 `fig/scattering.typ` 绘制两入两出的渐变线束，环心留白。调整 `theme.typ` 的 `default-colors` 即可换色。`cover-paper` 设置渐变背景，`cover-ink` 设置主标题和左下角信息的颜色，`cover-detail` 设置副标题和英文标签的颜色，`beams` 中的五种颜色从左到右排列。

在 `main.typ` 中用 `title-prefix` 和 `title` 设置两级书名。左下角依次显示 `authors`、`date`、`version`，空项自动省略。日期默认使用编译当天的英文日期。若希望使用原风景图，可取消 `cover-image` 一行的注释，图片会替换线稿。前言为空时不占页，写入内容后自动加入目录。

字体在 `theme.typ` 中统一配置。

- 封面书名、副标题、作者、日期、版本号和章号使用 Baskerville，英文标签、题号和页码使用 Avenir Next。
- 中文正文：LXGW Neo ZhiSong（霞鹜新致宋），主项目 v1.071，来源 https://github.com/lxgw/LxgwNeoZhiSong 。
- 标题：LXGW Neo XiHei（霞鹜新晰黑），主项目 v1.309，来源 https://github.com/lxgw/LxgwNeoXiHei 。
- 中文强调：霞鶩文楷，来自 https://github.com/lxgw/LxgwWenKai ，本机安装于 `~/Library/Fonts/LXGWWenKai-Regular.ttf`。Typst 在本机识别的字体族名为 `霞鶩文楷`；其他机器请用 `typst fonts` 确认。
- 数学：New Computer Modern Math（本机已有），中文编号回退到 LXGW Neo ZhiSong。

新晰黑、新致宋安装于 `~/Library/Fonts/LXGWNeoXiHei.ttf` 和 `~/Library/Fonts/LXGWNeoZhiSong.ttf`，采用主项目标准版。

字体未打包进仓库；换机后应先安装对应字体。绘图使用 `cetz.canvas` / `cetz.draw`、`fletcher.diagram` / `fletcher.node` / `fletcher.edge` 或已有短名称，避免通配导入不同版本的 CeTZ 内部对象。

正文公式为 `(章.节.序号)`，章首未进入小节时节号为 0；附录为 `(A.节.序号)`；练习及紧随其后的解答共用 `(练 章.题–序号)`，习题及其解答共用 `(习 章.题–序号)`，解答应紧随对应习题。未定义的正文标签显示为 `?`，补上标签后自动显示对应编号。

启用附录时，在 `main.typ` 同时取消 `#show: appendix` 和附录 `#include` 的注释。

## 章末练习与习题

练习为蓝色，习题为靛紫色。无标题时题号与正文同行，有标题时单独排标题栏，跨页后延续左侧细线。两类题目独立按章计数，均支持标签引用。`exercise` / `exc` 表示练习，`problem` / `prob` 表示习题。`solution` / `sol` 自动承接紧前一道题的公式编号。

```typ
== 练习
#exercise(title: "质量壳条件", label: <exc:mass>)[题目内容。]
#solution[解答内容。]

== 习题
#problem(title: "守恒流", label: <prob:current>)[题目内容。]
#solution[解答内容。]
```

`checks/exercises.typ` 覆盖两类环境的独立计数、跨章重置、引用、解答公式连续编号和附录编号。
