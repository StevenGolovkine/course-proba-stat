#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 11
#divider[Lois conditionnelles]

// PDF d’origine, p. 12
#course-page([Lois conditionnelles])[
#strong[Définition.] Soit $p\(x\,y\)$, la fonction de probabilité conjointe de $X$ et $Y$. Alors les #strong[fonctions de probabilité conditionnelles] de $X$ sachant $Y$ et de $Y$ sachant $X$ sont respectivement données par $ p_(X\|y)\(x\)= upright(P)\(X = x divides Y = y\)= frac(upright(P)\(X = x upright(" et ") Y = y\), upright(P)\(Y = y\)) = frac(p\(x\,y\), p_Y\(y\)) $

\(fonction de $x$ pour une valeur de $y$ fixe)

$ p_(Y\|x)\(y\)= upright(P)\(Y = y divides X = x\)= frac(upright(P)\(X = x upright(" et ") Y = y\), upright(P)\(X = x\)) = frac(p\(x\,y\), p_X\(x\)) $

\(fonction de $y$ pour une valeur de $x$ fixe)
]
#if notes [
#teacher-note([Lois conditionnelles])[
#strong[PDF d'origine, p.~12]

Rappel : $upright(P)\(A divides B\)= upright(P)\(A inter B\)\/upright(P)\(B\)$. Notation manuscrite : $p_(X\|y)\(x\)= p_(X\|Y = y)\(x\)$.
]
]

// PDF d’origine, p. 13
#course-page([Retour à l'exemple])[
On peut calculer les fonctions de probabilité conditionnelles :
]
#if notes [
#teacher-note([Retour à l'exemple])[
#strong[PDF d'origine, p.~13]

#figure(
  align(center)[#table(
    columns: 5,
    align: (center,center,center,center,center,),
    table.header([$y$], [0], [1], [2], [3],),
    table.hline(),
    [$p_(Y\|2)\(y\)$], [0,4], [0,2], [0,2], [0,2],
  )]
  , kind: table
  )

$ p_(Y\|2)\(0\) & = upright(P)\(Y = 0 divides X = 2\)= p\(2\,0\)\/p_X\(2\)= 0\,1\/0\,25 = 0\,4\,\
p_(Y\|2)\(1\) & = p\(2\,1\)\/p_X\(2\)= 0\,05\/0\,25 = 0\,2\,\
p_(Y\|2)\(2\) & = p\(2\,2\)\/p_X\(2\)= 0\,05\/0\,25 = 0\,2\,\
p_(Y\|2)\(3\) & = p\(2\,3\)\/p_X\(2\)= 0\,05\/0\,25 = 0\,2 . $ Vérification : $0\,4 + 0\,2 + 0\,2 + 0\,2 = 1$.
]
]

// PDF d’origine, p. 14
#course-page([Retour à l'exemple])[
Quelle est la probabilité qu'il y ait une maison du réseau $cal(Y)$ sans électricité s'il y a 2 maisons du réseau $cal(X)$ sans électricité?
]
#if notes [
#teacher-note([Retour à l'exemple])[
#strong[PDF d'origine, p.~14]

$ upright(P)\(Y = 1 divides X = 2\)= p_(Y\|2)\(1\)= frac(p\(2\,1\), p_X\(2\)) = frac(0\,05, 0\,25) = 0\,2 . $ On divise la ligne $x = 2$ du tableau par $p_X\(2\)= 0\,25$.
]
]

// PDF d’origine, p. 15
#course-page([Espérance conditionnelle])[
Puisque la fonction de probabilité conditionnelle d'une v.a. est une fonction de probabilité en bonne et due forme, on peut s'en servir pour calculer des espérances, variances, etc.

#strong[Définition.] Les #strong[espérances conditionnelles] de $X$ sachant $Y$ et de $Y$ sachant $X$ sont respectivement données par $ upright(E)\[X\|y\]= sum_x x thin p_(X\|y)\(x\)#h(2em) upright(E)\[Y\|x\]= sum_y y thin p_(Y\|x)\(y\). $

Nous avons donc également

- $upright(E)\[g\(X\)\|y\]= sum_x g\(x\)p_(X\|y)\(x\)$

