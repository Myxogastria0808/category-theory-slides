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
- $xi$ が問合せなら、一つの解につき、カンマで結合した*パターンの数だけ*経路がある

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

  $sch(pi)$ は、もう求めた。残りは、$sem(pi)$ の求め方である。\
  これを、式の形ごとに定義していく。
]

// The rest of this chapter copies the definitions from the presenter's notes
// word for word and in the same order, so that the two can be compared.

== 原子パターン (ノード・辺) <sec-atomic>

#copied[
  以降、プロパティグラフ $G = chevron.l N, E_d, E_u, lambda, endpoints, src, tgt, delta chevron.r$ を固定する。

  - 変数 $x$ とラベル $ell$ は、どちらも省略できる。以下の $(x : ell)$ は、$(x)$、$(lab(ell))$、$()$ の場合も含む

  #defbox[ノード：$sem((x : ell)) = {(pathf(n), mu) mid(|) n in N, #h(0.3em) ell in lambda(n) ifell}$]

  - $x$ があるとき $mu = {x |-> n}$、ないとき $mu = nobinding$
]

#slide[
  #copied[
    #defbox(tight(
      grid(
        columns: (auto, 1fr),
        column-gutter: 0.6em,
        row-gutter: 0.35em,
        align: horizon,
        [順向きの辺：],
        $sem(redge(x : ell)) = setof(
          (pathf(u_1, e, u_2), mu'),
          e in E_d\,,
          u_1 = src(e)\, #h(0.3em) u_2 = tgt(e)\,,
          ell in lambda(e) ifell,
        )$,
        [逆向きの辺：],
        $sem(ledge(x : ell)) = setof(
          (pathf(u_2, e, u_1), mu'),
          e in E_d\,,
          u_1 = src(e)\, #h(0.3em) u_2 = tgt(e)\,,
          ell in lambda(e) ifell,
        )$,
        [無向の辺：],
        $sem(uedge(x : ell)) = setof(
          (pathf(u_1, e, u_2), mu'),
          e in E_u\,,
          endpoints(e) = {u_1, u_2}\,,
          ell in lambda(e) ifell,
        )$,
      ),
    ))

    - 辺の3つに共通: $x$ があるとき $mu' = {x |-> e}$、ないとき $mu' = nobinding$
    - 順向きと逆向きの違いは、経路に並べる順番だけ ($u_1$ が始点、$u_2$ が終点なのは同じ)
    - 無向の辺は、$u_1 != u_2$ なら $pathf(u_1, e, u_2)$ と $pathf(u_2, e, u_1)$ の両方を返す。$u_1 = u_2$ なら同じ経路なので1つだけ
  ]
]

== 連接 <sec-concat>

#copied[
  #defbox[
    $
      sem(pi_1 med pi_2) = setof(
        (p_1 dot p_2, #h(0.3em) mu_1 union mu_2),
        (p_i, mu_i) in sem(pi_i) quad (i = 1, 2)\,,
        p_1 "と" p_2 "が連接可能"\,,
        mu_1 "と" mu_2 "が単一化可能",
      )
    $
  ]

  - 両方の解の組み合わせのうち、経路がつながり、割当てをまとめられるものだけが残る
  - $pi_1$ と $pi_2$ に共通する変数は、必ず単一変数 ($Node$ か $Edge$) である (型システムが保証する)
    - つまり、グループ変数や条件付き変数での暗黙の結合は許されない。経路変数は、そもそもパターンの中に現れない
]

#see(<sec-path-concat>, <sec-unify>, <sec-rule-concat>)

#slide[
  #copied[
    例: 辺が $n_1 redge(e_1) n_2$ の1本だけのグラフ (論文にはない補足)

    - $(x) redge(y)$: 1つ目の経路の終点と、2つ目の経路の始点が同じときだけ、つながる
      - 部品 $(x)$ の解は、$(pathf(n_1), {x |-> n_1})$ と $(pathf(n_2), {x |-> n_2})$ の2つ
      - 部品 #whole($redge(y)$) の解は、$(pathf(n_1, e_1, n_2), {y |-> e_1})$ の1つ
      - $pathf(n_1) dot pathf(n_1, e_1, n_2)$: 終点 $n_1$ と始点 $n_1$ が同じなので、つながる
      - $pathf(n_2) dot pathf(n_1, e_1, n_2)$: 終点 $n_2$ と始点 $n_1$ が違うので、つながらない
      - よって、全体の解は $(pathf(n_1, e_1, n_2), {x |-> n_1, #h(0.3em) y |-> e_1})$ の1つだけ
    - $(x) arrow.r (x)$: 経路はつながるが、${x |-> n_1}$ と ${x |-> n_2}$ を単一化できないので、解がない #box[(自己ループだけがマッチする)]
  ]
]

