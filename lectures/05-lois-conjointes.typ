#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Contenu repris des diapositives et de leurs notes pédagogiques.
// Source : slides/Module_05/cours.typ ; apparitions intermédiaires regroupées.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Lois conjointes pour variables discrètes <chap-lois-conjointes>

== Vecteurs aléatoires

// slides/Module_05/01_conjointes_marginales.typ · pages 3
#definition(title: [Vecteur aléatoire discret], breakable: false)[
  Dans bien des situations, on peut s'intéresser au comportement aléatoire de plusieurs variables #strong[simultanément].

  - Le réservoir d'un barrage reçoit l'eau de 4 rivières. On sera intéressé par le comportement #strong[conjoint] de $upright(bold(X)) =\(X_1\,X_2\,X_3\,X_4\)$, où $X_i$ est le débit de la $i$-ème rivière.

  - Un système en parallèle fonctionne tant qu'au moins un de ses 3 composants fonctionne. Soit $Y_i$, la variable qui indique si le $i$-ème composant fonctionne. On sera intéressé par le comportement #strong[conjoint] de $upright(bold(Y)) =\(Y_1\,Y_2\,Y_3\)$.

  Dans ce chapitre, on étudie deux variables discrètes.
]

== Loi conjointe de 2 variables aléatoires

// slides/Module_05/01_conjointes_marginales.typ · pages 5
#definition(title: [Fonction de probabilité conjointe])[
La #strong[fonction de probabilité conjointe] de deux v.a. discrètes $X$ et $Y$ est la fonction $p\(x\,y\)$ qui associe à toute valeur possible $\(x\,y\)$ de $\(X\,Y\)$ la probabilité $upright(P)\(X = x upright(" et ") Y = y\)$ : $ p\(x\,y\)= upright(P)\(X = x upright(" et ") Y = y\). $

Puisque c'est une fonction de probabilité, on a :

- $0 lt.eq p\(x\,y\)lt.eq 1$ pour tout $\(x\,y\)$

- $sum_x sum_y p\(x\,y\)= 1$
] <definition-module-05-2>

#remark(title: [Complément])[
Rappel : $p_X\(x\)= upright(P)\(X = x\)$. La somme de toutes les cases du tableau de probabilités conjointes vaut 1.
]

// slides/Module_05/01_conjointes_marginales.typ · pages 6
#example(title: [Loi conjointe des pannes dans deux réseaux])[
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

  *Réponse.* La case entourée correspond à $p\(0\,2\)= upright(P)\(X = 0\,Y = 2\)= 0\,05$. La dernière colonne donne $p_X\(x\)$, la dernière ligne donne $p_Y\(y\)$ et la dernière case donne le total, 1.
]

== Lois marginales

// slides/Module_05/01_conjointes_marginales.typ · pages 8
#definition(title: [Lois marginales])[
Soit $p\(x\,y\)$, la fonction de probabilité conjointe de $X$ et $Y$. Alors les #strong[fonctions de probabilité marginales] de $X$ et $Y$ sont respectivement données par $ p_X\(x\)= upright(P)\(X = x\) & = sum_y p\(x\,y\)\
p_Y\(y\)= upright(P)\(Y = y\) & = sum_x p\(x\,y\). $
] <definition-module-05-4>

#remark(title: [Complément])[
Pour $p_X\(x\)$, on additionne la ligne $x$ du tableau. Pour $p_Y\(y\)$, on additionne la colonne $y$.
]

// slides/Module_05/01_conjointes_marginales.typ · pages 9
#example(title: [Probabilités marginales des pannes])[
  On peut calculer les deux fonctions de probabilité marginales :

  *Réponse.* #figure(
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

  // slides/Module_05/01_conjointes_marginales.typ · pages 10

  #block(sticky: true)[Quelle est la probabilité qu'il n'y ait aucune maison sans électricité dans le réseau $cal(X)$?]

  *Réponse.* $upright(P)\(X = 0\)= p_X\(0\)= 0\,4$. Pour le calcul ultérieur de la covariance, $ upright(E)\[X\]= sum_(x in R_X) x p_X\(x\)= 0 dot.op 0\,4 + 1 dot.op 0\,35 + 2 dot.op 0\,25 = 0\,85 med upright("maison") . $
]

