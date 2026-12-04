#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Contenu repris des diapositives et de leurs notes pédagogiques.
// Sources : slides/Module_09_partie1/cours.typ et slides/Module_09_partie2/cours.typ.
// Apparitions intermédiaires regroupées ; exemples numérotés de 1 à 7.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Tests d’hypothèses

== Principes des tests d’hypothèses

// slides/Module_09_partie1/01_principes.typ · pages 3
Une question de recherche est souvent liée à un paramètre d'une population d'intérêt :

- La crue printanière moyenne d'une rivière est supérieure à 8 m.

- L'écart-type de l'épaisseur des pistons produits par une usine est inférieur à 0,01 cm.

- Le taux moyen de contaminants diminue après la filtration.

#remark(title: [Complément])[
$mu > 8$, $sigma < 0\,01$, $mu_(upright("après")) < mu_(upright("avant"))$. Les paramètres $mu$ et $sigma$ sont inconnus : on tranche à l'aide d'un échantillon.
]

// slides/Module_09_partie1/01_principes.typ · pages 4
#definition(title: [Hypothèse statistique])[
  Énoncé sur la loi de probabilité que suit une variable aléatoire (ou sur ses paramètres).

  Exemples :

  Une population

  - $mu eq.not 10$

  - $mu > 3$

  - $sigma^2 = 4$

  Plusieurs populations

  - $mu_1 > mu_2$

  - $sigma_1^2 eq.not sigma_2^2$

  - $mu_1 = mu_2 = mu_3 = mu_4$

  Ici : sur un seul paramètre ($mu$, $sigma^2$ ou $p$).
]

// slides/Module_09_partie1/01_principes.typ · pages 5–7
#definition(title: [Hypothèses nulle et alternative], breakable: false)[
  Dans un #strong[test d'hypothèses], on confronte deux hypothèses. Par exemple, $ H_0 : mu = 10 #h(2em) upright("contre") #h(2em) H_1 : mu > 10 . $ #strong[$H_0$ : l'hypothèse nulle]. Considérée comme vraie #emph[a priori], celle qui n'entraîne aucun changement (statu quo).

  #strong[$H_1$ : l'hypothèse alternative]. Celle que l'on cherche à démontrer avec preuves à l'appui.

  On suppose que $H_0$ est vraie jusqu'à ce qu'une preuve suffisante que $H_0$ n'est pas vraie ait été amassée. La preuve provient des données qui sont observées (données probantes).

  $H_0$ est l'hypothèse avec le signe « = ». On travaille « sous $H_0$ ». Analogie avec le procès : accusé présumé innocent ($H_0$) jusqu'à preuve du contraire ($H_1$).
]

// slides/Module_09_partie1/01_principes.typ · pages 8
- $H_0$ et $H_1$ sont toujours incompatibles (les événements des deux hypothèses sont mutuellement exclusifs).

- Dans notre cours, $H_0$ sera toujours une hypothèse simple ($mu = 10$).

- $H_1$ peut avoir une forme bilatérale ($mu eq.not 10$) ou unilatérale ($mu < 10$ ou $mu > 10$).

- C'est l'hypothèse de recherche qui dicte le sens de $H_1$.

#remark(title: [Complément])[
Pas les données ! Contre-exemple : $H_0 : mu = 4$ et $H_1 : mu > 3$ ne sont pas incompatibles puisque $mu = 4$ satisfait les deux. Exemple : « supérieure à 80 » donne $H_0 : mu = 80$ et $H_1 : mu > 80$.
]

// slides/Module_09_partie1/01_principes.typ · pages 9
#block(breakable: false)[
  *Quiz sur la résistance moyenne du béton*

  On souhaite vérifier que le béton d'une structure a une résistance
  moyenne supérieure à 80 MPa. On prélève dix carottes.

  + Quelles hypothèses compare-t-on?

    *Réponse.* Pour la moyenne $mu$, on teste $H_0 : mu = 80$ à la
    frontière du statu quo, contre $H_1 : mu > 80$.

  + Une moyenne échantillonnale de 81,6 MPa suffit-elle pour conclure?

    *Réponse.* Non. Un écart positif peut survenir sous $H_0$. Sous le
    modèle normal, sa plausibilité dépend de l'erreur-type
    $sigma/sqrt(10)$ et du niveau choisi pour le test.
]

// slides/Module_09_partie1/01_principes.typ · pages 10
*$sigma^2$ petit*

#illustration(image("../slides/Module_09_partie1/figures/figure-01.svg"), w: 83%, h: 175pt)

$overline(X) tilde.op cal(N)\(80\,sigma^2\/10\)$ sous $H_0$. \ $81\,6$ loin dans la queue ($81\,6 > K$) : peu plausible sous $H_0$. On rejette $H_0$.

*$sigma^2$ grand*

#illustration(image("../slides/Module_09_partie1/figures/figure-02.svg"), w: 83%, h: 175pt)

$overline(X) tilde.op cal(N)\(80\,sigma^2\/10\)$ sous $H_0$. \ $81\,6$ près de 80 ($< K$) : plausible sous $H_0$. On ne rejette pas $H_0$.

// slides/Module_09_partie1/01_principes.typ · pages 11
#definition(title: [Règle de décision et région de rejet], breakable: false)[
  Issue d'un test : Rejeter ou non $H_0$.

  Une #strong[règle de décision] est formulée #underline[avant] d'observer les données. Elle prend la forme d'une #strong[région critique] qui définit pour quels échantillons $H_0$ sera rejetée.

  Par exemple, pour $ H_0 : mu = 10 #h(2em) upright("contre") #h(2em) H_1 : mu > 10 . $ on pourrait choisir de $ upright("rejeter ") H_0 upright(" si ") overline(x) > 11 . $ Comment choisir cette valeur critique?

  Test unilatéral à droite. La région critique $overline(x) > 11$ est liée à une valeur critique. On la choisit en contrôlant les erreurs (seuil $alpha$).
]

// slides/Module_09_partie1/01_principes.typ · pages 12
#figure(
  align(center)[#table(
    columns: 3,
    align: (center,center,center,),
    table.header([], table.cell(align: center, colspan: 2)[Réalité (inconnue!)],),
    table.hline(),
    [Décision], [$H_0$ est vraie], [$H_0$ est fausse],
    [On rejette $H_0$], [#strong[Erreur de type I]], [],
    [On ne rejette pas $H_0$], [], [#strong[Erreur de type II]],
  )]
  , kind: table
  )

#remark(title: [Complément])[
Les deux cases vides correspondent aux bonnes décisions. Analogie du procès ($H_0$ : l'accusé est innocent). Erreur de type I : condamner un innocent. Erreur de type II : acquitter un coupable. La réalité est inconnue : on contrôle les probabilités d'erreur.
]

// slides/Module_09_partie1/01_principes.typ · pages 13
#definition(title: [Risques d'erreur, niveau et puissance], breakable: false)[
  On aimerait contrôler les quantités suivantes :

  $alpha & = upright(P)\(upright("erreur de type I")\)\
   & = upright(P)\(upright("rejeter ") H_0 divides H_0 upright(" vraie")\)\
   & = upright(" seuil du test")$

  $1 - beta & = upright(P)\(upright("rejeter ") H_0 divides H_0 upright(" fausse")\)\
   & = upright(P)\(upright("rejeter ") H_0 divides H_1 upright(" vraie")\)\
   & = upright(" puissance du test")$

  $ beta & = upright(P)\(upright("erreur de type II")\)\
   & = upright(P)\(upright("ne pas rejeter ") H_0 divides H_0 upright(" fausse")\) $

  Puissance $1 - beta$ : probabilité de détecter que $H_0$ est fausse. On veut $alpha$ petit et $1 - beta$ grande (donc $beta$ petit).
]

// slides/Module_09_partie1/01_principes.typ · pages 14
- #strong[L'erreur de type I est la plus grave], donc $alpha$ est fixé par le chercheur à une faible valeur (souvent $alpha = 0\,05$ ou $0\,01$).

- Plus $alpha$ est petit, plus $beta$ est grand… \ on contrôlera souvent $beta$ avec la taille d'échantillon.

#remark(title: [Complément])[
Ou $0\,10$. Si $beta$ augmente, la puissance $1 - beta$ diminue. Augmenter $n$ peut réduire $beta$. À $n$ fixe, $alpha$ et $beta$ varient en sens inverse.
]

// slides/Module_09_partie1/01_principes.typ · pages 15
#example(title: [Hypothèses sur la concentration de mercure], breakable: false)[
  Une usine affirme qu'elle ne pollue pas le lac avoisinant et que la concentration moyenne de mercure dans le sol au fond du lac ne dépasse pas 0,1 ppm. Un biologiste souhaite démontrer le contraire.

  Il prévoit tirer 10 prélèvements du sol au fond du lac et en mesurer la concentration de mercure. Il suppose que les concentrations sont i.i.d. $cal(N)\(mu\,thin 0\,02^2\)$. Les hypothèses sont :

  $H_0 :$

  $H_1 :$

  *Réponse.* $H_0 : mu = 0\,1$, affirmation de l'usine (statu quo). $H_1 : mu > 0\,1$, ce que le biologiste veut démontrer. Ici $n = 10$ et $sigma = 0\,02$ connu.
]

