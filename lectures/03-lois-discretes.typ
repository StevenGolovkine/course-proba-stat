#import "../styles/notes.typ": *
#import "../styles/lecture-assets.typ": illustration, fit-table, fit-equation

// Contenu repris des diapositives et de leurs notes pédagogiques.
// Source : slides/Module_03/cours.typ ; apparitions intermédiaires regroupées.

#show table: fit-table
#show math.equation.where(block: true): fit-equation
#show heading.where(level: 2): block.with(sticky: true)
#show heading.where(level: 3): block.with(sticky: true)

= Quelques lois de probabilité discrètes

== Introduction

// slides/Module_03/01_introduction_bernoulli.typ · pages 3
Il existe plusieurs lois discrètes bien connues, ayant même des noms pour les identifier, et pour lesquelles on connaît bien le comportement et les caractéristiques.

Plusieurs de ces lois sont reliées au résultats d'expériences aléatoires simples, par exemple une expérience qui peut résulter en un succès ou un échec. \ Ex. On lance une pièce de monnaie. On déclare un succès si pile et échec si face.

On verra cinq de ces lois dans le cours.

#remark(title: [Complément])[
Bernoulli, binomiale, géométrique, binomiale négative (Pascal), Poisson.
]

// slides/Module_03/01_introduction_bernoulli.typ · pages 4
#property(title: [Identités utilisées pour les lois discrètes], breakable: false)[
  - #strong[Théorème du binôme (rappel) :] $ sum_(i = 0)^n binom(n, i) x^i y^(n - i) =\(x + y\)^n $

  - #strong[Séries géométriques :] $ sum_(i = 0)^n p^i = frac(1 - p^(n + 1), 1 - p) #h(2em) sum_(i = 0)^oo p^i = 1 + p + p^2 + dots.h.c = frac(1, 1 - p) quad upright("si ")\|p\|< 1 $

  - #strong[Expansion de $e^x$ :] $ e^x = 1 + x + frac(x^2, 2 !) + frac(x^3, 3 !) + dots.h.c = sum_(i = 0)^oo frac(x^i, i !) $

  Le terme de degré $i$ dans le développement de $e^x$ est $x^i / i !$.
]

#property(title: [Addition des espérances et des variances])[
  Pour des variables d'espérance finie, l'espérance d'une somme est
  la somme des espérances. Si les variables sont de variance finie et
  indépendantes deux à deux, la variance de la somme est aussi la
  somme des variances.
]

// slides/Module_03/01_introduction_bernoulli.typ · pages 5
#example(title: [Indépendance d’un dé et d’une pièce], breakable: false)[
  On lance un dé et une pièce équilibrés dans des conditions où leurs
  douze couples de résultats sont équiprobables. Soit $X$ le résultat
  du dé et $Y$ l'indicatrice d'obtenir face. Que change la connaissance
  du résultat du dé pour les probabilités de $Y$?

  *Réponse.* Pour chaque face du dé, deux couples restent possibles et
  un seul donne face. La probabilité vaut encore $1/2$. Les variables
  $X$ et $Y$ sont indépendantes.
]

== Loi de Bernoulli

// slides/Module_03/01_introduction_bernoulli.typ · pages 7
#definition(title: [Loi de Bernoulli], breakable: false)[
  Soit $X$ une variable aléatoire, telle que $X = 1$ si l'expérience est un succès et $X = 0$ si l'expérience est un échec. Nous associons une probabilité $p$ au succès et $1 - p$ à l'échec.

  On dit que $X$ suit une loi de Bernoulli avec probabilité $p$, ce qu'on dénote $ X tilde.op "Bernoulli"\(p\). $ La fonction de probabilité (aussi appelée fonction de masse, ou fonction de masse de probabilité) de la loi de Bernoulli$\(p\)$ est $ p\(x\)= cases(delim: "{", p\, & x = 1, 1 - p\, & x = 0, 0\, & upright("sinon.")) $

  $1 - p$ : « souvent noté $q$ ». $"P"\(X = x\)= p\(x\)$ et $bb(R)_X = { 0\,1 }$.
]