== Lois conditionnelles

// slides/Module_05/02_conditionnelles_independance.typ · pages 12
#definition(title: [Lois conditionnelles])[
Soit $p\(x\,y\)$, la fonction de probabilité conjointe de $X$ et $Y$. Lorsque $p_Y(y)>0$ et $p_X(x)>0$, les fonctions de masse conditionnelles de $X$ sachant $Y=y$ et de $Y$ sachant $X=x$ sont respectivement données par $ p_(X\|y)\(x\)= upright(P)\(X = x divides Y = y\)= frac(upright(P)\(X = x upright(" et ") Y = y\), upright(P)\(Y = y\)) = frac(p\(x\,y\), p_Y\(y\)) $

\(fonction de $x$ pour une valeur de $y$ fixe)

$ p_(Y\|x)\(y\)= upright(P)\(Y = y divides X = x\)= frac(upright(P)\(X = x upright(" et ") Y = y\), upright(P)\(X = x\)) = frac(p\(x\,y\), p_X\(x\)) $

\(fonction de $y$ pour une valeur de $x$ fixe)
] <definition-module-05-7>

#remark(title: [Complément])[
Rappel : $upright(P)\(A divides B\)= upright(P)\(A inter B\)\/upright(P)\(B\)$. Notation manuscrite : $p_(X\|y)\(x\)= p_(X\|Y = y)\(x\)$.
]

// slides/Module_05/02_conditionnelles_independance.typ · pages 13
#example(title: [Loi de $Y$ sachant le nombre de pannes dans $cal(X)$], breakable: true)[
  On peut calculer les fonctions de probabilité conditionnelles :

  *Réponse.* #figure(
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

  // slides/Module_05/02_conditionnelles_independance.typ · pages 14

  #block(sticky: true)[Quelle est la probabilité qu'il y ait une maison du réseau $cal(Y)$ sans électricité s'il y a 2 maisons du réseau $cal(X)$ sans électricité?]

  *Réponse.* $ upright(P)\(Y = 1 divides X = 2\)= p_(Y\|2)\(1\)= frac(p\(2\,1\), p_X\(2\)) = frac(0\,05, 0\,25) = 0\,2 . $ On divise la ligne $x = 2$ du tableau par $p_X\(2\)= 0\,25$.
]

// slides/Module_05/02_conditionnelles_independance.typ · pages 15
#definition(title: [Espérance et variance conditionnelles], breakable: false)[
  Puisque la fonction de probabilité conditionnelle d'une v.a. est une fonction de probabilité en bonne et due forme, on peut s'en servir pour calculer des espérances, variances, etc.

  #strong[Définition.] Les #strong[espérances conditionnelles] de $X$ sachant $Y$ et de $Y$ sachant $X$ sont respectivement données par $ upright(E)\[X\|y\]= sum_x x thin p_(X\|y)\(x\)#h(2em) upright(E)\[Y\|x\]= sum_y y thin p_(Y\|x)\(y\). $

  Nous avons donc également

  - $upright(E)\[g\(X\)\|y\]= sum_x g\(x\)p_(X\|y)\(x\)$

  - $upright(E)\[g\(Y\)\|x\]= sum_y g\(y\)p_(Y\|x)\(y\)$

  Rappel : $upright(E)\[X\]= sum_x x p_X\(x\)$. Exemple : $upright(E)\[Y^2\|x\]= sum_y y^2 p_(Y\|x)\(y\)$.
]

