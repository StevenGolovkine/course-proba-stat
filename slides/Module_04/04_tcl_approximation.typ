#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 54
#course-page([Un résultat très (très) utile])[
#strong[Théorème.] \ Soit $X_1\,X_2\,dots.h\,X_n$ des variables aléatoires indépendantes de moyenne $mu < oo$, de variance $sigma^2 < oo$, de loi de probabilité quelconque.

Alors si $n$ est assez grand (généralement $n gt.eq 30$), $ Y & = X_1 + dots.h + X_n med approx med cal(N)\(n mu\,n sigma^2\)\
overline(X) & = frac(X_1 + dots.h + X_n, n) med approx med cal(N) (mu \, sigma^2 / n) . $

Nous appelons ce théorème, le #emph[théorème central limite] (TCL).

Le seuil $n gt.eq 30$ est indicatif : la vitesse de convergence dépend en réalité de l'asymétrie de la distribution sous-jacente (une loi très asymétrique peut nécessiter un $n$ plus grand).
]
#if notes [
#teacher-note([Un résultat très (très) utile])[
#strong[PDF d'origine, p.~54]

« Quelconque » est souligné et annoté « pas nécessairement normale ». Le signe $approx$ se lit « suit approximativement ».
]
]

// PDF d’origine, p. 55
#course-page([])[
#columns((0.48fr, 0.48fr,), [#strong[1)] Vous tirez une boule dans une urne contenant 3 boules numérotées : 1, 2, 3.

#strong[Vrai ou Faux?] \ #emph[La valeur de la boule tirée a la distribution de probabilité suivante :]

#illustration(image("figures/urne_1.png"), w: 70%, h: 125pt)], [#strong[2)] Vous remettez la boule dans l'urne et tirez une boule à nouveau.

#strong[Vrai ou Faux?] \ #emph[La somme des deux numéros tirés a la distribution de probabilité suivante :]

#illustration(image("figures/urne_2.png"), w: 70%, h: 125pt)])
]
#if notes [
#teacher-note([Page 55])[
#strong[PDF d'origine, p.~55]

Un grand trait violet traverse les deux propositions de cet exercice.
]
]

// PDF d’origine, p. 56
#course-page([Exemple 3])[
Supposons que les demandes quotidiennes en électricité de 100 usines peuvent être vues comme des v.a. indépendantes de moyenne 10 kWh et d'écart-type 5 kWh. Quelle est la probabilité approximative que la demande quotidienne totale en électricité de ces 100 usines excède la capacité de 1100 kWh du réseau qui les alimente?
]
#if notes [
#teacher-note([Exemple 3])[
#strong[PDF d'origine, p.~56]

$X_i$ : demande de l'usine $i$ en kWh, de loi inconnue, avec $upright(E)\[X_i\]= 10$ et $upright(V)\[X_i\]= 5^2 = 25$. Le manuscrit relève $n = 100 gt.eq 30$. $ Y = X_1 + dots.h.c + X_100 approx cal(N)\(100 times 10 thin\;100 times 25\)= cal(N)\(1000 thin\;2500\). $ $ upright(P)\(Y > 1100\)approx upright(P) (frac(Y - 1000, sqrt(2500)) > frac(1100 - 1000, 50)) . $ Suite à la page suivante.
]
]

// PDF d’origine, p. 57
#course-page([Exemple 3 (solution)])[
$  & = upright(P)\(Z > 2\)= 1 - Phi\(2\)\
 & = 1 - 0\,97725 = #box(stroke: black, inset: 3pt, [$ 0\,02275 $]) $ où $Z tilde.op cal(N)\(0\,1\)$.

Approximation car TCL (loi des $X_i$ inconnue, mais $n = 100 gt.eq 30$).
]

// PDF d’origine, p. 58
#divider[Application : approximation de la loi binomiale par la loi normale]

// PDF d’origine, p. 59
#course-page([Idée générale])[
Une v.a. binomiale peut être écrite comme une somme de v.a. indépendantes :

On peut donc approximer sa distribution par une loi normale, pourvu que $n$ soit assez grand (par exemple, $n p gt.eq 5$ et $n\(1 - p\)gt.eq 5$) :
]
#if notes [
#teacher-note([Idée générale])[
#strong[PDF d'origine, p.~59]

$X tilde.op upright(B i n)\(n\,p\)$ et $X = Y_1 + dots.h.c + Y_n$ où les $Y_i tilde.op upright(B e r n o u l l i)\(p\)$ sont indépendantes. $upright(E)\[Y_i\]= p$ et $upright(V)\[Y_i\]= p\(1 - p\)$.

Ainsi $upright(E)\[X\]= n p$ et $upright(V)\[X\]= n p\(1 - p\)$. Par le TCL, $ X approx cal(N) #scale(x: 120%, y: 120%)[\(] n p thin\;n p\(1 - p\)#scale(x: 120%, y: 120%)[\)] . $
]
]

