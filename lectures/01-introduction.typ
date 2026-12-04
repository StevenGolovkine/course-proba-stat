#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Sources : slides/Module_01/cours.typ et les notes pédagogiques du module.
#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Introduction

== Probabilités et statistique

En 1492, Christophe Colomb prend la mer vers l'ouest pour gagner l'Asie.
Il se représente la Terre comme une sphère d'environ 30~000 km de
circonférence. Avec cette estimation, la traversée lui paraît assez
courte pour les vivres embarqués. La circonférence réelle de la Terre est d'environ
40~000 km et son expédition atteint les Bahamas.

Richard McElreath appelle *petit monde* (_small world_), la représentation
simplifiée que définissent les hypothèses du modèle, et *grand monde*
(_large world_), la réalité dans laquelle on recueille des observations
et on prend des décisions. Christophe Colomb calcule son trajet dans le petit
monde de sa carte. La traversée se déroule dans le grand monde, où la
distance à parcourir dépend de la géographie réelle
@mcelreath2020rethinking.

Les *probabilités* partent des hypothèses du petit monde pour décrire
les résultats possibles. Dans le petit monde, toutes les possibilités
sont connues. Par exemple, si l'on modélise la durée d'une traversée en
tenant compte des vents et de la vitesse du navire, on peut calculer
la probabilité d'arriver avant d'épuiser les réserves.

Les *statistiques* s'appuient sur les observations du grand monde pour
estimer des quantités inconnues et évaluer les prévisions du modèle. Cela permet de quantifier à quel point le petit monde est fidèle au grand monde.
Par exemple, des relevés de position et de distance peuvent ainsi servir à réviser
une carte. Le calcul des probabilités aide à juger si les écarts observés
sont plausibles sous les hypothèses du modèle.

#example(title: [De l'eau ou de la terre sur un globe])[
  Dans le petit monde du modèle, les points sont choisis indépendamment
  les uns des autres et uniformément sur toute la surface d'un globe.

  + Si l'eau couvre les trois quarts de la surface, quelle est la
    probabilité que les deux premiers points tombent dans l'eau?

    *Réponse.* Chaque point a une probabilité de $3/4$ de tomber dans
    l'eau. Les choix étant indépendants, la probabilité cherchée vaut
    $3/4 times 3/4 = 9/16$.

  + Si la proportion d'eau est inconnue et que 14 points sur 20 tombent
    dans l'eau, que peut-on en déduire?

    *Réponse.* La fréquence observée, $14/20 = 70 %$, est une estimation
    de la proportion d'eau. Un autre échantillon de 20 points pourrait
    donner une fréquence différente. Un modèle probabiliste permet
    d'évaluer cette variation. Si, dans le grand monde, la façon de
    manipuler le globe favorise certaines régions, il faut en tenir
    compte avant d'étendre l'estimation à toute sa surface.
]

== Expériences aléatoires et événements

// Partie 1, p. 3–9.
#block(sticky: true)[
  La fiabilité d'une machine, la quantité de pluie dans un bassin versant,
  la demande en électricité d'un centre de données ou le nombre de tomates
  produites par un plant font tous intervenir une notion d'incertitude. Notre but est de modéliser cette intertitude. 
]

#definition(title: [Expérience aléatoire])[
  Une *expérience aléatoire* $cal(E)$ est une expérience dont l'issue dépend
  du hasard.
] <def-experience-aleatoire>

#definition(title: [Espace échantillonnal])[
  L'*espace échantillonnal* d'une expérience aléatoire est l'ensemble de
  toutes ses issues possibles. On le note généralement $cal(U)$, $Omega$ ou $S$. Il est dit *discret* si ses issues peuvent être énumérées, en nombre fini ou infini. Il est dit *continu* si ses issues forment un ensemble non dénombrable. 
] <def-espace-echantillonnal>

#example(title: [Décrire l'espace échantillonnal], breakable: true)[
  Déterminez l'espace échantillonnal dans chacun des cas suivants.

  + On lance un dé à six faces. On note le numéro obtenu.

    *Réponse.* $cal(U)_1 = {1, 2, 3, 4, 5, 6}$, un ensemble fini.

  + On tire une carte parmi les quatre rois.

    *Réponse.* $cal(U)_2 = {R suit.heart.stroked, R suit.diamond.stroked,
    R suit.club.filled, R suit.spade.filled}$, un ensemble fini.

  + On compte les véhicules qui traversent un pont pendant une heure.

    *Réponse.* $cal(U)_3 = {0, 1, 2, dots.h}$, un ensemble dénombrable.

  + On mesure la quantité de pluie reçue par une station météo en automne.

    *Réponse.* Si la mesure en millimètres peut prendre toute valeur réelle
    non négative, alors $cal(U)_4 = [0, +oo[$.
] <ex-espaces-echantillonnaux>

// Partie 1, p. 10–16.
#definition(title: [Événement])[
  Un *événement* est un sous-ensemble de l'espace échantillonnal $cal(U)$.
  Si l'issue observée est $omega$, l'événement $A$ se réalise lorsque
  $omega in A$. L'événement impossible est l'ensemble vide $emptyset$.
  L'événement certain est l'espace entier $cal(U)$.
] <def-evenement>

