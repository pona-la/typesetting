#import "definition.typ": definition
#import "note.typ": note

#let render-entry(word, definitions, notes, keywords) = block(below: 0.8em)[
  #let word_defs = definitions.filter(def => def.keyword == word)
  #v(0.3em, weak: true)
  #block(
    sticky: true,
    above: 0pt,
    below: 0.3em,
    [
      #heading(level: 2, [#text(
          size: 11.5pt,
          weight: "bold",
          // top-edge: 1.3em,
          [#word],
        )
      ])#label(word)
      #metadata((keyword: word))<entry>
    ],
  )
  #for def in word_defs [
    #block(
      sticky: false,
      above: 0.35em,
      below: 0.35em,
      [#definition(
        def.keyword,
        def.enumeration,
        def.pos,
        def.eng,
        def.tok,
        def.examples,
        keywords,
      )],
    )
  ]
  #for word_note in notes.filter(n => n.keyword == word) [
    #note(word_note.notes, keywords)
  ]
]
