#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Contenu repris des diapositives et de leurs notes pédagogiques.
// Source : slides/Module_03/cours.typ ; apparitions intermédiaires regroupées.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Lois de probabilité discrètes 

== Introduction

// slides/Module_03/01_introduction_bernoulli.typ · pages 3
La fonction de masse $p$ détermine la loi d'une variable discrète $X$.
Les lois de ce chapitre permettent de calculer des probabilités,
l'espérance et la variance dans des situations courantes. Le choix de
la loi dépend de l'expérience et de ce que $X$ représente.

Dans un essai à deux issues, on appelle *succès* l'issue qui nous
intéresse et *échec* l'autre. En lançant une pièce, on peut par exemple
choisir pile comme succès. Compter les piles en dix lancers et compter
les lancers jusqu'au premier succès conduisent à deux lois différentes.

#remark(title: [Les cinq lois du chapitre])[
  Dans ce chapitre, nous étudierons cinq lois discrètes importantes :
  - *Bernoulli.* Un succès ($1$) ou un échec ($0$) lors d'un seul essai.
  - *Binomiale.* Le nombre de succès en un nombre fixé d'essais.
  - *Géométrique.* Le nombre d'essais jusqu'au premier succès inclus.
  - *Binomiale négative.* Le nombre d'essais jusqu'à un nombre
    fixé de succès, y compris l'essai du dernier succès.
  - *Poisson.* Le nombre d'événements dans un intervalle de temps ou
    une région fixée, par exemple le nombre d'appels reçus en une heure.
]

// slides/Module_03/01_introduction_bernoulli.typ · pages 4
#property(title: [Identités utilisées pour les lois discrètes], breakable: true)[
  Soit $n$ un entier non négatif. On rappelle les identités suivantes, qui seront utilisées dans ce chapitre.

  - *Théorème du binôme.* Pour tous réels $x$ et $y$,
    $ (x + y)^n = sum_(k=0)^n binom(n, k) x^k y^(n - k). $

  - *Sommes géométriques.*
    $
      sum_(k=0)^n r^k = (1 - r^(n + 1))/(1 - r) quad "si" r eq.not 1,
      quad text("et") quad sum_(k=0)^oo r^k = 1/(1 - r) quad "si" abs(r) < 1.
    $
    La somme finie vaut $n + 1$ si $r = 1$.

  - *Série exponentielle.* Pour tout réel $x$,
    $ e^x = sum_(k=0)^oo x^k/k!. $
]

Pour les lois binomiale, géométrique et binomiale négative, les essais
sont indépendants et ont tous la même probabilité de succès. Dans ce chapitre, on parlera à quelques reprises de variables aléatoires indépendantes. Cette notion sera formalisée dans le @chap-lois-conjointes, mais pour l'instant, on se contentera de dire que deux variables aléatoires $X$ et $Y$ sont indépendantes si la loi de $X$ ne change pas lorsqu'on observe $Y$, et vice versa. Cette notion est proche de la notion d'indépendance d'événements. On note cette indépendance par $X perp Y$.

#property(title: [Addition des espérances et des variances])[
  Soit $S = X_1 + dots.h.c + X_n$, la somme de $n$ variables aléatoires.

  - *Espérance de la somme.* Si chaque $X_i$ a une espérance finie,
    $ expect(S) = sum_(i=1)^n expect(X_i). $
    Cette égalité s'applique quels que soient les liens de dépendance
    entre les variables.

  - *Variance de la somme.* Si chaque $X_i$ a une variance finie et
    si les variables sont indépendantes deux à deux ($X_i perp X_j$
    pour $i eq.not j$), alors
    $ Var(S) = sum_(i=1)^n Var(X_i). $
]

Pour vérifier l'indépendance de deux variables discrètes, on peut
comparer la loi de l'une avant et après avoir observé l'autre.

// slides/Module_03/01_introduction_bernoulli.typ · pages 5
#example(title: [Indépendance d'un dé et d'une pièce], breakable: false)[
  On lance un dé équilibré à six faces et une pièce équilibrée. On
  suppose que les douze couples de résultats sont équiprobables. Soit
  $X$ le numéro obtenu au dé. La variable $Y$ vaut $1$ si la pièce donne
  face et $0$ si elle donne pile. La loi de $Y$ dépend-elle du numéro obtenu au dé ?

  *Réponse.* Pour tout $x$ de $1$ à $6$, deux couples donnent $X = x$.
  L'un donne $Y = 0$ et l'autre $Y = 1$. Pour chacune de ces valeurs $y$,
  $
    prob(Y = y mid(|) X = x) = frac(1/12, 2/12) = 1/2 = prob(Y = y).
  $
  La loi de $Y$ reste la même pour chaque valeur de $X$. Les variables
  $X$ et $Y$ sont donc indépendantes.
]

== Loi de Bernoulli

// slides/Module_03/01_introduction_bernoulli.typ · pages 7
#definition(title: [Loi de Bernoulli], breakable: false)[
  On réalise un seul essai. Sa probabilité de succès est $p in [0, 1]$
  et sa probabilité d'échec est $q = 1 - p$. La variable $X$ vaut $1$
  en cas de succès et $0$ en cas d'échec. Elle suit la *loi de Bernoulli*
  de paramètre $p$.
  $ X tilde.op "Bernoulli"\(p\). $

  Sa fonction de masse est
  $
    p_X\(x\) = prob(X = x) = cases(
      1 - p & "si " x = 0,
      p & "si " x = 1,
      0 & "sinon",
    ).
  $
]

