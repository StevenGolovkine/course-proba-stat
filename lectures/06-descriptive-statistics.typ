#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Contenu repris des diapositives et de leurs notes pédagogiques.
// Source : slides/Module_06/cours.typ ; apparitions intermédiaires regroupées.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Statistiques descriptives

== Jeu de données et types de variables

// slides/Module_06/01_introduction.typ · pages 3
#definition(title: [Observations et variables d'un jeu de données])[
  Un jeu de données est habituellement constitué de \ plusieurs observations de plusieurs variables.

  Exemple d'informations recueillies lors d'un processus de production :

  #figure(
    align(center)[#table(
      columns: 5,
      align: (center,center,center,center,center,),
      table.header([Lot], [Luminosité ($l u x$)], [Catalyseur], [Vitesse du mélangeur], [Température ($""^compose$C)],),
      table.hline(),
      [1], [12,0], [Oui], [Basse], [17],
      [2], [13,5], [Non], [Moyenne], [15],
      [3], [11,5], [Non], [Haute], [14],
      [4], [13,0], [Oui], [Moyenne], [18],
      [5], [14,0], [Non], [Basse], [21],
      [$dots.v$], [$dots.v$], [$dots.v$], [$dots.v$], [$dots.v$],
    )]
    , kind: table
    )

  - Variables qualitatives ou quantitatives (traitées différemment en statistique).

  - Nous étudierons les variables #strong[quantitatives] dans ce cours.

  Les lignes du tableau sont les observations. Les en-têtes de colonnes désignent les variables.
]

// slides/Module_06/01_introduction.typ · pages 4–5
Une bonne analyse est précédée d'un #strong[résumé] des principales caractéristiques de la distribution des observations.

- mesures de #strong[position]

  - moyenne

  - médiane

  - autres quantiles

  - mode

- mesures de #strong[dispersion]

  - variance et écart-type

  - écart interquartile

  - étendue

- représentations #strong[graphiques]

  - histogramme

  - diagramme en boîte

  - diagramme quantile-quantile

// slides/Module_06/01_introduction.typ · pages 6–8
#definition(title: [Types de variables statistiques], breakable: true)[
  Les variables observées sont généralement de l'un de trois types :

  - #strong[Variable quantitative] : variable dont la valeur est un nombre entier ou un nombre réel (p.ex., masse, température, nombre de craques)

  - #strong[Variable qualitative] :

    - #strong[Variable qualitative ordinale] : Variable dont la valeur n'est #strong[pas une mesure continue ou un dénombrement], mais pour laquelle les modalités peuvent être #strong[ordonnées] (p.ex. une variable « revenu » avec modalités « faible », « moyen », « élevé »)

    - #strong[Variable qualitative catégorielle] : Variable dont la valeur n'est #strong[pas une mesure continue ou un dénombrement] et pour laquelle les modalités #strong[ne peuvent pas être ordonnées] (p.ex. une variable « Couleur » avec valeurs « Bleu », « Rouge », « Noir », ou une variable « Région administrative » qui prend les valeurs 1, 2, 3, 4 ou 5)

  - « Luminosité » et « Température » sont des variables quantitatives

  - « Lot » et « Catalyseur » sont des variables qualitatives catégorielles

  - « Vitesse du mélangeur » est une variable qualitative ordinale

  Une variable quantitative peut être continue ou discrète. Les chiffres qui codent les régions administratives ne rendent pas la variable quantitative.
]

== Description numérique

// slides/Module_06/02_position.typ · pages 10
=== Mesures de position

Mesure de position la plus commune : #strong[moyenne échantillonnale] (version empirique de la moyenne théorique d'une population, $mu$).

*Moyenne échantillonnale*

Soit un échantillon observé $x_1\,dots.h\,x_n$. \ Sa moyenne échantillonnale est donnée par $ macron(x) = frac(x_1 + x_2 + dots.h + x_n, n) = 1 / n sum_(i = 1)^n x_i . $

#remark(title: [Complément])[
$mu$ est l'espérance. $macron(x)$ est la moyenne des $n$ données.
]

