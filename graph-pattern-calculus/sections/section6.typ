#import "../../globals.typ": *
#import "../notation.typ": *

= 型システム <ch-types>

== なぜ型が必要か <sec-why-types>

文法だけでは*許容範囲が広すぎ*て、意味をなさない式も書けてしまう。

#label-row(
  (
    [ノードと辺の混同],
    [
      $ (x) redge(x) (med) $
      $x$ を、ノードにも辺にも使っている。
    ],
  ),
  (
    [単一の要素とリストの比較],
    [
      $ cond([(x : A) redge(y)^(1..infinity) (z : B)], x.a = y.a) $
      $x.a$ は一つの値だが、\
      反復の中の $y$ は辺の*リスト*なので、\
      $y.a$ は一つの値に決まらない。
    ],
  ),
)

#v(0.5em)

型システムは、このような*不整合を排除*する。

== 型 <sec-types>

#defbox[
  $ tau ::= Node | Edge | Path | Maybe(tau) | Group(tau) $
]

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  [型], [使われる変数],
  [$Node$, $Edge$, $Path$], [ノード、辺、経路を返す変数],
  [$Maybe(tau)$], [和の*片側だけ*に現れる変数],
  [$Group(tau)$], [*反復の中*に現れ、その束縛がひとまとめにされる変数],
)

- 変数はプロパティの値には束縛されないので、整数や文字列の型は必要ない
- 条件の型付けのためだけに、追加の型 $Bool$ を使う \
  (条件の中で、束縛されていない変数を参照することを防ぐ)

== 型付け判断

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  [記法], [意味],
  [$xi tack x : tau$], [式 $xi$ の中で、変数 $x$ が型 $tau$ を持つことを導出できる],
  [$xi tack theta : Bool$], [式 $xi$ の変数の型の下で、条件 $theta$ が正しく型付けされる],
  [$var(xi)$], [式 $xi$ で使用される変数の集合],
)

== 推論規則の読み方

#grid(
  columns: (1fr, 1.3fr),
  gutter: 1.5em,
  align: (center + horizon, left + horizon),
  text(1.15em, infer([結論], [前提 1], [前提 2], [$dots.c$])),
  defbox[
    線の*上* (前提) がすべて成り立つなら、\
    線の*下* (結論) が成り立つ。
  ],

  [
    #v(0.8em)
    #infer($pi^(n..m) tack z : Group(tau)$, $pi tack z : tau$)
  ],
  [
    #v(0.8em)
    $pi$ の中で $z$ が $tau$ 型なら、\
    $pi^(n..m)$ の中で $z$ は $Group(tau)$ 型である。
  ],

  [
    #v(0.8em)
    #infer($(x) tack x : Node$)
  ],
  [
    #v(0.8em)
    前提のない規則は、いつでも使える。\
    $(x)$ の中で $x$ は $Node$ 型である。
  ],
)

== 規則: ノード・辺・経路の名前

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 2em,
  column-gutter: 1em,
  align: top,
  named-rule([ノード (ラベルなし)], $(x) tack x : Node$),
  named-rule([辺 (ラベルなし)], $dedge(x) #h(0.4em) tack x : Edge$),
  named-rule([経路の名前], $x = rho pi tack x : Path$, $x in.not var(pi)$),

  named-rule([ノード (ラベルあり)], $(x : ell) tack x : Node$),
  named-rule([辺 (ラベルあり)], $dedge(x : ell) #h(0.4em) tack x : Edge$),
)

#v(1em)

経路の名前 $x$ は、パターン $pi$ の中で使われていてはならない。

== 規則: 反復 <sec-rule-repeat>

#named-rule([反復の中の変数], $pi^(n..m) tack z : Group(tau)$, $pi tack z : tau$)

#v(1em)

#defbox[
  反復の中に現れる変数は、$sans("Group")$ 型になる。
]

反復を入れ子にすると、$Group(Group(tau))$ のように $sans("Group")$ も入れ子になる。

== 規則: 和 (「または」のイメージ) <sec-rule-union>

$tau$ を「束縛されないかもしれない型」にする操作を、$tau^?$ と書く。

#defbox[
  $
    tau^? = cases(
      tau & quad tau "がすでに" Maybe(tau') "の形のとき",
      Maybe(tau) & quad "それ以外",
    )
  $
]

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  named-rule([左側だけに出現], $pi_1 + pi_2 tack z : tau^?$, $pi_1 tack z : tau$, $z in.not var(pi_2)$),
  named-rule([右側だけに出現], $pi_1 + pi_2 tack z : tau^?$, $pi_2 tack z : tau$, $z in.not var(pi_1)$),
)

