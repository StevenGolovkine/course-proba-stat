#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Contenu repris des diapositives et de leurs notes pédagogiques.
// Source : slides/Module_04/cours.typ ; apparitions intermédiaires regroupées.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Quelques lois de probabilité continues et théorème central limite <chap-lois-continues>

== Loi uniforme

// slides/Module_04/01_uniforme_exponentielle.typ · pages 3
#definition(title: [Loi uniforme et densité], breakable: false)[
  Il s'agit de la loi d'une variable aléatoire

  - qui peut prendre toutes les valeurs possibles dans un intervalle $\[a\,b\]$\;

  - dont tous les intervalles de même longueur sont équiprobables.

   $ f\(x\)= cases(delim: "{", frac(1, b - a)\, & a lt.eq x lt.eq b, 0\, & upright("sinon.")) $ $ upright(E)\(X\)= frac(a + b, 2) #h(2em) #h(2em) upright(V)\(X\)= frac(\(b - a\)^2, 12) $

  $X tilde.op U\(a\,b\)$ avec $b > a$. Le croquis représente un rectangle de hauteur $1\/\(b - a\)$ sur $\[a\,b\]$.
]

// slides/Module_04/01_uniforme_exponentielle.typ · pages 4
#property(title: [Espérance et variance de la loi uniforme], breakable: false)[
  Montrez les résultats pour $upright(E)\(X\)$ et $upright(V)\(X\)$.

  $ upright(E)\[X\]= integral_(- oo)^(+ oo) x f\(x\)thin d x = frac(1, b - a) [x^2 / 2]_a^b = frac(\(b - a\)\(b + a\), 2\(b - a\)) = frac(a + b, 2) . $ La densité est nulle hors de $\[a\,b\]$. Pour $upright(V)\[X\]= upright(E)\[X^2\]- upright(E)\[X\]^2$, $ upright(E)\[X^2\]= frac(1, b - a) [x^3 / 3]_a^b = frac(\(b - a\)\(a^2 + a b + b^2\), 3\(b - a\)) = frac(a^2 + a b + b^2, 3) . $

  // slides/Module_04/01_uniforme_exponentielle.typ · pages 5

  $ upright(V)\[X\] & = upright(E)\[X^2\]- upright(E)\[X\]^2= frac(a^2 + a b + b^2, 3) - (frac(a + b, 2))^2\
   & = frac(4 a^2 + 4 a b + 4 b^2 - 3 a^2 - 6 a b - 3 b^2, 12)\
   & = frac(a^2 - 2 a b + b^2, 12) = #box(stroke: black, inset: 3pt, [$ frac(\(b - a\)^2, 12) $]) . $ #strong[Rappel :] $\(a + b\)^2= a^2 + 2 a b + b^2$   $b^3 - a^3 =\(b - a\)\(a^2 + a b + b^2\)$.
]

// slides/Module_04/01_uniforme_exponentielle.typ · pages 6
#property(title: [Répartition de la loi uniforme], breakable: false)[
  $ F\(x\) & = integral_(- oo)^x f\(s\)thin d s\
   & = cases(delim: "{", integral_(- oo)^x 0 thin d s\, & x < a, integral_(- oo)^a 0 thin d s + integral_a^x frac(1, b - a) thin d s\, & a lt.eq x < b, integral_(- oo)^a 0 thin d s + integral_a^b frac(1, b - a) thin d s + integral_b^x 0 thin d s\, & x gt.eq b .)\
   & = cases(delim: "{", 0\, & x < a, frac(x - a, b - a)\, & a lt.eq x < b, 1\, & x gt.eq b .) $

  Pour $a lt.eq x lt.eq b$, $upright(P)\(X lt.eq x\)= F\(x\)=\(x - a\)\/\(b - a\)$ est l'aire du rectangle vert. Le rectangle de droite représente $upright(P)\(X > x\)=\(b - x\)\/\(b - a\)$.
]

// slides/Module_04/01_uniforme_exponentielle.typ · pages 7
#example(title: [Puissance demandée à un processeur], breakable: false)[
  La puissance $X$ demandée lors d'une tâche est uniformément répartie
  entre 1,5 et 2 unités de puissance.

  + Quelle est la probabilité de dépasser 1,8 unité?

    *Réponse.* Le rapport des longueurs vaut
    $frac(2-1\,8, 2-1\,5) = 0\,4$.

  + Quelle est la puissance moyenne demandée?

    *Réponse.* C'est le milieu de l'intervalle, soit $(1\,5 + 2)/2 = 1\,75$
    unité.
]

== Loi exponentielle

// slides/Module_04/01_uniforme_exponentielle.typ · pages 9
#definition(title: [Loi exponentielle et taux], breakable: false)[
  Il s'agit d'une loi liée à la loi de Poisson.

  - Soit $Y$, le nombre d'événements dans un intervalle de temps de longueur $t$. Quand on dit que les événements surviennent selon un processus de Poisson, on suppose que $Y tilde.op upright(P o i s s o n)\(lambda t\)$.

  - Soit $X$, le #strong[temps] qui s'écoule entre deux événements.

  Alors on peut montrer que $X$ suit une #strong[loi exponentielle de taux $lambda$], dont la densité est donnée par $ f\(x\)= cases(delim: "{", lambda e^(- lambda x)\, & x > 0, 0\, & upright("sinon.")) $

  $X tilde.op upright(E x p)\(lambda\)$. « Temps avant le prochain événement ». $lambda$ est le taux, soit le nombre moyen d'événements par unité de temps.
]

