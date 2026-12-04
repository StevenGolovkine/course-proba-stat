#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 25
#divider[La covariance et la corrélation]

// PDF d’origine, p. 26
#course-page([Covariance])[
Si $X$ et $Y$ ne sont pas indépendantes, on peut mesurer leur association linéaire.

#strong[Définition.] La covariance entre deux v.a. $X$ et $Y$, dénotée $sigma_(X\,Y)$ ou $"Cov"\(X\,Y\)$, est donnée par $ sigma_(X Y) = "Cov"\(X\,Y\)= upright(E)\[\(X - upright(E)\(X\)\)\(Y - upright(E)\(Y\)\)\]. $

On peut également écrire la covariance sous la forme suivante : $ "Cov"\(X\,Y\)= upright(E)\[X Y\]- upright(E)\[X\]upright(E)\[Y\]. $ La preuve est similaire à celle de $upright(V)\(X\)= upright(E)\(X^2\)- upright(E)\(X\)^2$.
]
#if notes [
#teacher-note([Covariance])[
#strong[PDF d'origine, p.~26]

Rappel : $upright(V)\(X\)= upright(E)\[\(X - upright(E)\(X\)\)^2\]= upright(E)\[X X\]- upright(E)\[X\]upright(E)\[X\]$.
]
]

// PDF d’origine, p. 27
#course-page([Interprétation de la valeur de la covariance])[
- #strong[Association positive :] Une valeur $sigma_(X Y) > 0$ signifie que les deux v.a. ont tendance à prendre des valeurs supérieures (ou inférieures) à leur moyenne respective en même temps.

- #strong[Association négative :] Une valeur $sigma_(X Y) < 0$ signifie que $X$ a tendance à prendre des valeurs supérieures à sa moyenne quand $Y$ prend des valeurs inférieures à sa moyenne et vice-versa.

#strong[Unités :] l'unité de mesure de $"Cov"\(X\,Y\)$ est l'unité de mesure de $X$ multipliée par l'unité de mesure de $Y$. C'est donc assez difficile à interpréter…
]
#if notes [
#teacher-note([Interprétation de la valeur de la covariance])[
#strong[PDF d'origine, p.~27]

Les deux croquis placent en pointillés les droites $x = mu_X$ et $y = mu_Y$ pour illustrer les tendances positive et négative. Exemple d'unité : degrés Celsius multipliés par des secondes.
]
]

// PDF d’origine, p. 28
#course-page([Propriétés de la covariance])[
- $"Cov"\(X\,X\)= "Var"\(X\)$

- $"Cov"\(a X\,b Y\)= a b "Cov"\(X\,Y\)$

- $"Cov"\(X + c\,Y + d\)= "Cov"\(X\,Y\)$

- $upright(V)\(X + Y\)= upright(V)\(X\)+ upright(V)\(Y\)+ 2 "Cov"\(X\,Y\)$

- $upright(V)\(X - Y\)= upright(V)\(X\)+ upright(V)\(Y\)- 2 "Cov"\(X\,Y\)$

- $upright(V)\(a_0 + a_1 X + dots.h.c + a_k X_k\)= a_1^2 sigma_1^2 + dots.h.c + a_k^2 sigma_k^2 + 2 sum_(i < i') sum a_i a_(i') "Cov"\(X_i\,X_(i')\)$
]
#if notes [
#teacher-note([Propriétés de la covariance])[
#strong[PDF d'origine, p.~28]

Un trait bleu traverse les propriétés.
]
]

// PDF d’origine, p. 29
#course-page([])[
#strong[QUIZ!]

- Que peut-on dire de $"Cov"\(5\,X\)$?

- Vrai ou Faux : $"Cov"\(X\,3 Y\)= "Cov"\(Y\,3 X\)$?

- Si $X$ est mesurée en $""^compose upright(C)$ et $Y$ en secondes, quelles sont les unités de la covariance?
]
#if notes [
#teacher-note([Page 29])[
#strong[PDF d'origine, p.~29]

Un trait bleu traverse le quiz. Les réponses sont données p.~46.
]
]

// PDF d’origine, p. 30
#course-page([Coefficient de corrélation])[
Mesure standardisée de la covariance :

#strong[Définition.] Le coefficient de corrélation entre deux variables aléatoires $X$ et $Y$ est donné par $ rho = frac("Cov"\(X\,Y\), sqrt(upright(V)\[X\]upright(V)\[Y\])) = frac(sigma_(X Y), sigma_X sigma_Y) . $

#strong[Propriétés :]

- $- 1 lt.eq rho lt.eq 1$

