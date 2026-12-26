#import "../theme.typ": divider
#import "diapositives.typ": page, prob, expect, Var, question, schema

#let contenu(corriges: false) = [
  #divider[Loi géométrique]

  #page([Définition · Loi géométrique])[
    On répète des essais indépendants, chacun avec la même probabilité
    de succès $p in (0,1]$. On s'arrête au premier succès.

    Le nombre $X$ d'essais effectués, *succès inclus*, suit la *loi
    géométrique* de paramètre $p$.
    $ X tilde.op "Géométrique"\(p\). $

    La suite $(0,0,0,1)$ donne $X=4$. Si $p=1$, le premier essai
    réussit avec certitude et $X=1$.
  ]

  #page([Propriété · Masse et probabilités d'attente])[
    Soit $X tilde.op "Géométrique"\(p\)$, avec $0<p<1$ et $q=1-p$.

    Pour tout entier $k >= 1$, le premier succès au rang $k$ exige
    $k-1$ échecs suivis d'un succès.
    $ prob(X=k) = q^(k-1) p. $
    La masse est nulle ailleurs et $sum_(k=1)^oo q^(k-1)p = p/(1-q) = 1$.

    Pour tout entier $k >= 0$, attendre plus de $k$ essais signifie
    que les $k$ premiers essais ont échoué.
    $ prob(X>k) = q^k, quad prob(X<=k) = 1-q^k. $
  ]

  #page([Loi géométrique · Effet de la probabilité de succès])[
    #schema("masses-loi-geometrique",
      "Masses aux rangs 1 à 15 sur les mêmes échelles. La décroissance est plus rapide pour p = 0.5 que pour p = 0.1.",
    )
    La première masse vaut $p$. À chaque rang, on multiplie la masse
    précédente par $1-p$. Pour $p=0.5$, elle est divisée par deux.
    Pour $p=0.1$, elle conserve 90 % de sa valeur.
  ]

  #page([Propriété · Moments de la loi géométrique])[
    Si $X tilde.op "Géométrique"\(p\)$, avec $0<p<=1$, alors
    $ expect(X) = 1/p, quad Var(X) = frac(1-p,p^2). $

    Pour $p=1$, le nombre d'essais vaut toujours 1. Sinon, en posant
    $q=1-p$, la dérivation de la série géométrique donne
    $
      sum_(k=1)^oo k q^(k-1) = frac(1,(1-q)^2), quad
      sum_(k=2)^oo k(k-1)q^(k-2) = frac(2,(1-q)^3).
    $
    Ces identités permettent de calculer $expect(X)$ et $expect(X(X-1))$.
  ]

  #question(corriges, [Calculer les moments géométriques], type: [À développer])[
    Pour $0<p<1$, posez $q=1-p$. Utilisez les deux séries précédentes
    pour calculer $expect(X)$ et $expect(X(X-1))$.

    Déduisez-en la variance à l'aide de $X^2 = X(X-1) + X$.
  ][
    $
      expect(X) &= p sum_(k=1)^oo k q^(k-1) = frac(p,(1-q)^2) = 1/p, \
      expect(X(X-1)) &= p q sum_(k=2)^oo k(k-1) q^(k-2)
        = frac(2q,p^2).
    $
    Comme $expect(X^2) = expect(X(X-1)) + expect(X)$,
    $ Var(X) = frac(2q,p^2) + 1/p - 1/p^2 = frac(q,p^2). $
  ]

  #page([Théorème · Absence de mémoire])[
    Soit $X$ une variable aléatoire à valeurs entières strictement positives.
    Elle suit une loi géométrique si et seulement si, pour tous entiers
    $s,t >= 0$ tels que $prob(X>s)>0$,
    $ prob(X>s+t divides X>s) = prob(X>t). $

    Après $s$ échecs, le nombre d'essais encore nécessaires a la même
    loi que le nombre d'essais au départ.

    Si $p=1$, seul $s=0$ donne un conditionnement de probabilité positive.
  ]

  #question(corriges, [Démontrer l'absence de mémoire], type: [À développer])[
    Soit $X tilde.op "Géométrique"\(p\)$ avec $0<p<1$.
    Pour des entiers $s,t >= 0$, comparez les événements
    ${X>s+t}$ et ${X>s}$.

    Calculez $prob(X>s+t divides X>s)$ à partir des probabilités d'attente.
  ][
    Comme ${X>s+t} subset.eq {X>s}$, l'intersection est ${X>s+t}$.
    Avec $q=1-p$,
    $
      prob(X>s+t divides X>s)
        = frac(prob(X>s+t),prob(X>s))
        = frac(q^(s+t),q^s) = q^t = prob(X>t).
    $
  ]

  #question(corriges, [Réciproque de l'absence de mémoire], type: [À développer])[
    Soit $X$ à valeurs entières strictement positives qui vérifie
    l'absence de mémoire. Posons $q=prob(X>1)$.

    Prenez $t=1$ dans l'égalité du théorème. Déterminez $prob(X>k)$
    puis $prob(X=k)$ et identifiez la loi.
  ][
    Si $q=0$, on a $X=1$ avec probabilité 1. Sinon, pour $s>=0$,
    $ prob(X>s+1) = q prob(X>s). $
    Cette relation reste vraie si $prob(X>s)=0$, par inclusion.

    Comme $prob(X>0)=1$, on obtient $prob(X>k)=q^k$ pour tout entier
    $k>=0$. Ces probabilités tendent vers 0, donc $q<1$.

    Pour $k>=1$, la différence $prob(X>k-1)-prob(X>k)$ donne
    $prob(X=k)=q^(k-1)(1-q)$. Le paramètre est $p=1-q$.
  ]

  #question(corriges, [Attendre la première pièce défectueuse], espace: 122pt)[
    On inspecte des pièces indépendantes. Chacune est défectueuse avec
    probabilité 0.1. On compte les pièces jusqu'au premier défaut inclus.

    + Quelle est la probabilité que la première pièce défectueuse soit la quatrième ?
    + Quels sont l'espérance et la variance du nombre de pièces inspectées ?
    + Les dix premières sont sans défaut. Quelle est la probabilité que
      les deux suivantes le soient aussi ?
  ][
    Le nombre $X$ de pièces inspectées suit la loi géométrique de paramètre 0.1.
    + Trois pièces sans défaut, puis une défectueuse donnent
      $prob(X=4) = 0.9^3 times 0.1 = 0.0729$.
    + $expect(X)=1/0.1=10$ et $Var(X)=frac(0.9,0.1^2)=90$.
    + Par absence de mémoire,
      $ prob(X>12 divides X>10) = prob(X>2) = 0.9^2 = 0.81. $
  ]

  #divider[Loi binomiale négative]

  #page([Définition · Loi binomiale négative ou loi de Pascal])[
    On répète des essais indépendants de même probabilité de succès
    $p in (0,1]$. On fixe un entier $r>=1$ et on s'arrête au $r$-ième succès.

    Le nombre total d'essais $X$, *dernier succès inclus*, suit la *loi
    binomiale négative* de paramètres $r$ et $p$.
    $ X tilde.op "NB"\(r,p\). $

    Pour $r=1$, on retrouve la loi géométrique. Pour $p=1$, on a
    $X=r$ avec probabilité 1.
  ]

  #page([Propriété · Masse de la loi binomiale négative])[
    Soit $X tilde.op "NB"\(r,p\)$, avec $0<p<1$. Pour tout entier $k>=r$,
    $ prob(X=k) = binom(k-1,r-1) p^r (1-p)^(k-r). $
    La masse est nulle ailleurs.

    Le dernier essai doit réussir. On choisit les positions des
    $r-1$ premiers succès parmi les $k-1$ premiers essais.
    Chaque suite contient $r$ succès et $k-r$ échecs.
  ]

  #page([Propriété · Décomposer l'attente en blocs])[
    Soit $X tilde.op "NB"\(r,p\)$. On coupe la suite des essais après
    chaque succès. Soit $Y_i$ le nombre d'essais du bloc qui se termine
    au $i$-ième succès.

    Les $Y_i$ sont indépendantes et suivent toutes la loi géométrique
    de paramètre $p$. Ainsi,
    $ X = Y_1 + dots.h.c + Y_r. $

    Par linéarité de l'espérance et indépendance des blocs,
    $ expect(X) = r/p, quad Var(X) = frac(r(1-p),p^2). $
  ]

  #question(corriges, [Pourquoi les temps d'attente sont-ils indépendants ?],
      type: [À développer])[
    Dans une suite d'essais indépendants de probabilité de succès $0<p<1$,
    le bloc $i$ se termine au $i$-ième succès et dure $Y_i$ essais.

    Pour des entiers $k_1,dots.h,k_r>=1$, décrivez la suite d'essais qui
    donne ces durées. Calculez $prob(Y_1=k_1,dots.h,Y_r=k_r)$.
  ][
    Le bloc $i$ contient $k_i-1$ échecs suivis d'un succès. Les durées
    fixent donc une seule suite d'essais. Par indépendance des essais,
    $
      prob(Y_1=k_1,dots.h,Y_r=k_r)
        = product_(i=1)^r [(1-p)^(k_i-1) p].
    $
    Chaque facteur vaut $prob(Y_i=k_i)$ pour une loi géométrique de
    paramètre $p$. La probabilité conjointe se factorise pour tout
    choix des durées, donc les $Y_i$ sont indépendantes.
  ]

  #page([Loi binomiale négative · Attendre six succès])[
    #schema("masses-loi-binomiale-negative",
      "Pour six succès, les pointillés indiquent les moyennes de 8.6 essais pour p = 0.7 et de 20 essais pour p = 0.3.",
    )
    Pour $r=6$, les pointillés indiquent l'espérance $r/p$.
    Quand $p$ passe de 0.7 à 0.3, l'attente moyenne passe d'environ
    8.6 à 20 essais.
  ]

  #question(corriges, [Quatre succès en lançant une pièce], espace: 120pt)[
    On lance une pièce équilibrée jusqu'à obtenir quatre fois pile.
    Les lancers sont indépendants. On code pile par 1 et face par 0.

    + Pour $(0,1,0,0,1,0,1,1)$, donnez les quatre temps d'attente
      $Y_i$ et le nombre total de lancers $X$.
    + Quelle est la probabilité que le quatrième succès arrive au huitième lancer ?
    + Calculez l'espérance et la variance de $X$.
  ][
    + On découpe la suite après chaque pile.
      $ (0,1) quad (0,0,1) quad (0,1) quad (1) $
      Ainsi $(Y_1,Y_2,Y_3,Y_4)=(2,3,2,1)$ et $X=8$.
    + Il faut trois piles en sept lancers, puis obtenir pile au huitième.
      $ prob(X=8) = binom(7,3) (1/2)^4 (1/2)^4 = 35/256 approx 0.1367. $
    + Pour $X tilde.op "NB"\(4,0.5\)$, on a $expect(X)=8$ et $Var(X)=8$.
  ]
]
