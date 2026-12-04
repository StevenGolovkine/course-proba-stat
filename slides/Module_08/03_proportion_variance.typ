#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 30
#divider[Intervalle de confiance pour une proportion]

// PDF d’origine, p. 31
#course-page([Cas 4 pour $p$])[
- On suppose que $X_1\,dots.h\,X_n$ i.i.d. loi $upright(B e r n o u l l i)\(p\)$, où $p$ est inconnue et où $n gt.eq 30$.

- L'estimateur ponctuel pour $p$ est $hat(p) = 1 / n sum_(i = 1)^n X_i$

- Par le TCL, nous savons que $hat(p) approx cal(N) #h(-1em) (p \, frac(p\(1 - p\), n))$ et donc $ frac(hat(p) - p, sqrt(frac(p\(1 - p\), n))) approx cal(N)\(0\,1\) $

Ainsi, $ upright(P) #h(-1em) (- z_(alpha\/2) lt.eq frac(hat(p) - p, sqrt(frac(p\(1 - p\), n))) lt.eq z_(alpha\/2)) approx 1 - alpha $
]
#if notes [
#teacher-note([Cas 4 pour $p$])[
#strong[PDF d'origine, p.~31, diapo 25]

$X_i = 0$ ou $1$. $sum_i X_i tilde.op upright(B i n)\(n\,p\)$. $ upright(E)\[hat(p)\]= 1 / n sum_i upright(E)\[X_i\]= n p\/n = p\,#h(2em) upright(V)\[hat(p)\]= 1 / n^2 sum_i upright(V)\[X_i\]= p\(1 - p\)\/n . $ Les symboles d'approximation dans les deux lois et dans la probabilité sont entourés.
]
]

// PDF d’origine, p. 32–34
#if not notes [
#course-page([Cas 4 pour $p$])[
On en déduit donc l'intervalle de confiance de niveau approximatif $\(1 - alpha\)$ : $ upright(P) #h(-1em) (hat(p) - z_(alpha\/2) sqrt(frac(p\(1 - p\), n)) lt.eq p lt.eq hat(p) + z_(alpha\/2) sqrt(frac(p\(1 - p\), n))) approx 1 - alpha $
]
]
#if not notes [
#course-page([Cas 4 pour $p$])[
On en déduit donc l'intervalle de confiance de niveau approximatif $\(1 - alpha\)$ : $ upright(P) #h(-1em) (hat(p) - z_(alpha\/2) sqrt(frac(p\(1 - p\), n)) lt.eq p lt.eq hat(p) + z_(alpha\/2) sqrt(frac(p\(1 - p\), n))) approx 1 - alpha $ Mais il y a un problème.
]
]
#course-page([Cas 4 pour $p$])[
On en déduit donc l'intervalle de confiance de niveau approximatif $\(1 - alpha\)$ : $ upright(P) #h(-1em) (hat(p) - z_(alpha\/2) sqrt(frac(p\(1 - p\), n)) lt.eq p lt.eq hat(p) + z_(alpha\/2) sqrt(frac(p\(1 - p\), n))) approx 1 - alpha $ Mais il y a un problème.

Le paramètre $p$ inconnu apparaît aussi dans la marge d'erreur! On le remplace par $hat(p)$ (par le TCL, l'approximation reste valide) : $ hat(p) - z_(alpha\/2) sqrt(frac(hat(p)\(1 - hat(p)\), n)) lt.eq p lt.eq hat(p) + z_(alpha\/2) sqrt(frac(hat(p)\(1 - hat(p)\), n)) $
]
#if notes [
#teacher-note([Cas 4 pour $p$])[
#strong[PDF d'origine, p.~34, diapo 26]

Dans le premier encadrement, $C_1$ et $C_2$ dépendent de $p$, qui est inconnu. La marge d'erreur finale est $z_(alpha\/2) sqrt(frac(hat(p)\(1 - hat(p)\), n))$\; le niveau indiqué est approximativement $1 - alpha$.
]
]

// PDF d’origine, p. 35
#divider[Intervalles de confiance pour la variance]

// PDF d’origine, p. 36
#course-page([Cas 5 pour $sigma^2$ : loi normale, $mu$ et $sigma^2$ inconnues])[
- On suppose que $X_1\,dots.h\,X_n$ i.i.d. loi $cal(N)\(mu\,sigma^2\)$, où $mu$ et $sigma^2$ sont inconnues.

- On sait que $U = frac(\(n - 1\)S^2, sigma^2) tilde.op chi_(n - 1)^2$

- Soit $chi_(alpha\/2\;thin n - 1)^2$, la valeur telle que $upright(P)\(U > chi_(alpha\/2\;thin n - 1)^2\)= alpha\/2$. Ainsi,

#illustration(image("figures/densite-khi.png"), w: 70%, h: 118pt)  $upright(P)\(chi_(1 - alpha\/2\;thin n - 1)^2 lt.eq U lt.eq chi_(alpha\/2\;thin n - 1)^2\)= 1 - alpha$.
]
#if notes [
#teacher-note([Cas 5 pour $sigma^2$ : loi normale, $mu$ et $sigma^2$ inconnues])[
#strong[PDF d'origine, p.~36, diapo 28]

$S^2 = sum_i\(X_i - overline(X)\)^2\/\(n - 1\)$ et $nu = n - 1$. $U gt.eq 0$. La loi est asymétrique; les deux queues ont chacune une aire de $alpha\/2$ et les deux seuils sont distincts.
]
]

