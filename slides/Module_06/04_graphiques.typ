#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 30
#divider[Représentation graphique]

// PDF d’origine, p. 31
#course-page([Histogramme])[
#illustration(image("figures/forme-histo-1.png"), w: 29%, h: 160pt) #illustration(image("figures/forme-histo-2.png"), w: 29%, h: 160pt) #illustration(image("figures/forme-histo-3.png"), w: 29%, h: 160pt)

- L'histogramme sert à #strong[estimer une fonction de densité à partir d'un échantillon].

- Utile pour déterminer si un certain modèle probabiliste est approprié pour la population d'où provient l'échantillon.

- Si l'histogramme est en forme de cloche (#strong[unimodal] et #strong[symétrique]), nous serons à l'aise avec le postulat de normalité de la population.
]
#if notes [
#teacher-note([Histogramme])[
#strong[PDF d'origine, p.~31, diapo 25]

Les annotations tracent l'allure de chaque densité. Le deuxième histogramme est asymétrique à droite, le troisième à gauche. Les deux sont indiqués comme trop asymétriques pour la loi normale.
]
]

// PDF d’origine, p. 32–34
#if not notes [
#course-page([Procédure pour tracer un histogramme])[
Soit un échantillon $x_1\,dots.h\,x_n$.

- On divise l'ensemble des valeurs possibles de $X$ en environ 5 à 10 classes (intervalles de même largeur ou non).
]
]
#if not notes [
#course-page([Procédure pour tracer un histogramme])[
Soit un échantillon $x_1\,dots.h\,x_n$.

- On divise l'ensemble des valeurs possibles de $X$ en environ 5 à 10 classes (intervalles de même largeur ou non).

- Soit $K$, le nombre de classes. On construit le tableau de fréquences contenant : \ $n_j$ : fréquence (absolue), soit le nombre d'observations qui tombent dans la classe $j$, et \ $f_j = n_j\/n$ : fréquence relative de la classe $j$, pour $j = 1\,dots.h\,K$.
]
]
#course-page([Procédure pour tracer un histogramme])[
Soit un échantillon $x_1\,dots.h\,x_n$.

- On divise l'ensemble des valeurs possibles de $X$ en environ 5 à 10 classes (intervalles de même largeur ou non).

- Soit $K$, le nombre de classes. On construit le tableau de fréquences contenant : \ $n_j$ : fréquence (absolue), soit le nombre d'observations qui tombent dans la classe $j$, et \ $f_j = n_j\/n$ : fréquence relative de la classe $j$, pour $j = 1\,dots.h\,K$.

- La surface d'un rectangle doit être proportionnelle à sa fréquence relative. Soit $ell_j$, la largeur de la classe $j$, alors $ell_j dot.op h_j = c dot.op f_j$, avec $c$ constant.

- Classes égales : hauteurs égales aux fréquences absolues ou relatives.

- Classes inégales : histogramme de densité ($c = 1$), où $ h_j = f_j\/ell_j $
]
#if notes [
#teacher-note([Procédure pour tracer un histogramme])[
#strong[PDF d'origine, p.~34, diapo 26]

$sum f_j = 1$. L'aire est proportionnelle à $f_j$. Dans l'histogramme de densité, l'aire totale est $sum_j ell_j h_j = sum_j f_j = 1$.
]
]

// PDF d’origine, p. 35
#course-page([Hauteur des rectangles d'un histogramme])[
#align(center)[#illustration(image("figures/hauteur-histogramme.jpeg"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Hauteur des rectangles d'un histogramme])[
#strong[PDF d'origine, p.~35, diapo 27]

La barre désignée a pour largeur $ell_j$ et hauteur $h_j =\(n_j\/n\)\/ell_j$. Son aire est $ell_j h_j = n_j\/n = f_j$.
]
]

// PDF d’origine, p. 36
#course-page([Exemple 4])[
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

Tracer un histogramme dont les classes sont de largeur égale, et un autre dont les classes ont des longueurs variables.
]
#if notes [
#teacher-note([Exemple 4])[
#strong[PDF d'origine, p.~36, diapo 28]