#example(title: [Représenter des événements par des ensembles])[
  Reprenons les quatre expériences (@ex-espaces-echantillonnaux). Quels
  ensembles représentent l'obtention d'un nombre pair, le tirage d'un roi
  noir, le passage de moins de 100 véhicules et une pluie de plus de 150 mm?

  *Réponse.*

  - Obtenir un nombre pair correspond à ${2, 4, 6}$.
  - Tirer un roi noir correspond à ${R suit.spade.filled, R suit.club.filled}$.
  - Compter moins de 100 véhicules correspond à ${0, 1, dots.h, 99}$.
  - Recevoir plus de 150 mm de pluie correspond à $]150, +oo[$.
]

#definition(title: [Opérations et inclusion])[
  Le *complément* $A^c$, aussi noté $overline(A)$, regroupe les issues où
  $A$ ne se réalise pas. L'*intersection* $A inter B$ regroupe les issues
  communes à $A$ et $B$. L'*union* $A union B$ regroupe les issues d'au
  moins un des deux événements. L'*inclusion* $B subset.eq A$ signifie que
  toute issue de $B$ appartient à $A$.
] <def-operations-evenements>

#align(center)[#illustration(image("../slides/Module_01/figures/figure-01.svg"), h: 195pt)]

Dans l'expérience du pont, l'ensemble ${0}$ contient une issue, le passage
de zéro véhicule. L'ensemble vide $emptyset$ ne contient aucune issue.

#property(title: [Inclusion et égalité])[
  Pour tout événement $A$, on a $emptyset subset.eq A subset.eq cal(U)$.
  Si $A subset.eq B$ et $B subset.eq C$, alors $A subset.eq C$.
  Deux ensembles sont égaux si chacun est inclus dans l'autre, quel que
  soit l'ordre dans lequel on énumère leurs éléments.
] <prop-inclusion>

#property(title: [Identités, associativité et distributivité])[
  L'espace échantillonnal et l'ensemble vide donnent les identités
  suivantes.
  $
  A union emptyset &= A, & A union cal(U) &= cal(U), \
  A inter emptyset &= emptyset, & A inter cal(U) &= A.
  $
  L'union et l'intersection sont associatives. Chacune est distributive
  par rapport à l'autre.
  $
  A union (B union C) &= (A union B) union C, \
  A inter (B inter C) &= (A inter B) inter C, \
  A union (B inter C) &= (A union B) inter (A union C), \
  A inter (B union C) &= (A inter B) union (A inter C).
  $
] <prop-identites-ensembles>

#property(title: [Lois de De Morgan])[
  « Ni l'un ni l'autre » signifie que les deux compléments se réalisent.
  « Au moins un des deux est absent » signifie qu'au moins un complément
  se réalise.
  $
  (A union B)^c &= A^c inter B^c, & (A inter B)^c &= A^c union B^c.
  $
] <prop-de-morgan>

#definition(title: [Événements mutuellement exclusifs])[
  Deux événements $A$ et $B$ sont *disjoints* si $A inter B = emptyset$.
  Les événements $A_1, dots.h, A_k$ sont *mutuellement exclusifs* si
  $A_i inter A_j = emptyset$ pour tous les indices $i eq.not j$. Au plus
  un d'entre eux peut alors se réaliser. Pour trois événements,
  l'intersection triple peut être vide même si deux d'entre eux se recoupent.
] <def-evenements-mutuellement-exclusifs>

#block(breakable: false)[
  *Quiz sur les événements mutuellement exclusifs*

  + Lors d'un lancer de dé, les événements « obtenir un nombre pair »,
    « obtenir 5 » et « obtenir 1 » sont-ils mutuellement exclusifs?

    *Réponse.* Oui. Les ensembles ${2, 4, 6}$, ${5}$ et ${1}$ sont disjoints
    deux à deux.

  + Pour la quantité de pluie, on considère $A$ « plus de 150 mm », $B$
    « moins de 175 mm » et $C$ « entre 200 et 300 mm ». Sont-ils mutuellement
    exclusifs?

    *Réponse.* Non. Par exemple, 160 mm appartient à $A inter B$.
    De plus, $A inter C = C$. Seuls $B$ et $C$ sont disjoints.
]

== Axiomes et calcul des probabilités

// Partie 1, p. 18–21.
Les probabilités peuvent être estimées à partir d'observations ou déduites
des conditions de l'expérience et des hypothèses du modèle. Elles obéissent
aux mêmes axiomes dans chaque cas.

#definition(title: [Probabilité])[
  Une probabilité $prob$ attribue un nombre à chaque événement de
  $cal(U)$ et vérifie les propriétés suivantes.

  + $0 <= prob(A) <= 1$ pour tout événement $A$.
  + $prob(cal(U)) = 1$.
  + Pour des événements $A_1, dots.h, A_k$ mutuellement exclusifs,
    $ prob(A_1 union dots.h union A_k) = sum_(i=1)^k prob(A_i). $
  + Cette additivité s'étend aux suites infinies d'événements
    mutuellement exclusifs.
    $ prob(union.big_(i=1)^oo A_i) = sum_(i=1)^oo prob(A_i). $
] <definition-module-01-11>

// Partie 2, p. 22–27.
#property(title: [Événement impossible, complément et monotonie])[
  Pour des événements $A$ et $B$, les axiomes donnent
  $
  prob(emptyset) = 0, quad
  prob(A^c) = 1 - prob(A), quad
  A subset.eq B quad => quad prob(A) <= prob(B).
  $
] <prop-consequences-axiomes>

