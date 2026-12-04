#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Contenu repris des diapositives et de leurs notes pédagogiques.
// Source : slides/Module_02/cours.typ ; apparitions intermédiaires regroupées.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Variables aléatoires

== Des issues aux variables aléatoires

// slides/Module_02/01_repartition.typ · pages 3–4
#example(title: [Mesurer le résultat d'une expérience], breakable: false)[
  On lance deux fois une pièce et on note $X$ le nombre de piles. Quelles
  valeurs $X$ associe-t-elle aux quatre issues FF, FP, PF et PP?

  *Réponse.* $X$ vaut 0 pour FF, 1 pour FP et PF et 2 pour PP. Deux issues
  distinctes peuvent donc donner la même valeur de $X$.
]

// slides/Module_02/01_repartition.typ · pages 5
#definition(title: [Variable aléatoire et ensemble de valeurs], breakable: false)[
  Soit $cal(E)$ une expérience aléatoire ayant comme espace échantillonnal $cal(U)$.

  Soit $X$, une fonction qui associe un nombre réel $X\(e\)$ à chaque élément $e in cal(U)$. Alors on appelle $X$ une #strong[variable aléatoire].

  L'ensemble des valeurs que peut prendre $X$ est noté $bb(R)_X$ et est appelé #strong[image de $X$].

  On note habituellement une v.a. par une lettre majuscule et les valeurs prises par cette v.a. par une lettre minuscule. On écrira par exemple $"P"\(X = x\)$ pour dénoter la probabilité que la variable aléatoire $X$ prenne la valeur $x$.

  À côté de « image de $X$ » : « ou support de $X$ ». $"P"\(X = 5\)$ : probabilité que $X$ vaille 5.
]

// slides/Module_02/01_repartition.typ · pages 6–8
#block(breakable: false)[
  *Quiz sur les valeurs et le gain d'un lancer de dé*

  On observe la face $e in {1, 2, 3, 4, 5, 6}$ d'un dé équilibré. On note
  $X(e) = e$ le résultat et $Y(e)$ le gain, de $-1$ dollar si $e <= 3$ et
  de $1$ dollar sinon.

  Si $W$ vaut deux fois le résultat observé, quelles valeurs peut-elle prendre?

  *Réponse.* $W(e) = 2 e$, donc son ensemble de valeurs est ${2, 4, 6, 8, 10, 12}$.
]

// slides/Module_02/01_repartition.typ · pages 9
// slides/Module_02/01_repartition.typ · pages 10
#example(title: [Valeurs et probabilités du gain au dé], breakable: true)[
  + Quels sont les nombres observés et les gains possibles pour chaque issue?

    *Réponse.* Chaque ligne a une probabilité de $1/6$.

    #table(
      columns: (auto, auto, auto),
      align: center,
      table.header([Face $e$], [$X(e)$], [Gain $Y(e)$]),
      [1], [1], [$-1$],
      [2], [2], [$-1$],
      [3], [3], [$-1$],
      [4], [4], [$1$],
      [5], [5], [$1$],
      [6], [6], [$1$],
    )

  + Quelle est la probabilité de perdre un dollar?

    *Réponse.* Les issues 1, 2 et 3 sont disjointes et ont chacune une
    probabilité de $1/6$. Ainsi $prob(Y = -1) = 3 times 1/6 = 1/2$.

  #align(center)[#illustration(image("../slides/Module_02/figures/diagramme_de.jpeg"), w: 70%, h: 130pt)]
]

== Fonction de répartition

// slides/Module_02/01_repartition.typ · pages 12
#definition(title: [Fonction de répartition], breakable: false)[
  On peut spécifier complètement le comportement aléatoire de #strong[toute] variable aléatoire $X$ à l'aide d'une seule fonction.

  #strong[Définition.] Soit $X$ une variable aléatoire. On appelle #strong[fonction de répartition] (CDF, de #emph[cumulative distribution function]) la fonction $ F_X : bb(R) arrow.r\[0\,1\] $ qui associe la valeur $ F_X\(x\)= "P"\(X lt.eq x\)\, $ à tout $x in bb(R)$.

  $F_X\(3\)= "P"\(X lt.eq 3\)$.
]

