#import "ucsur.typ": ucsur

#let sentence(sl, m: none, sp: none, shown: none) = {
  let glyphs = if sp == none or sp == "" { ucsur(sl) } else { sp }
  let latin = if shown == none { sl } else { shown }
  [
    #box(width: 100%)[
      #set par(leading: 0.3em)
      #text(
        size: 1.3em,
        font: "nasin-nanpa",
        top-edge: "bounds",
      )[#glyphs]
    ]
    #linebreak()
    #text[#emph[#latin]]
    #linebreak()
    #text[#m]
  ]
}