// slides/Module_04/01_uniforme_exponentielle.typ · pages 10
#property(title: [Moments et répartition de la loi exponentielle], breakable: true)[
  $ upright(E)\(X\) & = integral_(- oo)^oo x f\(x\)thin d x\
   & = integral_(- oo)^0 x 0 thin d x + integral_0^oo x lambda e^(- lambda x) thin d x\
  upright("(posons ") y = lambda x upright(")") #h(2em) & = 0 + 1 / lambda integral_(0 times lambda)^(oo times lambda) y e^(- y) thin d y\
  upright("(int. par parties)") #h(2em) & = 1 / lambda {[- y e^(- y)]_0^oo + integral_0^oo e^(- y) thin d y}\
   & = 1 / lambda $

  $d y = lambda thin d x$. À l'avant-dernière ligne, l'annotation donne $lambda^(- 1)\(0 + 1\)$.

  // slides/Module_04/01_uniforme_exponentielle.typ · pages 11

  Pour la variance : $ upright(E)\(X^2\) & = integral_(- oo)^oo x^2 f\(x\)thin d x\
   & = integral_(- oo)^0 x^2 0 thin d x + integral_0^oo x^2 lambda e^(- lambda x) thin d x\
  upright("(par parties 2 fois)") #h(2em) & = 2 / lambda^2\
  arrow.r.double med upright(V)\(X\) & = 2 / lambda^2 - (1 / lambda)^2 = 1 / lambda^2 $

  Rappel : $upright(V)\(X\)= upright(E)\(X^2\)- upright(E)\(X\)^2$.

  // slides/Module_04/01_uniforme_exponentielle.typ · pages 12

  La fonction de répartition : $ F\(x\) & = integral_(- oo)^x f\(s\)thin d s\
   & = cases(delim: "{", integral_(- oo)^x 0 thin d s\, & x < 0, integral_(- oo)^0 0 thin d s + integral_0^x lambda e^(- lambda s) thin d s\, & x gt.eq 0 .)\
   & = cases(delim: "{", 0\, & x < 0, 1 - e^(- lambda x)\, & x gt.eq 0 .) $

  Pour $x gt.eq 0$, $upright(P)\(X > x\)= e^(- lambda x)$.
]

// slides/Module_04/01_uniforme_exponentielle.typ · pages 13
#grid(columns: (1fr, 1fr), gutter: 0.8em,
  [#align(center)[#illustration(image("../slides/Module_04/figures/exponentielle_densite.svg"), w: 100%, h: 230pt)]],
  [#align(center)[#illustration(image("../slides/Module_04/figures/exponentielle_repartition.svg"), w: 100%, h: 230pt)]],
)

// slides/Module_04/01_uniforme_exponentielle.typ · pages 14
#example(title: [Temps d'attente et nombre de bateaux], breakable: false)[
  Les passages de bateaux suivent un processus de Poisson, avec un temps
  moyen d'attente de trois heures. Le taux est donc $lambda=1/3$ par heure.

  + Quelle est la probabilité d'attendre plus de six heures?

    *Réponse.* Le temps $X$ jusqu'au prochain passage suit une loi
    exponentielle. Ainsi $prob(X>6)=e^(-6/3)=e^(-2) approx 0\,1353$.

  + Quelle est la probabilité de compter quatre passages en quinze heures?

    *Réponse.* Le nombre de passages suit une loi de Poisson de moyenne
    $15 lambda=5$. La probabilité vaut $e^(-5) 5^4/4! approx 0\,1755$.
]

// slides/Module_04/01_uniforme_exponentielle.typ · pages 15
#theorem(title: [Absence de mémoire de la loi exponentielle], breakable: false)[
  La loi exponentielle est #strong[la seule loi continue sans mémoire] : $ upright(P)\(X > x + s divides X > s\) & = frac(upright(P)\(X > x + s upright(" et ") X > s\), upright(P)\(X > s\))\
   & = frac(upright(P)\(X > x + s\), upright(P)\(X > s\)) = frac(1 - F_X\(x + s\), 1 - F_X\(s\))\
   & = frac(1 - { 1 - exp\(- lambda { x + s }\)}, 1 - { 1 - exp\(- lambda s\)}) = frac(exp\(- lambda { x + s }\), exp\(- lambda s\))\
   & = e^(- lambda x - lambda s -\(- lambda s\)) = e^(- lambda x)\
   & = 1 -\(1 - e^(- lambda x)\)= upright(P)\(X > x\) $

  Exemple : $upright(P)\(X > 10 divides X > 6\)= upright(P)\(X > 4\)$. On « oublie » le temps déjà écoulé.
]

// slides/Module_04/01_uniforme_exponentielle.typ · pages 16
#example(title: [Durée de vie résiduelle d'une ampoule], breakable: false)[
  La loi exponentielle est souvent utilisée pour modéliser la durée de vie des ampoules électriques. On vous dit que la durée de vie d'une certaine ampoule suit une loi exponentielle de moyenne 1000 heures. On vous dit que cette ampoule fonctionne toujours après 500 heures. Quelle est la probabilité qu'elle survivra au moins 1000 autres heures?

  *Réponse.*

  $X$ est la durée de vie de l'ampoule en heures. $X tilde.op upright(E x p)\(1\/1000\)$. $ upright(P)\(X gt.eq 1500 divides X gt.eq 500\) & = upright(P)\(X gt.eq 1000\)quad upright("(sans mémoire)")\
   & = 1 - F\(1000\)= 1 -\(1 - e^(- 1000\/1000)\)= e^(- 1) tilde.eq 0\,3679 . $
]

