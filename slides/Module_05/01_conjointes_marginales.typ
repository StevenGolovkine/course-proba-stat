#import "../theme.typ": divider
#import "diapositives.typ": page, question, prob, expect, reseaux

#let contenu(corriges: false) = [
  #page([Deux réseaux, une seule observation])[
    Le réseau $cal(X)$ alimente deux maisons et le réseau $cal(Y)$ en
    alimente trois. À un instant donné, on compte les maisons sans courant.

    - $X$ désigne le nombre de maisons touchées dans $cal(X)$.
    - $Y$ désigne le nombre de maisons touchées dans $cal(Y)$.

    Les couples $(0,2)$ et $(2,0)$ donnent le même total $X+Y=2$.
    Dans le premier cas, les deux maisons touchées sont dans $cal(Y)$.
    Dans le second, elles sont dans $cal(X)$.

    *Que peut-on apprendre en conservant les deux comptes ?*
  ]

  #page([Définition · Vecteur aléatoire discret])[
    Un *vecteur aléatoire* $(X_1,dots.h,X_n)$ est une liste ordonnée
    de variables aléatoires définies sur le même espace échantillonnal
    $cal(U)$. Chaque $X_i$ est une composante du vecteur.

    À chaque résultat $e in cal(U)$ correspond une réalisation
    $ (X_1\(e\),dots.h,X_n\(e\)). $

    Le vecteur est *discret* si l'ensemble de ses réalisations possibles
    est fini ou dénombrable. C'est le cas lorsque toutes ses composantes
    sont discrètes.

    Par exemple, les débits de quatre rivières mesurés au même instant
    forment un vecteur de quatre composantes.
  ]

  #question(corriges, [Quelles valeurs peuvent se produire ensemble ?], type: [À développer])[
    Pour les deux réseaux, $X in \{0,1,2\}$ et $Y in \{0,1,2,3\}$.
    On relève maintenant $X$ et le total $T=X+Y$.

    + Le couple $(X,T)=(2,1)$ est-il possible ?
    + Pour chaque valeur de $X$, donnez les valeurs possibles de $T$.
  ][
    Comme $0<=Y<=3$, les deux comptes vérifient $X<=T<=X+3$.
    Le couple $(2,1)$ est impossible puisque $T$ serait inférieur à $X$.

    $
      X=0 &quad arrow.r quad T in \{0,1,2,3\}, \
      X=1 &quad arrow.r quad T in \{1,2,3,4\}, \
      X=2 &quad arrow.r quad T in \{2,3,4,5\}.
    $

    Pour chaque valeur de $X$, on ajoute successivement 0, 1, 2 et 3.
  ]

  #divider[Lois conjointes et marginales]

  #page([Définition · Fonction de masse conjointe])[
    La *loi conjointe* de deux variables discrètes $X$ et $Y$ est la
    loi du couple $(X,Y)$. Sa fonction de masse $p$ vérifie
    $ p(x,y)=prob((X,Y)=(x,y))=prob(X=x,Y=y). $

    La virgule indique que les deux conditions sont réunies. On a
    $ p(x,y)>=0, quad sum_x sum_y p(x,y)=1. $

    Les couples distincts sont incompatibles. Pour tout ensemble $A$
    de couples, on additionne leurs masses.
    $ prob((X,Y) in A)=sum_((x,y) in A) p(x,y). $
  ]

  #question(corriges, [Pannes dans deux réseaux · Lire une case], espace: 120pt)[
    #reseaux([
      La ligne $x$ et la colonne $y$ donnent la masse $p(x,y)$.

      Vérifiez que la somme vaut 1. Interprétez $p(0,2)$ et $p(0,3)$.
    ], totaux: false)
  ][
    #reseaux([
      Les trois totaux de lignes donnent
      $ 0.40+0.35+0.25=1. $

      Les masses sont toutes positives ou nulles.
    ], selection: ((0,2),(0,3)))

    La probabilité que seules deux maisons de $cal(Y)$ soient touchées
    vaut $p(0,2)=0.05$. Dans ce modèle, $p(0,3)=0$.
  ]

  #question(corriges, [Pannes dans deux réseaux · Regrouper les cases], espace: 120pt)[
    #reseaux([
      Repérez les couples qui réalisent chaque événement, puis calculez
      les probabilités.

      + $X+Y=1$
      + $X<=1$ et $Y>=2$
    ], totaux: false)
  ][
    #reseaux([
      Pour $X+Y=1$, les deux couples sont $(0,1)$ et $(1,0)$.
      $ prob(X+Y=1)=0.15+0.10=0.25. $
    ], selection: ((0,1),(1,0)))

    Pour $X<=1$ et $Y>=2$, on retient les lignes 0 et 1 et les colonnes 2 et 3.
    $
      prob(X<=1,Y>=2) &= p(0,2)+p(0,3)+p(1,2)+p(1,3) \
        &= 0.05+0+0.05+0.10=0.20.
    $
  ]

  #page([Définition · Lois marginales])[
    Les *lois marginales* sont les lois de $X$ et de $Y$ prises
    séparément. À partir de la masse conjointe $p$, on obtient
    $
      p_X\(x\) &= prob(X=x)=sum_y p(x,y), \
      p_Y\(y\) &= prob(Y=y)=sum_x p(x,y).
    $

    On fixe $x$ et on additionne les cases de la *ligne* $x$ pour
    obtenir $p_X\(x\)$. Pour $p_Y\(y\)$, on additionne les cases
    de la *colonne* $y$.

    Chaque case est comptée une fois dans chaque loi marginale.
    $ sum_x p_X\(x\)=sum_y p_Y\(y\)=1. $
  ]

  #question(corriges, [Probabilités marginales des pannes], espace: 120pt)[
    #reseaux([
      Complétez les marges du tableau.

      Quelle est la probabilité que toutes les maisons de $cal(X)$
      aient du courant ? Et dans $cal(Y)$ ?
    ], totaux: false)
  ][
    #reseaux([
      La dernière colonne donne la loi de $X$ et la dernière ligne,
      celle de $Y$.
    ], selection: ((0,4),(3,0)))

    $
      p_X\(0\) &= 0.20+0.15+0.05+0=0.40, \
      p_Y\(0\) &= 0.20+0.10+0.10=0.40.
    $
    Chaque réseau a une probabilité de 0.40 d'alimenter toutes ses maisons.
  ]

  #question(corriges, [Pannes · Probabilité et moyenne à partir des marges], espace: 120pt)[
    #reseaux([
      + Quelle est la probabilité qu'au moins deux maisons de $cal(Y)$
        soient touchées ?
      + Combien de maisons sont touchées en moyenne dans $cal(X)$ ?
    ])
  ][
    + On additionne les masses de 2 et de 3 dans la loi de $Y$.
      $ prob(Y>=2)=p_Y\(2\)+p_Y\(3\)=0.15+0.15=0.30. $
    + On pondère chaque valeur de $X$ par sa masse marginale.
      $ expect(X)=sum_x x p_X\(x\)=0 times 0.40+1 times 0.35+2 times 0.25=0.85. $

    Le nombre moyen de maisons touchées dans $cal(X)$ vaut 0.85.
  ]
]