// slides/Module_03/01_introduction_bernoulli.typ · pages 8
#property(title: [Moments de la loi de Bernoulli], breakable: false)[
  $ "E"\[X\]= sum_(x in bb(R)_X) x thin p\(x\)= 0 dot.op\(1 - p\)+ 1 dot.op p = p . $ $ "V"\[X\]= sum_(x in bb(R)_X)\(x - mu\)^2p\(x\)= "E"\[X^2\]- "E"\[X\]^2. $ $ "E"\[X^2\]= sum_(x in bb(R)_X) x^2 p\(x\)= 0^2\(1 - p\)+ 1^2 p = p . $ $"V"\[X\]= p - p^2 = p\(1 - p\)$ (souvent $p q$).
]

== Loi binomiale

// slides/Module_03/02_binomiale.typ · pages 10
#definition(title: [Loi binomiale], breakable: false)[
  On suppose $Y_1\,dots.h\,Y_n$ des variables aléatoires indépendantes de même loi Bernoulli, i.e. $Y_i tilde.op "Bernoulli"\(p\)$, pour tout $i = 1\,dots.h\,n$.

  On définit la variable aléatoire $X$ comme étant le nombre total de succès parmi $Y_1\,dots.h\,Y_n$. On peut écrire $ X = sum_(i = 1)^n Y_i $ On dit que $X$ suit une loi binomiale avec paramètres $n$ et $p$, ce qu'on dénote $ X tilde.op "Binomiale"\(n\,p\). $

  $Y_1\,dots.h\,Y_n arrow.r 0\,0\,1\,0\,1\,1\,dots.h$. Exemple : $\(0\,0\,1\,0\,1\,1\)arrow.r X = 3$. Notation : $X tilde.op upright(B I N)\(n\,p\)$.
]

// slides/Module_03/02_binomiale.typ · pages 11
#property(title: [Fonction de masse de la loi binomiale], breakable: false)[
  On veut $p\(x\)= "P"\(X = x\)= "P"\(upright("observer ") x upright(" succès")\)$.

  Nous cherchons la probabilité d'avoir $x$ succès, et donc $n - x$ échecs. Puisque les essais sont indépendants, la probabilité de chacun des résultats avec $x$ succès et $n - x$ échec est $ p^x\(1 - p\)^(n - x) $ Il faut prendre en compte le nombre de façons d'avoir $x$ succès parmi $n$ essais. $ binom(n, x) $ Donc, si $X tilde.op "Binomiale"\(n\,p\)$, alors $ p\(x\)= cases(delim: "{", binom(n, x) p^x\(1 - p\)^(n - x)\, & x = 0\,1\,dots.h\,n\,, 0\, & upright("sinon.")) $

  $bb(R)_X = { 0\,1\,2\,dots.h\,n }$. Les deux suites $\(0\,0\,1\,0\,1\)$ et $\(1\,1\,0\,0\,0\)$ donnent toutes deux $X = 2$. \ Ex. : $"P"\(0\,0\,1\,0\,1\)=\(1 - p\)^3p^2$.   $binom(n, x) = frac(n !, x !\(n - x\)!)$.

  // slides/Module_03/02_binomiale.typ · pages 12

  Vérifiez que $p\(x\)$ donnée plus haut est bien une fonction de probabilité.

  On veut $p\(x\)gt.eq 0$ pour tout $x$ et $sum_(x in bb(R)_X) p\(x\)= 1$. \ $p\(x\)gt.eq 0$ car $binom(n, x) > 0$ et $0 lt.eq p lt.eq 1$. $ sum_(x = 0)^n p\(x\) & = sum_(x = 0)^n binom(n, x) p^x\(1 - p\)^(n - x)\
   & =\(p +\(1 - p\)\)^n= 1^n = 1 . $ Par le théorème du binôme avec $x = p$ et $y = 1 - p$.
]

// slides/Module_03/02_binomiale.typ · pages 13
#illustration(image("../slides/Module_03/figures/figure-01.svg"), w: 95%, h: 235pt) Dans tous les cas :

- Les valeurs possibles sont $0\,1\,2\,dots.h\,n$.

- Pour $0 < p < 1$, un mode est $floor((n + 1) p)$. Si $(n + 1) p$
  est entier, les deux entiers $(n + 1) p - 1$ et $(n + 1) p$ sont
  des modes.

