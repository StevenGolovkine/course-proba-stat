#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Contenu repris des diapositives et de leurs notes pédagogiques.
// Source : slides/Module_07/cours.typ ; apparitions intermédiaires regroupées.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Estimation ponctuelle et lois échantillonnales

== Concepts d'inférence statistique

// slides/Module_07/01_inference.typ · pages 3–4
#definition(title: [Inférence statistique])[
  Tirer des conclusions au sujet d'une population à l'aide d'un échantillon.

  - Faire rouler sur un circuit 20 voitures neuves prises au hasard afin d'étudier la fiabilité de la suspension.

  - Sonder une population d'acheteurs potentiels d'un nouveau produit sur l'attrait d'une option.

  #align(center)[#illustration(image("../slides/Module_07/figures/population.png"), w: 70%, h: 115pt)]

  www.educatim.fr/tq/co/Module\_TQ\_web

  Population : toutes les voitures neuves. Échantillon : les 20 voitures testées. La flèche de l'inférence va de l'échantillon vers la population.
]

// slides/Module_07/01_inference.typ · pages 5–8
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([#strong[Estimation de paramètres]], [#strong[Vérification d'hypothèses]],),
    table.hline(),
    [#strong[Estimation ponctuelle :]], [#strong[Tests d'hypothèses :]],
    [•~$mu$ estimé par…], [•~A-t-on $mu lt.eq 60$?],
    [•~$sigma^2$ estimé par…], [•~A-t-on $sigma^2 < 10$?],
    [#strong[Intervalles de confiance :]], [•~A-t-on $mu_1 = mu_2 = mu_3$?],
    [associer une marge d'erreur aux estimations ponctuelles], [],
  )]
  , kind: table
  )

#remark(title: [Complément])[
$mu$ est estimée par $overline(X)$ et $sigma^2$ par $S^2$. Intervalles de confiance : module 8. Tests : module 9.
]

// slides/Module_07/01_inference.typ · pages 9
#definition(title: [Modèle, paramètre et échantillon])[
  #align(center)[#illustration(image("../slides/Module_07/figures/figure-01.svg"), w: 83%, h: 175pt)]

  On suppose un #strong[modèle probabiliste] pour la population (une loi, avec des #strong[paramètres inconnus], ex. $mu$ et $sigma^2$). À partir d'un #strong[échantillon aléatoire], on calcule des #strong[paramètres estimés] (ex. $macron(x)$ et $s^2$).

  Exemple : $cal(N)\(mu\,sigma^2\)$, échantillon $X_1\,dots.h\,X_n$, estimateurs $overline(X)\,S^2$. $ overline(X) = 1 / n sum_(i = 1)^n X_i\,#h(2em) S^2 = frac(1, n - 1) sum_(i = 1)^n\(X_i - overline(X)\)^2. $ Avant d'observer, les majuscules désignent des variables aléatoires. Les minuscules $macron(x)\,s^2$ sont les nombres observés.
]

// slides/Module_07/01_inference.typ · pages 10
#example(title: [Modèle de la masse des camions])[
  #figure(
    align(center)[#table(
      columns: 2,
      align: (left,left,),
      [Population :], [l'ensemble des camions qui passent sur un viaduc],
      [Caractéristique d'intérêt :], [$X$ : masse d'un camion],
      [Modèle probabiliste :], [$X tilde.op cal(N)\(mu\,sigma^2\)$],
      [Paramètre d'intérêt :], [$mu$ : espérance de la masse des camions sur ce viaduc],
      [Taille d'échantillon :], [$n = 25$],
      [Échantillon aléatoire :], [$X_1\,X_2\,dots.h\,X_25$],
      [Échantillon observé :], [$x_1\,x_2\,dots.h\,x_25$],
      [Estimation ponctuelle :], [$macron(x) = 16\,5$ tonnes],
    )]
    , kind: table
    )

  *Réponse.* $mu$ est inconnu. Les majuscules correspondent aux variables aléatoires, les minuscules à ce qui est observé. $macron(x) = 16\,5$ est l'estimation de $mu$.
]

== Estimation ponctuelle

