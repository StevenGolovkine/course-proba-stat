#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 23
#course-page([Deux scénarios d'échantillonnage])[
On veut comparer deux types de bâtons de golf. On collecte 40 observations.

#underline[Scénario 1 :] \ 20 golfeurs frappent une balle avec le bâton A (on note la distance). \ 20 autres golfeurs frappent avec le bâton B (on note la distance). \ On note 40 observations indépendantes.

#underline[Scénario 2 :] \ 20 golfeurs frappent une balle avec chacun des bâtons A et B. \ On note 20 paires d'observations.

#underline[Lequel des scénarios est préférable]?
]
#if notes [
#teacher-note([Deux scénarios d'échantillonnage])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-23.png", width: 100%)], [
#strong[PDF d'origine, p.~23]

Scénario 1 : deux échantillons indépendants (cas 1, 2 ou 3). Scénario 2 : échantillons appariés (cas 4). Réponse manuscrite : scénario 2. On contrôle la variabilité entre les golfeurs : une différence significative sera due aux bâtons et non aux golfeurs.
])
]
]

// PDF d’origine, p. 24–25
#if not notes [
#course-page([Notion d'appariement])[
- #underline[Scénario 1] : #strong[Comment distinguer si la différence observée est due aux golfeurs ou aux bâtons?] \ $"Var"\(overline(X)_A - overline(X)_B\)$ risque d'être trop élevée pour conclure qu'un bâton est meilleur que l'autre.

- #underline[Scénario 2] : #strong[On contrôle la variabilité entre les golfeurs] en les faisant frapper avec les deux bâtons. \ S'il y a une différence significative, elle sera due aux bâtons et non à la variabilité entre golfeurs.
]
]
#course-page([Notion d'appariement])[
- #underline[Scénario 1] : #strong[Comment distinguer si la différence observée est due aux golfeurs ou aux bâtons?] \ $"Var"\(overline(X)_A - overline(X)_B\)$ risque d'être trop élevée pour conclure qu'un bâton est meilleur que l'autre.

- #underline[Scénario 2] : #strong[On contrôle la variabilité entre les golfeurs] en les faisant frapper avec les deux bâtons. \ S'il y a une différence significative, elle sera due aux bâtons et non à la variabilité entre golfeurs.

  #underline[Problème] : les $X_(A j)$ ne sont pas indépendants des $X_(B j)$. \ On ne peut pas utiliser les tests vus aux cas 1, 2 et 3.
]

// PDF d’origine, p. 26
#course-page([Cas 4 : Populations normales, échantillons appariés])[
Considérons plutôt les différences $D_j$ qui, elles, #strong[sont indépendantes] : $ D_1 & = X_(A 1) - X_(B 1)\
D_2 & = X_(A 2) - X_(B 2)\
 & med dots.v\
D_n & = X_(A n) - X_(B n) $
]
#if notes [
#teacher-note([Cas 4 : Populations normales, échantillons appariés])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-26.png", width: 100%)], [
#strong[PDF d'origine, p.~26]

$X_A tilde.op cal(N)\(mu_A\,sigma_A^2\)$, $X_B tilde.op cal(N)\(mu_B\,sigma_B^2\)$ et $D tilde.op cal(N)\(mu_D\,sigma_D^2\)$, où $mu_D = mu_A - mu_B$. Sous $H_0$, $mu_D = 0$. Attention : $sigma_D^2 eq.not sigma_A^2 + sigma_B^2$ ($X_(A j)$ et $X_(B j)$ dépendants).
])
]
]

// PDF d’origine, p. 27–28
#if not notes [
#course-page([Un échantillon de $n$ différences])[
Dans le cas de deux échantillons appariés, un test de $H_0 : mu_1 = mu_2$ est équivalent à tester $H_0 : mu_D = 0$ dans le cas #strong[d'un seul échantillon $D_1\,dots.h\,D_n$ d'une loi normale avec variance inconnue].

