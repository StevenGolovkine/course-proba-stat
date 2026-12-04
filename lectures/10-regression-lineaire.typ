#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Contenu repris des diapositives et de leurs notes pédagogiques.
// Source : slides/Module_10/cours.typ ; apparitions intermédiaires regroupées.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Régression linéaire simple

#let vo-table = {
  set text(size: 12pt)
  let rows = csv("../slides/Module_10/figures/vo2.csv").slice(1)
  align(center, table(columns: 3, align: (center, right, right), inset: (x: 5pt, y: 0.5pt), stroke: none, table.header([Sujet], [Volume max. d’O₂ ($Y$)], [Temps en secondes ($X$)]), ..rows.flatten()))
}
== Introduction

// slides/Module_10/01_modele.typ · pages 3
*Quels effets les variables explicatives $X_1\,X_2\,X_3\,dots.h$ ont-elles sur la variable réponse $Y$?*

- Quel est l'effet de la température sur la durée de vie de la peinture sur l'asphalte?

- Quel est l'effet d'un hiver très froid sur le niveau des réservoirs d'eau d'une ville en été?

- Quels sont les effets des heures de sommeil, de sport et d'étude sur la note moyenne d'un étudiant?

// slides/Module_10/01_modele.typ · pages 4
Étudier les relations entre des variables en se basant sur des données.

- #strong[Prévision :] #emph[Étant donné son âge, son poids, fumeur/non fumeur, combien d'années un individu devrait-il survivre?]

- #strong[Sélection de variables :] #emph[Parmi la température, l'ensoleillement, la pluie reçue, l'altitude, le trafic, quelles variables ont une influence significative sur la vitesse de l'orniérage des routes?]

- #strong[Spécification de modèle :] #emph[Comment la durée de vie de transformateurs électriques varie-t-elle en fonction de leur grosseur?]

- #strong[Estimation de paramètres :] #emph[Sachant que la luminosité $L$ d'une étoile d'une certaine galaxie varie en fonction de sa distance $d$ selon $L = K_1 + K_2 d + sigma epsilon$, quelles sont les valeurs des paramètres $K_1\,K_2$ et $sigma$?]

// slides/Module_10/01_modele.typ · pages 5
#definition(title: [Modèle de régression et terme d'erreur])[
  Exprimer la valeur de $Y$ en fonction des valeurs de $X_1\,dots.h\,X_k$ : $ Y = f\(X_1\,dots.h\,X_k\)+ upright("fluctuation aléatoire") $

  #figure(
    align(center)[#table(
      columns: 2,
      align: (left,left,),
      [variable réponse], [variable explicative],
      [variable dépendante], [variables indépendantes],
      [variable endogène], [variables exogènes],
      [issue], [facteurs],
      [], [covariables],
    )]
    , kind: table
    )

  (Ce sont les termes #strong[variable réponse] et #strong[variable explicative] qui seront réutilisés dans la suite du cours.)

  Exemple : $Y =$note à l'examen, $X =$heures d'étude. On écrit donc $upright("note") = f\(upright("heures")\)+ dots.h.c$.
]

// slides/Module_10/01_modele.typ · pages 6
#example(title: [Modéliser la masse en fonction de la taille], breakable: false)[
  $ Y = f\(X\) + E. $

  - $Y$ : masse d'un homme de 30 ans, en kg.
  - $X$ : taille de cet homme, en cm ; $f\(X\)$ explique une partie de sa masse.
  - $E$ : fluctuation aléatoire, correspondant à la variation de masse non expliquée par la taille. Deux hommes de 30 ans de même taille peuvent avoir des masses différentes.

  *Réponse.* Le croquis place la masse en ordonnée et la taille en abscisse. Deux points à la même abscisse ont deux masses différentes.
]

// slides/Module_10/01_modele.typ · pages 7
#definition(title: [Linéarité par rapport aux paramètres], breakable: false)[
  Un modèle de régression #underline[linéaire] représente $Y$ comme une #strong[fonction linéaire des paramètres] : $ Y = beta_0 + beta_1 f_1\(X_1\)+ beta_2 f_2\(X_2\)+ dots.h.c + beta_k f_k\(X_k\)+ E\, $

  - $Y$ : variable réponse

  - $X_1\,dots.h\,X_k$ : variables explicatives

  - $f_1\,dots.h\,f_k$ : transformations connues des variables explicatives

  - $beta_0\,dots.h\,beta_k$ : paramètres de valeurs inconnues à estimer à l'aide d'observations.

  - $E$ : erreur aléatoire

  RLS : $k = 1$ et ici $f\(X\)= X$. Exemple : $Y = beta_0 + beta_1 X^2 + E$ est linéaire en $beta_0\,beta_1$. Le modèle $Y = beta_0 e^(beta_1 X) + E$ n'est pas linéaire en $beta_1$.
]

== La régression linéaire simple

// slides/Module_10/01_modele.typ · pages 9
#definition(title: [Modèle de régression linéaire simple], breakable: true)[
  #strong[Une seule variable explicative $X$], liée à $Y$ par une droite.

  $n$ paires d'observations indépendantes $\(X_1\,Y_1\)\,dots.h\,\(X_n\,Y_n\)$, réparties autour d'une droite imaginaire.

  #illustration(image("../slides/Module_10/figures/p09-1.jpeg"), w: 100%, h: 147pt)

  $Y_i = beta_0 + beta_1 X_i + E_i$   $\(i = 1\,dots.h\,n\)$

  #underline[Postulats :]

  $Y_i tilde.op N\(beta_0 + beta_1 X_i\,sigma^2\)med upright("indép.")$

  équivalent à

  $E_i tilde.op N\(0\,sigma^2\)med upright("indép.")$

  On reconnaît la forme $y = a x + b$. Le dessin associe $x_i$ à $y_i$, marque l'écart $E_i$ à la droite et montre la dispersion autour de la droite, de variance $sigma^2$.
]

