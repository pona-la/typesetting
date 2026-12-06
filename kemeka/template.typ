#import "components/header.typ": wordlist-header

#let template(doc) = [
  #set page(
    width: 5in,
    height: 8in,
    margin: (
      top: 15mm,
      bottom: 10mm,
      inside: 10mm,
      outside: 10mm,
    ),
    columns: 2,
  )

  #set text(
    size: 9.5pt,
    font: "Alegreya",
    top-edge: 0.85em,
    costs: (runt: 300%),
  )

  #set par(
    justify: true,
    linebreaks: "optimized",
    // justification-limits: (tracking: (min: -0.01em, max: 0.01em)),
  )

  #show strong: set text(weight: 350)
  #show emph: set text(tracking: 0.01em)
  #show heading.where(level: 1): set text(size: 1.7em)

  #set page(header: wordlist-header())

  #set par(spacing: .75em, leading: .3em)
  #set columns(gutter: 1em)

  #doc
]