Pour la première égalité, on applique l'additivité à $cal(U)$ et à
$emptyset$. Pour la deuxième, on l'applique à $A$ et à $A^c$, dont l'union
est $cal(U)$. Si $A subset.eq B$, les événements $A$ et $B inter A^c$ sont
disjoints et leur union est $B$. On obtient
$prob(B) = prob(A) + prob(B inter A^c) >= prob(A)$.

#property(title: [Calcul avec des issues équiprobables])[
  Si les issues d'un espace échantillonnal fini $cal(U)$ ont toutes la
  même probabilité, chacune a une probabilité de $1 / abs(cal(U))$ par
  additivité. La probabilité d'un événement $A$ est donc
  $ prob(A) = frac(abs(A), abs(cal(U))). $
  Ici, $abs(A)$ désigne le nombre d'issues appartenant à $A$.
] <prop-equiprobabilite>

#example(title: [Obtenir un nombre pair avec un dé équilibré])[
  Quelle est la probabilité d'obtenir un nombre pair en lançant un dé
  équilibré à six faces?

  *Réponse.* Les trois issues de l'événement sont 2, 4 et 6. Les six
  faces étant équiprobables, la probabilité vaut $3/6 = 1/2$.
]

#theorem(title: [Principe d'inclusion-exclusion])[
  Pour deux ou trois événements, la probabilité de leur union est
  $
  prob(A union B) &= prob(A) + prob(B) - prob(A inter B), \
  prob(A union B union C) &= prob(A) + prob(B) + prob(C) \
    & quad - prob(A inter B) - prob(A inter C) - prob(B inter C) \
    & quad + prob(A inter B inter C).
  $
  Pour $k >= 1$ événements, on additionne les probabilités individuelles,
  on soustrait celles des intersections de deux événements, puis on
  alterne les signes jusqu'à l'intersection des $k$ événements.
  $
  prob(union.big_(i=1)^k A_i)
  = sum_(m=1)^k (-1)^(m-1)
    sum_(1 <= i_1 < dots.h.c < i_m <= k) prob(A_(i_1) inter dots.h.c inter A_(i_m)).
  $
] <thm-inclusion-exclusion>

Dans la somme $prob(A) + prob(B)$, les issues communes à $A$ et à $B$
sont comptées deux fois. Pour trois événements, les issues de
l'intersection triple sont ajoutées trois fois, puis soustraites trois
fois en retirant les intersections deux à deux. On les rajoute une fois.

// Partie 2, p. 28–29 et corrigés p. 83 et 86.
#block(breakable: false)[
  *Quiz sur les défauts d'un téléphone*

  Soit $A$ l'événement « la carte SIM est défectueuse » et $B$ l'événement
  « la batterie a une autonomie insuffisante ». Chez ce fournisseur,
  $prob(A) = 0\,05$, $prob(B) = 0\,20$ et $prob(A union B) = 0\,23$.

  + Quelle est la probabilité que la batterie dure suffisamment longtemps?

    *Réponse.* $prob(B^c) = 1 - 0\,20 = 0\,80$.

  + Quelle est la probabilité que les deux problèmes soient présents?

    *Réponse.* En isolant l'intersection dans le @thm-inclusion-exclusion,
    on obtient $prob(A inter B) = 0\,05 + 0\,20 - 0\,23 = 0\,02$.

  + Quelle est la probabilité qu'aucun des deux problèmes ne survienne?

    *Réponse.* Par la loi de De Morgan, « aucun des deux » correspond à
    $(A union B)^c$. Sa probabilité est $1 - 0\,23 = 0\,77$. Dans un
    diagramme de Venn, les quatre régions ont pour probabilités $0\,03$ pour
    $A$ seul, $0\,02$ pour les deux défauts, $0\,18$ pour $B$ seul et
    $0\,77$ hors de l'union.
]

// Partie 2, p. 30–32 et corrigé p. 83.
#example(title: [Lunettes, portable et satisfaction], breakable: true)[
  À l'Université ABC, 55 % des étudiants portent des lunettes, 70 %
  possèdent un portable et 75 % sont satisfaits de leurs études.
  On note $L$, $O$ et $S$ ces trois événements pour un étudiant choisi
  au hasard.

  + Quelle est la probabilité que l'étudiant ne porte pas de lunettes?

    *Réponse.* $prob(L^c) = 1 - 0\,55 = 0\,45$.

  + Peut-on calculer la probabilité qu'il porte des lunettes et soit
    satisfait de ses études?

    *Réponse.* Les proportions données laissent $prob(L inter S)$
    indéterminée. Il faut une information sur le recoupement de $L$ et $S$.

  On apprend que 35 % des étudiants portent des lunettes et possèdent un
  portable, que 30 % cumulent les trois caractéristiques et que 5 %
  portent des lunettes, sont insatisfaits et n'ont pas de portable.

  #align(center)[#illustration(image("../slides/Module_01/figures/figure-02.svg"), h: 115pt)]

  #enum(start: 3,
    [
      Quelle est maintenant la probabilité que l'étudiant porte des lunettes
      et soit satisfait de ses études?

      *Réponse.* Les étudiants de $L$ qui possèdent un portable et sont
      satisfaits comptent pour $0\,30$. Ceux de $L$ qui sont satisfaits
      sans portable comptent pour $0\,55 - 0\,35 - 0\,05 = 0\,15$.
      Donc $prob(L inter S) = 0\,30 + 0\,15 = 0\,45$.
    ],
    [
      Quelle est la probabilité qu'il soit satisfait et sans lunettes?

      *Réponse.* $prob(L^c inter S) = prob(S) - prob(L inter S) =
      0\,75 - 0\,45 = 0\,30$.
    ],
    [
      #block(breakable: false)[
        Quelle est la probabilité qu'il soit satisfait, sans lunettes et
        possède un portable?

        *Réponse.* Appelons $x$ la probabilité de cette région. Le diagramme
        permet de compléter les autres régions.
        $
        prob(L inter O inter S^c) &= 0\,35 - 0\,30 = 0\,05, \
        prob(L^c inter O inter S^c) &= 0\,35 - x, \
        prob(L^c inter O^c inter S) &= 0\,30 - x, \
        prob(L^c inter O^c inter S^c) &= x - 0\,20.
        $
        La non-négativité de ces probabilités impose
        $0\,20 <= x <= 0\,30$. Les données permettent donc plusieurs valeurs
        de $x$.
      ]
    ],
    [
      Quelle est la probabilité qu'il soit satisfait ou porte des lunettes?

      *Réponse.* $prob(L union S) = 0\,55 + 0\,75 - 0\,45 = 0\,85$.
    ],
  )
]