// slides/Module_10/01_modele.typ · pages 10
#property(title: [Hypothèses du modèle], breakable: true)[
  Conditions d'application à vérifier avant d'interpréter les intervalles de confiance et les tests d'hypothèses à venir :

  / P1: #block[
  #strong[linéarité :] la moyenne de $Y_i$ est linéaire par rapport à $X_i$\; \ $upright(E)\(Y_i\)= beta_0 + beta_1 X_i quad arrow.r.double quad upright(E)\(E_i\)= 0$
  ]

  / P2: #block[
  #strong[homoscédasticité :] la variance de $Y_i$ autour de la droite est homogène (elle ne dépend pas de $X_i$); \ $upright(V)\(Y_i\)= sigma^2 quad arrow.r.double quad upright(V)\(E_i\)= sigma^2$
  ]

  / P3: #block[
  #strong[indépendance :] les observations sont indépendantes; \ $Y_i$ indépendants $quad arrow.r.double quad E_i$ indépendants
  ]

  / P4: #block[
  #strong[normalité :] les $Y_i$ sont de loi normale autour de la droite. \ $arrow.r.double$ les $E_i$ sont de loi normale autour de 0
  ]

  P1 à P4 $arrow.l.r.double Y_i tilde.op N\(beta_0 + beta_1 X_i\,sigma^2\)$ indépendants. Les croquis illustrent une moyenne linéaire, puis une dispersion croissante qui enfreint P2.
]

// slides/Module_10/01_modele.typ · pages 11
#align(center)[#illustration(image("../slides/Module_10/figures/p11-1.jpeg"), w: 100%, h: 361pt)]

#remark(title: [Complément])[
$beta_0$ est la valeur moyenne de $Y$ quand $X = 0$. L'observation $\(X_1\,Y_1\)$ se situe à distance verticale $E_1$ du point de la droite d'ordonnée $beta_0 + beta_1 X_1$. La pente $beta_1$ donne le changement moyen de $Y$ quand $X$ augmente d'une unité.
]

// slides/Module_10/01_modele.typ · pages 12–13
#property(title: [Interprétation de la pente et de l'ordonnée à l'origine], breakable: false)[
  Si le postulat de linéarité (P1) est vrai :

  - #strong[$beta_1$ : Si on augmente $X$ d'une unité, alors la valeur moyenne de $Y$ augmente de $beta_1$ unités.]

    - $beta_1 > 0$ : grands $X$ associés aux grands $Y$ et vice-versa (corrélation positive entre les variables).

    - $beta_1 < 0$ : petits $X$ associés aux grands $Y$.

  - #strong[$beta_0$ : la valeur moyenne de $Y$ quand $X = 0$.]

    - Si $X = 0$ est peu plausible en pratique, $beta_0$ peut prendre une valeur farfelue, mais le modèle de régression linéaire simple reste adéquat pour les valeurs de $X$ près de celles observées.

  « Ou diminue ». Exemple : $Y =$masse (kg), $X =$taille (cm), $upright(E)\(Y\)= - 25 + 0\,6 X$. Un centimètre de plus correspond à $0\,6$ kg de plus en moyenne. L'ordonnée $- 25$ kg à 0 cm est farfelue. Le modèle reste bon près des tailles observées.
]

// slides/Module_10/01_modele.typ · pages 14
#example(title: [Prédiction en dehors du domaine observé])[
  Soit $Y$, l'exactitude (#emph[accuracy], en %) d'un modèle d'apprentissage automatique, et $X$, la taille (en milliers d'exemples) de l'ensemble d'entraînement, mesurées pour $X$ entre 1 et 50. Dans cet intervalle, la relation semble linéaire. On ignore sa forme à l'extérieur de cet intervalle : extrapoler linéairement serait dangereux, car l'exactitude ne peut pas dépasser 100 %, alors que le modèle linéaire prédirait une hausse indéfinie.

  #align(center)[#illustration(image("../slides/Module_10/figures/p14-1.jpeg"), w: 70%, h: 147pt)]

  *Réponse.* Domaine observé : $1 lt.eq X lt.eq 50$. À l'extérieur, la forme est inconnue. La droite prolongée prédit une exactitude supérieure à 100 % à droite et inférieure à 0 % à gauche.
]

// slides/Module_10/02_estimation.typ · pages 15
#definition(title: [Valeurs ajustées et résidus], breakable: false)[
  $beta_0$ et $beta_1$ : paramètres de valeurs inconnues.

  $hat(beta)_0$ et $hat(beta)_1$ : estimateurs des paramètres, obtenus en minimisant la partie inexpliquée de $Y$ (la fluctuation aléatoire) : $ upright(S S)_E = sum_(i = 1)^n e_i^2 = sum_(i = 1)^n\(Y_i - hat(Y)_i\)^2= sum_(i = 1)^n\(Y_i - hat(beta)_0 - hat(beta)_1 X_i\)^2\, $ où

  - $hat(Y)_i = hat(beta)_0 + hat(beta)_1 X_i$ est la $i^(upright(e))$ #strong[valeur ajustée], ou #strong[valeur prédite] (la partie de $Y_i$ expliquée par le modèle)

  - $e_i = Y_i - hat(Y)_i$ est le $i^(upright(e))$ #strong[résidu] (la partie de $Y_i$ inexpliquée par le modèle).

  La partie inexpliquée correspond aux résidus $e_i$. Minimiser la somme de leurs carrés donne la méthode des moindres carrés.
]

