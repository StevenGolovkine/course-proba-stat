#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 41
#course-page([Indépendance de deux événements])[
Je roule un dé, puis je lance une pièce de monnaie. \ Soit les événements \ $A =$«le dé indique 6», et \ $B =$«la pièce indique face».

Le fait que $A$ se réalise ou non n'a aucun impact sur la probabilité d'obtenir pile ou face!

On dira alors que $A$ et $B$ sont indépendants. Voyons une définition plus mathématique de l'indépendance d'événements.
]
#if notes [
#teacher-note([Indépendance de deux événements])[
#strong[PDF d'origine, p.~41]

$"P"\(A\)= 1\/6$, $"P"\(B\)= 1\/2$, $"P"\(A inter B\)= 1\/12 = "P"\(A\)"P"\(B\)$ (12 résultats équiprobables).
]
]

// PDF d’origine, p. 42
#course-page([Indépendance de deux événements])[
#strong[Indépendance de deux événements]

Soient $A$ et $B$ deux événements de $cal(U)$. On dit que $A$ et $B$ sont indépendants, noté $A perp B$, si et seulement si $ "P"\(A inter B\)= "P"\(A\)"P"\(B\). $

#strong[Impact sur les probabilités conditionnelles]

Supposons que $"P"\(B\)> 0$, de sorte que $"P"\(A divides B\)$ est bien définie. \ Si $A$ et $B$ sont indépendants, alors $ "P"\(A divides B\)= "P"\(A\) $ À l'inverse, si cette condition est remplie, alors $A$ et $B$ sont indépendants.
]
#if notes [
#teacher-note([Indépendance de deux événements])[
#strong[PDF d'origine, p.~42]

Ex. : $"P"\(A\)= "P"\(B\)= 0\,9$, $"P"\(A inter B\)= 0\,81 arrow.r.double A perp B$. $"P"\(A divides B\)= "P"\(A inter B\)\/"P"\(B\)= "P"\(A\)"P"\(B\)\/"P"\(B\)= "P"\(A\)$. Ex. dé/pièce : $"P"\(A divides B\)= 1\/6 = "P"\(A\)arrow.r.double A perp B$.
]
]

// PDF d’origine, p. 43
#course-page([Questions])[
+ Des événements mutuellement exclusifs sont-ils indépendants en général?

+ Si $A subset B$, a-t-on que $A$ et $B$ sont indépendants, en général?
]
#if notes [
#teacher-note([Questions])[
#strong[PDF d'origine, p.~43]

Restriction manuscrite : $0 < "P"\(A\)< 1$ et $0 < "P"\(B\)< 1$. 1. Non! $"P"\(A divides B\)= "P"\(A inter B\)\/"P"\(B\)= 0\/"P"\(B\)= 0 eq.not "P"\(A\)$. Savoir que $B$ s'est réalisé rend $A$ impossible. 2. Non! $"P"\(A divides B\)= "P"\(A\)\/"P"\(B\)eq.not "P"\(A\)$ car $"P"\(B\)< 1$. Les diagrammes montrent la disjonction et l'inclusion.
]
]

// PDF d’origine, p. 44
#course-page([Généralisation à $k$ événements])[
#strong[Définition.] On dit de $k$ événements qu'ils sont mutuellement indépendants si, et seulement si, les probabilités de toutes les intersections de $2\,3\,dots.h\,k$ d'entre eux sont égales aux produits de leurs probabilités respectives.

Par exemple, $A\,B\,C$ sont indépendants si et seulement si $ "P"\(A inter B\) & = "P"\(A\)"P"\(B\) &  & upright("ET")\
"P"\(A inter C\) & = "P"\(A\)"P"\(C\) &  & upright("ET")\
"P"\(B inter C\) & = "P"\(B\)"P"\(C\) &  & upright("ET")\
"P"\(A inter B inter C\) & = "P"\(A\)"P"\(B\)"P"\(C\). $
]
#if notes [
#teacher-note([Généralisation à $k$ événements])[
#strong[PDF d'origine, p.~44]

Les 4 conditions sont nécessaires. L'indépendance deux à deux ne suffit pas (ex. 6). « toutes » est surligné.
]
]

// PDF d’origine, p. 45
#course-page([Exemple 5])[
$A$ et $B$ sont-ils indépendants?

#align(center)[#illustration(image("figures/figure-04.svg"), w: 83%, h: 175pt)]
]
#if notes [
#teacher-note([Exemple 5])[
#strong[PDF d'origine, p.~45]

