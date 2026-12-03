#import "../../template.typ": *

#show: template

= Q: how can I type sitelen pona? <fonts>

#emph[sitelen pona] is really cool! But it is not yet in Unicode. Most fonts only care about characters that Unicode defines. This means that fonts on your device probably don't know anything about sitelen pona.

To fix that, you can install a sitelen pona font! There is more than a #link("https://linku.la/fonts/")[hundred] to choose from, so let me highlight a few:

- #link("https://raw.githubusercontent.com/lipu-linku/ijo/main/nasinsitelen/nasin-nanpa.otf")[nasin nanpa] by jan Itan is the font we're using on this website. It has quite a rigid, geometric design.
  #image("../../assets/font-examples/nasin-nanpa.svg", width: 225pt)
- #link("https://raw.githubusercontent.com/lipu-linku/ijo/main/nasinsitelen/sitelenselikiwenasuki.ttf")[sitelen seli kiwen] by jan Lepeka is a more playful, handwritten design.
  #image("../../assets/font-examples/sitelen-seli-kiwen.svg", width: 225pt)
- #link("https://raw.githubusercontent.com/lipu-linku/ijo/main/nasinsitelen/nasin-sitelen-pu-mono.otf")[nasin sitelen pu mono] is another handwritten design. It uses Sonja Lang's handwriting from her 2014 book, plus some newer characters drawn by jan Pensa.
  #image("../../assets/font-examples/nasin-sitelen-pu-mono.svg", width: 225pt)

You should also know a font of great historic significance:

- #link("https://raw.githubusercontent.com/lipu-linku/ijo/main/nasinsitelen/linja-pona.otf")[linja pona] by jan Same. It was made in 2016–2021, and it was the first popular sitelen pona font. It has a slightly non-standard design that looks much wider and more square than most fonts today. While linja pona was popular, #emph[sitelen pona] gained several new glyphs, like #strong[󱦀 kijetesantakalu] and #strong[󱥽 monsuta].
  #image("../../assets/font-examples/linja-pona.svg", width: 225pt)

#strong[On Discord], we have a bot, ilo Linku, that can draw text in any sitelen pona font onto an image! This way you can chat in sitelen pona without installing anything.\
#strong[On desktop], you can download one of the fonts above, and click on it. Then your system will try to install it.\
#strong[On mobile], installing fonts is quite difficult. You might want to talk to someone with technical knowledge.

== Technical details: ascii vs ucsur fonts <02-01-fonts-technical-details-ascii-vs-ucsur-fonts>

There are two main approaches to making a sitelen pona font, which we call #strong[ascii fonts] and #strong[ucsur fonts].

In #strong[ascii fonts], you type Latin characters, and they get scooped up by the font, and automatically converted to sitelen pona characters while being drawn.

- 🎉 very intuitive to use!
- 🙁 a lot of work to make.
- 🙁 this is not how other writing systems work on computers.

In #strong[ucsur fonts], instead of typing Latin characters, you type characters from #emph[a different part of Unicode]. Unicode intentionally left this part blank, so that other people can use it for #link("https://en.wikipedia.org/wiki/Private_Use_Areas")[their own private purposes]. So a different organisation, #link("https://www.kreativekorp.com/ucsur/")[UCSUR], decided this part now holds sitelen pona.

- 🎉 this is how other writing systems work!
- 🎉 less work to make!
- 🙁 harder to use: you need to install an input method similar to the ones that exist for Hanzi, or make a keyboard layout.
