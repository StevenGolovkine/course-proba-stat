#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 26
#divider[Intervalles de confiance et de prévision]

// PDF d’origine, p. 27
#course-page([Estimateurs de $beta_0$ et $beta_1$])[
$ Y_i = beta_0 + beta_1 X_i + E_i\,#h(2em) E_i tilde.op N\(0\,sigma^2\) $

#figure(
  align(center)[#table(
    columns: 3,
    align: (center,center,center,),
    table.header([Paramètre], [Pente], [Ordonnée à l'origine],),
    table.hline(),
    [Estimateur], [$hat(beta)_1 = S_(X Y)\/S_(X X)$], [$hat(beta)_0 = overline(Y) - hat(beta)_1 overline(X)$],
    [Espérance], [$beta_1$], [$beta_0$],
    [Variance], [$sigma^2 / S_(X X)$], [$sigma^2 / n + frac(sigma^2 overline(X)^2, S_(X X))$],
    [Stat. inférence], [$frac(hat(beta)_1 - beta_1, sqrt(upright(M S)_E\/S_(X X))) tilde.op t_(n - 2)$], [$frac(hat(beta)_0 - beta_0, sqrt(upright(M S)_E #scale(x: 120%, y: 120%)[\(] 1\/n + overline(X)^2\/S_(X X) #scale(x: 120%, y: 120%)[\)])) tilde.op t_(n - 2)$],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Estimateurs de $beta_0$ et $beta_1$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-27.png", width: 100%)], [
#strong[PDF d'origine, p.~27]

Les deux estimateurs sont sans biais. Un $S_(X X)$ plus grand améliore la précision. On remplace $sigma^2$ par $upright(M S)_E$, d'où la loi $t_(n - 2)$ au lieu de $N\(0\,1\)$.
])
]
]

// PDF d’origine, p. 28
#course-page([Intervalle de confiance pour $beta_1$])[
On a que $ upright(P) #h(-1em) (- t_(alpha\/2\;thin n - 2) lt.eq frac(hat(beta)_1 - beta_1, sqrt(upright(M S)_E\/S_(X X))) lt.eq t_(alpha\/2\;thin n - 2)) = 1 - alpha . $ En isolant $beta_1$ au centre, on obtient l'intervalle de confiance de niveau $1 - alpha$ suivant pour $beta_1$ : $ hat(beta)_1 plus.minus t_(alpha\/2\;thin n - 2) sqrt(upright(M S)_E / S_(X X)) . $
]
#if notes [
#teacher-note([Intervalle de confiance pour $beta_1$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-28.png", width: 100%)], [
#strong[PDF d'origine, p.~28]

On rejette $H_0 : beta_1 = 0$ contre $H_1 : beta_1 eq.not 0$ si l'IC de niveau $1 - alpha$ ne contient pas 0. Exemple $upright(V O)_2 italic(m a x)$ : $- 0\,05103 plus.minus 2\,074 sqrt(12\,25\/197 thin 658)$, soit $- 0\,0510 plus.minus 0\,0163$. L'IC à 95 % est $\[- 0\,0674 thin\;thin - 0\,0347\]$. Même décision qu'avec $T_0 = - 6\,48$.
])
]
]

// PDF d’origine, p. 29
#course-page([Intervalle de confiance pour $beta_0$])[
$hat(beta)_0$ est aussi une combinaison linéaire des $Y_i$, donc $ frac(hat(beta)_0 - beta_0, sqrt(upright(M S)_E (1 / n + overline(X)^2 / S_(X X)))) tilde.op t_(n - 2) . $ On obtient l'intervalle de confiance de niveau $1 - alpha$ pour $beta_0$ : $ hat(beta)_0 plus.minus t_(alpha\/2\;thin n - 2) sqrt(upright(M S)_E (1 / n + overline(X)^2 / S_(X X))) . $
]
#if notes [
#teacher-note([Intervalle de confiance pour $beta_0$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-29.png", width: 100%)], [
#strong[PDF d'origine, p.~29]

Exemple : $90\,72 plus.minus 2\,074 sqrt(12\,25\(1\/24 + 826\,5^2\/197 thin 658\)) = 90\,72 plus.minus 2\,074\(6\,546\)$. On trouve $90\,72 plus.minus 13\,58$, soit $\[77\,1 thin\;thin 104\,3\]$. L'intérêt est limité ici car $X = 0$ est hors du domaine observé.
])
]
]

// PDF d’origine, p. 30–32
#if not notes [
#course-page([Estimation de $upright(E)\(Y divides X = x_0\)$])[
- Pour un #strong[$X$ fixé à $x_0$], la valeur de $Y$ tourne autour de $beta_0 + beta_1 x_0$.
]
]
#if not notes [
#course-page([Estimation de $upright(E)\(Y divides X = x_0\)$])[
- Pour un #strong[$X$ fixé à $x_0$], la valeur de $Y$ tourne autour de $beta_0 + beta_1 x_0$.