== Loi Gamma

// slides/Module_04/02_gamma_weibull.typ · pages 18
#definition(title: [Loi Gamma pour une somme de temps d'attente], breakable: false)[
  Considérons $Y_1\,dots.h\,Y_n$ des variables aléatoires indépendantes et identiquement distribuées (i.i.d.), telles que $Y_i tilde.op exp\(lambda\)$, $forall i = 1\,dots.h\,n$. Alors, $ X = sum_(i = 1)^n Y_i tilde.op upright(G a m m a)\(n\,lambda\). $ #strong[Fonction de densité :] Si $X tilde.op upright(G a m m a)\(n\,lambda\)$, où $n > 0$ et $lambda > 0$, $ f_X\(x\)= cases(delim: "{", frac(lambda, Gamma\(n\))\(lambda x\)^(\(n - 1\))e^(- lambda x)\, & x > 0, 0\, & upright("sinon.")) $ $Gamma\(r\)$ est une fonction un peu complexe en général, mais pour un entier $n$ on a $Gamma\(n\)=\(n - 1\)!$

  #strong[Fonction de répartition :] N'a pas de forme explicite.

  $X$ représente le temps avant le $n$-ième événement. Un trait violet traverse le passage sur la densité et la fonction Gamma.
]

// slides/Module_04/02_gamma_weibull.typ · pages 19
#align(center)[#illustration(image("../slides/Module_04/figures/gamma_densite.svg"), w: 70%, h: 205pt)]

\*notez que le $r$ sur le graphique représente le $n$ dans la fonction de densité présentée plus haut

// slides/Module_04/02_gamma_weibull.typ · pages 20
#property(title: [Espérance et variance de la loi Gamma], breakable: false)[
  $ upright(E)\(X\)= upright(E)\(Y_1 + dots.h.c + Y_n\)= sum_(i = 1)^n upright(E)\(Y_i\)= sum_(i = 1)^n 1\/lambda = n\/lambda $ #strong[Variance :] $ upright(V)\(X\) & = upright(V)\(Y_1 + dots.h.c + Y_n\)\
   & = sum_(i = 1)^n upright(V)\(Y_i\)+ 2 sum #h(-1em) sum_(i < j) upright(C o v)\(Y_i\,Y_j\)\
   & = sum_(i = 1)^n 1\/lambda^2 + 2 sum #h(-1em) sum_(i < j) 0 = n / lambda^2 $

  Les covariances sont nulles car les $Y_i$ sont indépendantes.
]

// slides/Module_04/02_gamma_weibull.typ · pages 21
#theorem(title: [Comptages et temps d'attente d'un processus de Poisson], breakable: true)[
  Si les événements surviennent selon un processus de Poisson de taux $lambda$, alors on a que

  - le nombre d'événements dans tout intervalle de longueur $t$ est une v.a. suivant une loi de Poisson de moyenne $lambda t$\;

  - le temps qui s'écoule entre deux événements (ou avant le prochain événement à partir d'un instant fixé) est une v.a. de loi exponentielle de paramètre $lambda$ et donc de moyenne $1\/lambda$\;

  - le temps d'attente avant le $n$-ième événement à partir d'un instant fixé est une v.a. qui suit une loi $upright(G a m m a)\(n\,lambda\)$.

  $lambda$ est un taux pour une unité de temps et $lambda t = mu$. Le temps d'attente avant le $n$-ième événement est la somme de $n$ temps d'attente exponentiels indépendants.

  // slides/Module_04/02_gamma_weibull.typ · pages 22

  Événements qui se produisent selon un processus de Poisson de taux $lambda$ par unité de temps.

  #align(center)[#illustration(image("../slides/Module_04/figures/figure-01.svg"), w: 95%, h: 260pt)]

  Les croix rouges représentent les événements. L'accolade supérieure compte les événements sur cinq unités de temps. Les deux intervalles inférieurs représentent respectivement l'attente du prochain événement et celle du cinquième événement à partir du repère choisi.
]

// slides/Module_04/02_gamma_weibull.typ · pages 23
#example(title: [Temps d'attente et comptage pour la découverte de mots de passe], breakable: false)[
  Les temps que prend un hacker pour craquer des mots de passe peuvent être vus comme des v.a. indépendantes de loi exponentielle de moyenne 15 minutes. Quelles sont la distribution (loi), la moyenne et la variance du temps qu'il prendra pour craquer les trois mots de passe qui protègent un certain site?

  *Réponse.*

  $Y$ est le temps pour un mot de passe, $Y tilde.op upright(E x p)\(1\/15\)$. $X$ est le temps total, en minutes. $ X = Y_1 + Y_2 + Y_3 tilde.op upright(G a m m a)\(3\,1\/15\). $ $ upright(E)\[X\]= frac(3, 1\/15) = 45 med upright(m i n)\,#h(2em) upright(V)\[X\]= frac(3, \(1\/15\)^2) = 675 med upright(m i n)^2 . $ Les variances s'additionnent par indépendance.

  // slides/Module_04/02_gamma_weibull.typ · pages 24

  Si ce hacker a 20 minutes à sa disposition, quelle est la probabilité qu'il craquera 2 mots de passe?

  *Réponse.* $W$ compte les mots de passe craqués en 20 minutes. $W tilde.op upright(P o i s s o n)\(mu\)$ avec $mu = lambda t =\(1\/15\)times 20 = 4\/3$. L'annotation insiste sur le fait qu'on compte des événements. $ upright(P)\(W = 2\)= frac(\(4\/3\)^2e^(- 4\/3), 2 !) = 8 / 9 e^(- 4\/3) tilde.eq 0\,2343 . $
]

