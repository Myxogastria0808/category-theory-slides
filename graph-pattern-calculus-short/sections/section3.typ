#import "../../globals.typ": *
#import "../figures.typ": *
#import "../words.typ": en

= Good properties of GPC

== Three things that always hold

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.4em,
  align: horizon,
  marked-pillars(en),
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.7em,
    row-gutter: 1.6em,
    badge[1], [Every variable has \ *exactly one* type.],
    badge[2], [Every answer \ *fits the types*.],
    badge[3], [There are only \ *finitely many* answers.],
  ),
)

#v(0.4em)

#defbox[
  If a query has types, this holds on *every graph*.
]

== Why do they always hold?

#modern-table(
  columns: (auto, 1fr),
  align: left + horizon,
  inset: (x: 0.7em, y: 0.8em),
  [Property], [Reason],
  [#badge[1] #h(0.2em) *Exactly one* type],
  [Each way to write a pattern has a typing rule. \ *Two rules never apply* at the same time.],

  [#badge[2] #h(0.2em) Answers *fit the types*],
  [For each way to write a pattern, \ we can check that *the result fits the types*.],

  [#badge[3] #h(0.2em) *Finitely many* answers],
  [The restrictor leaves finitely many *routes*. \ So *what the variables hold* is finite, too.],
)
