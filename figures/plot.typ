#import "@preview/lilaq:0.6.0" as lq
#import "../template/theme.typ": *

#let density(u,s) = calc.exp(-u*u/(2*(1+s*s)))/calc.sqrt(2*calc.pi*(1+s*s))
#let graph() = {
  let us = range(201).map(i=>(i - 100)/16)
  lq.diagram(width: 93%,height: 51mm,xlim:(-6.25,6.25),ylim:(0,.42),
    legend:(position:top+right,stroke:none,fill:white,pad:3pt),
    xlabel:$u=(x - p_0 t slash m) slash sigma$,ylabel:$sigma abs(psi)^2$,
    xaxis:(mirror:false,ticks:(-6,-4,-2,0,2,4,6)),yaxis:(mirror:false),
    grid:.35pt+light.lighten(42%),
    lq.plot(us,u=>density(u,0),stroke:third-line,mark:none,label:[$t=0$]),
    lq.plot(us,u=>density(u,1),stroke:alt-line,mark:none,label:[$t=t_0$]),
    lq.plot(us,u=>density(u,2),stroke:main-line,mark:none,label:[$t=2t_0$]),
  )
}
