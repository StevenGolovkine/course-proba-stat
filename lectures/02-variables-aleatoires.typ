#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Contenu repris des diapositives et de leurs notes pédagogiques.
// Source : slides/Module_02/cours.typ ; apparitions intermédiaires regroupées.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Variables aléatoires

== Des issues d'une expérience aux variables aléatoires

// slides/Module_02/01_repartition.typ · pages 3–4
#example(title: [Mesurer le résultat d'une expérience], breakable: false)[
  On lance deux fois une pièce et on note $X$, le nombre de piles. Quelles
  valeurs $X$ associe-t-elle aux quatre issues {face, face}, {face, pile}, {pile, face} et {pile, pile} ?

  *Réponse.* $X$ vaut 0 pour {face, face}, 1 pour {face, pile} et {pile, face} et 2 pour {pile, pile}. Deux issues distinctes peuvent donc donner la même valeur de $X$.
]

// slides/Module_02/01_repartition.typ · pages 5
#definition(title: [Variable aléatoire], breakable: false)[
  Soit $cal(U)$ l'espace échantillonnal de l'expérience $cal(E)$. Une
  *variable aléatoire* est une fonction $X : cal(U) arrow.r bb(R)$ qui
  associe à chaque issue $e$ un réel $X(e)$.
]

On note habituellement la variable aléatoire par une majuscule $X$ et une valeur prise par cette variable aléatoire par une minuscule $x$. L'événement ${X = x}$ regroupe les issues telles que $X(e) = x$. Sa probabilité se note $prob(X = x)$.

#definition(title: [Ensemble de valeurs], breakable: false)[
  L'*ensemble de valeurs* que peut prendre la variable aléatoire $X$, aussi appelé *image* de $X$, est $bb(R)_X = { X(e) mid(|) e in cal(U) }$.
]

// slides/Module_02/01_repartition.typ · pages 6–10
#example(title: [Résultat, double et gain d'un lancer de dé], breakable: true)[
  L'expérience $cal(E)$ consiste à lancer une fois un dé équilibré à six
  faces et à relever le numéro de la face supérieure. L'espace échantillonnal
  est $cal(U) = {1, 2, 3, 4, 5, 6}$. Chaque issue $e in cal(U)$ a une
  probabilité de $1/6$.

  On définit trois variables aléatoires $X$, $Y$ et $W$ de $cal(U)$ dans
  $bb(R)$. On définit $X$ comme étant la variable aléatoire qui donne le résultat du lancer, $Y$ comme étant le gain net en dollars et $W$ comme étant le double du résultat. Ainsi, pour chaque issue $e$, $X(e) = e$ et $W(e) = 2 e$. Le gain net $Y(e)$, en dollars, est donné par
  $
  Y(e) = cases(
    -1 & "si " e in {1, 2, 3},
     1 & "si " e in {4, 5, 6},
  ).
  $

  + Quelles valeurs prennent $X$, $Y$ et $W$ pour chaque issue? Quels sont leurs ensembles de valeurs?

      *Réponse.* Chaque colonne du tableau correspond à une issue.

      #align(center)[
        #table(
          columns: 7,
          align: center,
          table.header([Face $e$], [1], [2], [3], [4], [5], [6]),
          [$X(e)$], [1], [2], [3], [4], [5], [6],
          [$Y(e)$], [$-1$], [$-1$], [$-1$], [1], [1], [1],
          [$W(e)$], [2], [4], [6], [8], [10], [12],
        )
      ]

      On lit les ensembles de valeurs en parcourant les lignes du tableau.
      $ bb(R)_X = cal(U), quad bb(R)_Y = {-1, 1}, quad bb(R)_W = {2, 4, 6, 8, 10, 12}. $

  + Quelle est la probabilité de perdre un dollar?

    *Réponse.* Perdre un dollar correspond à l'événement
    $ {Y = -1} = {e in cal(U) mid(|) Y(e) = -1} = {1, 2, 3}. $
    Ces trois issues sont mutuellement exclusives et ont chacune une
    probabilité de $1/6$. On additionne donc leurs probabilités.
    $ prob(Y = -1) = 3 times 1/6 = 1/2. $
]

== Fonction de répartition

On peut spécifier complètement le comportement aléatoire de #strong[toute] variable aléatoire $X$ à l'aide d'une seule fonction.

// slides/Module_02/01_repartition.typ · pages 12
#definition(title: [Fonction de répartition], breakable: false)[
  La *fonction de répartition* d'une variable aléatoire $X$, notée $F_X$ (CDF, _cumulative distribution function_), associe à chaque réel $x$, la probabilité que $X$ prenne une valeur inférieure ou égale à $x$.
  $ F_X : bb(R) arrow.r [0, 1], quad F_X\(x\) = prob(X lt.eq x). $
]

#example(title: [Fonction de répartition du résultat au dé], breakable: true)[
  Soit $X$, la variable aléatoire représentant le numéro obtenu au lancer d'un dé équilibré à six faces. Que vaut $F_X\(3\)$?

  *Réponse.* L'événement ${X lt.eq 3}$ réunit les issues disjointes
  $1$, $2$ et $3$, chacune de probabilité $1/6$. Par additivité finie,
  $
    F_X\(3\) = prob(X lt.eq 3) = prob(X = 1) + prob(X = 2) + prob(X = 3) = 3/6 = 1/2.
  $
]

