#import "../../../globals.typ": *
#import "../../figures.typ": *
#import "../../words.typ": ja as w

= GPC の構造

== プロパティグラフは、ノードも辺もデータを持つ有向グラフである

#align(center, network(w, data: true))

#v(0.5em)

- この例の*ノード*は、三人のユーザーと、一つの会社である。
- *辺*は、ノードをつなぎ、向きを持つ。この例では、フォローと勤務先を表す。
- どちらも、*ラベル*を持てる。「ユーザー」のような目印で、キーはない。
- さらに、*データ*も持てる。「年齢 : 21」のように、キーと値の組で表す。

== グラフに質問する (グラフ問合せ)

#defbox[
  アリスから #var[フォロー] を 1 回以上たどって着く #var[ユーザー] のうち、\
  #var[会社] に勤めている人か、20 歳の人を探す。
]

#align(center, query-shape(w))

- このような質問を、*問合せ*と呼ぶ。問合せは、探したい*パターン*を表す。
- #var[ユーザー]、#var[フォロー]、#var[会社] は*変数*で、知りたいものを表す。

== 例えば、この二か所が当てはまる

#align(center, fits(w))

#v(0.4em)

- *ボブ*は、フォローを 1 回たどった先にいて、#w.employer に勤めている。
- *キャロル*は、2 回たどった先にいて、20 歳である。入れる会社は、ない。
- 当てはまる*すべての場所*が、解になる。そこで*変数に入るもの*も返す。

== 変数に型を割り当てる

#align(center, network(w))

#v(0.2em)

変数の*型*とは、その変数に入るものの*種類*である。例えば、以下の二つがある。

#modern-table(
  columns: (auto, auto, 1fr),
  align: (left, left, left),
  inset: (x: 0.9em, y: 0.45em),
  [型], [この型の変数に入るもの], [このグラフでは],
  type-name(Node), [ノード], [アリス、ボブ、キャロル、#w.employer],
  type-name(Edge), [辺], [F1、F2、F3、W1],
)

== 型が必要な理由 1: ノードと辺は、違うものである

ある問合せが、同じ変数 #var($x$) を、二か所で使ったとする。

#align(center, node-and-edge)

#modern-table(
  columns: (auto, auto, 1fr),
  align: (left, left, left),
  inset: (x: 0.9em, y: 0.5em),
  [#var($x$) を書いた場所], [そこから決まる型], [入るはずのもの],
  [ノード], type-name(Node), [アリスのような、ノード],
  [辺], type-name(Edge), [F1 のような、辺],
)

- 変数の名前だけでは、ノードか辺かを*区別できない*。*型*があれば、区別できる。
- ノードであり、*同時に*辺でもある変数はない。この問合せは、意味を成さない。

== 型が必要な理由 2: 単一の要素と、複数の要素は比較できない

#align(center, two-follows(w))

#v(-0.6em)

*#var[フォロー] の年が 2024* の解だけを残す、という条件を付けたとする。

#v(-0.5em)

#comparison(w)

#v(-0.5em)

- #var[フォロー] は*繰り返す*ので、辺が*複数*入ることがある。
- 複数あると、*比較対象がわからない*。
- そこで、#type-name(Edge) とは別の、*辺の集まり*を表す型 #type-name(Group(Edge)) を付ける。
- すると、このような条件付けは*できない*ことがわかる。

== この問合せの変数には、三種類の型が付く

一つの場合と複数の場合のほかに、*あるかどうかわからない*場合もある。\
そのような変数を、型 #type-name($sans("Maybe")$) で表現する。

#modern-table(
  columns: (auto, auto, 1fr, auto),
  align: (left + horizon, center + horizon, left + horizon, left + horizon),
  inset: (x: 0.7em, y: 0.7em),
  [変数], [], [入るもの], [型],
  var[ユーザー], ways.single, [ノード], type-name(Node),
  var[フォロー], ways.repeat, [*繰り返す*辺], type-name(Group(Edge)),
  var[会社], ways.maybe, [*あるかどうかわからない*ノード], type-name(Maybe(Node)),
)

- #type-name(Group(Edge)): *辺の集まり*。繰り返した回数だけ、辺が入る。
- #type-name(Maybe(Node)): 「または」の片側だけに書いたので、*なし*のこともある。

== 閉路があると、無限個の解ができてしまう

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.2em,
  align: horizon,
  [
    #round-trip(w)

    アリスとボブは、\
    *互いにフォロー*している。
  ],
  modern-table(
    columns: (1fr, auto),
    align: (left, left),
    inset: (x: 0.7em, y: 0.5em),
    [何周したか], [#var[フォロー] に入るもの],
    [0 周], items(green, [F1]),
    [1 周], items(green, [F1], [F3], [F1]),
    [2 周], items(green, [F1], [F3], [F1], [F3], [F1]),
    [終わりなく続く], […],
  ),
)

#v(0.5em)

- *繰り返す*ので、アリスとボブの間を、何周でも回れる。
- 回った回数が違えば、*別の解*になる。だから、解が*無限個*できてしまう。

== 対処: 問合せに、制限子を付ける

#defbox[
  問合せには必ず、経路を限る*制限子*を付ける。\
  この例では、「*同じ辺を二度通らない*」という制限子 *trail* を使う。
]

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.2em,
  align: horizon,
  round-trip(w),
  modern-table(
    columns: (1fr, auto),
    align: (left, center),
    inset: (x: 0.7em, y: 0.5em),
    [アリスからボブへの経路], [trail],
    [F1], good[残す],
    [F1, F3, F1], bad[捨てる],
    [F1, F3, F1, F3, F1], bad[捨てる],
    [… (終わりなく続く)], bad[捨てる],
  ),
)

#v(0.3em)

回り続ける経路は捨てられ、この例の解は、初めに見た*二つだけ*になる。

== 論文の制限子: trail、simple、shortest

#align(center, round-trip(w))

#v(-0.6em)

#modern-table(
  columns: (auto, 1fr, auto),
  align: left + horizon,
  inset: (x: 0.7em, y: 0.42em),
  [制限子], [残す経路], [この例では],
  [*trail*], [同じ*辺*を二度通らない], [F1, F3, F1 を捨てる (F1 が二度)],
  [*simple*], [同じ*ノード*を二度通らない], [F1, F3 も捨てる (アリスが二度)],
  [*shortest*], [始点と終点が同じ中で、*最も短い*], [ボブへの経路は、F1 だけ残す],
)

- *shortest* は、*simple* や *trail* と組み合わせてもよい。

== 再掲: グラフの中で、二か所が当てはまる

#align(center, fits(w))

#v(0.8em)

ここまでの説明を踏まえて、この解を整理すると、次のように表現できる。

== 解を、一枚の図で見る

#pillars(w.vars, (
  types-layer(w, [変数 → 型]),
  answer-1(w),
  answer-2(w),
), plate: 53pt, gap: 10pt)

#v(-0.3em)

柱を*縦*に見ると、一つの変数。#h(1em) 下の層を*横*に見ると、一つの解と、その経路。\
一番上の層は*型*で、*問合せの式だけ*で決まる。\
下の層は*変数に入るもの*で、*グラフと照らし合わせて*決まる。
