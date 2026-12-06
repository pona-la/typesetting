// Port of wasona.com/src/lib/ucsur.ts (2025 dictionary and name alphabet).
// Only the dictionary words are translated directly; every other word becomes
// a cartouche spelled by its letters. Keep the CSV in sync with ucsur.ts.
#let dictionary = {
  let words = (:)
  for row in csv("../ucsur-dictionary.csv") {
    words.insert(row.at(0), row.at(1))
  }
  words
}

#let alphabet = (
  m: "󱤶",
  n: "󱥁",
  p: "󱥔",
  t: "󱥬",
  k: "󱤗",
  s: "󱥣",
  w: "󱥴",
  l: "󱤧",
  j: "󱤑",
  a: "󱤂",
  e: "󱤉",
  i: "󱤍",
  o: "󱥆",
  u: "󱥱",
)

#let encode-name(word) = (
  "󱦐"
    + lower(word)
      .codepoints()
      .map(
        letter => alphabet.at(letter, default: ""),
      )
      .join("")
    + "󱦑"
)

// The website first breaks at punctuation followed by an ASCII space, then
// strips .,!?: and looks up space-delimited words. Literal <br /> also breaks.
#let ucsur(lasina) = {
  let source = lasina
  for mark in (".", "!", "?", ":") {
    source = source.replace(mark + " ", mark + "<br />")
  }

  let result = []
  for (line-number, line) in source.split("<br />").enumerate() {
    if line-number > 0 {
      result += linebreak()
    }
    for mark in (".", ",", "!", "?", ":") {
      line = line.replace(mark, "")
    }
    for word in line.split(" ") {
      let glyph = dictionary.at(word, default: none)
      if glyph == none {
        glyph = encode-name(word)
      }
      result += text(font: "nasin-nanpa", glyph)
    }
  }
  result
}
