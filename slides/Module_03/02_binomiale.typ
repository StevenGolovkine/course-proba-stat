#import "../theme.typ": divider
#import "diapositives.typ": page, prob, expect, Var, question, schema

#let contenu(corriges: false) = [
  #divider[Loi binomiale]

  #page([Définition · Loi binomiale])[
    On fixe un entier $n >= 1$. On réalise $n$ essais indépendants ayant
    tous la même probabilité de succès $p in [0,1]$.

    Pour chaque essai $i$, l'indicateur $Y_i$ du succès suit une loi de
    Bernoulli de paramètre $p$. Le *nombre de succès* $X$ suit une *loi binomiale*.
    $ X = sum_(i=1)^n Y_i, quad X tilde.op "Binomiale"\(n,p\). $

    Par exemple, la suite $(0,0,1,0,1,1)$ donne trois succès en six essais.
  ]

  #page([Propriété · Fonction de masse binomiale])[
    Soit $X tilde.op "Binomiale"\(n,p\)$, avec $0 < p < 1$ et $q = 1-p$.
    Pour $k = 0,1,dots.h,n$,
    $ prob(X=k) = binom(n,k) p^k q^(n-k). $

    La masse est nulle ailleurs. Si $p=0$, on a $X=0$ avec probabilité 1.
    Si $p=1$, on a $X=n$ avec probabilité 1.

    Le coefficient $binom(n,k)$ compte les choix des $k$ positions des succès.
    Chaque suite a la même probabilité $p^k q^(n-k)$.

    Le théorème du binôme donne $sum_(k=0)^n prob(X=k)=(p+q)^n=1$.
  ]

  #question(corriges, [Deux succès en cinq lancers])[
    On lance cinq fois un dé équilibré à six faces, de façon indépendante.
    On code l'obtention d'un 6 par 1 et les autres résultats par 0.

    + Quelle est la probabilité de la suite $(0,0,1,0,1)$ ?
    + Quelle est la probabilité d'obtenir exactement deux succès ?
  ][
    + Seuls les lancers 3 et 5 doivent donner un 6. L'indépendance donne
      $ (5/6)^2 times 1/6 times 5/6 times 1/6 = (1/6)^2 (5/6)^3. $
    + Pour $X tilde.op "Binomiale"\(5,1/6\)$, il y a $binom(5,2)=10$
      suites équiprobables, dont $(1,1,0,0,0)$ et $(0,0,1,0,1)$.
      $ prob(X=2) = 10 (1/6)^2 (5/6)^3 approx 0.161. $
  ]

  #page([Propriété · Modes de la loi binomiale])[
    Un *mode* est une valeur où la fonction de masse atteint son maximum.
    Soit $X tilde.op "Binomiale"\(n,p\)$ avec $0<p<1$.

    - Si $(n+1)p$ n'est pas entier, le seul mode est $floor((n+1)p)$.
    - Si $(n+1)p$ est un entier $m$, les deux modes sont $m-1$ et $m$.

    Pour $k=0,dots.h,n-1$, le rapport des masses successives vaut
    $ frac(p_X\(k+1\),p_X\(k\)) = frac(n-k,k+1) frac(p,1-p). $
    Il dépasse 1 si $k+1 < (n+1)p$, vaut 1 en cas d'égalité et est
    inférieur à 1 si $k+1 > (n+1)p$.
  ]

  #page([Lire les modes sur deux lois binomiales])[
    #schema("modes-loi-binomiale",
      "Sur les mêmes échelles, le bâton le plus haut est en 5 pour p = 0.5 et en 8 pour p = 0.8.",
    )
    Pour $n=10$, la loi est symétrique autour de 5 si $p=0.5$.
    Si $p=0.8$, le mode est 8.
  ]

  #question(corriges, [Deux modes voisins], type: [À développer])[
    Pour dix essais, choisissez $p$ de façon à obtenir deux modes.
    Justifiez votre choix en comparant les deux masses maximales.
  ][
    Il faut que $11p$ soit un entier entre 1 et 10. Par exemple,
    $p=5/11$ donne $11p=5$ et les modes 4 et 5.
    $ frac(p_X\(5\),p_X\(4\)) = frac(10-4,5) frac(5/11,6/11) = 1. $
    Les masses augmentent avant 4 et diminuent après 5.
  ]

  #page([Propriété · Moments de la loi binomiale])[
    Si $X tilde.op "Binomiale"\(n,p\)$, alors
    $ expect(X) = n p, quad Var(X) = n p(1-p). $

    Chaque indicateur $Y_i$ de succès a pour espérance $p$ et pour
    variance $p(1-p)$. Par linéarité,
    $ expect(X) = sum_(i=1)^n expect(Y_i) = n p. $

    L'indépendance des essais permet d'additionner les variances.
    $ Var(X) = sum_(i=1)^n Var(Y_i) = n p(1-p). $
  ]

  #question(corriges, [Nombre de 6 en cinq lancers])[
    On lance un dé équilibré cinq fois, de façon indépendante.
    Soit $X$ le nombre de 6 obtenus.

    + Quelle est la loi de $X$ ?
    + Calculez son espérance et sa variance. Interprétez l'espérance.
  ][
    Chaque lancer donne un 6 avec probabilité $1/6$. On compte les succès
    en cinq essais indépendants, donc $X tilde.op "Binomiale"\(5,1/6\)$.
    $ expect(X) = 5 times 1/6 = 5/6, quad Var(X) = 5 times 1/6 times 5/6 = 25/36. $

    Si on répète les séries de cinq lancers, le nombre moyen de 6 par
    série se rapproche de $5/6$.
  ]
]
