#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 9
#divider[Description numérique]

// PDF d’origine, p. 10
#course-page([Tendance centrale : moyenne et médiane])[
Mesure de position la plus commune : #strong[moyenne échantillonnale] (version empirique de la moyenne théorique d'une population, $mu$).

#strong[Moyenne échantillonnale]

Soit un échantillon observé $x_1\,dots.h\,x_n$. \ Sa moyenne échantillonnale est donnée par $ macron(x) = frac(x_1 + x_2 + dots.h + x_n, n) = 1 / n sum_(i = 1)^n x_i . $
]
#if notes [
#teacher-note([Tendance centrale : moyenne et médiane])[
#strong[PDF d'origine, p.~10, diapo 7]

$mu$ est l'espérance. $macron(x)$ est la moyenne des $n$ données.
]
]

// PDF d’origine, p. 11
#course-page([Caractéristiques de la moyenne échantillonnale])[
- Point d'équilibre du diagramme de points

- Fait intervenir toutes les données dans le calcul

- Sensible aux valeurs extrêmes

- Peut être représentative du groupe…~ou non

#align(center)[#illustration(image("figures/figure-01.svg"), w: 95%, h: 235pt)]
]
#if notes [
#teacher-note([Caractéristiques de la moyenne échantillonnale])[
#strong[PDF d'origine, p.~11, diapo 8]

À gauche, la moyenne est représentative. À droite, 6 des 8 observations valent 20. La médiane vaut 20, mais les valeurs 100 et 150 tirent la moyenne vers la droite.
]
]

// PDF d’origine, p. 12
#course-page([Quiz : moyenne])[
#strong[QUIZ!]

La moyenne d'un échantillon de taille $n = 30$ vaut $macron(x) = 112$. \ On retire la plus grande et la plus petite observations.

#strong[Vrai ou Faux?]

La moyenne échantillonnale vaut nécessairement toujours 112.
]
#if notes [
#teacher-note([Quiz : moyenne])[
#strong[PDF d'origine, p.~12, diapo 9]

Faux. La somme vaut $30 times 112 = 3360$. Après le retrait, $macron(x)' =\(3360 - x_(\(1\)) - x_(\(30\))\)\/28$. La moyenne vaut 112 seulement si $x_(\(1\)) + x_(\(30\)) = 224$. Par exemple, avec 2 et 500, $macron(x)' = 2858\/28 tilde.eq 102\,1$.
]
]

// PDF d’origine, p. 13–14
#if not notes [
#course-page([Médianes théorique et échantillonnale])[
Autre mesure de tendance centrale : la médiane.

- #strong[Médiane théorique] : associée à la distribution de $X$, au modèle probabiliste de la population.

- #strong[Médiane échantillonnale] : calculée à partir d'une série d'observations $x_1\,dots.h\,x_n$.
]
]
#course-page([Médianes théorique et échantillonnale])[
Autre mesure de tendance centrale : la médiane.

- #strong[Médiane théorique] : associée à la distribution de $X$, au modèle probabiliste de la population.

- #strong[Médiane échantillonnale] : calculée à partir d'une série d'observations $x_1\,dots.h\,x_n$.

#strong[Médiane théorique $tilde(mu)$]

La médiane de la distribution d'une variable aléatoire $X$ est la valeur $tilde(mu)$ telle que $ upright(P)\(X lt.eq tilde(mu)\)= upright(P)\(X > tilde(mu)\)= 1 / 2 . $
]
#if notes [
#teacher-note([Médianes théorique et échantillonnale])[
#strong[PDF d'origine, p.~14, diapo 10]

La note indique « si $X$ continue : $F\(tilde(mu)\)= 0\,5$ ». Les deux aires sous la densité sont identifiées à $0\,5$.
]
]

// PDF d’origine, p. 15
#course-page([Quiz : comparaison de $mu$ et $tilde(mu)$])[
#strong[QUIZ!]

Comment se comparent $mu$ et $tilde(mu)$ dans chacune des deux distributions suivantes?

#align(center)[#illustration(image("figures/loi-uniforme.png"), w: 40%, h: 160pt)]

#align(center)[#illustration(image("figures/loi-beta.png"), w: 40%, h: 160pt)]
]
#if notes [
#teacher-note([Quiz : comparaison de $mu$ et $tilde(mu)$])[
#strong[PDF d'origine, p.~15, diapo 11]