- La masse croît jusqu'au mode, puis décroît. On le vérifie avec
  le rapport $frac(prob(X=x+1), prob(X=x)) = frac(n-x, x+1) frac(p,1-p)$.

#remark(title: [Complément])[
Premier graphique : « Mode : $n p = 5$ », « symétrique si $p = 0\,5$ ». Second graphique : « $n p = 8$ ». Les flèches pointent les bâtons de hauteur maximale.
]

// slides/Module_03/02_binomiale.typ · pages 14
#theorem(title: [Espérance et variance de la loi binomiale], breakable: true)[
  Si $X tilde.op "Binomiale"\(n\,p\)$, alors $ "E"\(X\) & = sum_x x p\(x\)= sum_(x = 0)^n x binom(n, x) p^x\(1 - p\)^(n - x)\
   & = sum_(x = 1)^n x frac(n !, x !\(n - x\)!) p^x\(1 - p\)^(n - x)\
   & = n p sum_(x = 1)^n frac(\(n - 1\)!, \(x - 1\)!\(n - x\)!) p^(x - 1)\(1 - p\)^(n - x)\
   & = n p sum_(y = 0)^(n - 1) frac(\(n - 1\)!, y !\(n - 1 - y\)!) p^y\(1 - p\)^(n - y - 1)quad upright("en posant ") y = x - 1\
   & = n p $

  « $x = 0$ : terme nul. » Autre méthode : $X = Y_1 + dots.h.c + Y_n$. Par linéarité de $"E"$, $"E"\[X\]= "E"\[Y_1\]+ dots.h.c + "E"\[Y_n\]= p + dots.h.c + p = n p$.

  // slides/Module_03/02_binomiale.typ · pages 15

  D'où vient la simplification qui nous permet de passer de l'avant-dernière ligne à la dernière?

  $frac(\(n - 1\)!, y !\(n - 1 - y\)!) = binom(n - 1, y)$. Même forme que la binomiale, avec $n - 1$. $ sum_(y = 0)^(n - 1) binom(n - 1, y) p^y\(1 - p\)^(n - 1 - y)=\(p +\(1 - p\)\)^(n - 1)= 1^(n - 1) = 1 . $ Par le théorème du binôme (avec $n - 1$ au lieu de $n$). Ou : c'est la somme de tous les $p\(y\)$ d'une $upright(B I N)\(n - 1\,p\)$, qui vaut 1. Donc $"E"\(X\)= n p dot.op 1 = n p$.

  // slides/Module_03/02_binomiale.typ · pages 16

  On peut calculer $"V"\(X\)$ de façon similaire à $"E"\(X\)$.

  Plus simplement : #strong[Si $X tilde.op "Binomiale"\(n\,p\)$ alors on peut écrire] $ X = Y_1 + dots.h + Y_n $ #strong[où les $Y_i$ sont des variables aléatoires de loi Bernoulli(p) indépendantes.] $ "V"\(X\) & = "V" (sum_(i = 1)^n Y_i)\
   & = sum_(i = 1)^n "V"\(Y_i\)quad upright("car ") Y_i perp Y_j\,med i eq.not j\
   & = sum_(i = 1)^n p\(1 - p\)quad upright("car ") Y_i tilde.op "Bernoulli"\(p\)med forall i\
   & = n p\(1 - p\) $

  Chaque $Y_i$ a une variance $p\(1 - p\)$, et l'indépendance permet d'additionner ces variances.
]

== Loi géométrique

// slides/Module_03/03_geometrique_pascal.typ · pages 18
#definition(title: [Loi géométrique])[
  On suppose

  - une suite d'essais #strong[indépendants]\;

  - chaque essai résulte en un succès ou un échec;

  - la probabilité de succès #strong[à chaque essai] est $p$\;

  - on arrête l'expérience lorsqu'on obtient #strong[un premier succès].

  Soit $X$, le #strong[nombre total d'essais nécessaires] pour obtenir ce premier succès.

  On dit que $X$ suit une loi géométrique avec probabilité de succès $p$, ce qu'on dénote $ X tilde.op upright(G acute(e) o m acute(e) t r i q u e)\(p\). $

  $X tilde.op upright(G acute(E) O)\(p\)$. Exemple : $\(0\,0\,0\,1\)arrow.r X = 4$.
]

