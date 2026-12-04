#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 1
#title-slide(extra: [Département de mathématiques et de statistique])

// PDF d’origine, p. 2
#divider[Introduction]

// PDF d’origine, p. 3–4
#if not notes [
#course-page([Exemple 1])[
Le résultat d'une expérience aléatoire est souvent un nombre réel, ou encore on assigne une valeur réelle aux résultats possibles d'une expérience.
]
]
#course-page([Exemple 1])[
Le résultat d'une expérience aléatoire est souvent un nombre réel, ou encore on assigne une valeur réelle aux résultats possibles d'une expérience.

$cal(E)$ : On tire une pièce de monnaie 2 fois \ $cal(U) = { upright(F F)\,upright(F P)\,upright(P F)\,upright(P P) }$. \ Exemple de valeur associée à chaque résultat : le nombre de fois où Pile apparaît. On peut noter cette variable $X$. \ $X = 0$   si le résultat est FF, \ $X = 1$   si le résultat est FP ou PF, \ $X = 2$   si le résultat est PP.
]
#if notes [
#teacher-note([Exemple 1])[
#strong[PDF d'origine, p.~3--4]

$X\(upright(F P)\)= X\(upright(P F)\)= 1$. $X$ prend les valeurs 0, 1 ou 2.
]
]

// PDF d’origine, p. 5
#course-page([Variable aléatoire])[
Soit $cal(E)$ une expérience aléatoire ayant comme espace échantillonnal $cal(U)$.

#strong[Variable aléatoire]

Soit $X$, une fonction qui associe un nombre réel $X\(e\)$ à chaque élément $e in cal(U)$. Alors on appelle $X$ une #strong[variable aléatoire].

L'ensemble des valeurs que peut prendre $X$ est noté $bb(R)_X$ et est appelé #strong[image de $X$].

On note habituellement une v.a. par une lettre majuscule et les valeurs prises par cette v.a. par une lettre minuscule. On écrira par exemple $"P"\(X = x\)$ pour dénoter la probabilité que la variable aléatoire $X$ prenne la valeur $x$.
]
#if notes [
#teacher-note([Variable aléatoire])[
#strong[PDF d'origine, p.~5]

À côté de « image de $X$ » : « ou support de $X$ ». $"P"\(X = 5\)$ : probabilité que $X$ vaille 5.
]
]

// PDF d’origine, p. 6–8
#if not notes [
#course-page([Exemple 2])[
#strong[QUIZ!]

$cal(E)$ : on lance un dé régulier et on observe la face du dessus. \ $cal(U) = { 1\,2\,3\,4\,5\,6 }$. \ On peut définir une infinité de variables aléatoires. Voici 2 exemples.
]
]
#if not notes [
#course-page([Exemple 2])[
#strong[QUIZ!]

$cal(E)$ : on lance un dé régulier et on observe la face du dessus. \ $cal(U) = { 1\,2\,3\,4\,5\,6 }$. \ On peut définir une infinité de variables aléatoires. Voici 2 exemples.

- $X$ est la variable aléatoire qui donne le résultat observé. \ $X\(e\)= e\,med forall e in cal(U)$  $bb(R)_X = { 1\,2\,3\,4\,5\,6 }$
]
]
#course-page([Exemple 2])[
#strong[QUIZ!]

$cal(E)$ : on lance un dé régulier et on observe la face du dessus. \ $cal(U) = { 1\,2\,3\,4\,5\,6 }$. \ On peut définir une infinité de variables aléatoires. Voici 2 exemples.

- $X$ est la variable aléatoire qui donne le résultat observé. \ $X\(e\)= e\,med forall e in cal(U)$  $bb(R)_X = { 1\,2\,3\,4\,5\,6 }$

- Je gagne 1 \$ si je roule 4, 5 ou 6. Je perds 1 \$ si je roule 1, 2 ou 3. \ $Y$ est la variable aléatoire qui représente mon gain. \ $Y\(e\)= cases(delim: "{", - 1 & upright("si ") e in { 1\,2\,3 }, 1 & upright("si ") e in { 4\,5\,6 })$   $bb(R)_Y = { - 1\,1 }$.
]
#if notes [
#teacher-note([Exemple 2])[
#strong[PDF d'origine, p.~6--8]

$W$ : résultat du dé fois 2. $W\(e\)= 2 e$, $bb(R)_W = { 2\,4\,6\,8\,10\,12 }$.
]
]

// PDF d’origine, p. 9
#course-page([Exemple 2 (suite)])[
#columns((0.31fr, 0.57fr,), [#figure(
  align(center)[#table(
    columns: 3,
    align: (center,center,center,),
    table.header([$e$], [$X\(e\)$], [$Y\(e\)$],),
    table.hline(),
    [1], [], [],
    [2], [], [],
    [3], [], [],
    [4], [], [],
    [5], [], [],
    [6], [], [],
  )]
  , kind: table
  )], [#illustration(image("figures/diagramme_de.jpeg"), w: 70%, h: 160pt)])
]
#if notes [
#teacher-note([Exemple 2 (suite)])[
#strong[PDF d'origine, p.~9]