// slides/Module_03/01_introduction_bernoulli.typ · pages 8
#block(breakable: false)[
  #property(title: [Moments de la loi de Bernoulli], breakable: false)[
    Si $X tilde.op "Bernoulli"\(p\)$, alors
    $ expect(X) = p, quad Var(X) = p (1 - p). $
  ]

  #proof[
    On pondère $0$ et $1$ par leurs probabilités respectives.
    $ expect(X) = 0 times (1 - p) + 1 times p = p. $
    Élever $0$ et $1$ au carré laisse ces valeurs inchangées, donc $X^2 = X$
    et $expect(X^2) = p$. Par la formule de la variance,
    $ Var(X) = expect(X^2) - [expect(X)]^2 = p - p^2 = p (1 - p). $
  ]
]

#example(title: [Obtenir un 6 lors d'un lancer de dé])[
  On lance un dé équilibré à six faces. On pose $X = 1$ si on obtient $6$
  et $X = 0$ sinon.

  + Quelle est la loi de $X$?

    *Réponse.* Une face sur six donne un succès. Donc $X$ suit une
    loi de Bernoulli de paramètre $p = 1/6$, et $prob(X = 0) = 5/6$.

  + Que valent son espérance et sa variance?

    *Réponse.* Avec $p = 1/6$, les formules de Bernoulli donnent
    $ expect(X) = 1/6, quad Var(X) = 1/6 times 5/6 = 5/36. $
]

== Loi binomiale

// slides/Module_03/02_binomiale.typ · pages 10
#definition(title: [Loi binomiale], breakable: false)[
  On fixe à $n$ le nombre d'essais. Les essais sont indépendants et ont
  tous la même probabilité de succès $p in [0, 1]$. Pour l'essai $i$,
  la variable $Y_i$ vaut $1$ en cas de succès et $0$ en cas d'échec.
  Chaque $Y_i$ suit donc une loi de Bernoulli de paramètre $p$.

  Le nombre total de succès $X$ suit la *loi binomiale* de paramètres
  $n$ et $p$ :
  $ X = sum_(i=1)^n Y_i, quad X tilde.op "Binomiale"\(n, p\). $
]

Par exemple, les résultats $(0, 0, 1, 0, 1, 1)$ donnent $X = 3$ succès
en six essais.

// slides/Module_03/02_binomiale.typ · pages 11–12
#block(breakable: true)[
  #property(title: [Fonction de masse de la loi binomiale])[
    Si $X tilde.op "Binomiale"\(n, p\)$ avec $0 < p < 1$, alors
    $
      p_X\(k\) = prob(X = k) = cases(
        binom(n, k) p^k (1 - p)^(n-k) & "si " k in {0, 1, dots.h, n},
        0 & "sinon",
      ).
    $
    Si $p = 0$, on obtient $X = 0$ avec probabilité $1$. Si $p = 1$,
    on obtient $X = n$ avec probabilité $1$.
  ]

  #proof[
    Une suite précise de $k$ succès et $n-k$ échecs a une probabilité de
    $p^k (1-p)^(n-k)$ par indépendance. Il existe
    $binom(n, k) = n!/(k! (n-k)!)$ façons de choisir les places des
    succès. Les suites ainsi obtenues sont des issues distinctes, donc
    leurs probabilités s'additionnent.

    Les masses sont non négatives et leur somme vaut $1$ par le
    théorème du binôme :
    $
      sum_(k=0)^n binom(n, k) p^k (1-p)^(n-k) = (p + (1-p))^n = 1.
    $
  ]
]

#example(title: [Deux succès en cinq lancers], breakable: true)[
  On lance cinq fois un dé équilibré à six faces, de façon indépendante.
  On code par $1$ l'obtention d'un $6$ et par $0$ les autres résultats.
  Ainsi, $p = 1/6$ à chaque lancer.

  + Quelle est la probabilité de la suite précise $(0, 0, 1, 0, 1)$?

    *Réponse.* Le troisième et le cinquième lancers doivent donner un
    succès, et les trois autres un échec. La probabilité de cette suite
    vaut $p^2 (1-p)^3$.

  + Quelle est la probabilité d'obtenir exactement deux succès?

    *Réponse.* Le nombre $X$ de succès suit la loi $"Binomiale"\(5, 1/6\)$.
    Les $binom(5, 2) = 10$ suites avec deux succès, dont $(0, 0, 1, 0, 1)$
    et $(1, 1, 0, 0, 0)$, sont équiprobables.
    $ prob(X = 2) = binom(5, 2) (1/6)^2 (5/6)^3 approx 0.161. $
]

// slides/Module_03/02_binomiale.typ · pages 13
#block(breakable: false)[
  #property(title: [Mode de la loi binomiale])[
    Un *mode* est une valeur pour laquelle la fonction de masse atteint
    son maximum. Si $0 < p < 1$, les masses augmentent jusqu'au maximum
    puis diminuent.

    - Si $(n+1)p$ est non entier, le mode est $floor((n+1)p)$.
    - Si $(n+1)p$ est un entier $m$, les deux modes sont $m-1$ et $m$.
  ]

  #proof[
    Pour $k = 0, dots.h, n-1$, le rapport entre deux masses successives est
    $
      frac(p_X\(k+1\), p_X\(k\)) = frac(n-k, k+1) frac(p, 1-p).
    $
    Ce rapport est supérieur à $1$ si $k+1 < (n+1)p$, égal à $1$ si
    $k+1 = (n+1)p$ et inférieur à $1$ si $k+1 > (n+1)p$. Cela donne les
    valeurs où la masse est maximale.
  ]
]

#figure(
  image(
    "../figures/chapitre-03/modes-loi-binomiale.svg",
    width: 410pt,
    alt: "Deux fonctions de masse binomiales pour dix essais, tracées aux mêmes échelles. Avec p égal à 0.5, le mode 5 est mis en évidence au centre de la loi symétrique. Avec p égal à 0.8, le bâton du mode 8 est plus haut.",
  ),
  caption: [
    Pour $n=10$, la loi est symétrique autour de son mode $5$ lorsque
    $p=0.5$. Pour $p=0.8$, le mode est $8$. Les échelles sont communes.
  ],
)