== 和 (「または」のイメージ) <sec-union>

#copied[
  #defbox[
    $
      sem(pi_1 + pi_2) = {(p, #h(0.3em) mu union mu') mid(|) (p, mu) in sem(pi_1) union sem(pi_2)}
    $
  ]

  - 次の2段階で求める
    + 集める: $pi_1$ の解と $pi_2$ の解を、1つの集合にまとめる ($sem(pi_1) union sem(pi_2)$ の $union$ は、集合の和)
    + 補う: 各解に足りない変数があれば、$Nothing$ を入れる ($mu union mu'$ の $union$ は、割当ての単一化)
      - 足りない変数 = 全体に必要な変数 − その解がもつ変数 = $dom(sch(pi_1 + pi_2)) without dom(mu)$
      - $mu'$ $dots.c$ 足りない変数を、すべて $Nothing$ に写す割当て
  - 補う理由: どの解も同じ変数をもつように揃え、スキーマに適合させるため #box[($dom(mu union mu') = dom(sch(pi_1 + pi_2))$)]
]

#see(<sec-conform>, <sec-rule-union>)

#let union-example = [
  例: グラフ #whole($limits(n_1)_(lab(A)) redge(e_1) limits(n_2)_(lab(B))$) #box[(下の $lab(A), lab(B)$ はノードのラベル)] と、#whole(expattern) #box[(論文にはない補足)]
]
#let union-figure(x) = crop(
  read("../assets/GPC_union_example.png", encoding: none),
  x: x,
  y: (0.394, 0.926),
  height: 250pt,
)

#slide[
  #copied(beside(
    [
      #union-example

      - 左 ($pi_1$ の解): 足りない変数がないので $mu' = nobinding$。そのまま残る
    ],
    union-figure((0.0165, 0.4965)),
  ))
]

#slide[
  #copied(beside(
    [
      #union-example

      - 右 ($pi_2$ の解): $y, z$ が足りないので、#whole($mu' = {y |-> Nothing, #h(0.3em) z |-> Nothing}$) #box[で補う]
    ],
    union-figure((0.504, 0.984)),
  ))
]

#slide[
  #copied[
    #union-example

    - 全体に必要な変数は ${x, y, z}$
    - 左の形の解: $mu = {x |-> n_1, #h(0.3em) y |-> e_1, #h(0.3em) z |-> n_2}$。足りない変数はないので、そのまま ($mu' = nobinding$)
      - 結果: $mu union mu' = {x |-> n_1, #h(0.3em) y |-> e_1, #h(0.3em) z |-> n_2}$
    - 右の形の解: $mu = {x |-> n_1}$。$y, z$ が足りないので、$mu' = {y |-> Nothing, #h(0.3em) z |-> Nothing}$ で補う
      - 結果: $mu union mu' = {x |-> n_1, #h(0.3em) y |-> Nothing, #h(0.3em) z |-> Nothing}$
  ]
]

== 条件付け <sec-cond>

#copied[
  #defbox[
    $
      sem(cond(pi, theta)) = {(p, mu) in sem(pi) mid(|) mu tack.rr theta}
    $
  ]

  - $pi$ の解のうち、条件 $theta$ を満たすものだけを残す
  - $mu tack.rr theta$ ($mu$ が $theta$ を満たす) は、次のように帰納的に定義する
    - $mu tack.rr (x.a = c)$ $<==>$ $delta(mu(x), a)$ が定義されていて、$c$ に等しい
    - $mu tack.rr (x.a = y.b)$ $<==>$ $delta(mu(x), a)$ と $delta(mu(y), b)$ が定義されていて、互いに等しい
    - $mu tack.rr (theta_1 and theta_2)$ $<==>$ $mu tack.rr theta_1$ かつ $mu tack.rr theta_2$
    - $mu tack.rr (theta_1 or theta_2)$ $<==>$ $mu tack.rr theta_1$ または $mu tack.rr theta_2$
    - $mu tack.rr (not theta)$ $<==>$ $mu tack.rr.not theta$
  - $delta(mu(x), a)$ は、$x$ が束縛されたノードや辺の、プロパティ $a$ の値
]

== 反復 <sec-repeat>