// slides/Module_06/02_position.typ · pages 11
#property(title: [Caractéristiques de la moyenne échantillonnale], breakable: true)[
  - Point d'équilibre du diagramme de points

  - Fait intervenir toutes les données dans le calcul

  - Sensible aux valeurs extrêmes

  - Peut être représentative du groupe…~ou non

  #align(center)[#illustration(image("../slides/Module_06/figures/figure-01.svg"), w: 95%, h: 235pt)]

  À gauche, la moyenne est représentative. À droite, 6 des 8 observations valent 20. La médiane vaut 20, mais les valeurs 100 et 150 tirent la moyenne vers la droite.
]

// slides/Module_06/02_position.typ · pages 12
#block(breakable: true)[
  *Quiz sur la moyenne après suppression des extrêmes*

  La moyenne d'un échantillon de taille $n = 30$ vaut $macron(x) = 112$. \ On retire la plus grande et la plus petite observations.

  La moyenne échantillonnale vaut nécessairement toujours 112.

  *Réponse.* Faux. La somme vaut $30 times 112 = 3360$. Après le retrait, $macron(x)' =\(3360 - x_(\(1\)) - x_(\(30\))\)\/28$. La moyenne vaut 112 seulement si $x_(\(1\)) + x_(\(30\)) = 224$. Par exemple, avec 2 et 500, $macron(x)' = 2858\/28 tilde.eq 102\,1$.
]

// slides/Module_06/02_position.typ · pages 13–14
#definition(title: [Médiane dans la population], breakable: false)[
  Autre mesure de tendance centrale : la médiane.

  - #strong[Médiane théorique] : associée à la distribution de $X$, au modèle probabiliste de la population.

  - #strong[Médiane échantillonnale] : calculée à partir d'une série d'observations $x_1\,dots.h\,x_n$.

  La médiane de la distribution d'une variable aléatoire $X$ est la valeur $tilde(mu)$ telle que $ upright(P)\(X lt.eq tilde(mu)\)= upright(P)\(X > tilde(mu)\)= 1 / 2 . $

  La note indique « si $X$ continue : $F\(tilde(mu)\)= 0\,5$ ». Les deux aires sous la densité sont identifiées à $0\,5$.
]

// slides/Module_06/02_position.typ · pages 15
#block(breakable: true)[
  *Quiz sur la comparaison entre moyenne et médiane*

  Comment se comparent $mu$ et $tilde(mu)$ dans chacune des deux distributions suivantes?

  *Réponse.*

  #align(center)[#illustration(image("../slides/Module_06/figures/loi-uniforme.png"), w: 40%, h: 160pt)]

  #align(center)[#illustration(image("../slides/Module_06/figures/loi-beta.png"), w: 40%, h: 160pt)]

  Uniforme sur $\[10\,12\]$ : $mu =\(10 + 12\)\/2 = 11 = tilde(mu)$. L'annotation ajoute « vrai pour toute distribution symétrique ». Pour la loi bêta illustrée, l'asymétrie est à droite : la longue queue tire $mu$ vers la droite. Ici, $mu = 0\,25$ et $tilde(mu) tilde.eq 0\,23$.
]

// slides/Module_06/02_position.typ · pages 16–17
#definition(title: [Échantillon ordonné et statistiques d'ordre])[
  Pour définir les quantiles échantillonnaux (mesures de position dont la médiane fait partie), on doit introduire les statistiques d'ordre.

  La $i$-ème statistique d'ordre, notée $x_(\(i\))$, est la $i$-ème observation de l'échantillon ordonné (en ordre croissant).

  #figure(
    align(center)[#table(
      columns: 9,
      align: (left,center,center,center,center,center,center,center,center,),
      [], table.cell(align: center, colspan: 4)[Échantillon dans], table.cell(align: center, colspan: 4)[Échantillon],
      [], table.cell(align: center, colspan: 4)[l'ordre de collecte], table.cell(align: center, colspan: 4)[ordonné],
      [Données :], [$x_1$], [$x_2$], [$x_3$], [$x_4$], [$x_(\(1\))$], [$x_(\(2\))$], [$x_(\(3\))$], [$x_(\(4\))$],
      [], [8], [17], [2], [11], [2], [8], [11], [17],
    )]
    , kind: table
    )

  $x_(\(1\))$ est le minimum et $x_(\(n\))$ le maximum. La partie droite du tableau se complète par $2\,8\,11\,17$.
]

#example(title: [Ordonner les observations d'un échantillon])[
  Quel échantillon ordonné obtient-on à partir de $8, 17, 2, 11$?

  *Réponse.* Dans l'ordre croissant, les observations sont $2, 8, 11, 17$.
  Le minimum est donc 2 et le maximum 17.
]

