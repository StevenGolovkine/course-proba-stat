#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 24
#divider[Tests d'hypothèses sur la moyenne d'une distribution normale de variance connue]

// PDF d’origine, p. 25
#course-page([Cas 1 : Tests sur $mu$, loi normale, $sigma^2$ connue])[
Supposons un échantillon aléatoire $X_1\,dots.h\,X_n$ issu d'une population $cal(N)\(mu\,sigma^2\)$ où $mu$ est inconnue mais $sigma^2$ est connue.

#strong[Objectif :] Tester si l'échantillon contient suffisamment de « preuves » pour rejeter $H_0 : mu = mu_0$, où $mu_0$ est une valeur donnée.

Trois hypothèses alternatives possibles : \ $H_1 : mu eq.not mu_0$ (bilatérale) \ $H_1 : mu < mu_0$ (unilatérale à gauche) \ $H_1 : mu > mu_0$ (unilatérale à droite)
]
#if notes [
#teacher-note([Cas 1 : Tests sur $mu$, loi normale, $sigma^2$ connue])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-25.png", width: 100%)], [
#strong[PDF d'origine, p.~25]

Exemple : $H_0 : mu = 10$. Les alternatives sont respectivement $mu eq.not 10$, $mu < 10$ et $mu > 10$.
])
]
]

// PDF d’origine, p. 26
#course-page([Hypothèse alternative bilatérale])[
Tester $H_0 : mu = mu_0$  contre #strong[$H_1 : mu eq.not mu_0$].

On se doute que #strong[si $overline(x)$ s'éloigne trop de $mu_0$], c'est que $H_0$ est probablement fausse.

Pour déterminer à partir de quelles valeurs $overline(x)$ « s'éloigne trop » de $mu_0$, on fixe le seuil $alpha$ à une petite valeur, comme $0\,05$ ou $0\,01$.

on cherche $C$ telle que $ alpha & = upright(P)\(upright("Rejeter ") H_0 divides H_0 upright(" est vraie")\)\
 & = upright(P) #scale(x: 120%, y: 120%)[\(]\|overline(X) - mu_0\|> C divides H_0 upright(" est vraie") #scale(x: 120%, y: 120%)[\)] . $
]
#if notes [
#teacher-note([Hypothèse alternative bilatérale])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-26.png", width: 100%)], [
#strong[PDF d'origine, p.~26]

Ou $0\,10$. $C$ est l'écart « trop grand » entre $overline(x)$ et $mu_0$. La zone de non-rejet est entre $mu_0 - C$ et $mu_0 + C$. Au-delà, on rejette.
])
]
]

// PDF d’origine, p. 27
#course-page([Région critique bilatérale])[
#illustration(image("figures/moyenne-normale.png"), w: 70%, h: 125pt) \ #illustration(image("figures/moyenne-standardisee.png"), w: 70%, h: 125pt)
]
#if notes [
#teacher-note([Région critique bilatérale])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-27.png", width: 100%)], [
#strong[PDF d'origine, p.~27]

Sous $H_0$, $overline(X) tilde.op cal(N)\(mu_0\,sigma^2\/n\)$ et $Z_0 = frac(overline(X) - mu_0, sigma\/sqrt(n)) tilde.op cal(N)\(0\,1\)$. L'événement $\|overline(X) - mu_0\|> C$ équivaut à $overline(X) > mu_0 + C$ ou $overline(X) < mu_0 - C$. La probabilité de rejet sous $H_0$ est donc $upright(P)\(Z_0 > C\/\(sigma\/sqrt(n)\)\)+ upright(P)\(Z_0 < - C\/\(sigma\/sqrt(n)\)\)$. Les deux aires valent chacune $alpha\/2$.
])
]
]

