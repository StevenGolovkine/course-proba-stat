#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 11
#divider[Intervalles de confiance pour la moyenne]

// PDF d’origine, p. 12
#course-page([Cas 1 pour $mu$ : loi normale, variance CONNUE])[
- On suppose que $X_1\,dots.h\,X_n$ i.i.d. loi $cal(N)\(mu\,sigma^2\)$, où $sigma^2$ est une valeur connue.

- On déduit que $overline(X) tilde.op cal(N) #h(-1em) (mu \, sigma^2 / n)$, donc que $Z = frac(overline(X) - mu, sigma\/sqrt(n)) tilde.op cal(N)\(0\,1\)$

- Soit $z_(alpha\/2)$, la valeur telle que $upright(P)\(Z > z_(alpha\/2)\)= alpha\/2$. On a donc que

#illustration(image("figures/densite-normale.png"), w: 70%, h: 118pt)  $upright(P)\(- z_(alpha\/2) lt.eq Z lt.eq z_(alpha\/2)\)= 1 - alpha$.
]
#if notes [
#teacher-note([Cas 1 pour $mu$ : loi normale, variance CONNUE])[
#strong[PDF d'origine, p.~12, diapo 11]

Dans chaque queue de la loi normale, l'aire vaut $alpha\/2$. Si $1 - alpha = 95 thin %$, $z_(0\,025) = 1\,96$.
]
]

// PDF d’origine, p. 13–14
#if not notes [
#course-page([Cas 1 pour $mu$ : loi normale, variance connue])[
- On cherche $\[C_1\,C_2\]$ telles que $upright(P)\(C_1 lt.eq mu lt.eq C_2\)= 1 - alpha$

- On sait que $upright(P) #h(-1em) (- z_(alpha\/2) lt.eq frac(overline(X) - mu, sigma\/sqrt(n)) lt.eq z_(alpha\/2)) = 1 - alpha$
]
]
#course-page([Cas 1 pour $mu$ : loi normale, variance connue])[
- On cherche $\[C_1\,C_2\]$ telles que $upright(P)\(C_1 lt.eq mu lt.eq C_2\)= 1 - alpha$

- On sait que $upright(P) #h(-1em) (- z_(alpha\/2) lt.eq frac(overline(X) - mu, sigma\/sqrt(n)) lt.eq z_(alpha\/2)) = 1 - alpha$

- En isolant $mu$ : $ overline(X) - z_(alpha\/2) sigma / sqrt(n) lt.eq mu lt.eq overline(X) + z_(alpha\/2) sigma / sqrt(n) $
]
#if notes [
#teacher-note([Cas 1 pour $mu$ : loi normale, variance connue])[
#strong[PDF d'origine, p.~14, diapo 12]

$mu$ joue le rôle de $theta$. Le quotient suit la loi $cal(N)\(0\,1\)$. Pour isoler $mu$, multiplier par $sigma\/sqrt(n)$ : $ - z_(alpha\/2) sigma / sqrt(n) lt.eq overline(X) - mu lt.eq z_(alpha\/2) sigma / sqrt(n) . $ Soustraire $overline(X)$, puis multiplier par $- 1$, ce qui inverse le sens des inégalités. Les deux extrémités dans le résultat sont $C_1$ et $C_2$.
]
]

// PDF d’origine, p. 15
#course-page([Donc IC$\(1 - alpha\)$ pour $mu$, $sigma^2$ connue])[
$ [overline(X) - z_(alpha\/2) sigma / sqrt(n) med \; med overline(X) + z_(alpha\/2) sigma / sqrt(n)] #h(2em) quad overline(X) plus.minus underbrace(z_(alpha\/2) sigma / sqrt(n), upright("marge d’erreur (M.E.)")) $

#columns((0.54fr, 0.44fr,), [- Centré en $overline(X)$

- M.E. = moitié de la longueur de l'IC

- Si $sigma^2 arrow.t$, M.E. $arrow.t$

- Si $n arrow.t$, M.E. $arrow.b$

- Si $1 - alpha arrow.t$ (donc $z_(alpha\/2) arrow.t$), M.E. $arrow.t$], [Quantiles usuels (table) : $ 1 - alpha = 90 thin % & med arrow.r med z_(0\,05) = 1\,645\
1 - alpha = 95 thin % & med arrow.r med z_(0\,025) = 1\,96\
1 - alpha = 99 thin % & med arrow.r med z_(0\,005) = 2\,576 $])
]

// PDF d’origine, p. 16
#course-page([Exemple 1])[
Soit $X$, le diamètre (en cm) des disques de frein produits par une machine, où $X tilde.op cal(N)\(mu\,0\,0009\)$. On choisit un échantillon de 9 disques au hasard et on calcule un diamètre moyen de $12\,05$ cm.

