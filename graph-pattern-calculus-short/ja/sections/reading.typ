#import "../../../globals.typ": *
#import "../../figures.typ": ink

// from the longer deck on the same paper, `graph-pattern-calculus/`

= 数理モデルの読み方

== 二つの軸

論文紹介に入る前に、\
一般に数理モデルをどう読むかについて、*個人の解釈*を述べる。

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

== この論文紹介で見るもの

形式体系で最も重要なのは、次の三つだと考えている。

#modern-table(
  columns: (auto, 1fr, auto),
  align: (left, left, left),
  [見るもの], [問い], [この論文紹介の区分],
  [*目的*], [何のための体系か], [目的 (説明済み)],
  [*構造*], [何を、どう組み立てているか], [GPC の構造],
  [*良い性質*], [その上で、何が成り立つか], [GPC の持つ良い性質],
)

#v(0.5em)

目的は説明したので、ここからは、*構造、良い性質*の順に見る。
