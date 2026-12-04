#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 22–25
#if not notes [
#course-page([Résultats découlant des axiomes])[
Les résultats qui suivent sont des conséquences des 4 axiomes définissant une probabilité.

- #strong[Théorème 1.1 :] $"P"\(diameter\)= 0$ \ \[$cal(U)$ et $diameter$ sont mutuellement exclusifs, $cal(U) union diameter = cal(U)$ et $"P"\(cal(U)\)= 1$ \...\]
]
]
#if not notes [
#course-page([Résultats découlant des axiomes])[
Les résultats qui suivent sont des conséquences des 4 axiomes définissant une probabilité.

- #strong[Théorème 1.1 :] $"P"\(diameter\)= 0$ \ \[$cal(U)$ et $diameter$ sont mutuellement exclusifs, $cal(U) union diameter = cal(U)$ et $"P"\(cal(U)\)= 1$ \...\]

- #strong[Théorème 1.2 :] $"P"\(overline(A)\)= 1 - "P"\(A\)$ \ \[$A$ et $overline(A)$ sont mutuellement exclusifs et $cal(U) = A union overline(A)$ \...\]
]
]
#if not notes [
#course-page([Résultats découlant des axiomes])[
Les résultats qui suivent sont des conséquences des 4 axiomes définissant une probabilité.

- #strong[Théorème 1.1 :] $"P"\(diameter\)= 0$ \ \[$cal(U)$ et $diameter$ sont mutuellement exclusifs, $cal(U) union diameter = cal(U)$ et $"P"\(cal(U)\)= 1$ \...\]

- #strong[Théorème 1.2 :] $"P"\(overline(A)\)= 1 - "P"\(A\)$ \ \[$A$ et $overline(A)$ sont mutuellement exclusifs et $cal(U) = A union overline(A)$ \...\]

- #strong[Théorème 1.3 :] $"P"\(A union B\)= "P"\(A\)+ "P"\(B\)- "P"\(A inter B\)$
]
]
#course-page([Résultats découlant des axiomes])[
Les résultats qui suivent sont des conséquences des 4 axiomes définissant une probabilité.

- #strong[Théorème 1.1 :] $"P"\(diameter\)= 0$ \ \[$cal(U)$ et $diameter$ sont mutuellement exclusifs, $cal(U) union diameter = cal(U)$ et $"P"\(cal(U)\)= 1$ \...\]

- #strong[Théorème 1.2 :] $"P"\(overline(A)\)= 1 - "P"\(A\)$ \ \[$A$ et $overline(A)$ sont mutuellement exclusifs et $cal(U) = A union overline(A)$ \...\]

- #strong[Théorème 1.3 :] $"P"\(A union B\)= "P"\(A\)+ "P"\(B\)- "P"\(A inter B\)$

- #strong[Théorème 1.4 :] $ "P"\(A union B union C\)= & "P"\(A\)+ "P"\(B\)+ "P"\(C\)\
   & - "P"\(A inter B\)- "P"\(A inter C\)- "P"\(B inter C\)\
   & + "P"\(A inter B inter C\) $
]
#if notes [
#teacher-note([Résultats découlant des axiomes])[
#strong[PDF d'origine, p.~22 à 25]

Le diagramme du théorème 1.3 indique que $A inter B$ est compté deux fois. Si $A\,B$ sont mutuellement exclusifs : $"P"\(A union B\)= "P"\(A\)+ "P"\(B\)- "P"\(diameter\)= "P"\(A\)+ "P"\(B\)$ (axiome 3). Dans 1.4, $A inter B inter C$ est ajouté trois fois et enlevé trois fois : on le rajoute.
]
]

// PDF d’origine, p. 26–27
#if not notes [
#course-page([Résultats découlant des axiomes (suite)])[
- #strong[Théorème 1.5 :] Généralisation de 1.4 à $k$ événements :

  $ "P" #h(-1em) (union.big_(i = 1)^k A_i) = sum_(i = 1)^k "P"\(A_i\)- sum_(i = 1)^k sum_(j = i + 1)^k "P"\(A_i inter A_j\)+ dots.h.c +\(- 1\)^(k - 1)"P" #h(-1em) (inter.big_(i = 1)^k A_i) $
]
]
#course-page([Résultats découlant des axiomes (suite)])[
- #strong[Théorème 1.5 :] Généralisation de 1.4 à $k$ événements :

  $ "P" #h(-1em) (union.big_(i = 1)^k A_i) = sum_(i = 1)^k "P"\(A_i\)- sum_(i = 1)^k sum_(j = i + 1)^k "P"\(A_i inter A_j\)+ dots.h.c +\(- 1\)^(k - 1)"P" #h(-1em) (inter.big_(i = 1)^k A_i) $

