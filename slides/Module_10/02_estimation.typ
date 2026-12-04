#import "../theme.typ": *
#let vo-table = {
  set text(size: 12pt)
  let rows = csv("figures/vo2.csv").slice(1)
  align(center, table(columns: 3, align: (center, right, right), inset: (x: 5pt, y: 0.5pt), stroke: none, table.header([Sujet], [Volume max. d’O₂ ($Y$)], [Temps en secondes ($X$)]), ..rows.flatten()))
}
#let contenu(notes: false) = [
// PDF d’origine, p. 15
#course-page([Estimation des paramètres $beta_0$ et $beta_1$])[
$beta_0$ et $beta_1$ : paramètres de valeurs inconnues.

$hat(beta)_0$ et $hat(beta)_1$ : estimateurs des paramètres, obtenus en minimisant la partie inexpliquée de $Y$ (la fluctuation aléatoire) : $ upright(S S)_E = sum_(i = 1)^n e_i^2 = sum_(i = 1)^n\(Y_i - hat(Y)_i\)^2= sum_(i = 1)^n\(Y_i - hat(beta)_0 - hat(beta)_1 X_i\)^2\, $ où

- $hat(Y)_i = hat(beta)_0 + hat(beta)_1 X_i$ est la $i^(upright(e))$ #strong[valeur ajustée], ou #strong[valeur prédite] (la partie de $Y_i$ expliquée par le modèle)

- $e_i = Y_i - hat(Y)_i$ est le $i^(upright(e))$ #strong[résidu] (la partie de $Y_i$ inexpliquée par le modèle).
]
#if notes [
#teacher-note([Estimation des paramètres $beta_0$ et $beta_1$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-15.png", width: 100%)], [
#strong[PDF d'origine, p.~15]

La partie inexpliquée correspond aux résidus $e_i$. Minimiser la somme de leurs carrés donne la méthode des moindres carrés.
])
]
]

// PDF d’origine, p. 16
#course-page([])[
#columns((0.70fr, 0.26fr,), [#illustration(image("figures/figure-01.svg"), w: 83%, h: 175pt)], [On choisit $hat(beta)_0$ et $hat(beta)_1$ qui minimisent $ upright(S S)_E = sum_i e_i^2 . $])
]

// PDF d’origine, p. 17
#course-page([Problème de minimisation])[
En annulant les dérivées de $upright(S S)_E$ par rapport à $hat(beta)_0$ et $hat(beta)_1$, on obtient $ #box(stroke: black, inset: 3pt, [$ hat(beta)_1 & = S_(X Y) / S_(X X)\
hat(beta)_0 & = overline(Y) - hat(beta)_1 overline(X) $]) $ où $ S_(X X) & = sum_(i = 1)^n\(X_i - overline(X)\)^2=\(n - 1\)s_X^2 = sum_(i = 1)^n X_i^2 - n overline(X)^2\,\
S_(X Y) & = sum_(i = 1)^n\(X_i - overline(X)\)\(Y_i - overline(Y)\)= sum_(i = 1)^n\(X_i - overline(X)\)Y_i = sum_(i = 1)^n X_i Y_i - n overline(X) overline(Y) . $
]
#if notes [
#teacher-note([Problème de minimisation])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-17.png", width: 100%)], [
#strong[PDF d'origine, p.~17]

Les deux dérivées partielles de $upright(S S)_E$ sont nulles au minimum. On retrouve $s_X^2 = sum_i\(X_i - overline(X)\)^2\/\(n - 1\)$. La droite estimée passe toujours par $\(overline(X)\,overline(Y)\)$, car $overline(Y) = hat(beta)_0 + hat(beta)_1 overline(X)$.
])
]
]

// PDF d’origine, p. 18
#course-page([Exemple 1 : Absorption d'oxygène chez 24 hommes qui courent 3,2 km])[
#columns((0.46fr, 0.51fr,), [#vo-table], [#illustration(image("figures/p18-1.png"), w: 97%, h: 182pt)])
]
#if notes [
#teacher-note([Exemple 1 : Absorption d'oxygène chez 24 hommes qui courent 3,2 km])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-18.png", width: 100%)], [
#strong[PDF d'origine, p.~18]

$Y = upright(V O)_2 italic(m a x)$, $X =$temps en secondes, $n = 24$. Plus le temps est long, plus le $upright(V O)_2 italic(m a x)$ est petit. La relation linéaire est décroissante. La droite annotée $hat(y) = 90\,7 - 0\,051 x$ passe par $\(macron(x)\,macron(y)\)$.
])
]
]