// slides/Module_07/02_estimation.typ · pages 12–15
#definition(title: [Estimateur et estimation ponctuelle], breakable: false)[
  - Par quelles quantités pourrait-on estimer l'espérance et la variance de la population? \ #emph[Par #strong[$overline(X)$] et #strong[$S^2$]]

  - Ces mesures échantillonnales sont-elles des variables aléatoires?

  - Elles ont donc une loi de probabilité…

  Oui : $overline(X)$ et $S^2$, en majuscules, sont des variables aléatoires. Elles varient d'un échantillon à l'autre dans la simulation des masses. Leur loi est une loi échantillonnale.
]

// slides/Module_07/02_estimation.typ · pages 16
#example(title: [Répéter l'échantillonnage de la masse des camions], breakable: true)[
  Prenons un échantillon de 25 camions et mesurons leur masse (distribuée selon le modèle normal). On s'attend à ce que $macron(x)$ diffère un peu de $mu$.

  #align(center)[#illustration(image("../slides/Module_07/figures/figure-02.svg"), w: 83%, h: 175pt)]

  *Réponse.* $mu = 15$, $sigma^2 = 16$ et $sigma = 4$. La droite rouge désigne $mu$. L'annotation indique qu'une moyenne observée sera proche de 15, mais différente de 15.

  // slides/Module_07/02_estimation.typ · pages 17

  #block(sticky: true)[Comment se répartissent les moyennes dans 1 000 répétitions avec $n = 25$?]

  *Réponse.* La distribution est centrée en $mu = 15$, de forme normale et moins dispersée que celle de $X$. La note compare les plages illustrées : « 13 à 17 (vs 0 à 30) ». Sous ce modèle, $overline(X) tilde.op cal(N)\(15\;16\/25\)$.

#align(center)[#illustration(image("../slides/Module_07/figures/moyennes-1000.png"), w: 70%, h: 177pt)]

  // slides/Module_07/02_estimation.typ · pages 18

  #block(sticky: true)[Comment la distribution des moyennes varie-t-elle avec $n$?]

  *Réponse.* Quand $n$ augmente, la dispersion de $overline(X)$ diminue. La distribution reste centrée en $mu = 15$ et $upright(V)\(overline(X)\)= sigma^2 / n$. Pour $sigma^2 = 16$ :

  #align(center)[#table(
    columns: 5,
    align: center,
    table.header([$n$], [10], [25], [50], [100]),
    [$upright(V)\(overline(X)\)$], [1,6], [0,64], [0,32], [0,16],
  )]

  #align(center)[#illustration(image("../slides/Module_07/figures/moyennes-tailles.png"), w: 70%, h: 190pt)]
]

// slides/Module_07/02_estimation.typ · pages 19–20
#definition(title: [Biais et précision d'un estimateur], breakable: false)[
  Le *biais* d'un estimateur $hat(theta)$ de $theta$ est
  $expect(hat(theta)) - theta$. Un estimateur est *sans biais* si cette
  différence vaut 0. Sa *précision* dépend de sa dispersion d'un échantillon
  à l'autre. À biais comparable, une variance plus faible signifie que
  les estimations varient moins.
]

// slides/Module_07/02_estimation.typ · pages 21–22
#property(title: [Moments de la moyenne échantillonnale], breakable: false)[
  Soit $X_1\,dots.h\,X_n$ des variables aléatoires indépendantes d'espérance $mu$ et de variance $sigma^2$. \ Alors $overline(X) = 1 / n sum_(i = 1)^n X_i$ est-il un bon estimateur de $mu$?

  - #strong[$overline(X)$ est-il sans biais?]

  - #strong[$upright(V)\(overline(X)\)$ diminue-t-elle quand $n$ augmente?]

  Par linéarité de l'espérance, $ upright(E)\[overline(X)\]= 1 / n upright(E) #h(-1em) [sum_i X_i] = 1 / n sum_i upright(E)\[X_i\]= frac(n mu, n) = mu . $ Par indépendance, $ upright(V)\(overline(X)\)= 1 / n^2 upright(V) #h(-1em) (sum_i X_i) = 1 / n^2 sum_i upright(V)\(X_i\)= frac(n sigma^2, n^2) = sigma^2 / n arrow.r 0 . $
]

