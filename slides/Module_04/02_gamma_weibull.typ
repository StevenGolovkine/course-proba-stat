#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 17
#divider[Loi Gamma]

// PDF d’origine, p. 18
#course-page([Loi Gamma])[
Considérons $Y_1\,dots.h\,Y_n$ des variables aléatoires indépendantes et identiquement distribuées (i.i.d.), telles que $Y_i tilde.op exp\(lambda\)$, $forall i = 1\,dots.h\,n$. Alors, $ X = sum_(i = 1)^n Y_i tilde.op upright(G a m m a)\(n\,lambda\). $ #strong[Fonction de densité :] Si $X tilde.op upright(G a m m a)\(n\,lambda\)$, où $n > 0$ et $lambda > 0$, $ f_X\(x\)= cases(delim: "{", frac(lambda, Gamma\(n\))\(lambda x\)^(\(n - 1\))e^(- lambda x)\, & x > 0, 0\, & upright("sinon.")) $ $Gamma\(r\)$ est une fonction un peu complexe en général, mais pour un entier $n$ on a $Gamma\(n\)=\(n - 1\)!$

#strong[Fonction de répartition :] N'a pas de forme explicite.
]
#if notes [
#teacher-note([Loi Gamma])[
#strong[PDF d'origine, p.~18]

$X$ représente le temps avant le $n$-ième événement. Un trait violet traverse le passage sur la densité et la fonction Gamma.
]
]

// PDF d’origine, p. 19
#course-page([Loi Gamma])[
#align(center)[#illustration(image("figures/gamma_densite.svg"), w: 70%, h: 205pt)]

\*notez que le $r$ sur le graphique représente le $n$ dans la fonction de densité présentée plus haut
]

// PDF d’origine, p. 20
#course-page([Loi Gamma])[
#strong[Espérance :] $ upright(E)\(X\)= upright(E)\(Y_1 + dots.h.c + Y_n\)= sum_(i = 1)^n upright(E)\(Y_i\)= sum_(i = 1)^n 1\/lambda = n\/lambda $ #strong[Variance :] $ upright(V)\(X\) & = upright(V)\(Y_1 + dots.h.c + Y_n\)\
 & = sum_(i = 1)^n upright(V)\(Y_i\)+ 2 sum #h(-1em) sum_(i < j) upright(C o v)\(Y_i\,Y_j\)\
 & = sum_(i = 1)^n 1\/lambda^2 + 2 sum #h(-1em) sum_(i < j) 0 = n / lambda^2 $
]
#if notes [
#teacher-note([Loi Gamma])[
#strong[PDF d'origine, p.~20]

Les covariances sont nulles car les $Y_i$ sont indépendantes.
]
]

// PDF d’origine, p. 21
#course-page([Lien avec les processus de Poisson])[
Si les événements surviennent selon un processus de Poisson de taux $lambda$, alors on a que

- le nombre d'événements dans tout intervalle de longueur $t$ est une v.a. suivant une loi de Poisson de moyenne $lambda t$\;

- le temps qui s'écoule entre deux événements (ou avant un premier événement) est une v.a. de loi exponentielle de paramètre $lambda$ et donc de moyenne $1\/lambda$\;

- le temps qui s'écoule entre $n + 1$ événements (ou avant un $n$-ème événement) est une v.a. qui suit une loi $upright(G a m m a)\(n\,lambda\)$.
]
#if notes [
#teacher-note([Lien avec les processus de Poisson])[
#strong[PDF d'origine, p.~21]

$lambda$ est un taux pour une unité de temps et $lambda t = mu$. Dans le deuxième point, « premier » est barré et remplacé par « prochain ». Au troisième point, « entre $n + 1$ événements » est barré.
]
]

// PDF d’origine, p. 22
#course-page([En image])[
Événements qui se produisent selon un processus de Poisson de taux $lambda$ par unité de temps.

#align(center)[#illustration(image("figures/figure-01.svg"), w: 95%, h: 260pt)]
]
#if notes [
#teacher-note([En image])[
#strong[PDF d'origine, p.~22]

Les croix rouges représentent les événements. L'accolade supérieure compte les événements sur cinq unités de temps. Les deux intervalles inférieurs représentent respectivement l'attente du prochain événement et celle du cinquième événement à partir du repère choisi.
]
]

// PDF d’origine, p. 23
#course-page([Exemple])[
Les temps que prend un hacker pour craquer des mots de passe peuvent être vus comme des v.a. indépendantes de loi exponentielle de moyenne 15 minutes. Quelles sont la distribution (loi), la moyenne et la variance du temps qu'il prendra pour craquer les trois mots de passe qui protègent un certain site?
]
#if notes [
#teacher-note([Exemple])[
#strong[PDF d'origine, p.~23]

