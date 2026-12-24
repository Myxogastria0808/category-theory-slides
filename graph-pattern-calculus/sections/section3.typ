#import "../../globals.typ": *
#import "../notation.typ": *

= 数理モデルの読み方

== 二つの軸

論文に入る前に、一般に数理モデルをどう読むかについて、*個人の解釈*を述べる。

#defbox[
  形式体系 (数理モデル) は、*有限の概念*と*有限の推論規則*の二つの軸からなる。
]

#let card(pos, title, body, fill) = fletcher.node(
  pos,
  align(center)[*#title* \ #text(0.85em, body)],
  shape: fletcher.shapes.rect,
  fill: fill,
  inset: 0.7em,
  corner-radius: 4pt,
  width: 13em,
)
#align(center, fletcher.diagram(
  spacing: (5em, 0.8em),
  card((0, 0), [有限の概念], [何があるか], box-fill-gray),
  card((0, 1), [有限の推論規則], [何を導けるか], box-fill-gray),
  card((1, 0.5), [性質・定理], [その上で、何が成り立つか], box-fill-blue),
  fletcher.edge((0, 0), (1, 0.5), "-|>", stroke: 1.3pt + ink),
  fletcher.edge((0, 1), (1, 0.5), "-|>", stroke: 1.3pt + ink),
))

まず*定義を正しく理解*し、その上に成り立つ*性質や定理*を眺めることになる。

== この発表で見るもの

形式体系で最も重要なのは、次の三つだと考えている。

#modern-table(
  columns: (auto, 1fr, auto),
  align: (left, left, left),
  [見るもの], [問い], [章],
  [*目的*], [何のための体系か], [#sec-ref(<ch-goal>) (説明済み)],
  [*構造*], [何を、どう組み立てているか], sec-ref(<ch-essence>),
  [*良い性質*], [その上で、何が成り立つか], sec-ref(<ch-properties>),
)

#v(0.5em)

ただし、構造を語るには、概念の理解と、推論規則への若干の慣れが必要である。\
そこで、*先に定義を順に見る*。

#slide[
  #modern-table(
    columns: (auto, auto, 1fr),
    align: (left, left, left),
    [章], [軸], [定めるもの],
    sec-ref(<ch-data-model>), [概念], [グラフと経路 (*探される側*)],
    sec-ref(<ch-patterns>), [概念], [パターンと問合せ (*探し方*)],
    sec-ref(<ch-types>), [推論規則], [変数が、*どんな種類のもの*に束縛されるか],
    sec-ref(<ch-semantics>), [概念], [パターンを実行すると、*何が得られるか*],
  )
]

== 通しの例 <sec-example>

定義を見ていく間、次の例を使う。

#v(0.5em)

#grid(
  columns: (1fr, 1.35fr),
  gutter: 1em,
  align: center + top,
  [
    *グラフ $G$*
    #v(0.1em)
    #example-graph
  ],
  [
    *パターン $pi$*
    #v(0.3em)
    #text(1.2em, $expattern$)
    #v(0.5em)
    #text(0.85em)[
      $A$ のノードから、辺をたどって $B$ のノードへ \
      または、$A$ のノードだけ
    ]
  ],
)

#v(1em)

#defbox[
  パターン $pi$ は、グラフ $G$ の*どこにマッチし*、そのとき変数 $x, y, z$ は*何になる*か？
]

#slide[
  答えは、次の二つである。

  #modern-table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (left, left, center, center, center),
    [], [マッチした経路], [$x$], [$y$], [$z$],
    [*解 1* ($+$ の左側)], [$pathf(n_1, e_1, n_2)$], [$n_1$], [$e_1$], [$n_2$],
    [*解 2* ($+$ の右側)], [$pathf(n_1)$], [$n_1$], [$Nothing$], [$Nothing$],
  )

  #v(0.5em)

  - *解*は、マッチした経路と、変数の束縛先の組である
  - 右側の $(x : A)$ には $y$ と $z$ が現れないので、$Nothing$ が入る

  #v(0.5em)

  この答えが*どのように決まるのか*を、これから順に定義していく。

  #see(<sec-one-line>)
]
