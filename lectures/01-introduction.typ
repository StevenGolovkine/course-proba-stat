#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Sources : slides/Module_01/cours.typ et les notes pédagogiques du module.
#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Généralités sur les probabilités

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
  Reprenons les quatre expériences de @ex-espaces-echantillonnaux. Pour
  chacune, donnez l'ensemble des issues qui réalisent l'événement indiqué.

  + On lance un dé à six faces. L'événement est « obtenir un nombre pair ».

    *Réponse.* ${2, 4, 6}$.

  + On tire une carte parmi les quatre rois. L'événement est « tirer un roi
    noir ».

    *Réponse.* ${R suit.spade.filled, R suit.club.filled}$.

  + On compte les véhicules qui traversent un pont pendant une heure.
    L'événement est « compter moins de 100 véhicules ».

    *Réponse.* ${0, 1, dots.h, 99}$.

  + On mesure la quantité de pluie reçue par une station météo en automne.
    L'événement est « recevoir plus de 150~mm de pluie ».

    *Réponse.* $]150, +oo[$.
]

#definition(title: [Opérations et inclusion])[
  Soient $A$ et $B$ deux événements. 
  
  + Le *complément* $A^c$, aussi noté $overline(A)$, regroupe les issues où $A$ ne se réalise pas.
  
  + L'*inclusion* $B subset.eq A$ signifie que toute issue de $B$ appartient à $A$.
  
  + L'*intersection* $A inter B$ regroupe les issues communes à $A$ et $B$.
  
  + L'*union* $A union B$ regroupe les issues d'au moins un des deux événements.
] <def-operations-evenements>

#block(breakable: true)[
  Dans chaque diagramme, le rectangle représente l'espace échantillonnal
  $cal(U)$. La région bleue représente l'événement indiqué dans la légende
  ou, dans le cas de l'inclusion, l'événement $B$.

  #show figure.caption: set align(center)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.7em,
    figure(
      image("../figures/chapitre-01/complement.svg", width: 156pt,
        alt: "Toute la région du rectangle située à l'extérieur du cercle A est bleue."),
      caption: [Complément $A^c$.],
    ),
    figure(
      image("../figures/chapitre-01/inclusion.svg", width: 156pt,
        alt: "Le cercle B, coloré en bleu, est entièrement à l'intérieur du cercle A."),
      caption: [Inclusion $B subset.eq A$.],
    ),
    figure(
      image("../figures/chapitre-01/intersection.svg", width: 156pt,
        alt: "La région commune aux deux cercles A et B est bleue."),
      caption: [Intersection $A inter B$.],
    ),
    figure(
      image("../figures/chapitre-01/union.svg", width: 156pt,
        alt: "Les deux cercles A et B sont entièrement bleus, y compris leur partie commune."),
      caption: [Union $A union B$.],
    ),
  )
]

Dans l'exemple où l'on compte le nombre de véhicules traversant un pont, l'ensemble ${0}$ contient une issue possible, le passage de zéro véhicule. L'ensemble vide $emptyset$ ne contient aucune issue possible.

#property(title: [Inclusion et égalité])[
  Soient $A$, $B$ et $C$, trois événements. 

  + $emptyset subset.eq A subset.eq cal(U)$.

  + Si $A subset.eq B$ et $B subset.eq C$, alors $A subset.eq C$.

  + Deux événements sont égaux si et seulement si chacun est inclus dans l'autre, $A subset.eq B$ et $B subset.eq A$, quel que soit l'ordre dans lequel on énumère leurs éléments.
] <prop-inclusion>

#property(title: [Identités])[
  Pour tout événement $A$, on a les identités suivantes avec l'espace
  échantillonnal et l'ensemble vide :
  $
  A union emptyset &= A, & A union cal(U) &= cal(U), \
  A inter emptyset &= emptyset, & A inter cal(U) &= A.
  $
] <prop-identites-ensembles>

#property(title: [Associativité])[
  Pour tous événements $A$, $B$ et $C$, l'union et l'intersection sont
  associatives : 
  $
  A union (B union C) &= (A union B) union C, \
  A inter (B inter C) &= (A inter B) inter C.
  $
] <prop-associativite-ensembles>

#property(title: [Distributivité])[
  Pour tous événements $A$, $B$ et $C$, l'union est distributive par rapport
  à l'intersection, et l'intersection par rapport à l'union : 
  $
  A union (B inter C) &= (A union B) inter (A union C), \
  A inter (B union C) &= (A inter B) union (A inter C).
  $
] <prop-distributivite-ensembles>

#property(title: [Lois de De Morgan])[
  Soient $A$ et $B$ deux événements du même espace échantillonnal.

  + *Complément de l'union.* L'union $A union B$ se réalise si au moins
    un des deux événements se réalise. Son complément se réalise si
    aucun des deux ne se réalise. Il faut donc que $A^c$ et $B^c$ se
    réalisent tous les deux.
    $
    (A union B)^c = A^c inter B^c.
    $

  + *Complément de l'intersection.* L'intersection $A inter B$ se réalise
    si les deux événements se réalisent. Son complément se réalise si
    au moins un des deux événements ne se réalise pas. Cela correspond
    à la réalisation de $A^c$ ou de $B^c$, ou des deux.
    $
    (A inter B)^c = A^c union B^c.
    $
] <prop-de-morgan>

#definition(title: [Événements mutuellement exclusifs])[
  Deux événements $A$ et $B$ sont *disjoints* s'ils n'ont aucune issue
  en commun, i.e. si $A inter B = emptyset$.

  Des événements $A_1, dots.h, A_k$ sont *mutuellement exclusifs* si chaque
  paire d'événements distincts est disjointe. On dit qu'ils sont
  *disjoints deux à deux*.
  $
  A_i inter A_j = emptyset quad "pour tous" 1 <= i < j <= k.
  $
  Pour une issue donnée, au plus un de ces événements se réalise.
] <def-evenements-mutuellement-exclusifs>

