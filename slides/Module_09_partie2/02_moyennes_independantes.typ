#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 8
#course-page([Cas 1 : Populations normales, variances connues, échantillons indépendants])[
On recueille #strong[deux échantillons indépendants] dans des populations où la variable $X$ est distribuée selon des lois normales de moyennes $mu_1$ et $mu_2$ et de variances $sigma_1^2$ et $sigma_2^2$ connues. $ X_11\,dots.h\,X_(1 n_1) tilde.op^(upright(i . i . d .)) cal(N)\(mu_1\,sigma_1^2\)#h(2em) X_21\,dots.h\,X_(2 n_2) tilde.op^(upright(i . i . d .)) cal(N)\(mu_2\,sigma_2^2\). $ On connaît la loi des moyennes : $ overline(X)_1 tilde.op cal(N) #h(-1em) (mu_1 \, sigma_1^2 / n_1) #h(2em) overline(X)_2 tilde.op cal(N) #h(-1em) (mu_2 \, sigma_2^2 / n_2) $ On déduit la loi de la différence des moyennes : $ overline(X)_1 - overline(X)_2 tilde.op cal(N) #h(-1em) (mu_1 - mu_2 \, sigma_1^2 / n_1 + sigma_2^2 / n_2) . $
]

// PDF d’origine, p. 9
#course-page([Cas 1 : Statistique de test])[
Sous l'hypothèse nulle $H_0 : mu_1 = mu_2$, on a que $ Z_0 = frac(overline(X)_1 - overline(X)_2, sqrt(sigma_1^2 / n_1 + sigma_2^2 / n_2)) tilde.op cal(N)\(0\,1\). $ Au seuil $alpha$,

- $H_1 : mu_1 eq.not mu_2$ : on rejette $H_0$ si $\|z_0\|> z_(alpha\/2)$

- $H_1 : mu_1 > mu_2$ : on rejette $H_0$ si $z_0 > z_alpha$

- $H_1 : mu_1 < mu_2$ : on rejette $H_0$ si $z_0 < - z_alpha$
]
#if notes [
#teacher-note([Cas 1 : Statistique de test])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-09.png", width: 100%)], [
#strong[PDF d'origine, p.~9]

Sous $H_0$, $mu_1 - mu_2 = 0$ et $overline(X)_1 - overline(X)_2 tilde.op cal(N)\(0\,sigma_1^2\/n_1 + sigma_2^2\/n_2\)$. On soustrait 0 au numérateur de $Z_0$.
])
]
]

// PDF d’origine, p. 10
#course-page([])[
IC$\(1 - alpha\)$ pour $mu_1 - mu_2$ : $ \(overline(X)_1 - overline(X)_2\)med plus.minus med z_(alpha\/2) sqrt(sigma_1^2 / n_1 + sigma_2^2 / n_2) $ On rejette $H_0 : mu_1 = mu_2$ pour $H_1 : mu_1 eq.not mu_2$ au seuil $alpha$ si l'IC$\(1 - alpha\)$ ne contient pas 0.

Régions critiques (sous $H_0$, $Z_0 tilde.op cal(N)\(0\,1\)$) : #illustration(image("figures/figure-01.svg"), w: 95%, h: 235pt) Rejet de $H_0$ si $z_0$ tombe dans la zone hachurée.
]

// PDF d’origine, p. 11–13
#if not notes [
#course-page([Cas 2 et 3 : Et si les variances sont inconnues?])[
Si $sigma_1^2$ et $sigma_2^2$ sont inconnues, on doit utiliser un estimateur des variances des deux distributions :

- #underline[si les variances sont égales] ($sigma_1^2 = sigma_2^2 = sigma^2$), on peut #strong[combiner les estimations de variance des deux échantillons pour estimer cette variance] \;
]
]
#if not notes [
#course-page([Cas 2 et 3 : Et si les variances sont inconnues?])[
Si $sigma_1^2$ et $sigma_2^2$ sont inconnues, on doit utiliser un estimateur des variances des deux distributions :

