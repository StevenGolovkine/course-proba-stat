#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": fit-table, fit-equation

// Contenu adapté des diapositives de slides/Module_06/cours.typ.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Statistiques descriptives

== Jeu de données et types de variables

Dans un procédé de production, on peut relever la température,
la luminosité et les réglages du mélangeur pour chaque lot. Le
type de chaque variable détermine les résumés qu'on peut calculer.

// slides/Module_06/01_introduction.typ · page 3
#definition(title: [Observations et variables d'un jeu de données])[
  Une *unité statistique* est un élément sur lequel on recueille
  de l'information, par exemple un lot. Une *variable* est une
  caractéristique relevée sur ces unités. Dans le tableau, une
  ligne rassemble les valeurs observées sur une unité, et chaque
  colonne décrit une caractéristique ou identifie l'unité.
]

#figure(
  table(
    columns: 5,
    align: center,
    table.header([Lot], [Luminosité (lx)], [Catalyseur],
      [Vitesse du mélangeur], [Température (°C)]),
    [1], [12.0], [Oui], [Basse], [17],
    [2], [13.5], [Non], [Moyenne], [15],
    [3], [11.5], [Non], [Haute], [14],
    [4], [13.0], [Oui], [Moyenne], [18],
    [5], [14.0], [Non], [Basse], [21],
  ),
  kind: table,
  caption: [Extrait des données relevées sur des lots de production.],
)

// slides/Module_06/01_introduction.typ · pages 6–8
#definition(title: [Types de variables statistiques])[
  - Une variable *quantitative* exprime une mesure, comme une
    température, ou un dénombrement, comme un nombre de fissures.
    Elle peut être continue ou discrète.
  - Une variable *qualitative ordinale* prend des modalités qui
    se rangent dans un ordre naturel, comme « basse », « moyenne »
    et « haute » pour le réglage du mélangeur.
  - Une variable *qualitative nominale* prend des modalités qu'on
    peut présenter dans n'importe quel ordre, comme la présence
    ou l'absence d'un catalyseur.
]

Le numéro du lot sert d'identifiant. Un nombre utilisé comme code,
par exemple pour une région administrative, désigne une catégorie.
Pour le catalyseur, on peut compter la fréquence de chaque modalité.
Pour la température, on peut aussi calculer une moyenne et mesurer
la dispersion autour de cette moyenne. Ce chapitre porte surtout
sur les résumés des variables quantitatives.

== Description numérique

=== Mesures de position

Les mesures de position situent les données sur leur échelle.
La moyenne sert de point d'équilibre, la médiane se lit au milieu
de l'échantillon ordonné et le mode indique les valeurs les plus
fréquentes. Les quantiles généralisent la lecture par rang.

// slides/Module_06/02_position.typ · pages 10–11
#definition(title: [Moyenne échantillonnale])[
  Pour $n gt.eq 1$ observations $x_1,dots.h,x_n$, la *moyenne
  échantillonnale* est
  $
    overline(x)=frac(x_1+dots.h+x_n,n)=frac(1,n) sum_(i=1)^n x_i.
  $
  La moyenne $overline(x)$ se calcule sur les données observées.
  La moyenne théorique $mu=expect(X)$ est un paramètre de la loi
  de la population.
]

La somme des écarts $x_i-overline(x)$ vaut zéro. Sur un diagramme
de points, la moyenne est donc le point d'équilibre. Une observation
très éloignée des autres peut déplacer ce point, car sa valeur
intervient directement dans la somme.

#figure(
  image(
    "../figures/chapitre-06/moyenne-diagrammes-points.svg",
    width: 410pt,
    alt: "Deux diagrammes de points sur des échelles différentes. À gauche, les valeurs 1, 2, 3, 4, 4 et 10 donnent une moyenne de 4. À droite, six points sont empilés à 20, avec un point à 100 et un à 150. Le trait pointillé indique la moyenne de 46,25.",
  ),
  caption: [Les traits pointillés indiquent les moyennes sur deux
    échelles différentes. À droite, six observations valent $20$.
    Les valeurs $100$ et $150$ portent la moyenne de l'échantillon
    à $46.25$.],
)

