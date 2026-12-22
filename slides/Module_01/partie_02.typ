#import "../theme.typ": divider
#import "diapositives.typ": page, question, schema, prob

#let contenu(corriges: false) = [
  #divider[Axiomes et calcul des probabilités]

  #page([Définition · Axiomes d'une probabilité])[
    Une *probabilité* $prob$ associe un nombre $prob(A)$ à chaque événement $A$
    de l'espace échantillonnal $cal(U)$. Elle satisfait les trois axiomes suivants.

    + *Bornes.* Pour tout événement $A$, $0 <= prob(A) <= 1$.
    + *Normalisation.* $prob(cal(U)) = 1$.
    + *Additivité dénombrable.* Pour toute suite $A_1, A_2, dots.h$
      d'événements mutuellement exclusifs,
      $ prob(union.big_(i=1)^oo A_i) = sum_(i=1)^oo prob(A_i). $
  ]

  #page([Propriétés · Conséquences des axiomes])[
    Soit $prob$ une probabilité sur $cal(U)$.

    - L'événement impossible vérifie $prob(emptyset) = 0$.
    - Si $A_1, dots.h, A_k$ sont mutuellement exclusifs,
      $ prob(union.big_(i=1)^k A_i) = sum_(i=1)^k prob(A_i). $
    - Pour tout événement $A$, $prob(A^c) = 1 - prob(A)$.
    - Si $A subset.eq B$, alors $prob(A) <= prob(B)$.
  ]

  #question(corriges, [Justifier le complément et la monotonie], type: [Preuve])[
    + Décomposez $cal(U)$ en deux événements disjoints pour obtenir
      $prob(A^c)$ à partir de $prob(A)$.
    + Si $A subset.eq B$, décomposez $B$ en deux événements disjoints
      pour comparer $prob(A)$ et $prob(B)$.
  ][
    + $cal(U) = A union A^c$ et $A inter A^c = emptyset$. Donc
      $prob(A) + prob(A^c) = 1$ par additivité.
    + Si $A subset.eq B$, alors $B = A union (B inter A^c)$. Les deux
      morceaux sont disjoints et $prob(B) = prob(A) + prob(B inter A^c)
      >= prob(A)$.
  ]

  #page([Propriété · Calcul avec des issues équiprobables])[
    Si $cal(U)$ est fini et que toutes ses issues sont équiprobables,
    chacune a une probabilité $1 / abs(cal(U))$.

    Pour tout événement $A$, l'additivité finie donne
    $ prob(A) = frac(abs(A), abs(cal(U))). $

    La notation $abs(A)$ désigne le nombre d'issues appartenant à $A$.
  ]

  #question(corriges, [Obtenir un nombre pair])[
    Quelle est la probabilité d'obtenir un nombre pair en lançant un dé
    équilibré à six faces ?
  ][
    Les trois issues favorables sont 2, 4 et 6. Les six issues du dé étant
    équiprobables, $prob("nombre pair") = 3/6 = 1/2$.
  ]

  #page([Théorème · Principe d'inclusion-exclusion])[
    Pour $k >= 1$ et des événements $A_1, dots.h, A_k$ d'un même espace
    échantillonnal,
    $
      prob(union.big_(i=1)^k A_i) =
      sum_(m=1)^k (-1)^(m-1)
      sum_(1 <= i_1 < dots.h.c < i_m <= k)
      prob(A_(i_1) inter dots.h.c inter A_(i_m)).
    $

    On additionne les probabilités des événements pris seuls, on retranche
    celles des intersections deux à deux, puis on alterne les signes.
  ]

  #page([Inclusion-exclusion · Deux et trois événements])[
    $
      prob(A union B) &= prob(A) + prob(B) - prob(A inter B), \
      prob(A union B union C) &= prob(A) + prob(B) + prob(C) \
        &quad - prob(A inter B) - prob(A inter C) - prob(B inter C) \
        &quad + prob(A inter B inter C).
    $

    #schema("inclusion-exclusion",
      "Les régions sont comptées une fois seule, 2 moins 1 dans deux événements, et 3 moins 3 plus 1 dans trois événements.",
      largeur: 78%,
    )
  ]

  #question(corriges, [Défauts d'un téléphone])[
    Notons $A$ l'événement « la caméra est défectueuse » et $B$ l'événement
    « la batterie a une autonomie insuffisante ». On connaît $prob(A) = 0.05$,
    $prob(B) = 0.20$ et $prob(A union B) = 0.23$.

    + Quelle est la probabilité que la batterie ait une autonomie suffisante ?
    + Quelle est la probabilité que les deux problèmes surviennent ?
    + Quelle est la probabilité qu'aucun des deux ne survienne ?
  ][
    + L'autonomie est suffisante avec une probabilité $prob(B^c) = 1 - 0.20 = 0.80$.
    + Les deux problèmes surviennent avec une probabilité $prob(A inter B) = 0.05 + 0.20 - 0.23 = 0.02$.
    + L'absence des deux problèmes correspond à $A^c inter B^c = (A union B)^c$, donc
      $prob((A union B)^c) = 1 - 0.23 = 0.77$.
  ]

  #question(corriges, [Lunettes, portable et satisfaction])[
    Pour une personne étudiante choisie au hasard, $L$ désigne le port de
    lunettes, $O$ la possession d'un portable et $S$ la satisfaction à l'égard des études.

    On sait que $prob(L)=0.55$, $prob(O)=0.70$ et $prob(S)=0.75$.

    + Quelle est la probabilité qu'elle ne porte pas de lunettes ?
    + Peut-on déterminer la probabilité qu'elle porte des lunettes et soit satisfaite ?
  ][
    + $prob(L^c) = 1 - 0.55 = 0.45$.
    + Les proportions marginales laissent $prob(L inter S)$ indéterminée.
      Il faut de l'information sur leur recoupement.
  ]

  #question(corriges, [Lunettes, portable et satisfaction], espace: 145pt)[
    #grid(
      columns: (1.55fr, 1fr),
      column-gutter: 18pt,
      align: horizon,
      [
        En plus des proportions précédentes, on sait que
        $prob(L inter O)=0.35$, $prob(L inter O inter S)=0.30$
        et $prob(L inter O^c inter S^c)=0.05$.

        Calculez $prob(L inter S)$, $prob(L^c inter S)$ et $prob(L union S)$.
      ],
      schema("lunettes-portable-satisfaction",
        "Les 5 % sont dans L seul. L'intersection triple vaut 30 %. La zone bleue L et O comprend cette intersection.",
        largeur: 175pt,
      ),
    )
  ][
    Les personnes qui portent des lunettes, sont satisfaites et n'ont
    pas d'ordinateur portable représentent
    $
      prob(L inter O^c inter S)
        = prob(L) - prob(L inter O) - prob(L inter O^c inter S^c)
        = 0.55 - 0.35 - 0.05 = 0.15.
    $
    $
      prob(L inter S) &= 0.30 + 0.15 = 0.45, \
      prob(L^c inter S) &= 0.75 - 0.45 = 0.30, \
      prob(L union S) &= 0.55 + 0.75 - 0.45 = 0.85.
    $
  ]

  #question(corriges, [Lunettes, portable et satisfaction])[
    Avec les mêmes données, peut-on déterminer la probabilité qu'une
    personne soit satisfaite, sans lunettes et possède un portable ?

    Posez $x = prob(L^c inter O inter S)$ et cherchez les valeurs possibles
    en complétant les régions du diagramme.
  ][
    Les quatre régions dans $L$ totalisent $0.55$. On complète le diagramme
    en calculant les probabilités des régions hors de $L$.
    $
      prob(L^c inter O inter S) &= x, \
      prob(L^c inter O inter S^c) &= prob(O) - prob(L inter O) - x = 0.35 - x, \
      prob(L^c inter O^c inter S) &= prob(S) - prob(L inter S) - x = 0.30 - x, \
      prob(L^c inter O^c inter S^c) &= x - 0.20.
    $
    Leur non-négativité est équivalente à $0.20 <= x <= 0.30$.
    Les données permettent toutes les valeurs de cet intervalle.
  ]
]