#figure(
  image(
    "../figures/chapitre-01/evenements-mutuellement-exclusifs.svg",
    width: 340pt,
    alt: "À gauche, les trois cercles sont séparés. À droite, les cercles A et B se recoupent dans une région bleue, et le cercle C est à part.",
  ),
  caption: [
    À gauche, $A$, $B$ et $C$ sont mutuellement exclusifs. À droite, la
    région bleue représente les issues communes à $A$ et $B$, et
    $A inter B inter C = emptyset$.
  ],
)

#example(title: [Événements lors d'un lancer de dé])[
  On lance un dé à six faces. Les événements « obtenir un nombre pair »,
  « obtenir 5 » et « obtenir 1 » sont-ils mutuellement exclusifs?

  *Réponse.* Les ensembles d'issues ${2, 4, 6}$, ${5}$ et ${1}$ sont disjoints deux à deux, donc ils sont mutuellement exclusifs.
]

#example(title: [Événements liés à la quantité de pluie])[
  On mesure la quantité de pluie. On considère les événements $A$ : « recevoir plus de 150~mm », $B$ : « recevoir moins de 175~mm » et $C$ : « recevoir entre 200 et 300~mm ».

  *Réponse.* Une quantité de 160~mm réalise à la fois $A$ et $B$, donc leur intersection est non vide. De plus, $C$ est inclus dans $A$, de sorte que $A inter C = C$. Seule l'intersection $B inter C$ est vide. Ils ne sont donc pas mutuellement exclusifs.
]

== Axiomes et calcul des probabilités

// Partie 1, p. 18–21.
Les probabilités peuvent être estimées à partir d'observations ou déduites
des conditions de l'expérience et des hypothèses du modèle. Elles obéissent
aux mêmes axiomes dans chaque cas.

#definition(title: [Probabilité])[
  Soit $cal(U)$ l'espace échantillonnal d'une expérience aléatoire $cal(E)$. Une
  *probabilité* $prob$ associe à chaque événement $A$, un nombre $prob(A)$,
  appelé probabilité de $A$. La fonction $prob$ satisfait les trois
  axiomes suivants @ross2014initiation :

  + *Bornes.* Pour tout événement $A$, on a $0 <= prob(A) <= 1$.
  + *Normalisation.* L'événement certain a une probabilité de 1,
    soit $prob(cal(U)) = 1$.
  + *Additivité dénombrable.* Pour toute suite $A_1, A_2, dots.h$
    d'événements mutuellement exclusifs, on a
    $ prob(union.big_(i=1)^oo A_i) = sum_(i=1)^oo prob(A_i). $
] <definition-module-01-11>

// Partie 2, p. 22–27.
#property(title: [Conséquences des axiomes])[
  Soit $prob$ une probabilité sur un espace échantillonnal $cal(U)$.

  + *Événement impossible.* L'ensemble vide a une probabilité nulle,
    $prob(emptyset) = 0$.
  + *Additivité finie.* Pour des événements $A_1, dots.h, A_k$ mutuellement
    exclusifs, on a
    $ prob(A_1 union dots.h union A_k) = sum_(i=1)^k prob(A_i). $
  + *Complément.* Pour tout événement $A$, on a $prob(A^c) = 1 - prob(A)$.
  + *Monotonie.* Si l'événement $A$ est inclus dans $B$, alors
    $prob(A) <= prob(B)$.
] <prop-consequences-axiomes>

#proof[
  *Événement impossible.* La suite $cal(U), emptyset, emptyset, dots.h$
  est disjointe deux à deux et son union est $cal(U)$. Par additivité
  dénombrable, $prob(cal(U)) = prob(cal(U)) + sum_(i=2)^oo prob(emptyset)$.
  La série est donc nulle et ses termes sont non négatifs, d'où $prob(emptyset) = 0$.

  *Additivité finie.* On prolonge la liste $A_1, dots.h, A_k$ par des
  ensembles vides. La suite obtenue est toujours disjointe deux à deux
  et son union est celle des $k$ premiers événements. L'additivité
  dénombrable donne la formule annoncée, puisque $prob(emptyset) = 0$.

  *Complément.* Les événements $A$ et $A^c$ sont disjoints et leur union
  est $cal(U)$. Par additivité finie,
  $ prob(A) + prob(A^c) = prob(cal(U)) = 1. $
  On en déduit $prob(A^c) = 1 - prob(A)$.

  *Monotonie.* Si $A subset.eq B$, alors $B$ est l'union des événements
  disjoints $A$ et $B inter A^c$. Par additivité finie et puisque
  $prob(B inter A^c) >= 0$, on obtient
  $ prob(B) = prob(A) + prob(B inter A^c) >= prob(A). $
]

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
  Soient $k >= 1$ un entier et $A_1, dots.h, A_k$ des événements d'un même
  espace échantillonnal $cal(U)$. La probabilité de leur union est donnée par
  $
  prob(union.big_(i=1)^k A_i)
  = sum_(m=1)^k (-1)^(m-1)
  sum_(1 <= i_1 < dots.h.c < i_m <= k) prob(A_(i_1) inter dots.h.c inter A_(i_m)).
  $
] <thm-inclusion-exclusion>

Pour chaque $m$, la somme intérieure parcourt tous les choix de $m$ indices distincts. On additionne les probabilités des événements pris seuls, on soustrait celles des intersections deux à deux, puis on alterne les signes jusqu'à l'intersection des $k$ événements.


*Cas $k = 2$.* Pour deux événements $A$ et $B$, on obtient
$
prob(A union B) = prob(A) + prob(B) - prob(A inter B).
$
Dans la somme $prob(A) + prob(B)$, les issues communes à $A$ et à $B$
sont comptées deux fois. On soustrait donc la probabilité de leur
intersection une fois.

*Cas $k = 3$.* Pour trois événements $A$, $B$ et $C$, on obtient
$
prob(A union B union C) &= prob(A) + prob(B) + prob(C) \
  & quad - prob(A inter B) - prob(A inter C) - prob(B inter C) \
  & quad + prob(A inter B inter C).
