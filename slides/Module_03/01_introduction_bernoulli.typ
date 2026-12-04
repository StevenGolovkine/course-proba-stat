#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 1
#title-slide(extra: [Département de mathématiques et de statistique])

// PDF d’origine, p. 2
#divider[Introduction]

// PDF d’origine, p. 3
#course-page([Contexte])[
Il existe plusieurs lois discrètes bien connues, ayant même des noms pour les identifier, et pour lesquelles on connaît bien le comportement et les caractéristiques.

Plusieurs de ces lois sont reliées au résultats d'expériences aléatoires simples, par exemple une expérience qui peut résulter en un succès ou un échec. \ Ex. On lance une pièce de monnaie. On déclare un succès si pile et échec si face.

On verra cinq de ces lois dans le cours.
]
#if notes [
#teacher-note([Contexte])[
#strong[PDF d'origine, p.~3]

Bernoulli, binomiale, géométrique, binomiale négative (Pascal), Poisson. Le passage « succès ou un échec » est surligné.
]
]

// PDF d’origine, p. 4
#course-page([Quelques résultats utiles pour les preuves])[
- #strong[Théorème du binôme (rappel) :] $ sum_(i = 0)^n binom(n, i) x^i y^(n - i) =\(x + y\)^n $

- #strong[Séries géométriques :] $ sum_(i = 0)^n p^i = frac(1 - p^(n + 1), 1 - p) #h(2em) sum_(i = 0)^oo p^i = 1 + p + p^2 + dots.h.c = frac(1, 1 - p) quad upright("si ")\|p\|< 1 $

- #strong[Expansion de $e^x$ :] $ e^x = 1 + x + frac(x^2, 2 !) + frac(3^3, 3 !) + dots.h.c = sum_(i = 0)^oo frac(x^i, i !) $
]
#if notes [
#teacher-note([Quelques résultats utiles pour les preuves])[
#strong[PDF d'origine, p.~4]

Le numérateur imprimé $3^3$ est entouré. Une flèche rouge porte l'indication « $x^3$ ! ».
]
]

// PDF d’origine, p. 5
#course-page([Un concept important - v.a. indépendantes])[
Dans ce module et le suivant, on parlera à quelques reprises de #strong[variables aléatoires indépendantes]. Ce concept sera formellement défini plus tard.

Pour l'instant, on se limite à cette définition : #strong[deux variables aléatoires sont indépendantes si connaître la valeur de l'une des variables aléatoires ne nous renseigne en rien sur la valeur de la deuxième variable aléatoire.] \ Si $X$ et $Y$ sont indépendants, nous notons $X perp Y$. \ Une propriété utile qui découle de l'indépendance de $X$ et $Y$ est $"V"\(X + Y\)= "V"\(X\)+ "V"\(Y\)$.

#strong[Exemple]

Je lance un dé et une pièce de monnaie. Soit $X$ qui est le résultat du dé et $Y$ qui prend la valeur 0 si la pièce de monnaie tombe sur «pile» ou 1 si la pièce de monnaie tombe sur «face». Alors, $X$ et $Y$ sont des variables aléatoires indépendantes, car le résultat du dé n'a aucune influence sur le résultat de la pièce de monnaie, et vice-versa.
]
#if notes [
#teacher-note([Un concept important - v.a. indépendantes])[
#strong[PDF d'origine, p.~5]

À la suite de la formule sur les variances : $"V"\[X_1 + dots.h.c + X_n\]= sum_i "V"\[X_i\]$.

Encadré : $"E"\[X_1 + dots.h.c + X_n\]= sum_i "E"\[X_i\]$. « Toujours ! »
]
]

// PDF d’origine, p. 6
#divider[Loi de Bernoulli]

// PDF d’origine, p. 7
#course-page([Loi de Bernoulli])[
Soit $X$ une variable aléatoire, telle que $X = 1$ si l'expérience est un succès et $X = 0$ si l'expérience est un échec. Nous associons une probabilité $p$ au succès et $1 - p$ à l'échec.

On dit que $X$ suit une loi de Bernoulli avec probabilité $p$, ce qu'on dénote $ X tilde.op "Bernoulli"\(p\). $ La fonction de probabilité (aussi appelée fonction de masse, ou fonction de masse de probabilité) de la loi de Bernoulli$\(p\)$ est $ p\(x\)= cases(delim: "{", p\, & x = 1, 1 - p\, & x = 0, 0\, & upright("sinon.")) $
]
#if notes [
#teacher-note([Loi de Bernoulli])[
#strong[PDF d'origine, p.~7]

$1 - p$ : « souvent noté $q$ ». $"P"\(X = x\)= p\(x\)$ et $bb(R)_X = { 0\,1 }$.
]
]

// PDF d’origine, p. 8
#course-page([Loi de Bernoulli])[
#strong[Espérance :]

#strong[Variance :]
]
#if notes [
#teacher-note([Loi de Bernoulli])[
#strong[PDF d'origine, p.~8]

$ "E"\[X\]= sum_(x in bb(R)_X) x thin p\(x\)= 0 dot.op\(1 - p\)+ 1 dot.op p = p . $ $ "V"\[X\]= sum_(x in bb(R)_X)\(x - mu\)^2p\(x\)= "E"\[X^2\]- "E"\[X\]^2. $ $ "E"\[X^2\]= sum_(x in bb(R)_X) x^2 p\(x\)= 0^2\(1 - p\)+ 1^2 p = p . $ $"V"\[X\]= p - p^2 = p\(1 - p\)$ (souvent $p q$).
]
]

]