== Probabilités conditionnelles

// Partie 2, p. 35–37.
#definition(title: [Probabilité conditionnelle])[
  Si $prob(B) > 0$, la probabilité de $A$ sachant que $B$ s'est réalisé est
  $ prob(A divides B) = frac(prob(A inter B), prob(B)). $
  On restreint les issues possibles à celles de $B$ et on ramène leur
  probabilité totale à 1.
] <def-probabilite-conditionnelle>

#property(title: [Axiomes après conditionnement])[
  Pour $B$ fixé avec $prob(B) > 0$, l'application $prob(dot.c divides B)$
  satisfait les axiomes d'une probabilité. En particulier,
  $ prob(cal(U) divides B) = prob(B divides B) = 1. $
  Si les $A_i$ sont mutuellement exclusifs, leurs intersections avec $B$
  le sont aussi. La probabilité conditionnelle de leur union est donc la
  somme de leurs probabilités conditionnelles, pour une famille finie
  ou dénombrable.
] <prop-axiomes-conditionnement>

#property(title: [Règle de multiplication des probabilités])[
  Si $prob(B) > 0$, on déduit de la @def-probabilite-conditionnelle
  $ prob(A inter B) = prob(A divides B) prob(B). $
  Si $prob(A) > 0$, on peut aussi écrire
  $ prob(A inter B) = prob(B divides A) prob(A). $
] <prop-regle-multiplication>

#example(title: [Restreindre l'univers])[
  Dans un diagramme de Venn, les probabilités sont $0\,10$ pour $A$ seul,
  $0\,20$ pour $A inter B$, $0\,30$ pour $B$ seul et $0\,40$ hors de l'union.
  Quelle est la probabilité de $A$ sachant $B$?

  *Réponse.* $prob(A divides B) = frac(0\,20, 0\,20 + 0\,30) = 0\,40$.
  Avant de savoir que $B$ s'est réalisé, $prob(A) = 0\,30$.
]

// Partie 2, p. 33 et corrigé p. 83.
#example(title: [Retour sur les lunettes et le portable])[
  Dans l'exemple de l'Université ABC, on a obtenu
  $prob(L inter S) = 0\,45$ et $prob(L inter O) = 0\,35$.

  + Sachant que l'étudiant est satisfait de ses études, quelle est la
    probabilité qu'il porte des lunettes?

    *Réponse.* $prob(L divides S) = frac(0\,45, 0\,75) = 0\,60$.

  + Sachant qu'il porte des lunettes, quelle est la probabilité qu'il
    possède un portable?

    *Réponse.* $prob(O divides L) = frac(0\,35, 0\,55) approx 0\,636$.
]

// Partie 2, p. 38–39 et corrigé p. 83.
#example(title: [Pièces électroniques et usines])[
  Une entreprise reçoit 70 % de ses pièces de l'usine A et le reste de
  l'usine B. Parmi toutes les pièces, 25 % sont défectueuses et 10 %
  viennent de l'usine A et sont défectueuses. Pour une pièce choisie au
  hasard, on note $A$ et $B$ les événements relatifs à l'origine de la
  pièce et $D$ l'événement « la pièce est défectueuse ».

  + Sachant que la pièce vient de l'usine A, quelle est la probabilité
    qu'elle soit défectueuse?

    *Réponse.* $prob(D divides A) = frac(0\,10, 0\,70) = 1/7 approx 0\,143$.

  + Sachant que la pièce est défectueuse, quelle est la probabilité
    qu'elle provienne de l'usine B?

    *Réponse.* Les pièces défectueuses se répartissent entre les deux
    usines. On obtient $prob(B inter D) = 0\,25 - 0\,10 = 0\,15$, puis
    $prob(B divides D) = frac(0\,15, 0\,25) = 0\,60$.

  #align(center)[#illustration(image("../slides/Module_01/figures/figure-03.svg"), h: 120pt)]
]