// slides/Module_03/02_binomiale.typ · pages 14–16
#block(breakable: true)[
  #property(title: [Moments de la loi binomiale])[
    Si $X tilde.op "Binomiale"\(n, p\)$, alors
    $ expect(X) = n p, quad Var(X) = n p (1-p). $
  ]

  #proof[
    Écrivons $X = sum_(i=1)^n Y_i$, où les $Y_i$ sont indépendantes et
    suivent une loi de Bernoulli de paramètre $p$. Par linéarité de
    l'espérance,
    $ expect(X) = sum_(i=1)^n expect(Y_i) = n p. $
    L'indépendance permet d'additionner les variances.
    $ Var(X) = sum_(i=1)^n Var(Y_i) = n p (1-p). $
  ]
]

#example(title: [Espérance et variance du nombre de 6 en cinq lancers], breakable: false)[
  On lance cinq fois un dé équilibré à six faces, de façon indépendante.
  Soit $X$ le nombre de lancers qui donnent un $6$.

  + Quelle est la loi de $X$?

    *Réponse.* Chaque lancer donne un $6$ avec probabilité $p = 1/6$.
    Comme $X$ compte les succès en cinq essais indépendants,
    $X tilde.op "Binomiale"\(5, 1/6\)$.

  + Que valent son espérance et sa variance?

    *Réponse.* Avec $n = 5$, $p = 1/6$ et $1 - p = 5/6$, on obtient
    $
      expect(X) &= 5 times 1/6 = 5/6, \
      Var(X) &= 5 times 1/6 times 5/6 = 25/36.
    $
    Si l'on répète cette expérience un grand nombre de fois, le nombre
    moyen de $6$ par série de cinq lancers se rapproche de $5/6$.
]

== Loi géométrique

// slides/Module_03/03_geometrique_pascal.typ · page 18
#definition(title: [Loi géométrique])[
  On répète des essais indépendants, chacun ayant la même probabilité de
  succès $p in (0, 1]$. On s'arrête au premier succès et on note $X$ le
  nombre d'essais effectués, *y compris l'essai qui donne ce succès*.
  La variable $X$ suit la *loi géométrique* de paramètre $p$.
  $ X tilde.op "Géométrique"\(p\). $
]

Si $0$ désigne un échec et $1$ un succès, la suite $(0, 0, 0, 1)$
donne $X = 4$. Si $p = 1$, le succès arrive dès le premier essai
et $X = 1$ avec probabilité $1$.

// slides/Module_03/03_geometrique_pascal.typ · pages 19–20
#block(breakable: true)[
  #property(title: [Fonction de masse et probabilités d'attente])[
    Soit $X tilde.op "Géométrique"\(p\)$ et $q = 1 - p$. Si $0 < p < 1$,
    les valeurs possibles de $X$ sont $1, 2, 3, dots.h$, et
    $
      p_X\(k\) = prob(X = k) = cases(
        q^(k - 1) p & "si " k in {1, 2, 3, dots.h},
        0 & "sinon",
      ).
    $

    Pour tout entier $k gt.eq 0$, on a aussi
    $ prob(X > k) = q^k, quad prob(X lt.eq k) = 1 - q^k. $
  ]

  #proof[
    Obtenir le premier succès à l'essai $k$ signifie obtenir $k-1$
    échecs, puis un succès. Par indépendance, cette suite a une
    probabilité de $q^(k-1)p$. La somme des masses vaut $1$ par la
    formule de la série géométrique.
    $ sum_(k=1)^oo q^(k-1)p = p sum_(j=0)^oo q^j = p/(1-q) = 1. $

    L'événement $X > k$ correspond à $k$ échecs lors des $k$ premiers
    essais. Sa probabilité est donc $q^k$. L'événement complémentaire
    $X lt.eq k$ signifie que le premier succès survient au plus tard
    à l'essai $k$.
  ]
]

Pour $0 < p < 1$, la première masse vaut $p_X\(1\) = p$. D'un entier
au suivant, la masse est multipliée par $q = 1 - p$. Plus $p$ est grand,
plus les masses décroissent rapidement.

// slides/Module_03/03_geometrique_pascal.typ · page 21
#figure(
  image(
    "../figures/chapitre-03/masses-loi-geometrique.svg",
    width: 410pt,
    alt: "Deux lois géométriques sur les mêmes échelles, pour un à quinze essais. La masse du premier essai vaut 0.5 à gauche et 0.1 à droite. Les masses décroissent plus rapidement à gauche.",
  ),
  caption: [
    Fonctions de masse pour $p = 0.5$ à gauche et $p = 0.1$ à droite,
    tracées sur les mêmes échelles pour $k = 1, dots.h, 15$.
  ],
)

// slides/Module_03/03_geometrique_pascal.typ · page 22
#block(breakable: true)[
  #property(title: [Espérance et variance de la loi géométrique])[
    Si $X tilde.op "Géométrique"\(p\)$, alors
    $ expect(X) = 1/p, quad Var(X) = frac(1-p, p^2). $
  ]

  #proof[
    Pour $p = 1$, la variable $X$ vaut toujours $1$, d'où une espérance
    de $1$ et une variance de $0$. Pour $0 < p < 1$, on pose
    $q = 1-p$. En dérivant terme à terme la série géométrique une fois
    puis deux fois, on obtient
    $
      sum_(k=1)^oo k q^(k-1) = 1/(1-q)^2,
      quad sum_(k=2)^oo k(k-1) q^(k-2) = 2/(1-q)^3.
    $
    La première identité donne l'espérance à partir de la fonction de masse.
    $ expect(X) = p sum_(k=1)^oo k q^(k-1) = p/(1-q)^2 = 1/p. $

    Pour calculer le moment d'ordre deux, on utilise la seconde identité.
    $
      expect(X(X-1)) = p q sum_(k=2)^oo k(k-1) q^(k-2)
                      = frac(2q, p^2).
    $
    Comme $X^2 = X(X-1) + X$, on a
    $ Var(X) = frac(2q, p^2) + 1/p - 1/p^2 = q/p^2. $
  ]
]

