#import "../theme.typ": divider
#import "diapositives.typ": page, prob, expect, Var, question, schema

#let contenu(corriges: false) = [
  #divider[Loi de Poisson]

  #page([Définition · Loi de Poisson])[
    Une variable $X$ suit une loi de Poisson de paramètre $mu>0$ si,
    pour tout entier $k>=0$,
    $ prob(X=k) = frac(mu^k e^(-mu),k!). $

    On note $X tilde.op "Poisson"\(mu\)$. La masse est nulle ailleurs.
    Pour $mu=0$, la variable vaut 0 avec probabilité 1.

    La série exponentielle donne la somme des masses pour $mu>0$.
    $ sum_(k=0)^oo prob(X=k) = e^(-mu) sum_(k=0)^oo frac(mu^k,k!) = 1. $
  ]

  #page([Propriété · Moments de la loi de Poisson])[
    Si $X tilde.op "Poisson"\(mu\)$, avec $mu>=0$, alors
    $ expect(X) = mu, quad Var(X) = mu. $

    L'écart-type vaut $sqrt(mu)$. Le paramètre $mu$ désigne le nombre
    moyen d'événements dans l'intervalle ou la région étudiée.

    Pour $mu=0$, les deux moments sont nuls. Pour $mu>0$, on peut
    calculer les moments en simplifiant les factorielles dans les sommes.
  ]

  #question(corriges, [Calculer les moments de Poisson], type: [À développer])[
    Supposons $mu>0$. Calculez $expect(X)$ et $expect(X(X-1))$ en utilisant
    $ k/k! = frac(1,(k-1)!) quad "et" quad frac(k(k-1),k!) = frac(1,(k-2)!) $
    pour $k>=1$ et $k>=2$, respectivement. Déduisez-en $Var(X)$.
  ][
    En décalant l'indice de sommation d'une puis de deux unités,
    $
      expect(X) &= mu e^(-mu) sum_(j=0)^oo frac(mu^j,j!) = mu, \
      expect(X(X-1)) &= mu^2 e^(-mu) sum_(j=0)^oo frac(mu^j,j!) = mu^2.
    $
    On utilise $X^2 = X(X-1)+X$ pour obtenir
    $ Var(X) = mu^2 + mu - mu^2 = mu. $
  ]

  #page([Loi de Poisson · Moyenne et dispersion])[
    #schema("masses-loi-poisson",
      "Les pointillés marquent les moyennes 5 et 10. Sur les mêmes échelles, la loi de moyenne 10 est plus étalée.",
    )
    Les pointillés indiquent les moyennes. L'écart-type passe de
    $sqrt(5)$ à $sqrt(10)$ quand la moyenne passe de 5 à 10.
  ]

  #page([Propriété · Somme de variables de Poisson indépendantes])[
    Soient $X_1,dots.h,X_m$ des variables indépendantes telles que
    $X_i tilde.op "Poisson"\(mu_i\)$ pour tout $i$, avec $mu_i>=0$.
    Alors
    $ X_1 + dots.h.c + X_m tilde.op "Poisson"\(mu_1 + dots.h.c + mu_m\). $

    Cette propriété permet de réunir des comptages indépendants.
    Si un paramètre est nul, la variable correspondante vaut 0
    avec probabilité 1.
  ]

  #question(corriges, [Additionner deux comptages], type: [À développer])[
    Soient $X_1$ et $X_2$ deux variables de Poisson indépendantes de
    paramètres $mu_1,mu_2>0$. Fixez un entier $k>=0$.

    Quels couples $(j,k-j)$ donnent une somme de $k$ ?
    Utilisez le théorème du binôme pour calculer $prob(X_1+X_2=k)$.
  ][
    Les couples correspondent à $j=0,dots.h,k$. Par indépendance,
    $
      prob(X_1+X_2=k) &= sum_(j=0)^k prob(X_1=j) prob(X_2=k-j) \
        &= frac(e^(-(mu_1+mu_2)),k!) sum_(j=0)^k binom(k,j) mu_1^j mu_2^(k-j) \
        &= frac(e^(-(mu_1+mu_2)) (mu_1+mu_2)^k,k!).
    $
    C'est la masse de la loi de Poisson de paramètre $mu_1+mu_2$.
  ]

  #page([Théorème · Loi des événements rares])[
    Soit $X_n tilde.op "Binomiale"\(n,p_n\)$. Supposons que, lorsque
    $n$ tend vers l'infini,
    $ p_n arrow.r 0 quad "et" quad n p_n arrow.r mu > 0. $

    Alors, pour tout entier $k>=0$ *fixé*,
    $ lim_(n arrow.r oo) prob(X_n=k) = frac(mu^k e^(-mu),k!). $

    Pour un grand nombre d'essais et une faible probabilité de succès,
    on peut donc approcher la loi binomiale par une loi de Poisson.

    Comme repère pratique, on peut utiliser l'approximation lorsque 
    $ n>=20 quad text("et") quad p<=0.05. $
  ]

  #question(corriges, [Passer de la binomiale à la loi de Poisson],
      type: [À développer], espace: 115pt)[
    Pour $k$ fixé et $n$ assez grand, la masse binomiale s'écrit
    $
      prob(X_n=k) = frac((n p_n)^k,k!)
      (product_(j=0)^(k-1) (1-j/n)) (1-p_n)^n (1-p_n)^(-k).
    $
    Que devient chaque facteur ? Utilisez $ln(1-u)/u arrow.r -1$
    lorsque $u$ tend vers 0.
  ][
    Le premier facteur tend vers $mu^k/k!$. Le produit de $k$ termes
    et le facteur $(1-p_n)^(-k)$ tendent vers 1. Pour $k=0$, le produit
    vide vaut 1.

    Pour le facteur restant,
    $ n ln(1-p_n) = n p_n frac(ln(1-p_n),p_n) arrow.r -mu. $
    Donc $(1-p_n)^n arrow.r e^(-mu)$. En multipliant les limites,
    on obtient $mu^k e^(-mu)/k!$.
  ]

  #question(corriges, [Approximer la probabilité d'aucun succès])[
    On réalise 100 essais indépendants, chacun avec probabilité de succès
    0.02. Soit $X$ le nombre de succès.

    + Quelle loi de Poisson peut-on utiliser pour approximer la loi de $X$ ?
    + Comparez cette approximation et la valeur exacte de $prob(X=0)$.
  ][
    Pour $X tilde.op "Binomiale"\(100,0.02\)$, on choisit
    $Y tilde.op "Poisson"\(2\)$ puisque $n p=100 times 0.02 = 2$.
    $
      prob(Y=0) &= e^(-2) approx 0.1353, \
      prob(X=0) &= (1-0.02)^100 approx 0.1326.
    $
    L'approximation dépasse ici la valeur exacte d'environ 0.0027.
    Le repère $n>=20$ et $p<=0.05$ ne garantit pas une précision donnée.
  ]

  #page([Définition · Processus de Poisson homogène])[
    Pour $t>=0$, soit $N(t)$ le nombre d'événements dans $]0,t]$,
    avec $N(0)=0$. Ce comptage suit un *processus de Poisson homogène*
    de taux $lambda>0$ si les deux conditions suivantes sont satisfaites :

    + Pour tout $s>=0$ et toute durée $t>0$, le nombre d'événements
      dans $]s,s+t]$ suit la loi
      $ N(s+t)-N(s) tilde.op "Poisson"\(lambda t\). $
    + Les comptages sur des intervalles disjoints sont indépendants.

    Le taux $lambda$ donne le nombre moyen d'événements par unité de temps.
    Sur une durée $t$, la moyenne vaut $mu=lambda t$.
  ]

  #question(corriges, [Nombre d'appels reçus], espace: 125pt)[
    Deux lignes téléphoniques reçoivent des appels selon des processus de
    Poisson homogènes et indépendants de taux 2 et 3 appels par heure.

    + Sur la deuxième ligne, donnez les lois des comptages de 9 h à 10 h,
      de 10 h à 11 h et de 9 h à 11 h.
    + Quelle est la loi du total des appels sur les deux lignes de 9 h à 10 h ?
  ][
    + Sur la ligne 2, chacun des créneaux d'une heure donne une loi de
      Poisson de paramètre 3. Les comptages sont indépendants car les
      créneaux sont disjoints. Sur deux heures, le paramètre vaut
      $3 times 2 = 6$.
    + Sur une heure, les deux lignes donnent des comptages indépendants
      de paramètres 2 et 3. Leur somme suit une loi de Poisson de
      paramètre $2+3=5$.
  ]
]
