// 在套书根目录编译。此文件只使用已生成的书页与校样数据。
#let report = json("edition.json")
#let books = report.library
#let ink = rgb("#182529")
#let muted = rgb("#43565C")
#let teal = rgb("#095962")
#let pale = rgb("#E5EAE7")
#let rule = rgb("#B5C3C7")
#let whitepaper = rgb("#FAF9F5")
#let accent = rgb("#984A2F")
#let bodyfont = ("Libertinus Serif", "SimSun", "Noto Sans SC")
#let headfont = ("Libertinus Serif", "Noto Sans SC", "SimSun")
#set document(title: "理论物理笔记集 · 系列设计与导读", date: none)
#set text(font: bodyfont, lang:"zh", region:"CN", fill:ink, size:12pt)
#set page(width:368mm,height:268mm,margin:0pt,fill:whitepaper)
#set par(leading:.84em,spacing:.86em)
#show math.equation: set text(font:("New Computer Modern Math", "SimSun"),weight:450)
#show heading: h => []
#let put(x,y,w,body) = place(top+left,dx:x,dy:y,block(width:w,breakable:false,body))
#let stroke(x,y,w,c:rule,t:.55pt) = put(x,y,w,block(width:100%,height:0pt,stroke:(top:t+c)))
#let face(t,size:11pt,c:ink,weight:550) = text(font:headfont,weight:weight,fill:c,size:size,t)
#let aside(t) = text(fill:muted,size:10.6pt,t)
#let tiny(t) = text(fill:teal,size:9.6pt,font:headfont,weight:520,tracking:.14em,t)
#let tab(n) = if n < 10 {"0"+str(n)} else {str(n)}
#let pg(k,t,body,fill:whitepaper) = page(fill:fill)[
  #heading(level:1,numbering:none,bookmarked:true,t)#label(k)
  #body
]
#let target(b) = label("book-"+b.id)
#let pdf(b) = "../books/"+b.id+"/main.pdf"
#let specimen(b) = "../books/"+b.id+"/examples/specimen.pdf"
#let proof(i) = "proofs/"+i+".pdf"
#let leaf(src,n,w,alt,border:true) = box(width:w,fill:white,stroke:if border {.46pt+rule} else {none},
  image(src,page:n,width:w,alt:alt))
#let duo(src,first,w,alt) = grid(columns:(w,w),gutter:0pt,
  leaf(src,first,w,alt+" · 左页"),leaf(src,first+1,w,alt+" · 右页"))