// slides/Module_03/03_geometrique_pascal.typ · pages 19
#property(title: [Fonction de masse de la loi géométrique], breakable: false)[
  Si $X tilde.op upright(G acute(e) o m acute(e) t r i q u e)\(p\)$, $ p\(x\)= "P"\(X = x\)= "P"\(x - 1 upright(" échecs suivis de 1 succès")\) $ Donc, $ p\(x\)= cases(delim: "{", \(1 - p\)^(x - 1)p\, & x = 1\,2\,dots.h, 0\, & upright("sinon.")) $

  La suite $\(0\,0\,0\,dots.h\,0\,1\)$ contient $x - 1$ échecs suivis d'un succès. Par indépendance, la probabilité est $\(1 - p\)\(1 - p\)dots.h.c\(1 - p\)p$. $bb(R)_X = { 1\,2\,3\,dots.h }$.

  // slides/Module_03/03_geometrique_pascal.typ · pages 20

  Vérifiez que $p\(x\)$ donnée plus haut est bien une fonction de probabilité.

  $p\(x\)=\(1 - p\)^(x - 1)p gt.eq 0$ car $0 < p lt.eq 1$. $ sum_(x = 1)^oo p\(x\) & = sum_(x = 1)^oo\(1 - p\)^(x - 1)p = p sum_(k = 0)^oo\(1 - p\)^k quad \(k = x - 1\)\
   & = p dot.op frac(1, 1 -\(1 - p\)) = p / p = 1 . $ Série géométrique avec $\|1 - p\|< 1$.
]

// slides/Module_03/03_geometrique_pascal.typ · pages 21
#illustration(image("../slides/Module_03/figures/figure-02.svg"), w: 95%, h: 235pt) Dans tous les cas :

- Les valeurs possibles sont tous les entier positifs $\(1\,2\,dots.h\,\)$.

- La fonction de probabilité est décroissante.

- Plus $p$ est grand, plus elle décroît rapidement.

#remark(title: [Complément])[
Les flèches désignent le premier bâton. À gauche : $p\(1\)= p = 0\,5$. À droite : $p\(1\)= p = 0\,1$.
]

// slides/Module_03/03_geometrique_pascal.typ · pages 22
#property(title: [Moments de la loi géométrique], breakable: false)[
  Si $X tilde.op upright(G acute(e) o m acute(e) t r i q u e)\(p\)$, alors $ "E"\(X\)= 1\/p #h(2em) #h(2em) "V"\(X\)=\(1 - p\)\/p^2 $ Preuve pour l'espérance : $ "E"\(X\) & = sum_x^oo x p\(x\)= sum_(x = 1)^oo x\(1 - p\)^(x - 1)p\
   & = [frac(d, d p) sum_(x = 1)^oo \( 1 - p \)^x] p\(- 1\)\
   & = - p thin frac(d, d p) frac(1 - p, p) = - p thin frac(\(- 1\)* p -\(1 - p\)* 1, p^2)\
   & = 1 / p $

  $frac(d, d p)\(1 - p\)^x= - x\(1 - p\)^(x - 1)$. Série géométrique : $sum_(x = 1)^oo\(1 - p\)^x=\(1 - p\)\/p$. Le numérateur donne $- p - 1 + p = - 1$. \ Ex. : $p = 0\,1 arrow.r.double "E"\(X\)= 10$ essais en moyenne.
]

// slides/Module_03/03_geometrique_pascal.typ · pages 23
#theorem(title: [Absence de mémoire de la loi géométrique], breakable: false)[
  La loi géométrique est #strong[la seule loi discrète sans mémoire], c'est-à-dire que $ "P"\[X > x + s divides X > s\]= "P"\[X > x\] $ pour tous $x\,s = 1\,2\,3\,dots.h$.

  En d'autres mots, le nombre d'essais pour obtenir un succès ne dépend pas du nombre d'essais déjà effectués.

  $"P"\(X > 12 divides X > 10\)= "P"\(X > 2\)$. \ Preuve : $"P"\(X > x\)=\(1 - p\)^x$ ($x$ échecs de suite). $ "P"\(X > x + s divides X > s\)= frac("P"\(X > x + s\), "P"\(X > s\)) = frac(\(1 - p\)^(x + s), \(1 - p\)^s) =\(1 - p\)^x= "P"\(X > x\). $
]