// PDF d’origine, p. 37–38
#if not notes [
#course-page([Cas 5 pour $sigma^2$ : loi normale, $mu$ et $sigma^2$ inconnues])[
- On cherche $\[C_1\,C_2\]$ telles que $upright(P)\(C_1 lt.eq sigma^2 lt.eq C_2\)= 1 - alpha$

- On sait que $upright(P) #h(-1em) (chi_(1 - alpha\/2\;thin n - 1)^2 lt.eq frac(\(n - 1\)S^2, sigma^2) lt.eq chi_(alpha\/2\;thin n - 1)^2) = 1 - alpha$
]
]
#course-page([Cas 5 pour $sigma^2$ : loi normale, $mu$ et $sigma^2$ inconnues])[
- On cherche $\[C_1\,C_2\]$ telles que $upright(P)\(C_1 lt.eq sigma^2 lt.eq C_2\)= 1 - alpha$

- On sait que $upright(P) #h(-1em) (chi_(1 - alpha\/2\;thin n - 1)^2 lt.eq frac(\(n - 1\)S^2, sigma^2) lt.eq chi_(alpha\/2\;thin n - 1)^2) = 1 - alpha$

- En isolant $sigma^2$ (l'inégalité s'inverse) : $ frac(\(n - 1\)S^2, chi_(alpha\/2\;thin n - 1)^2) lt.eq sigma^2 lt.eq frac(\(n - 1\)S^2, chi_(1 - alpha\/2\;thin n - 1)^2) $
]
#if notes [
#teacher-note([Cas 5 pour $sigma^2$ : loi normale, $mu$ et $sigma^2$ inconnues])[
#strong[PDF d'origine, p.~38, diapo 29]

Le quotient suit une loi $chi_(n - 1)^2$. Inverser change le sens des inégalités, comme dans $3 < 4 arrow.r.double 1\/3 > 1\/4$ : $ 1 / chi_(1 - alpha\/2\;thin n - 1)^2 gt.eq frac(sigma^2, \(n - 1\)S^2) gt.eq 1 / chi_(alpha\/2\;thin n - 1)^2 . $ Multiplier par $\(n - 1\)S^2 > 0$ pour retrouver les bornes $C_1\,C_2$. L'intervalle n'est pas symétrique autour de $S^2$.
]
]

// PDF d’origine, p. 39
#course-page([Intervalle pour l'écart-type $sigma$])[
$upright(P)\(C_1 lt.eq sigma^2 lt.eq C_2\)= 1 - alpha$

est équivalent à

$upright(P) #h(-1em) (sqrt(C_1) lt.eq sqrt(sigma^2) lt.eq sqrt(C_2)) = 1 - alpha$.

Pour avoir un IC$\(sigma\)$, on prend la racine carrée des bornes d'IC$\(sigma^2\)$.
]
#if notes [
#teacher-note([Intervalle pour l'écart-type $sigma$])[
#strong[PDF d'origine, p.~39, diapo 30]

La racine carrée est croissante : l'ordre des inégalités est conservé. Ainsi $upright(I C)\(sigma\)=\[sqrt(C_1) thin\;thin sqrt(C_2)\]$.
]
]

// PDF d’origine, p. 40
#course-page([Exemple 4])[
On veut calibrer la machine qui fabrique les disques de frein pour qu'elle soit la plus stable possible. On veut d'abord estimer la variation du diamètre des disques produits, avec un intervalle de confiance à 95 %.

Un échantillon de taille 25 a donné une variance échantillonnale de $0\,015 med upright(c m)^2$. On suppose que les diamètres sont i.i.d. de loi normale.

#strong[a)] Donnez un intervalle de confiance pour $sigma^2$. \ #strong[b)] Déduisez-en un intervalle de confiance pour $sigma$.
]
#if notes [
#teacher-note([Exemple 4])[
#strong[PDF d'origine, p.~40, diapo 31]

$n - 1 = 24$, $s^2 = 0\,015$\; la table du khi-deux donne $chi_(0\,025\;24)^2 = 39\,364$ et $chi_(0\,975\;24)^2 = 12\,401$. Pour a), $ [frac(\(n - 1\)s^2, chi_(0\,025\;24)^2) thin \; thin frac(\(n - 1\)s^2, chi_(0\,975\;24)^2)] = [frac(24 times 0\,015, 39\,364) thin \; thin frac(24 times 0\,015, 12\,401)] arrow.r\[0\,0091 thin\;thin 0\,0290\]med upright(c m)^2 . $ La partie b) se trouve sur la page suivante.
]
]

// PDF d’origine, p. 41
#course-page([])[
a) On a confiance à 95 % que $sigma^2$ est entre 0,0091 et 0,0290 cm$""^2$.

b) IC$\(sigma\)$ : on prend la racine carrée des bornes. $ upright(I C)\(sigma\)=\[sqrt(0\,0091) thin\;thin sqrt(0\,0290)\]=\[0\,096 thin\;thin 0\,170\]med upright(c m) $ On a confiance à 95 % que $sigma$ est entre 0,096 et 0,170 cm.

Remarque : pas symétrique autour de $s^2 = 0\,015$ (ni de $s = 0\,122$).

#align(center)[#illustration(image("figures/figure-03.svg"), w: 83%, h: 175pt)]
]

]
