#let note(notes) = block(
  stroke: (top: stroke(black)),
  inset: (
    left: 0.5em,
    right: 0.5em,
    top: 0.4em,
    bottom: 0.4em
  ),
  outset: (
    left: -0.3em,
    right: -0.3em
  ),
  [
    #set text(size: 8pt)
    #show "*": ""
    #show regex("\\*.*\\*"): set text(style: "italic")
    #show "**": ""
    #show regex("\\*\\*.*\\*\\*"): set text(weight: "bold")
    #notes
  ]
)