La statistique du test est donc $ T_0 = frac(overline(D), S_D\/sqrt(n)) tilde.op t_(n - 1) #h(2em) upright("sous ") H_0\, $ où $ overline(D) = 1 / n sum_(j = 1)^n D_j = 1 / n sum_(j = 1)^n\(X_(1 j) - X_(2 j)\)quad upright("et") quad S_D^2 = frac(1, n - 1) sum_(j = 1)^n\(D_j - overline(D)\)^2. $
]
]
#course-page([Un échantillon de $n$ différences])[
Dans le cas de deux échantillons appariés, un test de $H_0 : mu_1 = mu_2$ est équivalent à tester $H_0 : mu_D = 0$ dans le cas #strong[d'un seul échantillon $D_1\,dots.h\,D_n$ d'une loi normale avec variance inconnue].

La statistique du test est donc $ T_0 = frac(overline(D), S_D\/sqrt(n)) tilde.op t_(n - 1) #h(2em) upright("sous ") H_0\, $ où $ overline(D) = 1 / n sum_(j = 1)^n D_j = 1 / n sum_(j = 1)^n\(X_(1 j) - X_(2 j)\)quad upright("et") quad S_D^2 = frac(1, n - 1) sum_(j = 1)^n\(D_j - overline(D)\)^2. $ Le test bilatéral apparié rejette $H_0 : mu_D = 0$ au seuil $alpha$ si $\|t_0\|> t_(alpha\/2\,n - 1)$. On adapte la règle pour les tests unilatéraux.
]
#if notes [
#teacher-note([Un échantillon de $n$ différences])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-28.png", width: 100%)], [
#strong[PDF d'origine, p.~27--28]

Sous $H_0$, $overline(D) tilde.op cal(N)\(0\,sigma_D^2\/n\)$ et $overline(D)\/\(sigma_D\/sqrt(n)\)tilde.op cal(N)\(0\,1\)$. Comme $sigma_D$ est inconnu, on le remplace par $S_D$ et on obtient la loi $t_(n - 1)$.
])
]
]

// PDF d’origine, p. 29–31
#if not notes [
#course-page([Quelques remarques importantes])[
- C'est #strong[le contexte] qui détermine si les données sont appariées ou non.
]
]
#if not notes [
#course-page([Quelques remarques importantes])[
- C'est #strong[le contexte] qui détermine si les données sont appariées ou non.

- Si on analyse des données appariées sans tenir compte de l'appariement, on risque de diminuer grandement #strong[la significativité des données] (c.-à-d. de surestimer le seuil observé).
]
]
#course-page([Quelques remarques importantes])[
- C'est #strong[le contexte] qui détermine si les données sont appariées ou non.

- Si on analyse des données appariées sans tenir compte de l'appariement, on risque de diminuer grandement #strong[la significativité des données] (c.-à-d. de surestimer le seuil observé).

- Il est avantageux d'utiliser l'appariement dans une expérience #strong[quand les unités expérimentales sont hétérogènes].
]
#if notes [
#teacher-note([Quelques remarques importantes])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-31.png", width: 100%)], [
#strong[PDF d'origine, p.~29--31]

Voir le quiz après l'exemple 2. Exemple d'unités hétérogènes : les golfeurs.
])
]
]

// PDF d’origine, p. 32
#course-page([Exemple 2])[
On veut savoir si les étudiants de 16 ans sont aussi forts en mathématiques en juin qu'en septembre. On choisit 8 étudiants au hasard qui passent un examen similaire avant et après les vacances. Voici leurs résultats.

#figure(
  align(center)[#table(
    columns: 10,
    align: (left,right,right,right,right,right,right,right,right,right,),
    table.header([Étudiant], [1], [2], [3], [4], [5], [6], [7], [8], [Moyenne],),
    table.hline(),
    [Examen 1], [77], [74], [82], [73], [87], [69], [66], [81], [76,125],
    [Examen 2], [72], [68], [76], [68], [84], [68], [61], [76], [71,625],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Exemple 2])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-32.png", width: 100%)], [