- #underline[si les variances sont égales] ($sigma_1^2 = sigma_2^2 = sigma^2$), on peut #strong[combiner les estimations de variance des deux échantillons pour estimer cette variance] \;

- #underline[si les variances ne sont pas égales] ($sigma_1^2 eq.not sigma_2^2$), on doit #strong[estimer $sigma_1^2$ et $sigma_2^2$ séparément à partir de chaque échantillon].
]
]
#course-page([Cas 2 et 3 : Et si les variances sont inconnues?])[
Si $sigma_1^2$ et $sigma_2^2$ sont inconnues, on doit utiliser un estimateur des variances des deux distributions :

- #underline[si les variances sont égales] ($sigma_1^2 = sigma_2^2 = sigma^2$), on peut #strong[combiner les estimations de variance des deux échantillons pour estimer cette variance] \;

- #underline[si les variances ne sont pas égales] ($sigma_1^2 eq.not sigma_2^2$), on doit #strong[estimer $sigma_1^2$ et $sigma_2^2$ séparément à partir de chaque échantillon].

Il faut faire un test de comparaison des variances (test $F$) pour distinguer ces deux situations (pas dans ce cours).
]

// PDF d’origine, p. 14–15
#if not notes [
#course-page([Cas 2 : Lois normales, $sigma_1^2 = sigma_2^2$ inconnues])[
On #strong[combine] ces deux estimateurs $ S_1^2 = frac(1, n_1 - 1) sum_(i = 1)^(n_1)\(X_(1 i) - overline(X)_1\)^2#h(2em) S_2^2 = frac(1, n_2 - 1) sum_(i = 1)^(n_2)\(X_(2 i) - overline(X)_2\)^2 $ pour obtenir une estimation globale de $sigma^2$ : $ S_p^2 = frac(\(n_1 - 1\)S_1^2 +\(n_2 - 1\)S_2^2, n_1 + n_2 - 2) . $
]
]
#course-page([Cas 2 : Lois normales, $sigma_1^2 = sigma_2^2$ inconnues])[
On #strong[combine] ces deux estimateurs $ S_1^2 = frac(1, n_1 - 1) sum_(i = 1)^(n_1)\(X_(1 i) - overline(X)_1\)^2#h(2em) S_2^2 = frac(1, n_2 - 1) sum_(i = 1)^(n_2)\(X_(2 i) - overline(X)_2\)^2 $ pour obtenir une estimation globale de $sigma^2$ : $ S_p^2 = frac(\(n_1 - 1\)S_1^2 +\(n_2 - 1\)S_2^2, n_1 + n_2 - 2) . $ Sous $H_0 : mu_1 = mu_2$, $ overline(X)_1 - overline(X)_2 tilde.op cal(N) #h(-1em) (0 \, sigma^2 [1 / n_1 + 1 / n_2]) $
]
#if notes [
#teacher-note([Cas 2 : Lois normales, $sigma_1^2 = sigma_2^2$ inconnues])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-15.png", width: 100%)], [
#strong[PDF d'origine, p.~14--15]

$sigma_1^2 = sigma_2^2 = sigma^2$. La variance combinée est aussi la somme des deux sommes de carrés intra-échantillon divisée par $n_1 + n_2 - 2$ : $ S_p^2 = frac(sum_i\(X_(1 i) - overline(X)_1\)^2+ sum_i\(X_(2 i) - overline(X)_2\)^2, n_1 + n_2 - 2) . $
])
]
]

// PDF d’origine, p. 16
#course-page([Statistique de test])[
Si $H_0$ est vraie, $ T_0 = frac(overline(X)_1 - overline(X)_2, sqrt(S_p^2 (1 / n_1 + 1 / n_2))) tilde.op t_(n_1 + n_2 - 2) . $ Au seuil $alpha$,