- On veut faire de l'inférence sur la #strong[valeur moyenne de $Y$ à ce niveau $X = x_0$], c'est-à-dire sur $upright(E)\(Y divides X = x_0\)$.
]
]
#course-page([Estimation de $upright(E)\(Y divides X = x_0\)$])[
- Pour un #strong[$X$ fixé à $x_0$], la valeur de $Y$ tourne autour de $beta_0 + beta_1 x_0$.

- On veut faire de l'inférence sur la #strong[valeur moyenne de $Y$ à ce niveau $X = x_0$], c'est-à-dire sur $upright(E)\(Y divides X = x_0\)$.

- Un estimateur sans biais de la vraie valeur moyenne $beta_0 + beta_1 x_0$ est $ hat(Y)_0 = hat(beta)_0 + hat(beta)_1 x_0 . $
]
#if notes [
#teacher-note([Estimation de $upright(E)\(Y divides X = x_0\)$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-32.png", width: 100%)], [
#strong[PDF d'origine, p.~30--32]

Le croquis distingue la vraie droite inconnue $beta_0 + beta_1 x$ de la droite estimée $hat(beta)_0 + hat(beta)_1 x$. En $x_0$, $hat(Y)_0$ estime la moyenne $upright(E)\(Y divides X = x_0\)= beta_0 + beta_1 x_0$. L'IC est centré sur $hat(Y)_0$.
])
]
]

// PDF d’origine, p. 33
#course-page([Intervalle de confiance pour la moyenne de $Y$ en $x_0$])[
On peut montrer que $ upright(V)\(hat(Y)_0\)= upright(V)\(hat(beta)_0 + hat(beta)_1 x_0\)= sigma^2 [1 / n + frac(\(x_0 - overline(X)\)^2, S_(X X))] $ et que $ frac(hat(Y)_0 -\(beta_0 + beta_1 x_0\), sqrt(upright(M S)_E [1 / n + frac(\(x_0 - overline(X)\)^2, S_(X X))])) tilde.op t_(n - 2) $ et donc un intervalle de confiance de niveau $1 - alpha$ pour $upright(E)\(Y divides X = x_0\)$ est donné par $ #box(stroke: black, inset: 3pt, [$ hat(Y)_0 plus.minus t_(alpha\/2\;thin n - 2) sqrt(upright(M S)_E [1 / n + frac(\(x_0 - overline(X)\)^2, S_(X X))]) $]) . $
]
#if notes [
#teacher-note([Intervalle de confiance pour la moyenne de $Y$ en $x_0$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-33.png", width: 100%)], [
#strong[PDF d'origine, p.~33]

$upright(E)\(hat(Y)_0\)= upright(E)\(hat(beta)_0 + hat(beta)_1 x_0\)= beta_0 + beta_1 x_0 = upright(E)\(Y divides X = x_0\)$. La largeur de l'intervalle est minimale quand $x_0 = overline(X)$.
])
]
]

// PDF d’origine, p. 34–35
#if not notes [
#course-page([Une question un peu différente])[
Au lieu d'estimer la valeur moyenne de $Y$ en $x_0$, supposons qu'on veut #strong[prédire la valeur d'une observation individuelle de $Y$] pour un $X$ fixé.
]
]
#course-page([Une question un peu différente])[
Au lieu d'estimer la valeur moyenne de $Y$ en $x_0$, supposons qu'on veut #strong[prédire la valeur d'une observation individuelle de $Y$] pour un $X$ fixé.

Mathématiquement, on cherche à prédire la valeur de $beta_0 + beta_1 x_0 + E_0$.

L'estimateur ponctuel d'une observation individuelle est $ hat(beta)_0 + hat(beta)_1 x_0 + 0 = hat(beta)_0 + hat(beta)_1 x_0 $ (le même que pour la valeur moyenne de $Y$…~mais sa variance sera plus grande.)
]
#if notes [
#teacher-note([Une question un peu différente])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-35.png", width: 100%)], [
#strong[PDF d'origine, p.~34--35]

Sur le croquis, l'individu $Y_0 = beta_0 + beta_1 x_0 + E_0$ s'écarte de la droite à $x_0$. Il faut aussi prévoir $E_0$. Sa variance $upright(V)\(E_0\)= sigma^2$ s'ajoute.
])
]
]

// PDF d’origine, p. 36
#course-page([Intervalle de prévision de $Y$ quand $X = x_0$])[
On peut montrer que $ frac(hat(Y)_0 -\(beta_0 + beta_1 x_0 + E_0\), sqrt(upright(M S)_E [1 / n + frac(\(x_0 - overline(X)\)^2, S_(X X))] + upright(M S)_E)) tilde.op t_(n - 2)\, $ ce qui mène à l'intervalle de prévision pour $beta_0 + beta_1 x_0 + E_0$ $ #box(stroke: black, inset: 3pt, [$ hat(Y)_0 plus.minus t_(alpha\/2\;thin n - 2) sqrt(upright(M S)_E [1 + 1 / n + frac(\(x_0 - overline(X)\)^2, S_(X X))]) $]) . $
]
#if notes [
#teacher-note([Intervalle de prévision de $Y$ quand $X = x_0$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-36.png", width: 100%)], [
#strong[PDF d'origine, p.~36]

