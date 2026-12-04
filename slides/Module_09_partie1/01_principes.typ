#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 1
#title-slide(extra: [Département de mathématiques et de statistique])

// PDF d’origine, p. 2
#divider[Introduction]

// PDF d’origine, p. 3
#course-page([Des hypothèses de recherche])[
Une question de recherche est souvent liée à un paramètre d'une population d'intérêt :

- La crue printanière moyenne d'une rivière est supérieure à 8 m.

- L'écart-type de l'épaisseur des pistons produits par une usine est inférieur à 0,01 cm.

- Le taux moyen de contaminants diminue après la filtration.
]
#if notes [
#teacher-note([Des hypothèses de recherche])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-03.png", width: 100%)], [
#strong[PDF d'origine, p.~3]

$mu > 8$, $sigma < 0\,01$, $mu_(upright("après")) < mu_(upright("avant"))$. Les paramètres $mu$ et $sigma$ sont inconnus : on tranche à l'aide d'un échantillon.
])
]
]

// PDF d’origine, p. 4
#course-page([Hypothèse statistique])[
#strong[Hypothèse statistique]

Énoncé sur la loi de probabilité que suit une variable aléatoire (ou sur ses paramètres).

Exemples :

#columns((0.43fr, 0.57fr,), [Une population

- $mu eq.not 10$

- $mu > 3$

- $sigma^2 = 4$], [Plusieurs populations

- $mu_1 > mu_2$

- $sigma_1^2 eq.not sigma_2^2$

- $mu_1 = mu_2 = mu_3 = mu_4$])
]
#if notes [
#teacher-note([Hypothèse statistique])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-04.png", width: 100%)], [
#strong[PDF d'origine, p.~4]

Ici : sur un seul paramètre ($mu$, $sigma^2$ ou $p$).
])
]
]

// PDF d’origine, p. 5–7
#if not notes [
#course-page([Test d'hypothèses])[
Dans un #strong[test d'hypothèses], on confronte deux hypothèses. Par exemple, $ H_0 : mu = 10 #h(2em) upright("contre") #h(2em) H_1 : mu > 10 . $ #strong[$H_0$ : l'hypothèse nulle]. Considérée comme vraie #emph[a priori], celle qui n'entraîne aucun changement (statu quo).
]
]
#if not notes [
#course-page([Test d'hypothèses])[
Dans un #strong[test d'hypothèses], on confronte deux hypothèses. Par exemple, $ H_0 : mu = 10 #h(2em) upright("contre") #h(2em) H_1 : mu > 10 . $ #strong[$H_0$ : l'hypothèse nulle]. Considérée comme vraie #emph[a priori], celle qui n'entraîne aucun changement (statu quo).

#strong[$H_1$ : l'hypothèse alternative]. Celle que l'on cherche à démontrer avec preuves à l'appui.
]
]
#course-page([Test d'hypothèses])[
Dans un #strong[test d'hypothèses], on confronte deux hypothèses. Par exemple, $ H_0 : mu = 10 #h(2em) upright("contre") #h(2em) H_1 : mu > 10 . $ #strong[$H_0$ : l'hypothèse nulle]. Considérée comme vraie #emph[a priori], celle qui n'entraîne aucun changement (statu quo).

#strong[$H_1$ : l'hypothèse alternative]. Celle que l'on cherche à démontrer avec preuves à l'appui.

On suppose que $H_0$ est vraie jusqu'à ce qu'une preuve suffisante que $H_0$ n'est pas vraie ait été amassée. La preuve provient des données qui sont observées (données probantes).
]
#if notes [
#teacher-note([Test d'hypothèses])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-07.png", width: 100%)], [
#strong[PDF d'origine, p.~5--7]

$H_0$ est l'hypothèse avec le signe « = ». On travaille « sous $H_0$ ». Analogie avec le procès : accusé présumé innocent ($H_0$) jusqu'à preuve du contraire ($H_1$).
])
]
]

