#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 1
#title-slide(extra: [Département de mathématiques et de statistique])

// PDF d’origine, p. 2
#divider[Introduction]

// PDF d’origine, p. 3
#course-page([Objectif])[
#underline[Avec UN échantillon :] \ Tester si un paramètre prend une valeur précise ($H_0 : mu = 200$)

#underline[Avec DEUX échantillons :] \ #strong[Tester si le paramètre prend la même valeur dans deux populations] ($H_0 : mu_1 = mu_2$).

Exemples :

- La concentration moyenne de phosphate dans le sol est-elle la même dans la région A que dans la région B?

- La variabilité du débit de la rivière C est-elle inférieure à celle du débit de la rivière D?
]
#if notes [
#teacher-note([Objectif])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-03.png", width: 100%)], [
#strong[PDF d'origine, p.~3]

Pour le phosphate : $H_0 : mu_A = mu_B$. Pour les débits : $H_1 : sigma_C^2 < sigma_D^2$ (test $F$, pas dans ce cours).
])
]
]

// PDF d’origine, p. 4
#course-page([Méthode d'analyse])[
Les mêmes étapes de construction du test d'hypothèses qu'avec une population :

+ Formuler $H_0$ et $H_1$.

+ Établir une règle pour le rejet de $H_0$ basée sur un seuil $alpha$ et une loi échantillonnale appropriée.

+ Utiliser les données pour calculer la statistique observée.

+ Décider de rejeter ou non $H_0$.

+ Énoncer la conclusion dans les termes de l'étude.
]
#if notes [
#teacher-note([Méthode d'analyse])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-04.png", width: 100%)], [
#strong[PDF d'origine, p.~4]

À l'étape 2, il s'agit de la loi de la statistique sous $H_0$.
])
]
]

// PDF d’origine, p. 5
#course-page([5 cas étudiés])[
#figure(
  align(center)[#table(
    columns: 4,
    align: (center,center,left,left,),
    [], [1)], [$X_11\,dots.h\,X_(1 n_1) & tilde.op cal(N)\(mu_1\,sigma_1^2\)\
    X_21\,dots.h\,X_(2 n_2) & tilde.op cal(N)\(mu_2\,sigma_2^2\)}$], [$sigma_1^2$ et $sigma_2^2$ \ #strong[connues]],
    [$H_0 : mu_1 = mu_2$], [2)], [$X_11\,dots.h\,X_(1 n_1) & tilde.op cal(N)\(mu_1\,sigma^2\)\
    X_21\,dots.h\,X_(2 n_2) & tilde.op cal(N)\(mu_2\,sigma^2\)}$], [$sigma_1^2$ et $sigma_2^2$ #strong[inconnues] \ mais #strong[égales]],
    [Éch. \ #strong[indép.]], [3)], [$X_11\,dots.h\,X_(1 n_1) & tilde.op cal(N)\(mu_1\,sigma_1^2\)\
    X_21\,dots.h\,X_(2 n_2) & tilde.op cal(N)\(mu_2\,sigma_2^2\)}$], [$sigma_1^2$ et $sigma_2^2$ #strong[inconnues] \ mais #strong[inégales]],
    [$H_0 : mu_1 = mu_2$ \ Éch. #strong[appariés]], [4)], [$X_11\,dots.h\,X_(1 n) & tilde.op cal(N)\(mu_1\,sigma_1^2\)\
    X_21\,dots.h\,X_(2 n) & tilde.op cal(N)\(mu_2\,sigma_2^2\)}$], [$sigma_1^2$ et $sigma_2^2$ #strong[inconnues], \ dépend. par paires],
    [$H_0 : p_1 = p_2$ \ Éch. indép.], [5)], table.cell(align: left, colspan: 2)[$X_11\,dots.h\,X_(1 n_1) & tilde.op upright(B e r n o u l l i)\(p_1\)\
    X_21\,dots.h\,X_(2 n_2) & tilde.op upright(B e r n o u l l i)\(p_2\)$],
  )]
  , kind: table
  )
]

// PDF d’origine, p. 6
#divider[Comparaison de deux moyennes]

// PDF d’origine, p. 7
#course-page([])[
#strong[QUIZ!]

- On pige un échantillon de taille $n_1 = 10$ dans une population où $X tilde.op cal(N)\(30\,16\)$.

- On pige un échantillon de taille $n_2 = 25$ dans une population où $Y tilde.op cal(N)\(10\,25\)$.

+ Quelle est la distribution de $overline(X)$?

+ Quelle est la distribution de $overline(X) - overline(Y)$?
]
#if notes [
#teacher-note([Page 7])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-07.png", width: 100%)], [
#strong[PDF d'origine, p.~7]

$overline(X) tilde.op cal(N)\(30\,16\/10\)= cal(N)\(30\,1\,6\)$, $overline(Y) tilde.op cal(N)\(10\,25\/25\)= cal(N)\(10\,1\)$. $overline(X) - overline(Y) tilde.op cal(N)\(30 - 10\,1\,6 + 1\)= cal(N)\(20\,2\,6\)$. Comme $overline(X)$ et $overline(Y)$ sont indépendantes, $upright(V)\[overline(X) - overline(Y)\]= upright(V)\[overline(X)\]+ upright(V)\[overline(Y)\]$ (on additionne !).
])
]
]

]
