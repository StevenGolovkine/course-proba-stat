#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 56
#divider[Tests d'hypothèses sur la moyenne d'une distribution normale de variance inconnue]

// PDF d’origine, p. 57
#course-page([Cas 2 : Tests sur $mu$, loi normale, $sigma^2$ inconnue])[
Comment faire un test sur $mu$ si la variance est inconnue?

Le test basé sur $Z_0$ est inapproprié puisque l'erreur de type I qui serait commise serait supérieure à $alpha$.

Si la variance est inconnue, on utilise la statistique $ T_0 = frac(overline(X) - mu_0, S\/sqrt(n)) . $ Sous $H_0$, on sait que $T_0 tilde.op t_(n - 1)$.
]
#if notes [
#teacher-note([Cas 2 : Tests sur $mu$, loi normale, $sigma^2$ inconnue])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-57.png", width: 100%)], [
#strong[PDF d'origine, p.~57]

$mu_0$ est la valeur de $mu$ sous $H_0$. $S$ au lieu de $sigma$. Loi de Student à $n - 1$ degrés de liberté. $t_(alpha\;n - 1) > z_alpha$ car la loi $t$ a des queues plus épaisses que $cal(N)\(0\,1\)$. Avec les seuils normaux, on rejetterait $H_0$ trop souvent (vrai seuil $> alpha$).
])
]
]

// PDF d’origine, p. 58
#course-page([Règles de décision])[
Au seuil $alpha$, on rejette $H_0 : mu = mu_0$ …

- #underline[Test bilatéral ($H_1 : mu eq.not mu_0$) :]

  - on rejette $H_0$ si $\|t_0\|> t_(alpha\/2\;thin n - 1)$

  - $alpha^(*) = upright(P)\(\|t_(n - 1)\|>\|t_0\|\)= 2 thin upright(P)\(t_(n - 1) >\|t_0\|\)$

- #underline[Test unilatéral à droite ($H_1 : mu > mu_0$) :]

  - on rejette $H_0 : mu = mu_0$ si $t_0 > t_(alpha\;thin n - 1)$

  - $alpha^(*) = upright(P)\(t_(n - 1) > t_0\)$

- #underline[Test unilatéral à gauche ($H_1 : mu < mu_0$) :]

  - on rejette $H_0 : mu = mu_0$ si $t_0 < - t_(alpha\;thin n - 1)$.

  - $alpha^(*) = upright(P)\(t_(n - 1) < t_0\)$
]
#if notes [
#teacher-note([Règles de décision])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-58.png", width: 100%)], [
#strong[PDF d'origine, p.~58]

Bilatéral : les aires $alpha\/2$ sont au-delà des deux seuils $- t_(alpha\/2\;n - 1)$ et $t_(alpha\/2\;n - 1)$. Avec une table, on encadre $alpha^(*)$. Exemple unilatéral droit, $t_19$ et $t_0 = 1\,9$ : $1\,729 < 1\,9 < 2\,093$ (quantiles $t_(0\,05\;19)$ et $t_(0\,025\;19)$), donc $0\,025 < alpha^(*) < 0\,05$.
])
]
]

// PDF d’origine, p. 59–60
#if not notes [
#course-page([Seuils observés et puissance])[
#underline[Seuils observés :] \ Dans tous les cas, on peut énoncer la règle suivante :

#strong[On rejette $H_0$ si $alpha^(*) < alpha$.]

C'est le calcul de la valeur-p ($alpha^(*)$) qui change selon le test.
]
]
#course-page([Seuils observés et puissance])[
#underline[Seuils observés :] \ Dans tous les cas, on peut énoncer la règle suivante :

#strong[On rejette $H_0$ si $alpha^(*) < alpha$.]

C'est le calcul de la valeur-p ($alpha^(*)$) qui change selon le test.

#underline[Puissance :] \ Les calculs de puissance pour le cas 2 font appel à une loi $t$ #emph[décentrée] et ne seront donc #strong[pas couverts dans ce cours].
]
#if notes [
#teacher-note([Seuils observés et puissance])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-60.png", width: 100%)], [
#strong[PDF d'origine, p.~59--60]

À côté de $alpha^(*) < alpha$, l'annotation ajoute « ou $lt.eq$ ». Calcul de puissance avec la loi $t$ décentrée : hors programme.
])
]
]

// PDF d’origine, p. 61
#course-page([Exemple 4])[
Une fabrique achète régulièrement des transistors à un fournisseur. Les données passées montrent que le coefficient d'amplification de ces transistors avait une distribution normale de moyenne 155.

