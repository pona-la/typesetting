#import "template.typ": template
#import "components/entry.typ": render-entry

#show: template

// The wordlist entry point: load source data and render each keyword and its entries.
#let definitions = csv("data/parsed.csv", row-type: dictionary)
#let notes = csv("data/notes.csv", row-type: dictionary)
#let keywords = definitions.map(def => def.keyword).dedup()

#for index in range(26) [
  #let letter = str.from-unicode(65 + index)
  #let letter-words = keywords.filter(word => (
    word.matches(regex("(?i)^[^A-Za-z]*" + letter)).len() > 0
  ))
  #if letter-words.len() > 0 [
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
    #for (word-index, word) in letter-words.enumerate() [
      #if word-index > 0 { v(1.2em, weak: true) }
      #let word_defs = definitions.filter(def => def.keyword == word)
      #let word_notes = notes.filter(note => note.keyword == word)
      #render-entry(word, word_defs, word_notes, keywords)
    ]
  ]
]
