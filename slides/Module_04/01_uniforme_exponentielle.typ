#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 1
#title-slide(extra: [Département de mathématiques et de statistique])

// PDF d’origine, p. 2
#divider[Loi uniforme]

// PDF d’origine, p. 3
#course-page([Loi uniforme])[
Il s'agit de la loi d'une variable aléatoire

- qui peut prendre toutes les valeurs possibles dans un intervalle $\[a\,b\]$\;

- dont tous les intervalles de même longueur sont équiprobables.

#strong[Fonction de densité :] $ f\(x\)= cases(delim: "{", frac(1, b - a)\, & a lt.eq x lt.eq b, 0\, & upright("sinon.")) $ $ upright(E)\(X\)= frac(a + b, 2) #h(2em) #h(2em) upright(V)\(X\)= frac(\(b - a\)^2, 12) $
]
#if notes [
#teacher-note([Loi uniforme])[
#strong[PDF d'origine, p.~3]

$X tilde.op U\(a\,b\)$ avec $b > a$. Le croquis représente un rectangle de hauteur $1\/\(b - a\)$ sur $\[a\,b\]$. Le mot « équiprobables » et les deux moments sont surlignés.
]
]

// PDF d’origine, p. 4
#course-page([])[
Montrez les résultats pour $upright(E)\(X\)$ et $upright(V)\(X\)$.
]
#if notes [
#teacher-note([Page 4])[
#strong[PDF d'origine, p.~4]

$ upright(E)\[X\]= integral_(- oo)^(+ oo) x f\(x\)thin d x = frac(1, b - a) [x^2 / 2]_a^b = frac(\(b - a\)\(b + a\), 2\(b - a\)) = frac(a + b, 2) . $ La densité est nulle hors de $\[a\,b\]$. Pour $upright(V)\[X\]= upright(E)\[X^2\]- upright(E)\[X\]^2$, $ upright(E)\[X^2\]= frac(1, b - a) [x^3 / 3]_a^b = frac(\(b - a\)\(a^2 + a b + b^2\), 3\(b - a\)) = frac(a^2 + a b + b^2, 3) . $ La page manuscrite suivante termine la preuve.
]
]

// PDF d’origine, p. 5
#course-page([])[
$ upright(V)\[X\] & = upright(E)\[X^2\]- upright(E)\[X\]^2= frac(a^2 + a b + b^2, 3) - (frac(a + b, 2))^2\
 & = frac(4 a^2 + 4 a b + 4 b^2 - 3 a^2 - 6 a b - 3 b^2, 12)\
 & = frac(a^2 - 2 a b + b^2, 12) = #box(stroke: black, inset: 3pt, [$ frac(\(b - a\)^2, 12) $]) . $ #strong[Rappel :] $\(a + b\)^2= a^2 + 2 a b + b^2$   $b^3 - a^3 =\(b - a\)\(a^2 + a b + b^2\)$.
]

// PDF d’origine, p. 6
#course-page([Loi uniforme])[
#strong[Fonction de répartition :] $ F\(x\) & = integral_(- oo)^x f\(s\)thin d s\
 & = cases(delim: "{", integral_(- oo)^x 0 thin d s\, & x < a, integral_(- oo)^a 0 thin d s + integral_a^x frac(1, b - a) thin d s\, & a lt.eq x < b, integral_(- oo)^a 0 thin d s + integral_a^b frac(1, b - a) thin d s + integral_b^x 0 thin d s\, & x gt.eq b .)\
 & = cases(delim: "{", 0\, & x < a, frac(x - a, b - a)\, & a lt.eq x < b, 1\, & x gt.eq b .) $
]
#if notes [
#teacher-note([Loi uniforme])[
#strong[PDF d'origine, p.~6]

Pour $a lt.eq x lt.eq b$, $upright(P)\(X lt.eq x\)= F\(x\)=\(x - a\)\/\(b - a\)$ est l'aire du rectangle vert. Le rectangle de droite représente $upright(P)\(X > x\)=\(b - x\)\/\(b - a\)$.
]
]