// slides/Module_06/02_position.typ · pages 18
#definition(title: [Médiane échantillonnale], breakable: true)[
  Valeur centrale de l'échantillon ordonné, ou la moyenne des deux valeurs centrales dans le cas d'un nombre pair d'observations. $ tilde(x) = x_((frac(n + 1, 2))) = x_(\(0\,5 n + 0\,5\)) $

  - Fait intervenir 1 ou 2 données dans le calcul

  - Peu (pas) sensible aux valeurs extrêmes

  - Peut être représentative du groupe…~ou non

  #align(center)[#illustration(image("../slides/Module_06/figures/figure-02.svg"), w: 95%, h: 235pt)]

  Pour $n = 21$, $tilde(x) = x_(\(11\))$. Pour $n = 22$, $tilde(x) = x_(\(11\,5\)) =\(x_(\(11\)) + x_(\(12\))\)\/2$. Dans le graphique de droite, $tilde(x) =\(20 + 60\)\/2 = 40$ et $macron(x) = 49$.
]

// slides/Module_06/02_position.typ · pages 19
#block(breakable: true)[
  *Quiz sur la médiane après suppression des extrêmes*

  La médiane d'un échantillon de taille $n = 30$ vaut $tilde(x) = 114$. \ On retire la plus grande et la plus petite observations.

  La médiane échantillonnale vaut nécessairement toujours 114.

  *Réponse.* Vrai. Initialement, $tilde(x) =\(x_(\(15\)) + x_(\(16\))\)\/2 = 114$. Après les deux retraits, les rangs 14 et 15 des 28 observations restantes correspondent aux anciens rangs 15 et 16.
]

// slides/Module_06/02_position.typ · pages 20
#definition(title: [Mode], breakable: false)[
  #strong[Mode] : valeur la plus fréquente dans l'échantillon. Dénoté $m$.

  Note : Il peut y avoir plus d'un mode. S'il n'y a qu'un mode, on dit que la distribution est unimodale.

  Deux modes : bimodale. Plus de deux : multimodale. Pour l’échantillon de onze observations, les valeurs 2, 4 et 15 apparaissent deux fois chacune : il y a trois modes. Mode théorique : valeur de $x$ qui maximise la densité $f\(x\)$ ou la masse $p\(x\)$. Pour une loi normale, le mode vaut $mu$. Pour $p\(1\)= 1\/3$ et $p\(2\)= 2\/3$, le mode vaut 2.
]

// slides/Module_06/02_position.typ · pages 21
#definition(title: [Quantiles théoriques et échantillonnaux], breakable: false)[
  Pour $0 < a < 1$, le quantile théorique d'ordre $a$ est
  $c_a = inf {x in bb(R) : prob(X <= x) >= a}$.
  Lorsque la fonction de répartition est continue et strictement croissante
  au quantile, on peut le trouver en résolvant $prob(X <= c_a) = a$.

  Il existe plusieurs définitions des quantiles échantillonnaux. Voici celle que nous utiliserons pour le quantile échantillonnal d'ordre $a$ : $ q_a = x_(\(a n + 0\,5\)) $

  On prend le minimum si le rang est inférieur à 1 et le maximum s'il dépasse $n$. Entre deux rangs entiers, on interpole : $q_a =\(1 - w\)x_(\(\[a n + 0\,5\]\)) + w x_(\(\[a n + 0\,5\]+ 1\))$, où $\[u\]$ est la partie entière de $u$ et $w = a n + 0\,5 -\[a n + 0\,5\]$ le poids de la valeur supérieure.

  L'aire à gauche de $c_a$ vaut $a$ sur le dessin. Pour $a n + 0\,5 = 3\,25$, la partie entière vaut 3 et $w = 0\,25$, d'où $q_a = 0\,75 x_(\(3\)) + 0\,25 x_(\(4\))$.
]

// slides/Module_06/02_position.typ · pages 22
#example(title: [Calcul de deux quantiles échantillonnaux], breakable: false)[
  L'échantillon $4, 3, 8, 9, 6$ s'ordonne $3, 4, 6, 8, 9$.

  + Quel est le quantile empirique d'ordre $0\,3$?

    *Réponse.* Le rang vaut $5 times 0\,3 + 0\,5 = 2$, donc $q_(0\,3) = 4$.

  + Quel est le quantile empirique d'ordre $0\,65$?

    *Réponse.* Le rang vaut $3\,75$. On interpole entre les valeurs 6 et 8
    avec un poids de 0,75 pour la seconde. Ainsi $q_(0\,65) = 7\,5$.
]