// slides/Module_10/02_estimation.typ · pages 16
#theorem(title: [Estimateurs des moindres carrés], breakable: true)[
  #illustration(image("../slides/Module_10/figures/figure-01.svg"), w: 83%, h: 175pt)

  On choisit $hat(beta)_0$ et $hat(beta)_1$ qui minimisent $ upright(S S)_E = sum_i e_i^2 . $

  // slides/Module_10/02_estimation.typ · pages 17

  En annulant les dérivées de $upright(S S)_E$ par rapport à $hat(beta)_0$ et $hat(beta)_1$, on obtient $ #box(stroke: black, inset: 3pt, [$ hat(beta)_1 & = S_(X Y) / S_(X X)\
  hat(beta)_0 & = overline(Y) - hat(beta)_1 overline(X) $]) $ où $ S_(X X) & = sum_(i = 1)^n\(X_i - overline(X)\)^2=\(n - 1\)s_X^2 = sum_(i = 1)^n X_i^2 - n overline(X)^2\,\
  S_(X Y) & = sum_(i = 1)^n\(X_i - overline(X)\)\(Y_i - overline(Y)\)= sum_(i = 1)^n\(X_i - overline(X)\)Y_i = sum_(i = 1)^n X_i Y_i - n overline(X) overline(Y) . $

  Les deux dérivées partielles de $upright(S S)_E$ sont nulles au minimum. On retrouve $s_X^2 = sum_i\(X_i - overline(X)\)^2\/\(n - 1\)$. La droite estimée passe toujours par $\(overline(X)\,overline(Y)\)$, car $overline(Y) = hat(beta)_0 + hat(beta)_1 overline(X)$.
]

// slides/Module_10/02_estimation.typ · pages 18
#example(title: [Droite ajustée de l'absorption d'oxygène], breakable: true)[
  #vo-table

  #illustration(image("../slides/Module_10/figures/p18-1.png"), w: 97%, h: 182pt)

  #block(sticky: true)[Quelle tendance observe-t-on dans le nuage de points?]

  *Réponse.* $Y = upright(V O)_2 italic(m a x)$, $X =$temps en secondes, $n = 24$. Plus le temps est long, plus le $upright(V O)_2 italic(m a x)$ est petit. La relation linéaire est décroissante. La droite annotée $hat(y) = 90\,7 - 0\,051 x$ passe par $\(macron(x)\,macron(y)\)$.

  // slides/Module_10/02_estimation.typ · pages 19

  On a effectué les calculs suivants : $ macron(x) = 826\,5 & s_X^2 = 8593\,8 & sum_(i = 1)^24 x_i y_i = 952 thin 885\
  macron(y) = 48\,55 & s_Y^2 = 34\,1 &  $

  #block(sticky: true)[Quelle est l'équation de la droite de régression estimée?]

  *Réponse.* On calcule
  $ hat(beta)_1 & = S_(X Y) / S_(X X)\
  hat(beta)_0 & = overline(Y) - hat(beta)_1 overline(X)\
  hat(Y) & = hat(beta)_0 + hat(beta)_1 X $

  Avec les résumés affichés : $hat(beta)_1 = - 10 thin 152\,8\/197 thin 657\,4 approx - 0\,051$ et $hat(beta)_0 approx 90\,7$, d'où $hat(Y) = 90\,7 - 0\,051 X$. L'annotation avertit que $macron(y) = 48\,55$ est arrondi. Avec les données, elle donne $hat(beta)_1 = - 0\,05103$, $hat(beta)_0 = 90\,72$ et retient $hat(Y) = 90\,72 - 0\,0510 X$ pour la suite.
]

// slides/Module_10/02_estimation.typ · pages 20
#block(breakable: false)[
  *Quiz sur l'interprétation de la droite ajustée*

  On ajuste l'absorption maximale d'oxygène à partir du temps de course
  $x$, en secondes, avec une pente estimée de $-0\,0510$.

  + Jacques a couru 10 secondes de plus que Marc. Quelle différence le
    modèle prédit-il entre leurs absorptions maximales d'oxygène?

    *Réponse.* La valeur prédite de Jacques est inférieure de 0,51
    unité, car $hat(y)_J - hat(y)_M = -0\,0510 times 10 = -0\,51$.

  + Peut-on interpréter l'ordonnée à l'origine comme une absorption
    moyenne pour des hommes qui courent la distance en zéro seconde?

    *Réponse.* Non. Les temps observés vont de 683 à 1 045 secondes.
    Zéro seconde est loin du domaine d'observation.
]

// slides/Module_10/02_estimation.typ · pages 21
=== Test de significativité de la pente

Si le postulat de linéarité est respecté, alors #strong[une pente nulle pour la droite de régression ($beta_1 = 0$) signifie que la réponse moyenne ne varie pas linéairement avec $X$.]

Dans ce cas, la loi de $Y$ ne change pas avec la valeur de $X$ (la valeur moyenne de $Y$ est égale à $beta_0$ peu importe la valeur de $X$).

#align(center)[#illustration(image("../slides/Module_10/figures/p21-1.jpeg"), w: 70%, h: 157pt)]

#remark(title: [Complément])[
$beta_1 = 0$ donne $upright(E)\(Y divides X\)= beta_0 + 0 dot.op X = beta_0$ pour tout $X$. Droite horizontale. L'annotation indique que connaître $X$ n'aide pas à prédire $Y$.
]

// slides/Module_10/02_estimation.typ · pages 22
#property(title: [Hypothèses et tests équivalents sur la pente], breakable: false)[
  Il existe deux approches équivalentes pour tester : $ H_0 : med beta_1 = 0 quad upright("vs") quad H_1 : med beta_1 eq.not 0 . $ Il s'agit du test $F$, basé sur l'analyse de la variance et du test $t$ sur $beta_1$.

  $H_0$ correspond à l'absence de relation linéaire. Si on rejette $H_0$, on conclut à une relation linéaire significative. En RLS, $F = T_0^2$. Les deux tests donnent la même conclusion.
]

