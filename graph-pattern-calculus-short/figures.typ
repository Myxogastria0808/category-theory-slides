// The figures of this deck and of its translation in `ja/`. The words in them are
// not written here: a figure takes them as a dictionary `w`, such as `en` or `ja`
// in `words.typ`.
//
// A color means the same thing on every slide:
//   dark capsule          = a variable of the query
//   blue                  = a type, decided by the query alone
//   green, orange         = the first and the second answer
//   teal                  = GPC itself
//   red                   = something that goes wrong
#import "../globals.typ": fletcher

#let ink = luma(50)

// (color of lines and text, color of the background)
#let blue = (rgb("#3B4FB0"), rgb("#E8EBFA"))
#let green = (rgb("#0F7B5F"), rgb("#D8F1E6"))
#let orange = (rgb("#B9560F"), rgb("#FDE9DA"))
#let teal = (aqua.darken(50%), rgb("#DDEBF0"))
#let red = (rgb("#B3261E"), rgb("#FDECEA"))
#let gray = (luma(110), luma(245))

// ---- small parts ----

// the verdict in a table
#let good(body) = text(fill: green.at(0), weight: "bold", body)
#let bad(body) = text(fill: red.at(0), weight: "bold", body)

// a work in the list of references
#let ref-no(n) = link(<sec-references>)[\[#n\]]

// a variable of the query
#let var(body) = box(
  fill: ink,
  radius: 1em,
  inset: (x: 0.6em),
  outset: (y: 0.3em),
  text(fill: white, weight: "bold", body),
)

// one thing found in the graph; an open one has a dashed border
#let item(body, color: gray, open: false) = box(
  fill: if open { white } else { color.at(1) },
  stroke: (paint: color.at(0), thickness: 1pt, dash: if open { "dashed" }),
  radius: 3pt,
  inset: (x: 0.4em),
  outset: (y: 0.22em),
  text(fill: color.at(0), weight: "bold", body),
)

// what a variable holds, or can hold; an open card has a dashed border
#let card(body, color: gray, open: false, width: auto, height: 2em) = box(
  width: width,
  height: height,
  fill: white,
  radius: 5pt,
  inset: (x: 0.25em),
  stroke: (paint: color.at(0), thickness: 1.2pt, dash: if open { "dashed" }),
  align(center + horizon, text(fill: color.at(0), weight: "bold", body)),
)

// a short piece of a pillar
#let rod(length) = rect(width: 6pt, height: length, fill: luma(85))

// ---- the types, with their names in the paper ----

#let Node = $sans("Node")$
#let Edge = $sans("Edge")$
#let Group(t) = $sans("Group")(#t)$
#let Maybe(t) = $sans("Maybe")(#t)$

// a type in the running text or in a table
#let type-name(t) = text(fill: blue.at(0), t)
// a type, and below it what it means in the example
#let named-type(t, words) = {
  set par(leading: 0.32em)
  [#t \ #text(0.74em, weight: "regular", words)]
}

// ---- the central picture: the variables run down through all layers ----

// A layer is `(color, label, cards, open)`: one card per variable, where `open`
// lists the indices of the cards that hold nothing (or nothing yet)
#let layer(color, label, ..cards, open: ()) = (color: color, label: label, cards: cards.pos(), open: open)

