#import "../lib.typ": *
#show: mybook.with(title: [练习与习题环境校验], cover-image: "fig/cover.jpg")
= 自由标量场
== 练习
#exercise(title: "质量壳条件", label: <exercise:mass>)[
  将平面波代入 Klein–Gordon 方程，求四动量满足的条件。
  $ phi(x) = e^(-i p dot x) $ <eq:exercise>
]
#solution[
  代入运动方程可得
  $ p_mu p^mu = m^2 $ <eq:exercise-solution>
]
#exc(title: "第二道练习")[确认练习独立递增编号。]
== 习题
#problem(title: "守恒流", label: <problem:current>)[
  考察复标量场的整体相位变换，求 Noether 流。
  $ phi arrow.r e^(i alpha) phi $ <eq:problem>
]
#sol[
  对无穷小变换展开，得到
  $ j^mu = i (phi^* partial^mu phi - phi partial^mu phi^*) $ <eq:problem-solution>
]
#prob(title: "第二道习题")[确认习题独立递增编号。]
引用 @exercise:mass、@problem:current；公式 @eq:exercise、@eq:exercise-solution、@eq:problem、@eq:problem-solution。
$ E^2 = p^2 + m^2 $ <eq:outer>
= 自由 Dirac 场
== 练习
#exc[ $ a = b $ ]
#sol[ $ b = c $ ]
== 习题
#prob[ $ x = y $ ]
#sol[ $ y = z $ ]
#show: appendix
= 附录校验
== 练习
#exc[ $ a = b $ ]
#sol[ $ b = c $ ]
== 习题
#prob[ $ x = y $ ]
#sol[ $ y = z $ ]
