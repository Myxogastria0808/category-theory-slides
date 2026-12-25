#import "../../globals.typ": *

= Summary

== Summary of GPC

#modern-table(
  columns: (auto, 1fr),
  align: (left + horizon, left),
  inset: (x: 1.1em, y: 0.7em),
  [What], [In short],
  [*Purpose*],
  [A small theory of the essence of GQL, to be *studied*. \ It says exactly *what a graph query gives*.],

  [*Structure*],
  [We write a query as a *pattern* with variables. \ The query decides the *types*, the graph the *answers*.],

  [*Good properties*],
  [Every variable has exactly one type. \ The answers fit the types and are *finitely many*.],
)

#smallnote[Not covered here: expressive power, complexity, future extensions.]
