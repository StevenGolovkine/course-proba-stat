#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 34
#divider[Quelques exemples]

// PDF d’origine, p. 35
#course-page([Tirs d'un chasseur])[
Un chasseur a une chance sur 3 d'atteindre une cible à chaque balle qu'il tire, et ses résultats d'un tir à l'autre sont indépendants. Quelle est la probabilité qu'il lui faudra tirer 4, 5 ou 6 balles pour atteindre sa cible?
]
#if notes [
#teacher-note([Tirs d'un chasseur])[
#strong[PDF d'origine, p.~35]

$X$ : nombre de tirs nécessaires pour atteindre la cible 1 fois. $X tilde.op upright(G acute(e) o m acute(e) t r i q u e)\(p = 1\/3\)$. On cherche $ "P"\(4 lt.eq X lt.eq 6\) & = "P"\(X = 4\)+ "P"\(X = 5\)+ "P"\(X = 6\)\
 & = (2 / 3)^3 1 / 3 + (2 / 3)^4 1 / 3 + (2 / 3)^5 1 / 3\
 & = 0\,0988 + 0\,0658 + 0\,0439\
 & = 152 / 729 approx 0\,2085 . $
]
]

// PDF d’origine, p. 36
#course-page([Tirs d'un chasseur (suite)])[
Combien de balles seront requises en moyenne pour atteindre la cible?

Combien de balles, en moyenne, sont requises pour que ce chasseur atteigne 5 cibles?
]
#if notes [
#teacher-note([Tirs d'un chasseur (suite)])[
#strong[PDF d'origine, p.~36]

On cherche $"E"\[X\]$ où $X tilde.op upright(G acute(e) o m acute(e) t r i q u e)\(p = 1\/3\)$. $ "E"\[X\]= 1\/p = frac(1, 1\/3) = 3 upright(" balles") . $ $Y$ : nombre de tirs pour atteindre 5 cibles. $Y tilde.op "NB"\(r = 5\,p = 1\/3\)$. $ "E"\[Y\]= r\/p = frac(5, 1\/3) = 15 upright(" balles") . $ $5 times 3$ : 5 cibles, 3 balles par cible en moyenne.
]
]

// PDF d’origine, p. 37
#course-page([Tirs d'un chasseur (suite)])[
Quelle est la probabilité que plus de 6 balles soient requises pour atteindre 5 cibles?
]
#if notes [
#teacher-note([Tirs d'un chasseur (suite)])[
#strong[PDF d'origine, p.~37]

$Y tilde.op "NB"\(r = 5\,p = 1\/3\)$, $bb(R)_Y = { 5\,6\,7\,dots.h }$. $ "P"\(Y > 6\) & = sum_(y = 7)^oo "P"\(Y = y\)= dots.h quad upright("(somme infinie !)")\
 & = 1 - "P"\(Y lt.eq 6\)= 1 -\["P"\(Y = 5\)+ "P"\(Y = 6\)\]\
 & = 1 - binom(4, 4) (1 / 3)^5 (2 / 3)^0 - binom(5, 4) (1 / 3)^5 (2 / 3)^1\
 & = 1 - 3 / 729 - 10 / 729 = 716 / 729 approx 0\,9822 . $
]
]

// PDF d’origine, p. 38
#course-page([Examen à choix multiples])[
Un examen compte 20 questions à choix multiples, avec 5 choix de réponses à chacune des questions. Si on répond de façon complètement aléatoire aux 20 questions et que l'on reçoit 10 points pour une bonne réponse et $- 2$ points pour une mauvaise réponse, quel est notre score attendu à cet examen?
]
#if notes [
#teacher-note([Examen à choix multiples])[
#strong[PDF d'origine, p.~38]

$X$ : nombre de bonnes réponses. $X tilde.op upright(B I N)\(n = 20\;p = 1\/5\)$. $"E"\[X\]= n p = 20 dot.op 1\/5 = 4$. \ $Y$ : score. $Y = 10 X - 2\(20 - X\)= 12 X - 40$. $ "E"\[Y\]= "E"\[12 X - 40\]= 12 "E"\[X\]- 40 = 12 dot.op 4 - 40 = 8 upright(" points") . $
]
]