// slides/Module_06/02_position.typ · pages 23
#definition(title: [Quartiles échantillonnaux], breakable: false)[
  Les #strong[3 quartiles] séparent l'échantillon en 4 parties de fréquences égales.

  - Le $1^(upright(e r))$ quartile est le quantile d'ordre 0,25 ($25^(upright(e))$ centile) : $Q_1 = q_(0\,25)$.

  - Le $2^(upright(e))$ quartile est le quantile d'ordre 0,50 ($50^(upright(e))$ centile) : $Q_2 = tilde(x) = q_(0\,50)$ (oui, c'est la médiane!)

  - Le $3^(upright(e))$ quartile est le quantile d'ordre 0,75 ($75^(upright(e))$ centile) : $Q_3 = q_(0\,75)$.

  Le schéma place successivement $x_(\(1\))\,Q_1\,Q_2\,Q_3\,x_(\(n\))$ sur une ligne et indique 25 % dans chacun des quatre intervalles.
]

// slides/Module_06/02_position.typ · pages 24
#example(title: [Quartiles de onze observations], breakable: true)[
  Soit l'échantillon $x_1\,dots.h\,x_11$ suivant : $5\,15\,17\,15\,9\,2\,2\,11\,4\,1\,4$. \ #illustration(image("../slides/Module_06/figures/figure-03.svg"), w: 83%, h: 175pt) \ Calculer ses trois quartiles.

  *Réponse.* Ordre croissant : $1\,2\,2\,4\,4\,5\,9\,11\,15\,15\,17$. $ Q_1 & = x_(\(3\,25\)) = 0\,75\(2\)+ 0\,25\(4\)= 2\,5\,\
  Q_2 & = x_(\(6\)) = 5\,\
  Q_3 & = x_(\(8\,75\)) = 0\,25\(11\)+ 0\,75\(15\)= 14 . $
]

// slides/Module_06/03_dispersion.typ · pages 25
=== Mesures de dispersion

Deux types d'asphalte peuvent avoir des durées de vie moyennes ou médianes très similaires, mais la durée de vie d'un type d'asphalte serait beaucoup plus variable que l'autre.

En plus des mesures de position, une autre caractéristique importante d'une distribution est la #strong[dispersion des valeurs autour du centre de la distribution]. #illustration(image("../slides/Module_06/figures/figure-04.svg"), w: 95%, h: 235pt)

// slides/Module_06/03_dispersion.typ · pages 26
#definition(title: [Étendue échantillonnale], breakable: false)[
  La mesure la plus simple de la dispersion des données :

  Différence entre les valeurs maximale et minimale d'un échantillon : $ R = x_(\(n\)) - x_(\(1\)) $

  - Ne tient compte que des 2 valeurs les plus extrêmes

  - Pas de lien avec les mesures de tendance centrale

  $R = max - min$. Cette mesure est très sensible aux valeurs extrêmes. Pour l’échantillon de onze observations, $R = x_(\(11\)) - x_(\(1\)) = 17 - 1 = 16$.
]

// slides/Module_06/03_dispersion.typ · pages 27
#definition(title: [Variance et écart-type échantillonnaux], breakable: false)[
  La #strong[variance échantillonnale] d'un échantillon $x_1\,dots.h\,x_n$ est donnée par $ s^2 = frac(1, n - 1) sum_(i = 1)^n\(x_i - macron(x)\)^2. $ L'#strong[écart-type échantillonnal] est $s = sqrt(s^2)$.

  Un truc pour calculer $s^2$ plus rapidement : $ s^2 = frac(1, n - 1) sum_(i = 1)^n\(x_i - macron(x)\)^2= frac(1, n - 1) [sum_(i = 1)^n x_i^2 - n \( macron(x)^(thin 2) \)] . $

  Le dénominateur est $n - 1$, et non $n$ (l'annotation renvoie à l'absence de biais de $s^2$, module 7). $s$ a les mêmes unités que les $x_i$.
]