// PDF d’origine, p. 28
#course-page([])[
$ alpha = underbrace(upright(P) #h(-1em) (Z_0 > frac(C, sigma\/sqrt(n))), alpha\/2) + underbrace(upright(P) #h(-1em) (Z_0 < frac(- C, sigma\/sqrt(n))), alpha\/2) . $

#columns((0.54fr, 0.42fr,), [Par symétrie, $upright(P) #h(-1em) (Z_0 > frac(C, sigma\/sqrt(n))) = alpha / 2$.

Donc $C\/\(sigma\/sqrt(n)\)$ est le quantile de $cal(N)\(0\,1\)$ qui laisse $alpha\/2$ à droite.], [#illustration(image("figures/figure-05.svg"), w: 83%, h: 175pt)])

$ #box(stroke: black, inset: 3pt, [$ frac(C, sigma\/sqrt(n)) = z_(alpha\/2) quad arrow.r.double quad C = z_(alpha\/2) sigma / sqrt(n) $]) $
]

// PDF d’origine, p. 29
#course-page([Région critique bilatérale])[
Autrement dit, on rejette $H_0$ au seuil $alpha$ quand $ \|overline(X) - mu_0\|> z_(alpha\/2) sigma\/sqrt(n) . $ Une façon un peu plus efficace d'écrire cette règle est de définir $ Z_0 = frac(overline(X) - mu_0, sigma\/sqrt(n)) $ et de dire que l'on rejette $H_0$ (au profit de $H_1 : mu eq.not mu_0$) quand $\|z_0\|> z_(alpha\/2)$.
]
#if notes [
#teacher-note([Région critique bilatérale])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-29.png", width: 100%)], [
#strong[PDF d'origine, p.~29]

$C = z_(alpha\/2) sigma\/sqrt(n)$. Les deux régions de rejet correspondent à $z_0 > z_(alpha\/2)$ ou $z_0 < - z_(alpha\/2)$.
])
]
]

// PDF d’origine, p. 30–31
#if not notes [
#course-page([Hypothèses alternatives unilatérales])[
#underline[$H_1$ unilatérale à droite :]

Si on veut tester $H_0 : mu = mu_0$ contre #strong[$H_1 : mu > mu_0$] alors on rejette $H_0$ si $overline(x)$ est suffisamment plus élevée que $mu_0$.

Pour obtenir un test de seuil $alpha$, on rejette $H_0$ si #strong[$z_0 > z_alpha$].
]
]
#course-page([Hypothèses alternatives unilatérales])[
#underline[$H_1$ unilatérale à droite :]

Si on veut tester $H_0 : mu = mu_0$ contre #strong[$H_1 : mu > mu_0$] alors on rejette $H_0$ si $overline(x)$ est suffisamment plus élevée que $mu_0$.

Pour obtenir un test de seuil $alpha$, on rejette $H_0$ si #strong[$z_0 > z_alpha$].

#underline[$H_1$ unilatérale à gauche :]

De même, si on veut tester $H_0 : mu = mu_0$ contre #strong[$H_1 : mu < mu_0$] alors on rejette $H_0$ pour de faibles valeurs de $overline(x)$, soit lorsque #strong[$z_0 < - z_alpha$].
]
#if notes [
#teacher-note([Hypothèses alternatives unilatérales])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-31.png", width: 100%)], [
#strong[PDF d'origine, p.~30--31]

Sous $H_0$, $Z_0 tilde.op cal(N)\(0\,1\)$. Pour une alternative à droite, l'aire $alpha$ est à droite de $z_alpha$. Pour une alternative à gauche, elle est à gauche de $- z_alpha$.
])
]
]

// PDF d’origine, p. 32
#course-page([Exemple 2])[
Une compagnie affirme que le remboursement d'impôt moyen aux étudiants qui ont utilisé son service est d'au moins 1100 \$. \ Un échantillon aléatoire de 20 étudiants ayant utilisé le service ont obtenu un remboursement moyen de 1060 \$. \ En supposant une distribution normale d'écart-type 100 \$ pour le remboursement d'un étudiant, peut-on conclure que la compagnie fait de la fausse publicité, au seuil $alpha = 0\,05$?

#strong[\1. Hypothèses :]

#strong[\2. Règle de décision :]
]
#if notes [
#teacher-note([Exemple 2])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-32.png", width: 100%)], [
#strong[PDF d'origine, p.~32]

