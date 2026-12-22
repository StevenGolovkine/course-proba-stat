#import "../theme.typ": slide, ulaval-gray

#let prob = math.bb("P")

#let page(titre, corps) = slide(title: titre, align: top)[
  #set text(size: 23pt)
  #v(8pt)
  #corps
]

#let schema(nom, alt, largeur: 100%) = align(center, image(
  "figures/chapitre-01/" + nom + ".svg",
  width: largeur,
  alt: alt,
))

#let question(corriges, titre, enonce, correction, type: [Exemple], espace: 150pt) = {
  page([#type · #titre])[
    #enonce
    #v(12pt)
    #block(
      width: 100%,
      height: espace,
      stroke: (top: 0.6pt + ulaval-gray.lighten(75%)),
    )[]
  ]
  if corriges {
    page([Corrigé · #titre], correction)
  }
}
