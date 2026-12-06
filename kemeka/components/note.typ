#import "markup.typ": render-markup

#let note(notes, keywords) = [
  #block(
    sticky: true,
    width: 100%,
    height: 0pt,
    above: 0pt,
    below: 0pt,
    // stroke: (top: luma(70)),
    outset: (left: -0.3em, right: -0.3em),
  )
  #block(
    above: 0pt,
    inset: (
      left: 0.5em,
      right: 0.5em,
      top: 0.4em,
      bottom: 0.4em,
    ),
    outset: (
      left: -0.3em,
      right: -0.3em,
    ),
    [
      #set text(size: 8pt, top-edge: 0.7em,)
      #render-markup(notes, keywords)
    ],
  )
]
