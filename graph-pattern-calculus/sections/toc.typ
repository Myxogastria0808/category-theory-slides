#import "../../globals.typ": *

= 目次

// show table of contents
// cf. https://touying-typ.github.io/docs/tutorials/sections#table-of-contents
#text(0.62em)[
  #show outline.entry: set block(above: 0.48em, below: 0.48em)
  #show outline.entry.where(level: 2): set text(0.9em)
  // start these chapters in a new column, so that no chapter is split
  #show outline.entry.where(level: 1): it => {
    if it.element.at("label", default: none) in (<ch-patterns>, <ch-semantics>, <ch-essence>) {
      colbreak(weak: true)
    }
    it
  }
  #columns(2, outline(title: none, indent: 1em))
]
