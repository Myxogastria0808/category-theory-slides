#import "../../globals.typ": *
#import "../notation.typ": *

= 意味論 <ch-semantics>

== 値 <sec-values>

変数の束縛先となる*値*を、型ごとに定める (*定義 7*)。

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  inset: (x: 1.1em, y: 0.5em),
  [型 $tau$], [型 $tau$ の値の集合 $cal(V)_tau$],
  [$Node$], [$cal(N)$],
  [$Edge$], [$cal(E)_d union cal(E)_u$],
  [$Path$], [$Paths$],
  [$Maybe(tau)$], [$cal(V)_tau union {Nothing}$ #h(0.5em) ($Nothing$ は特別な値)],
  [$Group(tau)$],
  [
    $lst((p_1, v_1), dots, (p_n, v_n))$ の形の、すべての複合値 \
    ($n >= 0$, $p_i in cal(V)_Path$, $v_i in cal(V)_tau$)
  ],
)

すべての値の集合を、$cal(V) = union.big_(tau) cal(V)_tau$ とする。

#slide[
  GPC が返すのは、グラフの要素への*参照*であり、それが保持するデータではない。\
  そのため、$Const$ の要素 (プロパティの値) は、ここでいう値には含まれない。

  #v(0.8em)

  例: $(x : A) redge(y)^(1..infinity) (z : B)$ が $pathf(n_1, e_1, n_2, e_2, n_3)$ にマッチしたとき

  #modern-table(
    columns: (auto, auto, 1fr),
    align: (center, left, left),
    [変数], [型], [値],
    [$x$], [$Node$], [$n_1$],
    [$y$], [$Group(Edge)$], [$lst((pathf(n_1, e_1, n_2), e_1), (pathf(n_2, e_2, n_3), e_2))$],
    [$z$], [$Node$], [$n_3$],
  )

  グループ変数の値は、*どの部分の経路で、何に束縛されたか*の一覧である。
]

== 割当て <sec-assignment>

#defbox[
  *割当て* $mu : cal(X) -> cal(V)$ は、変数に値を対応させる*部分関数*である (定義域は有限)。
]

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  [記法], [意味],
  [$dom(mu)$], [$mu(x)$ が定義されている変数 $x$ の集合],
  [${x |-> n_1, y |-> e_1}$], [$x$ を $n_1$ に、$y$ を $e_1$ に束縛する割当て],
  [$nobinding$], [どの変数も束縛しない、空の割当て],
)

== 適合 <sec-conform>

#defbox[
  割当て $mu$ がスキーマ $sigma$ に*適合する* (conform) とは、次の二つが成り立つこと
  + $dom(mu) = dom(sigma)$ #h(0.5em) (変数に*過不足がない*)
  + すべての $x in dom(mu)$ について $mu(x) in cal(V)_(sigma(x))$ #h(0.5em) (値が*型に合っている*)
]

#v(0.3em)

例: $sigma = {x |-> Node, y |-> Maybe(Edge), z |-> Maybe(Node)}$ のとき

#modern-table(
  columns: (auto, auto, 1fr),
  align: (left, center, left),
  inset: (x: 0.9em, y: 0.42em),
  [割当て $mu$], [適合], [理由],
  [${x |-> n_1, y |-> e_1, z |-> n_2}$], [○], [],
  [${x |-> n_1, y |-> Nothing, z |-> Nothing}$], [○], [$sans("Maybe")$ には $Nothing$ を入れてよい],
  [${x |-> n_1}$], [×], [$y$ と $z$ が足りない],
  [${x |-> e_1, y |-> Nothing, z |-> Nothing}$], [×], [$e_1$ は $Node$ の値ではない],
)

== 単一化 <sec-unify>

#defbox[
  割当て $mu$ と $mu'$ が*単一化可能*である (unify) とは、\
  *共通する変数*のすべてで、値が一致することをいう。
  $ "すべての" x in dom(mu) inter dom(mu') "について" quad mu(x) = mu'(x) $
]

このとき、二つの割当てを合わせた*単一化* $mu union mu'$ を定める。

$
  (mu union mu')(x) = cases(
    mu(x) & quad x in dom(mu) "のとき",
    mu'(x) & quad "それ以外",
  )
$

どの二つも単一化可能なら、三つ以上でも、*順序によらず*一つにまとめられる。

