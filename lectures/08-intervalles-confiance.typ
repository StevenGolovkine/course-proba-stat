#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Contenu repris des diapositives et de leurs notes pédagogiques.
// Source : slides/Module_08/cours.typ ; apparitions intermédiaires regroupées.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Estimation par intervalles de confiance

== Introduction

// slides/Module_08/01_principes.typ · pages 3
Un échantillon donne lieu à UNE estimation du paramètre. Quelle confiance peut-on avoir en cette estimation? \ #emph[Ci-dessous, chaque échantillon $X_1\,dots.h\,X_25$ provient d'une $cal(N)\(15\,16\)$.]

#grid(columns: (1fr, 1fr), gutter: 0.8em,
  [#align(center)[#illustration(image("../slides/Module_08/figures/moyennes-1000.png"), w: 98%, h: 182pt)]],
  [#align(center)[#illustration(image("../slides/Module_08/figures/variances-1000.png"), w: 98%, h: 182pt)]],
)

// slides/Module_08/01_principes.typ · pages 4
Dans l'histogramme de gauche (ci-dessus), \ les 1 000 valeurs de $macron(x)$ pourraient servir d'estimation pour $mu$.

Dans cette situation, environ combien d'estimations sont distantes de $mu$ d'au moins 1,5 tonnes?

// slides/Module_08/01_principes.typ · pages 5
Un intervalle de confiance (IC) :

- complète l'estimation ponctuelle en l'entourant d'une #strong[marge d'erreur].

- donne une idée de la précision obtenue avec l'échantillon.

- est associé à un #strong[niveau de confiance] (probabilité que l'intervalle contienne la vraie valeur du paramètre).

#remark(title: [Complément])[
L'annotation résume : $upright(I C) = upright("estimation ponctuelle") med plus.minus med upright("marge d’erreur")$.
]

// slides/Module_08/01_principes.typ · pages 6–7
#definition(title: [Intervalle de confiance et niveau de couverture], breakable: false)[
  - $X_1\,dots.h\,X_n$ : échantillon aléatoire de taille $n$\;

  - $theta$ : paramètre d'intérêt (comme $mu$ ou $sigma^2$);

  Deux statistiques $\[C_1\,C_2\]$ calculées à partir de l'échantillon telles que $ upright(P)\(C_1 lt.eq theta lt.eq C_2\)= 1 - alpha $

  - $1 - alpha$ : niveau de confiance de l'intervalle (fixé arbitrairement par le chercheur).

  - Souvent $1 - alpha = 0\,95$. Parfois $1 - alpha = 0\,90$ ou $0\,99$ ou autre.

  $C_1\,C_2$ en majuscules : variables aléatoires. $theta$ est fixe, mais inconnu.
]

// slides/Module_08/01_principes.typ · pages 8
#example(title: [Interprétation de plusieurs intervalles de confiance simulés])[
  #grid(columns: (1fr, 1fr), gutter: 0.8em,
    [#align(center)[#illustration(image("../slides/Module_08/figures/illustration-confiance.png"), w: 98%, h: 186pt)]],
    [#align(center)[#illustration(image("../slides/Module_08/figures/figure-01.svg"), w: 98%, h: 175pt)]],
  )

  Chaque échantillon donne un intervalle différent : sur un grand nombre de répétitions, environ $\(1 - alpha\)times 100 thin %$ contiennent la vraie valeur $theta$ (ex. Échantillon $k + 3$ : celui-ci ne la contient pas).

  *Réponse.* La vraie valeur $theta$ est fixe. L'IC change d'un échantillon à l'autre. Les annotations identifient $C_1\,C_2$ sur le premier intervalle. Pour des IC à 95 %, environ 5 % ne contiennent pas $theta$\; sur le dessin, ce sont les échantillons 4 et $k + 3$.
]