#let header(title,subtitle,english) = {
  put(14mm,11mm,340mm)[
    #face(title,size:22pt,weight:600)#h(1fr)#tiny[#english]
  ]
  put(14mm,24mm,340mm)[#text(size:11.2pt,fill:muted,subtitle)]
  stroke(14mm,33mm,340mm,c:teal,t:.7pt)
}
#let footer(t) = {
  stroke(14mm,247mm,340mm)
  put(14mm,252mm,340mm)[
    #link(<overview>,face([返回封面总览],size:10.2pt,c:teal))
    #h(6mm)#aside(t)
    #h(1fr)#tiny[NOTES IN THEORETICAL PHYSICS] #h(5mm) #text(size:13pt,fill:teal)[#context tab(here().page())]
  ]
}
#let nav(id,t) = link(label(id),face(t,c:teal,size:11.3pt))
#let themes = (
  [五次读数已经排除了十五米。再给出车速随时间的平方律，用相邻两数的立方差就能算出十米。],
  [把拨起的弦画成几条正弦曲线的和。若每次只加一条曲线，先前调好的振幅是否还要改动？],
  [一只表报方向，另一只表累计转角。同样两个端点，上下半圆的增量却相差一整周。涡管外的环量也有这个性质。],
  [让两只钟在同一对事件之间各走一条路。比较它们的读数，再问哪些假设足以决定点粒子的作用量。],
  [放开一圈初始相对静止的小球。比较两球的位置就能消去共同的加速度，球团形状的变化却留下了潮汐的证据。],
  [让两个高斯波包走到同一处。测平均位置分不出平移和自由演化，测方差就能看出差别。],
  [先让两杯水交换能量，再数清两个盒子的微观态。最概然的分配与一次测量所得的结果可以相差很远。],
  [两针同向和反向时都量一次。只看返回概率仍有两种答案。跟着其中一根针转，才能单独读出它的权重。],
  [把两次测量的距离加倍，再对两个测点作不同的局部缩放。两次检验分别约束标度维数的和与差。],
  [用两只钟记录同一串脉冲，再拿尺量一根绷直的弦。两个修正逐段抵消，让人看见膜附近哪些运动仍能留下。],
)
#let findings = (
  [只取四个等长时段，已经能把路程夹在 6.5625 米与 14.0625 米之间。],
  [同一条近似弦形，均方根偏差约为 0.73%，峰高偏差约为 4.04%。],
  [一圈的角度增量是 $2 pi$，与圆的半径无关。反向行走，增量也反号。],
  [实验室过了十秒，速率为 $0.6 c$ 和 $0.8 c$ 的两只旅行钟分别走了八秒和六秒。],
  [把间距取为半径的十分之一，径向结果约为线性值的 86.8%，横向仍有 98.5%。],
  [按初始方差归一化，零、一、两个展宽时间之后的方差依次为 1、2、5。],
  [四十个单元中有十二个激发，两侧各六个的概率约为 0.269。],
  [交换两项的权重，返回概率保持原样。第一条谱线的位置仍是 $epsilon$，留数却从 $Z$ 变成 $1-Z$。],
  [标度维数为 1 和 2 时，距离加倍分别把非零自关联变为原来的四分之一和十六分之一。],
  [当径向坐标差固定，静止径向弦各段的红移和长度修正恰好相消。],
)
#pg("overview","理论物理笔记集 · 封面总览")[
  #put(14mm,12mm,217mm)[
    #text(size:29pt,tracking:.13em)[理论物理笔记集]
    #v(3.8mm)
    #text(size:14pt,style:"italic",fill:teal)[Notes in Theoretical Physics]
  ]
  #put(238mm,14mm,116mm)[
    #align(right)[
      #face([系列设计与导读],size:14pt,c:teal)
      #v(3.8mm)
      #aside[八卷十册　 /　点选封面，翻到相应导论的跨页]
    ]
  ]
  #stroke(14mm,37mm,340mm,c:teal,t:.8pt)
  #for (i,b) in books.enumerate() {
    put(14mm+calc.rem(i,5)*69mm,45mm+calc.floor(i/5)*96mm,64mm,
      link(target(b),leaf(pdf(b),1,64mm,b.title+"的封面")))
  }
  #stroke(14mm,239mm,340mm,c:teal,t:.65pt)
  #put(14mm,247mm,340mm)[
    #nav("journey",[02　十篇导论]) #h(1fr)
    #nav("colors",[03　系列色板]) #h(1fr)
    #nav("trials",[04　同文试排]) #h(1fr)
    #nav("anatomy",[07　翻开一册]) #h(1fr)
    #nav("statements",[18　排版样张]) #h(1fr)
    #nav("paragraphs",[20　中文分段]) #h(1fr)
    #nav("a4",[21　A4 版心]) #h(1fr)
    #nav("edits",[22　修订]) #h(1fr)
    #nav("audit",[23　校验]) #h(1fr)
    #nav("sources",[24　参考])
  ]
]
#pg("journey","十篇导论")[
  #header([从十个问题读起],[每篇导论都能单独读完。按卷次阅读时，可以留意同一个对象在下一册里多了哪些用途。选择题名可打开正文跨页。],[READING ORDER])
  #for (i,b) in books.enumerate() {
    let x=14mm+calc.floor(i/5)*176mm
    let y=41mm+calc.rem(i,5)*40.9mm
    let c=rgb(b.colors.first())
    put(x,y,15mm,text(size:19pt,fill:c,b.volume))
    put(x+17mm,y,147mm)[
      #link(target(b),face(b.question,size:14.4pt,weight:590))
      #v(3.2mm)
      #text(fill:muted,size:11.3pt,b.title)#h(3.6mm)#text(size:10pt,fill:c,style:"italic")[#b.english]
      #v(3.6mm)
      #set par(justify:true,leading:.74em)
      #text(size:11.6pt,themes.at(i))
    ]
    if calc.rem(i,5)!=4 { stroke(x,y+35.3mm,164mm) }
  }
  #footer[每册的阅读指南列有先修、记号和回查方向。后续各章只列入规划。]
]
#pg("colors","系列色板")[
  #header([一套墨色，十种图形],[三册数学分别用松叶绿、孔雀青与藤紫。封面按曲线参数从主色经辅色过渡到终点色。下表直接读取每册的主题文件。],[PAPER AND INK])
  #let cols=(14,32,90,142,177,212,247,282,317)
  #for (i,t) in ("卷","书名","封面母题","主色","辅色","强调色","封面纸","浅填色","终点色").enumerate() {
    put(cols.at(i)*1mm,40mm,36mm,face(t,size:10.5pt,c:muted))
  }
  #for (j,b) in books.enumerate() {
    let y=51mm+j*15.3mm
    stroke(14mm,y - 3.6mm,340mm)
    put(14mm,y+1.7mm,18mm,text(fill:rgb(b.colors.first()),size:13pt,b.volume))
    put(32mm,y+1.5mm,56mm,link(target(b),face(b.title,size:11.5pt)))
    put(90mm,y+1.7mm,51mm,text(size:10.3pt,fill:muted,b.motif))
    for (k,hex) in b.colors.enumerate() {
      let x=cols.at(3+k)*1mm
      put(x,y,10.5mm,rect(width:10mm,height:7.2mm,fill:rgb(hex),stroke:if k in (3,4) {.4pt+rule}))
      put(x+12mm,y+1.9mm,22mm,text(size:10.5pt,hex))
    }
  }
  #stroke(14mm,201mm,340mm,c:ink)
  #for (i,(h,t)) in (
    ([文字与图注],[正文 #raw("#182529")，辅助说明 #raw("#43565C")，细分隔线 #raw("#B5C3C7")。普通内页留白，底色只在封面和局部图形使用。]),
    ([主次与对照],[主色用于节号、交叉引用与主曲线。辅色画次轮廓，强调色标出需要比较的那一条曲线或一个特定读数。]),
    ([灰度阅读],[主实线、对比虚线和点线分别使用 1.36、1.14 和 1.04 pt 线宽。离散点另用圆与方形，图注说明辨读次序。]),
  ).enumerate() {
    put(14mm+i*116mm,208mm,106mm)[
      #face(h,size:12.4pt,c:teal)
      #v(3mm)
      #set par(justify:true)
      #text(size:11.2pt,t)
    ]
  }
  #footer[修改任一册的 template/theme.typ 即可独立换色。]
]

