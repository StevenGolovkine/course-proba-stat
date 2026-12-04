#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 1
#title-slide(extra: [Département de mathématiques et de statistique])
#if notes [
#teacher-note([Page 1])[
#strong[PDF d'origine, p.~1]

Le mot « discrètes » est surligné.
]
]

// PDF d’origine, p. 2
#divider[Vecteurs aléatoires]

// PDF d’origine, p. 3
#course-page([Vecteurs aléatoires])[
Dans bien des situations, on peut s'intéresser au comportement aléatoire de plusieurs variables #strong[simultanément].

- Le réservoir d'un barrage reçoit l'eau de 4 rivières. On sera intéressé par le comportement #strong[conjoint] de $upright(bold(X)) =\(X_1\,X_2\,X_3\,X_4\)$, où $X_i$ est le débit de la $i$-ème rivière.

- Un système en parallèle fonctionne tant qu'au moins un de ses 3 composants fonctionne. Soit $Y_i$, la variable qui indique si le $i$-ème composant fonctionne. On sera intéressé par le comportement #strong[conjoint] de $upright(bold(Y)) =\(Y_1\,Y_2\,Y_3\)$.

#strong[Pour notre cours : uniquement le cas de 2 variables aléatoires discrètes.]
]

// PDF d’origine, p. 4
#divider[Loi conjointe de 2 variables aléatoires]

// PDF d’origine, p. 5
#course-page([Fonction de probabilité conjointe])[
#strong[Définition.] La #strong[fonction de probabilité conjointe] de deux v.a. discrètes $X$ et $Y$ est la fonction $p\(x\,y\)$ qui associe à toute valeur possible $\(x\,y\)$ de $\(X\,Y\)$ la probabilité $upright(P)\(X = x upright(" et ") Y = y\)$ : $ p\(x\,y\)= upright(P)\(X = x upright(" et ") Y = Y\). $

Puisque c'est une fonction de probabilité, on a :

- $0 lt.eq p\(x\,y\)lt.eq 1$ pour tout $\(x\,y\)$

- $sum_x sum_y p\(x\,y\)= 1$
]
#if notes [
#teacher-note([Fonction de probabilité conjointe])[
#strong[PDF d'origine, p.~5]

Rappel : $p_X\(x\)= upright(P)\(X = x\)$. Dans la formule encadrée, le dernier $Y$ est entouré en rouge et un $y$ minuscule est écrit au-dessus. La somme de toutes les cases du tableau vaut 1.
]
]

// PDF d’origine, p. 6
#course-page([Exemple])[
On considère un réseau d'alimentation électrique divisé en deux parties : le réseau $cal(X)$ alimente 2 maisons et le réseau $cal(Y)$ alimente 3 maisons. Parfois, il y a des problèmes avec le réseau et le courant ne se rend pas à toutes les maisons.

On définit les variables suivantes : \ $X =$ nombre de maisons du réseau $cal(X)$ sans électricité \ $Y =$ nombre de maisons du réseau $cal(Y)$ sans électricité

Une fonction de probabilité conjointe possible pour ces variables aléatoires est :

#figure(
  align(center)[#table(
    columns: 7,
    align: (center,center,center,center,center,center,center,),
    [$p\(x\,y\)$], [], table.cell(align: center, colspan: 5)[$y$],
    [], [], [0], [1], [2], [3], [Total],
    [], [0], [0,2], [0,15], [0,05], [0], [0,4],
    [$x$], [1], [0,1], [0,1], [0,05], [0,1], [0,35],
    [], [2], [0,1], [0,05], [0,05], [0,05], [0,25],
    [], [Total], [0,4], [0,3], [0,15], [0,15], [1],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Exemple])[
#strong[PDF d'origine, p.~6]

La case entourée correspond à $p\(0\,2\)= upright(P)\(X = 0\,Y = 2\)= 0\,05$. La dernière colonne donne $p_X\(x\)$, la dernière ligne donne $p_Y\(y\)$ et la dernière case donne le total, 1.
]
]

// PDF d’origine, p. 7
#divider[Lois marginales]

// PDF d’origine, p. 8
#course-page([Lois marginales])[
#strong[Définition.] Soit $p\(x\,y\)$, la fonction de probabilité conjointe de $X$ et $Y$. Alors les #strong[fonctions de probabilité marginales] de $X$ et $Y$ sont respectivement données par $ p_X\(x\)= upright(P)\(X = x\) & = sum_y p\(x\,y\)\
p_Y\(y\)= upright(P)\(Y = y\) & = sum_x p\(x\,y\). $
]
#if notes [
#teacher-note([Lois marginales])[
#strong[PDF d'origine, p.~8]

Pour $p_X\(x\)$, on additionne la ligne $x$ du tableau. Pour $p_Y\(y\)$, on additionne la colonne $y$.
]
]

// PDF d’origine, p. 9
#course-page([Retour à l'exemple])[
On peut calculer les deux fonctions de probabilité marginales :
]
#if notes [
#teacher-note([Retour à l'exemple])[
#strong[PDF d'origine, p.~9]

#figure(
  align(center)[#table(
    columns: 4,
    align: (center,center,center,center,),
    table.header([$x$], [0], [1], [2],),
    table.hline(),
    [$p_X\(x\)$], [0,4], [0,35], [0,25],
  )]
  , kind: table
  )

 

#figure(
  align(center)[#table(
    columns: 5,
    align: (center,center,center,center,center,),
    table.header([$y$], [0], [1], [2], [3],),
    table.hline(),
    [$p_Y\(y\)$], [0,4], [0,3], [0,15], [0,15],
  )]
  , kind: table
  )

La note écrit aussi $p_X\(x\)$ par cas : $0\,4$ si $x = 0$, $0\,35$ si $x = 1$, $0\,25$ si $x = 2$ et 0 sinon. $ upright(P)\(X = 0\) & = sum_y p\(0\,y\)= p\(0\,0\)+ p\(0\,1\)+ p\(0\,2\)+ p\(0\,3\)\
 & = 0\,2 + 0\,15 + 0\,05 + 0 = 0\,4\,\
upright(P)\(Y = 0\) & = sum_x p\(x\,0\)= 0\,2 + 0\,1 + 0\,1 = 0\,4 . $
]
]

// PDF d’origine, p. 10
#course-page([Retour à l'exemple])[
Quelle est la probabilité qu'il n'y ait aucune maison sans électricité dans le réseau $cal(X)$?
]
#if notes [
#teacher-note([Retour à l'exemple])[
#strong[PDF d'origine, p.~10]

$ upright(P)\(X = 0\)= p_X\(0\)= 0\,4 . $ Pour le calcul ultérieur de la covariance, $ upright(E)\[X\]= sum_(x in R_X) x p_X\(x\)= 0 dot.op 0\,4 + 1 dot.op 0\,35 + 2 dot.op 0\,25 = 0\,85 med upright("maison") . $
]
]

]