// slides/Module_08/01_principes.typ · pages 9
#property(title: [Lois échantillonnales sous le modèle normal])[
  Lorsque $X_1\,dots.h\,X_n$ sont i.i.d. de loi $cal(N)\(mu\,sigma^2\)$, on connaît les lois échantillonnales suivantes, établies au module 7 :

  #figure(
    align(center)[#table(
      columns: 4,
      align: (center,center,center,center,),
      table.header([Statistique], [Loi échantillonnale], [Espérance], [Variance],),
      table.hline(),
      [$Z = frac(overline(X) - mu, sigma\/sqrt(n))$], [$cal(N)\(0\,1\)$], [0], [1],
      [$T = frac(overline(X) - mu, S\/sqrt(n))$], [$t_(n - 1)$], [0 ($n > 2$)], [$frac(n - 1, n - 3)$ ($n > 3$)],
      [$U = frac(\(n - 1\)S^2, sigma^2)$], [$chi_(n - 1)^2$], [$n - 1$], [$2\(n - 1\)$],
    )]
    , kind: table
    )

  Les conditions sur $n$ dans le tableau garantissent l'existence de l'espérance et de la variance de Student. Rappel : si $W tilde.op cal(N)\(mu\,sigma^2\)$, alors $\(W - upright(E)\[W\]\)\/sqrt(upright(V)\[W\]) tilde.op cal(N)\(0\,1\)$. Appliqué à $overline(X) tilde.op cal(N)\(mu\,sigma^2\/n\)$, on obtient $Z =\(overline(X) - mu\)\/\(sigma\/sqrt(n)\)$.
]

// slides/Module_08/01_principes.typ · pages 10
Nous construirons 5 intervalles de confiance :

#figure(
  align(center)[#table(
    columns: 3,
    align: (center,center,left,),
    table.header([Cas], [Paramètre], [Situation],),
    table.hline(),
    [1], [$mu$], [$X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$ avec $sigma^2$ connue],
    [2], [$mu$], [$X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$ avec $sigma^2$ inconnue],
    [3], [$mu$], [$X_1\,dots.h\,X_n tilde.op$ loi inconnue, mais $n$ grand],
    [4], [$p$], [$X_1\,dots.h\,X_n tilde.op upright(B e r n o u l l i)\(p\)$ avec $n$ grand],
    [5], [$sigma^2$], [$X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$],
  )]
  , kind: table
  )

#remark(title: [Complément])[
Cas 1 : $Z tilde.op cal(N)\(0\,1\)$. Cas 2 : $T tilde.op t_(n - 1)$. Cas 3 et 4 : $Z$ (TCL). Cas 5 : $U tilde.op chi_(n - 1)^2$.
]

== Intervalles de confiance pour la moyenne

// slides/Module_08/02_moyenne.typ · pages 12
=== Moyenne normale, variance connue

- On suppose que $X_1\,dots.h\,X_n$ i.i.d. loi $cal(N)\(mu\,sigma^2\)$, où $sigma^2$ est une valeur connue.

- On déduit que $overline(X) tilde.op cal(N) #h(-1em) (mu \, sigma^2 / n)$, donc que $Z = frac(overline(X) - mu, sigma\/sqrt(n)) tilde.op cal(N)\(0\,1\)$

- Soit $z_(alpha\/2)$, la valeur telle que $upright(P)\(Z > z_(alpha\/2)\)= alpha\/2$. On a donc que

#illustration(image("../slides/Module_08/figures/densite-normale.png"), w: 70%, h: 118pt)  $upright(P)\(- z_(alpha\/2) lt.eq Z lt.eq z_(alpha\/2)\)= 1 - alpha$.

#remark(title: [Complément])[
Dans chaque queue de la loi normale, l'aire vaut $alpha\/2$. Si $1 - alpha = 95 thin %$, $z_(0\,025) = 1\,96$.
]

