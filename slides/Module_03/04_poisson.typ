#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 29
#divider[Loi de Poisson]

// PDF d’origine, p. 30
#course-page([Loi de Poisson])[
On obtient habituellement une loi de Poisson dans l'une des deux situations suivantes :

- #strong[Loi des événements rares :] Considérons $X$ une v.a. binomiale où $n$ est très, très grand et $p$ est très, très petit. Soit $mu$ la limite de $n p$ quand $n arrow.r oo$ et $p arrow.r 0$. Alors on peut montrer qu'à la limite, on obtient $ p\(x\)= cases(delim: "{", frac(mu^x e^(- mu), x !)\, & x = 0\,1\,2\,dots.h\,, 0\, & upright("sinon.")) $

- #strong[Nombre d'événements dans un intervalle de temps fixé] (#emph[Processus de Poisson]) : Sous certaines conditions, si on observe en moyenne $lambda$ événements par unité de temps (ou d'espace), alors le nombre d'événements $X$ dans $t$ unités de temps (ou d'espace) suit une loi de Poisson de moyenne $mu = lambda t$. \ (On y reviendra au module 4.)
]
#if notes [
#teacher-note([Loi de Poisson])[
#strong[PDF d'origine, p.~30]

Ex. : $n = 1000$, $p = 0\,002 arrow.r.double mu = n p = 2$. \ Ex. : $lambda = 3$ appels/heure, $t = 2$ heures $arrow.r.double X tilde.op "Poisson"\(mu = lambda t = 3 dot.op 2 = 6\)$.
]
]

// PDF d’origine, p. 31
#course-page([Loi de Poisson])[
Si $X tilde.op "Poisson"\(mu\)$, alors $ p\(x\)= cases(delim: "{", frac(mu^x e^(- mu), x !)\, & x = 0\,1\,2\,dots.h\,, 0\, & upright("sinon.")) $ Si $X tilde.op "Poisson"\(mu\)$, alors $ "E"\(X\)= mu #h(2em) #h(2em) "V"\(X\)= mu $ Voir les preuves à la page 125 du manuel.
]
#if notes [
#teacher-note([Loi de Poisson])[
#strong[PDF d'origine, p.~31]

$bb(R)_X = { 0\,1\,2\,dots.h }$. $"E"\[X\]= "V"\[X\]= mu$. « Si $"E"\[X\]eq.not "V"\[X\]arrow.r$ pas Poisson ».
]
]

// PDF d’origine, p. 32
#course-page([Loi de Poisson])[
#illustration(image("figures/figure-04.svg"), w: 95%, h: 235pt) Dans tous les cas :

- Les valeurs possibles sont tous les entier non-négatifs $\(0\,1\,2\,dots.h\)$.

- Les valeurs les plus probables sont concentrées autour de l'espérance.
]
#if notes [
#teacher-note([Loi de Poisson])[
#strong[PDF d'origine, p.~32]

À gauche, $"E"\(X\)= 5$, $"V"\(X\)= 5$. À droite, $"E"\(X\)= 10$, $"V"\(X\)= 10$. Lorsque $mu$ augmente : « centrée plus loin et plus étalée ($"V"\(X\)= mu$) ».
]
]

// PDF d’origine, p. 33
#course-page([Loi de Poisson])[
La loi de Poisson a deux propriétés importantes :

#strong[Additivité :] \ Si $X_1\,dots.h\,X_n$ sont des v.a. indépendantes avec $X_i tilde.op "Poisson"\(mu_i\)$ et $Y = X_1 + dots.h + X_n$, alors $ Y tilde.op "Poisson"\(mu_1 + dots.h.c + mu_n\). $ #strong[Approximation de la binomiale :] \ Lorsque $n$ est grand et $p$ est petit (par exemple $n gt.eq 20$ et $p lt.eq 0\,05$), on peut approximer la loi $"Binomiale"\(n\,p\)$ par une loi $"Poisson"\(mu = n p\)$.
]
#if notes [
#teacher-note([Loi de Poisson])[
#strong[PDF d'origine, p.~33]

Ex. : $X_1 tilde.op upright(P O I)\(2\)$, $X_2 tilde.op upright(P O I)\(3\)$ indépendantes $arrow.r.double X_1 + X_2 tilde.op upright(P O I)\(5\)$. \ Ex. : $upright(B I N)\(100\;0\,02\)approx "Poisson"\(mu = 2\)$. \ $"P"\(X = 0\)$ : $0\,98^100 = 0\,1326$ vs $e^(- 2) = 0\,1353$.
]
]

]