Si $A perp B$, $"P"\(A inter B\)= "P"\(A\)"P"\(B\)$. $"P"\(A inter B\)= 0\,21$\; $"P"\(A\)= 0\,09 + 0\,21 = 0\,3$\; $"P"\(B\)= 0\,21 + 0\,49 = 0\,7$. $"P"\(A\)"P"\(B\)= 0\,3 times 0\,7 = 0\,21 = "P"\(A inter B\)$. Donc oui, $A perp B$. Les cercles et l'intersection sont surlignés.
]
]

// PDF d’origine, p. 46
#course-page([Exemple 6])[
Il est possible que $A perp B$, $A perp C$ et $B perp C$, mais que $A\,B\,C$ ne soient pas indépendants. Par exemple

#align(center)[#illustration(image("figures/figure-05.svg"), w: 83%, h: 175pt)]
]
#if notes [
#teacher-note([Exemple 6])[
#strong[PDF d'origine, p.~46]

$"P"\(A\)= 0\,25 + 0\,25 = 0\,5$\; $"P"\(B\)= "P"\(C\)= 0\,5$. $"P"\(A inter B\)= 0\,25 = "P"\(A\)"P"\(B\)$\; $"P"\(A inter C\)= 0\,25 = "P"\(A\)"P"\(C\)$\; $"P"\(B inter C\)= 0\,25 = "P"\(B\)"P"\(C\)$. Mais $"P"\(A inter B inter C\)= 0\,25 eq.not "P"\(A\)"P"\(B\)"P"\(C\)= 0\,125$. Pas mutuellement indépendants.
]
]

// PDF d’origine, p. 47
#course-page([Partitionner l'espace échantillonnal])[
Plusieurs problèmes de calcul de probabilités deviennent plus simples si on les divise en plusieurs morceaux.

#strong[Partition de l'espace échantillonnal]

On dit que $B_1\,B_2\,dots.h\,B_k$ forment une partition de $cal(U)$ si et seulement si

+ ils sont mutuellement exclusifs, i.e., $B_i inter B_j = diameter\,med forall i eq.not j$

  et

+ leur union est $cal(U)$ : $B_1 union B_2 union dots.h union B_k = cal(U)$.
]
#if notes [
#teacher-note([Partitionner l'espace échantillonnal])[
#strong[PDF d'origine, p.~47]

Chaque résultat est dans un et un seul $B_i$.
]
]

// PDF d’origine, p. 48
#course-page([Exemple d'une partition de $cal(U)$])[
#align(center)[#illustration(image("figures/figure-06.svg"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Exemple d'une partition de $cal(U)$])[
#strong[PDF d'origine, p.~48]

5 morceaux disjoints; union égale à $cal(U)$.
]
]

// PDF d’origine, p. 49
#course-page([Utilité de partitionner $cal(U)$])[
#strong[Lemme]

Si $B_1\,dots.h\,B_k$ forment une partition de $cal(U)$ et $A$ est un événement dans $cal(U)$, alors $ A =\(A inter B_1\)union\(A inter B_2\)union dots.h.c union\(A inter B_k\). $ Puisque $\(A inter B_i\)inter\(A inter B_j\)= diameter\,med forall i eq.not j$, on a que $ "P"\(A\)= "P"\(A inter B_1\)+ "P"\(A inter B_2\)+ dots.h.c + "P"\(A inter B_k\) $ $ "P"\(A\)= sum_(i = 1)^k "P"\(A inter B_i\). $
]
#if notes [
#teacher-note([Utilité de partitionner $cal(U)$])[
#strong[PDF d'origine, p.~49]

La somme est surlignée. Exemple : diapositive suivante.
]
]

// PDF d’origine, p. 50
#course-page([Exemple d'une partition de $cal(U)$ (suite)])[
#align(center)[#illustration(image("figures/figure-07.svg"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Exemple d'une partition de $cal(U)$ (suite)])[
#strong[PDF d'origine, p.~50]

$A inter B_1 = A inter B_5 = diameter$ : probabilités nulles. $A =\(A inter B_2\)union\(A inter B_3\)union\(A inter B_4\)$. $"P"\(A\)= "P"\(A inter B_2\)+ "P"\(A inter B_3\)+ "P"\(A inter B_4\)$. Les trois parties sont coloriées.
]
]

// PDF d’origine, p. 51
#course-page([Cas d'une partition en 2 : $B$ et $overline(B)$])[
#columns((0.45fr, 0.53fr,), [#illustration(image("figures/figure-08.svg"), w: 83%, h: 175pt)], [$ A =\(A inter B\)union\(A inter overline(B)\) $ $ "P"\(A\) & = "P"\(A inter B\)+ "P"\(A inter overline(B)\)\
 & = "P"\(B\)"P"\(A divides B\)+ "P"\(overline(B)\)"P"\(A divides overline(B)\) $ Règle de multiplication \ Loi des probabilités totales (diapo suivante)])
]
#if notes [
#teacher-note([Cas d'une partition en 2 : $B$ et $overline(B)$])[
#strong[PDF d'origine, p.~51]

