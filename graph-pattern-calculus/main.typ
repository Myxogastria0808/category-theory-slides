#import "../globals.typ": *

#show: my-theme

// number the pages as a PDF viewer does, so that the page numbers in the table
// of contents can be used to jump around during the talk
#show: touying-set-config.with(config-common(reset-page-counter-to-slide-counter: false))

// match the darker body weight of the closest reference deck
#set text(weight: "regular")

#include "./sections/title.typ"

#include "./sections/toc.typ"

// notice: which parts are not fully understood
#include "./sections/section1.typ"

// goal, and how to read a formal system
#include "./sections/section2.typ"
#include "./sections/section3.typ"

// definitions: data model, pattern calculus, type system, semantics
#include "./sections/section4.typ"
#include "./sections/section5.typ"
#include "./sections/section6.typ"
#include "./sections/section7.typ"

// the essence and the properties built on those definitions
#include "./sections/section8.typ"
#include "./sections/section9.typ"

// open questions, outlook and summary
#include "./sections/section10.typ"
#include "./sections/section11.typ"

// references
#include "./sections/section12.typ"
