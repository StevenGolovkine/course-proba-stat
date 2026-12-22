#import "../theme.typ": divider
#import "diapositives.typ": page, question, schema, prob

#let contenu(corriges: false) = [
  #divider[Probabilités conditionnelles]

  #page([Définition · Probabilité conditionnelle])[
    Soient $A$ et $B$ deux événements de $cal(U)$ tels que $prob(B) > 0$.
    La *probabilité de $A$ sachant que $B$ s'est réalisé* est
    $ prob(A divides B) = frac(prob(A inter B), prob(B)). $

    #schema("probabilite-conditionnelle",
      "B est l'univers de référence, en bleu clair. Son intersection avec A est en bleu foncé.",
      largeur: 270pt,
    )
  ]

  #page([Propriété · Axiomes après conditionnement])[
    Si $B$ est fixé et $prob(B) > 0$, alors $prob(dot.c divides B)$
    satisfait chacun des axiomes d'une probabilité.

    - Pour tout $A$, $0 <= prob(A divides B) <= 1$.
    - $prob(cal(U) divides B) = prob(B divides B) = 1$.
    - Pour toute suite d'événements mutuellement exclusifs $A_i$,
      $ prob(union.big_(i=1)^oo A_i divides B) = sum_(i=1)^oo prob(A_i divides B). $

    En effet, les intersections $A_i inter B$ sont elles aussi deux à deux disjointes.
  ]

  #page([Propriété · Règle de multiplication des probabilités])[
    Soient $A$ et $B$ deux événements.

    Si $prob(B)>0$, alors
    $ prob(A inter B) = prob(A divides B) prob(B). $

    Si $prob(A)>0$, on peut également écrire
    $ prob(A inter B) = prob(B divides A) prob(A). $

    Dans un arbre, on multiplie les probabilités des branches d'un même chemin.
  ]

  #question(corriges, [Restreindre l'univers], espace: 156pt)[
    #grid(
      columns: (1.25fr, 1fr),
      column-gutter: 18pt,
      align: horizon,
      [Lisez le diagramme. Calculez $prob(A)$, puis $prob(A divides B)$.
      Quelles régions appartiennent à l'univers de référence après le conditionnement ?],
      schema("restreindre-univers",
        "Les régions valent 0.10 pour A seul, 0.20 pour l'intersection, 0.30 pour B seul et 0.40 hors de l'union.",
        largeur: 230pt,
      ),
    )
  ][
    Avant de conditionner, $prob(A) = 0.10 + 0.20 = 0.30$.
    Une fois dans $B$, on conserve les régions de probabilités $0.20$ et
    $0.30$. Seule l'intersection est favorable à $A$, ce qui donne
    $ prob(A divides B) = frac(0.20, 0.20 + 0.30) = 0.40. $
  ]

  #question(corriges, [Retour sur les lunettes et le portable])[
    Avec les notations précédentes, on vous donne $prob(L inter S) = 0.45$,
    $prob(L inter O) = 0.35$, $prob(S) = 0.75$ et $prob(L) = 0.55$.

    + Sachant que la personne est satisfaite, quelle est la probabilité
      qu'elle porte des lunettes ?
    + Sachant qu'elle porte des lunettes, quelle est la probabilité
      qu'elle possède un portable ?
  ][
    + En prenant $S$ comme événement de référence, on obtient
      $ prob(L divides S) = frac(prob(L inter S), prob(S)) = frac(0.45, 0.75) = 0.60. $
    + En prenant $L$ comme événement de référence, on obtient
      $ prob(O divides L) = frac(prob(L inter O), prob(L)) = frac(0.35, 0.55) approx 0.636. $
  ]

  #question(corriges, [Pièces électroniques et usines])[
    Une entreprise reçoit 70 % de ses pièces de l'usine A et le reste de B.
    Au total, 25 % sont défectueuses et 10 % proviennent de A et sont défectueuses.
    Soit $D$ l'événement « la pièce est défectueuse ».

    + Sachant qu'elle provient de A, quelle est la probabilité qu'elle soit défectueuse ?
    + Sachant qu'elle est défectueuse, quelle est la probabilité qu'elle provienne de B ?
  ][
    #grid(
      columns: (1.35fr, 1fr),
      column-gutter: 24pt,
      align: horizon,
      [
        + $prob(D divides A) = frac(0.10, 0.70) = 1/7$.
        + $prob(B inter D) = 0.25 - 0.10 = 0.15$, donc
          $prob(B divides D) = frac(0.15, 0.25) = 0.60$.
      ],
      schema("pieces-usines",
        "Le diagramme de la partition A et B place 0.10 et 0.15 dans D, et 0.60 et 0.15 hors de D.",
      ),
    )
  ]

  #page([Propriétés · Conditionnement dans trois cas particuliers])[
    Soient $A$, $B$ deux événements et $prob(B) > 0$.

    #grid(
      columns: (1fr, 1fr, 1fr),
      column-gutter: 16pt,
      row-gutter: 12pt,
      [
        *Si $B subset.eq A$*
        $ prob(A divides B) = 1. $
      ],
      [
        *Si $A subset.eq B$*
        $ prob(A divides B) = frac(prob(A), prob(B)) >= prob(A). $
      ],
      [
        *Si $A inter B = emptyset$*
        $ prob(A divides B) = 0. $
      ],
      schema("conditionnement-b-inclus-a", "B entièrement inclus dans A."),
      schema("conditionnement-a-inclus-b", "A entièrement inclus dans B."),
      schema("conditionnement-evenements-disjoints", "A et B sont séparés."),
    )
  ]

  #divider[Indépendance]

  #page([Définition · Indépendance de deux événements])[
    Deux événements $A$ et $B$ sont *indépendants*, ce qu'on note $A perp B$,
    si et seulement si
    $ prob(A inter B) = prob(A) prob(B). $

    *Lien avec le conditionnement.*

    - Si $prob(B)>0$, l'indépendance équivaut à $prob(A divides B)=prob(A)$.
    - Si $prob(A)>0$, elle équivaut à $prob(B divides A)=prob(B)$.
  ]

  #question(corriges, [Un dé et une pièce])[
    On lance un dé et une pièce, tous deux équilibrés, dans des conditions où
    les douze couples d'issues sont équiprobables. Les événements « obtenir
    6 au dé » ($A$) et « obtenir face » ($B$) sont-ils indépendants ?
  ][
    Le couple $(6, "face")$ est une des douze issues, donc $prob(A inter B)=1/12$.
    Les probabilités marginales valent $prob(A)=1/6$ et $prob(B)=1/2$.

    Leur produit vaut $1/12$. Ainsi $A$ et $B$ sont indépendants.
  ]

  #page([Propriétés · Disjonction, inclusion et indépendance])[
    - Si $A$ et $B$ sont disjoints et de probabilités strictement positives,
      alors ils sont dépendants.
    - Si $A subset.eq B$, $prob(A)>0$ et $prob(B)<1$, alors ils sont dépendants.

    #schema("independance-disjonction-inclusion",
      "À gauche, A et B sont disjoints. À droite, A est inclus dans B.",
      largeur: 66%,
    )

    Comparez $prob(A inter B)$ et $prob(A)prob(B)$ dans les deux figures.
  ]

  #question(corriges, [Tester l'indépendance dans un diagramme], espace: 156pt)[
    #grid(
      columns: (1.25fr, 1fr),
      column-gutter: 18pt,
      align: horizon,
      [Les événements $A$ et $B$ du diagramme sont-ils indépendants ?
      Calculez les deux termes de l'égalité à vérifier.],
      schema("independance",
        "Les probabilités valent 0.09 dans A seul, 0.21 à l'intersection, 0.49 dans B seul et 0.21 hors de l'union.",
        largeur: 230pt,
      ),
    )
  ][
    La région commune donne $prob(A inter B)=0.21$.
    $
      prob(A) &= 0.09 + 0.21 = 0.30, \
      prob(B) &= 0.49 + 0.21 = 0.70.
    $
    Comme $0.30 times 0.70 = 0.21$, les événements sont indépendants.
  ]

  #page([Définition · Indépendance mutuelle])[
    Les événements $A_1, dots.h, A_k$ sont mutuellement indépendants
    si, pour tout $m$ de $2$ à $k$ et tous les indices
    $1 <= i_1 < dots.h.c < i_m <= k$,
    $ prob(inter.big_(j=1)^m A_(i_j)) = product_(j=1)^m prob(A_(i_j)). $

    Pour trois événements, on doit vérifier les trois intersections de deux
    événements, puis $prob(A inter B inter C) = prob(A)prob(B)prob(C)$.
  ]

  #question(corriges, [Indépendance deux à deux], espace: 150pt)[
    #grid(
      columns: (1.25fr, 1fr),
      column-gutter: 18pt,
      align: horizon,
      [Les événements $A$, $B$ et $C$ sont-ils indépendants deux à deux ?
      Sont-ils mutuellement indépendants ?],
      schema("independance-deux-a-deux",
        "Les régions à un seul événement et l'intersection triple valent 0.25 chacune. Toutes les autres régions valent 0.",
        largeur: 215pt,
      ),
    )
  ][
    Chaque événement a une probabilité de $0.50$. Chaque paire a une
    intersection de probabilité $0.25 = 0.50 times 0.50$. Les événements
    sont donc indépendants deux à deux.

    Or $prob(A inter B inter C) = 0.25$ et
    $prob(A)prob(B)prob(C) = 0.50^3 = 0.125$.
    L'indépendance mutuelle échoue.
  ]
]