== Loi de Weibull

// slides/Module_04/02_gamma_weibull.typ · pages 26
#definition(title: [Loi de Weibull et paramètres], breakable: false)[
  La loi de Weibull modélise des durées de vie. Pour $beta > 1$, le taux de panne augmente avec l'âge. Pour $beta < 1$, il diminue. Il est constant si $beta = 1$.

  Le taux de cette augmentation peut être contrôlé par un des paramètres de la loi (paramètre de forme).

  // slides/Module_04/02_gamma_weibull.typ · pages 27

  Si $X$ suit une loi de $upright(W e i b u l l)\(delta\,beta\,gamma\)$ alors $ f\(x\)= cases(delim: "{", beta / delta (frac(x - gamma, delta))^(beta - 1) exp #h(-1em) {- (frac(x - gamma, delta))^beta}\, & x > gamma, 0\, & upright("sinon.")) $ Le paramètre de forme $beta$ et l'échelle $delta$ sont strictement positifs. $gamma$ est le seuil de la durée de vie.

  Si $gamma = 0$ et $beta = 1$, on retrouve la loi exponentielle de moyenne $delta$!
]

// slides/Module_04/02_gamma_weibull.typ · pages 28
#property(title: [Répartition de la loi de Weibull], breakable: false)[
  En posant $u = {\(s - gamma\)\/delta }^beta$ dans $integral_(- oo)^x f\(s\)thin d s$, on trouve $ F\(x\)= cases(delim: "{", 0\, & x < gamma, 1 - exp #h(-1em) {- (frac(x - gamma, delta))^beta}\, & x gt.eq gamma .) $ L'espérance et la variance de la loi de Weibull ont des formes un peu compliquées et ne sont pas à l'étude.
]

// slides/Module_04/02_gamma_weibull.typ · pages 29
// slides/Module_04/02_gamma_weibull.typ · pages 30
#example(title: [Durée de vie et coût de garantie des panneaux], breakable: false)[
  La durée de vie $X$ d'un panneau, en années, suit une loi de Weibull de
  paramètres $delta = 20$, $beta = 2$ et $gamma = 0$. La garantie dure cinq ans.

  + Quelle est la probabilité qu'un panneau tombe en panne pendant la garantie?

    *Réponse.* $prob(X < 5) = F(5) = 1 - e^(-(5/20)^2) approx 0\,0606$.

  + Si le fabricant vend 500 panneaux et qu'un remplacement coûte 1 000 \$,
    quel est le coût espéré de la garantie?

    *Réponse.* En moyenne, $500 F(5)$ panneaux seront remplacés. Le coût
    espéré est donc $500 times 1000 times F(5)$, soit environ 30 293 \$.
]

// slides/Module_04/02_gamma_weibull.typ · pages 31
// slides/Module_04/02_gamma_weibull.typ · pages 32
#example(title: [Durée de vie et médiane d'un lecteur de musique], breakable: false)[
  La durée de vie $X$ du lecteur suit une loi de Weibull avec $beta = 3$,
  $delta = 4$ ans et $gamma = 0$. Sa fonction de survie est
  $prob(X >= x) = e^(-(x/4)^3)$ pour $x >= 0$.

  + Quelle est la probabilité qu'un lecteur neuf dure au moins trois ans?

    *Réponse.* $prob(X >= 3) = e^(-(3/4)^3) approx 0\,6558$.

  + Quelle est la probabilité qu'un lecteur âgé de deux ans dure encore trois ans?

    *Réponse.* Il faut survivre au moins jusqu'à cinq ans. La probabilité
    conditionnelle est $frac(e^(-(5/4)^3), e^(-(2/4)^3)) approx 0\,1607$.

  + Quelle est la durée de vie médiane?

    *Réponse.* On résout $F(m) = 1/2$. On obtient
    $m = 4 (ln(2))^(1/3) approx 3\,54$ ans.
]

== Loi normale

// slides/Module_04/03_normale.typ · pages 34
La loi normale est probablement la loi de probabilité la plus utilisée dans les applications de la statistique. Quelques raisons de sa popularité :

- modélise bien la distribution de beaucoup de variables d'intérêt

- approxime la loi de plusieurs variables aléatoires de nature complexe (théorème central limite)

- mène à des résultats analytiques dans plusieurs problèmes d'inférence statistique

// slides/Module_04/03_normale.typ · pages 35
#definition(title: [Loi normale et paramètres], breakable: false)[
  La loi normale est définie par son espérance et sa variance.

  Si $X$ suit une loi normale d'espérance $mu$ et de variance $sigma^2$, dénoté $X tilde.op cal(N)\(mu\,sigma^2\)$ alors $ f\(x\)= 1 / sqrt(2 pi sigma^2) e^(- 1 / 2 (frac(x - mu, sigma))^2)\,quad - oo < x < oo . $ Comme le nom des paramètres l'indique, on a alors $ upright(E)\(X\)= mu #h(2em) upright(V)\(X\)= sigma^2 $

  $X tilde.op cal(N)\(4\,36\)= cal(N)\(4\,6^2\)$ donne $mu = 4$ et $sigma = 6$. Le deuxième paramètre est la variance.
]

