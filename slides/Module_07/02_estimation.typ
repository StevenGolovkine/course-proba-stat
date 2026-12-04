#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 11
#divider[Estimation ponctuelle]

// PDF d’origine, p. 12–15
#if not notes [
#course-page([Paramètres classiques : $mu$ et $sigma^2$])[
- Par quelles quantités pourrait-on estimer l'espérance et la variance de la population? \
]
]
#if not notes [
#course-page([Paramètres classiques : $mu$ et $sigma^2$])[
- Par quelles quantités pourrait-on estimer l'espérance et la variance de la population? \ #emph[Par #strong[$overline(X)$] et #strong[$S^2$]]
]
]
#if not notes [
#course-page([Paramètres classiques : $mu$ et $sigma^2$])[
- Par quelles quantités pourrait-on estimer l'espérance et la variance de la population? \ #emph[Par #strong[$overline(X)$] et #strong[$S^2$]]

- Ces mesures échantillonnales sont-elles des variables aléatoires?
]
]
#course-page([Paramètres classiques : $mu$ et $sigma^2$])[
- Par quelles quantités pourrait-on estimer l'espérance et la variance de la population? \ #emph[Par #strong[$overline(X)$] et #strong[$S^2$]]

- Ces mesures échantillonnales sont-elles des variables aléatoires?

- Elles ont donc une loi de probabilité…
]
#if notes [
#teacher-note([Paramètres classiques : $mu$ et $sigma^2$])[
#strong[PDF d'origine, p.~15, diapo 8]

Oui : $overline(X)$ et $S^2$, en majuscules, sont des variables aléatoires. Elles varient d'un échantillon à l'autre (exemple 2). Leur loi est une loi échantillonnale.
]
]

// PDF d’origine, p. 16
#course-page([Exemple 2 : Simulation de données])[
Prenons un échantillon de 25 camions et mesurons leur masse (distribuée selon le modèle normal). On s'attend à ce que $macron(x)$ diffère un peu de $mu$.

#align(center)[#illustration(image("figures/figure-02.svg"), w: 83%, h: 175pt)]
]
#if notes [
#teacher-note([Exemple 2 : Simulation de données])[
#strong[PDF d'origine, p.~16, diapo 9]

$mu = 15$, $sigma^2 = 16$ et $sigma = 4$. La droite rouge désigne $mu$. L'annotation indique qu'une moyenne observée sera proche de 15, mais différente de 15.
]
]

// PDF d’origine, p. 17
#course-page([Exemple 2 : Et si on recommençait 1000 fois?])[
Comment seraient distribuées nos 1000 moyennes (chaque fois avec $n = 25$)?

#align(center)[#illustration(image("figures/moyennes-1000.png"), w: 70%, h: 211pt)]
]
#if notes [
#teacher-note([Exemple 2 : Et si on recommençait 1000 fois?])[
#strong[PDF d'origine, p.~17, diapo 10]

Distribution centrée en $mu = 15$, de forme normale et moins dispersée que celle de $X$. La note compare les plages illustrées : « 13 à 17 (vs 0 à 30) ». Sous ce modèle, $overline(X) tilde.op cal(N)\(15\;16\/25\)$.
]
]

// PDF d’origine, p. 18
#course-page([Exemple 2 : Si on changeait la taille d'échantillon?])[
Qu'adviendrait-il de la distribution des $macron(x)$ avec un $n$ différent?

#align(center)[#illustration(image("figures/moyennes-tailles.png"), w: 70%, h: 230pt)]
]
#if notes [
#teacher-note([Exemple 2 : Si on changeait la taille d'échantillon?])[
#strong[PDF d'origine, p.~18, diapo 11]

Quand $n$ augmente, la dispersion de $overline(X)$ diminue. La distribution reste centrée en $mu = 15$. $ upright(V)\(overline(X)\)= sigma^2 / n\,#h(2em) n & 10 & 25 & 50 & 100\
upright(V)\(overline(X)\) & 1\,6 & 0\,64 & 0\,32 & 0\,16 $
]
]

// PDF d’origine, p. 19–20
#if not notes [
#course-page([Qualités d'un estimateur])[
Le choix de #strong[$overline(X)$] et #strong[$S^2$] est-il le meilleur pour estimer $mu$ et $sigma^2$? \ Quelles qualités devrait avoir un bon estimateur?

+ Être #strong[sans biais], i.e. avoir une espérance égale au paramètre estimé.
]
]
#course-page([Qualités d'un estimateur])[
Le choix de #strong[$overline(X)$] et #strong[$S^2$] est-il le meilleur pour estimer $mu$ et $sigma^2$? \ Quelles qualités devrait avoir un bon estimateur?

+ Être #strong[sans biais], i.e. avoir une espérance égale au paramètre estimé.

+ Avoir une #strong[variance faible], idéalement qui diminue lorsque $n$ grandit.
]
#if notes [
#teacher-note([Qualités d'un estimateur])[
#strong[PDF d'origine, p.~20, diapo 12]

A-t-on $upright(E)\[overline(X)\]= mu$ et $upright(E)\[S^2\]= sigma^2$? Si oui, les estimateurs sont sans biais pour $mu$ et $sigma^2$ respectivement. Pour la variance, l'annotation donne comme exemples de décroissance $1\/n$ ou $1\/\(n - 1\)$.
]
]

// PDF d’origine, p. 21–22
#if not notes [
#course-page([Estimation de l'espérance $mu$ par $overline(X)$])[
Soit $X_1\,dots.h\,X_n$ des variables aléatoires indépendantes d'espérance $mu$ et de variance $sigma^2$. \ Alors $overline(X) = 1 / n sum_(i = 1)^n X_i$ est-il un bon estimateur de $mu$?

