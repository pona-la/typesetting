// Link to a chapter by its website slug, using its current title and page.
#let chapter-link(url) = context {
  let target = label(url)
  let chapter = query(target).first()
  let page = counter(page).at(chapter.location()).first()

  link(target, [#chapter.body #h(0.5em) #box(width: 1fr, stroke: (
      bottom: (paint: luma(70), thickness: 1pt, dash: "dotted"),
    )) #page])
}
