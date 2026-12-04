#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 41
#divider[Espérance et variance d'une variable aléatoire]

// PDF d’origine, p. 42
#course-page([Aspects importants d'une distribution])[
Même si les fonctions de répartition, de densité ou de probabilité spécifient complètement la distribution d'une variable aléatoire, il est utile de s'intéresser aux caractéristiques qui résument les aspects principaux de son comportement :

- tendance centrale;

- dispersion;

- forme.

Notez qu'à partir de maintenant, quand il n'y aura qu'une seule variable aléatoire à l'étude, nous écrirons $F\(x\)$, $p\(x\)$ et $f\(x\)$ au lieu de $F_X\(x\)$, $p_X\(x\)$ et $f_X\(x\)$.
]
#if notes [
#teacher-note([Aspects importants d'une distribution])[
#strong[PDF d'origine, p.~42]

Tendance centrale $arrow.r "E"\(X\)= mu$ \; dispersion $arrow.r "V"\(X\)= sigma^2$ \; forme $arrow.r$ symétrie, asymétrie…
]
]

// PDF d’origine, p. 43
#course-page([Mesure de la tendance centrale])[
#strong[Définition.] L'#strong[espérance] (moyenne théorique) d'une variable aléatoire $X$ est donnée par $ "E"\(X\)= sum_(x in bb(R)_X) x thin p\(x\) $ pour une variable aléatoire discrète,

ou $ "E"\(X\)= integral_(- oo)^oo x f\(x\)thin d x . $ pour une variable aléatoire continue.

La notation la plus fréquente est $"E"\(X\)= mu$.
]
#if notes [
#teacher-note([Mesure de la tendance centrale])[
#strong[PDF d'origine, p.~43]

Dans le cas discret : « moyenne des valeurs $x$ pondérée par $p\(x\)$ ».
]
]

// PDF d’origine, p. 44
#course-page([])[
Exemple cas discret : on lance un dé à 6 faces.

$X$ : résultat du dé   $bb(R)_X = { 1\,2\,dots.h\,6 }$. $ p\(x\)= "P"\(X = x\)= cases(delim: "{", 1\/6 & upright("si ") x in bb(R)_X, 0 & upright("sinon")) $ $ "E"\[X\] & = sum_(x in bb(R)_X) x thin p\(x\)= 1 dot.op 1 / 6 + 2 dot.op 1 / 6 + dots.h.c + 6 dot.op 1 / 6\
 & = frac(1 + 2 + 3 + 4 + 5 + 6, 6) = 21 / 6 = #box(stroke: black, inset: 3pt, [$ 3\,5 $]) . $ Attention : $3\,5 in.not bb(R)_X$. $"E"\[X\]$ n'est pas toujours une valeur possible de $X$.
]

// PDF d’origine, p. 45
#course-page([Interprétation de l'espérance de $X$])[
C'est la valeur moyenne que l'on obtiendrait si on réalisait l'expérience aléatoire une infinité de fois.

Pour une variable aléatoire continue, en pratique, nous n'observerons jamais une moyenne sur un nombre fini d'expériences aléatoires exactement égale à l'espérance.

Ceci n'est pas tout à fait vrai pour une variable aléatoire discrète. Un exemple?
]
#if notes [
#teacher-note([Interprétation de l'espérance de $X$])[
#strong[PDF d'origine, p.~45]

$"P"\(overline(X) = "E"\[X\]\)= 0$ ($overline(X)$ : moyenne observée). « Tout à fait » est barré à la main. Avec le dé à 6 faces, on sait que $"E"\[X\]= 3\,5$. Si j'obtiens un 1 suivi d'un 6, la moyenne est $\(1 + 6\)\/2 = 3\,5 = "E"\[X\]$.
]
]

// PDF d’origine, p. 46
#course-page([Exemple 6 : Retour à l'exemple de la pluie])[
#columns((0.42fr, 0.55fr,), [$f\(x\)= cases(delim: "{", lambda e^(- lambda x) & upright("si ") x > 0, 0 & upright("si ") x lt.eq 0)$

Quelle quantité de pluie tombe-t-il en moyenne durant ce mois? (Répondez pour $lambda$ en général, sans fixer de valeur).], [#illustration(image("figures/figure-10.svg"), w: 83%, h: 175pt)])
]
#if notes [
#teacher-note([Exemple 6 : Retour à l'exemple de la pluie])[
#strong[PDF d'origine, p.~46]

$"E"\[X\]= integral_(- oo)^oo x f\(x\)thin d x = integral_(- oo)^0 x dot.op 0 thin d x + integral_0^oo x lambda e^(- lambda x) thin d x = integral_0^oo lambda x e^(- lambda x) thin d x$. Intégration par parties.
]
]

