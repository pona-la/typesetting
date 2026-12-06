#import "../../template.typ": *

#show: template

= Q: isn't 'jan li toki Inli' a bit strange? <named-verbs>

You may have noticed sentences like:

#list((
  sentence("jan li toki Inli.", m: [The person speaks English.]),
  sentence("jan li musi Manka.", m: [The person plays Minecraft.]),
))

But in English, these sentences are Subject-Verb-Object. #emph['English'] and #emph['Minecraft'] would be the object of the sentence. But there's no object in Toki Pona — you can tell that, because there's no #strong[󱤉 e]. How does it work, then?

Well, the translation is a bit misleading. Here's what it means more literally:

#list((
  sentence("jan li toki Inli.", m: [The person speaks English-ly.]),
  sentence("jan li musi Manka.", m: [The person plays Minecraft-ly.]),
))

We've already talked about how #emph[adjectives] and #emph[adverbs] are the same thing in Toki Pona, and names are adjectives. So logically, they can be adverbs, too! It's grammatically similar to sentences like:

#list((
  sentence("jan li toki suwi.", m: [The person speaks adorably.]),
  sentence("jan li musi pona.", m: [The person plays well.]),
))

== Are there alternatives? <08-02-named-verbs-are-there-alternatives>

Yes! In fact, this style with names as adverbs is relatively recent in popularity. The older style looks like this:

#list((
  sentence("jan li toki lon toki Inli.", m: [The person speaks in English.]),
  sentence(
    "jan li toki kepeken toki Inli.",
    m: [The person speaks by means of English.],
  ),
  sentence(
    "jan li musi lon musi Manka.",
    m: [The person has fun in Minecraft.],
  ),
  sentence(
    "jan li musi kepeken musi Manka.",
    m: [The person has fun by means of Minecraft.],
  ),
))

== Can I say 'toki e toki ...' or 'musi e musi ...'? <08-02-named-verbs-can-i-say-toki-e-toki-or-musi-e-musi>

This was relatively common in the past! But nowadays, the meaning might be understood a bit different from what you want:

#list((
  sentence(
    "jan li toki e toki Inli.",
    m: [The person speaks about English.#linebreak() (makes sense, but in a different situation)],
  ),
  sentence(
    "jan li musi e musi Manka.",
    m: [The person entertains Minecraft. (???)],
  ),
))
