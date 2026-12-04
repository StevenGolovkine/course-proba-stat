#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 1
#title-slide(extra: [Département de mathématiques et de statistique])

// PDF d’origine, p. 2
#divider[Introduction]

// PDF d’origine, p. 3
#course-page([But d'une analyse de régression])[
#strong[Quels effets les variables explicatives $X_1\,X_2\,X_3\,dots.h$ ont-elles sur la variable réponse $Y$?]

- Quel est l'effet de la température sur la durée de vie de la peinture sur l'asphalte?

- Quel est l'effet d'un hiver très froid sur le niveau des réservoirs d'eau d'une ville en été?

- Quels sont les effets des heures de sommeil, de sport et d'étude sur la note moyenne d'un étudiant?
]

// PDF d’origine, p. 4
#course-page([Objectifs plus précis])[
Étudier les relations entre des variables en se basant sur des données.

- #strong[Prévision :] #emph[Étant donné son âge, son poids, fumeur/non fumeur, combien d'années un individu devrait-il survivre?]

- #strong[Sélection de variables :] #emph[Parmi la température, l'ensoleillement, la pluie reçue, l'altitude, le trafic, quelles variables ont une influence significative sur la vitesse de l'orniérage des routes?]

- #strong[Spécification de modèle :] #emph[Comment la durée de vie de transformateurs électriques varie-t-elle en fonction de leur grosseur?]

- #strong[Estimation de paramètres :] #emph[Sachant que la luminosité $L$ d'une étoile d'une certaine galaxie varie en fonction de sa distance $d$ selon $L = K_1 + K_2 d + sigma epsilon$, quelles sont les valeurs des paramètres $K_1\,K_2$ et $sigma$?]
]

// PDF d’origine, p. 5
#course-page([Modélisation])[
Exprimer la valeur de $Y$ en fonction des valeurs de $X_1\,dots.h\,X_k$ : $ Y = f\(X_1\,dots.h\,X_k\)+ upright("fluctuation aléatoire") $

#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    [variable réponse], [variable explicative],
    [variable dépendante], [variables indépendantes],
    [variable endogène], [variables exogènes],
    [issue], [facteurs],
    [], [covariables],
  )]
  , kind: table
  )

(Ce sont les termes #strong[variable réponse] et #strong[variable explicative] qui seront réutilisés dans la suite du cours.)
]
#if notes [
#teacher-note([Modélisation])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-05.png", width: 100%)], [
#strong[PDF d'origine, p.~5]

Exemple : $Y =$note à l'examen, $X =$heures d'étude. On écrit donc $upright("note") = f\(upright("heures")\)+ dots.h.c$.
])
]
]

// PDF d’origine, p. 6
#course-page([Exemple d'un modèle à une variable])[
#columns((0.21fr, 0.05fr, 0.28fr, 0.05fr, 0.38fr,), [$Y$

Masse d'un homme de 30 ans (kg)], [$=$], [$f\(X\)$

Taille de l'homme (cm)

\(explique une partie de la masse)], [$+$], [fluctuation aléatoire

Deux hommes de 30 ans de même taille peuvent avoir une masse différente

\(variation de la masse non expliquée par la taille)])
]
#if notes [
#teacher-note([Exemple d'un modèle à une variable])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-06.png", width: 100%)], [
#strong[PDF d'origine, p.~6]

Le croquis place la masse en ordonnée et la taille en abscisse. Deux points à la même abscisse ont deux masses différentes.
])
]
]

// PDF d’origine, p. 7
#course-page([Modèle linéaire])[
Un modèle de régression #underline[linéaire] représente $Y$ comme une #strong[fonction linéaire des paramètres] : $ Y = beta_0 + beta_1 f_1\(X_1\)+ beta_2 f_2\(X_2\)+ dots.h.c + beta_k f_k\(X_k\)+ E\, $

- $Y$ : variable réponse

- $X_1\,dots.h\,X_k$ : variables explicatives

- $f_1\,dots.h\,f_k$ : transformations connues des variables explicatives

- $beta_0\,dots.h\,beta_k$ : paramètres de valeurs inconnues à estimer à l'aide d'observations.

- $E$ : erreur aléatoire
]
#if notes [
#teacher-note([Modèle linéaire])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-07.png", width: 100%)], [
#strong[PDF d'origine, p.~7]

RLS : $k = 1$ et ici $f\(X\)= X$. Exemple : $Y = beta_0 + beta_1 X^2 + E$ est linéaire en $beta_0\,beta_1$. Le modèle $Y = beta_0 e^(beta_1 X) + E$ n'est pas linéaire en $beta_1$.
])
]
]

// PDF d’origine, p. 8
#divider[La régression linéaire simple]

// PDF d’origine, p. 9
#course-page([Modèle de régression linéaire simple (RLS)])[
#strong[Une seule variable explicative $X$], liée à $Y$ par une droite.

$n$ paires d'observations indépendantes $\(X_1\,Y_1\)\,dots.h\,\(X_n\,Y_n\)$, réparties autour d'une droite imaginaire.

#columns((0.40fr, 0.56fr,), [#illustration(image("figures/p09-1.jpeg"), w: 100%, h: 147pt)], [$Y_i = beta_0 + beta_1 X_i + E_i$   $\(i = 1\,dots.h\,n\)$

#underline[Postulats :]

$Y_i tilde.op N\(beta_0 + beta_1 X_i\,sigma^2\)med upright("indép.")$

équivalent à

