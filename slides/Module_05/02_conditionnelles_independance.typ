#import "../theme.typ": divider
#import "diapositives.typ": page, question, prob, expect, Var, tableau, reseaux

#let contenu(corriges: false) = [
  #divider[Lois conditionnelles]

  #page([Définition · Lois conditionnelles])[
    Pour deux variables discrètes $X$ et $Y$, on fixe la valeur connue
    et on calcule les masses de l'autre variable.

    Si $p_X\(x\)>0$, la *loi de $Y$ sachant $X=x$* est donnée par
    $ p_(Y divides x)(y)=prob(Y=y divides X=x)=frac(p(x,y),p_X\(x\)). $

    Si $p_Y\(y\)>0$, la *loi de $X$ sachant $Y=y$* est donnée par
    $ p_(X divides y)(x)=prob(X=x divides Y=y)=frac(p(x,y),p_Y\(y\)). $

    Le dénominateur est la probabilité de l'événement connu.
    On divise par le total de la ligne $x$ ou de la colonne $y$.
  ]

  #question(corriges, [Pourquoi la somme des masses vaut-elle 1 ?], type: [À développer])[
    Soit $x$ tel que $p_X\(x\)>0$. On divise chaque masse de la ligne
    $x$ par le total de cette ligne.

    Montrez que les masses obtenues forment une loi de probabilité
    sur les valeurs de $Y$.
  ][
    Chaque masse conditionnelle est positive ou nulle puisque
    $p(x,y)>=0$ et $p_X\(x\)>0$.

    La valeur de $x$ est fixée. Le dénominateur est donc le même
    pour toute la somme.
    $
      sum_y p_(Y divides x)(y)
        &= sum_y frac(p(x,y),p_X\(x\)) \
        &= frac(sum_y p(x,y),p_X\(x\))=frac(p_X\(x\),p_X\(x\))=1.
    $
  ]

  #question(corriges, [Pannes · La loi de $Y$ sachant $X=2$], espace: 120pt)[
    #reseaux([
      Les deux maisons de $cal(X)$ sont sans courant.

      Donnez la loi de $Y$ dans ce cas. Quelle est la probabilité
      qu'une seule maison de $cal(Y)$ soit touchée ? Au moins deux ?
    ])
  ][
    On divise la ligne $x=2$ par son total, $p_X\(2\)=0.25$.
    $ prob(Y=1 divides X=2)=frac(p(2,1),p_X\(2\))=frac(0.05,0.25)=0.20. $

    #tableau((1.6fr, 1fr, 1fr, 1fr, 1fr, 1fr),
      table.header([$y$], [$0$], [$1$], [$2$], [$3$], [Total]),
      [$p(2,y)$], [$0.10$], [$0.05$], [$0.05$], [$0.05$], [$0.25$],
      [$p_(Y divides 2)(y)$], [$0.40$], [$0.20$], [$0.20$], [$0.20$], [$1$],
    )

    $ prob(Y>=2 divides X=2)=0.20+0.20=0.40. $
  ]

  #question(corriges, [Pannes · Inverser le conditionnement], espace: 120pt)[
    #reseaux([
      Une seule maison de $cal(Y)$ est touchée. Quelle est la
      probabilité que les deux maisons de $cal(X)$ le soient aussi ?

      Comparez avec $prob(Y=1 divides X=2)$.
    ])
  ][
    #reseaux([
      La case $(2,1)$ reste la même. Le total de la colonne $y=1$
      vaut $0.30$.
      $ prob(X=2 divides Y=1)=frac(0.05,0.30)=1/6. $
    ], selection: ((2,1),(3,1)))

    Dans l'autre sens, le total de la ligne $x=2$ vaut $0.25$.
    $ prob(Y=1 divides X=2)=frac(0.05,0.25)=1/5. $
  ]

  #page([Définition · Espérance conditionnelle])[
    Soit $p_X\(x\)>0$. L'*espérance conditionnelle* de $Y$ sachant
    $X=x$ est la moyenne calculée avec la loi de $Y$ dans ce cas.
    Si elle existe,
    $ expect(Y divides X=x)=sum_y y p_(Y divides x)(y). $

    Plus généralement, pour une fonction $g$ dont l'espérance
    conditionnelle existe,
    $ expect(g(Y) divides X=x)=sum_y g(y) p_(Y divides x)(y). $

    Pour les moments de $X$ sachant $Y=y$, on utilise les masses
    $p_(X divides y)(x)$ lorsque $p_Y\(y\)>0$.
  ]

  #page([Définition · Variance conditionnelle])[
    Si $p_X\(x\)>0$ et que le moment conditionnel d'ordre deux
    est fini, la *variance conditionnelle* de $Y$ sachant $X=x$
    mesure sa dispersion autour de sa moyenne conditionnelle.

    $ Var(Y divides X=x)=expect(Y^2 divides X=x)-(expect(Y divides X=x))^2. $

    On obtient le premier terme en choisissant $g(y)=y^2$.
    $ expect(Y^2 divides X=x)=sum_y y^2 p_(Y divides x)(y). $

    Les deux moments utilisent la même loi conditionnelle.
  ]

  #question(corriges, [Moments conditionnels du nombre de pannes])[
    Les deux maisons de $cal(X)$ sont sans courant. Voici la loi de
    $Y$ sachant $X=2$.

    #tableau((1.5fr, 1fr, 1fr, 1fr, 1fr),
      table.header([$y$], [$0$], [$1$], [$2$], [$3$]),
      [$p_(Y divides 2)(y)$], [$0.40$], [$0.20$], [$0.20$], [$0.20$],
    )

    Combien de maisons de $cal(Y)$ sont touchées en moyenne ?
    Quelle est la variance de ce nombre ?
  ][
    On pondère d'abord les comptes, puis leurs carrés.
    $
      expect(Y divides X=2) &= 0 times 0.40+(1+2+3) times 0.20=1.20, \
      expect(Y^2 divides X=2) &= 0^2 times 0.40+(1^2+2^2+3^2) times 0.20=2.80.
    $

    On soustrait le carré de la moyenne conditionnelle.
    $ Var(Y divides X=2)=2.80-1.20^2=1.36. $
  ]

  #divider[Indépendance]

  #page([Définition · Indépendance de deux événements])[
    Deux événements $A$ et $B$ sont *indépendants* si et seulement si
    $ prob(A inter B)=prob(A)prob(B). $

    Lorsque $prob(B)>0$, on peut diviser les deux membres par $prob(B)$.
    La condition d'indépendance équivaut alors à
    $ prob(A divides B)=prob(A). $

    Apprendre que $B$ s'est produit laisse la probabilité de $A$
    à la même valeur.
  ]

  #question(corriges, [Indépendance de deux événements liés aux pannes], espace: 120pt)[
    #reseaux([
      $ E_1=\{X=2\}, quad E_2=\{Y>=1\}. $

      Ces deux événements sont-ils indépendants ? Justifiez à partir
      du tableau.
    ])
  ][
    #reseaux([
      $ prob(E_1)=0.25, $
      $ prob(E_2)=1-0.40=0.60. $

      L'intersection correspond aux trois cases surlignées.
    ], selection: ((2,1),(2,2),(2,3)))

    $ prob(E_1 inter E_2)=0.05+0.05+0.05=0.15=0.25 times 0.60. $

    Les événements sont indépendants. On retrouve aussi
    $prob(E_2 divides E_1)=0.15/0.25=0.60$.
  ]

  #page([Définition · Indépendance de deux variables discrètes])[
    Deux variables discrètes $X$ et $Y$ sont *indépendantes*,
    ce qu'on note $X perp Y$, si et seulement si, pour tout couple $(x,y)$,
    $ p(x,y)=p_X\(x\)p_Y\(y\). $

    On compare chaque masse au produit des deux totaux correspondants.
    Une seule case où l'égalité échoue suffit à établir la dépendance.

    En cas d'indépendance, pour tous ensembles de valeurs $C$ et $D$,
    $
      prob(X in C,Y in D) &= sum_(x in C) sum_(y in D) p_X\(x\)p_Y\(y\) \
        &= prob(X in C)prob(Y in D).
    $
  ]

  #page([Théorème · Indépendance et lois conditionnelles])[
    Soient $X$ et $Y$ deux variables discrètes. Les trois conditions
    suivantes sont équivalentes :

    + $X$ et $Y$ sont indépendantes.
    + Pour tout $x$ tel que $p_X\(x\)>0$ et pour tout $y$,
      $ p_(Y divides x)(y)=p_Y\(y\). $
    + Pour tout $y$ tel que $p_Y\(y\)>0$ et pour tout $x$,
      $ p_(X divides y)(x)=p_X\(x\). $

    Il suffit de vérifier l'une des deux conditions sur les lois
    conditionnelles.
  ]

  #question(corriges, [Retrouver la règle du produit], type: [À développer])[
    Supposons que $p_(Y divides x)(y)=p_Y\(y\)$ pour tout $y$ et
    tout $x$ tel que $p_X\(x\)>0$.

    Montrez que $p(x,y)=p_X\(x\)p_Y\(y\)$ pour tous les couples.
    Comment traiter une ligne dont le total vaut zéro ?
  ][
    Si $p_X\(x\)>0$, on multiplie la masse conditionnelle par le
    total de la ligne.
    $ p(x,y)=p_X\(x\)p_(Y divides x)(y)=p_X\(x\)p_Y\(y\). $

    Si $p_X\(x\)=0$, toutes les masses de la ligne sont nulles
    puisque leur somme vaut 0 et qu'elles sont positives ou nulles.
    Les deux membres valent donc 0.

    La règle du produit vaut pour tous les couples. Réciproquement,
    on retrouve la loi conditionnelle en divisant par le total positif.
  ]

  #question(corriges, [Les nombres de pannes sont-ils indépendants ?], espace: 120pt)[
    #reseaux([
      Les événements $X=2$ et $Y>=1$ sont indépendants.

      Les variables $X$ et $Y$ le sont-elles aussi ?
      Justifiez votre réponse.
    ])
  ][
    #reseaux([
      La case $(0,3)$ donne $p(0,3)=0$. Le produit des marges vaut
      $ p_X\(0\)p_Y\(3\)=0.40 times 0.15=0.06. $
    ], selection: ((0,3),(0,4),(3,3)))

    Cette seule case établit la dépendance. On peut aussi comparer
    $ prob(Y=3 divides X=0)=frac(0,0.40)=0, quad prob(Y=3)=0.15. $
  ]

  #question(corriges, [Deux lois conjointes pour les mêmes marges], espace: 125pt)[
    $X$ prend les valeurs 1, 2, 3 et 4 avec les masses $1/3$, $1/3$,
    $1/6$ et $1/6$. Les valeurs 4 et 5 de $Y$ sont équiprobables.

    Ces marges déterminent-elles la loi conjointe ? Construisez une loi
    où $X$ et $Y$ sont indépendantes, puis une autre où $Y$ est
    déterminée par $X$.
  ][
    #set text(size: 21pt)
    Sous indépendance, on partage chaque ligne en deux. Dans le second
    modèle, on pose $Y=4$ pour $X$ impair et $Y=5$ pour $X$ pair.

    #tableau((0.7fr, 1fr, 1fr, 1fr, 1fr, 1fr),
      table.header(
        table.cell(rowspan: 2)[$x$],
        table.cell(colspan: 2)[Modèle indépendant],
        table.cell(colspan: 2)[Modèle dépendant],
        table.cell(rowspan: 2)[$p_X\(x\)$],
        [$y=4$], [$y=5$], [$y=4$], [$y=5$],
      ),
      [$1$], [$1/6$], [$1/6$], [$1/3$], [$0$], [$1/3$],
      [$2$], [$1/6$], [$1/6$], [$0$], [$1/3$], [$1/3$],
      [$3$], [$1/12$], [$1/12$], [$1/6$], [$0$], [$1/6$],
      [$4$], [$1/12$], [$1/12$], [$0$], [$1/6$], [$1/6$],
      [$p_Y\(y\)$], [$1/2$], [$1/2$], [$1/2$], [$1/2$], [$1$],
    )

    Les marges coïncident, mais $p(1,4)$ vaut $1/6$ dans le premier
    modèle et $1/3$ dans le second.
  ]
]