// slides/Module_07/02_estimation.typ · pages 23–24
#theorem(title: [Absence de biais de la variance échantillonnale corrigée], breakable: false)[
  Soit $X_1\,dots.h\,X_n$ des variables aléatoires indépendantes d'espérance $mu$ et de variance $sigma^2$. \ $S^2 = frac(1, n - 1) sum_(i = 1)^n\(X_i - overline(X)\)^2$ est-il un bon estimateur de $sigma^2$?

  - #strong[$S^2$ est-il sans biais?]

  - #strong[$upright(V)\(S^2\)$ diminue-t-elle quand $n$ augmente?] \ On montrera plus tard que si les $X_i$ proviennent d'une loi normale, la variance de $S^2$ est $ upright(V)\(S^2\)= frac(2 sigma^4, n - 1) . $

  $upright(E)\[S^2\]= sigma^2$. Avec un diviseur $n$, $ 1 / n sum_i\(X_i - overline(X)\)^2= frac(n - 1, n) S^2\,#h(2em) upright(E) #h(-1em) [1 / n sum_i \( X_i - overline(X) \)^2] = frac(n - 1, n) sigma^2 eq.not sigma^2 . $ L'annotation précise que cet estimateur est biaisé et que, dans le cas normal illustré, la variance de $S^2$ tend vers zéro.
]

// slides/Module_07/02_estimation.typ · pages 25–26
#block(breakable: false)[
  *Quiz sur la moyenne échantillonnale de la taille des hommes*

  La taille des hommes est modélisée par une loi normale de moyenne
  1,78 m et de variance $sigma^2>0$. Jacques et Marie mesurent
  respectivement 250 et 1 000 personnes choisies au hasard.

  + Jacques a-t-il plus de chances que Marie de mesurer une moyenne
    supérieure à 1,78 m?

    *Réponse.* Non. Les deux lois de la moyenne sont symétriques autour
    de 1,78 m, de sorte que la probabilité vaut $1/2$ dans les deux cas.

  + Jacques a-t-il plus de chances que Marie de mesurer une moyenne
    supérieure à 1,82 m?

    *Réponse.* Oui. Sa moyenne a pour variance $sigma^2/250$, contre
    $sigma^2/1000$ pour Marie. Au-dessus de la moyenne commune, la loi
    la plus dispersée donne ici la plus grande probabilité.
]

== Lois échantillonnales

// slides/Module_07/03_normale_khi.typ · pages 28
#definition(title: [Loi échantillonnale])[
  - Les estimateurs sont des variables aléatoires.

  - Leur distribution dépend souvent de la loi de $X$ dans la population.

  - Pour associer une marge d'erreur à un estimateur, on doit trouver sa loi.

  - Les lois qui impliquent des estimateurs sont appelées des #emph[lois échantillonnales]. Nous en verrons trois :

    - Normale $cal(N)\(mu\,sigma^2\/n\)$

    - Khi-carré $chi_nu^2$

    - Student   $t_nu$

  L'annotation donne $overline(X)\,S^2\,dots.h$ comme exemples d'estimateurs, puis les associations suivantes : « Normale $arrow.r overline(X)$ ($sigma$ connu) », « Khi-carré $arrow.r S^2$ » et « Student $arrow.r overline(X)$ ($sigma$ inconnu) ».
]

// slides/Module_07/03_normale_khi.typ · pages 29
Dans le cas où $X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$ indépendantes (i.i.d.), on connaît la loi de plusieurs statistiques.

- $overline(X) tilde.op cal(N) #h(-1em) (mu \, sigma^2 / n)$

- $frac(overline(X) - mu, sigma\/sqrt(n)) tilde.op cal(N)\(0\,1\)$

- $frac(overline(X) - mu, S\/sqrt(n)) tilde.op t_(n - 1)$

- $frac(\(n - 1\)S^2, sigma^2) tilde.op chi_(n - 1)^2$

