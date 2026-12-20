#import "@preview/lilaq:0.6.0" as lq
#import "../template/theme.typ": *

// 角度与自变量均以 π 为单位，方向角区间为 (−1, 1]。
#let principal(x) = x - 2*calc.ceil((x - 1)/2)
#let graph() = {
  let us = range(201).map(i => i/100)
  // 在分支跳变处断开折线，避免画出不存在的取值。
  lq.diagram(legend: (position:top+left, stroke:none, fill:white, pad:4pt),width: 93%,height: 51mm, xlim:(0,2),ylim:(-1.1,2.1),
    xlabel: $t slash pi$, ylabel: [角度 $slash pi$],
    xaxis:(mirror:false,ticks:(0,.5,1,1.5,2)), yaxis:(mirror:false,ticks:(-1,0,1,2)),
    grid:.35pt+light.lighten(42%),
    lq.plot(us,x=>x,mark:none,stroke:main-line,label:[累计转角]),
    lq.plot(us.slice(0,101),principal,mark:none,stroke:alt-line,label:[方向角]),
    lq.plot(us.slice(101),principal,mark:none,stroke:alt-line),
    // 半周处取正值。用实心和空心端点区别取值和单侧极限。
    lq.plot((1,1),(1,-1), mark:"o", stroke:none, color:accent, mark-size:5.4pt),
    lq.plot((1,),(-1,), mark:"o", stroke:none, color:white, mark-size:3.2pt, z-index:2.1),
  )
}
