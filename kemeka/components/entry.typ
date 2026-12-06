#import "definition.typ": definition
#import "note.typ": note

#let render-entry(word, word_defs, word_notes, keywords) = block(below: 0pt)[
  #v(0.3em, weak: true)
  #block(
    sticky: true,
    above: 0pt,
    below: 0.3em,
    [
      #heading(level: 2, [#text(
          size: 11.5pt,
          weight: "bold",
          top-edge: "x-height",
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
        def.enumeration,
        def.eng,
        def.tok,
        def.examples,
        keywords,
      )],
    )
  ]
  #for word_note in word_notes [
    #note(word_note.notes, keywords)
  ]
]