// slides/Module_02/01_repartition.typ · pages 13
#example(title: [Fonction de répartition du gain au dé], breakable: true)[
  Quelle est la fonction de répartition du gain $Y$ lors du lancer d'un dé équilibré? On sait que \ $"P"\(Y = - 1\)= 1\/2$ \ $"P"\(Y = 1\)= 1\/2$

  *Réponse.*

  $F_Y\(y\)= "P"\(Y lt.eq y\)= cases(delim: "{", 0 & upright("si ") y < - 1, 1\/2 & upright("si ") - 1 lt.eq y < 1, 1 & upright("si ") y gt.eq 1 .)$

  Exemples : $F\(- 10\)= "P"\(Y lt.eq - 10\)= 0$ \; $F\(- 1\)= "P"\(Y lt.eq - 1\)= 1\/2$ \; $F\(0\)= "P"\(Y lt.eq 0\)= 1\/2$ \; $F\(1\)= "P"\(Y lt.eq 1\)= 1$ \; $F\(10\)= "P"\(Y lt.eq 10\)= 1$.

  // slides/Module_02/01_repartition.typ · pages 14

  #align(center)[#illustration(image("../slides/Module_02/figures/figure-01.svg"), w: 100%, h: 361pt)]

  À $- 1$, le saut de $1\/2$ vaut $"P"\(Y = - 1\)$. À $1$, le saut de $1\/2$ vaut $"P"\(Y = 1\)$. « $F_Y$ en escalier $arrow.r.double Y$ discrète ».
]

// slides/Module_02/01_repartition.typ · pages 15
// slides/Module_02/01_repartition.typ · pages 16
#example(title: [Modèle de la pluie et calcul de probabilités], breakable: true)[
  Soit $X$ la quantité de pluie reçue en un mois, en millimètres. On modélise
  sa loi par $F(x) = 0$ pour $x < 0$ et $F(x) = 1 - e^(-lambda x)$ pour
  $x >= 0$. Prenons $lambda = 1/10$.

  + Quelle est la probabilité de recevoir au plus 5 mm?

    *Réponse.* $F(5) = 1 - e^(-0\,5) approx 0\,393$.

  + Quelle est la probabilité de recevoir au plus 15 mm?

    *Réponse.* $F(15) = 1 - e^(-1\,5) approx 0\,777$.

  + Quelle est la probabilité de recevoir plus de 10 mm?

    *Réponse.* $1 - F(10) = e^(-1) approx 0\,368$.

  + Quelle est la probabilité de recevoir plus de 5 mm et au plus 10 mm?

    *Réponse.* $F(10) - F(5) = e^(-0\,5) - e^(-1) approx 0\,239$.

  #align(center)[#illustration(image("../slides/Module_02/figures/figure-02.svg"), w: 83%, h: 145pt)]
]

// slides/Module_02/01_repartition.typ · pages 17
#block(breakable: true)[
  *Quiz sur le gain supérieur à un seuil*

  Quelle est la probabilité d'obtenir un gain supérieur à $0\,75$ \$?

  *Réponse.* On utilise le complément exprimé par la fonction de répartition.

  $"P"\(Y > 0\,75\)= 1 - "P"\(Y lt.eq 0\,75\)= 1 - F_Y\(0\,75\)= 1 - 1\/2 = 1\/2$, car $- 1 lt.eq 0\,75 < 1$. Vérification : $"P"\(Y = 1\)= 1\/2$.
]

// slides/Module_02/01_repartition.typ · pages 18–19
#property(title: [Propriétés de la fonction de répartition])[
  + $0 lt.eq F_X\(x\)lt.eq 1$ pour tout $x in bb(R)$

  + $lim_(x arrow.r - oo) F_X\(x\)= 0$ et $lim_(x arrow.r oo) F_X\(x\)= 1$

  + $F_X\(x\)$ est #strong[non décroissante] (si $x_1 lt.eq x_2$, alors $F_X\(x_1\)lt.eq F_X\(x_2\)$)

  + $F_X\(x\)$ est #strong[continue à droite], $#scale(x: 120%, y: 120%)[\(] lim_(s arrow.r 0^(+)) F_X\(x + s\)= F_X\(x\)\,med forall x in bb(R) #scale(x: 120%, y: 120%)[\)]$

  - Pour vérifier si une fonction est une fonction de répartition, on vérifie si elle remplit les 4 propriétés ci-dessus.

  - De la définition d'une fonction de répartition, on a que pour tout $a < b$, $"P"\(a < X lt.eq b\)= F_X\(b\)- F_X\(a\)$.

  \1. « Car $F_X\(x\)$ est une proba. »   2. $"P"\(X lt.eq - oo\)= 0$ \; $"P"\(X lt.eq + oo\)= 1$.   3. « Ne descend jamais ».

  La continuité à droite fait partie des propriétés d'une fonction de répartition, y compris dans le cas discret.
]

// slides/Module_02/01_repartition.typ · pages 20
#definition(title: [Variables discrètes et variables à densité], breakable: false)[
  Une variable aléatoire est *discrète* si ses valeurs sont concentrées sur
  un ensemble fini ou dénombrable. Par exemple, le résultat d'un dé prend
  six valeurs et sa fonction de répartition est en escalier.

  Une variable est *à densité* si sa fonction de répartition s'obtient en
  intégrant une fonction de densité. Sa fonction de répartition est continue,
  comme dans le modèle de la pluie.
]

== Variables aléatoires discrètes

