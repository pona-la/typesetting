// Replace latin text with sitelen pona (using the correct font)
#let sp(lasina) = {
  // Keep track of the data type so we can return a string or content appropriately
  let type = type(lasina)
  if type == content {
    lasina = lasina.text
  }

  // Lookups are just stored in a csv
  let table = csv("../uscur.csv")
  for row in table {
    lasina = lasina.replace(row.at(0), row.at(1))
  }

  // Return content or string appropriately
  if type == content {
    return text(font: "nasin-nanpa", lasina)
  } else {
    return text(font: "nasin-nanpa", lasina)
  }
}
