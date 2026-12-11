#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": fit-table, fit-equation

// Contenu adapté des diapositives de slides/Module_05/cours.typ.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Distributions conjointes <chap-lois-conjointes>

== Vecteurs aléatoires

Une même expérience aléatoire peut fournir plusieurs mesures. Lors
d'une observation du réseau électrique, par exemple, on relève le nombre
$X$ de maisons sans courant dans un premier secteur et le nombre $Y$
dans un second. En gardant ces deux nombres dans le couple $(X,Y)$,
on peut étudier ce qui se produit simultanément dans les deux secteurs.

// slides/Module_05/01_conjointes_marginales.typ · page 3
#definition(title: [Vecteur aléatoire discret])[
  Un *vecteur aléatoire* $(X_1,dots.h,X_n)$ est une liste ordonnée
  de variables aléatoires définies sur le même espace échantillonnal $cal(U)$.
  À chaque résultat $e in cal(U)$, il associe une réalisation
  $(X_1\(e\), dots.h, X_n\(e\))$. Chaque $X_i$ est une *composante*
  du vecteur.

  Le vecteur est *discret* si l'ensemble de ses réalisations
  possibles est fini ou dénombrable. C'est, notamment, le cas lorsque les
  composantes sont toutes discrètes, car un produit fini
  d'ensembles au plus dénombrables est au plus dénombrable.
]

Dans l'exemple électrique, le couple $(0,2)$ signifie que le premier
secteur est entièrement alimenté et que deux maisons sont touchées
dans le second. Le couple $(2,0)$ décrit la situation inverse. Ces deux
couples donnent le même total $X+Y=2$. L'ordre des composantes permet
de savoir à quel secteur appartient chaque compte.

Si les secteurs comptent respectivement deux et trois maisons,
les couples de comptes appartiennent à
$ \{0,1,2\} times \{0,1,2,3\}. $
Pour déterminer les valeurs possibles d'un vecteur, on vérifie
quelles valeurs des composantes peuvent se produire lors d'une même
observation. Par exemple, si l'on relève le compte $X$ du premier
secteur et le total $T=X+Y$, alors $T gt.eq X$. Les valeurs $X=2$
et $T=1$ sont possibles séparément. Lorsque $X=2$, le total $T$
vaut au moins $2$.

Le même principe s'applique à plus de deux composantes. Les débits
de quatre rivières relevés au même instant forment un vecteur de
quatre mesures. Un système en parallèle à trois composants peut être
décrit par le vecteur $(I_1,I_2,I_3)$, où $I_i$ vaut $1$ si le
composant $i$ fonctionne et $0$ sinon. Par exemple, $(1,0,1)$ décrit
un système dont seuls le premier et le troisième composants
fonctionnent. Le système est en panne exactement lorsque le vecteur
vaut $(0,0,0)$.

La section suivante attribue une probabilité à chaque couple de
valeurs de $(X,Y)$. L'étude des lois conjointes se limite ici aux
variables discrètes. Les formules de covariance, de corrélation et
de combinaison linéaire s'appliquent aussi aux variables continues
qui possèdent les moments nécessaires.

== Loi conjointe de deux variables discrètes

// slides/Module_05/01_conjointes_marginales.typ · page 5
#definition(title: [Fonction de masse conjointe])[
  La *loi conjointe* de deux variables discrètes $X$ et $Y$ est la
  loi du couple $(X,Y)$. Sa *fonction de masse conjointe* $p$
  donne la probabilité d'observer une réalisation $(x,y)$.
  $
    p(x,y) = prob((X,Y)=(x,y)) = prob(X=x, Y=y).
  $
  La virgule dans $prob(X=x, Y=y)$ signifie que les deux conditions
  sont satisfaites lors de la même observation. Les masses sont
  positives ou nulles, et leur somme vaut $1$ puisque chaque
  observation donne exactement un couple :
  $
    p(x,y) gt.eq 0, quad sum_x sum_y p(x,y) = 1.
  $
] <definition-module-05-2>

Un événement peut regrouper plusieurs couples. On détermine
l'ensemble $A$ des couples qui satisfont les conditions de
l'événement, puis on additionne leurs masses. Cette addition est
possible parce que deux couples distincts correspondent à des
événements disjoints.
$
  prob((X,Y) in A) = sum_((x,y) in A) p(x,y).
$

