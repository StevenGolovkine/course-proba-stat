#import "../diapositives.typ": page, prob, question

#let expect = math.bb("E")
#let Var = math.op("Var")

#let schema(nom, alt) = align(center, image(
  "figures/chapitre-03/" + nom + ".svg",
  width: 660pt,
  alt: alt,
))