Les 50 observations sont déjà en ordre croissant. $x_(\(1\)) = 4\,0$, $x_(\(50\)) = 12\,3$. Les traits rouges de la source délimitent les classes de la diapo 30.
]
]

// PDF d’origine, p. 37
#course-page([Histogramme dont les classes sont de largeur égale])[
Avec des classes de même largeur de la forme $\(x_(m i n)\,x_(m a x)\]$, l'histogramme aura l'allure suivante :

#illustration(image("figures/figure-05.svg"), w: 83%, h: 175pt)  ou  #illustration(image("figures/figure-06.svg"), w: 83%, h: 175pt)
]
#if notes [
#teacher-note([Histogramme dont les classes sont de largeur égale])[
#strong[PDF d'origine, p.~37, diapo 29]

À gauche (largeur 1, rouge), $h_j = f_j = n_j\/50$. Les effectifs inscrits sont $2\,6\,8\,10\,9\,8\,3\,3\,1$. À droite (largeur 2, bleu), $h_j = n_j$ et les effectifs valent $8\,18\,17\,6\,1$. Dans les deux cas, $sum n_j = 50$. L'annotation précise que 4,0 est compté dans la première classe : $\[4\;5\]$ et $\[4\;6\]$ respectivement.
]
]

// PDF d’origine, p. 38
#course-page([Exemple 4 (suite)])[
Compléter le tableau de fréquences qui définit 8 classes de valeurs.

#figure(
  align(center)[#table(
    columns: 5,
    align: (center,center,center,center,center,),
    table.header([Classe ($j$)], [Largeur ($ell_j$)], [Fréq. ($n_j$)], [Fréq. rel. ($f_j$)], [Hauteur ($h_j$)],),
    table.hline(),
    [$\(4\,0\;6\,0\]$], [], [], [], [],
    [$\(6\,0\;7\,0\]$], [], [8], [], [],
    [$\(7\,0\;8\,0\]$], [], [10], [], [],
    [$\(8\,0\;8\,5\]$], [0,5], [4], [0,08], [0,16],
    [$\(8\,5\;9\,0\]$], [0,5], [5], [0,10], [0,20],
    [$\(9\,0\;10\,0\]$], [1], [8], [0,16], [0,16],
    [$\(10\,0\;11\,0\]$], [1], [3], [0,06], [0,06],
    [$\(11\,0\;13\,0\]$], [2], [4], [0,08], [0,04],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Exemple 4 (suite)])[
#strong[PDF d'origine, p.~38, diapo 30]

Les trois premières lignes sont complétées par $\(ell_j\,n_j\,f_j\,h_j\)=\(2\,8\,0\,16\,0\,08\)$, $\(1\,8\,0\,16\,0\,16\)$, $\(1\,10\,0\,20\,0\,20\)$. L'annotation entoure la parenthèse ouvrante et précise « attention : 4,0 est compté ici ». Totaux inscrits : 50 et 1. Exemple de hauteur : $0\,16\/2 = 0\,08$.
]
]

// PDF d’origine, p. 39
#course-page([Histogramme avec classes de largeur inégale])[
#align(center)[#illustration(image("figures/figure-07.svg"), w: 83%, h: 175pt)]

\(Vous devriez être capable de produire un tel histogramme à la main à partir d'un échantillon.)
]
#if notes [
#teacher-note([Histogramme avec classes de largeur inégale])[
#strong[PDF d'origine, p.~39, diapo 31]

Aire de chaque rectangle : $f_j$. Exemples manuscrits : $\(4\;6\]$ donne $2 times 0\,08 = 0\,16$, $\(8\;8\,5\]$ donne $0\,5 times 0\,16 = 0\,08$ et $\(11\;13\]$ donne $2 times 0\,04 = 0\,08$. Aire totale : 1. Avec $h_j = f_j$, les classes larges seraient visuellement trop importantes.
]
]

// PDF d’origine, p. 40
#course-page([Diagramme en boîte])[
Le #strong[diagramme en boîte] (#emph[boxplot] ou diagramme de quartiles) permet aussi d'illustrer la distribution d'une série d'observations. \ Un diagramme en boîte a l'allure suivante :