Page manuscrite transcrite en texte, mathématiques et TikZ.
]
]

// PDF d’origine, p. 52
#course-page([Conditionner sur une partition pour trouver $"P"\(A\)$])[
#strong[Théorème. Loi des probabilités totales] \ Soit $A$ un événement dans $cal(U)$ et $B_1\,dots.h\,B_k$ une partition de $cal(U)$. Alors $ "P"\(A\) & = "P"\(A inter B_1\)+ dots.h + "P"\(A inter B_k\)\
 & = "P"\(B_1\)"P"\(A divides B_1\)+ dots.h + "P"\(B_k\)"P"\(A divides B_k\)\
 & = sum_(i = 1)^k "P"\(B_i\)"P"\(A divides B_i\) $

#underline[Cas particulier] : Comme $B$ et $overline(B)$ forment une partition de $cal(U)$, on a $ "P"\(A\)= "P"\(A divides B\)"P"\(B\)+ "P"\(A divides overline(B)\)"P"\(overline(B)\). $
]
#if notes [
#teacher-note([Conditionner sur une partition pour trouver $"P"\(A\)$])[
#strong[PDF d'origine, p.~52]

Les produits viennent de la règle de multiplication. Cas particulier : $"P"\(A inter B\)+ "P"\(A inter overline(B)\)$.
]
]

// PDF d’origine, p. 53
#course-page([Exemple 7])[
Je suis de bonne humeur 75% du temps. Quand je suis de bonne humeur, j'enseigne bien 90% du temps. Quand je ne suis pas de bonne humeur, j'enseigne bien 20% du temps.

+ Quelle est la probabilité que je ne sois pas de bonne humeur et que je n'enseigne pas bien?
]
#if notes [
#teacher-note([Exemple 7])[
#strong[PDF d'origine, p.~53]

$H$ : bonne humeur; $E$ : enseigne bien. $"P"\(H\)= 0\,75$, $"P"\(overline(H)\)= 0\,25$, $"P"\(E divides H\)= 0\,9$, $"P"\(E divides overline(H)\)= 0\,2$. On cherche $"P"\(overline(H) inter overline(E)\)$. Arbre : $"P"\(H inter E\)= 0\,75 times 0\,9 = 0\,675$\; $"P"\(H inter overline(E)\)= 0\,75 times 0\,1 = 0\,075$\; $"P"\(overline(H) inter E\)= 0\,25 times 0\,2 = 0\,05$\; $"P"\(overline(H) inter overline(E)\)= 0\,25 times 0\,8 = 0\,2$. $H\,overline(H)$ forment une partition de $cal(U)$.
]
]

// PDF d’origine, p. 54
#course-page([Exemple 7 (suite)])[
b) Quelle est la probabilité que j'enseigne bien?
]
#if notes [
#teacher-note([Exemple 7 (suite)])[
#strong[PDF d'origine, p.~54]

$"P"\(E\)= "P"\(E inter H\)+ "P"\(E inter overline(H)\)$ $= "P"\(H\)"P"\(E divides H\)+ "P"\(overline(H)\)"P"\(E divides overline(H)\)$ $= 0\,75 times 0\,9 + 0\,25 times 0\,2 = 0\,675 + 0\,05 = 0\,725$. Probabilités totales avec la partition $H\,overline(H)$. Un diagramme sépare $E$ en deux parties.
]
]

// PDF d’origine, p. 55
#course-page([Exemple 8])[
Dans un certain pays,

- 50% des viaducs sont faits en béton de type A,

- 30% des viaducs sont faits en béton de type B et

- 20% des viaducs sont faits avec des matériaux autres que le béton.

On sait aussi que

- 90% des viaducs faits de béton de type A vont résister sans travaux majeurs pendant plus de 10 ans,

- cette proportion est de 80% chez les viaducs faits de béton de type B

- et de 70% chez les viaducs faits avec des matériaux autres que le béton.
]
#if notes [
#teacher-note([Exemple 8])[
#strong[PDF d'origine, p.~55]

$A\,B\,C$ : matériaux, partition de $cal(U)$. $"P"\(A\)= 0\,5$, $"P"\(B\)= 0\,3$, $"P"\(C\)= 0\,2$. $R$ : résiste plus de 10 ans sans travaux majeurs. $"P"\(R divides A\)= 0\,9$, $"P"\(R divides B\)= 0\,8$, $"P"\(R divides C\)= 0\,7$.
]
]

