#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 47
#divider[Validation du modèle : Analyse des résidus]

// PDF d’origine, p. 48
#course-page([Validation du modèle : Analyse des résidus])[
La validité des conclusions de l'analyse statistique du modèle de régression dépend du respect des postulats (P1) à (P4).

/ P1: #block[
#strong[linéarité :] l'espérance de $Y_i$ est linéaire en $X_i$\;
]

/ P2: #block[
#strong[homoscédasticité :] $upright(V)\(E_i\)= upright(V)\(Y_i\)= sigma^2$ (ne dépend pas de $X_i$);
]

/ P3: #block[
#strong[indépendance :] $E_1\,dots.h\,E_n$ indépendants (idem pour $Y_i$);
]

/ P4: #block[
#strong[normalité :] $E_i tilde.op$ loi normale autour de la droite.
]

Comme ces postulats portent tous sur le comportement aléatoire des termes d'erreur $E_i$, nous les vérifierons à l'aide des résidus $ e_i = Y_i -\(hat(beta)_0 + hat(beta)_1 X_i\)= Y_i - hat(Y)_i . $
]
#if notes [
#teacher-note([Validation du modèle : Analyse des résidus])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-48.png", width: 100%)], [
#strong[PDF d'origine, p.~48]

P1 et P2 : tracer $e_i$ en fonction de $hat(Y)_i$. P3 : tracer $e_i$ en fonction de $i$. P4 : histogramme, graphique quantile-quantile, boîte. Le résidu $e_i$ estime l'erreur $E_i$.
])
]
]

// PDF d’origine, p. 49
#course-page([\(P1) Linéarité : Validation graphique])[
- #strong[Un graphique de dispersion des paires $\(x_i\,y_i\)$] : devrait montrer un nuage de points distribués de façon symétrique autour d'une ligne droite.

- #strong[Un graphique des paires $\(hat(Y)_i\,e_i\)$] : devrait montrer un nuage de points distribués symétriquement autour de l'axe des abscisses.
]
#if notes [
#teacher-note([\(P1) Linéarité : Validation graphique])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-49.png", width: 100%)], [
#strong[PDF d'origine, p.~49]

Un nuage de résidus en U ou en U inversé suggère que P1 n'est pas respecté. Une possibilité est de transformer $X$ et/ou $Y$ (par exemple $log Y$, $sqrt(Y)$ ou $X^2$).
])
]
]

// PDF d’origine, p. 50
#course-page([Exemples de nuages de points])[
#columns((1fr, 1fr), [#align(center)[#stack(dir: ttb, spacing: 2pt, align(center)[Linéarité raisonnable], illustration(image("figures/p50-1.jpeg"), w: 98%, h: 118pt))]], [#align(center)[#stack(dir: ttb, spacing: 2pt, align(center)[Linéarité raisonnable], illustration(image("figures/p50-2.jpeg"), w: 98%, h: 118pt))]])

#columns((1fr, 1fr), [#align(center)[#stack(dir: ttb, spacing: 2pt, align(center)[Linéarité déraisonnable], illustration(image("figures/p50-3.jpeg"), w: 98%, h: 118pt))]], [#align(center)[#stack(dir: ttb, spacing: 2pt, align(center)[Linéarité déraisonnable], illustration(image("figures/p50-4.jpeg"), w: 98%, h: 118pt))]])
]
#if notes [
#teacher-note([Exemples de nuages de points])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-50.png", width: 100%)], [
#strong[PDF d'origine, p.~50]

En haut, les nuages sont symétriques autour de la droite ou de zéro. En bas, les deux nuages présentent une courbure. L'annotation signale alors le non-respect de P1.
])
]
]

// PDF d’origine, p. 51
#course-page([\(P2) Homoscédasticité])[
- #strong[Un graphique des $e_i$ en fonction des $hat(Y)_i$] : devrait montrer que la variabilité des $e_i$ demeure constante pour toute valeur de $hat(Y)_i$.
]
#if notes [
#teacher-note([\(P2) Homoscédasticité])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-51.png", width: 100%)], [
#strong[PDF d'origine, p.~51]

Une variance non constante correspond à l'hétéroscédasticité. Dans un nuage en forme d'entonnoir qui s'ouvre vers la droite, la variance augmente avec $hat(Y)_i$.
])
]
]

// PDF d’origine, p. 52
#course-page([Exemples de nuages de points])[
#stack(dir: ttb, spacing: 2pt, align(center)[Homoscédasticité raisonnable], illustration(image("figures/p52-1.jpeg"), w: 97%, h: 118pt))

#columns((1fr, 1fr), [#align(center)[#stack(dir: ttb, spacing: 2pt, align(center)[Homoscédasticité déraisonnable], illustration(image("figures/p52-2.jpeg"), w: 98%, h: 118pt))]], [#align(center)[#stack(dir: ttb, spacing: 2pt, align(center)[Homoscédasticité déraisonnable], illustration(image("figures/p52-3.jpeg"), w: 98%, h: 118pt))]])
]
#if notes [
#teacher-note([Exemples de nuages de points])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-52.png", width: 100%)], [
#strong[PDF d'origine, p.~52]

En haut, la largeur est constante. En bas, les motifs en entonnoir et en losange indiquent une largeur variable. L'annotation propose de transformer $Y$, par exemple avec $log Y$.
])
]
]

// PDF d’origine, p. 53
#course-page([\(P3) Indépendance : Difficile à vérifier!])[
C'est la collecte des données qui en est garante. Il faut s'assurer qu'#strong[aucune variable à part $X_i$ n'ait pu avoir une influence sur les valeurs observées].

Exemple d'une mauvaise collecte :