// slides/Module_10/02_estimation.typ · pages 23
#theorem(title: [Loi de Student pour la pente], breakable: false)[
  On peut utiliser le fait que $ hat(beta)_1 = S_(X Y) / S_(X X) = frac(sum_(i = 1)^n\(X_i - overline(X)\)Y_i, sum_(i = 1)^n\(X_i - overline(X)\)^2) = sum_(i = 1)^n [frac(\(X_i - overline(X)\), sum_(i = 1)^n\(X_i - overline(X)\)^2)] Y_i $ est une combinaison linéaire des $Y_i$ $arrow.r.double$ $ hat(beta)_1 tilde.op N #h(-1em) (beta_1 \, sigma^2 / S_(X X)) quad arrow.l.r.double quad frac(hat(beta)_1 - beta_1, sqrt(sigma^2\/S_(X X))) tilde.op N\(0\,1\). $ Par contre, nous ne connaissons pas $sigma^2$. Il faut donc l'estimer.

  Dans la somme $sum_i a_i Y_i$, les poids $a_i =\(X_i - overline(X)\)\/S_(X X)$ sont constants. L'estimateur est sans biais, de variance $sigma^2\/S_(X X)$. On remplace $sigma^2$ par $hat(sigma)^2 = upright(M S)_E$.
]

// slides/Module_10/02_estimation.typ · pages 24
#definition(title: [Variance résiduelle et carré moyen des erreurs], breakable: false)[
  Comme $sigma^2$ est la variance des erreurs du modèle $E_i = Y_i - beta_0 - beta_1 X_i$ que nous estimons par $e_i = y_i - hat(beta)_0 - hat(beta)_1 x_i$, nous utiliserons $ hat(sigma)^2 = upright(M S)_E = frac(upright(S S)_E, n - 2) . $ Nous en déduisons donc $ T_0 = frac(hat(beta)_1 - beta_1, sqrt(upright(M S)_E\/S_(X X))) tilde.op t_(n - 2) . $

  $upright(S S)_E = sum_i e_i^2 = sum_i\(y_i - hat(y)_i\)^2$. On estime deux paramètres, d'où $n - 2$ degrés de liberté, contre $n - 1$ pour $s^2$. Sous $H_0 : beta_1 = 0$, $T_0 = hat(beta)_1\/sqrt(upright(M S)_E\/S_(X X))$. Rejeter si $\|T_0\|> t_(alpha\/2\;thin n - 2)$ ou si $alpha^(*) < alpha$.
]

// slides/Module_10/02_estimation.typ · pages 25
#example(title: [Tester la pente avec le tableau d'analyse de variance], breakable: true)[
  Exemple $upright(V O)_2 italic(m a x)$  $H_0 : beta_1 = 0$ vs $H_1 : beta_1 eq.not 0$,   $alpha = 5 thin %$

  La pente est-elle significativement différente de zéro au seuil de 5 %?

  *Réponse.* $upright(S S)_T =\(n - 1\)s_Y^2 = 23\(34\,1\)= 784\,3$ \ $upright(S S)_R = hat(beta)_1^2 S_(X X) =\(0\,05103\)^2\(197 thin 658\)= 514\,7$ \ $upright(S S)_E = upright(S S)_T - upright(S S)_R = 784\,3 - 514\,7 = 269\,6$

  #figure(
    align(center)[#table(
      columns: 4,
      align: (left,right,right,right,),
      table.header([Source], [dl], [SS], [MS = SS/dl],),
      table.hline(),
      [Régression], [1], [514,7], [514,7],
      [Erreur], [$n - 2 = 22$], [269,6], [12,25],
      [Total], [$n - 1 = 23$], [784,3], [],
    )]
    , kind: table
    )

  $upright(M S)_E = hat(sigma)^2 = 12\,25$

   $ T_0 = hat(beta)_1 / sqrt(upright(M S)_E\/S_(X X)) = frac(- 0\,05103, sqrt(12\,25\/197 thin 658)) $ $#hide[T_0] = frac(- 0\,05103, 0\,00787) = - 6\,48$.

  $\|T_0\|= 6\,48 > t_(0\,025\;thin 22) = 2\,074$. \ On rejette $H_0$ ($alpha^(*) approx 0\,000002 < 0\,05$).

  Conclusion : relation linéaire significative entre temps et $upright(V O)_2 italic(m a x)$.

  Test $F$ : $F = upright(M S)_R\/upright(M S)_E = 514\,7\/12\,25 = 42\,0 = T_0^2$. Même conclusion.
]

== Intervalles de confiance et de prévision