// slides/Module_06/03_dispersion.typ · pages 28
#definition(title: [Écart interquartile], breakable: false)[
  Une mesure alternative de dispersion est l'#strong[écart interquartile].

  L'écart interquartile d'un échantillon est la distance entre le $1^(upright(e r))$ et le $3^(upright(e))$ quartiles : $ upright(E I Q) = Q_3 - Q_1 = q_(0\,75) - q_(0\,25) $

  - L'EIQ est l'étendue de la moitié centrale des données

  - Loi normale : l'EIQ vaut environ $1\,34 sigma$ \ (à vérifier en exercice!)

  - Dans l’échantillon de onze observations, l'étendue vaut $R = 16$, \ l'écart-type échantillonnal est de $s = 5\,9$, \ l'écart interquartile est $upright(E I Q) = 14 - 2\,5 = 11\,5$

  Les annotations donnent $Q_1 = mu - 0\,6745 sigma$, $Q_3 = mu + 0\,6745 sigma$, puis $upright(E I Q) = 1\,349 sigma$.
]

// slides/Module_06/03_dispersion.typ · pages 29
#example(title: [Dispersion de onze observations], breakable: false)[
  Pour l'échantillon ordonné $1\,2\,2\,4\,4\,5\,9\,11\,15\,15\,17$,
  calculez l'étendue, l'écart-type et l'écart interquartile.

  *Réponse.* Avec $n = 11$ et les quartiles déjà calculés, on obtient $ R & = x_(\(11\)) - x_(\(1\)) = 17 - 1 = 16\
  macron(x) & = 85 / 11 = 7\,727 &  & \(tilde(x) = 5 < macron(x) : med upright("asymétrie à droite")\)\
  sum x_i^2 & = 1^2 + 2^2 + 2^2 + dots.h.c + 17^2 = 1007\
  s^2 & = frac(1, n - 1) [sum x_i^2 - n macron(x)^2] = 1 / 10 [1007 - 11 \( 7 \, 727 \)^2]\
   & = frac(1007 - 656\,82, 10) = 35\,02\
  s & = sqrt(35\,02) = 5\,92 tilde.eq 5\,9 &  & upright("Sensible aux données extrêmes")\
  upright(E I Q) & = Q_3 - Q_1 = 14 - 2\,5 = 11\,5 $
]

== Représentation graphique

// slides/Module_06/04_graphiques.typ · pages 31
=== Histogrammes et choix des classes

#grid(
  columns: (1fr, 1fr, 1fr), gutter: 10pt,
  illustration(image("../slides/Module_06/figures/forme-histo-1.png"), w: 100%, h: 105pt),
  illustration(image("../slides/Module_06/figures/forme-histo-2.png"), w: 100%, h: 105pt),
  illustration(image("../slides/Module_06/figures/forme-histo-3.png"), w: 100%, h: 105pt),
)

- L'histogramme sert à #strong[estimer une fonction de densité à partir d'un échantillon].

- Utile pour déterminer si un certain modèle probabiliste est approprié pour la population d'où provient l'échantillon.

- Si l'histogramme est en forme de cloche (#strong[unimodal] et #strong[symétrique]), nous serons à l'aise avec le postulat de normalité de la population.

#remark(title: [Complément])[
Les annotations tracent l'allure de chaque densité. Le deuxième histogramme est asymétrique à droite, le troisième à gauche. Les deux sont indiqués comme trop asymétriques pour la loi normale.
]

// slides/Module_06/04_graphiques.typ · pages 32–34
#definition(title: [Classes, fréquences et hauteurs des rectangles], breakable: false)[
  Soit un échantillon $x_1\,dots.h\,x_n$.

  - On divise l'ensemble des valeurs possibles de $X$ en environ 5 à 10 classes (intervalles de même largeur ou non).

  - Soit $K$, le nombre de classes. On construit le tableau de fréquences contenant : \ $n_j$ : fréquence (absolue), soit le nombre d'observations qui tombent dans la classe $j$, et \ $f_j = n_j\/n$ : fréquence relative de la classe $j$, pour $j = 1\,dots.h\,K$.

  - La surface d'un rectangle doit être proportionnelle à sa fréquence relative. Soit $ell_j$, la largeur de la classe $j$, alors $ell_j dot.op h_j = c dot.op f_j$, avec $c$ constant.

  - Classes égales : hauteurs égales aux fréquences absolues ou relatives.

  - Classes inégales : histogramme de densité ($c = 1$), où $ h_j = f_j\/ell_j $

  $sum f_j = 1$. L'aire est proportionnelle à $f_j$. Dans l'histogramme de densité, l'aire totale est $sum_j ell_j h_j = sum_j f_j = 1$.
]