// slides/Module_02/02_masse_densite.typ · pages 22
#definition(title: [Fonction de probabilité/masse])[
Soit $X$ une v.a. #strong[discrète]. On appelle #strong[fonction de probabilité] (ou #strong[fonction de masse], ou #strong[fonction de masse de probabilité]\; PMF, de #emph[probability mass function]) de $X$ la fonction $ p_X : bb(R) arrow.r\[0\,1\] $ qui associe la valeur $ p_X\(x\)= "P"\(X = x\) $ à tout $x in bb(R)$.
] <definition-module-02-14>

#remark(title: [Complément])[
$p_X\(3\)= "P"\(X = 3\)$.
]

// slides/Module_02/02_masse_densite.typ · pages 23
#example(title: [Lois du résultat et du gain au dé], breakable: false)[
  Retournons à l'exemple du dé. \ Trouvons $p_X$ et $p_Y$.

  *Réponse.* $X$ : résultat du dé, $bb(R)_X = { 1\,2\,dots.h\,6 }$. $Y = - 1$ si 1, 2, 3 et $Y = 1$ si 4, 5, 6 \; $bb(R)_Y = { - 1\,1 }$. $ p_X\(x\)= "P"\(X = x\)= cases(delim: "{", 1\/6 & upright("si ") x in bb(R)_X, 0 & upright("sinon")) #h(2em) sum_x p_X\(x\)= 6 dot.op 1 / 6 = 1 . $ $ p_Y\(y\)= "P"\(Y = y\)= cases(delim: "{", 1\/2 & upright("si ") y in bb(R)_Y, 0 & upright("sinon")) #h(2em) 1 / 2 + 1 / 2 = 1 . $
]

// slides/Module_02/02_masse_densite.typ · pages 24
#example(title: [Une autre variable définie à partir du dé], breakable: true)[
  On définit $W$ sur un dé équilibré en attribuant 10 aux faces paires, 20 aux faces 3 et 5 et 30 à la face 1. Quelle est sa loi et quelle est sa fonction de répartition?

  *Réponse.* Chaque valeur regroupe un nombre différent de faces. $ W\(e\)= cases(delim: "{", 10 & upright("si ") e in { 2\,4\,6 }, 20 & upright("si ") e in { 3\,5 }, 30 & upright("si ") e = 1) #h(2em) p_W\(w\)= "P"\(W = w\)= cases(delim: "{", 1\/2 & upright("si ") w = 10, 1\/3 & upright("si ") w = 20, 1\/6 & upright("si ") w = 30, 0 & upright("sinon.")) $ $"P"\({ 2\,4\,6 }\)= 3\/6$, $"P"\({ 3\,5 }\)= 2\/6$, $"P"\({ 1 }\)= 1\/6$.

  // slides/Module_02/02_masse_densite.typ · pages 25

  $ F_W\(w\)= "P"\(W lt.eq w\)= cases(delim: "{", 0 & upright("si ") w < 10, 1\/2 & upright("si ") 10 lt.eq w < 20, 5\/6 & upright("si ") 20 lt.eq w < 30, 1 & upright("si ") w gt.eq 30) #h(2em) 1 / 2 + 1 / 3 = 5 / 6 $ #illustration(image("../slides/Module_02/figures/figure-03.svg"), w: 83%, h: 175pt)

  Escalier $arrow.r.double W$ discrète.
]

// slides/Module_02/02_masse_densite.typ · pages 26
#property(title: [Caractérisation d'une fonction de masse], breakable: false)[
  Une fonction $p_X$ peut être une fonction de probabilité pour une v.a. discrète $X$ #strong[si et seulement si] elle satisfait deux propriétés :

  + $0 lt.eq p_X\(x\)quad forall x in bb(R)$ (« et donc $p_X\(x\)lt.eq 1$ »).

  + $sum_(x_i in bb(R)_X) p_X\(x_i\)= 1$.
]

== Variables aléatoires continues

// slides/Module_02/02_masse_densite.typ · pages 28
#definition(title: [Fonction de densité])[
Soit $X$ une v.a. continue. On appelle #strong[fonction de densité] (PDF, de #emph[probability density function]) de $X$ une fonction non négative telle que $ F_X(x) = integral_(-oo)^x f_X(u) thin d u. $ Lorsque $f_X$ est continue en $x$, elle vaut la dérivée $F_X'(x)$ en ce point.
] <definition-module-02-19>

#remark(title: [Complément])[
$f_X\(x\)$ : pente de $F_X$ au point $x$.
]