== Loi binomiale négative (Pascal)

// slides/Module_03/03_geometrique_pascal.typ · pages 25
#definition(title: [Nombre d'essais jusqu'au succès de rang fixé], breakable: false)[
  Comme pour la loi géométrique (essais #strong[indépendants], chaque essai résulte en un succès ou un échec, probabilité de succès #strong[à chaque essai] égale à $p$), mais on arrête l'expérience lorsqu'on obtient #strong[un $r$-ème succès] (plutôt qu'un premier succès).

  Soit $X$, le #strong[nombre total d'essais nécessaires] pour obtenir ces $r$ succès.

  On dit que $X$ suit une loi négative binomiale avec paramètres $r$ et $p$, ce qu'on dénote $ X tilde.op "NB"\(r\,p\). $ À noter, le livre utilise le terme «loi de Pascal», ce qui est peu utilisé en pratique.

  $upright(N B)\(r\,p\)= upright(P A S C A L)\(r\,p\)$ dans le livre. $upright(N B)\(1\,p\)= upright(G acute(E) O)\(p\)$ ($r = 1$ : un seul succès).
]

// slides/Module_03/03_geometrique_pascal.typ · pages 26
#property(title: [Fonction de masse de la loi de Pascal], breakable: false)[
  Si $X tilde.op "NB"\(r\,p\)$, $ p\(x\)= "P"\(X = x\)= "P"\(x upright(" essais avant d’avoir ") r upright(" succès")\) $ Donc,

  - On doit obtenir $r$ succès et $x - r$ échecs.

  - Le dernier essai doit être un succès.

  - Les autres $r - 1$ succès peuvent être positionnés de n'importe quelle façon dans les premiers $x - 1$ essais.

  Donc, $ p\(x\)= cases(delim: "{", binom(x - 1, r - 1) p^r\(1 - p\)^(x - r)\, & x = r\,r + 1\,dots.h, 0\, & upright("sinon.")) $

  Schéma : $\(underbrace(0\,0\,0\,1\,0\,1\,dots.h\,0, x - 1 upright(" essais : ") r - 1 upright(" succès"))\,1\)$, soit $x$ essais au total. \ « Le $r$-ème succès arrive exactement à l'essai $x$. » \ Ex. : $"NB"\(5\;0\,5\)$, $bb(R)_X = { 5\,6\,7\,dots.h }$.
]

// slides/Module_03/03_geometrique_pascal.typ · pages 27
#illustration(image("../slides/Module_03/figures/figure-03.svg"), w: 95%, h: 235pt) Dans tous les cas :

- Les valeurs possibles sont tous les entiers positifs plus grands que $r$ $\(r\,r + 1\,dots.h\)$.

- Plus $p$ est petit, plus les valeurs probables sont grandes.

- Plus $r$ est grand, plus les valeurs probables sont grandes.

#remark(title: [Complément])[
À gauche, $"E"\(X\)= 6\/0\,7 approx 8\,6$. À droite, $"E"\(X\)= 6\/0\,3 = 20$. L'expression « plus grands que » est soulignée \; l'annotation ajoute « ou égaux à ».
]

// slides/Module_03/03_geometrique_pascal.typ · pages 28
#theorem(title: [Représentation par une somme de lois géométriques], breakable: false)[
  Si $X tilde.op "NB"\(r\,p\)$, alors on peut écrire $ X = Y_1 + dots.h + Y_r $ où les $Y_i$ sont indépendantes et $Y_i tilde.op upright(G acute(e) o m acute(e) t r i q u e)\(p\)$ pour tout $i$.

  Donc, $ "E"\(X\)= r / p $ et $ "V"\(X\)= r frac(\(1 - p\), p^2) $

  Exemple $"NB"\(4\;0\,5\)$ : $\(underbrace(0\,1, Y_1 = 2)\,thin underbrace(0\,0\,1, Y_2 = 3)\,thin underbrace(0\,1, Y_3 = 2)\,thin underbrace(1, Y_4 = 1)\)arrow.r X = 8$. $ "E"\[X\]= "E"\[Y_1\]+ dots.h.c + "E"\[Y_r\]= 1 / p + dots.h.c + 1 / p = r / p . $ $"V"\[X\]= "V"\[Y_1\]+ dots.h.c + "V"\[Y_r\]$ (car les $Y_i$ sont indépendantes) $= r\(1 - p\)\/p^2$.
]