// slides/Module_08/02_moyenne.typ · pages 13–14
#theorem(title: [Intervalle de confiance exact avec variance connue], breakable: true)[
  - On cherche $\[C_1\,C_2\]$ telles que $upright(P)\(C_1 lt.eq mu lt.eq C_2\)= 1 - alpha$

  - On sait que $upright(P) #h(-1em) (- z_(alpha\/2) lt.eq frac(overline(X) - mu, sigma\/sqrt(n)) lt.eq z_(alpha\/2)) = 1 - alpha$

  - En isolant $mu$ : $ overline(X) - z_(alpha\/2) sigma / sqrt(n) lt.eq mu lt.eq overline(X) + z_(alpha\/2) sigma / sqrt(n) $

  $mu$ joue le rôle de $theta$. Le quotient suit la loi $cal(N)\(0\,1\)$. Pour isoler $mu$, multiplier par $sigma\/sqrt(n)$ : $ - z_(alpha\/2) sigma / sqrt(n) lt.eq overline(X) - mu lt.eq z_(alpha\/2) sigma / sqrt(n) . $ Soustraire $overline(X)$, puis multiplier par $- 1$, ce qui inverse le sens des inégalités. Les deux extrémités dans le résultat sont $C_1$ et $C_2$.

  // slides/Module_08/02_moyenne.typ · pages 15

  $ [overline(X) - z_(alpha\/2) sigma / sqrt(n) med \; med overline(X) + z_(alpha\/2) sigma / sqrt(n)] #h(2em) quad overline(X) plus.minus underbrace(z_(alpha\/2) sigma / sqrt(n), upright("marge d’erreur (M.E.)")) $

  - Centré en $overline(X)$

  - M.E. = moitié de la longueur de l'IC

  - Si $sigma^2 arrow.t$, M.E. $arrow.t$

  - Si $n arrow.t$, M.E. $arrow.b$

  - Si $1 - alpha arrow.t$ (donc $z_(alpha\/2) arrow.t$), M.E. $arrow.t$

  Quantiles usuels (table) : $ 1 - alpha = 90 thin % & med arrow.r med z_(0\,05) = 1\,645\
  1 - alpha = 95 thin % & med arrow.r med z_(0\,025) = 1\,96\
  1 - alpha = 99 thin % & med arrow.r med z_(0\,005) = 2\,576 $
]

// slides/Module_08/02_moyenne.typ · pages 16
#example(title: [Diamètre moyen des disques de frein], breakable: false)[
  Soit $X$, le diamètre (en cm) des disques de frein produits par une machine, où $X tilde.op cal(N)\(mu\,0\,0009\)$. On choisit un échantillon de 9 disques au hasard et on calcule un diamètre moyen de $12\,05$ cm.

  #strong[a)] Donnez un intervalle de confiance de niveau 95 % pour $mu$.

  *Réponse.* $1 - alpha = 0\,95$, $alpha = 0\,05$ et $alpha\/2 = 0\,025$. $sigma = sqrt(0\,0009) = 0\,03$, $sqrt(n) = 3$, $z_(0\,025) = 1\,96$ et $macron(x) = 12\,05$. $ 12\,05 plus.minus 1\,96 thin frac(0\,03, 3) = 12\,05 plus.minus 0\,0196 quad arrow.r.double quad\[12\,0304 thin\;thin 12\,0696\]tilde.eq\[12\,03 thin\;thin 12\,07\]med upright(c m) . $ On a confiance à 95 % que le diamètre moyen $mu$ est entre 12,03 et 12,07 cm.
]

// slides/Module_08/02_moyenne.typ · pages 17
// slides/Module_08/02_moyenne.typ · pages 18
#block(breakable: true)[
  *Quiz sur l'interprétation de l'intervalle de confiance*

  L'intervalle de confiance à 95 % calculé pour le diamètre moyen des
  disques est $[12\,03; 12\,07]$ cm après arrondi. Pour chaque énoncé,
  indiquez s'il est vrai ou faux.

  + Environ 95 % des disques ont un diamètre dans cet intervalle.

    *Réponse.* Faux. L'intervalle porte sur le diamètre moyen $mu$.

  + En répétant l'échantillonnage, environ 95 % des intervalles obtenus
    avec cette méthode contiendraient $mu$.

    *Réponse.* Vrai. C'est le niveau de couverture de la méthode.

  + On a confiance à 95 % que $mu$ se situe dans l'intervalle obtenu.

    *Réponse.* Vrai. Le niveau de confiance qualifie la méthode utilisée
    pour construire cet intervalle.

  + La moyenne d'un nouvel échantillon de taille 9 a 95 % de chances
    d'appartenir à l'intervalle déjà calculé.

    *Réponse.* Faux. La nouvelle moyenne suit une loi normale de
    moyenne $mu$ et d'écart-type 0,01 cm. Si $mu = 12\,065$ cm, la
    probabilité cherchée vaut $Phi(0\,5) - Phi(-3\,5) approx 0\,69$.

    #illustration(image("../slides/Module_08/figures/figure-02.svg"), w: 83%, h: 145pt)
]