// slides/Module_06/02_position.typ · pages 16–17
#definition(title: [Échantillon ordonné et statistiques d'ordre])[
  En rangeant les observations par ordre croissant, on obtient
  $x_(\(1\)) lt.eq dots.h lt.eq x_(\(n\))$. La valeur
  $x_(\(i\))$ est l'observation de rang $i$, appelée
  *statistique d'ordre*. Les valeurs répétées occupent chacune
  un rang. Les rangs $1$ et $n$ donnent le minimum et le maximum.
]

#example(title: [Ordonner les observations d'un échantillon])[
  Dans l'ordre de collecte, les valeurs sont $8,17,2,11$.
  En les ordonnant, on obtient $2,8,11,17$. Ainsi,
  $x_(\(1\))=2$, $x_(\(2\))=8$, $x_(\(3\))=11$ et $x_(\(4\))=17$.
]

// slides/Module_06/02_position.typ · pages 18–19
#definition(title: [Médiane échantillonnale])[
  La *médiane échantillonnale* $tilde(x)$ est la valeur centrale
  si l'effectif est impair, et la moyenne des deux valeurs
  centrales si l'effectif est pair.
  $
    tilde(x)=cases(
      x_(\(k+1\)) & "si " n=2k+1,
      frac(x_(\(k\))+x_(\(k+1\)),2) & "si " n=2k.
    )
  $
]

Avec $21$ observations, on lit le rang $11$. Avec $22$ observations,
on prend la moyenne des rangs $11$ et $12$. La médiane dépend des
valeurs centrales et de leur rang. Déplacer des observations
éloignées du centre sans changer ces valeurs laisse la médiane
inchangée.

#figure(
  image(
    "../slides/Module_06/figures/figure-02.svg",
    width: 380pt,
    alt: "Deux diagrammes de points. La médiane du premier vaut 3,5. Dans le second, les deux valeurs centrales sont 20 et 60 et leur moyenne vaut 40.",
  ),
  caption: [Dans l'échantillon de droite, les deux valeurs centrales
    sont $20$ et $60$. La médiane vaut $40$ et la moyenne vaut $49$.],
)

// slides/Module_06/02_position.typ · pages 12 et 19
#example(title: [Retirer le minimum et le maximum])[
  Un échantillon de $30$ observations a une moyenne de $112$ et une
  médiane de $114$. Quels calculs faut-il refaire si on retire une
  observation à chaque extrémité de l'échantillon ordonné?

  *Moyenne.* La somme initiale vaut $30 times 112=3360$.
  La moyenne des $28$ observations restantes est
  $
    frac(3360-x_(\(1\))-x_(\(30\)),28).
  $
  Elle vaut $112$ exactement si les deux valeurs retirées
  totalisent $224$. Avec un minimum de $2$ et un maximum de
  $500$, elle vaut $2858/28 approx 102.1$.

  *Médiane.* Les rangs $14$ et $15$ des $28$ valeurs restantes
  correspondent aux anciens rangs $15$ et $16$. Ce sont les
  mêmes valeurs centrales, donc la médiane vaut encore $114$.
]

// slides/Module_06/02_position.typ · pages 13–15
#definition(title: [Médiane dans la population])[
  Une *médiane* $m$ de la loi de $X$ vérifie
  $
    prob(X lt.eq m) gt.eq 1/2, quad prob(X gt.eq m) gt.eq 1/2.
  $
  Si la fonction de répartition est continue, une médiane
  vérifie $F_X\(m\)=0.5$.
]

