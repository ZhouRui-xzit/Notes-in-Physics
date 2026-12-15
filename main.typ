#import "lib.typ": *

#let mycolors = default-colors

#show: mybook.with(
  title-prefix: [A Guide to],
  title: [Quantum\ Field Theory],
  subtitle: [From Principles to the Standard Model],
  authors: "Rotor",
  version: [0.1.0],
  date: datetime.today().display("[month repr:long] [day padding:none], [year]"),
  // cover-image: "fig/cover-pink-landscape.jpg",
  mycolors: mycolors,
)

#include "content/intro.typ"

#part(1, "基本原理", mycolors)
#include "content/part1/ch1.typ"
//#include "content/part1/ch2.typ"
#include "content/part1/ch3.typ"
#include "content/part1/ch4.typ"
#include "content/part1/ch5.typ"

#part(2, "量子电动力学", mycolors)

#part(3, "非Abel规范场论", mycolors)

#part(4, "对称性破缺", mycolors)
#part(5, "标准模型", mycolors)

// Appendices
// #show: appendix
//#include "content/app/app1.typ"
