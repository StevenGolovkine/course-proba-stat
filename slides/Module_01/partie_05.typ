#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 81
#course-page([Identités utiles])[
- $binom(n, r) = binom(n, n - r)$

- $binom(n, r) = binom(n - 1, r - 1) + binom(n - 1, r)$

- $2^n =\(1 + 1\)^n= sum_(r = 0)^n binom(n, r) 1^r 1^(n - r) = binom(n, 0) + binom(n, 1) + dots.h.c + binom(n, n)$
]
#if notes [
#teacher-note([Identités utiles])[
#strong[PDF d'origine, p.~81]

Choisir les $r$ qu'on prend = choisir les $n - r$ qu'on laisse. Deuxième identité : triangle de Pascal. Dernière identité : nombre de sous-ensembles d'un ensemble à $n$ éléments.
]
]

// PDF d’origine, p. 82
#divider[Réponses des exemples]

// PDF d’origine, p. 83
#course-page([Réponses des exemples (1/2)])[
- #strong[Exemple 2 (suite) (aucun des deux problèmes) :] $1 - 0\,23 = 0\,77$.

- #strong[Exemple 3 :] (i) $0\,45$\; (ii) #strong[manque d'information]\; (iii) $0\,45$\; (iv) $0\,30$\; (v) #strong[manque d'information]\; \ (vi) $0\,85$\; (vii) $"P"\(L divides S\)= 0\,45\/0\,75 = 0\,6$\; (viii) $"P"\(O divides L\)= 0\,35\/0\,55 tilde.eq 0\,636$.

- #strong[Exemple 4 :] a) $0\,10\/0\,70 = 1\/7 tilde.eq 0\,143$\; b) $0\,15\/0\,25 = 0\,6$.

- #strong[Exemple 5 :] $"P"\(A\)= 0\,30$, $"P"\(B\)= 0\,70$, $"P"\(A\)"P"\(B\)= 0\,21 = "P"\(A inter B\)arrow.r.double$ #strong[$A$ et $B$ sont indépendants].

- #strong[Exemple 6 :] $A\,B\,C$ sont #strong[indépendants deux à deux], mais \ $"P"\(A inter B inter C\)= 0\,25 eq.not "P"\(A\)"P"\(B\)"P"\(C\)= 0\,125$ $arrow.r.double$ #strong[pas mutuellement indépendants].
]
#if notes [
#teacher-note([Réponses des exemples (1/2)])[
#strong[PDF d'origine, p.~83]

Corrigé imprimé d'origine, conservé.
]
]

// PDF d’origine, p. 84
#course-page([Réponses des exemples (2/2)])[
- #strong[Exemple 7 :] a) $0\,25 times 0\,80 = 0\,20$\; b) $0\,75 times 0\,90 + 0\,25 times 0\,20 = 0\,725$\; #strong[\(suite, Bayes)] \ $"P"\(upright("bonne humeur") divides upright("enseigne bien")\)= frac(0\,90 times 0\,75, 0\,725) = 27 / 29 tilde.eq 0\,931$.

- #strong[Exemple 8 :] $"P"\(upright("résiste") > 10 upright(" ans")\)= 0\,5 times 0\,9 + 0\,3 times 0\,8 + 0\,2 times 0\,7 = 0\,83$.

- #strong[Exemples (pilotes) :] $upright(P)_4^10 = 5 thin 040$\; #strong[avec les équipages :] $5 thin 040 times 11 thin 880 = 59 thin 875 thin 200$.

- #strong[Exemples (poker, paires) :] $1 thin 098 thin 240\/2 thin 598 thin 960 tilde.eq 0\,423$ ($42\,3 %$).

- #strong[Exemples (comités) :] $27 thin 405$ #strong[comités]\; $upright(P)_4^30 = 657 thin 720$ #strong[\(président, V-P, trésorier, secrétaire)]\; \ $30 times binom(29, 3) = 109 thin 620$ #strong[\(président et 3 autres membres)].
]
#if notes [
#teacher-note([Réponses des exemples (2/2)])[
#strong[PDF d'origine, p.~84]

Corrigé imprimé d'origine, conservé.
]
]

// PDF d’origine, p. 85
#divider[Réponses des quiz]

// PDF d’origine, p. 86
#course-page([Réponses des quiz])[
- #strong[Quiz (mutuellement exclusifs) :] $cal(E)_1$ (dé) : #strong[oui, mutuellement exclusifs]\; $cal(E)_4$ (pluie) : #strong[non] ($A inter B =\(150\,175\)eq.not diameter$).

- #strong[Quiz (téléphone) :] a) $"P"\(overline(B)\)= 1 - 0\,20 = 0\,80$\; b) $"P"\(A inter B\)= 0\,05 + 0\,20 - 0\,23 = 0\,02$.

- #strong[Quiz ($"P"\(B\)> 0$) :] $"P"\(A divides B\)= 1$ #strong[si] $B subset A$\; $"P"\(A divides B\)= "P"\(A\)\/"P"\(B\)$ #strong[si] $A subset B$\; $"P"\(A divides B\)= 0$ #strong[si $A$ et $B$ sont mutuellement exclusifs].

- #strong[Quiz (viaduc effondré, résiste $< 10$ ans) :] $"P"\(upright("type B") divides upright("ne résiste pas")\)= frac(0\,30 times 0\,20, 1 - 0\,83) = 6 / 17 tilde.eq 0\,353$.
]
#if notes [
#teacher-note([Réponses des quiz])[
#strong[PDF d'origine, p.~86]

Corrigé d'origine conservé, y compris le calcul associé au viaduc effondré.
]
]

// PDF d’origine, p. 87
#course-page([Bibliographie])[
Ce document est rédigé avec Beamer ainsi qu'une classe \.cls fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Anne-Sophie Charest pour le cours STT-1000 ainsi que celles créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900. Les graphiques proviennent de ces deux sources.

Pour signaler une erreur dans ce document, veuillez écrire à l'adresse : #link("mailto:julien.miron@mat.ulaval.ca")[julien.miron\@mat.ulaval.ca].
]
#if notes [
#teacher-note([Bibliographie])[
#strong[PDF d'origine, p.~87]

Crédits et contact d'origine reproduits. Cette reconstruction utilise preambule.tex et figures.tex, sans la classe \.cls originale.
]
]

]