// slides/Module_02/02_masse_densite.typ · pages 29
#property(title: [Lien entre densité, répartition et probabilités], breakable: true)[
  Par la définition de la fonction de densité $f_X\(x\)$, on remarque : $ F_X\(x\) & = integral_(- oo)^x f_X\(u\)thin d u\
  "P"\(a < X lt.eq b\) & = F_X\(b\)- F_X\(a\)= integral_a^b f_X\(u\)thin d u . $ On en déduit donc que la probabilité d'une variable aléatoire continue peut se calculer avec l'intégrale de $f_X\(x\)$.

  $"P"\(- oo < X lt.eq x\)= "P"\(X lt.eq x\)= F_X\(x\)$. « Aire sous la courbe de $f_X$ ».

  // slides/Module_02/02_masse_densite.typ · pages 30

  #align(center)[#illustration(image("../slides/Module_02/figures/aire.jpeg"), w: 70%, h: 160pt)]

  $f_X\(x\)$ n'est #strong[pas] une probabilité, mais son intégrale sur une région donne la probabilité que $X$ prenne une valeur dans cette région. \ Ceci veut dire que $f_X\(x\)eq.not "P"\(X = x\)$.

  Aire à gauche de $c$ : $F_X\(c\)= "P"\(X lt.eq c\)= integral_(- oo)^c f_X\(u\)thin d u$. Aire entre $a$ et $b$ : $integral_a^b f_X\(u\)thin d u = "P"\(a < X lt.eq b\)$. Exemple : $"P"\(X = a\)= 0$ mais $f_X\(a\)> 0$.
]

// slides/Module_02/02_masse_densite.typ · pages 31–32
#property(title: [Propriétés d'une densité], breakable: false)[
  + $f_X\(x\)gt.eq 0$ pour tout $x in bb(R)$

  + $integral_(- oo)^oo f_X\(x\)thin d x = 1$

  Comme $integral_a^a f_X\(u\)thin d u = 0$, alors $"P"\(X = a\)= 0$ pour tout $a in bb(R)$ dans le cas d'une v.a. continue. Ceci implique que $ "P"\(a < X < b\)\
  "P"\(a < X lt.eq b\)\
  "P"\(a lt.eq X < b\)\
  "P"\(a lt.eq X lt.eq b\)} = integral_a^b f_X\(u\)thin d u . $

  Une densité peut être supérieure à 1. Exemple dessiné : $f\(x\)= 2 x$ sur $\[0\,1\]$, aire du triangle $= 1 dot.op 2\/2 = 1$. L'intégrale sur $bb(R)$ vaut $"P"\(X in bb(R)\)= 1$. « $<$ ou $lt.eq$ : même probabilité (seulement pour une v.a. continue!) ».
]

// slides/Module_02/02_masse_densite.typ · pages 33
// slides/Module_02/02_masse_densite.typ · pages 34
// slides/Module_02/02_masse_densite.typ · pages 35
// slides/Module_02/02_masse_densite.typ · pages 36
// slides/Module_02/02_masse_densite.typ · pages 37
#block(breakable: true)[
  *Quiz sur la construction d'une densité par morceaux*

  Une variable $X$ prend ses valeurs entre 0 et 20. Dans chaque moitié
  de l'intervalle, les sous-intervalles de même longueur ont la même
  probabilité. Un intervalle de la seconde moitié est deux fois plus
  probable qu'un intervalle de même longueur de la première.

  + Quelle est la densité?

    *Réponse.* Les deux hauteurs $h$ et $2h$ vérifient
    $10 h + 10 times 2 h = 1$. La densité vaut donc $1/30$ sur
    $[0;10[$, $1/15$ sur $[10;20]$ et zéro ailleurs.

  + Quelle est la fonction de répartition?

    *Réponse.* Elle s'obtient en accumulant l'aire sous la densité.
    $
    F_X(x) = cases(
      0 & "si " x < 0,
      x/30 & "si " 0 <= x < 10,
      1/3 + (x - 10)/15 & "si " 10 <= x <= 20,
      1 & "si " x > 20,
    ).
    $

  + #block(sticky: true)[Quelle est la probabilité que $5 < X < 12$?]

    *Réponse.* On peut soustraire $F_X(5)$ de $F_X(12)$ ou
    calculer l'aire des deux rectangles sur cet intervalle.
    Le résultat est $5 times 1/30 + 2 times 1/15 = 3/10$.

  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 8pt,
    row-gutter: 8pt,
    illustration(image("../slides/Module_02/figures/figure-04.svg"), w: 100%, h: 88pt),
    illustration(image("../slides/Module_02/figures/figure-05.svg"), w: 100%, h: 88pt),
    illustration(image("../slides/Module_02/figures/figure-06.svg"), w: 100%, h: 88pt),
    illustration(image("../slides/Module_02/figures/figure-07.svg"), w: 100%, h: 88pt),
    illustration(image("../slides/Module_02/figures/figure-08.svg"), w: 100%, h: 88pt),
    illustration(image("../slides/Module_02/figures/figure-09.svg"), w: 100%, h: 88pt),
  )
]

