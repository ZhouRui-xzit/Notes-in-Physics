#import "@preview/lilaq:0.6.0" as lq
#import "../template/theme.typ": *

// 初级标量两点函数的无量纲比值。k 为距离的放大倍数。
#let ratio(k, dim) = calc.pow(k, -2*dim)
#let graph() = {
  let k=range(121).map(i=>1+i/40)
  lq.diagram(width: 93%,height: 51mm,xlim:(1,4),ylim:(0,1.04),
    legend:(position:top+right,stroke:none,fill:white,pad:4pt),
    xlabel:$lambda$,ylabel:$G (lambda r) slash G (r)$,
    xaxis:(mirror:false,ticks:(1,1.5,2,2.5,3,3.5,4)),yaxis:(mirror:false),
    grid:.35pt+light.lighten(42%),
    lq.plot(k,x=>ratio(x,1),mark:none,stroke:main-line,label:[$Delta=1$]),
    lq.plot(k,x=>ratio(x,2),mark:none,stroke:alt-line,label:[$Delta=2$]),
    lq.plot((2,),(ratio(2,1),),mark:"o",color:primary,stroke:none,mark-size:3pt),
    lq.plot((2,),(ratio(2,2),),mark:"s",color:accent,stroke:none,mark-size:3pt),
  )
}