#copied[
  #defbox[
    $
      sem(pi^(n..m)) = union.big_(i = n)^m sempow(pi, i)
    $
  ]

  - ちょうど $i$ 回繰り返した解 $sempow(pi, i)$ を、$n$ 回から $m$ 回まですべて集める

  #defbox[0回：$sempow(pi, 0) = {(pathf(u), mu) mid(|) u "は" G "のノード"}$]

  - どのノードでも「何もせず、その場にいる」が解になる。各変数の値は、空のリスト $lst()$
]

#slide[
  #copied[
    #defbox(tight[
      $n$回 ($n > 0$)：$sempow(pi, n) = setof(
        (p, mu),
        (p_1, mu_1)\, dots\, (p_n, mu_n) in sem(pi)\,,
        p = p_1 dot dots dot p_n\,,
        mu = collect((p_1, mu_1), dots, (p_n, mu_n)),
      )$
    ])

    - 経路は、連接と同じようにつなぐ
    - 割当ては、$collect$ でリストにする
      - 連接のように単一化しない理由: 同じ変数に、毎回違う値が入ってよいから

    $collect$ の基本形: 変数ごとに、(その回の経路, その回の値) を順番に並べる

    #defbox[
      $
        collect((p_1, mu_1), dots, (p_n, mu_n))(x) = lst((p_1, mu_1 (x)), dots, (p_n, mu_n (x)))
      $
    ]
  ]
]

#let repetition-example = [
  例: グラフ #whole($n_1 redge(e_1) n_2 redge(e_2) n_3$) #box[での、]#whole($(redge(y))^(2..2)$) #box[(論文にはない補足)]
]
#let repetition-figure(x) = crop(
  read("../assets/GPC_repetition_example.png", encoding: none),
  x: x,
  y: (0.312, 0.913),
  height: 250pt,
)

#slide[
  #copied(beside(repetition-example, repetition-figure((0.0165, 0.4965))))
]

#slide[
  #copied(beside(
    [
      #repetition-example

      - 1回目 #whole($(pathf(n_1, e_1, n_2), {y |-> e_1})$) と、2回目 #whole($(pathf(n_2, e_2, n_3), {y |-> e_2})$) #box[をまとめる]
      - 経路: $pathf(n_1, e_1, n_2, e_2, n_3)$
      - $y$ の値: #whole($lst\((pathf(n_1, e_1, n_2), e_1),$) #whole($(pathf(n_2, e_2, n_3), e_2)\)$)
    ],
    repetition-figure((0.504, 0.984)),
  ))
]

== 反復: 辺のない経路 (長さ0) の問題 <sec-edgeless>

#copied[
  基本形のままだと、解が無限個になりうる

  - 例: $(x)^(1..infinity)$ (論文にはない補足)
    - 何回繰り返しても経路は $pathf(n_1)$ のままだが、$x$ のリストは長さ $1, 2, 3, dots$ と伸び、すべて別の解になる
  - 対処法 (論文では3つ挙げている)
    + 辺のない経路にマッチしうる $pi$ の反復を、構文で禁止する (GQL標準の方法)
      - 欠点: 問題のないパターンまで、一部禁止してしまう
    + 実行時に、すべての $p_i$ が辺をもつときだけ $collect$ を定義する
      - 欠点: $pi$ には解があるのに、$pi^(1..1)$ には解がないことがある
    + 連続する辺のない経路を、1つにまとめてからリストにする (論文が提案し、以降で採用する#box[方法)]
      - 辺のない経路がなければ基本形と一致するので、1と2を含んでいる
]

#slide[
  #copied[
    方法3の定義

    - $p_1 dots.c p_n$ を、$p'_1 dots.c p'_ell$ に区切り直す
      - 辺のある経路は、1つだけで1区間にする
      - 連続する辺のない経路は、まとめて1区間にする
    - 例 (論文の Figure 3): $p_1 dots.c p_10$ のうち $p_3, p_4, p_5, p_7, p_9, p_10$ に辺がないとき
      - $p'_1 = p_1, #h(0.3em) p'_2 = p_2, #h(0.3em) p'_3 = p_3 p_4 p_5, #h(0.3em) p'_4 = p_6, #h(0.3em) p'_5 = p_7, #h(0.3em) p'_6 = p_8, #h(0.3em) p'_7 = p_9 p_10$
    - 同じ区間に入った割当ては単一化し、$mu'_k$ とする (単一化できなければ、解にならない)

    #defbox[
      $
        collect((p_1, mu_1), dots, (p_n, mu_n))(x) = lst((p'_1, mu'_1 (x)), dots, (p'_ell, mu'_ell (x)))
      $
    ]

    - 上の $(x)^(1..infinity)$ では、何回繰り返しても1区間になるので、$x$ の値は $lst((pathf(n_1), n_1))$ だけになる
    - 注意 8: 片方の値が $Nothing$ なら一致しなくてもよい、という弱い単一化を使うこともできる
  ]
]

