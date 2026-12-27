#import "../diapositives.typ": page, prob, question
#import "../theme.typ": ulaval-gray, ulaval-gold

#let expect = math.bb("E")
#let Var = math.op("Var")
#let Cov = math.op("Cov")
#let Corr = math.op("Corr")

#let schema(nom, alt, largeur) = image(
  "figures/chapitre-05/" + nom + ".svg", width: largeur, alt: alt,
)

#let tableau(colonnes, ..cellules) = table(
  columns: colonnes,
  align: center + horizon,
  fill: (x, y) => if x == 0 or y == 0 { rgb("#edf0f2") },
  stroke: 0.6pt + ulaval-gray.lighten(55%),
  inset: (x: 5pt, y: 4pt),
  ..cellules,
)

// Les coordonnées du tableau suivent l'ordre (ligne x, colonne y).
#let pannes(totaux: true, selection: ()) = {
  let masses = (
    ([$0.20$], [$0.15$], [$0.05$], [$0$], [$0.40$]),
    ([$0.10$], [$0.10$], [$0.05$], [$0.10$], [$0.35$]),
    ([$0.10$], [$0.05$], [$0.05$], [$0.05$], [$0.25$]),
    ([$0.40$], [$0.30$], [$0.15$], [$0.15$], [$1$]),
  )
  set text(size: 20pt)
  table(
    columns: (1.1fr, 1fr, 1fr, 1fr, 1fr, 1.2fr),
    align: center + horizon,
    stroke: 0.6pt + ulaval-gray.lighten(55%),
    inset: (x: 3pt, y: 4pt),
    fill: (col, ligne) => {
      if (ligne - 1, col - 1) in selection { ulaval-gold.lighten(65%) }
      else if col == 0 or ligne == 0 { rgb("#edf0f2") }
      else if col == 5 or ligne == 4 { rgb("#e1eff4") }
    },
    table.header([$x$ / $y$], [$0$], [$1$], [$2$], [$3$], [Total]),
    ..masses.enumerate().map(((x, rang)) => (
      if x == 3 { [Total] } else { $#x$ },
      ..rang.enumerate().map(((y, masse)) => {
        if totaux or (x < 3 and y < 4) { masse } else { [] }
      }),
    )).flatten(),
  )
}

#let reseaux(texte, totaux: true, selection: ()) = grid(
  columns: (1fr, 385pt),
  column-gutter: 20pt,
  align: horizon,
  texte,
  pannes(totaux: totaux, selection: selection),
)
