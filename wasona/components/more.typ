#import "sp.typ": sp
#import "word.typ": word
#import "sentence.typ": sentence

// The MDX examples allow omitted sitelen pona and translations.
#let more-word(sl, m: none, glyphs: none, shown: none) = {
  word(if glyphs == none { sp(sl) } else { glyphs }, if shown == none { sl } else { shown }, if m == none { [] } else { m })
}

#let more-sentence(sl, m: none, glyphs: none, shown: none) = {
  sentence(if glyphs == none { sp(sl) } else { glyphs }, if shown == none { sl } else { shown }, if m == none { [] } else { m })
}