#let pillars(
  vars,
  layers,
  width: 760pt,
  label-width: 205pt,
  plate: 54pt,
  gap: 20pt,
  skew: 38pt,
  card-gap: 12pt,
  size: 17pt,
) = {
  let thick = 5pt
  let cap = size * 1.6
  let layer-y(k) = cap + 14pt + k * (plate + thick + gap)
  let n = vars.len()
  let card-w = (width - label-width - 2 * skew - (n - 1) * card-gap) / n
  let card-x(i) = label-width + skew + i * (card-w + card-gap)
  let put(x, y, body) = place(top + left, dx: x, dy: y, body)

  block(width: width, height: layer-y(layers.len() - 1) + plate + thick, {
    set text(size)
    set par(leading: 0.5em)
    for (k, it) in layers.enumerate() {
      let y = layer-y(k)
      let (line, fill) = it.color
      // the plate, seen from the front left
      put(0pt, y, polygon(
        fill: fill,
        stroke: 1.2pt + line,
        (label-width + skew, 0pt),
        (width, 0pt),
        (width - skew, plate),
        (label-width, plate),
      ))
      put(label-width, y + plate, rect(width: width - skew - label-width, height: thick, fill: line))
      put(0pt, y, polygon(
        fill: line.lighten(30%),
        (width, 0pt),
        (width, thick),
        (width - skew, plate + thick),
        (width - skew, plate),
      ))
      put(0pt, y, box(width: label-width, height: plate, align(left + horizon, text(fill: line, it.label))))
      for i in range(n) {
        // the pillar comes out of the variable, or from under the plate above
        let from = if k == 0 { cap - 2pt } else { layer-y(k - 1) + plate + thick }
        put(card-x(i) + card-w / 2 - 3pt, from, rod(y + 8pt - from))
        put(card-x(i), y + 8pt, card(
          it.cards.at(i),
          color: it.color,
          open: i in it.open,
          width: card-w,
          height: plate - 16pt,
        ))
      }
    }
    for (i, it) in vars.enumerate() {
      put(card-x(i), 0pt, box(width: card-w, height: cap, align(center + horizon, var(it))))
    }
  })
}

// ---- the example of the whole deck: who follows whom ----
//
//   Alice --F1--> Bob --F2--> Carol, aged 20
//                  \--works at--> a company

// several things found in the graph, one after the other
#let items(color, ..names) = box(names.pos().map(it => item(color: color, it)).join(h(0.25em)))

// the name of a layer, with a remark in smaller print
#let layer-label(title, remark) = [*#title* \ #text(0.84em, remark)]