// slides/Module_08/02_moyenne.typ · pages 19
#example(title: [Taille nécessaire pour une marge d'erreur fixée], breakable: false)[
  #strong[b)] Quelle taille d'échantillon devrait-on collecter pour que la marge d'erreur sur l'estimation du diamètre moyen ne dépasse pas 0,01 cm, si on conserve un niveau de confiance de 95 %?

  *Réponse.* On veut une M.E. $lt.eq 0\,01$ et on cherche $n$ : $ z_(0\,025) sigma / sqrt(n) lt.eq 0\,01\,#h(2em) 1\,96 frac(0\,03, sqrt(n)) lt.eq 0\,01 med arrow.r.double med sqrt(n) gt.eq 5\,88 med arrow.r.double med n gt.eq 5\,88^2 = 34\,57 . $ On arrondit l'entier vers le haut : $n = 35$ disques. En général, $n gt.eq\(z_(alpha\/2) sigma\/upright("M.E.")\)^2$.
]

// slides/Module_08/02_moyenne.typ · pages 20
=== Moyenne normale, variance inconnue

- On suppose que $X_1\,dots.h\,X_n$ i.i.d. loi $cal(N)\(mu\,sigma^2\)$, où $sigma^2$ est une valeur inconnue, donc à estimer par $S^2$.

- On déduit que $overline(X) tilde.op upright(N) #h(-1em) (mu \, sigma^2 / n)$, donc $T = frac(overline(X) - mu, S\/sqrt(n)) tilde.op t_(n - 1)$

- Soit $t_(alpha\/2\;thin n - 1)$, la valeur telle que $upright(P)\(T > t_(alpha\/2\;thin n - 1)\)= alpha\/2$. Ainsi,

#illustration(image("../slides/Module_08/figures/densite-student.png"), w: 70%, h: 118pt)  $upright(P)\(- t_(alpha\/2\;thin n - 1) lt.eq T lt.eq t_(alpha\/2\;thin n - 1)\)= 1 - alpha$.

#remark(title: [Complément])[
$S^2 = sum_i\(X_i - overline(X)\)^2\/\(n - 1\)$. La loi de Student possède $nu = n - 1$ degrés de liberté. Elle est plus étalée que la $cal(N)\(0\,1\)$ et tend vers celle-ci quand $n arrow.r oo$. Chaque queue contient $alpha\/2$.
]

// slides/Module_08/02_moyenne.typ · pages 21–22
#theorem(title: [Intervalle de confiance de Student pour la moyenne], breakable: false)[
  - On cherche $\[C_1\,C_2\]$ telles que $upright(P)\(C_1 lt.eq mu lt.eq C_2\)= 1 - alpha$

  - On sait que $upright(P) #h(-1em) (- t_(alpha\/2\;thin n - 1) lt.eq frac(overline(X) - mu, S\/sqrt(n)) lt.eq t_(alpha\/2\;thin n - 1)) = 1 - alpha$

  - En isolant $mu$ : $ overline(X) - t_(alpha\/2\;thin n - 1) S / sqrt(n) lt.eq mu lt.eq overline(X) + t_(alpha\/2\;thin n - 1) S / sqrt(n) $

  Le quotient suit une loi $t_(n - 1)$. On lit $C_1$ et $C_2$ aux extrémités. L'IC a la même forme que dans le cas 1 : $sigma$ est remplacé par $S$ et $z_(alpha\/2)$ par $t_(alpha\/2\;thin n - 1)$. La marge d'erreur vaut $t_(alpha\/2\;thin n - 1) S\/sqrt(n)$.
]

// slides/Module_08/02_moyenne.typ · pages 23
#example(title: [Diamètre moyen avec variance estimée], breakable: false)[
  Retournons à l'exemple des disques. Supposons que $sigma^2$ n'était pas connue et qu'on l'estime par la variance échantillonnale des 9 diamètres observés, soit $s^2 = 0\,0009 med upright(c m)^2$.

  Donnez un intervalle de confiance à 95 % pour $mu$. Comparez-le avec l'intervalle obtenu en supposant la variance connue.

  *Réponse.* $n - 1 = 8$, $t_(0\,025\;8) = 2\,306$ et $s = sqrt(0\,0009) = 0\,03$. $ 12\,05 plus.minus 2\,306 thin frac(0\,03, 3) = 12\,05 plus.minus 0\,0231 quad arrow.r.double quad\[12\,027 thin\;thin 12\,073\]med upright(c m) . $ L'IC est plus large qu'avec $sigma^2$ connue ($\[12\,030 thin\;thin 12\,070\]$), car $2\,306 > 1\,96$ : le prix à payer pour estimer $sigma$ par $s$.
]

