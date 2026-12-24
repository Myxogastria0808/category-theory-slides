#import "../../globals.typ": *
#import "../notation.typ": *

= 良い性質 <ch-properties>

== 性質の一覧

#modern-table(
  columns: (auto, auto, 1fr),
  align: (left, left, left),
  [], [内容], [うれしいこと],
  [命題 2], [変数の型は、*一意*に決まる], [スキーマを定められる],
  [命題 4], [和・連接・結合は*結合的かつ可換*], [書く順序で、型は変わらない],
  [命題 6], [スキーマは、*合成的*に計算できる], [型は、部品から求められる],
  [命題 9], [解は、必ず*スキーマに適合*する], [型の約束が、結果で守られる],
  [定理 10], [問合せの解は、必ず*有限個*である], [結果を、すべて返せる],
)

#v(0.5em)

命題 2・4・6 は*型システム*の性質、命題 9 と定理 10 は*意味論*の性質である。

== 型は、一意に決まる <sec-prop-unique>

#defbox[
  *命題 2* #h(0.5em) 適切に型付けされた任意の式 $xi$ について
  + $xi tack x : tau$ ならば $x in var(xi)$
  + $xi tack x : tau$ かつ $xi tack x : tau'$ ならば $tau = tau'$
]

#modern-table(
  columns: (auto, 1fr),
  align: (center, left),
  [], [成り立つ理由],
  [1], [変数が規則の結論に現れるのは、前提のどれかに現れるか、式に明示的に現れる場合だけだから],
  [2], [すべての規則が、互いに排他的な前提を持つから],
)

つまり、型は*式の中の変数だけ*に、*一つだけ*割り当てられる。

== 括弧と順序は、型に影響しない

#defbox[
  *定義 3* \
  二項演算子 $Theta$ が、すべての式 $xi_1, xi_2, xi_3$、型 $tau$、変数 $x$ について
  $
    (xi_1 Theta xi_2) Theta xi_3 tack x : tau & quad <==> quad xi_1 Theta (xi_2 Theta xi_3) tack x : tau \
    xi_1 Theta xi_2 tack x : tau & quad <==> quad xi_2 Theta xi_1 tack x : tau
  $
  を満たすとき、$Theta$ は型システムに関して、それぞれ*結合的*、*可換*であるという。
]

#slide[
  #defbox[
    *命題 4*
    + 和・連接・結合は、型システムに関して結合的かつ可換である
    + $xi tack x : Maybe(Maybe(tau))$ となる式 $xi$、変数 $x$、型 $tau$ は存在しない
  ]

  #v(0.3em)

  2 が成り立つのは、$sans("Maybe")$ を付ける規則が和だけで、そこでは $tau^?$ を使うからである。\
  すでに $sans("Maybe")$ なら付け直さないので、*直接*二重に重なることはない。

  #v(0.5em)

  1 は*型*についての性質である。連接の順序を変えれば、マッチする経路は変わる。

  #see(<sec-rule-union>)
]

== スキーマは、合成的に計算できる

#defbox[
  *命題 6* \
  各二項演算子 $Theta$ について、$Theta$ だけに依存し、$sch(xi_1)$ と $sch(xi_2)$ から $sch(xi_1 Theta xi_2)$ を計算する関数が存在する。単項演算子についても同様である。
]

#v(0.3em)

例: 通しの例のスキーマは、左右の部品の*スキーマだけ*から計算できる。

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  [式], [スキーマ],
  [左側 $exleft$], [${x |-> Node, y |-> Edge, z |-> Node}$],
  [右側 $exright$], [${x |-> Node}$],
  [全体 (左側 $+$ 右側)], [${x |-> Node, y |-> Maybe(Edge), z |-> Maybe(Node)}$],
)

== 解は、必ずスキーマに適合する

#defbox[
  *命題 9* \
  適切に型付けされた任意の式 $xi$ と、任意の解 $(macron(p), mu) in sem(xi)$ について、\
  $macron(p)$ の中の経路はすべて $"Paths"(G)$ に属し、$mu$ は $sch(xi)$ に適合する。
]

#v(0.8em)

別々に定めた*型システムと意味論が、食い違わない*ことを言っている。

- 型システムは、グラフを見ずに「$y$ は辺か $Nothing$ になる」と約束する
- どんなグラフで実行しても、その約束は破られない

#see(<sec-conform>, <sec-answer>)

== 問合せの解は、必ず有限個である <sec-prop-finite>

#defbox[
  *定理 10* \
  任意の問合せ $Q$ とグラフ $G$ について、$sem(Q)$ は有限である。
]

#v(0.8em)

$G$ 内の経路の集合 $"Paths"(G)$ は、無限集合になりうる。\
それでも、解は有限個に収まる。

- 問合せに必ず*制限子*が付くので、経路が有限個になる
- $collect$ が*辺のない経路をまとめる*ので、割当ても有限個になる

#see(<sec-query>, <sec-sem-restrictor>, <sec-edgeless>)
