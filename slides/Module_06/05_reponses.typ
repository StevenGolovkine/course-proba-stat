#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 49
#divider[Réponses des exemples]

// PDF d’origine, p. 50
#course-page([Réponses des exemples (1/2)])[
- #strong[Exemple 1 (échantillon $8\,17\,2\,11$) :] échantillon ordonné $x_(\(1\)) = 2$, $x_(\(2\)) = 8$, $x_(\(3\)) = 11$, $x_(\(4\)) = 17$.

- #strong[Exemple 2 (échantillon $4\,3\,8\,9\,6$) :] $q_(0\,3) = 4$\; $q_(0\,65) = 7\,5$.

- #strong[Exemple 3 (11 observations) :] $Q_1 = 2\,5$, $Q_2 = 5$, $Q_3 = 14$ (d'où $upright(E I Q) = 11\,5$\; comme vu à la diapositive « Écart interquartile », $R = 16$ et $s approx 5\,9$).
]

// PDF d’origine, p. 51
#course-page([Réponses des exemples (2/2)])[
- #strong[Exemple 4 (concentrations de phosphates) : classes de largeur égale manquantes :] $\(4\,0\;6\,0\]$ : $n_j = 8$, $f_j = 0\,16$, $h_j = 0\,08$\; $\(6\,0\;7\,0\]$ : $f_j = 0\,16$, $h_j = 0\,16$\; $\(7\,0\;8\,0\]$ : $f_j = 0\,20$, $h_j = 0\,20$.

- #strong[Exercice (bornes théoriques sous la loi normale) :] avec $Q_1 = mu - 0\,6745 sigma$, $Q_3 = mu + 0\,6745 sigma$ et $upright(E I Q) approx 1\,349 sigma$, on obtient $b_(upright(i n f)) = mu - 2\,70 sigma$ et $b_(upright(s u p)) = mu + 2\,70 sigma$, d'où $upright(P)\(X < b_(upright(i n f)) upright(" ou ") X > b_(upright(s u p))\)approx 0\,007$ (0,7 %).

- #strong[Exercice (diagramme en boîte, retour à l'exemple 4) :] $Q_1 = 6\,8$, $Q_2 = 7\,8$, $Q_3 = 9\,4$, $upright(E I Q) = 2\,6$, $b_(upright(i n f)) = 2\,9$, $b_(upright(s u p)) = 13\,3$ : aucune donnée extrême, les moustaches vont jusqu'au minimum ($4\,0$) et au maximum ($12\,3$) de l'échantillon.
]

// PDF d’origine, p. 52
#divider[Réponses des quiz]

// PDF d’origine, p. 53
#course-page([Réponses des quiz])[
- #strong[Quiz : moyenne : Faux] --- retirer le maximum et le minimum change généralement la moyenne (sauf coïncidence).

- #strong[Quiz : comparaison de $mu$ et $tilde(mu)$ :] pour la loi uniforme illustrée (symétrique), $mu = tilde(mu)$\; pour la loi bêta illustrée (asymétrique à droite), $mu > tilde(mu)$.

- #strong[Quiz : médiane : Vrai] --- pour $n = 30$ (pair), retirer le maximum et le minimum ne change pas les deux valeurs centrales de l'échantillon ordonné, donc la médiane est inchangée.
]

// PDF d’origine, p. 54
#course-page([Bibliographie])[
Ce document est rédigé avec Beamer ainsi qu'une classe \.cls fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900.

Pour signaler une erreur dans ce document, veuillez écrire à l'adresse : #link("mailto:julien.miron@mat.ulaval.ca")[julien.miron\@mat.ulaval.ca].
]

]