== Loi de Poisson

// slides/Module_03/04_poisson.typ · pages 30
On obtient habituellement une loi de Poisson dans l'une des deux situations suivantes :

- #strong[Loi des événements rares :] Considérons $X$ une v.a. binomiale où $n$ est très, très grand et $p$ est très, très petit. Soit $mu$ la limite de $n p$ quand $n arrow.r oo$ et $p arrow.r 0$. Alors on peut montrer qu'à la limite, on obtient $ p\(x\)= cases(delim: "{", frac(mu^x e^(- mu), x !)\, & x = 0\,1\,2\,dots.h\,, 0\, & upright("sinon.")) $

- #strong[Nombre d'événements dans un intervalle de temps fixé] (#emph[Processus de Poisson]) : Sous certaines conditions, si on observe en moyenne $lambda$ événements par unité de temps (ou d'espace), alors le nombre d'événements $X$ dans $t$ unités de temps (ou d'espace) suit une loi de Poisson de moyenne $mu = lambda t$. \ (On y reviendra au module 4.)

#remark(title: [Complément])[
Ex. : $n = 1000$, $p = 0\,002 arrow.r.double mu = n p = 2$. \ Ex. : $lambda = 3$ appels/heure, $t = 2$ heures $arrow.r.double X tilde.op "Poisson"\(mu = lambda t = 3 dot.op 2 = 6\)$.
]

// slides/Module_03/04_poisson.typ · pages 31
#definition(title: [Loi de Poisson et fonction de masse], breakable: false)[
  Si $X tilde.op "Poisson"\(mu\)$, alors $ p\(x\)= cases(delim: "{", frac(mu^x e^(- mu), x !)\, & x = 0\,1\,2\,dots.h\,, 0\, & upright("sinon.")) $ Si $X tilde.op "Poisson"\(mu\)$, alors $ "E"\(X\)= mu #h(2em) #h(2em) "V"\(X\)= mu $ Voir les preuves à la page 125 du manuel.

  $bb(R)_X = { 0\,1\,2\,dots.h }$. $"E"\[X\]= "V"\[X\]= mu$. « Si $"E"\[X\]eq.not "V"\[X\]arrow.r$ pas Poisson ».
]

// slides/Module_03/04_poisson.typ · pages 32
#illustration(image("../slides/Module_03/figures/figure-04.svg"), w: 95%, h: 235pt) Dans tous les cas :

- Les valeurs possibles sont tous les entier non-négatifs $\(0\,1\,2\,dots.h\)$.

- Les valeurs les plus probables sont concentrées autour de l'espérance.

#remark(title: [Complément])[
À gauche, $"E"\(X\)= 5$, $"V"\(X\)= 5$. À droite, $"E"\(X\)= 10$, $"V"\(X\)= 10$. Lorsque $mu$ augmente : « centrée plus loin et plus étalée ($"V"\(X\)= mu$) ».
]

// slides/Module_03/04_poisson.typ · pages 33
#theorem(title: [Somme de variables de Poisson indépendantes], breakable: false)[
  La loi de Poisson a deux propriétés importantes :

  #strong[Additivité :] \ Si $X_1\,dots.h\,X_n$ sont des v.a. indépendantes avec $X_i tilde.op "Poisson"\(mu_i\)$ et $Y = X_1 + dots.h + X_n$, alors $ Y tilde.op "Poisson"\(mu_1 + dots.h.c + mu_n\). $ #strong[Approximation de la binomiale :] \ Lorsque $n$ est grand et $p$ est petit (par exemple $n gt.eq 20$ et $p lt.eq 0\,05$), on peut approximer la loi $"Binomiale"\(n\,p\)$ par une loi $"Poisson"\(mu = n p\)$.

  Ex. : $X_1 tilde.op upright(P O I)\(2\)$, $X_2 tilde.op upright(P O I)\(3\)$ indépendantes $arrow.r.double X_1 + X_2 tilde.op upright(P O I)\(5\)$. \ Ex. : $upright(B I N)\(100\;0\,02\)approx "Poisson"\(mu = 2\)$. \ $"P"\(X = 0\)$ : $0\,98^100 = 0\,1326$ vs $e^(- 2) = 0\,1353$.
]

