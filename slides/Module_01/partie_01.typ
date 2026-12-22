#import "../theme.typ": divider
#import "diapositives.typ": page, question, schema

#let contenu(corriges: false) = [
  #page([Du modèle aux observations])[
    #set par(spacing: 0.55em)
    En 1492, Christophe Colomb estime la circonférence terrestre à 30 000 km.
    Elle est d'environ 40 000 km. Son expédition atteint les Bahamas.

    #v(4pt)
    #image(
      "figures/petit-et-grand-monde.png",
      width: 100%,
      height: 138pt,
      fit: "cover",
      alt: "À gauche, le petit monde est illustré par un trajet en ligne droite sur une carte schématique. À droite, le grand monde est illustré par un voilier sur l'Atlantique, face aux vagues et aux côtes.",
    )
    #v(4pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 30pt,
      [
        *Petit monde · Probabilités*

        Les hypothèses du modèle permettent de calculer les chances des
        résultats possibles.
      ],
      [
        *Grand monde · Statistique*

        À partir des observations, on estime des quantités inconnues et
        on évalue les prévisions du modèle.
      ],
    )
    #v(20pt)
    #text(14pt)[Les notions de petit et de grand monde sont reprises de McElreath (2020).]
  ]

  #question(corriges, [De l'eau ou de la terre sur un globe])[
    On choisit des points uniformément à la surface d'un globe, indépendamment
    les uns des autres.

    + L'eau couvre les trois quarts du globe. Quelle est la probabilité que
      les deux premiers points tombent dans l'eau ?
    + La proportion d'eau est inconnue. Sur 20 points, 14 tombent dans l'eau.
      Que peut-on en déduire ?
  ][
    + Le modèle donne $3/4$ pour un point. Par indépendance, la probabilité
      cherchée vaut $3/4 times 3/4 = 9/16$.
    + La fréquence $14/20 = 70 %$ estime la proportion. Elle varie d'un
      échantillon à l'autre. Un choix qui privilégie certaines régions du globe
      peut aussi fausser l'estimation.
  ]

  #divider[Expériences aléatoires et événements]

  #page([Définitions · Expérience aléatoire et espace échantillonnal])[
    Une *expérience aléatoire* $cal(E)$ est une expérience dont l'issue
    dépend du hasard.

    Son *espace échantillonnal* $cal(U)$ est l'ensemble de toutes les issues
    possibles. On utilise aussi les notations $Omega$ ou $S$.

    - L'espace est *discret* si l'ensemble des issues est fini ou infini dénombrable.
    - L'espace est *continu* si l'ensemble des issues est non dénombrable.
  ]

  #question(corriges, [Décrire l'espace échantillonnal])[
    Donnez l'espace échantillonnal et précisez sa nature.

    + Noter le numéro obtenu en lançant un dé à six faces.
    + Tirer une carte parmi les quatre rois.
    + Compter les véhicules qui traversent un pont en une heure.
    + Mesurer la quantité de pluie reçue par une station météo en automne.
  ][
    + ${1, 2, 3, 4, 5, 6}$, fini.
    + ${R suit.heart.stroked, R suit.diamond.stroked, R suit.club.filled, R suit.spade.filled}$, fini.
    + ${0, 1, 2, dots.h}$, infini dénombrable.
    + $[0, +oo[$ si la mesure en millimètres peut prendre toute valeur
      réelle non négative. L'espace est continu.
  ]

  #page([Définition · Événement])[
    Un *événement* $A$ est un sous-ensemble de $cal(U)$. Si l'issue observée
    est $omega$, alors $A$ se réalise si et seulement si $omega in A$.

    - L'événement impossible est $emptyset$.
    - L'événement certain est $cal(U)$.

    Pour un comptage, ${0}$ contient l'issue « zéro ». L'ensemble $emptyset$
    est vide.
  ]

  #question(corriges, [Représenter des événements par des ensembles])[
    Reprenez les quatre expériences précédentes et donnez l'ensemble
    des issues qui réalisent chaque événement.

    + Obtenir un nombre pair.
    + Tirer un roi noir.
    + Compter moins de 100 véhicules.
    + Recevoir plus de 150 mm de pluie.
  ][
    + ${2, 4, 6}$.
    + ${R suit.spade.filled, R suit.club.filled}$.
    + ${0, 1, dots.h, 99}$.
    + $]150, +oo[$.
  ]

  #page([Définitions · Complément et inclusion])[
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 26pt,
      [
        Le *complément* $A^c$ contient les issues de $cal(U)$ qui
        n'appartiennent pas à $A$.

        #schema("complement", "La zone bleue est à l'extérieur de A.", largeur: 91%)
      ],
      [
        L'*inclusion* $B subset.eq A$ signifie que toute issue de $B$ est aussi dans $A$.

        #schema("inclusion", "Le cercle B est entièrement contenu dans A.", largeur: 91%)
      ],
    )
  ]

  #page([Définitions · Intersection et union])[
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 26pt,
      row-gutter: 18pt,
      [
        L'*intersection* $A inter B$ regroupe les issues communes à $A$ et $B$.
      ],
      [
        L'*union* $A union B$ regroupe les issues qui sont dans au moins un des deux
        événements.
      ],
      schema("intersection", "Seule la partie commune aux deux cercles est bleue.", largeur: 91%),
      schema("union", "Les deux cercles, y compris leur intersection, sont en bleu.", largeur: 91%),
    )
  ]

  #page([Propriétés · Inclusion et égalité])[
    Soient $A$, $B$ et $C$ des événements du même espace $cal(U)$.

    + $emptyset subset.eq A subset.eq cal(U)$.
    + Si $A subset.eq B$ et $B subset.eq C$, alors $A subset.eq C$.
    + $A = B$ si et seulement si $A subset.eq B$ et $B subset.eq A$.
  ]

  #page([Propriétés · Identités et associativité])[
    Dans un même espace $cal(U)$, tout événement $A$ vérifie les identités
    $
      A union emptyset &= A, & A union cal(U) &= cal(U), \
      A inter emptyset &= emptyset, & A inter cal(U) &= A.
    $

    Pour tous événements $A$, $B$ et $C$ de cet espace, on a aussi
    $
      A union (B union C) &= (A union B) union C, \
      A inter (B inter C) &= (A inter B) inter C.
    $
  ]

  #page([Propriétés · Distributivité et lois de De Morgan])[
    L'union et l'intersection sont distributives l'une par rapport à l'autre.
    $
      A union (B inter C) &= (A union B) inter (A union C), \
      A inter (B union C) &= (A inter B) union (A inter C).
    $

    Les lois de De Morgan donnent, pour des compléments pris dans $cal(U)$,
    $
      (A union B)^c &= A^c inter B^c, \
      (A inter B)^c &= A^c union B^c.
    $
  ]

  #question(corriges, [Lire les lois de De Morgan], type: [Interprétation])[
    Dessinez deux cercles $A$ et $B$ qui se recoupent. Hachurez
    $(A union B)^c$ dans un dessin et $(A inter B)^c$ dans l'autre.

    Traduisez chaque région en une phrase portant sur la réalisation de $A$ et de $B$.
  ][
    - Dans $(A union B)^c$, ni $A$ ni $B$ ne se réalise. C'est l'extérieur des
      deux cercles, soit $A^c inter B^c$.
    - Dans $(A inter B)^c$, au moins l'un des deux événements ne se réalise pas.
      C'est tout le rectangle sauf le recouvrement, soit $A^c union B^c$.
  ]

  #page([Définition · Événements mutuellement exclusifs])[
    Deux événements $A$, $B$ sont *disjoints* si $A inter B = emptyset$.
    Des événements $A_1, dots.h, A_k$ sont *mutuellement exclusifs* si
    $A_i inter A_j = emptyset$ pour tous $1 <= i < j <= k$.

    #schema("evenements-mutuellement-exclusifs",
      "À gauche, les trois cercles sont séparés. À droite, A et B se recoupent mais C est à part.",
      largeur: 75%,
    )

    À droite, l'intersection triple est vide, alors que $A$ et $B$ se recoupent.
  ]

  #question(corriges, [Événements lors d'un lancer de dé])[
    On lance un dé à six faces. Les événements « obtenir un nombre pair »,
    « obtenir 5 » et « obtenir 1 » sont-ils mutuellement exclusifs ?
  ][
    Les trois ensembles sont ${2, 4, 6}$, ${5}$ et ${1}$. Chaque paire
    est disjointe. Les trois événements sont donc mutuellement exclusifs.
  ]

  #question(corriges, [Événements liés à la quantité de pluie])[
    On mesure la quantité de pluie reçue. Les événements $A$, $B$ et $C$
    correspondent respectivement à plus de 150 mm, moins de 175 mm et de 200 à 300 mm.

    Ces événements sont-ils mutuellement exclusifs ? Examinez les trois paires.
  ][
    - Une quantité de 160 mm réalise $A$ et $B$.
    - $C subset.eq A$, donc $A inter C = C$.
    - $B inter C = emptyset$.

    Seule la dernière paire est disjointe. Les événements ne sont donc
    pas mutuellement exclusifs.
  ]
]