// slides/Module_02/02_masse_densite.typ · pages 38
#example(title: [Densité et probabilité de dépassement pour la pluie], breakable: false)[
  Reprenons le modèle $F(x) = 1 - e^(-lambda x)$ pour $x >= 0$, avec
  $F(x) = 0$ pour $x < 0$.

  + Quelle est la densité de $X$?

    *Réponse.* La dérivée de $F$ donne $f(x) = lambda e^(-lambda x)$ sur
    $x > 0$. On peut prendre $f(x) = 0$ ailleurs.

  + Quelle est la probabilité de recevoir plus de 5 mm?

    *Réponse.* $prob(X > 5) = 1 - F(5) = e^(-5 lambda)$. On obtient le même
    résultat en intégrant la densité de 5 à $oo$. Pour $lambda = 1/10$,
    cette probabilité vaut environ 0,61.
]

// slides/Module_02/02_masse_densite.typ · pages 39
#block(breakable: true)[
  *Quiz sur la quantité de pluie sous une condition*

  - Quelle est la probabilité de recevoir entre 10 et 15 mm sachant que l'on recevra au moins 5 mm?

  *Réponse.* Rappel : $"P"\(A divides B\)= "P"\(A inter B\)\/"P"\(B\)$. Le dessin montre l'inclusion ${ 10 < X < 15 } subset { X gt.eq 5 }$. $ "P"\(10 < X < 15 divides X gt.eq 5\) & = frac("P"\(10 < X < 15 med inter med X gt.eq 5\), "P"\(X gt.eq 5\)) = frac("P"\(10 < X < 15\), "P"\(X gt.eq 5\))\
   & = frac(F\(15\)- F\(10\), 1 - F\(5\)) = frac(\(1 - e^(- 15 lambda)\)-\(1 - e^(- 10 lambda)\), e^(- 5 lambda))\
   & = frac(e^(- 10 lambda) - e^(- 15 lambda), e^(- 5 lambda)) = e^(- 5 lambda) - e^(- 10 lambda) = "P"\(5 < X < 10\). $ $"P"\(X gt.eq 5\)= 1 - F\(5\)$ car $X$ continue. « Absence de mémoire ».
]

// slides/Module_02/02_masse_densite.typ · pages 40
#block(breakable: false)[
  *Quiz sur la lecture des densités et des fonctions de répartition*

  Associez chaque densité à sa fonction de répartition. Numérotez les courbes de chaque rangée de gauche à droite.

  #align(center)[#illustration(image("../slides/Module_02/figures/association.png"), w: 70%, h: 160pt)]

  *Réponse.* La densité 1 correspond à la répartition 2, la densité 2 à la répartition 4, la densité 3 à la répartition 1 et la densité 4 à la répartition 3. « $f\(x\)= 0 arrow.r.double F$ plate \; $f\(x\)$ grande $arrow.r.double F$ monte vite ». Les deux blocs de la densité 2 et les deux montées de la dernière répartition ont des couleurs correspondantes.
]

== Espérance et variance d'une variable aléatoire

// slides/Module_02/03_moments.typ · pages 42
=== Mesures de position et de dispersion

Même si les fonctions de répartition, de densité ou de probabilité spécifient complètement la distribution d'une variable aléatoire, il est utile de s'intéresser aux caractéristiques qui résument les aspects principaux de son comportement :

- tendance centrale;

- dispersion;

- forme.

Notez qu'à partir de maintenant, quand il n'y aura qu'une seule variable aléatoire à l'étude, nous écrirons $F\(x\)$, $p\(x\)$ et $f\(x\)$ au lieu de $F_X\(x\)$, $p_X\(x\)$ et $f_X\(x\)$.

#remark(title: [Complément])[
Tendance centrale $arrow.r "E"\(X\)= mu$ \; dispersion $arrow.r "V"\(X\)= sigma^2$ \; forme $arrow.r$ symétrie, asymétrie…
]

// slides/Module_02/03_moments.typ · pages 43
#definition(title: [Mesure de la tendance centrale])[
L'#strong[espérance] (moyenne théorique) d'une variable aléatoire $X$ est donnée par $ "E"\(X\)= sum_(x in bb(R)_X) x thin p\(x\) $ pour une variable aléatoire discrète,

ou $ "E"\(X\)= integral_(- oo)^oo x f\(x\)thin d x . $ pour une variable aléatoire continue.

La notation la plus fréquente est $"E"\(X\)= mu$.
] <definition-module-02-32>

#remark(title: [Complément])[
Dans le cas discret : « moyenne des valeurs $x$ pondérée par $p\(x\)$ ».
]

// slides/Module_02/03_moments.typ · pages 44
#example(title: [Espérance du résultat d'un lancer de dé], breakable: false)[
  Quelle est l’espérance du résultat d’un dé équilibré à six faces?

  *Réponse.* Les six faces ont la même probabilité.

  $X$ : résultat du dé   $bb(R)_X = { 1\,2\,dots.h\,6 }$. $ p\(x\)= "P"\(X = x\)= cases(delim: "{", 1\/6 & upright("si ") x in bb(R)_X, 0 & upright("sinon")) $ $ "E"\[X\] & = sum_(x in bb(R)_X) x thin p\(x\)= 1 dot.op 1 / 6 + 2 dot.op 1 / 6 + dots.h.c + 6 dot.op 1 / 6\
   & = frac(1 + 2 + 3 + 4 + 5 + 6, 6) = 21 / 6 = #box(stroke: black, inset: 3pt, [$ 3\,5 $]) . $ Attention : $3\,5 in.not bb(R)_X$. $"E"\[X\]$ n'est pas toujours une valeur possible de $X$.
]

