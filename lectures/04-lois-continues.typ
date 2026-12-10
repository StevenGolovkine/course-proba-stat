#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": fit-table, fit-equation

// Contenu repris des diapositives de slides/Module_04/cours.typ.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Lois de probabilité continues <chap-lois-continues>

== Introduction

Les lois de ce chapitre décrivent des mesures, comme une masse ou une
puissance, ainsi que des durées d'attente ou de fonctionnement.
Pour une variable à densité, la probabilité d'un intervalle est l'aire
sous la densité sur cet intervalle. La fonction de répartition
$F_X\(x\) = prob(X lt.eq x)$ permet d'obtenir cette probabilité
par différence.

On choisit la loi d'après ce que représente la variable et les
hypothèses du problème. Les lois exponentielle et gamma prolongent
l'étude du processus de Poisson amorcée au chapitre précédent.
La loi normale intervient à la fois comme modèle de mesures et comme
approximation de sommes et de moyennes.

== Loi uniforme

Imaginons que l'on choisisse un point au hasard sur le segment
$[a,b]$. Sa position $X$ peut prendre toute valeur de l'intervalle.
Le choix est uniforme lorsque deux sous-intervalles de même longueur
ont la même probabilité de contenir $X$, quelle que soit leur position
sur le segment. Par exemple, sur $[1,3]$, les intervalles $[1,1.5]$
et $[2,2.5]$ sont équiprobables, car chacun a une longueur de $0.5$.

// slides/Module_04/01_uniforme_exponentielle.typ · page 3
#definition(title: [Loi uniforme sur un intervalle])[
  Soient $a < b$. Une variable $X$ suit la *loi uniforme* sur
  $[a, b]$, notée $X tilde.op U\(a, b\)$, si sa densité est
  $
    f_X\(x\) = cases(
      1/(b-a) & "si " a lt.eq x lt.eq b,
      0 & "sinon",
    ).
  $
]

La densité forme un rectangle de base $b-a$, de hauteur $1/(b-a)$
et d'aire $1$. Pour $a lt.eq u lt.eq v lt.eq b$, l'aire sous la densité
entre $u$ et $v$ donne
$ prob(u lt.eq X lt.eq v) = frac(v-u, b-a). $

// slides/Module_04/01_uniforme_exponentielle.typ · page 6
#block(breakable: true)[
  #property(title: [Fonction de répartition de la loi uniforme])[
    Si $X tilde.op U\(a, b\)$, alors
    $
      F_X\(x\) = cases(
        0 & "si " x < a,
        (x-a)/(b-a) & "si " a lt.eq x < b,
        1 & "si " x gt.eq b,
      ).
    $
  ]

  #proof[
    Pour $a lt.eq x < b$, la région à gauche de $x$ a pour aire
    $(x-a)/(b-a)$. Pour $x<a$, cette aire vaut $0$, et pour
    $x gt.eq b$, elle vaut $1$.
  ]
]

#figure(
  image(
    "../figures/chapitre-04/densite-repartition-loi-uniforme.svg",
    width: 410pt,
    alt: "Pour la loi uniforme sur [1, 3], la densité est constante entre 1 et 3. Au même endroit, la fonction de répartition passe linéairement de 0 à 1.",
  ),
  caption: [
    Loi uniforme sur $[1,3]$. Entre les bornes, la densité vaut
    $1/2$ et la répartition croît linéairement de $0$ à $1$.
  ],
)

// slides/Module_04/01_uniforme_exponentielle.typ · pages 4–5
#block(breakable: true)[
  #property(title: [Espérance et variance de la loi uniforme])[
    Si $X tilde.op U\(a, b\)$, alors
    $ expect(X) = frac(a+b, 2), quad Var(X) = frac((b-a)^2, 12). $
  ]

  #proof[
    En intégrant sur $[a,b]$, on trouve
    $
      expect(X) &= frac(1, b-a) integral_a^b x dif x
        = frac(b^2-a^2, 2(b-a)) = frac(a+b, 2), \
      expect(X^2) &= frac(1, b-a) integral_a^b x^2 dif x
        = frac(b^3-a^3, 3(b-a)) = frac(a^2+a b+b^2, 3).
    $
    On soustrait le carré de l'espérance au moment d'ordre deux.
    $
      Var(X) = frac(a^2+a b+b^2, 3) - frac((a+b)^2, 4)
        = frac((b-a)^2, 12).
    $
  ]
]

// slides/Module_04/01_uniforme_exponentielle.typ · page 7
#example(title: [Puissance demandée à un processeur], breakable: true)[
  La puissance $X$ demandée lors d'une tâche, en unités de puissance,
  suit une loi uniforme sur $[1.5,2]$.

  + Quelle est la probabilité de dépasser $1.8$ unité?

    *Réponse.* On divise la longueur de $[1.8,2]$ par celle de
    $[1.5,2]$. On obtient $prob(X>1.8) = frac(2-1.8, 2-1.5) = 0.4$.

  + Quelle est la puissance moyenne demandée?

    *Réponse.* L'espérance se trouve au milieu de l'intervalle.
    Elle vaut $(1.5+2)/2 = 1.75$ unité.
]

== Loi exponentielle

Supposons que les passages de bateaux suivent un processus de
Poisson homogène, à raison de $lambda$ passages en moyenne par
unité de temps. À partir d'un instant fixé, on peut compter les
passages pendant une durée $t$ ou mesurer le temps d'attente
jusqu'au prochain bateau. Le nombre de passages
$N(t)$ suit une loi de Poisson de paramètre $lambda t$.
Le temps d'attente $T$ dépasse $t$ exactement lorsque l'on compte
zéro passage pendant cette durée. Pour $t gt.eq 0$, on a
$ prob(T>t) = prob(N(t)=0) = e^(-lambda t). $
C'est la probabilité de survie de la loi exponentielle de taux
$lambda$, dont l'attente moyenne est $1/lambda$.

// slides/Module_04/01_uniforme_exponentielle.typ · pages 9 et 12
#definition(title: [Loi exponentielle])[
  Soit $lambda > 0$. Une variable $X$ suit la *loi exponentielle*
  de taux $lambda$, notée $X tilde.op "Exp"\(lambda\)$, si sa densité est
  $
    f_X\(x\) = cases(
      lambda e^(-lambda x) & "si " x gt.eq 0,
      0 & "si " x < 0,
    ).
  $
]

Pour $lambda>0$, la fonction $f_X$ est non négative et nulle pour $x<0$. Son intégrale sur $[0,+oo[$ vaut
$
  integral_0^oo lambda e^(-lambda x) dif x
    = lim_(b arrow.r oo) [-e^(-lambda x)]_0^b
    = lim_(b arrow.r oo) (1-e^(-lambda b)) = 1.
$

Pour $0 lt.eq u < v$, on intègre la densité entre les deux seuils.
$
  prob(u<X<v) = integral_u^v lambda e^(-lambda x) dif x
    = e^(-lambda u)-e^(-lambda v).
$
Si $u<0<v$, l'intégrale commence à $0$ et donne $1-e^(-lambda v)$.
Si $u<v lt.eq 0$, la probabilité est nulle.

#block(breakable: true)[
  #property(title: [Répartition et survie de la loi exponentielle])[
    Si $X tilde.op "Exp"\(lambda\)$, alors
    $
      F_X\(x\) = cases(
        0 & "si " x < 0,
        1-e^(-lambda x) & "si " x gt.eq 0,
      )
      quad "et" quad prob(X>x) = e^(-lambda x) quad "pour " x gt.eq 0.
    $
  ]

  #proof[
    Pour $x gt.eq 0$, la fonction de répartition donne l'aire sous
    la densité de $0$ à $x$. Le calcul précédent donne
    $F_X\(x\) = 1-e^(-lambda x)$. Cette aire est nulle pour $x lt.eq 0$.
    La probabilité de survie $prob(X>x)$ vaut $1-F_X\(x\)$.
  ]
]

// slides/Module_04/01_uniforme_exponentielle.typ · page 13
#figure(
  image(
    "../figures/chapitre-04/densite-repartition-loi-exponentielle.svg",
    width: 410pt,
    alt: "Densités et fonctions de répartition exponentielles pour les taux 0.5, 1 et 1.5. La fonction de répartition de taux 1.5 atteint le plus vite les niveaux proches de 1.",
  ),
  caption: [
    Lois exponentielles de taux $0.5$, $1$ et $1.5$. Un taux plus
    élevé donne pour chaque $x>0$ une probabilité $prob(X lt.eq x)$
    plus grande et une attente moyenne plus courte.
  ],
)

