#import "../theme.typ": divider
#import "diapositives.typ": page, question, schema, prob, expect, Var

#let contenu(corriges: false) = [
  #page([Quelle loi pour quelle mesure ?])[
    Une puissance, une durée de vie et une masse peuvent prendre
    toutes les valeurs d'un intervalle. Pour une variable à densité,
    la probabilité d'un intervalle est une aire :

    $ prob(u < X <= v) = integral_u^v f_X\(x\) dif x = F_X\(v\) - F_X\(u\). $

    - *Loi uniforme.* Deux intervalles de même longueur sont équiprobables
      à l'intérieur du support.
    - *Lois exponentielle et gamma.* On attend un ou plusieurs événements.
    - *Loi de Weibull.* Le risque peut varier avec l'âge.
    - *Loi normale.* On modélise des mesures ou on approche la loi d'une somme.
  ]

  #divider[Loi uniforme]

  #page([Définition · Loi uniforme sur un intervalle])[
    Soient $a<b$ deux réels. La variable $X$ suit la *loi uniforme*
    sur $[a,b]$, notée $X tilde.op U\(a,b\)$, si sa densité est
    $ f_X\(x\) = cases(1/(b-a) & "si " a<=x<=b, 0 & "sinon"). $

    Le rectangle de base $b-a$ a une aire totale de 1. Pour
    $a <= u <= v <= b$, la probabilité dépend seulement de la longueur
    de l'intervalle.
    $ prob(u<=X<=v) = frac(v-u,b-a). $
  ]

  #page([Propriété · Répartition de la loi uniforme])[
    Si $X tilde.op U\(a,b\)$ avec $a<b$, alors
    $ F_X\(x\) = cases(0 & "si " x<a, (x-a)/(b-a) & "si " a<=x<b, 1 & "si " x>=b). $

    #schema("densite-repartition-loi-uniforme",
      "Sur [1, 3], la densité vaut 1/2 et la répartition croît linéairement de 0 à 1.",
      largeur: 530pt,
    )
  ]

  #page([Propriété · Moments de la loi uniforme])[
    Si $X tilde.op U\(a,b\)$ avec $a<b$, alors
    $ expect(X) = frac(a+b,2), quad Var(X) = frac((b-a)^2,12). $

    L'espérance est le milieu de l'intervalle. Si on double la longueur
    de l'intervalle, la variance est multipliée par quatre.

    Le calcul de la variance passe par le second moment.
    $ Var(X) = expect(X^2) - [expect(X)]^2. $
  ]

  #question(corriges, [Calculer les moments par intégration], type: [À développer])[
    Soit $X tilde.op U\(a,b\)$ avec $a<b$. Intégrez $x f_X\(x\)$
    et $x^2 f_X\(x\)$ sur le support.

    Déduisez la variance en simplifiant la différence des deux termes.
  ][
    $
      expect(X) &= frac(1,b-a) integral_a^b x dif x
        = frac(b^2-a^2,2(b-a)) = frac(a+b,2), \
      expect(X^2) &= frac(1,b-a) integral_a^b x^2 dif x
        = frac(b^3-a^3,3(b-a)) = frac(a^2+a b+b^2,3).
    $
    En soustrayant le carré de l'espérance, on obtient
    $ Var(X) = frac(a^2+a b+b^2,3) - frac((a+b)^2,4) = frac((b-a)^2,12). $
  ]

  #question(corriges, [Puissance demandée à un processeur])[
    La puissance $X$ demandée par une tâche suit une loi uniforme
    sur $[1.5,2]$, en unités de puissance.

    + Quelle est la probabilité de dépasser 1.8 unité ?
    + Quelle est la puissance moyenne demandée ?
  ][
    + On rapporte la longueur de $[1.8,2]$ à celle de $[1.5,2]$.
      $ prob(X>1.8) = frac(2-1.8,2-1.5) = 0.4. $
    + Le milieu de l'intervalle donne la puissance moyenne.
      $ expect(X) = frac(1.5+2,2) = 1.75. $
  ]

  #divider[Loi exponentielle]

  #page([Du comptage au temps d'attente])[
    Les passages de bateaux suivent un processus de Poisson homogène
    de taux $lambda>0$. À partir d'un instant fixé, on observe deux
    quantités :

    - $N(t)$ compte les passages pendant les $t$ prochaines unités
      de temps. Sa loi est $"Poisson"\(lambda t\)$.
    - $T$ mesure l'attente jusqu'au prochain bateau.

    Attendre plus de $t$ signifie qu'aucun bateau n'est passé pendant
    cette durée. Pour $t>=0$,
    $ prob(T>t) = prob(N(t)=0) = e^(-lambda t). $
  ]

  #page([Définition · Loi exponentielle])[
    Soit $lambda>0$. La variable $X$ suit la *loi exponentielle*
    de taux $lambda$, notée $X tilde.op "Exp"\(lambda\)$, si
    $ f_X\(x\) = cases(lambda e^(-lambda x) & "si " x>=0, 0 & "si " x<0). $

    La densité est non négative. Son aire totale vaut
    $ integral_0^oo lambda e^(-lambda x) dif x = [-e^(-lambda x)]_0^oo = 1. $

    Le taux s'exprime en événements par unité de temps.
  ]

  #page([Propriété · Répartition et survie exponentielles])[
    Soit $X tilde.op "Exp"\(lambda\)$ avec $lambda>0$. La répartition
    et la survie sont complémentaires.
    $
      F_X\(x\) = cases(0 & "si " x<0, 1-e^(-lambda x) & "si " x>=0),
      quad S_X\(x\) = 1-F_X\(x\).
    $

    Pour $x>=0$, $S_X\(x\) = prob(X>x) = e^(-lambda x)$.
    Pour $0<=u<v$, on soustrait les deux probabilités de survie.
    $ prob(u<X<v) = e^(-lambda u)-e^(-lambda v). $

    Si $u<0<v$, on remplace $u$ par 0. Si $v<=0$, la probabilité est nulle.
  ]

  #page([Loi exponentielle · Effet du taux])[
    #schema("densite-repartition-loi-exponentielle",
      "Les taux 0.5, 1 et 1.5 donnent des répartitions qui atteignent 1 de plus en plus vite.",
    )
    À seuil $x>0$ fixé, un taux plus élevé augmente la probabilité
    d'avoir déjà observé le premier événement. L'attente moyenne diminue.
  ]

  #page([Propriété · Moments de la loi exponentielle])[
    Si $X tilde.op "Exp"\(lambda\)$ avec $lambda>0$, alors
    $ expect(X) = 1/lambda, quad Var(X) = 1/lambda^2. $

    Une intégration par parties donne les deux premiers moments.
    $
      expect(X) &= integral_0^oo x lambda e^(-lambda x) dif x = 1/lambda, \
      expect(X^2) &= integral_0^oo x^2 lambda e^(-lambda x) dif x
        = 2/lambda expect(X) = 2/lambda^2.
    $
    Les termes de bord s'annulent. La variance vaut $2/lambda^2 - 1/lambda^2$.
  ]

  #question(corriges, [Temps d'attente et nombre de bateaux])[
    Les passages de bateaux suivent un processus de Poisson homogène.
    L'attente moyenne jusqu'au prochain bateau est de trois heures.

    + Quelle est la probabilité d'attendre plus de six heures ?
    + Quelle est la probabilité de compter exactement quatre passages
      en quinze heures ?
  ][
    Le taux est $lambda=1/3$ par heure.

    + Pour $T tilde.op "Exp"\(1/3\)$, on obtient
      $ prob(T>6) = e^(-6/3) = e^(-2) approx 0.1353. $
    + Pour $N(15) tilde.op "Poisson"\(5\)$, le paramètre est $15/3=5$.
      $ prob(N(15)=4) = frac(e^(-5) 5^4,4!) approx 0.1755. $
  ]

  #page([Théorème · Absence de mémoire])[
    Soit $X$ une variable à densité à valeurs positives. Elle suit une
    loi exponentielle si et seulement si, pour tous $s,t>=0$ tels que
    $prob(X>s)>0$,
    $ prob(X>s+t divides X>s) = prob(X>t). $

    Sachant que l'attente a dépassé $s$, le temps restant $X-s$ a la même
    loi que l'attente initiale.

    Comment retrouver la loi de $X$ à partir de cette seule propriété ?
    On peut chercher une équation pour la fonction de survie.
  ]

  #question(corriges, [Justifier l'absence de mémoire], type: [À développer])[
    Soit $X tilde.op "Exp"\(lambda\)$ avec $lambda>0$. Pour $s,t>=0$,
    comparez les événements ${X>s+t}$ et ${X>s}$.

    Calculez la probabilité conditionnelle en utilisant la survie.
  ][
    Comme ${X>s+t} subset.eq {X>s}$, leur intersection est ${X>s+t}$.
    De plus, $prob(X>s)=e^(-lambda s)>0$. Ainsi,
    $
      prob(X>s+t divides X>s) &= frac(prob(X>s+t),prob(X>s)) \
        &= frac(e^(-lambda(s+t)),e^(-lambda s)) = e^(-lambda t) = prob(X>t).
    $
  ]

  #page([Absence de mémoire · Réciproque])[
    Posons $S(t)=prob(X>t)$. L'absence de mémoire donne, pour $s,t>=0$,
    $ S(s+t)=S(s) S(t). $
    Si $S(s)=0$, l'égalité reste vraie puisque $S$ est décroissante.

    Comme $S$ est continue et $S(0)=1$, pour tout $t>=0$ et $n$
    assez grand, $S(t)=S(t/n)^n>0$.

    Ainsi $g(t)=-ln(S(t))$ est continue et vérifie $g(s+t)=g(s)+g(t)$.
    Avec $lambda=g(1)$, on obtient $g(t)=lambda t$ sur les rationnels
    positifs, puis sur $[0,oo[$ par continuité.

    Comme $S(t)$ tend vers 0, on a $lambda>0$. Donc $S(t)=e^(-lambda t)$.
  ]

  #question(corriges, [Durée de vie résiduelle d'une ampoule])[
    La durée de vie $X$ d'une ampoule est exponentielle de moyenne
    1 000 heures. L'ampoule fonctionne toujours après 500 heures.

    Quelle est la probabilité qu'elle fonctionne encore pendant au moins
    1 000 heures supplémentaires ?
  ][
    Le taux vaut $1/1000$ par heure. L'âge à atteindre est de 1 500 heures.
    Comme $X$ a une densité, l'égalité au seuil a une probabilité nulle.

    Par absence de mémoire,
    $
      prob(X>=1500 divides X>500) &= prob(X>=1000) \
        &= e^(-1000/1000) = e^(-1) approx 0.3679.
    $
  ]
]