La table est laissée à remplir dans l'original. Un grand trait violet traverse le schéma des ensembles.
]
]

// PDF d’origine, p. 10
#course-page([Exemple 2 : probabilités])[
Quelle est la probabilité que je perde 1 \$ en jouant?

#figure(
  align(center)[#table(
    columns: 4,
    align: (center,center,center,center,),
    table.header([$e$], [$X\(e\)$], [$Y\(e\)$], [$"P"\(e\)$],),
    table.hline(),
    [1], [], [], [$1\/6$],
    [2], [], [], [$1\/6$],
    [3], [], [], [$1\/6$],
    [4], [], [], [$1\/6$],
    [5], [], [], [$1\/6$],
    [6], [], [], [$1\/6$],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Exemple 2 : probabilités])[
#strong[PDF d'origine, p.~10]

La colonne $X\(e\)$ contient 1, 2, 3, 4, 5, 6. La colonne $Y\(e\)$ contient $- 1\,- 1\,- 1\,1\,1\,1$. $ "P"\(Y = - 1\)= "P"\(upright("«1» ou «2» ou «3»")\)= "P"\(upright("«1»") union upright("«2»") union upright("«3»")\)= 1 / 6 + 1 / 6 + 1 / 6 = 1 / 2 . $ Les événements sont mutuellement exclusifs. Le dessin montre deux masses de hauteur $1\/2$ en $- 1$ et $1$.
]
]

// PDF d’origine, p. 11
#divider[Fonction de répartition]

// PDF d’origine, p. 12
#course-page([Fonction de répartition])[
On peut spécifier complètement le comportement aléatoire de #strong[toute] variable aléatoire $X$ à l'aide d'une seule fonction.

#strong[Définition.] Soit $X$ une variable aléatoire. On appelle #strong[fonction de répartition] (CDF, de #emph[cumulative distribution function]) la fonction $ F_X : bb(R) arrow.r\[0\,1\] $ qui associe la valeur $ F_X\(x\)= "P"\(X lt.eq x\)\, $ à tout $x in bb(R)$.
]
#if notes [
#teacher-note([Fonction de répartition])[
#strong[PDF d'origine, p.~12]

$F_X\(3\)= "P"\(X lt.eq 3\)$. Le domaine, l'ensemble d'arrivée et la définition sont surlignés.
]
]

// PDF d’origine, p. 13
#course-page([Retour à l'exemple 2])[
Quelle est la fonction de répartition du gain $Y$ lors du lancer d'un dé équilibré? On sait que \ $"P"\(Y = - 1\)= 1\/2$ \ $"P"\(Y = 1\)= 1\/2$
]
#if notes [
#teacher-note([Retour à l'exemple 2])[
#strong[PDF d'origine, p.~13]

$F_Y\(y\)= "P"\(Y lt.eq y\)= cases(delim: "{", 0 & upright("si ") y < - 1, 1\/2 & upright("si ") - 1 lt.eq y < 1, 1 & upright("si ") y gt.eq 1 .)$

Exemples : $F\(- 10\)= "P"\(Y lt.eq - 10\)= 0$ \; $F\(- 1\)= "P"\(Y lt.eq - 1\)= 1\/2$ \; $F\(0\)= "P"\(Y lt.eq 0\)= 1\/2$ \; $F\(1\)= "P"\(Y lt.eq 1\)= 1$ \; $F\(10\)= "P"\(Y lt.eq 10\)= 1$.
]
]

// PDF d’origine, p. 14
#course-page([Retour à l'exemple 2 (suite)])[
#align(center)[#illustration(image("figures/figure-01.svg"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Retour à l'exemple 2 (suite)])[
#strong[PDF d'origine, p.~14]

À $- 1$, le saut de $1\/2$ vaut $"P"\(Y = - 1\)$. À $1$, le saut de $1\/2$ vaut $"P"\(Y = 1\)$. « $F_Y$ en escalier $arrow.r.double Y$ discrète ».
]
]

// PDF d’origine, p. 15
#course-page([Exemple 3])[
#strong[QUIZ!]

Soit $X$ la quantité de pluie (en mm) reçue à une station météo dans un mois donné. Un modèle possible pour le comportement aléatoire de $X$ est $ F\(x\)= "P"\(X lt.eq x\)= cases(delim: "{", 0 & upright("si ") x < 0, 1 - e^(- lambda x) & upright("si ") x gt.eq 0\,) $ où $lambda$ est une constante positive, que l'on suppose connue.

#align(center)[#illustration(image("figures/figure-02.svg"), w: 83%, h: 175pt)]
]
#if notes [
#teacher-note([Exemple 3])[
#strong[PDF d'origine, p.~15]

Pour $lambda = 1\/10$, $F\(5\)= 1 - e^(- 5\/10) approx 0\,39$. La probabilité qu'il tombe 5 mm ou moins est environ $0\,39$. Le tracé pointillé relie l'abscisse 5 à la courbe rouge et à l'ordonnée correspondante.
]
]

// PDF d’origine, p. 16
#course-page([Exemple 3 (suite)])[
Supposons que $lambda = 1\/10$. Calculez ces probabilités.