// slides/Module_02/01_repartition.typ · pages 13
#example(title: [Fonction de répartition du gain au dé], breakable: false)[
  On lance un dé équilibré à six faces. Le gain net $Y$, en dollars, vaut
  $-1$ si la face obtenue est $1$, $2$ ou $3$, et $1$ si elle est $4$, $5$
  ou $6$. Quelle est la fonction de répartition de $Y$?

  *Réponse.* Chaque gain correspond à trois faces équiprobables, donc
  $prob(Y = -1) = prob(Y = 1) = 3/6 = 1/2$. Pour calculer
  $F_Y\(y\) = prob(Y lt.eq y)$, on additionne les probabilités des gains
  inférieurs ou égaux au seuil $y$.

  - Si $y < -1$, aucun gain ne satisfait $Y lt.eq y$.
  - Si $-1 lt.eq y < 1$, seul le gain $-1$ est compté.
  - Si $y >= 1$, les deux gains sont comptés et leurs probabilités s'additionnent.

  $
    F_Y\(y\) = cases(
      0 & "si " y < -1,
      1/2 & "si " -1 lt.eq y < 1,
      1 & "si " y >= 1,
    ).
  $

  #figure(
    image(
      "../figures/chapitre-02/repartition-gain-de.svg",
      width: 315pt,
      alt: "Le graphe en escalier vaut 0 avant -1, 1/2 de -1 inclus à 1 exclu, et 1 à partir de 1. Les points pleins indiquent les valeurs aux seuils -1 et 1.",
    ),
    caption: [
      À chaque saut, le point plein indique la valeur au seuil et le cercle
      ouvert indique la limite à gauche. Ainsi, $F_Y\(-1\) = 1/2$ et $F_Y\(1\) = 1$.
    ],
  )
]

*Calculer des probabilités.* Pour des seuils $a < b$, la fonction de
répartition $F_X$ permet de calculer la probabilité que $X$ dépasse $b$
ou appartienne à l'intervalle $]a, b]$.
$
  prob(X > b) = 1 - F_X\(b\), quad
  prob(a < X lt.eq b) = F_X\(b\) - F_X\(a\).
$
Dans la seconde formule, on retire la probabilité déjà cumulée au seuil
$a$ pour garder celle des valeurs de l'intervalle $]a, b]$.

// slides/Module_02/01_repartition.typ · pages 15
// slides/Module_02/01_repartition.typ · pages 16
#example(title: [Modèle de la pluie et calcul de probabilités], breakable: true)[
  Soit $X$, la variable aléatoire représentant la quantité de pluie reçue en un mois, en millimètres. On utilise la fonction de répartition
  $
    F\(x\) = cases(0 & "si " x < 0, 1 - e^(-lambda x) & "si " x >= 0),
    quad "avec" lambda = 1/10.
  $

  + #block(breakable: false)[
      Quelle est la probabilité de recevoir au plus 5 mm?

      *Réponse.* « Au plus $5$ mm » correspond à l'événement ${X lt.eq 5}$.
      Comme $5 >= 0$,
      $
        prob(X lt.eq 5) = F\(5\) = 1 - e^(-5/10) = 1 - e^(-0.5) approx 0.393.
      $
    ]

  + #block(breakable: false)[
      Quelle est la probabilité de recevoir au plus 15 mm?

      *Réponse.* La probabilité cherchée est la valeur de $F$ au seuil $15$.
      $
        prob(X lt.eq 15) = F\(15\) = 1 - e^(-15/10) = 1 - e^(-1.5) approx 0.777.
      $
    ]

  + #block(breakable: false)[
      Quelle est la probabilité de recevoir plus de 10 mm?

      *Réponse.* L'événement ${X > 10}$ est le complément de ${X lt.eq 10}$.
      $
        prob(X > 10) = 1 - prob(X lt.eq 10) = 1 - F\(10\) 
                     = 1 - (1 - e^(-10/10)) 
                     = e^(-1) approx 0.368.
      $
    ]

  + #block(breakable: false)[
      Quelle est la probabilité de recevoir plus de 5 mm et au plus 10 mm?

      *Réponse.* L'événement ${X lt.eq 10}$ est l'union des événements
      disjoints ${X lt.eq 5}$ et ${5 < X lt.eq 10}$. Par additivité,
      $
        prob(5 < X lt.eq 10) &= prob(X lt.eq 10) - prob(X lt.eq 5) \
                            &= F\(10\) - F\(5\) \
                            &= (1 - e^(-1)) - (1 - e^(-0.5)) \
                            &= e^(-0.5) - e^(-1) approx 0.239.
      $
    ]

  #figure(
    image(
      "../figures/chapitre-02/repartition-pluie.svg",
      width: 380pt,
      alt: "Courbe de la probabilité cumulée selon la quantité de pluie en millimètres. F(5) vaut environ 0.393, F(10) vaut 0.632 et F(15) vaut 0.777. Les crochets indiquent l'écart de F(10) à 1 et celui de F(5) à F(10).",
    ),
    caption: [
      Les pointillés permettent de lire $F\(5\)$, $F\(10\)$ et $F\(15\)$.
      Les crochets montrent les écarts verticaux qui donnent les probabilités
      des questions 3 et 4.
    ],
  )
]


// slides/Module_02/01_repartition.typ · pages 18–19
#property(title: [Caractérisation d'une fonction de répartition])[
  Une fonction $F : bb(R) arrow.r bb(R)$ est une *fonction de répartition*
  si et seulement si elle vérifie les quatre conditions suivantes.

  + *Valeurs entre $0$ et $1$.* Pour tout $x in bb(R)$,
    $0 lt.eq F\(x\) lt.eq 1$.
  + *Fonction non décroissante.* Si $x_1 lt.eq x_2$, alors
    $F\(x_1\) lt.eq F\(x_2\)$.
  + *Limites à l'infini.* La probabilité cumulée tend vers $0$ quand le
    seuil tend vers $-oo$ et vers $1$ quand le seuil tend vers $+oo$.
    $ lim_(x arrow.r -oo) F\(x\) = 0, quad text("et") quad lim_(x arrow.r +oo) F\(x\) = 1. $
  + *Continuité à droite.* En tout point $x$, la valeur de $F$ est égale
    à sa limite à droite, y compris aux points de saut.
    $ lim_(h arrow.r 0^+) F\(x + h\) = F\(x\). $
]

*Vérifier un modèle.* Ces conditions permettent de déterminer si une
fonction proposée peut représenter la loi d'une variable aléatoire. Dans
le modèle de la pluie, $F$ vaut $0$ pour $x lt.eq 0$, puis croît vers $1$.
Ses deux branches continues se rejoignent en $0$. La fonction est donc
continue sur $bb(R)$, en particulier à droite.