- $upright(E)\[g\(Y\)\|x\]= sum_y g\(y\)p_(Y\|x)\(y\)$
]
#if notes [
#teacher-note([Espérance conditionnelle])[
#strong[PDF d'origine, p.~15]

Rappel : $upright(E)\[X\]= sum_x x p_X\(x\)$. Exemple : $upright(E)\[Y^2\|x\]= sum_y y^2 p_(Y\|x)\(y\)$.
]
]

// PDF d’origine, p. 16
#course-page([Retour à l'exemple])[
Quelle est l'espérance du nombre de maisons sans électricité dans le réseau $cal(Y)$ s'il y a 2 maisons sans électricité dans le réseau $cal(X)$? Quelle est sa variance?
]
#if notes [
#teacher-note([Retour à l'exemple])[
#strong[PDF d'origine, p.~16]

$ upright(E)\[Y\|X = 2\] & = sum_(y in R_Y) y p_(Y\|2)\(y\)\
 & = 0 dot.op 0\,4 + 1 dot.op 0\,2 + 2 dot.op 0\,2 + 3 dot.op 0\,2\
 & = 1\,2 med upright("maison") = mu . $ Le poids du troisième terme est $p_(Y\|2)\(2\)= upright(P)\(Y = 2 divides X = 2\)$. $ upright(V)\[Y\|X = 2\]= upright(E)\[Y^2\|X = 2\]- upright(E)\[Y\|X = 2\]^2. $ La page manuscrite suivante poursuit le calcul.
]
]

// PDF d’origine, p. 17
#course-page([])[
$ upright(E)\[Y^2\|X = 2\] & = sum_(y in R_Y) y^2 p_(Y\|2)\(y\)\
 & = 0^2 dot.op 0\,4 + 1^2 dot.op 0\,2 + 2^2 dot.op 0\,2 + 3^2 dot.op 0\,2 = 2\,8 .\
upright(V)\[Y\|X = 2\] & = 2\,8 - 1\,2^2 = #box(stroke: black, inset: 3pt, [$ 1\,36 med upright("maison")^2 $]) . $ Autre façon : $ upright(V)\[Y\|X = 2\] & = sum_y\(y - mu\)^2p_(Y\|2)\(y\)\
 & =\(0 - 1\,2\)^2thin 0\,4 +\(1 - 1\,2\)^2thin 0\,2 +\(2 - 1\,2\)^2thin 0\,2 +\(3 - 1\,2\)^2thin 0\,2\
 & = 0\,576 + 0\,008 + 0\,128 + 0\,648 = 1\,36 . $
]

// PDF d’origine, p. 18
#divider[Indépendance de variables aléatoires]

// PDF d’origine, p. 19
#course-page([Événements indépendants])[
Rappel :

#strong[Définition.] Soient $A$ et $B$ deux événements de $S$. On dit que $A$ et $B$ sont #strong[indépendants], dénoté $A perp B$, si, et seulement si, $ upright(P)\(A inter B\)= upright(P)\(A\)upright(P)\(B\). $

Supposons que $upright(P)\(B\)> 0$, de sorte que $upright(P)\(A\|B\)$ est bien définie.

- Si $A perp B$, alors $upright(P)\(A\|B\)= upright(P)\(A\)$.

- Si $upright(P)\(A\)> 0$ aussi, alors $upright(P)\(A\|B\)= upright(P)\(A\)arrow.l.r.double A perp B$.
]
#if notes [
#teacher-note([Événements indépendants])[
#strong[PDF d'origine, p.~19]

L'annotation précise que $B$ n'influence pas la probabilité de $A$.
]
]

// PDF d’origine, p. 20
#course-page([Retour à l'exemple])[
Est-ce que les événements suivants sont indépendants : \ $E_1 =$ Il y a deux maisons sans électricité dans le réseau $cal(X)$. \ $E_2 =$ Il y a au moins une maison sans électricité dans le réseau $cal(Y)$?
]
#if notes [
#teacher-note([Retour à l'exemple])[
#strong[PDF d'origine, p.~20]