// slides/Module_05/01_conjointes_marginales.typ · page 6
#example(title: [Pannes dans deux réseaux], breakable: true)[
  Le réseau $cal(X)$ alimente deux maisons et le réseau $cal(Y)$ en
  alimente trois. On note $X$ et $Y$ les nombres de maisons sans
  électricité dans les deux réseaux. Le tableau donne une loi
  conjointe possible pour $(X,Y)$.

  #figure(
    table(
      columns: 6,
      align: center,
      table.header([$x$ / $y$], [$0$], [$1$], [$2$], [$3$], [Total]),
      [$0$], [$0.20$], [$0.15$], [$0.05$], [$0$], [$0.40$],
      [$1$], [$0.10$], [$0.10$], [$0.05$], [$0.10$], [$0.35$],
      [$2$], [$0.10$], [$0.05$], [$0.05$], [$0.05$], [$0.25$],
      table.hline(),
      [Total], [$0.40$], [$0.30$], [$0.15$], [$0.15$], [$1$],
    ),
    kind: table,
    caption: [La case à la ligne $x$ et à la colonne $y$ contient
      $p(x,y)$. Les totaux donnent les probabilités marginales.],
  ) <tab-pannes-reseaux>

  Les totaux des trois lignes s'additionnent à $0.40+0.35+0.25=1$.

  + *Lire la masse d'un couple.* La case $(0,2)$ donne
    $p(0,2)=0.05$. Cette masse correspond à zéro maison touchée
    dans le premier réseau et deux dans le second. Dans ce modèle,
    $p(0,3)=0$.

  + *Fixer un total.* Pour qu'une seule maison soit touchée au
    total, les comptes doivent valoir $(0,1)$ ou $(1,0)$. On
    additionne les masses de ces deux cases.
    $
      prob(X+Y=1) = p(0,1)+p(1,0) = 0.15+0.10 = 0.25.
    $

  + *Combiner deux conditions.* Pour qu'au plus une maison soit
    touchée dans le premier réseau et qu'au moins deux le soient
    dans le second, on retient les lignes $0$ et $1$ ainsi que les
    colonnes $2$ et $3$. L'événement correspond aux quatre cases
    situées à leur intersection.
    $
      prob(X lt.eq 1, Y gt.eq 2)
        &= p(0,2)+p(0,3)+p(1,2)+p(1,3) \
        &= 0.05+0+0.05+0.10 = 0.20.
    $
]

== Lois marginales

La loi conjointe décrit les pannes dans les deux réseaux à la fois.
Pour connaître la probabilité d'observer $x$ maisons touchées dans
$cal(X)$, on regroupe tous les couples dont la première composante
vaut $x$. Ce regroupement donne la loi *marginale* de $X$, c'est-à-dire
la loi de $X$ prise seule.

// slides/Module_05/01_conjointes_marginales.typ · page 8
#definition(title: [Lois marginales])[
  Les *fonctions de masse marginales* donnent les probabilités
  des valeurs de $X$ et de $Y$ prises séparément. À partir de la
  fonction de masse conjointe $p(x,y)$, on obtient
  $
    p_X\(x\) &= prob(X=x) = sum_y p(x,y), \
    p_Y\(y\) &= prob(Y=y) = sum_x p(x,y).
  $
] <definition-module-05-4>

Une fois $x$ fixé, l'événement $X=x$ se décompose selon les valeurs
possibles de $Y$. Chaque observation où $X=x$ appartient à un seul
des événements $\{X=x, Y=y\}$. On additionne donc leurs probabilités.
Pour $p_Y\(y\)$, on fixe $y$ et on fait varier $x$.

Dans le @tab-pannes-reseaux[tableau], on additionne les cases de
la *ligne* $x$ pour obtenir $p_X\(x\)$ et celles de la *colonne* $y$
pour obtenir $p_Y\(y\)$. Les résultats apparaissent aux marges du
tableau, dans la dernière colonne pour $X$ et dans la dernière
ligne pour $Y$. La somme des masses de chaque loi marginale vaut
$1$, car chaque case de la loi conjointe est comptée une fois.

// slides/Module_05/01_conjointes_marginales.typ · pages 9–10
#example(title: [Probabilités marginales des pannes])[
  Pour calculer la probabilité que toutes les maisons de $cal(X)$
  aient du courant, on additionne les masses de la ligne $x=0$.
  Pour le réseau $cal(Y)$, on additionne celles de la colonne $y=0$.
  $
    p_X\(0\) &= 0.20+0.15+0.05+0 = 0.40, \
    p_Y\(0\) &= 0.20+0.10+0.10 = 0.40.
  $
  En faisant de même pour les autres lignes et colonnes, on obtient
  les deux lois marginales.

  #align(center, grid(
    columns: (auto, auto),
    gutter: 1.2em,
    table(
      columns: 4,
      align: center,
      table.header([$x$], [$0$], [$1$], [$2$]),
      [$p_X\(x\)$], [$0.40$], [$0.35$], [$0.25$],
    ),
    table(
      columns: 5,
      align: center,
      table.header([$y$], [$0$], [$1$], [$2$], [$3$]),
      [$p_Y\(y\)$], [$0.40$], [$0.30$], [$0.15$], [$0.15$],
    ),
  ))

  La probabilité qu'au moins deux maisons soient touchées dans
  $cal(Y)$ se calcule à partir des masses de $2$ et de $3$.
  $
    prob(Y gt.eq 2) = p_Y\(2\)+p_Y\(3\) = 0.15+0.15 = 0.30.
  $
  Pour calculer le nombre moyen de maisons touchées dans $cal(X)$,
  on pondère chaque valeur de $X$ par sa probabilité marginale.
  $
    expect(X) = sum_x x p_X\(x\) = 0 times 0.40 + 1 times 0.35
      + 2 times 0.25 = 0.85.
  $
]

== Lois conditionnelles

Si l'on sait que les deux maisons du réseau $cal(X)$ sont sans
courant, on s'intéresse aux valeurs que peut prendre $Y$ parmi les
observations où $X=2$. La distribution de $Y$ dans ces observations
est sa *loi conditionnelle sachant que $X=2$*.

// slides/Module_05/02_conditionnelles_independance.typ · page 12
#definition(title: [Lois conditionnelles])[
  La *fonction de masse conditionnelle* de $Y$ sachant $X=x$ donne
  la probabilité de chaque valeur de $Y$ dans les observations où
  $X=x$. Lorsque $p_X\(x\)>0$, on a
  $
    p_(Y divides x)(y) = prob(Y=y divides X=x)
      = frac(p(x,y),p_X\(x\)).
  $
  Pour $p_Y\(y\)>0$, la fonction de masse de $X$ sachant $Y=y$ est
  $
    p_(X divides y)(x) = prob(X=x divides Y=y)
      = frac(p(x,y),p_Y\(y\)).
  $
] <definition-module-05-7>