// slides/Module_10/03_intervalles.typ · pages 27
#property(title: [Distributions et variances des estimateurs])[
  $ Y_i = beta_0 + beta_1 X_i + E_i\,#h(2em) E_i tilde.op N\(0\,sigma^2\) $

  #figure(
    align(center)[#table(
      columns: 3,
      align: (center,center,center,),
      table.header([Paramètre], [Pente], [Ordonnée à l'origine],),
      table.hline(),
      [Estimateur], [$hat(beta)_1 = S_(X Y)\/S_(X X)$], [$hat(beta)_0 = overline(Y) - hat(beta)_1 overline(X)$],
      [Espérance], [$beta_1$], [$beta_0$],
      [Variance], [$sigma^2 / S_(X X)$], [$sigma^2 / n + frac(sigma^2 overline(X)^2, S_(X X))$],
      [Stat. inférence], [$frac(hat(beta)_1 - beta_1, sqrt(upright(M S)_E\/S_(X X))) tilde.op t_(n - 2)$], [$frac(hat(beta)_0 - beta_0, sqrt(upright(M S)_E #scale(x: 120%, y: 120%)[\(] 1\/n + overline(X)^2\/S_(X X) #scale(x: 120%, y: 120%)[\)])) tilde.op t_(n - 2)$],
    )]
    , kind: table
    )

  Les deux estimateurs sont sans biais. Un $S_(X X)$ plus grand améliore la précision. On remplace $sigma^2$ par $upright(M S)_E$, d'où la loi $t_(n - 2)$ au lieu de $N\(0\,1\)$.
]

// slides/Module_10/03_intervalles.typ · pages 28
#theorem(title: [Intervalles de confiance pour les coefficients], breakable: false)[
  On a que $ upright(P) #h(-1em) (- t_(alpha\/2\;thin n - 2) lt.eq frac(hat(beta)_1 - beta_1, sqrt(upright(M S)_E\/S_(X X))) lt.eq t_(alpha\/2\;thin n - 2)) = 1 - alpha . $ En isolant $beta_1$ au centre, on obtient l'intervalle de confiance de niveau $1 - alpha$ suivant pour $beta_1$ : $ hat(beta)_1 plus.minus t_(alpha\/2\;thin n - 2) sqrt(upright(M S)_E / S_(X X)) . $

  On rejette $H_0 : beta_1 = 0$ contre $H_1 : beta_1 eq.not 0$ si l'IC de niveau $1 - alpha$ ne contient pas 0. Exemple $upright(V O)_2 italic(m a x)$ : $- 0\,05103 plus.minus 2\,074 sqrt(12\,25\/197 thin 658)$, soit $- 0\,0510 plus.minus 0\,0163$. L'IC à 95 % est $\[- 0\,0674 thin\;thin - 0\,0347\]$. Même décision qu'avec $T_0 = - 6\,48$.

  // slides/Module_10/03_intervalles.typ · pages 29

  $hat(beta)_0$ est aussi une combinaison linéaire des $Y_i$, donc $ frac(hat(beta)_0 - beta_0, sqrt(upright(M S)_E (1 / n + overline(X)^2 / S_(X X)))) tilde.op t_(n - 2) . $ On obtient l'intervalle de confiance de niveau $1 - alpha$ pour $beta_0$ : $ hat(beta)_0 plus.minus t_(alpha\/2\;thin n - 2) sqrt(upright(M S)_E (1 / n + overline(X)^2 / S_(X X))) . $

  Exemple : $90\,72 plus.minus 2\,074 sqrt(12\,25\(1\/24 + 826\,5^2\/197 thin 658\)) = 90\,72 plus.minus 2\,074\(6\,546\)$. On trouve $90\,72 plus.minus 13\,58$, soit $\[77\,1 thin\;thin 104\,3\]$. L'intérêt est limité ici car $X = 0$ est hors du domaine observé.
]

// slides/Module_10/03_intervalles.typ · pages 30–32
=== Réponse moyenne et prédiction individuelle

- Pour un #strong[$X$ fixé à $x_0$], la valeur de $Y$ tourne autour de $beta_0 + beta_1 x_0$.

- On veut faire de l'inférence sur la #strong[valeur moyenne de $Y$ à ce niveau $X = x_0$], c'est-à-dire sur $upright(E)\(Y divides X = x_0\)$.

- Un estimateur sans biais de la vraie valeur moyenne $beta_0 + beta_1 x_0$ est $ hat(Y)_0 = hat(beta)_0 + hat(beta)_1 x_0 . $

#remark(title: [Complément])[
Le croquis distingue la vraie droite inconnue $beta_0 + beta_1 x$ de la droite estimée $hat(beta)_0 + hat(beta)_1 x$. En $x_0$, $hat(Y)_0$ estime la moyenne $upright(E)\(Y divides X = x_0\)= beta_0 + beta_1 x_0$. L'IC est centré sur $hat(Y)_0$.
]

// slides/Module_10/03_intervalles.typ · pages 33
#theorem(title: [Intervalle de confiance pour la réponse moyenne], breakable: false)[
  On peut montrer que $ upright(V)\(hat(Y)_0\)= upright(V)\(hat(beta)_0 + hat(beta)_1 x_0\)= sigma^2 [1 / n + frac(\(x_0 - overline(X)\)^2, S_(X X))] $ et que $ frac(hat(Y)_0 -\(beta_0 + beta_1 x_0\), sqrt(upright(M S)_E [1 / n + frac(\(x_0 - overline(X)\)^2, S_(X X))])) tilde.op t_(n - 2) $ et donc un intervalle de confiance de niveau $1 - alpha$ pour $upright(E)\(Y divides X = x_0\)$ est donné par $ #box(stroke: black, inset: 3pt, [$ hat(Y)_0 plus.minus t_(alpha\/2\;thin n - 2) sqrt(upright(M S)_E [1 / n + frac(\(x_0 - overline(X)\)^2, S_(X X))]) $]) . $

  $upright(E)\(hat(Y)_0\)= upright(E)\(hat(beta)_0 + hat(beta)_1 x_0\)= beta_0 + beta_1 x_0 = upright(E)\(Y divides X = x_0\)$. La largeur de l'intervalle est minimale quand $x_0 = overline(X)$.
]

// slides/Module_10/03_intervalles.typ · pages 34–35
Au lieu d'estimer la valeur moyenne de $Y$ en $x_0$, supposons qu'on veut #strong[prédire la valeur d'une observation individuelle de $Y$] pour un $X$ fixé.

Mathématiquement, on cherche à prédire la valeur de $beta_0 + beta_1 x_0 + E_0$.

L'estimateur ponctuel d'une observation individuelle est $ hat(beta)_0 + hat(beta)_1 x_0 + 0 = hat(beta)_0 + hat(beta)_1 x_0 $ (le même que pour la valeur moyenne de $Y$…~mais sa variance sera plus grande.)

#remark(title: [Complément])[
Sur le croquis, l'individu $Y_0 = beta_0 + beta_1 x_0 + E_0$ s'écarte de la droite à $x_0$. Il faut aussi prévoir $E_0$. Sa variance $upright(V)\(E_0\)= sigma^2$ s'ajoute.
]

// slides/Module_10/03_intervalles.typ · pages 36
#theorem(title: [Intervalle de prévision pour une observation], breakable: false)[
  On peut montrer que $ frac(hat(Y)_0 -\(beta_0 + beta_1 x_0 + E_0\), sqrt(upright(M S)_E [1 / n + frac(\(x_0 - overline(X)\)^2, S_(X X))] + upright(M S)_E)) tilde.op t_(n - 2)\, $ ce qui mène à l'intervalle de prévision pour $beta_0 + beta_1 x_0 + E_0$ $ #box(stroke: black, inset: 3pt, [$ hat(Y)_0 plus.minus t_(alpha\/2\;thin n - 2) sqrt(upright(M S)_E [1 + 1 / n + frac(\(x_0 - overline(X)\)^2, S_(X X))]) $]) . $

  $upright(V)\(hat(Y)_0 - Y_0\)= upright(V)\(hat(Y)_0\)+ upright(V)\(E_0\)$. Le « $1 +$ » vient de la variance $sigma^2$ de la nouvelle erreur, indépendante de l'échantillon.
]