// slides/Module_05/02_conditionnelles_independance.typ · pages 16
// slides/Module_05/02_conditionnelles_independance.typ · pages 17
#example(title: [Moments conditionnels du nombre de pannes], breakable: false)[
  Sachant que deux maisons du réseau $cal(X)$ sont sans électricité,
  $Y$ prend les valeurs $0, 1, 2, 3$ avec probabilités $0\,4$, $0\,2$,
  $0\,2$ et $0\,2$.

  + Quelle est l'espérance de $Y$ dans ce cas?

    *Réponse.* $expect(Y divides X=2) = 0 times 0\,4 + (1+2+3) times 0\,2
    = 1\,2$ maison.

  + Quelle est sa variance conditionnelle?

    *Réponse.* Le moment d'ordre deux vaut
    $expect(Y^2 divides X=2) = (1^2+2^2+3^2) times 0\,2 = 2\,8$.
    On soustrait le carré de la moyenne, soit $2\,8 - (1\,2)^2 = 1\,36$
    maison carrée.
]

== Indépendance de variables aléatoires

// slides/Module_05/02_conditionnelles_independance.typ · pages 19
#property(title: [Indépendance et probabilité conditionnelle], breakable: false)[
  Rappel :

  #strong[Définition.] Soient $A$ et $B$ deux événements de $S$. On dit que $A$ et $B$ sont #strong[indépendants], dénoté $A perp B$, si, et seulement si, $ upright(P)\(A inter B\)= upright(P)\(A\)upright(P)\(B\). $

  Supposons que $upright(P)\(B\)> 0$, de sorte que $upright(P)\(A\|B\)$ est bien définie.

  - Si $A perp B$, alors $upright(P)\(A\|B\)= upright(P)\(A\)$.

  - Si $upright(P)\(A\)> 0$ aussi, alors $upright(P)\(A\|B\)= upright(P)\(A\)arrow.l.r.double A perp B$.

  L'annotation précise que $B$ n'influence pas la probabilité de $A$.
]

// slides/Module_05/02_conditionnelles_independance.typ · pages 20
#example(title: [Indépendance de deux événements liés aux pannes], breakable: false)[
  Est-ce que les événements suivants sont indépendants : \ $E_1 =$ Il y a deux maisons sans électricité dans le réseau $cal(X)$. \ $E_2 =$ Il y a au moins une maison sans électricité dans le réseau $cal(Y)$?

  *Réponse.* On vérifie si $upright(P)\(E_1 inter E_2\)= upright(P)\(E_1\)upright(P)\(E_2\)$. $ upright(P)\(E_1\) & = upright(P)\(X = 2\)= p_X\(2\)= 0\,25\,\
  upright(P)\(E_2\) & = upright(P)\(Y gt.eq 1\)= 1 - upright(P)\(Y = 0\)= 1 - 0\,4 = 0\,6\,\
  upright(P)\(E_1 inter E_2\) & = upright(P)\(X = 2\,Y gt.eq 1\)= p\(2\,1\)+ p\(2\,2\)+ p\(2\,3\)\
   & = 0\,05 + 0\,05 + 0\,05 = 0\,15 . $ Comme $0\,25 dot.op 0\,6 = 0\,15$, $E_1 perp E_2$.
]

// slides/Module_05/02_conditionnelles_independance.typ · pages 21
#definition(title: [Indépendance de variables aléatoires])[
Deux v.a. $X$ et $Y$ sont #strong[indépendantes] si, et seulement si, $ p\(x\,y\)= p_X\(x\)p_Y\(y\)\,med forall x\,y $

- Si on a $p\(x\,y\)$ et que l'on veut savoir si $X perp Y$, on doit obtenir $p_X\(x\)$ et $p_Y\(y\)$ et ensuite on vérifie si $p\(x\,y\)= p_X\(x\)p_Y\(y\)$ pour toutes les paires de valeurs possibles.

- Si on a $p_X\(x\)$ et $p_Y\(y\)$ et que l'on nous demande de calculer $p\(x\,y\)$, il n'est pas possible de le faire … sauf si on nous dit que $X perp Y$, auquel cas $p\(x\,y\)= p_X\(x\)p_Y\(y\)$.
] <definition-module-05-15>