#remark(title: [Complément])[
La deuxième quantité est $\(overline(X) - upright(E)\[overline(X)\]\)\/sqrt(upright(V)\(overline(X)\))$, où $upright(E)\[overline(X)\]= mu$ et $upright(V)\(overline(X)\)= sigma^2\/n$. Si $sigma$ est inconnu, on le remplace par $S$ dans le quotient : la loi devient $t_(n - 1)$. La dernière ligne permet de travailler sur la variance.
]

== Loi normale de la moyenne

// slides/Module_07/03_normale_khi.typ · pages 31–32
#theorem(title: [Loi de la moyenne d'un échantillon normal], breakable: false)[
  Pour $n$ observations indépendantes de même loi $cal(N)(mu;sigma^2)$
  avec $sigma>0$, la moyenne $overline(X)$ suit la loi
  $cal(N)(mu; sigma^2/n)$. En la standardisant, on obtient
  $ frac(overline(X) - mu, sigma/sqrt(n)) tilde.op cal(N)(0;1). $
]

#example(title: [Probabilité d'une moyenne de masses])[
  La masse d'un camion est de moyenne 15 tonnes et d'écart-type 4 tonnes
  sous le modèle normal. Pour 25 camions indépendants, quelle est la
  probabilité que leur masse moyenne soit entre 14 et 16 tonnes?

  *Réponse.* La moyenne a pour écart-type $4/sqrt(25) = 0\,8$ tonne.
  Le calcul standardisé donne
  $prob(-1\,25 < Z < 1\,25) = 2 Phi(1\,25) - 1 approx 0\,789$.
]

// slides/Module_07/03_normale_khi.typ · pages 33
#example(title: [Lecture d'une probabilité dans la table normale])[
  #align(center)[#illustration(image("../slides/Module_07/figures/figure-03.svg"), w: 100%, h: 361pt)]

  *Réponse.* L'aire hachurée à gauche de 1,25 est $Phi\(1\,25\)= upright(P)\(Z lt.eq 1\,25\)= 0\,89435$. Lire la ligne 1,2 et la colonne 0,05. Rappels : $upright(P)\(Z > z\)= 1 - Phi\(z\)$ et $Phi\(- z\)= 1 - Phi\(z\)$.
]

== Loi du khi-carré

// slides/Module_07/03_normale_khi.typ · pages 35
#definition(title: [Loi du khi-carré et degrés de liberté])[
  - valeurs possibles d'une variable suivant une $chi_nu^2$ : $\[0\,oo\)$

  - un seul paramètre qu'on appelle « degrés de liberté »

  #align(center)[#illustration(image("../slides/Module_07/figures/figure-04.svg"), w: 83%, h: 175pt)]

  $nu$ est le nombre de degrés de liberté : $chi_4^2$ en a quatre. Quand $nu$ augmente, la distribution se déplace à droite et s'étale ($upright(E) = nu$, $upright(V) = 2 nu$). Elle est asymétrique avec une queue à droite.
]

// slides/Module_07/03_normale_khi.typ · pages 36–38
#theorem(title: [Loi de la variance d'un échantillon normal], breakable: false)[
  - Si $K tilde.op chi_nu^2$, alors $cases(delim: "{", upright(E)\(K\) & = nu, upright(V)\(K\) & = 2 nu)$

  - Si $Z tilde.op cal(N)\(0\,1\)$, alors $Z^2 tilde.op chi_1^2$

  - Si $K_1\,dots.h\,K_n$ sont des v.a. indépendantes et que $K_i tilde.op chi_(nu_i)^2$, alors $ K_1 + dots.h.c + K_n tilde.op chi_(nu_1 + dots.h.c + nu_n)^2 $

  - Si $X_1\,dots.h\,X_n$ sont i.i.d. $cal(N)\(mu\,sigma^2\)$, alors $ frac(sum_(i = 1)^n\(X_i - mu\)^2, sigma^2) tilde.op chi_n^2 #h(2em) upright("et") #h(2em) frac(\(n - 1\)S^2, sigma^2) tilde.op chi_(n - 1)^2 $

  Si $K tilde.op chi_4^2$, alors $upright(E)\(K\)= 4$ et $upright(V)\(K\)= 8$. Pour $Z_1\,dots.h\,Z_n$ indépendantes de loi normale centrée réduite, $Z_1^2 + dots.h.c + Z_n^2 tilde.op chi_n^2$. La première somme du dernier point s'écrit $sum_i\(\(X_i - mu\)\/sigma\)^2= sum_i Z_i^2$. Remplacer $mu$ par $overline(X)$ coûte un degré de liberté.
]