#let variants = (
  (id:"A",title:"居中的宋体书页",han:"宋体  10.65 pt",latin:"Libertinus Serif",math:"New Computer Modern Math",
    area:"131 × 199 mm",gap:"0.70 em",
    note:[书名、导论题和页眉都落在中线上。中文段落与西文衔接平顺，到了二级标题，字色和正文接近，快速翻阅时容易略过换节处。],
    take:[保留宋体与衬线西文的搭配，节号左齐，用黑体标出题名。],
    mathnote:[同一行同时出现中文与内积记号时，文字的浓淡相近。多行求和与上下段之间还可以再松一点。]),
  (id:"B",title:"齐左的黑体书页",han:"Noto Sans SC  10.1 pt",latin:"Cambria",math:"Cambria Math",
    area:"139 × 209 mm",gap:"0.56 em",
    note:[较宽的版心缩短了这几段文字占用的高度。章题与粗线很醒目，但小号黑体连排时字面偏满。正文、标题和横线都在争夺注意力。],
    take:[采用明确的左边线与外侧页码。去掉普通页的通栏横线。],
    mathnote:[公式左右余地最大。与较深的黑体相邻时，公式笔画显得偏轻，短段之间的间距也容易被误读为换节。]),
  (id:"C",title:"留出外白的窄版心",han:"霞鹜新致宋  11 pt",latin:"New Computer Modern",math:"New Computer Modern Math",
    area:"121 × 199 mm",gap:"0.81 em",
    note:[外侧留白增加到 30 mm。题签、章名和第一行依次向下展开，读者容易回到同一条左边线。短行对文字有利，对长算式却有代价。],
    take:[保留章首层级和舒展的行距。改排 A4 后重新比较三档行宽。],
    mathnote:[分部积分的两项更接近右侧编号。继续缩窄时需要拆行，单靠减小公式字号会先伤及上下标。]),
)