Le centre d'une loi symétrique est une médiane. Il donne aussi
la moyenne lorsque celle-ci existe. Par exemple, pour la loi
uniforme sur $[10,12]$, la moyenne et la médiane valent $11$.
Dans la loi bêta illustrée, la queue à droite déplace la moyenne
vers les grandes valeurs. La moyenne vaut $0.25$ et la médiane
vaut environ $0.23$.

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    image("../slides/Module_06/figures/loi-uniforme.png", width: 100%,
      alt: "Densité uniforme constante entre 10 et 12."),
    image("../slides/Module_06/figures/loi-beta.png", width: 100%,
      alt: "Densité bêta dont le sommet est près de la borne inférieure et la queue s'étire à droite."),
  ),
  caption: [Densités d'une loi uniforme et d'une loi bêta asymétrique à droite.],
)

// slides/Module_06/02_position.typ · page 20
#definition(title: [Mode])[
  Dans un échantillon, un *mode* est une valeur d'effectif maximal.
  Dans une population, c'est une valeur où la fonction de masse
  ou la densité atteint son maximum. Une répartition est
  *unimodale* si elle a un seul mode et *bimodale* si elle en a
  deux. Le terme *multimodale* désigne une répartition à plusieurs modes.
]

Dans l'échantillon $1,2,2,4,4,5,9,11,15,15,17$, les valeurs
$2$, $4$ et $15$ sont les trois modes. Pour une loi normale, la
densité atteint son maximum en $mu$. Pour une loi qui attribue
la masse $1/3$ à $1$ et $2/3$ à $2$, le mode est $2$.

// slides/Module_06/02_position.typ · pages 21–22
#definition(title: [Quantiles théoriques et échantillonnaux])[
  Pour $0<a<1$, le *quantile théorique* d'ordre $a$ est le seuil
  auquel la fonction de répartition atteint ou dépasse $a$ pour
  la première fois.
  $ c_a=inf {x in bb(R) mid(|) F_X\(x\) gt.eq a}. $
  Si $F_X$ est continue et strictement croissante près de ce seuil,
  on le trouve en résolvant $F_X\(c_a\)=a$.

  Le calcul d'un *quantile échantillonnal* $q_a$ dépend de la
  convention de rang. Dans ce cours, on utilise $r=n a+0.5$.
  On prend le minimum si $r lt.eq 1$ et le maximum si $r gt.eq n$.
  Entre ces bornes, on interpole entre les rangs $k=floor(r)$ et
  $k+1$, avec un poids $w=r-k$ pour le rang supérieur.
  $
    q_a=(1-w)x_(\(k\))+w x_(\(k+1\)).
  $
  Pour un rang entier, $w=0$ et on lit directement la valeur de
  ce rang.
]

#example(title: [Calcul de deux quantiles échantillonnaux])[
  Les cinq observations $4,3,8,9,6$ s'ordonnent $3,4,6,8,9$.

  - Pour $a=0.30$, le rang vaut $5 times 0.30+0.5=2$, donc
    $q_(0.30)=x_(\(2\))=4$.
  - Pour $a=0.65$, le rang vaut $3.75$. Les rangs $3$ et $4$
    contiennent $6$ et $8$, d'où
    $q_(0.65)=0.25 times 6+0.75 times 8=7.5$.
]

// slides/Module_06/02_position.typ · pages 23–24
#definition(title: [Quartiles échantillonnaux])[
  Les *quartiles* sont les quantiles d'ordres $0.25$, $0.50$ et
  $0.75$. Ils donnent des repères pour situer les quarts de
  l'échantillon ordonné.
  $
    Q_1=q_(0.25), quad Q_2=q_(0.50)=tilde(x), quad Q_3=q_(0.75).
  $
  Lorsque des observations sont égales, plusieurs rangs peuvent
  correspondre à une même valeur de quartile.
]

#example(title: [Quartiles de onze observations])[
  Les observations ordonnées sont $1,2,2,4,4,5,9,11,15,15,17$.
  Les rangs $11a+0.5$ associés aux trois quartiles sont $3.25$,
  $6$ et $8.75$.
  $
    Q_1 &= 0.75 times 2 + 0.25 times 4 = 2.5, \
    Q_2 &= x_(\(6\)) = 5, \
    Q_3 &= 0.25 times 11 + 0.75 times 15 = 14.
  $
] <ex-quartiles-onze>

// slides/Module_06/03_dispersion.typ · page 25
=== Mesures de dispersion