#remark(title: [Complément])[
S'il existe au moins un couple $\(x\,y\)$ où $p\(x\,y\)eq.not p_X\(x\)p_Y\(y\)$, alors $X ⟂̸ Y$.
]

// slides/Module_05/02_conditionnelles_independance.typ · pages 22
#theorem(title: [Conséquence de l'indépendance])[
Deux v.a. $X$ et $Y$ sont indépendantes si, et seulement si $ p_(Y\|x)\(y\)= p_Y\(y\)quad upright("et") quad p_(X\|y)\(x\)= p_X\(x\) $ pour toutes les valeurs possibles de $x$ et $y$.
] <theorem-module-05-16>

// slides/Module_05/02_conditionnelles_independance.typ · pages 23
#example(title: [Indépendance des nombres de pannes], breakable: false)[
  Le nombre de maisons sans électricité dans le réseau $cal(X)$ est-il indépendant du nombre de maisons sans électricité dans le réseau $cal(Y)$?

  *Réponse.* On doit vérifier $p\(x\,y\)= p_X\(x\)p_Y\(y\)$ pour tout $\(x\,y\)$. Comme $p\(0\,3\)= 0$, $p_X\(0\)eq.not 0$ et $p_Y\(3\)eq.not 0$, $ p\(0\,3\)eq.not p_X\(0\)p_Y\(3\)\,#h(2em) 0 eq.not 0\,4 dot.op 0\,15 = 0\,06 . $ Ainsi $X ⟂̸ Y$. « Un seul couple suffit ! » Autre contre-exemple : $ p\(0\,0\)= 0\,2 eq.not p_X\(0\)p_Y\(0\)= 0\,4 dot.op 0\,4 = 0\,16 . $
]

// slides/Module_05/02_conditionnelles_independance.typ · pages 24
#example(title: [Déterminer une loi conjointe à partir de lois marginales], breakable: false)[
  Soient $X$ et $Y$ de lois marginales données par $p_X(1)=p_X(2)=1/3$,
  $p_X(3)=p_X(4)=1/6$ et $p_Y(4)=p_Y(5)=1/2$.
  Ces lois suffisent-elles à déterminer la loi conjointe?

  *Réponse.* Les sommes des lignes et des colonnes laissent plusieurs
  répartitions possibles. Si on suppose de plus que $X$ et $Y$ sont
  indépendantes, on obtient la loi conjointe par $p(x,y)=p_X(x)p_Y(y)$.
]

== La covariance et la corrélation

// slides/Module_05/03_covariance_correlation.typ · pages 26
#definition(title: [Covariance], breakable: false)[
  Si $X$ et $Y$ ne sont pas indépendantes, on peut mesurer leur association linéaire.

  #strong[Définition.] La covariance entre deux v.a. $X$ et $Y$, dénotée $sigma_(X\,Y)$ ou $"Cov"\(X\,Y\)$, est donnée par $ sigma_(X Y) = "Cov"\(X\,Y\)= upright(E)\[\(X - upright(E)\(X\)\)\(Y - upright(E)\(Y\)\)\]. $

  On peut également écrire la covariance sous la forme suivante : $ "Cov"\(X\,Y\)= upright(E)\[X Y\]- upright(E)\[X\]upright(E)\[Y\]. $ La preuve est similaire à celle de $upright(V)\(X\)= upright(E)\(X^2\)- upright(E)\(X\)^2$.

  Rappel : $upright(V)\(X\)= upright(E)\[\(X - upright(E)\(X\)\)^2\]= upright(E)\[X X\]- upright(E)\[X\]upright(E)\[X\]$.
]

