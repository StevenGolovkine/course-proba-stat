#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 33
#divider[Loi normale]

// PDF d’origine, p. 34
#course-page([Loi normale])[
La loi normale est probablement la loi de probabilité la plus utilisée dans les applications de la statistique. Quelques raisons de sa popularité :

- modélise bien la distribution de beaucoup de variables d'intérêt

- approxime la loi de plusieurs variables aléatoires de nature complexe (théorème central limite)

- mène à des résultats analytiques dans plusieurs problèmes d'inférence statistique
]

// PDF d’origine, p. 35
#course-page([Loi normale])[
La loi normale est définie par son espérance et sa variance.

Si $X$ suit une loi normale d'espérance $mu$ et de variance $sigma^2$, dénoté $X tilde.op cal(N)\(mu\,sigma^2\)$ alors $ f\(x\)= 1 / sqrt(2 pi sigma^2) e^(- 1 / 2 (frac(x - mu, sigma))^2)\,quad - oo < x < oo . $ Comme le nom des paramètres l'indique, on a alors $ upright(E)\(X\)= mu #h(2em) upright(V)\(X\)= sigma^2 $
]
#if notes [
#teacher-note([Loi normale])[
#strong[PDF d'origine, p.~35]

$X tilde.op cal(N)\(4\,36\)= cal(N)\(4\,6^2\)$ donne $mu = 4$ et $sigma = 6$. Le deuxième paramètre est la variance.
]
]

// PDF d’origine, p. 36
#course-page([Loi normale])[
#align(center)[#illustration(image("figures/normale_densite.svg"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Loi normale])[
#strong[PDF d'origine, p.~36]

Pour $X tilde.op cal(N)\(0\,1\)$, $f\(- 2\)= f\(2\)$ et $upright(P)\(X < - 2\)= upright(P)\(X > 2\)$. La médiane est $mu$ : 50% de chaque côté, $upright(P)\(X < mu\)= 1\/2 = upright(P)\(X > mu\)$.
]
]

// PDF d’origine, p. 37
#course-page([Loi normale])[
- $f\(x\)gt.eq 0$ pour tout $x in bb(R)$

- $lim_(x arrow.r - oo) f\(x\)= 0$ et $lim_(x arrow.r oo) f\(x\)= 0$

- $f\(mu - x\)= f\(mu + x\)$ pour tout $x in bb(R)$, donc cette densité est symétrique autour de $mu$

- $f\(x\)$ atteint son unique maximum en $x = mu$

- $f\(x\)$ a deux points d'inflexion, un en $mu - sigma$ et un en $mu + sigma$ (la deuxième dérivée est nulle)
]
#if notes [
#teacher-note([Loi normale])[
#strong[PDF d'origine, p.~37]

Sur la courbe dessinée, le maximum est indiqué en $mu$ et deux points orange repèrent les points d'inflexion en $mu - sigma$ et $mu + sigma$.
]
]

// PDF d’origine, p. 38
#course-page([Loi normale])[
Rappel : Si $X tilde.op cal(N)\(mu\,sigma^2\)$ alors $ f\(x\)= 1 / sqrt(2 pi sigma^2) e^(- 1 / 2 (frac(x - mu, sigma))^2)\,quad - oo < x < oo . $ Donc, $ F\(x\)= integral_(- oo)^x 1 / sqrt(2 pi sigma^2) e^(- 1 / 2 (frac(t - mu, sigma))^2) thin d t $ Il n'y a pas de solution analytique à cette intégrale. On doit obtenir ces valeurs à l'aide de logiciels, comme R ou d'une table.
]
#if notes [
#teacher-note([Loi normale])[
#strong[PDF d'origine, p.~38]

$upright(P)\(X lt.eq x\)= F\(x\)$. Annotation manuscrite : « pas de primitive $arrow.r.double$ table de la $cal(N)\(0\,1\)$ ».
]
]

// PDF d’origine, p. 39
#course-page([Loi normale standard])[
La loi $cal(N)\(0\,1\)$ est appelée #strong[loi normale standard] ou encore #strong[loi normale centrée réduite]. Cette loi est très importante, et mérite donc une notation spéciale :

Si $Z tilde.op cal(N)\(0\,1\)$ alors on dénote

- $phi.alt\(z\)$ la densité de $Z$ \ $phi.alt\(z\)=\(2 pi\)^(- 1\/2)e^(- z\/2)$

- $Phi\(z\)$ la fonction de répartition de $Z$

$Phi\(z\)$ n'a toujours pas de forme analytique, mais les livres de statistiques ont une table des valeurs de $Phi\(z\)$.
]
#if notes [
#teacher-note([Loi normale standard])[
#strong[PDF d'origine, p.~39]

