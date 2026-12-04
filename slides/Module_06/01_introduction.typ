#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 1
#title-slide(extra: [Département de mathématiques et de statistique])

// PDF d’origine, p. 2
#divider[Introduction]

// PDF d’origine, p. 3
#course-page([Jeu de données statistique])[
Un jeu de données est habituellement constitué de \ plusieurs observations de plusieurs variables.

Exemple d'informations recueillies lors d'un processus de production :

#figure(
  align(center)[#table(
    columns: 5,
    align: (center,center,center,center,center,),
    table.header([Lot], [Luminosité ($l u x$)], [Catalyseur], [Vitesse du mélangeur], [Température ($""^compose$C)],),
    table.hline(),
    [1], [12,0], [Oui], [Basse], [17],
    [2], [13,5], [Non], [Moyenne], [15],
    [3], [11,5], [Non], [Haute], [14],
    [4], [13,0], [Oui], [Moyenne], [18],
    [5], [14,0], [Non], [Basse], [21],
    [$dots.v$], [$dots.v$], [$dots.v$], [$dots.v$], [$dots.v$],
  )]
  , kind: table
  )

- Variables qualitatives ou quantitatives (traitées différemment en statistique).

- Nous étudierons les variables #strong[quantitatives] dans ce cours.
]
#if notes [
#teacher-note([Jeu de données statistique])[
#strong[PDF d'origine, p.~3, diapo 3]

Les lignes du tableau sont les observations. Les en-têtes de colonnes désignent les variables.
]
]

// PDF d’origine, p. 4–5
#if not notes [
#course-page([Décrire avant d'analyser])[
Une bonne analyse est précédée d'un #strong[résumé] des principales caractéristiques de la distribution des observations.
]
]
#course-page([Décrire avant d'analyser])[
Une bonne analyse est précédée d'un #strong[résumé] des principales caractéristiques de la distribution des observations.

- mesures de #strong[position]

  - moyenne

  - médiane

  - autres quantiles

  - mode

- mesures de #strong[dispersion]

  - variance et écart-type

  - écart interquartile

  - étendue

- représentations #strong[graphiques]

  - histogramme

  - diagramme en boîte

  - diagramme quantile-quantile
]

// PDF d’origine, p. 6–8
#if not notes [
#course-page([Types de variables])[
Les variables observées sont généralement de l'un de trois types :

- #strong[Variable quantitative] : variable dont la valeur est un nombre entier ou un nombre réel (p.ex., masse, température, nombre de craques)

- « Luminosité » et « Température » sont des variables quantitatives

- « Lot » et « Catalyseur » sont des variables qualitatives catégorielles

- « Vitesse du mélangeur » est une variable qualitative ordinale
]
]
#if not notes [
#course-page([Types de variables])[
Les variables observées sont généralement de l'un de trois types :

- #strong[Variable quantitative] : variable dont la valeur est un nombre entier ou un nombre réel (p.ex., masse, température, nombre de craques)

- #strong[Variable qualitative] :

  - #strong[Variable qualitative ordinale] : Variable dont la valeur n'est #strong[pas une mesure continue ou un dénombrement], mais pour laquelle les modalités peuvent être #strong[ordonnées] (p.ex. une variable « revenu » avec modalités « faible », « moyen », « élevé »)

- « Luminosité » et « Température » sont des variables quantitatives

- « Lot » et « Catalyseur » sont des variables qualitatives catégorielles

- « Vitesse du mélangeur » est une variable qualitative ordinale
]
]
#course-page([Types de variables])[
Les variables observées sont généralement de l'un de trois types :

- #strong[Variable quantitative] : variable dont la valeur est un nombre entier ou un nombre réel (p.ex., masse, température, nombre de craques)

- #strong[Variable qualitative] :

  - #strong[Variable qualitative ordinale] : Variable dont la valeur n'est #strong[pas une mesure continue ou un dénombrement], mais pour laquelle les modalités peuvent être #strong[ordonnées] (p.ex. une variable « revenu » avec modalités « faible », « moyen », « élevé »)

  - #strong[Variable qualitative catégorielle] : Variable dont la valeur n'est #strong[pas une mesure continue ou un dénombrement] et pour laquelle les modalités #strong[ne peuvent pas être ordonnées] (p.ex. une variable « Couleur » avec valeurs « Bleu », « Rouge », « Noir », ou une variable « Région administrative » qui prend les valeurs 1, 2, 3, 4 ou 5)

- « Luminosité » et « Température » sont des variables quantitatives

- « Lot » et « Catalyseur » sont des variables qualitatives catégorielles

- « Vitesse du mélangeur » est une variable qualitative ordinale
]
#if notes [
#teacher-note([Types de variables])[
#strong[PDF d'origine, p.~8, diapo 5]

Une variable quantitative peut être continue ou discrète. Les chiffres qui codent les régions administratives ne rendent pas la variable quantitative.
]
]

]