// PDF d’origine, p. 39
#course-page([Des bulles d'air dans le béton])[
Le nombre de bulles d'air dans un mélange de béton suit une loi de Poisson de moyenne 1 bulle par $10 med m^3$. Quelle est la probabilité qu'un pavé fait avec $20 med m^3$ de ce béton ait au moins une bulle d'air?

Quelle est la moyenne du nombre de bulles dans de tels pavés?
]
#if notes [
#teacher-note([Des bulles d'air dans le béton])[
#strong[PDF d'origine, p.~39]

$p\(x\)= mu^x e^(- mu)\/x !$. $X$ : nombre de bulles dans $20 med upright(m)^3$. \ $X tilde.op "Poisson"\(mu\)$ où $mu = lambda t = 1 / 10 upright(" bulle")\/upright(m)^3 dot.op 20 med upright(m)^3 = 2 upright(" bulles")$. Donc $X tilde.op "Poisson"\(2\)$. $ "P"\(X gt.eq 1\)= 1 - "P"\(X = 0\)= 1 - frac(2^0 e^(- 2), 0 !) = 1 - e^(- 2) approx 0\,8647 . $ $"E"\[X\]= mu = 2$ bulles $\(= "V"\[X\]\)$.
]
]

// PDF d’origine, p. 40
#course-page([Calcul de revenus])[
Une firme d'informaticiens est engagée pour concevoir un logiciel de prise en rendez-vous . Elle sera payée 25 000\$ pour ce travail, plus un bonus de 5 000\$ si le logiciel est terminé à la date prévue. Quelle est la moyenne et la variance des revenus de cette compagnie pour ce contrat si la probabilité de terminer dans les temps est de 20%?
]
#if notes [
#teacher-note([Calcul de revenus])[
#strong[PDF d'origine, p.~40]

Rappel : $"E"\[a X + b\]= a "E"\[X\]+ b$, $"V"\[a X + b\]= a^2 "V"\[X\]$. \ $X$ : contrat terminé à temps ($X = 1$ si oui, 0 sinon). $X tilde.op "Bernoulli"\(p = 0\,2\)$, $"E"\[X\]= 0\,2$, $"V"\[X\]= 0\,2 dot.op 0\,8 = 0\,16$. \ $Y$ : revenus (\$). $Y = 25 thin 000 + 5 thin 000 X$. $ "E"\[Y\] & = 25 thin 000 + 5 thin 000 "E"\[X\]= 25 thin 000 + 5 thin 000 dot.op 0\,2 = 26 thin 000 med upright("$")\,\
"V"\[Y\] & = "V"\[25 thin 000 + 5 thin 000 X\]= 5 thin 000^2 "V"\[X\]\
 & = 25 dot.op 10^6 dot.op 0\,16 = 4 thin 000 thin 000 med upright("$")^2 . $
]
]

// PDF d’origine, p. 41
#course-page([Lancers d'une pièce de monnaie])[
On lance une pièce de monnaie balancée 10 fois. On suppose que les résultats obtenus à chaque lancer sont indépendants. Calculez

+ l'espérance et la variance du nombre de «pile» obtenus;

+ la probabilité d'obtenir exactement deux «pile»;

+ la probabilité d'obtenir au moins deux «pile».
]
#if notes [
#teacher-note([Lancers d'une pièce de monnaie])[
#strong[PDF d'origine, p.~41]

$X$ : nombre de piles en 10 lancers. $X tilde.op upright(B I N)\(n = 10\;p = 0\,5\)$.

+ $"E"\[X\]= n p = 10 dot.op 0\,5 = 5$,   $"V"\[X\]= n p\(1 - p\)= 2\,5$.

+ $"P"\(X = 2\)= binom(10, 2)\(1\/2\)^2\(1\/2\)^8= 45\/1024 approx 0\,0439$.

