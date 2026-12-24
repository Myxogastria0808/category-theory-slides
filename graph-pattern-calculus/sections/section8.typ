#import "../../globals.typ": *
#import "../notation.typ": *

#let why-types = read("../assets/GPC_essence_3_why_types.png", encoding: none)
#let meaning = read("../assets/GPC_essence_1_meaning.png", encoding: none)
#let composition = read("../assets/GPC_essence_2_composition.png", encoding: none)

= GPC の本質 <ch-essence>

== 一言でいうと <sec-one-line>

#defbox[
  #set text(1.15em)
  #set par(leading: 0.9em)
  *正規表現による経路の指定*と*変数束縛*を、\
  *型*によって矛盾なく両立させ、\
  パターンの意味を*「経路と割当ての組の集合」*として定めた計算
]

#v(0.5em)

論文の内容をもとにした、個人の整理である。

== 発想: グラフパターンとは

グラフパターンは、次の二つを組み合わせたものである。

#label-row(
  (
    [1. 正規表現で、形を指定する],
    [
      連接・和・反復を使う。\
      RPQ から続く考え方である。
    ],
  ),
  (
    [2. 変数で、場所を取り出す],
    [
      $(x : A) redge(y) (z : B)$ なら、\
      $x, y, z$ で取り出せる。
    ],
  ),
)

#v(0.8em)

ノードと辺が交互に並ぶのは、パターンの性質ではない。\
*探される側*の経路 (データモデル) の性質である。

#see(<sec-path>)

== RPQ との違い

#modern-table(
  columns: (auto, 1fr, 1.2fr),
  align: (left, left, left),
  [], [RPQ (正規経路問合せ)], [GPC],
  [指定するもの], [辺ラベルの並び \ (正規表現)], [経路の形 (正規表現) と、\ プロパティの条件],
  [返すもの], [経路の*端点の組* $(u, v)$], [*経路と割当ての組* $(p, mu)$],
  [経路や途中の値], [返さない], [返す],
)

#v(0.5em)

- RPQ が答えるのは、どことどこが*つながっているか*である
- GPC は、*どうつながり、どこに何があるか*まで答える

== 三つの要素

#label-row(
  gutter: 0.8em,
  (
    [① 正規表現],
    [
      連接・和・反復で、\
      *経路の形*を指定する
    ],
  ),
  (
    [② 変数束縛と型],
    [
      変数の*束縛先の種類*を、\
      型で管理する
    ],
  ),
  (
    [③ 制限子],
    [
      閉路があっても、\
      解を*有限個*にする
    ],
  ),
)

#v(0.8em)

GPC らしさが最もよく出るのは、*② 変数束縛と型*である。

#see(<ch-data-model>, <ch-patterns>, <ch-types>, <ch-semantics>)

== ② 型は、束縛先の種類を表す

#modern-table(
  columns: (auto, 1fr, auto),
  align: (left, left, left),
  [変数の位置], [束縛されるもの], [型],
  [普通の位置], [一つのノード、または一つの辺], [$Node$, $Edge$],
  [和の片側だけ], [*束縛されない*ことがある], [$Maybe(tau)$],
  [反復の中], [各回の束縛を並べた*リスト*], [$Group(tau)$],
)

#v(0.5em)

- 正規表現の*どこに変数を書いたか*で、束縛先の種類が変わる
- プロパティの値 (整数や文字列など) の型ではない

#see(<sec-types>, <sec-rule-repeat>, <sec-rule-union>)

== ② 型がないと、何が困るのか

*例 1*: 反復の中の変数を、一つの値のように使ってしまう

#align(center, stack(
  spacing: 0.8em,
  crop(why-types, x: (0.0165, 0.3860), y: (0.0955, 0.2620), width: 440pt),
  crop(why-types, x: (0.3945, 0.9835), y: (0.0955, 0.2620), width: 690pt),
))

#slide[
  #align(center, crop(why-types, x: (0.0165, 0.4955), y: (0.2735, 0.6590), height: 340pt))
]

#slide[
  #align(center, crop(why-types, x: (0.5045, 0.9835), y: (0.2735, 0.6590), height: 340pt))
]

#slide[
  *例 2*: 同じ変数を、ノードと辺の両方に使ってしまう #h(1em) $(x) redge(x) (med)$

  #align(center, crop(why-types, x: (0.0165, 0.4955), y: (0.7165, 0.9805), height: 270pt))
]

#slide[
  *例 2*: 同じ変数を、ノードと辺の両方に使ってしまう #h(1em) $(x) redge(x) (med)$

  #align(center, crop(why-types, x: (0.5045, 0.9835), y: (0.7165, 0.9805), height: 270pt))
]

== ③ 制限子がないと、何が困るのか

経路そのものを返すので、グラフに閉路があると、解が*無限個*になりうる。

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.5em,
  align: (center + horizon, left + horizon),
  [
    #graph-fig(
      gnode((0, 0), $n_1$, below: $A$),
      gnode((1, 0), $n_2$, below: $B$),
      gedge((0, 0), (1, 0), $e_1$, bend: 30deg),
      gedge((1, 0), (0, 0), $e_2$, bend: 30deg),
    )

    $(x : A) scripts(arrow.r)^(1..infinity) (z : B)$
  ],
  modern-table(
    columns: (1fr, auto, auto),
    align: (left, center, center),
    inset: (x: 0.8em, y: 0.5em),
    [マッチする経路], [長さ], [$trail$],
    [$pathf(n_1, e_1, n_2)$], [1], [○],
    [$pathf(n_1, e_1, n_2, e_2, n_1, e_1, n_2)$], [3], [×],
    [$pathf(n_1, e_1, n_2, e_2, n_1, e_1, n_2, e_2, n_1, dots)$], [5], [×],
    [$dots.v$], [$dots.v$], [$dots.v$],
  ),
)