$
Les issues communes aux trois événements sont ajoutées trois fois dans
les probabilités individuelles, puis soustraites trois fois dans les
intersections deux à deux. On ajoute donc la probabilité de
l'intersection triple pour les compter une fois.

#figure(
  image(
    "../figures/chapitre-01/inclusion-exclusion.svg",
    width: 420pt,
    alt: "Dans les deux diagrammes, une région qui appartient à un seul événement porte 1, et une région commune à exactement deux événements porte 2 moins 1. Dans le diagramme à trois événements, l'intersection triple porte 3 moins 3 plus 1.",
  ),
  caption: [
    Décompte des régions pour $k = 2$ à gauche et $k = 3$ à droite. Chaque
    calcul indique les ajouts et les retraits de la formule. Toute issue
    de l'union est finalement comptée une fois.
  ],
)

// Partie 2, p. 28–29 et corrigés p. 83 et 86.
#example(title: [Défauts d'un téléphone])[
  On considère les événements $A$ : « la caméra est défectueuse » et $B$ : « la batterie a une autonomie insuffisante ». Chez Apple, on a
  $prob(A) = 0.05$, $prob(B) = 0.20$ et $prob(A union B) = 0.23$.

  + Quelle est la probabilité que la batterie ait une autonomie suffisante ?

    *Réponse.* $prob(B^c) = 1 - 0.20 = 0.80$.

  + Quelle est la probabilité que les deux problèmes soient présents?

    *Réponse.* $prob(A inter B) = 0.05 + 0.20 - 0.23 = 0.02$.

  + Quelle est la probabilité qu'aucun des deux problèmes ne survienne?

    *Réponse.*  L'événement « aucun des deux » correspond à $A^c inter B^c$. Par la loi de De Morgan,  $A^c inter B^c = (A union B)^c$. Sa probabilité est donc $1 - 0.23 = 0.77$.
]

// Partie 2, p. 30–32 et corrigé p. 83.
#example(title: [Lunettes, portable et satisfaction], breakable: true)[
  À l'Université, 55 % des étudiants portent des lunettes, 70 % possèdent un laptop et 75 % sont satisfaits de leurs études. On note $L$, $O$ et $S$ ces trois événements pour un étudiant choisi au hasard.

  + Quelle est la probabilité que l'étudiant ne porte pas de lunettes?

    *Réponse.* $prob(L^c) = 1 - 0.55 = 0.45$.

  + Peut-on calculer la probabilité qu'il porte des lunettes et soit
    satisfait de ses études?

    *Réponse.* Les proportions données laissent $prob(L inter S)$
    indéterminée. Il faut une information sur le recoupement de $L$ et $S$.

  On apprend, de plus, que 35 % des étudiants portent des lunettes et possèdent un
  laptop, que 30 % cumulent les trois caractéristiques et que 5 %
  portent des lunettes, sont insatisfaits et n'ont pas de laptop.

  #figure(
    grid(
      columns: (auto, auto),
      column-gutter: 1.2em,
      align: horizon,
      image(
        "../figures/chapitre-01/lunettes-portable-satisfaction.svg",
        width: 165pt,
        alt: "Diagramme de Venn des événements L, O et S. Les 5 % sont dans L seul. Les 30 % sont à l'intersection des trois cercles. La région bleue couvre toute l'intersection de L et O, y compris ces 30 %.",
      ),
      align(left, stack(
        spacing: 0.45em,
        [$prob(L) = 55 thin %$],
        [$prob(O) = 70 thin %$],
        [$prob(S) = 75 thin %$],
        [$prob(L inter O) = 35 thin %$ (zone bleue)],
      )),
    ),
    caption: [
      Données de l'énoncé. Les 35~% de la zone bleue comprennent les 30~%
      de l'intersection des trois événements.
    ],
  )

  #enum(start: 3,
    [
      Quelle est maintenant la probabilité que l'étudiant porte des lunettes
      et soit satisfait de ses études?

      *Réponse.* Les étudiants portant des lunettes qui possèdent un laptop et sont satisfaits comptent pour $prob(L inter O inter S) = 0.30$. Ceux portant des lunettes qui sont satisfaits sans laptop comptent pour $prob(L inter O^c inter S) = prob(L) - prob(L inter O) - prob(L inter O^c inter S^c) = 0.55 - 0.35 - 0.05 = 0.15$. Donc $prob(L inter S) = prob(L inter O inter S) + prob(L inter O^c inter S) = 0.30 + 0.15 = 0.45$.
    ],
    [
      Quelle est la probabilité qu'il soit satisfait et sans lunettes?

      *Réponse.* $prob(L^c inter S) = prob(S) - prob(L inter S) =
      0.75 - 0.45 = 0.30$.
    ],
    [
      #block(breakable: false)[
        Quelle est la probabilité qu'il soit satisfait, sans lunettes et
        possède un portable?

        *Réponse.* Appelons $x$ la probabilité de cette région. Le diagramme
        permet de compléter les autres régions.
        $
        prob(L inter O inter S^c) &= prob(L inter O) - prob(L inter O inter S) = 0.35 - 0.30 = 0.05, \
        prob(L^c inter O inter S^c) &= prob(L inter O) - prob(L^c inter O inter S) = 0.35 - x, \
        prob(L^c inter O^c inter S) &= prob(S) - prob(L inter O^c inter S) - prob(L inter O inter S) - prob(L^c inter O inter S) = 0.30 - x, \
        prob(L^c inter O^c inter S^c) &= prob(cal(U)) - prob(L union O union S) = x - 0.20.
        $
        La non-négativité de ces probabilités impose
        $0.20 <= x <= 0.30$. Les données permettent donc plusieurs valeurs
        de $x$.
      ]
    ],
    [
      Quelle est la probabilité qu'il soit satisfait ou porte des lunettes?

      *Réponse.* $prob(L union S) = prob(L) + prob(S) - prob(L inter S) = 0.55 + 0.75 - 0.45 = 0.85$.
    ],
  )
] <ex-lunettes-portable-satisfaction>

