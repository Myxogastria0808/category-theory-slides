// GPC-specific notation and figures shared by this deck's sections
#import "../globals.typ": fletcher
#import "@preview/curryst:0.5.1": prooftree, rule

// ---- notation ----

// types of the type system (sans-serif, as in the paper)
#let Node = $sans("Node")$
#let Edge = $sans("Edge")$
#let Path = $sans("Path")$
#let Bool = $sans("Bool")$
#let Maybe(t) = $sans("Maybe")(#t)$
#let Group(t) = $sans("Group")(#t)$

// restrictors
#let simple = $sans("simple")$
#let trail = $sans("trail")$
#let shortest = $sans("shortest")$

// operators on expressions / paths
#let var = $op("var")$
#let sch = $op("sch")$
#let src = $op("src")$
#let tgt = $op("tgt")$
#let len = $op("len")$
#let endpoints = $op("endpoints")$
#let pathf = $op("path")$
#let Const = $"Const"$
#let Paths = $"Paths"$

// values, assignments and the set of answers ⟦ξ⟧_G
#let Nothing = $sans("Nothing")$
#let lst = $op("list")$
#let collect = $op(bold("collect"))$
#let dom = $op("dom")$
#let nobinding = $square.stroked$
#let sem(xi) = $⟦#xi⟧_G$
#let sempow(pi, i) = $⟦#pi⟧_G^#i$

// the direction metavariable ⟺ and edge patterns with a descriptor on top
#let dir = $arrow.l.r.double.long$
#let edge-pat(sym, d) = $stretch(sym, size: #(100% + 1.4em))^(#d)$
#let dedge(d) = edge-pat(sym.arrow.l.r.double, d)
#let redge(d) = edge-pat(sym.arrow.r, d)
#let ledge(d) = edge-pat(sym.arrow.l, d)
#let uedge(d) = $limits(#line(length: 2.4em, stroke: 0.05em))^(#d)$

// conditioning π_⟨θ⟩
#let cond(p, t) = $#p _(chevron.l #t chevron.r)$

// a label-only descriptor ":ℓ" without relation spacing around the colon
#let lab(l) = $class("normal", :) #l$

// { head | conditions }, with one condition per line
#let setof(head, ..conds) = $display(lr({
  #head mid(|)
  #math.mat(delim: none, align: left, row-gap: 0.25em, ..conds.pos().map(c => (c,)))
}))$

// the side condition of a pattern whose label can be left out
#let ifell = $#h(0.3em) "("ell "があるとき)"$

// ---- inference rules ----

// inline math may poke out of its line by a part of the leading; without any
// leading, labels above arrows stay clear of the bars and boxes around them
#let tight(body) = {
  set par(leading: 0pt)
  body
}

// an inline formula that is kept on one line, clear of the lines around it
#let whole(formula) = box(tight(formula))

// an inference rule (curryst), conclusion first, then premises
#let infer(conclusion, ..premises) = tight(prooftree(rule(conclusion, ..premises)))

// a compact "label: rule" cell for laying rules out in a grid
#let named-rule(name, conclusion, ..premises) = block(breakable: false, [
  #text(0.8em, fill: luma(90), name) \
  #infer(conclusion, ..premises)
])

// ---- property-graph figures ----

// static figures use `fletcher.diagram` directly: the animated `diagram` of
// globals.typ breaks when it is measured (e.g. inside `label-row`)
#let ink = luma(50)
#let graph-fig(spacing: 5.5em, ..items) = fletcher.diagram(spacing: spacing, ..items)

// a graph node, with optional labels/properties written above or underneath
#let gnode(pos, name, above: none, below: none) = {
  fletcher.node(
    pos,
    name,
    shape: fletcher.shapes.circle,
    radius: 17pt,
    inset: 0pt,
    stroke: 1.3pt + ink,
  )
  if above != none {
    fletcher.node((rel: (0pt, 29pt), to: pos), text(0.8em, above), inset: 0pt)
  }
  if below != none {
    fletcher.node((rel: (0pt, -29pt), to: pos), text(0.8em, below), inset: 0pt)
  }
}

// a directed graph edge
#let gedge(from, to, name, ..args) = fletcher.edge(
  from,
  to,
  name,
  "-|>",
  stroke: 1.3pt + ink,
  ..args,
)

// ---- the running example of the deck ----

#let example-graph = graph-fig(
  gnode((0, 0), $n_1$, below: [ラベル $A$]),
  gnode((1, 0), $n_2$, below: [ラベル $B$]),
  gedge((0, 0), (1, 0), $e_1$),
)
#let exleft = $(x : A) redge(y) (z : B)$
#let exright = $(x : A)$
#let expattern = $[exleft] + exright$

// ---- links between slides ----

// a clickable, automatically numbered reference to a heading
#let sec-ref(target) = context {
  let heading = query(target).first()
  let number = numbering(heading.numbering, ..counter(std.heading).at(target))
  link(target, [#number #heading.body])
}

// a citation, numbered as in the paper; links to the list on the last slide
#let ref-no(n) = link(<sec-references>)[［#n］]

// a small pointer from an explanation to the slides it relies on
#let see(..targets) = align(right, text(0.7em, fill: luma(110))[
  $->$ #targets.pos().map(sec-ref).join([、])
])

// ---- slides copied from the notes ----

// the lines of the notes are long, so they are set a little smaller; the lines
// are further apart than usual to make room for the labels above arrows
#let copied(body) = {
  set text(0.85em)
  set par(leading: 0.85em, spacing: 1.1em)
  set list(spacing: 0.85em)
  set enum(spacing: 0.85em)
  set block(spacing: 1.1em)
  body
}

// the text of an example next to (a part of) its figure
#let beside(body, figure) = grid(
  columns: (1fr, auto),
  column-gutter: 1.2em,
  align: horizon,
  body, figure,
)