// slides/Module_09_partie1/01_principes.typ · pages 16–17
// slides/Module_09_partie1/01_principes.typ · pages 18
// slides/Module_09_partie1/01_principes.typ · pages 19
// slides/Module_09_partie1/01_principes.typ · pages 20
// slides/Module_09_partie1/01_principes.typ · pages 21
// slides/Module_09_partie1/01_principes.typ · pages 22
#example(title: [Comparer deux règles de rejet pour le mercure], breakable: false)[
  Pour la moyenne de dix prélèvements, l'erreur-type est $0\,02/sqrt(10)$.
  Le biologiste envisage de rejeter $H_0 : mu = 0\,10$ si $macron(x)$
  dépasse 0,11 ou si elle dépasse 0,12.

  + Quelle règle est la plus exposée à une erreur de type I?

    *Réponse.* Celle qui rejette au-dessus de 0,11. Sous $H_0$,
    les seuils standardisés sont environ 1,58 et 3,16, ce qui donne
    des probabilités de rejet de 0,057 et 0,0008.

  + Si $mu = 0\,12$, quelle règle est la plus puissante?

    *Réponse.* La première. Sous cette moyenne, les seuils standardisés
    valent environ $-1\,58$ et 0. Les probabilités de ne pas rejeter
    sont donc environ 0,057 et 0,50. Les puissances valent 0,943 et 0,50.

  #align(center)[#table(
    columns: (auto, auto, auto),
    table.header([Quantité], [Seuil 0,11], [Seuil 0,12]),
    [Risque de type I], [0,057], [0,0008],
    [Risque de type II si $mu=0\,12$], [0,057], [0,50],
    [Puissance si $mu=0\,12$], [0,943], [0,50],
  )]
]

Les deux graphiques distinguent la distribution de la moyenne sous
l'hypothèse nulle de celle utilisée pour calculer la puissance.

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  illustration(image("../slides/Module_09_partie1/figures/figure-03.svg"), w: 100%, h: 120pt),
  illustration(image("../slides/Module_09_partie1/figures/figure-04.svg"), w: 100%, h: 120pt),
)

#align(center)[#illustration(image("../slides/Module_09_partie1/figures/mercure.png"), h: 175pt)]

// slides/Module_09_partie1/01_principes.typ · pages 23
La règle de rejet de $H_0$ doit être basée sur la distribution échantillonnale de notre estimateur ($overline(X)$ ou $S^2$). Nous considérerons 5 situations pour les tests d'hypothèses à un échantillon (les mêmes que pour les intervalles de confiance (IC)) :

#figure(
  align(center)[#table(
    columns: 4,
    align: (center,center,center,left,),
    table.header([Cas], [Hyp. nulle], [Stat. de test], [Situation],),
    table.hline(),
    [1], [], [$Z_0$], [$X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$ avec $sigma^2$ connue],
    [2], [$H_0 : mu = mu_0$], [$T_0$], [$X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$ avec $sigma^2$ inconnue],
    [3], [], [$Z_0$], [$X_1\,dots.h\,X_n tilde.op$ loi inconnue, mais $n$ est grand],
    [4], [$H_0 : p = p_0$], [$Z_0$], [$X_1\,dots.h\,X_n tilde.op upright(B e r n o u l l i)\(p\)$, $n$ assez grand],
    [5], [$H_0 : sigma^2 = sigma_0^2$], [$U_0$], [$X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$],
  )]
  , kind: table
  )

#remark(title: [Complément])[
Loi sous $H_0$ dans les cinq cas, dans l'ordre : $cal(N)\(0\,1\)$, $t_(n - 1)$, approximativement $cal(N)\(0\,1\)$, approximativement $cal(N)\(0\,1\)$ et $chi_(n - 1)^2$.
]

== Tests pour la moyenne d’une population

// slides/Module_09_partie1/02_moyenne_normale.typ · pages 25
#property(title: [Statistique normale et hypothèse nulle], breakable: false)[
  Supposons un échantillon aléatoire $X_1\,dots.h\,X_n$ issu d'une population $cal(N)\(mu\,sigma^2\)$ où $mu$ est inconnue mais $sigma^2$ est connue.

  #strong[Objectif :] Tester si l'échantillon contient suffisamment de « preuves » pour rejeter $H_0 : mu = mu_0$, où $mu_0$ est une valeur donnée.

  Trois hypothèses alternatives possibles : \ $H_1 : mu eq.not mu_0$ (bilatérale) \ $H_1 : mu < mu_0$ (unilatérale à gauche) \ $H_1 : mu > mu_0$ (unilatérale à droite)

  Exemple : $H_0 : mu = 10$. Les alternatives sont respectivement $mu eq.not 10$, $mu < 10$ et $mu > 10$.
]

// slides/Module_09_partie1/02_moyenne_normale.typ · pages 26
=== Population normale de variance connue

Tester $H_0 : mu = mu_0$  contre #strong[$H_1 : mu eq.not mu_0$].

On se doute que #strong[si $overline(x)$ s'éloigne trop de $mu_0$], c'est que $H_0$ est probablement fausse.

Pour déterminer à partir de quelles valeurs $overline(x)$ « s'éloigne trop » de $mu_0$, on fixe le seuil $alpha$ à une petite valeur, comme $0\,05$ ou $0\,01$.

on cherche $C$ telle que $ alpha & = upright(P)\(upright("Rejeter ") H_0 divides H_0 upright(" est vraie")\)\
 & = upright(P) #scale(x: 120%, y: 120%)[\(]\|overline(X) - mu_0\|> C divides H_0 upright(" est vraie") #scale(x: 120%, y: 120%)[\)] . $

#remark(title: [Complément])[
Ou $0\,10$. $C$ est l'écart « trop grand » entre $overline(x)$ et $mu_0$. La zone de non-rejet est entre $mu_0 - C$ et $mu_0 + C$. Au-delà, on rejette.
]

// slides/Module_09_partie1/02_moyenne_normale.typ · pages 27
// slides/Module_09_partie1/02_moyenne_normale.typ · pages 28
// slides/Module_09_partie1/02_moyenne_normale.typ · pages 29
// slides/Module_09_partie1/02_moyenne_normale.typ · pages 30–31
#theorem(title: [Règles bilatérale et unilatérales du test normal], breakable: false)[
  Soit un échantillon normal de taille $n$, avec variance $sigma^2$
  connue. Sous $H_0 : mu = mu_0$, la statistique
  $ Z_0 = frac(overline(X)-mu_0, sigma/sqrt(n)) $
  suit la loi normale centrée réduite. On note $z_q$ le quantile
  qui laisse une probabilité $q$ dans la queue de droite.

  #align(center)[#table(
    columns: (auto, auto),
    table.header([Hypothèse alternative], [Rejet au seuil $alpha$]),
    [$mu eq.not mu_0$], [$abs(z_0) > z_(alpha/2)$],
    [$mu > mu_0$], [$z_0 > z_alpha$],
    [$mu < mu_0$], [$z_0 < -z_alpha$],
  )]

  Pour le test bilatéral, la symétrie donne une probabilité $alpha/2$
  dans chaque queue. Le seuil d'écart à la moyenne nulle sur l'échelle
  de $overline(X)$ est $C = z_(alpha/2) sigma/sqrt(n)$. Pour un test
  unilatéral, la probabilité de rejet sous $H_0$ est placée dans une
  seule queue.
]

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  illustration(image("../slides/Module_09_partie1/figures/moyenne-normale.png"), w: 100%, h: 108pt),
  illustration(image("../slides/Module_09_partie1/figures/moyenne-standardisee.png"), w: 100%, h: 108pt),
)

#align(center)[#illustration(image("../slides/Module_09_partie1/figures/figure-05.svg"), h: 115pt)]

// slides/Module_09_partie1/02_moyenne_normale.typ · pages 32
#example(title: [Test sur le remboursement moyen])[
  Une compagnie affirme que le remboursement d'impôt moyen aux étudiants qui ont utilisé son service est d'au moins 1100 \$. \ Un échantillon aléatoire de 20 étudiants ayant utilisé le service ont obtenu un remboursement moyen de 1060 \$. \ En supposant une distribution normale d'écart-type 100 \$ pour le remboursement d'un étudiant, peut-on conclure que la compagnie fait de la fausse publicité, au seuil $alpha = 0\,05$?

  *Réponse.* $H_0 : mu = 1100$, $H_1 : mu < 1100$. On rejette $H_0$ si $z_0 < - z_alpha = - z_(0\,05) = - 1\,645$, où $Z_0 =\(overline(X) - 1100\)\/\(100\/sqrt(20)\)tilde.op cal(N)\(0\,1\)$ sous $H_0$. L'aire à gauche du seuil est de 5 %.

  // slides/Module_09_partie1/02_moyenne_normale.typ · pages 33

  $z_0 =\(1060 - 1100\)\/\(100\/sqrt(20)\)= - 1\,79$. L'hypothèse nulle est rejetée car $- 1\,79 < - 1\,645$. Les données indiquent un remboursement moyen inférieur à 1 100 \$ au seuil de 5 %.
]

// slides/Module_09_partie1/02_moyenne_normale.typ · pages 34–35
=== Décision à partir de la valeur-p

#definition(title: [Valeur-p])[
Le seuil observé d'un test, noté $alpha^(*)$, est la #strong[plus petite valeur de $alpha$] pour laquelle cet échantillon nous permettrait de rejeter $H_0$.

$alpha^(*)$ peut être vu comme la #strong[probabilité d'observer un autre échantillon « au moins aussi extrême » sous $H_0$].

$ #box(stroke: black, inset: 3pt, [$ upright("On rejette ") H_0 upright(" au seuil ") alpha quad arrow.l.r.double quad alpha^(*) lt.eq alpha . $]) $

#remark(title: [Complément])[
« Extrême » dans le sens de $H_1$ ! Exemple : $alpha^(*) = 0\,03$ donne un rejet à 5 %, mais pas à 1 %.
]
] <def-valeur-p>

