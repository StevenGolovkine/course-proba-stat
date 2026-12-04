#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 9
#divider[Loi binomiale]

// PDF d’origine, p. 10
#course-page([Loi binomiale])[
On suppose $Y_1\,dots.h\,Y_n$ des variables aléatoires indépendantes de même loi Bernoulli, i.e. $Y_i tilde.op "Bernoulli"\(p\)$, pour tout $i = 1\,dots.h\,n$.

On définit la variable aléatoire $X$ comme étant le nombre total de succès parmi $Y_1\,dots.h\,Y_n$. On peut écrire $ X = sum_(i = 1)^n Y_i $ On dit que $X$ suit une loi binomiale avec paramètres $n$ et $p$, ce qu'on dénote $ X tilde.op "Binomiale"\(n\,p\). $
]
#if notes [
#teacher-note([Loi binomiale])[
#strong[PDF d'origine, p.~10]

$Y_1\,dots.h\,Y_n arrow.r 0\,0\,1\,0\,1\,1\,dots.h$. Exemple : $\(0\,0\,1\,0\,1\,1\)arrow.r X = 3$. Notation : $X tilde.op upright(B I N)\(n\,p\)$.
]
]

// PDF d’origine, p. 11
#course-page([Loi binomiale])[
On veut $p\(x\)= "P"\(X = x\)= "P"\(upright("observer ") x upright(" succès")\)$.

Nous cherchons la probabilité d'avoir $x$ succès, et donc $n - x$ échecs. Puisque les essais sont indépendants, la probabilité de chacun des résultats avec $x$ succès et $n - x$ échec est $ p^x\(1 - p\)^(n - x) $ Il faut prendre en compte le nombre de façons d'avoir $x$ succès parmi $n$ essais. $ binom(n, x) $ Donc, si $X tilde.op "Binomiale"\(n\,p\)$, alors $ p\(x\)= cases(delim: "{", binom(n, x) p^x\(1 - p\)^(n - x)\, & x = 0\,1\,dots.h\,n\,, 0\, & upright("sinon.")) $
]
#if notes [
#teacher-note([Loi binomiale])[
#strong[PDF d'origine, p.~11]

$bb(R)_X = { 0\,1\,2\,dots.h\,n }$. Les deux suites $\(0\,0\,1\,0\,1\)$ et $\(1\,1\,0\,0\,0\)$ donnent toutes deux $X = 2$. \ Ex. : $"P"\(0\,0\,1\,0\,1\)=\(1 - p\)^3p^2$.   $binom(n, x) = frac(n !, x !\(n - x\)!)$.
]
]

// PDF d’origine, p. 12
#course-page([Loi binomiale])[
Vérifiez que $p\(x\)$ donnée plus haut est bien une fonction de probabilité.
]
#if notes [
#teacher-note([Loi binomiale])[
#strong[PDF d'origine, p.~12]

On veut $p\(x\)gt.eq 0$ pour tout $x$ et $sum_(x in bb(R)_X) p\(x\)= 1$. \ $p\(x\)gt.eq 0$ car $binom(n, x) > 0$ et $0 lt.eq p lt.eq 1$. $ sum_(x = 0)^n p\(x\) & = sum_(x = 0)^n binom(n, x) p^x\(1 - p\)^(n - x)\
 & =\(p +\(1 - p\)\)^n= 1^n = 1 . $ Par le théorème du binôme avec $x = p$ et $y = 1 - p$.
]
]

// PDF d’origine, p. 13
#course-page([Loi binomiale])[
#illustration(image("figures/figure-01.svg"), w: 95%, h: 235pt) Dans tous les cas :

- Les valeurs possibles sont $0\,1\,2\,dots.h\,n$.

- La valeur de $x$ avec la plus grande probabilité est $n p$ (arrondi à l'entier le plus près).

- La fonction de probabilité croit jusqu'à $x = n p$ puis décroit par la suite.
]
#if notes [
#teacher-note([Loi binomiale])[
#strong[PDF d'origine, p.~13]