#slide[
  #let figure-data = read("../assets/GPC_essence_2_composition.png", encoding: none)

  例: 共通する変数が $z$ のとき

  #v(0.3em)

  #align(center, stack(
    spacing: 1.2em,
    crop(figure-data, x: (0.056, 0.489), y: (0.797, 0.945), width: 560pt),
    crop(figure-data, x: (0.544, 0.977), y: (0.797, 0.945), width: 560pt),
  ))
]

== 式の意味と解 <sec-answer>

#defbox[
  適切に型付けされた式 $xi$ の、グラフ $G$ 上の*意味*は、対 $(sch(xi), sem(xi))$ である。
]

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  [記号], [意味],
  [$sch(xi)$], [スキーマ。型システムが、*式だけから*決める],
  [$sem(xi)$], [$G$ 上の $xi$ の*解の集合*],
  [解 $(macron(p), mu)$], [経路の組 $macron(p)$ と、$sch(xi)$ に*適合*する割当て $mu$ の対],
)

- $xi$ がパターンなら、一つの解につき、経路は*一つ*である ($(p)$ を、単に $p$ と書く)
- $xi$ が問合せなら、一つの解につき、結合した*パターンの数だけ*経路がある

#slide[
  通しの例 $pi = expattern$ の意味は、次のとおりである。

  #defbox[
    $
      sch(pi) & = {x |-> Node, #h(0.4em) y |-> Maybe(Edge), #h(0.4em) z |-> Maybe(Node)} \
      sem(pi) & = lr({
          mat(
            delim: #none, align: #left,
            (pathf(n_1, e_1, n_2)\, #h(0.4em) {x |-> n_1, #h(0.4em) y |-> e_1, #h(0.4em) z |-> n_2})\,;
            (pathf(n_1)\, #h(0.4em) {x |-> n_1, #h(0.4em) y |-> Nothing, #h(0.4em) z |-> Nothing});
          )
        })
    $
  ]

  #v(0.5em)

  $sch(pi)$ は、もう求めた。残りは、$sem(pi)$ の求め方である。
]

== 定義の全体 <sec-semantics-overview>

$sem(xi)$ は、式の形ごとに定義する。どれも、*経路*と*割当て*に何をするかで読める。

#modern-table(
  columns: (auto, auto, 1fr),
  align: (left, left, left),
  inset: (x: 1.1em, y: 0.42em),
  [式], [経路], [割当て],
  [ノード・辺パターン], [一つ取り出す], [変数があれば、束縛する],
  [連接 $pi_1 med pi_2$], [*つなぐ*], [*単一化*する],
  [和 $pi_1 + pi_2$], [そのまま], [足りない変数を *$Nothing$ で補う*],
  [条件付け $cond(pi, theta)$], [そのまま], [条件で*絞る*],
  [反復 $pi^(n..m)$], [*つなぐ*], [*リストにまとめる* ($collect$)],
  [制限子 $rho pi$], [制限で*絞る*], [そのまま],
  [経路の命名 $x = rho pi$], [そのまま], [$x$ を経路に束縛する],
  [結合 $Q_1, Q_2$], [並べる], [*単一化*する],
)

== ノードパターン <sec-atomic>

#defbox[
  $
    sem((x : ell)) = {(pathf(n), {x |-> n}) mid(|) n in N, #h(0.4em) ell in lambda(n)}
  $
]

ラベルが合うノードを一つずつ、*辺のない経路*として返す。

- $x$ がないとき、割当ては $nobinding$ になる
- $ell$ がないとき、条件 $ell in lambda(n)$ は付かない

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  [例], [通しの例のグラフでの、解の集合],
  [$(x : A)$], [${(pathf(n_1), {x |-> n_1})}$],
  [$(x)$], [${(pathf(n_1), {x |-> n_1}), #h(0.4em) (pathf(n_2), {x |-> n_2})}$],
)

== 辺パターン

ラベルが合う辺 $e$ を一つずつ、*長さ 1 の経路*として返す。割当ては ${x |-> e}$ である。

#modern-table(
  columns: (auto, auto, 1fr),
  align: (center, left, left),
  [パターン], [経路], [$e$ の条件 (どれも $ell in lambda(e)$ が付く)],
  [$redge(x : ell)$], [$pathf(u_1, e, u_2)$], [$e in E_d$, $u_1 = src(e)$, $u_2 = tgt(e)$],
  [$ledge(x : ell)$], [$pathf(u_2, e, u_1)$], [$e in E_d$, $u_1 = src(e)$, $u_2 = tgt(e)$],
  [$uedge(x : ell)$], [$pathf(u_1, e, u_2)$], [$e in E_u$, $endpoints(e) = {u_1, u_2}$],
)

