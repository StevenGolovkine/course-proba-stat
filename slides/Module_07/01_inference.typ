#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 1
#title-slide(extra: [Département de mathématiques et de statistique])

// PDF d’origine, p. 2
#divider[Concepts d'inférence statistique]

// PDF d’origine, p. 3–4
#if not notes [
#course-page([L'inférence statistique])[
Tirer des conclusions au sujet d'une population à l'aide d'un échantillon.
]
]
#course-page([L'inférence statistique])[
Tirer des conclusions au sujet d'une population à l'aide d'un échantillon.

- Faire rouler sur un circuit 20 voitures neuves prises au hasard afin d'étudier la fiabilité de la suspension.

- Sonder une population d'acheteurs potentiels d'un nouveau produit sur l'attrait d'une option.

#align(center)[#illustration(image("figures/population.png"), w: 70%, h: 115pt)]

www.educatim.fr/tq/co/Module\_TQ\_web
]
#if notes [
#teacher-note([L'inférence statistique])[
#strong[PDF d'origine, p.~4, diapo 3]

Population : toutes les voitures neuves. Échantillon : les 20 voitures testées. La flèche de l'inférence va de l'échantillon vers la population.
]
]

// PDF d’origine, p. 5–8
#if not notes [
#course-page([Deux types d'inférence])[
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([#strong[Estimation de paramètres]], [#strong[Vérification d'hypothèses]],),
    table.hline(),
    [], [],
    [], [],
    [], [],
    [], [],
    [], [],
  )]
  , kind: table
  )
]
]
#if not notes [
#course-page([Deux types d'inférence])[
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([#strong[Estimation de paramètres]], [#strong[Vérification d'hypothèses]],),
    table.hline(),
    [#strong[Estimation ponctuelle :]], [],
    [•~$mu$ estimé par…], [],
    [•~$sigma^2$ estimé par…], [],
    [], [],
    [], [],
  )]
  , kind: table
  )
]
]
#if not notes [
#course-page([Deux types d'inférence])[
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([#strong[Estimation de paramètres]], [#strong[Vérification d'hypothèses]],),
    table.hline(),
    [#strong[Estimation ponctuelle :]], [],
    [•~$mu$ estimé par…], [],
    [•~$sigma^2$ estimé par…], [],
    [#strong[Intervalles de confiance :]], [],
    [associer une marge d'erreur aux estimations ponctuelles], [],
  )]
  , kind: table
  )
]
]
#course-page([Deux types d'inférence])[
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([#strong[Estimation de paramètres]], [#strong[Vérification d'hypothèses]],),
    table.hline(),
    [#strong[Estimation ponctuelle :]], [#strong[Tests d'hypothèses :]],
    [•~$mu$ estimé par…], [•~A-t-on $mu lt.eq 60$?],
    [•~$sigma^2$ estimé par…], [•~A-t-on $sigma^2 < 10$?],
    [#strong[Intervalles de confiance :]], [•~A-t-on $mu_1 = mu_2 = mu_3$?],
    [associer une marge d'erreur aux estimations ponctuelles], [],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Deux types d'inférence])[
#strong[PDF d'origine, p.~8, diapo 4]

$mu$ est estimée par $overline(X)$ et $sigma^2$ par $S^2$. Intervalles de confiance : module 8. Tests : module 9.
]
]

// PDF d’origine, p. 9
#course-page([Modèle, loi, paramètres])[
#align(center)[#illustration(image("figures/figure-01.svg"), w: 83%, h: 175pt)]

On suppose un #strong[modèle probabiliste] pour la population (une loi, avec des #strong[paramètres inconnus], ex. $mu$ et $sigma^2$). À partir d'un #strong[échantillon aléatoire], on calcule des #strong[paramètres estimés] (ex. $macron(x)$ et $s^2$).
]
#if notes [
#teacher-note([Modèle, loi, paramètres])[
#strong[PDF d'origine, p.~9, diapo 5]

Exemple : $cal(N)\(mu\,sigma^2\)$, échantillon $X_1\,dots.h\,X_n$, estimateurs $overline(X)\,S^2$. $ overline(X) = 1 / n sum_(i = 1)^n X_i\,#h(2em) S^2 = frac(1, n - 1) sum_(i = 1)^n\(X_i - overline(X)\)^2. $ Avant d'observer, les majuscules désignent des variables aléatoires. Les minuscules $macron(x)\,s^2$ sont les nombres observés.
]
]

// PDF d’origine, p. 10
#course-page([Exemple 1 : masse des camions])[
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    [Population :], [l'ensemble des camions qui passent sur un viaduc],
    [Caractéristique d'intérêt :], [$X$ : masse d'un camion],
    [Modèle probabiliste :], [$X tilde.op cal(N)\(mu\,sigma^2\)$],
    [Paramètre d'intérêt :], [$mu$ : espérance de la masse des camions sur ce viaduc],
    [Taille d'échantillon :], [$n = 25$],
    [Échantillon aléatoire :], [$X_1\,X_2\,dots.h\,X_25$],
    [Échantillon observé :], [$x_1\,x_2\,dots.h\,x_25$],
    [Estimation ponctuelle :], [$macron(x) = 16\,5$ tonnes],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Exemple 1 : masse des camions])[
#strong[PDF d'origine, p.~10, diapo 6]

$mu$ est inconnu. Les majuscules correspondent aux variables aléatoires, les minuscules à ce qui est observé. $macron(x) = 16\,5$ est l'estimation de $mu$.
]
]

]