// Partie 2, p. 40 et corrigé p. 86.
#block(breakable: false)[
  *Quiz sur les cas limites du conditionnement*

  Supposons $prob(B) > 0$.

  + Que vaut $prob(A divides B)$ si $B subset.eq A$?

    *Réponse.* $A inter B = B$, donc $prob(A divides B) = 1$.

  + Que vaut $prob(A divides B)$ si $A subset.eq B$?

    *Réponse.* $A inter B = A$, donc $prob(A divides B) =
    prob(A) / prob(B) >= prob(A)$.

  + Que vaut $prob(A divides B)$ si $A$ et $B$ sont mutuellement exclusifs?

    *Réponse.* $A inter B = emptyset$, donc $prob(A divides B) = 0$.
]

== Indépendance

// Partie 3, p. 41–44.
#definition(title: [Indépendance de deux événements])[
  Deux événements $A$ et $B$ sont *indépendants*, ce qu'on note $A perp B$,
  si
  $ prob(A inter B) = prob(A) prob(B). $
] <def-independance>

#property(title: [Indépendance et conditionnement])[
  Lorsque $prob(B) > 0$, les événements $A$ et $B$ sont indépendants si
  et seulement si $prob(A divides B) = prob(A)$. On obtient cette
  équivalence en divisant l'égalité de la @def-independance par $prob(B)$.
  Lorsque $prob(A) > 0$, on a de même que l'indépendance équivaut à
  $prob(B divides A) = prob(B)$.
] <prop-independance-conditionnement>

#example(title: [Un dé et une pièce])[
  On lance un dé équilibré et une pièce équilibrée dans des conditions
  où les douze couples d'issues sont équiprobables. Obtenir 6 au dé et
  obtenir face à la pièce sont-ils des événements indépendants?

  *Réponse.* Oui. Leur intersection a une probabilité de $1/12$, égale au
  produit de leurs probabilités $1/6 times 1/2$.
]

#block(breakable: false)[
  *Quiz sur l'indépendance, la disjonction et l'inclusion*

  + Deux événements mutuellement exclusifs peuvent-ils être indépendants
    si chacun a une probabilité strictement positive?

    *Réponse.* Non. Leur intersection a une probabilité nulle, tandis que
    le produit de leurs probabilités est strictement positif.

  + Si $A subset.eq B$, avec $prob(A) > 0$ et $prob(B) < 1$, les
    événements sont-ils indépendants?

    *Réponse.* Non. $prob(A divides B) = prob(A) / prob(B) > prob(A)$.
]

#definition(title: [Indépendance mutuelle])[
  Des événements $A_1, dots.h, A_k$ sont *mutuellement indépendants*
  si, pour tout groupe d'au moins deux d'entre eux, la probabilité de leur
  intersection est égale au produit de leurs probabilités. Pour trois
  événements, il faut donc vérifier quatre égalités.
  $
  prob(A inter B) &= prob(A) prob(B), \
  prob(A inter C) &= prob(A) prob(C), \
  prob(B inter C) &= prob(B) prob(C), \
  prob(A inter B inter C) &= prob(A) prob(B) prob(C).
  $
] <definition-module-01-30>

// Partie 3, p. 45–46 et corrigé p. 83.
#example(title: [Vérifier l'indépendance dans un diagramme de Venn])[
  #align(center)[#illustration(image("../slides/Module_01/figures/figure-04.svg"), h: 120pt)]

  Les événements $A$ et $B$ du diagramme sont-ils indépendants?

  *Réponse.* Oui. On lit $prob(A inter B) = 0\,21$. En additionnant les
  régions, on obtient $prob(A) = 0\,09 + 0\,21 = 0\,30$ et
  $prob(B) = 0\,49 + 0\,21 = 0\,70$. Leur produit vaut bien $0\,21$.
]

#example(title: [Indépendance deux à deux])[
  #align(center)[#illustration(image("../slides/Module_01/figures/figure-05.svg"), h: 125pt)]

  Que peut-on conclure sur l'indépendance deux à deux et l'indépendance
  mutuelle des événements $A$, $B$ et $C$ du diagramme?

  *Réponse.* Chaque événement a une probabilité de $0\,50$ et chaque
  intersection de deux événements a une probabilité de $0\,25$, égale à
  $0\,50 times 0\,50$. Les événements sont indépendants deux à deux.
  L'intersection triple a une probabilité de $0\,25$, alors que le produit
  des trois probabilités vaut $0\,125$. L'indépendance mutuelle échoue.
]

== Partitions, probabilités totales et théorème de Bayes

// Partie 3, p. 47–52.
#definition(title: [Partition de l'espace échantillonnal])[
  Des sous-ensembles non vides $B_1, dots.h, B_k$ forment une *partition*
  de $cal(U)$ s'ils sont disjoints deux à deux et si leur union est
  $cal(U)$. Chaque issue appartient à exactement un $B_i$.
] <def-partition>

#theorem(title: [Décomposition d'un événement selon une partition])[
  Si $B_1, dots.h, B_k$ forment une partition de $cal(U)$, tout
  événement $A$ est l'union disjointe des morceaux $A inter B_i$.
  Par additivité,
  $
  A = union.big_(i=1)^k (A inter B_i)
  quad "et" quad
  prob(A) = sum_(i=1)^k prob(A inter B_i).
  $
] <thm-decomposition-partition>

