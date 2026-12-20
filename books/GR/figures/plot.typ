#import "@preview/lilaq:0.6.0" as lq
#import "../template/theme.typ": *

#let radial(q) = (2+q)/(2*(1+q)*(1+q))
#let transverse(q) = calc.pow(1+q*q,-1.5)
#let graph() = {
  let q=range(101).map(i=>i/200)
  lq.diagram(width: 93%,height: 51mm,xlim:(0,.5),ylim:(.5,1.03),
    legend:(position:bottom+left,stroke:none,fill:white,pad:4pt),
    xlabel:$q=ell slash r$,ylabel:[精确值 $slash$ 线性值],
    xaxis:(mirror:false),yaxis:(mirror:false),grid:.35pt+light.lighten(42%),
    lq.plot(q,radial,stroke:main-line,mark:none,label:[径向外侧]),
    lq.plot(q,transverse,stroke:alt-line,mark:none,label:[横向分量]),
  )
}
