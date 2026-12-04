#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 47
#course-page([Calcul de puissance])[
- Rappel : $ upright("Puissance du test") = upright(P)\(upright("rejeter ") H_0 divides H_1 upright(" est vraie")\). $

- En général, $H_1$ ne spécifie pas une valeur unique de $mu$, mais un intervalle de valeurs.

- On calcule la puissance pour une valeur plausible ou arbitraire de $mu$ sous $H_1$, que nous noterons $mu_1$.
]
#if notes [
#teacher-note([Calcul de puissance])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-47.png", width: 100%)], [
#strong[PDF d'origine, p.~47]

$1 - beta$ est la puissance. Exemple 3 : pour $H_1 : mu > 10$, on choisit $mu_1 = 11$. On calcule $upright(P)\(upright("rejeter ") H_0\)$ avec $mu = mu_1$ (pas avec $mu_0$).
])
]
]

// PDF d’origine, p. 48
#course-page([Exemple 3])[
On pige un échantillon $X_1\,dots.h\,X_16$ d'une loi $cal(N)\(mu\,64\)$ pour tester, au seuil $alpha = 0\,10$ : $ H_0 & : mu = 10\
H_1 & : mu > 10 $ Quelle est la puissance du test si en vérité $mu = 11$?
]
#if notes [
#teacher-note([Exemple 3])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-48.png", width: 100%)], [
#strong[PDF d'origine, p.~48]

$z_(0\,1) = 1\,28$. Sous $H_0$, $Z_0 =\(overline(X) - 10\)\/\(8\/4\)tilde.op cal(N)\(0\,1\)$. Mais $H_0$ n'est pas vraie ! Sous $mu = 11$, c'est $Z_1 =\(overline(X) - 11\)\/\(8\/4\)$ qui suit $cal(N)\(0\,1\)$. Ainsi $1 - beta = upright(P)\(Z_0 > 1\,28 divides mu = 11\)$.
])
]
]

// PDF d’origine, p. 49
#course-page([Exemple 3 (suite)])[
Sous $H_1$, $overline(X) tilde.op cal(N)\(11\,4\)$.

#columns((0.54fr, 0.43fr,), [$1 - beta & = upright(P) #h(-1em) (frac(overline(X) - 10, 2) > 1 \, 28 thin mid(bar.v) thin mu = 11)\
 & = upright(P)\(overline(X) > 12\,56 divides mu = 11\)\
 & = upright(P) #h(-1em) (frac(overline(X) - 11, 2) > frac(12\,56 - 11, 2))\
 & = upright(P)\(Z_1 > 0\,78\)\,quad Z_1 tilde.op cal(N)\(0\,1\)\
 & = 1 - 0\,7823 = 0\,218 .$], [#illustration(image("figures/figure-10.svg"), w: 83%, h: 175pt)])

#strong[$1 - beta = 0\,218$. Puissance faible !]
]

// PDF d’origine, p. 50
#course-page([Déterminants de la puissance (1/4)])[
Trois facteurs importants influencent la puissance d'un test :

+ #strong[la différence entre $mu_0$ et $mu_1$] : plus $mu_1$ s'éloigne de $mu_0$, plus la puissance augmente.

#align(center)[#illustration(image("figures/puissance-distance.png"), w: 70%, h: 192pt)]
]
#if notes [
#teacher-note([Déterminants de la puissance (1/4)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-50.png", width: 100%)], [
#strong[PDF d'origine, p.~50]

$mu_1$ loin de $mu_0$ : courbes moins superposées, $beta$ diminue et $1 - beta$ augmente.
])
]
]

// PDF d’origine, p. 51
#course-page([Déterminants de la puissance (2/4)])[
#block[
#set enum(numbering: "1.", start: 2)
+ #strong[le seuil du test] : plus $alpha$ augmente, plus la puissance augmente.
]

#align(center)[#illustration(image("figures/puissance-seuil.png"), w: 70%, h: 211pt)]
]
#if notes [
#teacher-note([Déterminants de la puissance (2/4)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-51.png", width: 100%)], [
#strong[PDF d'origine, p.~51]