// slides/Module_05/03_covariance_correlation.typ · pages 27
#property(title: [Interprétation et règles de calcul de la covariance], breakable: true)[
  - #strong[Association positive :] Une valeur $sigma_(X Y) > 0$ signifie que les deux v.a. ont tendance à prendre des valeurs supérieures (ou inférieures) à leur moyenne respective en même temps.

  - #strong[Association négative :] Une valeur $sigma_(X Y) < 0$ signifie que $X$ a tendance à prendre des valeurs supérieures à sa moyenne quand $Y$ prend des valeurs inférieures à sa moyenne et vice-versa.

  #strong[Unités :] l'unité de mesure de $"Cov"\(X\,Y\)$ est l'unité de mesure de $X$ multipliée par l'unité de mesure de $Y$. C'est donc assez difficile à interpréter…

  Les deux croquis placent en pointillés les droites $x = mu_X$ et $y = mu_Y$ pour illustrer les tendances positive et négative. Exemple d'unité : degrés Celsius multipliés par des secondes.

  // slides/Module_05/03_covariance_correlation.typ · pages 28

  - $"Cov"\(X\,X\)= "Var"\(X\)$

  - $"Cov"\(a X\,b Y\)= a b "Cov"\(X\,Y\)$

  - $"Cov"\(X + c\,Y + d\)= "Cov"\(X\,Y\)$

  - $upright(V)\(X + Y\)= upright(V)\(X\)+ upright(V)\(Y\)+ 2 "Cov"\(X\,Y\)$

  - $upright(V)\(X - Y\)= upright(V)\(X\)+ upright(V)\(Y\)- 2 "Cov"\(X\,Y\)$

  - $upright(V)\(a_0 + a_1 X + dots.h.c + a_k X_k\)= a_1^2 sigma_1^2 + dots.h.c + a_k^2 sigma_k^2 + 2 sum_(i < i') a_i a_(i') "Cov"\(X_i\,X_(i')\)$
]

// slides/Module_05/03_covariance_correlation.typ · pages 29
#block(breakable: false)[
  *Quiz sur les propriétés et les unités de la covariance*

  + Que vaut $Cov(5,X)$?

    *Réponse.* Elle vaut 0, puisque l'écart de la constante 5 à sa propre
    moyenne est nul.

  + A-t-on $Cov(X,3Y)=Cov(Y,3X)$?

    *Réponse.* Oui. Par homogénéité et symétrie, les deux expressions
    valent $3 Cov(X,Y)$.

  + Si $X$ est mesurée en degrés Celsius et $Y$ en secondes, quelle est
    l'unité de leur covariance?

    *Réponse.* Le degré Celsius multiplié par la seconde.
]

// slides/Module_05/03_covariance_correlation.typ · pages 30
#definition(title: [Coefficient de corrélation], breakable: false)[
  Mesure standardisée de la covariance :

  #strong[Définition.] Le coefficient de corrélation entre deux variables aléatoires $X$ et $Y$ est défini lorsque les deux variances sont finies et strictement positives. On pose $ rho = frac("Cov"\(X\,Y\), sqrt(upright(V)\[X\]upright(V)\[Y\])) = frac(sigma_(X Y), sigma_X sigma_Y) . $

  - $- 1 lt.eq rho lt.eq 1$

  - Si $X$ et $Y$ sont indépendantes, leur covariance est nulle. Leur corrélation l’est aussi si les deux variances sont positives.

  Le coefficient n'a pas d'unité. Les deux croquis montrent une droite de pente négative lorsque $rho = - 1$ et positive lorsque $rho = 1$.
]

// slides/Module_05/03_covariance_correlation.typ · pages 31
#align(center)[#illustration(image("../slides/Module_05/figures/figure-01.svg"), w: 100%, h: 361pt)]

