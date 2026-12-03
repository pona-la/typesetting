#import "../template.typ": *

#show: template

#heading(outlined: false)[contents]

#set outline.entry(fill: box(
  width: 100%,
  stroke: (
    bottom: (
      paint: luma(70),
      thickness: 1pt,
      dash: "dotted",
    ),
  ),
))

#outline(title: none, depth: 1)
