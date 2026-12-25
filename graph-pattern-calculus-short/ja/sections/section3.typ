#import "../../../globals.typ": *
#import "../../figures.typ": *
#import "../../words.typ": ja as w

= GPC の持つ良い性質

== 必ず成り立つ、三つの性質

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.4em,
  align: horizon,
  marked-pillars(w),
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.7em,
    row-gutter: 1.6em,
    badge[1], [変数の型は、\ *一意*に決まる。],
    badge[2], [解は、必ず \ *型に合う*。],
    badge[3], [解は、必ず \ *有限個*である。],
  ),
)

#v(0.4em)

#defbox[
  型の付いた問合せなら、*どんなグラフでも*成り立つ。
]

== なぜ、必ず成り立つのか

#modern-table(
  columns: (auto, 1fr),
  align: left + horizon,
  inset: (x: 0.7em, y: 0.8em),
  [性質], [理由],
  [#badge[1] #h(0.2em) 型は、*一意*に決まる。],
  [パターンの書き方ごとに、型の規則がある。\ *二つの規則が同時に合う*ことはない。],

  [#badge[2] #h(0.2em) 解は、*型に合う*。],
  [どの書き方でも、\ *結果が型に合う*ことを確かめられる。],

  [#badge[3] #h(0.2em) 解は、*有限個*である。],
  [制限子があるので、*経路*が有限個になる。\ *変数に入るもの*も、有限通りになる。],
)