// slides/Module_06/04_graphiques.typ · pages 35
#theorem(title: [L'aire d'un histogramme de densité vaut un])[
  #align(center)[#illustration(image("../slides/Module_06/figures/hauteur-histogramme.jpeg"), w: 100%, h: 361pt)]

  Chaque barre a pour largeur $ell_j$ et hauteur $h_j =\(n_j\/n\)\/ell_j$. Son aire est $ell_j h_j = n_j\/n = f_j$. Comme chaque observation appartient à une seule classe, la somme des aires vaut $sum_j f_j = 1$.
]

// slides/Module_06/04_graphiques.typ · pages 36
#example(title: [Deux histogrammes de concentrations de phosphates])[
  Cinquante mesures de la concentration de phosphates (en % du poids total) sont prises lors de recherches sur de nouvelles façons de produire des détergents. On obtient les observations suivantes :

  #figure(
    align(center)[#table(
      columns: 10,
      align: (right,right,right,right,right,right,right,right,right,right,),
      [4,0], [4,6], [5,4], [5,4], [5,7], [5,7], [5,8], [5,9], [6,5], [6,6],
      [6,6], [6,7], [6,8], [6,8], [7,0], [7,0], [7,1], [7,1], [7,2], [7,3],
      [7,4], [7,5], [7,5], [7,5], [7,8], [7,8], [8,1], [8,2], [8,2], [8,3],
      [8,7], [8,8], [8,8], [8,9], [8,9], [9,1], [9,3], [9,4], [9,5], [9,6],
      [9,6], [9,7], [9,7], [10,4], [10,4], [10,5], [11,1], [11,4], [11,5], [12,3],
    )]
    , kind: table
    )

  Quelles sont les valeurs extrêmes de l'échantillon et quels découpages peut-on comparer pour construire les histogrammes?

  *Réponse.* Les 50 observations vont de 4,0 à 12,3. On peut les
  répartir en classes successives de largeur 1 ou de largeur 2. Pour le
  découpage en classes inégales, on calcule la densité de chaque classe
  à l'aide du tableau de fréquences ci-dessous.
]

// slides/Module_06/04_graphiques.typ · pages 37
#property(title: [Histogramme à classes de même largeur])[
  Avec des classes de même largeur de la forme $\(x_(m i n)\,x_(m a x)\]$, l'histogramme aura l'allure suivante :

  #illustration(image("../slides/Module_06/figures/figure-05.svg"), w: 83%, h: 175pt)  ou  #illustration(image("../slides/Module_06/figures/figure-06.svg"), w: 83%, h: 175pt)

  À gauche (largeur 1, rouge), $h_j = f_j = n_j\/50$. Les effectifs inscrits sont $2\,6\,8\,10\,9\,8\,3\,3\,1$. À droite (largeur 2, bleu), $h_j = n_j$ et les effectifs valent $8\,18\,17\,6\,1$. Dans les deux cas, $sum n_j = 50$. L'annotation précise que 4,0 est compté dans la première classe : $\[4\;5\]$ et $\[4\;6\]$ respectivement.
]

// slides/Module_06/04_graphiques.typ · pages 38
#example(title: [Tableau de fréquences des phosphates])[
  Compléter le tableau de fréquences qui définit 8 classes de valeurs.

  *Réponse.*

  #figure(
    align(center)[#table(
      columns: 5,
      align: (center,center,center,center,center,),
      table.header([Classe ($j$)], [Largeur ($ell_j$)], [Fréq. ($n_j$)], [Fréq. rel. ($f_j$)], [Hauteur ($h_j$)],),
      table.hline(),
      [$\[4\,0\;6\,0\]$], [2], [8], [0,16], [0,08],
      [$\(6\,0\;7\,0\]$], [1], [8], [0,16], [0,16],
      [$\(7\,0\;8\,0\]$], [1], [10], [0,20], [0,20],
      [$\(8\,0\;8\,5\]$], [0,5], [4], [0,08], [0,16],
      [$\(8\,5\;9\,0\]$], [0,5], [5], [0,10], [0,20],
      [$\(9\,0\;10\,0\]$], [1], [8], [0,16], [0,16],
      [$\(10\,0\;11\,0\]$], [1], [3], [0,06], [0,06],
      [$\(11\,0\;13\,0\]$], [2], [4], [0,08], [0,04],
    )]
    , kind: table
    )

  Les trois premières lignes sont complétées par $\(ell_j\,n_j\,f_j\,h_j\)=\(2\,8\,0\,16\,0\,08\)$, $\(1\,8\,0\,16\,0\,16\)$, $\(1\,10\,0\,20\,0\,20\)$. L'annotation entoure la parenthèse ouvrante et précise « attention : 4,0 est compté ici ». Totaux inscrits : 50 et 1. Exemple de hauteur : $0\,16\/2 = 0\,08$.
]

