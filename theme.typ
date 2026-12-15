// https://x.com/FinanceYF5/status/2128694672315109425
// 把参考图的色标按高度分组。印刷正文只用深色，浅色用于纸面层次和插图。
#let sky = (
  sunrise: (rgb("#FEE2CE"), rgb("#FDD2C7"), rgb("#FCA3A4"), rgb("#E78DA5")),
  cloud: (rgb("#B7E3FB"), rgb("#ABE0FD"), rgb("#B7CAFA"), rgb("#E4C3EA")),
  strato: (rgb("#6F96F0"), rgb("#628DEC"), rgb("#626ACE"), rgb("#4854B7")),
  orbit: (rgb("#21569E"), rgb("#174A8D"), rgb("#123E82"), rgb("#0D306F")),
  pleiades: (rgb("#443784"), rgb("#322B71"), rgb("#252266"), rgb("#1C1B5A")),
  orion: (rgb("#5C3976"), rgb("#4E2F6A"), rgb("#2A1E56"), rgb("#1D164D")),
  andromeda: (rgb("#283167"), rgb("#19234F"), rgb("#0A1845"), rgb("#061242")),
  space: (rgb("#0D1D46"), rgb("#051333"), rgb("#02102F"), rgb("#000B29")),
)

#let default-colors = (
  coverrgb: sky.space.at(1),
  cover-paper: gradient.linear(
    (rgb("#0C173C"), 0%), (rgb("#222D63"), 40%),
    (rgb("#463567"), 70%), (rgb("#171739"), 100%), angle: 83deg,
  ),
  cover-ink: rgb("#FFF7EC"),
  cover-detail: rgb("#F3D6C4"),
  beams: (rgb("#8895FF"), rgb("#8EE6FF"), rgb("#DEBDFD"), rgb("#FFBF8A"), rgb("#FF8D9B")),
  titlergb: sky.strato.at(1),
  headingcolor: sky.andromeda.first(),
  refcolor: sky.strato.last(),
  night: sky.andromeda.at(1),
  ink: rgb("#192039"),
  muted: rgb("#526381"),
  paper: white,
  panel: rgb("#EEF3FC"),
  rule: rgb("#C9D5EA"),
  glow: sky.sunrise.first(),
  coral: sky.sunrise.at(2),
)

#let book-palette(colors) = {
  let c = default-colors + colors
  (
    ..c,
    deep: c.headingcolor,
    blue: c.titlergb,
    accent: c.refcolor,
    cover: c.coverrgb,
  )
}

#let heading-font = ("LXGW Neo XiHei",)
#let cover-title-font = ("Baskerville", "Libertinus Serif", "LXGW Neo ZhiSong")
#let display-font = ("Avenir Next", "LXGW Neo XiHei")
#let body-font = ("LXGW Neo ZhiSong",)
#let emphasis-font = ("霞鶩文楷", "LXGW Neo ZhiSong")
#let math-font = ("New Computer Modern Math", "LXGW Neo ZhiSong")
#let body-size = 11.2pt
#let caption-size = 9.5pt
#let note-size = 9pt

// 同一色系内分开配置标题、线条和衬底，跨页的长题目只在标题下铺色。
#let theorem-colors = (
  proposition: (title: sky.pleiades.first(), line: sky.strato.at(2), fill: rgb("#F3F2FC")),
  definition: (title: sky.orbit.at(2), line: sky.strato.at(1), fill: rgb("#F0F6FE")),
  example: (title: rgb("#914653"), line: sky.sunrise.last(), fill: rgb("#FFF5F2")),
  exercise: (title: sky.orbit.at(1), line: sky.strato.first(), fill: rgb("#EFF5FF")),
  problem: (title: sky.pleiades.first(), line: sky.strato.at(2), fill: rgb("#F1F0FC")),
)
#let active-palette = state("qft-palette", book-palette((:)))
#let appendix-mode = state("qft-appendix", false)

// 清晨、上午、正午、黄昏、深夜。每组由天顶至地平线、远景至近景排列。
#let day-cycle = (
  (
    phase: "dawn", disk-pos: (160, 504, 62), shift: 6,
    air: (rgb("#ACB9ED"), sky.cloud.last(), sky.sunrise.at(2), sky.sunrise.at(1), rgb("#FFF2CA")),
    field: (sky.sunrise.last(), rgb("#8A6AB8"), sky.pleiades.first(), rgb("#161840")),
    edge: (sky.sunrise.first(), sky.sunrise.at(1), sky.cloud.last()),
    disk: (rgb("#FFFCED"), rgb("#FFBF81")), halo: sky.sunrise.first(), title: sky.andromeda.at(1),
  ),
  (
    phase: "morning", disk-pos: (247, 373, 53), shift: 23,
    air: (rgb("#A2CBF1"), rgb("#E6D7F4"), rgb("#FFBDB7"), rgb("#FFDDAD"), rgb("#FFF1BF")),
    field: (rgb("#F79786"), rgb("#AA78AF"), rgb("#605A9C"), rgb("#262D59")),
    edge: (rgb("#FFF1C8"), rgb("#FFD5BB"), rgb("#E7C6F7")),
    disk: (rgb("#FFED9C"), rgb("#FFA76A")), halo: rgb("#FFE2AB"), title: sky.andromeda.at(1),
  ),
  (
    phase: "noon", disk-pos: (483, 166, 42), shift: -18,
    air: (rgb("#9AD4E8"), rgb("#E0EDCE"), rgb("#FFF1BD"), rgb("#FFE7B5"), rgb("#FFD09F")),
    field: (rgb("#EDA978"), rgb("#AF89AD"), rgb("#696AA0"), rgb("#364272")),
    edge: (rgb("#FFF3B4"), rgb("#FFE1AB"), rgb("#DDCBFB")),
    disk: (rgb("#FFDA5A"), rgb("#FF9B42")), halo: rgb("#FFE393"), title: sky.andromeda.at(1),
  ),
  (
    phase: "dusk", disk-pos: (410, 521, 59), shift: 4,
    air: (sky.pleiades.at(2), rgb("#654590"), rgb("#CA668C"), rgb("#FF927B"), rgb("#FFCF99")),
    field: (rgb("#E47772"), rgb("#904A84"), sky.orion.at(1), sky.orion.last()),
    edge: (sky.sunrise.first(), sky.sunrise.at(2), sky.sunrise.last()),
    disk: (rgb("#FFF2CA"), rgb("#FF9154")), halo: rgb("#FFB061"), title: white,
  ),
  (
    phase: "night", disk-pos: (411, 300, 40), shift: -8,
    air: (sky.space.last(), sky.space.at(1), sky.space.first(), sky.andromeda.first(), sky.pleiades.first()),
    field: (sky.strato.last(), sky.pleiades.at(2), sky.andromeda.at(2), sky.space.last()),
    edge: (sky.cloud.at(2), sky.strato.first(), sky.strato.at(1)),
    disk: (white, sky.cloud.at(2)), halo: sky.cloud.at(2), title: white,
  ),
)
