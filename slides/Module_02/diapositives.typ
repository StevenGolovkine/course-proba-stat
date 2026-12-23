#import "../diapositives.typ": page, prob, question
#import "../theme.typ": ulaval-gray

#let expect = math.bb("E")
#let Var = math.op("Var")

#let schema(nom, alt, largeur: 100%) = align(center, image(
  "figures/chapitre-02/" + nom + ".svg",
  width: largeur,
  alt: alt,
))

#let tableau(..cellules) = align(center, table(
  align: center,
  inset: (x: 8pt, y: 5pt),
  stroke: 0.5pt + ulaval-gray.lighten(60%),
  ..cellules,
))