#let types-layer(w, remark) = layer(
  blue,
  layer-label(w.types, remark),
  named-type(Node, w.one-user),
  named-type(Group(Edge), w.follow-list),
  named-type(Maybe(Node), w.company-or-none),
)
#let answer-1(w) = layer(
  green,
  layer-label([#w.answer 1], [#w.alice → #w.bob → #w.employer]),
  w.bob,
  items(green, [F1]),
  w.employer,
)
#let answer-2(w) = layer(
  orange,
  layer-label([#w.answer 2], [#w.alice → #w.bob → #w.carol]),
  w.carol,
  items(orange, [F1], [F2]),
  w.nothing,
  open: (2,),
)

// ---- graphs ----

// the coordinates of these figures are lengths, with the y axis pointing up

#let place-node(pos, body, color: (ink, white), ..args) = fletcher.node(
  pos,
  text(fill: color.at(0), body),
  shape: fletcher.shapes.pill,
  fill: color.at(1),
  stroke: 1.4pt + color.at(0),
  inset: 0.55em,
  ..args,
)
#let arrow(from, to, ..args, color: ink) = fletcher.edge(from, to, "-|>", stroke: 1.5pt + color, ..args)
#let words-at(pos, body) = fletcher.node(pos, body, inset: 0pt)

// a node or an edge of a property graph as a rounded box: `: label`, and below a
// line its data as `key : value`. The box of an edge is dashed
#let element(label, fill: white, dash: none, ..pairs) = {
  let line = (paint: ink, thickness: 1.1pt, dash: dash)
  set text(14pt, fill: ink)
  box(stroke: line, radius: 7pt, clip: true, fill: white, table(
    align: left + horizon,
    inset: (x: 0.7em, y: 0.32em),
    stroke: (x, y) => if y == 1 { (top: line) },
    fill: (x, y) => if y == 0 { fill },
    [*: #label*],
    ..pairs.pos().map(((key, value)) => [#key : #value]),
  ))
}

// the social network that the query searches. Without `data`, the boxes only
// tell which node or edge they are. Alice and Bob follow each other, so that there
// is a cycle
#let network(w, data: false) = {
  let user-fill = rgb("#FFF0C2")
  let company-fill = rgb("#F9DDE6")
  let (second, third) = (280pt, 570pt) // where the nodes stand
  let (top, bottom) = if data { (70pt, -70pt) } else { (52pt, -52pt) }
  let more(pair) = if data { (pair,) } else { () }
  let node(x, y, label, name, ..pairs, fill: user-fill) = fletcher.node(
    (x, y),
    element(label, fill: fill, (w.name, name), ..pairs),
    shape: fletcher.shapes.rect,
    inset: 0pt,
  )
  let step(from, to, label, id, ..pairs, bend: 0deg) = arrow(
    from,
    to,
    bend: bend,
    element(label, dash: "dashed", ([id], id), ..pairs),
    label-side: center,
    label-sep: 0pt,
    label-fill: white,
  )
  fletcher.diagram(
    node(0pt, 0pt, w.user-label, w.alice, ..more(w.age-alice)),
    node(second, 0pt, w.user-label, w.bob, ..more(w.age-bob)),
    node(third, top, w.company-label, w.employer, ..more(w.city-employer), fill: company-fill),
    node(third, bottom, w.user-label, w.carol, ..more(w.age-carol)),
    step((0pt, 0pt), (second, 0pt), w.follow, [F1], ..more(w.year-1), bend: 30deg),
    step((second, 0pt), (0pt, 0pt), w.follow, [F3], ..more(w.year-3), bend: 30deg),
    step((second, 0pt), (third, bottom), w.follow, [F2], ..more(w.year-2)),
    step((second, 0pt), (third, top), w.works-at, [W1]),
  )
}

// only the two follows of the network in a row, with their years
#let two-follows(w) = {
  let user(x, name) = fletcher.node(
    (x, 0pt),
    element(w.user-label, fill: rgb("#FFF0C2"), (w.name, name)),
    shape: fletcher.shapes.rect,
    inset: 0pt,
  )
  let follow(from, to, id, year) = arrow(
    (from, 0pt),
    (to, 0pt),
    element(w.follow, dash: "dashed", ([id], id), year),
    label-side: center,
    label-sep: 0pt,
    label-fill: white,
  )
  fletcher.diagram(
    user(0pt, w.alice),
    user(270pt, w.bob),
    user(540pt, w.carol),
    follow(0pt, 270pt, [F1], w.year-1),
    follow(270pt, 540pt, [F2], w.year-2),
  )
}

// a condition compares one year with what `follows` holds: this works for a
// single edge, but with several edges it is open which one is meant
#let comparison(w) = {
  let wanted = fletcher.node(
    (0pt, 0pt),
    element(w.follow, w.year-1),
    shape: fletcher.shapes.rect,
    inset: 0pt,
  )
  let edge-year(y, color, id, (key, year)) = fletcher.node(
    (225pt, y),
    [#item(color: color, id) #h(0.2em) #text(0.85em)[#key : #year]],
    inset: 0.3em,
  )
  let compare(y, color, ..args) = fletcher.edge(
    (0pt, 0pt),
    (225pt, y),
    "-|>",
    stroke: (paint: color, thickness: 1.5pt, ..args.named()),
  )
  let note(pos, color, body) = words-at(pos, text(0.7em, fill: color, weight: "bold", body))
  let half(color, title, diagram) = block(
    width: 100%,
    height: 108pt,
    fill: color.at(1),
    radius: 5pt,
    inset: 0.6em,
    {
      text(0.85em, fill: color.at(0), weight: "bold", title)
      v(1fr)
      align(center, diagram)
      v(1fr)
    },
  )
  grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    half(green, [#w.answer 1: #w.single], fletcher.diagram(
      wanted,
      edge-year(0pt, green, [F1], w.year-1),
      compare(0pt, green.at(0)),
      note((100pt, 14pt), green.at(0), w.compare),
    )),
    half(orange, [#w.answer 2: #w.several], fletcher.diagram(
      wanted,
      edge-year(17pt, orange, [F1], w.year-1),
      edge-year(-17pt, orange, [F2], w.year-2),
      compare(17pt, red.at(0), dash: "dashed"),
      compare(-17pt, red.at(0), dash: "dashed"),
    )),
  )
}