#block(breakable: false)[
  *Note sur la continuité à droite.* Considérons la fonction
  $ G\(x\) = cases(0 & "si " x lt.eq 0, 1 & "si " x > 0). $
  Elle prend ses valeurs dans $[0, 1]$, elle est non décroissante et ses
  limites en $-oo$ et $+oo$ valent respectivement $0$ et $1$. En $0$,
  $ G\(0\) = 0 quad "et" quad lim_(h arrow.r 0^+) G\(h\) = 1. $
  Si $G$ était la fonction de répartition d'une variable aléatoire $X$,
  on aurait $prob(X > 1/n) = 1 - G\(1/n\) = 0$ pour tout entier $n >= 1$.
  Toute valeur strictement positive dépasse $1/n$ pour un $n$ assez grand.
  L'événement ${X > 0}$ est donc l'union dénombrable des événements
  ${X > 1/n}$, qui sont tous de probabilité nulle. Ainsi,
  $prob(X > 0) = 0$ et $prob(X lt.eq 0) = 1$, ce qui contredit $G\(0\) = 0$.

  En remplaçant seulement $G\(0\)$ par $1$, on obtient une fonction $H$
  continue à droite qui satisfait les quatre conditions. Elle correspond
  à une variable aléatoire $X$ qui vaut $0$ avec probabilité $1$.
  $ H\(x\) = prob(X lt.eq x) = cases(0 & "si " x < 0, 1 & "si " x >= 0). $

  Pour tout entier $n >= 1$, $prob(X > 1/n) = 1 - H\(1/n\) = 1 - 1 = 0$.
  L'événement ${X > 0}$ est l'union dénombrable de ces événements de
  probabilité nulle. On obtient donc $prob(X lt.eq 0) = 1 = H\(0\)$.
]

== Variables aléatoires discrètes

// slides/Module_02/01_repartition.typ · pages 20
#definition(title: [Variable aléatoire discrète], breakable: false)[
  Une variable aléatoire $X$ est *discrète* s'il existe un ensemble
  $D subset.eq bb(R)$, fini ou dénombrable, dans lequel $X$ prend ses
  valeurs avec probabilité $1$. Par additivité dénombrable,
  $ prob(X in D) = sum_(d in D) prob(X = d) = 1. $
]

Pour le résultat d'un lancer de dé à six faces, on peut prendre
$D = {1, 2, 3, 4, 5, 6}$. Sa fonction de répartition est en escalier.

// slides/Module_02/02_masse_densite.typ · pages 22
#definition(title: [Fonction de masse])[
  Soit $X$ une variable aléatoire discrète. Sa *fonction de masse* (PMF, _probability mass function_), aussi appelée *fonction de
  probabilité*, donne pour chaque réel $x$, la probabilité que $X$ prenne
  exactement la valeur $x$ :
  $ p_X : bb(R) arrow.r [0, 1], quad p_X\(x\) = prob(X = x). $

  En dehors de $bb(R)_X$, l'ensemble de valeurs de $X$, la masse est nulle :
  $ p_X\(x\) = 0 quad "pour tout" x in.not bb(R)_X. $
] <definition-module-02-14>

// slides/Module_02/02_masse_densite.typ · pages 23
#example(title: [Lois du résultat et du gain au dé], breakable: false)[
  On lance une fois un dé équilibré à six faces. La variable $X$ donne le
  numéro de la face obtenue. Le gain net $Y$, en dollars, vaut $-1$ pour
  les faces $1$, $2$ et $3$, et $1$ pour les faces $4$, $5$ et $6$.
  Quelles sont les fonctions de masse $p_X$ et $p_Y$?

  *Réponse.* Chaque face a une probabilité de $1/6$. Une seule face donne
  chaque valeur de $X$. Chacun des deux gains de $Y$ correspond à trois
  faces, d'où une probabilité de $3/6 = 1/2$ par gain.
  $
    p_X\(x\) = cases(1/6 & "si " x in {1, 2, 3, 4, 5, 6}, 0 & "sinon"),
    quad
    p_Y\(y\) = cases(1/2 & "si " y in {-1, 1}, 0 & "sinon").
  $
  Les masses totalisent $6 times 1/6 = 1$ pour $X$ et $1/2 + 1/2 = 1$
  pour $Y$.
]

// slides/Module_02/02_masse_densite.typ · pages 24
#example(title: [Loi d'un score au dé], breakable: false)[
  On lance une fois un dé équilibré à six faces. La variable $W$ donne un
  score de $10$ points pour les faces paires, de $20$ points pour les
  faces $3$ et $5$, et de $30$ points pour la face $1$.

  + Quelle est la fonction de masse $p_W$?

    *Réponse.* Pour chaque score, on divise le nombre de faces qui donnent
    ce score par $6$.

    #align(center)[
      #table(
        columns: 3,
        align: center,
        table.header([Score $w$], [Faces correspondantes], [$p_W\(w\)$]),
        [10], [2, 4 et 6], [$3/6 = 1/2$],
        [20], [3 et 5], [$2/6 = 1/3$],
        [30], [1], [$1/6$],
      )
    ]

    Pour toute autre valeur de $w$, $p_W\(w\) = 0$.

  // slides/Module_02/02_masse_densite.typ · pages 25
  + Quelle est la fonction de répartition $F_W$?

    *Réponse.* Pour obtenir $F_W\(w\) = prob(W lt.eq w)$, on additionne
    les masses des scores inférieurs ou égaux au seuil $w$. Par exemple,
    pour $20 lt.eq w < 30$, on compte les scores $10$ et $20$, ce qui
    donne $1/2 + 1/3 = 5/6$.
    $
      F_W\(w\) = cases(
        0 & "si " w < 10,
        1/2 & "si " 10 lt.eq w < 20,
        5/6 & "si " 20 lt.eq w < 30,
        1 & "si " w >= 30,
      ).
    $

  #figure(
    image(
      "../figures/chapitre-02/masse-repartition-score-de.svg",
      width: 410pt,
      alt: "À gauche, les masses aux scores 10, 20 et 30 valent respectivement 1/2, 1/3 et 1/6. À droite, la fonction de répartition est en escalier. Elle passe de 0 à 1/2 en 10, à 5/6 en 20 et à 1 en 30.",
    ),
    caption: [
      À chaque score, la hauteur de la tige à gauche donne la taille du saut
      à droite. Les points pleins sur la courbe indiquent les valeurs de
      $F_W$ aux seuils $10$, $20$ et $30$.
    ],
  )
]