#align(center)[#illustration(image("figures/schema-boite.png"), w: 57%, h: 160pt)]
]
#if notes [
#teacher-note([Diagramme en boîte])[
#strong[PDF d'origine, p.~40, diapo 32]

Les bords et la ligne centrale de la boîte désignent $Q_1\,Q_2\,Q_3$. À gauche, la moustache atteint la plus petite valeur $gt.eq b_(upright(i n f))$ (ici le minimum). À droite, elle atteint la plus grande valeur $lt.eq b_(upright(s u p))$. Les points au-delà de $b_(upright(s u p))$ sont les observations extrêmes. La borne supérieure se situe entre la moustache et le premier point extrême.
]
]

// PDF d’origine, p. 41–43
#if not notes [
#course-page([Procédure de construction d'un diag. en boîte])[
Un diagramme en boîte peut être tracé à la verticale ou à l'horizontale. Il est constitué :

- d'un axe gradué
]
]
#if not notes [
#course-page([Procédure de construction d'un diag. en boîte])[
Un diagramme en boîte peut être tracé à la verticale ou à l'horizontale. Il est constitué :

- d'un axe gradué

- d'une boîte aux extrémités en $Q_1 = q_(0\,25)$ et $Q_3 = q_(0\,75)$

- d'une ligne centrale au niveau de la médiane $Q_2$
]
]
#course-page([Procédure de construction d'un diag. en boîte])[
Un diagramme en boîte peut être tracé à la verticale ou à l'horizontale. Il est constitué :

- d'un axe gradué

- d'une boîte aux extrémités en $Q_1 = q_(0\,25)$ et $Q_3 = q_(0\,75)$

- d'une ligne centrale au niveau de la médiane $Q_2$

- on calcule (on ne trace PAS) des bornes théoriques inférieure et supérieure : $ b_(upright(i n f)) & = q_(0\,25) - 1\,5 upright(E I Q)\
  b_(upright(s u p)) & = q_(0\,75) + 1\,5 upright(E I Q) $

- d'un trait (« moustache ») de $Q_3$ jusqu'à #strong[la plus grande valeur de l'échantillon inférieure ou égale à $b_(upright(s u p))$]

- d'un trait (« moustache ») de $Q_1$ jusqu'à #strong[la plus petite valeur de l'échantillon supérieure ou égale à $b_(upright(i n f))$]
]
#if notes [
#teacher-note([Procédure de construction d'un diag. en boîte])[
#strong[PDF d'origine, p.~43, diapo 33]

$upright(E I Q) = Q_3 - Q_1$. L'annotation réécrit les deux bornes sous la forme $Q_1 - 1\,5\(Q_3 - Q_1\)$ et $Q_3 + 1\,5\(Q_3 - Q_1\)$.
]
]

// PDF d’origine, p. 44
#course-page([Procédure (suite)])[
- de points pour chaque observation à l'extérieur de l'intervalle $\[b_(upright(i n f))\,b_(upright(s u p))\]$

Les observations représentées par des points sur un boxplot sont parfois appelées #emph[données aberrantes] ou #emph[données extrêmes], puisqu'elles sont très peu plausibles sous une loi normale.

#underline[Exercice] : Remplacer les quartiles échantillonnaux par les quartiles théoriques sous une loi $N\(mu\,sigma^2\)$ dans les équations (1)-(2) et calculer $upright(P)\(X < b_(upright(i n f)) upright(" ou ") X > b_(upright(s u p))\)$ si $X tilde.op N\(mu\,sigma^2\)$. Quelle est la probabilité d'observer une valeur extrême, i.e. hors de $\[b_(upright(i n f))\,b_(upright(s u p))\]$?
]
#if notes [
#teacher-note([Procédure (suite)])[
#strong[PDF d'origine, p.~44, diapo 34]