- #strong[Théorème 1.6 :] Si $A subset B$, alors $"P"\(A\)lt.eq "P"\(B\)$. \ \[$B =\(overline(A) inter B\)union A$, et $\(overline(A) inter B\)$ et $A$ sont mutuellement exclusifs \...\]
]
#if notes [
#teacher-note([Résultats découlant des axiomes (suite)])[
#strong[PDF d'origine, p.~26 et 27]

$A$ est dessiné à l'intérieur de $B$. $"P"\(B\)= "P"\(overline(A) inter B\)+ "P"\(A\)gt.eq "P"\(A\)$ car $"P"\(overline(A) inter B\)gt.eq 0$.
]
]

// PDF d’origine, p. 28
#course-page([])[
#strong[QUIZ!]

Vous achetez un nouveau téléphone. \ Définissons les événements suivants : \ $A$ : La carte SIM est défectueuse. \ $B$ : La batterie a une autonomie insuffisante.

Chez ce fournisseur, $"P"\(A\)= 0\,05$, $"P"\(B\)= 0\,20$ et $"P"\(A union B\)= 0\,23$.

+ Quelle est la probabilité que votre batterie dure suffisamment longtemps?

+ Quelle est la probabilité que les deux problèmes soient présents sur le téléphone que vous avez acheté?
]
#if notes [
#teacher-note([Page 28])[
#strong[PDF d'origine, p.~28]

a) $"P"\(overline(B)\)= 1 - "P"\(B\)= 1 - 0\,2 = 0\,8 = 80 %$. b) $"P"\(A inter B\)= "P"\(A\)+ "P"\(B\)- "P"\(A union B\)= 0\,05 + 0\,2 - 0\,23 = 0\,02$ (théorème 1.3).
]
]

// PDF d’origine, p. 29
#course-page([Exemple 2 suite])[
Dans l'exemple précédent, quelle est la probabilité qu'aucun des deux problèmes n'affecte votre téléphone?

\(Indice : Tracez le diagramme de Venn de ces ensembles en inscrivant les probabilités dans les régions représentées.)

Rappel : $"P"\(A\)= 0\,05$, $"P"\(B\)= 0\,20$ et $"P"\(A union B\)= 0\,23$.
]
#if notes [
#teacher-note([Exemple 2 suite])[
#strong[PDF d'origine, p.~29]

Aucun des deux : $overline(A) inter overline(B) = overline(A union B)$ (De Morgan). $"P"\(overline(A union B)\)= 1 - "P"\(A union B\)= 1 - 0\,23 = 0\,77$. Régions du diagramme : $A$ seul $0\,03$\; $A inter B$ $0\,02$\; $B$ seul $0\,18$\; extérieur $0\,77$.
]
]

// PDF d’origine, p. 30
#course-page([Exemple 3])[
À l'Université ABC,

- 55% des étudiants portent des lunettes,

- 70% des étudiants possèdent un portable,

- 75% des étudiants sont satisfaits de leurs études.

Si on choisit un étudiant au hasard dans cette université, pouvez-vous déterminer la probabilité qu'il s'agisse...

+ d'un étudiant qui ne porte pas de lunettes?

+ d'un étudiant avec lunettes, satisfait de ses études?
]
#if notes [
#teacher-note([Exemple 3])[
#strong[PDF d'origine, p.~30]

$L$ : lunettes; $O$ : portable; $S$ : satisfait. $"P"\(L\)= 0\,55$, $"P"\(O\)= 0\,70$, $"P"\(S\)= 0\,75$. (i) $"P"\(overline(L)\)= 1 - "P"\(L\)= 0\,45$. (ii) Manque d'information : on ne connaît pas $"P"\(L inter S\)$.
]
]

// PDF d’origine, p. 31
#course-page([Exemple 3 (suite)])[
On vous informe également qu'à l'Université ABC,

- 35% des étudiants portent des lunettes et possèdent un portable,

- 30% portent des lunettes, sont satisfaits de leurs études et possèdent un portable,

- 5% portent des lunettes, sont insatisfaits de leurs études et n'ont pas de portable,

Pouvez-vous maintenant déterminer la probabilité qu'un étudiant choisi au hasard soit...

#block[
#set enum(numbering: "1.", start: 3)
+ un étudiant avec lunettes, satisfait de ses études?

+ sans lunettes et satisfait de ses études?

+ sans lunettes et satisfait de ses études et possédant un portable?

+ une personne satisfaite ou ayant des lunettes?
]
]
#if notes [
#teacher-note([Exemple 3 (suite)])[
#strong[PDF d'origine, p.~31]

