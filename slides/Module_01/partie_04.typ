#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 61
#course-page([])[
#strong[QUIZ!]

Retournons à l'exemple 8. Un pan de viaduc s'est effondré le mois passé, 8 ans après la construction. Quelle est la probabilité que ce viaduc soit fait de béton de type B?
]
#if notes [
#teacher-note([Page 61])[
#strong[PDF d'origine, p.~61]

Annotation d'origine : $overline(R)$ : n'a pas résisté 10 ans (effondré après 8 ans). $"P"\(B divides overline(R)\)= "P"\(B inter overline(R)\)\/"P"\(overline(R)\)$ $= "P"\(B\)"P"\(overline(R) divides B\)\/\(1 - "P"\(R\)\)$ $=\(0\,3 times 0\,2\)\/\(1 - 0\,83\)= 0\,06\/0\,17 = 6\/17 tilde.eq 0\,353$. Rappels : $"P"\(R\)= 0\,83$\; $"P"\(overline(R) divides B\)= 1 - 0\,8 = 0\,2$.
]
]

// PDF d’origine, p. 62
#divider[Permutation et combinaison]

// PDF d’origine, p. 63
#course-page([Principe de multiplication])[
Si les ensembles $A_1\,A_2\,dots.h\,A_k$ comptent respectivement $n_1\,n_2\,dots.h\,n_k$ éléments, alors il existe $ n_1 dot.op n_2 dots.h.c n_k $ façons de choisir un élément dans chaque ensemble.

Ex. : codes postaux canadiens (lettre chiffre lettre chiffre lettre chiffre) $ 26 dot.op 10 dot.op 26 dot.op 10 dot.op 26 dot.op 10 = 17 thin 576 thin 000 upright(" codes") $
]
#if notes [
#teacher-note([Principe de multiplication])[
#strong[PDF d'origine, p.~63]

Page manuscrite transcrite. Le dénombrement des codes postaux est reproduit tel quel, sans correction. Voir le relevé séparé.
]
]

// PDF d’origine, p. 64–65
#if not notes [
#course-page([Permutation])[
#strong[Définition.] Une permutation est un arrangement ordonné d'objets distincts.
]
]
#course-page([Permutation])[
#strong[Définition.] Une permutation est un arrangement ordonné d'objets distincts.

Exemple : \ Il reste 3 gâteaux sur la table : chocolat, vanille et café. Deux personnes souhaitent en manger un. De combien de façons différentes peut-on assigner les gâteaux aux 2 personnes?
]
#if notes [
#teacher-note([Permutation])[
#strong[PDF d'origine, p.~64 et 65]

« café » est rayé et remplacé à la main par « fraise » : le texte imprimé « café » est conservé. Tableau $C\,V\,F$ : personne 1 : $C\,C\,V\,V\,F\,F$\; personne 2 : $V\,F\,C\,F\,C\,V$. $C V eq.not V C$ : l'ordre compte. 6 façons : $3 times 2$ (3 choix pour la personne 1, puis 2 pour la personne 2).
]
]

// PDF d’origine, p. 66–68
#if not notes [
#course-page([Permutations - Formule générale])[
#strong[Permutation]

Le nombre de permutations possibles de $n$ objets pris $r$ à la fois est donné par $ upright(P)_r^n = n\(n - 1\)dots.h.c\(n - r + 1\)= frac(n !, \(n - r\)!) . $
]
]
#if not notes [
#course-page([Permutations - Formule générale])[
#strong[Permutation]

Le nombre de permutations possibles de $n$ objets pris $r$ à la fois est donné par $ upright(P)_r^n = n\(n - 1\)dots.h.c\(n - r + 1\)= frac(n !, \(n - r\)!) . $

Ce résultat vient du principe de multiplication : nous avons $n$ choix d'objets pour la première position, $n - 1$ choix d'objets pour la seconde position, \..., $n - r + 1$ choix d'objets pour la $r$-ème position.
]
]
#course-page([Permutations - Formule générale])[
#strong[Permutation]

Le nombre de permutations possibles de $n$ objets pris $r$ à la fois est donné par $ upright(P)_r^n = n\(n - 1\)dots.h.c\(n - r + 1\)= frac(n !, \(n - r\)!) . $

Ce résultat vient du principe de multiplication : nous avons $n$ choix d'objets pour la première position, $n - 1$ choix d'objets pour la seconde position, \..., $n - r + 1$ choix d'objets pour la $r$-ème position.

