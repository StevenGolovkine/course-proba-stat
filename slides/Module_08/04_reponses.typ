#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 42
#divider[Réponses des exemples]

// PDF d’origine, p. 43
#course-page([Réponses des exemples])[
- #strong[Exemple 1 : a) IC 95 % pour $mu$ (variance connue], $sigma = 0\,03$#strong[)] : $12\,05 plus.minus 1\,96\(0\,03\)\/3 =\[12\,03 thin\;thin 12\,07\]$ #strong[cm]\; #strong[énoncés vrai/faux liés à cet IC : (i) faux; (ii) vrai; (iii) vrai; (iv) faux; b)] $n gt.eq\(1\,96 times 0\,03\/0\,01\)^2= 34\,57 arrow.r.double n = 35$.

- #strong[Exemple 2 : variance estimée par] $s = 0\,03$, #strong[donc] $T tilde.op t_8$ #strong[et] $t_(0\,025\;8) = 2\,306 arrow.r.double 12\,05 plus.minus 2\,306\(0\,03\)\/3 =\[12\,027 thin\;thin 12\,073\]$ #strong[cm; intervalle plus large que celui obtenu avec] $sigma$ #strong[connue (Exemple 1)].

- #strong[Exemple 3 : IC 90 % pour le salaire moyen], $z_(0\,05) = 1\,645$ : $34 thin 224 plus.minus 1\,645\(4 thin 668\/10\)= 34 thin 224 plus.minus 767\,9 =\[33 thin 456 thin\;thin 34 thin 992\]$ #strong[\$].

- #strong[Exemple 4 :] $chi_(0\,025\;24)^2 = 39\,364$, $chi_(0\,975\;24)^2 = 12\,401$\; #strong[a) IC]$\(sigma^2\)= [frac(24\(0\,015\), 39\,364) thin \; thin frac(24\(0\,015\), 12\,401)] =\[0\,0091 thin\;thin 0\,0290\]$ #strong[cm]$""^2$\; #strong[b) IC]$\(sigma\)=\[sqrt(0\,0091) thin\;thin sqrt(0\,0290)\]=\[0\,096 thin\;thin 0\,170\]$ #strong[cm].
]

// PDF d’origine, p. 44
#divider[Réponses des quiz]

// PDF d’origine, p. 45
#course-page([Réponses des quiz])[
- #strong[Quiz (marge d'erreur sur $mu$) : la variabilité des mesures augmente : vrai; la taille d'échantillon augmente : faux (la marge diminue); le niveau de confiance augmente : vrai.]
]

// PDF d’origine, p. 46
#course-page([Bibliographie])[
Ce document est rédigé avec Beamer ainsi qu'une classe \.cls fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900. Les graphiques proviennent de ces mêmes diapositives.

Pour signaler une erreur dans ce document, veuillez écrire à l'adresse : #link("mailto:julien.miron@mat.ulaval.ca")[julien.miron\@mat.ulaval.ca].
]

]