$"P"\(L inter O\)= 0\,35$, $"P"\(L inter O inter S\)= 0\,30$, $"P"\(L inter overline(O) inter overline(S)\)= 0\,05$. (iii) $"P"\(L inter S\)= 0\,30 + 0\,15 = 0\,45$. (iv) $"P"\(overline(L) inter S\)= 0\,75 - 0\,45 = 0\,30$. (v) Manque d'information. (vi) $"P"\(L union S\)= 0\,55 + 0\,75 - 0\,45 = 0\,85$. Voir le diagramme à la diapositive suivante.
]
]

// PDF d’origine, p. 32
#course-page([Exemple 3 : piste de solution])[
Remplir toutes les zones mutuellement exclusives d'un diagramme de Venn.

$L =$«l'étudiant porte des lunettes», $O =$«l'étudiant possède un portable» et $S =$«l'étudiant est satisfait de ses études».

Rappel des données : $"P"\(L\)= 0\,55$\; $"P"\(O\)= 0\,70$\; $"P"\(S\)= 0\,75$\; $"P"\(L inter O\)= 0\,35$\; $"P"\(L inter O inter S\)= 0\,30$\; $"P"\(L inter overline(O) inter overline(S)\)= 0\,05$.

#align(center)[#illustration(image("figures/figure-02.svg"), w: 83%, h: 175pt)]
]
#if notes [
#teacher-note([Exemple 3 : piste de solution])[
#strong[PDF d'origine, p.~32]

Régions : $L inter O inter overline(S) : 0\,05$\; $L inter overline(O) inter S : 0\,15$\; $L inter overline(O) inter overline(S) : 0\,05$\; $L inter O inter S : 0\,30$\; $overline(L) inter O inter S : x$\; $overline(L) inter O inter overline(S) : 0\,35 - x$\; $overline(L) inter overline(O) inter S : 0\,30 - x$\; extérieur : $x - 0\,20$. On sait seulement que $0\,20 lt.eq x lt.eq 0\,30$\; (v) manque d'information. Calculs manuscrits : $0\,35 - 0\,30 = 0\,05$ et $0\,55 - 0\,35 - 0\,05 = 0\,15$.
]
]

// PDF d’origine, p. 33
#course-page([Exemple 3 : des infos partielles])[
#block[
#set enum(numbering: "1.", start: 7)
+ Si on vous disait que l'étudiant pigé est satisfait de ses études, pourriez-vous déterminer la probabilité qu'il porte des lunettes?

+ Sauriez-vous déduire de vos informations la probabilité qu'un étudiant avec lunettes choisi au hasard possède un portable?
]

Pour faire ces calculs, vous devez utiliser une information partielle, qui réduit l'espace échantillonnal. Vous calculerez des #emph[probabilités conditionnelles]\...
]
#if notes [
#teacher-note([Exemple 3 : des infos partielles])[
#strong[PDF d'origine, p.~33]

\(vii) Oui : $"P"\(L divides S\)= "P"\(L inter S\)\/"P"\(S\)= 0\,45\/0\,75 = 0\,6$. (viii) Oui : $"P"\(O divides L\)= "P"\(O inter L\)\/"P"\(L\)= 0\,35\/0\,55 tilde.eq 0\,636$.
]
]

// PDF d’origine, p. 34
#divider[Probabilités conditionnelles]

// PDF d’origine, p. 35
#course-page([])[
#strong[Probabilité conditionnelle]

Soient $A$ et $B$ deux événements dans $cal(U)$ avec $"P"\(B\)> 0$. Alors la probabilité conditionnelle de $A$ sachant que $B$ s'est réalisé est $ "P"\(A divides B\)= frac("P"\(A inter B\), "P"\(B\)) . $
]
#if notes [
#teacher-note([Page 35])[
#strong[PDF d'origine, p.~35]

Diagramme manuscrit : $A$ seul $0\,1$\; $A inter B$ $0\,2$\; $B$ seul $0\,3$\; extérieur $0\,4$. Donc $"P"\(A\)= 0\,3$, $"P"\(B\)= 0\,5$, $"P"\(A inter B\)= 0\,2$ et $"P"\(A divides B\)= 0\,2\/0\,5 = 0\,4 eq.not "P"\(A\)= 0\,3$. On réduit l'univers $cal(U)$ à $B$.
]
]

// PDF d’origine, p. 36
#course-page([Propriétés])[
Une probabilité conditionnelle a toutes les propriétés d'une probabilité :

+ $0 lt.eq "P"\(A divides B\)lt.eq 1$