// slides/Module_09_partie1/02_moyenne_normale.typ · pages 36–38
#property(title: [Valeur-p et compatibilité avec l'hypothèse nulle], breakable: false)[
  $alpha^(*)$ peut s'interpréter comme #strong[une mesure de la compatibilité entre $H_0$ et les observations], c'est la significativité statistique du test.

  Plus la valeur-p est faible, moins notre échantillon semble plausible sous $H_0$.

  #strong[Attention!] La valeur-p ne donne pas d'information sur la distance entre $mu_0$ et le « vrai » $mu$ (ou n'importe quel paramètre d'intérêt).

  $alpha^(*)$ petit : échantillon peu plausible sous $H_0$ $arrow.r$ on rejette $H_0$. Significatif $eq.not$ important ! Si $n$ est très grand, $alpha^(*)$ peut être petit même si $mu$ est très proche de $mu_0$. Attention : $alpha^(*)$ n'est pas la probabilité que $H_0$ soit vraie.
]

// slides/Module_09_partie1/02_moyenne_normale.typ · pages 39
#example(title: [Valeur-p pour la concentration de mercure], breakable: true)[
  Retournons à l'exemple sur la concentration de mercure. Si la concentration moyenne observée pour les 10 prélèvements est de 0,111 ppm, quel est le seuil observé du test?

  *Réponse.*

  #align(center)[#illustration(image("../slides/Module_09_partie1/figures/mercure.png"), w: 70%, h: 186pt)]

  $H_0 : mu = 0\,1$, $H_1 : mu > 0\,1$. Le seuil observé est l'aire sous la courbe de $H_0$ à droite de $overline(x) = 0\,111$, la probabilité d'observer un autre échantillon « au moins aussi extrême » sous $H_0$.

  // slides/Module_09_partie1/02_moyenne_normale.typ · pages 40

  Sous $H_0$, $overline(X) tilde.op cal(N)\(0\,1\,0\,02^2\/10\)$. $ alpha^(*) & = upright(P)\(overline(X) > 0\,111 divides mu = 0\,1\)\
   & = upright(P) #h(-1em) (frac(overline(X) - 0\,1, 0\,02\/sqrt(10)) > frac(0\,111 - 0\,1, 0\,02\/sqrt(10)))\
   & = upright(P)\(Z_0 > 1\,74\)\,#h(2em) Z_0 tilde.op cal(N)\(0\,1\)\
   & = 1 - 0\,9591 = 0\,041 . $ Au seuil $alpha = 0\,05$, on rejette $H_0$ car $alpha^(*) = 0\,041 < 0\,05$. \ Au seuil $alpha = 0\,01$, on ne rejette pas $H_0$ car $alpha^(*) = 0\,041 > 0\,01$.

  // slides/Module_09_partie1/02_moyenne_normale.typ · pages 41

  $H_0 : mu = mu_0$,   $H_1 : mu > mu_0$,   au seuil $alpha = 5 thin %$.

  On rejette si $z_0 > z_(0\,05)$.

  #align(center)[#illustration(image("../slides/Module_09_partie1/figures/figure-06.svg"), w: 83%, h: 175pt)]

  Comme $z_0^(\(1\)) < z_(0\,05)$ ($alpha_1^(*) > 5 thin %$), on ne rejette pas $H_0$. \ Comme $z_0^(\(2\)) > z_(0\,05)$ ($alpha_2^(*) < 5 thin %$), on rejette $H_0$.
]

// slides/Module_09_partie1/02_moyenne_normale.typ · pages 42
// slides/Module_09_partie1/02_moyenne_normale.typ · pages 43
// slides/Module_09_partie1/02_moyenne_normale.typ · pages 44
#block(breakable: true)[
  *Quiz sur les décisions et la valeur-p*

  Un test unilatéral à gauche sur 20 observations compare $H_0 : mu = 5$
  à $H_1 : mu < 5$. Sa valeur-p vaut 0,09. On suppose que l'écart-type
  de la population est connu et identique pour tous les tests du quiz.

  + La moyenne observée est-elle inférieure à 5?

    *Réponse.* Oui. Pour une queue gauche, une valeur-p inférieure
    à $1/2$ correspond à une statistique standardisée négative.

  + Le test rejette-t-il $H_0$ au seuil de 5 %?

    *Réponse.* Non, car $0\,09 > 0\,05$.

  + Le test rejette-t-il $H_0$ au seuil de 10 %?

    *Réponse.* Oui, car $0\,09 < 0\,10$.

  + En testant plutôt $mu = 4$ contre $mu < 4$, rejette-t-on au seuil de 5 %?

    *Réponse.* Non. Abaisser la moyenne nulle augmente la valeur de
    $(macron(x)-mu_0)/(sigma/sqrt(n))$ et fait passer la valeur-p
    au-dessus de 0,09.

    #illustration(image("../slides/Module_09_partie1/figures/figure-07.svg"), w: 79%, h: 125pt)

  + En testant plutôt $mu = 6$ contre $mu < 6$, rejette-t-on au seuil de 5 %?

    *Réponse.* La nouvelle valeur-p est inférieure à 0,09. Il faut
    connaître l'erreur-type, ou la nouvelle statistique, pour établir
    si elle descend sous 0,05.

    #illustration(image("../slides/Module_09_partie1/figures/figure-08.svg"), w: 79%, h: 125pt)

  + Avec 40 observations et la même moyenne observée, la valeur-p du test
    initial serait-elle supérieure à 0,09?

    *Réponse.* Non. L'erreur-type diminue, ce qui rend la statistique
    plus négative et réduit la valeur-p.

    #illustration(image("../slides/Module_09_partie1/figures/figure-09.svg"), w: 79%, h: 125pt)
]

// slides/Module_09_partie1/02_moyenne_normale.typ · pages 45
#property(title: [Calcul de la valeur-p selon l'hypothèse alternative], breakable: false)[
  De la définition du seuil observé $alpha^(*)$, on peut facilement déduire les formules générales suivantes (pour le cas 1 : loi normale, $sigma^2$ connue) :

  - Pour $H_0 : mu = mu_0$ contre $H_1 : mu eq.not mu_0$ : \ $alpha^(*) = upright(P)\(\|Z\|>\|z_0\|\)= 2 thin upright(P)\(Z >\|z_0\|\)$. (on note parfois $z_(o b s)$ au lieu de $z_0$ pour la valeur observée de la statistique.)

  - Pour $H_0 : mu = mu_0$ contre $H_1 : mu > mu_0$ : \ $alpha^(*) = upright(P)\(Z > z_0\)$.

  - Pour $H_0 : mu = mu_0$ contre $H_1 : mu < mu_0$ : \ $alpha^(*) = upright(P)\(Z < z_0\)$.

  Schémas des aires : bilatéral, les deux queues au-delà de $-\|z_0\|$ et $\|z_0\|$ \; à droite, l'aire au-dessus de $z_0$ \; à gauche, l'aire au-dessous de $z_0$.
]

// slides/Module_09_partie1/02_moyenne_normale.typ · pages 46
#example(title: [Valeur-p du test sur les remboursements], breakable: false)[
  Quel est le seuil observé du test réalisé sur la moyenne des remboursements d'impôts?

  *Réponse.*

  $alpha^(*) = upright(P)\(Z < - 1\,79\)$ où $Z tilde.op cal(N)\(0\,1\)$. Donc $alpha^(*) = 1 - Phi\(1\,79\)= 1 - 0\,9633 = 0\,037$. Comme $0\,037 < 0\,05$, on rejette $H_0$ au seuil de 5 %, mais pas au seuil de 1 % puisque $0\,037 > 0\,01$.
]

// slides/Module_09_partie1/03_puissance.typ · pages 47
=== Puissance et dimensionnement

- Rappel : $ upright("Puissance du test") = upright(P)\(upright("rejeter ") H_0 divides H_1 upright(" est vraie")\). $

- En général, $H_1$ ne spécifie pas une valeur unique de $mu$, mais un intervalle de valeurs.

- On calcule la puissance pour une valeur plausible ou arbitraire de $mu$ sous $H_1$, que nous noterons $mu_1$.

#remark(title: [Complément])[
$1 - beta$ est la puissance. Dans le calcul de puissance qui suit, pour $H_1 : mu > 10$, on choisit $mu_1 = 11$. On calcule $upright(P)\(upright("rejeter ") H_0\)$ avec $mu = mu_1$ (pas avec $mu_0$).
]

// slides/Module_09_partie1/03_puissance.typ · pages 48
#example(title: [Puissance pour une moyenne différente de la valeur nulle])[
  On pige un échantillon $X_1\,dots.h\,X_16$ d'une loi $cal(N)\(mu\,64\)$ pour tester, au seuil $alpha = 0\,10$ : $ H_0 & : mu = 10\
  H_1 & : mu > 10 $ Quelle est la puissance du test si en vérité $mu = 11$?

  *Réponse.*

  $z_(0\,1) = 1\,28$. Sous $H_0$, $Z_0 =\(overline(X) - 10\)\/\(8\/4\)tilde.op cal(N)\(0\,1\)$. Mais $H_0$ n'est pas vraie ! Sous $mu = 11$, c'est $Z_1 =\(overline(X) - 11\)\/\(8\/4\)$ qui suit $cal(N)\(0\,1\)$. Ainsi $1 - beta = upright(P)\(Z_0 > 1\,28 divides mu = 11\)$.

  // slides/Module_09_partie1/03_puissance.typ · pages 49

  Sous $H_1$, $overline(X) tilde.op cal(N)\(11\,4\)$.

  $1 - beta & = upright(P) #h(-1em) (frac(overline(X) - 10, 2) > 1 \, 28 thin mid(bar.v) thin mu = 11)\
   & = upright(P)\(overline(X) > 12\,56 divides mu = 11\)\
   & = upright(P) #h(-1em) (frac(overline(X) - 11, 2) > frac(12\,56 - 11, 2))\
   & = upright(P)\(Z_1 > 0\,78\)\,quad Z_1 tilde.op cal(N)\(0\,1\)\
   & = 1 - 0\,7823 = 0\,218 .$

  #illustration(image("../slides/Module_09_partie1/figures/figure-10.svg"), w: 83%, h: 175pt)

  La puissance est donc d’environ $0\,218$.
]