== Probabilités conditionnelles

// Partie 2, p. 35–37.

  #definition(title: [Probabilité conditionnelle])[
    Soit $A$ et $B$ deux événements dans $cal(U)$ tels que $prob(B) > 0$. La probabilité de $A$ sachant que $B$ s'est réalisé est $ prob(A divides B) = frac(prob(A inter B), prob(B)). $
    On appelle cette probabilité, la probabilité conditionnelle de $A$ sachant $B$.
    On peut l'interpréter comme la probabilité de $A$ dans l'univers restreint à $B$.
  ] <def-probabilite-conditionnelle>

  #figure(
    image(
      "../figures/chapitre-01/probabilite-conditionnelle.svg",
      width: 170pt,
      alt: "Deux cercles A et B se recoupent. Le cercle B est entièrement coloré en bleu et sa partie commune avec A est en bleu foncé. Le contour de A est en pointillés à l'extérieur de B.",
    ),
    caption: [
      Lorsqu'on sait que $B$ s'est réalisé, le cercle bleu $B$ entier sert
      d'univers de référence. On divise la probabilité de la zone foncée
      $A inter B$ par celle de $B$.
    ],
  )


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
  Si $prob(B) > 0$, on déduit de @def-probabilite-conditionnelle que
  $ prob(A inter B) = prob(A divides B) prob(B). $
  Si $prob(A) > 0$, on peut aussi écrire que
  $ prob(A inter B) = prob(B divides A) prob(A). $
] <prop-regle-multiplication>

#example(title: [Restreindre l'univers])[
  Dans un diagramme de Venn, les probabilités sont $0.10$ pour $A$ seul,
  $0.20$ pour $A inter B$, $0.30$ pour $B$ seul et $0.40$ hors de l'union.

  #figure(
    image(
      "../figures/chapitre-01/restreindre-univers.svg",
      width: 130pt,
      alt: "Les quatre régions du diagramme portent les probabilités 0.10 pour A seul, 0.20 pour l'intersection, 0.30 pour B seul et 0.40 à l'extérieur des deux cercles. Les deux régions de B sont en bleu.",
    ),
    caption: [Sachant $B$, on retient les deux régions bleues, de probabilités $0.20$ et $0.30$.],
  )

  Quelle est la probabilité de $A$ sachant $B$?

  *Réponse.* Avant de savoir que $B$ s'est réalisé, $prob(A) = 0.30$. Et,
  $ prob(A divides B) = frac(0.20, 0.20 + 0.30) = 0.40. $
]

// Partie 2, p. 33 et corrigé p. 83.
#example(title: [Retour sur les lunettes et le portable])[
  Dans @ex-lunettes-portable-satisfaction, on a obtenu
  $prob(L inter S) = 0.45$ et $prob(L inter O) = 0.35$.

  + Sachant que l'étudiant est satisfait de ses études, quelle est la
    probabilité qu'il porte des lunettes?

    *Réponse.* $ prob(L divides S) = frac(prob(L inter S), prob(S)) = frac(0.45, 0.75) = 0.60. $

  + Sachant qu'il porte des lunettes, quelle est la probabilité qu'il
    possède un portable?

    *Réponse.* $ prob(O divides L) = frac(prob(L inter O), prob(L)) = frac(0.35, 0.55) approx 0.636. $
]

// Partie 2, p. 38–39 et corrigé p. 83.
#example(title: [Pièces électroniques et usines], breakable: true)[
  Une entreprise reçoit 70 % de ses pièces de l'usine A et le reste de l'usine B. Parmi toutes les pièces, 25 % sont défectueuses et 10 % viennent de l'usine A et sont défectueuses. Pour une pièce choisie au hasard, on note $A$, l'événement « la pièce vient de l'usine A » et $B$ l'événement « la pièce vient de l'usine B » et $D$ l'événement « la pièce est défectueuse ».

  + Sachant que la pièce vient de l'usine A, quelle est la probabilité
    qu'elle soit défectueuse?

    *Réponse.* $ prob(D divides A) = frac(prob(D inter A), prob(A)) = frac(0.10, 0.70) = 1/7. $

  + Sachant que la pièce est défectueuse, quelle est la probabilité
    qu'elle provienne de l'usine B?

    *Réponse.* Les pièces défectueuses se répartissent entre les deux
    usines. On obtient $prob(B inter D) = prob(D) - prob(D inter A) = 0.25 - 0.10 = 0.15$, puis
    $ prob(B divides D) = frac(prob(B inter D), prob(D)) = frac(0.15, 0.25) = 0.60. $

  #align(center)[#illustration(image("../figures/chapitre-01/pieces-usines.svg",
    alt: "Deux moitiés représentent les usines A et B. Dans l'ellipse D, les régions portent 0.10 pour A et 0.15 pour B. Hors de D, elles portent 0.60 pour A et 0.15 pour B."),
    h: 120pt)]
]


// Partie 2, p. 40 et corrigé p. 86.
#block(breakable: false)[
  #property(title: [Conditionnement lorsque $B subset.eq A$])[
    Si $B subset.eq A$ et $prob(B) > 0$, alors $prob(A divides B) = 1$.
  ]

  #grid(
    columns: (1fr, 166pt),
    column-gutter: 1.2em,
    align: horizon,
    proof[
      Comme $B subset.eq A$, l'intersection $A inter B$ est égale à $B$.
      Par définition,
      $ prob(A divides B) = frac(prob(B), prob(B)) = 1. $
    ],
    figure(
      image(
        "../figures/chapitre-01/conditionnement-b-inclus-a.svg",
        width: 100pt,
        alt: "Le cercle B est entièrement en bleu foncé à l'intérieur du cercle A. Toute issue de B appartient à A.",
      ),
      caption: [Tout $B$ est favorable.],
    ),
  )
]

