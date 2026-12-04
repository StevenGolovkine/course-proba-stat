#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 21
#divider[Variables aléatoires discrètes]

// PDF d’origine, p. 22
#course-page([Fonction de probabilité/masse])[
#strong[Définition.] Soit $X$ une v.a. #strong[discrète]. On appelle #strong[fonction de probabilité] (ou #strong[fonction de masse], ou #strong[fonction de masse de probabilité]\; PMF, de #emph[probability mass function]) de $X$ la fonction $ p_X : bb(R) arrow.r\[0\,1\] $ qui associe la valeur $ p_X\(x\)= "P"\(X = x\) $ à tout $x in bb(R)$.
]
#if notes [
#teacher-note([Fonction de probabilité/masse])[
#strong[PDF d'origine, p.~22]

$p_X\(3\)= "P"\(X = 3\)$.
]
]

// PDF d’origine, p. 23
#course-page([Exemples])[
Retournons à l'exemple du dé. \ Trouvons $p_X$ et $p_Y$.
]
#if notes [
#teacher-note([Exemples])[
#strong[PDF d'origine, p.~23]

$X$ : résultat du dé, $bb(R)_X = { 1\,2\,dots.h\,6 }$. $Y = - 1$ si 1, 2, 3 et $Y = 1$ si 4, 5, 6 \; $bb(R)_Y = { - 1\,1 }$. $ p_X\(x\)= "P"\(X = x\)= cases(delim: "{", 1\/6 & upright("si ") x in bb(R)_X, 0 & upright("sinon")) #h(2em) sum_x p_X\(x\)= 6 dot.op 1 / 6 = 1 . $ $ p_Y\(y\)= "P"\(Y = y\)= cases(delim: "{", 1\/2 & upright("si ") y in bb(R)_Y, 0 & upright("sinon")) #h(2em) 1 / 2 + 1 / 2 = 1 . $
]
]

// PDF d’origine, p. 24
#course-page([Exemples - suite])[
#v(1pt)
]
#if notes [
#teacher-note([Exemples - suite])[
#strong[PDF d'origine, p.~24]

Autre v.a. sur le même dé. $ W\(e\)= cases(delim: "{", 10 & upright("si ") e in { 2\,4\,6 }, 20 & upright("si ") e in { 3\,5 }, 30 & upright("si ") e = 1) #h(2em) p_W\(w\)= "P"\(W = w\)= cases(delim: "{", 1\/2 & upright("si ") w = 10, 1\/3 & upright("si ") w = 20, 1\/6 & upright("si ") w = 30, 0 & upright("sinon.")) $ $"P"\({ 2\,4\,6 }\)= 3\/6$, $"P"\({ 3\,5 }\)= 2\/6$, $"P"\({ 1 }\)= 1\/6$.
]
]

// PDF d’origine, p. 25
#course-page([])[
$ F_W\(w\)= "P"\(W lt.eq w\)= cases(delim: "{", 0 & upright("si ") w < 10, 1\/2 & upright("si ") 10 lt.eq w < 20, 5\/6 & upright("si ") 20 lt.eq w < 30, 1 & upright("si ") w gt.eq 30) #h(2em) 1 / 2 + 1 / 3 = 5 / 6 $ #illustration(image("figures/figure-03.svg"), w: 83%, h: 175pt)

Escalier $arrow.r.double W$ discrète.
]

// PDF d’origine, p. 26
#course-page([Propriétés de la fonction de probabilité])[
Une fonction $p_X$ peut être une fonction de probabilité pour une v.a. discrète $X$ #strong[si et seulement si] elle satisfait deux propriétés :

+
+
]
#if notes [
#teacher-note([Propriétés de la fonction de probabilité])[
#strong[PDF d'origine, p.~26]

+ $0 lt.eq p_X\(x\)quad forall x in bb(R)$ (« et donc $p_X\(x\)lt.eq 1$ »).

+ $sum_(x_i in bb(R)_X) p_X\(x_i\)= 1$.
]
]

// PDF d’origine, p. 27
#divider[Variables aléatoires continues]