#v(0.8em)

*片側だけ*に現れる変数は、$sans("Maybe")$ 型になる。

#slide[
  両側に現れる変数は、型が同じか、$sans("Maybe")$ の有無だけが違うときに認められる。

  #v(0.5em)

  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1.5em,
    column-gutter: 1em,
    named-rule([両側が同じ型], $pi_1 + pi_2 tack z : tau$, $pi_1 tack z : tau$, $pi_2 tack z : tau$),
    [],

    named-rule(
      [右側だけが $sans("Maybe")$],
      $pi_1 + pi_2 tack z : Maybe(tau)$,
      $pi_1 tack z : tau$,
      $pi_2 tack z : Maybe(tau)$,
    ),
    named-rule(
      [左側だけが $sans("Maybe")$],
      $pi_1 + pi_2 tack z : Maybe(tau)$,
      $pi_1 tack z : Maybe(tau)$,
      $pi_2 tack z : tau$,
    ),
  )
]

== 規則: 条件 <sec-rule-cond>

#grid(
  columns: (1fr, 1.3fr),
  row-gutter: 1.2em,
  column-gutter: 1em,
  named-rule([定数との比較], $pi tack x.a = c : Bool$, $pi tack x : tau$, $tau in {Node, Edge}$),
  named-rule(
    [プロパティ同士の比較],
    $pi tack x.a = y.b : Bool$,
    $pi tack x : tau$,
    $pi tack y : tau'$,
    $tau, tau' in {Node, Edge}$,
  ),
)

#v(0.8em)

#defbox[
  プロパティ値を比較できるのは、*単一のノードまたは辺*だけである。
]

#v(0.8em)

#grid(
  columns: (1fr, 1fr, 0.8fr),
  column-gutter: 0.8em,
  named-rule([論理積], $pi tack theta and theta' : Bool$, $pi tack theta : Bool$, $pi tack theta' : Bool$),
  named-rule([論理和], $pi tack theta or theta' : Bool$, $pi tack theta : Bool$, $pi tack theta' : Bool$),
  named-rule([否定], $pi tack not theta : Bool$, $pi tack theta : Bool$),
)

== 規則: 条件付け <sec-rule-conditioning>

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.5em,
  align: left + horizon,
  text(1.1em, infer($cond(pi, theta) tack z : tau$, $pi tack theta : Bool$, $pi tack z : tau$)),
  defbox[
    $pi$ の中で、条件 $theta$ が*正しく型付け*され、$z$ が $tau$ 型なら、\
    条件を付けたあとも、$z$ は *$tau$ 型のまま*である。
  ],
)

#v(0.5em)

条件は、解を*絞るだけ*なので、変数の型を変えない。

例: $pi = (x : A) redge(y)^(1..infinity) (z : B)$ に、条件を付ける。

#modern-table(
  columns: (auto, 1fr, 1fr),
  align: (left, left, left),
  [条件 $theta$], [$pi tack theta : Bool$], [条件を付けたあとの型],
  [$x.a = z.a$], [○ #h(0.3em) ($x$ も $z$ も $Node$ 型)], [どの変数も、そのまま],
  [$x.a = y.a$], [× #h(0.3em) ($y$ は $Group(Edge)$ 型)], [型付けできない],
)

== 規則: 連接 <sec-rule-concat>

連接 $pi_1 med pi_2$ の規則は、変数 $z$ が*どちらに書かれているか*で分かれる。

#text(0.93em, grid(
  columns: (auto, auto, auto),
  column-gutter: 1fr,
  align: top,
  named-rule(
    [$z$ が両側に出現],
    $pi_1 med pi_2 tack z : tau$,
    $pi_1 tack z : tau$,
    $pi_2 tack z : tau$,
    $tau in {Node, Edge}$,
  ),
  named-rule([$z$ が左側だけに出現], $pi_1 med pi_2 tack z : tau$, $pi_1 tack z : tau$, $z in.not var(pi_2)$),
  named-rule([$z$ が右側だけに出現], $pi_1 med pi_2 tack z : tau$, $pi_2 tack z : tau$, $z in.not var(pi_1)$),
))

#v(-0.6em)

#modern-table(
  columns: (auto, auto, auto, 1fr),
  align: (left, left, left, left),
  inset: (x: 0.9em, y: 0.56em),
  [左側 $pi_1$], [右側 $pi_2$], [書かれている側], [全体 $pi_1 med pi_2$ での型],
  [$(x)$], [$redge(y)$], [$x$ は左側だけ、$y$ は右側だけ], [$x$ は $Node$、$y$ は $Edge$],
  [$(x) redge(y)$], [$(x)$], [$x$ は両側 (どちらも $Node$)], [$x$ は $Node$],
  [$(x)$], [$redge(x)$], [$x$ は両側 ($Node$ と $Edge$)], [型付けできない],
)