$upright(V)\(hat(Y)_0 - Y_0\)= upright(V)\(hat(Y)_0\)+ upright(V)\(E_0\)$. Le « $1 +$ » vient de la variance $sigma^2$ de la nouvelle erreur, indépendante de l'échantillon.
])
]
]

// PDF d’origine, p. 37
#course-page([Exemple 2 (i)])[
\(i) Calculons une prévision ponctuelle et un #strong[intervalle de confiance à 95 % pour la valeur moyenne] de l'absorption maximale d'oxygène ($upright(V O)_2 italic(m a x)$) chez les hommes qui courent les 3,2 km en 15 min 25 s;
]
#if notes [
#teacher-note([Exemple 2 (i)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-37.png", width: 100%)], [
#strong[PDF d'origine, p.~37]

$x_0 = 925$ s. $hat(y)_0 = 90\,72 - 0\,05103\(925\)= 43\,52$. Avec $upright(M S)_E = 12\,25$ et $S_(X X) = 23 s_X^2 = 197 thin 658$, l'erreur-type est $sqrt(12\,25\[1\/24 +\(925 - 826\,5\)^2\/197 thin 658\]) = 1\,054$. L'IC à 95 % pour le $upright(V O)_2 italic(m a x)$ moyen est $43\,52 plus.minus 2\,074\(1\,054\)= 43\,52 plus.minus 2\,19$, soit $\[41\,33 thin\;thin 45\,71\]$.
])
]
]

// PDF d’origine, p. 38
#course-page([Exemple 2 (ii)])[
\(ii) Calculons une prévision ponctuelle et un intervalle de prévision à 95 % pour le $upright(V O)_2 italic(m a x)$ #strong[d'un homme qui court 3,2 km en 15 min 25 s].
]
#if notes [
#teacher-note([Exemple 2 (ii)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-38.png", width: 100%)], [
#strong[PDF d'origine, p.~38]

Même prévision ponctuelle : $hat(y)_0 = 43\,52$. L'IP à 95 % est $43\,52 plus.minus 2\,074 sqrt(12\,25\[1 + 0\,04167 + 0\,04909\]) = 43\,52 plus.minus 2\,074\(3\,655\)= 43\,52 plus.minus 7\,58$, soit $\[35\,94 thin\;thin 51\,10\]$. L'intervalle individuel est plus large que l'IC pour la moyenne.
])
]
]

// PDF d’origine, p. 39
#course-page([])[
Notes sur les IC (et les IP)

#columns((0.55fr, 0.43fr,), [- $\|x_0 - macron(x)\|arrow.tr med arrow.r.double med upright("IC") arrow.tr$

- $n arrow.tr med arrow.r.double med upright("IC") arrow.br$

- $upright(M S)_E arrow.tr med arrow.r.double med upright("IC") arrow.tr$

- $1 - alpha arrow.tr med arrow.r.double med upright("IC") arrow.tr$  ($t_(alpha\/2) arrow.tr$)

- $S_(X X) arrow.tr med arrow.r.double med upright("IC") arrow.br$  ($X$ plus dispersés)], [#illustration(image("figures/figure-02.svg"), w: 83%, h: 175pt)])

IP : mêmes effets, mais sa largeur ne tend pas vers 0 quand $n arrow.r oo$ (à cause du « $1 +$ » : $upright(V)\(E_0\)= sigma^2$ ne disparaît pas).
]

// PDF d’origine, p. 40
#course-page([Exemple 2 (i) (suite)])[
#align(center)[#illustration(image("figures/p40-1.png"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Exemple 2 (i) (suite)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-40.png", width: 100%)], [
#strong[PDF d'origine, p.~40]

La bande est la plus étroite en $x = macron(x) = 826\,5$. Pour $x_0 = 925$, l'IC à 95 % vaut $\[41\,33 thin\;thin 45\,71\]$. Plusieurs points sont hors de la bande : l'intervalle porte sur la moyenne.
])
]
]

// PDF d’origine, p. 41
#course-page([Exemple 2 (ii) (suite)])[
#align(center)[#illustration(image("figures/p41-1.png"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Exemple 2 (ii) (suite)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-41.png", width: 100%)], [
#strong[PDF d'origine, p.~41]

La bande de prévision est beaucoup plus large que celle de l'IC. À $x_0 = 925$, l'IP à 95 % vaut $\[35\,94 thin\;thin 51\,10\]$. Le manuscrit compte 22 points sur 24 dans la bande, avec les sujets 4 et 23 à l'extérieur, puis indique « $approx 95 thin %$ ».
])
]
]

]