$H_0 : mu = 1100$, $H_1 : mu < 1100$. On rejette $H_0$ si $z_0 < - z_alpha = - z_(0\,05) = - 1\,645$, où $Z_0 =\(overline(X) - 1100\)\/\(100\/sqrt(20)\)tilde.op cal(N)\(0\,1\)$ sous $H_0$. L'aire à gauche du seuil est de 5 %.
])
]
]

// PDF d’origine, p. 33
#course-page([Exemple 2 (suite)])[
#strong[\3. Calcul de la statistique observée :]

#strong[\4. Décision :] \ L'hypothèse nulle…

#strong[\5. Conclusion :] (dans les termes de l'étude) \ Au seuil de 5 %, le remboursement moyen …
]
#if notes [
#teacher-note([Exemple 2 (suite)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-33.png", width: 100%)], [
#strong[PDF d'origine, p.~33]

$z_0 =\(1060 - 1100\)\/\(100\/sqrt(20)\)= - 1\,79$. L'hypothèse nulle est rejetée car $- 1\,79 < - 1\,645$. Au seuil de 5 %, le remboursement moyen est significativement inférieur à 1100 \$ $arrow.r$ la compagnie fait de la fausse publicité.
])
]
]

// PDF d’origine, p. 34–35
#if not notes [
#course-page([Le seuil observé ou valeur-p d'un test (#emph[p-value])])[
#strong[Seuil observé ou valeur-p]

Le seuil observé d'un test, noté $alpha^(*)$, est la #strong[plus petite valeur de $alpha$] pour laquelle cet échantillon nous permettrait de rejeter $H_0$.

$alpha^(*)$ peut être vu comme la #strong[probabilité d'observer un autre échantillon « au moins aussi extrême » sous $H_0$].
]
]
#course-page([Le seuil observé ou valeur-p d'un test (#emph[p-value])])[
#strong[Seuil observé ou valeur-p]

Le seuil observé d'un test, noté $alpha^(*)$, est la #strong[plus petite valeur de $alpha$] pour laquelle cet échantillon nous permettrait de rejeter $H_0$.

$alpha^(*)$ peut être vu comme la #strong[probabilité d'observer un autre échantillon « au moins aussi extrême » sous $H_0$].

$ #box(stroke: black, inset: 3pt, [$ upright("On rejette ") H_0 upright(" au seuil ") alpha quad arrow.l.r.double quad alpha^(*) lt.eq alpha . $]) $
]
#if notes [
#teacher-note([Le seuil observé ou valeur-p d'un test (#emph[p-value])])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-35.png", width: 100%)], [
#strong[PDF d'origine, p.~34--35]

« Extrême » dans le sens de $H_1$ ! Exemple : $alpha^(*) = 0\,03$ donne un rejet à 5 %, mais pas à 1 %.
])
]
]

// PDF d’origine, p. 36–38
#if not notes [
#course-page([Interprétation du seuil observé])[
$alpha^(*)$ peut s'interpréter comme #strong[une mesure de la compatibilité entre $H_0$ et les observations], c'est la significativité statistique du test.
]
]
#if not notes [
#course-page([Interprétation du seuil observé])[
$alpha^(*)$ peut s'interpréter comme #strong[une mesure de la compatibilité entre $H_0$ et les observations], c'est la significativité statistique du test.

Plus la valeur-p est faible, moins notre échantillon semble plausible sous $H_0$.
]
]
#course-page([Interprétation du seuil observé])[
$alpha^(*)$ peut s'interpréter comme #strong[une mesure de la compatibilité entre $H_0$ et les observations], c'est la significativité statistique du test.

Plus la valeur-p est faible, moins notre échantillon semble plausible sous $H_0$.

#strong[Attention!] La valeur-p ne donne pas d'information sur la distance entre $mu_0$ et le « vrai » $mu$ (ou n'importe quel paramètre d'intérêt).
]
#if notes [
#teacher-note([Interprétation du seuil observé])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-38.png", width: 100%)], [
#strong[PDF d'origine, p.~36--38]