#example(title: [Découper un événement selon une partition])[
  #grid(
    columns: (1fr, 1fr),
    gutter: 10pt,
    align(center, illustration(image("../slides/Module_01/figures/figure-06.svg"), w: 100%, h: 105pt)),
    align(center, illustration(image("../slides/Module_01/figures/figure-07.svg"), w: 100%, h: 105pt)),
  )

  Dans le diagramme de droite, quelles parties de la partition contribuent
  à la probabilité de $A$?

  *Réponse.* Les régions colorées correspondent à $A inter B_2$,
  $A inter B_3$ et $A inter B_4$. On additionne leurs probabilités.
  $A inter B_1$ et $A inter B_5$ sont vides.
]

#theorem(title: [Loi des probabilités totales])[
  Soit $B_1, dots.h, B_k$ une partition de $cal(U)$ telle que $prob(B_i) > 0$
  pour tout $i$. Pour tout événement $A$,
  $ prob(A) = sum_(i=1)^k prob(B_i) prob(A divides B_i). $

  Cette égalité découle de la règle de multiplication appliquée à chaque
  terme de la somme du @thm-decomposition-partition. Pour la partition
  formée de $B$ et $B^c$, avec $0 < prob(B) < 1$, cela donne
  $ prob(A) = prob(B) prob(A divides B) + prob(B^c) prob(A divides B^c). $
] <theorem-module-01-38>

#example(title: [Appliquer les probabilités totales à deux cas])[
  #align(center)[#illustration(image("../slides/Module_01/figures/figure-08.svg"), h: 115pt)]

  Dans le diagramme, quelles probabilités faut-il additionner pour
  obtenir $prob(A)$?

  *Réponse.* La région verte représente $A inter B$ et la région orange,
  $A inter B^c$. On additionne $prob(A inter B)$ et $prob(A inter B^c)$.
  Si $prob(B) > 0$, la contribution de la région verte s'écrit
  $prob(B) prob(A divides B)$.
]

// Partie 3, p. 53–54 et corrigé p. 84.
#example(title: [Humeur et enseignement])[
  Une personne enseigne bien 90 % du temps lorsqu'elle est de bonne humeur
  et 20 % du temps autrement. Elle est de bonne humeur 75 % du temps.
  Notons $H$ « être de bonne humeur » et $E$ « bien enseigner ».

  + Quelle est la probabilité qu'elle soit de mauvaise humeur et enseigne mal?

    *Réponse.* $prob(H^c inter E^c) = 0\,25 times (1 - 0\,20) = 0\,20$.

  + Quelle est la probabilité qu'elle enseigne bien?

    *Réponse.* En appliquant la loi des probabilités totales à $H$ et à
    $H^c$, on obtient $prob(E) = 0\,75 times 0\,90 + 0\,25 times 0\,20 =
    0\,725$.
]

// Partie 3, p. 55–57 et corrigé p. 84.
#example(title: [Durée de vie des viaducs], breakable: true)[
  Dans un pays, 50 % des viaducs sont en béton de type A, 30 % en béton
  de type B et 20 % en d'autres matériaux. Respectivement 90 %, 80 % et
  70 % des viaducs de chaque catégorie résistent plus de dix ans sans
  travaux majeurs. Notons $A$, $B$ et $C$ les événements associés aux
  trois catégories et $R$ l'événement « résister plus de dix ans sans
  travaux majeurs ».

  + Comment représenter cette situation par un arbre et un diagramme de Venn?

    *Réponse.* L'arbre part des trois matériaux, de probabilités $0\,50$,
    $0\,30$ et $0\,20$. Chaque branche se divise selon $R$ et $R^c$,
    avec les probabilités conditionnelles $(0\,90 ; 0\,10)$,
    $(0\,80 ; 0\,20)$ et $(0\,70 ; 0\,30)$. Dans le diagramme de Venn,
    l'univers se divise en trois bandes $A$, $B$ et $C$ traversées par
    $R$. Le tableau donne la probabilité de chaque région.

    #align(center)[
      #table(
        columns: (auto, auto, auto),
        align: (left, center, center),
        table.header([Matériau], [Dans $R$], [Dans $R^c$]),
        [$A$], [$0\,45$], [$0\,05$],
        [$B$], [$0\,24$], [$0\,06$],
        [$C$], [$0\,14$], [$0\,06$],
      )
    ]

  + Quelle est la probabilité qu'un viaduc pris au hasard résiste plus de
    dix ans sans travaux majeurs?

    *Réponse.* On additionne les probabilités des trois régions de $R$.
    $
    prob(R) &= 0\,50 times 0\,90 + 0\,30 times 0\,80 + 0\,20 times 0\,70 \
            &= 0\,45 + 0\,24 + 0\,14 = 0\,83.
    $
]

=== Inverser le conditionnement avec le théorème de Bayes

// Partie 3, p. 58–60. Partie 4, p. 61. Corrigés p. 84 et 86.
Dans l'exemple des viaducs, on connaît la probabilité de $R$ pour chaque
matériau. Si on observe un résultat comme $R^c$, on peut se demander ce
qu'il nous apprend sur le matériau. Le théorème de Bayes permet ce passage
de la probabilité du résultat sachant le matériau à celle du matériau
sachant le résultat.

#theorem(title: [Théorème de Bayes])[
  Soit $A$ un événement de probabilité strictement positive et
  $B_1, dots.h, B_k$ une partition de $cal(U)$ telle que $prob(B_i) > 0$
  pour tout $i$. Alors, pour $j = 1, dots.h, k$,
  $
  prob(B_j divides A)
  = frac(prob(A divides B_j) prob(B_j), sum_(i=1)^k prob(A divides B_i) prob(B_i)).
  $
] <theorem-module-01-45>