// slides/Module_03/03_geometrique_pascal.typ · page 23
#block(breakable: true)[
  #theorem(title: [Absence de mémoire de la loi géométrique])[
    Si $X tilde.op "Géométrique"\(p\)$, alors, pour tous entiers
    $s, t gt.eq 0$ tels que $prob(X > s) > 0$,
    $ prob(X > s + t mid(|) X > s) = prob(X > t). $

    Réciproquement, toute variable à valeurs entières strictement
    positives qui vérifie cette égalité suit une loi géométrique.
  ]

  #proof[
    Pour $0 < p < 1$, posons $q = 1-p$. L'événement $X > s+t$
    est inclus dans $X > s$, donc
    $
      prob(X > s+t mid(|) X > s)
        = frac(prob(X > s+t), prob(X > s))
        = frac(q^(s+t), q^s) = q^t = prob(X > t).
    $
    Pour $p = 1$, seul $s = 0$ donne un événement de conditionnement
    de probabilité positive. Comme $prob(X > 0) = 1$, l'égalité est
    immédiate.

    Pour la réciproque, posons $q = prob(X > 1)$. Si $q = 0$, alors
    $X = 1$ avec probabilité $1$, ce qui correspond à $p = 1$.
    Si $q > 0$, on prend $t = 1$ pour obtenir
    $prob(X > s+1) = q prob(X > s)$. Cette relation reste vraie si
    $prob(X > s) = 0$, par inclusion des événements.
    Comme $prob(X > 0) = 1$, on obtient $prob(X > k) = q^k$ pour
    tout entier $k gt.eq 0$. Ces probabilités tendent vers $0$,
    donc $q < 1$. Par différence, pour $k gt.eq 1$,
    $
      prob(X = k) = prob(X > k-1) - prob(X > k) = q^(k-1)(1-q).
    $
    On retrouve la loi géométrique de paramètre $p = 1-q$.
  ]
]

Après $s$ échecs, la probabilité d'attendre encore plus de $t$ essais
est la même qu'au début de l'expérience. Le nombre d'essais restants
$X-s$, sachant que $X > s$, suit donc la même loi géométrique que $X$.

#example(title: [Attendre la première pièce défectueuse], breakable: true)[
  On inspecte des pièces une à une. Chaque pièce a une probabilité de
  $0.1$ d'être défectueuse, indépendamment des autres. On note $X$ le
  nombre de pièces inspectées, en comptant la première pièce défectueuse.
  Ainsi, $X$ suit une loi géométrique de paramètre $p = 0.1$.

  + Quelle est la probabilité que la première pièce défectueuse soit
    la quatrième?

    *Réponse.* Les trois premières pièces doivent être sans défaut
    et la quatrième doit être défectueuse.
    $ prob(X = 4) = 0.9^3 times 0.1 = 0.0729. $

  + Que valent l'espérance et la variance de $X$?

    *Réponse.* On inspecte en moyenne $10$ pièces, en comptant celle
    qui est défectueuse. Les formules donnent
    $ expect(X) = 1/0.1 = 10, quad Var(X) = frac(0.9, 0.1^2) = 90. $

  + Les dix premières pièces sont sans défaut. Quelle est la probabilité
    que les deux suivantes soient aussi sans défaut?

    *Réponse.* Par absence de mémoire,
    $ prob(X > 12 mid(|) X > 10) = prob(X > 2) = 0.9^2 = 0.81. $
]

== Loi binomiale négative

// slides/Module_03/03_geometrique_pascal.typ · page 25
#definition(title: [Loi binomiale négative])[
  On réalise des essais indépendants. Chaque essai donne un succès
  avec la même probabilité $p in (0, 1]$, ou un échec avec probabilité
  $1-p$. On fixe un entier $r gt.eq 1$ et on s'arrête au $r$-ième succès.

  Soit $X$ le nombre total d'essais effectués, *y compris celui qui
  donne le $r$-ième succès*. La variable $X$ suit la *loi binomiale
  négative*, aussi appelée *loi de Pascal*.
  $ X tilde.op "NB"\(r, p\). $
]

Pour $r = 1$, on retrouve la loi géométrique. Pour $p = 1$, tous les
essais réussissent et $X = r$ avec probabilité $1$.

// slides/Module_03/03_geometrique_pascal.typ · page 26
#block(breakable: true)[
  #property(title: [Fonction de masse de la loi binomiale négative])[
    Si $X tilde.op "NB"\(r, p\)$ avec $0 < p < 1$, les valeurs possibles
    de $X$ sont $r, r+1, r+2, dots.h$. Sa fonction de masse est
    $
      p_X\(k\) = prob(X = k) = cases(
        binom(k-1, r-1) p^r (1-p)^(k-r) & "si " k in {r, r+1, dots.h},
        0 & "sinon",
      ).
    $
  ]

  #proof[
    Pour que $X = k$, il faut exactement $r-1$ succès parmi les
    $k-1$ premiers essais, puis un succès à l'essai $k$. On peut
    choisir les positions des $r-1$ premiers succès de
    $binom(k-1, r-1)$ façons.

    Chaque suite contient $r$ succès et $k-r$ échecs. Par indépendance
    des essais, elle a une probabilité de $p^r (1-p)^(k-r)$. Comme les
    suites sont des issues distinctes, leurs probabilités s'additionnent.
  ]
]