// slides/Module_04/01_uniforme_exponentielle.typ · pages 10–11
#block(breakable: true)[
  #property(title: [Espérance et variance de la loi exponentielle])[
    Si $X tilde.op "Exp"\(lambda\)$, alors
    $ expect(X) = 1/lambda, quad Var(X) = 1/lambda^2. $
  ]

  #proof[
    Une intégration par parties, avec $u=x$ puis avec $u=x^2$,
    donne les deux moments. Les termes de bord s'annulent
    car l'exponentielle décroît plus rapidement que les
    puissances de $x$ ne croissent.
    $
      expect(X) &= integral_0^oo x lambda e^(-lambda x) dif x
        = integral_0^oo e^(-lambda x) dif x = 1/lambda, \
      expect(X^2) &= integral_0^oo x^2 lambda e^(-lambda x) dif x
        = 2/lambda expect(X) = 2/lambda^2.
    $
    Ainsi, $Var(X) = 2/lambda^2 - (1/lambda)^2 = 1/lambda^2$.
  ]
]

// slides/Module_04/01_uniforme_exponentielle.typ · page 14
#example(title: [Temps d'attente et nombre de bateaux], breakable: true)[
  Les passages de bateaux suivent un processus de Poisson homogène.
  À partir d'un instant fixé, l'attente moyenne jusqu'au prochain
  bateau est de trois heures. Le taux vaut donc $lambda = 1/3$
  par heure.

  + Quelle est la probabilité d'attendre plus de six heures?

    *Réponse.* Le temps d'attente $T$ suit la loi $"Exp"\(1/3\)$.
    Ainsi, 
    $ prob(T>6) = 1 - prob(T<=6) = 1 - (1 - e^(-2)) = e^(-2) approx 0.1353. $

  + Quelle est la probabilité de compter exactement quatre passages
    en quinze heures?

    *Réponse.* Le nombre de passages $N(15)$ suit une loi de
    Poisson de paramètre $15/3=5$ :
    $ prob(N(15)=4) = frac(e^(-5) 5^4, 4!) approx 0.1755. $
]

// slides/Module_04/01_uniforme_exponentielle.typ · page 15
#block(breakable: true)[
  #theorem(title: [Absence de mémoire de la loi exponentielle])[
    Si $X tilde.op "Exp"\(lambda\)$, alors, pour $s,t gt.eq 0$,
    $ prob(X>s+t mid(|) X>s) = prob(X>t). $
    Réciproquement, une variable à densité à valeurs positives qui
    satisfait cette identité dès que $prob(X>s)>0$ suit une loi exponentielle.
  ]

  #proof[
    L'événement $X>s+t$ est inclus dans $X>s$. On utilise la
    probabilité conditionnelle et la fonction de survie.
    $
      prob(X>s+t mid(|) X>s) = frac(prob(X>s+t), prob(X>s))
        = frac(e^(-lambda(s+t)), e^(-lambda s)) = e^(-lambda t) = prob(X>t).
    $

    Réciproquement, la fonction de survie $S(t)=prob(X>t)$ est
    continue, vaut $1$ en $0$ et tend vers $0$. L'identité donne
    $S(s+t)=S(s)S(t)$, y compris lorsque $S(s)=0$ puisque $S$ est
    décroissante. Pour tout $t>0$, on a $S(t)=S(t/n)^n>0$ pour $n$
    assez grand, par continuité en $0$.

    La fonction $g(t)=-ln(S(t))$ est donc continue et additive.
    En posant $lambda=g(1)$, l'additivité donne $g(t)=lambda t$
    pour les rationnels non négatifs, puis pour tout $t gt.eq 0$
    par continuité. Comme $S(t)$ tend vers $0$, $lambda > 0$ et
    $S(t)=e^(-lambda t)$.
  ]
]

Sachant que l'attente a déjà dépassé $s$, le temps restant $X-s$
suit donc la même loi exponentielle que le temps d'attente initial.

// slides/Module_04/01_uniforme_exponentielle.typ · page 16
#example(title: [Durée de vie résiduelle d'une ampoule])[
  La durée de vie $X$ d'une ampoule suit une loi exponentielle
  de moyenne $1000$ heures. L'ampoule fonctionne toujours après
  $500$ heures. Quelle est la probabilité qu'elle fonctionne encore
  pendant au moins $1000$ heures supplémentaires?

  *Réponse.* Le taux vaut $1/1000$ par heure. Par absence de mémoire
  et parce que les probabilités en un point sont nulles,
  $
    prob(X gt.eq 1500 mid(|) X>500) = prob(X gt.eq 1000)
      = e^(-1000/1000) approx 0.3679.
  $
]

== Loi gamma

Reprenons les passages de bateaux qui suivent un processus de Poisson
homogène de taux $lambda$. Pour attendre le $n$-ième bateau, on
additionne l'attente du premier passage et les $n-1$ délais entre
passages successifs. Ces $n$ durées sont indépendantes et suivent
toutes une loi exponentielle de taux $lambda$. Leur somme suit une
loi gamma de forme $n$ et de taux $lambda$. La fonction gamma permet
de définir cette loi pour tout paramètre de forme positif.

// slides/Module_04/02_gamma_weibull.typ · page 18
#definition(title: [Fonction gamma])[
  Pour tout réel $s > 0$, la *fonction gamma* est définie par
  $ Gamma\(s\) = integral_0^oo u^(s-1) e^(-u) dif u. $
]

#block(breakable: true)[
  #property(title: [Relation de récurrence de la fonction gamma])[
    Pour tout réel $s>0$,
    $ Gamma\(s+1\) = s Gamma\(s\). $
  ]

  #proof[
    Fixons $s>0$ et $0<epsilon<R$.
    En intégrant par parties sur $[epsilon,R]$, on obtient
    $
      integral_epsilon^R u^s e^(-u) dif u
        = [-u^s e^(-u)]_epsilon^R
        + s integral_epsilon^R u^(s-1) e^(-u) dif u.
    $
    Le terme $u^s e^(-u)$ tend vers $0$ en $0$ puisque $s>0$.
    Il tend aussi vers $0$ à l'infini, car $s ln(u)-u$ tend
    vers $-oo$. En faisant tendre $epsilon$ vers $0$ et $R$
    vers l'infini, on obtient $Gamma\(s+1\) = s Gamma\(s\)$.
  ]
]

#block(breakable: true)[
  #property(title: [Valeurs entières de la fonction gamma])[
    Pour tout entier $n gt.eq 1$,
    $ Gamma\(n\) = (n-1)!. $
  ]

  #proof[
    Pour $n=1$, on a
    $ Gamma\(1\) = integral_0^oo e^(-u) dif u = [-e^(-u)]_0^oo = 1 = 0!. $
    Si $Gamma\(n\)=(n-1)!$ pour un entier $n gt.eq 1$, la relation de
    récurrence donne
    $ Gamma\(n+1\) = n Gamma\(n\) = n(n-1)! = n!. $
    La formule est donc vérifiée pour tout entier $n gt.eq 1$
    par récurrence.
  ]
]

#definition(title: [Loi gamma])[
  Soient $alpha > 0$ et $lambda > 0$. Une variable $X$ suit une
  *loi gamma* de forme $alpha$ et de taux $lambda$, notée
  $X tilde.op "Gamma"\(alpha,lambda\)$, si sa densité est
  $
    f_X\(x\) = cases(
      frac(lambda^alpha, Gamma\(alpha\)) x^(alpha-1) e^(-lambda x) & "si " x>0,
      0 & "sinon",
    ).
  $
]

Le facteur $lambda^alpha/Gamma\(alpha\)$ donne une aire totale
de $1$. En posant $u=lambda x$, on obtient
$
  integral_0^oo f_X\(x\) dif x
    = frac(1, Gamma\(alpha\)) integral_0^oo u^(alpha-1) e^(-u) dif u
    = 1.
$

Pour $u<v$, la probabilité $prob(u<X<v)$ est nulle si $v lt.eq 0$.
Si $v>0$, on pose $a=max(u,0)$, car la densité est nulle à gauche
de $0$. On obtient
$
  prob(u<X<v) = F_X\(v\)-F_X\(u\)
    = frac(lambda^alpha, Gamma\(alpha\))
      integral_a^v t^(alpha-1) e^(-lambda t) dif t.
$
Cette intégrale peut se calculer numériquement. Lorsque $alpha=n$ est
un entier positif, on peut aussi utiliser la formule de survie donnée
plus loin pour l'attente du $n$-ième événement. Pour $v>0$,
$
  prob(u<X<v) = prob(X>a) - prob(X>v)
    = e^(-lambda a) sum_(k=0)^(n-1) frac((lambda a)^k,k!)
      - e^(-lambda v) sum_(k=0)^(n-1) frac((lambda v)^k,k!).
$
Le terme de rang $0$ dans chaque somme vaut $1$, y compris si $a=0$.

