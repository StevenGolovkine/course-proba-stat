#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 1
#title-slide(extra: [Département de mathématiques et de statistique])
#if notes [
#teacher-note([Page 1])[
#strong[PDF d'origine, p.~1]

Page de titre.
]
]

// PDF d’origine, p. 2
#divider[Importance de la statistique]

// PDF d’origine, p. 3
#course-page([Importance de la statistique])[
#strong[Pourquoi un cours de statistique]

Conception ou analyse de systèmes ou phénomènes aléatoires, i.e. non déterministes.

Exemples :

- fiabilité d'une machine;

- quantité de pluie reçue dans un bassin versant;

- demande en électricité d'un grand complexe de serveurs;

- nombre de tomates produites par un plant.
]
#if notes [
#teacher-note([Importance de la statistique])[
#strong[PDF d'origine, p.~3]

L'expression « phénomènes aléatoires » est surlignée.
]
]

// PDF d’origine, p. 4–6
#if not notes [
#course-page([Probabilités vs. statistique?])[
#strong[Probabilités]

Outil mathématique formel servant à décrire et modéliser les comportements aléatoires.

On connaît les \"paramètres\" du phénomène et on tente de décrire ce qu'on attend du phénomène en question. Exemple : on lance un dé équilibré à 6 faces et on veut savoir la probabilité d'obtenir un «3».
]
]
#if not notes [
#course-page([Probabilités vs. statistique?])[
#strong[Probabilités]

Outil mathématique formel servant à décrire et modéliser les comportements aléatoires.

On connaît les \"paramètres\" du phénomène et on tente de décrire ce qu'on attend du phénomène en question. Exemple : on lance un dé équilibré à 6 faces et on veut savoir la probabilité d'obtenir un «3».

#strong[Statistique]

Étude quantitative des attributs d'une \"population\" à partir d'observations.

On ne connaît pas les \"paramètres\" du phénomène, c'est ce qu'on tente d'estimer. Exemple : on veut savoir si un dé est équilibré...
]
]
#course-page([Probabilités vs. statistique?])[
#strong[Probabilités]

Outil mathématique formel servant à décrire et modéliser les comportements aléatoires.

On connaît les \"paramètres\" du phénomène et on tente de décrire ce qu'on attend du phénomène en question. Exemple : on lance un dé équilibré à 6 faces et on veut savoir la probabilité d'obtenir un «3».

#strong[Statistique]

Étude quantitative des attributs d'une \"population\" à partir d'observations.

On ne connaît pas les \"paramètres\" du phénomène, c'est ce qu'on tente d'estimer. Exemple : on veut savoir si un dé est équilibré...

Une bonne compréhension des probabilités et de la statistique est indispensable à la prise de décision en présence d'incertitude.
]
#if notes [
#teacher-note([Probabilités vs. statistique?])[
#strong[PDF d'origine, p.~4 à 6]

$"P"\(upright("«3»")\)= 1\/6$. Probabilités : modèle $arrow.r$ données. Statistique : données $arrow.r$ modèle. Paramètres connus en probabilités, inconnus en statistique.
]
]

// PDF d’origine, p. 7
#divider[Expérience aléatoire]

// PDF d’origine, p. 8
#course-page([Expérience aléatoire])[
#strong[Expérience aléatoire $cal(E)$]

Expérience dont le résultat dépend du hasard, ne pouvant être prédit avec certitude.

#strong[Espace échantillonnal $cal(U)$]

Ensemble de tous les résultats possibles de l'expérience $cal(E)$.

- $cal(U)$ discret : Si $cal(U)$ est fini ou dénombrable \ (ex : la liste des entiers)

- $cal(U)$ continu : Si $cal(U)$ est non dénombrable \ (ex : un intervalle de valeurs sur la droite réelle)
]
#if notes [
#teacher-note([Expérience aléatoire])[
#strong[PDF d'origine, p.~8]

Autres notations : $Omega$ ou $S$. Dénombrable : on peut les énumérer. Non dénombrable : « sur un intervalle ». « discret », « continu », « dénombrable », « non dénombrable » sont surlignés.
]
]

// PDF d’origine, p. 9
#course-page([Expérience aléatoire])[
Quel est l'espace échantillonnal?

- $cal(E)_1$ : on lance un dé et on note le chiffre sur le dessus;

- $cal(E)_2$ : on pige une carte parmi les quatre rois d'un jeu standard;

- $cal(E)_3$ : on compte le nombre de véhicules traversant un pont durant une heure;