Ces formules appliquent la règle de probabilité conditionnelle. Le
numérateur est la masse de la case $(x,y)$, où les deux conditions
sont réunies. Le dénominateur est la probabilité de l'événement
connu, indiqué après la barre verticale. Dans le @tab-pannes-reseaux[tableau],
on divise donc par le total de la *ligne* $x$ quand on connaît $X=x$,
et par le total de la *colonne* $y$ quand on connaît $Y=y$.

Lorsque $X=x$ est connu, la somme des masses de la ligne est
$p_X\(x\)$. La division par ce total ramène la somme des masses à $1$.
$
  sum_y p_(Y divides x)(y) = frac(sum_y p(x,y),p_X\(x\)) = 1.
$

// slides/Module_05/02_conditionnelles_independance.typ · pages 13–14
#example(title: [Probabilités conditionnelles des pannes])[
  Sachant que les deux maisons de $cal(X)$ sont sans courant,
  quelle est la probabilité qu'une seule maison de $cal(Y)$ soit
  touchée?

  *Réponse.* On divise la case $(2,1)$ par le total de la ligne $x=2$.
  $
    prob(Y=1 divides X=2) = frac(p(2,1),p_X\(2\))
      = frac(0.05,0.25) = 0.20.
  $
  En divisant toutes les cases de cette ligne par $0.25$, on obtient
  la loi conditionnelle complète.
  #align(center, table(
    columns: 6,
    align: center,
    table.header([$y$], [$0$], [$1$], [$2$], [$3$], [Total]),
    [$p(2,y)$], [$0.10$], [$0.05$], [$0.05$], [$0.05$], [$0.25$],
    [$p_(Y divides 2)(y)$], [$0.40$], [$0.20$], [$0.20$], [$0.20$], [$1$],
  ))

  Pour qu'au moins deux maisons de $cal(Y)$ soient touchées sachant
  $X=2$, on additionne les masses conditionnelles de $2$ et de $3$.
  $
    prob(Y gt.eq 2 divides X=2) = 0.20+0.20 = 0.40.
  $

  Si l'on sait qu'une seule maison de $cal(Y)$ est touchée, on utilise
  la colonne $y=1$. La même case $(2,1)$ intervient, avec le total
  de cette colonne au dénominateur.
  $
    prob(X=2 divides Y=1) = frac(p(2,1),p_Y\(1\))
      = frac(0.05,0.30) = 1/6.
  $
]

// slides/Module_05/02_conditionnelles_independance.typ · page 15
#definition(title: [Espérance conditionnelle], breakable: true)[
  L'*espérance conditionnelle* de $Y$ sachant $X=x$ est la moyenne
  calculée à partir de la loi conditionnelle de $Y$. Si $p_X\(x\)>0$
  et que cette espérance existe, on a
  $
    expect(Y divides X=x) = sum_y y p_(Y divides x)(y).
  $
  Plus généralement, pour une fonction $g$ dont l'espérance
  conditionnelle existe,
  $
    expect(g(Y) divides X=x) = sum_y g(y) p_(Y divides x)(y).
  $
]

#definition(title: [Variance conditionnelle])[
  La *variance conditionnelle* de $Y$ sachant $X=x$ mesure la
  dispersion de $Y$ autour de son espérance conditionnelle.
  Si $p_X\(x\)>0$ et que le moment conditionnel d'ordre deux
  est fini, on calcule
  $
    Var(Y divides X=x) = expect(Y^2 divides X=x)
      - (expect(Y divides X=x))^2.
  $
  On obtient le moment d'ordre deux en prenant $g(y)=y^2$.
]

Pour les moments de $X$ sachant $Y=y$, on utilise les masses
$p_(X divides y)(x)$.

// slides/Module_05/02_conditionnelles_independance.typ · pages 16–17
#example(title: [Moments conditionnels du nombre de pannes])[
  Sachant que les deux maisons de $cal(X)$ sont sans courant, on
  utilise la loi de $Y$ conditionnelle à $X=2$.

  + Combien de maisons sont touchées en moyenne dans $cal(Y)$?

    *Réponse.* On multiplie chaque compte par sa masse conditionnelle,
    puis on additionne.
    $
      expect(Y divides X=2) = 0 times 0.40+1 times 0.20
        +2 times 0.20+3 times 0.20 = 1.20.
    $

  + Quelle est la variance de ce nombre?

    *Réponse.* On pondère les carrés des comptes par les mêmes
    masses. On soustrait ensuite le carré de la moyenne conditionnelle.
    $
      expect(Y^2 divides X=2) &= 0^2 times 0.40+(1^2+2^2+3^2)
        times 0.20 = 2.80, \
      Var(Y divides X=2) &= 2.80-1.20^2 = 1.36.
    $
]

== Indépendance de variables aléatoires

// slides/Module_05/02_conditionnelles_independance.typ · page 19
#property(title: [Indépendance de deux événements])[
  Deux événements $A$ et $B$ sont indépendants si et seulement si
  $
    prob(A inter B)=prob(A)prob(B).
  $
  Lorsque $prob(B)>0$, on peut diviser cette égalité par $prob(B)$.
  Elle équivaut alors à $prob(A divides B)=prob(A)$. Autrement dit,
  apprendre que $B$ s'est produit laisse la probabilité de $A$
  à la même valeur.
]

