#import "../theme.typ": divider
#import "diapositives.typ": page, prob, expect, Var, question

#let contenu(corriges: false) = [
  #page([Que compte-t-on ?])[
    On lance une pièce. On appelle *succès* l'issue qui nous intéresse,
    ici pile, et *échec* l'autre issue. Comparons deux expériences.

    #grid(
      columns: (1fr, 1fr),
      column-gutter: 28pt,
      [
        *Dix lancers*

        Combien de piles obtient-on ? Le nombre de lancers est fixé.
      ],
      [
        *Jusqu'au premier succès*

        Combien de lancers faut-il pour obtenir pile ? Le nombre de
        succès à atteindre est fixé.
      ],
    )

    La variable aléatoire choisie détermine la question à laquelle
    répond la loi. Sa fonction de masse donne la probabilité de chaque valeur.
  ]

  #page([Rappels · Trois identités utiles])[
    #set par(spacing: 0.5em)
    Pour tout entier $n >= 0$ et tous réels $x$ et $y$, le théorème du binôme donne
    $ (x+y)^n = sum_(k=0)^n binom(n,k) x^k y^(n-k). $
    #v(1em)
    Pour $r$ réel, les sommes géométriques vérifient les identités suivantes.
    $
      sum_(k=0)^n r^k = frac(1-r^(n+1),1-r) quad "si" r != 1,
      quad sum_(k=0)^oo r^k = frac(1,1-r) quad "si" abs(r) < 1.
    $
    Si $r=1$, la somme finie vaut $n+1$.
    #v(1em)
    Pour tout réel $x$, on a aussi
    $ e^x = sum_(k=0)^oo frac(x^k,k!). $
  ]

  #page([Indépendance de deux variables discrètes])[
    Deux variables discrètes $X$ et $Y$ sont *indépendantes* si
    l'observation de $X$ ne change pas la loi de $Y$.

    Pour tout $x$ tel que $prob(X=x)>0$ et pour tout $y$,
    $ prob(Y=y divides X=x) = prob(Y=y). $

    On note $X perp Y$. On peut aussi vérifier cette propriété en
    échangeant les rôles de $X$ et de $Y$.
  ]

  #question(corriges, [Indépendance d'un dé et d'une pièce])[
    On lance un dé équilibré à six faces et une pièce équilibrée.
    Les douze couples de résultats sont équiprobables.

    Soit $X$ le numéro du dé et $Y$ l'indicateur de l'obtention de face.
    La loi de $Y$ dépend-elle du numéro obtenu au dé ?
  ][
    Pour chaque numéro $x$, deux couples donnent $X=x$. Un seul donne
    face et l'autre donne pile. Pour $y=0$ ou $y=1$,
    $ prob(Y=y divides X=x) = frac(1/12,2/12) = 1/2 = prob(Y=y). $

    La loi de $Y$ est la même pour les six valeurs de $X$. Les deux
    variables sont donc indépendantes.
  ]

  #page([Propriétés · Espérance et variance d'une somme])[
    Soit $S = X_1 + dots.h.c + X_n$.

    Si les espérances sont finies, la linéarité donne
    $ expect(S) = sum_(i=1)^n expect(X_i). $
    Cette égalité vaut aussi pour des variables dépendantes.

    Si les variances sont finies et que les variables sont indépendantes
    deux à deux, alors
    $ Var(S) = sum_(i=1)^n Var(X_i). $
  ]

  #divider[Loi de Bernoulli]

  #page([Définition · Loi de Bernoulli])[
    Un seul essai donne un succès avec probabilité $p in [0,1]$ et un
    échec avec probabilité $q = 1-p$.

    L'indicateur $X$ vaut 1 en cas de succès et 0 en cas d'échec.
    Il suit la *loi de Bernoulli* de paramètre $p$.
    $ X tilde.op "Bernoulli"\(p\). $

    Sa fonction de masse est
    $
      p_X\(x\) = prob(X=x) = cases(
        1-p & "si " x=0,
        p & "si " x=1,
        0 & "sinon",
      ).
    $
  ]

  #page([Propriété · Moments de la loi de Bernoulli])[
    Si $X tilde.op "Bernoulli"\(p\)$, avec $0 <= p <= 1$, alors
    $ expect(X) = p, quad Var(X) = p(1-p). $

    L'espérance est la moyenne pondérée des deux valeurs.
    $ expect(X) = 0 times (1-p) + 1 times p = p. $

    Comme $0^2 = 0$ et $1^2 = 1$, on a $X^2 = X$. Ainsi,
    $ Var(X) = expect(X^2) - [expect(X)]^2 = p - p^2 = p(1-p). $
  ]

  #question(corriges, [Obtenir un 6 lors d'un lancer de dé])[
    On lance un dé équilibré à six faces. On pose $X=1$ si on obtient
    6 et $X=0$ sinon.

    + Quelle est la loi de $X$ ?
    + Que valent son espérance et sa variance ?
  ][
    Une face sur six donne un succès. On a donc
    $ X tilde.op "Bernoulli"\(1/6\), quad prob(X=0) = 5/6. $

    Les moments de la loi de Bernoulli donnent
    $ expect(X) = 1/6, quad Var(X) = 1/6 times 5/6 = 5/36. $
  ]
]