#block(breakable: false)[
  #property(title: [Conditionnement lorsque $A subset.eq B$])[
    Si $A subset.eq B$ et $prob(B) > 0$, alors
    $ prob(A divides B) = frac(prob(A), prob(B)) >= prob(A). $
  ]

  #grid(
    columns: (1fr, 166pt),
    column-gutter: 1.2em,
    align: horizon,
    proof[
      Comme $A subset.eq B$, on a $A inter B = A$. La définition donne
      $prob(A divides B) = prob(A) / prob(B)$. Puisque $0 < prob(B) <= 1$,
      le quotient est supérieur ou égal à $prob(A)$.
    ],
    figure(
      image(
        "../figures/chapitre-01/conditionnement-a-inclus-b.svg",
        width: 100pt,
        alt: "Le cercle A, en bleu foncé, est entièrement à l'intérieur du cercle B, en bleu clair.",
      ),
      caption: [La zone foncée est $A$.],
    ),
  )
]

#block(breakable: false)[
  #property(title: [Conditionnement lorsque $A$ et $B$ sont disjoints])[
    Si $A inter B = emptyset$ et $prob(B) > 0$, alors $prob(A divides B) = 0$.
  ]

  #grid(
    columns: (1fr, 166pt),
    column-gutter: 1.2em,
    align: horizon,
    proof[
      Les événements sont disjoints, donc
      $prob(A inter B) = prob(emptyset) = 0$. Par définition,
      $ prob(A divides B) = frac(0, prob(B)) = 0. $
    ],
    figure(
      image(
        "../figures/chapitre-01/conditionnement-evenements-disjoints.svg",
        width: 100pt,
        alt: "Le cercle B, en bleu clair, ne recoupe pas le cercle A.",
      ),
      caption: [L'intersection est vide.],
    ),
  )
]

== Indépendance

// Partie 3, p. 41–44.
#definition(title: [Indépendance de deux événements])[
  Deux événements $A$ et $B$ sont *indépendants*, ce qu'on note $A perp B$,
  si
  $ prob(A inter B) = prob(A) prob(B). $
] <def-independance>

#property(title: [Indépendance et conditionnement])[
  Lorsque $prob(B) > 0$, les événements $A$ et $B$ sont indépendants si et seulement si $prob(A divides B) = prob(A)$.  Lorsque $prob(A) > 0$, on a de même que l'indépendance équivaut à $prob(B divides A) = prob(B)$.
] <prop-independance-conditionnement>

#example(title: [Un dé et une pièce])[
  On lance un dé équilibré et une pièce équilibrée dans des conditions
  où les douze couples d'issues sont équiprobables. Obtenir 6 au dé et
  obtenir face à la pièce sont-ils des événements indépendants?

  *Réponse.* Leur intersection a une probabilité de $prob(A inter B) = 1/12$ car les événements sont équiprobables, égale au produit de leurs probabilités $prob(A) prob(B) = 1/6 times 1/2$. Les événements sont donc indépendants.
]

#block(breakable: false)[
  #property(title: [Disjonction et indépendance])[
    Deux événements disjoints $A$ et $B$ de probabilités strictement
    positives sont dépendants.
  ]

  #proof[
    Puisque $A inter B = emptyset$, on a $prob(A inter B) = 0$. Or
    $prob(A) prob(B) > 0$. L'égalité de la @def-independance n'est donc
    pas satisfaite.
  ]
]

#block(breakable: false)[
  #property(title: [Inclusion et indépendance])[
    Si $A subset.eq B$, $prob(A) > 0$ et $prob(B) < 1$, alors $A$ et $B$
    sont dépendants.
  ]

  #proof[
    L'inclusion implique $prob(B) >= prob(A) > 0$ et $A inter B = A$.
    Puisque $prob(B) < 1$, on obtient
    $ prob(A divides B) = frac(prob(A), prob(B)) > prob(A). $
  ]
]


#block(breakable: false)[
  #definition(title: [Indépendance mutuelle])[
    Les événements $A_1, dots.h, A_k$ sont *mutuellement indépendants* (ou *totalement indépendants*, selon Ross @ross2014initiation) si, pour tout groupe de $m$ événements de la famille ($2 <= m <= k$), la probabilité de leur intersection est égale au produit de leurs probabilités.
    $
    prob(inter.big_(j=1)^m A_(i_j)) = product_(j=1)^m prob(A_(i_j))
    quad "pour" 1 <= i_1 < dots.h.c < i_m <= k.
    $
  ] <definition-module-01-30>

  *Cas de trois événements.* Pour vérifier l'indépendance mutuelle de
  $A$, $B$ et $C$, on applique la définition à chacune des trois paires
  et à l'intersection des trois événements.
  $
  prob(A inter B) &= prob(A) prob(B), \
  prob(A inter C) &= prob(A) prob(C), \
  prob(B inter C) &= prob(B) prob(C), \
  prob(A inter B inter C) &= prob(A) prob(B) prob(C).
  $
]


// Partie 3, p. 45–46 et corrigé p. 83.
#example(title: [Vérifier l'indépendance dans un diagramme de Venn])[
  #grid(
    columns: (1fr, 140pt),
    column-gutter: 1.2em,
    align: horizon,
    [
      Les événements $A$ et $B$ du diagramme sont-ils indépendants?

      *Réponse.* On lit $prob(A inter B) = 0.21$. En additionnant les
      régions, on obtient $prob(A) = 0.09 + 0.21 = 0.30$ et
      $prob(B) = 0.49 + 0.21 = 0.70$. Leur produit vaut $0.21$. Donc $A$ et $B$ sont indépendants.
    ],
    image(
      "../figures/chapitre-01/independance.svg",
      width: 100%,
      alt: "Les probabilités sont 0.09 dans A seul, 0.21 à l'intersection, 0.49 dans B seul et 0.21 hors de l'union.",
    ),
  )
]