Deux matériaux peuvent avoir la même durée de vie moyenne et
présenter des durées de vie plus ou moins régulières. Une mesure
de dispersion indique à quel point les observations sont
réparties sur l'échelle.

#figure(
  image(
    "../slides/Module_06/figures/figure-04.svg",
    width: 380pt,
    alt: "Deux diagrammes de points sur la même échelle. Les deux ont une moyenne de 20. Les valeurs du premier vont de 18 à 22 et celles du second de 10 à 30.",
  ),
  caption: [Les deux échantillons ont pour moyenne $20$. Les valeurs
    sont plus étalées dans le diagramme de droite.],
)

// slides/Module_06/03_dispersion.typ · page 26
#definition(title: [Étendue échantillonnale])[
  L'*étendue* mesure la distance entre le minimum et le maximum.
  $ R=x_(\(n\))-x_(\(1\)). $
  Elle dépend uniquement de ces deux observations et varie
  lorsqu'une valeur très éloignée déplace l'une des extrémités.
]

// slides/Module_06/03_dispersion.typ · page 27
#definition(title: [Variance et écart-type échantillonnaux])[
  Pour $n gt.eq 2$, la *variance échantillonnale* et l'*écart-type
  échantillonnal* sont
  $
    s^2=frac(1,n-1) sum_(i=1)^n (x_i-overline(x))^2,
    quad s=sqrt(s^2).
  $
  Les carrés donnent davantage de poids aux observations éloignées
  de la moyenne. L'écart-type exprime la dispersion dans les mêmes
  unités que les observations.
]

En développant les carrés et en utilisant $sum_i x_i=n overline(x)$,
on obtient la formule de calcul suivante.
$
  s^2=frac(sum_(i=1)^n x_i^2-n overline(x)^2,n-1).
$
Pour un échantillon aléatoire de variables indépendantes et de
même loi, le dénominateur $n-1$ donne un estimateur sans biais
de la variance de la population. Ce résultat est établi au
chapitre sur l'estimation ponctuelle.

// slides/Module_06/03_dispersion.typ · page 28
#definition(title: [Écart interquartile])[
  L'*écart interquartile* mesure la largeur de l'intervalle des
  valeurs centrales délimité par $Q_1$ et $Q_3$.
  $ upright("EIQ")=Q_3-Q_1. $
]

Pour une loi normale, les quartiles théoriques $Q_1$ et $Q_3$
sont proches de $mu-0.6745 sigma$ et de $mu+0.6745 sigma$.
Leur écart vaut donc environ $1.349 sigma$.

// slides/Module_06/03_dispersion.typ · page 29
#example(title: [Dispersion de onze observations])[
  Reprenons les onze observations de l'@ex-quartiles-onze[exemple].
  Leur minimum vaut $1$ et leur maximum $17$, donc l'étendue
  vaut $R=17-1=16$. Les quartiles donnent
  $upright("EIQ")=14-2.5=11.5$.

  Pour l'écart-type, on utilise la somme des valeurs, $85$, et
  la somme de leurs carrés, $1007$.
  $
    overline(x) &= frac(85,11), \
    s^2 &= frac(1007-11 (85/11)^2,10) approx 35.02, \
    s &= sqrt(s^2) approx 5.92.
  $
  La moyenne $overline(x) approx 7.73$ dépasse la médiane $5$.
  Les plus grandes valeurs contribuent à relever la moyenne et
  à accroître les écarts à celle-ci.
]

== Représentation graphique

=== Histogrammes et choix des classes

Un histogramme regroupe les observations quantitatives en
intervalles. Il montre où les valeurs se concentrent et dans
quel sens s'étendent les queues. Une forme en cloche, avec un
sommet et deux côtés à peu près symétriques, est compatible
avec un modèle normal.