// PDF d’origine, p. 60
#course-page([Exemple])[
Un étudiant fait une erreur de calcul dans 10% de ses calculs. S'il doit répondre à un examen qui demande 100 calculs différents, quelle est la probabilité qu'il fasse plus de 5 erreurs de calcul?
]
#if notes [
#teacher-note([Exemple])[
#strong[PDF d'origine, p.~60]

$X$, nombre d'erreurs sur 100 calculs, suit une $upright(B i n)\(100\;0\,1\)$ selon la note. $n p = 10 gt.eq 5$, $n\(1 - p\)= 90 gt.eq 5$. $upright(E)\[X\]= 10$, $upright(V)\[X\]= 100\(0\,1\)\(0\,9\)= 9$. Donc $X approx cal(N)\(10\;3^2\)$. $ upright(P)\(X > 5\) & approx upright(P) #scale(x: 120%, y: 120%)[\(] Z >\(5 - 10\)\/3 #scale(x: 120%, y: 120%)[\)] = upright(P)\(Z > - 1\,67\)\
 & = upright(P)\(Z < 1\,67\)= Phi\(1\,67\)= 0\,95254 . $ Valeur exacte indiquée : $1 - sum_(x = 0)^5 binom(100, x) 0\,1^x 0\,9^(100 - x) = 0\,94242$.
]
]

// PDF d’origine, p. 61
#course-page([Exemple (suite)])[
Quelle est la probabilité que l'étudiant fasse exactement 5 erreurs?
]
#if notes [
#teacher-note([Exemple (suite)])[
#strong[PDF d'origine, p.~61]

$upright(P)\(X = 5\)approx upright(P)\(Z = - 1\,67\)= 0$?! La loi normale est continue. Vraie valeur : $binom(100, 5) 0\,1^5 thin 0\,9^95 = 0\,0339$.

Correction pour la continuité, telle qu'annotée : $ upright(P)\(X = 5\) & approx upright(P)\(4\,5 lt.eq X lt.eq 5\,5\)= upright(P)\(- 1\,83 lt.eq Z lt.eq - 1\,5\)\
 & = Phi\(- 1\,5\)- Phi\(- 1\,83\)= 0\,06681 - 0\,03362 = 0\,03319 . $
]
]

// PDF d’origine, p. 62
#course-page([Correction pour la continuité])[
Puisque la loi binomiale est discrète mais que la loi normale est continue, on doit faire une correction pour la continuité.

Pour calculer $upright(P)\(X = a\)$ on calcule $upright(P)\(a - 0\,5 lt.eq X lt.eq a + 0\,5\)$ :

De même pour les autres probabilités : $ upright(P)\(X lt.eq a\) & approx\
upright(P)\(X < a\) & approx\
upright(P)\(X gt.eq a\) & approx\
upright(P)\(X > a\) & approx $
]
#if notes [
#teacher-note([Correction pour la continuité])[
#strong[PDF d'origine, p.~62]

Le schéma associe à chaque entier l'intervalle d'une unité centré sur lui. Exemple : $upright(P)\(X = 5\)approx upright(P)\(4\,5 lt.eq X lt.eq 5\,5\)$. Les réponses manuscrites sont $ upright(P)\(X lt.eq a\) & approx upright(P)\(X lt.eq a + 0\,5\)\, & upright(P)\(X < a\) & approx upright(P)\(X lt.eq a - 0\,5\)\,\
upright(P)\(X gt.eq a\) & approx upright(P)\(X gt.eq a - 0\,5\)\, & upright(P)\(X > a\) & approx upright(P)\(X gt.eq a + 0\,5\). $
]
]

// PDF d’origine, p. 63
#course-page([Exemple (suite) avec correction])[
Un étudiant fait une erreur de calcul dans 10% de ses calculs. S'il doit répondre à un examen qui demande 100 calculs différents, quelle est la probabilité qu'il fasse plus de 5 erreurs de calcul?
]
#if notes [
#teacher-note([Exemple (suite) avec correction])[
#strong[PDF d'origine, p.~63]

Par le TCL, $X approx cal(N)\(10\;3^2\)$. Le manuscrit indique $ upright(P)\(X > 5\) & = upright(P)\(X gt.eq 6\)approx upright(P)\(X gt.eq 5\,5\)\
 & = upright(P) (frac(X - 10, 3) gt.eq frac(5\,5 - 10, 3))\
 & = upright(P)\(Z gt.eq - 1\,5\)= upright(P)\(Z lt.eq 1\,5\)= Phi\(1\,5\)= 0\,93319 . $ $Z tilde.op cal(N)\(0\,1\)$. Dans l'encadré : probabilité exacte $0\,94242$\; sans correction $0\,95254$.
]
]

]