// slides/Module_06/04_graphiques.typ · pages 39
#property(title: [Histogramme à classes de largeurs différentes])[
  #align(center)[#illustration(image("../slides/Module_06/figures/figure-07.svg"), w: 83%, h: 175pt)]

  \(Vous devriez être capable de produire un tel histogramme à la main à partir d'un échantillon.)

  Aire de chaque rectangle : $f_j$. Exemples manuscrits : $\(4\;6\]$ donne $2 times 0\,08 = 0\,16$, $\(8\;8\,5\]$ donne $0\,5 times 0\,16 = 0\,08$ et $\(11\;13\]$ donne $2 times 0\,04 = 0\,08$. Aire totale : 1. Avec $h_j = f_j$, les classes larges seraient visuellement trop importantes.
]

// slides/Module_06/04_graphiques.typ · pages 40
=== Diagrammes en boîte

Le #strong[diagramme en boîte] (#emph[boxplot] ou diagramme de quartiles) permet aussi d'illustrer la distribution d'une série d'observations. \ Un diagramme en boîte a l'allure suivante :

#align(center)[#illustration(image("../slides/Module_06/figures/schema-boite.png"), w: 57%, h: 160pt)]

#remark(title: [Complément])[
Les bords et la ligne centrale de la boîte désignent $Q_1\,Q_2\,Q_3$. À gauche, la moustache atteint la plus petite valeur $gt.eq b_(upright(i n f))$ (ici le minimum). À droite, elle atteint la plus grande valeur $lt.eq b_(upright(s u p))$. Les points au-delà de $b_(upright(s u p))$ sont les observations extrêmes. La borne supérieure se situe entre la moustache et le premier point extrême.
]

// slides/Module_06/04_graphiques.typ · pages 41–43
#definition(title: [Quartiles, moustaches et observations extrêmes], breakable: true)[
  Un diagramme en boîte peut être tracé à la verticale ou à l'horizontale. Il est constitué :

  - d'un axe gradué

  - d'une boîte aux extrémités en $Q_1 = q_(0\,25)$ et $Q_3 = q_(0\,75)$

  - d'une ligne centrale au niveau de la médiane $Q_2$

  - on calcule (on ne trace PAS) des bornes théoriques inférieure et supérieure : $ b_(upright(i n f)) & = q_(0\,25) - 1\,5 upright(E I Q)\
    b_(upright(s u p)) & = q_(0\,75) + 1\,5 upright(E I Q) $

  - d'un trait (« moustache ») de $Q_3$ jusqu'à #strong[la plus grande valeur de l'échantillon inférieure ou égale à $b_(upright(s u p))$]

  - d'un trait (« moustache ») de $Q_1$ jusqu'à #strong[la plus petite valeur de l'échantillon supérieure ou égale à $b_(upright(i n f))$]

  $upright(E I Q) = Q_3 - Q_1$. L'annotation réécrit les deux bornes sous la forme $Q_1 - 1\,5\(Q_3 - Q_1\)$ et $Q_3 + 1\,5\(Q_3 - Q_1\)$.

  // slides/Module_06/04_graphiques.typ · pages 44

  - de points pour chaque observation à l'extérieur de l'intervalle $\[b_(upright(i n f))\,b_(upright(s u p))\]$

  Les observations représentées par des points sur un boxplot sont parfois appelées #emph[données aberrantes] ou #emph[données extrêmes], puisqu'elles sont très peu plausibles sous une loi normale.

]

