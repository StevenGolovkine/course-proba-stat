#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 1
#title-slide(extra: [Département de mathématiques et de statistique])

// PDF d’origine, p. 2
#divider[Introduction]

// PDF d’origine, p. 3
#course-page([Introduction : estimation ponctuelle imparfaite])[
Un échantillon donne lieu à UNE estimation du paramètre. Quelle confiance peut-on avoir en cette estimation? \ #emph[Ci-dessous, chaque échantillon $X_1\,dots.h\,X_25$ provient d'une $cal(N)\(15\,16\)$.]

#columns((1fr, 1fr), [#align(center)[#illustration(image("figures/moyennes-1000.png"), w: 98%, h: 182pt)]], [#align(center)[#illustration(image("figures/variances-1000.png"), w: 98%, h: 182pt)]])
]

// PDF d’origine, p. 4
#course-page([])[
Dans l'histogramme de gauche (page précédente), \ les 1 000 valeurs de $macron(x)$ pourraient servir d'estimation pour $mu$.

Dans cette situation, environ combien d'estimations sont distantes de $mu$ d'au moins 1,5 tonnes?
]

// PDF d’origine, p. 5
#course-page([Concept d'estimation par intervalle de confiance])[
Un intervalle de confiance (IC) :

- complète l'estimation ponctuelle en l'entourant d'une #strong[marge d'erreur].

- donne une idée de la précision obtenue avec l'échantillon.

- est associé à un #strong[niveau de confiance] (probabilité que l'intervalle contienne la vraie valeur du paramètre).
]
#if notes [
#teacher-note([Concept d'estimation par intervalle de confiance])[
#strong[PDF d'origine, p.~5, diapo 5]

L'annotation résume : $upright(I C) = upright("estimation ponctuelle") med plus.minus med upright("marge d’erreur")$. Le mot « précision » est souligné.
]
]

// PDF d’origine, p. 6–7
#if not notes [
#course-page([Définition formelle])[
- $X_1\,dots.h\,X_n$ : échantillon aléatoire de taille $n$\;

- $theta$ : paramètre d'intérêt (comme $mu$ ou $sigma^2$);

#strong[Intervalle de confiance de niveau $1 - alpha$ pour un paramètre $theta$]

Deux statistiques $\[C_1\,C_2\]$ calculées à partir de l'échantillon telles que $ upright(P)\(C_1 lt.eq theta lt.eq C_2\)= 1 - alpha $
]
]
#course-page([Définition formelle])[
- $X_1\,dots.h\,X_n$ : échantillon aléatoire de taille $n$\;

- $theta$ : paramètre d'intérêt (comme $mu$ ou $sigma^2$);

#strong[Intervalle de confiance de niveau $1 - alpha$ pour un paramètre $theta$]

Deux statistiques $\[C_1\,C_2\]$ calculées à partir de l'échantillon telles que $ upright(P)\(C_1 lt.eq theta lt.eq C_2\)= 1 - alpha $

- $1 - alpha$ : niveau de confiance de l'intervalle (fixé arbitrairement par le chercheur).

- Souvent $1 - alpha = 0\,95$. Parfois $1 - alpha = 0\,90$ ou $0\,99$ ou autre.
]
#if notes [
#teacher-note([Définition formelle])[
#strong[PDF d'origine, p.~7, diapo 6]

$C_1\,C_2$ en majuscules : variables aléatoires. $theta$ est fixe, mais inconnu.
]
]

// PDF d’origine, p. 8
#course-page([Plusieurs intervalles de confiance])[
#columns((1fr, 1fr), [#align(center)[#illustration(image("figures/illustration-confiance.png"), w: 98%, h: 186pt)]], [#align(center)[#illustration(image("figures/figure-01.svg"), w: 98%, h: 175pt)]])

Chaque échantillon donne un intervalle différent : sur un grand nombre de répétitions, environ $\(1 - alpha\)times 100 thin %$ contiennent la vraie valeur $theta$ (ex. Échantillon $k + 3$ : celui-ci ne la contient pas).
]
#if notes [
#teacher-note([Plusieurs intervalles de confiance])[
#strong[PDF d'origine, p.~8, diapo 7]

La vraie valeur $theta$ est fixe. L'IC change d'un échantillon à l'autre. Les annotations identifient $C_1\,C_2$ sur le premier intervalle. Pour des IC à 95 %, environ 5 % ne contiennent pas $theta$\; sur le dessin, ce sont les échantillons 4 et $k + 3$.
]
]

// PDF d’origine, p. 9
#course-page([Rappel sur les lois échantillonnales])[
Lorsque $X_1\,dots.h\,X_n$ i.i.d. $cal(N)\(mu\,sigma^2\)$, on connaît les lois échantillonnales des statistiques suivantes #emph[\(tableau à compléter en classe, à partir des résultats vus au Module 7)] :

#figure(
  align(center)[#table(
    columns: 4,
    align: (center,center,center,center,),
    table.header([Statistique], [Loi échantillonnale], [Espérance], [Variance],),
    table.hline(),
    [$Z = frac(overline(X) - mu, sigma\/sqrt(n))$], [], [], [],
    [$T = frac(overline(X) - mu, S\/sqrt(n))$], [], [], [],
    [$U = frac(\(n - 1\)S^2, sigma^2)$], [], [], [],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Rappel sur les lois échantillonnales])[
#strong[PDF d'origine, p.~9, diapo 8]

Le tableau est complété à la main : $  & upright("Loi") & upright("Espérance") & upright("Variance")\
Z & cal(N)\(0\,1\) & 0 & 1\
T & t_(n - 1) & 0 & \(n - 1\)\/\(n - 3\)\
U & chi_(n - 1)^2 & n - 1 & 2\(n - 1\) $ Rappel : si $W tilde.op cal(N)\(mu\,sigma^2\)$, alors $\(W - upright(E)\[W\]\)\/sqrt(upright(V)\[W\]) tilde.op cal(N)\(0\,1\)$. Appliqué à $overline(X) tilde.op cal(N)\(mu\,sigma^2\/n\)$, on obtient $Z =\(overline(X) - mu\)\/\(sigma\/sqrt(n)\)$.
]
]

// PDF d’origine, p. 10
#course-page([5 cas étudiés])[
Nous construirons 5 intervalles de confiance :

#figure(
  align(center)[#table(
    columns: 3,
    align: (center,center,left,),
    table.header([Cas], [Paramètre], [Situation],),
    table.hline(),
    [1], [$mu$], [$X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$ avec $sigma^2$ connue],
    [2], [$mu$], [$X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$ avec $sigma^2$ inconnue],
    [3], [$mu$], [$X_1\,dots.h\,X_n tilde.op$ loi inconnue, mais $n$ grand],
    [4], [$p$], [$X_1\,dots.h\,X_n tilde.op upright(B e r n o u l l i)\(p\)$ avec $n$ grand],
    [5], [$sigma^2$], [$X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([5 cas étudiés])[
#strong[PDF d'origine, p.~10, diapo 9]

Cas 1 : $Z tilde.op cal(N)\(0\,1\)$. Cas 2 : $T tilde.op t_(n - 1)$. Cas 3 et 4 : $Z$ (TCL). Cas 5 : $U tilde.op chi_(n - 1)^2$.
]
]

]