L'exposant imprimé est entouré. La note du collègue indique « coquille : $phi\(z\)=\(2 pi\)^(- 1\/2)e^(- z^2\/2)$ ». La fonction de répartition est $Phi\(z\)= F\(z\)= upright(P)\(Z lt.eq z\)$.
]
]

// PDF d’origine, p. 40
#course-page([Loi normale standard])[
#align(center)[#illustration(image("figures/table_normale_extrait.svg"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Loi normale standard])[
#strong[PDF d'origine, p.~40]

Pour $1\,28 = 1\,2 + 0\,08$, la ligne $1\,2$ et la colonne $0\,08$ donnent $upright(P)\(Z lt.eq 1\,28\)= Phi\(1\,28\)= 0\,89973$. La seconde lecture encadre $upright(P)\(Z lt.eq 0\,936\)$ entre $0\,82381$ et $0\,82639$.
]
]

// PDF d’origine, p. 41
#course-page([Loi normale standard])[
On suppose que $X tilde.op cal(N)\(0\,1\)$.

Quelle est la probabilité que $X$ soit plus petit que $1\,15$?

Quelle est la probabilité que $X$ soit plus grand que $1\,15$?
]
#if notes [
#teacher-note([Loi normale standard])[
#strong[PDF d'origine, p.~41]

$ upright(P)\(X < 1\,15\)= Phi\(1\,15\)= 0\,87493 . $ $ upright(P)\(X > 1\,15\)= 1 - Phi\(1\,15\)= 1 - 0\,87493 = 0\,12507 . $ Les croquis hachurent successivement l'aire à gauche et celle à droite du même seuil.
]
]

// PDF d’origine, p. 42
#course-page([Loi normale standard])[
Quelle est la probabilité que $X$ soit entre $0\,4$ et $2\,12$?

Quelle est la probabilité que $X$ soit plus petit que $- 1\,4$?
]
#if notes [
#teacher-note([Loi normale standard])[
#strong[PDF d'origine, p.~42]

$ upright(P)\(0\,4 < X < 2\,12\)= Phi\(2\,12\)- Phi\(0\,4\)= 0\,98300 - 0\,65542 = 0\,32758 . $ Par symétrie, $ upright(P)\(X < - 1\,4\)= upright(P)\(X > 1\,4\)= 1 - Phi\(1\,4\)= 1 - 0\,91924 = 0\,08076 . $ Règle inscrite : $Phi\(- a\)= 1 - Phi\(a\)$.
]
]

// PDF d’origine, p. 43
#course-page([Loi normale standard])[
Quelle est la probabilité que $X$ soit entre $- 1\,3$ et $1\,98$?

Quelle est la probabilité que $\|X\|$ soit plus petit que $2$?
]
#if notes [
#teacher-note([Loi normale standard])[
#strong[PDF d'origine, p.~43]

$ upright(P)\(- 1\,3 < X < 1\,98\) & = Phi\(1\,98\)- Phi\(- 1\,3\)\
 & = 0\,97615 -\(1 - 0\,90320\)= 0\,87935 .\
upright(P)\(\|X\|< 2\) & = upright(P)\(- 2 < X < 2\)= 2 Phi\(2\)- 1\
 & = 2\(0\,97725\)- 1 = 0\,9545 . $ Si $a > 0$, $upright(P)\(\|X\|< a\)= 2 Phi\(a\)- 1$.
]
]

// PDF d’origine, p. 44
#course-page([Loi normale standard])[
On peut aussi lire la table dans l'autre sens, c-à-d trouver les valeurs de $x$ à partir des probabilités :

Quelle est la valeur $c$ telle que $upright(P)\(X < c\)= 78 %$?

Quelle est la valeur $c$ telle que $upright(P)\(X > c\)= 94\,3 %$?
]
#if notes [
#teacher-note([Loi normale standard])[
#strong[PDF d'origine, p.~44]

On cherche $0\,78$ dans la table : $Phi\(0\,77\)= 0\,77935$ et $Phi\(0\,78\)= 0\,78230$. La valeur la plus proche donne $c tilde.eq 0\,77$.

$upright(P)\(X > c\)= 0\,943 > 0\,5$, donc $c < 0$. Par symétrie $upright(P)\(X < - c\)= 0\,943$ et $Phi\(1\,58\)= 0\,94295$. Ainsi $c tilde.eq - 1\,58$.
]
]