// slides/Module_04/02_gamma_weibull.typ · page 19
#figure(
  image(
    "../figures/chapitre-04/densite-repartition-loi-gamma.svg",
    width: 410pt,
    alt: "Densités et répartitions gamma de taux 1 et de formes 1, 2 et 3. La répartition de forme 3 atteint un même niveau plus à droite que celle de forme 1.",
  ),
  caption: [
    Lois gamma de taux $lambda=1$. Quand la forme $alpha$ augmente,
    il faut un seuil $x$ plus grand pour atteindre le même niveau
    de répartition.
  ],
)

// slides/Module_04/02_gamma_weibull.typ · page 20
#block(breakable: true)[
  #property(title: [Espérance et variance de la loi gamma])[
    Si $X tilde.op "Gamma"\(alpha,lambda\)$, alors
    $ expect(X) = alpha/lambda, quad Var(X) = alpha/lambda^2. $
  ]

  #proof[
    Pour $j=1,2$, le changement de variable $u=lambda x$ dans
    l'intégrale de $x^j f_X\(x\)$ donne
    $ expect(X^j) = frac(Gamma\(alpha+j\), lambda^j Gamma\(alpha\)). $
    La relation $Gamma\(alpha+1\)=alpha Gamma\(alpha\)$ donne donc
    $expect(X)=alpha/lambda$ et $expect(X^2)=alpha(alpha+1)/lambda^2$.
    En retranchant $(alpha/lambda)^2$, on obtient $Var(X)=alpha/lambda^2$.
  ]
]

#block(breakable: true)[
  #theorem(title: [Somme de temps d'attente exponentiels])[
    Si $Y_1, dots.h, Y_n$ sont indépendantes et suivent toutes
    la loi $"Exp"\(lambda\)$, alors
    $ Y_1 + dots.h.c + Y_n tilde.op "Gamma"\(n,lambda\). $
  ]

  #proof[
    Pour $n=1$, la densité gamma est exponentielle. Si la somme
    des $n$ premiers temps suit la loi $"Gamma"\(n,lambda\)$, la
    densité de la somme après ajout de $Y_(n+1)$ s'obtient en
    intégrant le produit des deux densités sur les partages possibles
    de la durée totale $x>0$.
    $
      integral_0^x frac(lambda^n t^(n-1) e^(-lambda t), (n-1)!)
        lambda e^(-lambda(x-t)) dif t
      = frac(lambda^(n+1) e^(-lambda x), (n-1)!) frac(x^n, n)
      = frac(lambda^(n+1) x^n e^(-lambda x), n!).
    $
    C'est la densité gamma de forme $n+1$ et de taux $lambda$.
  ]
]

// slides/Module_04/02_gamma_weibull.typ · page 21
#block(breakable: true)[
  #property(title: [Attente du $n$-ième événement])[
    Pour un processus de Poisson homogène de taux $lambda$, on note
    $N(t)$ le nombre d'événements observés jusqu'à $t$ et $T_n$
    l'instant du $n$-ième événement. Pour $t gt.eq 0$,
    $
      prob(T_n>t) = prob(N(t)<n)
        = e^(-lambda t) sum_(k=0)^(n-1) frac((lambda t)^k, k!).
    $
    Ainsi, $T_n tilde.op "Gamma"\(n,lambda\)$.
  ]

  #proof[
    Le $n$-ième événement survient après $t$ exactement quand le
    comptage à l'instant $t$ est inférieur à $n$. On somme donc
    les masses de la loi $"Poisson"\(lambda t\)$ de $0$ à $n-1$.
    La dérivée de $1-prob(T_n>t)$, pour $t>0$, vaut
    $lambda^n t^(n-1) e^(-lambda t)/(n-1)!$, la densité cherchée.
  ]
]

// slides/Module_04/02_gamma_weibull.typ · page 22
#figure(
  image(
    "../figures/chapitre-04/chronologie-processus-poisson.svg",
    width: 410pt,
    alt: "Sur la même chronologie, trois segments partent de zéro et aboutissent à l'instant 5, au premier événement et au cinquième. Quatre événements se produisent avant l'instant 5 et le cinquième arrive après.",
  ),
  caption: [
    Les trois segments repèrent les durées $5$, $T_1$ et $T_5$.
    Sur cette réalisation, $N(5)=4$ et $T_5>5$.
  ],
)

// slides/Module_04/02_gamma_weibull.typ · pages 23–24
#example(title: [Temps de traitement et nombre de demandes], breakable: true)[
  Un service traite des demandes les unes après les autres, sans
  interruption. Les durées de traitement sont indépendantes et
  suivent une loi exponentielle de moyenne $15$ minutes.

  + Quelle est la loi du temps $T_3$ nécessaire pour traiter trois
    demandes? Que valent son espérance et sa variance?

    *Réponse.* Le taux est $lambda=1/15$ par minute et $T_3$
    est la somme de trois durées indépendantes. Ainsi
    $T_3 tilde.op "Gamma"\(3,1/15\)$, et
    $
      expect(T_3)=3 times 15=45 thin upright("min"),
      quad Var(T_3)=3 times 15^2=675 thin upright("min")^2.
    $

  + Quelle est la probabilité de terminer exactement deux demandes
    dans les vingt premières minutes?

    *Réponse.* Les fins de traitement forment un processus de
    Poisson homogène de taux $1/15$. Le nombre $N(20)$ de
    demandes terminées suit donc une loi de Poisson de paramètre
    $20/15=4/3$ : 
    $
      prob(N(20)=2) = frac((4/3)^2 e^(-4/3), 2!)
        = 8/9 e^(-4/3) approx 0.2343.
    $
]

== Loi de Weibull

Lorsqu'un composant fonctionne encore à un âge donné, son risque de
panne au cours des prochaines heures peut dépendre de cet âge. Par
exemple, un composant peut être plus fragile au début de son
utilisation ou s'user progressivement. La loi de Weibull permet de
modéliser des durées de vie avec un taux de panne qui dépend de l'âge.

// slides/Module_04/02_gamma_weibull.typ · pages 26–27
#definition(title: [Loi de Weibull])[
  La loi de Weibull $"Weibull"\(delta,beta,gamma\)$ est déterminée
  par trois paramètres : 

  - L'*échelle* $delta>0$ s'exprime dans la même unité que $X$.
    À forme et seuil fixés, une échelle plus grande étale la
    distribution. Le rapport $(x-gamma)/delta$ exprime l'écart
    au seuil en unités d'échelle.
  - La *forme* $beta>0$ est sans unité. Elle détermine le comportement
    de la densité près du seuil et sa vitesse de décroissance
    pour les grandes valeurs de $x$.
  - Le *seuil* $gamma in bb(R)$ est la borne inférieure du support.
    Modifier $gamma$ décale la distribution le long de l'axe des valeurs.

  Une variable $X$ suit cette loi si sa densité est
  $
    f_X\(x\) = cases(
      frac(beta, delta) (frac(x-gamma, delta))^(beta-1)
        e^(-(frac(x-gamma, delta))^beta) & "si " x>gamma,
      0 & "sinon",
    ).
  $
]

La fonction $f_X$ est non négative et nulle pour $x lt.eq gamma$.
Sur $x>gamma$, le changement de variable
$z=((x-gamma)/delta)^beta$ donne
$dif z = frac(beta,delta) (frac(x-gamma,delta))^(beta-1) dif x$.
L'intégrale de la densité vaut donc
$
  integral_(-oo)^oo f_X\(x\) dif x
    = integral_gamma^oo f_X\(x\) dif x
    = integral_0^oo e^(-z) dif z
    = [-e^(-z)]_0^oo = 1.
$

Pour $u<v$, la probabilité $prob(u<X<v)$ vaut $0$ si $v lt.eq gamma$.
Si $v>gamma$, on pose $a=max(u,gamma)$ et on utilise le même changement
de variable sur l'intervalle $[a,v]$.
$
  prob(u<X<v) = integral_a^v f_X\(x\) dif x
    = e^(-(frac(a-gamma,delta))^beta) - e^(-(frac(v-gamma,delta))^beta).
$

