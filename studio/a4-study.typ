// 只改变 A4 版心。三种方案使用同一字号、文字与公式。
#import "../books/MMP-II/template/lib.typ": *
#import "../books/MMP-II/figures/plot.typ": graph
#let key-name=sys.inputs.at("setting",default:"B")
#let preset=(
  A:(inside:25mm,outside:25mm,top:25mm,bottom:25mm),
  B:(inside:22mm,outside:18mm,top:20mm,bottom:19mm),
  C:(inside:18mm,outside:15mm,top:17mm,bottom:16mm),
).at(key-name)
#show: edition.with(sample:true)
#set document(title:"A4 版心试印 · "+key-name,date:none)
#set page(paper:"a4",margin:preset,header:context [
  #text(fill:muted,size:9pt)[I.2　微积分与代数学 #h(1fr) A4　/　#key-name　　行宽 #str(calc.round((210mm - preset.inside - preset.outside)/1mm)) mm]
], footer:context align(right,text(fill:primary,size:11pt,counter(page).display())))
#set text(size:12pt)
#set par(leading:.89em,spacing:.89em)
#show: prose
#counter(heading).update((0,0))
#topic[哪个数能代表一根弦]

把弦两端的距离作为长度单位，把中点向上提起的高度作为位移单位。设 $u$ 是沿弦量得的横坐标，$f (u)$ 是刚要松手时的高度。两段弦都是直的，故
$ f (u)=cases(2u & 0 <= u <= 1/2, 2 (1-u) & 1/2 < u <= 1). $ <eq:trial-f>

先只用一段正弦曲线代替折线。在中点通过弦顶，便应取振幅 $a=1$，但曲线在两旁偏高。若要照顾整根弦，中点的高度应当降低多少？

偏高与偏低不能相互抵消。我们把各处的高度差平方，沿弦取平均。这个平均值是 $a$ 的函数，
$ D (a)&=integral_0^1 (f (u)-a sin(pi u))^2 dd(u) \
        &= integral_0^1 f (u)^2 dd(u) - 2 a integral_0^1 f (u) sin(pi u) dd(u)
          + a^2 integral_0^1 sin^2(pi u) dd(u) . $ <eq:trial-D>

第一项只由原弦形决定，值为 $1 slash 3$。末项的积分是 $1 slash 2$。中间一项的被积函数关于中点对称，因此只须在左半段做一次分部积分，
$ integral_0^1 f (u) sin(pi u) dd(u)
   =4 integral_0^(1/2) u sin(pi u) dd(u) = 4/pi^2 . $ <eq:trial-b>

代入 @eq:trial-D，配成完全平方就有
$ D (a)=1/2 (a-8/pi^2)^2 +1/3-32/pi^4 . $ <eq:trial-min>

因此 $a=8 slash pi^2 approx 0.811$。为使整根弦的均方误差最小，中点的高度应少取将近五分之一。只在中点测量时，最佳值却是 $a=1$。

#illustration(graph(), [细实线是原来的弦形，长虚线是只保留第一项的结果。点线和较粗的实线分别再加入一个和四个非零项。横纵坐标都用上述单位。]) <fig:trial>


