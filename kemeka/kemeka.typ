// Global page and typography settings for the Kemeka typeset.
#import "components/definition.typ": definition
#import "components/header.typ": wordlist-header
#import "components/note.typ": note

#set page(
  width: 5in,
  height: 8in,
  margin: 10mm,
  columns: 2,
)

#set text(
  size: 9.5pt,
  font: "Alegreya",
  top-edge: 0.72em,
)

#set par(
  justify: true,
  justification-limits: (tracking: (min: -0.01em, max: 0.02em))
)

#show strong: set text(weight: 500)
#show emph: set text(tracking: 0.1em)

#set page(header: wordlist-header())

#set par(spacing: .75em, leading: .3em)
#set columns(gutter: 1em)

// The wordlist entry point: load source data and render each keyword and its entries.
#let definitions = csv("data/parsed.csv", row-type: dictionary)
#let notes = csv("data/notes.csv", row-type: dictionary)
#let keywords = definitions.map(def => def.keyword).dedup()

#for word in keywords [
  #let word_defs = definitions.filter(def => def.keyword == word)
  #block(
    sticky: true,
    above: 0.3em,
    below: 0.3em,
    [
      #heading(level: 2,
        [#text(
          size: 11.5pt,
          weight: "bold",
          top-edge: 1.2em,
          [#word]
        )
      ])
      #metadata((keyword: word))<entry>
    ]
  )
  #for def in word_defs [
    #block(
      sticky: false,
      above: 0.35em,
      below: 0.35em,
      [#definition(def.keyword, def.enumeration, def.pos, def.eng, def.tok, def.examples)]
    )
  ]
  #for word_note in notes.filter(n => n.keyword == word) [
    #note(word_note.notes)
  ]
]