$Q_1 = mu - 0\,6745 sigma$, $Q_3 = mu + 0\,6745 sigma$ et $upright(E I Q) tilde.eq 1\,349 sigma$. Les bornes sont approximativement $mu - 2\,70 sigma$ et $mu + 2\,70 sigma$. Avec $Z$ normale centrée réduite, $upright(P)\(\|Z\|> 2\,70\)= 2 Phi\(- 2\,70\)tilde.eq 2\(0\,0035\)= 0\,007$. Compter environ 0,35 % par queue.
]
]

// PDF d’origine, p. 45
#course-page([Utilité du diagramme en boîte])[
Le diagramme en boîte permet d'évaluer en un coup d'œil certaines propriétés de la distribution des observations :

- le centre de la distribution (mesuré par la médiane);

- la dispersion (mesurée par l'écart interquartile);

- la symétrie (l'écart entre le $1^(upright(e r))$ quartile et la médiane est-il le même que l'écart entre la médiane et le $3^(upright(e))$ quartile? les moustaches sont-elles de même longueur?);

- la présence d'observations peu plausibles sous la loi normale (trop extrêmes);

Mais surtout idéal pour comparer plusieurs échantillons simultanément (voir page suivante).
]
#if notes [
#teacher-note([Utilité du diagramme en boîte])[
#strong[PDF d'origine, p.~45, diapo 35]

Les croquis comparent deux médianes puis deux écarts interquartiles. Les trois croquis du bas illustrent une distribution symétrique, une asymétrie à droite et des valeurs extrêmes.
]
]

// PDF d’origine, p. 46
#course-page([Diagrammes en boîte juxtaposés])[
#align(center)[#illustration(image("figures/boites-juxtaposees.svg"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Diagrammes en boîte juxtaposés])[
#strong[PDF d'origine, p.~46, diapo 36]

B et E ont les centres les plus élevés. E est très peu dispersé. Pour A, un point est repéré comme extrême. D a le centre le plus bas et la plus grande dispersion.
]
]

// PDF d’origine, p. 47
#course-page([Exercice (retour à l'exemple 4)])[
Construire à la main le diagramme en boîte des concentrations de phosphates, et montrer qu'il a l'allure suivante :

#align(center)[#illustration(image("figures/figure-08.svg"), w: 83%, h: 175pt)]
]
#if notes [
#teacher-note([Exercice (retour à l'exemple 4)])[
#strong[PDF d'origine, p.~47, diapo 37]

$Q_1 = 6\,8$, $Q_2 = 7\,8$, $Q_3 = 9\,4$. Les bornes vérifient $b_(upright(i n f)) = 2\,9 < 4\,0$ (min.) et $b_(upright(s u p)) = 13\,3 > 12\,3$ (max.). Aucune donnée extrême : les moustaches vont du minimum au maximum.
]
]

// PDF d’origine, p. 48
#course-page([Diagramme en boîte des phosphates])[
$n = 50$ (données déjà ordonnées, diapo 28) $ Q_1 & = q_(0\,25) = x_(\(0\,25 dot.op 50 + 0\,5\)) = x_(\(13\)) = 6\,8\
Q_2 & = q_(0\,5) = x_(\(25\,5\)) = frac(x_(\(25\)) + x_(\(26\)), 2) = frac(7\,8 + 7\,8, 2) = 7\,8\
Q_3 & = q_(0\,75) = x_(\(0\,75 dot.op 50 + 0\,5\)) = x_(\(38\)) = 9\,4\
upright(E I Q) & = Q_3 - Q_1 = 9\,4 - 6\,8 = 2\,6\
b_(upright(i n f)) & = Q_1 - 1\,5 thin upright(E I Q) = 6\,8 - 3\,9 = 2\,9\
b_(upright(s u p)) & = Q_3 + 1\,5 thin upright(E I Q) = 9\,4 + 3\,9 = 13\,3 $ Aucun point (aucune donnée extrême). \ Moustache gauche : plus petite valeur $gt.eq 2\,9$ $arrow.r x_(\(1\)) = 4\,0$. \ Moustache droite : plus grande valeur $lt.eq 13\,3$ $arrow.r x_(\(50\)) = 12\,3$.
]

]
