#import "components/sp.typ": *
#import "components/list.typ": *
#import "components/word.typ": *
#import "components/sentence.typ": *
#import "components/exercises.typ": *
#import "components/solutions.typ": *
#import "components/hrule.typ": *
#import "components/bubble.typ": *
#import "components/chapter-link.typ": *

#let template(doc) = [
  #set document(
    title: [Wasona: a crash course in Toki Pona],
    author: "kala Asi and others",
    // description:
    // keywords:
    // date:
  )

  #set page(
    width: 5in,
    height: 8in,
    margin: (
      top: 10mm,
      bottom: 15mm,
      inside: 10mm,
      outside: 10mm,
    ),
  )

  #set par(
    // justify: true,
    justification-limits: (tracking: (min: -0.01em, max: 0.02em)),
  )

  #set page(footer: context {
    if calc.even(counter(page).get().first()) {
      align(left, counter(page).display("1"))
    } else {
      align(right, counter(page).display("1"))
    }
  })

  #set text(
    // font: "Noto Sans",
    // font: "Besley",
    // font: "Marauder* Text",
    // font: "Cormorant Garamond",
    // font: ("Source Serif 4", "nasin-nanpa"),
    // font: ("Libre Baskerville", "nasin-nanpa"),
    font: ("Alegreya", "nasin-nanpa"),
    weight: 250,
    size: 1em,
    // This is the cap-height of teX Gyre Schola, and prevents sitelen pona embeds from messing with the line height
    // It should be checked and changed when the font changes
    top-edge: 0.72em,
  )
  #set par(
    // first-line-indent: (amount: 1em, all: true),
    spacing: 1.5em,
    justify: true,
    leading: 0.7em,
  )
  #set std.list(indent: 1em, marker: (
    box(height: 0.5em, align(horizon, move(dy: 0em, text(size: 1.3em)[•]))),
    [‣],
    [–],
  ))
  #show heading: set text(
    // font: "TeX Gyre Heros",
    // font: "Libertinus Serif",
    // font: "Marauder* Caption",
    weight: 700,
    font: ("Libre Baskerville", "nasin-nanpa"),
    top-edge: "cap-height",
  )
  #show heading.where(level: 1): it => {
    set align(center)
    set text(size: 1.1em)
    set par(leading: 1.1em)
    v(15mm)
    underline(
      extent: 10pt,
      offset: 10pt,
      stroke: 1pt,
      it.body,
    )
    v(5mm)
    // it.body
    // line(length: 100%)
  }
  #show heading.where(level: 2): set text(
    size: 0.95em,
  )
  #show heading: it => if it.level >= 2 {
    set text(tracking: 0.02em);
    block(above: 1.5em, below: 1em, sticky: true, it)
  } else {
    it
  }

  #show strong: set text(weight: 300)
  #show emph: set text(tracking: 0.01em)

  // Website-style links:
  // #show link: set text(
  //   fill: rgb("#d46000"),
  //   weight: "bold",
  // )
  // #show link: it => underline(it)

  #doc
]