#pg("trials","同一篇导论的三种试排")[
  #header([同一篇导论，三种排法],[先固定《微积分与代数学》初稿的文字、公式、线图和开本。每栏左侧是封面，右侧是同一页导论。],[PROOFS  /  01])
  #for (i,trial) in variants.enumerate() {
    let x=14mm+i*116mm
    put(x,40mm,108mm)[#text(size:19pt,fill:teal)[#trial.id]　#face(trial.title,size:14.8pt)]
    put(x,53mm,108mm,grid(columns:(52mm,52mm),gutter:4mm,
      leaf(proof(trial.id),1,52mm,"试排 "+trial.id+" 封面"),leaf(proof(trial.id),2,52mm,"试排 "+trial.id+" 章首页")))
    put(x,133mm,108mm)[
      #set par(leading:.71em,spacing:.69em)
      #grid(columns:(19mm,1fr),row-gutter:3.6mm,align:horizon,
        aside[版心], [#trial.area　#aside[行间距　#trial.gap]],
        aside[中文], [#trial.han],
        aside[西文], [#trial.latin],
        aside[数学], [#trial.math],
      )
    ]
    stroke(x,170mm,108mm)
    put(x,177mm,108mm)[
      #set par(justify:true)
      #text(size:11.8pt,trial.note)
    ]
    put(x,213mm,108mm)[
      #face([用于定稿],size:10.4pt,c:teal)
      #v(2mm)
      #text(size:11.8pt,trial.take)
    ]
  }
  #footer[三份试排的开本均为 176 × 244 mm。导论采用同一份早期稿，另存完整六页校样。]
]
#pg("equations","三种公式密度")[
  #header([把同一行推导放在一起看],[先沿左边线读入内积的定义，再看第二个等号、两个求和上限、分部积分和公式编号。三页缩放比例相同。],[PROOFS  /  02])
  #for (i,trial) in variants.enumerate() {
    let x=14mm+i*116mm
    put(x,40mm,108mm)[#text(size:15pt,fill:teal,trial.id)　#face(trial.math,size:12.5pt)]
    put(x,51mm,108mm,leaf(proof(trial.id),3,108mm,"试排 "+trial.id+" 公式页"))
    put(x,209mm,108mm)[
      #set par(justify:true)
      #text(size:11.5pt,trial.mathnote)
    ]
  }
  #footer[定稿的公式与西文都用衬线字体，长推导在等号处对齐，短行内式尽量保持完整。]
]
#pg("rhythm","从试排到定稿的正文跨页",fill:pale)[
  #header([退后一步看跨页],[上方是初稿 A、B，下方是初稿 C 与定稿。初稿选第 4、5 页，定稿选第 8、9 页。先看字面深浅和页眉，再放大比较图注与公式。],[PROOFS  /  03])
  #for i in range(4) {
    let x=14mm+calc.rem(i,2)*175mm
    let y=40mm+calc.floor(i/2)*104mm
    let b=books.at(1)
    let source=if i==3 {pdf(b)} else {proof(variants.at(i).id)}
    put(x,y,132mm,duo(source,if i==3 {8} else {4},66mm,"振动弦导论"))
    put(x+136mm,y+6mm,29mm)[
      #text(size:18pt,fill:teal,("A","B","C","D").at(i))
      #v(4mm)
      #face(("宋体居中","黑体齐左","窄版心","定稿").at(i),size:11.2pt)
      #v(3mm)
      #aside[行宽 \ #("131","139","121","170").at(i) mm]
      #v(2mm)
      #aside[正文字号 \ #("10.65","10.1","11","12").at(i) pt]
    ]
  }
  #footer[初稿保留供复核。定稿先从中点的偏差确定第一项，再解释为什么新添一项不会牵动旧的振幅。]
]
#pg("anatomy","翻开一册")[
  #header([翻开一册],[以《量子场论》为例。进入正文之前，先交代要算的量、记号和先修。目录与全书规划分别回答“现在能读到哪里”和“下一章写什么”。],[THE BOOK BLOCK])
  #let b=books.at(7)
  #for (j,(heading,desc)) in (
    ([扉页与阅读指南],[前言从话筒与音高说起。下半页列出先修、记号与前后衔接，页末说明封面图形。]),
    ([当前目录],[上面是已写内容和真实页码。下方的分部索引指向规划页，方便检索以后再写的章节。]),
    ([第一部规划],[章名下面列出节号与题目。规划页沿用正文的章序，尚未撰写的各节不印页码。]),
    ([第二部规划],[第 11 章讨论粒子质量，第 12 章讨论散射振幅。两章接着导论留下的问题往下走。]),
  ).enumerate() {
    let x=14mm+j*86.5mm
    put(x,41mm,80.5mm,leaf(pdf(b),j+2,80.5mm,"量子场论 · "+str(j+2)))
    put(x,161mm,80.5mm)[#text(size:14pt,fill:teal)[0#(j+2)]　#face(heading,size:13pt)]
    put(x,173mm,80.5mm)[#set par(justify:true); #text(size:11.1pt,desc)]
  }
  #stroke(14mm,201mm,340mm)
  #for (i,(t,detail)) in (
    ([A4　210 × 297 mm],[内侧 22 mm，外侧 18 mm，上 20 mm，下 19 mm。版心 170 × 258 mm，每行约 40 个汉字。]),
    ([12 pt　中文正文],[宋体、Libertinus Serif 与 New Computer Modern Math。中文章名和节名采用 Noto Sans SC。]),
    ([双面与屏幕],[封面计入物理页序。正文偶数页在左，奇数页在右。点击下方外侧的页码可回到当前目录。]),
  ).enumerate() {
    put(14mm+i*116mm,208mm,107mm)[
      #face(t,size:12pt,c:teal)
      #v(3mm)
      #text(size:11.2pt,detail)
    ]
  }
  #footer[随后十个跨页取自各册正式 PDF，新页宽为原页的 80%。要按原尺寸阅读或打印，请打开各册 main.pdf。]
]