// slides/Module_07/03_normale_khi.typ · pages 39
#property(title: [Lecture des quantiles du khi-carré])[
  #align(center)[#illustration(image("../slides/Module_07/figures/figure-05.svg"), w: 100%, h: 361pt)]

  Ici, $chi_(alpha\;nu)^2$ est le quantile tel que $upright(P)\(W > chi_(alpha\;nu)^2\)= alpha$ pour $W tilde.op chi_nu^2$ : $alpha$ est l'aire à droite. L'annotation donne, pour $W tilde.op chi_2^2$, $upright(P)\(W > 4\,61\)= 0\,10$. Pour $U tilde.op chi_6^2$, $upright(P)\(U < 12\,59\)= 1 - upright(P)\(U > 12\,59\)= 1 - 0\,05 = 0\,95$. On a aussi $upright(P)\(W > 2\)in\]0\,10\;0\,50\[$ car $1\,39 < 2 < 4\,61$. Pour le four à peinture : $chi_(0\,10\;19)^2 = 27\,20$.
]

// slides/Module_07/03_normale_khi.typ · pages 40
#example(title: [Variabilité de la température d'un four à peinture], breakable: false)[
  - Supposons que la température d'un four à peinture 30 minutes après l'allumage à $200 thin^compose upright(C)$ suit une loi $cal(N)\(197\,38\)$.

  - Lors de 20 jours différents, on mesure la température après 30 minutes.

  - Quelle est la probabilité que l'écart-type échantillonnal des mesures excède $7\,38 thin^compose upright(C)$?

  *Réponse.*

  $mu = 197$, $sigma^2 = 38$ et $n = 20$. Pour $U tilde.op chi_19^2$, $ upright(P)\(S > 7\,38\) & = upright(P)\(S^2 > 7\,38^2\)= upright(P) #h(-1em) (frac(\(n - 1\)S^2, sigma^2) > frac(\(n - 1\)7\,38^2, sigma^2))\
   & = upright(P) #h(-1em) (U > frac(19 times 7\,38^2, 38)) = upright(P)\(U > 27\,23\)approx 0\,10 . $ La table donne $chi_(0\,10\;19)^2 = 27\,20$. Un calcul numérique donne environ 0,0994.
]

== Loi de Student

// slides/Module_07/04_student_reponses.typ · pages 42
#definition(title: [Loi de Student])[
  - ressemble à la $cal(N)\(0\,1\)$, sauf qu'elle a des queues plus lourdes (des valeurs éloignées de 0 sont plus probables que sous la loi $cal(N)\(0\,1\)$).

  - un seul paramètre appelé « degrés de liberté » (plus le nombre de degrés de liberté est faible, plus les queues sont lourdes).

  #align(center)[#illustration(image("../slides/Module_07/figures/student-queues.png"), w: 70%, h: 141pt)]

  $nu$ est le nombre de degrés de liberté. Lorsque $nu$ augmente, $t_nu$ tend vers $cal(N)\(0\,1\)$. Le croquis compare $t_2$ et $cal(N)\(0\,1\)$ et signale des queues plus lourdes des deux côtés pour $t_2$.
]

// slides/Module_07/04_student_reponses.typ · pages 43
*Origine de la loi de Student*

#figure(
  align(center)[#table(
    columns: 3,
    align: (center,center,center,),
    [\(1876-1937)], [Études en chimie], [Emploi à Dublin],
    [#illustration(image("../slides/Module_07/figures/gosset.jpeg"), w: 70%, h: 118pt)], [#illustration(image("../slides/Module_07/figures/oxford.jpeg"), w: 70%, h: 118pt)], [#illustration(image("../slides/Module_07/figures/dublin.jpeg"), w: 70%, h: 131pt)],
  )]
  , kind: table
  )

#remark(title: [Complément])[
Publié en 1908 sous le pseudonyme « Student » (petits échantillons à la brasserie Guinness).
]