// slides/Module_05/02_conditionnelles_independance.typ · page 20
#example(title: [Indépendance de deux événements liés aux pannes])[
  On note $E_1=\{X=2\}$ l'événement où les deux maisons du réseau
  $cal(X)$ sont sans électricité, et $E_2=\{Y gt.eq 1\}$ l'événement
  où au moins une maison du réseau $cal(Y)$ est sans électricité.
  Ces événements sont-ils indépendants?

  *Réponse.* À partir du @tab-pannes-reseaux[tableau], on obtient
  $
    prob(E_1) &= prob(X=2) = sum_y p(2,y)
      = 0.10+0.05+0.05+0.05 = 0.25, \
    prob(E_2) &= prob(Y gt.eq 1) = 1-prob(Y=0) = 1-0.40 = 0.60.
  $
  L'intersection correspond aux colonnes $y=1,2,3$ de la ligne $x=2$.
  $
    prob(E_1 inter E_2) = 0.05+0.05+0.05 = 0.15.
  $
  Le produit $0.25 times 0.60$ coïncide avec la probabilité de
  l'intersection, donc $E_1$ et $E_2$ sont indépendants. On peut
  aussi faire le calcul sur la ligne $x=2$ et retrouver
  $prob(E_2 divides E_1)=0.15/0.25=0.60$, la probabilité de $E_2$.
]

Chaque case du tableau correspond à une paire d'événements de la
forme $\{X=x\}$ et $\{Y=y\}$. L'indépendance des variables exige
que la règle du produit s'applique à chacune de ces paires.

// slides/Module_05/02_conditionnelles_independance.typ · page 21
#definition(title: [Indépendance de deux variables discrètes])[
  Les variables $X$ et $Y$ sont *indépendantes*, ce qu'on note
  $X perp Y$, si et seulement si, pour tout couple $(x,y)$,
  $ p(x,y)=p_X\(x\)p_Y\(y\). $
] <definition-module-05-15>

Pour vérifier l'indépendance à partir du tableau, on compare donc
chaque masse au produit du total de sa ligne par le total de sa
colonne. Une seule case où l'égalité échoue établit la dépendance.

#block(breakable: false)[
  Si $X$ et $Y$ sont indépendantes, la règle du produit vaut aussi
  pour des événements qui regroupent plusieurs valeurs de chaque
  variable. Pour des ensembles de valeurs $C$ et $D$, on a
  $
    prob(X in C, Y in D)
      &= sum_(x in C) sum_(y in D) p_X\(x\)p_Y\(y\) \
      &= (sum_(x in C) p_X\(x\)) (sum_(y in D) p_Y\(y\)) \
      &= prob(X in C)prob(Y in D).
  $
]

// slides/Module_05/02_conditionnelles_independance.typ · page 22
#block(breakable: true)[
  #theorem(title: [Indépendance et lois conditionnelles])[
    Les variables $X$ et $Y$ sont indépendantes exactement lorsque
    $p_(Y divides x)(y)=p_Y\(y\)$ pour tout $y$ et tout $x$ tel que
    $p_X\(x\)>0$. On peut aussi vérifier la condition symétrique
    $p_(X divides y)(x)=p_X\(x\)$ pour tout $x$ et tout $y$ tel que
    $p_Y\(y\)>0$.
  ] <theorem-module-05-16>

  #proof[
    Lorsque $p_X\(x\)>0$, la masse conditionnelle s'obtient en
    divisant $p(x,y)$ par $p_X\(x\)$. Elle vaut $p_Y\(y\)$
    exactement lorsque $p(x,y)=p_X\(x\)p_Y\(y\)$. Si $p_X\(x\)=0$,
    toutes les masses de la ligne valent $0$, donc cette dernière
    égalité est satisfaite pour tout $y$. Le même raisonnement
    s'applique aux colonnes.
  ]
]

// slides/Module_05/02_conditionnelles_independance.typ · page 23
#example(title: [Dépendance des nombres de pannes])[
  Les événements $E_1$ et $E_2$ du premier exemple sont indépendants.
  Les nombres de maisons touchées $X$ et $Y$ le sont-ils aussi?

  *Réponse.* La case $(0,3)$ donne $p(0,3)=0$. Le produit du total
  de sa ligne par celui de sa colonne vaut
  $p_X\(0\)p_Y\(3\)=0.40 times 0.15=0.06$. Cette seule case suffit
  à établir que $X$ et $Y$ sont dépendantes.

  On peut aussi voir l'effet de l'information $X=0$ sur la
  probabilité que les trois maisons de $cal(Y)$ soient touchées.
  $
    prob(Y=3 divides X=0)=frac(0,0.40)=0,
    quad prob(Y=3)=0.15.
  $
  Ces valeurs diffèrent, donc la loi conditionnelle de $Y$ sachant
  $X=0$ diffère de sa loi marginale.
]