== Choisir une loi selon le problème

// slides/Module_03/05_exemples.typ · pages 35
#example(title: [Quatre à six tirs avant le premier succès], breakable: false)[
  Un chasseur a une chance sur 3 d'atteindre une cible à chaque balle qu'il tire, et ses résultats d'un tir à l'autre sont indépendants. Quelle est la probabilité qu'il lui faudra tirer 4, 5 ou 6 balles pour atteindre sa cible?

  *Réponse.*

  $X$ : nombre de tirs nécessaires pour atteindre la cible 1 fois. $X tilde.op upright(G acute(e) o m acute(e) t r i q u e)\(p = 1\/3\)$. On cherche $ "P"\(4 lt.eq X lt.eq 6\) & = "P"\(X = 4\)+ "P"\(X = 5\)+ "P"\(X = 6\)\
   & = (2 / 3)^3 1 / 3 + (2 / 3)^4 1 / 3 + (2 / 3)^5 1 / 3\
   & = 0\,0988 + 0\,0658 + 0\,0439\
   & = 152 / 729 approx 0\,2085 . $
]

// slides/Module_03/05_exemples.typ · pages 36
// slides/Module_03/05_exemples.typ · pages 37
#example(title: [Nombre de tirs nécessaires pour atteindre les cibles])[
  Chaque tir réussit avec une probabilité de $p = 1/3$, indépendamment des autres.

  + Combien de tirs faut-il en moyenne pour une réussite?

    *Réponse.* L'attente suit une loi géométrique, de moyenne $1/p = 3$.

  + Combien faut-il de tirs en moyenne pour cinq réussites?

    *Réponse.* Le nombre $Y$ de tirs nécessaires suit une loi de Pascal
    de paramètres $r = 5$ et $p = 1/3$. Son espérance est $r/p = 15$.

  + Quelle est la probabilité d'avoir besoin de plus de six tirs pour cinq réussites?

    *Réponse.* Les seules possibilités exclues sont $Y = 5$ et $Y = 6$.
    $
    prob(Y > 6) &= 1 - binom(4, 4) (1/3)^5 - binom(5, 4) (1/3)^5 (2/3) \
               &= 716/729 approx 0\,9822.
    $
]

// slides/Module_03/05_exemples.typ · pages 38
#example(title: [Score attendu à un examen à choix multiples], breakable: false)[
  Un examen compte 20 questions à choix multiples, avec 5 choix de réponses à chacune des questions. Si on répond de façon complètement aléatoire aux 20 questions et que l'on reçoit 10 points pour une bonne réponse et $- 2$ points pour une mauvaise réponse, quel est notre score attendu à cet examen?

  *Réponse.*

  $X$ : nombre de bonnes réponses. $X tilde.op upright(B I N)\(n = 20\;p = 1\/5\)$. $"E"\[X\]= n p = 20 dot.op 1\/5 = 4$. \ $Y$ : score. $Y = 10 X - 2\(20 - X\)= 12 X - 40$. $ "E"\[Y\]= "E"\[12 X - 40\]= 12 "E"\[X\]- 40 = 12 dot.op 4 - 40 = 8 upright(" points") . $
]

// slides/Module_03/05_exemples.typ · pages 39
#example(title: [Nombre de bulles d'air dans le béton], breakable: false)[
  Le nombre de bulles d'air dans le béton suit une loi de Poisson de moyenne
  une bulle par $10 med upright("m")^3$. On note $X$ le nombre de bulles
  dans un pavé de $20 med upright("m")^3$.

  + Quelle est la probabilité que le pavé contienne au moins une bulle?

    *Réponse.* Le volume est deux fois plus grand et $X$ suit une loi de
    Poisson de moyenne 2. Ainsi $prob(X >= 1) = 1 - e^(-2) approx 0\,8647$.

  + Combien de bulles attend-on en moyenne?

    *Réponse.* La moyenne est de 2 bulles.
]