#strong[PDF d'origine, p.~32]

$d_i = x_(1 i) - x_(2 i)$ : $5\,med 6\,med 6\,med 5\,med 3\,med 1\,med 5\,med 5$. $overline(d) = 4\,5$. $n = 8$ paires (mêmes étudiants), d'où des échantillons appariés.
])
]
]

// PDF d’origine, p. 33
#course-page([Exemple 2 (suite)])[
En supposant que les notes à chaque examen suivent une loi normale, que peut-on conclure sur la différence de moyennes entre le premier et le deuxième examen, au seuil $alpha = 0\,05$?
]
#if notes [
#teacher-note([Exemple 2 (suite)])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-33.png", width: 100%)], [
#strong[PDF d'origine, p.~33]

$H_0 : mu_1 = mu_2 arrow.l.r.double mu_D = 0$ \; $H_1 : mu_1 eq.not mu_2 arrow.l.r.double mu_D eq.not 0$. On rejette $H_0$ si $\|T_0\|> t_(alpha\/2\;n - 1) = t_(0\,025\;7) = 2\,365$, avec $T_0 = overline(D)\/\(S_D\/sqrt(n)\)tilde.op t_7$ sous $H_0$. Croquis : aire $0\,025$ dans chaque queue, seuils $- 2\,365$ et $2\,365$ et observation $t_0 = 7\,53$ à droite.
])
]
]

// PDF d’origine, p. 34
#course-page([Exemple 2 (suite)])[
$overline(d) = 76\,125 - 71\,625 = 4\,5$. $ s_D^2 & = frac(1, n - 1) sum\(d_i - overline(d)\)^2= 1 / 7 #scale(x: 120%, y: 120%)[\[]\(5 - 4\,5\)^2+ dots.h.c +\(5 - 4\,5\)^2#scale(x: 120%, y: 120%)[\]]\
 & = 20 / 7 = 2\,857 #h(2em) arrow.r #h(2em) s_D = 1\,690 . $ $ t_0 = frac(overline(d), s_D\/sqrt(n)) = frac(4\,5, 1\,690\/sqrt(8)) = 7\,53 . $ $alpha^(*) = 2 upright(P)\(t_7 > 7\,53\)< 2 dot.op 0\,0005 = 0\,001$ (car $t_(0\,0005\;7) = 5\,408 < 7\,53$).

Comme $\|t_0\|= 7\,53 > 2\,365$, on rejette $H_0$ au seuil de 5 %.

La note moyenne n'est pas la même : les étudiants sont moins forts en septembre (baisse moyenne estimée : 4,5 points).
]

// PDF d’origine, p. 35
#course-page([])[
#strong[QUIZ!]

Par erreur, vous faites l'analyse de l'exemple 2 comme s'il s'agissait d'échantillons indépendants avec variances égales.

+ Quelle est votre règle de rejet de $H_0$?

+ La valeur observée de la statistique du test est 1,28. Quelle est votre conclusion?
]
#if notes [
#teacher-note([Page 35])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-35.png", width: 100%)], [
#strong[PDF d'origine, p.~35]

Dans cette analyse, $T_0 =\(overline(X)_1 - overline(X)_2\)\/sqrt(S_p^2\(1\/8 + 1\/8\)) tilde.op t_14$. Rejeter $H_0$ si $\|T_0\|> t_(0\,025\;14) = 2\,145$. Ici $\|t_0\|= 1\,28 < 2\,145$, donc on ne rejette pas $H_0$. Conclusion différente de l'exemple 2 ($t_0 = 7\,53$, rejet). En ignorant l'appariement, la variabilité entre étudiants gonfle la variance : perte de puissance.
])
]
]

]
