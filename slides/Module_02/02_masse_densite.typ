#import "../theme.typ": divider
#import "diapositives.typ": page, prob, question, schema, tableau

#let contenu(corriges: false) = [
  #divider[Variables aléatoires discrètes]

  #page([Définitions · Variable discrète et fonction de masse])[
    Une variable aléatoire $X$ est *discrète* s'il existe un ensemble
    $D subset.eq bb(R)$ fini ou dénombrable tel que $prob(X in D) = 1$.

    Sa *fonction de masse* donne la probabilité de chaque valeur.
    $
      p_X : bb(R) arrow.r [0, 1], quad p_X\(x\) = prob(X = x),
      quad sum_(d in D) p_X\(d\) = 1.
    $

    La masse est nulle en dehors de $D$. Pour obtenir la fonction de
    répartition, on cumule les masses jusqu'au seuil.
    $ F_X\(x\) = sum_(d in D, d <= x) p_X\(d\). $
  ]

  #page([Propriété · Caractérisation d'une fonction de masse])[
    Soit $D subset.eq bb(R)$ fini ou dénombrable et $p : bb(R) arrow.r bb(R)$
    une fonction nulle hors de $D$. Elle est la fonction de masse d'une
    variable discrète si et seulement si
    $
      p(d) >= 0 quad "pour tout" d in D,
      quad "et" quad sum_(d in D) p(d) = 1.
    $

    Ces deux conditions impliquent que chaque masse est au plus 1.
  ]

  #question(corriges, [Lois du résultat et du gain au dé])[
    On lance un dé équilibré à six faces. Le numéro obtenu est $X$.
    Le gain $Y$ vaut $-1$ dollar pour les faces 1, 2 et 3 et $1$ dollar
    pour les faces 4, 5 et 6.

    Donnez les fonctions de masse $p_X$ et $p_Y$.
  ][
    Chaque résultat $X$ provient d'une seule face, alors que chaque gain
    $Y$ correspond à trois faces.
    $
      p_X\(x\) = cases(1/6 & "si " x in {1, 2, 3, 4, 5, 6}, 0 & "sinon"),
    $
    $
      p_Y\(y\) = cases(1/2 & "si " y in {-1, 1}, 0 & "sinon").
    $
    Les masses totalisent 1 dans les deux cas.
  ]

  #question(corriges, [Loi d'un score au dé · Fonction de masse])[
    On lance un dé équilibré. Le score $W$ vaut 10 pour une face paire,
    20 pour la face 3 ou 5 et 30 pour la face 1.

    Déterminez $p_W$. Regroupez les faces qui donnent le même score.
  ][
    #tableau(
      columns: 3,
      table.header([Score $w$], [Faces], [$p_W\(w\)$]),
      [10], [2, 4 et 6], [$3/6 = 1/2$],
      [20], [3 et 5], [$2/6 = 1/3$],
      [30], [1], [$1/6$],
    )

    La masse est nulle à toute autre valeur. La somme des trois masses
    est $1/2 + 1/3 + 1/6 = 1$.
  ]

  #question(corriges, [Loi d'un score au dé · Fonction de répartition], espace: 112pt)[
    #grid(
      columns: (1.25fr, 1fr),
      column-gutter: 22pt,
      align: horizon,
      [
        Le score $W$ prend les valeurs 10, 20 et 30 avec les masses
        respectives $1/2$, $1/3$ et $1/6$.

        Déterminez $F_W\(w\)$ et tracez-la dans le repère.
        Indiquez la hauteur de ses sauts.
      ],
      schema("repere-repartition", "Repère à compléter, gradué verticalement en 0, 1/2 et 1."),
    )
  ][
    $
      F_W\(w\) = cases(
        0 & "si " w < 10,
        1/2 & "si " 10 <= w < 20,
        5/6 & "si " 20 <= w < 30,
        1 & "si " w >= 30,
      ).
    $
    #schema("masse-repartition-score-de",
      "Les trois tiges de masses 1/2, 1/3 et 1/6 correspondent aux trois sauts de la fonction de répartition.",
      largeur: 520pt,
    )
  ]

  #divider[Variables aléatoires continues]

  #page([Définition · Variable aléatoire à densité])[
    Soit $X$ de fonction de répartition $F_X$. On dit que $X$ est
    *à densité* s'il existe une fonction $f_X$, intégrable et non
    négative sur $bb(R)$, vérifiant pour tout réel $x$
    $ F_X\(x\) = integral_(-oo)^x f_X\(t\) thin dif t. $

    La fonction $f_X$ est la densité de $X$. Son aire totale vaut 1 et
    $F_X$ est continue.

    En tout point où $f_X$ est continue, $F_X$ est dérivable et
    $F_X^prime\(x\) = f_X\(x\)$. Cette égalité vaut presque partout.
  ]

  #page([Propriété · Probabilités et aires sous la densité])[
    Soit $X$ de densité $f_X$ et soient $a < b$ deux réels.
    $
      prob(X <= b) = F_X\(b\) = integral_(-oo)^b f_X\(t\) thin dif t,
      quad prob(a < X <= b) = integral_a^b f_X\(t\) thin dif t.
    $

    #schema("aires-sous-la-densite",
      "La zone bleue de gauche donne l'aire sous la densité jusqu'à b. À droite, elle donne l'aire entre a et b.",
      largeur: 580pt,
    )

    Comme $prob(X=c)=0$ pour tout $c$, les bornes ne changent pas l'aire.
  ]

  #page([Propriété · Caractérisation d'une densité])[
    Une fonction intégrable $f : bb(R) arrow.r bb(R)$ et non négative
    est une densité de probabilité si et seulement si
    $ integral_(-oo)^oo f(x) thin dif x = 1. $

    Par exemple, $f(x)=2x$ sur $[0,1]$ et $f(x)=0$ ailleurs définit une densité.
    $ integral_0^1 2x thin dif x = 1, quad f(3/4) = 3/2. $
    La hauteur au point $3/4$ dépasse 1, alors que les probabilités se
    lisent comme des aires.
  ]

  #question(corriges, [Construction d'une densité par morceaux], espace: 128pt)[
    Une variable continue $X$ prend ses valeurs dans $[0,20]$. Dans
    chacune des moitiés $[0,10[$ et $[10,20]$, la probabilité d'un
    sous-intervalle ne dépend que de sa longueur. À longueur égale,
    un sous-intervalle de la seconde moitié est deux fois plus probable.

    Déterminez la densité $f_X$.
  ][
    La densité est constante sur chaque moitié. Si la première hauteur
    vaut $h$, la seconde vaut $2h$.
    $ 10h + 10(2h) = 1, quad h = 1/30. $

    #grid(
      columns: (1fr, 1.3fr),
      column-gutter: 16pt,
      align: horizon,
      [$ f_X\(x\) = cases(
        1/30 & "si " 0 <= x < 10,
        1/15 & "si " 10 <= x <= 20,
        0 & "ailleurs",
      ). $],
      schema("densite-par-morceaux",
        "Les deux rectangles de largeur 10 ont des hauteurs 1/30 et 1/15 et des aires 1/3 et 2/3.",
      ),
    )
  ]

  #question(corriges, [Densité par morceaux · Fonction de répartition])[
    La densité vaut $1/30$ sur $[0,10[$, $1/15$ sur $[10,20]$ et 0 ailleurs.

    Calculez $F_X\(x\)$ pour chaque intervalle. Tracez la fonction de
    répartition et indiquez sa valeur en 10.
  ][
    $
      F_X\(x\) = cases(
        0 & "si " x < 0,
        x/30 & "si " 0 <= x < 10,
        1/3 + (x-10)/15 & "si " 10 <= x <= 20,
        1 & "si " x > 20,
      ).
    $
    #schema("repartition-par-morceaux",
      "L'aire cumulée jusqu'à x entre 10 et 20 comprend tout le premier rectangle. La courbe atteint 1/3 en 10 et 1 en 20.",
      largeur: 570pt,
    )
  ]

  #question(corriges, [Densité par morceaux · Probabilité sur un intervalle])[
    Avec la même densité, calculez $prob(5 < X < 12)$ en décomposant
    l'aire en deux rectangles. Retrouvez le résultat à l'aide de $F_X$.
  ][
    $
      prob(5 < X < 12) &= 5 times 1/30 + 2 times 1/15 = 3/10, \
      F_X\(12\) - F_X\(5\) &= (1/3 + 2/15) - 5/30 = 3/10.
    $
    #schema("aire-densite-par-morceaux",
      "L'aire recherchée est composée du rectangle de 5 à 10 et de celui de 10 à 12.",
      largeur: 475pt,
    )
  ]

  #question(corriges, [Densité et probabilité de dépassement pour la pluie])[
    La quantité mensuelle de pluie $X$ vérifie $F_X\(x\) = 1 - e^(-lambda x)$
    pour $x >= 0$, avec $lambda > 0$, et $F_X\(x\) = 0$ ailleurs.

    + Déterminez la densité de $X$.
    + Calculez $prob(X > 5)$ avec $F_X$, puis avec la densité.
  ][
    + En dérivant sur $]0,+oo[$, on obtient $f_X\(x\) = lambda e^(-lambda x)$
      pour $x>0$. On peut prendre $f_X\(x\)=0$ pour $x<=0$.
    + La probabilité cherchée vaut
      $
        prob(X > 5) = 1 - F_X\(5\) = e^(-5 lambda)
          = integral_5^oo lambda e^(-lambda x) thin dif x.
      $
      Pour $lambda = 1/10$, cela donne environ $0.607$.
  ]

  #question(corriges, [Modèle de la pluie · Conditionnement])[
    Dans le même modèle, il est tombé au moins 5 mm de pluie.
    Quelle est la probabilité que la quantité reçue soit strictement
    comprise entre 10 et 15 mm ?
  ][
    L'événement ${10 < X < 15}$ est inclus dans ${X >= 5}$. Les bornes
    ont une probabilité nulle.
    $
      prob(10 < X < 15 divides X >= 5)
        &= frac(F_X\(15\) - F_X\(10\), 1 - F_X\(5\)) \
        &= frac(e^(-10 lambda) - e^(-15 lambda), e^(-5 lambda)) \
        &= e^(-5 lambda) - e^(-10 lambda).
    $
    Pour $lambda = 1/10$, le résultat vaut environ $0.239$.
    C'est aussi $prob(5 < X < 10)$.
  ]
]