両側に書いてよいのは、*同じ型の $Node$ 変数か $Edge$ 変数*だけである。

== 規則: 結合 (join) <sec-rule-join>

*結合* $Q_1, Q_2$ は、二つの問合せを並べて、*共通する変数*で結び付ける。

#defbox[
  例: #h(0.5em) $trail med (x) arrow.r (y)$, #h(0.5em) $trail med (x) arrow.r (z)$ #h(1em) (同じ $x$ から出る、二本の経路を探す)
]

連接と違い、経路どうしは*つながっていなくてよい*。

#v(0.3em)

#text(0.93em, grid(
  columns: (auto, auto, auto),
  column-gutter: 1fr,
  align: top,
  named-rule(
    [$z$ が両側に出現],
    $Q_1, Q_2 tack z : tau$,
    $Q_1 tack z : tau$,
    $Q_2 tack z : tau$,
    $tau in {Node, Edge}$,
  ),
  named-rule([$z$ が左側だけに出現], $Q_1, Q_2 tack z : tau$, $Q_1 tack z : tau$, $z in.not var(Q_2)$),
  named-rule([$z$ が右側だけに出現], $Q_1, Q_2 tack z : tau$, $Q_2 tack z : tau$, $z in.not var(Q_1)$),
))

#v(0.3em)

型の規則は、連接と同じである。

== 規則: 制限子・経路の命名

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  named-rule([制限子], $rho pi tack z : tau$, $pi tack z : tau$),
  named-rule([経路の命名], $x = rho pi tack z : tau$, $pi tack z : tau$, $z != x$),
)

#v(1em)

どちらも、パターンの中の変数の型に影響しない。

== 適切な型付けとスキーマ <sec-schema>

#defbox[
  *定義 1* \
  式の中のすべての変数について、規則に従って型を導出できるとき、その式は*適切に型付けされている* (well-typed) という。
]

#v(0.3em)

#defbox[
  *定義 5* \
  適切に型付けされた式 $xi$ の各変数 $x$ を、$xi tack x : tau$ となる一意の型 $tau$ に写すものを、$xi$ の*スキーマ* $sch(xi)$ という。
]

型が一意に決まることは、命題 2 が保証する。

#see(<sec-prop-unique>)

#slide[
  スキーマによって、変数を次のように呼び分ける。

  #modern-table(
    columns: (auto, 1fr),
    align: (left, left),
    [$sch(xi)(x)$], [$x$ の呼び名],
    [$Node$ または $Edge$], [*単一変数* (singleton variable)],
    [$Maybe(tau)$], [*条件付き変数* (conditional variable)],
    [$Group(tau)$], [*グループ変数* (group variable)],
    [$Path$], [*経路変数* (path variable)],
  )
]

== 例: スキーマを求める <sec-example-types>

通しの例 $pi = expattern$ で、$y$ の型を導出する。

#let step(name, conclusion, ..premises) = rule(name: text(0.8em, fill: luma(90), name), conclusion, ..premises)
#align(center, text(0.88em, tight(prooftree(vertical-spacing: 2pt, step(
  [和],
  $[exleft] + exright tack y : Maybe(Edge)$,
  step(
    [連接],
    $exleft tack y : Edge$,
    step(
      [連接],
      $(x : A) redge(y) #h(0.4em) tack y : Edge$,
      step([辺], $redge(y) #h(0.4em) tack y : Edge$),
      $y in.not var((x : A))$,
    ),
    $y in.not var((z : B))$,
  ),
  $y in.not var((x : A))$,
)))))

#v(0.5em)

- 連接では、$y$ が片側だけに現れるので、$Edge$ 型が*そのまま通る*
- 和では、$y$ が左側だけに現れるので、*$Maybe(Edge)$ 型に変わる*

#slide[
  すべての変数について型を導出すると、スキーマ $sch(pi)$ が得られる。

  #modern-table(
    columns: (auto, auto, 1fr),
    align: (center, left, left),
    [変数], [型], [理由],
    [$x$], [$Node$], [和の*両側*に、$Node$ 型で現れる],
    [$y$], [$Maybe(Edge)$], [和の*左側だけ*に、$Edge$ 型で現れる],
    [$z$], [$Maybe(Node)$], [和の*左側だけ*に、$Node$ 型で現れる],
  )

  #v(0.5em)

  #defbox[
    ここまで、*グラフ $G$ は一度も見ていない*。スキーマは、式だけで決まる。
  ]
]