// slides/Module_05/02_conditionnelles_independance.typ · page 24
#example(title: [Deux lois conjointes pour les mêmes marges])[
  Supposons que $X$ prenne les valeurs $1,2,3,4$ avec probabilités
  $1/3,1/3,1/6,1/6$ et que $Y$ prenne les valeurs $4$ et $5$ avec
  probabilité $1/2$ chacune. Ces marges déterminent-elles la loi
  conjointe?

  *Réponse.* Ces marges permettent plusieurs répartitions.
  Sous l'hypothèse d'indépendance, le produit $p_X\(x\)p_Y\(y\)$
  répartit la masse de chaque ligne en deux parts égales.
  Dans un modèle dépendant, on peut poser $Y=4$ quand $X$ vaut $1$
  ou $3$, et $Y=5$ quand $X$ vaut $2$ ou $4$. Chaque ligne place
  alors toute sa masse dans une seule colonne.

  #align(center, table(
    columns: 6,
    align: center,
    table.header(
      table.cell(rowspan: 2)[$x$],
      table.cell(colspan: 2)[Modèle indépendant],
      table.cell(colspan: 2)[Modèle dépendant],
      table.cell(rowspan: 2)[$p_X\(x\)$],
      [$y=4$], [$y=5$], [$y=4$], [$y=5$],
    ),
    [$1$], [$1/6$], [$1/6$], [$1/3$], [$0$], [$1/3$],
    [$2$], [$1/6$], [$1/6$], [$0$], [$1/3$], [$1/3$],
    [$3$], [$1/12$], [$1/12$], [$1/6$], [$0$], [$1/6$],
    [$4$], [$1/12$], [$1/12$], [$0$], [$1/6$], [$1/6$],
    table.hline(),
    [$p_Y\(y\)$], [$1/2$], [$1/2$], [$1/2$], [$1/2$], [$1$],
  ))

  Les deux modèles redonnent les marges indiquées dans la dernière
  colonne et la dernière ligne. La masse du couple $(1,4)$ vaut
  $1/6$ dans le premier modèle et $1/3$ dans le second.
]

== Covariance et corrélation

=== Covariance

Pour étudier comment $X$ et $Y$ varient ensemble, on compare chaque
valeur à la moyenne de sa variable. Dans une même observation, les
écarts $X-mu_X$ et $Y-mu_Y$ indiquent de quel côté de sa moyenne
se trouve chaque variable et à quelle distance.

// slides/Module_05/03_covariance_correlation.typ · pages 26–27
#definition(title: [Covariance])[
  Soient $X$ et $Y$ de variances finies, et de moyennes $mu_X$ et
  $mu_Y$. La *covariance* de $X$ et de $Y$ est l'espérance du
  produit de leurs écarts à la moyenne.
  $ Cov(X,Y) = expect((X-mu_X)(Y-mu_Y)). $
]

#block(breakable: false)[
  #property(title: [Formule de calcul de la covariance])[
    Si $X$ et $Y$ ont des variances finies, alors
    $ Cov(X,Y) = expect(X Y)-expect(X)expect(Y). $
  ]

  #proof[
    Posons $mu_X=expect(X)$ et $mu_Y=expect(Y)$. Comme
    $2 abs(X Y) lt.eq X^2+Y^2$, le produit $X Y$ est intégrable.
    On développe le produit des écarts et on applique la linéarité
    de l'espérance.
    $
      Cov(X,Y) &= expect((X-mu_X)(Y-mu_Y)) \
        &= expect(X Y)-mu_Y expect(X)-mu_X expect(Y)+mu_X mu_Y \
        &= expect(X Y)-mu_X mu_Y \
        &= expect(X Y)-expect(X)expect(Y).
    $
  ]
]

Le produit des écarts est positif si les deux valeurs sont du
même côté de leur moyenne et négatif si elles sont de côtés
opposés. Il vaut zéro si l'une des valeurs est égale à sa moyenne.

#figure(
  image(
    "../figures/chapitre-05/signe-produit-ecarts.svg",
    width: 320pt,
    alt: "Le produit des écarts est positif en haut à droite et en bas à gauche des axes centrés. Il est négatif en haut à gauche et en bas à droite.",
  ),
  caption: [Signe du produit $(x-mu_X)(y-mu_Y)$ selon la position du
    couple $(x,y)$ par rapport aux moyennes.],
)

Dans le cas discret, chaque couple $(x,y)$ contribue à la covariance
par le produit $(x-mu_X)(y-mu_Y)$ pondéré par sa probabilité $p(x,y)$.
Une covariance positive indique que les contributions positives
dominent. Les deux variables tendent alors à s'écarter de leur
moyenne dans le même sens. Une covariance négative indique que
les écarts en sens opposés dominent. L'ampleur des écarts et la
probabilité des couples déterminent le poids de chaque contribution.

Les deux moyennes proviennent des lois marginales. Dans le cas
discret, on utilise la loi conjointe pour $expect(X Y)$. On multiplie
les coordonnées de chaque couple et on pondère le produit par la
masse de sa case.
$
  expect(X Y) = sum_x sum_y x y p(x,y).
$

// slides/Module_05/03_covariance_correlation.typ · pages 28–29
#block(breakable: false)[
  #property(title: [Changement d'origine et d'échelle])[
    Soient $X$ et $Y$ de variances finies, et de moyennes $mu_X$ et
  $mu_Y$. Pour des constantes $a,b,c,d$, on a
    $ Cov(a X+c,b Y+d)=a b Cov(X,Y). $
  ]

  #proof[
    Par linéarité, les moyennes de $a X+c$ et de $b Y+d$ valent
    $a mu_X+c$ et $b mu_Y+d$. Les écarts à ces moyennes sont
    donc $a(X-mu_X)$ et $b(Y-mu_Y)$. En prenant l'espérance de
    leur produit, on obtient
    $
      Cov(a X+c,b Y+d) = a b expect((X-mu_X)(Y-mu_Y))
        = a b Cov(X,Y).
    $
  ]
]

