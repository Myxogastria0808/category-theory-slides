#import "../../globals.typ": *
#import "../notation.typ": *

= 良い性質 <ch-properties>

== 性質の一覧

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  [], [内容],
  [命題 2], [変数の型は、*一意*に決まる],
  [命題 4], [和、連接、および結合は、型システムに関して*結合的かつ可換*],
  [命題 6], [スキーマは、*合成的*に計算できる],
  [命題 9], [解は、必ず*スキーマに適合*する],
  [定理 10], [問合せの解は、必ず*有限個*である],
)

#v(0.5em)

命題 2・4・6 は*型システム*の性質、命題 9 と定理 10 は*意味論*の性質である。

// the text of the following slides is copied from the notes; the boxes around
// some words only keep them from being split at the end of a line
#let copied-box(body) = defbox({
  set list(spacing: 0.9em)
  body
})

== 型は、一意に決まる <sec-prop-unique>

#copied-box[
  *命題 2*
  - $xi tack x : tau$ ならば $x in var(xi)$
    - 証明 (成立する理由)
    - 変数が推論規則の結論に現れるのは、それが前提のいずれかに現れるか、#box[式に明示的に]現れる場合だけだから
  - $xi tack x : tau$ かつ $xi tack x : tau'$ ならば $tau = tau'$
    - 証明 (成立する理由)
    - すべての推論規則が互いに排他的な前提を持つから
]

== 括弧と順序は、型に影響しない

#copied-box[
  *定義 3*
  - $Theta$ を GPCの二項演算子とする
  - すべての式 $xi_1, xi_2, xi_3$、型 $tau$、および変数 $x$ について、以下の条件が#box[成り立つとき]、$Theta$ は型システムに関して結合的であるという
    $
      (xi_1 Theta xi_2) Theta xi_3 tack x : tau <==> xi_1 Theta (xi_2 Theta xi_3) tack x : tau
    $
  - すべての式 $xi_1, xi_2$、型 $tau$、および変数 $x$ について、以下の条件が成り立つとき、$Theta$ は型システムに関して可換であるという
    $
      xi_1 Theta xi_2 tack x : tau <==> xi_2 Theta xi_1 tack x : tau
    $
]

#slide[
  #copied-box[
    *命題 4*
    - 和、連接、および結合は、型システムに関して結合的かつ可換
    - $xi tack x : Maybe(Maybe(tau))$ となる式 $xi$、変数 $x$、および型 $tau$ は存在しない
      - $sans("Maybe")$ の導入は、$pi_1 + pi_2$ のみで発生し得るが、発生する際の型のルールは $tau^?$ (型 $tau$ を、変数が束縛されないかもしれない型 $sans("Maybe")$ にする。ただし、#box[すでに] $sans("Maybe")$ ならそのまま) なので、$sans("Maybe")$ が直接二重に重なることはない
  ]

  #see(<sec-rule-union>)
]

== スキーマは、合成的に計算できる

#copied-box[
  *命題 6*
  - GPC の各二項演算子 $Theta$ について、$Theta$ だけに依存し、$sch(xi_1)$ と $sch(xi_2)$ を引数に取り、$sch(xi_1 Theta xi_2)$ を計算する関数が存在する (式全体のスキーマは、部分式のスキーマだけから計算できるということ *(合成性)*)
  - 単項演算子についても同様
]

== 解は、必ずスキーマに適合する

#copied-box[
  *命題 9 (意味論と型システムの整合性)*
  - 適切に型付けされたすべての式 $xi$ と、すべての $(macron(p), mu) in sem(xi)$ について、#box[次が成り立つ]
    - $macron(p)$ に含まれるすべての経路は、$"Paths"(G)$ に属する
    - $mu$ は $sch(xi)$ に適合する
]

#see(<sec-conform>, <sec-answer>)

== 問合せの解は、必ず有限個である <sec-prop-finite>

#copied-box[
  *定理 10 (解の有限性)*
  - すべての問合せ $Q$ とグラフ $G$ について、$sem(Q)$ は有限である
    - $"Paths"(G)$ は無限になりうるが、問合せでは制限子が必須なので経路が#box[有限個になり]、$collect$ が辺のない経路をまとめる (方法3) ので割当ても#box[有限個になる]。よって、出力は有限になる
]

#see(<sec-query>, <sec-sem-restrictor>, <sec-edgeless>)