// slides/Module_05/03_covariance_correlation.typ · pages 32
#example(title: [Covariance et corrélation pour les deux réseaux], breakable: true)[
  Calculer la covariance et la corrélation entre le nombre de maisons sans électricité dans le réseau $cal(X)$ et le nombre de maisons sans électricité dans le réseau $cal(Y)$.

  *Réponse.* $"Cov"\(X\,Y\)= upright(E)\[X Y\]- upright(E)\[X\]upright(E)\[Y\]$. On a $upright(E)\[X\]= 0\,85$ et $upright(E)\[Y\]= 0\(0\,4\)+ 1\(0\,3\)+ 2\(0\,15\)+ 3\(0\,15\)= 1\,05$. La loi de $W = X Y$ s'obtient en regroupant les paires selon leur produit.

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

  // slides/Module_05/03_covariance_correlation.typ · pages 33

  $ upright(E)\[X Y\] & = upright(E)\[W\]= sum_(w in R_W) w p_W\(w\)\
   & = 0\(0\,6\)+ 1\(0\,1\)+ 2\(0\,1\)+ 3\(0\,1\)+ 4\(0\,05\)+ 6\(0\,05\)= 1\,1\,\
  "Cov"\(X\,Y\) & = 1\,1 - 0\,85 dot.op 1\,05 = #box(stroke: black, inset: 3pt, [$ 0\,2075 $])\,\
  upright(E)\[X^2\] & = 0^2\(0\,4\)+ 1^2\(0\,35\)+ 2^2\(0\,25\)= 1\,35\,\
  upright(V)\(X\) & = 1\,35 - 0\,85^2 = 0\,6275\,\
  upright(E)\[Y^2\] & = 0^2\(0\,4\)+ 1^2\(0\,3\)+ 2^2\(0\,15\)+ 3^2\(0\,15\)= 2\,25\,\
  upright(V)\(Y\) & = 2\,25 - 1\,05^2 = 1\,1475 . $ $rho_(X\,Y) = frac("Cov"\(X\,Y\), sqrt(upright(V)\(X\)upright(V)\(Y\))) = frac(0\,2075, sqrt(0\,6275 dot.op 1\,1475)) approx 0\,2445$  Faible association positive.
]

// slides/Module_05/03_covariance_correlation.typ · pages 34
*Deux limites de l'interprétation de la corrélation*

Deux pièges à éviter au sujet de la corrélation :

- $rho\(X\,Y\)= 0 med arrow.r.double.not X perp Y$

- $rho\(X\,Y\)$ mesure la corrélation linéaire. Deux variables peuvent être reliées sans que $rho\(X\,Y\)$ ne puisse le détecter.

#remark(title: [Complément])[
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

== Combinaisons linéaires

// slides/Module_05/04_combinaisons_reponses.typ · pages 36
#property(title: [Linéarité de l'espérance], breakable: true)[
  Supposons deux v.a. $X$ et $Y$. Soit $W = a_1 X + a_2 Y$. $ upright(E)\(W\)= upright(E)\[a_1 X + a_2 Y\] $ …

  $ upright(E)\(W\) & = sum_x sum_y\(a_1 x + a_2 y\)p\(x\,y\)\
   & = sum_x sum_y\[a_1 x p\(x\,y\)+ a_2 y p\(x\,y\)\]\
   & = sum_x sum_y a_1 x p\(x\,y\)+ sum_x sum_y a_2 y p\(x\,y\)\
   & = sum_x a_1 x sum_y p\(x\,y\)+ sum_y a_2 y sum_x p\(x\,y\). $ Les deux sommes intérieures donnent les lois marginales.

  // slides/Module_05/04_combinaisons_reponses.typ · pages 37

  $  & = sum_x a_1 x p_X\(x\)+ sum_y a_2 y p_Y\(y\)\
   & = a_1 sum_x x p_X\(x\)+ a_2 sum_y y p_Y\(y\)\
   & = #box(stroke: black, inset: 3pt, [$ a_1 upright(E)\[X\]+ a_2 upright(E)\[Y\] $]) . $ Ce résultat est vrai peu importe si $X$ et $Y$ sont indépendantes ou non.

  En général : $ upright(E)\[a_0 + a_1 X + a_2 Y\]= a_0 + a_1 upright(E)\[X\]+ a_2 upright(E)\[Y\]. $
]