// slides/Module_09_partie1/03_puissance.typ · pages 50
#property(title: [Facteurs qui déterminent la puissance], breakable: true)[
  Trois facteurs importants influencent la puissance d'un test :

  + #strong[la différence entre $mu_0$ et $mu_1$] : plus $mu_1$ s'éloigne de $mu_0$, plus la puissance augmente.

  #align(center)[#illustration(image("../slides/Module_09_partie1/figures/puissance-distance.png"), w: 70%, h: 192pt)]

  $mu_1$ loin de $mu_0$ : courbes moins superposées, $beta$ diminue et $1 - beta$ augmente.

  // slides/Module_09_partie1/03_puissance.typ · pages 51

  #block(breakable: true)[
  #block[
  #set enum(numbering: "1.", start: 2)
  + #strong[le seuil du test] : plus $alpha$ augmente, plus la puissance augmente.
  ]

  #align(center)[#illustration(image("../slides/Module_09_partie1/figures/puissance-seuil.png"), w: 70%, h: 211pt)]
  ]

  $alpha$ augmente : la valeur critique est plus proche de $mu_0$, $beta$ diminue et $1 - beta$ augmente. Mais il y a plus de risque d'erreur de type I !

  // slides/Module_09_partie1/03_puissance.typ · pages 52

  #block(breakable: true)[
  #block[
  #set enum(numbering: "1.", start: 3)
  + #strong[la taille d'échantillon] : plus $n$ augmente, plus la puissance augmente.
  ]

  #align(center)[#illustration(image("../slides/Module_09_partie1/figures/puissance-taille.png"), w: 70%, h: 211pt)]
  ]

  $n$ augmente, $upright(V a r)\(overline(X)\)$ diminue, les courbes sont plus étroites, $beta$ diminue et $1 - beta$ augmente.

  // slides/Module_09_partie1/03_puissance.typ · pages 53

  + Le statisticien n'a aucun contrôle sur $mu$, la vraie valeur de la moyenne. Il peut demander au chercheur la plus petite différence qu'il considère importante.

  + On peut augmenter $alpha$ pour augmenter la puissance, mais on augmente les chances de faire une erreur de type I.

  + En pratique, #strong[la seule option est souvent d'augmenter la puissance en choisissant $n$ suffisamment grand].

  Point 1 : c'est le $mu_1$ utilisé pour calculer la puissance. Le calcul de taille ci-dessous reprend ce seuil de puissance.
]

// slides/Module_09_partie1/03_puissance.typ · pages 54
#example(title: [Taille nécessaire pour une puissance de 80 %], breakable: true)[
  On reconsidère notre échantillonnage dans une population $cal(N)\(mu\,64\)$ pour tester (avec $alpha = 0\,10$) $ H_0 & : mu = 10\
  H_1 & : mu > 10 $ Quelle est la taille d'échantillon nécessaire pour que la puissance soit de 80 % si $mu = 11$?

  *Réponse.* L'inconnue est $n$. $upright(P)\(\(overline(X) - 10\)\/\(8\/sqrt(n)\)> 1\,28 divides mu = 11\)= 0\,8$, donc $upright(P)\(overline(X) > 10 + 1\,28 times 8\/sqrt(n) divides mu = 11\)= 0\,8$.

  // slides/Module_09_partie1/03_puissance.typ · pages 55

  $ upright(P) #h(-1em) (frac(overline(X) - 11, 8\/sqrt(n)) > frac(10 + 1\,28 dot.op 8\/sqrt(n) - 11, 8\/sqrt(n))) = 0\,8 . $

  $upright(P) #h(-1em) (Z_1 > 1 \, 28 - sqrt(n) / 8) = 0\,8\,quad Z_1 tilde.op cal(N)\(0\,1\).$ \ $1\,28 - sqrt(n) / 8 = - z_(0\,2) = - 0\,84$. \ $sqrt(n) = 8\(1\,28 + 0\,84\)= 16\,96 med arrow.r.double med n gt.eq 287\,6$.

  #illustration(image("../slides/Module_09_partie1/figures/figure-11.svg"), w: 83%, h: 175pt)

  Attention aux arrondis : avec $z_(0\,1) = 1\,2816$ et $z_(0\,2) = 0\,8416$, \ $sqrt(n) gt.eq 8\(1\,2816 + 0\,8416\)= 16\,99 med arrow.r.double med n gt.eq 288\,5$.

  #strong[Donc $n = 289$ pour avoir $1 - beta gt.eq 0\,8$]   ($n = 288$ : $1 - beta = 0\,7995 < 0\,8$).
]

=== Population normale de variance inconnue

// slides/Module_09_partie1/04_autres_tests.typ · pages 57
#theorem(title: [Test de Student pour une moyenne normale])[
  Comment faire un test sur $mu$ si la variance est inconnue?

  Le test basé sur $Z_0$ est inapproprié puisque l'erreur de type I qui serait commise serait supérieure à $alpha$.

  Si la variance est inconnue, on utilise la statistique $ T_0 = frac(overline(X) - mu_0, S\/sqrt(n)) . $ Sous $H_0$, on sait que $T_0 tilde.op t_(n - 1)$.

  $mu_0$ est la valeur de $mu$ sous $H_0$. $S$ au lieu de $sigma$. Loi de Student à $n - 1$ degrés de liberté. $t_(alpha\;n - 1) > z_alpha$ car la loi $t$ a des queues plus épaisses que $cal(N)\(0\,1\)$. Avec les seuils normaux, on rejetterait $H_0$ trop souvent (vrai seuil $> alpha$).

  // slides/Module_09_partie1/04_autres_tests.typ · pages 58

  Au seuil $alpha$, on rejette $H_0 : mu = mu_0$ …

  - #underline[Test bilatéral ($H_1 : mu eq.not mu_0$) :]

    - on rejette $H_0$ si $\|t_0\|> t_(alpha\/2\;thin n - 1)$

    - $alpha^(*) = upright(P)\(\|t_(n - 1)\|>\|t_0\|\)= 2 thin upright(P)\(t_(n - 1) >\|t_0\|\)$

  - #underline[Test unilatéral à droite ($H_1 : mu > mu_0$) :]

    - on rejette $H_0 : mu = mu_0$ si $t_0 > t_(alpha\;thin n - 1)$

    - $alpha^(*) = upright(P)\(t_(n - 1) > t_0\)$

  - #underline[Test unilatéral à gauche ($H_1 : mu < mu_0$) :]

    - on rejette $H_0 : mu = mu_0$ si $t_0 < - t_(alpha\;thin n - 1)$.

    - $alpha^(*) = upright(P)\(t_(n - 1) < t_0\)$

  Bilatéral : les aires $alpha\/2$ sont au-delà des deux seuils $- t_(alpha\/2\;n - 1)$ et $t_(alpha\/2\;n - 1)$. Avec une table, on encadre $alpha^(*)$. Exemple unilatéral droit, $t_19$ et $t_0 = 1\,9$ : $1\,729 < 1\,9 < 2\,093$ (quantiles $t_(0\,05\;19)$ et $t_(0\,025\;19)$), donc $0\,025 < alpha^(*) < 0\,05$.
]

// slides/Module_09_partie1/04_autres_tests.typ · pages 59–60
#underline[Seuils observés :] \ Dans tous les cas, on peut énoncer la règle suivante :

*On rejette $H_0$ si $alpha^(*) < alpha$.*

C'est le calcul de la valeur-p ($alpha^(*)$) qui change selon le test.

#underline[Puissance :] \ Les calculs de puissance pour le cas 2 font appel à une loi $t$ #emph[décentrée] et ne seront donc #strong[pas couverts dans ce cours].

#remark(title: [Complément])[
À côté de $alpha^(*) < alpha$, l'annotation ajoute « ou $lt.eq$ ». Calcul de puissance avec la loi $t$ décentrée : hors programme.
]

// slides/Module_09_partie1/04_autres_tests.typ · pages 61
#example(title: [Test sur l'amplification moyenne des transistors])[
  Une fabrique achète régulièrement des transistors à un fournisseur. Les données passées montrent que le coefficient d'amplification de ces transistors avait une distribution normale de moyenne 155.

  Lors d'un nouveau contrôle sur 20 transistors, on observe un coefficient d'amplification moyen de 152 et un écart-type de 10. Peut-on admettre, au seuil de 1 %, que le coefficient moyen a changé?

  *Réponse.* $H_0 : mu = 155$ contre $H_1 : mu eq.not 155$. $T_0 =\(overline(X) - 155\)\/\(S\/sqrt(20)\)tilde.op t_19$ sous $H_0$. On rejette $H_0$ si $\|t_0\|> t_(alpha\/2\;n - 1) = t_(0\,005\;19) = 2\,861$. Aire de chaque queue : 0,005.

  // slides/Module_09_partie1/04_autres_tests.typ · pages 62

  $t_0 =\(152 - 155\)\/\(10\/sqrt(20)\)= - 1\,34$. L'hypothèse nulle n'est pas rejetée car $\|t_0\|= 1\,34 < 2\,861$. Le coefficient moyen n'a pas changé de façon significative (pas assez de preuves qu'il a changé). $alpha^(*) = 2 upright(P)\(t_19 >\|t_0\|\)= 2 upright(P)\(t_19 > 1\,34\)in\]0\,10\;0\,20\[$ ($approx 0\,196$), car $t_(0\,10\;19) = 1\,328 < 1\,34 < 1\,729 = t_(0\,05\;19)$.
]