// slides/Module_07/04_student_reponses.typ · pages 44–46
#property(title: [Moments et quantiles de Student], breakable: false)[
  - Si $T tilde.op t_nu$ (et $nu > 1$), alors $upright(E)\(T\)= 0$.

  - Si $T tilde.op t_nu$ (et $nu > 2$), alors $upright(V)\(T\)= frac(nu, nu - 2)$.

  - Si $Z tilde.op cal(N)\(0\,1\)$,   $K tilde.op chi_nu^2$,   $Z$ et $K$ sont indépendantes, $ upright("alors") #h(2em) Z / sqrt(K\/nu) tilde.op t_nu $

  - Si $X_1\,dots.h\,X_n$ sont i.i.d. $cal(N)\(mu\,sigma^2\)$, alors $ frac(overline(X) - mu, S\/sqrt(n)) tilde.op t_(n - 1) . $

  Lorsque la variance est définie, elle est supérieure à 1 et tend vers 1 lorsque $nu arrow.r + oo$. Pour le dernier point, $ Z = frac(overline(X) - mu, sigma\/sqrt(n)) tilde.op cal(N)\(0\,1\)\,#h(2em) K = frac(\(n - 1\)S^2, sigma^2) tilde.op chi_(n - 1)^2 . $ Ici, $nu = n - 1$ et $Z$ et $K$ sont indépendantes.
]

// slides/Module_07/04_student_reponses.typ · pages 47
#theorem(title: [Moyenne standardisée avec variance inconnue], breakable: false)[
  $ Z / sqrt(K\/nu) & = frac(overline(X) - mu, sigma\/sqrt(n)) / sqrt(frac(\(n - 1\)S^2, sigma^2) #scale(x: 120%, y: 120%)[\/]\(n - 1\)) = frac(overline(X) - mu, sigma\/sqrt(n)) / sqrt(S^2\/sigma^2) = frac(overline(X) - mu, sigma\/sqrt(n)) dot.op sigma / S\
   & = frac(overline(X) - mu, S\/sqrt(n)) tilde.op t_(n - 1) . $ $sigma$ s'annule! $arrow.r$ Utilisable quand $sigma$ est inconnu.

  $n - 1$ d.d.l. : ceux de $S^2$ (ou de $K$).
]

// slides/Module_07/04_student_reponses.typ · pages 48
#property(title: [Lecture de la table de Student])[
  #align(center)[#illustration(image("../slides/Module_07/figures/figure-06.svg"), w: 100%, h: 361pt)]

  $t_(alpha\;nu)$ est le quantile tel que $upright(P)\(T > t_(alpha\;nu)\)= alpha$, où $T tilde.op t_nu$. Pour les neuf forages, $2\,896 < 3 < 3\,355$ entraîne $upright(P)\(T > 3\)in\]0\,005\;0\,01\[$ pour $T tilde.op t_8$. Par symétrie, $upright(P)\(T < - 1\,860\)= 0\,05 = upright(P)\(T > 1\,860\)$.
]

// slides/Module_07/04_student_reponses.typ · pages 49
#example(title: [Moyenne et écart-type de neuf forages], breakable: false)[
  La profondeur du minerai est mesurée lors de neuf forages indépendants.
  On suppose des profondeurs de même loi normale, de moyenne $mu$ et de
  variance inconnue. Quelle est la probabilité que la moyenne observée
  dépasse $mu$ de plus d'un écart-type échantillonnal $S$?

  *Réponse.* La statistique $T = frac(overline(X)-mu,S/sqrt(9))$ suit
  une loi de Student à huit degrés de liberté. L'événement demandé
  équivaut à $T > 3$. La table donne des quantiles de 2,896 et 3,355
  pour les queues de probabilités 0,01 et 0,005. La probabilité cherchée
  se situe donc entre ces deux valeurs et vaut environ 0,0085.
]

// slides/Module_07/04_student_reponses.typ · pages 52
#text(size: 10pt)[
  Le support d'origine a été rédigé avec Beamer et une classe fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900. Les graphiques proviennent de ces mêmes diapositives.
]
