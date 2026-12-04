#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 35
#divider[Combinaisons linéaires]

// PDF d’origine, p. 36
#course-page([Deux variables - Espérance])[
Supposons deux v.a. $X$ et $Y$. Soit $W = a_1 X + a_2 Y$. $ upright(E)\(W\)= upright(E)\[a_1 X + a_2 Y\] $ …
]
#if notes [
#teacher-note([Deux variables - Espérance])[
#strong[PDF d'origine, p.~36]

$ upright(E)\(W\) & = sum_x sum_y\(a_1 x + a_2 y\)p\(x\,y\)\
 & = sum_x sum_y\[a_1 x p\(x\,y\)+ a_2 y p\(x\,y\)\]\
 & = sum_x sum_y a_1 x p\(x\,y\)+ sum_x sum_y a_2 y p\(x\,y\)\
 & = sum_x a_1 x sum_y p\(x\,y\)+ sum_y a_2 y sum_x p\(x\,y\). $ Les deux sommes intérieures donnent les lois marginales. La démonstration se poursuit à la page suivante.
]
]

// PDF d’origine, p. 37
#course-page([])[
$  & = sum_x a_1 x p_X\(x\)+ sum_y a_2 y p_Y\(y\)\
 & = a_1 sum_x x p_X\(x\)+ a_2 sum_y y p_Y\(y\)\
 & = #box(stroke: black, inset: 3pt, [$ a_1 upright(E)\[X\]+ a_2 upright(E)\[Y\] $]) . $ Ce résultat est vrai peu importe si $X$ et $Y$ sont indépendantes ou non.

En général : $ upright(E)\[a_0 + a_1 X + a_2 Y\]= a_0 + a_1 upright(E)\[X\]+ a_2 upright(E)\[Y\]. $
]

// PDF d’origine, p. 38
#course-page([Deux variables - Variance])[
$ upright(V)\(W\) & = upright(E)\(W^2\)-\(upright(E)\(W\)\)^2\
 & = upright(E)\[\(a_1 X + a_2 Y\)^2\]-\[upright(E)\(a_1 X + a_2 Y\)\]^2\
 & = upright(E)\(a_1^2 X^2 + 2 a_1 a_2 X Y + a_2^2 Y^2\)-\[a_1 upright(E)\(X\)+ a_2 upright(E)\(Y\)\]^2\
 & = dots.h\
 & = a_1^2 upright(V)\(X\)+ 2 a_1 a_2 "Cov"\(X\,Y\)+ a_2^2 upright(V)\(Y\). $ $ upright(V)\(a_1 X + a_2 Y\)= a_1^2 upright(V)\(X\)+ a_2^2 upright(V)\(Y\)+ 2 a_1 a_2 "Cov"\(X\,Y\) $
]
#if notes [
#teacher-note([Deux variables - Variance])[
#strong[PDF d'origine, p.~38]

On regroupe les termes en $a_1^2$, $a_1 a_2$ et $a_2^2$. Si $X perp Y$, alors $"Cov"\(X\,Y\)= 0$ et $upright(V)\(a_1 X + a_2 Y\)= a_1^2 upright(V)\(X\)+ a_2^2 upright(V)\(Y\)$.
]
]

// PDF d’origine, p. 39
#course-page([Généralisation pour plusieurs variables])[
Soient $X\,dots.h\,X_n$, des variables aléatoires et $a_0\,a_1\,dots.h\,a_n$, des constantes. Soit $Y = a_0 + a_1 X + dots.h + a_n X_n$. Alors $ upright(E)\[Y\] & = a_0 + sum_(i = 1)^n a_i upright(E)\[X_i\]\,\
upright(V)\[Y\] & = sum_(i = 1)^n a_i^2 "Var"\[X_i\]+ 2 sum_j sum_(i < j) a_i a_j "Cov"\(X_i\,X_j\) $ (où $sigma_i^2 = "Var"\(X_i\)$, comme vu précédemment.) \ Si $X\,dots.h\,X_n$ sont des v.a. indépendantes, alors $"Cov"\(X_i\,X_j\)= 0$ et $ upright(V)\[Y\]= sum_(i = 1)^n a_i^2 upright(V)\[X_i\]. $
]
#if notes [
#teacher-note([Généralisation pour plusieurs variables])[
#strong[PDF d'origine, p.~39]

Le second terme de la variance est deux fois la somme de toutes les paires de covariances pondérées.
]
]

// PDF d’origine, p. 40
#course-page([Exemple])[
Soient $X_1\,X_2\,X_3$ les débits de 3 rivières. Soit $Y$ la hausse d'un lac où ces rivières se jettent ou prennent leur source. On peut écrire $ Y = 0\,6 X_1 + 0\,5 X_2 - 1\,6 X_3 . $ On sait que $upright(E)\(X_1\)= 10$, $upright(E)\(X_2\)= 20$, $upright(E)\(X_3\)= 10$, $"Var"\(X_1\)= 4$, $"Var"\(X_2\)= 16$, $"Var"\(X_3\)= 1$, $"Cov"\(X_1\,X_2\)= 1\,6$ et que $X_3$ est indépendante de $X_1$ et de $X_2$.