// slides/Module_04/03_normale.typ · pages 36
#property(title: [Symétrie et forme de la loi normale])[
  #align(center)[#illustration(image("../slides/Module_04/figures/normale_densite.svg"), w: 100%, h: 361pt)]

  Pour $X tilde.op cal(N)\(0\,1\)$, $f\(- 2\)= f\(2\)$ et $upright(P)\(X < - 2\)= upright(P)\(X > 2\)$. La médiane est $mu$ : 50% de chaque côté, $upright(P)\(X < mu\)= 1\/2 = upright(P)\(X > mu\)$.

  // slides/Module_04/03_normale.typ · pages 37

  - $f\(x\)gt.eq 0$ pour tout $x in bb(R)$

  - $lim_(x arrow.r - oo) f\(x\)= 0$ et $lim_(x arrow.r oo) f\(x\)= 0$

  - $f\(mu - x\)= f\(mu + x\)$ pour tout $x in bb(R)$, donc cette densité est symétrique autour de $mu$

  - $f\(x\)$ atteint son unique maximum en $x = mu$

  - $f\(x\)$ a deux points d'inflexion, un en $mu - sigma$ et un en $mu + sigma$ (la deuxième dérivée est nulle)

  Sur la courbe dessinée, le maximum est indiqué en $mu$ et deux points orange repèrent les points d'inflexion en $mu - sigma$ et $mu + sigma$.
]

// slides/Module_04/03_normale.typ · pages 38
Rappel : Si $X tilde.op cal(N)\(mu\,sigma^2\)$ alors $ f\(x\)= 1 / sqrt(2 pi sigma^2) e^(- 1 / 2 (frac(x - mu, sigma))^2)\,quad - oo < x < oo . $ Donc, $ F\(x\)= integral_(- oo)^x 1 / sqrt(2 pi sigma^2) e^(- 1 / 2 (frac(t - mu, sigma))^2) thin d t $ Il n'y a pas de solution analytique à cette intégrale. On doit obtenir ces valeurs à l'aide de logiciels, comme R ou d'une table.

#remark(title: [Complément])[
$upright(P)\(X lt.eq x\)= F\(x\)$. Interprétation : « pas de primitive $arrow.r.double$ table de la $cal(N)\(0\,1\)$ ».
]

// slides/Module_04/03_normale.typ · pages 39
#definition(title: [Loi normale centrée réduite et fonction de répartition], breakable: false)[
  La loi $cal(N)\(0\,1\)$ est appelée #strong[loi normale standard] ou encore #strong[loi normale centrée réduite]. Cette loi est très importante, et mérite donc une notation spéciale :

  Si $Z tilde.op cal(N)\(0\,1\)$ alors on dénote

  - $phi.alt\(z\)$ la densité de $Z$ \ $phi.alt\(z\)=\(2 pi\)^(- 1\/2)e^(- z^2\/2)$

  - $Phi\(z\)$ la fonction de répartition de $Z$

  $Phi\(z\)$ n'a toujours pas de forme analytique, mais les livres de statistiques ont une table des valeurs de $Phi\(z\)$.

  La densité est symétrique autour de zéro. La fonction de répartition est $Phi\(z\)= F\(z\)= upright(P)\(Z lt.eq z\)$.
]

// slides/Module_04/03_normale.typ · pages 40
#example(title: [Lire une probabilité dans la table normale], breakable: true)[
  #align(center)[#illustration(image("../slides/Module_04/figures/table_normale_extrait.svg"), w: 100%, h: 361pt)]

  Comment lire dans la table la probabilité que $Z <= 1\,28$?

  *Réponse.* Pour $1\,28 = 1\,2 + 0\,08$, la ligne $1\,2$ et la colonne $0\,08$ donnent $upright(P)\(Z lt.eq 1\,28\)= Phi\(1\,28\)= 0\,89973$. La seconde lecture encadre $upright(P)\(Z lt.eq 0\,936\)$ entre $0\,82381$ et $0\,82639$.
]

// slides/Module_04/03_normale.typ · pages 41
// slides/Module_04/03_normale.typ · pages 42
// slides/Module_04/03_normale.typ · pages 43
#example(title: [Probabilités d'intervalle et de dépassement])[
  Soit $X$ une variable normale centrée réduite de fonction de répartition
  $Phi$. Par symétrie, $Phi(-a) = 1 - Phi(a)$.

  + Quelle est la probabilité que $X < 1\,15$?

    *Réponse.* $Phi(1\,15) = 0\,87493$.

  + Quelle est la probabilité que $X > 1\,15$?

    *Réponse.* $1 - Phi(1\,15) = 0\,12507$.

  + Quelle est la probabilité que $0\,4 < X < 2\,12$?

    *Réponse.* $Phi(2\,12) - Phi(0\,4) = 0\,98300 - 0\,65542 = 0\,32758$.

  + Quelle est la probabilité que $X < -1\,4$?

    *Réponse.* $1 - Phi(1\,4) = 0\,08076$.

  + Quelle est la probabilité que $-1\,3 < X < 1\,98$?

    *Réponse.* $Phi(1\,98) - (1 - Phi(1\,3)) = 0\,87935$.

  + Quelle est la probabilité que $abs(X) < 2$?

    *Réponse.* $prob(-2 < X < 2) = 2 Phi(2) - 1 approx 0\,9545$.
]

// slides/Module_04/03_normale.typ · pages 44
#example(title: [Lecture inverse de la table normale], breakable: false)[
  + Pour $X tilde.op cal(N)(0,1)$, quelle valeur de $c$ vérifie
    $prob(X < c) = 0\,78$?

    *Réponse.* $Phi(0\,77) = 0\,77935$ et $Phi(0\,78) = 0\,78230$.
    Au centième, on lit $c approx 0\,77$.

  + Quelle valeur vérifie $prob(X > c) = 0\,943$?

    *Réponse.* Par symétrie, $Phi(-c) = 0\,943$. Comme
    $Phi(1\,58) = 0\,94295$, on obtient $c approx -1\,58$.
]