// slides/Module_08/02_moyenne.typ · pages 24–25
=== Moyenne d'une loi inconnue et grand échantillon

- On suppose que $X_1\,dots.h\,X_n$ sont i.i.d. d'une loi inconnue.

- Peut-on construire des intervalles de confiance?

- L'idée : utiliser le #strong[théorème central limite (TCL)] et le fait que pour $n$ grand : $ S^2 tilde.eq sigma^2 quad upright("et") quad overline(X) approx cal(N)\(mu\,S^2\/n\)quad arrow.r.double $

- Si $n$ est grand, on peut construire des intervalles de confiance dont le niveau sera approximativement du niveau désiré.

#remark(title: [Complément])[
Après la flèche, l'annotation complète $frac(overline(X) - mu, S\/sqrt(n)) approx cal(N)\(0\,1\)$, même si les $X_i$ ne sont pas normales. Le seuil indiqué sous « si $n$ est grand » est $n gt.eq 30$.
]

// slides/Module_08/02_moyenne.typ · pages 26
#theorem(title: [Intervalle de confiance asymptotique pour la moyenne], breakable: false)[
  - On cherche $\[C_1\,C_2\]$ telles que $upright(P)\(C_1 lt.eq mu lt.eq C_2\)= 1 - alpha$

  - On sait que $upright(P) #h(-1em) (- z_(alpha\/2) lt.eq frac(overline(X) - mu, S\/sqrt(n)) lt.eq z_(alpha\/2)) approx 1 - alpha$

  - On déduit que $upright(P) #h(-1em) (overline(X) - z_(alpha\/2) S / sqrt(n) lt.eq mu lt.eq overline(X) + z_(alpha\/2) S / sqrt(n)) approx 1 - alpha$

  L'approximation est attribuée au TCL. La marge d'erreur est $z_(alpha\/2) S\/sqrt(n)$. Niveau approximativement $1 - alpha$ (TCL, $n gt.eq 30$); $S$ remplace $sigma$ inconnue.
]

// slides/Module_08/02_moyenne.typ · pages 27
#example(title: [Salaire moyen des diplômés], breakable: false)[
  Pour estimer le salaire moyen annuel de jeunes diplômés dans un certain domaine, on a prélevé un échantillon de taille $n = 100$ et obtenu $macron(x) = 34 thin 224$ \$ et $s = 4 thin 668$ \$.

  Donnez un intervalle de confiance de niveau 90 % pour le salaire moyen annuel des jeunes diplômés dans ce domaine.

  *Réponse.* $1 - alpha = 0\,90$, $alpha\/2 = 0\,05$, $z_(0\,05) = 1\,645$, $sqrt(n) = 10$. $ 34 thin 224 plus.minus 1\,645 thin frac(4 thin 668, 10) = 34 thin 224 plus.minus 767\,9 quad arrow.r.double quad\[33 thin 456\,1 thin\;thin 34 thin 991\,9\]tilde.eq\[33 thin 456 thin\;thin 34 thin 992\]med upright("$") . $ Niveau approximatif de 90 % : le TCL est utilisé pour les salaires de loi inconnue avec $n = 100 gt.eq 30$.
]

// slides/Module_08/02_moyenne.typ · pages 28
#property(title: [Erreur-type et marge d'erreur], breakable: false)[
  Les trois intervalles de confiance pour $mu$ sont symétriques : $ overline(X) & quad plus.minus quad upright("marge d’erreur")\
  overline(X) & quad plus.minus quad upright("quantile") times upright("erreur-type") $

  Longueur de l'intervalle $= 2 times$ marge d'erreur

  La symétrie est autour de $overline(X)$. Le quantile est $z_(alpha\/2)$ ou $t_(alpha\/2\;thin n - 1)$. L'annotation donne « erreur-type = écart-type de $overline(X)$ », puis $sigma\/sqrt(n)$ (cas 1) ou $S\/sqrt(n)$ (cas 2 et 3). Pour les disques de frein, $2 times 0\,0196 = 0\,0392$ cm.
]