- $"P"\(X lt.eq 15\)$

- $"P"\(X > 10\)$

- $"P"\(5 < X lt.eq 10\)$
]
#if notes [
#teacher-note([Exemple 3 (suite)])[
#strong[PDF d'origine, p.~16]

$ "P"\(X lt.eq 15\) & = F\(15\)= 1 - e^(- 15\/10) = 1 - e^(- 1\,5) approx 0\,777\,\
"P"\(X > 10\) & = 1 - "P"\(X lt.eq 10\)= 1 - F\(10\)= 1 -\(1 - e^(- 1)\)= e^(- 1) approx 0\,368\,\
"P"\(5 < X lt.eq 10\) & = "P"\(X lt.eq 10\)- "P"\(X lt.eq 5\)= F\(10\)- F\(5\)\
 & =\(1 - e^(- 1)\)-\(1 - e^(- 0\,5)\)= e^(- 0\,5) - e^(- 1) approx 0\,239 . $ Les segments sur la droite numérique illustrent la différence des deux événements.
]
]

// PDF d’origine, p. 17
#course-page([Retour à l'exemple du dé (Exemple 2)])[
#strong[QUIZ!]

Quelle est la probabilité d'obtenir un gain supérieur à $0\,75$ \$?

Répondez à l'aide de la fonction de répartition.
]
#if notes [
#teacher-note([Retour à l'exemple du dé (Exemple 2)])[
#strong[PDF d'origine, p.~17]

$"P"\(Y > 0\,75\)= 1 - "P"\(Y lt.eq 0\,75\)= 1 - F_Y\(0\,75\)= 1 - 1\/2 = 1\/2$, car $- 1 lt.eq 0\,75 < 1$. Vérification : $"P"\(Y = 1\)= 1\/2$.
]
]

// PDF d’origine, p. 18–19
#if not notes [
#course-page([Propriétés d'une fonction de répartition])[
+ $0 lt.eq F_X\(x\)lt.eq 1$ pour tout $x in bb(R)$

+ $lim_(x arrow.r - oo) F_X\(x\)= 0$ et $lim_(x arrow.r oo) F_X\(x\)= 1$

+ $F_X\(x\)$ est #strong[non décroissante] (si $x_1 lt.eq x_2$, alors $F_X\(x_1\)lt.eq F_X\(x_2\)$)

+ $F_X\(x\)$ est #strong[continue à droite], $#scale(x: 120%, y: 120%)[\(] lim_(s arrow.r 0^(+)) F_X\(x + s\)= F_X\(x\)\,med forall x in bb(R) #scale(x: 120%, y: 120%)[\)]$
]
]
#course-page([Propriétés d'une fonction de répartition])[
+ $0 lt.eq F_X\(x\)lt.eq 1$ pour tout $x in bb(R)$

+ $lim_(x arrow.r - oo) F_X\(x\)= 0$ et $lim_(x arrow.r oo) F_X\(x\)= 1$

+ $F_X\(x\)$ est #strong[non décroissante] (si $x_1 lt.eq x_2$, alors $F_X\(x_1\)lt.eq F_X\(x_2\)$)

+ $F_X\(x\)$ est #strong[continue à droite], $#scale(x: 120%, y: 120%)[\(] lim_(s arrow.r 0^(+)) F_X\(x + s\)= F_X\(x\)\,med forall x in bb(R) #scale(x: 120%, y: 120%)[\)]$

- Pour vérifier si une fonction est une fonction de répartition, on vérifie si elle remplit les 4 propriétés ci-dessus.

- De la définition d'une fonction de répartition, on a que pour tout $a < b$, $"P"\(a < X lt.eq b\)= F_X\(b\)- F_X\(a\)$.
]
#if notes [
#teacher-note([Propriétés d'une fonction de répartition])[
#strong[PDF d'origine, p.~18--19]

\1. « Car $F_X\(x\)$ est une proba. »   2. $"P"\(X lt.eq - oo\)= 0$ \; $"P"\(X lt.eq + oo\)= 1$.   3. « Ne descend jamais ».

Sur la page 19, la 4#super[e] propriété est barrée et un « 3 » est écrit sous le « 4 » de « les 4 propriétés ». La relation pour $"P"\(a < X lt.eq b\)$ est surlignée.
]
]

// PDF d’origine, p. 20
#course-page([])[
#strong[Variables aléatoires discrètes et continues]

- Si $F_X\(x\)$ est une fonction en escalier continue à droite, alors on dit que $X$ est une variable aléatoire #strong[discrète]. L'ensemble des valeurs possibles est #strong[dénombrable].

- Si $F_X\(x\)$ est une fonction continue, alors on dit que $X$ est une variable aléatoire #strong[continue]. L'ensemble des valeurs possibles est #strong[indénombrable].
]
#if notes [
#teacher-note([Page 20])[
#strong[PDF d'origine, p.~20]

Deux croquis : « discrète (ex : dé) », une fonction en escalier \; « continue (ex : pluie) », une courbe qui croît puis s'aplatit.
]
]

]
