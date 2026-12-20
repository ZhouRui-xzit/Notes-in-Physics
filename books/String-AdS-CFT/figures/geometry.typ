#import "@preview/cetz:0.5.2": canvas, draw
#import "../template/theme.typ": *

#let geometry() = canvas(length: 1.12mm, {
  import draw: *
  let axis = .6pt + muted
  let tip = (end:"stealth",scale:.72)
  // 左图沿垂直膜的方向正视一截面，每条横线代表一张膜。
  for (y,k) in ((0,$j$),(23,$i$)) {
    line((-4,y),(43,y),stroke:1.2pt + primary)
    content((-9,y), k)
  }
  line(..range(61).map(i=> (3+i/3,23+9*calc.sin(i*calc.pi/60))),stroke:1.24pt+accent)
  line((34,23),(34,0),stroke:1.24pt+accent)
  for p in ((3,23),(23,23),(34,23),(34,0)) {
    circle(p,radius:.92,stroke:none,fill:accent)
  }
  line((40,1),(40,22),stroke:axis,mark:(start:"stealth",end:"stealth",scale:.61))
  content((43,11.5),$d$,anchor:"west")
  content((13,16),$(i,i)$)
  content((27,10),$(i,j)$)
  content((17,-9),[开弦的两个端点])
  // 右图注明同一段信号的首尾，时间轴使用相同单位。
  for (y,step,clock,t) in ((23,8,[当地钟],$Delta tau$),(0,16,[远处钟],$Delta t$)) {
    content((70,y+2),clock,anchor:"east")
    line((73,y),(132,y),stroke:axis,mark:tip)
    for j in range(4) {
      let x=77+j*step
      line((x,y),(x,y+6),stroke:if y==23 {main-line} else {1.4pt + accent})
      circle((x,y+6),radius:.8,stroke:none,fill:if y==23 {primary} else {accent})
    }
    let k=77+3*step
    line((77,y+9),(77,y+10.6),(k,y+10.6),(k,y+9),stroke:axis)
    content(((77+k)/2,y+14),t)
  }
  content((97,-9),[同一串等间隔脉冲])
})