// slides/Module_04/03_normale.typ · pages 45
=== Standardisation et calculs de probabilités

Si $X tilde.op cal(N)\(mu\,sigma^2\)$, et qu'on veut calculer des probabilités pour $X$, on peut utiliser la table pour la loi normale standard grâce au processus de #strong[standardisation] : $ F_X\(x\)= upright(P)\(X lt.eq x\) & = integral_(- oo)^x 1 / sqrt(2 pi sigma^2) e^(- 1 / 2\(frac(t - mu, sigma)\)^2) thin d t\
 & = integral_(- oo)^(\(x - mu\)\/sigma) 1 / sqrt(2 pi) e^(- 1 / 2 z^2) thin d z\
 & = Phi (frac(x - mu, sigma)) . $ Pour calculer la valeur de la fonction de répartition en $x$ pour une $cal(N)\(mu\,sigma^2\)$, on peut simplement calculer la fonction de répartition de la loi normale standard en $frac(x - mu, sigma)$, par exemple à l'aide de la table.

#remark(title: [Complément])[
$z =\(t - mu\)\/sigma$ et $d t = sigma thin d z$. La dernière ligne représente $upright(P) { Z lt.eq\(x - mu\)\/sigma }$.
]

// slides/Module_04/03_normale.typ · pages 46
#theorem(title: [Standardisation d'une variable normale], breakable: false)[
  Un raisonnement similaire permet de montrer que si $ X tilde.op cal(N)\(mu\,sigma^2\) $ alors $ Z = frac(\(X - mu\), sigma) tilde.op cal(N)\(0\,1\). $ #strong[$arrow.r.double$ Seule une table de la loi normale standard est requise!]

  $upright(E)\[X\]= mu$, $upright(V)\[X\]= sigma^2$. On divise par l'écart-type : $ frac(X - upright(E)\[X\], sqrt(upright(V)\[X\])) tilde.op cal(N)\(0\,1\). $ Exemple : si $X tilde.op cal(N)\(5\,16\)$ alors $Z =\(X - 5\)\/4 tilde.op cal(N)\(0\,1\)$.

  // slides/Module_04/03_normale.typ · pages 47

  Supposons que $X tilde.op cal(N)\(mu\,sigma^2\)$ et que l'on cherche $upright(P)\(a < X lt.eq b\)$. Alors si $Z =\(X - mu\)\/sigma$, on a que $Z tilde.op cal(N)\(0\,1\)$. Donc $ upright(P)\(a < X lt.eq b\) & = upright(P) (frac(a - mu, sigma) < frac(X - mu, sigma) lt.eq frac(b - mu, sigma))\
   & = upright(P) (frac(a - mu, sigma) < Z lt.eq frac(b - mu, sigma))\
   & = Phi (frac(b - mu, sigma)) - Phi (frac(a - mu, sigma)) . $
]

// slides/Module_04/03_normale.typ · pages 48
Les problèmes impliquant des calculs de probabilités pour la loi normale se résolvent donc en deux étapes :

+ standardiser la v.a. d'intérêt pour obtenir des probabilités impliquant la $cal(N)\(0\,1\)$\;

+ aller chercher les valeurs de $Phi\(dot.op\)$ dans une table

Comme la densité $cal(N)\(0\,1\)$ est symétrique autour de 0, $ Phi\(- x\)= 1 - Phi\(x\)quad upright("pour tout ") x in bb(R) . $ Les livres donnent donc généralement les valeurs de $Phi\(x\)$ pour $x > 0$.

#remark(title: [Complément])[
Les deux queues de la courbe, à gauche de $- x$ et à droite de $x$, sont hachurées de la même couleur.
]

// slides/Module_04/03_normale.typ · pages 49
// slides/Module_04/03_normale.typ · pages 50
#example(title: [Probabilités et quantiles pour la masse des camions])[
  La masse $X$ d'un camion, en tonnes, suit une loi normale de moyenne 50
  et d'écart-type 10. Posons $Z = (X-50)/10$.

  + Quelle est la probabilité qu'un camion pèse plus de 70 tonnes?

    *Réponse.* $prob(Z > 2) = 1 - Phi(2) approx 0\,0228$.

  + Quelle proportion des camions pèse entre 40 et 60 tonnes?

    *Réponse.* $prob(-1 < Z < 1) = 2 Phi(1) - 1 approx 0\,6827$.

  + Quelle masse dépasse celle de 97,5 % des camions?

    *Réponse.* Le quantile normal vaut $1\,96$, donc la masse est
    $50 + 1\,96 times 10 = 69\,6$ tonnes.

  + Quelle masse est dépassée par 97,5 % des camions?

    *Réponse.* Par symétrie, le quantile normal correspondant vaut $-1\,96$.
    La masse est $50 - 1\,96 times 10 = 30\,4$ tonnes.
]