// where the query fits: one route per answer, and above it the variables
#let fits(w) = {
  let (user, follows, company) = w.vars
  let name(y, color, body) = words-at((-98pt, y), text(fill: color.at(0), weight: "bold", body))
  let stop(x, y, color, body) = place-node((x, y), body, color: color)
  let step(from, to, y, color, name) = arrow(
    (from, y),
    (to, y),
    item(color: color, name),
    label-side: center,
    color: color.at(0),
  )
  let above(x, y, variable) = words-at((x, y + 48pt), var(variable))
  let span(from, to, y) = fletcher.edge((from, y + 28pt), (to, y + 28pt), "|-|", stroke: 1.2pt + ink)
  let (top, bottom) = (0pt, -118pt)
  let (first, second, third) = (0pt, 220pt, 430pt) // where the nodes stand
  fletcher.diagram(
    name(top, green, [#w.answer 1]),
    stop(first, top, green, w.alice),
    stop(second, top, green, w.bob),
    stop(third, top, green, w.employer),
    step(first, second, top, green, [F1]),
    arrow((second, top), (third, top), text(0.85em, fill: green.at(0), w.works-at), color: green.at(0)),
    span(44pt, 160pt, top),
    above(102pt, top, follows),
    above(second, top, user),
    above(third, top, company),
    name(bottom, orange, [#w.answer 2]),
    stop(first, bottom, orange, w.alice),
    stop(second, bottom, orange, w.bob),
    stop(third, bottom, orange, w.carol),
    step(first, second, bottom, orange, [F1]),
    step(second, third, bottom, orange, [F2]),
    span(44pt, 370pt, bottom),
    above(207pt, bottom, follows),
    above(third, bottom, user),
    above(555pt, bottom, company),
    words-at((555pt, bottom), item(color: orange, open: true, w.nothing)),
  )
}

// the query, drawn as the pattern it looks for
#let query-shape(w) = {
  let (user, follows, company) = w.vars
  let way(body) = text(0.85em, fill: teal.at(0), weight: "bold", body)
  let hole(pos, body) = fletcher.node(pos, var(body), inset: 0.5em)
  let dots(x) = words-at((x, 0pt), text(weight: "bold", sym.dots.c))
  // the outset keeps the arrows away from the dots
  let dot(x) = fletcher.node(
    (x, 0pt),
    [],
    shape: fletcher.shapes.circle,
    radius: 4pt,
    outset: 3pt,
    fill: ink,
    stroke: none,
  )
  let follow(from, to) = arrow((from, 0pt), (to, 0pt), mark-scale: 70%)
  fletcher.diagram(
    place-node((0pt, 0pt), w.alice),
    // follow after follow, for any number of times
    dots(66pt),
    follow(80pt, 122pt),
    dot(122pt),
    follow(122pt, 178pt),
    dot(178pt),
    follow(178pt, 220pt),
    dots(234pt),
    fletcher.edge((56pt, 20pt), (244pt, 20pt), "|-|", stroke: 1.2pt + ink),
    words-at((150pt, 40pt), var(follows)),
    words-at((150pt, -24pt), way(w.repeat)),
    // the way splits: one arrow for each side of "or". They are not edges of
    // the graph, so they have the color of the words that explain the pattern
    arrow((250pt, 0pt), (410pt, 46pt), color: teal.at(0), snap-to: (none, auto)),
    arrow((250pt, 0pt), (410pt, -46pt), color: teal.at(0), snap-to: (none, auto)),
    words-at((330pt, 0pt), way(w.either)),
    hole((410pt, 46pt), user),
    hole((610pt, 46pt), company),
    arrow((410pt, 46pt), (610pt, 46pt), text(0.85em, w.works-at), label-side: left),
    hole((410pt, -46pt), user),
    fletcher.node((515pt, -46pt), w.age-carol.join([ : ]), inset: 0.5em),
  )
}

// a query that uses one variable for a node and for an edge
#let node-and-edge = fletcher.diagram(
  fletcher.node((0pt, 0pt), var($x$), inset: 0.5em),
  fletcher.node((220pt, 0pt), [], shape: fletcher.shapes.circle, radius: 13pt, stroke: 1.4pt + ink),
  arrow((0pt, 0pt), (220pt, 0pt), pad(bottom: 0.3em, var($x$)), label-side: left),
)

// the cycle of the network alone: two users who follow each other
#let round-trip(w) = {
  let user(x, name) = fletcher.node(
    (x, 0pt),
    element(w.user-label, fill: rgb("#FFF0C2"), (w.name, name)),
    shape: fletcher.shapes.rect,
    inset: 0pt,
  )
  let follow(from, to, id) = arrow(
    (from, 0pt),
    (to, 0pt),
    element(w.follow, dash: "dashed", ([id], id)),
    label-side: center,
    label-sep: 0pt,
    label-fill: white,
    bend: 44deg,
  )
  fletcher.diagram(
    user(0pt, w.alice),
    user(205pt, w.bob),
    follow(0pt, 205pt, [F1]),
    follow(205pt, 0pt, [F3]),
  )
}