- 順向きと逆向きは、経路に*並べる順*だけが違う
- 無向では、$u_1 != u_2$ なら両方向の二つを返し、$u_1 = u_2$ なら一つだけを返す
- $x$ や $ell$ がないときの扱いは、ノードパターンと同じである

== 連接 <sec-concat>

#defbox[
  $
    sem(pi_1 med pi_2) = lr({
        (p_1 dot p_2, #h(0.3em) mu_1 union mu_2)
        mid(|)
        mat(
          delim: #none, align: #left, row-gap: #0.4em,
          (p_1, mu_1) in sem(pi_1)\, #h(0.4em) (p_2, mu_2) in sem(pi_2);
          p_1 "と" p_2 "が連接可能";
          mu_1 "と" mu_2 "が単一化可能";
        )
      })
  $
]

経路は*つなぎ*、割当ては*単一化*する。

#v(0.5em)

- 両側に現れる変数は、必ず単一変数である (型システムが保証する)
- グループ変数や条件付き変数で、暗黙に結合することはできない

#see(<sec-path-concat>, <sec-unify>, <sec-rule-concat>)

#slide[
  例: 通しの例のグラフで、$(x) redge(y)$ の解を求める。

  辺パターン $redge(y)$ の解は、$(pathf(n_1, e_1, n_2), {y |-> e_1})$ の一つだけである。

  #modern-table(
    columns: (auto, auto, 1fr),
    align: (left, left, left),
    [$(x)$ の解], [経路], [連接の解],
    [$(pathf(n_1), {x |-> n_1})$], [つながる], [$(pathf(n_1, e_1, n_2), {x |-> n_1, y |-> e_1})$],
    [$(pathf(n_2), {x |-> n_2})$], [つながらない], [なし],
  )

  *同じ変数を二度使う*と、同じ要素であることを要求できる。

  - $(x) arrow.r (x)$ では、${x |-> n_1}$ と ${x |-> n_2}$ を単一化できず、解はない
  - $(x) arrow.r (x)$ がマッチするのは、*自己ループ*だけである
]

== 和 (「または」のイメージ) <sec-union>

#defbox[
  $
    sem(pi_1 + pi_2) = {(p, mu union mu') mid(|) (p, mu) in sem(pi_1) union sem(pi_2)}
  $
  $mu'$ は、足りない変数 $dom(sch(pi_1 + pi_2)) without dom(mu)$ を、すべて $Nothing$ に写す。
]

+ *集める* $dots.c$ 両方のパターンの解を、すべて集める
+ *補う* $dots.c$ 足りない変数に、$Nothing$ を入れる

#v(0.5em)

補うのは、割当てを*スキーマに適合*させるためである (変数に過不足がないこと)。

#see(<sec-conform>, <sec-rule-union>)

#slide[
  例: 通しの例 $expattern$ #h(0.5em) (必要な変数は $x, y, z$)

  #align(center, crop(
    read("../assets/GPC_union_example.png", encoding: none),
    x: (0.0165, 0.4965),
    y: (0.394, 0.926),
    height: 265pt,
  ))
]

#slide[
  例: 通しの例 $expattern$ #h(0.5em) (必要な変数は $x, y, z$)

  #align(center, crop(
    read("../assets/GPC_union_example.png", encoding: none),
    x: (0.504, 0.984),
    y: (0.394, 0.926),
    height: 265pt,
  ))
]

== 条件付け <sec-cond>

#defbox[
  $
    sem(cond(pi, theta)) = {(p, mu) in sem(pi) mid(|) mu tack.rr theta}
  $
]

$pi$ の解のうち、条件を満たすもの ($mu tack.rr theta$) だけを残す。

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  inset: (x: 0.9em, y: 0.42em),
  [条件], [成り立つとき],
  [$mu tack.rr (x.a = c)$], [$delta(mu(x), a)$ が定義されていて、$c$ に等しい],
  [$mu tack.rr (x.a = y.b)$], [$delta(mu(x), a)$ と $delta(mu(y), b)$ がどちらも定義されていて、等しい],
  [$mu tack.rr (theta_1 and theta_2)$], [$mu tack.rr theta_1$ かつ $mu tack.rr theta_2$],
  [$mu tack.rr (theta_1 or theta_2)$], [$mu tack.rr theta_1$ または $mu tack.rr theta_2$],
  [$mu tack.rr (not theta)$], [$mu tack.rr theta$ でない],
)

