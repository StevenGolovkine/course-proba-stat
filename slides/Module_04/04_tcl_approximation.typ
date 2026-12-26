#import "../theme.typ": divider, ulaval-gray
#import "diapositives.typ": page, question, schema, prob, expect, Var

#let contenu(corriges: false) = [
  #divider[Théorème central limite]

  #page([Somme et moyenne de $n$ observations])[
    Soient $X_1,dots.h,X_n$ indépendantes, de même loi, de moyenne
    $mu$ et de variance finie $sigma^2$. On note
    $ S_n = sum_(i=1)^n X_i, quad text("et") quad overline(X)_n = frac(S_n,n). $
    On a
    $
      expect(S_n) &= n mu, quad & text("et") quad & Var(S_n) &= n sigma^2, \
      expect(overline(X)_n) &= mu, quad & text("et") quad & Var(overline(X)_n) &= frac(sigma^2,n).
    $

    Si on quadruple $n$, l'écart-type de la somme double.
    Celui de la moyenne est divisé par deux.
  ]

  #page([Théorème central limite])[
    Soient $X_1,X_2,dots.h$ des variables aléatoires indépendantes et
    de même loi, de moyenne $mu$ et de variance $0<sigma^2<oo$.

    La somme et la moyenne donnent la même variable standardisée :
    $
      Z_n = frac(S_n-n mu,sigma sqrt(n))
          = frac(overline(X)_n-mu,sigma/sqrt(n)).
    $

    Pour tout réel $z$, on a
    $ lim_(n arrow.r oo) prob(Z_n<=z) = Phi\(z\). $

    La fonction de répartition de $Z_n$ converge vers celle de la
    normale centrée réduite.
  ]

  #page([Du théorème à l'approximation])[
    Sous les hypothèses du théorème central limite, pour $n$ assez grand,
    $
      S_n approx cal(N)\(n mu,n sigma^2\) quad text("et") quad
      overline(X)_n approx cal(N)\(mu,sigma^2/n\).
    $

    Pour des seuils $s$ et $x$, on utilise
    $
      prob(S_n<=s) &approx Phi(frac(s-n mu,sigma sqrt(n))) quad text("et") quad
      prob(overline(X)_n<=x) &approx Phi(frac(x-mu,sigma/sqrt(n))).
    $

    Si les $X_i$ sont normales, les lois sont exactes pour tout $n$.
    Sinon, $n>=30$ est un repère. La précision dépend de la forme de la
    loi initiale et du seuil étudié.
  ]

  #question(corriges, [Du tirage d'une boule à la somme de deux tirages])[
    Une urne contient trois boules numérotées 1, 2 et 3. On tire au hasard
    avec remise. Soit $X_i$ le numéro obtenu au tirage $i$.

    + Donnez la loi de $X_1$.
    + Énumérez les couples ordonnés et déterminez la loi de $S_2=X_1+X_2$.
  ][
    Les trois valeurs de $X_1$ sont équiprobables. Pour $S_2$, les neuf
    couples sont équiprobables. Seuls $(1,3)$, $(2,2)$ et $(3,1)$ donnent 4.

    #schema("lois-somme-tirages-urne",
      "Les masses de la somme aux valeurs 2 à 6 sont 1, 2, 3, 2 et 1 neuvièmes.",
      largeur: 610pt,
    )
    Les sommes 2 à 6 ont pour probabilités $1/9$, $2/9$, $3/9$, $2/9$ et $1/9$.
  ]

  #question(corriges, [Urne · Standardiser la somme], type: [À développer])[
    On reprend les tirages avec remise dans l'urne de trois boules.
    Calculez $mu$ et $sigma^2$ pour un tirage, puis exprimez $Z_n$
    en fonction de $S_n$.

    Pour deux tirages, que vaut $prob(Z_2<=0)$ ?
  ][
    $ mu=frac(1+2+3,3)=2, quad sigma^2=frac(1^2+0^2+1^2,3)=2/3. $

    Ainsi, $Z_n=frac(S_n-2n,sqrt(2n/3))$. Pour $n=2$, le seuil 0
    correspond à $S_2<=4$.
    $ prob(Z_2<=0)=prob(S_2<=4)=frac(1+2+3,9)=2/3. $
  ]

  #page([Urne · Convergence vers la loi normale])[
    #schema("convergence-normale-tirages-urne",
      "Les escaliers donnent les répartitions exactes de la somme standardisée pour deux et trente tirages. La courbe lisse est Phi.",
      largeur: 625pt,
    )

    Après trente tirages, les marches sont plus petites et la courbe
    suit de plus près celle de $Phi$. Au seuil 0, la probabilité cumulée
    vaut alors environ $0.5443$, contre $Phi\(0\)=0.5$.
  ]

  #question(corriges, [Demande totale en électricité de cent usines], espace: 125pt)[
    Les demandes quotidiennes de 100 usines sont indépendantes et de
    même loi. Chacune a une moyenne de 10 kWh et un écart-type de 5 kWh.
    Soit $S$ la demande totale.

    + Quelle loi normale peut-on utiliser pour approcher celle de $S$ ?
    + Estimez la probabilité que $S$ dépasse la capacité de 1 100 kWh.
  ][
    + On additionne les moyennes et les variances.
      $ expect(S)=100 times 10=1000, quad Var(S)=100 times 5^2=2500. $
      Le théorème central limite donne $S approx cal(N)\(1000,2500\)$.
      L'écart-type du total vaut 50 kWh.
    + En standardisant le seuil de capacité, on obtient
      $ z=frac(1100-1000,50)=2, quad prob(S>1100) approx 1-Phi\(2\) approx 0.02275. $
  ]

  #divider[Approximation normale de la loi binomiale]

  #page([Propriété · Approximation d'un nombre de succès])[
    Soit $X tilde.op "Binomiale"\(n,p\)$ avec $0<p<1$. Pour $n$ assez
    grand, on approche la loi de $X$ par celle d'une variable $Y$
    de même espérance et de même variance.
    $ Y tilde.op cal(N)\(n p,n p(1-p)\). $

    Le nombre de succès est la somme de $n$ indicateurs de Bernoulli
    indépendants de paramètre $p$. Le théorème central limite s'applique
    à cette somme.

    En pratique, on vérifie que $n p>=5$ et $n(1-p)>=5$. Ces deux
    conditions portent sur les nombres moyens de succès et d'échecs.
  ]

  #page([Correction de continuité · Une masse devient une aire])[
    Pour l'approximation de la binomiale $X$ par la normale $Y$,
    on associe à chaque entier $k$ un intervalle de largeur 1 centré en $k$.

    $ prob(X=k) approx prob(k-0.5<=Y<=k+0.5). $

    #align(center, grid(
      columns: (1fr,1fr,1fr),
      stroke: 0.7pt + ulaval-gray,
      inset: 12pt,
      align: center,
      [$k-1$], grid.cell(fill: rgb("#ddecf1"))[$k$], [$k+1$],
      [$[k-1.5,k-0.5]$], [$[k-0.5,k+0.5]$], [$[k+0.5,k+1.5]$],
    ))

    Les intervalles se touchent. Pour des entiers consécutifs, on
    prend le bord gauche du premier et le bord droit du dernier.
  ]

  #page([Correction de continuité · Choisir les bornes])[
    Pour des entiers $a<=b$ et une approximation normale $Y$ de $X$,
    $
      prob(a<=X<=b) &approx prob(a-0.5<=Y<=b+0.5), \
      prob(X<=b) &approx prob(Y<=b+0.5), \
      prob(X>=a) &approx prob(Y>=a-0.5).
    $

    Pour une inégalité stricte, on trouve d'abord l'entier inclus
    le plus proche. Ainsi, $X<k$ équivaut à $X<=k-1$ et $X>k$ à $X>=k+1$.

    On standardise ensuite la borne corrigée $c$.
    $ z=frac(c-n p,sqrt(n p(1-p))). $
  ]

  #question(corriges, [Nombre d'erreurs à un examen · Plus de cinq], espace: 125pt)[
    Un étudiant effectue 100 calculs. Il se trompe avec une probabilité
    de 0.1 à chaque calcul, indépendamment des autres. Soit $X$ le nombre
    d'erreurs.

    + Vérifiez les conditions d'approximation et donnez la loi normale choisie.
    + Estimez $prob(X>5)$ avec et sans correction de continuité. Comparez
      avec la probabilité exacte.
  ][
    $X tilde.op "Binomiale"\(100,0.1\)$. On attend 10 erreurs et
    90 calculs corrects. La variance vaut 9, donc $Y tilde.op cal(N)\(10,9\)$.

    Au moins six erreurs correspondent à une borne de 5.5.
    $ prob(X>5) approx prob(Y>=5.5)=1-Phi\( -1.5\)=Phi\(1.5\) approx 0.9332. $

    Sans correction, $prob(Y>5)=Phi\(5/3\) approx 0.9522$.
    La binomiale donne
    $ prob(X>5)=1-sum_(k=0)^5 binom(100,k) 0.1^k 0.9^(100-k) approx 0.9424. $
  ]

  #question(corriges, [Nombre d'erreurs à un examen · Exactement cinq])[
    Soit $X tilde.op "Binomiale"\(100,0.1\)$ le nombre d'erreurs.
    On utilise $Y tilde.op cal(N)\(10,9\)$.

    Estimez $prob(X=5)$ avec la correction de continuité.
    Comparez le résultat à la probabilité exacte.
  ][
    On retient l'intervalle $[4.5,5.5]$. Ses bornes standardisées sont
    $frac(4.5-10,3)=-11/6$ et $frac(5.5-10,3)=-1.5$.

    $ prob(X=5) approx prob(4.5<=Y<=5.5)
      = Phi\(-1.5\)-Phi\(-11/6\) approx 0.0334. $

    La probabilité exacte est
    $ prob(X=5)=binom(100,5) 0.1^5 0.9^95 approx 0.0339. $
  ]
]
