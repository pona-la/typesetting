#let list(items) = {
  block(
    // breakable: false,
    spacing: 1em,
    stroke: (
      left: (
        paint: luma(70),
        thickness: 1pt,
        dash: "dotted",
        // dash: "loosely-dotted",
        // cap: "round",
      ),
    ),
    grid(
      columns: 1,
      rows: auto,
      // fill: (x, y) => if calc.even(x + y) { luma(245) } else { white },
      ..items.map(item => {
        box(
          width: 100%,
          inset: (x: 10pt, y: 7pt),
          outset: (x: -0.5pt, y: 0pt),
        )[
          #set text(
            // font: "TeX Gyre Heros",
            // font: "TeX Gyre Schola",
            top-edge: "cap-height",
          )

          #item
        ]
      })
    ),
  )
}