$Y$ est le temps pour un mot de passe, $Y tilde.op upright(E x p)\(1\/15\)$. $X$ est le temps total, en minutes. $ X = Y_1 + Y_2 + Y_3 tilde.op upright(G a m m a)\(3\,1\/15\). $ $ upright(E)\[X\]= frac(3, 1\/15) = 45 med upright(m i n)\,#h(2em) upright(V)\[X\]= frac(3, \(1\/15\)^2) = 675 med upright(m i n)^2 . $ Les variances s'additionnent par indépendance.
]
]

// PDF d’origine, p. 24
#course-page([Exemple (suite)])[
Si ce hacker a 20 minutes à sa disposition, quelle est la probabilité qu'il craquera 2 mots de passe?
]
#if notes [
#teacher-note([Exemple (suite)])[
#strong[PDF d'origine, p.~24]

$W$ compte les mots de passe craqués en 20 minutes. $W tilde.op upright(P o i s s o n)\(mu\)$ avec $mu = lambda t =\(1\/15\)times 20 = 4\/3$. L'annotation insiste sur le fait qu'on compte des événements. $ upright(P)\(W = 2\)= frac(\(4\/3\)^2e^(- 4\/3), 2 !) = 8 / 9 e^(- 4\/3) tilde.eq 0\,2343 . $
]
]

// PDF d’origine, p. 25
#divider[Loi de Weibull]
#if notes [
#teacher-note([Loi de Weibull])[
#strong[PDF d'origine, p.~25]

Un grand trait violet traverse cette diapositive ainsi que les sept suivantes.
]
]

// PDF d’origine, p. 26
#course-page([Loi de Weibull])[
La loi de Weibull permet de modéliser une situation où la probabilité d'événement n'est pas constante dans le temps comme dans le cas de la loi exponentielle. Par exemple, la probabilité de tomber en panne dans un instant donné ne reste pas constante dans le temps, mais augmente avec l'âge.

Le taux de cette augmentation peut être contrôlé par un des paramètres de la loi (paramètre de forme).
]

// PDF d’origine, p. 27
#course-page([Loi de Weibull])[
Si $X$ suit une loi de $upright(W e i b u l l)\(delta\,beta\,gamma\)$ alors $ f\(x\)= cases(delim: "{", beta / delta (frac(x - gamma, delta))^(beta - 1) exp #h(-1em) {- (frac(x - gamma, delta))^beta}\, & x > gamma, 0\, & upright("sinon.")) $ On appelle $beta$ « paramètre de forme » et $delta$ « paramètre d'échelle ».

Si $gamma = 0$ et $beta = 1$, on retrouve la loi exponentielle de moyenne $delta$!
]

// PDF d’origine, p. 28
#course-page([Fonction de répartition])[
En posant $u = {\(s - gamma\)\/delta }^beta$ dans $integral_(- oo)^x f\(s\)thin d s$, on trouve $ F\(x\)= cases(delim: "{", 0\, & x < gamma, 1 - exp #h(-1em) {- (frac(x - gamma, delta))^beta}\, & x gt.eq gamma .) $ L'espérance et la variance de la loi de Weibull ont des formes un peu compliquées et ne sont pas à l'étude.
]

// PDF d’origine, p. 29
#course-page([Exemple 1])[
Les panneaux de verre installés sur un édifice ont des durées de vie (en années) indépendantes et toutes de loi de $upright(W e i b u l l)\(20\,2\,0\)$. Ces panneaux sont vendus avec une garantie de 5 ans. Quelle est la probabilité qu'un panneau ne dure pas jusqu'à la fin de sa garantie?
]

// PDF d’origine, p. 30
#course-page([Exemple 1 (suite)])[
S'il en coûte 1000\$ pour remplacer un panneau qui ne survit pas jusqu'à la fin de la garantie et que l'on vend 500 tels panneaux, quel est le coût total espéré de la garantie?
]

// PDF d’origine, p. 31
#course-page([Exemple 2])[
On vous dit que la durée de vie de votre iPod (en années) suit une loi de Weibull avec $beta = 3$, $delta = 4$ et $gamma = 0$.

Quelle est la probabilité que votre iPod survive au moins 3 autres années (i) s'il est neuf? (ii) s'il est âgé de 2 ans?
]

// PDF d’origine, p. 32
#course-page([Exemple 2 (suite)])[
Quelle est la durée de vie médiane de tels iPod (c-à-d le 50ème percentile de la distribution, c-à-d le moment tel que 50% des iPod durent moins longtemps et 50% des iPod durent plus longtemps)?
]

]