// slides/Module_08/02_moyenne.typ · pages 29
#block(breakable: false)[
  *Quiz sur les facteurs qui influencent la marge d'erreur*

  + Si la dispersion des mesures augmente, la marge d'erreur augmente-t-elle?

    *Réponse.* Oui. À taille fixée, l'erreur-type $sigma/sqrt(n)$ augmente
    avec $sigma$.

  + Si la taille de l'échantillon augmente, la marge d'erreur augmente-t-elle?

    *Réponse.* Non. À dispersion fixée, le facteur $1/sqrt(n)$ diminue.

  + Si le niveau de confiance augmente, la marge d'erreur augmente-t-elle?

    *Réponse.* Oui. Avec la loi normale, les valeurs critiques sont
    environ 1,645, 1,96 et 2,576 pour les niveaux 90 %, 95 % et 99 %.
]

== Intervalle de confiance pour une proportion

// slides/Module_08/03_proportion_variance.typ · pages 31
#definition(title: [Estimateur de la proportion et loi approchée], breakable: false)[
  - On suppose que $X_1\,dots.h\,X_n$ i.i.d. loi $upright(B e r n o u l l i)\(p\)$, où $p$ est inconnue et où $n gt.eq 30$.

  - L'estimateur ponctuel pour $p$ est $hat(p) = 1 / n sum_(i = 1)^n X_i$

  - Par le TCL, nous savons que $hat(p) approx cal(N) #h(-1em) (p \, frac(p\(1 - p\), n))$ et donc $ frac(hat(p) - p, sqrt(frac(p\(1 - p\), n))) approx cal(N)\(0\,1\) $

  Ainsi, $ upright(P) #h(-1em) (- z_(alpha\/2) lt.eq frac(hat(p) - p, sqrt(frac(p\(1 - p\), n))) lt.eq z_(alpha\/2)) approx 1 - alpha $

  $X_i = 0$ ou $1$. $sum_i X_i tilde.op upright(B i n)\(n\,p\)$. $ upright(E)\[hat(p)\]= 1 / n sum_i upright(E)\[X_i\]= n p\/n = p\,#h(2em) upright(V)\[hat(p)\]= 1 / n^2 sum_i upright(V)\[X_i\]= p\(1 - p\)\/n . $ Les symboles d'approximation dans les deux lois et dans la probabilité sont entourés.
]

// slides/Module_08/03_proportion_variance.typ · pages 32–34
#theorem(title: [Intervalle asymptotique pour une proportion], breakable: false)[
  On en déduit donc l'intervalle de confiance de niveau approximatif $\(1 - alpha\)$ : $ upright(P) #h(-1em) (hat(p) - z_(alpha\/2) sqrt(frac(p\(1 - p\), n)) lt.eq p lt.eq hat(p) + z_(alpha\/2) sqrt(frac(p\(1 - p\), n))) approx 1 - alpha $ Mais il y a un problème.

  Le paramètre $p$ inconnu apparaît aussi dans la marge d'erreur! On le remplace par $hat(p)$ (par le TCL, l'approximation reste valide) : $ hat(p) - z_(alpha\/2) sqrt(frac(hat(p)\(1 - hat(p)\), n)) lt.eq p lt.eq hat(p) + z_(alpha\/2) sqrt(frac(hat(p)\(1 - hat(p)\), n)) $

  Dans le premier encadrement, $C_1$ et $C_2$ dépendent de $p$, qui est inconnu. La marge d'erreur finale est $z_(alpha\/2) sqrt(frac(hat(p)\(1 - hat(p)\), n))$\; le niveau indiqué est approximativement $1 - alpha$.
]

#example(title: [Estimer une proportion à partir d'un comptage])[
  Une caractéristique est observée 32 fois sur 50 observations indépendantes.
  Quel intervalle de confiance approché à 95 % obtient-on pour sa proportion?

  *Réponse.* La proportion observée est $hat(p) = 32/50 = 0\,64$ et la marge
  est $1\,96 sqrt(frac(0\,64 times 0\,36, 50)) approx 0\,133$.
  L'intervalle de Wald est donc approximativement $[0\,507; 0\,773]$.
]

== Intervalles de confiance pour la variance

