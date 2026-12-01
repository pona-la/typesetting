#import "ucsur.typ": ucsur

#let sentence(sl, m: none, sp: none, shown: none) = {
  let glyphs = if sp == none or sp == "" { ucsur(sl) } else { sp }
  let latin = if shown == none { sl } else { shown }
  [
    #text(size: 1.6em, font: "nasin-nanpa")[#glyphs]
    #linebreak()
    #text[#emph[#latin]]
    #linebreak()
    #text[#m]
  ]
}