#block(breakable: false)[
  #property(title: [Symétrie de la covariance])[
    Soient $X$ et $Y$ de variances finies, et de moyennes $mu_X$ et
  $mu_Y$.
    $ Cov(X,Y)=Cov(Y,X). $
  ]

  #proof[
    Le produit $(X-mu_X)(Y-mu_Y)$ est égal à
    $(Y-mu_Y)(X-mu_X)$. Les espérances de ces produits sont les
    deux covariances.
  ]
]

#block(breakable: false)[
  #property(title: [Covariance d'une variable avec elle-même])[
    Soit $X$ de variance finie et de moyenne $mu_X$.
    $ Cov(X,X)=Var(X). $
  ]

  #proof[
    Les deux écarts à la moyenne sont égaux, donc leur produit
    est le carré de cet écart.
    $ Cov(X,X)=expect((X-mu_X)^2)=Var(X). $
  ]
]

#block(breakable: true)[
  #property(title: [Covariance de variables indépendantes])[
    Soient $X$ et $Y$ de variances finies, et de moyennes $mu_X$ et
  $mu_Y$. Si $X$ et $Y$ sont indépendantes, alors $Cov(X,Y)=0$.
  ]

  #proof[
    Par indépendance, la loi conjointe est le produit des lois
    marginales. L'espérance de $X Y$ se factorise en intégrant
    séparément les deux coordonnées. Dans le cas discret, cela
    revient à séparer les sommes.
    $
      expect(X Y) &= sum_x sum_y x y p_X\(x\)p_Y\(y\) \
        &= (sum_x x p_X\(x\)) (sum_y y p_Y\(y\)) \
        &= expect(X)expect(Y).
    $
    La formule de calcul de la covariance donne alors $Cov(X,Y)=0$.
  ]
]

L'unité de la covariance est le produit des unités de $X$ et $Y$.
Par exemple, pour une température en degrés Celsius et un temps en
secondes, elle s'exprime en degrés Celsius multipliés par des secondes.
Exprimer ce même temps en minutes divise sa covariance avec la
température par $60$.

=== Corrélation

On peut exprimer chaque écart à la moyenne en nombre d'écarts-types.
La covariance calculée avec ces écarts standardisés donne le
coefficient de corrélation.

// slides/Module_05/03_covariance_correlation.typ · pages 30–31
#definition(title: [Coefficient de corrélation])[
  Si $X$ et $Y$ ont des variances finies et strictement positives,
  et des écarts-types $sigma_X$ et $sigma_Y$, leur *coefficient de
  corrélation* vaut
  $
    rho = Corr(X,Y) = frac(Cov(X,Y), sigma_X sigma_Y),
    quad -1 lt.eq rho lt.eq 1.
  $
  Les unités de $sigma_X sigma_Y$ se simplifient avec celles de
  la covariance. Le coefficient est donc sans unité et a le même
  signe que la covariance.
]

On ramène les deux variables à la même échelle en soustrayant leur
moyenne et en divisant par leur écart-type.
$
  U=frac(X-mu_X,sigma_X), quad V=frac(Y-mu_Y,sigma_Y).
$
Le centrage donne des moyennes nulles. Les variances sont
$Var(U)=Var(X)/sigma_X^2=1$ et $Var(V)=Var(Y)/sigma_Y^2=1$.
Comme $U$ et $V$ sont centrées, on a donc
$expect(U^2)=expect(V^2)=1$. L'espérance de leur produit est
précisément la covariance divisée par les deux écarts-types.
$
  expect(U V) = frac(expect((X-mu_X)(Y-mu_Y)),sigma_X sigma_Y)
    = rho.
$

#block(breakable: false)[
  Les carrés de $U+V$ et de $U-V$ sont positifs ou nuls. En les
  développant, on fait apparaître le terme $2 expect(U V)$ avec
  un signe différent dans chaque calcul.
  $
    0 lt.eq expect((U+V)^2) &= expect(U^2)+2 expect(U V)+expect(V^2)
      = 2+2 rho, \
    0 lt.eq expect((U-V)^2) &= expect(U^2)-2 expect(U V)+expect(V^2)
      = 2-2 rho.
  $
  La première inégalité donne $rho gt.eq -1$. La seconde donne
  $rho lt.eq 1$.
]

Une variable positive ou nulle dont l'espérance vaut $0$ est
nulle avec probabilité $1$. Si $rho=1$, c'est le cas de $(U-V)^2$,
donc $V=U$. Si $rho=-1$, c'est le cas de $(U+V)^2$, donc $V=-U$.
En remplaçant $U$ et $V$ par leurs expressions, on obtient, dans
ces deux cas, la relation suivante avec probabilité $1$.
$
  Y=mu_Y+rho frac(sigma_Y,sigma_X)(X-mu_X).
$
Les couples $(X,Y)$ se trouvent alors sur une droite passant par
$(mu_X,mu_Y)$. Sa pente est positive pour $rho=1$ et négative
pour $rho=-1$.

#figure(
  image(
    "../figures/chapitre-05/nuages-correlation.svg",
    width: 405pt,
    alt: "Quatre nuages sur les mêmes axes. En haut, une tendance décroissante de corrélation moins 0,8 et une tendance croissante de corrélation 0,8. En bas, une grille et une courbe en U, toutes deux de corrélation nulle.",
  ),
  caption: [Les axes ont la même échelle dans les quatre panneaux.
    Les couples d'un même panneau sont équiprobables.],
) <fig-nuages-correlation>