#example(title: [Indépendance deux à deux])[
  #grid(
    columns: (1fr, 140pt),
    column-gutter: 1.2em,
    align: horizon,
    [
      Que peut-on conclure sur l'indépendance deux à deux et l'indépendance
      mutuelle des événements $A$, $B$ et $C$ du diagramme?

      *Réponse.* Chaque événement a une probabilité de $0.50$ et chaque
      intersection de deux événements a une probabilité de $0.25$, égale à
      $0.50 times 0.50$. Les événements sont indépendants deux à deux.
      L'intersection triple a une probabilité de $0.25$, alors que le produit
      des trois probabilités vaut $0.125$. L'indépendance mutuelle échoue.
    ],
    image(
      "../figures/chapitre-01/independance-deux-a-deux.svg",
      width: 100%,
      alt: "Les régions à un seul événement et l'intersection triple ont chacune une probabilité de 0.25. Les régions à exactement deux événements et la région hors de l'union ont une probabilité de 0.",
    ),
  )
]

== Partitions, probabilités totales et théorème de Bayes

// Partie 3, p. 47–52.
#definition(title: [Partition de l'espace échantillonnal])[
  Des événements non vides $B_1, dots.h, B_k$ forment une *partition* de
  l'espace échantillonnal $cal(U)$ si les deux conditions suivantes sont
  satisfaites.

  + Ils sont disjoints deux à deux :
    $ B_i inter B_j = emptyset quad "pour tout" 1 <= i < j <= k. $
  + Leur union couvre l'espace échantillonnal entier :
    $ union.big_(i=1)^k B_i = cal(U). $

  Chaque issue appartient à exactement un $B_i$.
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
  Les bandes $B_1, dots.h, B_5$ forment une partition de $cal(U)$ et le
  contour violet délimite $A$. Décomposez $A$ selon cette partition. Quelles
  probabilités faut-il additionner pour obtenir $prob(A)$?

  #align(center,
    image(
      "../figures/chapitre-01/decomposition-partition.svg",
      width: 310pt,
      alt: "Le rectangle de l'espace échantillonnal est divisé en cinq bandes. L'ovale A traverse seulement les bandes B2, B3 et B4. Ses trois intersections sont en vert, bleu et orange.",
    ),
  )

  *Réponse.* $A inter B_1$ et $A inter B_5$ sont vides. Les trois morceaux
  colorés occupent des bandes disjointes. Leurs probabilités s'additionnent.
  $
  A &= (A inter B_2) union (A inter B_3) union (A inter B_4), \
  prob(A) &= prob(A inter B_2) + prob(A inter B_3) + prob(A inter B_4).
  $
]

#theorem(title: [Loi des probabilités totales])[
  Soit $B_1, dots.h, B_k$ une partition de $cal(U)$ telle que $prob(B_i) > 0$
  pour tout $i$. Pour tout événement $A$,
  $ prob(A) = sum_(i=1)^k prob(B_i) prob(A divides B_i). $
] <theorem-module-01-38>


L'égalité du @theorem-module-01-38 découle de la règle de multiplication appliquée à chaque terme de la somme du @thm-decomposition-partition. Pour la partition formée de $B$ et $B^c$, avec $0 < prob(B) < 1$, cela donne
$ prob(A) = prob(B) prob(A divides B) + prob(B^c) prob(A divides B^c). $


// Partie 3, p. 53–54 et corrigé p. 84.
#example(title: [Humeur et enseignement])[
  Une personne enseigne bien 90 % du temps lorsqu'elle est de bonne humeur
  et 20 % du temps autrement. Elle est de bonne humeur 75 % du temps.
  Notons $H$, l'événement « être de bonne humeur » et $E$, l'événement « bien enseigner ».

  + Quelle est la probabilité qu'elle soit de mauvaise humeur et enseigne mal?

    *Réponse.* 
    $ prob(H^c inter E^c) = prob(H^c) times (1 - prob(E divides H^c)) = 0.25 times (1 - 0.20) = 0.20. $

  + Quelle est la probabilité qu'elle enseigne bien?

    *Réponse.* En appliquant la loi des probabilités totales à $H$ et à
    $H^c$, on obtient
    $ prob(E) = prob(H) prob(E divides H) + prob(H^c) prob(E divides H^c) = 0.75 times 0.90 + 0.25 times 0.20 = 0.725. $
] <ex-humeur-enseignement>

// Partie 3, p. 55–57 et corrigé p. 84.
#example(title: [Durée de vie des viaducs], breakable: true)[
  Dans un pays, 50 % des viaducs sont en béton de type A, 30 % en béton
  de type B et 20 % en d'autres matériaux. Respectivement 90 %, 80 % et
  70 % des viaducs de chaque catégorie résistent plus de dix ans sans
  travaux majeurs. Notons $A$, $B$ et $C$ les événements associés aux
  trois catégories et $R$ l'événement « résister plus de dix ans sans
  travaux majeurs ».

  + #block(breakable: false)[
      Comment représenter cette situation par un arbre et un diagramme de Venn?

      *Réponse.* L'arbre distingue d'abord les matériaux, puis leur résistance.
      On multiplie les probabilités le long de chaque chemin pour obtenir
      la probabilité de la région correspondante du diagramme. Par exemple,
      $prob(A inter R) = 0.50 times 0.90 = 0.45$.

      #show figure.caption: set align(center)
      #grid(
        columns: (1.3fr, 1fr),
        column-gutter: 1em,
        align: horizon,
        figure(
          image(
            "../figures/chapitre-01/viaducs-arbre.svg",
            width: 100%,
            alt: "L'arbre se divise en A, B et C de probabilités 0.50, 0.30 et 0.20. Pour A, les branches R et R complément portent 0.90 et 0.10, avec des feuilles à 0.45 et 0.05. Pour B, les branches portent 0.80 et 0.20, avec des feuilles à 0.24 et 0.06. Pour C, les branches portent 0.70 et 0.30, avec des feuilles à 0.14 et 0.06.",
          ),
          caption: [Arbre de probabilités.],
        ),
        figure(
          image(
            "../figures/chapitre-01/viaducs-venn.svg",
            width: 100%,
            alt: "Le rectangle est divisé en trois bandes A, B et C. L'ovale bleu R contient 0.45, 0.24 et 0.14. Hors de l'ovale, les intersections de ces bandes avec le complément de R valent 0.05, 0.06 et 0.06.",
          ),
          caption: [Diagramme de Venn. L'ovale bleu représente $R$.],
        ),
      )
    ]

  + Quelle est la probabilité qu'un viaduc pris au hasard résiste plus de
    dix ans sans travaux majeurs?

    *Réponse.* On additionne les probabilités des trois régions de $R$.
    $
    prob(R) &= prob(A inter R) + prob(B inter R) + prob(C inter R) \
            &= 0.50 times 0.90 + 0.30 times 0.80 + 0.20 times 0.70 \
            &= 0.45 + 0.24 + 0.14 = 0.83.
    $
] <ex-viaducs>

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
  = frac(prob(A inter B_j), prob(A))
  = frac(prob(A divides B_j) prob(B_j), sum_(i=1)^k prob(A divides B_i) prob(B_i)).
  $
] <theorem-module-01-45>