// PDF d’origine, p. 19
#course-page([Exemple 1 : Estimation des paramètres])[
On a effectué les calculs suivants : $ macron(x) = 826\,5 & s_X^2 = 8593\,8 & sum_(i = 1)^24 x_i y_i = 952 thin 885\
macron(y) = 48\,55 & s_Y^2 = 34\,1 &  $ Quelle est l'équation de la droite de régression estimée? $ hat(beta)_1 & = S_(X Y) / S_(X X)\
hat(beta)_0 & = overline(Y) - hat(beta)_1 overline(X)\
hat(Y) & = hat(beta)_0 + hat(beta)_1 X $
]
#if notes [
#teacher-note([Exemple 1 : Estimation des paramètres])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-19.png", width: 100%)], [
#strong[PDF d'origine, p.~19]

Avec les résumés affichés : $hat(beta)_1 = - 10 thin 152\,8\/197 thin 657\,4 approx - 0\,051$ et $hat(beta)_0 approx 90\,7$, d'où $hat(Y) = 90\,7 - 0\,051 X$. L'annotation avertit que $macron(y) = 48\,55$ est arrondi. Avec les données, elle donne $hat(beta)_1 = - 0\,05103$, $hat(beta)_0 = 90\,72$ et retient $hat(Y) = 90\,72 - 0\,0510 X$ pour la suite.
])
]
]

// PDF d’origine, p. 20
#course-page([Quiz : interprétation du modèle])[
#strong[QUIZ!]

- Jacques a couru les 3,2 km en 10 secondes de plus que Marc, mais ils n'ont pas mesuré leur $upright(V O)_2 italic(m a x)$. Quelle différence de $upright(V O)_2 italic(m a x)$ le modèle ajusté prédit-il entre les deux hommes?

- Vrai ou Faux : on peut dire que les hommes qui courent le 3,2 km en 0 seconde ont un $upright(V O)_2 italic(m a x)$ moyen de 90,7.
]
#if notes [
#teacher-note([Quiz : interprétation du modèle])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-20.png", width: 100%)], [
#strong[PDF d'origine, p.~20]

$hat(y)_J - hat(y)_M =\[90\,7 - 0\,051\(x_M + 10\)\]-\[90\,7 - 0\,051 x_M\]= - 0\,51$. Le $upright(V O)_2 italic(m a x)$ prédit de Jacques est 0,51 plus bas. En général, $Delta hat(y) = hat(beta)_1 Delta x$. Faux : 0 s est loin des temps observés, de 683 à 1045 s.
])
]
]

// PDF d’origine, p. 21
#course-page([Relation non significative entre $Y$ et $X$])[
Si le postulat de linéarité est respecté, alors #strong[une pente nulle pour la droite de régression ($beta_1 = 0$) signifie qu'il n'y pas d'association entre les variables $Y$ et $X$.]

Dans ce cas, la loi de $Y$ ne change pas avec la valeur de $X$ (la valeur moyenne de $Y$ est égale à $beta_0$ peu importe la valeur de $X$).

#align(center)[#illustration(image("figures/p21-1.jpeg"), w: 70%, h: 157pt)]
]
#if notes [
#teacher-note([Relation non significative entre $Y$ et $X$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-21.png", width: 100%)], [
#strong[PDF d'origine, p.~21]

$beta_1 = 0$ donne $upright(E)\(Y divides X\)= beta_0 + 0 dot.op X = beta_0$ pour tout $X$. Droite horizontale. L'annotation indique que connaître $X$ n'aide pas à prédire $Y$.
])
]
]

// PDF d’origine, p. 22
#course-page([Tests sur la significativité de la relation linéaire])[
Il existe deux approches équivalentes pour tester : $ H_0 : med beta_1 = 0 quad upright("vs") quad H_1 : med beta_1 eq.not 0 . $ Il s'agit du test $F$, basé sur l'analyse de la variance et du test $t$ sur $beta_1$.

#strong[Dans ce cours, nous ne verrons que le test $t$.]
]
#if notes [
#teacher-note([Tests sur la significativité de la relation linéaire])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-22.png", width: 100%)], [
#strong[PDF d'origine, p.~22]

$H_0$ correspond à l'absence de relation linéaire. Si on rejette $H_0$, on conclut à une relation linéaire significative. En RLS, $F = T_0^2$. Les deux tests donnent la même conclusion.
])
]
]

