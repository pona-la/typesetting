#import "../../template.typ": *

#show: template

= lesson 20: time <time>

Let's talk about time! You may have noticed I translate the sentences
inconsistently: sometimes they talk about the present, sometimes the past,
sometimes the future. This is because by default, a Toki Pona sentence carries
no time information, so it could be anything! But of course, we can choose to be
more specific, by using words related to time.

Let's learn some of them:

#list((
  word("tenpo", m: "time, moment, situation"),
  word("sike", m: "round, repeating, yearly; circle, ball"),
  word("mun", m: "moon, celestial body"),
  word("suno", m: "sun, daylight; bright"),
  word("sin", m: "new, fresh; again"),
  word("poka", m: "side, vicinity; nearby"),
))

You already know how to talk about location in #emph[space]. Location in
#emph[time] is very similar:

#list((
  word("lon tenpo kama", m: "in the coming time, in the future"),
  word("lon tenpo pini", m: "in the finished time, in the past"),
  word("lon tenpo ni", m: "during this time"),
  sentence(
    "soweli lili mi o kama suli lon tenpo kama!",
    m: "May my little cat grow big in the future!",
  ),
  sentence(
    "ma Loma li ma suli lon tenpo weka.",
    m: "Rome was a large empire long ago.",
  ),
))

Time often serves as a sort of "scene", a "context" for the rest of the speech.
Often, we like to put such context at the beginning of the sentence, like I just
did in this one! Toki Pona has a word that helps with that:

#list((
  word("la", m: "as for ..., speaking of ..., when ..., if ... "),
  word("ken la", m: "perhaps, ..."),
  word("open la", m: "to begin with, ..."),
  word("lipu la", m: "as for the book, ..."),
  word("tenpo la", m: "sometimes, ..."),
  word("tenpo pini la", m: "in the past, ..."),
  word("tenpo suno kama la", m: "the next day, ...; tomorrow, ..."),
  sentence(
    "sin la mi wile toki e ni:",
    m: "Once again, I just want to say that...",
  ),
  sentence("mi pali e ni lon tenpo kama poka.", m: "I will work on this soon."),
))

#strong[󱤡 la] can also be used between two sentences, joining them into one. The
first sentence becomes a condition #emph['if or when ...'], and the second
becomes the result: #emph['then ...'].

#list((
  word("suno li pini.", m: "The sun sets."),
  word("mi lape.", m: "I sleep."),
  sentence("suno li pini la, mi lape.", m: "When the sun sets, I sleep."),
))

#exercises("20")