// slides/Module_10/03_intervalles.typ · pages 37
#example(title: [Estimer une réponse moyenne et prédire une observation], breakable: false)[
  \(i) Calculons une prévision ponctuelle et un #strong[intervalle de confiance à 95 % pour la valeur moyenne] de l'absorption maximale d'oxygène ($upright(V O)_2 italic(m a x)$) chez les hommes qui courent les 3,2 km en 15 min 25 s;

  *Réponse.* $x_0 = 925$ s. $hat(y)_0 = 90\,72 - 0\,05103\(925\)= 43\,52$. Avec $upright(M S)_E = 12\,25$ et $S_(X X) = 23 s_X^2 = 197 thin 658$, l'erreur-type est $sqrt(12\,25\[1\/24 +\(925 - 826\,5\)^2\/197 thin 658\]) = 1\,054$. L'IC à 95 % pour le $upright(V O)_2 italic(m a x)$ moyen est $43\,52 plus.minus 2\,074\(1\,054\)= 43\,52 plus.minus 2\,19$, soit $\[41\,33 thin\;thin 45\,71\]$.

  // slides/Module_10/03_intervalles.typ · pages 38

  \(ii) Calculons une prévision ponctuelle et un intervalle de prévision à 95 % pour le $upright(V O)_2 italic(m a x)$ #strong[d'un homme qui court 3,2 km en 15 min 25 s].

  *Réponse.* Même prévision ponctuelle : $hat(y)_0 = 43\,52$. L'IP à 95 % est $43\,52 plus.minus 2\,074 sqrt(12\,25\[1 + 0\,04167 + 0\,04909\]) = 43\,52 plus.minus 2\,074\(3\,655\)= 43\,52 plus.minus 7\,58$, soit $\[35\,94 thin\;thin 51\,10\]$. L'intervalle individuel est plus large que l'IC pour la moyenne.
]

// slides/Module_10/03_intervalles.typ · pages 39
#property(title: [Effets de la taille d'échantillon et du point de prévision], breakable: true)[
  Notes sur les IC (et les IP)

  - $\|x_0 - macron(x)\|arrow.tr med arrow.r.double med upright("IC") arrow.tr$

  - $n arrow.tr med arrow.r.double med upright("IC") arrow.br$

  - $upright(M S)_E arrow.tr med arrow.r.double med upright("IC") arrow.tr$

  - $1 - alpha arrow.tr med arrow.r.double med upright("IC") arrow.tr$  ($t_(alpha\/2) arrow.tr$)

  - $S_(X X) arrow.tr med arrow.r.double med upright("IC") arrow.br$  ($X$ plus dispersés)

  #illustration(image("../slides/Module_10/figures/figure-02.svg"), w: 83%, h: 175pt)

  IP : mêmes effets, mais sa largeur ne tend pas vers 0 quand $n arrow.r oo$ (à cause du « $1 +$ » : $upright(V)\(E_0\)= sigma^2$ ne disparaît pas).
]

// slides/Module_10/03_intervalles.typ · pages 40
#example(title: [Lecture des bandes de confiance et de prévision], breakable: true)[
  #align(center)[#illustration(image("../slides/Module_10/figures/p40-1.png"), w: 100%, h: 361pt)]

  Où la bande autour de la moyenne prédite est-elle la plus étroite?

  *Réponse.* La bande est la plus étroite en $x = macron(x) = 826\,5$. Pour $x_0 = 925$, l'IC à 95 % vaut $\[41\,33 thin\;thin 45\,71\]$. Plusieurs points sont hors de la bande : l'intervalle porte sur la moyenne.

  // slides/Module_10/03_intervalles.typ · pages 41

  #align(center)[#illustration(image("../slides/Module_10/figures/p41-1.png"), w: 100%, h: 361pt)]

  Comment la bande de prévision se compare-t-elle à la bande de confiance?

  *Réponse.* La bande de prévision est beaucoup plus large que celle de l'IC. À $x_0 = 925$, l'IP à 95 % vaut $\[35\,94 thin\;thin 51\,10\]$. Le manuscrit compte 22 points sur 24 dans la bande, avec les sujets 4 et 23 à l'extérieur, puis indique « $approx 95 thin %$ ».
]

== Qualité de l'ajustement

// slides/Module_10/04_ajustement.typ · pages 43
#property(title: [Lien entre pente et corrélation], breakable: true)[
  On pourrait montrer que #strong[$beta_1 = 0 arrow.l.r.double rho = 0$],

  alors dans une relation linéaire, il n'y a corrélation que si la pente est différente de zéro.

  $rho = "Cov"\(X\,Y\)\/\(sigma_X sigma_Y\)$, avec $- 1 lt.eq rho lt.eq 1$. La corrélation mesure la force du lien linéaire. $beta_1 = "Cov"\(X\,Y\)\/upright(V)\(X\)= rho thin sigma_Y\/sigma_X$. La pente et $rho$ ont le même signe quand $sigma_X\,sigma_Y > 0$.

  // slides/Module_10/04_ajustement.typ · pages 44

  On a $rho = beta_1 sigma_X\/sigma_Y$, alors il y a un lien entre les estimations de $beta_1$ et de $rho$.

  $rho$ est estimé par le coefficient de corrélation échantillonnal $r$ (lui aussi compris entre $- 1$ et $1$) : $ hat(rho) = r = hat(beta)_1 s_X / s_Y = S_(X Y) / sqrt(S_(X X) S_(Y Y)) = frac(sum_(i = 1)^n\(X_i - overline(X)\)\(Y_i - overline(Y)\), sqrt(sum_(i = 1)^n\(X_i - overline(X)\)^2sum_(i = 1)^n\(Y_i - overline(Y)\)^2)) . $

  #figure(
    align(center)[#table(
      columns: 4,
      align: (right,center,center,center,),
      [], [#illustration(image("../slides/Module_10/figures/p44-1.png"), w: 70%, h: 77pt)], [#illustration(image("../slides/Module_10/figures/p44-2.png"), w: 70%, h: 77pt)], [#illustration(image("../slides/Module_10/figures/p44-3.png"), w: 70%, h: 77pt)],
      [$rho_(upright("simulé")) =$], [$0\,9$], [$- 0\,6$], [$0\,1$],
      [$r =$], [$0\,90$], [$- 0\,640$], [$0\,041$],
      [$R^2 =$], [$0\,809$], [$0\,409$], [$0\,0017$],
    )]
    , kind: table
    )

  $s_X^2 = S_(X X)\/\(n - 1\)$ et $s_Y^2 = S_(Y Y)\/\(n - 1\)$. Une corrélation positive correspond à une pente positive et une corrélation négative à une pente négative. Pour $\|r\|approx 1$, les points sont près d'une droite. Pour $r approx 0$, il n'y a pas de lien linéaire apparent.
]