// PDF d’origine, p. 28
#course-page([Fonction de densité])[
#strong[Définition.] Soit $X$ une v.a. continue. On appelle #strong[fonction de densité] (PDF, de #emph[probability density function]) de $X$ la fonction qui associe la valeur $ f_X\(x\)= frac(d, d x) F_X\(x\) $ à tout $x in bb(R)$.
]
#if notes [
#teacher-note([Fonction de densité])[
#strong[PDF d'origine, p.~28]

$f_X\(x\)$ : pente de $F_X$ au point $x$.
]
]

// PDF d’origine, p. 29
#course-page([])[
#strong[Lien entre la fonction de répartition $F_X\(x\)$ et la fonction de densité $f_X\(x\)$]

Par la définition de la fonction de densité $f_X\(x\)$, on remarque : $ F_X\(x\) & = integral_(- oo)^x f_X\(u\)thin d u\
"P"\(a < X lt.eq b\) & = F_X\(b\)- F_X\(a\)= integral_a^b f_X\(u\)thin d u . $ On en déduit donc que la probabilité d'une variable aléatoire continue peut se calculer avec l'intégrale de $f_X\(x\)$.
]
#if notes [
#teacher-note([Page 29])[
#strong[PDF d'origine, p.~29]

$"P"\(- oo < X lt.eq x\)= "P"\(X lt.eq x\)= F_X\(x\)$. « Aire sous la courbe de $f_X$ ».
]
]

// PDF d’origine, p. 30
#course-page([Probabilité = aire sous la densité])[
#align(center)[#illustration(image("figures/aire.jpeg"), w: 70%, h: 160pt)]

$f_X\(x\)$ n'est #strong[pas] une probabilité, mais son intégrale sur une région donne la probabilité que $X$ prenne une valeur dans cette région. \ Ceci veut dire que $f_X\(x\)eq.not "P"\(X = x\)$.
]
#if notes [
#teacher-note([Probabilité = aire sous la densité])[
#strong[PDF d'origine, p.~30]

Aire à gauche de $c$ : $F_X\(c\)= "P"\(X lt.eq c\)= integral_(- oo)^c f_X\(u\)thin d u$. Aire entre $a$ et $b$ : $integral_a^b f_X\(u\)thin d u = "P"\(a < X lt.eq b\)$. Exemple : $"P"\(X = a\)= 0$ mais $f_X\(a\)> 0$.
]
]

// PDF d’origine, p. 31–32
#if not notes [
#course-page([Propriétés d'une fonction de densité])[
+ $f_X\(x\)gt.eq 0$ pour tout $x in bb(R)$

+ $integral_(- oo)^oo f_X\(x\)thin d x = 1$

+ $f_X\(x\)$ est continue par morceaux

+ si $x in.not bb(R)_X$, alors $f_X\(x\)= 0$
]
]
#course-page([Propriétés d'une fonction de densité])[
+ $f_X\(x\)gt.eq 0$ pour tout $x in bb(R)$

+ $integral_(- oo)^oo f_X\(x\)thin d x = 1$

+ $f_X\(x\)$ est continue par morceaux

+ si $x in.not bb(R)_X$, alors $f_X\(x\)= 0$

Comme $integral_a^a f_X\(u\)thin d u = 0$, alors $"P"\(X = a\)= 0$ pour tout $a in bb(R)$ dans le cas d'une v.a. continue. Ceci implique que $ "P"\(a < X < b\)\
"P"\(a < X lt.eq b\)\
"P"\(a lt.eq X < b\)\
"P"\(a lt.eq X lt.eq b\)} = integral_a^b f_X\(u\)thin d u . $
]
#if notes [
#teacher-note([Propriétés d'une fonction de densité])[
#strong[PDF d'origine, p.~31--32]

Une densité peut être supérieure à 1. Exemple dessiné : $f\(x\)= 2 x$ sur $\[0\,1\]$, aire du triangle $= 1 dot.op 2\/2 = 1$. L'intégrale sur $bb(R)$ vaut $"P"\(X in bb(R)\)= 1$. « $<$ ou $lt.eq$ : même probabilité (seulement pour une v.a. continue!) ».
]
]

// PDF d’origine, p. 33
#course-page([Exemple 4])[
#strong[QUIZ!]

