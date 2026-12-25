#import "../../globals.typ": *
#import "../figures.typ": *
#import "../words.typ": *

= The structure of GPC

== A property graph is a directed graph with data on nodes and edges

#align(center, network(en, data: true))

#v(0.5em)

- The *nodes* in this example are three users and a company.
- *Edges* connect nodes and have a direction, such as "Alice follows Bob".
- Both can carry *labels*: plain tags such as "User" or "follows", without a key.
- Both can also carry *data* as pairs of a key and a value, such as "age : 21".

== Asking the graph a question (graph query)

#defbox[
  From Alice, go along one or more #var[follows] to a #var[user] \
  who works at a #var[company] or is 20 years old.
]

#align(center, query-shape(en))

- Such a question is a *query*. It describes the *pattern* that we look for.
- #var[user], #var[follows] and #var[company] are *variables*: the parts we want to know.

== For example, these two places fit

#align(center, fits(en))

#v(0.4em)

- *Bob* is one follow away, and works at #en.employer.
- *Carol* is two follows away, and is 20: there is no company to put in.
- The answer is *every* place that fits, with *what the variables hold* there.

== Assigning types to variables

#align(center, network(en))

#v(0.2em)

The *type* of a variable says *what kind of thing* it holds. For example:

#modern-table(
  columns: (auto, auto, 1fr),
  align: (left, left, left),
  inset: (x: 0.9em, y: 0.45em),
  [Type], [A variable of this type holds], [In this graph],
  type-name(Node), [a node], [Alice, Bob, Carol, #en.employer],
  type-name(Edge), [an edge], [F1, F2, F3, W1],
)

== Why types? (1) A node is not an edge

Suppose that a query uses the same variable #var($x$) in two places:

#align(center, node-and-edge)

#modern-table(
  columns: (auto, auto, 1fr),
  align: (left, left, left),
  inset: (x: 0.9em, y: 0.5em),
  [Where #var($x$) is written], [So its type is], [It would hold],
  [on a node], type-name(Node), [a node, such as Alice],
  [on an edge], type-name(Edge), [an edge, such as F1],
)

- The name alone *does not tell* a node from an edge. The *type* does.
- No variable is *both* a node and an edge. This query makes no sense.

== Why types? (2) One element cannot be compared with several

#align(center, two-follows(en))

#v(-0.6em)

Suppose that we keep only the answers where *the year of #var[follows] is 2024*.

#v(-0.5em)

#comparison(en)

#v(-0.5em)

- #var[follows] is *repeated*, so it can hold *several* edges.
- With several edges, it is *unclear which to compare*.
- So it needs another type than #type-name(Edge): #type-name(Group(Edge)), a *group of edges*.
- Then we see that such a condition is *not possible*.

== The variables of this query have three types

Besides one thing or several, a variable *may or may not have a value*. \
We express such a variable by the type #type-name($sans("Maybe")$).

#modern-table(
  columns: (auto, auto, 1fr, auto),
  align: (left + horizon, center + horizon, left + horizon, left + horizon),
  inset: (x: 0.55em, y: 0.7em),
  [Variable], [], [What it holds], [Type],
  var[user], ways.single, [a node], type-name(Node),
  var[follows], ways.repeat, [an edge that is *repeated*], type-name(Group(Edge)),
  var[company], ways.maybe, [a node that *may be missing*], type-name(Maybe(Node)),
)

- #type-name(Group(Edge)): a *group of edges*, one for each repetition.
- #type-name(Maybe(Node)): written on one side of "or", so there may be *none*.

== A cycle gives infinitely many answers

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.2em,
  align: horizon,
  [
    #round-trip(en)

    Alice and Bob \
    *follow each other*.
  ],
  modern-table(
    columns: (1fr, auto),
    align: (left, left),
    inset: (x: 0.7em, y: 0.5em),
    [Rounds], [What #var[follows] holds],
    [none], items(green, [F1]),
    [one], items(green, [F1], [F3], [F1]),
    [two], items(green, [F1], [F3], [F1], [F3], [F1]),
    [without end], […],
  ),
)

#v(0.5em)

- The query *repeats*, so we can go around again and again.
- Each round is *another answer*. So there are *infinitely many* answers.

== The remedy: every query has a restrictor

#defbox[
  A *restrictor* limits the routes. Every query must have one. \
  Here we use *trail*: never take the *same edge twice*.
]

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.2em,
  align: horizon,
  round-trip(en),
  modern-table(
    columns: (1fr, auto),
    align: (left, center),
    inset: (x: 0.7em, y: 0.5em),
    [Routes from Alice to Bob], [trail],
    [F1], good[keep],
    [F1, F3, F1], bad[drop],
    [F1, F3, F1, F3, F1], bad[drop],
    [… (without end)], bad[drop],
  ),
)

#v(0.3em)

The endless routes are dropped. Only the *two answers* that we saw first are left.

== The restrictors: trail, simple, shortest

#align(center, round-trip(en))

#v(-0.6em)

#modern-table(
  columns: (auto, 1fr, auto),
  align: left + horizon,
  inset: (x: 0.7em, y: 0.42em),
  [Restrictor], [Routes to keep], [In this example],
  [*trail*], [no *edge* twice], [drops F1, F3, F1 (F1 twice)],
  [*simple*], [no *node* twice], [also drops F1, F3 (Alice twice)],
  [*shortest*], [the *shortest* from start to end], [from Alice to Bob, only F1 is left],
)

- *shortest* can be combined with *simple* or *trail*.

== Recap: two places in the graph fit

#align(center, fits(en))

#v(0.8em)

With what we have seen so far, we can arrange these answers as follows.

== The answers in one picture

#pillars(en.vars, (
  types-layer(en, [variable → type]),
  answer-1(en),
  answer-2(en),
), plate: 53pt, gap: 10pt)

#v(-0.3em)

*Down* a pillar: one variable. #h(1em) *Across* a lower layer: one answer, with its route. \
The top layer is the *types*: the *query alone* decides them. \
The lower layers are *what the variables hold*: we find it *in the graph*.