Le coefficient mesure l'association *linéaire*. Une valeur absolue
proche de $1$ correspond à des points proches d'une droite, au sens
des écarts quadratiques sur les axes standardisés. Dans la
@fig-nuages-correlation[figure], les deux nuages du haut montrent
des tendances linéaires de sens opposés.

#block(breakable: false)[
  Dans la grille du bas, chaque valeur de $X$ est combinée à chaque
  valeur de $Y$ avec la même probabilité. Les deux variables sont
  indépendantes, donc leur corrélation est nulle. La courbe en U a
  aussi une corrélation nulle. Les valeurs opposées de $X$ ont la
  même probabilité et donnent la même valeur de $Y$, ce qui annule
  leurs contributions à la covariance. Sur cette courbe, $X$ détermine
  entièrement $Y$.
]

// slides/Module_05/03_covariance_correlation.typ · pages 32–33
#example(title: [Covariance et corrélation pour les deux réseaux])[
  Le @tab-pannes-reseaux[tableau] donne la loi conjointe de $X$ et
  $Y$, les nombres de maisons sans électricité dans les réseaux
  $cal(X)$ et $cal(Y)$.

  + Quelle est la covariance entre $X$ et $Y$?

    *Réponse.* Pour calculer
    $Cov(X,Y)=expect(X Y)-expect(X)expect(Y)$, on trouve d'abord
    les deux moyennes à partir des lois marginales.
    $
      expect(X) = 1 times 0.35+2 times 0.25 = 0.85,
      quad expect(Y) = 1 times 0.30+2 times 0.15+3 times 0.15 = 1.05.
    $
    Dans la loi de $W=X Y$, chaque masse est la somme de celles
    des cases qui donnent le même produit. On obtient par exemple
    $
      prob(W=0) &= prob(X=0)+p(1,0)+p(2,0)
        = 0.40+0.10+0.10 = 0.60, \
      prob(W=2) &= p(1,2)+p(2,1) = 0.05+0.05 = 0.10.
    $

    #align(center, table(
      columns: 7,
      align: center,
      table.header([$w$], [$0$], [$1$], [$2$], [$3$], [$4$], [$6$]),
      [$prob(W=w)$], [$0.60$], [$0.10$], [$0.10$], [$0.10$],
      [$0.05$], [$0.05$],
    ))

    On pondère chaque produit par sa masse pour calculer $expect(X Y)$.
    $
      expect(X Y) &= 1 times 0.10 + 2 times 0.10 + 3 times 0.10
        + 4 times 0.05 + 6 times 0.05 = 1.10, \
      Cov(X,Y) &= 1.10-0.85 times 1.05 = 0.2075.
    $

  + Quelle est la corrélation?

    *Réponse.* Pour obtenir la variance de chaque compte, on soustrait
    le carré de sa moyenne à son moment d'ordre deux.
    $
      Var(X) &= (1^2 times 0.35 + 2^2 times 0.25)-0.85^2 = 0.6275, \
      Var(Y) &= (1^2 times 0.30 + 2^2 times 0.15 + 3^2 times 0.15)
        -1.05^2 = 1.1475.
    $
    On divise ensuite la covariance par le produit des écarts-types.
    $
      Corr(X,Y) = frac(Cov(X,Y),sqrt(Var(X) Var(Y)))
        = frac(0.2075,sqrt(0.6275 times 1.1475))
        approx 0.2445.
    $
    Le signe positif indique que les nombres de maisons touchées
    tendent à s'écarter de leurs moyennes dans le même sens.
]

// slides/Module_05/03_covariance_correlation.typ · page 34
#example(title: [Corrélation nulle et dépendance])[
  Supposons que les quatre couples $(0,1)$, $(1,0)$, $(1,2)$ et $(2,1)$
  aient chacun une probabilité de $1/4$. Les deux lois marginales
  attribuent les masses $1/4$, $1/2$ et $1/4$ aux valeurs $0$, $1$
  et $2$. Ainsi, $expect(X)=expect(Y)=1$ et les deux variances
  valent $1/2$. La loi conjointe donne
  $
    expect(X Y)=frac(0+0+2+2,4)=1,
    quad Cov(X,Y)=1-1 times 1=0.
  $
  La corrélation vaut donc $0$. Pour vérifier l'indépendance,
  considérons la loi de $Y$ sachant $X=0$. Le seul couple possible
  dans ce cas est $(0,1)$, ce qui donne
  $
    prob(Y=1 divides X=0)=1,
    quad prob(Y=1)=1/2.
  $
  Ces probabilités diffèrent, donc les variables sont dépendantes.
]

== Combinaisons linéaires

Une *combinaison linéaire* consiste à multiplier chaque variable
par un coefficient fixé, puis à additionner les termes. On peut
aussi ajouter une constante $a_0$. Le résultat s'écrit
$
  W=a_0+a_1 X_1+dots.h+a_n X_n.
$
Dans un total, chaque coefficient vaut $1$. Dans la moyenne de
$n$ variables, chacun vaut $1/n$. Une différence $X-Y$ donne les
coefficients $1$ et $-1$.

=== Espérance