- $cal(E)_4$ : on mesure la quantité de pluie (en mm) reçue à une station météo au cours de l'automne.
]
#if notes [
#teacher-note([Expérience aléatoire])[
#strong[PDF d'origine, p.~9]

$cal(U)_1 = { 1\,2\,3\,4\,5\,6 }$ : discret (fini). $cal(U)_2 = { R suit.heart.stroked\,R suit.diamond.stroked\,R suit.club.filled\,R suit.spade.filled }$ : discret (fini). $cal(U)_3 = { 0\,1\,2\,dots.h }$ : discret (dénombrable). $cal(U)_4 =\[0\,+ oo\[$ : continu.
]
]

// PDF d’origine, p. 10
#course-page([Expérience aléatoire])[
#strong[Événement]

Sous-ensemble de l'espace échantillonnal $cal(U)$. On utilise une lettre majuscule pour l'identifier.

Retour aux expériences précédentes :

- $cal(E)_1$ : $A =$«Le dé indique un nombre pair»$= { 2\,4\,6 }$

- $cal(E)_2$ : $B =$«On pige un roi noir»$= { R suit.spade.filled\,R suit.club.filled }$

- $cal(E)_3$ : $C =$«Moins de 100 véhicules traversent le pont»$= { 0\,1\,2\,dots.h\,99 }$

- $cal(E)_4$ : $D =$«La station reçoit plus de 150 mm de pluie»$=\(150\,oo\)$
]
#if notes [
#teacher-note([Expérience aléatoire])[
#strong[PDF d'origine, p.~10]

Une lettre majuscule identifie un événement. $A subset cal(U)_1$ et $\(150\,oo\)=\]150\,+ oo\[$.
]
]

// PDF d’origine, p. 11
#course-page([Expérience aléatoire])[
#align(center)[#illustration(image("figures/figure-01.svg"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Expérience aléatoire])[
#strong[PDF d'origine, p.~11]

Complément : $overline(A) = A^c$. Inclusion : si $B$ se réalise, $A$ aussi. Intersection : $A$ ET $B$. Union : $A$ OU $B$ (inclusif), au moins un des deux se réalise. Les régions du complément, de l'intersection et de l'union sont hachurées.
]
]

// PDF d’origine, p. 12
#course-page([Expérience aléatoire])[
Autres éléments importants

- L'ensemble vide est l'ensemble qui ne contient aucun élément. Dénoté $diameter$

- $diameter$ est inclus dans tout ensemble $A$ \ $diameter subset A\,med forall A$

- Tout ensemble $A$ est inclus dans $cal(U)$ \ $A subset cal(U)\,med forall A$

- Deux ensembles $A$ et $B$ sont égaux si, et seulement si, $A$ est un sous-ensemble de $B$ et $B$ est un sous-ensemble de $A$. \ $A = B arrow.l.r.double A subset B upright(" et ") B subset A$

- $A subset B$ et $B subset C$ implique $A subset C$

- L'ordre des éléments dans un ensemble n'a pas d'importance \ $A = { 1\,2\,3\,4\,5\,6 }$ est le même ensemble que $A = { 6\,5\,4\,3\,2\,1 }$
]
#if notes [
#teacher-note([Expérience aléatoire])[
#strong[PDF d'origine, p.~12]

$diameter eq.not { 0 }$. « égaux » et « si, et seulement si » sont surlignés.
]
]

// PDF d’origine, p. 13
#course-page([Expérience aléatoire])[
#strong[Lois d'identités] $ A union diameter = A & A union cal(U) = cal(U)\
A inter diameter = diameter & A inter cal(U) = A $ #strong[Lois de De Morgan] $ overline(A union B) = overline(A) inter overline(B) #h(2em) overline(A inter B) = overline(A) union overline(B) $ #strong[Lois associatives] $ A union\(B union C\) & =\(A union B\)union C\
A inter\(B inter C\) & =\(A inter B\)inter C $ #strong[Lois distributives] $ A union\(B inter C\) & =\(A union B\)inter\(A union C\)\
A inter\(B union C\) & =\(A inter B\)union\(A inter C\) $
]
#if notes [
#teacher-note([Expérience aléatoire])[
#strong[PDF d'origine, p.~13]

De Morgan : $overline(A union B)$ signifie « ni $A$, ni $B$ »; $overline(A inter B)$ signifie « pas les deux ».
]
]