#figure(
  grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 0.8em,
    image("../slides/Module_06/figures/forme-histo-1.png", width: 100%,
      alt: "Histogramme à peu près symétrique et concentré vers le centre."),
    image("../slides/Module_06/figures/forme-histo-2.png", width: 100%,
      alt: "Histogramme dont les fréquences sont concentrées à gauche, avec une queue à droite."),
    image("../slides/Module_06/figures/forme-histo-3.png", width: 100%,
      alt: "Histogramme dont les fréquences sont concentrées à droite, avec une queue à gauche."),
  ),
  caption: [De gauche à droite, une forme à peu près symétrique,
    une asymétrie à droite et une asymétrie à gauche.],
)

// slides/Module_06/04_graphiques.typ · pages 32–35
#definition(title: [Classes, effectifs et fréquences relatives])[
  On choisit des classes qui couvrent les observations et on
  attribue chaque observation à une seule classe. Pour la classe
  $j$, on note $ell_j$ sa largeur, $n_j$ son effectif et
  $f_j=n_j/n$ sa fréquence relative. Les effectifs totalisent
  $n$ et les fréquences relatives totalisent $1$.
]

On peut comparer plusieurs découpages. Des classes larges
regroupent davantage d'observations et lissent la forme du
graphique. Des classes étroites montrent plus de détails. Avec
quelques dizaines d'observations, cinq à dix classes constituent
un point de départ.

#block(breakable: false)[
  #property(title: [Aire d'un histogramme de densité])[
    On donne au rectangle de la classe $j$ la hauteur
    $h_j=f_j/ell_j$. Son aire est $f_j$ et l'aire totale de
    l'histogramme vaut $1$.
  ]

  #proof[
    Le rectangle a pour largeur $ell_j$ et pour hauteur
    $f_j/ell_j$. Son aire vaut donc
    $ell_j h_j=f_j$. En additionnant les aires, on obtient
    $sum_j f_j=1$.
  ]
]

Pour des classes de même largeur, les effectifs, les fréquences
relatives et les hauteurs de densité sont proportionnels. On
peut utiliser l'une de ces échelles pour comparer les classes
du même graphique. Si les largeurs diffèrent, on divise chaque
fréquence relative par la largeur correspondante pour obtenir
une aire égale à la fréquence.

// slides/Module_06/04_graphiques.typ · pages 36–37
#example(title: [Concentrations de phosphates et choix des classes], breakable: true)[
  On dispose de $50$ mesures de concentration de phosphates,
  exprimées en pourcentage du poids total.

  #figure(
    table(
      columns: 10,
      align: right,
      fill: none,
      [4.0], [4.6], [5.4], [5.4], [5.7], [5.7], [5.8], [5.9], [6.5], [6.6],
      [6.6], [6.7], [6.8], [6.8], [7.0], [7.0], [7.1], [7.1], [7.2], [7.3],
      [7.4], [7.5], [7.5], [7.5], [7.8], [7.8], [8.1], [8.2], [8.2], [8.3],
      [8.7], [8.8], [8.8], [8.9], [8.9], [9.1], [9.3], [9.4], [9.5], [9.6],
      [9.6], [9.7], [9.7], [10.4], [10.4], [10.5], [11.1], [11.4], [11.5], [12.3],
    ),
    kind: table,
    caption: [Concentrations de phosphates, en pourcentage, rangées en ordre croissant.],
  ) <tab-phosphates>

  Le minimum vaut $4.0$ et le maximum $12.3$. Pour des classes
  de largeur $1$, on prend d'abord $\[4,5\]$, puis $\]5,6\]$,
  $\]6,7\]$ et ainsi de suite. La première classe inclut le
  minimum. Les effectifs successifs sont $2,6,8,10,9,8,3,3,1$.
  Avec des classes de largeur $2$, on commence par $\[4,6\]$
  et on obtient les effectifs $8,18,17,6,1$.

  #figure(
    image(
      "../figures/chapitre-06/phosphates-classes-egales.svg",
      width: 425pt,
      alt: "Deux histogrammes de densité des mêmes concentrations de phosphates. Le premier utilise des classes de largeur 1, le second des classes de largeur 2, sur les mêmes axes.",
    ),
    caption: [Les classes de largeur $2$ regroupent celles de
      largeur $1$. Les deux graphiques utilisent la même échelle
      de densité.],
  )
]