=== Loi inconnue et grand échantillon

// slides/Module_09_partie1/04_autres_tests.typ · pages 64
#theorem(title: [Test asymptotique pour une moyenne], breakable: false)[
  Si la loi théorique des observations en cause est inconnue, comment faire un test sur la moyenne?

  Si $n$ est grand (au moins 30), le test présenté au cas 1 peut être utilisé en remplaçant $sigma$ par l'écart-type échantillonnal $S$ dans la définition de $Z_0$.

  Les probabilités d'erreur de type I et II ($alpha$ et $beta$) seront alors approximatives (car la loi normale est un modèle approximatif pour $overline(X)$ lorsque $n$ est grand).

  Par le TCL, $overline(X) approx cal(N)\(mu\,sigma^2\/n\)$. $Z_0 =\(overline(X) - mu_0\)\/\(S\/sqrt(n)\)approx cal(N)\(0\,1\)$. Mêmes règles de décision que le cas 1. Le dénominateur est $sigma\/sqrt(n)$ si $sigma^2$ est connue.
]

== Tests d'hypothèses sur une proportion

// slides/Module_09_partie1/04_autres_tests.typ · pages 66
#theorem(title: [Test asymptotique pour une proportion], breakable: false)[
  On suppose que $X_1\,dots.h\,X_n$ i.i.d. loi $upright(B e r n o u l l i)\(p\)$, où $p$ est inconnue et où $n gt.eq 30$. Les hypothèses du test bilatéral seront : $ H_0 & : p = p_0\
  H_1 & : p eq.not p_0 $ Par le théorème central limite (TCL), nous savons que sous $H_0$, $hat(p) approx cal(N) #h(-1em) (p_0 \, frac(p_0\(1 - p_0\), n))$ et donc $ Z_0 = frac(hat(p) - p_0, sqrt(p_0\(1 - p_0\)\/n)) approx cal(N)\(0\,1\) $ et nous rejetons $H_0$ si $\|z_0\|> z_(alpha\/2)$. \ Les tests unilatéraux se construisent de façon similaire.

  $hat(p)$ est la proportion échantillonnale. Tests unilatéraux : pour $H_1 : p > p_0$, rejet si $z_0 > z_alpha$ \; pour $H_1 : p < p_0$, rejet si $z_0 < - z_alpha$. Règles du cas 1.
]

== Tests d'hypothèses sur la variance

// slides/Module_09_partie1/04_autres_tests.typ · pages 68
#property(title: [Statistique de test pour une variance normale], breakable: false)[
  Si on veut contrôler la variabilité d'un procédé, on peut effectuer un test d'hypothèses portant sur la variance d'une distribution.

  Ces tests sont relativement simples dans le cas où nous recueillons un #strong[échantillon aléatoire $X_1\,dots.h\,X_n$ issu d'une population $cal(N)\(mu\,sigma^2\)$].

  Attention : ce test est très sensible à la normalité ! Pour des données non normales, le vrai seuil peut être très différent de $alpha$.
]

// slides/Module_09_partie1/04_autres_tests.typ · pages 69–70
#theorem(title: [Règles de décision du test du khi-carré], breakable: true)[
  On suppose $X_1\,dots.h\,X_n$ un échantillon aléatoire d'une distribution $cal(N)\(mu\,sigma^2\)$ pour laquelle on veut tester $ H_0 : sigma^2 = sigma_0^2 upright(" contre ") H_1 : sigma^2 eq.not sigma_0^2 . $ On voudra rejeter $H_0$ lorsque $S^2$ sera éloignée de $sigma_0^2$, donc pour des valeurs éloignées de $n - 1$ pour la statistique $ U_0 = frac(\(n - 1\)S^2, sigma_0^2) . $ Si $H_0$ est vraie, alors $U_0 tilde.op chi_(n - 1)^2$. \ Test de seuil $alpha$ : \ #strong[on rejette $H_0$ si $u_0 < chi_(1 - alpha\/2\;n - 1)^2$ ou si $u_0 > chi_(alpha\/2\;n - 1)^2$.]

  $upright(E)\[U_0\]= n - 1$ sous $H_0$. Les deux queues de la loi du khi-deux ont une aire $alpha\/2$.

  // slides/Module_09_partie1/04_autres_tests.typ · pages 71

  Au seuil $alpha$, on rejette $H_0 : sigma^2 = sigma_0^2$ …

  - #underline[Test unilatéral à droite ($H_1 : sigma^2 > sigma_0^2$) :]

    - on rejette $H_0 : sigma^2 = sigma_0^2$ si $u_0 > chi_(alpha\;n - 1)^2$

    - $alpha^(*) = upright(P)\(chi_(n - 1)^2 > u_0\)$

  - #underline[Test unilatéral à gauche ($H_1 : sigma^2 < sigma_0^2$) :]

    - on rejette $H_0 : sigma^2 = sigma_0^2$ si $u_0 < chi_(1 - alpha\;n - 1)^2$.

    - $alpha^(*) = upright(P)\(chi_(n - 1)^2 < u_0\)$

  Dans les croquis, $alpha$ est l'aire à droite de $chi_(alpha\;n - 1)^2$ pour le premier test et à gauche de $chi_(1 - alpha\;n - 1)^2$ pour le second.
]

// slides/Module_09_partie1/04_autres_tests.typ · pages 72
#example(title: [Test sur la variance du poids des sacs de sucre])[
  On évalue une nouvelle machine pour remplir des sacs de sucre. La compagnie est prête à tolérer une variance de 7 g$""^2$. Un test sur 31 sacs donne une variance échantillonnale de 8,2 g$""^2$. La variance est-elle trop grande au seuil $alpha = 0\,05$?

  *Réponse.* $H_0 : sigma^2 = 7$ contre $H_1 : sigma^2 > 7$. On rejette $H_0$ si $u_0 > chi_(alpha\;n - 1)^2 = chi_(0\,05\;30)^2 = 43\,77$. Sous $H_0$, $U_0 =\(n - 1\)S^2\/sigma_0^2 = 30 S^2\/7 tilde.op chi_30^2$.

  // slides/Module_09_partie1/04_autres_tests.typ · pages 73

  $u_0 = 30 s^2\/7 = 30 times 8\,2\/7 = 35\,14$. On ne rejette pas $H_0$ car $35\,14 < 43\,77$. La variance n'est pas significativement supérieure à 7 g$""^2$ (pas de preuve que la variance est trop grande). $alpha^(*) = upright(P)\(chi_30^2 > 35\,14\)in\]0\,10\;0\,50\[$ ($approx 0\,237$) car $chi_(0\,50\;30)^2 = 29\,34 < 35\,14 < 40\,26 = chi_(0\,10\;30)^2$.
]

== Intervalles de confiance et tests bilatéraux

// slides/Module_09_partie1/04_autres_tests.typ · pages 75
#theorem(title: [Équivalence entre intervalle de confiance et test bilatéral], breakable: false)[
  Il existe une forte relation entre les intervalles de confiance et les tests bilatéraux.

  L'examen des régions critiques des tests pour $H_0 : mu = mu_0$ vs $H_1 : mu eq.not mu_0$ montre que $ upright("On rejette ") H_0 : mu = mu_0\
  upright("au seuil ") alpha quad arrow.l.r.double quad upright("L’intervalle de confiance pour ") mu\
  upright("de niveau ") 1 - alpha\
  upright("ne contient pas la valeur ") mu_0 . $ Idem pour $sigma^2$.

  On rejette $H_0$ si $\(overline(X) - mu_0\)\/\(sigma\/sqrt(n)\)> z_(alpha\/2)$ ou si $\(overline(X) - mu_0\)\/\(sigma\/sqrt(n)\)< - z_(alpha\/2)$. Cela équivaut à $mu_0 < overline(X) - z_(alpha\/2) sigma\/sqrt(n)$ ou $mu_0 > overline(X) + z_(alpha\/2) sigma\/sqrt(n)$. Ce sont les bornes de l'IC à $1 - alpha$ : $mu_0 in.not upright(I C)$.
]

// slides/Module_09_partie1/04_autres_tests.typ · pages 76
#block(breakable: false)[
  *Quiz sur les conclusions obtenues à partir d'un intervalle de confiance*

  L'intervalle bilatéral à 99 % pour $mu$ est $[2\,26; 3\,41]$.
  On considère les tests bilatéraux correspondants.

  + Au seuil de 1 %, rejette-t-on $H_0 : mu = 3$?

    *Réponse.* Non, car 3 appartient à l'intervalle à 99 %.

  + Au seuil de 1 %, rejette-t-on $H_0 : mu = 4$?

    *Réponse.* Oui, car 4 est en dehors de cet intervalle.

  + Au seuil de 5 %, rejette-t-on $H_0 : mu = 3$?

    *Réponse.* L'intervalle à 99 % ne permet pas de trancher. Il faut
    savoir si 3 appartient aussi à l'intervalle correspondant à 95 %.

  + Au seuil de 5 %, rejette-t-on $H_0 : mu = 4$?

    *Réponse.* Oui. L'intervalle construit à 95 % par la même méthode est
    inclus dans celui à 99 %, qui exclut déjà 4.
]

== Tests pour deux populations

// slides/Module_09_partie2/01_introduction.typ · pages 3
#underline[Avec UN échantillon :] \ Tester si un paramètre prend une valeur précise ($H_0 : mu = 200$)

#underline[Avec DEUX échantillons :] \ #strong[Tester si le paramètre prend la même valeur dans deux populations] ($H_0 : mu_1 = mu_2$).

Exemples :