// slides/Module_04/03_normale.typ · pages 51
#theorem(title: [Combinaisons linéaires de variables normales indépendantes], breakable: false)[
  #strong[Une combinaison linéaire de variables aléatoires normales est aussi une variable aléatoire normale], peu importe si les v.a. sont indépendantes ou pas --- à condition qu'elles soient #strong[conjointement normales] (et pas seulement normales chacune de leur côté).

  On peut calculer sa moyenne et sa variance avec les formules vues précédemment pour les combinaisons linéaires de variables aléatoires.

  Par exemple, si $X_1\,X_2\,dots.h\,X_n$ sont des v.a. #strong[indépendantes] et que $X_i tilde.op cal(N)\(mu_i\,sigma_i^2\)$ pour $i = 1\,dots.h\,n$, alors $ Y = X_1 + X_2 + dots.h.c + X_n tilde.op cal(N) #h(-1em) (sum_(i = 1)^n mu_i \, sum_(i = 1)^n sigma_i^2) $ et $ W = a_1 X_1 + dots.h.c + a_n X_n tilde.op cal(N) #h(-1em) (sum_(i = 1)^n a_i mu_i \, sum_(i = 1)^n a_i^2 sigma_i^2) . $

  Annotations en vert : $upright(E)\[a_i X_i\]= a_i mu_i$ et $upright(V)\[a_i X_i\]= a_i^2 sigma_i^2$.
]

// slides/Module_04/03_normale.typ · pages 52
#example(title: [Rendement d'un portefeuille], breakable: true)[
  Le portefeuille d'actions de votre firme est constitué à 20% d'actions de ABC, 30% d'actions de EFG et 50% d'actions de WXY. On vous dit que les rendements des trois titres sont des v.a. normales indépendantes de variance 0,09 et de moyenne 0,12 pour ABC, 0,15 pour EFG et 0,18 pour WXY. Quelle est la probabilité que le rendement global de ce portefeuille excède 0,17?

  *Réponse.* \(Note : Le rendement global du portefeuille est la combinaison linéaire des rendements des actions individuelles dont les poids sont les proportions de chaque action dans le portefeuille.)

  $A tilde.op cal(N)\(0\,12\;0\,09\)$, $E tilde.op cal(N)\(0\,15\;0\,09\)$ et $W tilde.op cal(N)\(0\,18\;0\,09\)$. $ R & = 0\,2 A + 0\,3 E + 0\,5 W\,\
  upright(E)\[R\] & = 0\,2\(0\,12\)+ 0\,3\(0\,15\)+ 0\,5\(0\,18\)= 0\,159\,\
  upright(V)\[R\] & = 0\,2^2\(0\,09\)+ 0\,3^2\(0\,09\)+ 0\,5^2\(0\,09\)= 0\,0342 . $ Pas de covariance par indépendance. $R tilde.op cal(N)\(0\,159\;0\,0342\)$.

  // slides/Module_04/03_normale.typ · pages 53

  $ R tilde.op cal(N)\(0\,159 thin\;sigma^2 = 0\,0342\) $ $ upright(P)\(R > 0\,17\) & = upright(P) (frac(R - 0\,159, sqrt(0\,0342)) > frac(0\,17 - 0\,159, sqrt(0\,0342)))\
   & = upright(P)\(Z > 0\,0595\)tilde.eq upright(P)\(Z > 0\,06\)\
   & = 1 - Phi\(0\,06\)= 1 - 0\,52392\
   & = 0\,47608 tilde.eq #box(stroke: black, inset: 3pt, [$ 0\,476 $]) . $ Table : on arrondit $z$ à 2 décimales.
]

// slides/Module_04/04_tcl_approximation.typ · pages 54
#theorem(title: [Théorème central limite])[
Soit $X_1, X_2, dots.h$ une suite de variables indépendantes et de même loi, de moyenne $mu$ et de variance $0 < sigma^2 < oo$. La somme centrée et réduite $(sum_(i=1)^n X_i - n mu)/(sigma sqrt(n))$ converge en loi vers $cal(N)(0,1)$.

Alors si $n$ est assez grand (généralement $n gt.eq 30$), $ Y & = X_1 + dots.h + X_n med approx med cal(N)\(n mu\,n sigma^2\)\
overline(X) & = frac(X_1 + dots.h + X_n, n) med approx med cal(N) (mu \, sigma^2 / n) . $

Nous appelons ce théorème, le #emph[théorème central limite] (TCL).

Le seuil $n gt.eq 30$ est indicatif : la vitesse de convergence dépend en réalité de l'asymétrie de la distribution sous-jacente (une loi très asymétrique peut nécessiter un $n$ plus grand).
] <theorem-module-04-48>

#remark(title: [Complément])[
« Quelconque » est souligné et annoté « pas nécessairement normale ». Le signe $approx$ se lit « suit approximativement ».
]

// slides/Module_04/04_tcl_approximation.typ · pages 55
#block(breakable: false)[
  *Quiz sur les tirages dans des urnes*

  On tire au hasard une boule dans une urne contenant trois boules
  numérotées 1, 2 et 3.

  + Le premier graphique donne-t-il la loi de la valeur tirée?

    #illustration(image("../slides/Module_04/figures/urne_1.png"), w: 55%, h: 120pt)

    *Réponse.* Oui. Chaque boule, donc chaque valeur, a une probabilité de $1/3$.

  + On remet la boule dans l'urne, puis on tire de nouveau au hasard. Le
    second graphique donne-t-il la loi de la somme des deux valeurs?

    #illustration(image("../slides/Module_04/figures/urne_2.png"), w: 55%, h: 120pt)

    *Réponse.* Non. Les neuf couples sont équiprobables. Les sommes
    $2, 3, 4, 5, 6$ ont respectivement $1, 2, 3, 2, 1$ couples favorables,
    ce qui donne les probabilités $1/9, 2/9, 3/9, 2/9, 1/9$.
]