La règle de multiplication (@prop-regle-multiplication) donne le
numérateur $prob(A inter B_j)$. La loi des probabilités totales
(@theorem-module-01-38) donne le dénominateur $prob(A)$.

#example(title: [Bonne humeur après un cours réussi])[
  Dans l'@ex-humeur-enseignement sur l'humeur, quelle est la probabilité que la personne soit de bonne humeur, sachant qu'elle enseigne bien?

  *Réponse.* Parmi les situations où elle enseigne bien, on calcule la part
  où elle est de bonne humeur.
  $
  prob(H divides E) = frac(prob(E divides H)prob(H), prob(E divides H)prob(H) + prob(E divides H^c)prob(H^c)) = frac(0.75 times 0.90, 0.725) = 27/29 approx 0.931.
  $
  L'observation fait passer la probabilité de bonne humeur de 75 %
  à environ 93 %.
]

#example(title: [Matériau d'un viaduc])[
  Reprenons les données de l'@ex-viaducs.

  + Sachant qu'un viaduc a résisté plus de dix ans sans travaux majeurs,
    quelle est la probabilité qu'il soit en béton de type B?

    *Réponse.* Cette information correspond à $R$. Par Bayes,
    $
    prob(B divides R)
      = frac(prob(R divides B) prob(B), prob(R))
      = frac(0.80 times 0.30, 0.83) = 24/83 approx 0.289.
    $

  + Quelle est la probabilité qu'il soit en béton de type B si l'on sait
    qu'il n'a pas résisté plus de dix ans sans travaux majeurs?

    *Réponse.* Cette information correspond à $R^c$. Par Bayes,
    $
    prob(B divides R^c)
      = frac(prob(R^c divides B) prob(B), prob(R^c))
      = frac(0.20 times 0.30, 1 - 0.83) = 6/17 approx 0.353.
    $
]

== Dénombrement et coefficients binomiaux

=== Principe de multiplication et permutations

// Partie 4, p. 63–70 et corrigé p. 84.
#property(title: [Principe de multiplication des choix])[
  Une sélection complète consiste à faire un choix à chacune des $k$
  étapes successives. Supposons qu'à l'étape $i$, il y ait exactement
  $n_i$ choix possibles, quels que soient les choix effectués aux étapes
  précédentes. Le nombre de sélections complètes est alors $n_1 times n_2 times dots.h.c times n_k.$
] <prop-multiplication-choix>

#example(title: [Codes postaux canadiens])[
  Un code postal canadien suit le format « ANA NAN », où A désigne une
  lettre majuscule et N un chiffre de 0 à 9. Les lettres D, F, I, O, Q et U
  sont exclues à toutes les positions. Les lettres W et Z sont aussi
  exclues de la première position @statcan2020codespostaux.
  Combien de combinaisons respectent ces règles de format?

  *Réponse.* La première position admet $26 - 8 = 18$ lettres et chacune
  des deux autres positions alphabétiques admet $26 - 6 = 20$ lettres.
  Chaque position numérique offre 10 choix. Le principe de
  multiplication donne
  $ 18 times 10 times 20 times 10 times 20 times 10 = 7 thin 200 thin 000. $
]

#definition(title: [Permutation])[
  Une *permutation de $r$ objets parmi $n$* est une liste ordonnée de
  $r$ objets distincts, choisis parmi les $n$ objets disponibles.
] <definition-module-01-49>

#block(breakable: false)[
  #definition(title: [Nombre de permutations])[
    Pour des entiers $n$ et $r$ tels que $0 <= r <= n$, on note
    $upright(P)_r^n$, le *nombre de permutations de $r$ objets parmi $n$*.
    Il compte les listes ordonnées de $r$ objets distincts et vaut
    $ upright(P)_r^n = frac(n!, (n-r)!). $
    Lorsque $r = n$, on obtient $n!$. Lorsque $r = 0$, on obtient $1$,
    car il existe une seule liste vide.
  ] <prop-nombre-permutations>

  Pour $r >= 1$, il reste $n - i + 1$ choix à la position $i$ après les
  $i - 1$ premiers choix. Le principe de multiplication donne ainsi
  $upright(P)_r^n = n (n - 1) dots.h.c (n - r + 1)$.
]

#example(title: [Attribuer des gâteaux])[
  Il reste trois gâteaux de saveurs différentes, chocolat, vanille et
  café. De combien de façons peut-on en attribuer un à chacune de deux
  personnes?

  *Réponse.* $upright(P)_2^3 = 3 times 2 = 6$. En notant $C$, $V$ et
  $K$ les différentes saveurs, on obtient $(C,V)$, $(C,K)$, $(V,C)$, $(V,K)$, $(K,C)$ et $(K,V)$. Les couples $(C,V)$ et $(V,C)$ représentent des attributions différentes.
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

