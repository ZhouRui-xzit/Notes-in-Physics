#import "@preview/lilaq:0.6.0" as lq
#import "../template/theme.typ": *

#let redshift(x) = x / calc.pow(1+calc.pow(x,4),.25)
#let graph() = {
  let xs=range(241).map(i=>i/80)
  lq.diagram(width: 93%,height: 53mm,xlim:(0,3),ylim:(0,1.15),
    legend:(position:bottom+right,stroke:none,fill:white,pad:4pt),
    xlabel:$x=r slash L$,ylabel:$E_infinity slash E_"loc"$,
    grid:.35pt+light.lighten(42%),xaxis:(mirror:false),yaxis:(mirror:false),
    lq.plot(xs,x=>1,mark:none,stroke:third-line,label:[远区极限]),
    lq.plot(xs,redshift,mark:none,stroke:main-line,label:[精确因子]),
    lq.plot(xs.slice(0,90),x=>x,mark:none,stroke:alt-line,label:[近区近似]),
  )
}