- La concentration moyenne de phosphate dans le sol est-elle la même dans la région A que dans la région B?

- La variabilité du débit de la rivière C est-elle inférieure à celle du débit de la rivière D?

#remark(title: [Complément])[
Pour le phosphate : $H_0 : mu_A = mu_B$. Pour les débits : $H_1 : sigma_C^2 < sigma_D^2$ (test $F$, pas dans ce cours).
]

// slides/Module_09_partie2/01_introduction.typ · pages 4
Les mêmes étapes de construction du test d'hypothèses qu'avec une population :

+ Formuler $H_0$ et $H_1$.

+ Établir une règle pour le rejet de $H_0$ basée sur un seuil $alpha$ et une loi échantillonnale appropriée.

+ Utiliser les données pour calculer la statistique observée.

+ Décider de rejeter ou non $H_0$.

+ Énoncer la conclusion dans les termes de l'étude.

#remark(title: [Complément])[
À l'étape 2, il s'agit de la loi de la statistique sous $H_0$.
]

// slides/Module_09_partie2/01_introduction.typ · pages 5
#figure(
  align(center)[#table(
    columns: 4,
    align: (center,center,left,left,),
    [], [1)], [$X_11\,dots.h\,X_(1 n_1) & tilde.op cal(N)\(mu_1\,sigma_1^2\)\
    X_21\,dots.h\,X_(2 n_2) & tilde.op cal(N)\(mu_2\,sigma_2^2\)}$], [$sigma_1^2$ et $sigma_2^2$ \ #strong[connues]],
    [$H_0 : mu_1 = mu_2$], [2)], [$X_11\,dots.h\,X_(1 n_1) & tilde.op cal(N)\(mu_1\,sigma^2\)\
    X_21\,dots.h\,X_(2 n_2) & tilde.op cal(N)\(mu_2\,sigma^2\)}$], [$sigma_1^2$ et $sigma_2^2$ #strong[inconnues] \ mais #strong[égales]],
    [Éch. \ #strong[indép.]], [3)], [$X_11\,dots.h\,X_(1 n_1) & tilde.op cal(N)\(mu_1\,sigma_1^2\)\
    X_21\,dots.h\,X_(2 n_2) & tilde.op cal(N)\(mu_2\,sigma_2^2\)}$], [$sigma_1^2$ et $sigma_2^2$ #strong[inconnues] \ mais #strong[inégales]],
    [$H_0 : mu_1 = mu_2$ \ Éch. #strong[appariés]], [4)], [$X_11\,dots.h\,X_(1 n) & tilde.op cal(N)\(mu_1\,sigma_1^2\)\
    X_21\,dots.h\,X_(2 n) & tilde.op cal(N)\(mu_2\,sigma_2^2\)}$], [$sigma_1^2$ et $sigma_2^2$ #strong[inconnues], \ dépend. par paires],
    [$H_0 : p_1 = p_2$ \ Éch. indép.], [5)], table.cell(align: left, colspan: 2)[$X_11\,dots.h\,X_(1 n_1) & tilde.op upright(B e r n o u l l i)\(p_1\)\
    X_21\,dots.h\,X_(2 n_2) & tilde.op upright(B e r n o u l l i)\(p_2\)$],
  )]
  , kind: table
  )

== Comparaison de deux moyennes

// slides/Module_09_partie2/01_introduction.typ · pages 7
#block(breakable: false)[
  *Quiz sur les lois des moyennes et de leur différence*

  On prélève deux échantillons indépendants, l'un de taille 10 dans une
  population $cal(N)(30;16)$ et l'autre de taille 25 dans une population
  $cal(N)(10;25)$.

  + Quelle est la loi de $overline(X)$?

    *Réponse.* $overline(X) tilde.op cal(N)(30; 16/10)$.

  + Quelle est la loi de $overline(X) - overline(Y)$?

    *Réponse.* Les moyennes se soustraient et les variances s'additionnent
    par indépendance. Ainsi
    $overline(X) - overline(Y) tilde.op cal(N)(20; 2\,6)$.
]

// slides/Module_09_partie2/02_moyennes_independantes.typ · pages 8
=== Échantillons indépendants et variances connues

On recueille #strong[deux échantillons indépendants] dans des populations où la variable $X$ est distribuée selon des lois normales de moyennes $mu_1$ et $mu_2$ et de variances $sigma_1^2$ et $sigma_2^2$ connues. $ X_11\,dots.h\,X_(1 n_1) tilde.op^(upright(i . i . d .)) cal(N)\(mu_1\,sigma_1^2\)#h(2em) X_21\,dots.h\,X_(2 n_2) tilde.op^(upright(i . i . d .)) cal(N)\(mu_2\,sigma_2^2\). $ On connaît la loi des moyennes : $ overline(X)_1 tilde.op cal(N) #h(-1em) (mu_1 \, sigma_1^2 / n_1) #h(2em) overline(X)_2 tilde.op cal(N) #h(-1em) (mu_2 \, sigma_2^2 / n_2) $ On déduit la loi de la différence des moyennes : $ overline(X)_1 - overline(X)_2 tilde.op cal(N) #h(-1em) (mu_1 - mu_2 \, sigma_1^2 / n_1 + sigma_2^2 / n_2) . $

// slides/Module_09_partie2/02_moyennes_independantes.typ · pages 9
#theorem(title: [Test normal et intervalle pour une différence de moyennes], breakable: true)[
  Sous l'hypothèse nulle $H_0 : mu_1 = mu_2$, on a que $ Z_0 = frac(overline(X)_1 - overline(X)_2, sqrt(sigma_1^2 / n_1 + sigma_2^2 / n_2)) tilde.op cal(N)\(0\,1\). $ Au seuil $alpha$,

  - $H_1 : mu_1 eq.not mu_2$ : on rejette $H_0$ si $\|z_0\|> z_(alpha\/2)$

  - $H_1 : mu_1 > mu_2$ : on rejette $H_0$ si $z_0 > z_alpha$

  - $H_1 : mu_1 < mu_2$ : on rejette $H_0$ si $z_0 < - z_alpha$

  Sous $H_0$, $mu_1 - mu_2 = 0$ et $overline(X)_1 - overline(X)_2 tilde.op cal(N)\(0\,sigma_1^2\/n_1 + sigma_2^2\/n_2\)$. On soustrait 0 au numérateur de $Z_0$.

  // slides/Module_09_partie2/02_moyennes_independantes.typ · pages 10

  IC$\(1 - alpha\)$ pour $mu_1 - mu_2$ : $ \(overline(X)_1 - overline(X)_2\)med plus.minus med z_(alpha\/2) sqrt(sigma_1^2 / n_1 + sigma_2^2 / n_2) $ On rejette $H_0 : mu_1 = mu_2$ pour $H_1 : mu_1 eq.not mu_2$ au seuil $alpha$ si l'IC$\(1 - alpha\)$ ne contient pas 0.

  Régions critiques (sous $H_0$, $Z_0 tilde.op cal(N)\(0\,1\)$) : #illustration(image("../slides/Module_09_partie2/figures/figure-01.svg"), w: 95%, h: 235pt) Rejet de $H_0$ si $z_0$ tombe dans la zone hachurée.
]

// slides/Module_09_partie2/02_moyennes_independantes.typ · pages 11–13
=== Échantillons indépendants et variances inconnues

Si $sigma_1^2$ et $sigma_2^2$ sont inconnues, on doit utiliser un estimateur des variances des deux distributions :

- #underline[si les variances sont égales] ($sigma_1^2 = sigma_2^2 = sigma^2$), on peut #strong[combiner les estimations de variance des deux échantillons pour estimer cette variance] \;

- #underline[si les variances ne sont pas égales] ($sigma_1^2 eq.not sigma_2^2$), on doit #strong[estimer $sigma_1^2$ et $sigma_2^2$ séparément à partir de chaque échantillon].

Il faut faire un test de comparaison des variances (test $F$) pour distinguer ces deux situations (pas dans ce cours).

// slides/Module_09_partie2/02_moyennes_independantes.typ · pages 14–15
#definition(title: [Variance commune estimée par regroupement], breakable: false)[
  On #strong[combine] ces deux estimateurs $ S_1^2 = frac(1, n_1 - 1) sum_(i = 1)^(n_1)\(X_(1 i) - overline(X)_1\)^2#h(2em) S_2^2 = frac(1, n_2 - 1) sum_(i = 1)^(n_2)\(X_(2 i) - overline(X)_2\)^2 $ pour obtenir une estimation globale de $sigma^2$ : $ S_p^2 = frac(\(n_1 - 1\)S_1^2 +\(n_2 - 1\)S_2^2, n_1 + n_2 - 2) . $ Sous $H_0 : mu_1 = mu_2$, $ overline(X)_1 - overline(X)_2 tilde.op cal(N) #h(-1em) (0 \, sigma^2 [1 / n_1 + 1 / n_2]) $

  $sigma_1^2 = sigma_2^2 = sigma^2$. La variance combinée est aussi la somme des deux sommes de carrés intra-échantillon divisée par $n_1 + n_2 - 2$ : $ S_p^2 = frac(sum_i\(X_(1 i) - overline(X)_1\)^2+ sum_i\(X_(2 i) - overline(X)_2\)^2, n_1 + n_2 - 2) . $
]

