#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 64
#divider[Réponses des exemples]

// PDF d’origine, p. 65
#course-page([Réponses des exemples (1/3)])[
- #strong[Exemple (loi uniforme, puissance du processeur) :] $upright(P)\(X > 1\,8\)= frac(2 - 1\,8, 2 - 1\,5) = 0\,4$\; $upright(E)\(X\)= 1\,75$.

- #strong[Exemple (loi exponentielle, bateaux) :] $upright(P)\(X > 6\)= e^(- 2) approx 0\,1353$\; \ $upright(P)\(upright("4 bateaux en 15 h")\)= upright(P)\(upright(P o i s s o n)\(5\)= 4\)= e^(- 5) 5^4\/4 ! approx 0\,1755$.

- #strong[Exemple (loi exponentielle, ampoule) :] #strong[par l'absence de mémoire], \ $upright(P)\(upright("survie") gt.eq 1000 med upright("h de plus")\)= upright(P)\(X > 1000\)= e^(- 1) approx 0\,3679$.

- #strong[Exemple (loi Gamma, hacker) :] $X tilde.op upright(G a m m a)\(3\,1\/15\)$\; $upright(E)\(X\)= 45$ #strong[minutes]\; $upright(V)\(X\)= 675$ #strong[minutes]$""^2$.

- #strong[Exemple (suite) (loi Gamma, hacker en 20 minutes) : nombre de mots de passe craqués] $tilde.op upright(P o i s s o n)\(4\/3\)$\; $upright(P)\(= 2\)= e^(- 4\/3)\(4\/3\)^2\/2 ! approx 0\,2343$.
]

// PDF d’origine, p. 66
#course-page([Réponses des exemples (2/3)])[
- #strong[Exemple 1 (Weibull, panneaux de verre) :] $upright(P)\(upright("dure") < 5 med upright("ans")\)= F\(5\)= 1 - e^(- 0\,0625) approx 0\,0606$.

- #strong[Exemple 1 (suite) (coût de la garantie) :] #strong[coût total espéré] $= 500 times 1000\$times 0\,0606 approx 30 thin 294\$$.

- #strong[Exemple 2 (Weibull, iPod) :] (i) $upright(P)\(X gt.eq 3 divides upright("neuf")\)= e^(-\(3\/4\)^3) approx 0\,6558$\; \ (ii) $upright(P)\(X gt.eq 5 divides X gt.eq 2\)= e^(-\(5\/4\)^3)\/e^(-\(2\/4\)^3) = e^(- 1\,828125) approx 0\,1607$.

- #strong[Exemple 2 (suite) (médiane du iPod) :] $m$ tel que $\(m\/4\)^3= ln 2 arrow.r.double m approx 3\,54$ #strong[ans].

- #strong[Exemple 1 (loi normale, camions) :] (i) $upright(P)\(X > 70\)= 1 - Phi\(2\)= 0\,0228$\; (ii) $upright(P)\(40 < X < 60\)= Phi\(1\)- Phi\(- 1\)= 0\,6826$.
]

// PDF d’origine, p. 67
#course-page([Réponses des exemples (3/3)])[
- #strong[Exemple 1 (suite) (percentiles des camions) :] (iii) $m_1 = 50 + 1\,96 times 10 = 69\,6$\; (iv) $m_2 = 50 - 1\,96 times 10 = 30\,4$.

- #strong[Exemple 2 (portefeuille) :] $upright(E)\(W\)= 0\,159$, $upright(V)\(W\)= 0\,0342$\; $upright(P)\(W > 0\,17\)= upright(P)\(Z > 0\,0595\)approx 0\,476$.

- #strong[Exemple 3 (TCL, demande des usines) :] $Y approx cal(N)\(1000\,2500\)$\; $upright(P)\(Y > 1100\)= upright(P)\(Z > 2\)= 0\,0228$.

- #strong[Exemple (approximation binomiale, étudiant, sans correction) :] \ $upright(P)\(X > 5\)approx upright(P)\(Z > 1\,667\)= Phi\(1\,667\)approx 0\,9522$.

- #strong[Exemple (suite) (exactement 5 erreurs, sans correction) :] $upright(P)\(X = 5\)approx 0$ #strong[\(ceci illustre le besoin d'une correction de continuité)].

- #strong[Exemple (suite) avec correction :] $upright(P)\(X > 5\)approx upright(P)\(Z gt.eq 1\,5\)= Phi\(1\,5\)approx 0\,9332$.
]
#if notes [
#teacher-note([Réponses des exemples (3/3)])[
#strong[PDF d'origine, p.~67]

Deux annotations rouges du collègue donnent les signes manquants dans les probabilités intermédiaires : $Z > - 1\,667$ et $upright(P)\(Z gt.eq - 1\,5\)$.
]
]

// PDF d’origine, p. 68
#course-page([Bibliographie])[
Ce document est rédigé avec Beamer ainsi qu'une classe \.cls fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Anne-Sophie Charest pour le cours STT-1000 ainsi que celles créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900. Les graphiques proviennent de ces mêmes diapositives.

Pour signaler une erreur dans ce document, veuillez écrire à l'adresse : #link("mailto:julien.miron@mat.ulaval.ca")[julien.miron\@mat.ulaval.ca].
]

]