// PDF d’origine, p. 8
#course-page([Remarques])[
- $H_0$ et $H_1$ sont toujours incompatibles (les événements des deux hypothèses sont mutuellement exclusifs).

- Dans notre cours, $H_0$ sera toujours une hypothèse simple ($mu = 10$).

- $H_1$ peut avoir une forme bilatérale ($mu eq.not 10$) ou unilatérale ($mu < 10$ ou $mu > 10$).

- C'est l'hypothèse de recherche qui dicte le sens de $H_1$.
]
#if notes [
#teacher-note([Remarques])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-08.png", width: 100%)], [
#strong[PDF d'origine, p.~8]

Pas les données ! Contre-exemple : $H_0 : mu = 4$ et $H_1 : mu > 3$ ne sont pas incompatibles puisque $mu = 4$ satisfait les deux. Exemple : « supérieure à 80 » donne $H_0 : mu = 80$ et $H_1 : mu > 80$.
])
]
]

// PDF d’origine, p. 9
#course-page([])[
#strong[QUIZ!]

Vous devez valider qu'une structure de béton a une résistance moyenne supérieure à 80 MPa. Vous prélèverez 10 carottes à analyser.

+ Quelles sont vos hypothèses statistiques?

+ Vous obtenez une moyenne échantillonnale de $overline(x) = 81\,6$ MPa. Pouvez-vous conclure que votre hypothèse est vérifiée?
]
#if notes [
#teacher-note([Page 9])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-09.png", width: 100%)], [
#strong[PDF d'origine, p.~9]

$H_0 : mu = 80$, $H_1 : mu > 80$. Non, pas nécessairement : $overline(x) = 81\,6 > 80$ peut être dû au hasard. Si $X_1\,dots.h\,X_10 tilde.op cal(N)\(mu\,sigma^2\)$, alors $overline(X) tilde.op cal(N)\(mu\,sigma^2\/10\)$. Tout dépend de la variabilité de $overline(X)$ (donc de $sigma^2$ et de $n$). Il faut une règle de décision : un test.
])
]
]

// PDF d’origine, p. 10
#course-page([])[
#columns((0.49fr, 0.50fr,), [#strong[$sigma^2$ petit]

#illustration(image("figures/figure-01.svg"), w: 83%, h: 175pt)], [$overline(X) tilde.op cal(N)\(80\,sigma^2\/10\)$ sous $H_0$. \ $81\,6$ loin dans la queue ($81\,6 > K$) : peu plausible sous $H_0$. On rejette $H_0$.])

#columns((0.49fr, 0.50fr,), [#strong[$sigma^2$ grand]

#illustration(image("figures/figure-02.svg"), w: 83%, h: 175pt)], [$overline(X) tilde.op cal(N)\(80\,sigma^2\/10\)$ sous $H_0$. \ $81\,6$ près de 80 ($< K$) : plausible sous $H_0$. On ne rejette pas $H_0$.])
]

// PDF d’origine, p. 11
#course-page([Règle de décision])[
Issue d'un test : Rejeter ou non $H_0$.

Une #strong[règle de décision] est formulée #underline[avant] d'observer les données. Elle prend la forme d'une #strong[région critique] qui définit pour quels échantillons $H_0$ sera rejetée.

Par exemple, pour $ H_0 : mu = 10 #h(2em) upright("contre") #h(2em) H_1 : mu > 10 . $ on pourrait choisir de $ upright("rejeter ") H_0 upright(" si ") overline(x) > 11 . $ Comment choisir cette valeur critique?
]
#if notes [
#teacher-note([Règle de décision])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-11.png", width: 100%)], [
#strong[PDF d'origine, p.~11]

Test unilatéral à droite. La région critique $overline(x) > 11$ est liée à une valeur critique. On la choisit en contrôlant les erreurs (seuil $alpha$).
])
]
]