Lors d'un nouveau contrôle sur 20 transistors, on observe un coefficient d'amplification moyen de 152 et un écart-type de 10. Peut-on admettre, au seuil de 1 %, que le coefficient moyen a changé?

#strong[\1. Hypothèses :]

#strong[\2. Règle de décision :]
]
#if notes [
#teacher-note([Exemple 4])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-61.png", width: 100%)], [
#strong[PDF d'origine, p.~61]

$H_0 : mu = 155$ contre $H_1 : mu eq.not 155$. $T_0 =\(overline(X) - 155\)\/\(S\/sqrt(20)\)tilde.op t_19$ sous $H_0$. On rejette $H_0$ si $\|t_0\|> t_(alpha\/2\;n - 1) = t_(0\,005\;19) = 2\,861$. Aire de chaque queue : 0,005.
])
]
]

// PDF d’origine, p. 62
#course-page([Exemple 4 (suite)])[
#strong[\3. Calcul de la statistique observée :]

#strong[\4. Décision :] \ L'hypothèse nulle…

#strong[\5. Conclusion :] (dans les termes de l'étude) \ Au seuil de 1 %, le coefficient d'amplification moyen …
]
#if notes [
#teacher-note([Exemple 4 (suite)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-62.png", width: 100%)], [
#strong[PDF d'origine, p.~62]

$t_0 =\(152 - 155\)\/\(10\/sqrt(20)\)= - 1\,34$. L'hypothèse nulle n'est pas rejetée car $\|t_0\|= 1\,34 < 2\,861$. Le coefficient moyen n'a pas changé de façon significative (pas assez de preuves qu'il a changé). $alpha^(*) = 2 upright(P)\(t_19 >\|t_0\|\)= 2 upright(P)\(t_19 > 1\,34\)in\]0\,10\;0\,20\[$ ($approx 0\,196$), car $t_(0\,10\;19) = 1\,328 < 1\,34 < 1\,729 = t_(0\,05\;19)$.
])
]
]

// PDF d’origine, p. 63
#divider[Tests d'hypothèses sur la moyenne d'une loi inconnue]

// PDF d’origine, p. 64
#course-page([Cas 3 : Tests sur $mu$, loi inconnue, $n$ grand])[
Si la loi théorique des observations en cause est inconnue, comment faire un test sur la moyenne?

Si $n$ est grand (au moins 30), le test présenté au cas 1 peut être utilisé en remplaçant $sigma$ par l'écart-type échantillonnal $S$ dans la définition de $Z_0$.

Les probabilités d'erreur de type I et II ($alpha$ et $beta$) seront alors approximatives (car la loi normale est un modèle approximatif pour $overline(X)$ lorsque $n$ est grand).
]
#if notes [
#teacher-note([Cas 3 : Tests sur $mu$, loi inconnue, $n$ grand])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-64.png", width: 100%)], [
#strong[PDF d'origine, p.~64]

Par le TCL, $overline(X) approx cal(N)\(mu\,sigma^2\/n\)$. $Z_0 =\(overline(X) - mu_0\)\/\(S\/sqrt(n)\)approx cal(N)\(0\,1\)$. Mêmes règles de décision que le cas 1. Le dénominateur est $sigma\/sqrt(n)$ si $sigma^2$ est connue.
])
]
]

// PDF d’origine, p. 65
#divider[Tests d'hypothèses sur une proportion]

// PDF d’origine, p. 66
#course-page([Cas 4 : Tests sur $p$, loi de Bernoulli])[
On suppose que $X_1\,dots.h\,X_n$ i.i.d. loi $upright(B e r n o u l l i)\(p\)$, où $p$ est inconnue et où $n gt.eq 30$. Les hypothèses du test bilatéral seront : $ H_0 & : p = p_0\
H_1 & : p eq.not p_0 $ Par le théorème central limite (TCL), nous savons que sous $H_0$, $hat(p) approx cal(N) #h(-1em) (p_0 \, frac(p_0\(1 - p_0\), n))$ et donc $ Z_0 = frac(hat(p) - p_0, sqrt(p_0\(1 - p_0\)\/n)) approx cal(N)\(0\,1\) $ et nous rejetons $H_0$ si $\|z_0\|> z_(alpha\/2)$. \ Les tests unilatéraux se construisent de façon similaire.
]
#if notes [
#teacher-note([Cas 4 : Tests sur $p$, loi de Bernoulli])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-66.png", width: 100%)], [
#strong[PDF d'origine, p.~66]