#strong[a)] Donnez un intervalle de confiance de niveau 95 % pour $mu$.
]
#if notes [
#teacher-note([Exemple 1])[
#strong[PDF d'origine, p.~16, diapo 13]

$1 - alpha = 0\,95$, $alpha = 0\,05$ et $alpha\/2 = 0\,025$. $sigma = sqrt(0\,0009) = 0\,03$, $sqrt(n) = 3$, $z_(0\,025) = 1\,96$ et $macron(x) = 12\,05$. $ 12\,05 plus.minus 1\,96 thin frac(0\,03, 3) = 12\,05 plus.minus 0\,0196 quad arrow.r.double quad\[12\,0304 thin\;thin 12\,0696\]tilde.eq\[12\,03 thin\;thin 12\,07\]med upright(c m) . $ On a confiance à 95 % que le diamètre moyen $mu$ est entre 12,03 et 12,07 cm.
]
]

// PDF d’origine, p. 17
#course-page([])[
Déterminez si les énoncés suivants (liés à l'exemple 1) sont vrais ou faux.

- 95 % des disques de cette compagnie ont un diamètre entre 12,03 et 12,07 cm.

- 95 % des intervalles calculés avec cette formule (à partir d'échantillons différents) contiendraient le vrai diamètre moyen.

- On a confiance à 95 % que la vraie valeur de $mu$ est comprise entre 12,03 et 12,07 cm.

- Si on prenait un nouvel échantillon de taille $n = 9$, la probabilité que sa moyenne $overline(X)$ soit entre 12,03 et 12,07 cm est de 95 %.
]
#if notes [
#teacher-note([Page 17])[
#strong[PDF d'origine, p.~17, diapo 14]

1) Faux : l'IC porte sur la moyenne $mu$, pas sur les diamètres individuels $X_i$. 2) Vrai : c'est le sens du niveau de confiance (répétitions). 3) Vrai : façon correcte d'interpréter l'IC calculé. 4) Faux : $overline(X)$ est centrée en $mu$ (inconnu), pas en 12,05. Voir la page suivante.
]
]

// PDF d’origine, p. 18
#course-page([Quatrième énoncé])[
$overline(X) tilde.op cal(N) #h(-1em) (mu \, frac(0\,0009, 9)) quad arrow.r.double quad sigma_(overline(X)) = frac(0\,03, 3) = 0\,01$.

$upright(P)\(mu - 0\,0196 lt.eq overline(X) lt.eq mu + 0\,0196\)= 95 thin %$. \ Mais $upright(P)\(12\,03 lt.eq overline(X) lt.eq 12\,07\)$ dépend de $mu$ : $tilde.eq 95 thin %$ seulement si $mu = 12\,05$.

#columns((0.47fr, 0.51fr,), [Ex. : si $mu = 12\,065$, $ upright(P)\(12\,03 lt.eq overline(X) lt.eq 12\,07\) & = Phi\(0\,5\)- Phi\(- 3\,5\)\
 & tilde.eq 0\,69 eq.not 0\,95 . $ $mu$ fixe mais inconnu : on ne sait pas où est 12,05 par rapport à $mu$.], [#illustration(image("figures/figure-02.svg"), w: 83%, h: 175pt)])
]

// PDF d’origine, p. 19
#course-page([Exemple 1 : taille d'échantillon])[
#strong[b)] Quelle taille d'échantillon devrait-on collecter pour que la marge d'erreur sur l'estimation du diamètre moyen ne dépasse pas 0,01 cm, si on conserve un niveau de confiance de 95 %?
]
#if notes [
#teacher-note([Exemple 1 : taille d'échantillon])[
#strong[PDF d'origine, p.~19, diapo 15]

On veut une M.E. $lt.eq 0\,01$ et on cherche $n$ : $ z_(0\,025) sigma / sqrt(n) lt.eq 0\,01\,#h(2em) 1\,96 frac(0\,03, sqrt(n)) lt.eq 0\,01 med arrow.r.double med sqrt(n) gt.eq 5\,88 med arrow.r.double med n gt.eq 5\,88^2 = 34\,57 . $ On arrondit l'entier vers le haut : $n = 35$ disques. En général, $n gt.eq\(z_(alpha\/2) sigma\/upright("M.E.")\)^2$.
]
]

// PDF d’origine, p. 20
#course-page([Cas 2 pour $mu$ : loi normale, variance INCONNUE])[
- On suppose que $X_1\,dots.h\,X_n$ i.i.d. loi $cal(N)\(mu\,sigma^2\)$, où $sigma^2$ est une valeur inconnue, donc à estimer par $S^2$.

- On déduit que $overline(X) tilde.op upright(N) #h(-1em) (mu \, sigma^2 / n)$, donc $T = frac(overline(X) - mu, S\/sqrt(n)) tilde.op t_(n - 1)$