// slides/Module_02/03_moments.typ · pages 45
#theorem(title: [Loi des grands nombres])[
  Pour des répétitions indépendantes d'une même expérience donnant une
  variable $X$ d'espérance finie, la moyenne des résultats converge
  presque sûrement vers $expect(X)$ quand le nombre de répétitions tend
  vers l'infini.
]

#example(title: [Obtenir une moyenne égale à l'espérance])[
  En lançant deux fois un dé équilibré, quelle est la probabilité que la
  moyenne observée soit égale à l'espérance de $X$, soit $3\,5$?

  *Réponse.* Les deux résultats doivent avoir une somme de 7. Chacune
  des six valeurs du premier lancer a une seule valeur complémentaire.
  La probabilité est donc $6/36 = 1/6$. Pour une moyenne échantillonnale
  de loi continue, l'égalité exacte avec une valeur fixée a une probabilité
  nulle.
]

// slides/Module_02/03_moments.typ · pages 46
// slides/Module_02/03_moments.typ · pages 47
#example(title: [Quantité moyenne de pluie], breakable: false)[
  La quantité mensuelle $X$ de pluie a pour densité
  $f(x) = lambda e^(-lambda x)$ pour $x > 0$ et zéro ailleurs, avec
  $lambda > 0$. Quelle quantité de pluie attend-on en moyenne?

  *Réponse.* La moyenne est $1/lambda$ millimètre. Par intégration par
  parties,
  $
  expect(X) &= integral_0^oo x lambda e^(-lambda x) thin dif x \
            &= [-x e^(-lambda x)]_0^oo + integral_0^oo e^(-lambda x) thin dif x \
            &= 1/lambda.
  $
  Par exemple, si $lambda = 1/10$, la moyenne vaut 10 mm.

  #align(center)[#illustration(image("../slides/Module_02/figures/figure-10.svg"), w: 83%, h: 140pt)]
]

// slides/Module_02/03_moments.typ · pages 48
#example(title: [Même espérance, dispersions différentes], breakable: true)[
  Deux variables aléatoires peuvent avoir la même espérance, mais l'une peut être beaucoup plus variable que l'autre, i.e., avoir tendance à prendre des valeurs plus éloignées de son espérance que l'autre.

  #strong[#underline[Expérience]] : Rouler 30 dés réguliers. \ $X_1 =$ la valeur indiquée par le premier dé \ $X_2 =$ la moyenne des 30 dés (la somme divisée par 30).

  On peut montrer que $X_1$ et $X_2$ ont la même espérance $\(3\,5\)$. \ Cependant, $X_2$ aura tendance à prendre des valeurs très proches de $3\,5$, alors que $X_1$ peut prendre n'importe quelle valeur entre 1 et 6 avec la même probabilité.

  // slides/Module_02/03_moments.typ · pages 49

  Voici un exemple où on a simulé 12 fois l'expérience à l'aide de R :

  #figure(
    align(center)[#table(
      columns: 3,
      align: (right,right,right,),
      [], [X1], [X2],
      [\[1,\]], [2], [3.633333],
      [\[2,\]], [6], [3.666667],
      [\[3,\]], [4], [3.933333],
      [\[4,\]], [4], [3.633333],
      [\[5,\]], [5], [3.833333],
      [\[6,\]], [6], [3.600000],
      [\[7,\]], [6], [3.400000],
      [\[8,\]], [3], [3.166667],
      [\[9,\]], [2], [3.766667],
      [\[10,\]], [5], [3.066667],
      [\[11,\]], [3], [3.566667],
      [\[12,\]], [1], [3.300000],
    )]
    , kind: table
    )

  // slides/Module_02/03_moments.typ · pages 50

  La figure ci-dessous montre la fonction de probabilité de $X_1$ en bleu et celle de $X_2$ en rouge. Même si les deux v.a. ont la même moyenne, on voit bien que la distribution de $X_2$ est beaucoup plus concentrée autour de 3,5 que celle de $X_1$.

  #align(center)[#illustration(image("../slides/Module_02/figures/des.png"), w: 70%, h: 160pt)]

  *Réponse.* Les graduations de gauche, en bleu, se rapportent à $X_1$ \; celles de droite, en rouge, à $X_2$.
]

// slides/Module_02/03_moments.typ · pages 51
#definition(title: [Mesure de dispersion d'une distribution])[
La #strong[variance] d'une variable aléatoire $X$ est donnée par $ "V"\(X\)= sum_(x in bb(R)_X)\(x - mu\)^2p\(x\) $ pour une variable aléatoire discrète et $ "V"\(X\)= integral_(- oo)^oo\(x - mu\)^2f\(x\)thin d x . $ pour une variable aléatoire continue.