$hat(p)$ est la proportion échantillonnale. Tests unilatéraux : pour $H_1 : p > p_0$, rejet si $z_0 > z_alpha$ \; pour $H_1 : p < p_0$, rejet si $z_0 < - z_alpha$. Règles du cas 1.
])
]
]

// PDF d’origine, p. 67
#divider[Tests d'hypothèses sur la variance]

// PDF d’origine, p. 68
#course-page([Cas 5 : Tests sur $sigma^2$, distribution normale])[
Si on veut contrôler la variabilité d'un procédé, on peut effectuer un test d'hypothèses portant sur la variance d'une distribution.

Ces tests sont relativement simples dans le cas où nous recueillons un #strong[échantillon aléatoire $X_1\,dots.h\,X_n$ issu d'une population $cal(N)\(mu\,sigma^2\)$].
]
#if notes [
#teacher-note([Cas 5 : Tests sur $sigma^2$, distribution normale])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-68.png", width: 100%)], [
#strong[PDF d'origine, p.~68]

Attention : ce test est très sensible à la normalité ! Pour des données non normales, le vrai seuil peut être très différent de $alpha$.
])
]
]

// PDF d’origine, p. 69–70
#if not notes [
#course-page([Test bilatéral])[
On suppose $X_1\,dots.h\,X_n$ un échantillon aléatoire d'une distribution $cal(N)\(mu\,sigma^2\)$ pour laquelle on veut tester $ H_0 : sigma^2 = sigma_0^2 upright(" contre ") H_1 : sigma^2 eq.not sigma_0^2 . $ On voudra rejeter $H_0$ lorsque $S^2$ sera éloignée de $sigma_0^2$, donc pour des valeurs éloignées de $n - 1$ pour la statistique $ U_0 = frac(\(n - 1\)S^2, sigma_0^2) . $
]
]
#course-page([Test bilatéral])[
On suppose $X_1\,dots.h\,X_n$ un échantillon aléatoire d'une distribution $cal(N)\(mu\,sigma^2\)$ pour laquelle on veut tester $ H_0 : sigma^2 = sigma_0^2 upright(" contre ") H_1 : sigma^2 eq.not sigma_0^2 . $ On voudra rejeter $H_0$ lorsque $S^2$ sera éloignée de $sigma_0^2$, donc pour des valeurs éloignées de $n - 1$ pour la statistique $ U_0 = frac(\(n - 1\)S^2, sigma_0^2) . $ Si $H_0$ est vraie, alors $U_0 tilde.op chi_(n - 1)^2$. \ Test de seuil $alpha$ : \ #strong[on rejette $H_0$ si $u_0 < chi_(1 - alpha\/2\;n - 1)^2$ ou si $u_0 > chi_(alpha\/2\;n - 1)^2$.]
]
#if notes [
#teacher-note([Test bilatéral])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-70.png", width: 100%)], [
#strong[PDF d'origine, p.~69--70]

$upright(E)\[U_0\]= n - 1$ sous $H_0$. Les deux queues de la loi du khi-deux ont une aire $alpha\/2$.
])
]
]

// PDF d’origine, p. 71
#course-page([Tests unilatéraux])[
Au seuil $alpha$, on rejette $H_0 : sigma^2 = sigma_0^2$ …

- #underline[Test unilatéral à droite ($H_1 : sigma^2 > sigma_0^2$) :]

  - on rejette $H_0 : sigma^2 = sigma_0^2$ si $u_0 > chi_(alpha\;n - 1)^2$

  - $alpha^(*) = upright(P)\(chi_(n - 1)^2 > u_0\)$

- #underline[Test unilatéral à gauche ($H_1 : sigma^2 < sigma_0^2$) :]

  - on rejette $H_0 : sigma^2 = sigma_0^2$ si $u_0 < chi_(1 - alpha\;n - 1)^2$.

  - $alpha^(*) = upright(P)\(chi_(n - 1)^2 < u_0\)$
]
#if notes [
#teacher-note([Tests unilatéraux])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-71.png", width: 100%)], [
#strong[PDF d'origine, p.~71]

Dans les croquis, $alpha$ est l'aire à droite de $chi_(alpha\;n - 1)^2$ pour le premier test et à gauche de $chi_(1 - alpha\;n - 1)^2$ pour le second.
])
]
]

// PDF d’origine, p. 72
#course-page([Exemple 5])[
On évalue une nouvelle machine pour remplir des sacs de sucre. La compagnie est prête à tolérer une variance de 7 g$""^2$. Un test sur 31 sacs donne une variance échantillonnale de 8,2 g$""^2$. La variance est-elle trop grande au seuil $alpha = 0\,05$?

#strong[\1. Hypothèses :]