// PDF d’origine, p. 12
#course-page([Deux erreurs possibles à l'issue d'un test d'hypothèses])[
#figure(
  align(center)[#table(
    columns: 3,
    align: (center,center,center,),
    table.header([], table.cell(align: center, colspan: 2)[Réalité (inconnue!)],),
    table.hline(),
    [Décision], [$H_0$ est vraie], [$H_0$ est fausse],
    [On rejette $H_0$], [#strong[Erreur de type I]], [],
    [On ne rejette pas $H_0$], [], [#strong[Erreur de type II]],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Deux erreurs possibles à l'issue d'un test d'hypothèses])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-12.png", width: 100%)], [
#strong[PDF d'origine, p.~12]

Les deux cases vides correspondent aux bonnes décisions. Analogie du procès ($H_0$ : l'accusé est innocent). Erreur de type I : condamner un innocent. Erreur de type II : acquitter un coupable. La réalité est inconnue : on contrôle les probabilités d'erreur.
])
]
]

// PDF d’origine, p. 13
#course-page([Quantités liées aux deux erreurs possibles])[
On aimerait contrôler les quantités suivantes :

#columns((0.46fr, 0.54fr,), [$alpha & = upright(P)\(upright("erreur de type I")\)\
 & = upright(P)\(upright("rejeter ") H_0 divides H_0 upright(" vraie")\)\
 & = upright(" seuil du test")$], [$1 - beta & = upright(P)\(upright("rejeter ") H_0 divides H_0 upright(" fausse")\)\
 & = upright(P)\(upright("rejeter ") H_0 divides H_1 upright(" vraie")\)\
 & = upright(" puissance du test")$])

$ beta & = upright(P)\(upright("erreur de type II")\)\
 & = upright(P)\(upright("ne pas rejeter ") H_0 divides H_0 upright(" fausse")\) $
]
#if notes [
#teacher-note([Quantités liées aux deux erreurs possibles])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-13.png", width: 100%)], [
#strong[PDF d'origine, p.~13]

Puissance $1 - beta$ : probabilité de détecter que $H_0$ est fausse. On veut $alpha$ petit et $1 - beta$ grande (donc $beta$ petit).
])
]
]

// PDF d’origine, p. 14
#course-page([Quelques remarques])[
- #strong[L'erreur de type I est la plus grave], donc $alpha$ est fixé par le chercheur à une faible valeur (souvent $alpha = 0\,05$ ou $0\,01$).

- Plus $alpha$ est petit, plus $beta$ est grand… \ on contrôlera souvent $beta$ avec la taille d'échantillon.
]
#if notes [
#teacher-note([Quelques remarques])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-14.png", width: 100%)], [
#strong[PDF d'origine, p.~14]

Ou $0\,10$. Si $beta$ augmente, la puissance $1 - beta$ diminue. Augmenter $n$ peut réduire $beta$. À $n$ fixe, $alpha$ et $beta$ varient en sens inverse.
])
]
]

// PDF d’origine, p. 15
#course-page([Exemple 1])[
Une usine affirme qu'elle ne pollue pas le lac avoisinant et que la concentration moyenne de mercure dans le sol au fond du lac ne dépasse pas 0,1 ppm. Un biologiste souhaite démontrer le contraire.

Il prévoit tirer 10 prélèvements du sol au fond du lac et en mesurer la concentration de mercure. Il suppose que les concentrations sont i.i.d. $cal(N)\(mu\,thin 0\,02^2\)$. Les hypothèses sont :

$H_0 :$

$H_1 :$
]
#if notes [
#teacher-note([Exemple 1])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-15.png", width: 100%)], [
#strong[PDF d'origine, p.~15]

$H_0 : mu = 0\,1$, affirmation de l'usine (statu quo). $H_1 : mu > 0\,1$, ce que le biologiste veut démontrer. Ici $n = 10$ et $sigma = 0\,02$ connu.
])
]
]