$alpha^(*)$ petit : échantillon peu plausible sous $H_0$ $arrow.r$ on rejette $H_0$. Significatif $eq.not$ important ! Si $n$ est très grand, $alpha^(*)$ peut être petit même si $mu$ est très proche de $mu_0$. Attention : $alpha^(*)$ n'est pas la probabilité que $H_0$ soit vraie.
])
]
]

// PDF d’origine, p. 39
#course-page([Exemple 1 (retour)])[
Retournons à l'exemple sur la concentration de mercure. Si la concentration moyenne observée pour les 10 prélèvements est de 0,111 ppm, quel est le seuil observé du test?

#align(center)[#illustration(image("figures/mercure.png"), w: 70%, h: 186pt)]
]
#if notes [
#teacher-note([Exemple 1 (retour)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-39.png", width: 100%)], [
#strong[PDF d'origine, p.~39]

$H_0 : mu = 0\,1$, $H_1 : mu > 0\,1$. Le seuil observé est l'aire sous la courbe de $H_0$ à droite de $overline(x) = 0\,111$, la probabilité d'observer un autre échantillon « au moins aussi extrême » sous $H_0$.
])
]
]

// PDF d’origine, p. 40
#course-page([Exemple 1 (suite)])[
Sous $H_0$, $overline(X) tilde.op cal(N)\(0\,1\,0\,02^2\/10\)$. $ alpha^(*) & = upright(P)\(overline(X) > 0\,111 divides mu = 0\,1\)\
 & = upright(P) #h(-1em) (frac(overline(X) - 0\,1, 0\,02\/sqrt(10)) > frac(0\,111 - 0\,1, 0\,02\/sqrt(10)))\
 & = upright(P)\(Z_0 > 1\,74\)\,#h(2em) Z_0 tilde.op cal(N)\(0\,1\)\
 & = 1 - 0\,9591 = 0\,041 . $ Au seuil $alpha = 0\,05$, on rejette $H_0$ car $alpha^(*) = 0\,041 < 0\,05$. \ Au seuil $alpha = 0\,01$, on ne rejette pas $H_0$ car $alpha^(*) = 0\,041 > 0\,01$.
]

// PDF d’origine, p. 41
#course-page([])[
$H_0 : mu = mu_0$,   $H_1 : mu > mu_0$,   au seuil $alpha = 5 thin %$.

On rejette si $z_0 > z_(0\,05)$.

#align(center)[#illustration(image("figures/figure-06.svg"), w: 83%, h: 175pt)]

Comme $z_0^(\(1\)) < z_(0\,05)$ ($alpha_1^(*) > 5 thin %$), on ne rejette pas $H_0$. \ Comme $z_0^(\(2\)) > z_(0\,05)$ ($alpha_2^(*) < 5 thin %$), on rejette $H_0$.
]

// PDF d’origine, p. 42
#course-page([])[
#strong[QUIZ!]

Vous faites un test sur 20 observations pour confronter les hypothèses $H_0 : mu = 5$ et $H_1 : mu < 5$. Vous obtenez un seuil observé (valeur-p) de 0,09. \ Vrai, faux ou manque d'information?

+ La moyenne échantillonnale est inférieure à 5.

+ Vous rejetez $H_0$ au seuil de 5 %.

+ Vous rejetez $H_0$ au seuil de 10 %.

+ Vous rejetez $H_0 : mu = 4$ contre $H_1 : mu < 4$ au seuil de 5 %.

+ Vous rejetez $H_0 : mu = 6$ contre $H_1 : mu < 6$ au seuil de 5 %.

+ Vous refaites l'expérience avec 40 observations. Vous obtenez la même moyenne échantillonnale. Votre seuil observé est alors plus élevé que 0,09 pour le test $H_0 : mu = 5$ contre $H_1 : mu < 5$.
]
#if notes [
#teacher-note([Page 42])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-42.png", width: 100%)], [
#strong[PDF d'origine, p.~42]