Uniforme sur $\[10\,12\]$ : $mu =\(10 + 12\)\/2 = 11 = tilde(mu)$. L'annotation ajoute « vrai pour toute distribution symétrique ». Pour la loi bêta illustrée, l'asymétrie est à droite : la longue queue tire $mu$ vers la droite. Ici, $mu = 0\,25$ et $tilde(mu) tilde.eq 0\,23$.
]
]

// PDF d’origine, p. 16–17
#if not notes [
#course-page([Notation pour l'échantillon ordonné])[
Pour définir les quantiles échantillonnaux (mesures de position dont la médiane fait partie), on doit introduire les statistiques d'ordre.
]
]
#course-page([Notation pour l'échantillon ordonné])[
Pour définir les quantiles échantillonnaux (mesures de position dont la médiane fait partie), on doit introduire les statistiques d'ordre.

#strong[Statistiques d'ordre]

La $i$-ème statistique d'ordre, notée $x_(\(i\))$, est la $i$-ème observation de l'échantillon ordonné (en ordre croissant).

#figure(
  align(center)[#table(
    columns: 9,
    align: (left,center,center,center,center,center,center,center,center,),
    [], table.cell(align: center, colspan: 4)[Échantillon dans], table.cell(align: center, colspan: 4)[Échantillon],
    [], table.cell(align: center, colspan: 4)[l'ordre de collecte], table.cell(align: center, colspan: 4)[ordonné],
    [Exemple 1 :], [$x_1$], [$x_2$], [$x_3$], [$x_4$], [$x_(\(1\))$], [$x_(\(2\))$], [$x_(\(3\))$], [$x_(\(4\))$],
    [], [8], [17], [2], [11], [], [], [], [],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Notation pour l'échantillon ordonné])[
#strong[PDF d'origine, p.~17, diapo 12]

$x_(\(1\))$ est le minimum et $x_(\(n\))$ le maximum. La partie droite du tableau se complète par $2\,8\,11\,17$.
]
]

// PDF d’origine, p. 18
#course-page([Médiane échantillonnale])[
#strong[Médiane échantillonnale]

Valeur centrale de l'échantillon ordonné, ou la moyenne des deux valeurs centrales dans le cas d'un nombre pair d'observations. $ tilde(x) = x_((frac(n + 1, 2))) = x_(\(0\,5 n + 0\,5\)) $

- Fait intervenir 1 ou 2 données dans le calcul

- Peu (pas) sensible aux valeurs extrêmes

- Peut être représentative du groupe…~ou non

#align(center)[#illustration(image("figures/figure-02.svg"), w: 95%, h: 235pt)]
]
#if notes [
#teacher-note([Médiane échantillonnale])[
#strong[PDF d'origine, p.~18, diapo 13]

Pour $n = 21$, $tilde(x) = x_(\(11\))$. Pour $n = 22$, $tilde(x) = x_(\(11\,5\)) =\(x_(\(11\)) + x_(\(12\))\)\/2$. Dans le graphique de droite, $tilde(x) =\(20 + 60\)\/2 = 40$ et $macron(x) = 49$.
]
]

// PDF d’origine, p. 19
#course-page([Quiz : médiane])[
#strong[QUIZ!]

La médiane d'un échantillon de taille $n = 30$ vaut $tilde(x) = 114$. \ On retire la plus grande et la plus petite observations.

#strong[Vrai ou Faux?]

La médiane échantillonnale vaut nécessairement toujours 114.
]
#if notes [
#teacher-note([Quiz : médiane])[
#strong[PDF d'origine, p.~19, diapo 14]

Vrai. Initialement, $tilde(x) =\(x_(\(15\)) + x_(\(16\))\)\/2 = 114$. Après les deux retraits, les rangs 14 et 15 des 28 observations restantes correspondent aux anciens rangs 15 et 16.
]
]

// PDF d’origine, p. 20
#course-page([Mode])[
#strong[Mode] : valeur la plus fréquente dans l'échantillon. Dénoté $m$.

Note : Il peut y avoir plus d'un mode. S'il n'y a qu'un mode, on dit que la distribution est unimodale.
]
#if notes [
#teacher-note([Mode])[
#strong[PDF d'origine, p.~20, diapo 15]

Deux modes : bimodale. Plus de deux : multimodale. Dans l'exemple 3, les valeurs 2, 4 et 15 apparaissent deux fois chacune : il y a trois modes. Mode théorique : valeur de $x$ qui maximise la densité $f\(x\)$ ou la masse $p\(x\)$. Pour une loi normale, le mode vaut $mu$. Pour $p\(1\)= 1\/3$ et $p\(2\)= 2\/3$, le mode vaut 2.
]
]