+ $"P"\(X gt.eq 2\)= 1 - "P"\(X lt.eq 1\)= 1 - binom(10, 0)\(1\/2\)^10- binom(10, 1)\(1\/2\)^10= 1 - 11\/1024 approx 0\,9893$.
]
]

// PDF d’origine, p. 42
#course-page([Des entrevues])[
Une entreprise doit faire passer des entrevues jusqu'à l'embauche de 2 nouveaux employés. Chaque entrevue résulte en une embauche avec probabilité de 25% et les décisions prise à chacune des entrevues sont indépendantes. Une entrevue résultant en une embauche coûte 500\$ et une entrevue ne résultant pas en une embauche coûte 100\$. Quels sont l'espérance et l'écart-type du coût total des entrevues?
]
#if notes [
#teacher-note([Des entrevues])[
#strong[PDF d'origine, p.~42]

$X$ : nombre d'entrevues. $X tilde.op "NB"\(r = 2\;p = 1\/4\)$. $ "E"\[X\]= r\/p = frac(2, 1\/4) = 8\,#h(2em) "V"\[X\]= frac(r\(1 - p\), p^2) = frac(2 dot.op 3\/4, 1\/16) = 24 . $ $Y$ : coût total (\$). $Y = 2 dot.op 500 + 100\(X - 2\)= 800 + 100 X$. $ "E"\[Y\] & = 800 + 100 "E"\[X\]= 1 thin 600 med upright("$")\,\
"V"\[Y\] & = 100^2 "V"\[X\]= 240 thin 000 med upright("$")^2\,\
sigma_Y & = sqrt("V"\[Y\]) approx 489\,90 med upright("$") . $
]
]

// PDF d’origine, p. 43
#divider[Réponses des exemples]

// PDF d’origine, p. 44
#course-page([Réponses des exemples])[
- #strong[Exemple (tirs d'un chasseur) :] $"P"\(X in { 4\,5\,6 }\)= 152\/729 approx 0\,2085$\; #strong[\(suite) pour atteindre 1 cible], $"E"\(X\)= 1\/p = 3$ #strong[balles en moyenne, et pour atteindre 5 cibles], $"E"\(X\)= r\/p = 15$ #strong[balles en moyenne]\; #strong[\(suite)] $"P"\(X > 6 upright(" pour atteindre 5 cibles")\)= 716\/729 approx 0\,9822$.

- #strong[Exemple (examen à choix multiples) : score attendu] $= 20 times\(10 times 0\,2 - 2 times 0\,8\)= 8$ #strong[points].

- #strong[Exemple (bulles d'air dans le béton) :] $mu = 2$ #strong[bulles pour] $20 med m^3$\; $"P"\(X gt.eq 1\)= 1 - e^(- 2) approx 0\,8647$\; #strong[moyenne] $= mu = 2$ #strong[bulles].

- #strong[Exemple (calcul de revenus) :] $"E"\(Y\)= 26 thin 000 upright("$")$\; $"V"\(Y\)= 4 thin 000 thin 000 upright("$")^2$.

- #strong[Exemple (lancers d'une pièce de monnaie) : (i)] $"E"\(X\)= 5$, $"V"\(X\)= 2\,5$\; #strong[\(ii)] $"P"\(X = 2\)= 45\/1024 approx 0\,0439$\; #strong[\(iii)] $"P"\(X gt.eq 2\)approx 0\,9893$.

- #strong[Exemple (des entrevues) :] $"E"\(Y\)= 1 thin 600 upright("$")$\; $"V"\(Y\)= 240 thin 000 upright("$")^2$ ($sigma_Y approx 489\,9 upright("$")$).
]

// PDF d’origine, p. 45
#course-page([Bibliographie])[
Ce document est rédigé avec Beamer ainsi qu'une classe \.cls fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Anne-Sophie Charest pour le cours STT-1000. Les graphiques proviennent de ces mêmes diapositives.

Pour signaler une erreur dans ce document, veuillez écrire à l'adresse : julien.miron\@mat.ulaval.ca.
]

]