== 反復 <sec-repeat>

#defbox[
  $
    sem(pi^(n..m)) = union.big_(i = n)^m sempow(pi, i)
  $
]

*ちょうど $i$ 回*繰り返した解 $sempow(pi, i)$ を、$n$ 回から $m$ 回まで集める。

#modern-table(
  columns: (auto, 1fr, 1fr),
  align: (left, left, left),
  [回数], [経路], [割当て],
  [0 回], [$pathf(u)$ ($u$ は $G$ のノード)], [すべての変数を、空のリスト $lst()$ に写す],
  [$i$ 回 \ ($i > 0$)],
  [$p_1 dot dots dot p_i$],
  [$collect((p_1, mu_1), dots, (p_i, mu_i))$ \ (それぞれ $(p_k, mu_k) in sem(pi)$)],
)

#slide[
  割当ては、単一化ではなく $collect$ でまとめる。

  #defbox[
    $
      collect((p_1, mu_1), dots, (p_n, mu_n))(x) = lst((p_1, mu_1 (x)), dots, (p_n, mu_n (x)))
    $
  ]

  #v(0.5em)

  - 同じ変数に、*毎回違う値*が入ってよいからである
  - その回の経路 $p_i$ と、その回の値 $mu_i (x)$ を組にして並べる

  #v(0.5em)

  これは、すべての $p_i$ が辺を持つときの*基本形*である (例外は、補足で扱う)。

  #see(<sec-edgeless>)
]

#slide[
  例: グラフ $n_1 redge(e_1) n_2 redge(e_2) n_3$ で、$(redge(y))^(2..2)$ の解を求める。

  #align(center, crop(
    read("../assets/GPC_repetition_example.png", encoding: none),
    x: (0.0165, 0.4965),
    y: (0.312, 0.913),
    height: 265pt,
  ))
]

#slide[
  例: グラフ $n_1 redge(e_1) n_2 redge(e_2) n_3$ で、$(redge(y))^(2..2)$ の解を求める。

  #align(center, crop(
    read("../assets/GPC_repetition_example.png", encoding: none),
    x: (0.504, 0.984),
    y: (0.312, 0.913),
    height: 265pt,
  ))
]

== 制限子 <sec-sem-restrictor>

パターンの解のうち、経路が制限を満たすものだけを残す。

#modern-table(
  columns: (auto, 1fr),
  align: (left, left),
  [式], [残す解],
  [$sem(trail pi)$], [$p$ に*同じ辺*が 2 回以上現れない],
  [$sem(simple pi)$], [$p$ に*同じノード*が 2 回以上現れない],
  [$sem(shortest xi)$], [*始点と終点が同じ*経路の中で、$p$ の長さが最小である],
)

- $xi$ は、$pi$, $trail pi$, $simple pi$ のいずれかである
- 同じ長さの最短経路が複数あれば、すべて残る
- $shortest trail pi$ は、先に $trail$ で絞ってから、その中の最短を選ぶ

#slide[
  #let pattern = $shortest med (x : A) scripts(arrow.r)^(1..infinity) (z : B)$
  #grid(
    columns: (auto, 1fr),
    align: (left + horizon, center + horizon),
    [例: \ #pattern],
    graph-fig(
      spacing: 4.6em,
      gnode((0, 0), $n_1$, below: $A$),
      gnode((1, 0), $n_2$, below: $B$),
      gnode((2, 0), $n_3$),
      gnode((3, 0), $n_4$, below: $B$),
      gedge((0, 0), (1, 0), $e_1$),
      gedge((1, 0), (2, 0), $e_2$),
      gedge((2, 0), (3, 0), $e_3$),
      gedge((1, 0), (3, 0), $e_4$, bend: 35deg),
    ),
  )

  #modern-table(
    columns: (auto, 1fr, auto, auto),
    align: (left, left, center, center),
    inset: (x: 1.1em, y: 0.45em),
    [始点と終点], [経路], [長さ], [判定],
    [$n_1$ から $n_2$], [$pathf(n_1, e_1, n_2)$], [1], [残す],
    [$n_1$ から $n_4$], [$pathf(n_1, e_1, n_2, e_4, n_4)$], [2], [残す],
    [$n_1$ から $n_4$], [$pathf(n_1, e_1, n_2, e_2, n_3, e_3, n_4)$], [3], [捨てる],
  )

  *始点と終点の組ごと*に比べるので、長さ 2 の経路も残る。
]