// PDF d’origine, p. 21
#course-page([Quantiles])[
#strong[Quantiles théoriques]

Le quantile théorique d'ordre $a$ ($0 lt.eq a lt.eq 1$) d'une distribution est la valeur $c_a$ telle que $ upright(P)\(X lt.eq c_a\)= a $

#strong[Quantiles échantillonnaux]

Il existe plusieurs définitions des quantiles échantillonnaux. Voici celle que nous utiliserons pour le quantile échantillonnal d'ordre $a$ : $ q_a = x_(\(a n + 0\,5\)) $

Si $a n + 0\,5$ n'est pas entier, on interpole linéairement entre les deux valeurs entières qui l'entourent : $q_a =\(1 - w\)x_(\(\[a n + 0\,5\]\)) + w x_(\(\[a n + 0\,5\]+ 1\))$, où $\[u\]$ est la partie entière de $u$ et $w = a n + 0\,5 -\[a n + 0\,5\]$ le poids de la valeur supérieure.
]
#if notes [
#teacher-note([Quantiles])[
#strong[PDF d'origine, p.~21, diapo 16]

L'aire à gauche de $c_a$ vaut $a$ sur le dessin. Pour $a n + 0\,5 = 3\,25$, la partie entière vaut 3 et $w = 0\,25$, d'où $q_a = 0\,75 x_(\(3\)) + 0\,25 x_(\(4\))$.
]
]

// PDF d’origine, p. 22
#course-page([Exemple 2])[
Considérons un tout petit échantillon : $ 4 & 3 & 8 & 9 & 6 $

+ Quel est le quantile échantillonnal d'ordre $0\,3$ de cet échantillon?

+ Quel est le quantile échantillonnal d'ordre $0\,65$ de cet échantillon?
]
#if notes [
#teacher-note([Exemple 2])[
#strong[PDF d'origine, p.~22, diapo 17]

Échantillon ordonné : $3\,4\,6\,8\,9$. Pour $a = 0\,3$, le rang est 2, donc $q_(0\,3) = 4$. Pour $a = 0\,65$, le rang est $3\,75$ et $w = 0\,75$, d'où $q_(0\,65) = 0\,25\(6\)+ 0\,75\(8\)= 7\,5$.
]
]

// PDF d’origine, p. 23
#course-page([Quartiles échantillonnaux])[
#strong[Quartiles échantillonnaux]

Les #strong[3 quartiles] séparent l'échantillon en 4 parties de fréquences égales.

- Le $1^(upright(e r))$ quartile est le quantile d'ordre 0,25 ($25^(upright(e))$ centile) : $Q_1 = q_(0\,25)$.

- Le $2^(upright(e))$ quartile est le quantile d'ordre 0,50 ($50^(upright(e))$ centile) : $Q_2 = tilde(x) = q_(0\,50)$ (oui, c'est la médiane!)

- Le $3^(upright(e))$ quartile est le quantile d'ordre 0,75 ($75^(upright(e))$ centile) : $Q_3 = q_(0\,75)$.
]
#if notes [
#teacher-note([Quartiles échantillonnaux])[
#strong[PDF d'origine, p.~23, diapo 18]

Le schéma place successivement $x_(\(1\))\,Q_1\,Q_2\,Q_3\,x_(\(n\))$ sur une ligne et indique 25 % dans chacun des quatre intervalles.
]
]

// PDF d’origine, p. 24
#course-page([Exemple 3])[
Soit l'échantillon $x_1\,dots.h\,x_11$ suivant : $5\,15\,17\,15\,9\,2\,2\,11\,4\,1\,4$. \ #illustration(image("figures/figure-03.svg"), w: 83%, h: 175pt) \ Calculer ses trois quartiles.
]
#if notes [
#teacher-note([Exemple 3])[
#strong[PDF d'origine, p.~24, diapo 19]

Ordre croissant : $1\,2\,2\,4\,4\,5\,9\,11\,15\,15\,17$. $ Q_1 & = x_(\(3\,25\)) = 0\,75\(2\)+ 0\,25\(4\)= 2\,5\,\
Q_2 & = x_(\(6\)) = 5\,\
Q_3 & = x_(\(8\,75\)) = 0\,25\(11\)+ 0\,75\(15\)= 14 . $
]
]

]
