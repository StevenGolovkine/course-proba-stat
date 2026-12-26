#import "../theme.typ": divider
#import "diapositives.typ": page, question, schema, lecture-normale, prob, expect, Var

#let contenu(corriges: false) = [
  #divider[Loi normale]

  #page([Définition · Loi normale])[
    Soient $mu in bb(R)$ et $sigma>0$. La variable $X$ suit la *loi
    normale* $cal(N)\(mu,sigma^2\)$ si sa densité sur $bb(R)$ est
    $ f_X\(x\) = frac(1,sigma sqrt(2 pi)) e^(-frac(1,2)(frac(x-mu,sigma))^2). $

    Les paramètres donnent les moments.
    $ expect(X)=mu, quad Var(X)=sigma^2. $

    Le premier paramètre est le centre de la distribution. Le second
    est la *variance*. L'écart-type $sigma$ s'exprime dans l'unité de $X$.
  ]

  #page([Propriété · Forme et symétrie de la densité normale])[
    La densité de $cal(N)\(mu,sigma^2\)$ est symétrique autour de $mu$.
    Elle atteint son maximum en $mu$ et tend vers 0 aux deux extrémités.
    Ses points d'inflexion sont $mu-sigma$ et $mu+sigma$.

    #schema("densite-repartition-loi-normale",
      "Les lois de moyennes 0, 0 et 2 ont pour variances 1, 2 et 2. À chaque moyenne, la répartition vaut 0.5.",
      largeur: 580pt,
    )
    La médiane est $mu$. Pour chaque courbe, $F_X\(mu\)=1/2$.
  ]

  #page([Définition · Loi normale centrée réduite])[
    La *loi normale centrée réduite*, ou standard, a pour moyenne 0 et
    pour écart-type 1. Pour $Z tilde.op cal(N)\(0,1\)$ et $z in bb(R)$,
    $
      phi.alt\(z\) = frac(1,sqrt(2 pi)) e^(-z^2/2),
      quad Phi\(z\) = prob(Z<=z) = integral_(-oo)^z phi.alt\(u\) dif u.
    $

    La densité $phi.alt$ est symétrique. La fonction de répartition
    $Phi$ donne l'aire à gauche du seuil.
    $ Phi\(-z\)=1-Phi\(z\), quad prob(Z>z)=1-Phi\(z\). $

    Comme $prob(Z=z)=0$, on peut inclure ou exclure le seuil.
  ]

  #question(corriges, [Normaliser la densité normale], type: [À développer])[
    Soit $I = integral_(-oo)^oo e^(-z^2/2) dif z$.

    Écrivez $I^2$ comme une intégrale sur le plan et passez aux
    coordonnées polaires. Quelle constante rend l'aire totale égale à 1 ?
  ][
    En posant $z=r cos(theta)$ et $w=r sin(theta)$, on obtient
    $
      I^2 &= integral_(bb(R)^2) e^(-(z^2+w^2)/2) dif z dif w \
          &= integral_0^(2 pi) integral_0^oo e^(-r^2/2) r dif r dif theta \
          &= 2 pi [-e^(-r^2/2)]_0^oo = 2 pi.
    $
    Comme $I>0$, la constante cherchée est $1/sqrt(2 pi)$.
    Pour la loi générale, $z=(x-mu)/sigma$ donne $dif x=sigma dif z$.
  ]

  #question(corriges, [Calculer les moments de la normale standard], type: [À développer])[
    Soit $Z tilde.op cal(N)\(0,1\)$. Pourquoi l'intégrale de
    $z phi.alt\(z\)$ sur $bb(R)$ est-elle nulle ?

    Utilisez $phi.alt'\(z\)=-z phi.alt\(z\)$ pour calculer $expect(Z^2)$
    par intégration par parties.
  ][
    La fonction $z phi.alt\(z\)$ est impaire et absolument intégrable,
    donc $expect(Z)=0$.
    $
      expect(Z^2) &= -integral_(-oo)^oo z phi.alt'\(z\) dif z \
        &= [-z phi.alt\(z\)]_(-oo)^oo + integral_(-oo)^oo phi.alt\(z\) dif z = 1.
    $
    Le terme de bord est nul. Ainsi $Var(Z)=1$. Pour $X=mu+sigma Z$,
    on retrouve $expect(X)=mu$ et $Var(X)=sigma^2$.
  ]

  #page([Lire la table de la normale centrée réduite])[
    #grid(
      columns: (1fr, 490pt),
      column-gutter: 18pt,
      align: horizon,
      [
        *Lire $Phi\(z\)$*

        Repérez les unités et les dixièmes de $z$ dans la colonne de gauche.

        L'en-tête donne les centièmes. La case commune donne l'aire à gauche.

        Pour $z=1.15$, lisez la ligne 1.1 et la colonne 0.05.
      ],
      schema("table-normale-centree-reduite",
        "Table de Phi à cinq décimales. La ligne 1.1 et la colonne 0.05 donnent 0.87493.",
        largeur: 490pt,
      ),
    )
  ]

  #question(corriges, [Lire une probabilité dans la table normale])[
    Soit $Z tilde.op cal(N)\(0,1\)$.

    + Quelle est la probabilité $prob(Z<=1.28)$ ?
    + Comment encadrer $prob(Z<=0.936)$ avec la table au centième ?
  ][
    + Le seuil $1.28=1.2+0.08$ donne la ligne 1.2 et la colonne 0.08.
      On lit $Phi\(1.28\) approx 0.89973$.
    + Comme $0.93 < 0.936 < 0.94$ et que $Phi$ est croissante,
      $ Phi\(0.93\) < Phi\(0.936\) < Phi\(0.94\). $
      Les deux valeurs lues sont environ $0.82381$ et $0.82639$.
  ]

  #lecture-normale(corriges, [Aire à gauche de 1.15],
    [Hachurez la région correspondant à $Z<1.15$ et calculez sa probabilité.],
    "aire-normale-gauche-115", "Aire à gauche de 1.15.",
  )[
    Le seuil $1.15=1.1+0.05$ donne la ligne 1.1 et la colonne 0.05.
    $ prob(Z<1.15)=Phi\(1.15\) approx 0.87493. $
  ]

  #lecture-normale(corriges, [Aire à droite de 1.15],
    [Hachurez la région correspondant à $Z>1.15$. Comment utiliser la table ?],
    "aire-normale-droite-115", "Aire à droite de 1.15.",
  )[
    On prend le complément de l'aire à gauche du seuil.
    $ prob(Z>1.15)=1-Phi\(1.15\) approx 1-0.87493=0.12507. $
  ]

  #lecture-normale(corriges, [Aire entre 0.4 et 2.12],
    [Hachurez la région correspondant à $0.4<Z<2.12$ et calculez sa probabilité.],
    "aire-normale-intervalle-04-212", "Aire entre 0.4 et 2.12.",
  )[
    On retranche l'aire à gauche de 0.4 de l'aire à gauche de 2.12.
    $ prob(0.4<Z<2.12)=Phi\(2.12\)-Phi\(0.4\) approx 0.98300-0.65542=0.32758. $
  ]

  #lecture-normale(corriges, [Aire à gauche de −1.4],
    [Calculez $prob(Z< -1.4)$ à l'aide de la symétrie. Indiquez la région sur le dessin.],
    "aire-normale-gauche-moins-14", "Aire à gauche de moins 1.4.",
  )[
    Par symétrie, l'aire à gauche de $-1.4$ égale l'aire à droite de $1.4$.
    $ prob(Z< -1.4)=1-Phi\(1.4\) approx 1-0.91924=0.08076. $
  ]

  #lecture-normale(corriges, [Aire entre −1.3 et 1.98],
    [Dessinez l'aire entre $-1.3$ et $1.98$. Calculez la probabilité correspondante.],
    "aire-normale-intervalle-moins-13-198", "Aire entre moins 1.3 et 1.98.",
  )[
    On utilise $Phi\(-1.3\)=1-Phi\(1.3\) approx 1-0.90320=0.09680$.
    $ prob(-1.3<Z<1.98)=Phi\(1.98\)-Phi\(-1.3\) approx 0.97615-0.09680=0.87935. $
  ]

  #lecture-normale(corriges, [Aire centrale à deux écarts-types],
    [Que vaut $prob(abs(Z)<2)$ ? Identifiez les deux bornes et hachurez la région.],
    "aire-normale-intervalle-moins-2-2", "Aire centrale entre moins 2 et 2.",
  )[
    La condition $abs(Z)<2$ équivaut à $-2<Z<2$. Par symétrie,
    $ prob(abs(Z)<2)=2 Phi\(2\)-1 approx 2 times 0.97725-1=0.95450. $
  ]

  #lecture-normale(corriges, [Quantile · Aire à gauche],
    [Quel seuil $c$ vérifie $prob(Z<c)=0.78$ ? Placez-le sur le dessin et estimez-le au centième.],
    "quantile-normale-aire-gauche", "Aire de 0.78 à gauche du seuil c.",
  )[
    On cherche 0.78 dans le corps de la table. Les valeurs voisines sont
    $ Phi\(0.77\) approx 0.77935, quad Phi\(0.78\) approx 0.78230. $
    La plus proche donne $c approx 0.77$.
  ]

  #lecture-normale(corriges, [Quantile · Aire à droite],
    [Quel seuil $c$ vérifie $prob(Z>c)=0.943$ ? Placez-le sur le dessin et estimez-le au centième.],
    "quantile-normale-aire-droite", "Aire de 0.943 à droite du seuil c.",
  )[
    La symétrie donne $prob(Z>c)=Phi\(-c\)$. Comme
    $Phi\(1.58\) approx 0.94295$, on obtient $-c approx 1.58$.

    Le seuil cherché est donc $c approx -1.58$.
  ]

  #page([Théorème · Standardisation d'une variable normale])[
    Soit $X tilde.op cal(N)\(mu,sigma^2\)$ avec $sigma>0$. La variable
    $ Z = frac(X-mu,sigma) tilde.op cal(N)\(0,1\) $
    mesure l'écart à la moyenne en nombre d'écarts-types.

    Pour tout réel $x$, la standardisation donne
    $ F_X\(x\)=prob(X<=x)=Phi(frac(x-mu,sigma)). $

    Pour un quantile, on lit d'abord $z$ dans la table, puis on revient
    à l'unité de $X$ par $x=mu+sigma z$.
  ]

  #question(corriges, [Justifier la standardisation], type: [À développer])[
    Pour $X tilde.op cal(N)\(mu,sigma^2\)$ avec $sigma>0$, posez
    $Z=(X-mu)/sigma$. Exprimez l'événement ${Z<=z}$ à l'aide de $X$.

    Dans l'intégrale de la densité, posez $t=mu+sigma u$.
    Quelle fonction de répartition obtenez-vous ?
  ][
    Comme $sigma>0$, on a $Z<=z$ si et seulement si $X<=mu+sigma z$.
    $
      prob(Z<=z) &= integral_(-oo)^(mu+sigma z) f_X\(t\) dif t \
        &= integral_(-oo)^z sigma f_X\(mu+sigma u\) dif u \
        &= integral_(-oo)^z phi.alt\(u\) dif u = Phi\(z\).
    $
    Le facteur $sigma$ du changement de variable simplifie le facteur
    $1/sigma$ de la densité. L'égalité vaut pour tout $z in bb(R)$.
  ]

  #question(corriges, [Masse des camions · Probabilités])[
    La masse $X$ d'un camion suit une loi normale de moyenne 50 tonnes
    et d'écart-type 10 tonnes.

    + Quelle est la probabilité qu'un camion pèse plus de 70 tonnes ?
    + Quelle proportion des camions pèse entre 40 et 60 tonnes ?
  ][
    Avec $Z=(X-50)/10$, le seuil de 70 tonnes donne $z=2$.
    $ prob(X>70)=prob(Z>2)=1-Phi\(2\) approx 0.0228. $

    Les seuils de 40 et 60 tonnes donnent $-1$ et $1$.
    $ prob(40<X<60)=Phi\(1\)-Phi\(-1\)=2 Phi\(1\)-1 approx 0.6827. $
  ]

  #question(corriges, [Masse des camions · Quantiles])[
    La masse $X$ d'un camion suit une loi normale de moyenne 50 tonnes
    et d'écart-type 10 tonnes.

    + Quelle masse dépasse celle de 97.5 % des camions ?
    + Quelle masse est dépassée par 97.5 % des camions ?
  ][
    + On cherche $m$ tel que $prob(X<m)=0.975$. La table donne
      $z approx 1.96$, donc $m approx 50+10 times 1.96=69.6$ tonnes.
    + On cherche $m$ tel que $prob(X>m)=0.975$. L'aire à gauche est
      $0.025$, donc $z approx -1.96$ et $m approx 30.4$ tonnes.

    Les deux seuils sont symétriques autour de 50 tonnes.
  ]

  #page([Théorème · Combinaison de normales indépendantes])[
    Soient $X_1,dots.h,X_n$ mutuellement indépendantes, avec
    $X_i tilde.op cal(N)\(mu_i,sigma_i^2\)$ et $sigma_i>0$ pour tout $i$.
    Soient $a_1,dots.h,a_n$ des réels dont au moins un est non nul.

    La combinaison linéaire $Y=sum_(i=1)^n a_i X_i$ suit la loi
    $cal(N)\(mu_Y,sigma_Y^2\)$, où
    $ mu_Y=sum_(i=1)^n a_i mu_i, quad sigma_Y^2=sum_(i=1)^n a_i^2 sigma_i^2. $

    On utilise la linéarité de l'espérance et l'indépendance pour
    additionner les variances. Les poids sont au carré dans la variance.
  ]

  #question(corriges, [Somme de deux normales centrées], type: [À développer], espace: 120pt)[
    Soient $U$ et $V$ deux normales centrées indépendantes de variances
    $v_1,v_2>0$. Par convolution, la densité de leur somme est
    $
      f_(U+V)\(s\) = frac(1,2 pi sqrt(v_1 v_2))
        integral_(-oo)^oo exp(-frac(1,2) (frac(t^2,v_1) + frac((s-t)^2,v_2))) dif t.
    $
    Complétez le carré en $t$ pour identifier la loi de $U+V$.
  ][
    Posons $v=v_1+v_2$ et $tau^2=v_1 v_2/v$ avec $tau>0$. Alors
    $ frac(t^2,v_1)+frac((s-t)^2,v_2)
        = frac((t-v_1 s/v)^2,tau^2)+frac(s^2,v). $

    Le changement de variable $z=(t-v_1 s/v)/tau$ donne
    $
      f_(U+V)\(s\) &= frac(tau e^(-s^2/(2 v)),2 pi sqrt(v_1 v_2))
        integral_(-oo)^oo e^(-z^2/2) dif z \
        &= frac(1,sqrt(2 pi v)) e^(-s^2/(2 v)).
    $
    L'intégrale vaut $sqrt(2 pi)$. On reconnaît la loi $cal(N)\(0,v_1+v_2\)$.
  ]

  #question(corriges, [Rendement d'un portefeuille], espace: 125pt)[
    Un portefeuille contient 20 % de titres ABC, 30 % de titres EFG et
    50 % de titres WXY. Les rendements $A,E,W$ sont indépendants et
    normaux, de variance 0.09 et de moyennes respectives 0.12, 0.15 et 0.18.

    + Donnez la loi du rendement $R$ du portefeuille.
    + Quelle est la probabilité que $R$ dépasse 0.17 ?
  ][
    Le rendement $R=0.2 A+0.3 E+0.5 W$ est normal par indépendance.
    $
      expect(R) &= 0.2 times 0.12+0.3 times 0.15+0.5 times 0.18=0.159, \
      Var(R) &= (0.2^2+0.3^2+0.5^2) times 0.09=0.0342.
    $
    Ainsi, $R tilde.op cal(N)\(0.159,0.0342\)$ et
    $ z=frac(0.17-0.159,sqrt(0.0342)) approx 0.0595,
      quad prob(R>0.17)=1-Phi\(z\) approx 0.4763. $
    Avec la table, $z approx 0.06$ donne $1-0.52392 approx 0.4761$.
  ]
]