- Si $X perp Y$, alors $"Cov"\(X\,Y\)= 0$ et donc $rho = 0$. \ (théorème 3.2, p.~97)
]
#if notes [
#teacher-note([Coefficient de corrélation])[
#strong[PDF d'origine, p.~30]

Le coefficient n'a pas d'unité. Les deux croquis montrent une droite de pente négative lorsque $rho = - 1$ et positive lorsque $rho = 1$.
]
]

// PDF d’origine, p. 31
#course-page([])[
#align(center)[#illustration(image("figures/figure-01.svg"), w: 100%, h: 361pt)]
]

// PDF d’origine, p. 32
#course-page([Retour à l'exemple])[
Calculer la covariance et la corrélation entre le nombre de maisons sans électricité dans le réseau $cal(X)$ et le nombre de maisons sans électricité dans le réseau $cal(Y)$.
]
#if notes [
#teacher-note([Retour à l'exemple])[
#strong[PDF d'origine, p.~32]

$"Cov"\(X\,Y\)= upright(E)\[X Y\]- upright(E)\[X\]upright(E)\[Y\]$. On a $upright(E)\[X\]= 0\,85$ et $upright(E)\[Y\]= 0\(0\,4\)+ 1\(0\,3\)+ 2\(0\,15\)+ 3\(0\,15\)= 1\,05$. La loi de $W = X Y$ s'obtient en regroupant les paires selon leur produit.

#figure(
  align(center)[#table(
    columns: 7,
    align: (right,right,right,right,right,right,right,),
    table.header([$w$], [0], [1], [2], [3], [4], [6],),
    table.hline(),
    [$upright(P)\(W = w\)$], [0,6], [0,1], [0,1], [0,1], [0,05], [0,05],
  )]
  , kind: table
  )

Par exemple : $upright(P)\(W = 0\)= p_X\(0\)+ p\(1\,0\)+ p\(2\,0\)$ et $upright(P)\(W = 2\)= p\(1\,2\)+ p\(2\,1\)$.
]
]

// PDF d’origine, p. 33
#course-page([Retour à l'exemple (suite)])[
$ upright(E)\[X Y\] & = upright(E)\[W\]= sum_(w in R_W) w p_W\(w\)\
 & = 0\(0\,6\)+ 1\(0\,1\)+ 2\(0\,1\)+ 3\(0\,1\)+ 4\(0\,05\)+ 6\(0\,05\)= 1\,1\,\
"Cov"\(X\,Y\) & = 1\,1 - 0\,85 dot.op 1\,05 = #box(stroke: black, inset: 3pt, [$ 0\,2075 $])\,\
upright(E)\[X^2\] & = 0^2\(0\,4\)+ 1^2\(0\,35\)+ 2^2\(0\,25\)= 1\,35\,\
upright(V)\(X\) & = 1\,35 - 0\,85^2 = 0\,6275\,\
upright(E)\[Y^2\] & = 0^2\(0\,4\)+ 1^2\(0\,3\)+ 2^2\(0\,15\)+ 3^2\(0\,15\)= 2\,25\,\
upright(V)\(Y\) & = 2\,25 - 1\,05^2 = 1\,1475 . $ $rho_(X\,Y) = frac("Cov"\(X\,Y\), sqrt(upright(V)\(X\)upright(V)\(Y\))) = frac(0\,2075, sqrt(0\,6275 dot.op 1\,1475)) approx 0\,2445$  Faible association positive.
]

// PDF d’origine, p. 34
#course-page([Attention!])[
Deux pièges à éviter au sujet de la corrélation :

- $rho\(X\,Y\)= 0 med arrow.r.double.not X perp Y$

- $rho\(X\,Y\)$ mesure la corrélation linéaire. Deux variables peuvent être reliées sans que $rho\(X\,Y\)$ ne puisse le détecter.
]
#if notes [
#teacher-note([Attention!])[
#strong[PDF d'origine, p.~34]

#figure(
  align(center)[#table(
    columns: 4,
    align: (center,center,center,center,),
    table.header([$p\(x\,y\)$], [$0$], [$1$], [$2$],),
    table.hline(),
    [0], [0], [1/4], [0],
    [1], [1/4], [0], [1/4],
    [2], [0], [1/4], [0],
  )]
  , kind: table
  )

$upright(E)\[X\]= upright(E)\[Y\]= 1$, $upright(E)\[X Y\]= 2\(1\/4\)+ 2\(1\/4\)= 1$, donc $"Cov"\(X\,Y\)= 0$ et $rho = 0$. Or $p\(0\,0\)= 0 eq.not p_X\(0\)p_Y\(0\)= 1\/16$. Les variables sont dépendantes. Le second croquis illustre un nuage en U avec $rho approx 0$.
]
]

]