On vérifie si $upright(P)\(E_1 inter E_2\)= upright(P)\(E_1\)upright(P)\(E_2\)$. $ upright(P)\(E_1\) & = upright(P)\(X = 2\)= p_X\(2\)= 0\,25\,\
upright(P)\(E_2\) & = upright(P)\(Y gt.eq 1\)= 1 - upright(P)\(Y = 0\)= 1 - 0\,4 = 0\,6\,\
upright(P)\(E_1 inter E_2\) & = upright(P)\(X = 2\,Y gt.eq 1\)= p\(2\,1\)+ p\(2\,2\)+ p\(2\,3\)\
 & = 0\,05 + 0\,05 + 0\,05 = 0\,15 . $ Comme $0\,25 dot.op 0\,6 = 0\,15$, $E_1 perp E_2$.
]
]

// PDF d’origine, p. 21
#course-page([Indépendance de variables aléatoires])[
#strong[Définition.] Deux v.a. $X$ et $Y$ sont #strong[indépendantes] si, et seulement si, $ p\(x\,y\)= p_X\(x\)p_Y\(y\)\,med forall x\,y $

- Si on a $p\(x\,y\)$ et que l'on veut savoir si $X perp Y$, on doit obtenir $p_X\(x\)$ et $p_Y\(y\)$ et ensuite on vérifie si $p\(x\,y\)= p_X\(x\)p_Y\(y\)$ pour toutes les paires de valeurs possibles.

- Si on a $p_X\(x\)$ et $p_Y\(y\)$ et que l'on nous demande de calculer $p\(x\,y\)$, il n'est pas possible de le faire … sauf si on nous dit que $X perp Y$, auquel cas $p\(x\,y\)= p_X\(x\)p_Y\(y\)$.
]
#if notes [
#teacher-note([Indépendance de variables aléatoires])[
#strong[PDF d'origine, p.~21]

S'il existe au moins un couple $\(x\,y\)$ où $p\(x\,y\)eq.not p_X\(x\)p_Y\(y\)$, alors $X ⟂̸ Y$.
]
]

// PDF d’origine, p. 22
#course-page([Conséquence de l'indépendance])[
#strong[Théorème.] Deux v.a. $X$ et $Y$ sont indépendantes si, et seulement si $ p_(Y\|x)\(y\)= p_Y\(y\)quad upright("et") quad p_(X\|y)\(x\)= p_X\(x\) $ pour toutes les valeurs possibles de $x$ et $y$.
]

// PDF d’origine, p. 23
#course-page([Retour à l'exemple])[
Le nombre de maisons sans électricité dans le réseau $cal(X)$ est-il indépendant du nombre de maisons sans électricité dans le réseau $cal(Y)$?
]
#if notes [
#teacher-note([Retour à l'exemple])[
#strong[PDF d'origine, p.~23]

On doit vérifier $p\(x\,y\)= p_X\(x\)p_Y\(y\)$ pour tout $\(x\,y\)$. Comme $p\(0\,3\)= 0$, $p_X\(0\)eq.not 0$ et $p_Y\(3\)eq.not 0$, $ p\(0\,3\)eq.not p_X\(0\)p_Y\(3\)\,#h(2em) 0 eq.not 0\,4 dot.op 0\,15 = 0\,06 . $ Ainsi $X ⟂̸ Y$. « Un seul couple suffit ! » Autre contre-exemple : $ p\(0\,0\)= 0\,2 eq.not p_X\(0\)p_Y\(0\)= 0\,4 dot.op 0\,4 = 0\,16 . $
]
]

// PDF d’origine, p. 24
#course-page([Un autre exemple])[
Soient $X$ et $Y$ deux v.a. ayant comme fonctions de probabilité respectives $p_X\(x\)= 1\/3$ pour $x = 1\,2$ et $p_X\(x\)= 1\/6$ pour $x = 3\,4$, et $p_Y\(y\)= 1\/2$ pour $y = 4\,5$. Quelle est la fonction de probabilité conjointe de $X$ et $Y$?
]
#if notes [
#teacher-note([Un autre exemple])[
#strong[PDF d'origine, p.~24]

Un grand trait violet traverse l'énoncé.
]
]

]