// PDF d’origine, p. 23
#course-page([Approche basée sur la loi $t$])[
On peut utiliser le fait que $ hat(beta)_1 = S_(X Y) / S_(X X) = frac(sum_(i = 1)^n\(X_i - overline(X)\)Y_i, sum_(i = 1)^n\(X_i - overline(X)\)^2) = sum_(i = 1)^n [frac(\(X_i - overline(X)\), sum_(i = 1)^n\(X_i - overline(X)\)^2)] Y_i $ est une combinaison linéaire des $Y_i$ $arrow.r.double$ $ hat(beta)_1 tilde.op N #h(-1em) (beta_1 \, sigma^2 / S_(X X)) quad arrow.l.r.double quad frac(hat(beta)_1 - beta_1, sqrt(sigma^2\/S_(X X))) tilde.op N\(0\,1\). $ Par contre, nous ne connaissons pas $sigma^2$. Il faut donc l'estimer.
]
#if notes [
#teacher-note([Approche basée sur la loi $t$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-23.png", width: 100%)], [
#strong[PDF d'origine, p.~23]

Dans la somme $sum_i a_i Y_i$, les poids $a_i =\(X_i - overline(X)\)\/S_(X X)$ sont constants. L'estimateur est sans biais, de variance $sigma^2\/S_(X X)$. On remplace $sigma^2$ par $hat(sigma)^2 = upright(M S)_E$.
])
]
]

// PDF d’origine, p. 24
#course-page([Estimation de $sigma^2$])[
Comme $sigma^2$ est la variance des erreurs du modèle $E_i = Y_i - beta_0 - beta_1 X_i$ que nous estimons par $e_i = y_i - hat(beta)_0 - hat(beta)_1 x_i$, nous utiliserons $ hat(sigma)^2 = upright(M S)_E = frac(upright(S S)_E, n - 2) . $ Nous en déduisons donc $ T_0 = frac(hat(beta)_1 - beta_1, sqrt(upright(M S)_E\/S_(X X))) tilde.op t_(n - 2) . $
]
#if notes [
#teacher-note([Estimation de $sigma^2$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-24.png", width: 100%)], [
#strong[PDF d'origine, p.~24]

$upright(S S)_E = sum_i e_i^2 = sum_i\(y_i - hat(y)_i\)^2$. On estime deux paramètres, d'où $n - 2$ degrés de liberté, contre $n - 1$ pour $s^2$. Sous $H_0 : beta_1 = 0$, $T_0 = hat(beta)_1\/sqrt(upright(M S)_E\/S_(X X))$. Rejeter si $\|T_0\|> t_(alpha\/2\;thin n - 2)$ ou si $alpha^(*) < alpha$.
])
]
]

// PDF d’origine, p. 25
#course-page([])[
Exemple $upright(V O)_2 italic(m a x)$  $H_0 : beta_1 = 0$ vs $H_1 : beta_1 eq.not 0$,   $alpha = 5 thin %$

#columns((0.55fr, 0.43fr,), [#strong[1) $upright(M S)_E$ : tableau d'ANOVA]

$upright(S S)_T =\(n - 1\)s_Y^2 = 23\(34\,1\)= 784\,3$ \ $upright(S S)_R = hat(beta)_1^2 S_(X X) =\(0\,05103\)^2\(197 thin 658\)= 514\,7$ \ $upright(S S)_E = upright(S S)_T - upright(S S)_R = 784\,3 - 514\,7 = 269\,6$

#figure(
  align(center)[#table(
    columns: 4,
    align: (left,right,right,right,),
    table.header([Source], [dl], [SS], [MS = SS/dl],),
    table.hline(),
    [Régression], [1], [514,7], [514,7],
    [Erreur], [$n - 2 = 22$], [269,6], [12,25],
    [Total], [$n - 1 = 23$], [784,3], [],
  )]
  , kind: table
  )

$upright(M S)_E = hat(sigma)^2 = 12\,25$], [#strong[2) Statistique du test] $ T_0 = hat(beta)_1 / sqrt(upright(M S)_E\/S_(X X)) = frac(- 0\,05103, sqrt(12\,25\/197 thin 658)) $ $#hide[T_0] = frac(- 0\,05103, 0\,00787) = - 6\,48$.

#strong[3) Décision]

$\|T_0\|= 6\,48 > t_(0\,025\;thin 22) = 2\,074$. \ On rejette $H_0$ ($alpha^(*) approx 0\,000002 < 0\,05$).])

Conclusion : relation linéaire significative entre temps et $upright(V O)_2 italic(m a x)$.

Test $F$ : $F = upright(M S)_R\/upright(M S)_E = 514\,7\/12\,25 = 42\,0 = T_0^2$. Même conclusion.
]

]
