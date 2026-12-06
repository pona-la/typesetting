// Global page and typography settings for the Kemeka typeset.
#import "components/entry.typ": render-entry
#import "components/header.typ": wordlist-header

#set page(
  width: 5in,
  height: 8in,
  margin: 10mm,
  columns: 2,
)

#set text(
  size: 9.5pt,
  font: "Alegreya",
  top-edge: 0.85em,
  costs: (runt: 300%),
)

#set par(
  justify: true,
  linebreaks: "optimized",
  // justification-limits: (tracking: (min: -0.01em, max: 0.01em)),
)

#show strong: set text(weight: 350)
#show emph: set text(tracking: 0.01em)

#set page(header: wordlist-header())

#set par(spacing: .75em, leading: .3em)
#set columns(gutter: 1em)

// The wordlist entry point: load source data and render each keyword and its entries.
#let definitions = csv("data/parsed.csv", row-type: dictionary)
#let notes = csv("data/notes.csv", row-type: dictionary)
#let keywords = definitions.map(def => def.keyword).dedup()

#for index in range(26) [
  #let letter = str.from-unicode(65 + index)
  // #if index > 0 { pagebreak() }
  #block(
    sticky: true,
    above: 2.2em,
    below: 1.9em,
    grid(
      columns: (1fr, auto, 1fr),
      column-gutter: 0.6em,
      align: horizon,
      move(dy: 0.15em, line(length: 100%, stroke: (
        paint: luma(70),
        thickness: 1pt,
      ))),
      heading(level: 1, letter),
      move(dy: 0.15em, line(length: 100%, stroke: (
        paint: luma(70),
        thickness: 1pt,
      ))),
    ),
  )
  #for word in keywords.filter(word => (
    word.matches(regex("(?i)^[^A-Za-z]*" + letter)).len() > 0
  )) [
    #let word_defs = definitions.filter(def => def.keyword == word)
    #let word_notes = notes.filter(note => note.keyword == word)
    #render-entry(word, word_defs, word_notes, keywords)
  ]
]
