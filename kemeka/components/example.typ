#import "markup.typ": render-markup

#let render-example(source, keywords) = {
  let example = source.split(" | ")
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
