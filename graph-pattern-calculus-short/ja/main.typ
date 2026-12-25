#import "../../globals.typ": *

#show: my-theme

// The Japanese translation of `../main.typ`. The figures, their words and the
// list of references are shared, the text is written here.
// To compile it: ./comp.sh graph-pattern-calculus-short/ja

// no heading numbers
#set heading(numbering: none)

// Noto Sans CJK JP lacks some Latin diacritics (e.g. the č in Vrgoč)
#set text(font: ("Noto Sans", "Noto Sans CJK JP"), weight: "regular", lang: "ja")

#include "./sections/title.typ"

// purpose: background and goal
#include "./sections/section1.typ"

// how to read a mathematical model: what is left to look at
#include "./sections/reading.typ"

// structure: from a question to the picture of its answers
#include "./sections/section2.typ"

// what always holds
#include "./sections/section3.typ"

// summary
#include "./sections/section4.typ"

#include "./sections/section5.typ"