- les observations 1, 2, 3, 4 sont prises par l'employé A qui a tendance à surestimer $Y$\;

- les observations 5, 6, 7 et 8 sont prises par l'employé B qui a tendance à sous-estimer $Y$\;

- Problème : les observations prises par un même employé seront corrélées.
]
#if notes [
#teacher-note([\(P3) Indépendance : Difficile à vérifier!])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-53.png", width: 100%)], [
#strong[PDF d'origine, p.~53]

Le croquis regroupe les résidus de A au-dessus de zéro et ceux de B en dessous. L'annotation conclut « $e_i$ corrélés : P3 non respecté ».
])
]
]

// PDF d’origine, p. 54
#course-page([Données chronologiques])[
Il peut aussi y avoir de la corrélation lorsque les observations sont prises de façon trop rapprochées dans le temps (ou l'espace).

Si les valeurs de $i = 1\,dots.h\,n$ correspondent à un ordre chronologique, le graphique des $e_i$ en fonction de $i$ pourrait révéler un problème de corrélation positive entre les résidus rapprochés (« effet de grappe »).

#figure(
  align(center)[#table(
    columns: 2,
    align: (center,center,),
    [Pas d'effet chronologique], [Effet de grappe],
    [#illustration(image("figures/p54-1.jpeg"), w: 70%, h: 125pt)], [#illustration(image("figures/p54-2.jpeg"), w: 70%, h: 125pt)],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Données chronologiques])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-54.png", width: 100%)], [
#strong[PDF d'origine, p.~54]

Dans le graphique de droite, les résidus voisins forment des groupes de même signe. Le manuscrit y voit un indice de violation de P3.
])
]
]

// PDF d’origine, p. 55
#course-page([\(P4) Normalité])[
- histogramme des résidus

- graphique quantile-quantile normal des résidus

- diagramme en boîte des résidus
]
#if notes [
#teacher-note([\(P4) Normalité])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-55.png", width: 100%)], [
#strong[PDF d'origine, p.~55]

Si P4 est respecté, les croquis montrent un histogramme en cloche symétrique, des points alignés sur la droite du graphique quantile-quantile et une boîte symétrique avec peu de valeurs extrêmes.
])
]
]

// PDF d’origine, p. 56
#course-page([Exemple 4 sur l'absorption d'oxygène])[
#columns((1fr, 1fr), [#align(center)[#illustration(image("figures/p56-2.png"), w: 98%, h: 114pt)]], [#align(center)[#illustration(image("figures/p56-1.png"), w: 98%, h: 114pt)]])

#columns((1fr, 1fr), [#align(center)[#illustration(image("figures/p56-3.jpeg"), w: 98%, h: 114pt)]], [#align(center)[#illustration(image("figures/p56-4.jpeg"), w: 98%, h: 114pt)]])
]
#if notes [
#teacher-note([Exemple 4 sur l'absorption d'oxygène])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-56.png", width: 100%)], [
#strong[PDF d'origine, p.~56]

Le graphique ne montre pas de courbe (P1) et la largeur est à peu près constante (P2). P4 est douteux. L'asymétrie à droite est associée aux sujets 4, 23 et 24, dont les résidus positifs sont grands. La boîte dessinée à la main illustre la queue à droite.
])
]
]

// PDF d’origine, p. 57
#divider[Réponses des exemples]

// PDF d’origine, p. 58
#course-page([Réponses des exemples])[
- #strong[Exemple 1 (estimation des paramètres)] : $hat(beta)_1 = S_(X Y)\/S_(X X) approx - 0\,0510$\; $hat(beta)_0 = overline(Y) - hat(beta)_1 overline(X) approx 90\,72$\; #strong[droite estimée] : $hat(Y) = 90\,72 - 0\,0510 X$.

- #strong[Exemple 2 (i)] : à $x_0 = 925$ s (15 min 25 s), #strong[prévision ponctuelle] $hat(Y)_0 approx 43\,52$\; #strong[IC à 95 % pour $upright(E)\(Y divides X = x_0\)$] : $\(41\,33 thin\;thin 45\,71\)$. #strong[\(ii)] : même prévision ponctuelle $hat(Y)_0 approx 43\,52$\; #strong[intervalle de prévision à 95 % pour une observation individuelle] : $\(35\,94 thin\;thin 51\,10\)$.

- #strong[Exemple 3] : $R^2 approx 0\,656$ (65,6 % de la variabilité de $Y$ expliquée par le modèle); $r approx - 0\,810$.

- #strong[Exemple 4] : les graphiques suggèrent que l'homoscédasticité (P2) semble raisonnable, mais la normalité (P4) est douteuse (résidus asymétriques, quelques valeurs extrêmes positives).
]

// PDF d’origine, p. 59
#divider[Réponses des quiz]

// PDF d’origine, p. 60
#course-page([Réponses des quiz])[
- #strong[Quiz (interprétation du modèle)] : différence prédite entre Jacques (10 s plus lent) et Marc : $10 hat(beta)_1 approx - 0\,51$ (le $upright(V O)_2 italic(m a x)$ prédit de Jacques est environ 0,51 unité plus bas); #strong[Faux] --- $X = 0$ est loin à l'extérieur du domaine observé (683 à 1045 s), il s'agit d'une extrapolation dangereuse (même si numériquement $hat(beta)_0 approx 90\,7$).
]

// PDF d’origine, p. 61
#course-page([Bibliographie])[
Ce document est rédigé avec Beamer ainsi qu'une classe \.cls fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900. Les graphiques proviennent de ces mêmes diapositives.

Pour signaler une erreur dans ce document, veuillez écrire à l'adresse : julien.miron\@mat.ulaval.ca.
]

]