Calculez l'espérance et la variance de $Y$, la hausse du lac.
]
#if notes [
#teacher-note([Exemple])[
#strong[PDF d'origine, p.~40]

$upright(E)\[Y\]= 0\,6 upright(E)\[X_1\]+ 0\,5 upright(E)\[X_2\]- 1\,6 upright(E)\[X_3\]= 6 + 10 - 16 = 0$. Le calcul de la variance se poursuit à la page suivante.
]
]

// PDF d’origine, p. 41
#course-page([Exemple])[
$ upright(V)\[Y\] & = upright(V)\[0\,6 X_1 + 0\,5 X_2 +\(- 1\,6\)X_3\]\
 & = 0\,6^2 upright(V)\[X_1\]+ 0\,5^2 upright(V)\[X_2\]+\(- 1\,6\)^2upright(V)\[X_3\]\
 & quad + 2 "Cov"\(0\,6 X_1\,0\,5 X_2\)\
 & quad + underbrace(2 "Cov"\(0\,6 X_1\,- 1\,6 X_3\), 0) + underbrace(2 "Cov"\(0\,5 X_2\,- 1\,6 X_3\), 0)\
 & = 0\,6^2 dot.op 4 + 0\,5^2 dot.op 16 +\(- 1\,6\)^2dot.op 1 + 2 dot.op 0\,6 dot.op 0\,5 dot.op 1\,6\
 & = 1\,44 + 4 + 2\,56 + 0\,96 = #box(stroke: black, inset: 3pt, [$ 8\,96 $]) . $ Les termes en $X_3$ dans les covariances s'annulent car $X_1 perp X_3$ et $X_2 perp X_3$.
]

// PDF d’origine, p. 42
#divider[Réponses des exemples]

// PDF d’origine, p. 43
#course-page([Réponses des exemples (1/2)])[
- #strong[Exemple (lois marginales) :] $p_X\(0\)= 0\,4$, $p_X\(1\)= 0\,35$, $p_X\(2\)= 0\,25$\; $p_Y\(0\)= 0\,4$, $p_Y\(1\)= 0\,3$, $p_Y\(2\)= 0\,15$, $p_Y\(3\)= 0\,15$.

- #strong[Exemple (aucune maison sans électricité dans $cal(X)$) :] $upright(P)\(X = 0\)= p_X\(0\)= 0\,4$.

- #strong[Exemple (lois conditionnelles sachant $X = 2$) :] $p_(Y\|2)\(0\)= 0\,4$, $p_(Y\|2)\(1\)= 0\,2$, $p_(Y\|2)\(2\)= 0\,2$, $p_(Y\|2)\(3\)= 0\,2$.

- #strong[Exemple (une maison de $cal(Y)$ sans électricité si 2 maisons de $cal(X)$) :] $upright(P)\(Y = 1\|X = 2\)= 0\,2$.

- #strong[Exemple (espérance et variance conditionnelles sachant $X = 2$) :] $upright(E)\[Y\|2\]= 1\,2$\; $upright(V)\[Y\|2\]= 1\,36$.
]

// PDF d’origine, p. 44
#course-page([Réponses des exemples (2/2)])[
- #strong[Exemple (indépendance de $E_1$ et $E_2$) :] oui, $upright(P)\(E_1 inter E_2\)= 0\,15 = upright(P)\(E_1\)upright(P)\(E_2\)$.

- #strong[Exemple (indépendance de $X$ et $Y$) :] non, par exemple $p\(0\,0\)= 0\,2 eq.not p_X\(0\)p_Y\(0\)= 0\,16$.

- #strong[Un autre exemple (fonction de probabilité conjointe à partir des marginales) :] impossible à déterminer sans hypothèse supplémentaire (par exemple l'indépendance).

- #strong[Exemple (covariance et corrélation) :] $"Cov"\(X\,Y\)= 0\,2075$\; $rho\(X\,Y\)approx 0\,245$.

- #strong[Exemple (rivières et hausse du lac) :] $upright(E)\(Y\)= 0$\; $upright(V)\(Y\)= 8\,96$.
]

// PDF d’origine, p. 45
#divider[Réponses des quiz]

// PDF d’origine, p. 46
#course-page([Réponses des quiz])[
- #strong[Quiz ($"Cov"\(5\,X\)$) :] $"Cov"\(5\,X\)= 0$ (la covariance avec une constante est toujours nulle).

- #strong[Quiz ($"Cov"\(X\,3 Y\)= "Cov"\(Y\,3 X\)$?) :] Vrai, car $"Cov"\(X\,3 Y\)= 3 "Cov"\(X\,Y\)= "Cov"\(Y\,3 X\)$.

- #strong[Quiz (unités de la covariance) :] $""^compose upright(C) times upright("secondes")$.
]

// PDF d’origine, p. 47
#course-page([Bibliographie])[
Ce document est rédigé avec Beamer ainsi qu'une classe \.cls fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Anne-Sophie Charest pour le cours STT-1000 ainsi que celles créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900.

Pour signaler une erreur dans ce document, veuillez écrire à l'adresse : #link("mailto:julien.miron@mat.ulaval.ca")[julien.miron\@mat.ulaval.ca].
]

]