// slides/Module_04/02_gamma_weibull.typ · page 28
#block(breakable: true)[
  #property(title: [Répartition et survie de la loi de Weibull])[
    Si $X tilde.op "Weibull"\(delta,beta,gamma\)$, alors
    $
      F_X\(x\) = cases(
        0 & "si " x<gamma,
        1-e^(-(frac(x-gamma, delta))^beta) & "si " x gt.eq gamma,
      ).
    $
    Pour $x gt.eq gamma$, la probabilité de survie au-delà de
    $x$ est $S_X\(x\)=1-F_X\(x\)$.
  ]

  #proof[
    Par définition, $F_X\(x\)=integral_(-oo)^x f_X\(t\) dif t$.
    Si $x lt.eq gamma$, la densité est nulle sur tout le domaine
    d'intégration, donc $F_X\(x\)=0$.

    Si $x>gamma$, on intègre la densité à partir du seuil.
    $
      F_X\(x\) = integral_gamma^x frac(beta,delta)
        (frac(t-gamma,delta))^(beta-1)
        e^(-(frac(t-gamma,delta))^beta) dif t.
    $
    On pose $z=((t-gamma)/delta)^beta$. Alors
    $dif z=frac(beta,delta) (frac(t-gamma,delta))^(beta-1) dif t$.
    Quand $t$ tend vers $gamma$ par la droite, $z$ tend vers $0$.
    À la borne $t=x$, on a $z=((x-gamma)/delta)^beta$. Ainsi,
    $
      F_X\(x\) = integral_0^((frac(x-gamma,delta))^beta) e^(-z) dif z
        = [-e^(-z)]_0^((frac(x-gamma,delta))^beta)
        = 1-e^(-(frac(x-gamma,delta))^beta).
    $
    Cette expression vaut aussi $0$ en $x=gamma$.

    Les événements $X>x$ et $X lt.eq x$ sont complémentaires.
    Pour $x gt.eq gamma$, il vient
    $ S_X\(x\) = prob(X>x) = 1-F_X\(x\) = e^(-(frac(x-gamma,delta))^beta). $
  ]
]

#figure(
  image(
    "../figures/chapitre-04/densite-repartition-loi-weibull.svg",
    width: 410pt,
    alt: "Densités et répartitions de Weibull de seuil 0 et d'échelle 1, pour les formes 0.7, 1 et 2. La densité de forme 0.7 monte au-delà du cadre près de 0.",
  ),
  caption: [
    Lois de Weibull de seuil $gamma=0$ et d'échelle $delta=1$.
    Pour $beta=0.7$, la densité tend vers l'infini à droite de $0$.
  ],
)

#block(breakable: false)[
  #property(title: [Espérance et variance de la loi de Weibull])[
    Si $X tilde.op "Weibull"\(delta,beta,gamma\)$, alors
    $
      expect(X) &= gamma + delta Gamma\(1+1/beta\), \
      Var(X) &= delta^2 [Gamma\(1+2/beta\) - (Gamma\(1+1/beta\))^2].
    $
  ]

  #proof[
    On calcule les deux premiers moments de $X-gamma$. Pour $x>gamma$,
    on pose $z=((x-gamma)/delta)^beta$. Alors $x-gamma=delta z^(1/beta)$
    et $f_X\(x\) dif x=e^(-z) dif z$. Pour $r=1,2$, on obtient
    $
      expect((X-gamma)^r)
        &= integral_gamma^oo (x-gamma)^r f_X\(x\) dif x \
        &= delta^r integral_0^oo z^(r/beta) e^(-z) dif z \
        &= delta^r Gamma\(1+r/beta\).
    $
    Pour $r=1$, la linéarité de l'espérance donne
    $ expect(X) = gamma + expect(X-gamma) = gamma + delta Gamma\(1+1/beta\). $
    Comme une translation laisse la variance inchangée, on a
    $
      Var(X) &= expect((X-gamma)^2) - (expect(X-gamma))^2 \
        &= delta^2 [Gamma\(1+2/beta\) - (Gamma\(1+1/beta\))^2].
    $
  ]
]

// slides/Module_04/02_gamma_weibull.typ · pages 29–30
#example(title: [Durée de vie et coût de garantie des panneaux], breakable: true)[
  La durée de vie $X$ d'un panneau, en années, suit une loi de Weibull
  de paramètres $delta=20$, $beta=2$ et $gamma=0$. La garantie
  dure cinq ans.

  + Quelle est la probabilité qu'un panneau tombe en panne pendant
    la garantie?

    *Réponse.* On calcule la fonction de répartition à cinq ans.
    $ prob(X lt.eq 5) = 1-e^(-(5/20)^2) approx 0.0606. $

  + Quel est le coût espéré de la garantie pour $500$ panneaux
    vendus, si chaque remplacement coûte $1 thin 000$ dollars?

    *Réponse.* Chaque panneau a une probabilité $F_X\(5\)$
    d'être remplacé. Par linéarité de l'espérance, on attend
    $500 F_X\(5\)$ remplacements. En gardant la valeur exacte de
    $F_X\(5\)$, le coût moyen vaut
    $ 500 times 1 thin 000 times (1-e^(-(5/20)^2)) approx 30 thin 293#sym.dollar. $
]

// slides/Module_04/02_gamma_weibull.typ · pages 31-32
#example(title: [Durée de vie et médiane d'un iPod], breakable: true)[
  La durée de vie $X$ de l'iPod suit une loi de Weibull de paramètres
  $delta=4$ ans, $beta=3$ et $gamma=0$.

  + Quelle est la probabilité qu'un iPod neuf dure au moins trois ans?

    *Réponse.* On utilise la fonction de survie à trois ans.
    $ prob(X gt.eq 3) = e^(-(3/4)^3) approx 0.6558. $

  + Quelle est la probabilité qu'un lecteur qui fonctionne encore
    après deux ans dure au moins trois années supplémentaires?

    *Réponse.* Il faut atteindre l'âge de cinq ans, sachant que
    le lecteur a atteint deux ans. On obtient
    $
      prob(X gt.eq 5 mid(|) X gt.eq 2)
        = frac(prob(X gt.eq 5), prob(X gt.eq 2))
        = frac(e^(-(5/4)^3), e^(-(2/4)^3)) approx 0.1607.
    $

  + Quelle est la durée de vie médiane?

    *Réponse.* La médiane $m$ vérifie $S_X\(m\)=1/2$. Ainsi
    $(m/4)^3=ln(2)$ et $m=4 (ln(2))^(1/3) approx 3.54$ ans.
]

== Loi normale

Lorsqu'on répète une mesure dans des conditions semblables, les valeurs
peuvent se concentrer autour d'une valeur centrale, avec des écarts
comparables de part et d'autre. La loi normale modélise ce type de
répartition. Sa densité a la forme d'une cloche symétrique. Les
intervalles proches du centre concentrent davantage de probabilité
que des intervalles de même longueur situés plus loin.

La loi normale intervient aussi lorsqu'on additionne ou qu'on moyenne
de nombreuses variables indépendantes, de même loi et de variance
finie et positive. Le théorème central limite explique pourquoi une
approximation normale est alors possible.

// slides/Module_04/03_normale.typ · pages 34–35
#definition(title: [Loi normale])[
  Soient $mu in bb(R)$ et $sigma>0$. On dit que $X$ suit la
  *loi normale* $cal(N)\(mu,sigma^2\)$ lorsque sa densité sur $bb(R)$ est
  $
    f_X\(x\) = frac(1, sigma sqrt(2 pi))
      e^(-frac(1,2) (frac(x-mu,sigma))^2).
  $
  La moyenne $mu$ situe le centre de la distribution. L'écart-type
  $sigma$ règle son étalement autour du centre et s'exprime dans
  la même unité que $X$. Le deuxième paramètre dans la notation
  $cal(N)\(mu,sigma^2\)$ est la variance $sigma^2$.
]

La densité proposée est positive sur $bb(R)$. En posant $z=(x-mu)/sigma$,
on a $dif x=sigma dif z$. L'intégrale de $f_X$ vaut donc $I/sqrt(2 pi)$, où
$ I = integral_(-oo)^oo e^(-z^2/2) dif z. $

En mettant $I$ au carré, on obtient une intégrale sur le plan.
En coordonnées polaires, $z=r cos(theta)$ et $w=r sin(theta)$,
donc $z^2+w^2=r^2$ et l'élément d'aire vaut $r dif r dif theta$.
$
  I^2 = integral_(bb(R)^2) e^(-(z^2+w^2)/2) dif z dif w 
      = integral_0^(2 pi) integral_0^oo e^(-r^2/2) r dif r dif theta 
      = 2 pi [-e^(-r^2/2)]_0^oo = 2 pi.
$
Comme $I>0$, on a $I=sqrt(2 pi)$ et donc $integral_(-oo)^oo f_X\(x\) dif x=1$.


Pour $u<v$, le même changement de variable donne
$
  prob(u<X<v) &= integral_u^v f_X\(x\) dif x 
    = frac(1,sqrt(2 pi)) integral_((u-mu)/sigma)^((v-mu)/sigma)
       e^(-z^2/2) dif z 
    = Phi(frac(v-mu,sigma))-Phi(frac(u-mu,sigma)).
$
Ici, $Phi$ désigne la fonction de répartition de la loi normale
centrée réduite, définie plus loin. On obtient la probabilité en lisant
ses valeurs aux deux seuils standardisés.