// slides/Module_02/02_masse_densite.typ · pages 26
#property(title: [Caractérisation d'une fonction de masse], breakable: false)[
  Soit $D subset.eq bb(R)$ un ensemble fini ou dénombrable et
  $p : bb(R) arrow.r bb(R)$ une fonction nulle en dehors de $D$.
  La fonction $p$ est la fonction de masse d'une variable aléatoire
  discrète si et seulement si elle vérifie les deux conditions suivantes.

  + *Non-négativité.* Pour tout $d in D$, $p\(d\) >= 0$.
  + *Masse totale.*
    $ sum_(d in D) p\(d\) = 1. $

  Ces deux conditions donnent, pour tout $d in D$,
  $ 0 lt.eq p\(d\) lt.eq sum_(u in D) p\(u\) = 1. $
]

== Variables aléatoires continues

// slides/Module_02/02_masse_densite.typ · pages 28
#definition(title: [Variable aléatoire à densité], breakable: false)[
  Soit $X$ une variable aléatoire de fonction de répartition $F_X$. On dit que $X$ est *à densité*, ou *continue*, s'il existe une fonction $f_X$, non négative et intégrable sur $bb(R)$ telle que, pour tout $x in bb(R)$,
  $ F_X\(x\) = prob(X lt.eq x) = integral_(-oo)^x f_X\(t\) thin d t. $
  On appelle $f_X$, la *densité de $X$* (PDF, _probability density function_). Son intégrale sur $bb(R)$ vaut $1$, et la fonction de répartition $F_X$ est continue.
] <definition-module-02-19>

#remark(title: [Pente de la fonction de répartition])[
  Par le théorème fondamental de l'analyse, en tout point $x$ où $f_X$
  est continue, la pente de la courbe de $F_X$ vaut
  $ F_X^prime\(x\) = f_X\(x\). $

  Pour une variable à densité, la dérivée existe et satisfait cette
  égalité presque partout, c'est-à-dire en dehors d'un ensemble de
  mesure nulle.

  Par exemple, dans le modèle de la pluie, $F_X$ est continue en $0$. Ses pentes
  à gauche et à droite y valent respectivement $0$ et $lambda$, donc
  $F_X$ n'est pas dérivable en ce point.
]


// slides/Module_02/02_masse_densite.typ · pages 29
#property(title: [Lien entre densité, répartition et probabilités], breakable: false)[
  Soit $X$ une variable aléatoire continue de densité $f_X$ et de fonction de
  répartition $F_X$.

  + *Probabilité cumulée.* La probabilité que $X$ soit inférieure ou égale
    à $x$ est l'aire sous la courbe de $f_X$ à gauche de $x$.
    $ prob(X lt.eq x) = F_X\(x\) = integral_(-oo)^x f_X\(t\) thin d t. $

  + *Probabilité sur un intervalle.* Pour $a < b$, l'aire sous la courbe
    entre $a$ et $b$ s'obtient en soustrayant l'aire à gauche de $a$
    de celle à gauche de $b$.
    $ prob(a < X lt.eq b) = F_X\(b\) - F_X\(a\) = integral_a^b f_X\(t\) thin d t. $

  + *Probabilité en un point.* La probabilité $prob(X = c)$ est la taille
    du saut de $F_X$ en $c$. Comme $F_X$ est continue, pour tout réel $c$,
    $ prob(X = c) = F_X\(c\) - lim_(t arrow.r c^-) F_X\(t\) = 0. $
    La valeur $f_X\(c\)$ donne la hauteur de la courbe de densité en $c$.
    Inclure ou exclure $a$ ou $b$ laisse donc la probabilité de
    l'intervalle inchangée.

  // slides/Module_02/02_masse_densite.typ · pages 30
  #figure(
    image(
      "../figures/chapitre-02/aires-sous-la-densite.svg",
      width: 405pt,
      alt: "Deux graphiques de la même densité. La zone bleue à gauche est l'aire sous la courbe jusqu'à b. La zone bleue à droite est l'aire sous la courbe entre a et b.",
    ),
    caption: [
      L'aire colorée vaut $F_X\(b\)$ dans le graphique de gauche et
      $F_X\(b\) - F_X\(a\)$ dans celui de droite.
    ],
  )
]

// slides/Module_02/02_masse_densite.typ · pages 31–32
#property(title: [Caractérisation d'une densité], breakable: false)[
  Une fonction intégrable $f : bb(R) arrow.r bb(R)$ est une densité de
  probabilité si et seulement si elle satisfait les deux conditions
  suivantes :

  + *Non-négativité.* Pour tout $x in bb(R)$, $f\(x\) >= 0$.
  + *Aire totale.*
    $ integral_(-oo)^oo f\(x\) thin d x = 1. $
]

La hauteur de la courbe de densité peut dépasser $1$. Par exemple, la fonction $f$ définie par $f\(x\) = 2 x$ sur $[0, 1]$ et par $f\(x\) = 0$ ailleurs est non négative et vérifie $ integral_(-oo)^oo f\(x\) thin d x = integral_0^1 2 x thin d x = 1. $ C'est donc une densité, et $f\(3/4\) = 3/2 > 1$.