// slides/Module_10/04_ajustement.typ · pages 45
#definition(title: [Coefficient de détermination], breakable: false)[
  Est-ce que $X$ « explique bien » $Y$?

  Le #underline[coefficient de détermination] ($R^2$), soit #strong[la proportion de la variabilité dans les $Y_i$ qui est expliquée par le modèle de régression] (donc par $X$), est une quantité très utilisée pour juger de la qualité d'un modèle de régression linéaire. $ R^2 & = upright(S S)_R / upright(S S)_T = frac(S_(X Y)^2\/S_(X X), S_(Y Y)) = S_(X Y) / S_(X X) S_(X Y) / S_(Y Y)\
   & = hat(beta)_1 S_(X Y) / S_(Y Y) = hat(beta)_1^(thin 2) S_(X X) / S_(Y Y) = r^2 . $

  $upright(S S)_T = sum_i\(Y_i - overline(Y)\)^2= S_(Y Y)$, $upright(S S)_R = sum_i\(hat(Y)_i - overline(Y)\)^2$, $upright(S S)_E = sum_i\(Y_i - hat(Y)_i\)^2$. La variabilité totale est la somme des parties expliquée et résiduelle. $0 lt.eq R^2 lt.eq 1$. Les croquis comparent $R^2 approx 1$ à un $R^2$ faible.
]

// slides/Module_10/04_ajustement.typ · pages 46
#example(title: [Part de la variabilité expliquée par le modèle], breakable: false)[
  Que valent le coefficient de détermination et la corrélation échantillonnale pour les données d’absorption d’oxygène?

  *Réponse.* $R^2 = upright(S S)_R\/upright(S S)_T = hat(beta)_1^2 S_(X X)\/\[\(n - 1\)s_Y^2\]= 514\,7\/784\,3 = 0\,656$. Le temps de course explique 65,6 % de la variabilité du $upright(V O)_2 italic(m a x)$ dans le modèle. $r = "signe"\(hat(beta)_1\)sqrt(R^2) = - 0\,810$. Autre calcul : $r = hat(beta)_1 thin s_X\/s_Y = - 0\,05103 sqrt(8593\,8\/34\,1) = - 0\,810$. Forte relation linéaire négative.
]

== Validation du modèle : Analyse des résidus

// slides/Module_10/05_validation.typ · pages 48
#definition(title: [Résidus et graphiques de diagnostic])[
  La validité des conclusions de l'analyse statistique du modèle de régression dépend du respect des postulats (P1) à (P4).

  / P1: #block[
  #strong[linéarité :] l'espérance de $Y_i$ est linéaire en $X_i$\;
  ]

  / P2: #block[
  #strong[homoscédasticité :] $upright(V)\(E_i\)= upright(V)\(Y_i\)= sigma^2$ (ne dépend pas de $X_i$);
  ]

  / P3: #block[
  #strong[indépendance :] $E_1\,dots.h\,E_n$ indépendants (idem pour $Y_i$);
  ]

  / P4: #block[
  #strong[normalité :] $E_i tilde.op$ loi normale autour de la droite.
  ]

  Comme ces postulats portent tous sur le comportement aléatoire des termes d'erreur $E_i$, nous les vérifierons à l'aide des résidus $ e_i = Y_i -\(hat(beta)_0 + hat(beta)_1 X_i\)= Y_i - hat(Y)_i . $

  P1 et P2 : tracer $e_i$ en fonction de $hat(Y)_i$. P3 : tracer $e_i$ en fonction de $i$. P4 : histogramme, graphique quantile-quantile, boîte. Le résidu $e_i$ estime l'erreur $E_i$.
]

// slides/Module_10/05_validation.typ · pages 49
=== Linéarité et variance des erreurs

- #strong[Un graphique de dispersion des paires $\(x_i\,y_i\)$] : devrait montrer un nuage de points distribués de façon symétrique autour d'une ligne droite.

- #strong[Un graphique des paires $\(hat(Y)_i\,e_i\)$] : devrait montrer un nuage de points distribués symétriquement autour de l'axe des abscisses.

#remark(title: [Complément])[
Un nuage de résidus en U ou en U inversé suggère que P1 n'est pas respecté. Une possibilité est de transformer $X$ et/ou $Y$ (par exemple $log Y$, $sqrt(Y)$ ou $X^2$).
]