// slides/Module_06/04_graphiques.typ · pages 38–39
#example(title: [Histogramme à classes de largeurs différentes], breakable: true)[
  On répartit les mêmes mesures en huit classes. Dans
  $\[4,6\]$, huit mesures sur cinquante donnent une fréquence
  relative de $0.16$. La classe est large de $2$, donc son
  rectangle a pour hauteur $0.16/2=0.08$.

  #align(center, table(
    columns: 5,
    align: center,
    table.header([Classe], [Largeur $ell_j$], [Effectif $n_j$],
      [Fréq. relative $f_j$], [Hauteur $h_j$]),
    [$\[4,6\]$], [2], [8], [0.16], [0.08],
    [$\]6,7\]$], [1], [8], [0.16], [0.16],
    [$\]7,8\]$], [1], [10], [0.20], [0.20],
    [$\]8,8.5\]$], [0.5], [4], [0.08], [0.16],
    [$\]8.5,9\]$], [0.5], [5], [0.10], [0.20],
    [$\]9,10\]$], [1], [8], [0.16], [0.16],
    [$\]10,11\]$], [1], [3], [0.06], [0.06],
    [$\]11,13\]$], [2], [4], [0.08], [0.04],
    table.hline(),
    [Total], [], [50], [1], [],
  ))

  #figure(
    image(
      "../figures/chapitre-06/phosphates-classes-inegales.svg",
      width: 360pt,
      alt: "Histogramme de densité des phosphates à huit classes de largeurs inégales. Les rectangles de 6 à 7 et de 8 à 8,5 ont la même hauteur, mais des aires de 0,16 et 0,08.",
    ),
    caption: [Les classes $\]6,7\]$ et $\]8,8.5\]$ ont toutes
      deux une hauteur de $0.16$. Leurs largeurs donnent
      des aires de $0.16$ et de $0.08$, respectivement.],
  )
]

// slides/Module_06/04_graphiques.typ · pages 40–45
=== Diagrammes en boîte

Le *diagramme en boîte*, ou _boxplot_, situe la médiane, montre
la largeur de la partie centrale des données et repère les
observations éloignées. Des diagrammes sur une échelle commune
facilitent la comparaison de plusieurs groupes.

#definition(title: [Boîte, moustaches et valeurs extrêmes])[
  La boîte s'étend de $Q_1$ à $Q_3$. Un trait à l'intérieur marque
  la médiane $Q_2$. À partir de l'écart interquartile, on calcule
  deux bornes.
  $
    b_"inf" = Q_1-1.5 upright("EIQ"),
    quad
    b_"sup" = Q_3+1.5 upright("EIQ").
  $
  Les moustaches atteignent la plus petite et la plus grande
  observation comprises entre ces bornes, bornes incluses.
  Chaque observation située au-delà des bornes est représentée
  par un point. Le diagramme peut être horizontal ou vertical.
]

#figure(
  image(
    "../figures/chapitre-06/lecture-diagramme-en-boite.svg",
    width: 400pt,
    alt: "Diagramme en boîte horizontal avec deux moustaches, les repères Q1, Q2 et Q3 et une observation extrême à droite.",
  ),
  caption: [La longueur de la boîte donne l'écart interquartile.
    Les extrémités des moustaches correspondent à des observations.],
)

Sur des boîtes juxtaposées, on compare les positions des
médianes et les longueurs des boîtes. Une médiane d'un côté de
sa boîte ou des moustaches de longueurs différentes peuvent
signaler une asymétrie. Les points isolés repèrent les
observations signalées par la règle des $1.5 upright("EIQ")$.

#example(title: [Fréquence théorique des valeurs extrêmes])[
  Si on utilise les quartiles théoriques d'une loi normale,
  l'écart interquartile vaut environ $1.349 sigma$. Les bornes
  sont donc proches de $mu-2.70 sigma$ et $mu+2.70 sigma$.
  Après standardisation, avec $Z tilde.op cal(N)\(0,1\)$, la
  proportion de la population au-delà de ces bornes est
  $
    prob(abs(Z)>2.70)=2 Phi\(-2.70\) approx 0.007.
  $
  Cela représente environ $0.35$ % dans chaque queue.
]

