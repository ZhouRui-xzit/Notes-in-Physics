#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let geometry() = canvas(length: 1.19mm, {
  import draw: *
  let tip = (end: "stealth", scale: .73)
  let axis = .6pt + muted
  let dash = (paint: muted, thickness: .6pt, dash: (2.8pt, 2.2pt))
  // 同一个初态的两条演化路径。只把基线抬高来排开曲线。
  for (y,m,w,name) in ((35,-11,1,[初态]),(17,15,1,[平移]),(-1,15,calc.sqrt(2),[演化])) {
    line((-36,y),(45,y),stroke:axis,mark:tip)
    content((-42,y+4),name,anchor:"east")
    content((47,y),$x$)
    let curve = range(161).map(i=>{
      let x = i/2 - 36
      (x,y+12/w*calc.exp(-calc.pow((x - m)/(w*6),2)/2))
    })
    line(..curve,stroke:if y==17 {alt-line} else {main-line})
    line((m,y),(m,y+12/w),stroke:dash)
  }
  content((-11,31),$0$)
  content((15,13),$a$)
  content((15,-5),$a$)
})