// PDF d’origine, p. 16–17
#if not notes [
#course-page([Exemple 1 (suite)])[
Le biologiste hésite entre deux règles de décision.

/ Règle 1 \:: #block[
Rejeter $H_0$ si la concentration moyenne des 10 prélèvements est supérieure à 0,11.
]

/ Règle 2 \:: #block[
Rejeter $H_0$ si la concentration moyenne des 10 prélèvements est supérieure à 0,12.
]
]
]
#course-page([Exemple 1 (suite)])[
Le biologiste hésite entre deux règles de décision.

/ Règle 1 \:: #block[
Rejeter $H_0$ si la concentration moyenne des 10 prélèvements est supérieure à 0,11.
]

/ Règle 2 \:: #block[
Rejeter $H_0$ si la concentration moyenne des 10 prélèvements est supérieure à 0,12.
]

- Comment se comparent les seuils associés à ces deux règles?

- Si la vraie concentration moyenne est $mu = 0\,12$, laquelle des deux règles mène à la plus grande probabilité d'erreur de type II? À la plus grande puissance?
]
#if notes [
#teacher-note([Exemple 1 (suite)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-17.png", width: 100%)], [
#strong[PDF d'origine, p.~16--17]

$alpha_1 > alpha_2$. Si $mu = 0\,12$, $beta_1 < beta_2$ et $1 - beta_1 > 1 - beta_2$. Détails aux pages suivantes.
])
]
]

// PDF d’origine, p. 18
#course-page([])[
#strong[Seuils]  $alpha_1 & = upright(P)\(upright("rejeter ") H_0 divides H_0 upright(" vraie")\)= upright(P)\(overline(X) > 0\,11 divides mu = 0\,1\)\,\
alpha_2 & = upright(P)\(upright("rejeter ") H_0 divides H_0 upright(" vraie")\)= upright(P)\(overline(X) > 0\,12 divides mu = 0\,1\).$

On sait que $overline(X) tilde.op cal(N)\(mu\,sigma^2\/n\)$. Sous $H_0$ : $overline(X) tilde.op cal(N)\(0\,1\,0\,02^2\/10\)$.

#columns((0.52fr, 0.42fr,), [#illustration(image("figures/figure-03.svg"), w: 83%, h: 175pt)], [$alpha_1 > alpha_2$. La règle 1 a le plus grand seuil (plus de risque d'erreur de type I).])
]

// PDF d’origine, p. 19
#course-page([])[
Si $mu = 0\,12$, alors $overline(X) tilde.op cal(N)\(0\,12\,0\,02^2\/10\)$.

#align(center)[#illustration(image("figures/figure-04.svg"), w: 83%, h: 175pt)]

$beta_1 & = upright(P)\(upright("ne pas rejeter ") H_0 divides H_0 upright(" fausse")\)= upright(P)\(overline(X) < 0\,11 divides mu = 0\,12\)\,\
beta_2 & = upright(P)\(upright("ne pas rejeter ") H_0 divides H_0 upright(" fausse")\)= upright(P)\(overline(X) < 0\,12 divides mu = 0\,12\).$

$beta_1 < beta_2 arrow.r.double 1 - beta_1 > 1 - beta_2$. Règle 1 plus puissante ($beta$ plus petit).
]

// PDF d’origine, p. 20
#course-page([Exemple 1 : Règle 1, rejet de $H_0$ si $overline(x) > 0\,11$])[
#align(center)[#illustration(image("figures/mercure.png"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Exemple 1 : Règle 1, rejet de $H_0$ si $overline(x) > 0\,11$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-20.png", width: 100%)], [
#strong[PDF d'origine, p.~20]

Pour $mu = 0\,12$, $beta = 0\,057$. On rejette $H_0$ quand $overline(x) > 0\,11$. $alpha = 0\,057$ et $1 - beta = 0\,943$.
])
]
]

