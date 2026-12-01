#import "../../template.typ": *

#show: template

= Q: in sitelen pona, names look long. How can I make them shorter?

#emph[sitelen pona] names can be quite long:

#list((
  more-sentence("lipu Wikipesija", m: [Wikipedia]),
  more-sentence("ma Antasika", m: [Antarctica]),
  more-sentence("ma Kolonpija", m: [Colombia]),
))

People have come up with three notable systems to make names easier to read and write.

== 1. dot system: 󱤿󱥠󱤕 <07-02-simpler-cartouches-1-dot-system>

The dot system, or #emph[nasin sitelen kalama], was created by jan Pumiko in 2022. 40–60% of Toki Pona speakers say they use it, or use it in some situations. In #emph[nasin sitelen kalama], you split up a word into #emph[morae]: chunks that are like a syllable, but smaller. One mora is either consonant+vowel, or the -n after a vowel:

- to-ki
- ja-n
- a-n-pa
- si-n-pi-n

By adding middle-dots after a character, you increase how many morae should be pronounced in the name:

#list((
  more-word("A", glyphs: "󱦐󱤅󱦑"),
  more-word("An", glyphs: "󱦐󱤅󱦜󱦑"),
  more-word("Anpa", glyphs: "󱦐󱤅󱦜󱦜󱦑"),
  more-word("S", glyphs: "󱦐󱥟󱦑"),
  more-word("Si", glyphs: "󱦐󱥟󱦜󱦑"),
  more-word("Sin", glyphs: "󱦐󱥟󱦜󱦜󱦑"),
  more-word("Sinpi", glyphs: "󱦐󱥟󱦜󱦜󱦜󱦑"),
  more-word("Sinpin", glyphs: "󱦐󱥟󱦜󱦜󱦜󱦜󱦑"),
))

(You might notice a funny quirk of this system: #strong[󱦐󱤅󱦑] makes up a full mora, so adding a dot adds the next mora, which is #strong[-n]. But #strong[󱦐󱥟󱦑] is not a full mora, so adding a dot only completes the first mora, which is #strong[si].)

You can also use a colon to mean the entire word should be pronounced:

#list((
  more-word("Anpa", glyphs: "󱦐󱤅󱦝󱦑"),
  more-word("Sinpin", glyphs: "󱦐󱥟󱦝󱦑"),
))

Put several characters together in a cartouche, and you can write a name:

#list((
  more-sentence("ma Sonko", glyphs: "󱤰󱦐󱥡󱦜󱤿󱤜󱦜󱦑"),
  more-sentence("ma Antasika", glyphs: "󱤰󱦐󱤅󱦜󱥩󱦜󱥜󱦜󱤔󱦜󱦑"),
  more-sentence("ma Kolonpija", glyphs: "󱤰󱦐󱤜󱦝󱤬󱦝󱥍󱦝󱤑󱦜󱦑"),
))

- 🎉 you use fewer word characters to write one name!
- 🙁 the cartouche is still quite long.

== 2. tally system: 󱤿󱥠󱤕󱥍󱤩󱤨 <07-02-simpler-cartouches-2-tally-system>

The tally system was created by Sonja Lang in 2024 for use in official letters and books, where narrow pages require shorter names. In it, every character in the cartouche gets a tally mark below. You use one tally mark for every sound or letter you want to pronounce:



#list((
  more-sentence("ma Sonko", glyphs: "󱤰󱦐󱥡󱧾󱤜󱧽󱦑"),
  more-sentence("ma Antasika", glyphs: "󱤰󱦐󱤅󱧽󱥩󱧽󱥜󱧽󱤔󱧽󱦑"),
  more-sentence("ma Kolonpija", glyphs: "󱤰󱦐󱤜󱧽󱤬󱧾󱥍󱧽󱤑󱧽󱦑"),
))

== 3. initial system <07-02-simpler-cartouches-3-initial-system>

This method was first shown by DavidAR in 2019, and was tried by Sonja Lang in #emph[lipu su]: "The Wonderful Wizard of Oz (Toki Pona edition)". At first, you introduce a person, language, or place with its full name:

#list((
  more-sentence("jan Towasi", m: [Dorothy], glyphs: "󱤑󱦐󱥭󱥅󱥷󱤃󱥦󱤌󱦑"),
))

But in following sentences, you abbreviate the name to just the first character:

#list((
  more-sentence("jan T.", m: [Dorothy], glyphs: "󱤑󱦐󱥭󱦑"),
))
