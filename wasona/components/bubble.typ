#let bubble_color = rgb("#f4cbaa")

#let bubble(alignment, content) = [
  #let radius = (rest: 0.5em)
  #if alignment == right {
    radius.insert("bottom-right", 0em)
  } else {
    radius.insert("bottom-left", 0em)
  }

  #align(alignment)[#box(
    // fill: bubble_color,
    stroke: (paint: luma(85), thickness: 0.5pt),
    outset: 0.4em,
    radius: radius,
  )[
    #content
  ]]
]