// PDF d’origine, p. 7
#course-page([Exemple])[
La puissance de calcul demandée à un processeur lors de l'exécution d'une tâche peut être n'importe quelle valeur entre 1,5 et 2 GHz, et chaque valeur dans cet intervalle est équiprobable.

Quelle est la probabilité que la puissance demandée excède 1,8 GHz?

Quelle est l'espérance de la puissance demandée?
]
#if notes [
#teacher-note([Exemple])[
#strong[PDF d'origine, p.~7]

L'annotation précise « les intervalles de même longueur sont équiprobables ». $X$ est la puissance demandée en GHz, $X tilde.op U\(1\,5 thin\;2\)$. $ upright(P)\(X > 1\,8\)= frac(2 - 1\,8, 2 - 1\,5) = frac(0\,2, 0\,5) = 0\,4\,quad 1 - F\(1\,8\)= 1 - frac(1\,8 - 1\,5, 2 - 1\,5) = 0\,4 . $ $ upright(E)\[X\]=\(1\,5 + 2\)\/2 = 1\,75 med upright(G H z) . $ Le croquis hachure la partie du rectangle comprise entre $1\,8$ et $2$.
]
]

// PDF d’origine, p. 8
#divider[Loi exponentielle]

// PDF d’origine, p. 9
#course-page([Loi exponentielle])[
Il s'agit d'une loi liée à la loi de Poisson.

- Soit $Y$, le nombre d'événements dans un intervalle de temps de longueur $t$. Quand on dit que les événements surviennent selon un processus de Poisson, on suppose que $Y tilde.op upright(P o i s s o n)\(lambda t\)$.

- Soit $X$, le #strong[temps] qui s'écoule entre deux événements.

Alors on peut montrer que $X$ suit une #strong[loi exponentielle de taux $lambda$], dont la densité est donnée par $ f\(x\)= cases(delim: "{", lambda e^(- lambda x)\, & x > 0, 0\, & upright("sinon.")) $
]
#if notes [
#teacher-note([Loi exponentielle])[
#strong[PDF d'origine, p.~9]

$X tilde.op upright(E x p)\(lambda\)$. « Temps avant le prochain événement ». $lambda$ est le taux, soit le nombre moyen d'événements par unité de temps.
]
]

// PDF d’origine, p. 10
#course-page([Loi exponentielle])[
$ upright(E)\(X\) & = integral_(- oo)^oo f\(x\)thin d x\
 & = integral_(- oo)^0 x 0 thin d x + integral_0^oo x lambda e^(- lambda x) thin d x\
upright("(posons ") y = lambda x upright(")") #h(2em) & = 0 + 1 / lambda integral_(0 times lambda)^(oo times lambda) y e^(- y) thin d y\
upright("(int. par parties)") #h(2em) & = 1 / lambda {[- y e^(- y)]_0^oo + integral_0^oo e^(- y) thin d y}\
 & = 1 / lambda $
]
#if notes [
#teacher-note([Loi exponentielle])[
#strong[PDF d'origine, p.~10]

$d y = lambda thin d x$. À l'avant-dernière ligne, l'annotation donne $lambda^(- 1)\(0 + 1\)$.
]
]

// PDF d’origine, p. 11
#course-page([Loi exponentielle])[
Pour la variance : $ upright(E)\(X^2\) & = integral_(- oo)^oo x^2 f\(x\)thin d x\
 & = integral_(- oo)^0 x^2 0 thin d x + integral_0^oo x^2 lambda e^(- lambda x) thin d x\
upright("(par parties 2 fois)") #h(2em) & = 2 / lambda^2\
arrow.r.double med upright(V)\(X\) & = 2 / lambda^2 - (1 / lambda)^2 = 1 / lambda^2 $
]
#if notes [
#teacher-note([Loi exponentielle])[
#strong[PDF d'origine, p.~11]

Rappel manuscrit : $upright(V)\(X\)= upright(E)\(X^2\)- upright(E)\(X\)^2$.
]
]

