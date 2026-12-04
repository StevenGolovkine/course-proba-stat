#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 36
#divider[Comparaisons de deux proportions]

// PDF d’origine, p. 37
#course-page([Cas 5 : Comparaison de deux proportions])[
Dans le cas de proportion, on a $X_11\,dots.h\,X_(1 n_1) tilde.op^(upright(i . i . d .)) upright(B e r n o u l l i)\(p_1\)$, et $X_21\,dots.h\,X_(2 n_2) tilde.op^(upright(i . i . d .)) upright(B e r n o u l l i)\(p_2\)$.

Alors, si $n_1 > 30$ et $n_2 > 30$, par le TCL $ hat(p)_1 & = 1 / n_1 sum_(i = 1)^(n_1) X_(1 i) approx cal(N) #h(-1em) (p_1 \, frac(p_1\(1 - p_1\), n_1))\
hat(p)_2 & = 1 / n_2 sum_(i = 1)^(n_2) X_(2 i) approx cal(N) #h(-1em) (p_2 \, frac(p_2\(1 - p_2\), n_2)) $ Sous l'hypothèse nulle, $p_1 = p_2 = p$ et on a donc $ hat(p)_1 - hat(p)_2 approx cal(N) #h(-1em) (0 \, p \( 1 - p \) (1 / n_1 + 1 / n_2)) . $
]
#if notes [
#teacher-note([Cas 5 : Comparaison de deux proportions])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-37.png", width: 100%)], [
#strong[PDF d'origine, p.~37]

$H_0 : p_1 = p_2 arrow.l.r.double p_1 - p_2 = 0$. L'indépendance donne $ upright(V)\[hat(p)_1 - hat(p)_2\]= frac(p_1\(1 - p_1\), n_1) + frac(p_2\(1 - p_2\), n_2) . $ Sous $H_0$, les deux termes deviennent $p\(1 - p\)\/n_1$ et $p\(1 - p\)\/n_2$.
])
]
]

// PDF d’origine, p. 38
#course-page([Cas 5 : Comparaison de deux proportions])[
La statistique du test est alors $ Z_0 = frac(hat(p)_1 - hat(p)_2, sqrt(hat(p)\(1 - hat(p)\)\(1\/n_1 + 1\/n_2\))) quad upright("où") quad hat(p) = frac(n_1 hat(p)_1 + n_2 hat(p)_2, n_1 + n_2) . $ Un test de niveau approximativement $alpha$ rejette $H_0$ si

- $H_1 : p_1 eq.not p_2$ : on rejette $H_0$ si $\|z_0\|> z_(alpha\/2)$

- $H_1 : p_1 > p_2$ : on rejette $H_0$ si $z_0 > z_alpha$

- $H_1 : p_1 < p_2$ : on rejette $H_0$ si $z_0 < - z_alpha$
]
#if notes [
#teacher-note([Cas 5 : Comparaison de deux proportions])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-38.png", width: 100%)], [
#strong[PDF d'origine, p.~38]

Sous $H_0$, $Z_0 approx cal(N)\(0\,1\)$. On soustrait 0 au numérateur. $hat(p)$ est l'estimation combinée de $p$.
])
]
]

// PDF d’origine, p. 39
#course-page([])[
IC$\(1 - alpha\)$ pour $p_1 - p_2$ : $ hat(p)_1 - hat(p)_2 med plus.minus med z_(alpha\/2) sqrt(frac(hat(p)_1\(1 - hat(p)_1\), n_1) + frac(hat(p)_2\(1 - hat(p)_2\), n_2)) . $

Attention : dans l'IC, on n'utilise pas $hat(p)$ combiné (pas d'hypothèse $p_1 = p_2$ à respecter).
]

// PDF d’origine, p. 40
#divider[Réponses des exemples]

// PDF d’origine, p. 41
#course-page([Réponses des exemples])[
- #strong[Exemple 1 (zinc, rivières 1 et 2) :] test-t à deux échantillons indépendants à variances égales, $S_p^2 approx 1\,429$ et $t_0 =\(5\,00 - 4\,45\)\/sqrt(S_p^2\(1\/6 + 1\/5\)) approx 0\,76$ \; comme $t_0 = 0\,76 < t_(0\,05\,9) = 1\,833$, on ne rejette pas $H_0$ : on ne peut pas conclure, au seuil de 5 %, que la concentration moyenne est plus élevée dans la rivière 1.

- #strong[Exemple 2 (examens de juin et septembre, échantillons appariés) :] différences $D_j = X_(1 j) - X_(2 j)$ de moyenne $overline(D) = 4\,5$ et d'écart-type $S_D approx 1\,690$ \; $t_0 = overline(D)\/\(S_D\/sqrt(8)\)approx 7\,53$, largement supérieur à $t_(0\,025\,7) = 2\,365$ : on rejette $H_0$ et on conclut, au seuil de 5 %, que les étudiants sont significativement moins forts en septembre (baisse moyenne de 4,5 points).
]

// PDF d’origine, p. 42
#divider[Réponses des quiz]

// PDF d’origine, p. 43
#course-page([Réponses des quiz])[
- #strong[Quiz (distributions de $overline(X)$ et $overline(X) - overline(Y)$, avec $n_1 = 10$, $X tilde.op cal(N)\(30\,16\)$ et $n_2 = 25$, $Y tilde.op cal(N)\(10\,25\)$) :] $overline(X) tilde.op cal(N)\(30 thin\;thin 1\,6\)$ \; $overline(X) - overline(Y) tilde.op cal(N)\(20 thin\;thin 2\,6\)$.

- #strong[Quiz (exemple 2 analysé à tort comme deux échantillons indépendants à variances égales) :] règle de rejet bilatérale avec $d f = n_1 + n_2 - 2 = 14$ : on rejette $H_0$ si $\|t_0\|> t_(0\,025\,14) = 2\,145$ \; comme $t_0 = 1\,28 < 2\,145$, on ne rejette pas $H_0$ --- conclusion contraire à celle du test apparié (correct) de l'exemple 2, ce qui illustre la perte de puissance lorsqu'on ignore l'appariement.
]

// PDF d’origine, p. 44
#course-page([Bibliographie])[
Ce document est rédigé avec Beamer ainsi qu'une classe \.cls fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900. Les graphiques proviennent de ces mêmes diapositives. Pour signaler une erreur dans ce document, veuillez écrire à l'adresse : #link("mailto:julien.miron@mat.ulaval.ca")[julien.miron\@mat.ulaval.ca].
]

]