// PDF d’origine, p. 47
#course-page([])[
$"E"\[X\]= integral_0^oo lambda x e^(- lambda x) thin d x$ $u = x & d v = lambda e^(- lambda x) d x\
d u = d x & v = - e^(- lambda x)$ $ integral u thin d v = u v - integral v thin d u $ $ "E"\[X\] & = #scale(x: 120%, y: 120%)[\[] - x e^(- lambda x) #scale(x: 120%, y: 120%)[\]]_0^oo - integral_0^oo - e^(- lambda x) thin d x\
 & = 0 + integral_0^oo e^(- lambda x) thin d x = [- e^(- lambda x) / lambda]_0^oo\
 & = 0 - (- 1 / lambda) = #box(stroke: black, inset: 3pt, [$ 1 / lambda $]) . $ Terme de bord : $0 - 0$ \; $e^(- lambda x) arrow.r 0$ beaucoup plus vite que $x arrow.r oo$.

Ex. : $lambda = 1\/10 arrow.r.double "E"\[X\]= 10$ mm.
]

// PDF d’origine, p. 48
#course-page([Variabilité d'une variable aléatoire])[
Deux variables aléatoires peuvent avoir la même espérance, mais l'une peut être beaucoup plus variable que l'autre, i.e., avoir tendance à prendre des valeurs plus éloignées de son espérance que l'autre.

#strong[#underline[Expérience]] : Rouler 30 dés réguliers. \ $X_1 =$ la valeur indiquée par le premier dé \ $X_2 =$ la moyenne des 30 dés (la somme divisée par 30).

On peut montrer que $X_1$ et $X_2$ ont la même espérance $\(3\,5\)$. \ Cependant, $X_2$ aura tendance à prendre des valeurs très proches de $3\,5$, alors que $X_1$ peut prendre n'importe quelle valeur entre 1 et 6 avec la même probabilité.
]
#if notes [
#teacher-note([Variabilité d'une variable aléatoire])[
#strong[PDF d'origine, p.~48]

Un grand trait traverse la diapositive dans le PDF annoté.
]
]

// PDF d’origine, p. 49
#course-page([Petite simulation])[
Voici un exemple où on a simulé 12 fois l'expérience à l'aide de R :

#figure(
  align(center)[#table(
    columns: 3,
    align: (right,right,right,),
    [], [X1], [X2],
    [\[1,\]], [2], [3.633333],
    [\[2,\]], [6], [3.666667],
    [\[3,\]], [4], [3.933333],
    [\[4,\]], [4], [3.633333],
    [\[5,\]], [5], [3.833333],
    [\[6,\]], [6], [3.600000],
    [\[7,\]], [6], [3.400000],
    [\[8,\]], [3], [3.166667],
    [\[9,\]], [2], [3.766667],
    [\[10,\]], [5], [3.066667],
    [\[11,\]], [3], [3.566667],
    [\[12,\]], [1], [3.300000],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Petite simulation])[
#strong[PDF d'origine, p.~49]

Un grand trait traverse la simulation dans le PDF annoté.
]
]

// PDF d’origine, p. 50
#course-page([Fonctions de probabilité de $X_1$ et $X_2$])[
La figure ci-dessous montre la fonction de probabilité de $X_1$ en bleu et celle de $X_2$ en rouge. Même si les deux v.a. ont la même moyenne, on voit bien que la distribution de $X_2$ est beaucoup plus concentrée autour de 3,5 que celle de $X_1$.

#align(center)[#illustration(image("figures/des.png"), w: 70%, h: 160pt)]
]
#if notes [
#teacher-note([Fonctions de probabilité de $X_1$ et $X_2$])[
#strong[PDF d'origine, p.~50]

Un grand trait traverse la figure dans le PDF annoté. Les graduations de gauche, en bleu, se rapportent à $X_1$ \; celles de droite, en rouge, à $X_2$.
]
]

// PDF d’origine, p. 51
#course-page([Mesure de dispersion d'une distribution])[
#strong[Définition.] La #strong[variance] d'une variable aléatoire $X$ est donnée par $ "V"\(X\)= sum_(x in bb(R)_X)\(x - mu\)^2p\(x\) $ pour une variable aléatoire discrète et $ "V"\(X\)= integral_(- oo)^oo\(x - mu\)^2f\(x\)thin d x . $ pour une variable aléatoire continue.

La notation la plus fréquente est $"V"\(X\)= sigma^2$. \ Une quantité très utile qui découle de la variance est l'écart-type, $sigma = sqrt("V"\(X\)) = sqrt(sigma^2)$.
]
#if notes [
#teacher-note([Mesure de dispersion d'une distribution])[
#strong[PDF d'origine, p.~51]

$mu = "E"\[X\]$. Écart-type : même unité que $X$.
]
]

