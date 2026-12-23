#import "../../globals.typ": *
#import "../notation.typ": *

= パターン計算 <ch-patterns>

== 前提

- 変数の可算無限集合 $cal(X)$ を仮定する
- GQL・SQL/PGQ の具体構文 (括弧や演算子の優先順位など) は、GPC では扱わない
- 式は*すでに構文解析されている*と仮定し、その抽象構文木を直接扱う

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  [文法の層], [定めるもの],
  [基礎 (BASICS)], [記述子 $d$、向き $dir$、条件 $theta$、制限子 $rho$],
  [パターン (PATTERNS)], [パターン $pi$],
  [問合せ (QUERIES)], [問合せ $Q$],
)

== 文法の全体 <sec-grammar>

GPC の文法は、これですべてである (パターンと問合せをまとめて、*式* $xi$ と呼ぶ)。

#let alt = $med | med$
#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  inset: (x: 0.9em, y: 0.45em),
  [記号], [形],
  [記述子 $d$], [$x alt lab(ell) alt x : ell$],
  [向き $dir$], [$arrow.r alt arrow.l alt -$],
  [条件 $theta$], [$x.a = c alt x.a = y.b alt theta and theta alt theta or theta alt not theta$],
  [制限子 $rho$], [$simple alt trail alt shortest alt shortest med simple alt shortest med trail$],
  [パターン $pi$], [$(med) alt (d) alt dir alt dedge(d) alt pi med pi alt pi + pi alt cond(pi, theta) alt pi^(n..m)$],
  [問合せ $Q$], [$rho pi alt x = rho pi alt Q, Q$],
)

ただし、$x, y in cal(X)$, $ell in cal(L)$, $a, b in cal(K)$, $c in Const$, $0 <= n <= m <= infinity$ とする。

== 基礎: 記述子と向き

#label-row(
  (
    [記述子 $d$ (descriptor)],
    [
      $ d ::= x | med lab(ell) | med x : ell $
      ノードや辺に付ける指定である。
      - $x$ $dots.c$ 束縛される変数
      - $lab(ell)$ $dots.c$ ラベルの指定
    ],
  ),
  (
    [向き $dir$ (direction)],
    [
      $ dir #h(0.3em) ::= #h(0.3em) arrow.r | arrow.l | - $
      辺をたどる向きの指定である。
      - $arrow.r$ $dots.c$ 順向き
      - $arrow.l$ $dots.c$ 逆向き
      - $-$ $dots.c$ 無向
    ],
  ),
)

== 基礎: 条件

#defbox[
  $ theta ::= x.a = c | x.a = y.b | theta and theta | theta or theta | not theta quad "(condition)" $
]

- 原子的な条件は、ノードや辺の*プロパティ値*を、定数と、または互いに比較する
- ノードや辺そのものは比較できない
- 条件は、ブール結合子 ($and$, $or$, $not$) で組み合わせられる

== 基礎: 制限子 <sec-restrictor>

#defbox[
  $ rho ::= simple | trail | shortest | shortest med simple | shortest med trail quad "(restrictor)" $
]

結果の集合が*有限*となることを保証するための、経路に対する制限である。

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  [制限子], [意味],
  [$simple$], [ノードの重複がない],
  [$trail$], [辺の重複がない],
  [$shortest$], [最短である ($simple$ や $trail$ と組み合わせてもよい)],
)

== ノードパターンと辺パターン

#label-row(
  (
    [ノードパターン $(med)$, $(d)$],
    [
      一つのノードにマッチする。
      - $x$ $dots.c$ マッチしたノードに*束縛*される
      - $ell$ $dots.c$ *$ell$-ノードだけ*にマッチする
    ],
  ),
  (
    [辺パターン $dir$, $dedge(d)$],
    [
      一つの辺にマッチする。
      - $x$ $dots.c$ マッチした辺に*束縛*される
      - $ell$ $dots.c$ *$ell$-辺だけ*にマッチする
    ],
  ),
)

#v(0.5em)

どちらも、変数 $x$ とラベルの指定 $lab(ell)$ は省略できる。

== パターンを組み合わせる演算

#modern-table(
  columns: (auto, auto, 1fr),
  align: (left, center, left),
  [演算], [記法], [意味],
  [連接 (concatenation)], [$pi_1 med pi_2$], [$pi_1$ に続けて $pi_2$],
  [和 (union)], [$pi_1 + pi_2$], [$pi_1$ または $pi_2$],
  [条件付け (conditioning)], [$cond(pi, theta)$], [$pi$ のうち、条件 $theta$ を満たすもの \ (関係代数の選択に似たもの)],
  [反復 (repetition)], [$pi^(n..m)$], [$pi$ を $n$ 回以上 $m$ 回以下繰り返す],
)

#v(0.5em)

$pi^(0..infinity)$ は、まさに*クリーネスター*である。

== 問合せ <sec-query>

#defbox[
  $
    Q ::= rho pi | x = rho pi | Q, Q
  $
]

- 問合せは、*パターンの空でないリスト*である ($Q, Q$ を結合 (join) と呼ぶ)
- 各パターンには、必ず*制限子* $rho$ を付ける
- 各パターンには、名前を付けてもよい ($x = rho pi$)

#v(0.5em)

例: $u = trail med [(x : A) redge(y)^(1..infinity) (z : B)]$

== 例: パターンを木で書く

通しの例のパターン $expattern$ は、次の構文木である。

#let leaf(pos, body) = fletcher.node(
  pos,
  tight(body),
  fill: box-fill-blue,
  corner-radius: 4pt,
  inset: 0.6em,
)
#let op(pos, body) = fletcher.node(
  pos,
  body,
  fill: box-fill-gray,
  corner-radius: 4pt,
  inset: 0.6em,
)
#let branch(from, to) = fletcher.edge(from, to, stroke: 1.3pt + ink)
#align(center, fletcher.diagram(
  spacing: (2.2em, 2em),
  op((2, 0), [和 $+$]),
  op((1, 1), [連接]),
  leaf((3, 1), $(x : A)$),
  leaf((0, 2), $(x : A)$),
  leaf((1, 2), $redge(y)$),
  leaf((2, 2), $(z : B)$),
  branch((2, 0), (1, 1)),
  branch((2, 0), (3, 1)),
  branch((1, 1), (0, 2)),
  branch((1, 1), (1, 2)),
  branch((1, 1), (2, 2)),
))

型も意味も、この木を*下から上へ*たどって決めていく。

#smallnote[連接は二項演算だが、ここでは三つをまとめて描いた。]
