#import "../../globals.typ": *
#import "../figures.typ": ink

// from the longer deck on the same paper, `graph-pattern-calculus/`

= How to read a mathematical model

== Two axes

Before I present the paper, \
here is my *personal view* on how to read a mathematical model.

#defbox[
  A formal system (a mathematical model) has two axes: \
  *finitely many concepts* and *finitely many inference rules*.
]

#let card(pos, title, body, fill) = fletcher.node(
  pos,
  align(center)[*#title* \ #text(0.85em, body)],
  shape: fletcher.shapes.rect,
  fill: fill,
  inset: 0.5em,
  corner-radius: 4pt,
  width: 13em,
)
#align(center, fletcher.diagram(
  spacing: (5em, 0.4em),
  card((0, 0), [Concepts], [what there is], box-fill-gray),
  card((0, 1), [Inference rules], [what we can derive], box-fill-gray),
  card((1, 0.5), [Properties, theorems], [what then holds], box-fill-blue),
  fletcher.edge((0, 0), (1, 0.5), "-|>", stroke: 1.3pt + ink),
  fletcher.edge((0, 1), (1, 0.5), "-|>", stroke: 1.3pt + ink),
))

First *understand the definitions*, then look at the *properties and theorems*.

== What we look at in this paper introduction

In a formal system, I think that these three matter most.

#modern-table(
  columns: (auto, 1fr, auto),
  align: (left, left, left),
  [What], [Question], [Section],
  [*Purpose*], [What is the system for?], [Purpose (done)],
  [*Structure*], [What is built, and how?], [The structure of GPC],
  [*Good properties*], [What then holds?], [Good properties of GPC],
)

#v(0.5em)

We have seen the purpose. Next come the *structure* and the *good properties*.