// slides/Module_05/04_combinaisons_reponses.typ · pages 36–37
#block(breakable: true)[
  #property(title: [Linéarité de l'espérance])[
    Si $X$ et $Y$ sont intégrables et $a_0,a,b$ sont des constantes,
    alors
    $
      expect(a_0+a X+b Y)=a_0+a expect(X)+b expect(Y).
    $
    Plus généralement, soient $X_1,dots.h,X_n$ des variables
    intégrables et $a_0,a_1,dots.h,a_n$ des constantes. Alors
    $
      expect(a_0+sum_(i=1)^n a_i X_i)
        = a_0+sum_(i=1)^n a_i expect(X_i).
    $
    Chaque coefficient multiplie l'espérance de la variable
    correspondante. La formule s'applique aussi lorsque les
    variables sont dépendantes.
  ]

  #proof[
    Dans le cas discret, on développe la somme sur les couples
    $(x,y)$. Pour les termes en $x$, on somme $p(x,y)$ sur $y$
    pour obtenir $p_X\(x\)$. Pour les termes en $y$, on somme
    sur $x$ pour obtenir $p_Y\(y\)$.
    $
      expect(a X+b Y) &= sum_x sum_y (a x+b y)p(x,y) \
        &= a sum_x x p_X\(x\) + b sum_y y p_Y\(y\) \
        &= a expect(X)+b expect(Y).
    $
    La constante $a_0$ ajoute $a_0$ à l'espérance. Pour une
    espérance définie par une intégrale, la formule découle de
    la linéarité de l'intégrale.

    Pour $n$ variables, on applique la formule à deux variables
    en ajoutant chaque terme $a_i X_i$ à la somme des termes
    précédents.
  ]
]

=== Variance

// slides/Module_05/04_combinaisons_reponses.typ · pages 38–39
#block(breakable: false)[
  #property(title: [Variance d'une combinaison linéaire])[
    Si $X$ et $Y$ ont des variances finies et si $a_0,a,b$ sont
    des constantes, alors
    $
      Var(a_0+a X+b Y)=a^2 Var(X)+b^2 Var(Y)+2 a b Cov(X,Y).
    $
    Plus généralement, soient $X_1,dots.h,X_n$ des variables de
    variances finies et $a_0,a_1,dots.h,a_n$ des constantes. Alors
    $
      Var(a_0+sum_(i=1)^n a_i X_i) = sum_(i=1)^n a_i^2 Var(X_i)
        + 2 sum_(1 lt.eq i<j lt.eq n) a_i a_j Cov(X_i,X_j).
    $
    Chaque variance est pondérée par le carré de son coefficient.
    Chaque covariance est pondérée par deux fois le produit des
    coefficients de la paire. Si les covariances entre variables
    distinctes sont nulles, notamment lorsque les variables sont
    indépendantes, la variance se réduit à $sum_(i=1)^n a_i^2 Var(X_i)$.
  ]

  #proof[
    Posons $W=a_0+sum_(i=1)^n a_i X_i$ et
    $D_i=X_i-expect(X_i)$. Par linéarité de l'espérance, la constante
    $a_0$ s'élimine dans la différence $W-expect(W)$, qui vaut
    $sum_(i=1)^n a_i D_i$. On développe le carré de cette somme.
    $
      (W-expect(W))^2 = sum_(i=1)^n a_i^2 D_i^2
        + 2 sum_(1 lt.eq i<j lt.eq n) a_i a_j D_i D_j.
    $
    Pour chaque paire, les produits $a_i D_i a_j D_j$ et
    $a_j D_j a_i D_i$ sont égaux, d'où le facteur $2$.
    On prend l'espérance en utilisant $expect(D_i^2)=Var(X_i)$
    et $expect(D_i D_j)=Cov(X_i,X_j)$. Avec deux variables, la
    paire $(X,Y)$ fournit le terme $2 a b Cov(X,Y)$.
  ]
]

#block(breakable: false)[
  Pour une somme $X+Y$, les deux coefficients valent $1$. Pour une
  différence $X-Y$, le coefficient de $Y$ vaut $-1$. Le terme de
  covariance change donc de signe.
  $
    Var(X+Y) &= Var(X)+Var(Y)+2 Cov(X,Y), \
    Var(X-Y) &= Var(X)+Var(Y)-2 Cov(X,Y).
  $
]

// slides/Module_05/04_combinaisons_reponses.typ · pages 40–41
#example(title: [Débits des rivières et niveau d'un lac])[
  La variation du niveau d'un lac est modélisée par
  $Y=0.6 X_1+0.5 X_2-1.6 X_3$, où les $X_i$ sont les débits des rivières.

  #align(center, table(
    columns: 4,
    align: center,
    table.header([Débit], [$X_1$], [$X_2$], [$X_3$]),
    [Espérance], [$10$], [$20$], [$10$],
    [Variance], [$4$], [$16$], [$1$],
  ))

  On sait que $Cov(X_1,X_2)=1.6$ et que $X_3$ est indépendant de
  chacun des deux autres débits. Que valent $expect(Y)$ et $Var(Y)$?

  *Espérance.* On applique aux moyennes les coefficients du modèle.
  $ expect(Y)=0.6 times 10+0.5 times 20-1.6 times 10=0. $

  *Variance.* On multiplie chaque variance par le carré de son
  coefficient. L'indépendance de $X_3$ avec chacun des deux autres
  débits donne $Cov(X_1,X_3)=Cov(X_2,X_3)=0$. Le seul terme croisé
  qui contribue est celui de la paire $(X_1,X_2)$.
  $
    Var(Y) &= 0.6^2 times 4+0.5^2 times 16+(-1.6)^2 times 1 \
      &quad +2 times 0.6 times 0.5 times 1.6 \
      &= 1.44+4+2.56+0.96=8.96.
  $
]

