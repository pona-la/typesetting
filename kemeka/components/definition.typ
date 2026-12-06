#import "example.typ": render-example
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

#let definition(enumeration, eng, tok, examples, keywords) = [
  #let num = []
  #if enumeration != "" [
    #{ num = [*#enumeration.*] }
  ]

  #block(
    breakable: false,
    sticky: true,
    below: 0.5em,
    [#num #render-markup(eng, keywords) #interpunct #emph(render-markup(
        tok,
        keywords,
      ))],
  )
  #{
    for source in examples.split("\n") {
      render-example(source, keywords)
    }
  }
]
