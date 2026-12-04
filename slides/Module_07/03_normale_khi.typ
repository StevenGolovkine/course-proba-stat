#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 27
#divider[Lois échantillonnales]

// PDF d’origine, p. 28
#course-page([Distribution de certaines statistiques])[
- Les estimateurs sont des variables aléatoires.

- Leur distribution dépend souvent de la loi de $X$ dans la population.

- Pour associer une marge d'erreur à un estimateur, on doit trouver sa loi.

- Les lois qui impliquent des estimateurs sont appelées des #emph[lois échantillonnales]. Nous en verrons trois :

  - Normale $cal(N)\(mu\,sigma^2\/n\)$

  - Khi-carré $chi_nu^2$

  - Student   $t_nu$
]
#if notes [
#teacher-note([Distribution de certaines statistiques])[
#strong[PDF d'origine, p.~28, diapo 17]

L'annotation donne $overline(X)\,S^2\,dots.h$ comme exemples d'estimateurs, puis les associations suivantes : « Normale $arrow.r overline(X)$ ($sigma$ connu) », « Khi-carré $arrow.r S^2$ » et « Student $arrow.r overline(X)$ ($sigma$ inconnu) ».
]
]

// PDF d’origine, p. 29
#course-page([Distribution de certaines statistiques])[
Dans le cas où $X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$ indépendantes (i.i.d.), on connaît la loi de plusieurs statistiques.

- $overline(X) tilde.op cal(N) #h(-1em) (mu \, sigma^2 / n)$

- $frac(overline(X) - mu, sigma\/sqrt(n)) tilde.op cal(N)\(0\,1\)$

- $frac(overline(X) - mu, S\/sqrt(n)) tilde.op t_(n - 1)$

- $frac(\(n - 1\)S^2, sigma^2) tilde.op chi_(n - 1)^2$
]
#if notes [
#teacher-note([Distribution de certaines statistiques])[
#strong[PDF d'origine, p.~29, diapo 18]

La deuxième quantité est $\(overline(X) - upright(E)\[overline(X)\]\)\/sqrt(upright(V)\(overline(X)\))$, où $upright(E)\[overline(X)\]= mu$ et $upright(V)\(overline(X)\)= sigma^2\/n$. Si $sigma$ est inconnu, on le remplace par $S$ dans le quotient : la loi devient $t_(n - 1)$. La dernière ligne permet de travailler sur la variance.
]
]

// PDF d’origine, p. 30
#divider[Loi Normale]

// PDF d’origine, p. 31–32
#if not notes [
#course-page([Propriétés de la loi normale])[
- Si $X_1\,dots.h\,X_n$ sont i.i.d. $cal(N)\(mu\,sigma^2\)$, alors $ overline(X) tilde.op cal(N) #h(-1em) (mu \, sigma^2 / n) $
]
]
#course-page([Propriétés de la loi normale])[
- Si $X_1\,dots.h\,X_n$ sont i.i.d. $cal(N)\(mu\,sigma^2\)$, alors $ overline(X) tilde.op cal(N) #h(-1em) (mu \, sigma^2 / n) $

- En standardisant, $ frac(overline(X) - mu, sigma\/sqrt(n)) tilde.op cal(N)\(0\,1\) $
]
#if notes [
#teacher-note([Propriétés de la loi normale])[
#strong[PDF d'origine, p.~32, diapo 20]

Dans l'exemple 2, $X tilde.op cal(N)\(15\;16\)$ et $n = 25$, donc $overline(X) tilde.op cal(N)\(15\;0\,64\)$ et son écart-type vaut $4\/5 = 0\,8$. Calcul manuscrit : $ upright(P)\(14 < overline(X) < 16\) & = upright(P) #h(-1em) (frac(14 - 15, 0\,8) < Z < frac(16 - 15, 0\,8)) = upright(P)\(- 1\,25 < Z < 1\,25\)\
 & = 2 Phi\(1\,25\)- 1 = 2\(0\,8944\)- 1 = 0\,7887 . $ Environ 79 % des 1000 moyennes de l'exemple 2.
]
]

// PDF d’origine, p. 33
#course-page([Table de la loi normale])[
#align(center)[#illustration(image("figures/figure-03.svg"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Table de la loi normale])[
#strong[PDF d'origine, p.~33, diapo 21]

L'aire hachurée à gauche de 1,25 est $Phi\(1\,25\)= upright(P)\(Z lt.eq 1\,25\)= 0\,89435$. Lire la ligne 1,2 et la colonne 0,05. Rappels : $upright(P)\(Z > z\)= 1 - Phi\(z\)$ et $Phi\(- z\)= 1 - Phi\(z\)$.
]
]

// PDF d’origine, p. 34
#divider[Loi du khi-carré]

// PDF d’origine, p. 35
#course-page([Loi du khi-deux (ou loi du khi-carré)])[
- valeurs possibles d'une variable suivant une $chi_nu^2$ : $\[0\,oo\)$

- un seul paramètre qu'on appelle « degrés de liberté »

#align(center)[#illustration(image("figures/figure-04.svg"), w: 83%, h: 175pt)]
]
#if notes [
#teacher-note([Loi du khi-deux (ou loi du khi-carré)])[
#strong[PDF d'origine, p.~35, diapo 23]

