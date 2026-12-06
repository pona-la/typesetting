#import "markup.typ": render-markup

#let interpunct-radius = 0.12em
#let interpunct = box(width: 0.45em, height: 0pt, baseline: 0pt, align(
  center,
  move(
    dy: -0.4em,
    circle(
      radius: interpunct-radius,
      fill: black,
    ),
  ),
))

#let definition(keyword, enumeration, pos, eng, tok, examples, keywords) = [
  #let example_list = { examples.split("\n") }

  #let num = []
  #if enumeration != "" [
    #{ num = [*#enumeration.*] }
  ]

  #block(
    breakable: false,
    below: 0.5em,
    [#num #render-markup(eng, keywords) #interpunct #emph(render-markup(
        tok,
        keywords,
      ))],
  )
  #{
    for example in example_list {
      let example = example.split(" | ")
      block(
        breakable: false,
        stroke: (left: (paint: luma(100), thickness: 1pt)),
        inset: (
          left: 0.5em,
          top: -0.2em,
          bottom: 0.15em,
        ),
        above: 0.4em,
        below: 0.4em,
        [
          #emph(render-markup(example.at(0), keywords))\
          #render-markup(example.at(1), keywords)
        ],
      )
    }
  }
]