// slides/Module_09_partie2/02_moyennes_independantes.typ · pages 16
#theorem(title: [Test de Student avec variance commune inconnue], breakable: false)[
  Si $H_0$ est vraie, $ T_0 = frac(overline(X)_1 - overline(X)_2, sqrt(S_p^2 (1 / n_1 + 1 / n_2))) tilde.op t_(n_1 + n_2 - 2) . $ Au seuil $alpha$,

  - $H_1 : mu_1 eq.not mu_2$ : on rejette $H_0$ si $\|t_0\|> t_(alpha\/2\,n_1 + n_2 - 2)$

  - $H_1 : mu_1 > mu_2$ : on rejette $H_0$ si $t_0 > t_(alpha\,n_1 + n_2 - 2)$

  - $H_1 : mu_1 < mu_2$ : on rejette $H_0$ si $t_0 < - t_(alpha\,n_1 + n_2 - 2)$

  On soustrait 0 à la différence des moyennes. Degrés de liberté : $n_1 + n_2 - 2$, deux moyennes estimées. \ IC$\(1 - alpha\)$ pour $mu_1 - mu_2$ : $ overline(X)_1 - overline(X)_2 med plus.minus med t_(alpha\/2\;n_1 + n_2 - 2) sqrt(S_p^2 (1 / n_1 + 1 / n_2)) . $
]

// slides/Module_09_partie2/02_moyennes_independantes.typ · pages 17
#theorem(title: [Test de Welch avec variances inconnues], breakable: false)[
  On doit estimer #strong[séparément] les variances $sigma_1^2$ et $sigma_2^2$. Il n'y a pas de statistique T exacte pour tester $H_0 : mu_1 = mu_2$. Par contre $ T_0^(*) = frac(overline(X)_1 - overline(X)_2, sqrt(S_1^2 / n_1 + S_2^2 / n_2)) approx t_nu #h(2em) upright("où") #h(2em) nu = frac((s_1^2 / n_1 + s_2^2 / n_2)^2, frac(\(s_1^2\/n_1\)^2, n_1 + 1) + frac(\(s_2^2\/n_2\)^2, n_2 + 1)) - 2 . $ $nu$ est ensuite arrondi à l'entier le plus proche (pas nécessairement vers le bas) pour trouver la valeur critique dans la table de Student.

  Au seuil $alpha$,

  - $H_1 : mu_1 eq.not mu_2$ : on rejette $H_0$ si $\|t_0^(*)\|> t_(alpha\/2\,nu)$

  - $H_1 : mu_1 > mu_2$ : on rejette $H_0$ si $t_0^(*) > t_(alpha\,nu)$

  - $H_1 : mu_1 < mu_2$ : on rejette $H_0$ si $t_0^(*) < - t_(alpha\,nu)$

  Sous $H_0$, on soustrait 0 à la différence des moyennes au numérateur. L'intervalle de confiance approché pour $mu_1 - mu_2$ est $ overline(X)_1 - overline(X)_2 med plus.minus med t_(alpha\/2\;nu) sqrt(S_1^2 / n_1 + S_2^2 / n_2) . $
]

// slides/Module_09_partie2/02_moyennes_independantes.typ · pages 18
- Cas 2 : ce test pour variances égales est souvent appelé #strong[test-t à deux échantillons] (#emph[two-sample t-test]).

- Cas 3 : ce test approximatif pour variances inégales est souvent appelé #strong[test de Welch] (#emph[Welch's test]).

// slides/Module_09_partie2/02_moyennes_independantes.typ · pages 19
#example(title: [Comparer les concentrations de zinc dans deux rivières], breakable: true)[
  Des échantillons d'eau sont prélevés de 2 rivières en plusieurs lieux, toujours à la même profondeur. \ On mesure la concentration de zinc, en $mu g\/l$, considérée comme une variable aléatoire normale.

  #figure(
    align(center)[#table(
      columns: 9,
      align: (left,right,right,right,right,right,right,right,right,),
      table.header([Lieu], [1], [2], [3], [4], [5], [6], [$overline(x)$], [$s^2$],),
      table.hline(),
      [Rivière 1], [6,51], [5,43], [4,32], [5,73], [3,90], [4,11], [5,00], [1,092],
      [Rivière 2], [6,03], [4,92], [3,60], [5,13], [2,58], [], [4,45], [1,850],
    )]
    , kind: table
    )

  Quelle structure d’échantillonnage guide le choix du test?

  *Réponse.* $n_1 = 6$, $n_2 = 5$. On a deux échantillons indépendants (rivières différentes, $n_1 eq.not n_2$ : pas de paires). $sigma_1^2$ et $sigma_2^2$ inconnues : cas 2 ou 3.

  // slides/Module_09_partie2/02_moyennes_independantes.typ · pages 20

  Au seuil de 5 %, peut-on dire que la concentration moyenne est plus élevée dans la rivière 1 que dans la rivière 2?

  *Réponse.* Supposons $sigma_1^2 = sigma_2^2$ (cas 2). $H_0 : mu_1 = mu_2 arrow.l.r.double mu_1 - mu_2 = 0$. $H_1 : mu_1 > mu_2 arrow.l.r.double mu_1 - mu_2 > 0$. Rejeter $H_0$ si $T_0 > t_(alpha\;n_1 + n_2 - 2) = t_(0\,05\;9) = 1\,833$. Sous $H_0$, $T_0 =\(overline(X)_1 - overline(X)_2\)\/sqrt(S_p^2 (1 / n_1 + 1 / n_2)) tilde.op t_9$. Ou : rejeter $H_0$ si $alpha^(*) < alpha$. Sur le croquis, $t_0 = 0\,76$ et $alpha = 0\,05$ dans la queue droite.

  // slides/Module_09_partie2/02_moyennes_independantes.typ · pages 21

  $ s_p^2 = frac(\(n_1 - 1\)s_1^2 +\(n_2 - 1\)s_2^2, n_1 + n_2 - 2) = frac(5 dot.op 1\,092 + 4 dot.op 1\,850, 9) = 1\,429 . $ $ t_0 = frac(overline(x)_1 - overline(x)_2, sqrt(s_p^2\(1\/n_1 + 1\/n_2\))) = frac(5\,00 - 4\,45, sqrt(1\,429\(1\/6 + 1\/5\))) = 0\,76 . $ Comme $t_0 = 0\,76 < 1\,833$, on ne rejette pas $H_0$ au seuil de 5 %.

  On ne peut pas conclure que la concentration moyenne de zinc est plus élevée dans la rivière 1 que dans la rivière 2.

  $alpha^(*) = upright(P)\(t_9 > t_0\)= upright(P)\(t_9 > 0\,76\)in\]0\,10 thin\;thin 0\,25\[$. On ne rejette pas car $alpha^(*) > alpha = 0\,05$.

  // slides/Module_09_partie2/02_moyennes_independantes.typ · pages 22

   $ t_0^(*) = frac(overline(x)_1 - overline(x)_2, sqrt(s_1^2\/n_1 + s_2^2\/n_2)) = frac(0\,55, sqrt(1\,092\/6 + 1\,850\/5)) = frac(0\,55, sqrt(0\,182 + 0\,370)) = 0\,74 . $ $ nu = frac(\(0\,182 + 0\,370\)^2, 0\,182^2\/7 + 0\,370^2\/6) - 2 = 9\,06 quad arrow.r quad nu = 9 . $ $t_0^(*) = 0\,74 < t_(0\,05\;9) = 1\,833$ : on ne rejette pas $H_0$.

  Les deux méthodes conduisent à la même décision dans cet exemple.
]

// slides/Module_09_partie2/03_appariement.typ · pages 23
=== Comparaisons appariées

#example(title: [Comparer deux bâtons de golf avec des mesures appariées])[
  On peut faire frapper vingt golfeurs avec le bâton A et vingt autres
  avec le bâton B, ou demander à vingt golfeurs de frapper chacun avec
  les deux bâtons. Quel plan tient compte des différences entre golfeurs?

  *Réponse.* Le second plan produit vingt paires. En étudiant l'écart
  des deux distances pour chaque golfeur, on tient compte du niveau
  propre à ce golfeur. Pour attribuer un écart au bâton, on contrôle
  aussi l'ordre des essais.
]

// slides/Module_09_partie2/03_appariement.typ · pages 24–25
#definition(title: [Appariement des observations], breakable: false)[
  Deux observations sont *appariées* lorsqu'elles portent sur la même
  unité, par exemple le même golfeur, ou sur deux unités mises en paire
  selon le plan de l'étude. Les réponses d'une paire peuvent être
  dépendantes. On analyse les écarts au sein des paires lorsque les
  paires elles-mêmes sont indépendantes.
]

// slides/Module_09_partie2/03_appariement.typ · pages 26
#property(title: [Différences entre les observations d'une paire], breakable: false)[
  Considérons plutôt les différences $D_j$ qui, elles, #strong[sont indépendantes] : $ D_1 & = X_(A 1) - X_(B 1)\
  D_2 & = X_(A 2) - X_(B 2)\
   & med dots.v\
  D_n & = X_(A n) - X_(B n) $

  On suppose la normalité des différences pour appliquer le test
  de Student apparié. Si $mu_D = mu_A - mu_B$, sous $H_0$ on a $mu_D = 0$.
  La variance des différences vaut
  $sigma_D^2 = sigma_A^2 + sigma_B^2 - 2 Cov(X_A,X_B)$.
]

// slides/Module_09_partie2/03_appariement.typ · pages 27–28
#theorem(title: [Test de Student pour des différences appariées], breakable: false)[
  Dans le cas de deux échantillons appariés, un test de $H_0 : mu_1 = mu_2$ est équivalent à tester $H_0 : mu_D = 0$ dans le cas #strong[d'un seul échantillon $D_1\,dots.h\,D_n$ d'une loi normale avec variance inconnue].

  La statistique du test est donc $ T_0 = frac(overline(D), S_D\/sqrt(n)) tilde.op t_(n - 1) #h(2em) upright("sous ") H_0\, $ où $ overline(D) = 1 / n sum_(j = 1)^n D_j = 1 / n sum_(j = 1)^n\(X_(1 j) - X_(2 j)\)quad upright("et") quad S_D^2 = frac(1, n - 1) sum_(j = 1)^n\(D_j - overline(D)\)^2. $ Le test bilatéral apparié rejette $H_0 : mu_D = 0$ au seuil $alpha$ si $\|t_0\|> t_(alpha\/2\,n - 1)$. On adapte la règle pour les tests unilatéraux.

  Sous $H_0$, $overline(D) tilde.op cal(N)\(0\,sigma_D^2\/n\)$ et $overline(D)\/\(sigma_D\/sqrt(n)\)tilde.op cal(N)\(0\,1\)$. Comme $sigma_D$ est inconnu, on le remplace par $S_D$ et on obtient la loi $t_(n - 1)$.
]