#strong[\2. Règle de décision :]
]
#if notes [
#teacher-note([Exemple 5])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-72.png", width: 100%)], [
#strong[PDF d'origine, p.~72]

$H_0 : sigma^2 = 7$ contre $H_1 : sigma^2 > 7$. On rejette $H_0$ si $u_0 > chi_(alpha\;n - 1)^2 = chi_(0\,05\;30)^2 = 43\,77$. Sous $H_0$, $U_0 =\(n - 1\)S^2\/sigma_0^2 = 30 S^2\/7 tilde.op chi_30^2$.
])
]
]

// PDF d’origine, p. 73
#course-page([Exemple 5 (suite)])[
#strong[\3. Calcul de la statistique observée :]

#strong[\4. Décision :] \ L'hypothèse nulle…

#strong[\5. Conclusion :] (dans les termes de l'étude) \ Au seuil de 5 %, la variance des poids …
]
#if notes [
#teacher-note([Exemple 5 (suite)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-73.png", width: 100%)], [
#strong[PDF d'origine, p.~73]

$u_0 = 30 s^2\/7 = 30 times 8\,2\/7 = 35\,14$. On ne rejette pas $H_0$ car $35\,14 < 43\,77$. La variance n'est pas significativement supérieure à 7 g$""^2$ (pas de preuve que la variance est trop grande). $alpha^(*) = upright(P)\(chi_30^2 > 35\,14\)in\]0\,10\;0\,50\[$ ($approx 0\,237$) car $chi_(0\,50\;30)^2 = 29\,34 < 35\,14 < 40\,26 = chi_(0\,10\;30)^2$.
])
]
]

// PDF d’origine, p. 74
#divider[Lien entre intervalles de confiance et tests d'hypothèses bilatéraux]

// PDF d’origine, p. 75
#course-page([Intervalles de confiance et tests bilatéraux])[
Il existe une forte relation entre les intervalles de confiance et les tests bilatéraux.

L'examen des régions critiques des tests pour $H_0 : mu = mu_0$ vs $H_1 : mu eq.not mu_0$ montre que $ upright("On rejette ") H_0 : mu = mu_0\
upright("au seuil ") alpha quad arrow.l.r.double quad upright("L’intervalle de confiance pour ") mu\
upright("de niveau ") 1 - alpha\
upright("ne contient pas la valeur ") mu_0 . $ Idem pour $sigma^2$.
]
#if notes [
#teacher-note([Intervalles de confiance et tests bilatéraux])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-75.png", width: 100%)], [
#strong[PDF d'origine, p.~75]

On rejette $H_0$ si $\(overline(X) - mu_0\)\/\(sigma\/sqrt(n)\)> z_(alpha\/2)$ ou si $\(overline(X) - mu_0\)\/\(sigma\/sqrt(n)\)< - z_(alpha\/2)$. Cela équivaut à $mu_0 < overline(X) - z_(alpha\/2) sigma\/sqrt(n)$ ou $mu_0 > overline(X) + z_(alpha\/2) sigma\/sqrt(n)$. Ce sont les bornes de l'IC à $1 - alpha$ : $mu_0 in.not upright(I C)$.
])
]
]

// PDF d’origine, p. 76
#course-page([])[
#strong[QUIZ!]

À la suite d'une étude, on a calculé un intervalle de confiance à 99 % pour $mu$ : $\[2\,26 thin\;thin 3\,41\]$.

Vrai, faux ou manque d'information?

+ Au seuil de 1 %, on rejette $H_0 : mu = 3$ pour $H_1 : mu eq.not 3$.

+ Au seuil de 1 %, on rejette $H_0 : mu = 4$ pour $H_1 : mu eq.not 4$.

+ Au seuil de 5 %, on rejette $H_0 : mu = 3$ pour $H_1 : mu eq.not 3$.

+ Au seuil de 5 %, on rejette $H_0 : mu = 4$ pour $H_1 : mu eq.not 4$.
]
#if notes [
#teacher-note([Page 76])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-76.png", width: 100%)], [
#strong[PDF d'origine, p.~76]

\1. Faux, $3 in upright(I C)_(99 thin %)$. 2. Vrai, $4 in.not upright(I C)_(99 thin %)$. 3. Manque d'information : $upright(I C)_(95 thin %)$ inconnu, est-ce que $3$ lui appartient ? 4. Vrai, $4 in.not upright(I C)_(99 thin %) supset upright(I C)_(95 thin %)$. Rappel : IC à 95 % plus étroit que l'IC à 99 % (même centre $overline(x)$).
])
]
]

]