// slides/Module_03/03_geometrique_pascal.typ · page 28
#block(breakable: true)[
  #property(title: [Lien avec la loi géométrique et calcul des moments])[
    Soit $X tilde.op "NB"\(r, p\)$. On découpe la suite des essais
    après chaque succès. On note $Y_i$ le nombre d'essais dans le bloc
    qui se termine au $i$-ième succès. On a
    $ X = Y_1 + dots.h.c + Y_r. $
    Les variables $Y_1, dots.h, Y_r$ sont indépendantes et suivent
    toutes la loi géométrique de paramètre $p$. En particulier,
    $ expect(X) = r/p, quad Var(X) = frac(r(1-p), p^2). $
  ]

  #proof[
    Pour $0 < p < 1$ et des entiers $k_1, dots.h, k_r gt.eq 1$,
    l'événement $Y_1 = k_1, dots.h, Y_r = k_r$ correspond à une
    suite de $r$ blocs. Le bloc $i$ contient $k_i-1$ échecs suivis
    d'un succès. L'indépendance des essais donne
    $
      prob(Y_1 = k_1, dots.h, Y_r = k_r)
        = product_(i=1)^r [(1-p)^(k_i-1) p].
    $
    Chaque facteur est la masse en $k_i$ d'une loi géométrique de
    paramètre $p$. La loi conjointe est donc celle de $r$ variables
    géométriques indépendantes. Si $p = 1$, tous les $Y_i$ valent $1$,
    ce qui donne le même résultat.

    Par linéarité de l'espérance et par indépendance des $Y_i$,
    $
      expect(X) = sum_(i=1)^r expect(Y_i) = r/p,
      quad Var(X) = sum_(i=1)^r Var(Y_i) = frac(r(1-p), p^2).
    $
  ]
]

Le nombre moyen d'essais $r/p$ augmente quand on fixe davantage de
succès ou quand chaque succès devient moins probable.

// slides/Module_03/03_geometrique_pascal.typ · page 27
#figure(
  image(
    "../figures/chapitre-03/masses-loi-binomiale-negative.svg",
    width: 410pt,
    alt: "Deux fonctions de masse du nombre d'essais jusqu'au sixième succès, tracées aux mêmes échelles. Un trait pointillé marque la moyenne, environ 8.6 essais pour p égal à 0.7 et 20 essais pour p égal à 0.3.",
  ),
  caption: [
    Fonctions de masse pour $r = 6$, tracées sur les mêmes échelles de
    $k = 6$ à $k = 40$. Les traits pointillés indiquent l'espérance.
  ],
)

#example(title: [Quatre succès en lançant une pièce])[
  On lance une pièce équilibrée jusqu'à obtenir quatre fois pile.
  Les lancers sont indépendants. On code pile par $1$ et face par $0$.
  Le nombre total de lancers $X$ suit la loi $"NB"\(4, 0.5\)$.

  + Pour la suite $(0, 1, 0, 0, 1, 0, 1, 1)$, que valent les temps
    d'attente $Y_1, Y_2, Y_3, Y_4$ et le nombre total de lancers $X$?

    *Réponse.* On découpe la suite en blocs $(0, 1)$, $(0, 0, 1)$,
    $(0, 1)$ et $(1)$, chacun se terminant par un succès. On obtient
    $ (Y_1, Y_2, Y_3, Y_4) = (2, 3, 2, 1), quad X = 2 + 3 + 2 + 1 = 8. $

  + Quelle est la probabilité que le quatrième succès arrive au
    huitième lancer?

    *Réponse.* Les sept premiers lancers doivent donner exactement
    trois succès et le huitième doit donner pile.
    $ prob(X = 8) = binom(7, 3) (0.5)^4 (0.5)^4 = 35/256 approx 0.1367. $

  + Que valent l'espérance et la variance de $X$?

    *Réponse.* Les formules avec $r = 4$ et $p = 0.5$ donnent
    $ expect(X) = 4/0.5 = 8, quad Var(X) = frac(4 (1 - 0.5), 0.5^2) = 8. $
]

== Loi de Poisson

La loi de Poisson sert à modéliser le nombre d'événements observés
dans un intervalle de temps ou une région fixée. Elle sert aussi à
approximer le nombre de succès rares en un grand nombre d'essais
indépendants.

// slides/Module_03/04_poisson.typ · page 31
#definition(title: [Loi de Poisson])[
  Soit $mu > 0$. Une variable aléatoire $X$ suit la *loi de Poisson*
  de paramètre $mu$, notée $X tilde.op "Poisson"\(mu\)$, si sa fonction
  de masse est
  $
    p_X\(k\) = prob(X = k) = cases(
      frac(mu^k e^(-mu), k!) & "si " k in {0, 1, 2, dots.h},
      0 & "sinon",
    ).
  $
  Le cas $mu = 0$ correspond à $X = 0$ avec probabilité $1$.
]

#proof[
  Pour $mu > 0$ et tout entier $k gt.eq 0$, les quantités $mu^k$,
  $e^(-mu)$ et $k!$ sont strictement positives. La masse $p_X\(k\)$
  est donc positive sur ces entiers et nulle ailleurs.

  En utilisant la série exponentielle, on obtient
  $
    sum_(k=0)^oo p_X\(k\)
      = e^(-mu) sum_(k=0)^oo frac(mu^k, k!)
      = e^(-mu) e^mu = 1.
  $
  Pour $mu = 0$, la masse vaut $1$ en $0$ et $0$ ailleurs.
  La fonction proposée définit donc une loi de probabilité pour tout
  $mu gt.eq 0$.
]