// PDF d’origine, p. 52
#course-page([Exemple 7 : Retour à l'exemple de la pluie])[
La quantité de pluie reçue en un mois à cette station est-elle très variable?
]
#if notes [
#teacher-note([Exemple 7 : Retour à l'exemple de la pluie])[
#strong[PDF d'origine, p.~52]

$mu = "E"\[X\]= 1\/lambda$ (exemple 6). $ "V"\(X\) & = integral_(- oo)^oo\(x - mu\)^2f\(x\)thin d x = integral_0^oo\(x - 1\/lambda\)^2lambda e^(- lambda x) thin d x\
 & = integral_0^oo\(x^2 - 2 x\/lambda + 1\/lambda^2\)lambda e^(- lambda x) thin d x\
 & = underbrace(integral_0^oo lambda x^2 e^(- lambda x) thin d x, "E"\[X^2\]med upright("(par parties)")) - 2 / lambda underbrace(integral_0^oo x lambda e^(- lambda x) thin d x, "E"\[X\]= 1\/lambda) + 1 / lambda^2 underbrace(integral_0^oo lambda e^(- lambda x) thin d x, integral f = 1) . $ Suite page suivante.
]
]

// PDF d’origine, p. 53
#course-page([])[
$"E"\[X^2\]= integral_0^oo lambda x^2 e^(- lambda x) thin d x$. Par parties : $u = x^2$, $d v = lambda e^(- lambda x) d x$, $d u = 2 x thin d x$, $v = - e^(- lambda x)$. $ "E"\[X^2\] & =\[- x^2 e^(- lambda x)\]_0^oo+ integral_0^oo 2 x e^(- lambda x) thin d x\
 & = 0 + 2 / lambda integral_0^oo x lambda e^(- lambda x) thin d x = 2 / lambda dot.op 1 / lambda = #box(stroke: black, inset: 3pt, [$ 2 / lambda^2 $]) . $ $ "V"\(X\)= 2 / lambda^2 - 2 / lambda dot.op 1 / lambda + 1 / lambda^2 dot.op 1 = 2 / lambda^2 - 2 / lambda^2 + 1 / lambda^2 = #box(stroke: black, inset: 3pt, [$ 1 / lambda^2 $]) . $ $sigma = sqrt("V"\(X\)) = 1\/lambda = mu$. Écart-type aussi grand que la moyenne. Oui, la pluie est assez variable!

Ex. : $lambda = 1\/10$ : $mu = sigma = 10$ mm. Plus $lambda$ est petit, plus $X$ est variable.
]

// PDF d’origine, p. 54
#divider[Espérance d'une fonction d'une variable aléatoire]

// PDF d’origine, p. 55
#course-page([Espérance d'une fonction d'une variable aléatoire])[
#strong[Espérance d'une fonction d'une variable aléatoire]

Soit $X$ une v.a. et posons $Y = H\(X\)$ une fonction de $X$. Alors l'#strong[espérance de $H\(X\)$] (ou de $Y$) est définie par $ "E"\[Y\]= "E"\[H\(X\)\]= sum_(x in bb(R)_X) H\(x\)p\(x\) $ ou $ "E"\[Y\]= "E"\[H\(X\)\]= integral_(- oo)^oo H\(x\)f\(x\)thin d x . $

Un cas particulier…

- $H\(X\)=\(X - mu\)^2arrow.r.double "E"\[\(X - mu\)^2\]= "V"\[X\]= sigma^2 =$ variance de $X$.
]
#if notes [
#teacher-note([Espérance d'une fonction d'une variable aléatoire])[
#strong[PDF d'origine, p.~55]

Ex. : $Y = X^2 arrow.r.double "E"\[Y\]= "E"\[X^2\]= sum_x x^2 p\(x\)$ ou $integral_(- oo)^oo x^2 f\(x\)thin d x$.
]
]

// PDF d’origine, p. 56
#course-page([])[
#underline[Lancer du dé]

$X$ : résultat du dé   $bb(R)_X = { 1\,2\,dots.h\,6 }$. \ $W = X^2$   $bb(R)_W = { 1\,4\,9\,16\,25\,36 }$. $ "E"\[W\]= "E"\[X^2\] & = sum_(x in bb(R)_X) x^2 p\(x\)= 1 dot.op 1 / 6 + 4 dot.op 1 / 6 + dots.h.c + 36 dot.op 1 / 6\
 & = frac(1 + 4 + 9 + 16 + 25 + 36, 6) = #box(stroke: black, inset: 3pt, [$ 91 / 6 $]) approx 15\,17 . $ Attention : $"E"\[X^2\]= 91\/6 eq.not\("E"\[X\]\)^2= 3\,5^2 = 12\,25$.

Utile pour calculer la variance (diapo suivante).
]