// slides/Module_04/04_tcl_approximation.typ · pages 56
#example(title: [Demande totale en électricité de cent usines], breakable: false)[
  Supposons que les demandes quotidiennes en électricité de 100 usines peuvent être vues comme des v.a. indépendantes de moyenne 10 kWh et d'écart-type 5 kWh. Quelle est la probabilité approximative que la demande quotidienne totale en électricité de ces 100 usines excède la capacité de 1100 kWh du réseau qui les alimente?

  *Réponse.*

  $X_i$ : demande de l'usine $i$ en kWh, de loi inconnue, avec $upright(E)\[X_i\]= 10$ et $upright(V)\[X_i\]= 5^2 = 25$. Le manuscrit relève $n = 100 gt.eq 30$. $ Y = X_1 + dots.h.c + X_100 approx cal(N)\(100 times 10 thin\;100 times 25\)= cal(N)\(1000 thin\;2500\). $ $ upright(P)\(Y > 1100\)approx upright(P) (frac(Y - 1000, sqrt(2500)) > frac(1100 - 1000, 50)) . $

  // slides/Module_04/04_tcl_approximation.typ · pages 57

  $  & = upright(P)\(Z > 2\)= 1 - Phi\(2\)\
   & = 1 - 0\,97725 = #box(stroke: black, inset: 3pt, [$ 0\,02275 $]) $ où $Z tilde.op cal(N)\(0\,1\)$.

  Approximation car TCL (loi des $X_i$ inconnue, mais $n = 100 gt.eq 30$).
]

== Application : approximation de la loi binomiale par la loi normale

// slides/Module_04/04_tcl_approximation.typ · pages 59
#property(title: [Approximation normale d'une loi binomiale], breakable: false)[
  Une v.a. binomiale peut être écrite comme une somme de v.a. indépendantes :

  On peut donc approximer sa distribution par une loi normale, pourvu que $n$ soit assez grand (par exemple, $n p gt.eq 5$ et $n\(1 - p\)gt.eq 5$) :

  $X tilde.op upright(B i n)\(n\,p\)$ et $X = Y_1 + dots.h.c + Y_n$ où les $Y_i tilde.op upright(B e r n o u l l i)\(p\)$ sont indépendantes. $upright(E)\[Y_i\]= p$ et $upright(V)\[Y_i\]= p\(1 - p\)$.

  Ainsi $upright(E)\[X\]= n p$ et $upright(V)\[X\]= n p\(1 - p\)$. Par le TCL, $ X approx cal(N) #scale(x: 120%, y: 120%)[\(] n p thin\;n p\(1 - p\)#scale(x: 120%, y: 120%)[\)] . $
]

// slides/Module_04/04_tcl_approximation.typ · pages 60
// slides/Module_04/04_tcl_approximation.typ · pages 61
#example(title: [Nombre d'erreurs à un examen], breakable: false)[
  Sur chacun de 100 calculs indépendants, un étudiant risque de se
  tromper avec une probabilité de 10 %. Le nombre $X$ d'erreurs suit donc
  une loi binomiale de moyenne 10 et de variance 9.

  + Quelle approximation obtient-on pour la probabilité de faire plus de
    cinq erreurs en utilisant la normale sans correction?

    *Réponse.* Avec $Y tilde.op cal(N)(10;9)$,
    $prob(X>5) approx prob(Y>5) = Phi(5/3) approx 0\,9522$.
    La probabilité binomiale exacte est environ 0,9424.

  + Quelle est la probabilité de faire exactement cinq erreurs?

    *Réponse.* La loi binomiale donne
    $binom(100,5) (0\,1)^5 (0\,9)^95 approx 0\,0339$.
    La normale donne une aire nulle sur un point. En utilisant la bande
    $[4\,5; 5\,5]$, on obtient
    $Phi(-1\,5)-Phi(-11/6) approx 0\,0334$.
]

// slides/Module_04/04_tcl_approximation.typ · pages 62
#property(title: [Correction de continuité], breakable: false)[
  Si la variable entière $X$ est approchée par une variable normale $Y$,
  on représente chaque entier $a$ par la bande de largeur 1 centrée en $a$.

  $
  prob(X = a) &approx prob(a - 0\,5 <= Y <= a + 0\,5), \
  prob(X <= a) &approx prob(Y <= a + 0\,5), \
  prob(X < a) &approx prob(Y <= a - 0\,5), \
  prob(X >= a) &approx prob(Y >= a - 0\,5), \
  prob(X > a) &approx prob(Y >= a + 0\,5).
  $
]

// slides/Module_04/04_tcl_approximation.typ · pages 63
#example(title: [Recalcul avec correction de continuité], breakable: false)[
  Reprenons le nombre $X$ d'erreurs sur 100 calculs. Quelle
  approximation de $prob(X>5)$ donne la correction de continuité?

  *Réponse.* L'événement $X>5$ commence à l'entier 6. On approche
  sa probabilité par l'aire au-dessus de 5,5 sous $cal(N)(10;9)$.
  $
  prob(X>5) approx prob(Z > frac(5\,5-10, 3))
  = Phi(1\,5) approx 0\,9332.
  $
  La probabilité binomiale exacte vaut environ 0,9424.
]

// slides/Module_04/05_reponses.typ · pages 68
#text(size: 10pt)[
  Le support d'origine a été rédigé avec Beamer et une classe fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Anne-Sophie Charest pour le cours STT-1000 ainsi que celles créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900. Les graphiques proviennent de ces mêmes diapositives.
]