$nu$ est le nombre de degrés de liberté : $chi_4^2$ en a quatre. Quand $nu$ augmente, la distribution se déplace à droite et s'étale ($upright(E) = nu$, $upright(V) = 2 nu$). Elle est asymétrique avec une queue à droite.
]
]

// PDF d’origine, p. 36–38
#if not notes [
#course-page([Propriétés de la loi du khi-carré])[
- Si $K tilde.op chi_nu^2$, alors $cases(delim: "{", upright(E)\(K\) & = nu, upright(V)\(K\) & = 2 nu)$
]
]
#if not notes [
#course-page([Propriétés de la loi du khi-carré])[
- Si $K tilde.op chi_nu^2$, alors $cases(delim: "{", upright(E)\(K\) & = nu, upright(V)\(K\) & = 2 nu)$

- Si $Z tilde.op cal(N)\(0\,1\)$, alors $Z^2 tilde.op chi_1^2$

- Si $K_1\,dots.h\,K_n$ sont des v.a. indépendantes et que $K_i tilde.op chi_(nu_i)^2$, alors $ K_1 + dots.h.c + K_n tilde.op chi_(nu_1 + dots.h.c + nu_n)^2 $
]
]
#course-page([Propriétés de la loi du khi-carré])[
- Si $K tilde.op chi_nu^2$, alors $cases(delim: "{", upright(E)\(K\) & = nu, upright(V)\(K\) & = 2 nu)$

- Si $Z tilde.op cal(N)\(0\,1\)$, alors $Z^2 tilde.op chi_1^2$

- Si $K_1\,dots.h\,K_n$ sont des v.a. indépendantes et que $K_i tilde.op chi_(nu_i)^2$, alors $ K_1 + dots.h.c + K_n tilde.op chi_(nu_1 + dots.h.c + nu_n)^2 $

- Si $X_1\,dots.h\,X_n$ sont i.i.d. $cal(N)\(mu\,sigma^2\)$, alors $ frac(sum_(i = 1)^n\(X_i - mu\)^2, sigma^2) tilde.op chi_n^2 #h(2em) upright("et") #h(2em) frac(\(n - 1\)S^2, sigma^2) tilde.op chi_(n - 1)^2 $
]
#if notes [
#teacher-note([Propriétés de la loi du khi-carré])[
#strong[PDF d'origine, p.~38, diapo 24]

Si $K tilde.op chi_4^2$, alors $upright(E)\(K\)= 4$ et $upright(V)\(K\)= 8$. Pour $Z_1\,dots.h\,Z_n$ indépendantes de loi normale centrée réduite, $Z_1^2 + dots.h.c + Z_n^2 tilde.op chi_n^2$. La première somme du dernier point s'écrit $sum_i\(\(X_i - mu\)\/sigma\)^2= sum_i Z_i^2$. Remplacer $mu$ par $overline(X)$ coûte un degré de liberté.
]
]

// PDF d’origine, p. 39
#course-page([Table de la loi du khi-deux])[
#align(center)[#illustration(image("figures/figure-05.svg"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Table de la loi du khi-deux])[
#strong[PDF d'origine, p.~39, diapo 25]

Ici, $chi_(alpha\;nu)^2$ est le quantile tel que $upright(P)\(W > chi_(alpha\;nu)^2\)= alpha$ pour $W tilde.op chi_nu^2$ : $alpha$ est l'aire à droite. L'annotation donne, pour $W tilde.op chi_2^2$, $upright(P)\(W > 4\,61\)= 0\,10$. Pour $U tilde.op chi_6^2$, $upright(P)\(U < 12\,59\)= 1 - upright(P)\(U > 12\,59\)= 1 - 0\,05 = 0\,95$. On a aussi $upright(P)\(W > 2\)in\]0\,10\;0\,50\[$ car $1\,39 < 2 < 4\,61$. Pour l'exemple 3 : $chi_(0\,10\;19)^2 = 27\,20$.
]
]

// PDF d’origine, p. 40
#course-page([Exemple 3])[
- Supposons que la température d'un four à peinture 30 minutes après l'allumage à $200 thin^compose upright(C)$ suit une loi $cal(N)\(197\,38\)$.

- Lors de 20 jours différents, on mesure la température après 30 minutes.

- Quelle est la probabilité que l'écart-type échantillonnal des mesures excède $7\,38 thin^compose upright(C)$?
]
#if notes [
#teacher-note([Exemple 3])[
#strong[PDF d'origine, p.~40, diapo 26]

$mu = 197$, $sigma^2 = 38$ et $n = 20$. Pour $U tilde.op chi_19^2$, $ upright(P)\(S > 7\,38\) & = upright(P)\(S^2 > 7\,38^2\)= upright(P) #h(-1em) (frac(\(n - 1\)S^2, sigma^2) > frac(\(n - 1\)7\,38^2, sigma^2))\
 & = upright(P) #h(-1em) (U > frac(19 times 7\,38^2, 38)) = upright(P)\(U > 27\,23\)approx 0\,10 . $ La table donne $chi_(0\,10\;19)^2 = 27\,20$. Le croquis hachure la queue droite.
]
]

]