Premier graphique : « Mode : $n p = 5$ », « symétrique si $p = 0\,5$ ». Second graphique : « $n p = 8$ ». Les flèches pointent les bâtons de hauteur maximale.
]
]

// PDF d’origine, p. 14
#course-page([Loi binomiale])[
Si $X tilde.op "Binomiale"\(n\,p\)$, alors $ "E"\(X\) & = sum_x x p\(x\)= sum_(x = 0)^n x binom(n, x) p^x\(1 - p\)^(n - x)\
 & = sum_(x = 1)^n x frac(n !, x !\(n - x\)!) p^x\(1 - p\)^(n - x)\
 & = n p sum_(x = 1)^n frac(\(n - 1\)!, \(x - 1\)!\(n - x\)!) p^(x - 1)\(1 - p\)^(n - x)\
 & = n p sum_(y = 0)^(n - 1) frac(\(n - 1\)!, y !\(n - 1 - y\)!) p^y\(1 - p\)^(n - y - 1)quad upright("en posant ") y = x - 1\
 & = n p $
]
#if notes [
#teacher-note([Loi binomiale])[
#strong[PDF d'origine, p.~14]

« $x = 0$ : terme nul. » Autre méthode : $X = Y_1 + dots.h.c + Y_n$. Par linéarité de $"E"$, $"E"\[X\]= "E"\[Y_1\]+ dots.h.c + "E"\[Y_n\]= p + dots.h.c + p = n p$. \ Dernière égalité de la preuve imprimée : « Pourquoi ? (Prochaine diapo) ».
]
]

// PDF d’origine, p. 15
#course-page([Loi binomiale])[
D'où vient la simplification qui nous permet de passer de l'avant-dernière ligne à la dernière?
]
#if notes [
#teacher-note([Loi binomiale])[
#strong[PDF d'origine, p.~15]

$frac(\(n - 1\)!, y !\(n - 1 - y\)!) = binom(n - 1, y)$. Même forme que la binomiale, avec $n - 1$. $ sum_(y = 0)^(n - 1) binom(n - 1, y) p^y\(1 - p\)^(n - 1 - y)=\(p +\(1 - p\)\)^(n - 1)= 1^(n - 1) = 1 . $ Par le théorème du binôme (avec $n - 1$ au lieu de $n$). Ou : c'est la somme de tous les $p\(y\)$ d'une $upright(B I N)\(n - 1\,p\)$, qui vaut 1. Donc $"E"\(X\)= n p dot.op 1 = n p$.
]
]

// PDF d’origine, p. 16
#course-page([Variance])[
On peut calculer $"V"\(X\)$ de façon similaire à $"E"\(X\)$.

Plus simplement : #strong[Si $X tilde.op "Binomiale"\(n\,p\)$ alors on peut écrire] $ X = Y_1\,+ dots.h + Y_n $ #strong[où les $Y_i$ sont des variables aléatoires de loi Bernoulli(p) indépendantes.] $ "V"\(X\) & = "V" (sum_(i = 1)^n Y_i)\
 & = sum_(i = 1)^n "V"\(Y_i\)quad upright("car ") Y_i perp Y_j\,med i eq.not j\
 & = sum_(i = 1)^n p\(1 - p\)quad upright("car ") Y_i tilde.op "Bernoulli"\(p\)med forall p\
 & = n p\(1 - p\) $
]
#if notes [
#teacher-note([Variance])[
#strong[PDF d'origine, p.~16]

La virgule après $Y_1$ est barrée. Le $forall p$ est entouré et porte l'annotation rouge « $forall i$ ». À côté du calcul : « car $"V"\(Y_i\)= p\(1 - p\)$ (voir Bernoulli) ». Le résultat $n p\(1 - p\)$ est surligné.
]
]

]
