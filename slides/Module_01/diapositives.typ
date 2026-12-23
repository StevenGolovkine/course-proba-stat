#import "../diapositives.typ": page, prob, question

#let schema(nom, alt, largeur: 100%) = align(center, image(
  "figures/chapitre-01/" + nom + ".svg",
  width: largeur,
  alt: alt,
))
