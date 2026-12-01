#import "ucsur.typ": ucsur

#let word(sl, m: none, sp: none, shown: none) = {
  let has_glyphs = if sp == none { sl.trim() != "" } else if type(sp) == str {
    sp.trim() != ""
  } else {
    sp != []
  }
  let glyphs = if sp == none and has_glyphs { ucsur(sl) } else { sp }
  let latin = if shown == none { sl } else { shown }
  let definition = block[
    #text[#emph[#latin]]
    #linebreak()
    #text(if m == none { [] } else { m })
  ]

  if not has_glyphs { return definition }

  grid(
    columns: (auto, 1fr),
    rows: auto,
    column-gutter: 10pt,
    align: (left, left),

    pad(left: 2pt, text(
      size: 1.8em,
      font: "nasin-nanpa",
    )[
      #set par(leading: 0.3em)
      #glyphs
    ]),

    definition,
  )
}
