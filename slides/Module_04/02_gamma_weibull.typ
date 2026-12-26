#import "../theme.typ": divider
#import "diapositives.typ": page, question, schema, prob, expect, Var

#let contenu(corriges: false) = [
  #divider[Loi gamma]

  #page([Définition et propriétés · Fonction gamma])[
    Pour tout réel $s>0$, la fonction gamma est définie par
    $ Gamma\(s\) = integral_0^oo u^(s-1) e^(-u) dif u. $

    Une intégration par parties donne la relation de récurrence
    $ Gamma\(s+1\) = s Gamma\(s\). $

    Comme $Gamma\(1\)=1$, on obtient, pour tout entier $n>=1$,
    $ Gamma\(n\)=(n-1)!. $
    Par exemple, $Gamma\(4\)= 3! = 6$.
  ]

  #page([Définition · Loi gamma])[
    Soient $alpha>0$ la *forme* et $lambda>0$ le *taux*. La variable
    $X$ suit la *loi gamma* de paramètres $alpha$ et $lambda$, notée
    $X tilde.op "Gamma"\(alpha,lambda\)$, si sa densité est
    $
      f_X\(x\) = cases(
        frac(lambda^alpha,Gamma\(alpha\)) x^(alpha-1) e^(-lambda x) & "si " x>0,
        0 & "sinon",
      ).
    $

    Avec $u=lambda x$, l'intégrale de la densité devient
    $ frac(1,Gamma\(alpha\)) integral_0^oo u^(alpha-1) e^(-u) dif u = 1. $

    Pour $alpha=1$, on retrouve la loi exponentielle de taux $lambda$.
  ]

  #page([Loi gamma · Effet du paramètre de forme])[
    #schema("densite-repartition-loi-gamma",
      "Les courbes comparent les formes 1, 2 et 3 à taux 1. Le seuil d'une même probabilité cumulée augmente avec la forme.",
    )
    À taux fixé, une forme plus grande décale la répartition vers la droite.
    Pour $lambda=1$, les attentes moyennes sont 1, 2 et 3.
  ]

  #page([Propriété · Moments de la loi gamma])[
    Si $X tilde.op "Gamma"\(alpha,lambda\)$ avec $alpha,lambda>0$, alors
    $ expect(X)=alpha/lambda, quad Var(X)=alpha/lambda^2. $

    Pour $j=1,2$, on pose $u=lambda x$ dans l'intégrale de $x^j f_X\(x\)$.
    $ expect(X^j) = frac(Gamma\(alpha+j\),lambda^j Gamma\(alpha\)). $

    La récurrence donne $expect(X^2)=frac(alpha(alpha+1),lambda^2)$.
    En retranchant $(alpha/lambda)^2$, on obtient la variance.
  ]

  #page([Théorème · Somme de temps d'attente exponentiels])[
    Soit $n>=1$ un entier. Si $Y_1,dots.h,Y_n$ sont indépendantes et
    suivent toutes la loi exponentielle de même taux $lambda>0$, alors
    $ T_n = Y_1 + dots.h.c + Y_n tilde.op "Gamma"\(n,lambda\). $

    Pour $n=1$, la somme est exponentielle. Pour passer de $n$ à
    $n+1$, on additionne une nouvelle durée indépendante.

    L'attente moyenne jusqu'au $n$-ième événement est $n/lambda$.
  ]

  #question(corriges, [Ajouter une durée exponentielle], type: [À développer], espace: 125pt)[
    Supposons $T_n tilde.op "Gamma"\(n,lambda\)$ et
    $Y_(n+1) tilde.op "Exp"\(lambda\)$ indépendante de $T_n$.

    Pour $x>0$, la densité de $T_n+Y_(n+1)$ est donnée par
    $ integral_0^x f_(T_n)\(t\) f_(Y_(n+1))\(x-t\) dif t. $
    Calculez cette intégrale et identifiez la loi.
  ][
    Pour $x>0$, les deux facteurs exponentiels donnent $e^(-lambda x)$.
    $
      f_(T_(n+1))\(x\)
        &= integral_0^x frac(lambda^n t^(n-1) e^(-lambda t),(n-1)!)
          lambda e^(-lambda(x-t)) dif t \
        &= frac(lambda^(n+1) e^(-lambda x),(n-1)!) frac(x^n,n) \
        &= frac(lambda^(n+1) x^n e^(-lambda x),n!).
    $
    La densité est nulle pour $x<=0$. On reconnaît la loi
    $"Gamma"\(n+1,lambda\)$.
  ]

  #page([Propriété · Attente du $n$-ième événement])[
    Dans un processus de Poisson homogène de taux $lambda>0$,
    $N(t)$ compte les événements jusqu'à $t$ et $T_n$ désigne
    l'instant du $n$-ième événement, pour $n>=1$ entier.

    Pour tout $t>=0$, le $n$-ième événement survient après $t$ si
    et seulement si le comptage est inférieur à $n$.
    $ prob(T_n>t) = prob(N(t)<n) = e^(-lambda t) sum_(k=0)^(n-1) frac((lambda t)^k,k!). $

    On a $T_n tilde.op "Gamma"\(n,lambda\)$. Pour $0<=u<v$,
    $ prob(u<T_n<v) = prob(T_n>u)-prob(T_n>v). $
  ]

  #page([Lire un processus de Poisson sur une chronologie])[
    #schema("chronologie-processus-poisson",
      "Quatre événements précèdent l'instant 5. Le cinquième se produit après cet instant.",
      largeur: 675pt,
    )
    Sur cette réalisation, $N(5)=4$ et $T_5>5$. Les deux événements
    ${N(5)<5}$ et ${T_5>5}$ coïncident.
  ]

  #question(corriges, [Temps de traitement et nombre de demandes], espace: 120pt)[
    Un service traite les demandes une à une, sans interruption.
    Les durées sont indépendantes et suivent une loi exponentielle
    de moyenne 15 minutes.

    + Donnez la loi, l'espérance et la variance du temps $T_3$ nécessaire
      pour traiter trois demandes.
    + Quelle est la probabilité de terminer exactement deux demandes
      dans les vingt premières minutes ?
  ][
    Le taux est $lambda=1/15$ par minute.
    + La somme des trois durées suit la loi $"Gamma"\(3,1/15\)$.
      $ expect(T_3)=45 thin "min", quad Var(T_3)=3 times 15^2=675 thin "min"^2. $
    + Les fins de traitement forment un processus de Poisson homogène.
      Le nombre $N(20)$ suit la loi $"Poisson"\(20/15\)$.
      $ prob(N(20)=2)=frac((4/3)^2 e^(-4/3),2!)=8/9 e^(-4/3) approx 0.2343. $
  ]

  #divider[Loi de Weibull]

  #page([Définition · Loi de Weibull])[
    La *loi de Weibull* permet de modéliser une durée de vie lorsque
    le risque de panne évolue avec l'âge. Elle dépend de trois paramètres.

    - L'*échelle* $delta>0$ s'exprime dans l'unité de $X$.
    - La *forme* $beta>0$ est sans unité.
    - Le *seuil* $gamma in bb(R)$ est la borne inférieure du support.

    Si $X tilde.op "Weibull"\(delta,beta,gamma\)$, alors
    $
      f_X\(x\) = cases(
        frac(beta,delta) (frac(x-gamma,delta))^(beta-1)
          e^(-(frac(x-gamma,delta))^beta) & "si " x>gamma,
        0 & "sinon",
      ).
    $
  ]

  #page([Propriété · Répartition et survie de Weibull])[
    Soit $X tilde.op "Weibull"\(delta,beta,gamma\)$ avec $delta,beta>0$.
    Pour $x<gamma$, $F_X\(x\)=0$ et $S_X\(x\)=1$.

    Pour $x>=gamma$, on pose $z=((x-gamma)/delta)^beta$.
    $ F_X\(x\)=1-e^(-z), quad S_X\(x\)=prob(X>x)=e^(-z). $

    En effet, le changement de variable donne
    $ F_X\(x\)=integral_0^z e^(-u) dif u. $

    Pour tous $u<v$, $prob(u<X<v)=S_X\(u\)-S_X\(v\)$.
  ]

  #page([Loi de Weibull · Effet de la forme])[
    #schema("densite-repartition-loi-weibull",
      "Les courbes comparent les formes 0.7, 1 et 2, à échelle 1 et seuil 0.",
      largeur: 615pt,
    )
    Ici $gamma=0$ et $delta=1$. Pour $beta=0.7$, la densité tend vers
    l'infini à droite de 0. Pour $beta=1$, la loi est exponentielle.
  ]

  #page([Propriété · Moments de la loi de Weibull])[
    Si $X tilde.op "Weibull"\(delta,beta,gamma\)$ avec $delta,beta>0$
    et $gamma in bb(R)$, alors
    $
      expect(X) &= gamma + delta Gamma\(1+1/beta\), \
      Var(X) &= delta^2 [Gamma\(1+2/beta\) - (Gamma\(1+1/beta\))^2].
    $

    Pour $r=1,2$, le changement de variable $z=((x-gamma)/delta)^beta$
    permet de calculer les moments de $X-gamma$.
    $ expect((X-gamma)^r)=delta^r integral_0^oo z^(r/beta) e^(-z) dif z
      =delta^r Gamma\(1+r/beta\). $
  ]

  #question(corriges, [Durée de vie et coût de garantie des panneaux], espace: 128pt)[
    La durée de vie $X$ d'un panneau, en années, suit une loi de Weibull
    avec $delta=20$, $beta=2$ et $gamma=0$. La garantie dure cinq ans.

    + Quelle est la probabilité d'une panne pendant la garantie ?
    + Pour 500 panneaux vendus, quel est le coût moyen de la garantie
      si chaque remplacement coûte 1 000 dollars ?
  ][
    + La probabilité de panne avant la fin de la garantie vaut
      $ prob(X<=5)=1-e^(-(5/20)^2) approx 0.0606. $
    + Par linéarité de l'espérance, le nombre moyen de remplacements
      est $500 F_X\(5\)$. On garde la valeur exacte pour le calcul du coût.
      $ 500 times 1 thin 000 times (1-e^(-(5/20)^2)) approx 30 thin 293 thin "dollars". $
  ]

  #question(corriges, [Durée de vie d'un iPod · Survie conditionnelle], espace: 130pt)[
    La durée de vie $X$ d'un iPod suit une loi de Weibull avec
    $delta=4$ ans, $beta=3$ et $gamma=0$.

    + Quelle est la probabilité qu'un appareil neuf dure au moins trois ans ?
    + Sachant qu'il fonctionne toujours après deux ans, quelle est la
      probabilité qu'il dure au moins trois ans de plus ?
  ][
    + Pour un appareil neuf, $prob(X>=3)=e^(-(3/4)^3) approx 0.6558$.
    + Il faut atteindre cinq ans sachant que l'appareil a atteint deux ans.
      $
        prob(X>=5 divides X>2) &= frac(prob(X>=5),prob(X>2)) \
          &= frac(e^(-(5/4)^3),e^(-(2/4)^3)) approx 0.1607.
      $
    Le temps restant dépend de l'âge de l'appareil.
  ]

  #question(corriges, [Durée de vie d'un iPod · Médiane])[
    Reprenons la loi de Weibull de paramètres $delta=4$ ans, $beta=3$
    et $gamma=0$.

    Quelle est la durée de vie médiane ? Interprétez-la en termes de survie.
  ][
    La médiane $m$ vérifie $S_X\(m\)=1/2$. Ainsi,
    $ e^(-(m/4)^3)=1/2, quad (m/4)^3=ln(2). $
    On obtient $m=4 (ln(2))^(1/3) approx 3.54$ ans.

    La moitié des appareils fonctionnent encore à cet âge.
  ]
]