La notation la plus fréquente est $"V"\(X\)= sigma^2$. \ Une quantité très utile qui découle de la variance est l'écart-type, $sigma = sqrt("V"\(X\)) = sqrt(sigma^2)$.
] <definition-module-02-40>

#remark(title: [Complément])[
$mu = "E"\[X\]$. Écart-type : même unité que $X$.
]

// slides/Module_02/03_moments.typ · pages 52
#example(title: [Variance de la quantité de pluie], breakable: true)[
  La quantité de pluie reçue en un mois à cette station est-elle très variable?

  *Réponse.*

  $mu = "E"\[X\]= 1\/lambda$ (voir l'exemple sur la quantité moyenne de pluie). $ "V"\(X\) & = integral_(- oo)^oo\(x - mu\)^2f\(x\)thin d x = integral_0^oo\(x - 1\/lambda\)^2lambda e^(- lambda x) thin d x\
   & = integral_0^oo\(x^2 - 2 x\/lambda + 1\/lambda^2\)lambda e^(- lambda x) thin d x\
   & = underbrace(integral_0^oo lambda x^2 e^(- lambda x) thin d x, "E"\[X^2\]med upright("(par parties)")) - 2 / lambda underbrace(integral_0^oo x lambda e^(- lambda x) thin d x, "E"\[X\]= 1\/lambda) + 1 / lambda^2 underbrace(integral_0^oo lambda e^(- lambda x) thin d x, integral f = 1) . $

  // slides/Module_02/03_moments.typ · pages 53

  $"E"\[X^2\]= integral_0^oo lambda x^2 e^(- lambda x) thin d x$. Par parties : $u = x^2$, $d v = lambda e^(- lambda x) d x$, $d u = 2 x thin d x$, $v = - e^(- lambda x)$. $ "E"\[X^2\] & =\[- x^2 e^(- lambda x)\]_0^oo+ integral_0^oo 2 x e^(- lambda x) thin d x\
   & = 0 + 2 / lambda integral_0^oo x lambda e^(- lambda x) thin d x = 2 / lambda dot.op 1 / lambda = #box(stroke: black, inset: 3pt, [$ 2 / lambda^2 $]) . $ $ "V"\(X\)= 2 / lambda^2 - 2 / lambda dot.op 1 / lambda + 1 / lambda^2 dot.op 1 = 2 / lambda^2 - 2 / lambda^2 + 1 / lambda^2 = #box(stroke: black, inset: 3pt, [$ 1 / lambda^2 $]) . $ $sigma = sqrt("V"\(X\)) = 1\/lambda = mu$. Écart-type aussi grand que la moyenne. Oui, la pluie est assez variable!

  Ex. : $lambda = 1\/10$ : $mu = sigma = 10$ mm. Plus $lambda$ est petit, plus $X$ est variable.
]

== Espérance d'une fonction d'une variable aléatoire

// slides/Module_02/03_moments.typ · pages 55
#definition(title: [Espérance d'une transformée], breakable: false)[
  Soit $X$ une v.a. et posons $Y = H\(X\)$ une fonction de $X$. Alors l'#strong[espérance de $H\(X\)$] (ou de $Y$) est définie par $ "E"\[Y\]= "E"\[H\(X\)\]= sum_(x in bb(R)_X) H\(x\)p\(x\) $ ou $ "E"\[Y\]= "E"\[H\(X\)\]= integral_(- oo)^oo H\(x\)f\(x\)thin d x . $

  Un cas particulier…

  - $H\(X\)=\(X - mu\)^2arrow.r.double "E"\[\(X - mu\)^2\]= "V"\[X\]= sigma^2 =$ variance de $X$.

  Ex. : $Y = X^2 arrow.r.double "E"\[Y\]= "E"\[X^2\]= sum_x x^2 p\(x\)$ ou $integral_(- oo)^oo x^2 f\(x\)thin d x$.
]

// slides/Module_02/03_moments.typ · pages 56
#example(title: [Espérance du carré du résultat d'un dé], breakable: false)[
  Quelle est l’espérance du carré du résultat d’un dé équilibré?

  *Réponse.* $X$ : résultat du dé   $bb(R)_X = { 1\,2\,dots.h\,6 }$. \ $W = X^2$   $bb(R)_W = { 1\,4\,9\,16\,25\,36 }$. $ "E"\[W\]= "E"\[X^2\] & = sum_(x in bb(R)_X) x^2 p\(x\)= 1 dot.op 1 / 6 + 4 dot.op 1 / 6 + dots.h.c + 36 dot.op 1 / 6\
   & = frac(1 + 4 + 9 + 16 + 25 + 36, 6) = #box(stroke: black, inset: 3pt, [$ 91 / 6 $]) approx 15\,17 . $ Attention : $"E"\[X^2\]= 91\/6 eq.not\("E"\[X\]\)^2= 3\,5^2 = 12\,25$.

  Utile pour calculer la variance (voir ci-dessous).
]