== 問合せ: 制限子 <sec-sem-restrictor>

#copied[
  $pi$ の解のうち、制限を満たす経路だけを残す

  #defbox[
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.6em,
      row-gutter: 1em,
      align: horizon,
      [trail：], $sem(trail pi) = {(p, mu) in sem(pi) mid(|) p "に同じ辺が2回以上現れない"}$,
      [simple：], $sem(simple pi) = {(p, mu) in sem(pi) mid(|) p "に同じノードが2回以上現れない"}$,
    )
  ]
]

#slide[
  #copied[
    #defbox(tight[
      shortest：$sem(shortest xi) = lr({
        (p, mu) in sem(xi) mid(|) len(p) = min setof(
          len(p'),
          (p', mu') in sem(xi)\,,
          src(p') = src(p)\,,
          tgt(p') = tgt(p),
        )
      })$
    ])

    - 始点と終点が同じ経路どうしで比べ、一番短いものだけを残す
      - $p$ $dots.c$ 残すかどうかを調べている経路
      - $p'$ $dots.c$ 比較相手。$xi$ の解のうち、$p$ と始点も終点も同じもの ($p$ 自身も含む)
      - $min{dots}$ $dots.c$ 比較相手の中で一番短い長さ。$len(p)$ がこれと等しければ残す
    - 同じ長さの最短経路が複数あれば、すべて残る
    - $xi$ は、$pi$、$trail pi$、$simple pi$ のいずれか
      - $shortest trail$ は、先に $trail$ で絞り込み、その中で最短のものを選ぶ
  ]
]

#slide[
  #copied[
    例: 次のグラフでの、$shortest med (x : A) scripts(arrow.r)^(1..infinity) (z : B)$ (論文にはない補足。$lab(A), lab(B)$ はノードのラベル)

    #grid(
      columns: (auto, auto),
      column-gutter: 2em,
      align: horizon,
      [グラフ：],
      graph-fig(
        spacing: 5em,
        gnode((0, 0), $n_1$, above: $lab(A)$),
        gnode((1, 0), $n_2$, above: $lab(B)$),
        gnode((2, 0), $n_3$),
        gnode((3, 0), $n_4$, above: $lab(B)$),
        gedge((0, 0), (1, 0), $e_1$),
        gedge((1, 0), (2, 0), $e_2$),
        gedge((2, 0), (3, 0), $e_3$),
        gedge((1, 0), (3, 0), $e_4$, bend: -35deg),
      ),
    )

    - $pathf(n_1, e_1, n_2)$: $n_1$ から $n_2$ への最短 (長さ1) なので、残す
    - $pathf(n_1, e_1, n_2, e_4, n_4)$: $n_1$ から $n_4$ への最短 (長さ2) なので、残す
    - $pathf(n_1, e_1, n_2, e_2, n_3, e_3, n_4)$: $n_1$ から $n_4$ へは長さ2の経路があるので、長さ3のこれは捨てる
    - 全体の最短 (長さ1) だけを残すのではなく、始点と終点の組ごとに選ぶ
  ]
]

== 問合せ: 経路の命名

#copied[
  #defbox[
    $
      sem(x = rho med pi) = {(p, #h(0.3em) mu union {x |-> p}) mid(|) (p, mu) in sem(rho med pi)}
    $
  ]

  - マッチした経路 $p$ そのものを、変数 $x$ の値にする
]

== 問合せ: 結合

#copied[
  #defbox[
    $
      sem(#$Q_1, Q_2$) = setof(
        (macron(p)_1 times macron(p)_2, #h(0.3em) mu_1 union mu_2),
        (macron(p)_i, mu_i) in sem(Q_i) quad (i = 1, 2)\,,
        mu_1 "と" mu_2 "が単一化可能",
      )
    $
  ]

  - $macron(p)_1 = (p_1^1, dots, p_1^k)$ と $macron(p)_2 = (p_2^1, dots, p_2^l)$ に対し、$macron(p)_1 times macron(p)_2 = (p_1^1, dots, p_1^k, p_2^1, dots, p_2^l)$ #box[(経路のタプルを並べるだけ)]
  - 連接との違い: 経路をつなぐ必要がなく、割当てが単一化できればよい
  - 連接と同様に、共通する変数は必ず単一変数である (型システムが保証する)
]