- Soit $t_(alpha\/2\;thin n - 1)$, la valeur telle que $upright(P)\(T > t_(alpha\/2\;thin n - 1)\)= alpha\/2$. Ainsi,

#illustration(image("figures/densite-student.png"), w: 70%, h: 118pt)  $upright(P)\(- t_(alpha\/2\;thin n - 1) lt.eq T lt.eq t_(alpha\/2\;thin n - 1)\)= 1 - alpha$.
]
#if notes [
#teacher-note([Cas 2 pour $mu$ : loi normale, variance INCONNUE])[
#strong[PDF d'origine, p.~20, diapo 16]

$S^2 = sum_i\(X_i - overline(X)\)^2\/\(n - 1\)$. La loi de Student possède $nu = n - 1$ degrés de liberté. Elle est plus étalée que la $cal(N)\(0\,1\)$ et tend vers celle-ci quand $n arrow.r oo$. Chaque queue contient $alpha\/2$.
]
]

// PDF d’origine, p. 21–22
#if not notes [
#course-page([Cas 2 pour $mu$ : loi normale, variance inconnue])[
- On cherche $\[C_1\,C_2\]$ telles que $upright(P)\(C_1 lt.eq mu lt.eq C_2\)= 1 - alpha$

- On sait que $upright(P) #h(-1em) (- t_(alpha\/2\;thin n - 1) lt.eq frac(overline(X) - mu, S\/sqrt(n)) lt.eq t_(alpha\/2\;thin n - 1)) = 1 - alpha$
]
]
#course-page([Cas 2 pour $mu$ : loi normale, variance inconnue])[
- On cherche $\[C_1\,C_2\]$ telles que $upright(P)\(C_1 lt.eq mu lt.eq C_2\)= 1 - alpha$

- On sait que $upright(P) #h(-1em) (- t_(alpha\/2\;thin n - 1) lt.eq frac(overline(X) - mu, S\/sqrt(n)) lt.eq t_(alpha\/2\;thin n - 1)) = 1 - alpha$

- En isolant $mu$ : $ overline(X) - t_(alpha\/2\;thin n - 1) S / sqrt(n) lt.eq mu lt.eq overline(X) + t_(alpha\/2\;thin n - 1) S / sqrt(n) $
]
#if notes [
#teacher-note([Cas 2 pour $mu$ : loi normale, variance inconnue])[
#strong[PDF d'origine, p.~22, diapo 17]

Le quotient suit une loi $t_(n - 1)$. On lit $C_1$ et $C_2$ aux extrémités. L'IC a la même forme que dans le cas 1 : $sigma$ est remplacé par $S$ et $z_(alpha\/2)$ par $t_(alpha\/2\;thin n - 1)$. La marge d'erreur vaut $t_(alpha\/2\;thin n - 1) S\/sqrt(n)$.
]
]

// PDF d’origine, p. 23
#course-page([Exemple 2])[
Retournons à l'exemple des disques. Supposons que $sigma^2$ n'était pas connue et qu'on l'estime par la variance échantillonnale des 9 diamètres observés, soit $s^2 = 0\,0009 med upright(c m)^2$.

Donnez un intervalle de confiance à 95 % pour $mu$. Comparez-le avec l'intervalle obtenu en supposant la variance connue.
]
#if notes [
#teacher-note([Exemple 2])[
#strong[PDF d'origine, p.~23, diapo 18]

$n - 1 = 8$, $t_(0\,025\;8) = 2\,306$ et $s = sqrt(0\,0009) = 0\,03$. $ 12\,05 plus.minus 2\,306 thin frac(0\,03, 3) = 12\,05 plus.minus 0\,0231 quad arrow.r.double quad\[12\,027 thin\;thin 12\,073\]med upright(c m) . $ L'IC est plus large qu'avec $sigma^2$ connue ($\[12\,030 thin\;thin 12\,070\]$), car $2\,306 > 1\,96$ : le prix à payer pour estimer $sigma$ par $s$.
]
]

// PDF d’origine, p. 24–25
#if not notes [
#course-page([Cas 3 pour $mu$ : loi inconnue, $n$ grand])[
- On suppose que $X_1\,dots.h\,X_n$ sont i.i.d. d'une loi inconnue.

- Peut-on construire des intervalles de confiance?
]
]
#course-page([Cas 3 pour $mu$ : loi inconnue, $n$ grand])[
- On suppose que $X_1\,dots.h\,X_n$ sont i.i.d. d'une loi inconnue.

- Peut-on construire des intervalles de confiance?

- L'idée : utiliser le #strong[théorème central limite (TCL)] et le fait que pour $n$ grand : $ S^2 tilde.eq sigma^2 quad upright("et") quad overline(X) approx cal(N)\(mu\,S^2\/n\)quad arrow.r.double $