#block(breakable: true)[
  #property(title: [Espérance et variance de la loi de Poisson])[
    Si $X tilde.op "Poisson"\(mu\)$, alors
    $ expect(X) = mu, quad Var(X) = mu. $
  ]

  #proof[
    Si $mu = 0$, les deux valeurs sont nulles puisque $X = 0$ avec
    probabilité $1$. Pour $mu > 0$, on utilise $k/k! = 1/(k-1)!$
    dans le calcul de l'espérance :
    $
      expect(X) = e^(-mu) sum_(k=1)^oo frac(mu^k, (k-1)!) = mu e^(-mu) sum_(j=0)^oo frac(mu^j, j!) = mu.
    $
    Pour calculer le moment d'ordre deux, on utilise
    $k(k-1)/k! = 1/(k-2)!$ pour $k gt.eq 2$.
    $
      expect(X(X-1)) = e^(-mu) sum_(k=2)^oo frac(mu^k, (k-2)!)
                       = mu^2 e^(-mu) e^mu = mu^2.
    $
    Comme $X^2 = X(X-1) + X$, la variance vaut
    $ Var(X) = expect(X(X-1)) + expect(X) - [expect(X)]^2 = mu. $
  ]
]

// slides/Module_03/04_poisson.typ · page 32
#figure(
  image(
    "../figures/chapitre-03/masses-loi-poisson.svg",
    width: 410pt,
    alt: "Deux fonctions de masse de Poisson aux mêmes échelles. Les traits pointillés marquent les moyennes, 5 à gauche et 10 à droite. La loi de moyenne 10 est plus étalée.",
  ),
  caption: [
    Fonctions de masse pour $mu = 5$ et $mu = 10$, tracées aux mêmes
    échelles. Les pointillés indiquent les moyennes. L'écart-type
    $sqrt(mu)$ augmente avec $mu$.
  ],
)

// slides/Module_03/04_poisson.typ · page 33
#block(breakable: true)[
  #property(title: [Somme de variables de Poisson indépendantes])[
    Soient $X_1, dots.h, X_m$ des variables indépendantes telles que
    $X_i tilde.op "Poisson"\(mu_i\)$ pour tout $i$. Alors
    $ X_1 + dots.h.c + X_m tilde.op "Poisson"\(mu_1 + dots.h.c + mu_m\). $
  ]

  #proof[
    Pour deux variables, si $mu_1$ et $mu_2$ sont strictement
    positifs, on additionne les probabilités des couples
    $(j, k-j)$ qui donnent une somme de $k$. L'indépendance et
    le théorème du binôme donnent
    $
      prob(X_1 + X_2 = k)
        &= sum_(j=0)^k prob(X_1 = j) prob(X_2 = k-j) \
        &= frac(e^(-(mu_1+mu_2)), k!) sum_(j=0)^k binom(k, j) mu_1^j mu_2^(k-j) \
        &= frac(e^(-(mu_1+mu_2)) (mu_1+mu_2)^k, k!).
    $
    Un paramètre nul correspond à une variable égale à $0$ avec
    probabilité $1$. Pour $m$ variables, on applique le résultat
    successivement à chaque somme partielle et à la variable
    suivante, qui en est indépendante.
  ]
]

// slides/Module_03/04_poisson.typ · pages 30 et 33
#block(breakable: true)[
  #theorem(title: [Loi des événements rares])[
    Soit $X_n tilde.op "Binomiale"\(n, p_n\)$. Si, lorsque $n$ tend
    vers l'infini, $p_n$ tend vers $0$ et $n p_n$ tend vers $mu > 0$,
    alors, pour tout entier $k gt.eq 0$ fixé,
    $ lim_(n arrow.r oo) prob(X_n = k) = frac(mu^k e^(-mu), k!). $
  ]

  #proof[
    Pour $n$ assez grand pour que $n gt.eq k$ et $0 < p_n < 1$,
    la fonction de masse binomiale se réécrit
    $
      prob(X_n = k) =
        frac((n p_n)^k, k!)
        ( product_(j=0)^(k-1) (1-j/n) )
        (1-p_n)^n (1-p_n)^(-k).
    $
    Pour $k = 0$, le produit vide vaut $1$. Pour tout $k$ fixé,
    le premier facteur tend vers $mu^k/k!$. Le produit et
    $(1-p_n)^(-k)$ tendent vers $1$.

    Enfin, $n ln(1-p_n) = n p_n frac(ln(1-p_n), p_n)$ tend vers
    $-mu$, puisque $ln(1-u)/u$ tend vers $-1$ quand $u$ tend vers
    $0$. Il s'ensuit que
    $(1-p_n)^n arrow.r e^(-mu)$. En multipliant les limites,
    on retrouve la masse de la loi de Poisson en $k$.
  ]
]

Ce résultat motive l'approximation d'une loi binomiale de paramètres
$n$ et $p$ par une loi de Poisson de paramètre $n p$. Comme repère,
on peut envisager cette approximation si $n gt.eq 20$ et $p lt.eq 0.05$.
La précision dépend de la probabilité recherchée. Par exemple, pour
$n = 1000$ et $p = 0.002$, le paramètre vaut $2$.

#example(title: [Approximer la probabilité d'aucun succès])[
  On effectue $100$ essais indépendants dont chacun réussit avec
  probabilité $0.02$. Soit $X$ le nombre de succès.

  + Quelle loi de Poisson permet d'approximer la loi de $X$?

    *Réponse.* Puisque $X tilde.op "Binomiale"\(100, 0.02\)$,
    on prend $Y tilde.op "Poisson"\(2\)$, avec $mu = 100 times 0.02 = 2$.

  + Que donne l'approximation de $prob(X = 0)$ et quelle est la
    probabilité exacte?

    *Réponse.* Avec la loi de Poisson, $prob(Y = 0) = e^(-2)
    approx 0.1353$. Avec la loi binomiale, la probabilité exacte
    est $prob(X = 0) = (1-0.02)^100 approx 0.1326$.
]