// slides/Module_05/04_combinaisons_reponses.typ · pages 38
*Calcul de la variance pour deux variables*

$ upright(V)\(W\) & = upright(E)\(W^2\)-\(upright(E)\(W\)\)^2\
 & = upright(E)\[\(a_1 X + a_2 Y\)^2\]-\[upright(E)\(a_1 X + a_2 Y\)\]^2\
 & = upright(E)\(a_1^2 X^2 + 2 a_1 a_2 X Y + a_2^2 Y^2\)-\[a_1 upright(E)\(X\)+ a_2 upright(E)\(Y\)\]^2\
 & = dots.h\
 & = a_1^2 upright(V)\(X\)+ 2 a_1 a_2 "Cov"\(X\,Y\)+ a_2^2 upright(V)\(Y\). $ $ upright(V)\(a_1 X + a_2 Y\)= a_1^2 upright(V)\(X\)+ a_2^2 upright(V)\(Y\)+ 2 a_1 a_2 "Cov"\(X\,Y\) $

#remark(title: [Complément])[
On regroupe les termes en $a_1^2$, $a_1 a_2$ et $a_2^2$. Si $X perp Y$, alors $"Cov"\(X\,Y\)= 0$ et $upright(V)\(a_1 X + a_2 Y\)= a_1^2 upright(V)\(X\)+ a_2^2 upright(V)\(Y\)$.
]

// slides/Module_05/04_combinaisons_reponses.typ · pages 39
#theorem(title: [Moments d'une combinaison linéaire], breakable: false)[
  Soient $X\,dots.h\,X_n$, des variables aléatoires et $a_0\,a_1\,dots.h\,a_n$, des constantes. Soit $Y = a_0 + a_1 X + dots.h + a_n X_n$. Alors $ upright(E)\[Y\] & = a_0 + sum_(i = 1)^n a_i upright(E)\[X_i\]\,\
  upright(V)\[Y\] & = sum_(i = 1)^n a_i^2 "Var"\[X_i\]+ 2 sum_j sum_(i < j) a_i a_j "Cov"\(X_i\,X_j\) $ (où $sigma_i^2 = "Var"\(X_i\)$, comme vu précédemment.) \ Si $X\,dots.h\,X_n$ sont des v.a. indépendantes, alors $"Cov"\(X_i\,X_j\)= 0$ et $ upright(V)\[Y\]= sum_(i = 1)^n a_i^2 upright(V)\[X_i\]. $

  Le second terme de la variance est deux fois la somme de toutes les paires de covariances pondérées.
]

// slides/Module_05/04_combinaisons_reponses.typ · pages 40
// slides/Module_05/04_combinaisons_reponses.typ · pages 41
#example(title: [Débits des rivières et niveau du lac], breakable: false)[
  La hausse du niveau d'un lac est $Y = 0\,6 X_1 + 0\,5 X_2 - 1\,6 X_3$,
  où les $X_i$ sont les débits de trois rivières. Leurs espérances sont
  10, 20 et 10, et leurs variances sont 4, 16 et 1. La covariance entre
  $X_1$ et $X_2$ vaut $1\,6$. Le débit $X_3$ est indépendant des deux
  autres. Que valent l'espérance et la variance de $Y$?

  *Réponse.* Par linéarité, $expect(Y) = 0\,6 times 10 + 0\,5 times 20 -
  1\,6 times 10 = 0$. Les deux covariances avec $X_3$ sont nulles, donc
  $
  Var(Y) &=
    (0\,6)^2 times 4 + (0\,5)^2 times 16 + (1\,6)^2 times 1 \
    & quad + 2 times 0\,6 times 0\,5 times 1\,6 = 8\,96.
  $
]

// slides/Module_05/04_combinaisons_reponses.typ · pages 47
#text(size: 10pt)[
  Le support d'origine a été rédigé avec Beamer et une classe fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Anne-Sophie Charest pour le cours STT-1000 ainsi que celles créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900.
]
