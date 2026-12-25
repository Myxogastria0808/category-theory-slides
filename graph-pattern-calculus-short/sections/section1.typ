#import "../../globals.typ": *
#import "../figures.typ": ref-no

= Purpose

== Background: the GQL standard has problems

*GQL* is a graph query language that ISO is developing. \
It has the following problems.

#label-row(
  gutter: 0.8em,
  (
    [Hard to read],
    [
      The standard takes close to *100 pages*. It is written for developers, and *not human-friendly*.
    ],
  ),
  (
    [Hard to get],
    [
      Even that text is *not available* to researchers. It will come out in 2023, *behind a paywall*.
    ],
  ),
  (
    [Only an overview],
    [
      The only public source #ref-no(2) is an overview. It is *hardly a basis* for research.
    ],
  ),
)

#smallnote[This was the situation when the paper was written.]

== Goal: a small theory that captures the essence of GQL

#defbox[
  Introduce a small theory that captures *the essence* of GQL \
  pattern matching, without every single feature.
]

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  [Language in practice], [Theory that captures its essence],
  [SQL], [Relational calculus],
  [Pattern matching of GQL], [*GPC* #ref-no(1) (Graph Pattern Calculus)],
)

- It has to be a language that can be *studied in theory*.
- It is only a core. Other features can be *added later* as extensions.
