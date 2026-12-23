#import "../../globals.typ": *
#import "../notation.typ": *

= まとめ

== 目的・構造・良い性質

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  inset: (x: 1.1em, y: 0.8em),
  [見るもの], [GPC では],
  [*目的*], [GQL のパターンマッチングの本質を捉え、*研究できる*計算にする],
  [*構造*],
  [
    正規表現による経路の指定と変数束縛を、*型*で両立させる \
    意味は*「経路と割当ての組の集合」*で、合成的に決まる
  ],
  [*良い性質*], [型は一意に決まり、解は必ずスキーマに適合し、*有限個*に収まる],
)

== 参考文献 <sec-references>

// every work cited as ［n］ in the slides, numbered as in the paper
#let entry(n, title, authors, venue, url) = (
  [［#n］],
  // Noto Sans CJK JP lacks some Latin diacritics (e.g. the č in Vrgoč)
  text(font: ("Noto Sans", "Noto Sans CJK JP"))[
    *#title* \
    #text(0.7em)[
      #text(fill: luma(90), authors) \
      #venue. #link(url)
    ]
  ],
)
#grid(
  columns: (auto, 1fr),
  column-gutter: 0.6em,
  row-gutter: 1.4em,
  align: top,
  ..entry(
    13,
    [Graph Pattern Matching in GQL and SQL/PGQ],
    [
      Alin Deutsch, Nadime Francis, Alastair Green, Keith Hare, Bei Li, Leonid Libkin, Tobias Lindaaker, Victor Marsault, Wim Martens, Jan Michels, Filip Murlak, Stefan Plantikow, Petra Selmer, Oskar van Rest, Hannes Voigt, Domagoj Vrgoč, Mingxi Wu, Fred Zemke
    ],
    [SIGMOD Conference 2022, pp. 2246–2258],
    "https://doi.org/10.1145/3514221.3526057",
  ),
  ..entry(
    15,
    [A Researcher’s Digest of GQL],
    [
      Nadime Francis, Amélie Gheerbrant, Paolo Guagliardo, Leonid Libkin, Victor Marsault, Wim Martens, Filip Murlak, Liat Peterfreund, Alexandra Rogova, Domagoj Vrgoč
    ],
    [ICDT 2023 (LIPIcs, Vol. 255), 1:1–1:22],
    "https://doi.org/10.4230/LIPIcs.ICDT.2023.1",
  ),
  ..entry(
    17,
    [Property graphs and paths in GQL: Mathematical definitions],
    [Alastair Green, Paolo Guagliardo, Leonid Libkin],
    [LDBC Technical Report TR-2021-01, 2021],
    "https://doi.org/10.54285/ldbc.TZJP7279",
  ),
)