#v(0.5em)

#defbox[
  だから、問合せでは*制限子を必須*にして、解を必ず有限個にする (定理 10)。
]

#see(<sec-restrictor>, <sec-prop-finite>)

== 型システムと意味論の役割

#label-row(
  (
    [型システム: 式だけで決まる],
    [
      スキーマ $sch(xi)$ : 変数 $->$ 型

      束縛先の種類を、*先に約束する*。
    ],
  ),
  (
    [意味論: グラフとのマッチで決まる],
    [
      割当て $mu$ : 変数 $->$ 値

      約束どおりの束縛先を、*見つける*。
    ],
  ),
)

#v(0.8em)

#let cell(pos, title, example) = fletcher.node(pos, align(center)[*#title* \ #example], inset: 0.5em)
#align(center, fletcher.diagram(
  spacing: (6em, 0em),
  cell((0, 0), [型], $Maybe(Edge)$),
  cell((1, 0), [変数], $y$),
  cell((2, 0), [値], $e_1$),
  fletcher.edge((1, 0), (0, 0), $sch(xi)$, "-|>", stroke: 1.3pt + ink, label-side: right),
  fletcher.edge((1, 0), (2, 0), $mu$, "-|>", stroke: 1.3pt + ink, label-side: left),
))

#v(0.5em)

二つを合わせた $(sch(xi), sem(xi))$ が、式の意味である。

#see(<sec-schema>, <sec-answer>)

== パターンの意味の全体像

#align(center, crop(meaning, x: (0.018, 0.984), y: (0.280, 0.952), height: 340pt))

#slide[
  同じことを、表で書くと次のようになる。

  #modern-table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: (left, center, center, center),
    [], [$x$], [$y$], [$z$],
    [スキーマ $sigma$], [$Node$], [$Maybe(Edge)$], [$Maybe(Node)$],
    [解 1 の割当て $mu_1$], [$n_1$], [$e_1$], [$n_2$],
    [解 2 の割当て $mu_2$], [$n_1$], [$Nothing$], [$Nothing$],
  )

  #v(0.5em)

  - *縦* (同じ変数) に見る $dots.c$ 値が型に収まっている (*適合*)
  - *横* (同じ行) に見る $dots.c$ 一つの解の割当て

  #v(0.5em)

  グラフを変えると、解は増えたり減ったりする。しかし、*スキーマは変わらない*。
]

== 適合と単一化

割当て $mu$ に関する二つの関係は、役割が異なる。

#modern-table(
  columns: (auto, 1fr, 1fr),
  align: (left, left, left),
  [], [適合], [単一化],
  [何と何の関係か], [スキーマ $sigma$ と割当て $mu$], [割当て $mu$ と割当て $mu'$],
  [求めること], [変数に過不足がなく、\ 値が*型に合う*], [共通する変数の\ *値が一致*する],
  [保証すること], [解が、型の約束を守る], [連接や結合で、同じ変数が\ 同じ要素を指す],
)

#v(0.5em)

型が同じでも、値が違えば単一化できない (例: ${z |-> n_2}$ と ${z |-> n_5}$)。

#see(<sec-conform>, <sec-unify>)

== 型システムは、意味論のための準備である

GPC が最終的に決めたいのは、次の問いの答えである。

#defbox[
  パターンをグラフで実行すると、*何が得られるか*？
]

答えは、経路と割当ての組の集合 $sem(pi)$ である (*意味論*)。\
型システムは、そのための*準備*である。

#v(0.8em)

例: 和では、足りない変数に $Nothing$ を補う。\
何が足りないかは、全体の変数を*スキーマで先に*求めておかないと、わからない。

#see(<sec-union>)

== 合成性: 部品の結果から組み立てる <sec-compositional>

#defbox[
  大きな式の結果は、*部品の結果とスキーマだけ*から計算できる。
]

#v(0.3em)

#label-row(
  (
    [数式],
    [
      $ (1 + 2) times 3 $
      + $1 + 2 = 3$ を計算する
      + 結果の $3$ に、$3$ を掛けて $9$
    ],
  ),
  (
    [パターン],
    [
      $ expattern $
      + 左側の連接の解を求める
      + 求めた解に、右側の解を合わせる
    ],
  ),
)

#v(0.5em)

どちらも、一度求めた部品の*結果だけ*を使い、部品の中身には戻らない。

#slide[
  #align(center, crop(composition, x: (0.0170, 0.4955), y: (0.1090, 0.7285), height: 340pt))
]

#slide[
  #align(center, crop(composition, x: (0.5045, 0.9835), y: (0.1090, 0.7285), height: 340pt))
]

#slide[
  #defbox[
    連接・和・反復などの*組み立て方を一つずつ定義するだけ*で、\
    どんなに複雑なパターンの意味も決まる。
  ]

  #v(0.8em)

  つまり、*有限個の概念と規則*だけで、無限に多くのパターンすべての意味が決まる。

  #see(<sec-concat>, <sec-union>, <sec-repeat>)
]