=== Processus de Poisson homogène

// slides/Module_03/04_poisson.typ · page 30
#definition(title: [Processus de Poisson homogène])[
  On note $N(t)$ le nombre d'événements survenus après l'instant
  initial et jusqu'à l'instant $t$ inclus, avec $N(0) = 0$.
  Ce comptage suit un *processus de Poisson homogène* de taux
  $lambda > 0$ s'il satisfait les deux conditions suivantes.

  + *Loi du comptage.* Pour tout instant $s gt.eq 0$ et toute durée
    $t > 0$, le nombre d'événements survenus après $s$ et jusqu'à
    $s+t$ inclus suit la loi
    $ N(s+t) - N(s) tilde.op "Poisson"\(lambda t\). $

  + *Indépendance des comptages.* Les nombres d'événements comptés
    sur des intervalles disjoints sont indépendants.
]

Le taux $lambda$ est le nombre moyen d'événements par unité de temps.
Sur une durée $t$, le nombre moyen est $mu = lambda t$. Le processus
est *homogène* parce que le taux est constant. Deux intervalles de
même durée donnent donc la même loi de comptage, quelle que soit
l'heure de départ. Le @chap-lois-continues relie ce modèle aux temps
d'attente entre événements.

#example(title: [Nombre d'appels reçus])[
  Deux lignes téléphoniques reçoivent des appels selon des processus de
  Poisson homogènes et indépendants, aux taux respectifs de $2$ et de
  $3$ appels par heure.

  + Sur la deuxième ligne, quelles sont les lois du nombre d'appels
    de 9 h à 10 h, de 10 h à 11 h, puis de 9 h à 11 h?

    *Réponse.* Chaque créneau d'une heure donne un comptage de loi
    $"Poisson"\(3\)$. Les deux comptages sont indépendants, car les
    créneaux sont disjoints. Sur l'intervalle de deux heures, le
    nombre total d'appels suit la loi $"Poisson"\(6\)$, avec
    $mu = 3 times 2 = 6$.

  + Quelle est la loi du nombre total d'appels reçus sur les deux
    lignes de 9 h à 10 h?

    *Réponse.* Les deux comptages indépendants suivent des lois de
    Poisson de paramètres $2$ et $3$. Leur somme suit donc une loi
    de Poisson de paramètre $2 + 3 = 5$.
]

== Choisir une loi selon le problème

Pour choisir une loi, on commence par définir la variable aléatoire.
On précise ensuite ce qui est fixé dans l'expérience et ce qui peut
varier. Pour les suites d'essais du tableau, les essais sont
indépendants et la probabilité de succès $p$ est la même à chaque essai.

#block(breakable: false)[
  #table(
    columns: (1.1fr, 1.6fr, 1.3fr),
    table.header([Ce qui est fixé], [Ce que la variable mesure], [Loi et paramètres]),
    [Un seul essai],
    [L'indicateur de succès, qui vaut $1$ en cas de succès et $0$ sinon],
    [Bernoulli, $p$],
    [Le nombre d'essais $n$],
    [Le nombre de succès obtenus],
    [Binomiale, $n$ et $p$],
    [Un succès à atteindre],
    [Le nombre d'essais jusqu'au premier succès inclus],
    [Géométrique, $p$],
    [Le nombre de succès à atteindre $r$],
    [Le nombre d'essais jusqu'au $r$-ième succès inclus],
    [Binomiale négative, $r$ et $p$],
    [Durée ou volume $t$],
    [Le nombre d'événements selon un modèle de Poisson de taux constant $lambda$],
    [Poisson, $mu = lambda t$],
  )
]

Si la question porte sur un score, un revenu ou un coût, on exprime
cette quantité en fonction de la variable de départ. On peut ensuite
utiliser les propriétés de l'espérance et de la variance.

// slides/Module_03/05_exemples.typ · page 35
#example(title: [Quatre à six tirs jusqu'au premier succès])[
  Lors d'un exercice de tir sur cible, chaque tir atteint la cible avec
  probabilité $1/3$, indépendamment des autres. On appelle *succès*
  le fait d'atteindre la cible et on note $X$, le nombre de tirs jusqu'au
  premier succès inclus.

  Quelle est la probabilité que le premier succès survienne au
  quatrième, au cinquième ou au sixième tir?

  *Réponse.* La variable $X$ suit une loi géométrique de paramètre
  $p = 1/3$. Pour que le premier succès survienne au tir $k$, il faut
  $k-1$ échecs suivis d'un succès. On additionne les masses aux trois
  valeurs demandées.
  $
    prob(4 lt.eq X lt.eq 6)
      = sum_(k=4)^6 (2/3)^(k-1) (1/3) 
      = 8/81 + 16/243 + 32/729 = 152/729 approx 0.2085.
  $
]

// slides/Module_03/05_exemples.typ · pages 36–37
#example(title: [Nombre de tirs jusqu'à un ou cinq succès])[
  On reprend l'expérience précédente. On note $X$, le nombre de tirs
  jusqu'au premier succès inclus et $Y$, le nombre de tirs jusqu'au
  cinquième succès inclus.

  + Combien de tirs faut-il en moyenne pour atteindre la cible une fois?

    *Réponse.* Comme $X tilde.op "Géométrique"\(1/3\)$, on a
    $expect(X) = 1/(1/3) = 3$.

  + Combien de tirs faut-il en moyenne pour obtenir cinq succès?

    *Réponse.* Comme $Y tilde.op "NB"\(5, 1/3\)$, on a
    $expect(Y) = 5/(1/3) = 15$.

  + Quelle est la probabilité d'avoir besoin de plus de six tirs
    pour obtenir cinq succès?

    *Réponse.* Il faut au moins cinq tirs pour obtenir cinq succès.
    L'événement $Y lt.eq 6$ regroupe donc $Y = 5$ et $Y = 6$. La
    fonction de masse de la loi binomiale négative donne
    $
      prob(Y > 6) &= 1 - prob(Y = 5) - prob(Y = 6) \
        &= 1 - binom(4, 4) (1/3)^5 - binom(5, 4) (1/3)^5 (2/3) \
        &= 716/729 approx 0.9822.
    $
]

