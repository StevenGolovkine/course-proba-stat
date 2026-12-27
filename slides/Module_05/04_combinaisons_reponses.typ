#import "../theme.typ": divider
#import "diapositives.typ": page, question, expect, Var, Cov, tableau

#let contenu(corriges: false) = [
  #divider[Combinaisons linéaires]

  #page([Combinaisons linéaires · Choisir les coefficients])[
    On multiplie chaque variable par un coefficient fixé, puis on
    additionne les termes. On peut aussi ajouter une constante $a_0$ :
    $ W=a_0+sum_(i=1)^n a_i X_i. $

    - Pour un total, chaque coefficient vaut 1.
    - Pour la moyenne de $n$ variables, chacun vaut $1/n$.
    - Pour la différence $X-Y$, les coefficients sont 1 et $-1$.

    Comment les coefficients interviennent-ils dans la moyenne et
    la variance de $W$ ?
  ]

  #page([Propriété · Linéarité de l'espérance])[
    Soient $X_1,dots.h,X_n$ des variables intégrables et
    $a_0,a_1,dots.h,a_n$ des constantes. Alors
    $ expect(a_0+sum_(i=1)^n a_i X_i)=a_0+sum_(i=1)^n a_i expect(X_i). $

    Pour deux variables $X$ et $Y$ et des constantes $a$ et $b$,
    $ expect(a_0+a X+b Y)=a_0+a expect(X)+b expect(Y). $

    Chaque coefficient multiplie la moyenne correspondante.
    La formule vaut aussi lorsque les variables sont dépendantes.
  ]

  #question(corriges, [Linéarité à partir de la loi conjointe], type: [À développer])[
    Soient $X$ et $Y$ discrètes et intégrables, de masse conjointe $p$.
    Pour $a,b$ réels, on a
    $ expect(a X+b Y)=sum_x sum_y (a x+b y)p(x,y). $

    Séparez les deux termes et faites apparaître les lois marginales.
  ][
    Pour le terme en $x$, on somme d'abord sur $y$. Pour le terme en
    $y$, on somme d'abord sur $x$.
    $
      expect(a X+b Y) &= a sum_x x sum_y p(x,y) + b sum_y y sum_x p(x,y) \
        &= a sum_x x p_X\(x\)+b sum_y y p_Y\(y\) \
        &= a expect(X)+b expect(Y).
    $

    L'intégrabilité permet de réorganiser les sommes. La constante
    $a_0$ ajoute $a_0$ à l'espérance.
  ]

  #page([Propriété · Variance de deux termes])[
    Si $X$ et $Y$ ont des variances finies et si $a_0,a,b$ sont
    des constantes, alors
    $ Var(a_0+a X+b Y)=a^2 Var(X)+b^2 Var(Y)+2 a b Cov(X,Y). $

    Pour une somme et une différence, on obtient
    $
      Var(X+Y) &= Var(X)+Var(Y)+2 Cov(X,Y), \
      Var(X-Y) &= Var(X)+Var(Y)-2 Cov(X,Y).
    $

    La constante disparaît au centrage. Le coefficient de $Y$
    change de signe dans la différence, donc le terme de covariance aussi.
  ]

  #question(corriges, [D'où vient le facteur 2 ?], type: [À développer])[
    Soit $W=a_0+a X+b Y$ avec $X$ et $Y$ de variances finies.
    Posons $D_X=X-expect(X)$ et $D_Y=Y-expect(Y)$.

    Exprimez $W-expect(W)$ à l'aide de ces écarts. Développez son
    carré et prenez l'espérance.
  ][
    Par linéarité, $W-expect(W)=a D_X+b D_Y$.
    $ (W-expect(W))^2=a^2 D_X^2+2 a b D_X D_Y+b^2 D_Y^2. $

    Les deux produits croisés sont égaux, d'où le facteur 2.
    Comme $expect(D_X D_Y)=Cov(X,Y)$, on obtient
    $ Var(W)=a^2 Var(X)+2 a b Cov(X,Y)+b^2 Var(Y). $
  ]

  #page([Propriété · Variance d'une combinaison linéaire])[
    Soient $X_1,dots.h,X_n$ de variances finies et
    $a_0,a_1,dots.h,a_n$ des constantes. Pour $W=a_0+sum_(i=1)^n a_i X_i$,
    $ Var(W)=sum_(i=1)^n a_i^2 Var(X_i)
        +2 sum_(1<=i<j<=n) a_i a_j Cov(X_i,X_j). $

    Chaque paire distincte apparaît une seule fois dans la seconde
    somme. Le facteur 2 tient compte des deux produits croisés.

    Si les covariances entre variables distinctes sont nulles,
    notamment en cas d'indépendance, il reste
    $ Var(W)=sum_(i=1)^n a_i^2 Var(X_i). $
  ]

  #question(corriges, [Débits des rivières et niveau d'un lac], espace: 120pt)[
    La variation du niveau d'un lac est modélisée par
    $Y=0.6 X_1+0.5 X_2-1.6 X_3$, où les $X_i$ sont les débits de trois rivières.

    #tableau((1.6fr, 1fr, 1fr, 1fr),
      table.header([Débit], [$X_1$], [$X_2$], [$X_3$]),
      [Espérance], [$10$], [$20$], [$10$],
      [Variance], [$4$], [$16$], [$1$],
    )

    On sait que $Cov(X_1,X_2)=1.6$ et que $X_3$ est indépendant de
    chacun des deux autres débits. Calculez $expect(Y)$ et $Var(Y)$.
  ][
    La linéarité donne
    $ expect(Y)=0.6 times 10+0.5 times 20-1.6 times 10=0. $

    Par indépendance, $Cov(X_1,X_3)=Cov(X_2,X_3)=0$.
    Seule la paire $(X_1,X_2)$ contribue aux termes croisés.
    $
      Var(Y) &= 0.6^2 times 4+0.5^2 times 16+(-1.6)^2 times 1 \
        &quad +2 times 0.6 times 0.5 times 1.6 \
        &= 1.44+4+2.56+0.96=8.96.
    $
  ]

  #page([Sources et réalisation])[
    *Source du contenu.* Ces diapositives reprennent le chapitre 5,
    « Distributions conjointes », des notes de STT-1000 révisées
    par Steven Golovkine. Ce chapitre s'appuie sur les supports et les
    notes pédagogiques de Julien Miron, Anne-Sophie Charest, Thierry
    Duchesne et Emmanuelle Reny-Nolin.

    *Adaptation et figures.* Codex (OpenAI) a servi à adapter le chapitre au format des diapositives. Les diagrammes sont repris des notes de cours.

    *Composition.* Les diapositives sont compilées à partir des mêmes fichiers Typst avec le thème Metropolis de Touying.
  ]
]
