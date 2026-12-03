#import "../../template.typ": *

#show: template

= Q: in sitelen pona, names look long. How can I make them shorter? <simpler-cartouches>

#emph[sitelen pona] names can be quite long:

#list((
  sentence("lipu Wikipesija", m: [Wikipedia]),
  sentence("ma Antasika", m: [Antarctica]),
  sentence("ma Kolonpija", m: [Colombia]),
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
  word("A", sp: "󱦐󱤅󱦑"),
  word("An", sp: "󱦐󱤅󱦜󱦑"),
  word("Anpa", sp: "󱦐󱤅󱦜󱦜󱦑"),
  word("S", sp: "󱦐󱥟󱦑"),
  word("Si", sp: "󱦐󱥟󱦜󱦑"),
  word("Sin", sp: "󱦐󱥟󱦜󱦜󱦑"),
  word("Sinpi", sp: "󱦐󱥟󱦜󱦜󱦜󱦑"),
  word("Sinpin", sp: "󱦐󱥟󱦜󱦜󱦜󱦜󱦑"),
))

(You might notice a funny quirk of this system: #strong[󱦐󱤅󱦑] makes up a full mora, so adding a dot adds the next mora, which is #strong[-n]. But #strong[󱦐󱥟󱦑] is not a full mora, so adding a dot only completes the first mora, which is #strong[si].)

You can also use a colon to mean the entire word should be pronounced:

#list((
  word("Anpa", sp: "󱦐󱤅󱦝󱦑"),
  word("Sinpin", sp: "󱦐󱥟󱦝󱦑"),
))

Put several characters together in a cartouche, and you can write a name:

#list((
  sentence("ma Sonko", sp: "󱤰󱦐󱥡󱦜󱤿󱤜󱦜󱦑"),
  sentence("ma Antasika", sp: "󱤰󱦐󱤅󱦜󱥩󱦜󱥜󱦜󱤔󱦜󱦑"),
  sentence("ma Kolonpija", sp: "󱤰󱦐󱤜󱦝󱤬󱦝󱥍󱦝󱤑󱦜󱦑"),
))

- 🎉 you use fewer word characters to write one name!
- 🙁 the cartouche is still quite long.

== 2. tally system: 󱤿󱥠󱤕󱥍󱤩󱤨 <07-02-simpler-cartouches-2-tally-system>

The tally system was created by Sonja Lang in 2024 for use in official letters and books, where narrow pages require shorter names. In it, every character in the cartouche gets a tally mark below. You use one tally mark for every sound or letter you want to pronounce:

#list((
  sentence("ma Sonko", sp: "󱤰󱦐󱥡󱧾󱤜󱧽󱦑"),
  sentence("ma Antasika", sp: "󱤰󱦐󱤅󱧽󱥩󱧽󱥜󱧽󱤔󱧽󱦑"),
  sentence("ma Kolonpija", sp: "󱤰󱦐󱤜󱧽󱤬󱧾󱥍󱧽󱤑󱧽󱦑"),
))

== 3. initial system <07-02-simpler-cartouches-3-initial-system>

This method was first shown by DavidAR in 2019, and was tried by Sonja Lang in #emph[lipu su]: "The Wonderful Wizard of Oz (Toki Pona edition)". At first, you introduce a person, language, or place with its full name:

#list((
  sentence("jan Towasi", m: [Dorothy], sp: "󱤑󱦐󱥭󱥅󱥷󱤃󱥦󱤌󱦑"),
))

But in following sentences, you abbreviate the name to just the first character:

#list((
  sentence("jan T.", m: [Dorothy], sp: "󱤑󱦐󱥭󱦑"),
))