- $H_1 : mu_1 eq.not mu_2$ : on rejette $H_0$ si $\|t_0\|> t_(alpha\/2\,n_1 + n_2 - 2)$

- $H_1 : mu_1 > mu_2$ : on rejette $H_0$ si $t_0 > t_(alpha\,n_1 + n_2 - 2)$

- $H_1 : mu_1 < mu_2$ : on rejette $H_0$ si $t_0 < - t_(alpha\,n_1 + n_2 - 2)$
]
#if notes [
#teacher-note([Statistique de test])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-16.png", width: 100%)], [
#strong[PDF d'origine, p.~16]

On soustrait 0 à la différence des moyennes. Degrés de liberté : $n_1 + n_2 - 2$, deux moyennes estimées. \ IC$\(1 - alpha\)$ pour $mu_1 - mu_2$ : $ overline(X)_1 - overline(X)_2 med plus.minus med t_(alpha\/2\;n_1 + n_2 - 2) sqrt(S_p^2 (1 / n_1 + 1 / n_2)) . $
])
]
]

// PDF d’origine, p. 17
#course-page([Cas 3 : Lois normales, $sigma_1^2 eq.not sigma_2^2$ inconnues])[
On doit estimer #strong[séparément] les variances $sigma_1^2$ et $sigma_2^2$. Il n'y a pas de statistique T exacte pour tester $H_0 : mu_1 = mu_2$. Par contre $ T_0^(*) = frac(overline(X)_1 - overline(X)_2, sqrt(S_1^2 / n_1 + S_2^2 / n_2)) approx t_nu #h(2em) upright("où") #h(2em) nu = frac((s_1^2 / n_1 + s_2^2 / n_2)^2, frac(\(s_1^2\/n_1\)^2, n_1 + 1) + frac(\(s_2^2\/n_2\)^2, n_2 + 1)) - 2 . $ $nu$ est ensuite arrondi à l'entier le plus proche (pas nécessairement vers le bas) pour trouver la valeur critique dans la table de Student.

Au seuil $alpha$,

- $H_1 : mu_1 eq.not mu_2$ : on rejette $H_0$ si $\|t_0^(*)\|> t_(alpha\/2\,nu)$

- $H_1 : mu_1 > mu_2$ : on rejette $H_0$ si $t_0^(*) > t_(alpha\,nu)$

- $H_1 : mu_1 < mu_2$ : on rejette $H_0$ si $t_0^(*) < - t_(alpha\,nu)$
]
#if notes [
#teacher-note([Cas 3 : Lois normales, $sigma_1^2 eq.not sigma_2^2$ inconnues])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-17.png", width: 100%)], [
#strong[PDF d'origine, p.~17]

La mention « Il n'y a pas de statistique T exacte » est barrée à la main. On soustrait 0 au numérateur. L'intervalle manuscrit est $ overline(X)_1 - overline(X)_2 med plus.minus med t_(alpha\/2\;nu) sqrt(S_1^2 / n_1 + S_2^2 / n_2) . $
])
]
]

// PDF d’origine, p. 18
#course-page([Nomenclature])[
- Cas 2 : ce test pour variances égales est souvent appelé #strong[test-t à deux échantillons] (#emph[two-sample t-test]).

- Cas 3 : ce test approximatif pour variances inégales est souvent appelé #strong[test de Welch] (#emph[Welch's test]).
]

// PDF d’origine, p. 19
#course-page([Exemple 1])[
Des échantillons d'eau sont prélevés de 2 rivières en plusieurs lieux, toujours à la même profondeur. \ On mesure la concentration de zinc, en $mu g\/l$, considérée comme une variable aléatoire normale.