- Si $n$ est grand, on peut construire des intervalles de confiance dont le niveau sera approximativement du niveau désiré.
]
#if notes [
#teacher-note([Cas 3 pour $mu$ : loi inconnue, $n$ grand])[
#strong[PDF d'origine, p.~25, diapo 19]

Après la flèche, l'annotation complète $frac(overline(X) - mu, S\/sqrt(n)) approx cal(N)\(0\,1\)$, même si les $X_i$ ne sont pas normales. Le seuil indiqué sous « si $n$ est grand » est $n gt.eq 30$.
]
]

// PDF d’origine, p. 26
#course-page([Cas 3 pour $mu$ : loi inconnue, $n$ grand])[
- On cherche $\[C_1\,C_2\]$ telles que $upright(P)\(C_1 lt.eq mu lt.eq C_2\)= 1 - alpha$

- On sait que $upright(P) #h(-1em) (- z_(alpha\/2) lt.eq frac(overline(X) - mu, S\/sqrt(n)) lt.eq z_(alpha\/2)) approx 1 - alpha$

- On déduit que $upright(P) #h(-1em) (overline(X) - z_(alpha\/2) S / sqrt(n) lt.eq mu lt.eq overline(X) + z_(alpha\/2) S / sqrt(n)) approx 1 - alpha$
]
#if notes [
#teacher-note([Cas 3 pour $mu$ : loi inconnue, $n$ grand])[
#strong[PDF d'origine, p.~26, diapo 20]

L'approximation est attribuée au TCL. La marge d'erreur est $z_(alpha\/2) S\/sqrt(n)$. Niveau approximativement $1 - alpha$ (TCL, $n gt.eq 30$); $S$ remplace $sigma$ inconnue.
]
]

// PDF d’origine, p. 27
#course-page([Exemple 3])[
Pour estimer le salaire moyen annuel de jeunes diplômés dans un certain domaine, on a prélevé un échantillon de taille $n = 100$ et obtenu $macron(x) = 34 thin 224$ \$ et $s = 4 thin 668$ \$.

Donnez un intervalle de confiance de niveau 90 % pour le salaire moyen annuel des jeunes diplômés dans ce domaine.
]
#if notes [
#teacher-note([Exemple 3])[
#strong[PDF d'origine, p.~27, diapo 21]

$1 - alpha = 0\,90$, $alpha\/2 = 0\,05$, $z_(0\,05) = 1\,645$, $sqrt(n) = 10$. $ 34 thin 224 plus.minus 1\,645 thin frac(4 thin 668, 10) = 34 thin 224 plus.minus 767\,9 quad arrow.r.double quad\[33 thin 456\,1 thin\;thin 34 thin 991\,9\]tilde.eq\[33 thin 456 thin\;thin 34 thin 992\]med upright("$") . $ Niveau approximatif de 90 % : le TCL est utilisé pour les salaires de loi inconnue avec $n = 100 gt.eq 30$.
]
]

// PDF d’origine, p. 28
#course-page([La marge d'erreur et l'erreur-type])[
Les trois intervalles de confiance pour $mu$ sont symétriques : $ overline(X) & quad plus.minus quad upright("marge d’erreur")\
overline(X) & quad plus.minus quad upright("quantile") times upright("erreur-type") $

Longueur de l'intervalle $= 2 times$ marge d'erreur
]
#if notes [
#teacher-note([La marge d'erreur et l'erreur-type])[
#strong[PDF d'origine, p.~28, diapo 22]

La symétrie est autour de $overline(X)$. Le quantile est $z_(alpha\/2)$ ou $t_(alpha\/2\;thin n - 1)$. L'annotation donne « erreur-type = écart-type de $overline(X)$ », puis $sigma\/sqrt(n)$ (cas 1) ou $S\/sqrt(n)$ (cas 2 et 3). Exemple 1 : $2 times 0\,0196 = 0\,0392$ cm.
]
]

// PDF d’origine, p. 29
#course-page([])[
#strong[QUIZ!]

Déterminez si les énoncés suivants sont vrais ou faux.

La marge d'erreur d'un IC sur la moyenne $mu$ augmente \ (donc la précision diminue) si :

- la variabilité des mesures augmente.

- la taille d'échantillon augmente.

- le niveau de confiance augmente.
]
#if notes [
#teacher-note([Page 29])[
#strong[PDF d'origine, p.~29, diapo 23]

Vrai : si $sigma$ augmente, $sigma\/sqrt(n)$ et la marge d'erreur augmentent. Faux : si $n$ augmente, $sigma\/sqrt(n)$ et la marge d'erreur diminuent, ce qui augmente la précision. Vrai : si $1 - alpha$ augmente, le quantile augmente ($1\,645 arrow.r 1\,96 arrow.r 2\,576$) et la marge augmente. Plus de confiance donne un intervalle plus large.
]
]

]