Soit une v.a. $X$ continue pouvant prendre toute valeur dans l'intervalle $\[0\,20\]$. On vous dit que

- tous les intervalles de même longueur dans $\[0\,10\)$ sont équiprobables,

- tous les intervalles de même longueur dans $\[10\,20\]$ sont équiprobables,

- tous les intervalles dans $\[10\,20\]$ sont deux fois plus probables qu'un intervalle de même longueur dans $\[0\,10\)$.

Déterminez la densité de $X$, sa fonction de répartition, et évaluez $"P"\(5 < X < 12\)$.
]
#if notes [
#teacher-note([Exemple 4])[
#strong[PDF d'origine, p.~33]

Le schéma montre deux rectangles, de hauteur $h$ et $2 h$. $f_X\(x\)= cases(delim: "{", h & upright("si ") 0 lt.eq x < 10, 2 h & upright("si ") 10 lt.eq x lt.eq 20, 0 & upright("sinon."))$ « Que vaut $h$? »
]
]

// PDF d’origine, p. 34
#course-page([])[
On sait que $integral_(- oo)^(+ oo) f_X\(x\)thin d x = 1$. $ underbrace(\(10 - 0\)h, upright("aire rectangle 1")) + underbrace(\(20 - 10\)thin 2 h, upright("aire rectangle 2")) = 1 $ $ 10 h + 20 h = 1 med arrow.r.double med 30 h = 1 med arrow.r.double med #box(stroke: black, inset: 3pt, [$ h = 1\/30 $]) $

#columns((0.52fr, 0.40fr,), [$f_X\(x\)= cases(delim: "{", 1\/30 & upright("si ") 0 lt.eq x < 10, 1\/15 & upright("si ") 10 lt.eq x lt.eq 20, 0 & upright("sinon"))$], [#illustration(image("figures/figure-04.svg"), w: 83%, h: 175pt)

Vérif : $1\/3 + 2\/3 = 1$.])
]

// PDF d’origine, p. 35
#course-page([])[
$F_X\(x\)= "P"\(X lt.eq x\)= integral_(- oo)^x f_X\(u\)thin d u$

#columns((0.69fr, 0.30fr,), [Si $x < 0$ : $ F_X\(x\)= integral_(- oo)^x f_X\(u\)thin d u = integral_(- oo)^x 0 thin d u = 0 . $], [#illustration(image("figures/figure-05.svg"), w: 83%, h: 175pt)])

#columns((0.69fr, 0.30fr,), [Si $0 lt.eq x < 10$ : $ F_X\(x\) & = integral_(- oo)^0 0 thin d u + integral_0^x 1 / 30 thin d u\
 & = 0 + 1 / 30\[u\]_0^x= #box(stroke: black, inset: 3pt, [$ x\/30 $]) . $], [#illustration(image("figures/figure-06.svg"), w: 83%, h: 175pt)])
]

// PDF d’origine, p. 36
#course-page([])[
#columns((0.65fr, 0.30fr,), [Si $10 lt.eq x lt.eq 20$ : $ F_X\(x\) & = integral_(- oo)^0 0 thin d u + integral_0^10 1 / 30 thin d u + integral_10^x 1 / 15 thin d u\
 & = 0 + 1 / 30\[u\]_0^10+ 1 / 15\[u\]_10^x\
 & = 10 / 30 + frac(x - 10, 15) = frac(5 + x - 10, 15)\
 & = #box(stroke: black, inset: 3pt, [$ frac(x - 5, 15) $]) . $ #illustration(image("figures/figure-07.svg"), w: 83%, h: 175pt)], [Si $x > 20$ : $ F_X\(x\)= "P"\(X lt.eq x\)= 1 $ (toute l'aire).])
]

// PDF d’origine, p. 37
#course-page([])[
#columns((0.53fr, 0.37fr,), [$F_X\(x\)= cases(delim: "{", 0 & upright("si ") x < 0, x\/30 & upright("si ") 0 lt.eq x < 10, \(x - 5\)\/15 & upright("si ") 10 lt.eq x lt.eq 20, 1 & upright("si ") x > 20)$], [#illustration(image("figures/figure-08.svg"), w: 83%, h: 175pt)])