// slides/Module_02/02_masse_densite.typ · pages 33
// slides/Module_02/02_masse_densite.typ · pages 34
// slides/Module_02/02_masse_densite.typ · pages 35
// slides/Module_02/02_masse_densite.typ · pages 36
// slides/Module_02/02_masse_densite.typ · pages 37
#example(title: [Construction d'une densité par morceaux], breakable: true)[
  La variable aléatoire continue $X$ prend ses valeurs dans $[0, 20]$.
  Dans chacune des deux moitiés, $[0, 10[$ et $[10, 20]$, la probabilité
  d'un sous-intervalle dépend uniquement de sa longueur. À longueur égale,
  un sous-intervalle de la seconde moitié a deux fois la probabilité d'un
  sous-intervalle de la première.

  + #block(breakable: false)[
      Quelle est la densité $f_X$?

      *Réponse.* La densité est constante sur chaque moitié. Si sa
      hauteur est $h$ sur $[0, 10[$, elle vaut $2 h$ sur $[10, 20]$.
      Les deux rectangles ont une largeur de $10$ et leur aire totale
      vaut $1$ :
      $
        10 h + 10 times 2 h = 1, quad "d'où" h = 1/30.
      $
      On obtient donc la densité par morceaux suivante :
      $
        f_X\(x\) = cases(
          1/30 & "si " 0 lt.eq x < 10,
          1/15 & "si " 10 lt.eq x lt.eq 20,
          0 & "ailleurs",
        ).
      $

      #figure(
        image(
          "../figures/chapitre-02/densite-par-morceaux.svg",
          width: 285pt,
          alt: "La densité vaut 1/30 sur la première moitié et 1/15 sur la seconde. Les deux rectangles ont pour aires 1/3 et 2/3.",
        ),
        caption: [Les aires des deux rectangles totalisent $1$.],
      )
    ]

  + #block(breakable: false)[
      Quelle est la fonction de répartition $F_X$?

      *Réponse.* On calcule l'aire sous la densité jusqu'au seuil $x$.
      Dans la première moitié, le rectangle a une largeur $x$ et une
      hauteur $1/30$. Dans la seconde, on ajoute à l'aire $1/3$ de la
      première moitié celle d'un rectangle de largeur $x - 10$ et de
      hauteur $1/15$.
      $
        F_X\(x\) = cases(
          0 & "si " x < 0,
          x/30 & "si " 0 lt.eq x < 10,
          1/3 + (x - 10)/15 & "si " 10 lt.eq x lt.eq 20,
          1 & "si " x > 20,
        ).
      $

      #figure(
        image(
          "../figures/chapitre-02/repartition-par-morceaux.svg",
          width: 400pt,
          alt: "À gauche, le seuil x se trouve entre 10 et 20 et l'aire colorée comprend le premier rectangle entier et une partie du second. À droite, la fonction de répartition est nulle jusqu'à 0, croît linéairement jusqu'à 1/3 en 10, puis jusqu'à 1 en 20, et reste constante ensuite.",
        ),
        caption: [
          Pour un seuil $x$ entre $10$ et $20$, l'aire colorée à gauche
          donne la hauteur $F_X\(x\)$ du point marqué à droite.
        ],
      )
    ]

  + #block(breakable: false)[
      Quelle est la probabilité que $5 < X < 12$?

      *Réponse.* L'intervalle traverse le seuil $10$. On additionne
      l'aire du rectangle entre $5$ et $10$ et celle du rectangle entre
      $10$ et $12$.
      $
        prob(5 < X < 12)
          = (10 - 5) times 1/30 + (12 - 10) times 1/15 
          = 5/30 + 2/15 = 3/10.
      $
      On retrouve la même probabilité en soustrayant les aires cumulées.
      $ F_X\(12\) - F_X\(5\) = (1/3 + 2/15) - 5/30 = 3/10. $

      #figure(
        image(
          "../figures/chapitre-02/aire-densite-par-morceaux.svg",
          width: 285pt,
          alt: "Sous la densité, la zone de 5 à 10 est colorée à la hauteur 1/30 et celle de 10 à 12 à la hauteur 1/15.",
        ),
        caption: [Les deux zones colorées représentent $prob(5 < X < 12)$.],
      )
    ]
]

// slides/Module_02/02_masse_densite.typ · pages 38
#example(title: [Densité et probabilité de dépassement pour la pluie], breakable: false)[
  La fonction de répartition de la quantité de pluie mensuelle reçue à la station est définie par $F(x) = 1 - e^(-lambda x)$ pour $x >= 0$, avec
  $F(x) = 0$ pour $x < 0$.

  + Quelle est la densité de $X$?

    *Réponse.* La dérivée de $F$ donne $f(x) = lambda e^(-lambda x)$ sur
    $x > 0$. On peut prendre $f(x) = 0$ ailleurs.

  + Quelle est la probabilité de recevoir plus de 5 mm?

    *Réponse.* $prob(X > 5) = 1 - F(5) = e^(-5 lambda)$. On obtient le même
    résultat en intégrant la densité $f(x)$ de 5 à $oo$. Pour $lambda = 1/10$,
    cette probabilité vaut environ $0.61$.

  // slides/Module_02/02_masse_densite.typ · pages 39
  + Sachant qu'il est tombé au moins $5$ mm de pluie, quelle est la probabilité
    que la quantité reçue soit strictement comprise entre $10$ et $15$ mm?

    *Réponse.* L'événement ${10 < X < 15}$ est inclus dans ${X >= 5}$.
    Comme $X$ est continue, $prob(X >= 5) = 1 - F\(5\)$.
    $
      prob(10 < X < 15 mid(|) X >= 5)
        &= frac(prob({10 < X < 15} inter {X >= 5}), prob(X >= 5)) \
        &= frac(prob(10 < X < 15), prob(X >= 5)) \
        &= frac(F\(15\) - F\(10\), 1 - F\(5\)) \
        &= frac(e^(-10 lambda) - e^(-15 lambda), e^(-5 lambda)) \
        &= e^(-5 lambda) - e^(-10 lambda).
    $
    Pour $lambda = 1/10$, cette probabilité vaut environ $0.239$.
    Elle est égale à $prob(5 < X < 10)$, ce qui illustre l'absence de
    mémoire de la loi exponentielle.
]

== Espérance et variance d'une variable aléatoire

// slides/Module_02/03_moments.typ · pages 42
=== Mesures de position et de dispersion

La loi d'une variable aléatoire permet de calculer les probabilités des
événements qui la concernent. Pour interpréter un modèle ou comparer
plusieurs situations, on résume souvent cette loi par les caractéristiques
qui répondent à la question étudiée.

L'espérance donne la position moyenne. La variance et l'écart-type
mesurent la dispersion. La forme décrit notamment la symétrie ou
l'asymétrie de la distribution.

Deux stations météo peuvent recevoir la même quantité moyenne de pluie par
mois, avec des écarts-types différents. La comparaison des écarts-types
indique où les quantités mensuelles varient le plus autour de leur
moyenne. Pour évaluer le risque d'un mois trop sec, on s'intéresse à la
probabilité de recevoir moins qu'un seuil fixé.