// PDF d’origine, p. 14–15
#if not notes [
#course-page([Expérience aléatoire])[
#strong[Événements mutuellement exclusifs]

Des événements sont mutuellement exclusifs si toutes leurs combinaisons possibles d'intersections sont vides, c'est-à-dire lorsqu'#strong[au plus un] de ces événements peut se produire à la fois.
]
]
#course-page([Expérience aléatoire])[
#strong[Événements mutuellement exclusifs]

Des événements sont mutuellement exclusifs si toutes leurs combinaisons possibles d'intersections sont vides, c'est-à-dire lorsqu'#strong[au plus un] de ces événements peut se produire à la fois.

En d'autres termes, $A$, $B$ et $C$ sont mutuellement exclusifs, si

- $A inter B = diameter$

- $A inter C = diameter$

- $B inter C = diameter$

- $A inter B inter C = diameter$
]
#if notes [
#teacher-note([Expérience aléatoire])[
#strong[PDF d'origine, p.~14 et 15]

$A inter B = diameter$ : « jamais en même temps ». Un dessin de trois ensembles montre $A inter B inter C = diameter$ mais $A inter B eq.not diameter$ : ils ne sont donc pas mutuellement exclusifs.
]
]

// PDF d’origine, p. 16
#course-page([])[
#strong[QUIZ!]

Les événements suivants sont-ils mutuellement exclusifs?

- $cal(E)_1$ : Lancer d'un dé. \ Soient $A =$«obtenir un nombre pair», $B = { 5 }$ et $C = { 1 }$.

- $cal(E)_4$ : Mesurer la quantité de pluie. \ $A =$«La station reçoit plus de 150 mm», \ $B =$«La station reçoit moins de 175 mm» et \ $C =$«La station reçoit entre 200 et 300 mm».
]
#if notes [
#teacher-note([Page 16])[
#strong[PDF d'origine, p.~16]

Dé : $A = { 2\,4\,6 }$\; oui car $A inter B = A inter C = B inter C = A inter B inter C = diameter$. Pluie : non, car $A inter B =\]150\,175\[eq.not diameter$. Aussi $A inter C = C eq.not diameter$\; seul $B inter C = diameter$.
]
]

// PDF d’origine, p. 17
#divider[Probabilités]

// PDF d’origine, p. 18
#course-page([])[
#strong[Définition.] Soit une expérience aléatoire $cal(E)$ et son espace échantillonnal $cal(U)$. Si un événement $A$ est défini dans $cal(U)$, alors la probabilité de $A$, notée $"P"\(A\)$, est un nombre réel respectant les axiomes suivants :

+ $0 lt.eq "P"\(A\)lt.eq 1$

+ $"P"\(cal(U)\)= 1$

+ Pour toute suite d'événements mutuellement exclusifs $A_1\,A_2\,dots.h\,A_k$ définis dans $cal(U)$, on a $ "P"\(A_1 union A_2 union dots.h.c union A_k\)= "P"\(A_1\)+ "P"\(A_2\)+ dots.h.c + "P"\(A_k\) $

+ L'axiome 3 reste vrai quand $k arrow.r oo$ : $"P" #h(-1em) (union.big_(i = 1)^oo A_i) = sum_(i = 1)^oo "P"\(A_i\)$.
]
#if notes [
#teacher-note([Page 18])[
#strong[PDF d'origine, p.~18]

Deux événements disjoints $A_1\,A_2$ illustrent $"P"\(A_1 union A_2\)= "P"\(A_1\)+ "P"\(A_2\)$. $0 lt.eq "P"\(A\)lt.eq 1$ et $"P"\(cal(U)\)= 1$ sont surlignés.
]
]

// PDF d’origine, p. 19–21
#if not notes [
#course-page([Spécification des probabilités])[
Comment peut-on déterminer des probabilités?

- estimations basées sur des observations
]
]
#if not notes [
#course-page([Spécification des probabilités])[
Comment peut-on déterminer des probabilités?

- estimations basées sur des observations

- analyse des conditions expérimentales
]
]
#course-page([Spécification des probabilités])[
Comment peut-on déterminer des probabilités?

- estimations basées sur des observations

- analyse des conditions expérimentales

- modèles probabilistes et/ou hypothèses
]
#if notes [
#teacher-note([Spécification des probabilités])[
#strong[PDF d'origine, p.~19 à 21]

Un grand trait manuscrit bleu traverse ces pages. Il est conservé dans le PDF de référence, sans interprétation ajoutée.
]
]

]