\[Rappel : $n ! = n\(n - 1\)\(n - 2\)dots.h.c 1$ et $0 ! = 1 ! = 1$ donc $upright(P)_n^n = n !$\]
]
#if notes [
#teacher-note([Permutations - Formule générale])[
#strong[PDF d'origine, p.~66 à 68]

Notation de calculatrice : $zws_n P_r = upright(P)_r^n$. Ex. gâteaux : $upright(P)_2^3 = 3 !\/1 ! = 3 times 2 = 6$.
]
]

// PDF d’origine, p. 69–70
#if not notes [
#course-page([Exemples])[
- Dix pilotes sont disponibles pour assurer quatre liaisons aériennes. Combien d'options d'assignation de ces pilotes à ces liaisons a-t-on?
]
]
#course-page([Exemples])[
- Dix pilotes sont disponibles pour assurer quatre liaisons aériennes. Combien d'options d'assignation de ces pilotes à ces liaisons a-t-on?

- Pour les mêmes 4 liaisons aériennes, on doit choisir 4 équipages de bord parmi 12 équipages disponibles. \ De combien de façons différentes peut-on assigner les pilotes ET les équipages de bord aux 4 liaisons?
]
#if notes [
#teacher-note([Exemples])[
#strong[PDF d'origine, p.~69 et 70]

$upright(P)_4^10 = 10 !\/6 ! = 10 times 9 times 8 times 7 = 5 thin 040$. Équipages : $upright(P)_4^12 = 12 !\/8 ! = 12 times 11 times 10 times 9 = 11 thin 880$. Principe de multiplication : $upright(P)_4^10 upright(P)_4^12 = 5 thin 040 times 11 thin 880 = 59 thin 875 thin 200$.
]
]

// PDF d’origine, p. 71–73
#if not notes [
#course-page([Combinaisons])[
#strong[Définition.] Une combinaison est un arrangement non ordonné d'objets distincts.
]
]
#if not notes [
#course-page([Combinaisons])[
#strong[Définition.] Une combinaison est un arrangement non ordonné d'objets distincts.

Exemple : \ Je dois choisir 2 de mes 3 meilleurs amis pour aller dans le Sud avec moi. Combien d'options ai-je?
]
]
#course-page([Combinaisons])[
#strong[Définition.] Une combinaison est un arrangement non ordonné d'objets distincts.

Exemple : \ Je dois choisir 2 de mes 3 meilleurs amis pour aller dans le Sud avec moi. Combien d'options ai-je?

Soient $a\,b\,c$, mes trois meilleurs amis. \ J'aurais $upright(P)_2^3 = 6$ permutations de ces 3 amis pris 2 à la fois \... mais je compterais $\(a\,b\)$ et $\(b\,a\)$ deux fois alors qu'il s'agit d'une seule et même option! \ En fait je dois diviser $upright(P)_2^3$ par 2 pour obtenir 3 choix possibles, soient $\(a\,b\)$, $\(a\,c\)$ ou $\(b\,c\)$.
]
#if notes [
#teacher-note([Combinaisons])[
#strong[PDF d'origine, p.~71 à 73]

$binom(3, 2) = upright(P)_2^3\/2 ! = 6\/2 = 3$. « non ordonné » est surligné.
]
]

// PDF d’origine, p. 74–75
#if not notes [
#course-page([Combinaisons : Formule générale])[
#strong[Définition.] Le nombre de combinaisons possibles de $r$ objets pris parmi $n$ est $ binom(n, r) = upright(C)_r^n = frac(n !, r !\(n - r\)!) . $
]
]
#course-page([Combinaisons : Formule générale])[
#strong[Définition.] Le nombre de combinaisons possibles de $r$ objets pris parmi $n$ est $ binom(n, r) = upright(C)_r^n = frac(n !, r !\(n - r\)!) . $

D'où vient cette formule?

Soit $x$ le nombre de façons de choisir $r$ objets parmi $n$. \ Alors on a que $upright(P)_r^n = x times upright(P)_r^r = x times r !$, car une permutation consiste tout d'abord à choisir $r$ objets parmi les $n$, ensuite à permuter ces $r$ objets. \ Donc $upright(P)_r^n = x r !$ $ arrow.r.double x = upright(P)_r^n\/r ! = frac(n !, \(n - r\)!) frac(1, r !) = frac(n !, r !\(n - r\)!) . $
]
#if notes [
#teacher-note([Combinaisons : Formule générale])[
#strong[PDF d'origine, p.~74 et 75]