// slides/Module_02/03_moments.typ · pages 43
#definition(title: [Espérance])[
  L'*espérance* d'une variable aléatoire $X$ est sa moyenne théorique,
  calculée à partir de sa loi. On la note $mu = expect(X)$.

  - *Variable discrète.* Soit $D$ un ensemble fini ou dénombrable dans
    lequel $X$ prend ses valeurs avec probabilité $1$. On multiplie
    chaque valeur $x$ de $D$ par sa probabilité, puis on additionne les
    produits.
    $ expect(X) = sum_(x in D) x p\(x\), quad "avec" p\(x\) = prob(X = x). $

  - *Variable à densité.* Si $X$ a une densité $f$, on intègre le
    produit $x f\(x\)$ sur $bb(R)$.
    $ expect(X) = integral_(-oo)^oo x f\(x\) thin d x. $

  L'espérance est finie si et seulement si $expect(abs(X)) < oo$.
  Pour vérifier cette condition, on remplace le facteur $x$ par $abs(x)$
  dans la somme ou l'intégrale correspondant à la loi de $X$.
] <definition-module-02-32>

// slides/Module_02/03_moments.typ · pages 44
#example(title: [Espérance du résultat d'un lancer de dé], breakable: false)[
  Soit $X$ le numéro obtenu en lançant un dé équilibré à six faces.
  Quelle est l'espérance de $X$?

  *Réponse.* Chacune des six faces a une probabilité de $1/6$. On obtient
  $
    expect(X) = sum_(x=1)^6 x times 1/6
      = (1 + 2 + 3 + 4 + 5 + 6)/6
      = 3.5.
  $
  Cette moyenne théorique se situe entre les numéros $3$ et $4$.
]

Lorsqu'on répète une expérience de façon indépendante dans les mêmes
conditions, on note $overline(X)_n$ la moyenne des $n$ premiers résultats.
Avec probabilité $1$, cette moyenne converge vers l'espérance $mu$,
supposée finie, lorsque $n$ tend vers l'infini. Pour le dé équilibré,
cette limite vaut $3.5$.

Pour un nombre fini $n$ de lancers, obtenir une moyenne exactement égale
à $3.5$ exige que la somme des résultats vaille $3.5 n$. Comme cette
somme est entière, l'égalité est impossible si $n$ est impair. Si $n$
est pair, elle est possible, par exemple avec $n/2$ résultats égaux à
$3$ et $n/2$ résultats égaux à $4$.

Si $X$ a une densité, la moyenne $overline(X)_n$ des $n$ observations
indépendantes possède elle aussi une densité. Pour tout entier $n >= 1$,
la probabilité de tomber exactement sur l'espérance est donc nulle,
$prob(overline(X)_n = mu) = 0$. Pour toute marge $epsilon > 0$, la
probabilité que la moyenne soit à moins de $epsilon$ de $mu$ tend
vers $1$ quand $n$ tend vers l'infini.

// slides/Module_02/03_moments.typ · pages 45
#theorem(title: [Loi des grands nombres])[
  Soient $X_1, X_2, dots.h$ des variables aléatoires indépendantes, de
  même loi et d'espérance finie $mu$. Avec probabilité $1$, leur moyenne
  converge vers $mu$.
  $ lim_(n arrow.r oo) 1/n sum_(i=1)^n X_i = mu. $
]

#example(title: [Obtenir une moyenne égale à l'espérance])[
  On lance deux fois un dé équilibré, de façon indépendante. Quelle est
  la probabilité que la moyenne des deux résultats soit égale à $3.5$?

  *Réponse.* La moyenne vaut $3.5$ si la somme vaut $7$. Pour chaque
  premier résultat $i in {1, 2, 3, 4, 5, 6}$, le second doit valoir
  $7 - i$. Il y a donc six couples favorables parmi les $36$ couples
  équiprobables, d'où une probabilité de $6/36 = 1/6$.
]

// slides/Module_02/03_moments.typ · pages 46–47
#example(title: [Quantité moyenne de pluie], breakable: true)[
  La quantité de pluie reçue en un mois, $X$, a pour densité
  $f\(x\) = lambda e^(-lambda x)$ pour $x > 0$ et $0$ ailleurs, avec
  $lambda > 0$. Quelle est la quantité moyenne de pluie?

  *Réponse.* Par intégration par parties,
  $
    expect(X) &= integral_0^oo x lambda e^(-lambda x) thin d x \
              &= [-x e^(-lambda x)]_0^oo + integral_0^oo e^(-lambda x) thin d x \
              &= 1/lambda.
  $
  Le produit $x e^(-lambda x)$ s'annule en $0$ et tend vers $0$ quand
  $x$ tend vers $+oo$. Pour $lambda = 1/10$, la quantité moyenne reçue
  est de $10$ mm.
]

// slides/Module_02/03_moments.typ · pages 51
#definition(title: [Variance])[
  Soit $X$ une variable aléatoire telle que $expect(X^2) < oo$. Sa
  *variance* est la moyenne théorique des carrés des écarts à son
  espérance $mu = expect(X)$.
  $ Var(X) = V\(X\) = expect((X - mu)^2). $

  - *Variable discrète.* Soit $D$ un ensemble fini ou dénombrable dans
    lequel $X$ prend ses valeurs avec probabilité $1$, et soit $p$ sa
    fonction de masse.
    $ Var(X) = sum_(x in D) (x - mu)^2 p\(x\). $

  - *Variable à densité.* Si $X$ a une densité $f$,
    $ Var(X) = integral_(-oo)^oo (x - mu)^2 f\(x\) thin d x. $

  La variance s'exprime dans l'unité de $X$ élevée au carré.
] <definition-module-02-40>

#definition(title: [Écart-type])[
  L'*écart-type* de $X$, noté $sigma$, est la racine carrée de sa
  variance.
  $ sigma = sqrt(Var(X)), quad "d'où" quad Var(X) = sigma^2. $
  Il mesure la dispersion autour de l'espérance dans la même unité que $X$.
]