// slides/Module_09_partie2/03_appariement.typ · pages 29–31
- C'est #strong[le contexte] qui détermine si les données sont appariées ou non.

- Si on analyse des données appariées sans tenir compte de l'appariement, on risque de diminuer grandement #strong[la significativité des données] (c.-à-d. de surestimer le seuil observé).

- Il est avantageux d'utiliser l'appariement dans une expérience #strong[quand les unités expérimentales sont hétérogènes].

#remark(title: [Complément])[
Le quiz sur les notes d'examen illustre cette perte de puissance. Exemple d'unités hétérogènes : les golfeurs.
]

// slides/Module_09_partie2/03_appariement.typ · pages 32
#example(title: [Comparer les notes de juin et de septembre], breakable: true)[
  On veut savoir si les étudiants de 16 ans sont aussi forts en mathématiques en juin qu'en septembre. On choisit 8 étudiants au hasard qui passent un examen similaire avant et après les vacances. Voici leurs résultats.

  #figure(
    align(center)[#table(
      columns: 10,
      align: (left,right,right,right,right,right,right,right,right,right,),
      table.header([Étudiant], [1], [2], [3], [4], [5], [6], [7], [8], [Moyenne],),
      table.hline(),
      [Examen 1], [77], [74], [82], [73], [87], [69], [66], [81], [76,125],
      [Examen 2], [72], [68], [76], [68], [84], [68], [61], [76], [71,625],
    )]
    , kind: table
    )

  #block(sticky: true)[Quels sont les écarts de notes à analyser?]

  *Réponse.* $d_i = x_(1 i) - x_(2 i)$ : $5\,med 6\,med 6\,med 5\,med 3\,med 1\,med 5\,med 5$. $overline(d) = 4\,5$. $n = 8$ paires (mêmes étudiants), d'où des échantillons appariés.

  // slides/Module_09_partie2/03_appariement.typ · pages 33

  En supposant que les différences intrapaires suivent une loi normale, que peut-on conclure sur la différence de moyennes au seuil de 5 %?

  *Réponse.* $H_0 : mu_1 = mu_2 arrow.l.r.double mu_D = 0$ \; $H_1 : mu_1 eq.not mu_2 arrow.l.r.double mu_D eq.not 0$. On rejette $H_0$ si $\|T_0\|> t_(alpha\/2\;n - 1) = t_(0\,025\;7) = 2\,365$, avec $T_0 = overline(D)\/\(S_D\/sqrt(n)\)tilde.op t_7$ sous $H_0$. Croquis : aire $0\,025$ dans chaque queue, seuils $- 2\,365$ et $2\,365$ et observation $t_0 = 7\,53$ à droite.

  // slides/Module_09_partie2/03_appariement.typ · pages 34

  $overline(d) = 76\,125 - 71\,625 = 4\,5$. $ s_D^2 & = frac(1, n - 1) sum\(d_i - overline(d)\)^2= 1 / 7 #scale(x: 120%, y: 120%)[\[]\(5 - 4\,5\)^2+ dots.h.c +\(5 - 4\,5\)^2#scale(x: 120%, y: 120%)[\]]\
   & = 20 / 7 = 2\,857 #h(2em) arrow.r #h(2em) s_D = 1\,690 . $ $ t_0 = frac(overline(d), s_D\/sqrt(n)) = frac(4\,5, 1\,690\/sqrt(8)) = 7\,53 . $ $alpha^(*) = 2 upright(P)\(t_7 > 7\,53\)< 2 dot.op 0\,0005 = 0\,001$ (car $t_(0\,0005\;7) = 5\,408 < 7\,53$).

  Comme $\|t_0\|= 7\,53 > 2\,365$, on rejette $H_0$ au seuil de 5 %.

  La note moyenne n'est pas la même : les étudiants sont moins forts en septembre (baisse moyenne estimée : 4,5 points).
]

// slides/Module_09_partie2/03_appariement.typ · pages 35
#block(breakable: false)[
  *Quiz sur les conséquences d'ignorer l'appariement*

  On reprend les notes de juin et de septembre des huit mêmes étudiants
  en appliquant par erreur le test pour deux échantillons indépendants de
  variance commune. On travaille au seuil de 5 %.

  + Quelle règle de rejet applique-t-on alors?

    *Réponse.* Le test bilatéral utilise $8 + 8 - 2 = 14$ degrés de
    liberté. On rejette $H_0$ si $abs(t_0) > t_(0\,025;14) = 2\,145$.

  + Que conclut-on avec la statistique observée $t_0 = 1\,28$?

    *Réponse.* On ne rejette pas $H_0$. Le test apparié donne
    $t_0 = 7\,53$ et rejette $H_0$. En traitant les notes comme
    indépendantes, l'analyse perd ici l'information donnée par les paires.
]

== Comparaisons de deux proportions

// slides/Module_09_partie2/04_proportions_reponses.typ · pages 37
#definition(title: [Modèle et estimateur commun sous l'hypothèse nulle], breakable: false)[
  Dans le cas de proportion, on a $X_11\,dots.h\,X_(1 n_1) tilde.op^(upright(i . i . d .)) upright(B e r n o u l l i)\(p_1\)$, et $X_21\,dots.h\,X_(2 n_2) tilde.op^(upright(i . i . d .)) upright(B e r n o u l l i)\(p_2\)$.

  Alors, si $n_1 > 30$ et $n_2 > 30$, par le TCL $ hat(p)_1 & = 1 / n_1 sum_(i = 1)^(n_1) X_(1 i) approx cal(N) #h(-1em) (p_1 \, frac(p_1\(1 - p_1\), n_1))\
  hat(p)_2 & = 1 / n_2 sum_(i = 1)^(n_2) X_(2 i) approx cal(N) #h(-1em) (p_2 \, frac(p_2\(1 - p_2\), n_2)) $ Sous l'hypothèse nulle, $p_1 = p_2 = p$ et on a donc $ hat(p)_1 - hat(p)_2 approx cal(N) #h(-1em) (0 \, p \( 1 - p \) (1 / n_1 + 1 / n_2)) . $

  $H_0 : p_1 = p_2 arrow.l.r.double p_1 - p_2 = 0$. L'indépendance donne $ upright(V)\[hat(p)_1 - hat(p)_2\]= frac(p_1\(1 - p_1\), n_1) + frac(p_2\(1 - p_2\), n_2) . $ Sous $H_0$, les deux termes deviennent $p\(1 - p\)\/n_1$ et $p\(1 - p\)\/n_2$.
]

// slides/Module_09_partie2/04_proportions_reponses.typ · pages 38
#theorem(title: [Test et intervalle pour une différence de proportions])[
  La statistique du test est alors $ Z_0 = frac(hat(p)_1 - hat(p)_2, sqrt(hat(p)\(1 - hat(p)\)\(1\/n_1 + 1\/n_2\))) quad upright("où") quad hat(p) = frac(n_1 hat(p)_1 + n_2 hat(p)_2, n_1 + n_2) . $ Un test de niveau approximativement $alpha$ rejette $H_0$ si

  - $H_1 : p_1 eq.not p_2$ : on rejette $H_0$ si $\|z_0\|> z_(alpha\/2)$

  - $H_1 : p_1 > p_2$ : on rejette $H_0$ si $z_0 > z_alpha$

  - $H_1 : p_1 < p_2$ : on rejette $H_0$ si $z_0 < - z_alpha$

  Sous $H_0$, $Z_0 approx cal(N)\(0\,1\)$. On soustrait 0 au numérateur. $hat(p)$ est l'estimation combinée de $p$.

  // slides/Module_09_partie2/04_proportions_reponses.typ · pages 39

  IC$\(1 - alpha\)$ pour $p_1 - p_2$ : $ hat(p)_1 - hat(p)_2 med plus.minus med z_(alpha\/2) sqrt(frac(hat(p)_1\(1 - hat(p)_1\), n_1) + frac(hat(p)_2\(1 - hat(p)_2\), n_2)) . $

  Attention : dans l'IC, on n'utilise pas $hat(p)$ combiné (pas d'hypothèse $p_1 = p_2$ à respecter).
]

#example(title: [Comparer deux proportions estimées])[
  Dans deux échantillons indépendants de 100 observations, on compte
  56 et 44 succès. Peut-on conclure à une différence de proportions au
  seuil bilatéral de 5 %?

  *Réponse.* Sous $H_0$, la proportion commune s'estime par
  $(56 + 44)/200 = 0\,50$. La statistique observée est
  $frac(0\,56 - 0\,44, sqrt(0\,50^2 (1/100 + 1/100))) approx 1\,70$.
  Elle est inférieure à 1,96 en valeur absolue. On ne rejette pas $H_0$.
]

// slides/Module_09_partie1/05_reponses.typ · pages 81
// slides/Module_09_partie2/04_proportions_reponses.typ · pages 44
#text(size: 10pt)[
  Le support d'origine a été rédigé avec Beamer et une classe fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900. Les graphiques proviennent de ces mêmes diapositives.
]