Réponses manuscrites : 1. Vrai, $alpha^(*) < 0\,5 arrow.r.double z_0 < 0 arrow.r.double overline(x) < 5$. 2. Faux, $0\,09 > 0\,05$. 3. Vrai, $0\,09 < 0\,10$. 4. Faux, $alpha^(*) > 0\,09 > alpha$. 5. Manque d'information : $alpha^(*) < 0\,09$, mais est-elle inférieure à $0\,05$? 6. Faux, $n$ augmente donc $\|z_0\|$ augmente et $alpha^(*)$ diminue.
])
]
]

// PDF d’origine, p. 43
#course-page([])[
#columns((0.53fr, 0.46fr,), [#illustration(image("figures/figure-07.svg"), w: 83%, h: 175pt)], [$cal(N)\(5\,sigma^2\/20\)$ : $H_0$ originale. \ $cal(N)\(4\,sigma^2\/20\)$ : nouveau $H_0$. \ Q4 : $alpha^(*) > 0\,09 > 0\,05$. On ne rejette pas. #strong[Faux.]])

#columns((0.53fr, 0.46fr,), [#illustration(image("figures/figure-08.svg"), w: 83%, h: 175pt)], [$cal(N)\(5\,sigma^2\/20\)$ : $H_0$ originale. \ $cal(N)\(6\,sigma^2\/20\)$ : nouveau $H_0$. \ Q5 : $alpha^(*) < 0\,09$. Est-elle inférieure à $0\,05$? Cela dépend de $sigma\/sqrt(n)$, inconnu. #strong[Manque d'info.]])
]

// PDF d’origine, p. 44
#course-page([])[
Q6 : $n = 40$ donne une variance de $overline(X)$ plus petite et une courbe plus étroite.

#align(center)[#illustration(image("figures/figure-09.svg"), w: 83%, h: 175pt)]

Même $overline(x)$ : $\|z_0\|$ plus grand, donc $alpha^(*) < 0\,09$. #strong[Faux.]
]

// PDF d’origine, p. 45
#course-page([Formules pour le seuil observé])[
De la définition du seuil observé $alpha^(*)$, on peut facilement déduire les formules générales suivantes (pour le cas 1 : loi normale, $sigma^2$ connue) :

- Pour $H_0 : mu = mu_0$ contre $H_1 : mu eq.not mu_0$ : \ $alpha^(*) = upright(P)\(\|Z\|>\|z_0\|\)= 2 thin upright(P)\(Z >\|z_0\|\)$. (on note parfois $z_(o b s)$ au lieu de $z_0$ pour la valeur observée de la statistique.)

- Pour $H_0 : mu = mu_0$ contre $H_1 : mu > mu_0$ : \ $alpha^(*) = upright(P)\(Z > z_0\)$.

- Pour $H_0 : mu = mu_0$ contre $H_1 : mu < mu_0$ : \ $alpha^(*) = upright(P)\(Z < z_0\)$.
]
#if notes [
#teacher-note([Formules pour le seuil observé])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-45.png", width: 100%)], [
#strong[PDF d'origine, p.~45]

Schémas des aires : bilatéral, les deux queues au-delà de $-\|z_0\|$ et $\|z_0\|$ \; à droite, l'aire au-dessus de $z_0$ \; à gauche, l'aire au-dessous de $z_0$.
])
]
]

// PDF d’origine, p. 46
#course-page([Exemple 2 (suite)])[
Quel est le seuil observé du test réalisé sur la moyenne des remboursements d'impôts?
]
#if notes [
#teacher-note([Exemple 2 (suite)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-46.png", width: 100%)], [
#strong[PDF d'origine, p.~46]

$alpha^(*) = upright(P)\(Z < - 1\,79\)$ où $Z tilde.op cal(N)\(0\,1\)$. Donc $alpha^(*) = 1 - Phi\(1\,79\)= 1 - 0\,9633 = 0\,037$. Comme $0\,037 < 0\,05$, on rejette $H_0$ au seuil de 5 %, mais pas au seuil de 1 % puisque $0\,037 > 0\,01$.
])
]
]

]
