#let word(sp, sl, m) = {
  if sp == "" { sp = encode(sl) }
  grid(
    columns: (auto, 1fr),
    rows: auto,
    column-gutter: 10pt,
    align: (left, left),

    text(
      size: 1.8em,
      font: "nasin-nanpa",
    )[#sp],

    block[
      #text[#emph[#sl]]
      #linebreak()
      #text(m)
    ],
  )
}
