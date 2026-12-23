#import "../theme.typ": divider
#import "diapositives.typ": page, prob, question, schema, tableau

#let contenu(corriges: false) = [
  #question(corriges, [Mesurer le résultat d'une expérience])[
    On lance une pièce deux fois. La variable $X$ compte le nombre de piles.

    Donnez la valeur de $X$ pour chacun des couples d'issues
    $(F,F)$, $(F,P)$, $(P,F)$ et $(P,P)$, où $F$ désigne face et $P$ pile.
  ][
    #tableau(
      columns: 5,
      table.header([Issue $e$], [$(F,F)$], [$(F,P)$], [$(P,F)$], [$(P,P)$]),
      [$X(e)$], [0], [1], [1], [2],
    )

    Les deux issues $(F,P)$ et $(P,F)$ donnent la même valeur de $X$.
  ]

  #page([Définitions · Variable aléatoire et ensemble de valeurs])[
    Soit $cal(U)$ l'espace échantillonnal d'une expérience aléatoire.
    Une *variable aléatoire* $X : cal(U) arrow.r bb(R)$ associe un réel
    $X(e)$ à chaque issue $e$.

    Son *ensemble de valeurs* est son image
    $ bb(R)_X = {X(e) mid(|) e in cal(U)}. $

    Pour un réel $x$, l'événement ${X = x}$ désigne l'ensemble des issues
    $e$ telles que $X(e) = x$. Sa probabilité se note $prob(X = x)$.
  ]

  #question(corriges, [Résultat, double et gain d'un lancer de dé], espace: 128pt)[
    Une face $e$ est tirée au hasard parmi les six faces d'un dé équilibré.
    On pose $X(e) = e$, $W(e) = 2e$ et
    $ Y(e) = cases(-1 & "si " e in {1, 2, 3}, 1 & "si " e in {4, 5, 6}). $

    + Donnez les ensembles de valeurs de $X$, $Y$ et $W$.
    + Identifiez l'événement « perdre un dollar » et calculez sa probabilité.
  ][
    #tableau(
      columns: 7,
      table.header([Face $e$], [1], [2], [3], [4], [5], [6]),
      [$X(e)$], [1], [2], [3], [4], [5], [6],
      [$Y(e)$], [$-1$], [$-1$], [$-1$], [1], [1], [1],
      [$W(e)$], [2], [4], [6], [8], [10], [12],
    )

    $ bb(R)_X = {1, 2, 3, 4, 5, 6}, quad bb(R)_Y = {-1, 1}, quad bb(R)_W = {2, 4, 6, 8, 10, 12}. $

    Perdre un dollar correspond aux faces 1, 2 et 3, d'où
    $prob(Y = -1) = 3/6 = 1/2$.
  ]

  #divider[Fonction de répartition]

  #page([Définition · Fonction de répartition])[
    Pour toute variable aléatoire $X$, la *fonction de répartition*
    $F_X : bb(R) arrow.r [0, 1]$ donne la probabilité cumulée au seuil $x$.
    $ F_X\(x\) = prob(X <= x), quad x in bb(R). $

    La valeur au seuil est incluse dans l'événement.
  ]

  #question(corriges, [Fonction de répartition du résultat au dé])[
    Soit $X$ le numéro obtenu au lancer d'un dé équilibré à six faces.

    Calculez $F_X\(3\)$. Identifiez les issues qui appartiennent à
    l'événement ${X <= 3}$.
  ][
    Les issues sont 1, 2 et 3. Elles sont disjointes et chacune a une
    probabilité de $1/6$.
    $ F_X\(3\) = prob(X <= 3) = 1/6 + 1/6 + 1/6 = 1/2. $
  ]

  #question(corriges, [Fonction de répartition du gain au dé], espace: 112pt)[
    #grid(
      columns: (1.25fr, 1fr),
      column-gutter: 22pt,
      align: horizon,
      [
        Le gain $Y$ vaut $-1$ dollar pour les faces 1, 2 et 3 d'un dé
        équilibré, et $1$ dollar pour les faces 4, 5 et 6.

        Donnez $F_Y\(y\)$ et tracez-la dans le repère. Indiquez les valeurs
        aux deux seuils de saut.
      ],
      schema("repere-repartition", "Repère à compléter, gradué verticalement en 0, 1/2 et 1."),
    )
  ][
    Les deux gains correspondent chacun à trois faces équiprobables.
    #grid(
      columns: (1fr, 1.5fr),
      column-gutter: 20pt,
      align: horizon,
      [$ F_Y\(y\) = cases(
        0 & "si " y < -1,
        1/2 & "si " -1 <= y < 1,
        1 & "si " y >= 1,
      ). $],
      schema("repartition-gain-de",
        "Graphe en escalier. Les points pleins indiquent les valeurs 1/2 à -1 et 1 à 1.",
      ),
    )
    Le point plein donne la valeur au seuil. Le point ouvert indique la
    limite à gauche.
  ]

  #page([Propriétés · Calculer avec la fonction de répartition])[
    Soit $X$ de fonction de répartition $F_X$. Pour tous réels $a < b$,
    $
      prob(X > b) &= 1 - F_X\(b\), \
      prob(a < X <= b) &= F_X\(b\) - F_X\(a\).
    $

    La deuxième égalité retire la probabilité déjà cumulée au seuil $a$.
    Elle conserve l'intervalle $]a,b]$.
  ]

  #question(corriges, [Modèle de la pluie · Probabilités cumulées], espace: 138pt)[
    La quantité de pluie mensuelle $X$, en millimètres, a pour fonction de
    répartition
    $ F_X\(x\) = cases(0 & "si " x < 0, 1 - e^(-x/10) & "si " x >= 0). $

    Calculez la probabilité de recevoir au plus 5 mm, puis au plus 15 mm.
  ][
    Pour une quantité maximale de 5 mm, on évalue $F_X$ en 5.
    $ prob(X <= 5) = 1 - e^(-0.5) approx 0.393. $

    Pour une quantité maximale de 15 mm, on évalue $F_X$ en 15.
    $ prob(X <= 15) = 1 - e^(-1.5) approx 0.777. $
  ]

  #question(corriges, [Modèle de la pluie · Dépassement et intervalle], espace: 126pt)[
    Reprenez le modèle $F_X\(x\) = 1 - e^(-x/10)$ pour $x >= 0$.

    + Quelle est la probabilité de recevoir plus de 10 mm ?
    + Quelle est la probabilité de recevoir plus de 5 mm et au plus 10 mm ?
  ][
    $
      prob(X > 10) &= 1 - F_X\(10\) = e^(-1) approx 0.368, \
      prob(5 < X <= 10) &= F_X\(10\) - F_X\(5\)
        = e^(-0.5) - e^(-1) approx 0.239.
    $
    #schema("repartition-pluie",
      "La courbe cumulative indique F(5), F(10) et F(15). Deux crochets montrent les écarts de F(10) à 1 et de F(5) à F(10).",
      largeur: 485pt,
    )
  ]

  #page([Théorème · Caractérisation d'une fonction de répartition])[
    Une fonction $F : bb(R) arrow.r bb(R)$ est la fonction de répartition
    d'une variable aléatoire si et seulement si elle satisfait les conditions suivantes.

    + $0 <= F(x) <= 1$ pour tout réel $x$.
    + $F$ est non décroissante.
    + $lim_(x arrow.r -oo) F(x) = 0$ et $lim_(x arrow.r +oo) F(x) = 1$.
    + $F$ est continue à droite en tout $x$.
      $ lim_(h arrow.r 0^+) F(x+h) = F(x). $
  ]

  #question(corriges, [Pourquoi la continuité à droite compte], type: [À développer], espace: 140pt)[
    Soit $G(x) = 0$ si $x <= 0$ et $G(x) = 1$ si $x > 0$.

    + Cette fonction peut-elle être une fonction de répartition ?
    + Quelle loi obtient-on en changeant uniquement sa valeur en 0 pour 1 ?
  ][
    + $G(0)=0$, tandis que $lim_(h arrow.r 0^+) G(h)=1$.
      La continuité à droite en 0 échoue.
    + Avec $G(0)$ remplacé par 1, on obtient
      $ H(x) = cases(0 & "si " x < 0, 1 & "si " x >= 0). $
      C'est la fonction de répartition de la variable qui vaut 0 avec
      probabilité 1.
  ]

  #page([Propriété · Masse au point de saut])[
    Soit $X$ de fonction de répartition $F_X$. Pour tout réel $c$,
    $ prob(X = c) = F_X\(c\) - lim_(t arrow.r c^-) F_X\(t\). $

    La limite à gauche vaut $prob(X < c)$, alors que $F_X\(c\)$ inclut
    aussi l'événement ${X = c}$.

    En particulier, lorsque $F_X$ est continue en $c$, la probabilité
    en ce point est nulle.
  ]
]