#block(breakable: true)[
  #property(title: [Espérance et variance de la loi normale])[
    Si $X tilde.op cal(N)\(mu,sigma^2\)$, alors
    $ expect(X)=mu, quad Var(X)=sigma^2. $
  ]

  #proof[
    Dans les intégrales des moments, on pose $z=(x-mu)/sigma$
    et on note $phi.alt\(z\)=1/sqrt(2 pi) e^(-z^2/2)$. Ainsi,
    $f_X\(x\) dif x=phi.alt\(z\) dif z$. On obtient
    $ expect(X-mu)=sigma integral_(-oo)^oo z phi.alt\(z\) dif z=0. $
    L'intégrale est nulle parce que $z phi.alt\(z\)$ est impaire
    et absolument intégrable. Il en découle que $expect(X)=mu$.

    Pour la variance, on utilise $phi.alt'\(z\)=-z phi.alt\(z\)$.
    Une intégration par parties donne
    $
      integral_(-oo)^oo z^2 phi.alt\(z\) dif z
        = -integral_(-oo)^oo z phi.alt'\(z\) dif z 
        = [-z phi.alt\(z\)]_(-oo)^oo
          + integral_(-oo)^oo phi.alt\(z\) dif z = 1.
    $
    Le terme de bord est nul car $z phi.alt\(z\)$ tend vers $0$
    aux deux extrémités, et $phi.alt$ est une densité. Ainsi,
    $ Var(X)=expect((X-mu)^2)=sigma^2 integral_(-oo)^oo z^2 phi.alt\(z\) dif z=sigma^2. $
  ]
]

// slides/Module_04/03_normale.typ · pages 36–37
#block(breakable: true)[
  #property(title: [Forme et symétrie de la densité normale])[
    La densité d'une loi $cal(N)\(mu,sigma^2\)$ est symétrique
    autour de $mu$ et tend vers $0$ aux deux extrémités.
    Elle atteint son maximum en $mu$ et ses points d'inflexion
    sont en $mu-sigma$ et $mu+sigma$. La médiane vaut $mu$.
  ]
]

#figure(
  image(
    "../figures/chapitre-04/densite-repartition-loi-normale.svg",
    width: 410pt,
    alt: "Densités et répartitions des lois normales de moyenne 0 et variances 1 et 2, puis de moyenne 2 et variance 2. Chaque répartition vaut 0.5 à la moyenne.",
  ),
  caption: [
    Lois $cal(N)\(0,1\)$, $cal(N)\(0,2\)$ et $cal(N)\(2,2\)$.
    L'écart-type règle l'étalement de la densité et chaque
    fonction de répartition vaut $1/2$ à sa moyenne.
  ],
)

=== Loi normale centrée réduite

// slides/Module_04/03_normale.typ · pages 38–39
#definition(title: [Loi normale centrée réduite], breakable: true)[
  La *loi normale centrée réduite*, aussi appelée *loi normale standard*,
  est la loi $cal(N)\(0,1\)$. Elle est centrée parce que sa moyenne
  vaut $0$ et réduite parce que son écart-type vaut $1$.

  Pour $Z tilde.op cal(N)\(0,1\)$ et $z in bb(R)$, on utilise deux
  fonctions.

  - La *densité* est notée $phi.alt$ et vaut
    $ phi.alt\(z\) = frac(1,sqrt(2 pi)) e^(-z^2/2). $

  - La *fonction de répartition* est notée $Phi$. Elle donne l'aire
    sous la densité à gauche du seuil $z$.
    $ Phi\(z\) = prob(Z lt.eq z) = integral_(-oo)^z phi.alt\(u\) dif u. $
]

On lit les valeurs de $Phi$ dans une table ou on les calcule avec
un logiciel. Par symétrie de la densité autour de zéro,
$ Phi\(-z\) = 1-Phi\(z\). $
On utilise le complément pour l'aire à droite et une différence
pour l'aire entre deux seuils.

// slides/Module_04/03_normale.typ · page 40
#figure(
  image(
    "../figures/chapitre-04/table-normale-centree-reduite.svg",
    width: 410pt,
    alt: "Table de la normale centrée réduite. La ligne 1.1 et la colonne 0.05 donnent 0.87493. L'aire sous la densité à gauche de 1.15 représente cette probabilité.",
  ),
  caption: [
    Valeurs de $Phi\(z\)$ arrondies à cinq décimales. Pour retrouver
    la case d'un seuil $z$, on lit ses unités et ses dixièmes dans
    la colonne de gauche et ses centièmes dans l'en-tête du tableau.
  ],
)

#example(title: [Lire une probabilité dans la table normale])[
  Soit $Z tilde.op cal(N)\(0,1\)$.

  + Quelle est la probabilité $prob(Z lt.eq 1.28)$?

    *Réponse.* On décompose $1.28=1.2+0.08$. La ligne $1.2$ et la
    colonne $0.08$ donnent $Phi\(1.28\) approx 0.89973$.

  + Comment encadrer $prob(Z lt.eq 0.936)$ avec la table au centième?

    *Réponse.* Comme $0.93 < 0.936 < 0.94$ et que $Phi$ est
    croissante, on prend les deux valeurs voisines. La probabilité
    se situe entre $Phi\(0.93\) approx 0.82381$ et
    $Phi\(0.94\) approx 0.82639$ à la précision de la table.
]

// slides/Module_04/03_normale.typ · pages 41–43
#example(title: [Calculer des probabilités avec la table normale], breakable: true)[
  #let reponse-illustree = grid.with(
    columns: (1fr, 128pt),
    column-gutter: 0.8em,
    align: horizon,
  )

  Soit $Z tilde.op cal(N)\(0,1\)$. Pour un seuil $z$ indiqué dans
  la table, la valeur lue est $Phi\(z\) = prob(Z lt.eq z)$.
  Comme $Z$ est à densité, inclure un seuil ou l'exclure donne
  la même probabilité.

  + #block(breakable: false)[
      Quelle est la probabilité que $Z<1.15$?

      #reponse-illustree(
        [
          *Réponse.* Comme $1.15=1.1+0.05$, on lit la case à
          l'intersection de la ligne $1.1$ et de la colonne $0.05$.
          $ prob(Z<1.15) = Phi\(1.15\) approx 0.87493. $
        ],
        image(
          "../figures/chapitre-04/aire-normale-gauche-115.svg",
          width: 100%,
          alt: "La région sous la densité normale à gauche de 1.15 est colorée.",
        ),
      )
    ]

  + #block(breakable: false)[
      Quelle est la probabilité que $Z>1.15$?

      #reponse-illustree(
        [
          *Réponse.* L'aire à droite de $1.15$ est le complément
          de l'aire lue dans la table.
          $
            prob(Z>1.15) &= 1-Phi\(1.15\) \
              &approx 1-0.87493 = 0.12507.
          $
        ],
        image(
          "../figures/chapitre-04/aire-normale-droite-115.svg",
          width: 100%,
          alt: "La région sous la densité normale à droite de 1.15 est colorée.",
        ),
      )
    ]

  + #block(breakable: false)[
      Quelle est la probabilité que $0.4<Z<2.12$?

      #reponse-illustree(
        [
          *Réponse.* On soustrait l'aire à gauche de $0.4$ de
          l'aire à gauche de $2.12$.
          $
            prob(0.4<Z<2.12) &= Phi\(2.12\)-Phi\(0.4\) \
              &approx 0.98300-0.65542 = 0.32758.
          $
        ],
        image(
          "../figures/chapitre-04/aire-normale-intervalle-04-212.svg",
          width: 100%,
          alt: "La région sous la densité normale entre les seuils 0.4 et 2.12 est colorée.",
        ),
      )
    ]

  + #block(breakable: false)[
      Quelle est la probabilité que $Z < -1.4$?

      #reponse-illustree(
        [
          *Réponse.* Par symétrie, l'aire à gauche de $-1.4$ égale
          l'aire à droite de $1.4$.
          $
            prob(Z < -1.4) &= prob(Z>1.4) = 1-Phi\(1.4\) \
              &approx 1-0.91924 = 0.08076.
          $
        ],
        image(
          "../figures/chapitre-04/aire-normale-gauche-moins-14.svg",
          width: 100%,
          alt: "La région sous la densité normale à gauche de moins 1.4 est colorée.",
        ),
      )
    ]

  + #block(breakable: false)[
      Quelle est la probabilité que $-1.3<Z<1.98$?

      #reponse-illustree(
        [
          *Réponse.* On calcule d'abord l'aire à gauche du seuil négatif
          par symétrie. On obtient $Phi\(-1.3\)=1-Phi\(1.3\) approx
          1-0.90320=0.09680$. On soustrait cette aire de celle à gauche
          du seuil supérieur.
          $
            prob(-1.3<Z<1.98) &= Phi\(1.98\)-Phi\(-1.3\) \
              &approx 0.97615-0.09680 = 0.87935.
          $
        ],
        image(
          "../figures/chapitre-04/aire-normale-intervalle-moins-13-198.svg",
          width: 100%,
          alt: "La région sous la densité normale entre les seuils moins 1.3 et 1.98 est colorée.",
        ),
      )
    ]

  + #block(breakable: false)[
      Quelle est la probabilité que $abs(Z)<2$?

      #reponse-illustree(
        [
          *Réponse.* La condition $abs(Z)<2$ équivaut à $-2<Z<2$.
          Comme $Phi\(-2\)=1-Phi\(2\)$, on a
          $
            prob(abs(Z)<2) &= Phi\(2\)-Phi\(-2\) = 2 Phi\(2\)-1 \
              &approx 2 times 0.97725-1 = 0.95450.
          $
        ],
        image(
          "../figures/chapitre-04/aire-normale-intervalle-moins-2-2.svg",
          width: 100%,
          alt: "La région centrale sous la densité normale entre moins 2 et 2 est colorée.",
        ),
      )
    ]
]