Notation de calculatrice : $zws_n C_r = binom(n, r) = upright(C)_r^n = upright(P)_r^n\/r !$.
]
]

// PDF d’origine, p. 76
#course-page([Exemples])[
- #strong[Lotto 6/49 :] On tire au hasard 6 des 49 nombres de 1 à 49, et l'ordre dans lequel les 6 nombres sont tirés ne compte pas. On a donc $ binom(49, 6) = frac(49 !, 6 ! 43 !) = frac(49 times 48 times 47 times 46 times 45 times 44, 6 !) = 13 thin 983 thin 816 $ combinaisons possibles.

  Loto-Québec indique d'ailleurs sur son site web que la probabilité de gagner le gros lot est de $1\/13 thin 983 thin 816$.

  Note : On aurait pu trouver aussi à l'aide de la règle de multiplication : 49 choix pour le 1er nombre, 48 pour le second, \... 44 pour le 6e, et ensuite on doit diviser par $6 !$ car chaque combinaison est comptée $6 !$ fois.
]
#if notes [
#teacher-note([Exemples])[
#strong[PDF d'origine, p.~76]

L'ordre ne compte pas : combinaison. L'annotation numérique est d'environ $0\,000 thin 000 thin 07$ pour la probabilité.
]
]

// PDF d’origine, p. 77
#course-page([Exemples (suite)])[
- #strong[Poker :] Au poker, une main consiste en 5 cartes tirées d'un jeu de 52 cartes distinctes. Il y a donc $ binom(52, 5) = frac(52 !, 5 ! 47 !) = frac(52 times 51 times 50 times 49 times 48, 5 !) = 2 thin 598 thin 960 $ mains de poker distinctes.
]
#if notes [
#teacher-note([Exemples (suite)])[
#strong[PDF d'origine, p.~77]

L'ordre ne compte pas : combinaison.
]
]

// PDF d’origine, p. 78
#course-page([Exemples (suite)])[
- #strong[Poker, paires :] Quelle est la probabilité que la main obtenue soit une paire?
]
#if notes [
#teacher-note([Exemples (suite)])[
#strong[PDF d'origine, p.~78]

Principe de multiplication : 1. « chiffre » de la paire : $binom(13, 1) = 13$. 2. Sortes de la paire : $binom(4, 2) = 6$. 3. Trois autres « chiffres » différents : $binom(12, 3) = 220$. 4. Sortes de ces trois cartes : $binom(4, 1) binom(4, 1) binom(4, 1) = 64$. Donc $13 times 6 times 220 times 64 = 1 thin 098 thin 240$ mains avec une paire. $"P"\(upright("paire")\)= 1 thin 098 thin 240\/2 thin 598 thin 960 tilde.eq 0\,423$ (mains équiprobables).
]
]

// PDF d’origine, p. 79
#course-page([Exemples (suite)])[
- #strong[Comités :] Un groupe de 30 personnes doit choisir 4 représentants.

  - Combien y a-t-il de comités possibles?

  - Et si le comité est formé d'un président, d'un V-P, d'un trésorier, et d'un secrétaire?

  - Et si le comité est formé d'un président et de 3 autres membres?
]
#if notes [
#teacher-note([Exemples (suite)])[
#strong[PDF d'origine, p.~79]

$upright(P)_1^n = upright(C)_1^n = n$. Ordre pas important : $binom(30, 4) = 30 !\/\(26 ! 4 !\)= 27 thin 405$. Ordre important : $upright(P)_4^30 = 30 !\/26 ! = 30 times 29 times 28 times 27 = 657 thin 720$. Président et 3 autres : $upright(P)_1^30 binom(29, 3) = 30 times 3 thin 654 = 109 thin 620$. Ou $binom(30, 4) upright(P)_1^4 = 27 thin 405 times 4 = 109 thin 620$.
]
]

// PDF d’origine, p. 80
#course-page([Propriété importante])[
#strong[Théorème.] Soient deux nombres réels $x$ et $y$ et un entier $n$. Alors $ \(x + y\)^n= sum_(r = 0)^n binom(n, r) x^r y^(n - r) . $

On appelle ce théorème le #emph[Théorème du binôme].
]
#if notes [
#teacher-note([Propriété importante])[
#strong[PDF d'origine, p.~80]

Ex. $n = 2$ : $\(x + y\)^2= binom(2, 0) y^2 + binom(2, 1) x y + binom(2, 2) x^2 = y^2 + 2 x y + x^2$.
]
]

]
