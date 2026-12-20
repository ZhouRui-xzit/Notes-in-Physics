#import "@preview/lilaq:0.6.0" as lq
#import "../template/theme.typ": *

// P(n) = C(20,n) C(20,12-n) / C(40,12)。小整数逐项乘除，避免阶乘溢出。
#let choose(n,k) = range(1,k+1).fold(1.0,(v,i)=>v*(n - i+1)/i)
#let prob(n) = choose(20,n)*choose(20,12 - n)/choose(40,12)
#let graph() = {
  let ns = range(13)
  lq.diagram(width: 93%,height: 50mm,xlim:(-.2,12.2),ylim:(0,.30),
    grid:.35pt+light.lighten(42%),xlabel:$n_A$,ylabel:$P (n_A)$,
    xaxis:(mirror:false,ticks:(0,2,4,6,8,10,12)),yaxis:(mirror:false),
    ..ns.map(n=>lq.plot((n,n),(0,prob(n)),stroke:if n==6 {1.35pt+accent} else {.9pt+secondary},mark:none)),
    lq.plot(ns,prob,stroke:none,mark:"o",mark-size:2.5pt,mark-color:primary,color:primary),
    lq.plot((6,),(prob(6),),stroke:none,mark:"s",mark-size:3pt,mark-color:accent,color:accent),
  )
}