$ "P"\(5 < X < 12\) & = F_X\(12\)- F_X\(5\)\
 & = frac(12 - 5, 15) - 5 / 30 = 14 / 30 - 5 / 30 = 9 / 30 = #box(stroke: black, inset: 3pt, [$ 3 / 10 $]) . $

#columns((0.63fr, 0.30fr,), [Autre méthode : aire $= 5 dot.op 1 / 30 + 2 dot.op 1 / 15 = frac(5 + 4, 30) = 3 / 10$.], [#illustration(image("figures/figure-09.svg"), w: 83%, h: 175pt)])
]

// PDF d’origine, p. 38
#course-page([Exemple 5 : Retour à l'exemple de la pluie])[
La fonction de répartition de la quantité de pluie mensuelle reçue à la station est définie par $F\(x\)= 1 - e^(- lambda x)$ si $x gt.eq 0$, et 0 ailleurs.

- Quelle est la densité de $X$?

- Quelle est la probabilité que la quantité de pluie reçue excède 5 mm?
]
#if notes [
#teacher-note([Exemple 5 : Retour à l'exemple de la pluie])[
#strong[PDF d'origine, p.~38]

$f\(x\)= frac(d, d x) F\(x\)= frac(d, d x)\(1 - e^(- lambda x)\)= lambda e^(- lambda x)$. Ainsi $f\(x\)= lambda e^(- lambda x)$ si $x > 0$, et 0 sinon.

$1^compose$ $"P"\(X > 5\)= 1 - "P"\(X lt.eq 5\)= 1 - F\(5\)= 1 -\(1 - e^(- 5 lambda)\)= e^(- 5 lambda)$. \ $2^compose$ $"P"\(X > 5\)= integral_5^oo lambda e^(- lambda x) thin d x =\[- e^(- lambda x)\]_5^oo= 0 -\(- e^(- 5 lambda)\)= e^(- 5 lambda)$.

Exemple : $lambda = 1\/10$, $"P"\(X > 5\)= e^(- 0\,5) approx 0\,61$.
]
]

// PDF d’origine, p. 39
#course-page([])[
#strong[QUIZ!]

- Quelle est la probabilité de recevoir entre 10 et 15 mm sachant que l'on recevra au moins 5 mm?
]
#if notes [
#teacher-note([Page 39])[
#strong[PDF d'origine, p.~39]

Rappel : $"P"\(A divides B\)= "P"\(A inter B\)\/"P"\(B\)$. Le dessin montre l'inclusion ${ 10 < X < 15 } subset { X gt.eq 5 }$. $ "P"\(10 < X < 15 divides X gt.eq 5\) & = frac("P"\(10 < X < 15 med inter med X gt.eq 5\), "P"\(X gt.eq 5\)) = frac("P"\(10 < X < 15\), "P"\(X gt.eq 5\))\
 & = frac(F\(15\)- F\(10\), 1 - F\(5\)) = frac(\(1 - e^(- 15 lambda)\)-\(1 - e^(- 10 lambda)\), e^(- 5 lambda))\
 & = frac(e^(- 10 lambda) - e^(- 15 lambda), e^(- 5 lambda)) = e^(- 5 lambda) - e^(- 10 lambda) = "P"\(5 < X < 10\). $ $"P"\(X gt.eq 5\)= 1 - F\(5\)$ car $X$ continue. « Absence de mémoire ».
]
]

// PDF d’origine, p. 40
#course-page([])[
#strong[QUIZ!]

Associez chaque densité avec la bonne répartition.

#align(center)[#illustration(image("figures/association.png"), w: 70%, h: 160pt)]
]
#if notes [
#teacher-note([Page 40])[
#strong[PDF d'origine, p.~40]

Ligne du haut : $f\(x\)$, densités 1, 2, 3, 4 de gauche à droite. Ligne du bas : $F\(x\)$, avec les numéros manuscrits des densités correspondantes 3, 1, 4, 2. « $f\(x\)= 0 arrow.r.double F$ plate \; $f\(x\)$ grande $arrow.r.double F$ monte vite ». Les deux blocs de la densité 2 et les deux montées de la dernière répartition ont des couleurs correspondantes.
]
]

]
