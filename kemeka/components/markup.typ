// Render the small amount of Markdown used by the CSV data as Typst content.
#let render-markup(source, keywords) = {
  let pattern = regex(
    "\\[[^\\]]+\\]\\([^)]+\\)|\\*\\*[^*]+\\*\\*|\\*[^*]+\\*|\\[[^\\]]+\\]",
  )
  let result = ()
  let offset = 0

  for match in source.matches(pattern) {
    result.push(source.slice(offset, match.start))
    let token = match.text
    if token.starts-with("[") {
      let close = token.position("]")
      let word = token.slice(1, close)
      if token.slice(close + 1).starts-with("(") {
        result.push(link(token.slice(close + 2, -1), word))
      } else if keywords.contains(word) {
        result.push(link(label(word), smallcaps(word)))
      } else {
        result.push(smallcaps(word))
      }
    } else if token.starts-with("**") {
      result.push(strong(token.slice(2, -2)))
    } else {
      result.push(emph(token.slice(1, -1)))
    }
    offset = match.end
  }

  result.push(source.slice(offset))
  result.join()
}