La règle de multiplication (@prop-regle-multiplication) donne le
numérateur $prob(A inter B_j)$. La loi des probabilités totales
(@theorem-module-01-38) donne le dénominateur $prob(A)$.

#example(title: [Bonne humeur après un cours réussi])[
  Dans l'exemple précédent sur l'humeur, quelle est la probabilité que la
  personne soit de bonne humeur, sachant qu'elle enseigne bien?

  *Réponse.* Parmi les situations où elle enseigne bien, on calcule la part
  où elle est de bonne humeur.
  $
  prob(H divides E) = frac(0\,75 times 0\,90, 0\,725) = 27/29 approx 0\,931.
  $
  L'observation fait passer la probabilité de bonne humeur de 75 %
  à environ 93 %.
]

#block(breakable: false)[
  *Quiz sur le matériau d'un viaduc*

  + Un pan de viaduc s'est effondré huit ans après sa construction.
    Peut-on déterminer la probabilité que le viaduc soit en béton de type B?

    *Réponse.* Les données donnent, pour chaque matériau, la probabilité de
    résister plus de dix ans sans travaux majeurs. Pour conditionner sur un
    effondrement à huit ans, il faudrait connaître la fréquence de cet
    événement selon le matériau.

  + Quelle est la probabilité qu'il soit en béton de type B si l'on sait
    qu'il n'a pas résisté plus de dix ans sans travaux majeurs?

    *Réponse.* Cette information correspond à $R^c$. Par Bayes,
    $
    prob(B divides R^c) = frac(0\,30 times 0\,20, 1 - 0\,83) = 6/17 approx 0\,353.
    $
]

== Dénombrement et coefficients binomiaux

=== Principe de multiplication et permutations

// Partie 4, p. 63–70 et corrigé p. 84.
#property(title: [Principe de multiplication des choix])[
  Si une sélection se fait en $k$ étapes et qu'il y a $n_i$ possibilités
  à l'étape $i$ pour chaque suite de choix précédents, alors le nombre de
  sélections complètes est $n_1 times dots.h.c times n_k$.
] <prop-multiplication-choix>

#example(title: [Codes fictifs])[
  Combien peut-on former de codes qui alternent trois lettres et trois
  chiffres, en commençant par une lettre, avec 26 lettres ou 10 chiffres
  possibles à chaque position?

  *Réponse.* $26 times 10 times 26 times 10 times 26 times 10 =
  17 thin 576 thin 000$. Les codes postaux canadiens imposent des
  restrictions supplémentaires sur les lettres.
]

#definition(title: [Permutation])[
  Une *permutation de $r$ objets parmi $n$* est une liste ordonnée de
  $r$ objets distincts, choisis parmi les $n$ objets disponibles.
] <definition-module-01-49>

#property(title: [Nombre de permutations])[
  Pour $1 <= r <= n$, on a $n$ choix à la première position, $n - 1$
  à la deuxième et $n - r + 1$ à la dernière. Le nombre de permutations
  est donc
  $
  upright(P)_r^n = n (n - 1) dots.h.c (n - r + 1) = frac(n!, (n-r)!).
  $
  Lorsque $r = n$, ce nombre vaut $n!$. Il y a une seule façon de ne
  rien choisir, et le quotient donne aussi 1 si $r = 0$, puisque $0! = 1$.
] <prop-nombre-permutations>

#example(title: [Attribuer des gâteaux])[
  Il reste trois gâteaux de saveurs différentes, chocolat, vanille et
  café. De combien de façons peut-on en attribuer un à chacune de deux
  personnes?

  *Réponse.* $upright(P)_2^3 = 3 times 2 = 6$. En notant $C$, $V$ et
  $K$ les saveurs, on obtient $(C,V)$, $(C,K)$, $(V,C)$, $(V,K)$, $(K,C)$
  et $(K,V)$. Les couples $(C,V)$ et $(V,C)$ représentent des attributions
  différentes.
]

#example(title: [Affecter les pilotes et les équipages])[
  + Dix pilotes sont disponibles pour assurer quatre liaisons distinctes,
    à raison d'un pilote différent par liaison. Combien d'affectations
    sont possibles?

    *Réponse.* $upright(P)_4^10 = 10 times 9 times 8 times 7 = 5 thin 040$.

  + Pour ces mêmes liaisons, on dispose de douze équipages et on affecte
    un équipage différent à chacune. Combien d'affectations des pilotes
    et des équipages sont possibles?

    *Réponse.* Il y a $upright(P)_4^12 = 11 thin 880$ affectations
    d'équipages pour chaque affectation de pilotes. Le total vaut
    $5 thin 040 times 11 thin 880 = 59 thin 875 thin 200$.
]

=== Combinaisons et applications

// Partie 4, p. 71–79 et corrigé p. 84.
#definition(title: [Combinaison])[
  Une *combinaison de $r$ objets parmi $n$* est un sous-ensemble de $r$
  objets choisis parmi les $n$ objets disponibles. L'ordre de sélection
  est sans importance.
] <definition-module-01-52>

