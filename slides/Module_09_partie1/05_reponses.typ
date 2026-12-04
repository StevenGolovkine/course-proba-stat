#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 77
#divider[Réponses des exemples]

// PDF d’origine, p. 78
#course-page([Réponses des exemples])[
- #strong[Exemple 1 (retour) (seuil observé, $overline(x) = 0\,111$)] : $z_0 approx 1\,74$, donc $alpha^(*) = upright(P)\(Z > 1\,74\)approx 0\,041$.

- #strong[Exemple 2 (remboursement, $n = 20$, $overline(x) = 1060$, $sigma = 100$)] : $z_0 approx - 1\,79$ \; au seuil 5 % ($H_1 : mu < 1100$), on rejette $H_0$ \; valeur-p $approx 0\,037$. Conclusion : preuve suffisante que le remboursement moyen est inférieur à 1100 \$.

- #strong[Exemple 3 (puissance, $n = 16$, $sigma^2 = 64$, $alpha = 0\,10$)] : si $mu = 11$, puissance $approx 0\,218$.

- #strong[Exemple 3 (retour)] : taille d'échantillon nécessaire pour une puissance de 80 % si $mu = 11$ : $n approx 289$.

- #strong[Exemple 4 (transistors, $n = 20$, $overline(x) = 152$, $s = 10$, $mu_0 = 155$, $alpha = 0\,01$)] : $t_0 approx - 1\,34$ \; $\|t_0\|< t_(0\,005\;19) approx 2\,86$, on ne rejette pas $H_0$. Conclusion : pas assez de preuve que le coefficient moyen a changé.

- #strong[Exemple 5 (sacs de sucre, $n = 31$, $s^2 = 8\,2$, $sigma_0^2 = 7$, $alpha = 0\,05$)] : $u_0 approx 35\,14 < chi_(0\,05\;30)^2 approx 43\,77$, on ne rejette pas $H_0$. Conclusion : pas de preuve suffisante que la variance est trop grande.
]

// PDF d’origine, p. 79
#divider[Réponses des quiz]

// PDF d’origine, p. 80
#course-page([Réponses des quiz])[
- #strong[Quiz (béton, résistance moyenne, $overline(x) = 81\,6$)] : (1) $H_0 : mu = 80$ contre $H_1 : mu > 80$ \; (2) non, on ne peut pas conclure seulement parce que $overline(x) > 80$ \; un écart positif peut survenir par pur hasard d'échantillonnage même si $mu = 80$, il faut un test formel.

- #strong[Quiz (valeur-p $= 0\,09$ pour $H_0 : mu = 5$ contre $H_1 : mu < 5$, $n = 20$)] : (1) Vrai \; (2) Faux \; (3) Vrai \; (4) manque d'information \; (5) manque d'information \; (6) Faux (un $n$ plus grand rendrait le seuil observé plus petit, pas plus élevé).

- #strong[Quiz (IC 99 % $\[2\,26 thin\;thin 3\,41\]$ pour $mu$)] : (1) Faux \; (2) Vrai \; (3) manque d'information (l'IC à 95 % n'est pas donné) \; (4) Vrai (4 est hors de l'IC à 99 %, donc aussi hors de l'IC, plus étroit, à 95 %).
]
#if notes [
#teacher-note([Réponses des quiz])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-80.png", width: 100%)], [
#strong[PDF d'origine, p.~80]

Correction manuscrite du document d'origine : « (4) est faux ! Pour $mu_0 = 4$, $alpha^(*) > 0\,09 > 0\,05$, on ne rejette pas $H_0$. »
])
]
]

// PDF d’origine, p. 81
#course-page([Bibliographie])[
Ce document est rédigé avec Beamer ainsi qu'une classe \.cls fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900. Les graphiques proviennent de ces mêmes diapositives. Pour signaler une erreur dans ce document, veuillez écrire à l'adresse : #link("mailto:julien.miron@mat.ulaval.ca")[julien.miron\@mat.ulaval.ca].
]

]