#let spread(id,title,question,src,n,detail,pigment,line2,prev,next) = pg(id,title+" · "+question,fill:pale)[
  #put(14mm,5.6mm,340mm)[
    #face(title,size:13.2pt,c:pigment,weight:600)
    #h(6.5mm)#text(size:12.3pt,question)
    #h(1fr)#text(size:10pt,fill:muted,line2)
    #h(5mm)#link(<overview>,face([封面总览],size:10.4pt,c:pigment))
  ]
  #put(16mm,15mm,336mm,duo(src,n,168mm,question))
  #put(14mm,258mm,340mm)[
    #text(size:11.2pt,detail)
    #h(1fr)
    #link(prev,face([上一页],size:10.3pt,c:pigment))#h(5mm)
    #text(fill:muted,size:13pt)[#context tab(here().page())]#h(5mm)
    #link(next,face([下一页],size:10.3pt,c:pigment))
  ]
]
#for (i,b) in books.enumerate() {
  let n=b.intro
  let prev=if i==0 {<anatomy>} else {target(books.at(i - 1))}
  let next=if i==9 {<statements>} else {target(books.at(i+1))}
  spread("book-"+b.id,b.volume+"　"+b.title,b.question,pdf(b),n,findings.at(i),rgb(b.colors.first()),
    "正式稿　 /　第 "+str(n)+"–"+str(n+1)+" 页",prev,next)
}
#spread("statements","排版样张　I","定义、证明与测量公设",specimen(books.at(5)),2,
  [同一章内的论述共用一条编号，习题另计。长定理和长证明都能自然换页。],teal,"量子力学　 /　第 2–3 页",target(books.last()),<charts>)
#spread("charts","排版样张　II","从科学插图到读数表",specimen(books.at(7)),4,
  [左页取图上能手算的点，用绘图函数核对读数。右页沿两个方向投影，检查分图、表格和跨章引用。],teal,"量子场论　 /　第 4–5 页",<statements>,<paragraphs>)


