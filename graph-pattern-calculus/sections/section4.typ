#import "../../globals.typ": *
#import "../notation.typ": *

= データモデル <ch-data-model>

== 前提となる集合

GQL 標準委員会が現在採用している標準的な定義#ref-no(17)を用いる。

#modern-table(
  columns: (auto, 1fr),
  align: (center, left),
  inset: (x: 1.1em, y: 0.45em),
  [記号], [可算集合],
  [$cal(N)$], [ノード (の識別子)],
  [$cal(E)_d$ / $cal(E)_u$], [有向辺 / 無向辺 (の識別子)],
  [$cal(L)$], [ラベル],
  [$cal(K)$], [キー],
  [$Const$], [定数],
)

これらは、互いに素である。

== プロパティグラフ $G$ <sec-graph>

#defbox[
  $ G = chevron.l N, E_d, E_u, lambda, endpoints, src, tgt, delta chevron.r $
]

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  inset: (x: 0.9em, y: 0.42em),
  [記号], [意味],
  [$N subset cal(N)$], [$G$ で使用されるノードの有限集合],
  [$E_d subset cal(E)_d$, $E_u subset cal(E)_u$], [$G$ で使用される有向辺・無向辺の有限集合],
  [$lambda : N union E_d union E_u -> 2^cal(L)$], [ラベルの (空でもよい) 有限集合を対応させる],
  [$src, tgt : E_d -> N$], [有向辺の始点と終点],
  [$endpoints : E_u -> 2^N$], [無向辺の端点 (1 個または 2 個)],
  [$delta : (N union E_d union E_u) times cal(K) -> Const$], [プロパティの値を対応させる*部分関数*],
)

== 例: グラフを組で書く

通しの例のグラフは、次のように書ける。

#grid(
  columns: (auto, 1fr),
  column-gutter: 1.5em,
  align: (center + horizon, left + horizon),
  example-graph,
  modern-table(
    columns: (auto, 1fr),
    align: (left, left),
    inset: (x: 0.9em, y: 0.5em),
    [記号], [値],
    [$N$], [${n_1, n_2}$],
    [$E_d$, $E_u$], [${e_1}$, $emptyset$],
    [$lambda$], [$lambda(n_1) = {A}$, $lambda(n_2) = {B}$, $lambda(e_1) = emptyset$],
    [$src$, $tgt$], [$src(e_1) = n_1$, $tgt(e_1) = n_2$],
    [$endpoints$], [無向辺がないので、定義域は空],
    [$delta$], [プロパティがないので、どこでも未定義],
  ),
)

== 用語

#modern-table(
  columns: (auto, 1fr, auto),
  align: (left, left, left),
  [用語], [意味], [例],
  [ノード], [ノード識別子], [$n_1$, $n_2$],
  [辺], [辺識別子], [$e_1$],
  [$ell$-ノード], [$ell in lambda(u)$ であるノード $u$], [$n_1$ は $A$-ノード],
  [$ell$-辺], [$ell in lambda(u)$ である辺 $u$], [―],
)

== 経路 <sec-path>

*経路*は、ノードで始まりノードで終わる、ノードと辺の交互列である。

#defbox[
  $ p = pathf(u_0, e_1, u_1, e_2, dots, e_n, u_n) $
]

$u_0, dots, u_n$ はノード、$e_1, dots, e_n$ は有向辺または無向辺である。

#modern-table(
  columns: (auto, 1fr, auto, auto),
  align: (left, left, center, center),
  inset: (x: 1.1em, y: 0.45em),
  [記号], [意味], [例: $pathf(n_1, e_1, n_2)$], [例: $pathf(n_1)$],
  [$src(p) = u_0$], [始点 (先頭の端点)], [$n_1$], [$n_1$],
  [$tgt(p) = u_n$], [終点 (末尾の端点)], [$n_2$], [$n_1$],
  [$len(p) = n$], [辺の出現回数], [$1$], [$0$],
)

長さ 0 の経路は、一つのノードだけからなる (*辺のない経路*、edgeless path)。

== $G$ 内の経路

その中の各辺が、列の中で前後にあるノードを接続している経路である。

#modern-table(
  columns: (auto, 1fr, auto),
  align: (center, left, left),
  [], [各 $i$ について、次の*少なくとも一つ*が成り立つ], [$e_i$ の呼び方],
  [(a)], [$src(e_i) = u_(i-1)$ かつ $tgt(e_i) = u_i$], [*順向き*の辺],
  [(b)], [$src(e_i) = u_i$ かつ $tgt(e_i) = u_(i-1)$], [*逆向き*の辺],
  [(c)], [$endpoints(e_i) = {u_(i-1), u_i}$], [*無向*の辺],
)

- 有向の自己ループでは、(a) と (b) が同時に成り立つ
- $"Paths"$ $dots.c$ すべての経路の集合
- $"Paths"(G)$ $dots.c$ $G$ 内の経路の集合。*無限集合*になりうる

== 経路の連接 <sec-path-concat>

$p$ の終点と $p'$ の始点が同じノードのとき、$p$ と $p'$ は*連接可能*である。

#defbox[
  $ pathf(u_0, dots, u_k) dot pathf(u_k, dots, u'_j) = pathf(u_0, dots, u_k, dots, u'_j) $
]

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  inset: (x: 1.1em, y: 0.45em),
  [例], [結果],
  [$pathf(n_1, e_1, n_2) dot pathf(n_2, e_2, n_3)$], [$pathf(n_1, e_1, n_2, e_2, n_3)$],
  [$pathf(n_2) dot pathf(n_1, e_1, n_2)$], [連接できない ($n_2 != n_1$)],
)

単一のノードからなる経路は、連接の*単位元*であり、結果を変えない。

- 左から $dots.c$ $pathf(n_1) dot pathf(n_1, e_1, n_2) = pathf(n_1, e_1, n_2)$
- 右から $dots.c$ $pathf(n_1, e_1, n_2) dot pathf(n_2) = pathf(n_1, e_1, n_2)$
