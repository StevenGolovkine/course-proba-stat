#import "../theme.typ": divider, ulaval-gray
#import "diapositives.typ": page, prob, expect, Var, question

#let contenu(corriges: false) = [
  #divider[Choisir une loi selon le problème]

  #page([Quelle quantité est fixée ?])[
    Pour les quatre premières lignes, les essais sont indépendants et
    la probabilité de succès $p$ reste constante.

    #set text(size: 20pt)
    #table(
      columns: (1fr, 1.65fr, 1.25fr),
      inset: (x: 7pt, y: 6pt),
      stroke: 0.6pt + ulaval-gray.lighten(65%),
      table.header([*Ce qui est fixé*], [*Ce que mesure $X$*], [*Loi et paramètres*]),
      [Un essai], [Indicateur du succès], [Bernoulli, $p$],
      [$n$ essais], [Nombre de succès], [Binomiale, $n$ et $p$],
      [Un succès], [Essais jusqu'au premier succès inclus], [Géométrique, $p$],
      [$r$ succès], [Essais jusqu'au $r$-ième succès inclus], [Binomiale négative, $r$ et $p$],
      [Durée ou volume $t$], [Nombre d'événements à taux constant $lambda$], [Poisson, $mu=lambda t$],
    )
  ]

  #question(corriges, [Quatre à six tirs jusqu'au premier succès])[
    Chaque tir atteint la cible avec probabilité $1/3$, indépendamment
    des autres. Soit $X$ le nombre de tirs jusqu'au premier succès inclus.

    Quelle est la probabilité que le premier succès survienne au quatrième,
    au cinquième ou au sixième tir ?
  ][
    La variable $X$ suit la loi géométrique de paramètre $1/3$. On
    additionne les trois masses correspondant aux rangs demandés.
    $
      prob(4<=X<=6) &= sum_(k=4)^6 (2/3)^(k-1) times 1/3 \
        &= 8/81 + 16/243 + 32/729 = 152/729 approx 0.2085.
    $
    On peut aussi retrancher $prob(X>6)$ de $prob(X>3)$.
  ]

  #question(corriges, [Nombre de tirs jusqu'à un ou cinq succès], espace: 125pt)[
    Chaque tir atteint la cible avec probabilité $1/3$, indépendamment
    des autres. On compte tous les tirs, y compris le dernier succès.

    + En moyenne, combien de tirs faut-il pour atteindre la cible une fois ?
    + Combien en faut-il en moyenne pour l'atteindre cinq fois ?
    + Quelle est la probabilité d'avoir besoin de plus de six tirs pour
      atteindre la cible cinq fois ?
  ][
    + Si $X$ compte les tirs jusqu'au premier succès, alors
      $X tilde.op "Géométrique"\(1/3\)$ et $expect(X)=3$.
    + Pour cinq succès, $Y tilde.op "NB"\(5,1/3\)$ et $expect(Y)=15$.
    + Il faut au moins cinq tirs. Le complément de ${Y>6}$ regroupe
      les deux cas $Y=5$ et $Y=6$.
      $
        prob(Y>6) &= 1 - prob(Y=5) - prob(Y=6) \
          &= 1 - (1/3)^5 - binom(5,4)(1/3)^5 (2/3)
          = 716/729 approx 0.9822.
      $
  ]

  #question(corriges, [Score attendu à un examen à choix multiples])[
    Un examen comporte 20 questions, chacune avec cinq choix dont un
    seul est correct. On répond au hasard et indépendamment à chaque question.
    Une bonne réponse rapporte 10 points et une mauvaise retire 2 points.

    Quel score obtient-on en moyenne ?
  ][
    Le nombre $X$ de bonnes réponses suit la loi binomiale de paramètres
    $20$ et $1/5$, donc $expect(X)=20 times 1/5=4$.

    Les $20-X$ mauvaises réponses font perdre deux points chacune.
    $ S = 10 X - 2(20-X) = 12 X - 40. $
    Par linéarité, le score moyen vaut
    $ expect(S) = 12 expect(X)-40 = 12 times 4 - 40 = 8 "points". $
  ]

  #question(corriges, [Nombre de bulles d'air dans le béton])[
    Le nombre de bulles dans un volume de béton suit une loi de Poisson.
    On compte en moyenne une bulle par 10 m³. On étudie un pavé de 20 m³.

    + Combien de bulles contient-il en moyenne ?
    + Quelle est la probabilité qu'il contienne au moins une bulle ?
  ][
    + Le volume étudié est deux fois plus grand que le volume de référence.
      Le nombre $X$ de bulles suit la loi de Poisson de paramètre
      $mu=20 times 1/10 = 2$. Son espérance est de deux bulles.
    + L'événement complémentaire est l'absence de bulles.
      $ prob(X>=1) = 1-prob(X=0) = 1-e^(-2) approx 0.8647. $
  ]

  #question(corriges, [Revenu d'un contrat avec une prime])[
    Une entreprise reçoit 25 000 dollars pour développer un logiciel
    de prise de rendez-vous. Si elle le termine à temps, elle reçoit
    une prime de 5 000 dollars. La probabilité de respecter le délai est 0.2.

    Calculez l'espérance et la variance du revenu.
  ][
    Soit $X$ l'indicateur du respect du délai. Sa loi est une Bernoulli
    de paramètre 0.2, donc $expect(X)=0.2$ et $Var(X)=0.2 times 0.8=0.16$.

    Le revenu en dollars est $R=25 thin 000 + 5 thin 000 X$.
    $
      expect(R) &= 25 thin 000 + 5 thin 000 times 0.2 = 26 thin 000, \
      Var(R) &= (5 thin 000)^2 times 0.16 = 4 thin 000 thin 000.
    $
    L'espérance est en dollars et la variance en dollars au carré.
  ]


  #question(corriges, [Coût des entrevues jusqu'à deux embauches], espace: 120pt)[
    Une entreprise mène des entrevues jusqu'à embaucher deux personnes.
    Chaque entrevue mène à une embauche avec probabilité $1/4$,
    indépendamment des autres. Elle coûte 500 dollars en cas d'embauche
    et 100 dollars sinon.

    + Exprimez le coût total $C$ en fonction du nombre $X$ d'entrevues.
    + Calculez l'espérance et l'écart-type de $C$.
  ][
    + Deux entrevues mènent à une embauche et les $X-2$ autres
      coûtent 100 dollars chacune.
      $ C = 2 times 500 + 100(X-2) = 800 + 100 X. $
    + $X tilde.op "NB"\(2,0.25\)$, donc $expect(X)=8$ et $Var(X)=24$.
      Les propriétés des transformations affines donnent, en dollars,
      $ expect(C) = 800 + 100 times 8 = 1 thin 600, quad
        sigma_C = 100 sqrt(24) approx 489.90. $
  ]

  #page([Sources et réalisation])[
    *Source du contenu.* Ces diapositives reprennent le chapitre 3,
    « Lois de probabilité discrètes », des notes de STT-1000 révisées
    par Steven Golovkine. Ce chapitre s'appuie sur les supports et les
    notes pédagogiques de Julien Miron, Anne-Sophie Charest, Thierry Duchesne et Emmanuelle Reny-Nolin.

    *Adaptation et figures.* Codex (OpenAI) a servi à adapter le chapitre au format des diapositives. Les diagrammes sont repris des notes de cours.

    *Composition.* Les diapositives sont compilées à partir des mêmes fichiers Typst avec le thème Metropolis de Touying.
  ]
]