// PDF d’origine, p. 45
#course-page([Standardisation])[
Si $X tilde.op cal(N)\(mu\,sigma^2\)$, et qu'on veut calculer des probabilités pour $X$, on peut utiliser la table pour la loi normale standard grâce au processus de #strong[standardisation] : $ F_X\(x\)= upright(P)\(X lt.eq x\) & = integral_(- oo)^x 1 / sqrt(2 pi sigma^2) e^(- 1 / 2\(frac(t - mu, sigma)\)^2) thin d t\
 & = integral_(- oo)^(\(x - mu\)\/sigma) 1 / sqrt(2 pi) e^(- 1 / 2 z^2) thin d z\
 & = Phi (frac(x - mu, sigma)) . $ Pour calculer la valeur de la fonction de répartition en $x$ pour une $cal(N)\(mu\,sigma^2\)$, on peut simplement calculer la fonction de répartition de la loi normale standard en $frac(x - mu, sigma)$, par exemple à l'aide de la table.
]
#if notes [
#teacher-note([Standardisation])[
#strong[PDF d'origine, p.~45]

$z =\(t - mu\)\/sigma$ et $d t = sigma thin d z$. La dernière ligne représente $upright(P) { Z lt.eq\(x - mu\)\/sigma }$.
]
]

// PDF d’origine, p. 46
#course-page([Standardisation])[
Un raisonnement similaire permet de montrer que si $ X tilde.op cal(N)\(mu\,sigma^2\) $ alors $ Z = frac(\(X - mu\), sigma) tilde.op cal(N)\(0\,1\). $ #strong[$arrow.r.double$ Seule une table de la loi normale standard est requise!]
]
#if notes [
#teacher-note([Standardisation])[
#strong[PDF d'origine, p.~46]

$upright(E)\[X\]= mu$, $upright(V)\[X\]= sigma^2$. On divise par l'écart-type : $ frac(X - upright(E)\[X\], sqrt(upright(V)\[X\])) tilde.op cal(N)\(0\,1\). $ Exemple : si $X tilde.op cal(N)\(5\,16\)$ alors $Z =\(X - 5\)\/4 tilde.op cal(N)\(0\,1\)$.
]
]

// PDF d’origine, p. 47
#course-page([Standardisation])[
Supposons que $X tilde.op cal(N)\(mu\,sigma^2\)$ et que l'on cherche $upright(P)\(a < X lt.eq b\)$. Alors si $Z =\(X - mu\)\/sigma$, on a que $Z tilde.op cal(N)\(0\,1\)$. Donc $ upright(P)\(a < X lt.eq b\) & = upright(P) (frac(a - mu, sigma) < frac(X - mu, sigma) lt.eq frac(b - mu, sigma))\
 & = upright(P) (frac(a - mu, sigma) < Z lt.eq frac(b - mu, sigma))\
 & = Phi (frac(b - mu, sigma)) - Phi (frac(a - mu, sigma)) . $
]

// PDF d’origine, p. 48
#course-page([Standardisation])[
Les problèmes impliquant des calculs de probabilités pour la loi normale se résolvent donc en deux étapes :

+ standardiser la v.a. d'intérêt pour obtenir des probabilités impliquant la $cal(N)\(0\,1\)$\;

+ aller chercher les valeurs de $Phi\(dot.op\)$ dans une table

Comme la densité $cal(N)\(0\,1\)$ est symétrique autour de 0, $ Phi\(- x\)= 1 - Phi\(x\)quad upright("pour tout ") x in bb(R) . $ Les livres donnent donc généralement les valeurs de $Phi\(x\)$ pour $x > 0$.
]
#if notes [
#teacher-note([Standardisation])[
#strong[PDF d'origine, p.~48]

Les deux queues de la courbe, à gauche de $- x$ et à droite de $x$, sont hachurées de la même couleur.
]
]

// PDF d’origine, p. 49
#course-page([Exemple 1])[
La masse (en tonnes) des camions passant sur un viaduc peut être vue comme une v.a. normale de moyenne 50 et d'écart-type 10.

\(i) Quelle est la probabilité qu'un camion pèse plus de 70 tonnes?

\(ii) Quelle proportion des camions pèse entre 40 et 60 tonnes?
]
#if notes [
#teacher-note([Exemple 1])[
#strong[PDF d'origine, p.~49]

$X$ est la masse en tonnes, $X tilde.op cal(N)\(50\,10^2\)$, et $Z tilde.op cal(N)\(0\,1\)$. $ upright(P)\(X > 70\) & = upright(P)\(Z > 2\)= 1 - Phi\(2\)= 1 - 0\,97725 = 0\,02275 .\
upright(P)\(40 < X < 60\) & = upright(P)\(- 1 < Z < 1\)= 2 Phi\(1\)- 1\
 & = 2\(0\,84134\)- 1 tilde.eq 0\,6827 . $
]
]

