#import "../theme.typ": divider
#import "diapositives.typ": page, prob, expect, Var, question

#let contenu(corriges: false) = [
  #divider[Espérance d'une fonction d'une variable aléatoire]

  #page([Propriété · Espérance d'une transformée])[
    Soit $X$ une variable aléatoire et $H$ une fonction telle que
    $Y=H(X)$ soit aussi une variable aléatoire. Si $expect(abs(H(X))) < oo$,
    on calcule $expect(Y)$ à partir de la loi de $X$.

    - Si $X$ est discrète et $prob(X in D) = 1$ pour un ensemble $D$ fini ou dénombrable,
      $ expect(H(X)) = sum_(x in D) H(x) p_X\(x\). $
    - Si $X$ a une densité,
      $ expect(H(X)) = integral_(-oo)^oo H(x) f_X\(x\) thin dif x. $
  ]

  #question(corriges, [Espérance du carré du résultat d'un dé])[
    Soit $X$ le numéro obtenu avec un dé équilibré et $W = X^2$.

    Calculez $expect(W)$ et le carré de $expect(X)$. Comparez les deux valeurs.
  ][
    $
      expect(W) &= 1/6 sum_(x=1)^6 x^2
        = (1+4+9+16+25+36)/6 = 91/6 approx 15.17, \
      [expect(X)]^2 &= (3.5)^2 = 12.25.
    $

    La première expression calcule la moyenne des carrés. La seconde
    élève la moyenne au carré.
  ]

  #page([Propriété · Espérance d'une transformation affine])[
    Soit $X$ une variable aléatoire d'espérance finie. Pour tous
    réels $a$ et $b$,
    $ expect(a X+b) = a expect(X) + b. $

    Cette formule découle de la linéarité de l'espérance et du fait
    que l'espérance d'une constante $b$ est $b$.
  ]

  #question(corriges, [Démontrer la formule dans le cas discret], type: [À développer])[
    Soit $X$ discrète de fonction de masse $p_X$, concentrée sur un
    ensemble $D$ fini ou dénombrable, avec $expect(abs(X)) < oo$.

    Partez de la somme définissant $expect(a X+b)$ et justifiez la
    contribution de la constante $b$.
  ][
    $
      expect(a X+b) &= sum_(x in D) (a x+b) p_X\(x\) \
        &= a sum_(x in D) x p_X\(x\) + b sum_(x in D) p_X\(x\) \
        &= a expect(X) + b.
    $
    La dernière somme de masses vaut 1. Pour une densité, le même
    calcul se fait avec l'intégrale de $f_X$.
  ]

  #page([Propriétés · Second moment et transformation affine])[
    Soit $X$ telle que $expect(X^2)<oo$.

    Le second moment permet de calculer la variance.
    $ Var(X) = expect(X^2) - [expect(X)]^2. $

    Pour tous réels $a$ et $b$,
    $ Var(a X+b) = a^2 Var(X), quad text("et") quad sigma_(a X+b) = abs(a) sigma_X. $
    L'ajout de $b$ déplace les valeurs et leur espérance du même montant.
  ]

  #question(corriges, [Développer le carré dans la variance], type: [À développer])[
    Posez $mu=expect(X)$. Développez $(X-mu)^2$, puis appliquez
    la linéarité de l'espérance pour obtenir la formule du second moment.
  ][
    $
      Var(X) &= expect((X-mu)^2) \
             &= expect(X^2 - 2mu X + mu^2) \
             &= expect(X^2) - 2mu expect(X) + mu^2 \
             &= expect(X^2) - mu^2.
    $
  ]

  #question(corriges, [Centrer une transformation affine], type: [À développer])[
    Soient $mu=expect(X)$ et $Y=a X+b$. Écrivez $Y-expect(Y)$ en
    fonction de $X-mu$. Déduisez-en $Var(Y)$.
  ][
    La propriété sur l'espérance donne $expect(Y)=a mu+b$.
    $
      Y-expect(Y) &= a X+b-(a mu+b) = a(X-mu), \
      Var(Y) &= expect(a^2(X-mu)^2) = a^2 Var(X).
    $
    En prenant la racine carrée, on obtient
    $sigma_Y = abs(a) sigma_X$.
  ]

  #question(corriges, [Variance du résultat d'un lancer de dé])[
    Soit $X$ le résultat d'un lancer de dé équilibré à six faces.
    Utilisez le second moment pour calculer sa variance.
  ][
    Les six valeurs ont la même probabilité.
    $
      expect(X) &= 1/6 sum_(x=1)^6 x = 7/2, \
      expect(X^2) &= 1/6 sum_(x=1)^6 x^2 = 91/6, \
      Var(X) &= 91/6 - (7/2)^2 = 35/12 approx 2.92.
    $
  ]

  #question(corriges, [Transformation affine du résultat d'un dé])[
    Le résultat du dé est $X$ et le score est $Y=2X+3$. On sait que
    $expect(X)=3.5$ et $Var(X)=35/12$.

    Calculez l'espérance et la variance de $Y$.
  ][
    $
      expect(Y) &= 2 expect(X) + 3 = 2 times 3.5 + 3 = 10, \
      Var(Y) &= 2^2 Var(X) = 4 times 35/12 = 35/3 approx 11.67.
    $

    L'écart à la moyenne est multiplié par 2, donc son carré est
    multiplié par 4.
  ]

  #question(corriges, [Revenus d'un barrage], espace: 130pt)[
    La pluie mensuelle $X$ suit le modèle exponentiel de paramètre $lambda>0$.
    On a $expect(X)=1/lambda$ et $Var(X)=1/lambda^2$.
    Le revenu est $R=10+3X$ en unités de 100 000 dollars.

    Calculez le revenu moyen et son écart-type. Donnez ces deux résultats
    en dollars pour $lambda=1/10$.
  ][
    $
      expect(R) &= 10 + 3/lambda, \
      Var(R) &= 9/lambda^2, quad sigma_R = 3/lambda.
    $
    Pour $lambda = 1/10$, l'espérance vaut 40 unités, soit
    4 millions de dollars. L'écart-type vaut 30 unités, soit
    3 millions de dollars.
  ]

  #page([Sources et réalisation])[
    *Source du contenu.* Ces diapositives reprennent le chapitre 2,
    « Variables aléatoires » des notes de STT-1000 révisées par
    Steven Golovkine. Ce chapitre s'appuie sur les supports et les
    notes pédagogiques de Julien Miron, Anne-Sophie Charest, Thierry Duchesne et Emmanuelle Reny-Nolin.

    *Adaptation et figures.* Codex (OpenAI) a servi à adapter le chapitre au format des diapositives. Les diagrammes sont repris des notes de cours.

    *Composition.* Les diapositives sont compilées à partir des mêmes fichiers Typst avec le thème Metropolis de Touying.
  ]
]