#let total(key) = books.map(b => b.at(key)).sum()
#let pair(key,j) = books.map(b => b.at(key).at(j)).sum()
#let essay(body,size:11.8pt) = {
  set text(size:size)
  set par(justify:true,leading:.86em,spacing:.86em,first-line-indent:(amount:2em,all:true))
  body
  parbreak()
}
#pg("paragraphs","中文首行与行间公式")[
  #header([句号结束一句，空行开始一段],[左边取自每册样张的第 6 页。每条细线长两个汉字，线的左、右两端分别标出同段续写和新段的起笔位置。],[CHINESE PARAGRAPHS])
  #put(14mm,39mm,142mm,leaf(specimen(books.at(1)),6,142mm,"短线标明顶格和空两个汉字的位置"))
  #put(168mm,41mm,186mm)[
    #face([公式之后是否另起一段],size:17.2pt,c:teal)
    #v(4mm)
    #essay[行间式占据独立的一行，有时它只说完了半句话。即使式末已经写了句号，下面一句也可能仍在解释刚算出的结果。读者需要从起笔位置看出作者是否换了话题。]
  ]
  #for (i,(num,title,desc)) in (
    ("01", [逗号之后接着写], [公式后直接换行。“其中”补足前面的句子，从正文左缘开始。]),
    ("02", [句号之后仍属原段], [仍然直接换行。先写位移关系，再说明位移加倍，两句合在同一段。]),
    ("03", [句号之后另起一段], [式末留一个空行。话题由位移转到路程，段首空两字。]),
  ).enumerate() {
    let y=75mm+27mm*i
    stroke(168mm,y,186mm)
    put(168mm,y+4mm,186mm)[
      #text(size:14pt,fill:teal,num)#h(4mm)#face(title,size:12.9pt)
      #h(1fr)#face(if i==2 {[24 pt　空两字]} else {[0 pt　顶格]},size:11pt,c:accent)
      #v(3mm)
      #text(size:11.5pt,desc)
    ]
  }
  #stroke(168mm,157mm,186mm,c:teal)
  #put(168mm,163mm,186mm)[
    #face([写作时的三个约定],size:13.5pt,c:teal)
    #v(3.7mm)
    #set par(leading:.78em,justify:true)
    #set text(size:11.6pt)
    #grid(columns:(26mm,1fr),column-gutter:4mm,row-gutter:4mm,
      face([普通段落],size:11.3pt),[章首、节首、图表后、定理和习题正文都空两字。定理以框内正文的左缘起算。标题、题号与图注各有自己的对齐线。],
      face([公式与换页],size:11.3pt),[公式标签只负责交叉引用。自动跨页、无编号公式和连续公式沿用同一套分段规则。可以用 #raw("#parbreak()") 明确断段。],
      face([特殊环境],size:11.3pt),[手写嵌套文本块时，可用 #raw("#resume[接写]") 或 #raw("#new-par[新段]") 指定一个完整段落。普通正文无需逐段添加命令。],
    )
  ]
  #put(168mm,228mm,186mm)[
    #block(width:100%,height:0pt,stroke:(top:.5pt+rule))
    #v(3.4mm)
    #aside[已测 #pair("starts",0) 处书稿起笔、#pair("starts",1) 处样张起笔和 #report.boundaries 项边界用例。]
  ]
  #footer[完整源码在各册 examples/paragraphs.typ，规则集中在 template/paragraphs.typ。]
]
#pg("a4","三档 A4 版心")[
  #header([同样的纸，三种行宽],[固定 12 pt 宋体、0.89 em 行间距参数、同一段文字与同一幅图。三张校样等比缩小，能直接比较行尾、公式、图注和页边。],[A4  /  TEXT AREA])
  #for (j,(id,w,high,inside,outside,top,bottom,n,desc)) in (
    ("A",160,247,25,25,25,25,38,[四边相等，图注和正文换行较早。]),
    ("B",170,258,22,18,20,19,40,[保留装订余量，行间式与编号分得开。]),
    ("C",177,264,18,15,17,16,42,[图形更宽，外侧空白也进一步收窄。]),
  ).enumerate() {
    let x=14mm+j*116mm
    put(x,40mm,108mm,leaf(proof("A4-"+id),1,108mm,"A4 版心对照 "+id))
    put(x,199mm,108mm)[
      #text(size:16pt,fill:teal)[#id]　#face([#w × #high mm],size:13.3pt)
      #h(1fr)#face(if j==1 {[采用　·　约 #n 字]} else {[约 #n 字]},size:11pt,c:if j==1 {accent} else {muted})
      #v(3.6mm)
      #aside[内 #inside 　外 #outside 　上 #top 　下 #bottom 　（mm）]
      #v(4.5mm)
      #text(size:11.7pt,desc)
    ]
    stroke(x,238mm,108mm,c:if j==1 {teal} else {rule},t:if j==1 {1.6pt} else {.5pt})
  }
  #footer[双面打印选实际大小和长边翻转。装订线在内侧，外侧页脚显示页码。字数按全角字宽估算。]
]
#pg("edits","修订记录")[
  #header([从试读中改了什么],[每轮以排出的书页为准。点选小标题，可以跳到相应的跨页或对照样张。],[REVISION NOTES])
  #for (j,(id,k,title,before,change,after)) in (
    ("rhythm", "01", "先看书页的节奏",
      [黑体正文配上粗横线，章题十分醒目，读到密集的公式时却很难把注意力留在等号上。],
      [让宋体承接西文衬线体，章名用黑体。普通页只保留书名或章名与外侧页码。],
      [页眉可以辨明位置。短行内式保持完整，多行等式按等号排列。]),
    ("a4", "02", "重做 A4 版心",
      [旧稿的版心宽 124 mm，一行约 32 字。放在 A4 纸上，左右空白占去了不少可用空间。],
      [在 A4 上依次试排 160、170、177 mm 三种行宽。正文改为 12 pt，内侧多留 4 mm。],
      [成稿每行约 40 字。用原尺寸打印即可得到内侧 22 mm、外侧 18 mm 的镜像边距。]),
    ("paragraphs", "03", "恢复段落层次",
      [节首、图表后的首段原先有时顶格。若简单地强制所有段落缩进，公式后紧接的“其中”也跟着右移。],
      [新段统一空两字。在排版前识别公式之后的空行，保留同段续文。另测连续公式、换页和局部样式。],
      [书稿正文的新段首字偏移 24 pt，接写偏移为零。定理以内侧正文边缘为准，题号和简答链接同页。]),
    ("colors", "04", "分开相近的蓝色",
      [把十张封面缩小后，数学第一册、广义相对论和量子场论的蓝色接近。另有少数浅色线条在灰度下偏弱。],
      [第一册改用松叶绿与麦金，广义相对论采用蓝墨与古金。封面在 OKLab 空间过渡，正文图形加强线型区分。],
      [每册取 101 个色点，与本册纸色比较。最小对比度约 #calc.round(calc.min(..books.map(b=>b.contrast.drawing)),digits:2)∶1。纸面效果仍取决于纸张和油墨。]),
    ("book-QFT", "05", "先让问题有答案",
      [第一稿过早引入还未说明的专业概念。以量子场论为例，读者刚翻开导论就要认识谱和外线。],
      [改从两根匀速转动的指针和一次平均算起。其余各册也先约定可测的量，再分开说明定义、模型与假定。],
      [每篇导论有三个相连的小节，一幅示意图和一幅定量图。题目附可返回的简答，便于落笔后核对。]),
    ("audit", "06", "复查续写过程",
      [正式书稿还没有普通章。只读导论，无法检验跳写、附录、跨页证明和远距离引用是否可靠。],
      [在临时工程里逆序登记第 15、1 章，跳过第 2 节。另试长证明、无编号公式、附录和各册 README 示例。],
      [成书按规划恢复章序，引用使用目标所在章的编号。示例和长证明保留在测试中，正式目录没有占位正文。]),
  ).enumerate() {
    let y=40mm+33.8mm*j
    put(14mm,y,51mm)[
      #text(fill:teal,size:15pt,k)
      #v(3mm)
      #link(label(id),face(title,c:teal,size:12.5pt))
    ]
    for (i,txt) in (before,change,after).enumerate() {
      put(67mm+i*97mm,y,92mm)[
        #face(("试读时","修改后","复核").at(i),size:10pt,c:if i==2 {teal} else {muted})
        #v(2.2mm)
        #set par(leading:.73em,justify:true)
        #text(size:11.1pt,txt)
      ]
    }
    if j < 5 {stroke(14mm,y+30.2mm,340mm)}
  }
  #footer[本轮以 PDF 数字校样复核。整套的试排和检查脚本都与单册的写作入口分开。]
]