// slides/Module_04/03_normale.typ · page 44
#example(title: [Lire un quantile dans la table normale])[
  #let reponse-illustree = grid.with(
    columns: (1fr, 128pt),
    column-gutter: 0.8em,
    align: horizon,
  )

  Soit $Z tilde.op cal(N)\(0,1\)$.

  + Quelle valeur de $c$ vérifie $prob(Z<c)=0.78$?

    #reponse-illustree(
      [
        *Réponse.* On cherche $0.78$ dans le corps de la table.
        Comme $Phi\(0.77\) approx 0.77935$ et
        $Phi\(0.78\) approx 0.78230$, on obtient $c approx 0.77$
        au centième.
      ],
      image(
        "../figures/chapitre-04/quantile-normale-aire-gauche.svg",
        width: 100%,
        alt: "L'aire colorée à gauche du quantile c est de 0.78. Le quantile c se trouve à droite de zéro.",
      ),
    )

  + Quelle valeur de $c$ vérifie $prob(Z>c)=0.943$?

    #reponse-illustree(
      [
        *Réponse.* Par symétrie, $prob(Z>c)=Phi\(-c\)$.
        La table donne $Phi\(1.58\) approx 0.94295$, donc
        $c approx -1.58$.
      ],
      image(
        "../figures/chapitre-04/quantile-normale-aire-droite.svg",
        width: 100%,
        alt: "L'aire colorée à droite du quantile c est de 0.943. Le quantile c se trouve à gauche de zéro.",
      ),
    )
]

=== Standardisation et calculs de probabilités

// slides/Module_04/03_normale.typ · pages 45–48
#block(breakable: true)[
  #theorem(title: [Standardisation d'une variable normale])[
    Soit $X tilde.op cal(N)\(mu,sigma^2\)$ avec $sigma>0$.
    La variable standardisée de $X$ est
    $ Z = frac(X-mu,sigma). $
    Elle suit la loi normale centrée réduite $cal(N)\(0,1\)$.
    On peut donc calculer la fonction de répartition de $X$ à
    l'aide de $Phi$. Pour tout réel $x$,
    $ F_X\(x\) = prob(X lt.eq x) = Phi(frac(x-mu,sigma)). $
  ]

  #proof[
    Soit $z in bb(R)$. Dans l'inégalité $Z lt.eq z$, on multiplie
    les deux membres par $sigma>0$, puis on ajoute $mu$. On obtient
    $
      F_Z\(z\) = prob(Z lt.eq z) = prob(X lt.eq mu+sigma z)
        = integral_(-oo)^(mu+sigma z) f_X\(t\) dif t.
    $
    On pose $t=mu+sigma u$, de sorte que $dif t = sigma dif u$.
    La borne inférieure reste $-oo$ et la borne supérieure devient
    $u=z$. Le facteur $sigma$ du changement de variable se simplifie
    avec le facteur $1/sigma$ de la densité.
    $
      sigma f_X\(mu+sigma u\) = frac(1,sqrt(2 pi)) e^(-u^2/2)
        = phi.alt\(u\).
    $
    On obtient donc $F_Z\(z\)=integral_(-oo)^z phi.alt\(u\) dif u=Phi\(z\)$.
    Comme cette égalité est vraie pour tout réel $z$, $Z$ suit
    la loi $cal(N)\(0,1\)$.

    Enfin, l'événement $X lt.eq x$ correspond à
    $Z lt.eq (x-mu)/sigma$. Ainsi,
    $ F_X\(x\)=F_Z (frac(x-mu,sigma))=Phi(frac(x-mu,sigma)). $
  ]
]

La standardisation exprime les seuils en nombre d'écarts-types
par rapport à la moyenne. Pour calculer une probabilité, on
standardise chacun des seuils. Pour trouver un quantile, on lit
d'abord le quantile $z$ de la loi centrée réduite, puis on revient
à l'unité de $X$ avec $x=mu+sigma z$.

// slides/Module_04/03_normale.typ · pages 49–50
#example(title: [Probabilités et quantiles pour la masse des camions], breakable: true)[
  La masse $X$ d'un camion, en tonnes, suit une loi normale de
  moyenne $50$ et d'écart-type $10$. On pose $Z=(X-50)/10$.

  + Quelle est la probabilité qu'un camion pèse plus de $70$ tonnes?

    *Réponse.* Le seuil $70$ donne $z=(70-50)/10=2$. Donc
    $ prob(X>70) = prob(Z>2) = 1-Phi\(2\) approx 0.0228. $

  + Quelle proportion des camions pèse entre $40$ et $60$ tonnes?

    *Réponse.* Les deux seuils standardisés sont $-1$ et $1$.
    $
      prob(40<X<60) = Phi\(1\)-Phi\(-1\) = 2 Phi\(1\)-1 approx 0.6827.
    $

  + Quelle masse dépasse celle de $97.5$ % des camions?

      *Réponse.* Soit $m$ la masse cherchée et $z_m=(m-50)/10$.
      $ prob(X<m) = 0.975 <=> prob(Z<z_m) = 0.975. $
      Donc $z_m &= Phi^(-1)\(0.975\) approx 1.96$. Finalement, on obtient
      $ m = 50+10 z_m approx 69.6 thin "tonnes". $

  + Quelle masse est dépassée par $97.5$ % des camions?

      *Réponse.* Soit $m$ la masse cherchée et $z_m=(m-50)/10$.
      $ prob(X>m) = 0.975 <=> prob(Z>z_m) = 0.975 <=> prob(Z<z_m) = 0.025. $
      Donc $z_m &= Phi^(-1)\(0.025\) = -Phi^(-1)\(0.975\) approx -1.96$. Finalement, on obtient
      $ m &= 50+10 z_m approx 30.4 thin "tonnes". $
]

=== Combinaisons linéaires

Une combinaison linéaire est une somme pondérée de variables aléatoires.
Les poids sont des constantes qui déterminent la contribution de chaque
variable. Pour calculer un total, on donne à chaque variable le poids $1$.
Pour calculer la moyenne de $n$ variables, on leur donne le poids $1/n$.

