// The words in the figures. `figures.typ` draws with the dictionary that it is
// given: `en` for this deck, `ja` for its translation in `ja/`

#let en = (
  // the variables of the query, and the names in the graph
  vars: ([user], [follows], [company]),
  alice: [Alice],
  bob: [Bob],
  carol: [Carol],
  employer: [Northwind],
  works-at: [works at],
  // the central picture
  types: [Types],
  answer: [Answer],
  one-user: [one user],
  follow-list: [group of follows],
  company-or-none: [company, if any],
  nothing: [none],
  // the query
  repeat: [one or more times],
  either: [or],
  // the social network
  follow: [follows],
  name: [name],
  user-label: [User],
  company-label: [Company],
  single: [one edge to compare],
  several: [unclear which to compare],
  compare: [compare],
  year-1: ([year], [2024]),
  year-2: ([year], [2023]),
  year-3: ([year], [2022]),
  age-alice: ([age], [21]),
  age-bob: ([age], [25]),
  age-carol: ([age], [20]),
  city-employer: ([city], [Tokyo]),
)

#let ja = (
  // the variables of the query, and the names in the graph
  vars: ([ユーザー], [フォロー], [会社]),
  alice: [アリス],
  bob: [ボブ],
  carol: [キャロル],
  employer: [Northwind],
  works-at: [勤務先],
  // the query
  repeat: [1 回以上、繰り返す],
  either: [または],
  // the social network
  follow: [フォロー],
  name: [名前],
  user-label: [ユーザー],
  company-label: [会社],
  single: [比較対象は、一つ],
  several: [比較対象がどれか、わからない],
  compare: [比較],
  year-1: ([年], [2024]),
  year-2: ([年], [2023]),
  year-3: ([年], [2022]),
  age-alice: ([年齢], [21]),
  age-bob: ([年齢], [25]),
  age-carol: ([年齢], [20]),
  city-employer: ([場所], [東京]),
  // the central picture
  types: [型],
  answer: [解],
  one-user: [一人のユーザー],
  follow-list: [フォローの集まり],
  company-or-none: [会社か、なし],
  nothing: [なし],
)
