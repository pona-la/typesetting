#import "../../template.typ": *

#show: template

= lesson 17: questions <questions>

Questions usually come in two flavours:

+ #emph[yes / no questions]. These are questions that can be answered with yes
  or no, positively or negatively.
+ #emph[open-ended questions]. These are like filling the blanks: who did it?
  did what? to whom? where? why?

== Yes / no questions

=== Question

Remember how in the previous lesson, we've learned to negate a sentence by
finding the first word in the verb? We do something similar to make yes / no
questions. We #emph[double] the first word in the verb, and put an #strong[󱤂
  ala] in between:

#list((
  word("moku ala moku", m: "does ... eat?"),
  sentence("pipi li moku ala moku e len?", m: "Does the moth eat the cloth?"),
  word("pona ala pona", m: "is ... good?"),
  sentence(
    "kalama musi li pona ala pona tawa sina?",
    m: "Is the music good to you? (Do you like the music?)",
  ),
  word("wile ala wile", m: "does ... want to ...?"),
  sentence(
    "sina wile ala wile lape lon supa?",
    m: "Do you want to sleep in the bed?",
  ),
  word("lon ala lon", m: "is ... at ...?"),
  sentence("ona li lon ala lon ma Mewika?", m: "Are they in the US?"),
))

It's a little unusual to an English speaker! But you can see something similar
in #link("https://en.wikipedia.org/wiki/A-not-A_question=A-not-AB_form_4")[Mandarin].

=== Answer

English has a special word for 'yes'. Toki Pona instead does what Finnish,
Mandarin, Latin, and many other languages do: you reply with the verb for 'yes',
and a verb + #strong[󱤂 ala] for 'no'.

#list((
  sentence("sitelen li musi ala musi?", m: "Is the video fun?"),
  word("musi.", m: "fun. (= It is.)"),
  word("musi ala.", m: "not fun. (= It's not.)"),
))

The #strong[V ala V] pattern is very common! But there's another one:

#list((
  word("seme", m: "what? which?"),
  word("anu", m: "or"),
  word("anu seme", m: "... right? isn't it? or what?"),
))

You can add #strong[󱤇󱥙 anu seme] at the end of any statement to make it a
question:

#list((
  sentence("sitelen li musi anu seme?", m: "The video is fun, right?"),
))

You can answer it with #strong[󱤻 musi] or #strong[󱤻󱤂 musi ala], just like a
normal yes / no question! But the vibe is slightly different. If you use
#strong[󱤇󱥙 anu seme], it's more likely that you expect the other person to agree
with you.

== Open-ended questions

So we just learned that #strong[󱥙 seme] means 'what?', and it's the most
important part of #emph[open-ended questions]! #strong[󱥙 seme] is like a blank
space in the sentence that you want the other person to fill in with their
information:

#list((
  sentence(
    "waso li lon seme?",
    m: "Where is the bird? (lit. 'The bird is at what?')",
  ),
  sentence("waso li lon tomo.", m: "The bird is at home."),
  sentence(
    "soweli li utala e jan seme?",
    m: "Who did the animal attack? (lit. 'The animal attacked which person?')",
  ),
  sentence("soweli li utala e jan Ema.", m: "The animal attacked Emma."),
))

The question and answer look exactly the same, except the answer appears in
place of #strong[󱥙 seme]. Everything else in the sentence stays in the same
order! This is unlike English, where question words (wh-words) move themselves
first in the sentence.

Protip: if you're ever not sure how to use #strong[󱥙 seme], imagine with a
possible reply first, and then replace the answer in that reply with #strong[󱥙
  seme]. Convenient!

#list((
  sentence(
    "kiwen li ken kama ko.",
    m: "Rock can turn into sand.",
    sp: "󱤛󱤧󱤘󱤖󱤜",
    shown: [kiwen li ken kama #underline[ko].],
  ),
  sentence(
    "kiwen li ken kama seme?",
    m: "What can rock turn into?",
    sp: "󱤛󱤧󱤘󱤖󱥙",
    shown: [kiwen li ken kama #underline[seme]?],
  ),
))

== See also
- #chapter-link("doing")

#exercises("17")
