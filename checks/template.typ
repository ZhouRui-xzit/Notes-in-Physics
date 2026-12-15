#import "../lib.typ": *
#show: mybook.with(title: [模板校验], authors: [Rotor], version: [检查], cover-image: "fig/cover.jpg")
#preface([前言])[中文正文，_中文强调_，*中文加粗*。]
= 标量场
$ E^2 = p^2 + m^2 $ <eq:before>
== 运动方程
中文正文与 _霞鹜文楷强调_。公式引用 @eq:main，习题引用 @exercise:test。
缺失的公式引用 @eq:missing，缺失的页码引用 #ref(<eq:missing>, form: "page")，未加载文献库时的文献引用 #cite(<missing>)。
$ (partial_mu partial^mu + m^2) phi = 0 $ <eq:main>
#def(title: "作用量", label: <definition:test>)[
  $ S = integral dif^4 x cal(L) $ <eq:def>
]
#prob(title: "平面波", label: <exercise:test>)[
  $ phi = e^(-i p x) $ <eq:problem>
]
#solution[
  $ p^2 = m^2 $ <eq:solution>
]
$ E = sqrt(p^2 + m^2) $ <eq:after>
引用 @definition:test，@eq:problem、@eq:solution、@eq:after。
#remark[脚注字号与数学字体检查。#footnote[脚注内 $cal(L)$ 与 #minical($L$)。]]
#proof[由运动方程立即得到结果。]
#prop(title: "跨页环境")[
  #for i in range(30) [
    第 #i 步：考察自由场的平面波展开，利用边界条件和分部积分得到运动方程。

  ]
]
= 下一章
$ a = b $ <eq:chapter>
#show: appendix
= 积分公式
== 第一节
$ a = b $ <eq:a1>
== 第二节
$ c = d $ <eq:a2>
#exercise[ $ x = y $ <eq:ap> ]
#sol[ $ y = z $ <eq:as> ]
附录引用 @eq:a1、@eq:a2、@eq:ap、@eq:as。
= 第二附录
$ e = f $ <eq:b0>