#figure(
  align(center)[#table(
    columns: 9,
    align: (left,right,right,right,right,right,right,right,right,),
    table.header([Lieu], [1], [2], [3], [4], [5], [6], [$overline(x)$], [$s^2$],),
    table.hline(),
    [Rivière 1], [6,51], [5,43], [4,32], [5,73], [3,90], [4,11], [5,00], [1,092],
    [Rivière 2], [6,03], [4,92], [3,60], [5,13], [2,58], [], [4,45], [1,850],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Exemple 1])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-19.png", width: 100%)], [
#strong[PDF d'origine, p.~19]

$n_1 = 6$, $n_2 = 5$. Deux échantillons indépendants (rivières différentes, $n_1 eq.not n_2$ : pas de paires). $sigma_1^2$ et $sigma_2^2$ inconnues : cas 2 ou 3.
])
]
]

// PDF d’origine, p. 20
#course-page([Exemple 1 (suite)])[
Au seuil de 5 %, peut-on dire que la concentration moyenne est plus élevée dans la rivière 1 que dans la rivière 2?
]
#if notes [
#teacher-note([Exemple 1 (suite)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-20.png", width: 100%)], [
#strong[PDF d'origine, p.~20]

Supposons $sigma_1^2 = sigma_2^2$ (cas 2). $H_0 : mu_1 = mu_2 arrow.l.r.double mu_1 - mu_2 = 0$. $H_1 : mu_1 > mu_2 arrow.l.r.double mu_1 - mu_2 > 0$. Rejeter $H_0$ si $T_0 > t_(alpha\;n_1 + n_2 - 2) = t_(0\,05\;9) = 1\,833$. Sous $H_0$, $T_0 =\(overline(X)_1 - overline(X)_2\)\/sqrt(S_p^2 (1 / n_1 + 1 / n_2)) tilde.op t_9$. Ou : rejeter $H_0$ si $alpha^(*) < alpha$. Sur le croquis, $t_0 = 0\,76$ et $alpha = 0\,05$ dans la queue droite.
])
]
]

// PDF d’origine, p. 21
#course-page([Exemple 1 (suite)])[
$ s_p^2 = frac(\(n_1 - 1\)s_1^2 +\(n_2 - 1\)s_2^2, n_1 + n_2 - 2) = frac(5 dot.op 1\,092 + 4 dot.op 1\,850, 9) = 1\,429 . $ $ t_0 = frac(overline(x)_1 - overline(x)_2, sqrt(s_p^2\(1\/n_1 + 1\/n_2\))) = frac(5\,00 - 4\,45, sqrt(1\,429\(1\/6 + 1\/5\))) = 0\,76 . $ Comme $t_0 = 0\,76 < 1\,833$, on ne rejette pas $H_0$ au seuil de 5 %.

On ne peut pas conclure que la concentration moyenne de zinc est plus élevée dans la rivière 1 que dans la rivière 2.

$alpha^(*) = upright(P)\(t_9 > t_0\)= upright(P)\(t_9 > 0\,76\)in\]0\,10 thin\;thin 0\,25\[$. On ne rejette pas car $alpha^(*) > alpha = 0\,05$.
]

// PDF d’origine, p. 22
#course-page([])[
#strong[Autre méthode : sans supposer $sigma_1^2 = sigma_2^2$ (cas 3, Welch)] $ t_0^(*) = frac(overline(x)_1 - overline(x)_2, sqrt(s_1^2\/n_1 + s_2^2\/n_2)) = frac(0\,55, sqrt(1\,092\/6 + 1\,850\/5)) = frac(0\,55, sqrt(0\,182 + 0\,370)) = 0\,74 . $ $ nu = frac(\(0\,182 + 0\,370\)^2, 0\,182^2\/7 + 0\,370^2\/6) - 2 = 9\,06 quad arrow.r quad nu = 9 . $ $t_0^(*) = 0\,74 < t_(0\,05\;9) = 1\,833$ : on ne rejette pas $H_0$.

#strong[Même conclusion qu'avec $sigma_1^2 = sigma_2^2$.]
]

]