#block(breakable: false)[
  #definition(title: [Nombre de combinaisons])[
    Pour des entiers $n$ et $r$ tels que $0 <= r <= n$, on note
    $binom(n, r)$ ou $upright(C)_r^n$, le *nombre de combinaisons de $r$
    objets parmi $n$*. Il est donné par
    $ binom(n, r) = upright(C)_r^n = frac(n!, r! (n-r)!). $
  ] <prop-nombre-combinaisons>

  Chaque combinaison donne $r!$ permutations, une pour chaque ordre
  possible de ses $r$ objets. On divise donc le nombre de permutations
  par $r!$ pour obtenir 
  $ binom(n, r) = upright(P)_r^n / r!. $
]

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
  grille donnée. Sa probabilité est $frac(1, 13 thin 983 thin 816, style: "horizontal")$.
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
    binom(13, 1) times binom(4, 2) times binom(12, 3) times binom(4, 1)^3 = 1 thin 098 thin 240.
    $
    Les mains étant équiprobables, la probabilité vaut
    $(1 thin 098 thin 240) / (2 thin 598 thin 960) approx 0.423$.
]

#example(title: [Former un comité], breakable: true)[
  Un groupe de trente personnes doit choisir quatre représentants.

  + Combien de comités sans rôle distinct peut-il former?

    *Réponse.* $binom(30, 4) = 27 thin 405$.

  + Et si les postes sont président, vice-président, trésorier et secrétaire?

    *Réponse.* Attribuer les quatre postes revient à ordonner les quatre
    personnes. On obtient $upright(P)_4^30 = 30 times 29 times 28 times 27 = 657 thin 720$.

  + Et si le comité a un président et trois autres membres sans rôle distinct?

    *Réponse.* On choisit le président parmi les trente personnes et les
    trois membres parmi les vingt-neuf restantes, ce qui donne
    $upright(P)_1^30 times binom(29, 3) = 109 thin 620$. On peut aussi choisir les quatre membres, puis le président, ce qui donne $binom(30, 4) times upright(P)_1^4 = 109 thin 620$.
]

=== Théorème du binôme et identité de Pascal

// Partie 4, p. 80. Partie 5, p. 81.
#block(breakable: false)[
  #property(title: [Symétrie des coefficients binomiaux])[
    Pour des entiers $n$ et $r$ tels que $0 <= r <= n$,
    $ binom(n, r) = binom(n, n-r). $
  ] <prop-identites-binomiales>

  #proof[
    Puisque $0 <= r <= n$, on a aussi $0 <= n-r <= n$. La formule
    factorielle donne
    $
    binom(n, n-r)
      = frac(n!, (n-r)! (n-(n-r))!)
      = frac(n!, (n-r)! r!)
      = frac(n!, r! (n-r)!)
      = binom(n, r).
    $
  ]
]

#block(breakable: false)[
  #property(title: [Identité de Pascal])[
    Pour des entiers $n$ et $r$ tels que $1 <= r < n$,
    $ binom(n, r) = binom(n-1, r-1) + binom(n-1, r). $
  ] <prop-identite-pascal>

  #proof[
    La formule factorielle permet de mettre les deux termes au même
    dénominateur $r! (n-r)!$.
    $
    binom(n-1, r-1) + binom(n-1, r)
      &= frac((n-1)!, (r-1)! (n-r)!)
        + frac((n-1)!, r! (n-r-1)!) \
      &= frac(r (n-1)! + (n-r) (n-1)!, r! (n-r)!) \
      &= frac(n (n-1)!, r! (n-r)!) \
      &= frac(n!, r! (n-r)!) = binom(n, r).
    $
  ]
]

#block(sticky: true)[
  #theorem(title: [Théorème du binôme])[
    Pour deux réels $x$ et $y$ et tout entier $n >= 0$,
    $ (x + y)^n = sum_(r=0)^n binom(n, r) x^r y^(n-r). $
  ] <theorem-module-01-58>
]

#proof[
  Pour $n = 0$, les deux membres valent $1$, puisque $binom(0, 0) = 1$.
  Supposons la formule vraie au rang $n$. On multiplie par $x+y$,
  puis on réindexe la somme provenant de la multiplication par $x$.
  $
  (x+y)^(n+1)
    &= (x+y) sum_(r=0)^n binom(n, r) x^r y^(n-r) \
    &= sum_(r=1)^(n+1) binom(n, r-1) x^r y^(n+1-r)
      + sum_(r=0)^n binom(n, r) x^r y^(n+1-r) \
    &= y^(n+1) + sum_(r=1)^n (binom(n, r-1) + binom(n, r))
      x^r y^(n+1-r) + x^(n+1) \
    &= sum_(r=0)^(n+1) binom(n+1, r) x^r y^(n+1-r).
  $
  La dernière égalité utilise l'identité de Pascal
  (@prop-identite-pascal) pour $1 <= r <= n$ et les coefficients
  $binom(n+1, 0) = binom(n+1, n+1) = 1$ aux extrémités.
]

*Cas $n = 2$.* Les coefficients $binom(2, 0)$, $binom(2, 1)$ et $binom(2, 2)$ valent respectivement 1, 2 et 1. On obtient
$ (x + y)^2 = x^2 + 2 x y + y^2. $



#block(breakable: false)[
  #property(title: [Nombre de sous-ensembles])[
    Un ensemble de $n$ éléments possède $2^n$ sous-ensembles.
    En les comptant selon leur taille, on a
    $ sum_(r=0)^n binom(n, r) = 2^n. $
  ] <prop-nombre-sous-ensembles>

  #proof[
    Il y a $binom(n, r)$ sous-ensembles de
    taille $r$. La somme pour $r$ allant de $0$ à $n$ les compte tous.
    En prenant $x = y = 1$ dans le @theorem-module-01-58, on obtient
    $ sum_(r=0)^n binom(n, r) = (1 + 1)^n = 2^n. $
  ]
]