#example(title: [Fréquence théorique des valeurs extrêmes])[
  Si les quartiles d'une loi normale servent à fixer les bornes du
  diagramme en boîte, quelle proportion de valeurs se situe hors de ces
  bornes?

  *Réponse.* $Q_1 = mu - 0\,6745 sigma$, $Q_3 = mu + 0\,6745 sigma$ et $upright(E I Q) tilde.eq 1\,349 sigma$. Les bornes sont approximativement $mu - 2\,70 sigma$ et $mu + 2\,70 sigma$. Avec $Z$ normale centrée réduite, $upright(P)\(\|Z\|> 2\,70\)= 2 Phi\(- 2\,70\)tilde.eq 2\(0\,0035\)= 0\,007$. Compter environ 0,35 % par queue.
]

// slides/Module_06/04_graphiques.typ · pages 45
#property(title: [Lire la position, la dispersion et l'asymétrie], breakable: false)[
  Le diagramme en boîte permet d'évaluer en un coup d'œil certaines propriétés de la distribution des observations :

  - le centre de la distribution (mesuré par la médiane);

  - la dispersion (mesurée par l'écart interquartile);

  - la symétrie (l'écart entre le $1^(upright(e r))$ quartile et la médiane est-il le même que l'écart entre la médiane et le $3^(upright(e))$ quartile? les moustaches sont-elles de même longueur?);

  - la présence d'observations peu plausibles sous la loi normale (trop extrêmes);

  Mais surtout idéal pour comparer plusieurs échantillons simultanément .

  Les croquis comparent deux médianes puis deux écarts interquartiles. Les trois croquis du bas illustrent une distribution symétrique, une asymétrie à droite et des valeurs extrêmes.
]

// slides/Module_06/04_graphiques.typ · pages 46
#example(title: [Comparer des groupes par leurs diagrammes en boîte])[
  #align(center)[#illustration(image("../slides/Module_06/figures/boites-juxtaposees.svg"), w: 100%, h: 361pt)]

  Quels groupes ont les médianes les plus élevées et où observe-t-on la plus grande dispersion?

  *Réponse.* B et E ont les centres les plus élevés. E est très peu dispersé. Pour A, un point est repéré comme extrême. D a le centre le plus bas et la plus grande dispersion.
]

// slides/Module_06/04_graphiques.typ · pages 47
#example(title: [Diagramme en boîte des concentrations de phosphates], breakable: true)[
  Construire à la main le diagramme en boîte des concentrations de phosphates, et montrer qu'il a l'allure suivante :

  *Réponse.*

  #align(center)[#illustration(image("../slides/Module_06/figures/figure-08.svg"), w: 83%, h: 175pt)]

  $Q_1 = 6\,8$, $Q_2 = 7\,8$, $Q_3 = 9\,4$. Les bornes vérifient $b_(upright(i n f)) = 2\,9 < 4\,0$ (min.) et $b_(upright(s u p)) = 13\,3 > 12\,3$ (max.). Aucune donnée extrême : les moustaches vont du minimum au maximum.

  // slides/Module_06/04_graphiques.typ · pages 48

  $n = 50$ (données déjà ordonnées, voir le tableau des concentrations) $ Q_1 & = q_(0\,25) = x_(\(0\,25 dot.op 50 + 0\,5\)) = x_(\(13\)) = 6\,8\
  Q_2 & = q_(0\,5) = x_(\(25\,5\)) = frac(x_(\(25\)) + x_(\(26\)), 2) = frac(7\,8 + 7\,8, 2) = 7\,8\
  Q_3 & = q_(0\,75) = x_(\(0\,75 dot.op 50 + 0\,5\)) = x_(\(38\)) = 9\,4\
  upright(E I Q) & = Q_3 - Q_1 = 9\,4 - 6\,8 = 2\,6\
  b_(upright(i n f)) & = Q_1 - 1\,5 thin upright(E I Q) = 6\,8 - 3\,9 = 2\,9\
  b_(upright(s u p)) & = Q_3 + 1\,5 thin upright(E I Q) = 9\,4 + 3\,9 = 13\,3 $ Aucun point (aucune donnée extrême). \ Moustache gauche : plus petite valeur $gt.eq 2\,9$ $arrow.r x_(\(1\)) = 4\,0$. \ Moustache droite : plus grande valeur $lt.eq 13\,3$ $arrow.r x_(\(50\)) = 12\,3$.
]

// slides/Module_06/05_reponses.typ · pages 54
#text(size: 10pt)[
  Le support d'origine a été rédigé avec Beamer et une classe fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900.
]
