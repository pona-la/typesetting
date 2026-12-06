#let wordlist-header() = context {
  let entries = query(<entry>).filter(e => here().page() == e.location().page())

  set text(size: 13pt, weight: "bold")

  grid(
    inset: 0.2em,
    // stroke: (bottom: stroke(black)),
    columns: (3fr, 1fr, 3fr),
    [
      #set align(left)
      #entries.first(default: (value: (keyword: ""))).value.keyword
    ],
    [
      #set align(center)
      #counter(page).display("1")
    ],
    [
      #set align(right)
      #entries.last(default: (value: (keyword: ""))).value.keyword
    ],
  )
}