// slides/Module_06/04_graphiques.typ · page 46
#example(title: [Comparer des groupes par leurs diagrammes en boîte])[
  Quels groupes ont les médianes les plus élevées? Quel groupe
  a le plus grand écart interquartile?

  #align(center, image(
    "../slides/Module_06/figures/boites-juxtaposees.svg",
    width: 260pt,
    alt: "Diagrammes en boîte des groupes A à E sur un axe vertical commun. B et E ont les médianes les plus hautes, D a la boîte la plus longue et A a un point isolé.",
  ))

  *Réponse.* Les médianes de B et E sont les plus élevées. La
  boîte de D est la plus longue, donc son écart interquartile
  est le plus grand. E a une boîte courte et A présente un
  point signalé comme extrême.
]

// slides/Module_06/04_graphiques.typ · pages 47–48
#example(title: [Diagramme en boîte des concentrations de phosphates])[
  Les $50$ mesures du @tab-phosphates[tableau] sont déjà
  ordonnées. Les rangs des quartiles sont $13$, $25.5$ et $38$.
  $
    Q_1 &= x_(\(13\))=6.8, \
    Q_2 &= frac(x_(\(25\))+x_(\(26\)),2)=frac(7.8+7.8,2)=7.8, \
    Q_3 &= x_(\(38\))=9.4.
  $
  L'écart interquartile vaut $9.4-6.8=2.6$. Les bornes sont
  $6.8-1.5 times 2.6=2.9$ et $9.4+1.5 times 2.6=13.3$.
  Toutes les mesures sont dans cet intervalle. Les moustaches
  atteignent donc $4.0$ et $12.3$.

  #figure(
    image(
      "../figures/chapitre-06/phosphates-diagramme-en-boite.svg",
      width: 360pt,
      alt: "Diagramme en boîte des phosphates. Les moustaches sont à 4,0 et 12,3, les bords à 6,8 et 9,4, et la médiane à 7,8.",
    ),
    caption: [La boîte contient les valeurs centrales, entre
      $6.8$ % et $9.4$ %. Les moustaches couvrent le reste des mesures.],
  )
]

=== Diagramme quantile-quantile normal

#block(breakable: false)[
  Le diagramme quantile-quantile normal compare les observations
  ordonnées aux quantiles d'une loi normale. Pour l'observation
  de rang $i$, on pose $a_i=(i-0.5)/n$ et on place le point
  $(Phi^(-1)\(a_i\),x_(\(i\)))$. Le choix de $a_i$ donne bien
  le rang $i$ avec la convention $n a_i+0.5$. L'axe horizontal
  donne le quantile de la normale centrée réduite et l'axe
  vertical donne la valeur observée.

  Si la loi des observations est proche d'une normale, les points
  suivent approximativement une droite. Une courbure systématique
  signale que les espacements entre les quantiles observés
  diffèrent de ceux d'une normale. Les extrémités du graphique
  permettent d'examiner ces écarts dans les queues.

  #figure(
    image(
      "../figures/chapitre-06/phosphates-quantile-quantile.svg",
      width: 350pt,
      alt: "Diagramme quantile-quantile normal des phosphates. Les points suivent une tendance croissante et sont comparés à une droite de référence passant par les quartiles.",
    ),
    caption: [Pour les phosphates, la droite de référence aligne
      les quartiles de la normale centrée réduite sur $Q_1$ et
      $Q_3$ de l'échantillon.],
  )
]

// slides/Module_06/05_reponses.typ · page 54
#text(size: 10pt)[
  Le support d'origine a été rédigé avec Beamer et une classe
  fournie par Jérôme Soucy. Les diapositives sont adaptées de
  celles de Thierry Duchesne et Emmanuelle Reny-Nolin pour le
  cours STT-1900.
]