// PDF d’origine, p. 50
#course-page([Exemple 1 (suite)])[
\(iii) Quelle est la masse, disons $m_1$, telle que 97,5% des camions ont une masse inférieure à $m_1$?

\(iv) Quelle est la masse, disons $m_2$, telle que 97,5% des camions ont une masse supérieure à $m_2$?
]
#if notes [
#teacher-note([Exemple 1 (suite)])[
#strong[PDF d'origine, p.~50]

$upright(P)\(X < m_1\)= 0\,975$ donne $\(m_1 - 50\)\/10 = 1\,96$ par la table et donc $m_1 = 69\,6$ tonnes.

$upright(P)\(X > m_2\)= 0\,975$ donne $\(m_2 - 50\)\/10 = - 1\,96$ par symétrie, soit $m_2 = 30\,4$ tonnes.
]
]

// PDF d’origine, p. 51
#course-page([Loi normale])[
#strong[Une combinaison linéaire de variables aléatoires normales est aussi une variable aléatoire normale], peu importe si les v.a. sont indépendantes ou pas --- à condition qu'elles soient #strong[conjointement normales] (et pas seulement normales chacune de leur côté).

On peut calculer sa moyenne et sa variance avec les formules vues précédemment pour les combinaisons linéaires de variables aléatoires.

Par exemple, si $X_1\,X_2\,dots.h\,X_n$ sont des v.a. #strong[indépendantes] et que $X_i tilde.op cal(N)\(mu_i\,sigma_i^2\)$ pour $i = 1\,dots.h\,n$, alors $ Y = X_1 + X_2 + dots.h.c + X_n tilde.op cal(N) #h(-1em) (sum_(i = 1)^n mu_i \, sum_(i = 1)^n sigma_i^2) $ et $ W = a_1 X_1 + dots.h.c + a_n X_n tilde.op cal(N) #h(-1em) (sum_(i = 1)^n a_i mu_i \, sum_(i = 1)^n a_i^2 sigma_i^2) . $
]
#if notes [
#teacher-note([Loi normale])[
#strong[PDF d'origine, p.~51]

Annotations en vert : $upright(E)\[a_i X_i\]= a_i mu_i$ et $upright(V)\[a_i X_i\]= a_i^2 sigma_i^2$.
]
]

// PDF d’origine, p. 52
#course-page([Exemple 2])[
Le portefeuille d'actions de votre firme est constitué à 20% d'actions de ABC, 30% d'actions de EFG et 50% d'actions de WXY. On vous dit que les rendements des trois titres sont des v.a. normales indépendantes de variance 0,09 et de moyenne 0,12 pour ABC, 0,15 pour EFG et 0,18 pour WXY. Quelle est la probabilité que le rendement global de ce portefeuille excède 0,17?

\(Note : Le rendement global du portefeuille est la combinaison linéaire des rendements des actions individuelles dont les poids sont les proportions de chaque action dans le portefeuille.)
]
#if notes [
#teacher-note([Exemple 2])[
#strong[PDF d'origine, p.~52]

$A tilde.op cal(N)\(0\,12\;0\,09\)$, $E tilde.op cal(N)\(0\,15\;0\,09\)$ et $W tilde.op cal(N)\(0\,18\;0\,09\)$. $ R & = 0\,2 A + 0\,3 E + 0\,5 W\,\
upright(E)\[R\] & = 0\,2\(0\,12\)+ 0\,3\(0\,15\)+ 0\,5\(0\,18\)= 0\,159\,\
upright(V)\[R\] & = 0\,2^2\(0\,09\)+ 0\,3^2\(0\,09\)+ 0\,5^2\(0\,09\)= 0\,0342 . $ Pas de covariance par indépendance. $R tilde.op cal(N)\(0\,159\;0\,0342\)$.
]
]

// PDF d’origine, p. 53
#course-page([Exemple 2 (suite)])[
$ R tilde.op cal(N)\(0\,159 thin\;sigma^2 = 0\,0342\) $ $ upright(P)\(R > 0\,17\) & = upright(P) (frac(R - 0\,159, sqrt(0\,0342)) > frac(0\,17 - 0\,159, sqrt(0\,0342)))\
 & = upright(P)\(Z > 0\,0595\)tilde.eq upright(P)\(Z > 0\,06\)\
 & = 1 - Phi\(0\,06\)= 1 - 0\,52392\
 & = 0\,47608 tilde.eq #box(stroke: black, inset: 3pt, [$ 0\,476 $]) . $ Table : on arrondit $z$ à 2 décimales.
]

]
