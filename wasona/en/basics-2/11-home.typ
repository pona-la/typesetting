#import "../../template.typ": *

#show: template

= lesson 11: home <home>

There's a lot of stuff in our homes:

#list((
  word("ilo", m: "tool, like a hammer, fork, phone, app"),
  word("lipu", m: "flat thing for 󱥡 sona, like paper, card, book, website"),
  word("poki", m: "container, like a box, drawer, bottle"),
  word("supa", m: "horizontal surface, like a shelf, desk, couch"),
  word("lupa", m: "an opening, like a door, window, hole"),
  word("len", m: "a cover, like clothes, shoes, blanket"),
))

And here's what we do with them:

#list((
  word("open", m: "to begin, to open, to turn on"),
  word("pini", m: "to end, to close, to turn off"),
  word("jo", m: "to hold, to contain, to include"),
))

Let's practice!

#list((
  sentence("mi open e lupa.", m: "I open the door."),
  sentence("jan li pini e poki moku.", m: "The person closes the fridge."),
  sentence("lipu li lon supa lape.", m: "The book is on the bed."),
  sentence("poki mi li ken jo e len.", m: "My drawer may contain clothes."),
  sentence("ilo mi li wile e wawa.", m: "My phone requires electricity."),
))

== Something

Inside a box, we may find clothes, papers, tools, photos... All sorts of stuff!
How can we talk about it all in general?

#list((
  word("ijo", m: "something, thing, stuff"),
  sentence("poki li jo e ijo.", m: "The box has stuff."),
  sentence(
    "jan li sitelen e ijo suwi.",
    m: "Someone is drawing something cute.",
  ),
  sentence(
    "mi wile toki e ijo kasi.",
    m: "I would like to talk about something related to plants.",
  ),
))

#exercises("11")