- #strong[$overline(X)$ est-il sans biais?]
]
]
#course-page([Estimation de l'espérance $mu$ par $overline(X)$])[
Soit $X_1\,dots.h\,X_n$ des variables aléatoires indépendantes d'espérance $mu$ et de variance $sigma^2$. \ Alors $overline(X) = 1 / n sum_(i = 1)^n X_i$ est-il un bon estimateur de $mu$?

- #strong[$overline(X)$ est-il sans biais?]

- #strong[$upright(V)\(overline(X)\)$ diminue-t-elle quand $n$ augmente?]
]
#if notes [
#teacher-note([Estimation de l'espérance $mu$ par $overline(X)$])[
#strong[PDF d'origine, p.~22, diapo 13]

Par linéarité de l'espérance, $ upright(E)\[overline(X)\]= 1 / n upright(E) #h(-1em) [sum_i X_i] = 1 / n sum_i upright(E)\[X_i\]= frac(n mu, n) = mu . $ Par indépendance, $ upright(V)\(overline(X)\)= 1 / n^2 upright(V) #h(-1em) (sum_i X_i) = 1 / n^2 sum_i upright(V)\(X_i\)= frac(n sigma^2, n^2) = sigma^2 / n arrow.r 0 . $
]
]

// PDF d’origine, p. 23–24
#if not notes [
#course-page([Estimation d'une variance $sigma^2$ par $S^2$])[
Soit $X_1\,dots.h\,X_n$ des variables aléatoires indépendantes d'espérance $mu$ et de variance $sigma^2$. \ $S^2 = frac(1, n - 1) sum_(i = 1)^n\(X_i - overline(X)\)^2$ est-il un bon estimateur de $sigma^2$?

- #strong[$S^2$ est-il sans biais?]
]
]
#course-page([Estimation d'une variance $sigma^2$ par $S^2$])[
Soit $X_1\,dots.h\,X_n$ des variables aléatoires indépendantes d'espérance $mu$ et de variance $sigma^2$. \ $S^2 = frac(1, n - 1) sum_(i = 1)^n\(X_i - overline(X)\)^2$ est-il un bon estimateur de $sigma^2$?

- #strong[$S^2$ est-il sans biais?]

- #strong[$upright(V)\(S^2\)$ diminue-t-elle quand $n$ augmente?] \ On montrera plus tard que si les $X_i$ proviennent d'une loi normale, la variance de $S^2$ est $ upright(V)\(S^2\)= frac(2 sigma^4, n - 1) . $
]
#if notes [
#teacher-note([Estimation d'une variance $sigma^2$ par $S^2$])[
#strong[PDF d'origine, p.~24, diapo 14]

$upright(E)\[S^2\]= sigma^2$. Avec un diviseur $n$, $ 1 / n sum_i\(X_i - overline(X)\)^2= frac(n - 1, n) S^2\,#h(2em) upright(E) #h(-1em) [1 / n sum_i \( X_i - overline(X) \)^2] = frac(n - 1, n) sigma^2 eq.not sigma^2 . $ L'annotation précise que cet estimateur est biaisé et que, dans le cas normal illustré, la variance de $S^2$ tend vers zéro.
]
]

// PDF d’origine, p. 25–26
#if not notes [
#course-page([])[
- L'espérance de la taille des hommes canadiens est de 1,78 m. Supposons $X tilde.op cal(N)\(1\,78\;sigma^2\)$.

- Jacques mesure 250 Canadiens choisis au hasard.

- Marie mesure 1000 Canadiens choisis au hasard.

#strong[Vrai ou Faux?]

Jacques a plus de chances que Marie d'obtenir…

- une taille moyenne supérieure à 1,78 m.

- une taille moyenne supérieure à 1,82 m.
]
]
#course-page([])[
- L'espérance de la taille des hommes canadiens est de 1,78 m. Supposons $X tilde.op cal(N)\(1\,78\;sigma^2\)$.

- Jacques mesure 250 Canadiens choisis au hasard.

- Marie mesure 1000 Canadiens choisis au hasard.

#strong[Vrai ou Faux?]

Jacques a plus de chances que Marie d'obtenir…

- une taille moyenne supérieure à 1,78 m.

- une taille moyenne supérieure à 1,82 m.

#strong[Faux] pour le premier énoncé : $upright(P)\(overline(X) > 1\,78\)= 0\,5$ pour les deux, peu importe $n$ (1,78 est le centre de la distribution de $overline(X)$ dans les deux cas). #strong[Vrai] pour le second : la distribution de $overline(X)$ de Jacques ($n = 250$) est plus dispersée que celle de Marie ($n = 1000$), donc $upright(P)\(overline(X) > 1\,82\)$ est plus grande pour Jacques.
]
#if notes [
#teacher-note([Page 26])[
#strong[PDF d'origine, p.~25, diapo 15]

La moyenne de Jacques est $overline(X)_J =\(1\/250\)sum_(i = 1)^250 X_i tilde.op cal(N)\(1\,78\;sigma^2\/250\)$. Celle de Marie est $overline(X)_M =\(1\/1000\)sum_(i = 1)^1000 X_i tilde.op cal(N)\(1\,78\;sigma^2\/1000\)$. Le croquis superpose les deux densités centrées en 1,78. L'aire à droite de 1,82 est supérieure pour Jacques.
]
]

]
