#import "../diapositives.typ": page, prob, question

#let expect = math.bb("E")
#let Var = math.op("Var")

#let schema(nom, alt, largeur: 640pt) = align(center, image(
  "figures/chapitre-04/" + nom + ".svg",
  width: largeur,
  alt: alt,
))

#let lecture-normale(corriges, titre, demande, figure, alt, calcul) = {
  question(corriges, titre, espace: 140pt)[
    #grid(
      columns: (1.2fr, 1fr),
      column-gutter: 22pt,
      align: horizon,
      [
        Soit $Z tilde.op cal(N)\(0,1\)$.

        #demande
      ],
      image("figures/repere-normale.svg", width: 100%,
        alt: "Courbe de la densité normale centrée réduite à annoter."),
    )
  ][
    #schema(figure, alt, largeur: 360pt)
    #calcul
  ]
}
