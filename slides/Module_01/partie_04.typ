#import "../theme.typ": divider
#import "diapositives.typ": page, question, schema, prob

#let contenu(corriges: false) = [
  #divider[Partitions, probabilités totales et théorème de Bayes]

  #page([Définition · Partition de l'espace échantillonnal])[
    Une famille $B_1, dots.h, B_k$ d'événements forme une *partition* de
    $cal(U)$ si elle satisfait deux conditions.

    + Les événements sont disjoints deux à deux, c'est-à-dire
      $B_i inter B_j = emptyset$ pour $1 <= i < j <= k$.
    + Leur union couvre tout l'espace, soit $union.big_(i=1)^k B_i = cal(U)$.

    Chaque issue appartient alors à un seul $B_i$.
  ]

  #page([Théorème · Décomposition selon une partition])[
    Soient $B_1, dots.h, B_k$ une partition de $cal(U)$ et $A$ un événement.
    Les morceaux $A inter B_i$ sont deux à deux disjoints et
    $ A = union.big_(i=1)^k (A inter B_i). $

    L'additivité donne
    $ prob(A) = sum_(i=1)^k prob(A inter B_i). $
  ]

  #question(corriges, [Découper un événement selon une partition], espace: 145pt)[
    #grid(
      columns: (1fr, 1.35fr),
      column-gutter: 20pt,
      align: horizon,
      [Décomposez l'événement $A$ dessiné en violet selon les bandes
      $B_1, dots.h, B_5$. Quelles probabilités faut-il additionner ?],
      schema("decomposition-partition",
        "Le rectangle est divisé en cinq bandes. L'ovale A traverse seulement B2, B3 et B4.",
        largeur: 330pt,
      ),
    )
  ][
    Les intersections avec $B_1$ et $B_5$ sont vides. Les trois autres
    morceaux sont disjoints et leurs probabilités s'additionnent.
    $
      A &= (A inter B_2) union (A inter B_3) union (A inter B_4), \
      prob(A) &= prob(A inter B_2) + prob(A inter B_3) + prob(A inter B_4).
    $
  ]

  #page([Théorème · Loi des probabilités totales])[
    Soit $B_1, dots.h, B_k$ une partition de $cal(U)$ telle que
    $prob(B_i) > 0$ pour tout $i$. Pour tout événement $A$,
    $ prob(A) = sum_(i=1)^k prob(B_i) prob(A divides B_i). $

    Pour la partition $B,B^c$, avec $0 < prob(B) < 1$, la somme se réduit à
    $ prob(A) = prob(B)prob(A divides B) + prob(B^c)prob(A divides B^c). $
  ]

  #question(corriges, [Humeur et enseignement])[
    Une personne enseigne bien 90 % du temps lorsqu'elle est de bonne humeur
    et 20 % du temps autrement. Elle est de bonne humeur 75 % du temps.
    Notons $H$ l'événement « être de bonne humeur » et $E$ l'événement « bien enseigner ».

    + Quelle est la probabilité qu'elle soit de mauvaise humeur et enseigne mal ?
    + Quelle est la probabilité qu'elle enseigne bien ?
  ][
    + On multiplie le poids de $H^c$ par la probabilité d'enseigner mal
      une fois dans ce cas, ce qui donne
      $ prob(H^c inter E^c) = 0.25 times (1 - 0.20) = 0.20. $
    + La partition formée de $H$ et de $H^c$ donne
      $ prob(E) = 0.75 times 0.90 + 0.25 times 0.20 = 0.725. $
  ]

  #question(corriges, [Durée de vie des viaducs], espace: 145pt)[
    Dans un pays, 50 % des viaducs sont en béton A, 30 % en béton B et
    20 % en d'autres matériaux C. Dans ces catégories, respectivement 90 %,
    80 % et 70 % résistent plus de dix ans sans travaux majeurs. Soit $R$
    l'événement « résister plus de dix ans sans travaux majeurs ».

    + Tracez l'arbre, puis représentez les intersections dans un diagramme de Venn.
    + Calculez $prob(R)$.
  ][
    #grid(
      columns: (1.15fr, 1fr),
      column-gutter: 20pt,
      align: horizon,
      schema("viaducs-arbre",
        "L'arbre distingue trois matériaux. Les branches de R donnent, après multiplication, 0.45, 0.24 et 0.14.",
        largeur: 335pt,
      ),
      schema("viaducs-venn",
        "L'ovale R recoupe les trois bandes de matériaux. Les régions de R valent 0.45, 0.24 et 0.14.",
        largeur: 305pt,
      ),
    )

    Sur la branche $A$, on calcule #box[$prob(A inter R) = 0.50 times 0.90 = 0.45$].
    On additionne les trois feuilles de $R$ pour obtenir
    $ prob(R) = 0.45 + 0.24 + 0.14 = 0.83. $
  ]

  #page([Théorème de Bayes · Inverser le conditionnement])[
    Soient $B_1, dots.h, B_k$ une partition de $cal(U)$ avec $prob(B_i)>0$
    pour tout $i$ et $A$ un événement tel que $prob(A)>0$.
    Pour chaque $j in {1, dots.h, k}$,
    $
      prob(B_j divides A)
        = frac(prob(A inter B_j), prob(A))
        = frac(prob(A divides B_j) prob(B_j),
          sum_(i=1)^k prob(A divides B_i) prob(B_i)).
    $

    La règle de multiplication donne le numérateur. La loi des probabilités
    totales donne le dénominateur.
  ]

  #question(corriges, [Bonne humeur après un cours réussi])[
    La personne est de bonne humeur 75 % du temps. Elle enseigne bien 90 %
    du temps si elle est de bonne humeur et 20 % du temps autrement.

    Quelle est la probabilité qu'elle soit de bonne humeur sachant qu'elle enseigne bien ?
    Comparez cette probabilité à 75 %.
  ][
    Le théorème de Bayes permet de conditionner sur l'événement observé $E$.
    $
      prob(H divides E) =
        frac(0.75 times 0.90, 0.75 times 0.90 + 0.25 times 0.20)
        = frac(0.675, 0.725) = 27/29 approx 0.931.
    $
    La connaissance d'un cours réussi fait passer de 75 % à environ 93 %
    la probabilité que la personne soit de bonne humeur.
  ]

  #question(corriges, [Matériau d'un viaduc])[
    Reprenez la répartition des matériaux et les durées de vie du
    premier exemple sur les viaducs.

    + Sachant qu'un viaduc a résisté plus de dix ans sans travaux majeurs,
      quelle est la probabilité qu'il soit en béton B ?
    + Et si l'on sait qu'il n'a pas résisté plus de dix ans sans travaux majeurs ?
  ][
    + En conditionnant sur $R$, on obtient
      $
        prob(B divides R) = frac(prob(B inter R), prob(R))
          = frac(0.30 times 0.80, 0.83) = 24/83 approx 0.289.
      $
    + En conditionnant sur $R^c$, on obtient
      $
        prob(B divides R^c) = frac(prob(B inter R^c), prob(R^c))
          = frac(0.30 times 0.20, 1 - 0.83) = 6/17 approx 0.353.
      $
  ]
]
