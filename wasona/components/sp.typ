#import "ucsur.typ": ucsur

// Replace latin text with sitelen pona (using the correct font)
#let sp(lasina) = {
  if type(lasina) == content {
    lasina = lasina.text
  }

  ucsur(lasina)
}
