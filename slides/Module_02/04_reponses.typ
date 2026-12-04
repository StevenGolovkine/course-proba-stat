#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 62
#divider[Réponses des exemples]

// PDF d’origine, p. 63
#course-page([Réponses des exemples (1/2)])[
- #strong[Exemple 2 (suite) (table $X\(e\)\,Y\(e\)$ pour le dé)] : $X\(e\)= e$ pour $e = 1\,dots.h\,6$\; $Y\(e\)= - 1$ si $e in { 1\,2\,3 }$, $Y\(e\)= 1$ si $e in { 4\,5\,6 }$.

- #strong[Exemple 2 : probabilités (perdre 1 \$)] : $"P"\(Y = - 1\)= "P"\(e in { 1\,2\,3 }\)= 3\/6 = 1\/2$.

- #strong[Retour à l'exemple 2 (fonction de répartition de $Y$)] : $F_Y\(y\)= 0$ si $y < - 1$\; $F_Y\(y\)= 1\/2$ si $- 1 lt.eq y < 1$\; $F_Y\(y\)= 1$ si $y gt.eq 1$.

- #strong[Exemple 3 (suite)] ($lambda = 1\/10$) : $"P"\(X lt.eq 15\)= 1 - e^(- 1\,5) approx 0\,777$\; $"P"\(X > 10\)= e^(- 1) approx 0\,368$\; $"P"\(5 < X lt.eq 10\)= e^(- 0\,5) - e^(- 1) approx 0\,239$.

- #strong[Exemples ($p_X$, $p_Y$ pour le dé)] : $p_X\(1\)= dots.h.c = p_X\(6\)= 1\/6$\; $p_Y\(- 1\)= p_Y\(1\)= 1\/2$.

- #strong[Propriétés de la fonction de probabilité] : #strong[\(1)] $p_X\(x\)gt.eq 0$ #strong[pour tout $x$]\; #strong[\(2)] $sum_x p_X\(x\)= 1$.
]

// PDF d’origine, p. 64
#course-page([Réponses des exemples (2/2)])[
- #strong[Exemple 5 (retour à la pluie)] : $f\(x\)= lambda e^(- lambda x)$ #strong[si $x > 0$ (0 sinon)]\; $"P"\(X > 5\)= e^(- 5 lambda)$.

- #strong[Exemple 6] : $"E"\(X\)= 1\/lambda$.

- #strong[Exemple 7] : $"V"\(X\)= 1\/lambda^2$ \; #strong[plus $lambda$ est petit, plus $X$ est variable].

- #strong[Preuves (« Résultats utiles »)] : #strong[découlent directement des définitions de] $"E"\(dot.op\)$ et $"V"\(dot.op\)$ #strong[en substituant] $a X + b$, #strong[puis, pour la deuxième, en développant] $\(X - mu\)^2= X^2 - 2 mu X + mu^2$.

- #strong[Exemple 8] : $"E"\(R\)= 10 + 3\/lambda$, $"V"\(R\)= 9\/lambda^2$, #strong[donc l'écart-type est] $3\/lambda$.
]

// PDF d’origine, p. 65
#divider[Réponses des quiz]

// PDF d’origine, p. 66
#course-page([Réponses des quiz])[
- #strong[Quiz (retour au dé, gain $> 0\,75$ \$)] : $"P"\(Y > 0\,75\)= "P"\(Y = 1\)= 1\/2$ (car $F_Y\(0\,75\)= 1\/2$).

- #strong[Quiz (Exemple 4, densité sur $\[0\,20\]$)] : $f\(x\)= 1\/30$ si $x in\[0\,10\)$, $f\(x\)= 1\/15$ si $x in\[10\,20\]$, #strong[0 sinon]\; $F\(x\)= x\/30$ #strong[si] $0 lt.eq x < 10$, $F\(x\)= 1\/3 +\(x - 10\)\/15$ #strong[si] $10 lt.eq x lt.eq 20$\; $"P"\(5 < X < 12\)= 3\/10 = 0\,3$.

- #strong[Quiz (pluie, $"P"\(10 < X < 15 divides X gt.eq 5\)$)] : #strong[par la propriété d'absence de mémoire], $= e^(- 5 lambda) - e^(- 10 lambda)$.

- #strong[Quiz (association densité-répartition)] : #strong[densité 1 (uniforme sur $\[1\,3\]$)] $arrow.l.r$ #strong[répartition 2 (rampe linéaire)]\; #strong[densité 2 (deux blocs sur $\[0\,1\]$ et $\[2\,3\]$)] $arrow.l.r$ #strong[répartition 4]\; #strong[densité 3 (rampe croissante sur $\[1\,3\]$)] $arrow.l.r$ #strong[répartition 1 (courbe convexe)]\; #strong[densité 4 (triangulaire sur $\[0\,4\]$)] $arrow.l.r$ #strong[répartition 3 (courbe en S)].
]

// PDF d’origine, p. 67
#course-page([Bibliographie])[
Ce document est rédigé avec Beamer ainsi qu'une classe \.cls fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Anne-Sophie Charest pour le cours STT-1000 ainsi que celles créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900.

Pour signaler une erreur dans ce document, veuillez écrire à l'adresse : julien.miron\@mat.ulaval.ca.
]

]