// PDF d’origine, p. 21
#course-page([Exemple 1 : Règle 2, rejet de $H_0$ si $overline(x) > 0\,12$])[
#align(center)[#illustration(image("figures/mercure.png"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Exemple 1 : Règle 2, rejet de $H_0$ si $overline(x) > 0\,12$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-21.png", width: 100%)], [
#strong[PDF d'origine, p.~21]

Pour $mu = 0\,12$, $beta = 0\,5$. On rejette $H_0$ quand $overline(x) > 0\,12$. $alpha = 0\,0008$ (presque 0) et $1 - beta = 0\,5$.
])
]
]

// PDF d’origine, p. 22
#course-page([Exemple 1 : Calculs complets])[
Vous pourrez vérifier en exercice les valeurs des probabilités d'erreur suivantes :

#figure(
  align(center)[#table(
    columns: 3,
    align: (center,center,center,),
    table.header([], table.cell(align: center, colspan: 2)[#strong[Règle de décision]],),
    table.hline(),
    [#strong[Probabilité]], [Rejeter $H_0$ si $overline(x) > 0\,11$], [Rejeter $H_0$ si $overline(x) > 0\,12$],
    [$alpha$], [$0\,057$], [$0\,0008$],
    [$beta$ (pour $mu = 0\,12$)], [$0\,057$], [$0\,5$],
    [$1 - beta$ (pour $mu = 0\,12$)], [$0\,943$], [$0\,5$],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Exemple 1 : Calculs complets])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-22.png", width: 100%)], [
#strong[PDF d'origine, p.~22]

$alpha_1 = upright(P)\(Z >\(0\,11 - 0\,10\)\/\(0\,02\/sqrt(10)\)\)= upright(P)\(Z > 1\,58\)= 1 - 0\,9429 = 0\,057$.

$beta_1 = upright(P)\(Z <\(0\,11 - 0\,12\)\/\(0\,02\/sqrt(10)\)\)= upright(P)\(Z < - 1\,58\)= 0\,057$.

$alpha_2 = upright(P)\(Z > 3\,16\)= 1 - 0\,9992 = 0\,0008$, $beta_2 = upright(P)\(Z < 0\)= 0\,5$.
])
]
]

// PDF d’origine, p. 23
#course-page([5 cas étudiés])[
La règle de rejet de $H_0$ doit être basée sur la distribution échantillonnale de notre estimateur ($overline(X)$ ou $S^2$). Nous considérerons 5 situations pour les tests d'hypothèses à un échantillon (les mêmes que pour les intervalles de confiance (IC)) :

#figure(
  align(center)[#table(
    columns: 4,
    align: (center,center,center,left,),
    table.header([Cas], [Hyp. nulle], [Stat. de test], [Situation],),
    table.hline(),
    [1], [], [$Z_0$], [$X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$ avec $sigma^2$ connue],
    [2], [$H_0 : mu = mu_0$], [$T_0$], [$X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$ avec $sigma^2$ inconnue],
    [3], [], [$Z_0$], [$X_1\,dots.h\,X_n tilde.op$ loi inconnue, mais $n$ est grand],
    [4], [$H_0 : p = p_0$], [$Z_0$], [$X_1\,dots.h\,X_n tilde.op upright(B e r n o u l l i)\(p\)$, $n$ assez grand],
    [5], [$H_0 : sigma^2 = sigma_0^2$], [$U_0$], [$X_1\,dots.h\,X_n tilde.op cal(N)\(mu\,sigma^2\)$],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([5 cas étudiés])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-23.png", width: 100%)], [
#strong[PDF d'origine, p.~23]

Loi sous $H_0$ dans les cinq cas, dans l'ordre : $cal(N)\(0\,1\)$, $t_(n - 1)$, approximativement $cal(N)\(0\,1\)$, approximativement $cal(N)\(0\,1\)$ et $chi_(n - 1)^2$.
])
]
]

]