// slides/Module_02/03_moments.typ · pages 57
#theorem(title: [Espérance et variance d'une transformation affine], breakable: false)[
  Supposons que $a$ et $b$ sont des constantes.

  - $"E"\[a X + b\]= a "E"\[X\]+ b$

  - $"V"\[X\]= "E"\[X^2\]-\("E"\[X\]\)^2$

  - $"V"\[a X + b\]= a^2 "V"\[X\]$

  $"E"\[2 X + 3\]= 2 "E"\[X\]+ 3$.

  Exemple du dé : $"V"\[X\]= 91\/6 - 3\,5^2 = 35\/12 approx 2\,92$.

  $"V"\[2 X + 3\]= 2^2 "V"\[X\]= 4 "V"\[X\]$. « Le $b$ disparaît : décaler $X$ ne change pas sa dispersion ».
]

// slides/Module_02/03_moments.typ · pages 58
*Démonstrations des identités*

Prouvez $"E"\[a X + b\]= a "E"\[X\]+ b$ dans le cas d'une variable aléatoire continue.

#remark(title: [Complément])[
$H\(X\)= a X + b$. $ "E"\[a X + b\] & = integral_(- oo)^oo\(a x + b\)f\(x\)thin d x\
 & = integral_(- oo)^oo a x f\(x\)thin d x + integral_(- oo)^oo b f\(x\)thin d x\
 & = a underbrace(integral_(- oo)^oo x f\(x\)thin d x, "E"\[X\]) + b underbrace(integral_(- oo)^oo f\(x\)thin d x, 1) = #box(stroke: black, inset: 3pt, [$ a "E"\[X\]+ b $]) . $
]

// slides/Module_02/03_moments.typ · pages 59

Prouvez $"V"\[X\]= "E"\[X^2\]-\("E"\[X\]\)^2$.

#remark(title: [Complément])[
$ "V"\[X\] & = "E"\[\(X - mu\)^2\]= "E"\[X^2 - 2 mu X + mu^2\]\
 & = "E"\[X^2\]- "E"\[2 mu X\]+ "E"\[mu^2\]quad upright("(linéarité de l’espérance)")\
 & = "E"\[X^2\]- 2 mu "E"\[X\]+ mu^2\
 & = "E"\[X^2\]- 2 mu^2 + mu^2 quad upright("car ") "E"\[X\]= mu\
 & = "E"\[X^2\]- mu^2 = #box(stroke: black, inset: 3pt, [$ "E"\[X^2\]-\("E"\[X\]\)^2 $]) . $ Rappel : $"E"\[c\]= c$ si $c$ est une constante.
]

// slides/Module_02/03_moments.typ · pages 60

Prouvez $"V"\[a X + b\]= a^2 "V"\[X\]$.

#remark(title: [Complément])[
$ "V"\[a X + b\] & = "E"\[\(a X + b - "E"\[a X + b\]\)^2\]\
 & = "E"\[\(a X + b -\(a mu + b\)\)^2\]quad upright("car ") "E"\[a X + b\]= a mu + b\
 & = "E"\[\(a X - a mu\)^2\]= "E"\[a^2\(X - mu\)^2\]\
 & = a^2 "E"\[\(X - mu\)^2\]quad upright("(") a^2 upright(" est une constante)")\
 & = #box(stroke: black, inset: 3pt, [$ a^2 "V"\[X\] $]) . $
]

// slides/Module_02/03_moments.typ · pages 61
#example(title: [Revenus d'un barrage], breakable: false)[
  Supposons que les revenus (en centaines de milliers de dollars) générés par un barrage sont bien modélisés par l'équation $R = 10 + 3 X$ (où $X$ est la quantité de pluie). Quelle est la valeur moyenne et l'écart-type de ces revenus? \ Rappel : $"E"\(X\)= 1\/lambda$  $"V"\(X\)= 1\/lambda^2$

  *Réponse.*

  $"E"\[R\]= "E"\[10 + 3 X\]= 10 + 3 "E"\[X\]= 10 + 3\/lambda$.

  $"V"\[R\]= "V"\[10 + 3 X\]= 3^2 "V"\[X\]= 9\/lambda^2$. $sigma_R = sqrt("V"\[R\]) = 3\/lambda$.

  Ex. : $lambda = 1\/10$, $"E"\[R\]= 40 arrow.r 4 thin 000 thin 000$ \$, $sigma_R = 30 arrow.r 3 thin 000 thin 000$ \$.
]

// slides/Module_02/04_reponses.typ · pages 67
#text(size: 10pt)[
  Le support d'origine a été rédigé avec Beamer et une classe fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Anne-Sophie Charest pour le cours STT-1000 ainsi que celles créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900.
]