// slides/Module_04/03_normale.typ · page 51
#block(breakable: true)[
  #theorem(title: [Combinaison de normales indépendantes])[
    Soient $X_1, dots.h, X_n$ des variables mutuellement indépendantes,
    avec $X_i tilde.op cal(N)\(mu_i,sigma_i^2\)$ pour chaque $i$.
    On fixe des coefficients réels $a_1, dots.h, a_n$, dont au moins
    un est non nul. Alors $Y=sum_(i=1)^n a_i X_i$ suit la loi normale
    $cal(N)\(mu_Y,sigma_Y^2\)$, où
    $
      mu_Y = sum_(i=1)^n a_i mu_i,
      quad sigma_Y^2 = sum_(i=1)^n a_i^2 sigma_i^2.
    $
  ]

  #proof[
    Posons $U_i=a_i (X_i-mu_i)$. Si $a_i=0$, alors $U_i=0$.
    Pour $a_i eq.not 0$, on a
    $
      frac(U_i, abs(a_i) sigma_i)
        = frac(a_i, abs(a_i)) frac(X_i-mu_i, sigma_i).
    $
    Le dernier facteur suit la loi $cal(N)\(0,1\)$. Par symétrie,
    le produit par $a_i/abs(a_i)$ suit aussi cette loi. Ainsi,
    pour $a_i eq.not 0$, la fonction de répartition de $U_i$ est
    $Phi\(frac(u,abs(a_i) sigma_i)\)$, celle de
    $cal(N)\(0,a_i^2 sigma_i^2\)$. Les variables $U_i$ sont
    indépendantes, car chacune dépend uniquement de $X_i$.

    Soient maintenant $U$ et $V$ deux normales centrées
    indépendantes, de variances $v_1>0$ et $v_2>0$. Par indépendance,
    la fonction de répartition de leur somme s'écrit
    $
      F_(U+V)\(s\) = integral_(-oo)^oo f_U\(t\) F_V\(s-t\) dif t.
    $
    Comme $f_V$ est bornée et $f_U$ est intégrable, on peut dériver
    sous l'intégrale. En remplaçant $f_U$ et $f_V$ par leurs
    expressions, on obtient
    $
      f_(U+V)\(s\) = frac(1,2 pi sqrt(v_1 v_2))
        integral_(-oo)^oo exp(-frac(1,2) (frac(t^2,v_1) + frac((s-t)^2,v_2))) dif t.
    $

    Posons $v=v_1+v_2$ et $tau^2=(v_1 v_2)/v$, avec $tau>0$.
    En complétant le carré en $t$, on trouve
    $
      frac(t^2,v_1)+frac((s-t)^2,v_2)
        = frac((t-(v_1 s)/v)^2,tau^2)+frac(s^2,v).
    $
    Par le changement de variable $z=frac(t-(v_1 s)/v, tau, style: "horizontal")$,
    l'intégrale de $exp(-frac((t-(v_1 s)/v)^2,2 tau^2, style: "horizontal"))$ sur $bb(R)$
    vaut $tau sqrt(2 pi)$. Il reste donc
    $
      f_(U+V)\(s\) = frac(tau sqrt(2 pi),2 pi sqrt(v_1 v_2)) exp(-frac(s^2,2 v))
        = frac(1,sqrt(2 pi v)) exp(-frac(s^2,2 v)).
    $
    C'est la densité de la loi $cal(N)\(0,v_1+v_2\)$.

    On applique ce résultat successivement aux termes $U_i$ de
    coefficient non nul. À chaque étape, la somme partielle est
    indépendante du terme suivant. La somme des $U_i$ suit donc
    la loi $cal(N)\(0,sum_(i=1)^n a_i^2 sigma_i^2\)$.
    Comme $Y=mu_Y+sum_(i=1)^n U_i$, la loi de $Y$ est
    $cal(N)\(mu_Y,sigma_Y^2\)$.
  ]
]

Par linéarité de l'espérance, chaque terme $a_i X_i$ contribue
$a_i mu_i$ à la moyenne. Sa variance vaut $a_i^2 sigma_i^2$.
L'indépendance permet d'additionner ces variances.

Des variables sont dites *conjointement normales* lorsque chacune
de leurs combinaisons linéaires suit une loi normale ou est constante.
Si elles sont dépendantes, le calcul de la variance tient compte
des covariances, comme au @chap-lois-conjointes.

// slides/Module_04/03_normale.typ · pages 52–53
#example(title: [Rendement d'un portefeuille], breakable: true)[
  Un portefeuille contient $20$ % de titres ABC, $30$ % de titres
  EFG et $50$ % de titres WXY. Leurs rendements $A,E,W$ sont
  indépendants et suivent des lois normales de variance $0.09$,
  avec des moyennes respectives de $0.12$, $0.15$ et $0.18$.

  + Quelle est la loi du rendement $R$ du portefeuille?

    *Réponse.* On multiplie chaque rendement par la part de son
    titre dans le portefeuille, ce qui donne $R=0.2 A+0.3 E+0.5 W$.
    On applique le théorème aux trois rendements indépendants.
    $
      expect(R) &= 0.2 times 0.12 + 0.3 times 0.15 + 0.5 times 0.18 = 0.159, \
      Var(R) &= (0.2^2+0.3^2+0.5^2) times 0.09 = 0.0342.
    $
    Ainsi, $R tilde.op cal(N)\(0.159,0.0342\)$.

  + Quelle est la probabilité que $R$ dépasse $0.17$?

    *Réponse.* L'écart-type de $R$ vaut $sqrt(0.0342)$. On
    standardise le seuil $0.17$, puis on calcule l'aire à droite :
    $
      z = frac(0.17-0.159,sqrt(0.0342)) approx 0.0595, 
      quad text("et") quad
      prob(R>0.17) = 1-Phi\(z\) approx 0.4763.
    $
    Avec la table au centième, on arrondit $z$ à $0.06$. La table
    donne $Phi\(0.06\) approx 0.52392$, donc on obtient
    $1-0.52392 approx 0.4761$.
]

== Théorème central limite

Quand on additionne ou qu'on moyenne un grand nombre d'observations,
on cherche souvent à calculer une probabilité pour le total ou pour
la moyenne. Le théorème central limite permet de le faire en utilisant
une loi normale. Pour comparer les sommes obtenues avec des nombres
d'observations différents, on les ramène à une moyenne de $0$ et à
un écart-type de $1$.

// slides/Module_04/04_tcl_approximation.typ · page 54
#theorem(title: [Théorème central limite], breakable: true)[
  Soient $X_1,X_2,dots.h$ des variables aléatoires indépendantes et
  de même loi, de moyenne $mu$ et de variance $0<sigma^2<oo$.
  On note 
  $ S_n=sum_(i=1)^n X_i quad text("leur somme et") quad overline(X)_n=S_n/n  quad text("leur moyenne"). $ La somme standardisée et la
  moyenne standardisée donnent la même variable :
  $
    Z_n=frac(S_n-n mu,sigma sqrt(n))
      =frac(overline(X)_n-mu,sigma/sqrt(n)).
  $
  Lorsque $n$ tend vers l'infini, la fonction de répartition de
  $Z_n$ tend vers celle de la loi normale centrée réduite.
  $
    lim_(n arrow.r oo) prob(Z_n lt.eq z) = Phi\(z\)
      quad "pour tout " z in bb(R).
  $
] <theorem-module-04-48>

Pour choisir la loi normale qui servira à l'approximation, on calcule
l'espérance et la variance de la quantité étudiée. La linéarité de
l'espérance permet d'additionner les moyennes, et l'indépendance permet
d'additionner les variances.
$
  expect(S_n) = sum_(i=1)^n expect(X_i) = n mu,
  quad Var(S_n) = sum_(i=1)^n Var(X_i) = n sigma^2.
$
Pour obtenir la moyenne $overline(X)_n= frac(S_n,n, style: "horizontal")$, on multiplie la somme par $1/n$. L'espérance est donc multipliée par $1/n$, et la variance, par $1/n^2$.
$
  expect(overline(X)_n) = frac(expect(S_n),n) = mu,
  quad Var(overline(X)_n) = frac(Var(S_n),n^2) = frac(sigma^2,n).
$
Les écarts-types sont donc $sigma sqrt(n)$ pour la somme et
$sigma/sqrt(n)$ pour la moyenne. Si on quadruple le nombre
d'observations, l'écart-type du total double et celui de la moyenne
est divisé par deux. La moyenne des observations se concentre ainsi
autour de $mu$ quand $n$ augmente.

Le théorème central limite permet d'utiliser, pour $n$ assez grand,
des lois normales de mêmes espérances et variances.
$
  S_n approx cal(N)(n mu,n sigma^2),
  quad overline(X)_n approx cal(N)(mu,sigma^2/n).
$
Si les $X_i$ sont elles-mêmes normales, ces lois sont exactes pour
tout $n$ d'après le théorème sur les combinaisons de normales
indépendantes.

Pour calculer une probabilité, on soustrait l'espérance au seuil
et on divise par l'écart-type. Un seuil de total $s$ et un seuil de
moyenne $x$ donnent ainsi
$
  prob(S_n lt.eq s) &= prob(Z_n lt.eq frac(s-n mu,sigma sqrt(n)))
    approx Phi(frac(s-n mu,sigma sqrt(n))), \
  prob(overline(X)_n lt.eq x) &= prob(Z_n lt.eq frac(x-mu,sigma/sqrt(n)))
    approx Phi(frac(x-mu,sigma/sqrt(n))).
$
Si $s=n x$, les deux seuils standardisés sont égaux, car les
événements $S_n lt.eq n x$ et $overline(X)_n lt.eq x$ coïncident.
Pour une probabilité de dépassement, on prend le complément.
Pour un intervalle $a<S_n lt.eq b$, on soustrait la probabilité
cumulée à $a$ de celle à $b$.

Le seuil $n gt.eq 30$ sert de repère. Une loi très asymétrique peut
nécessiter davantage d'observations. La précision dépend aussi de
la position du seuil standardisé. Pour une probabilité très petite,
un faible écart absolu peut représenter une part importante de la
valeur cherchée. L'exemple de l'urne permet de comparer des
probabilités cumulées exactes à celles de la normale centrée réduite.