// slides/Module_03/05_exemples.typ · pages 40
#example(title: [Revenu pour un contrat et ses options], breakable: false)[
  Une firme d'informaticiens est engagée pour concevoir un logiciel de prise en rendez-vous . Elle sera payée 25 000\$ pour ce travail, plus un bonus de 5 000\$ si le logiciel est terminé à la date prévue. Quelle est la moyenne et la variance des revenus de cette compagnie pour ce contrat si la probabilité de terminer dans les temps est de 20%?

  *Réponse.* Rappel : $"E"\[a X + b\]= a "E"\[X\]+ b$, $"V"\[a X + b\]= a^2 "V"\[X\]$. \ $X$ : contrat terminé à temps ($X = 1$ si oui, 0 sinon). $X tilde.op "Bernoulli"\(p = 0\,2\)$, $"E"\[X\]= 0\,2$, $"V"\[X\]= 0\,2 dot.op 0\,8 = 0\,16$. \ $Y$ : revenus (\$). $Y = 25 thin 000 + 5 thin 000 X$. $ "E"\[Y\] & = 25 thin 000 + 5 thin 000 "E"\[X\]= 25 thin 000 + 5 thin 000 dot.op 0\,2 = 26 thin 000 med upright("$")\,\
  "V"\[Y\] & = "V"\[25 thin 000 + 5 thin 000 X\]= 5 thin 000^2 "V"\[X\]\
   & = 25 dot.op 10^6 dot.op 0\,16 = 4 thin 000 thin 000 med upright("$")^2 . $
]

// slides/Module_03/05_exemples.typ · pages 41
#example(title: [Nombre de piles en dix lancers], breakable: false)[
  On lance dix fois une pièce équilibrée. Les lancers sont indépendants et
  le nombre $X$ de piles suit une loi binomiale de paramètres 10 et $1/2$.

  + Quelles sont l'espérance et la variance de $X$?

    *Réponse.* $expect(X) = 10 times 1/2 = 5$ et $Var(X) = 10 times (1/2)^2 = 2\,5$.

  + Quelle est la probabilité d'obtenir exactement deux piles?

    *Réponse.* $prob(X = 2) = binom(10, 2) (1/2)^10 = 45/1024 approx 0\,0439$.

  + Quelle est la probabilité d'obtenir au moins deux piles?

    *Réponse.* $prob(X >= 2) = 1 - prob(X = 0) - prob(X = 1)
    = 1 - 11/1024 approx 0\,9893$.
]

// slides/Module_03/05_exemples.typ · pages 42
#example(title: [Coût des entrevues jusqu'à deux embauches], breakable: false)[
  Une entreprise doit faire passer des entrevues jusqu'à l'embauche de 2 nouveaux employés. Chaque entrevue résulte en une embauche avec probabilité de 25% et les décisions prise à chacune des entrevues sont indépendantes. Une entrevue résultant en une embauche coûte 500\$ et une entrevue ne résultant pas en une embauche coûte 100\$. Quels sont l'espérance et l'écart-type du coût total des entrevues?

  *Réponse.*

  $X$ : nombre d'entrevues. $X tilde.op "NB"\(r = 2\;p = 1\/4\)$. $ "E"\[X\]= r\/p = frac(2, 1\/4) = 8\,#h(2em) "V"\[X\]= frac(r\(1 - p\), p^2) = frac(2 dot.op 3\/4, 1\/16) = 24 . $ $Y$ : coût total (\$). $Y = 2 dot.op 500 + 100\(X - 2\)= 800 + 100 X$. $ "E"\[Y\] & = 800 + 100 "E"\[X\]= 1 thin 600 med upright("$")\,\
  "V"\[Y\] & = 100^2 "V"\[X\]= 240 thin 000 med upright("$")^2\,\
  sigma_Y & = sqrt("V"\[Y\]) approx 489\,90 med upright("$") . $
]

// slides/Module_03/05_exemples.typ · pages 45
#text(size: 10pt)[
  Le support d'origine a été rédigé avec Beamer et une classe fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Anne-Sophie Charest pour le cours STT-1000. Les graphiques proviennent de ces mêmes diapositives.
]
