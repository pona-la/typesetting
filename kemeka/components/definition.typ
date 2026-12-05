#let definition(keyword, enumeration, pos, eng, tok, examples) = [
  #let example_list = {examples.split("\n")}

  #let num = []
  #if enumeration != "" [
    #{num = [*#enumeration.*]}
  ]

  #show "*": ""
  #show regex("\\*.*\\*"): set text(style: "italic")
  #show "**": ""
  #show regex("\\*\\*.*\\*\\*"): set text(weight: "bold")
  #block(
    breakable: false,
    [#num #eng #sym.circle.filled *#tok*]
  )
  #{
    for example in example_list {
      let example = example.split(" | ")
      block(
        breakable: false,
        stroke: (left: stroke(black)),
        inset: (
          left: 0.3em,
          top: 0.1em,
          bottom: 0.1em,
          right: 0.6em
        ),
        above: 0.25em,
        below: 0.25em,
        [
          _#example.at(0)_\
          #example.at(1)
        ]
      )
    }
  }
]