// slides/Module_08/03_proportion_variance.typ · pages 36
#property(title: [Quantité pivotale pour la variance])[
  - On suppose que $X_1\,dots.h\,X_n$ i.i.d. loi $cal(N)\(mu\,sigma^2\)$, où $mu$ et $sigma^2$ sont inconnues.

  - On sait que $U = frac(\(n - 1\)S^2, sigma^2) tilde.op chi_(n - 1)^2$

  - Soit $chi_(alpha\/2\;thin n - 1)^2$, la valeur telle que $upright(P)\(U > chi_(alpha\/2\;thin n - 1)^2\)= alpha\/2$. Ainsi,

  #illustration(image("../slides/Module_08/figures/densite-khi.png"), w: 70%, h: 118pt)  $upright(P)\(chi_(1 - alpha\/2\;thin n - 1)^2 lt.eq U lt.eq chi_(alpha\/2\;thin n - 1)^2\)= 1 - alpha$.

  $S^2 = sum_i\(X_i - overline(X)\)^2\/\(n - 1\)$ et $nu = n - 1$. $U gt.eq 0$. La loi est asymétrique; les deux queues ont chacune une aire de $alpha\/2$ et les deux seuils sont distincts.
]

// slides/Module_08/03_proportion_variance.typ · pages 37–38
#theorem(title: [Intervalle exact pour la variance d'une loi normale], breakable: false)[
  - On cherche $\[C_1\,C_2\]$ telles que $upright(P)\(C_1 lt.eq sigma^2 lt.eq C_2\)= 1 - alpha$

  - On sait que $upright(P) #h(-1em) (chi_(1 - alpha\/2\;thin n - 1)^2 lt.eq frac(\(n - 1\)S^2, sigma^2) lt.eq chi_(alpha\/2\;thin n - 1)^2) = 1 - alpha$

  - En isolant $sigma^2$ (l'inégalité s'inverse) : $ frac(\(n - 1\)S^2, chi_(alpha\/2\;thin n - 1)^2) lt.eq sigma^2 lt.eq frac(\(n - 1\)S^2, chi_(1 - alpha\/2\;thin n - 1)^2) $

  Le quotient suit une loi $chi_(n - 1)^2$. Inverser change le sens des inégalités, comme dans $3 < 4 arrow.r.double 1\/3 > 1\/4$ : $ 1 / chi_(1 - alpha\/2\;thin n - 1)^2 gt.eq frac(sigma^2, \(n - 1\)S^2) gt.eq 1 / chi_(alpha\/2\;thin n - 1)^2 . $ Multiplier par $\(n - 1\)S^2 > 0$ pour retrouver les bornes $C_1\,C_2$. L'intervalle n'est pas symétrique autour de $S^2$.
]

// slides/Module_08/03_proportion_variance.typ · pages 39
#property(title: [Passage de la variance à l'écart-type], breakable: false)[
  $upright(P)\(C_1 lt.eq sigma^2 lt.eq C_2\)= 1 - alpha$

  est équivalent à

  $upright(P) #h(-1em) (sqrt(C_1) lt.eq sqrt(sigma^2) lt.eq sqrt(C_2)) = 1 - alpha$.

  Pour avoir un IC$\(sigma\)$, on prend la racine carrée des bornes d'IC$\(sigma^2\)$.

  La racine carrée est croissante : l'ordre des inégalités est conservé. Ainsi $upright(I C)\(sigma\)=\[sqrt(C_1) thin\;thin sqrt(C_2)\]$.
]

// slides/Module_08/03_proportion_variance.typ · pages 40
// slides/Module_08/03_proportion_variance.typ · pages 41
#example(title: [Variabilité du diamètre des disques de frein], breakable: true)[
  Sur 25 disques, la variance échantillonnale du diamètre vaut
  $0\,015 med upright("cm")^2$. Les diamètres sont indépendants et de
  même loi normale.

  + Quel est l'intervalle de confiance à 95 % pour la variance $sigma^2$?

    *Réponse.* À 24 degrés de liberté, les quantiles de droite du khi-carré
    sont 39,364 pour la probabilité 0,025 et 12,401 pour 0,975. Les deux
    bornes sont donc
    $
    [frac(24 times 0\,015, 39\,364); frac(24 times 0\,015, 12\,401)]
    approx [0\,0091; 0\,0290] med upright("cm")^2.
    $

  + Quel intervalle en déduit-on pour l'écart-type $sigma$?

    *Réponse.* Les racines carrées des bornes donnent
    $[0\,096; 0\,170] med upright("cm")$ après arrondi.

  #align(center)[#illustration(image("../slides/Module_08/figures/figure-03.svg"), w: 83%, h: 145pt)]
]

// slides/Module_08/04_reponses.typ · pages 46
#text(size: 10pt)[
  Le support d'origine a été rédigé avec Beamer et une classe fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900. Les graphiques proviennent de ces mêmes diapositives.
]
