#import "../../template.typ": *

#show: template

= Q: does 'li' mean 'is'? <li-and-is>

When learning a second language, it's natural to try to find analogues between the words you already know and the words you learn. English learners often look at Toki Pona and think '󱤧 li' and 'is' are the same:

#list((
  sentence(
    "waso li pona.",
    m: [The bird #strong[is] good.],
    sp: [󱥴#strong[󱤧]󱥔],
    shown: [waso #strong[li] pona.],
  ),
))

Unfortunately, this is incorrect! They are different words, and they exist for different purposes. Let's talk about why 'is' and 'li' exist.

== Why does 'is' exist? <06-01-li-and-is-why-does-is-exist>

In English, all meaningful words are divided into nouns (like '#emph[person]'), adjectives (like '#emph[good]'), and verbs (like '#emph[eat]'). There are other parts of speech too, but we can ignore them now.

In English, a sentence must have a verb.
- #emph[The person eats.] (✅ there is a verb!)
- #emph[The person good.] (❌ no verb! not allowed!)
- #emph[The person an animal.] (❌ no verb! not allowed!)

So what happens if we want to state a noun or an adjective? Those statements get a linking verb 'is':

- #emph[The person eats.] (✅ there is already a verb! no 'is' necessary!)
- #emph[The person \*]is#strong[ good] (✅ there is a verb!)
- #emph[The person \*]is#strong[ an animal] (✅ there is a verb!)

Also, 'is' is only one of many forms of the verb 'to be': #emph[be, am, is, are, was, were, been, being]. Other forms fulfil the same purpose, but they also carry other information, for example past tense.

== Why does '󱤧 li' exist? <06-01-li-and-is-why-does-li-exist>

#strong[󱤧 li] tells us something is #emph[a statement]:

#list((
  word("jan li moku.", m: [The person eats.]),
  word("jan li pona.", m: [The person is good.]),
  word("jan li soweli.", m: [The person is an animal.]),
))

The opposite of #strong[󱤧 li] is #strong[󱥄 o] — instead of a #emph[statement], it's a #emph[command]:

#list((
  word("jan o moku!", m: [Person, eat!]),
  word("jan o pona!", m: [Person, be good!]),
  word("jan o soweli!", m: [Person, be an animal!]),
))

== Aren't these questions the same thing? <06-01-li-and-is-aren-t-these-questions-the-same-thing>

Nope! "#emph[Is this a verb or a noun/adjective?]" and "#emph[Is this a statement or a command?]" are two questions that exist #emph[independent] of one another! Let's take a closer look at these four sentences:

#list((
  word(
    "jan li moku.",
    m: [The person eats.#linebreak() Statement → 󱤧 li. Verb → no 'to be'.],
  ),
  word(
    "jan li pona.",
    m: [The person is good.#linebreak() Statement → 󱤧 li. Adjective → needs 'to be'.],
  ),
  word(
    "jan o moku!",
    m: [Person, eat!#linebreak() Command → 󱥄 o. Verb → no 'to be'.],
  ),
  word(
    "jan o pona!",
    m: [Person, be good!#linebreak() Command → 󱥄 o. Adjective → needs 'to be'.],
  ),
))

Now you know that a sentence can have 'li' and no 'to be', and it can have 'to be' and no 'li'. So, there is no relation between the two!