// slides/Module_10/05_validation.typ · pages 50
#example(title: [Nuages de points et linéarité], breakable: true)[
  #grid(columns: (1fr, 1fr), gutter: 0.8em,
    [#align(center)[#stack(dir: ttb, spacing: 2pt, align(center)[Linéarité raisonnable], illustration(image("../slides/Module_10/figures/p50-1.jpeg"), w: 98%, h: 118pt))]],
    [#align(center)[#stack(dir: ttb, spacing: 2pt, align(center)[Linéarité raisonnable], illustration(image("../slides/Module_10/figures/p50-2.jpeg"), w: 98%, h: 118pt))]],
  )

  #grid(columns: (1fr, 1fr), gutter: 0.8em,
    [#align(center)[#stack(dir: ttb, spacing: 2pt, align(center)[Linéarité déraisonnable], illustration(image("../slides/Module_10/figures/p50-3.jpeg"), w: 98%, h: 118pt))]],
    [#align(center)[#stack(dir: ttb, spacing: 2pt, align(center)[Linéarité déraisonnable], illustration(image("../slides/Module_10/figures/p50-4.jpeg"), w: 98%, h: 118pt))]],
  )

  *Réponse.* En haut, les nuages sont symétriques autour de la droite ou de zéro. En bas, les deux nuages présentent une courbure. L'annotation signale alors le non-respect de P1.
]

// slides/Module_10/05_validation.typ · pages 51
- #strong[Un graphique des $e_i$ en fonction des $hat(Y)_i$] : devrait montrer que la variabilité des $e_i$ demeure constante pour toute valeur de $hat(Y)_i$.

#remark(title: [Complément])[
Une variance non constante correspond à l'hétéroscédasticité. Dans un nuage en forme d'entonnoir qui s'ouvre vers la droite, la variance augmente avec $hat(Y)_i$.
]

// slides/Module_10/05_validation.typ · pages 52
#example(title: [Graphiques de résidus et homoscédasticité])[
  #stack(dir: ttb, spacing: 2pt, align(center)[Homoscédasticité raisonnable], illustration(image("../slides/Module_10/figures/p52-1.jpeg"), w: 97%, h: 118pt))

  #grid(columns: (1fr, 1fr), gutter: 0.8em,
    [#align(center)[#stack(dir: ttb, spacing: 2pt, align(center)[Homoscédasticité déraisonnable], illustration(image("../slides/Module_10/figures/p52-2.jpeg"), w: 98%, h: 118pt))]],
    [#align(center)[#stack(dir: ttb, spacing: 2pt, align(center)[Homoscédasticité déraisonnable], illustration(image("../slides/Module_10/figures/p52-3.jpeg"), w: 98%, h: 118pt))]],
  )

  *Réponse.* En haut, la largeur est constante. En bas, les motifs en entonnoir et en losange indiquent une largeur variable. L'annotation propose de transformer $Y$, par exemple avec $log Y$.
]

// slides/Module_10/05_validation.typ · pages 53
=== Indépendance et normalité des erreurs

C'est la collecte des données qui en est garante. Il faut s'assurer qu'#strong[aucune variable à part $X_i$ n'ait pu avoir une influence sur les valeurs observées].

Exemple d'une mauvaise collecte :

- les observations 1, 2, 3, 4 sont prises par l'employé A qui a tendance à surestimer $Y$\;

- les observations 5, 6, 7 et 8 sont prises par l'employé B qui a tendance à sous-estimer $Y$\;

- Problème : les observations prises par un même employé seront corrélées.

#remark(title: [Complément])[
Le croquis regroupe les résidus de A au-dessus de zéro et ceux de B en dessous. L'annotation conclut « $e_i$ corrélés : P3 non respecté ».
]

// slides/Module_10/05_validation.typ · pages 54
#example(title: [Dépendance des observations dans le temps])[
  Il peut aussi y avoir de la corrélation lorsque les observations sont prises de façon trop rapprochées dans le temps (ou l'espace).

  Si les valeurs de $i = 1\,dots.h\,n$ correspondent à un ordre chronologique, le graphique des $e_i$ en fonction de $i$ pourrait révéler un problème de corrélation positive entre les résidus rapprochés (« effet de grappe »).

  #figure(
    align(center)[#table(
      columns: 2,
      align: (center,center,),
      [Pas d'effet chronologique], [Effet de grappe],
      [#illustration(image("../slides/Module_10/figures/p54-1.jpeg"), w: 70%, h: 125pt)], [#illustration(image("../slides/Module_10/figures/p54-2.jpeg"), w: 70%, h: 125pt)],
    )]
    , kind: table
    )

  *Réponse.* Dans le graphique de droite, les résidus voisins forment des groupes de même signe. Le manuscrit y voit un indice de violation de P3.
]

// slides/Module_10/05_validation.typ · pages 55
#property(title: [Diagnostics graphiques de la normalité], breakable: false)[
  - histogramme des résidus

  - graphique quantile-quantile normal des résidus

  - diagramme en boîte des résidus

  Si P4 est respecté, les croquis montrent un histogramme en cloche symétrique, des points alignés sur la droite du graphique quantile-quantile et une boîte symétrique avec peu de valeurs extrêmes.
]

// slides/Module_10/05_validation.typ · pages 56
#example(title: [Vérifier les postulats pour l'absorption d'oxygène])[
  #grid(columns: (1fr, 1fr), gutter: 0.8em,
    [#align(center)[#illustration(image("../slides/Module_10/figures/p56-2.png"), w: 98%, h: 114pt)]],
    [#align(center)[#illustration(image("../slides/Module_10/figures/p56-1.png"), w: 98%, h: 114pt)]],
  )

  #grid(columns: (1fr, 1fr), gutter: 0.8em,
    [#align(center)[#illustration(image("../slides/Module_10/figures/p56-3.jpeg"), w: 98%, h: 114pt)]],
    [#align(center)[#illustration(image("../slides/Module_10/figures/p56-4.jpeg"), w: 98%, h: 114pt)]],
  )

  Que suggèrent ces graphiques sur la linéarité, la variance des erreurs
  et leur normalité?

  *Réponse.* Le graphique ne montre pas de courbe (P1) et la largeur est à peu près constante (P2). P4 est douteux. L'asymétrie à droite est associée aux sujets 4, 23 et 24, dont les résidus positifs sont grands. La boîte dessinée à la main illustre la queue à droite.
]

// slides/Module_10/05_validation.typ · pages 61
#text(size: 10pt)[
  Le support d'origine a été rédigé avec Beamer et une classe fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900. Les graphiques proviennent de ces mêmes diapositives.
]
