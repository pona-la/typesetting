#import "ucsur.typ": ucsur

#let word(sl, m: none, sp: none, shown: none) = {
  let glyphs = if sp == none or sp == "" { ucsur(sl) } else { sp }
  let latin = if shown == none { sl } else { shown }
  grid(
    columns: (auto, 1fr),
    rows: auto,
    column-gutter: 10pt,
    align: (left, left),

    text(
      size: 1.8em,
      font: "nasin-nanpa",
    )[
      #set par(leading: 0.3em)
      #glyphs
    ],

    block[
      #text[#emph[#latin]]
      #linebreak()
      #text(if m == none { [] } else { m })
    ],
  )
}