// PDF d’origine, p. 12
#course-page([Loi exponentielle])[
La fonction de répartition : $ F\(x\) & = integral_(- oo)^x f\(s\)thin d s\
 & = cases(delim: "{", integral_(- oo)^x 0 thin d s\, & x < 0, integral_(- oo)^0 0 thin d s + integral_0^x lambda e^(- lambda s) thin d s\, & x gt.eq 0 .)\
 & = cases(delim: "{", 0\, & x < 0, 1 - e^(- lambda x)\, & x gt.eq 0 .) $
]
#if notes [
#teacher-note([Loi exponentielle])[
#strong[PDF d'origine, p.~12]

Pour $x gt.eq 0$, $upright(P)\(X > x\)= e^(- lambda x)$.
]
]

// PDF d’origine, p. 13
#course-page([Loi exponentielle])[
#columns((1fr, 1fr), [#align(center)[#illustration(image("figures/exponentielle_densite.svg"), w: 100%, h: 230pt)]], [#align(center)[#illustration(image("figures/exponentielle_repartition.svg"), w: 100%, h: 230pt)]])
]

// PDF d’origine, p. 14
#course-page([Exemple])[
On suppose que le temps d'attente entre le passage de 2 bateaux sous un pont-levis suit une loi exponentielle de moyenne 3 heures. Quelle est la probabilité que plus de 6 heures s'écoulent entre le passage de 2 bateaux?

Quelle est la probabilité que 4 bateaux passent en 15 heures?
]
#if notes [
#teacher-note([Exemple])[
#strong[PDF d'origine, p.~14]

$X$ est le temps entre deux bateaux, en heures. $lambda = 1\/upright(E)\[X\]= 1\/3$. $ upright(P)\(X > 6\)= 1 - F\(6\)= 1 -\(1 - e^(- 6\/3)\)= e^(- 2) tilde.eq 0\,1353 . $ Autre méthode inscrite : $integral_6^oo 1 / 3 e^(- x\/3) thin d x$. $Y$ compte les bateaux en 15 heures : $Y tilde.op upright(P o i s s o n)\(mu\)$, $mu =\(1\/3\)times 15 = 5$. $ upright(P)\(Y = 4\)= e^(- 5) 5^4\/4 ! tilde.eq 0\,1755 . $
]
]

// PDF d’origine, p. 15
#course-page([Loi exponentielle])[
La loi exponentielle est #strong[la seule loi continue sans mémoire] : $ upright(P)\(X > x + s divides X > s\) & = frac(upright(P)\(X > x + s upright(" et ") X > s\), upright(P)\(X > s\))\
 & = frac(upright(P)\(X > x + s\), upright(P)\(X > s\)) = frac(1 - F_X\(x + s\), 1 - F_X\(s\))\
 & = frac(1 - { 1 - exp\(- lambda { x + s }\)}, 1 - { 1 - exp\(- lambda s\)}) = frac(exp\(- lambda { x + s }\), exp\(- lambda s\))\
 & = e^(- lambda x - lambda s -\(- lambda s\)) = e^(- lambda x)\
 & = 1 -\(1 - e^(- lambda x)\)= upright(P)\(X > x\) $
]
#if notes [
#teacher-note([Loi exponentielle])[
#strong[PDF d'origine, p.~15]

Exemple du manuscrit : $upright(P)\(X > 10 divides X > 6\)= upright(P)\(X > 4\)$. On « oublie » le temps déjà écoulé.
]
]

// PDF d’origine, p. 16
#course-page([Exemple])[
La loi exponentielle est souvent utilisée pour modéliser la durée de vie des ampoules électriques. On vous dit que la durée de vie d'une certaine ampoule suit une loi exponentielle de moyenne 1000 heures. On vous dit que cette ampoule fonctionne toujours après 500 heures. Quelle est la probabilité qu'elle survivra au moins 1000 autres heures?
]
#if notes [
#teacher-note([Exemple])[
#strong[PDF d'origine, p.~16]

$X$ est la durée de vie de l'ampoule en heures. $X tilde.op upright(E x p)\(1\/1000\)$. $ upright(P)\(X gt.eq 1500 divides X gt.eq 500\) & = upright(P)\(X gt.eq 1000\)quad upright("(sans mémoire)")\
 & = 1 - F\(1000\)= 1 -\(1 - e^(- 1000\/1000)\)= e^(- 1) tilde.eq 0\,3679 . $
]
]

]