// slides/Module_03/05_exemples.typ · page 38
#example(title: [Score attendu à un examen à choix multiples])[
  Un examen comporte $20$ questions. Chacune propose cinq choix dont
  un seul est correct. On choisit une réponse au hasard pour chaque
  question, indépendamment des autres. Une bonne réponse rapporte
  $10$ points et une mauvaise réponse retire $2$ points.

  Quel score obtient-on en moyenne?

  *Réponse.* Le nombre $X$ de bonnes réponses suit la loi
  $"Binomiale"\(20, 1/5\)$, donc $expect(X) = 20 times 1/5 = 4$.
  Il y a $20-X$ mauvaises réponses et le score vaut
  $ S = 10 X - 2(20-X) = 12 X - 40. $
  Par linéarité de l'espérance, $expect(S) = 12 times 4 - 40 = 8$ points.
]

// slides/Module_03/05_exemples.typ · page 39
#example(title: [Nombre de bulles d'air dans le béton])[
  On modélise le nombre de bulles dans un volume fixé de béton par
  une loi de Poisson, avec une moyenne d'une bulle par
  $10 thin upright("m")^3$. Soit $X$ le nombre de bulles dans un pavé
  de $20 thin upright("m")^3$.

  + Quel est le nombre moyen de bulles dans ce pavé?

    *Réponse.* Le volume correspond à deux fois $10 thin upright("m")^3$.
    Le paramètre de la loi de Poisson est donc $mu = 1/10 times 20 = 2$
    et $expect(X) = 2$ bulles.

  + Quelle est la probabilité que le pavé contienne au moins une bulle?

    *Réponse.* L'événement complémentaire est l'absence de bulles.
    Pour $X tilde.op "Poisson"\(2\)$,
    $ prob(X gt.eq 1) = 1 - prob(X = 0) = 1 - e^(-2) approx 0.8647. $
]

// slides/Module_03/05_exemples.typ · page 40
#example(title: [Revenu d'un contrat avec une prime])[
  Une entreprise reçoit $25 thin 000$ dollars pour développer un
  logiciel de prise de rendez-vous. Si elle termine à temps, elle
  reçoit une prime de $5 thin 000$ dollars. La probabilité de terminer
  à temps est de $0.2$.

  Quelles sont l'espérance et la variance du revenu?

  *Réponse.* Soit $X$ l'indicateur que le logiciel est terminé à temps.
  Comme $X tilde.op "Bernoulli"\(0.2\)$, son espérance est $0.2$ et sa
  variance vaut $0.2 times 0.8 = 0.16$. Le revenu en dollars est
  $R = 25 thin 000 + 5 thin 000 X$. Ainsi,
  $
    expect(R) &= 25 thin 000 + 5 thin 000 times 0.2 = 26 thin 000, \
    Var(R) &= (5 thin 000)^2 times 0.16 = 4 thin 000 thin 000.
  $
]

// slides/Module_03/05_exemples.typ · page 41
#example(title: [Nombre de piles en dix lancers])[
  On effectue dix lancers indépendants d'une pièce équilibrée.
  Le nombre $X$ de fois où la pièce donne pile suit la loi
  $"Binomiale"\(10, 1/2\)$.

  + Quelles sont l'espérance et la variance de $X$?

    *Réponse.* Avec $n = 10$ et $p = 0.5$, on obtient
    $expect(X) = 10 times 0.5 = 5$ et
    $Var(X) = 10 times 0.5 times 0.5 = 2.5$.

  + Quelle est la probabilité d'obtenir exactement deux piles?

    *Réponse.* On choisit les deux lancers qui donnent pile parmi les dix.
    $
      prob(X = 2) = binom(10, 2) (1/2)^2 (1/2)^8
                  = 45/1024 approx 0.0439.
    $

  + Quelle est la probabilité d'obtenir au moins deux piles?

    *Réponse.* Il y a une suite sans pile et dix suites où pile
    apparaît une seule fois. Par complément,
    $
      prob(X gt.eq 2) = 1 - (1 + 10) (1/2)^10 = 1013/1024 approx 0.9893.
    $
]

// slides/Module_03/05_exemples.typ · page 42
#example(title: [Coût des entrevues jusqu'à deux embauches])[
  Une entreprise fait passer des entrevues jusqu'à embaucher deux
  personnes. Chaque entrevue débouche sur une embauche avec une
  probabilité de $1/4$, indépendamment des autres. Une entrevue coûte
  $500$ dollars si elle mène à une embauche et $100$ dollars sinon.
  Soit $X$ le nombre total d'entrevues.

  + Comment exprimer le coût total $C$ en fonction de $X$?

    *Réponse.* Les deux entrevues qui mènent à une embauche coûtent
    $500$ dollars chacune et les $X-2$ autres, $100$ dollars chacune.
    Le coût total vaut $C = 2 times 500 + 100(X-2) = 800 + 100 X$.

  + Quels sont l'espérance et l'écart-type du coût total?

    *Réponse.* La loi $"NB"\(2, 0.25\)$ donne
    $expect(X) = 2/0.25 = 8$ et
    $Var(X) = frac(2 times 0.75, 0.25^2) = 24$.
    L'espérance et l'écart-type du coût en dollars sont donc
    $
      expect(C) = 800 + 100 times 8 = 1 thin 600, quad
      sigma_C = 100 sqrt(24) approx 489.90.
    $
]