$alpha$ augmente : la valeur critique est plus proche de $mu_0$, $beta$ diminue et $1 - beta$ augmente. Mais il y a plus de risque d'erreur de type I !
])
]
]

// PDF d’origine, p. 52
#course-page([Déterminants de la puissance (3/4)])[
#block[
#set enum(numbering: "1.", start: 3)
+ #strong[la taille d'échantillon] : plus $n$ augmente, plus la puissance augmente.
]

#align(center)[#illustration(image("figures/puissance-taille.png"), w: 70%, h: 211pt)]
]
#if notes [
#teacher-note([Déterminants de la puissance (3/4)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-52.png", width: 100%)], [
#strong[PDF d'origine, p.~52]

$n$ augmente, $upright(V a r)\(overline(X)\)$ diminue, les courbes sont plus étroites, $beta$ diminue et $1 - beta$ augmente.
])
]
]

// PDF d’origine, p. 53
#course-page([Déterminants de la puissance (4/4)])[
+ Le statisticien n'a aucun contrôle sur $mu$, la vraie valeur de la moyenne. Il peut demander au chercheur la plus petite différence qu'il considère importante.

+ On peut augmenter $alpha$ pour augmenter la puissance, mais on augmente les chances de faire une erreur de type I.

+ En pratique, #strong[la seule option est souvent d'augmenter la puissance en choisissant $n$ suffisamment grand].
]
#if notes [
#teacher-note([Déterminants de la puissance (4/4)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-53.png", width: 100%)], [
#strong[PDF d'origine, p.~53]

Point 1 : c'est le $mu_1$ utilisé pour calculer la puissance. Point 3 : exemple 3 (retour), quel $n$ pour avoir $1 - beta = 0\,8$ ?
])
]
]

// PDF d’origine, p. 54
#course-page([Exemple 3 (retour)])[
On reconsidère notre échantillonnage dans une population $cal(N)\(mu\,64\)$ pour tester (avec $alpha = 0\,10$) $ H_0 & : mu = 10\
H_1 & : mu > 10 $ Quelle est la taille d'échantillon nécessaire pour que la puissance soit de 80 % si $mu = 11$?
]
#if notes [
#teacher-note([Exemple 3 (retour)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-54.png", width: 100%)], [
#strong[PDF d'origine, p.~54]

L'inconnue est $n$. $upright(P)\(\(overline(X) - 10\)\/\(8\/sqrt(n)\)> 1\,28 divides mu = 11\)= 0\,8$, donc $upright(P)\(overline(X) > 10 + 1\,28 times 8\/sqrt(n) divides mu = 11\)= 0\,8$. On cherche $n$ à la page suivante.
])
]
]

// PDF d’origine, p. 55
#course-page([])[
$ upright(P) #h(-1em) (frac(overline(X) - 11, 8\/sqrt(n)) > frac(10 + 1\,28 dot.op 8\/sqrt(n) - 11, 8\/sqrt(n))) = 0\,8 . $

#columns((0.68fr, 0.31fr,), [$upright(P) #h(-1em) (Z_1 > 1 \, 28 - sqrt(n) / 8) = 0\,8\,quad Z_1 tilde.op cal(N)\(0\,1\).$ \ $1\,28 - sqrt(n) / 8 = - z_(0\,2) = - 0\,84$. \ $sqrt(n) = 8\(1\,28 + 0\,84\)= 16\,96 med arrow.r.double med n gt.eq 287\,6$.], [#illustration(image("figures/figure-11.svg"), w: 83%, h: 175pt)])

Attention aux arrondis : avec $z_(0\,1) = 1\,2816$ et $z_(0\,2) = 0\,8416$, \ $sqrt(n) gt.eq 8\(1\,2816 + 0\,8416\)= 16\,99 med arrow.r.double med n gt.eq 288\,5$.

#strong[Donc $n = 289$ pour avoir $1 - beta gt.eq 0\,8$]   ($n = 288$ : $1 - beta = 0\,7995 < 0\,8$).
]

]