// slides/Module_04/04_tcl_approximation.typ · page 55
#example(title: [Du tirage d'une boule à la somme de deux tirages], breakable: true)[
  Une urne contient trois boules numérotées $1$, $2$ et $3$. On tire
  au hasard avec remise, ce qui rend les tirages indépendants.
  On note $X_i$ le numéro obtenu au tirage $i$.

  + Quelle est la loi de $X_1$?

    *Réponse.* Les trois boules sont équiprobables. Les valeurs
    $1$, $2$ et $3$ ont chacune une probabilité de $1/3$.

  + Quelle est la loi de la somme $S_2=X_1+X_2$?

    *Réponse.* Les neuf couples ordonnés sont équiprobables. Il y a
    respectivement $1$, $2$, $3$, $2$ et $1$ couples qui donnent
    les sommes $2$, $3$, $4$, $5$ et $6$. Par exemple, seuls
    $(1,3)$, $(2,2)$ et $(3,1)$ donnent une somme de $4$.
    La probabilité de chaque somme est son nombre de couples divisé
    par $9$.

  #figure(
    image(
      "../figures/chapitre-04/lois-somme-tirages-urne.svg",
      width: 410pt,
      alt: "Un tirage donne les valeurs 1, 2 et 3 avec des masses égales. Pour deux tirages, les masses de la somme aux valeurs 2 à 6 sont 1, 2, 3, 2 et 1 neuvièmes.",
    ),
    caption: [
      Lois exactes sur des axes communs. La somme de deux tirages
      atteint sa probabilité maximale en $4$.
    ],
  )

  Pour le tirage dans l'urne, $mu=frac((1+2+3), 3, style: "horizontal") = 2$ et
  $sigma^2=frac((1^2+0^2+1^2), 3, style: "horizontal")=2/3$. La somme standardisée après $n$ tirages s'écrit donc $Z_n=frac((S_n-2n), sqrt(2n/3), style: "horizontal")$. Au seuil $z=0$, la probabilité cumulée vaut $2/3$ après deux
  tirages et environ $0.5443$ après trente tirages. La normale
  centrée réduite donne $Phi(0)=0.5$.

  #figure(
    image(
      "../figures/chapitre-04/convergence-normale-tirages-urne.svg",
      width: 350pt,
      alt: "À gauche pour deux tirages et à droite pour trente, la fonction de répartition exacte de la somme standardisée est en escalier. Avec trente tirages, les marches sont plus petites et la courbe exacte suit de plus près celle de la normale centrée réduite.",
    ),
    caption: [
      Les escaliers représentent les fonctions de répartition exactes.
      Après trente tirages, les marches sont plus petites et la
      répartition de la somme standardisée est plus proche de $Phi$.
    ],
  )
]

// slides/Module_04/04_tcl_approximation.typ · pages 56–57
#example(title: [Demande totale en électricité de cent usines])[
  On modélise les demandes quotidiennes en électricité de $100$
  usines par des variables $X_i$ indépendantes et de même loi.
  Chaque demande a une moyenne de $10$ kWh et un écart-type de
  $5$ kWh. On note $S$ la demande totale du réseau.

  + Quelle loi normale peut-on utiliser pour approcher la loi de $S$?

    *Réponse.* On additionne les moyennes et les variances des
    $100$ demandes indépendantes.
    $ expect(S)=100 times 10=1000, quad Var(S)=100 times 5^2=2500. $
    Le théorème central limite permet d'approcher la loi de $S$
    par $cal(N)\(1000,2500\)$. L'écart-type de cette loi est de $50$ kWh.

  + Quelle est la probabilité approximative que $S$ dépasse
    la capacité du réseau de $1100$ kWh?

    *Réponse.* On standardise le seuil de capacité, puis on
    calcule l'aire à droite.
    $
      z &= frac(1100-1000,50)=2, \
      prob(S>1100) &approx 1-Phi\(2\) approx 0.02275.
    $
]

== Approximation normale de la loi binomiale

Le nombre de succès dans $n$ essais indépendants de même probabilité
de succès $p$ suit une loi binomiale. Comme ce nombre est une somme
d'indicateurs, on peut lui appliquer le théorème central limite.

// slides/Module_04/04_tcl_approximation.typ · page 59
#block(breakable: true)[
  #property(title: [Approximation normale d'un nombre de succès])[
    Soit $X tilde.op "Binomiale"\(n,p\)$ avec $0<p<1$. Pour $n$
    assez grand, on approche la loi de $X$ par celle d'une variable $Y$
    qui a la même espérance et la même variance.
    $ Y tilde.op cal(N)\(n p,n p(1-p)\). $
  ]

  #proof[
    On note $B_i$ l'indicateur du succès au $i$-ième essai. Les $B_i$
    sont indépendants et suivent la loi $"Bernoulli"\(p\)$, de moyenne
    $p$ et de variance $p(1-p)$. Leur somme $X=B_1+dots.h+B_n$ a donc
    pour espérance $n p$ et pour variance $n p(1-p)$. Le
    @theorem-module-04-48[théorème] justifie l'approximation normale
    de cette somme.
  ]
]

En pratique, on vérifie généralement que le nombre moyen de succès
$n p$ et le nombre moyen d'échecs $n(1-p)$ valent chacun au moins $5$.
Même avec un grand nombre d'essais, l'une de ces quantités peut être
petite si $p$ est proche de $0$ ou de $1$.

// slides/Module_04/04_tcl_approximation.typ · page 62
#property(title: [Correction de continuité])[
  La loi normale est continue, donc $prob(Y=k)=0$ pour tout entier
  $k$. Pour approcher la masse $prob(X=k)$, on utilise l'aire sous la
  densité de $Y$ sur l'intervalle de largeur $1$ centré en $k$.
  $
    prob(X=k) approx prob(k-0.5 lt.eq Y lt.eq k+0.5).
  $
  Les intervalles associés à des entiers consécutifs se touchent.
  Pour un événement compris entre deux bornes, on retient donc
  le bord gauche du premier intervalle et le bord droit du dernier.
  Pour un événement à une seule borne, on corrige cette borne.
  Ainsi, pour des entiers $a lt.eq b$,
  $
    prob(a lt.eq X lt.eq b) &approx prob(a-0.5 lt.eq Y lt.eq b+0.5), \
    prob(X lt.eq b) &approx prob(Y lt.eq b+0.5), \
    prob(X gt.eq a) &approx prob(Y gt.eq a-0.5).
  $
  En cas d'inégalité stricte, on décale d'abord le seuil à l'entier
  inclus le plus proche. Ainsi, $X<k$ équivaut à $X lt.eq k-1$
  et $X>k$ à $X gt.eq k+1$.
]

On applique la correction aux seuils avant de les standardiser. Un
seuil corrigé $c$ devient $frac((c-n p), sqrt(n p(1-p)), style: "horizontal")$ sur l'échelle de la normale centrée réduite.

// slides/Module_04/04_tcl_approximation.typ · pages 60–63
#example(title: [Nombre d'erreurs à un examen], breakable: true)[
  Un étudiant effectue $100$ calculs. Il se trompe avec une probabilité
  de $0.1$ à chaque calcul, indépendamment des autres. Le nombre $X$
  d'erreurs suit la loi $"Binomiale"\(100,0.1\)$. On attend en moyenne
  $10$ erreurs et $90$ calculs corrects. Ces deux nombres dépassent
  $5$. La variance de $X$ vaut $100 times 0.1 times 0.9=9$.
  On utilise donc $Y tilde.op cal(N)\(10,9\)$, d'écart-type $3$.

  + Quelle est la probabilité de faire plus de cinq erreurs?

    *Réponse.* Faire plus de cinq erreurs signifie en faire au moins
    six. L'intervalle associé à $6$ commence à $5.5$, qui est donc
    la borne inférieure à standardiser. On obtient
    $
      prob(X>5) approx prob(Y gt.eq 5.5)
        = 1-Phi(frac(5.5-10,3))
        = Phi(1.5) approx 0.9332.
    $
    En utilisant directement le seuil $5$, on obtiendrait
    $prob(Y>5)=Phi\(5/3\) approx 0.9522$. La probabilité exacte
    s'obtient en retranchant de $1$ la probabilité de faire au plus
    cinq erreurs :
    $
      prob(X>5) = 1 - sum_(k=0)^5 binom(100,k) 0.1^k 0.9^(100-k)
        approx 0.9424.
    $

  + Quelle est la probabilité de faire exactement cinq erreurs?

    *Réponse.* L'intervalle centré en $5$ va de $4.5$ à $5.5$.
    Après standardisation, ses bornes sont $(4.5-10)/3=-11/6$ et
    $(5.5-10)/3=-1.5$. On calcule l'aire entre ces deux bornes.
    $
      prob(X=5) approx prob(4.5 lt.eq Y lt.eq 5.5)
        = Phi(-1.5)-Phi(-11/6) approx 0.0334.
    $
    La loi binomiale donne la probabilité exacte :
    $ prob(X=5)=binom(100,5) 0.1^5 0.9^95 approx 0.0339. $
]