$E_i tilde.op N\(0\,sigma^2\)med upright("indép.")$])
]
#if notes [
#teacher-note([Modèle de régression linéaire simple (RLS)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-09.png", width: 100%)], [
#strong[PDF d'origine, p.~9]

On reconnaît la forme $y = a x + b$. Le dessin associe $x_i$ à $y_i$, marque l'écart $E_i$ à la droite et montre la dispersion autour de la droite, de variance $sigma^2$.
])
]
]

// PDF d’origine, p. 10
#course-page([Les postulats du modèle])[
Conditions d'application à vérifier avant d'interpréter les intervalles de confiance et les tests d'hypothèses à venir :

/ P1: #block[
#strong[linéarité :] la moyenne de $Y_i$ est linéaire par rapport à $X_i$\; \ $upright(E)\(Y_i\)= beta_0 + beta_1 X_i quad arrow.r.double quad upright(E)\(E_i\)= 0$
]

/ P2: #block[
#strong[homoscédasticité :] la variance de $Y_i$ autour de la droite est homogène (elle ne dépend pas de $X_i$); \ $upright(V)\(Y_i\)= sigma^2 quad arrow.r.double quad upright(V)\(E_i\)= sigma^2$
]

/ P3: #block[
#strong[indépendance :] les observations sont indépendantes; \ $Y_i$ indépendants $quad arrow.r.double quad E_i$ indépendants
]

/ P4: #block[
#strong[normalité :] les $Y_i$ sont de loi normale autour de la droite. \ $arrow.r.double$ les $E_i$ sont de loi normale autour de 0
]
]
#if notes [
#teacher-note([Les postulats du modèle])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-10.png", width: 100%)], [
#strong[PDF d'origine, p.~10]

P1 à P4 $arrow.l.r.double Y_i tilde.op N\(beta_0 + beta_1 X_i\,sigma^2\)$ indépendants. Les croquis illustrent une moyenne linéaire, puis une dispersion croissante qui enfreint P2.
])
]
]

// PDF d’origine, p. 11
#course-page([Éléments du modèle de RLS])[
#align(center)[#illustration(image("figures/p11-1.jpeg"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Éléments du modèle de RLS])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-11.png", width: 100%)], [
#strong[PDF d'origine, p.~11]

$beta_0$ est la valeur moyenne de $Y$ quand $X = 0$. L'observation $\(X_1\,Y_1\)$ se situe à distance verticale $E_1$ du point de la droite d'ordonnée $beta_0 + beta_1 X_1$. La pente $beta_1$ donne le changement moyen de $Y$ quand $X$ augmente d'une unité.
])
]
]

// PDF d’origine, p. 12–13
#if not notes [
#course-page([Interprétation des paramètres $beta_0$ et $beta_1$])[
Si le postulat de linéarité (P1) est vrai :

- #strong[$beta_1$ : Si on augmente $X$ d'une unité, alors la valeur moyenne de $Y$ augmente de $beta_1$ unités.]

  - $beta_1 > 0$ : grands $X$ associés aux grands $Y$ et vice-versa (corrélation positive entre les variables).

  - $beta_1 < 0$ : petits $X$ associés aux grands $Y$.
]
]
#course-page([Interprétation des paramètres $beta_0$ et $beta_1$])[
Si le postulat de linéarité (P1) est vrai :

- #strong[$beta_1$ : Si on augmente $X$ d'une unité, alors la valeur moyenne de $Y$ augmente de $beta_1$ unités.]

  - $beta_1 > 0$ : grands $X$ associés aux grands $Y$ et vice-versa (corrélation positive entre les variables).

  - $beta_1 < 0$ : petits $X$ associés aux grands $Y$.

- #strong[$beta_0$ : la valeur moyenne de $Y$ quand $X = 0$.]

  - Si $X = 0$ est peu plausible en pratique, $beta_0$ peut prendre une valeur farfelue, mais le modèle de régression linéaire simple reste adéquat pour les valeurs de $X$ près de celles observées.
]
#if notes [
#teacher-note([Interprétation des paramètres $beta_0$ et $beta_1$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-13.png", width: 100%)], [
#strong[PDF d'origine, p.~12--13]

« Ou diminue ». Exemple : $Y =$masse (kg), $X =$taille (cm), $upright(E)\(Y\)= - 25 + 0\,6 X$. Un centimètre de plus correspond à $0\,6$ kg de plus en moyenne. L'ordonnée $- 25$ kg à 0 cm est farfelue. Le modèle reste bon près des tailles observées.
])
]
]

// PDF d’origine, p. 14
#course-page([Extrapolation dangereuse!])[
Soit $Y$, l'exactitude (#emph[accuracy], en %) d'un modèle d'apprentissage automatique, et $X$, la taille (en milliers d'exemples) de l'ensemble d'entraînement, mesurées pour $X$ entre 1 et 50. Dans cet intervalle, la relation semble linéaire. On ignore sa forme à l'extérieur de cet intervalle : extrapoler linéairement serait dangereux, car l'exactitude ne peut pas dépasser 100 %, alors que le modèle linéaire prédirait une hausse indéfinie.

#align(center)[#illustration(image("figures/p14-1.jpeg"), w: 70%, h: 147pt)]
]
#if notes [
#teacher-note([Extrapolation dangereuse!])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-14.png", width: 100%)], [
#strong[PDF d'origine, p.~14]

Domaine observé : $1 lt.eq X lt.eq 50$. À l'extérieur, la forme est inconnue. La droite prolongée prédit une exactitude supérieure à 100 % à droite et inférieure à 0 % à gauche.
])
]
]

]