// slides/Module_02/03_moments.typ · pages 48–50
#example(title: [Même espérance, dispersions différentes], breakable: true)[
  On lance $30$ dés équilibrés et indépendants. La variable $X_1$ donne le
  résultat du premier dé et $X_2$ la moyenne des $30$ résultats. Quelles
  sont leurs espérances et leurs écarts-types?

  *Réponse.* Le résultat de chaque dé a pour espérance $3.5$. Par
  linéarité, l'espérance de la moyenne est aussi $3.5$. Pour le premier
  dé, les six résultats ont la même probabilité, d'où
  $ Var(X_1) = 1/6 sum_(k=1)^6 (k - 3.5)^2 = 35/12. $

  L'indépendance des dés permet d'additionner leurs variances pour
  obtenir celle de la somme. Le passage à la moyenne divise ensuite
  cette variance par $30^2$.
  $ Var(X_2) = frac(30 Var(X_1), 30^2) = frac(Var(X_1), 30) = 35/360. $

  Les écarts-types sont donc d'environ $1.71$ pour $X_1$ et $0.31$ pour
  $X_2$. La moyenne de $30$ dés est plus concentrée autour de $3.5$.

  #figure(
    image(
      "../figures/chapitre-02/dispersion-moyenne-des.svg",
      width: 400pt,
      alt: "Les deux lois sont centrées en 3.5. En haut, le résultat du premier dé a six masses de hauteur 1/6. En bas, les masses de la moyenne de 30 dés sont concentrées près de 3.5. La bande de 3 à 4 contient un tiers de la probabilité en haut et environ 90 pour cent en bas.",
    ),
    caption: [
      Les deux lois sont tracées sur le même axe horizontal. La bande
      colorée couvre l'intervalle $[3, 4]$.
    ],
  )

  #figure(
    table(
      columns: 6,
      align: center,
      table.header([Essai], [$X_1$], [$X_2$], [Essai], [$X_1$], [$X_2$]),
      [1], [2], [3.633], [7], [6], [3.400],
      [2], [6], [3.667], [8], [3], [3.167],
      [3], [6], [3.933], [9], [5], [3.833],
      [4], [4], [3.733], [10], [5], [4.133],
      [5], [5], [3.833], [11], [3], [3.567],
      [6], [5], [3.600], [12], [1], [3.300],
    ),
    kind: table,
    caption: [Douze essais simulés dans R. Les valeurs de $X_2$ sont arrondies au millième.],
  )
]

// slides/Module_02/03_moments.typ · pages 52–53
#example(title: [Variance de la quantité de pluie], breakable: true)[
  Reprenons le modèle de la pluie de densité $f\(x\) = lambda e^(-lambda x)$
  pour $x > 0$ et $0$ ailleurs, avec $lambda > 0$. Quelle est la dispersion
  de la quantité mensuelle de pluie autour de son espérance $mu = 1/lambda$?

  *Réponse.* On calcule l'intégrale qui définit la variance. Pour
  l'intégration par parties, on prend $-e^(-lambda x)$ comme primitive
  de $f\(x\)$ pour $x > 0$.
  $
    Var(X) &= integral_0^oo (x - mu)^2 lambda e^(-lambda x) thin d x \
           &= [-(x - mu)^2 e^(-lambda x)]_0^oo
              + 2/lambda integral_0^oo (x - mu) f\(x\) thin d x.
  $
  Le terme entre crochets vaut $mu^2$. En effet, le produit tend vers
  $0$ à l'infini et vaut $-mu^2$ en $0$. L'intégrale restante est nulle,
  puisque la moyenne des écarts à l'espérance vaut $0$.
  $
    integral_0^oo (x - mu) f\(x\) thin d x
      = integral_0^oo x f\(x\) thin d x - mu integral_0^oo f\(x\) thin d x
      = mu - mu = 0.
  $
  La variance vaut donc $mu^2 = 1/lambda^2$ et l'écart-type vaut
  $1/lambda$. Pour $lambda = 1/10$, on obtient une variance de $100$ mm²
  et un écart-type de $10$ mm, égal à l'espérance. Quand $lambda$ diminue,
  l'écart-type augmente.
]

== Espérance d'une fonction d'une variable aléatoire

// slides/Module_02/03_moments.typ · pages 55
#definition(title: [Espérance d'une transformée], breakable: false)[
  Soit $X$ une variable aléatoire et $H$ une fonction telle que
  $Y = H\(X\)$ soit une variable aléatoire. L'espérance de $Y$ se calcule
  à partir de la loi de $X$ en pondérant les valeurs transformées $H\(x\)$.

  - *Cas discret.* Si $X$ a pour fonction de masse $p$ et prend ses valeurs
    dans un ensemble fini ou dénombrable $D$ avec probabilité $1$,
    $ expect(Y) = expect(H\(X\)) = sum_(x in D) H\(x\) p\(x\). $

  - *Cas à densité.* Si $X$ a pour densité $f$,
    $ expect(Y) = expect(H\(X\)) = integral_(-oo)^oo H\(x\) f\(x\) thin d x. $

  Cette espérance est finie si et seulement si $expect(abs(H\(X\))) < oo$.
  On vérifie cette condition en remplaçant $H\(x\)$ par $abs(H\(x\))$ dans
  la somme ou l'intégrale correspondante.
]

*Cas particuliers*

- *Second moment.* Avec $H\(x\) = x^2$, on obtient
  $ expect(H\(X\)) = expect(X^2). $

- *Variance.* Avec $H\(x\) = (x - mu)^2$ et $mu = expect(X)$, on obtient
  $ expect(H\(X\)) = expect((X - mu)^2) = Var(X). $