+ $"P"\(cal(U) divides B\)= "P"\(B divides B\)= 1$

+ Soit $A_1\,dots.h\,A_k$ une suite d'événements mutuellement exclusifs. Alors $ "P" #h(-1em) (union.big_(i = 1)^k A_i thin mid(bar.v) thin B) = sum_(i = 1)^k "P"\(A_i divides B\). $

+ La propriété 3 demeure vraie quand $k arrow.r oo$.
]
#if notes [
#teacher-note([Propriétés])[
#strong[PDF d'origine, p.~36]

$B$ devient le nouvel univers. « mutuellement exclusifs » est surligné.
]
]

// PDF d’origine, p. 37
#course-page([Règle de multiplication])[
On peut utiliser la définition de probabilité conditionnelle pour déduire la valeur de $"P"\(A inter B\)$ : $ "P"\(A divides B\)= frac("P"\(A inter B\), "P"\(B\)) quad arrow.l.r.double quad "P"\(A inter B\)= "P"\(A divides B\)"P"\(B\). $ On appelle parfois cette formule «règle de multiplication».
]
#if notes [
#teacher-note([Règle de multiplication])[
#strong[PDF d'origine, p.~37]

En échangeant $A$ et $B$ : $"P"\(B divides A\)= "P"\(B inter A\)\/"P"\(A\)= "P"\(A inter B\)\/"P"\(A\)$. Donc $"P"\(A inter B\)= "P"\(B divides A\)"P"\(A\)$ et $"P"\(A divides B\)"P"\(B\)= "P"\(B divides A\)"P"\(A\)$.
]
]

// PDF d’origine, p. 38
#course-page([Exemple 4])[
- 70% des pièces électroniques que vous utilisez viennent de l'usine A et les autres pièces viennent de l'usine B.

- 25% de toutes les pièces sont défectueuses.

- 10% de toutes les pièces viennent de l'usine A et sont défectueuses.

+ On vous donne une pièce qui vient de l'usine A. Quelle est la probabilité qu'elle soit défectueuse?

+ On vous donne une pièce défectueuse. Quelle est la probabilité qu'elle provienne de l'usine B?
]
#if notes [
#teacher-note([Exemple 4])[
#strong[PDF d'origine, p.~38]

$"P"\(A\)= 0\,7$, $"P"\(B\)= 1 - 0\,7 = 0\,3$, $D$ : défectueuse. $"P"\(D\)= 0\,25$, $"P"\(A inter D\)= 0\,1$. a) $"P"\(D divides A\)= 0\,1\/0\,7 = 1\/7 tilde.eq 0\,143$. b) $"P"\(B divides D\)= 0\,15\/0\,25 = 0\,6$ (Venn : page suivante).
]
]

// PDF d’origine, p. 39
#course-page([Exemple 4 b) : diagramme de Venn])[
#columns((0.48fr, 0.50fr,), [#illustration(image("figures/figure-03.svg"), w: 83%, h: 175pt)], [$ "P"\(B inter D\) & = "P"\(D\)- "P"\(A inter D\)\
 & = 0\,25 - 0\,1 = 0\,15 $ $ "P"\(B divides D\) & = frac("P"\(B inter D\), "P"\(D\))\
 & = frac(0\,15, 0\,25) = 3 / 5 = 0\,6 $])

Vérif. : $"P"\(A\)= 0\,6 + 0\,1 = 0\,7$ et $"P"\(B\)= 0\,15 + 0\,15 = 0\,3$.
]
#if notes [
#teacher-note([Exemple 4 b) : diagramme de Venn])[
#strong[PDF d'origine, p.~39]

Page manuscrite transcrite en texte, mathématiques et TikZ.
]
]

// PDF d’origine, p. 40
#course-page([])[
#strong[QUIZ!]

Supposons $"P"\(B\)> 0$.

- Que vaut $"P"\(A divides B\)$ si $B subset A$?

- Que vaut $"P"\(A divides B\)$ si $A subset B$?

- Que vaut $"P"\(A divides B\)$ si $A$ et $B$ sont mutuellement exclusifs?
]
#if notes [
#teacher-note([Page 40])[
#strong[PDF d'origine, p.~40]

Si $B subset A$, $"P"\(A divides B\)= "P"\(B\)\/"P"\(B\)= 1$. Si $A subset B$, $"P"\(A divides B\)= "P"\(A\)\/"P"\(B\)med\(gt.eq "P"\(A\)\)$. Si $A\,B$ sont mutuellement exclusifs, $"P"\(A divides B\)= "P"\(diameter\)\/"P"\(B\)= 0$. Trois dessins illustrent ces cas.
]
]

]