// PDF d’origine, p. 57
#course-page([Résultats utiles])[
Supposons que $a$ et $b$ sont des constantes.

- $"E"\[a X + b\]= a "E"\[X\]+ b$

- $"V"\[X\]= "E"\[X^2\]-\("E"\[X\]\)^2$

- $"V"\[a X + b\]= a^2 "V"\[X\]$
]
#if notes [
#teacher-note([Résultats utiles])[
#strong[PDF d'origine, p.~57]

$"E"\[2 X + 3\]= 2 "E"\[X\]+ 3$.

Exemple du dé : $"V"\[X\]= 91\/6 - 3\,5^2 = 35\/12 approx 2\,92$.

$"V"\[2 X + 3\]= 2^2 "V"\[X\]= 4 "V"\[X\]$. « Le $b$ disparaît : décaler $X$ ne change pas sa dispersion ».
]
]

// PDF d’origine, p. 58
#course-page([])[
Prouvez $"E"\[a X + b\]= a "E"\[X\]+ b$ dans le cas d'une variable aléatoire continue.
]
#if notes [
#teacher-note([Page 58])[
#strong[PDF d'origine, p.~58]

$H\(X\)= a X + b$. $ "E"\[a X + b\] & = integral_(- oo)^oo\(a x + b\)f\(x\)thin d x\
 & = integral_(- oo)^oo a x f\(x\)thin d x + integral_(- oo)^oo b f\(x\)thin d x\
 & = a underbrace(integral_(- oo)^oo x f\(x\)thin d x, "E"\[X\]) + b underbrace(integral_(- oo)^oo f\(x\)thin d x, 1) = #box(stroke: black, inset: 3pt, [$ a "E"\[X\]+ b $]) . $
]
]

// PDF d’origine, p. 59
#course-page([])[
Prouvez $"V"\[X\]= "E"\[X^2\]-\("E"\[X\]\)^2$.
]
#if notes [
#teacher-note([Page 59])[
#strong[PDF d'origine, p.~59]

$ "V"\[X\] & = "E"\[\(X - mu\)^2\]= "E"\[X^2 - 2 mu X + mu^2\]\
 & = "E"\[X^2\]- "E"\[2 mu X\]+ "E"\[mu^2\]quad upright("(linéarité, diapo 44)")\
 & = "E"\[X^2\]- 2 mu "E"\[X\]+ mu^2\
 & = "E"\[X^2\]- 2 mu^2 + mu^2 quad upright("car ") "E"\[X\]= mu\
 & = "E"\[X^2\]- mu^2 = #box(stroke: black, inset: 3pt, [$ "E"\[X^2\]-\("E"\[X\]\)^2 $]) . $ Rappel : $"E"\[c\]= c$ si $c$ est une constante.
]
]

// PDF d’origine, p. 60
#course-page([])[
Prouvez $"V"\[a X + b\]= a^2 "V"\[X\]$.
]
#if notes [
#teacher-note([Page 60])[
#strong[PDF d'origine, p.~60]

$ "V"\[a X + b\] & = "E"\[\(a X + b - "E"\[a X + b\]\)^2\]\
 & = "E"\[\(a X + b -\(a mu + b\)\)^2\]quad upright("car ") "E"\[a X + b\]= a mu + b\
 & = "E"\[\(a X - a mu\)^2\]= "E"\[a^2\(X - mu\)^2\]\
 & = a^2 "E"\[\(X - mu\)^2\]quad upright("(") a^2 upright(" est une constante)")\
 & = #box(stroke: black, inset: 3pt, [$ a^2 "V"\[X\] $]) . $
]
]

// PDF d’origine, p. 61
#course-page([Exemple 8 : Retour à l'exemple de la pluie])[
Supposons que les revenus (en centaines de milliers de dollars) générés par un barrage sont bien modélisés par l'équation $R = 10 + 3 X$ (où $X$ est la quantité de pluie). Quelle est la valeur moyenne et l'écart-type de ces revenus? \ Rappel : $"E"\(X\)= 1\/lambda$  $"V"\(X\)= 1\/lambda^2$
]
#if notes [
#teacher-note([Exemple 8 : Retour à l'exemple de la pluie])[
#strong[PDF d'origine, p.~61]

$"E"\[R\]= "E"\[10 + 3 X\]= 10 + 3 "E"\[X\]= 10 + 3\/lambda$.

$"V"\[R\]= "V"\[10 + 3 X\]= 3^2 "V"\[X\]= 9\/lambda^2$. $sigma_R = sqrt("V"\[R\]) = 3\/lambda$.

Ex. : $lambda = 1\/10$, $"E"\[R\]= 40 arrow.r 4 thin 000 thin 000$ \$, $sigma_R = 30 arrow.r 3 thin 000 thin 000$ \$.
]
]

]