#property(title: [Nombre de combinaisons])[
  Pour des entiers $0 <= r <= n$, le nombre de façons de choisir $r$
  objets parmi $n$ est
  $ binom(n, r) = upright(C)_r^n = frac(n!, r! (n-r)!). $
  Une fois le groupe choisi, ses $r$ objets peuvent être rangés de $r!$
  façons. Chaque groupe correspond donc à $r!$ permutations, ce qui
  donne $binom(n, r) = upright(P)_r^n / r!$.
] <prop-nombre-combinaisons>

Sur certaines calculatrices, les notations $zws_n P_r$ et $zws_n C_r$ désignent
respectivement les nombres de permutations et de combinaisons.

#example(title: [Choisir deux personnes])[
  Parmi trois amis, de combien de façons peut-on en inviter deux à un
  voyage?

  *Réponse.* Il y a $binom(3, 2) = 6 / 2! = 3$ choix. Si les amis sont
  $a$, $b$ et $c$, les groupes sont ${a, b}$, ${a, c}$ et ${b, c}$.
]

#example(title: [Tirage de type Lotto 6/49])[
  On tire six nombres distincts parmi 49. L'ordre est sans importance.
  Combien de grilles différentes peut-on former et quelle est la
  probabilité de trouver les six bons nombres avec une grille donnée?

  *Réponse.* Le nombre de grilles est $binom(49, 6) = 13 thin 983 thin 816$.
  Si les tirages sont équiprobables, une seule combinaison correspond à la
  grille donnée. Sa probabilité est $1 / (13 thin 983 thin 816)$.
]

#example(title: [Mains de poker], breakable: true)[
  + Combien de mains distinctes de cinq cartes peut-on tirer d'un jeu de
    52 cartes?

    *Réponse.* Une main est un groupe de cartes. Il y a
    $binom(52, 5) = 2 thin 598 thin 960$ mains distinctes.

  + Quelle est la probabilité d'obtenir exactement une paire?

    *Réponse.* On choisit la valeur de la paire parmi 13, puis ses
    deux couleurs parmi les quatre. On choisit trois valeurs distinctes
    parmi les douze restantes et une couleur pour chacune.
    $
    13 times binom(4, 2) times binom(12, 3) times 4^3 = 1 thin 098 thin 240.
    $
    Les mains étant équiprobables, la probabilité vaut
    $(1 thin 098 thin 240) / (2 thin 598 thin 960) approx 0\,423$.
]

#example(title: [Former un comité], breakable: true)[
  Un groupe de trente personnes doit choisir quatre représentants.

  + Combien de comités sans rôle distinct peut-il former?

    *Réponse.* $binom(30, 4) = 27 thin 405$.

  + Et si les postes sont président, vice-président, trésorier et secrétaire?

    *Réponse.* Attribuer les quatre postes revient à ordonner les quatre
    personnes. On obtient $upright(P)_4^30 = 657 thin 720$.

  + Et si le comité a un président et trois autres membres sans rôle distinct?

    *Réponse.* On choisit le président parmi les trente personnes et les
    trois membres parmi les vingt-neuf restantes, ce qui donne
    $30 times binom(29, 3) = 109 thin 620$. On peut aussi choisir les
    quatre membres, puis le président, ce qui donne $4 times binom(30, 4)$.
]

=== Théorème du binôme et identité de Pascal

// Partie 4, p. 80. Partie 5, p. 81.
#block(sticky: true)[
  #theorem(title: [Théorème du binôme])[
    Pour deux réels $x$ et $y$ et tout entier $n >= 0$,
    $ (x + y)^n = sum_(r=0)^n binom(n, r) x^r y^(n-r). $
  ] <theorem-module-01-58>
]

Le coefficient de $x^r y^(n-r)$ compte les façons de prendre $x$ dans
exactement $r$ des $n$ facteurs $(x + y)$.

#example(title: [Développer le carré d'une somme])[
  Que donne le théorème du binôme pour $n = 2$?

  *Réponse.* Les coefficients $binom(2, 0)$, $binom(2, 1)$ et $binom(2, 2)$
  valent respectivement 1, 2 et 1. On obtient
  $ (x + y)^2 = y^2 + 2 x y + x^2. $
]

#property(title: [Identités des coefficients binomiaux])[
  - *Symétrie.* Pour $0 <= r <= n$, on a $binom(n, r) = binom(n, n-r)$.
    Choisir les $r$ objets qu'on prend revient à choisir les $n-r$ objets
    qu'on laisse.
  - *Identité de Pascal.* On fixe un objet. Si on le choisit, il reste
    $r-1$ objets à prendre parmi $n-1$. Sinon, il en reste $r$ parmi $n-1$.
    Pour $1 <= r < n$,
    $ binom(n, r) = binom(n-1, r-1) + binom(n-1, r). $
  - *Nombre de sous-ensembles.* Un ensemble de $n$ éléments a
    $sum_(r=0)^n binom(n, r) = 2^n$ sous-ensembles. L'égalité s'obtient en
    prenant $x = y = 1$ dans le théorème du binôme.
] <prop-identites-binomiales>

// Partie 5, p. 87.
#text(size: 10pt)[
  Le support d'origine a été préparé avec Beamer et une classe fournie par
  Jérôme Soucy. Les définitions, exemples et figures s'appuient sur les
  diapositives d'Anne-Sophie Charest pour le cours STT-1000 et celles de
  Thierry Duchesne et d'Emmanuelle Reny-Nolin pour le cours STT-1900.
]
