#import "../globals.typ": *

// the same list in both languages
// every work cited as [n] in the slides
#let entry(n, title, authors, venue, url) = (
  [\[#n\]],
  [
    *#title* \
    #text(0.7em)[
      #text(fill: luma(90), authors) \
      #venue. #link(url)
    ]
  ],
)
#let references = [#grid(
  columns: (auto, 1fr),
  column-gutter: 0.6em,
  row-gutter: 1.1em,
  align: top,
  ..entry(
    1,
    [GPC: A Pattern Calculus for Property Graphs],
    [
      Nadime~Francis, Amélie~Gheerbrant, Paolo~Guagliardo, Leonid~Libkin, Victor~Marsault,
      Wim~Martens, Filip~Murlak, Liat~Peterfreund, Alexandra~Rogova, Domagoj~Vrgoč
    ],
    [PODS 2023, pp. 241–250],
    "https://doi.org/10.1145/3584372.3588662",
  ),
  ..entry(
    2,
    [Graph Pattern Matching in GQL and SQL/PGQ],
    [Alin Deutsch et al.],
    [SIGMOD Conference 2022, pp. 2246–2258],
    "https://doi.org/10.1145/3514221.3526057",
  ),
) <sec-references>]
