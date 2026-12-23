#import "../theme.typ": divider
#import "diapositives.typ": page, prob, expect, Var, question, schema

#let contenu(corriges: false) = [
  #divider[Espérance et variance]

  #page([Position et dispersion])[
    Deux stations météo reçoivent la même quantité moyenne de pluie
    par mois. Les quantités observées à la première station varient
    beaucoup plus d'un mois à l'autre.

    - L'*espérance* résume la position moyenne de la loi.
    - La *variance* et l'*écart-type* mesurent sa dispersion autour de cette moyenne.
    - Pour évaluer le risque d'un mois trop sec, on calcule plutôt la
      probabilité de tomber sous un seuil.
  ]

  #page([Définition · Espérance])[
    L'*espérance* $mu = expect(X)$ est la moyenne théorique de $X$.

    Si $X$ est discrète et $prob(X in D) = 1$ pour un ensemble $D$ fini ou dénombrable,
    $ expect(X) = sum_(x in D) x p_X\(x\). $

    Si $X$ a une densité $f_X$,
    $ expect(X) = integral_(-oo)^oo x f_X\(x\) thin dif x. $

    L'espérance est finie si et seulement si $expect(abs(X)) < oo$.
    On vérifie cette condition avec $abs(x)$ dans la somme ou l'intégrale.
  ]

  #question(corriges, [Espérance du résultat d'un lancer de dé])[
    Soit $X$ le numéro obtenu en lançant un dé équilibré à six faces.
    Calculez son espérance.

    La valeur obtenue appartient-elle à l'ensemble des valeurs de $X$ ?
  ][
    Chaque face a une probabilité de $1/6$.
    $ expect(X) = sum_(x=1)^6 x times 1/6 = (1+2+3+4+5+6)/6 = 3.5. $

    Cette moyenne théorique est entre 3 et 4. Aucun lancer ne peut
    donner le résultat 3.5.
  ]

  #page([Théorème · Loi forte des grands nombres])[
    Soient $X_1, X_2, dots.h$ des variables aléatoires indépendantes,
    de même loi, et telles que $expect(abs(X_1)) < oo$. Posons
    $mu = expect(X_1)$.

    Avec probabilité 1, leur moyenne converge vers $mu$.
    $ overline(X)_n = 1/n sum_(i=1)^n X_i arrow.r mu quad "lorsque" n arrow.r oo. $

    Pour tout $epsilon > 0$, on a aussi
    $ prob(abs(overline(X)_n - mu) < epsilon) arrow.r 1. $
  ]

  #question(corriges, [Obtenir une moyenne égale à l'espérance])[
    On lance deux fois un dé équilibré de façon indépendante.
    Quelle est la probabilité que la moyenne des deux résultats soit 3.5 ?

    Si l'on fait un nombre impair de lancers, cette moyenne exacte
    est-elle possible ?
  ][
    Pour deux lancers, la somme doit être 7. Pour chacune des six
    valeurs du premier résultat $i$, il y a un second résultat favorable
    $7-i$. La probabilité cherchée vaut $6/36 = 1/6$.

    Pour $n$ impair, la somme $3.5 n$ n'est pas entière et ne peut pas être
    la somme des résultats. Pour $n$ pair, prendre autant de 3 que de 4
    donne un exemple de moyenne égale à 3.5.
  ]

  #page([Moyenne observée et égalité exacte])[
    Si les observations indépendantes ont une densité, leur moyenne
    a elle-même une densité. Pour tout $n >= 1$,
    $ prob(overline(X)_n = mu) = 0. $

    La loi des grands nombres concerne la proximité de la moyenne et de
    $mu$. Pour un grand $n$, on se place dans un intervalle autour de $mu$.
  ]

  #question(corriges, [Quantité moyenne de pluie])[
    La quantité de pluie mensuelle $X$ a pour densité
    $f_X\(x\) = lambda e^(-lambda x)$ pour $x > 0$, avec $lambda > 0$,
    et 0 ailleurs.

    Calculez $expect(X)$ par intégration par parties. Évaluez-la pour
    $lambda = 1/10$.
  ][
    On intègre par parties avec $x$ et la primitive $-e^(-lambda x)$.
    $
      expect(X) &= integral_0^oo x lambda e^(-lambda x) thin dif x \
        &= [-x e^(-lambda x)]_0^oo + integral_0^oo e^(-lambda x) thin dif x \
        &= 1/lambda.
    $
    Le terme de bord vaut 0 aux deux extrémités. Pour $lambda = 1/10$,
    l'espérance vaut 10 mm.
  ]

  #page([Définitions · Variance et écart-type])[
    Soit $X$ telle que $expect(X^2) < oo$ et posons $mu = expect(X)$.
    La *variance* est la moyenne théorique des écarts au carré.
    $ Var(X) = expect((X-mu)^2). $

    #grid(
      columns: (1fr, 1fr),
      column-gutter: 22pt,
      [
        *Cas discret*
        $ Var(X) = sum_(x in D) (x-mu)^2 p_X\(x\). $
      ],
      [
        *Cas à densité*
        $ Var(X) = integral_(-oo)^oo (x-mu)^2 f_X\(x\) thin dif x. $
      ],
    )

    L'*écart-type* $sigma = sqrt(Var(X))$ est exprimé dans la même
    unité que $X$. L'unité de la variance est élevée au carré.
  ]

  #page([Propriété · Dispersion d'une moyenne])[
    Soient $X_1, dots.h, X_n$ des variables indépendantes, de même loi,
    de moyenne théorique $mu$ et de variance finie $sigma^2$.
    En posant $overline(X)_n = (X_1 + dots.h + X_n)/n$,
    $
      expect(overline(X)_n) &= mu, \
      Var(overline(X)_n) &= sigma^2/n.
    $

    La linéarité donne l'espérance. L'indépendance donne la variance de la
    somme. Pour passer à la moyenne, on la divise par $n^2$.
  ]

  #question(corriges, [Même espérance, dispersions différentes])[
    On lance 30 dés équilibrés et indépendants. On compare le résultat
    du premier dé, $X_1$, et la moyenne des 30 résultats, $X_2$.

    Calculez leurs espérances et leurs écarts-types. Quelle variable
    est la plus concentrée autour de 3.5 ?
  ][
    Les deux espérances valent 3.5. La variance de la moyenne
    est divisée par 30.
    $
      Var(X_1) = 1/6 sum_(k=1)^6 (k-3.5)^2 = 35/12,
      quad Var(X_2) = 35/360.
    $
    Les écarts-types valent environ 1.71 et 0.31.
    #schema("dispersion-moyenne-des",
      "Sur le même axe, les valeurs de la moyenne des 30 dés sont plus concentrées près de 3.5 que celles d'un seul dé.",
      largeur: 442pt,
    )
  ]

  #question(corriges, [Variance de la quantité de pluie])[
    La quantité mensuelle de pluie $X$ a pour densité
    $f_X\(x\) = lambda e^(-lambda x)$ pour $x > 0$, avec $lambda > 0$,
    et 0 ailleurs. On sait que $mu = 1/lambda$.

    Calculez la variance et l'écart-type. Utilisez l'intégration par
    parties sur l'expression de la variance.
  ][
    En prenant $-e^(-lambda x)$ comme primitive de $f_X\(x\)$ sur $x>0$,
    $
      Var(X) &= integral_0^oo (x-mu)^2 lambda e^(-lambda x) thin dif x \
        &= [-(x-mu)^2 e^(-lambda x)]_0^oo
           + 2/lambda integral_0^oo (x-mu) f_X\(x\) thin dif x.
    $
    Le terme de bord vaut $mu^2$. L'intégrale restante vaut
    $expect(X)-mu=0$. D'où
    $ Var(X) = 1/lambda^2, quad sigma = 1/lambda. $
    Si $lambda = 1/10$, on obtient $100$ mm² et $10$ mm.
  ]
]