// slides/Module_02/03_moments.typ · pages 56
#example(title: [Espérance du carré du résultat d'un dé], breakable: false)[
  Soit $X$ le numéro obtenu lors d'un lancer d'un dé équilibré à six
  faces. On pose $W = X^2$.

  + Quelle est l'espérance de $W$?

    *Réponse.* On élève au carré chacun des six résultats possibles de
    $X$, puis on fait la moyenne de ces carrés. Comme chaque face a une
    probabilité de $1/6$,
    $
      expect(W) = expect(X^2) = 1/6 sum_(x=1)^6 x^2 
                = (1 + 4 + 9 + 16 + 25 + 36)/6 = 91/6 approx 15.17.
    $

  + Que vaut le carré de l'espérance de $X$?

    *Réponse.* On prend l'espérance de $X$, soit $3.5$, puis on élève
    cette valeur au carré.
    $ [expect(X)]^2 = (3.5)^2 = 12.25. $

  La moyenne des carrés et le carré de la moyenne donnent ici deux
  valeurs différentes. Ces deux quantités interviennent dans le calcul
  de la variance.
]

// slides/Module_02/03_moments.typ · pages 57–58
#block(breakable: true)[
  #property(title: [Espérance d'une transformation affine])[
    Soit $X$ une variable aléatoire d'espérance finie. Pour tous réels
    $a$ et $b$,
    $ expect(a X + b) = a expect(X) + b. $
  ]

  #proof[
    Notons $nu$ la loi de $X$. L'écriture
    $integral_(bb(R)) H\(x\) thin d nu\(x\)$ désigne l'espérance de
    $H\(X\)$. Dans le cas discret, il s'agit de la somme pondérée par
    $p\(x\)$. Dans le cas à densité, il s'agit de l'intégrale pondérée
    par $f\(x\)$. La linéarité de l'intégrale donne
    $
      expect(a X + b)
        &= integral_(bb(R)) (a x + b) thin d nu\(x\) \
        &= a integral_(bb(R)) x thin d nu\(x\) + b integral_(bb(R)) 1 thin d nu\(x\) \
        &= a expect(X) + b.
    $
    La dernière égalité utilise le fait que la loi $nu$ a une masse
    totale de $1$.
  ]
]

// slides/Module_02/03_moments.typ · pages 59
#block(breakable: true)[
  #property(title: [Variance et second moment])[
    Soit $X$ une variable aléatoire de second moment fini, alors
    $ Var(X) = expect(X^2) - [expect(X)]^2. $
  ]

  #proof[
    Posons $mu = expect(X)$. On développe le carré dans la définition de
    la variance et on applique la linéarité de l'espérance.
    $
      Var(X) &= expect((X - mu)^2) = expect(X^2 - 2 mu X + mu^2) \
             &= expect(X^2) - 2 mu expect(X) + mu^2 \
             &= expect(X^2) - mu^2.
    $
  ]
]

// slides/Module_02/03_moments.typ · pages 60
#block(breakable: true)[
  #property(title: [Variance d'une transformation affine])[
    Soit $X$ une variable aléatoire de second moment fini. Pour tous
    réels $a$ et $b$,
    $ Var(a X + b) = a^2 Var(X). $
  ]

  #proof[
    Posons $Y = a X + b$ et $mu = expect(X)$. L'espérance de $Y$ vaut
    $a mu + b$. L'écart de $Y$ à son espérance est donc
    $ Y - expect(Y) = (a X + b) - (a mu + b) = a (X - mu). $
    La définition de la variance et la linéarité de l'espérance donnent
    $
      Var(Y) &= expect((Y - expect(Y))^2) \
             &= expect(a^2 (X - mu)^2) \
             &= a^2 expect((X - mu)^2) = a^2 Var(X).
    $
  ]
]

#example(title: [Variance du résultat d'un lancer de dé])[
  Soit $X$ le résultat d'un lancer de dé équilibré à six faces. Quelle
  est la variance de $X$?

  *Réponse.* Chaque face a une probabilité de $1/6$. L'espérance du
  résultat est
  $ expect(X) = (1 + 2 + 3 + 4 + 5 + 6)/6 = 21/6 = 7/2. $

  Le moment d'ordre $2$ est la moyenne des carrés des six résultats.
  $
    expect(X^2) = 1/6 sum_(x=1)^6 x^2
                = (1^2 + 2^2 + 3^2 + 4^2 + 5^2 + 6^2)/6 
                = 91/6.
  $

  La variance s'obtient en soustrayant le carré de l'espérance du moment
  d'ordre $2$.
  $
    Var(X) = expect(X^2) - [expect(X)]^2 = 91/6 - (7/2)^2 = 35/12 approx 2.92.
  $
]

#example(title: [Transformation affine du résultat d'un dé])[
  On reprend le résultat $X$ du dé et on calcule le score $Y = 2 X + 3$.

  + Quelle est l'espérance de $Y$?

    *Réponse.* $expect(Y) = 2 expect(X) + 3 = 2 times 3.5 + 3 = 10$.

  + Quelle est la variance de $Y$?

    *Réponse.* Multiplier $X$ par $2$ quadruple sa variance. Ajouter $3$
    décale à la fois les valeurs et leur moyenne du même montant.
    $ Var(Y) = 2^2 Var(X) = 4 times 35/12 = 35/3 approx 11.67. $
]

// slides/Module_02/03_moments.typ · pages 61
#example(title: [Revenus d'un barrage], breakable: false)[
  Soit $X$ la quantité de pluie reçue en un mois, en millimètres.
  On reprend le modèle exponentiel de paramètre $lambda > 0$.
  $ expect(X) = 1/lambda, quad Var(X) = 1/lambda^2. $
  Le revenu mensuel du barrage est modélisé par $R = 10 + 3 X$.
  Une unité de $R$ représente $100 thin 000$ dollars.

  + Quel est le revenu moyen du barrage?

    *Réponse.* L'espérance de la transformation affine est
    $ expect(R) = 10 + 3 expect(X) = 10 + 3/lambda. $
    Pour $lambda = 1/10$, le revenu moyen vaut $40$ unités, soit
    $40 times 100 thin 000 = 4 thin 000 thin 000$ dollars.

  + Quel est l'écart-type du revenu?

    *Réponse.* La variance de $R$ est $3^2$ fois celle de $X$.
    $
      Var(R) = 3^2 Var(X) = 9/lambda^2,
      quad sigma_R = sqrt(Var(R)) = 3/lambda.
    $
    Pour $lambda = 1/10$, l'écart-type vaut $30$ unités, soit
    $30 times 100 thin 000 = 3 thin 000 thin 000$ dollars.
]