// PDF d’origine, p. 56
#course-page([Exemple 8 (suite)])[
Tracez un diagramme en arbre et un diagramme de Venn qui schématise cette situation.
]
#if notes [
#teacher-note([Exemple 8 (suite)])[
#strong[PDF d'origine, p.~56]

Arbre : $A$ (0,5), puis $R$ (0,9), $overline(R)$ (0,1), donc 0,45 et 0,05. $B$ (0,3), puis $R$ (0,8), $overline(R)$ (0,2), donc 0,24 et 0,06. $C$ (0,2), puis $R$ (0,7), $overline(R)$ (0,3), donc 0,14 et 0,06. Le Venn a trois bandes $A\,B\,C$ traversées par $R$. Ex. : $"P"\(A inter R\)= 0\,5 times 0\,9 = 0\,45$.
]
]

// PDF d’origine, p. 57
#course-page([])[
Exemple 8 : Quelle est la probabilité qu'un viaduc pris au hasard dans ce pays résiste plus de 10 ans sans travaux majeurs?
]
#if notes [
#teacher-note([Page 57])[
#strong[PDF d'origine, p.~57]

$"P"\(R\)= "P"\(A inter R\)+ "P"\(B inter R\)+ "P"\(C inter R\)$ $= "P"\(A\)"P"\(R divides A\)+ "P"\(B\)"P"\(R divides B\)+ "P"\(C\)"P"\(R divides C\)$ $= 0\,5 times 0\,9 + 0\,3 times 0\,8 + 0\,2 times 0\,7$ $= 0\,45 + 0\,24 + 0\,14 = 0\,83$. Loi des probabilités totales : $A\,B\,C$ forment une partition.
]
]

// PDF d’origine, p. 58
#course-page([Quand l'information est donnée «à l'envers» \...])[
Pour plusieurs problèmes, on donne l'information sous la forme $"P"\(A divides B_i\)$, mais on nous demande de calculer $"P"\(B_i divides A\)$.

- Dans l'exemple de mon humeur (ex. 7), quelle est la probabilité que je sois de bonne humeur sachant que j'enseigne bien?

- Dans l'exemple des viaducs (ex. 8), si un viaduc a résisté moins de 10 ans sans travaux majeurs, quelle est la probabilité qu'il soit fait de béton de type B?
]
#if notes [
#teacher-note([Quand l'information est donnée «à l'envers» \...])[
#strong[PDF d'origine, p.~58]

On cherche $"P"\(H divides E\)$\; on connaît $"P"\(E divides H\)$ et $"P"\(E divides overline(H)\)$. On cherche $"P"\(B divides overline(R)\)$\; on connaît $"P"\(R divides A\)$, $"P"\(R divides B\)$, $"P"\(R divides C\)$.
]
]

// PDF d’origine, p. 59
#course-page([])[
#strong[Théorème. Théorème de Bayes] Soient $A$ un événement dans $cal(U)$ et $B_1\,dots.h\,B_k$, une partition de $cal(U)$. Alors $ "P"\(B_j divides A\)= frac("P"\(A divides B_j\)"P"\(B_j\), sum_(i = 1)^k "P"\(A divides B_i\)"P"\(B_i\))\,quad forall j = 1\,dots.h\,k . $

Il s'agit d'un des résultats les plus importants de la théorie des probabilités.
]
#if notes [
#teacher-note([Page 59])[
#strong[PDF d'origine, p.~59]

Numérateur : $"P"\(A inter B_j\)$. Dénominateur : $sum_i "P"\(A divides B_i\)"P"\(B_i\)= sum_i "P"\(A inter B_i\)= "P"\(A\)$ (probabilités totales). Donc $"P"\(B_j divides A\)= "P"\(A inter B_j\)\/"P"\(A\)$, la définition de $"P"\(B_j divides A\)$.
]
]

// PDF d’origine, p. 60
#course-page([Exemple 7 (suite)])[
Imaginons que j'enseigne bien aujourd'hui(!).

Quelle est la probabilité que je sois de bonne humeur, sachant cette information?
]
#if notes [
#teacher-note([Exemple 7 (suite)])[
#strong[PDF d'origine, p.~60]

$"P"\(H divides E\)= "P"\(H inter E\)\/"P"\(E\)$ $= "P"\(H\)"P"\(E divides H\)\/\["P"\(H\)"P"\(E divides H\)+ "P"\(overline(H)\)"P"\(E divides overline(H)\)\]$ $=\(0\,75 times 0\,9\)\/\(0\,75 times 0\,9 + 0\,25 times 0\,2\)$ $= 0\,675\/0\,725 = 27\/29 tilde.eq 0\,931$. Alors que $"P"\(H\)= 0\,75$, savoir que j'enseigne bien rend la bonne humeur plus probable.
]
]

]