== 経路の命名と結合

#defbox[
  $
    sem(x = rho pi) = {(p, mu union {x |-> p}) mid(|) (p, mu) in sem(rho pi)}
  $
]

見つけた*経路そのもの*を、変数 $x$ に束縛する。

#v(0.8em)

#defbox[
  $
    sem(#$Q_1, Q_2$) = lr({
        (macron(p)_1 times macron(p)_2, #h(0.3em) mu_1 union mu_2)
        mid(|)
        mat(
          delim: #none, align: #left, row-gap: #0.4em,
          (macron(p)_1, mu_1) in sem(Q_1)\, #h(0.4em) (macron(p)_2, mu_2) in sem(Q_2);
          mu_1 "と" mu_2 "が単一化可能";
        )
      })
  $
]

$macron(p)_1 times macron(p)_2$ は、経路の組を並べるだけである。\
連接と違い、*経路をつなぐ必要がない* (共通する変数で結び付ける)。

== 補足: 辺のない経路の反復 <sec-edgeless>

$collect$ の基本形のままでは、解が*無限個*になりうる。

例: $(x)^(1..infinity)$ は、何回繰り返しても経路が伸びず、リストだけが伸びる。

#modern-table(
  columns: (auto, auto, 1fr),
  align: (center, left, left),
  [回数], [経路], [$x$ の値 (基本形の $collect$)],
  [1], [$pathf(n_1)$], [$lst((pathf(n_1), n_1))$],
  [2], [$pathf(n_1)$], [$lst((pathf(n_1), n_1), (pathf(n_1), n_1))$],
  [3], [$pathf(n_1)$], [$lst((pathf(n_1), n_1), (pathf(n_1), n_1), (pathf(n_1), n_1))$],
  [$dots.v$], [$dots.v$], [$dots.v$],
)

#slide[
  論文では、三つの対処法を挙げている。

  #modern-table(
    columns: (auto, 1fr, 1fr),
    align: (left, left, left),
    inset: (x: 0.9em, y: 0.5em),
    [方法], [内容], [特徴],
    [1. 構文で禁止],
    [辺のない経路にマッチしうる $pi$ は、反復できない],
    [GQL 標準の方法。問題のないパターンも一部禁止する],
    [2. 実行時に除外],
    [すべての $p_i$ が辺を持つときだけ、$collect$ を定義する],
    [$pi$ に解があるのに、$pi^(1..1)$ には解がないことがある],
    [*3. まとめる*],
    [連続する辺のない経路を、先に一つにまとめる],
    [*論文が採用した方法* \ 1 と 2 を含む],
  )
]

#slide[
  *方法 3*: $p_1, dots, p_10$ のうち、$p_3, p_4, p_5, p_7, p_9, p_10$ に辺がないとき

  #let seg(body, filled: true, span: 1) = table.cell(
    colspan: span,
    fill: if filled { box-fill-blue } else { box-fill-gray },
    body,
  )
  #table(
    columns: (auto, 1.7fr, 1.7fr, 1fr, 1fr, 1fr, 1.7fr, 1fr, 1.7fr, 1fr, 1fr),
    stroke: 3pt + white,
    align: center + horizon,
    inset: (x: 0.3em, y: 0.5em),
    [元の区切り],
    seg($p_1$), seg($p_2$),
    seg($p_3$, filled: false), seg($p_4$, filled: false), seg($p_5$, filled: false),
    seg($p_6$),
    seg($p_7$, filled: false),
    seg($p_8$),
    seg($p_9$, filled: false), seg($p_10$, filled: false),
    [新しい区切り],
    seg($p'_1$), seg($p'_2$),
    seg($p'_3$, filled: false, span: 3),
    seg($p'_4$),
    seg($p'_5$, filled: false),
    seg($p'_6$),
    seg($p'_7$, filled: false, span: 2),
  )

  #v(0.3em)

  - 同じ区間の割当ては、単一化して $mu'_k$ にする (できなければ、解にならない)
  - $collect(dots)(x) = lst((p'_1, mu'_1 (x)), dots, (p'_ell, mu'_ell (x)))$
  - $(x)^(1..infinity)$ では、何回繰り返しても $lst((pathf(n_1), n_1))$ だけになる

  #smallnote[注意 8: 片方が $Nothing$ なら値が違ってもよい、という弱い単一化を使うこともできる。]
]