// ---- the ways to build a pattern, as small pictures ----

#let ways = {
  // the outset keeps the arrows away from the dots
  let dot(x, y: 0pt) = fletcher.node(
    (x, y),
    [],
    shape: fletcher.shapes.circle,
    radius: 4pt,
    outset: 3pt,
    fill: ink,
    stroke: none,
  )
  let step(from, to, y: 0pt, ..args) = arrow((from, y), (to, y), mark-scale: 55%, ..args)
  let sign(x, body) = words-at((x, 0pt), text(fill: teal.at(0), weight: "bold", body))
  (
    single: fletcher.diagram(dot(0pt)),
    // a node that may be missing
    maybe: fletcher.diagram(
      dot(0pt),
      sign(22pt, [/]),
      fletcher.node(
        (44pt, 0pt),
        [],
        shape: fletcher.shapes.circle,
        radius: 5pt,
        stroke: (paint: ink, thickness: 1.2pt, dash: (2pt, 1.5pt)),
      ),
    ),
    // the dots on both sides: it goes on for any number of times
    repeat: fletcher.diagram(
      words-at((-43pt, 0pt), text(weight: "bold", sym.dots.c)),
      step(-31pt, 0pt),
      dot(0pt),
      step(0pt, 31pt),
      dot(31pt),
      step(31pt, 62pt),
      words-at((74pt, 0pt), text(weight: "bold", sym.dots.c)),
    ),
  )
}

// ---- the good properties, marked in the central picture ----

#let badge(n) = box(
  width: 22pt,
  height: 22pt,
  radius: 50%,
  fill: teal.at(0),
  align(center + horizon, text(15pt, fill: white, weight: "bold", n)),
)
// a left brace `{` that is as tall as `height`, with its tip in the middle
#let brace(height) = {
  let (tip, spine, end) = (0pt, 5.5pt, 11pt)
  let (mid, r) = (height / 2, 8pt)
  curve(
    stroke: (paint: teal.at(0), thickness: 1.8pt, cap: "round"),
    curve.move((end, 0pt)),
    curve.quad((spine, 0pt), (spine, r)),
    curve.line((spine, mid - r)),
    curve.quad((spine, mid), (tip, mid)),
    curve.quad((spine, mid), (spine, mid + r)),
    curve.line((spine, height - r)),
    curve.quad((spine, height), (end, height)),
  )
}
#let marked-pillars(w) = {
  let (plate, gap, size) = (49pt, 21pt, 14pt)
  let layer-y(k) = size * 1.6 + 14pt + k * (plate + 5pt + gap) // as in `pillars`
  let put(x, y, body) = place(top + left, dx: x, dy: y, body)
  box({
    pillars(
      w.vars,
      // the badges take the place of the labels
      (types-layer(w, none), answer-1(w), answer-2(w)).map(it => (..it, label: none)),
      width: 486pt,
      label-width: 42pt,
      plate: plate,
      gap: gap,
      skew: 26pt,
      card-gap: 8pt,
      size: size,
    )
    put(4pt, layer-y(0) + 16pt, badge[1])
    // on the middle pillar, between the types and the first answer
    put(253pt, layer-y(1) - 24pt, badge[2])
    let (from, to) = (layer-y(1) + 6pt, layer-y(2) + plate)
    put(28pt, from, brace(to - from))
    put(4pt, (from + to) / 2 - 11pt, badge[3])
  })
}
