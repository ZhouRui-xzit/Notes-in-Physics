#import "@preview/lilaq:0.6.0" as lq
#import "../template/theme.typ": *

// 两个离散能级。用能量差乘掉第一项的分母，再按极限补入 x=1。
#let reduced(x,z) = z + (1 - z)*(x - 1)/(x - 4)
#let graph() = {
  let xs=range(121).map(k => k/120)
  lq.diagram(width: 93%,height: 53mm,xlim:(0,1.03),ylim:(.35,.92),
    legend:(position:bottom+left,stroke:none,fill:white,pad:4pt),
    xlabel:$x=E slash epsilon$,ylabel:$R (x)$,
    grid:.35pt+light.lighten(42%),xaxis:(mirror:false),yaxis:(mirror:false),
    lq.plot(xs,x=>reduced(x,.8),mark:none,stroke:main-line,label:[$Z=0.8$]),
    lq.plot(xs,x=>reduced(x,.5),mark:none,stroke:alt-line,label:[$Z=0.5$]),
    lq.plot((1,),(reduced(1,.8),),mark:"o",mark-size:3.1pt,stroke:none,color:primary),
    lq.plot((1,),(reduced(1,.5),),mark:"s",mark-size:3.1pt,stroke:none,color:accent),
  )
}
