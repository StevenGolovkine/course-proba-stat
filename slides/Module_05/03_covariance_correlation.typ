#import "../theme.typ": divider
#import "diapositives.typ": page, question, prob, expect, Var, Cov, Corr, schema, tableau, reseaux

#let contenu(corriges: false) = [
  #divider[Covariance et corrélation]

  #page([Définition · Covariance])[
    Soient $X$ et $Y$ de variances finies, de moyennes $mu_X$ et $mu_Y$.
    La *covariance* est l'espérance du produit de leurs écarts à la moyenne :
    $ Cov(X,Y)=expect((X-mu_X)(Y-mu_Y)). $

    Dans le cas discret, chaque couple contribue selon sa probabilité.
    $ Cov(X,Y)=sum_x sum_y (x-mu_X)(y-mu_Y) p(x,y). $

    Les formules de covariance, de corrélation et de combinaison
    linéaire s'appliquent aussi aux variables continues qui possèdent
    les moments nécessaires.
  ]

  #page([Quel signe pour le produit des écarts ?])[
    #grid(
      columns: (1fr, 410pt),
      column-gutter: 20pt,
      align: horizon,
      [
        Le produit $(x-mu_X)(y-mu_Y)$ est positif si les deux valeurs
        sont du même côté de leur moyenne.

        Il est négatif pour des écarts de sens opposés et nul si
        l'une des valeurs égale sa moyenne.
      ],
      schema("signe-produit-ecarts",
        "Le produit est positif en haut à droite et en bas à gauche, négatif dans les deux autres quadrants.", 410pt),
    )

    Une covariance positive indique que les contributions positives
    dominent. Le poids de chaque couple dépend de l'ampleur des deux
    écarts et de la probabilité du couple.
  ]

  #page([Propriété · Formule de calcul de la covariance])[
    Si $X$ et $Y$ ont des variances finies, alors
    $ Cov(X,Y)=expect(X Y)-expect(X)expect(Y). $

    Le produit $X Y$ est intégrable puisque $2 abs(X Y)<=X^2+Y^2$.
    Les lois marginales donnent les deux moyennes. Pour la moyenne du
    produit, on utilise la loi conjointe.

    Dans le cas discret,
    $ expect(X Y)=sum_x sum_y x y p(x,y). $
  ]

  #question(corriges, [Développer le produit des écarts], type: [À développer])[
    Soient $X$ et $Y$ de variances finies, de moyennes $mu_X$ et $mu_Y$.

    En développant $(X-mu_X)(Y-mu_Y)$, retrouvez la formule de calcul
    de la covariance. Où intervient la linéarité de l'espérance ?
  ][
    On développe le produit, puis on prend l'espérance terme à terme.
    $
      Cov(X,Y) &= expect((X-mu_X)(Y-mu_Y)) \
        &= expect(X Y)-mu_Y expect(X)-mu_X expect(Y)+mu_X mu_Y \
        &= expect(X Y)-mu_X mu_Y \
        &= expect(X Y)-expect(X)expect(Y).
    $

    Les moyennes sont des constantes et sortent de l'espérance.
  ]

  #page([Propriétés · Covariance et changements d'échelle])[
    Pour $X$ et $Y$ de variances finies et $a,b,c,d$ réels,
    $
      Cov(a X+c,b Y+d) &= a b Cov(X,Y), \
      Cov(X,Y) &= Cov(Y,X), \
      Cov(X,X) &= Var(X).
    $

    Les deux nouveaux écarts sont $a(X-mu_X)$ et $b(Y-mu_Y)$.
    Le produit est donc multiplié par $a b$.

    La symétrie découle de la commutativité du produit.
    Pour une même variable, le produit est le carré de l'écart.
  ]

  #question(corriges, [Changer l'unité de temps], type: [À développer])[
    On mesure une température $X$ en degrés Celsius et un temps $Y$
    en secondes. Les deux variances sont finies.

    Quelle est l'unité de $Cov(X,Y)$ ? Comment la covariance change-t-elle
    si on exprime le temps en minutes ?
  ][
    L'unité de la covariance est le produit des unités de $X$ et de $Y$.
    Ici, il s'agit de degrés Celsius multipliés par des secondes.

    En minutes, le temps est $Y/60$. La propriété de changement
    d'échelle donne
    $ Cov(X,Y/60)=frac(1,60) Cov(X,Y). $

    La covariance est divisée par 60. Son unité devient le degré Celsius
    multiplié par la minute.
  ]

  #page([Propriété · Covariance de variables indépendantes])[
    Si $X$ et $Y$ sont indépendantes et de variances finies, alors
    $ Cov(X,Y)=0. $

    Par indépendance, $expect(X Y)=expect(X)expect(Y)$.
    Dans le cas discret, on peut séparer les deux sommes.
    $
      expect(X Y) &= sum_x sum_y x y p_X\(x\)p_Y\(y\) \
        &= (sum_x x p_X\(x\))(sum_y y p_Y\(y\)) \
        &= expect(X)expect(Y).
    $

    La formule de calcul de la covariance donne alors zéro.
  ]

  #page([Définition · Coefficient de corrélation])[
    Soient $X$ et $Y$ de variances finies et strictement positives,
    d'écarts-types $sigma_X$ et $sigma_Y$. Leur *coefficient de
    corrélation* est
    $ rho=Corr(X,Y)=frac(Cov(X,Y),sigma_X sigma_Y), quad -1<=rho<=1. $

    Le coefficient est sans unité et a le même signe que la covariance.
    Il mesure l'association *linéaire* entre les deux variables.

    Avec $U=frac(X-mu_X,sigma_X)$ et $V=frac(Y-mu_Y,sigma_Y)$, on obtient
    $ expect(U)=expect(V)=0, quad expect(U^2)=expect(V^2)=1, quad expect(U V)=rho. $
  ]

  #question(corriges, [Pourquoi la corrélation est-elle bornée ?], type: [À développer])[
    Soient $U$ et $V$ les versions standardisées de $X$ et $Y$.
    On sait que $expect(U^2)=expect(V^2)=1$ et $expect(U V)=rho$.

    Développez les carrés de $U+V$ et de $U-V$. Utilisez leurs
    espérances pour montrer que $-1<=rho<=1$.
  ][
    Les deux carrés sont positifs ou nuls. Par linéarité,
    $
      0<=expect((U+V)^2) &= expect(U^2)+2 expect(U V)+expect(V^2)=2+2 rho, \
      0<=expect((U-V)^2) &= expect(U^2)-2 expect(U V)+expect(V^2)=2-2 rho.
    $

    La première inégalité donne $rho>=-1$. La seconde donne $rho<=1$.
    $ -1<=rho<=1. $
  ]

  #page([Propriété · Corrélation parfaite])[
    Soient $X$ et $Y$ de variances finies et strictement positives,
    de corrélation $rho$. Si $abs(rho)=1$, alors, avec probabilité 1,
    $ Y=mu_Y+rho frac(sigma_Y,sigma_X)(X-mu_X). $

    En effet, une variable positive ou nulle d'espérance nulle vaut
    zéro avec probabilité 1.

    - Pour $rho=1$, on a $expect((U-V)^2)=0$, donc $V=U$.
    - Pour $rho=-1$, on a $expect((U+V)^2)=0$, donc $V=-U$.

    Les couples sont sur une droite passant par $(mu_X,mu_Y)$.
    Le signe de $rho$ donne le signe de sa pente.
  ]

  #page([Lire quatre nuages de points])[
    #grid(
      columns: (1fr, 455pt),
      column-gutter: 18pt,
      align: horizon,
      [
        Les axes ont la même échelle. Dans chaque panneau,
        les couples sont équiprobables.

        En haut, les tendances linéaires sont de sens opposés.

        En bas, la grille et la courbe en U ont toutes deux
        une corrélation nulle. Que peut-on dire de l'indépendance ?
      ],
      schema("nuages-correlation",
        "En haut, deux tendances de corrélations -0.8 et 0.8. En bas, une grille et une courbe en U de corrélation nulle.", 455pt),
    )
  ]

  #question(corriges, [Grille et courbe en U], type: [À développer])[
    Dans la grille, toutes les combinaisons des valeurs de $X$ et de $Y$
    sont équiprobables. Sur la courbe en U, les valeurs opposées de $X$
    sont équiprobables et donnent la même valeur de $Y$.

    Expliquez pourquoi les deux corrélations sont nulles.
    Dans quel cas $X$ détermine-t-il $Y$ ?
  ][
    *Grille.* Avec $m$ valeurs de $X$ et $n$ valeurs de $Y$, chaque
    couple a une masse $1/(m n)=(1/m)(1/n)$. Les variables sont
    indépendantes, donc la covariance et la corrélation sont nulles.

    *Courbe en U.* La symétrie donne $mu_X=0$. Les couples $(x,y)$ et
    $(-x,y)$ apportent des contributions opposées à la covariance.
    $ x(y-mu_Y)p(x,y)+(-x)(y-mu_Y)p(-x,y)=0. $

    La corrélation est nulle alors que $X$ détermine entièrement $Y$.
  ]

  #question(corriges, [Pannes · Loi du produit $W=X Y$], espace: 120pt)[
    #reseaux([
      Pour chaque case, calculez le produit $x y$.

      Regroupez les cases qui donnent le même produit et trouvez la
      loi de $W=X Y$.
    ])
  ][
    Pour $W=0$, on retient la ligne $x=0$ et les deux autres cases de
    la colonne $y=0$. Pour $W=2$, deux cases contribuent.
    $
      prob(W=0) &= prob(X=0)+p(1,0)+p(2,0)=0.40+0.10+0.10=0.60, \
      prob(W=2) &= p(1,2)+p(2,1)=0.05+0.05=0.10.
    $

    #tableau((1.6fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
      table.header([$w$], [$0$], [$1$], [$2$], [$3$], [$4$], [$6$]),
      [$prob(W=w)$], [$0.60$], [$0.10$], [$0.10$], [$0.10$], [$0.05$], [$0.05$],
    )
    Les six masses s'additionnent à 1.
  ]

  #question(corriges, [Pannes · Covariance des deux comptes], espace: 120pt)[
    #reseaux([
      Calculez les deux moyennes et l'espérance du produit $X Y$.
      Vous pouvez utiliser la loi de $W$.

      Que vaut $Cov(X,Y)$ ?
    ])
  ][
    Les marges donnent
    $
      expect(X) &= 1 times 0.35+2 times 0.25=0.85, \
      expect(Y) &= 1 times 0.30+2 times 0.15+3 times 0.15=1.05.
    $

    En pondérant chaque produit par sa masse, on obtient
    $ expect(X Y)=1 times 0.10+2 times 0.10+3 times 0.10+4 times 0.05+6 times 0.05=1.10. $

    $ Cov(X,Y)=1.10-0.85 times 1.05=0.2075. $
  ]

  #question(corriges, [Pannes · Corrélation des deux comptes], espace: 120pt)[
    #reseaux([
      On a $Cov(X,Y)=0.2075$.

      Calculez les deux variances, puis la corrélation. Interprétez
      son signe.
    ])
  ][
    Les deux variances se calculent à partir des marges.
    $
      Var(X) &= 1^2 times 0.35+2^2 times 0.25-0.85^2=0.6275, \
      Var(Y) &= 1^2 times 0.30+2^2 times 0.15+3^2 times 0.15-1.05^2=1.1475.
    $

    $ Corr(X,Y)=frac(Cov(X,Y),sqrt(Var(X) Var(Y)))
      =frac(0.2075,sqrt(0.6275 times 1.1475)) approx 0.2445. $

    Les deux comptes tendent à s'écarter de leurs moyennes dans le même sens.
  ]
]