#pg("audit","逐册编译与校验")[
  #header([十册单独编译],[每次从一个空目录开始，只复制该册源码。下表用斜线分开正式稿与排版样张。规划章、节计数含附录，导论另计。],[INDEPENDENT BUILDS])
  #let x0=(14,31,95,125,155,185,215,246,279,315)
  #let widths=(15,63,28,28,28,28,30,32,34,39)
  #for (i,name) in ("卷","书名","章及附录","节","页数","书签","内部链接","实测起笔","习题简答","隔离编译").enumerate() {
    put(x0.at(i)*1mm,41mm,widths.at(i)*1mm,face(name,size:10.7pt,c:muted))
  }
  #let slash(a,b)=[#a / #b]
  #for (i,b) in books.enumerate() {
    let y=53mm+10.9mm*i
    stroke(14mm,y - 3.2mm,340mm)
    for (j,value) in (text(size:13pt,fill:rgb(b.colors.first()),b.volume),
      link(target(b),face(b.title,size:11.3pt)),
      if b.appendices>0 {[#b.chapters + #b.appendices]} else {str(b.chapters)},
      str(b.sections),slash(b.pages,b.samplePages),slash(..b.marks),slash(..b.links),
      slash(..b.starts),str(b.solutions),face([两份通过],size:11pt,c:teal)).enumerate() {
      put(x0.at(j)*1mm,y,widths.at(j)*1mm,value)
    }
  }
  #stroke(14mm,159mm,340mm,c:teal,t:.75pt)
  #for (j,value) in ([ ],face([全套合计],size:12pt,c:teal),
    [#total("chapters") + #total("appendices")],str(total("sections")),
    slash(total("pages"),total("samplePages")),slash(pair("marks",0),pair("marks",1)),
    slash(pair("links",0),pair("links",1)),slash(pair("starts",0),pair("starts",1)),
    str(total("solutions")),face([20 份通过],size:11pt,c:teal)).enumerate() {
    put(x0.at(j)*1mm,163mm,widths.at(j)*1mm,value)
  }
  #stroke(14mm,174mm,340mm,c:teal,t:.75pt)
  #for (j,(title,txt)) in (
    ([编译与字体],[已试 #report.compiler。默认使用宋体、Noto Sans SC 和内置的西文、数学字体。中文正文改为 Noto Sans SC 后，逐册编译和页数检查也通过。]),
    ([结构与依赖],[两条编译命令均无警告。逐条核对目录、书签、习题、索引和内部链接的目标页。依赖记录只含本册文件和公开缓存包，首次取包需要联网。]),
    ([图形与正文],[独立核算十册的绘图函数。复核 #total("equations") 个行间式中 #total("fractions") 个分式的结构、#total("numbered") 处编号的间距及 #report.boundaries 项段落边界用例。未发现文字越出版心或异常空页。]),
  ).enumerate() {
    put(14mm+j*116mm,182mm,106mm)[
      #face(title,size:12.6pt,c:teal)
      #v(3.3mm)
      #essay(txt,size:11.6pt)
    ]
  }
  #put(14mm,227.5mm,340mm)[
    #stroke(0mm,0mm,340mm)
    #v(4mm)
    #raw("typst compile main.typ") #h(10mm) #raw("typst compile examples/specimen.typ --root .")
    #h(1fr)#aside[从任意单册根目录执行]
  ]
  #footer[模板 #books.first().version　 /　physica 0.9.8　·　CeTZ 0.5.2　·　Lilaq 0.6.0]
]
#pg("sources","写作与设计所据")[
  #header([几处可以回读的原文],[左列是这次研读的俄文段落和它们引出的写法，右列是版心、色彩和绘图取舍。点选有色书名或资料名可访问原文。各篇导论另附本册参考文献。],[NOTES AND SOURCES])
  #let src(url,name)=link(url,face(name,size:12.6pt,c:teal))
  #let notes=(
    (src("https://radfiz.org.ua/files/k2/s3/TeopMex/Landau%2CLifshic/Landay_I.pdf",[Ландау, Лифшиц · Механика　§ 1–2]),
      [先看物体的大小在所问的问题中能否略去，再决定用几个坐标描述它。第一册也先问五次读数能排除什么，然后才约定一条速度曲线。]),
    (src("https://inp.nsk.su/~telnov/mech/uchebniki/Landau-TeorFiz_t2_Pole.pdf",[Теория поля　§ 2–3、§ 8–9]),
      [比较两只运动不同的钟时，先让它们再次相遇，读数之差便不依赖远处怎样对时。写自由粒子的作用量时，先列出容许的量，再用低速极限确定系数。]),
    (src("https://ikfia.ysn.ru/wp-content/uploads/2018/01/LandauLifshic_t5_ch1_1948ru-1.pdf",[Квантовая механика　§ 1]),
      [从实验能给出的信息出发，辨认已有概念的限度。量子力学导论先交给读者两批落点，直到相同的中心位置无法辨别两种过程，才去计算波包的宽度。]),
    (src("https://github.com/ZhouRui-xzit/Notes-in-Physics/tree/bfff6cecd9d6d8207180b24c765faddcd1c583ea",[Notes-in-Physics　·　QFT 原稿]),
      [参照原入口、记号库和相应章节。保留物理记号的单一入口，把粒子态与散射的准备移到量子力学。量子场论的 ORIGIN.md 逐项列出旧稿位置与新目录的关系。]),
    ([#src("https://www.w3.org/TR/clreq/",[中文排版需求])　#src("https://typst.app/docs/reference/model/par/#parameters-first-line-indent",[Typst · par])　#src("https://typst.app/docs/reference/model/parbreak/",[parbreak])],
      [用全角字宽比较三档 A4 版心。段首规则取两字，行间式后区分续句与新段。页面尺寸与各项毫米数是本套书的试排选择。]),
    ([#src("https://sronpersonalpages.nl/~pault/",[Paul Tol])　#src("https://colorbrewer2.org/learnmore/schemes_full.html",[ColorBrewer])],
      [先区分需要按大小排序的量与仅需辨明身份的对象。前者可随一个实参数连续变色，后者使用少数有明确分工的线色。各册色值在同一墨色下另行调配。]),
    ([#src("https://jfly.uni-koeln.de/color/",[Okabe 与 Ito])　#src("https://www.fabiocrameri.ch/colourmaps/",[Scientific colour maps])],
      [两条曲线既靠颜色区分，也靠实线与虚线区分。对比度检查逐点取自实际绘图函数。读图时还可用标记或图注中的一个具体数值核对。]),
    ([#src("https://nipponcolors.com/",[日本の伝統色])　#src("https://github.com/lxgw/LxgwNeoZhiSong/releases/tag/v1.071",[霞鹜新致宋])],
      [参考纸色与低饱和墨色的相邻关系。窄版心初稿使用霞鹜新致宋，保留嵌入字形的试排 PDF。独立书稿无需安装该试验字体。]),
  )
  #for (i,(title,detail)) in notes.enumerate() {
    let x=14mm+calc.floor(i/4)*175mm
    let y=41mm+calc.rem(i,4)*51.1mm
    if calc.rem(i,4)>0 {stroke(x,y - 6mm,165mm)}
    put(x,y,164mm)[
      #title
      #v(4.3mm)
      #essay(detail,size:11.9pt)
    ]
  }
  #footer[在整套目录打开 index.html 可以查书名、导论、索引和规划节名。续写从各册的 README.md 开始。]
]
