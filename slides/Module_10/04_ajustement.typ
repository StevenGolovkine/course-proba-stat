#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 42
#divider[Qualité de l'ajustement]

// PDF d’origine, p. 43
#course-page([Rappel de la corrélation])[
On pourrait montrer que #strong[$beta_1 = 0 arrow.l.r.double rho = 0$],

alors dans une relation linéaire, il n'y a corrélation que si la pente est différente de zéro.
]
#if notes [
#teacher-note([Rappel de la corrélation])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-43.png", width: 100%)], [
#strong[PDF d'origine, p.~43]

$rho = "Cov"\(X\,Y\)\/\(sigma_X sigma_Y\)$, avec $- 1 lt.eq rho lt.eq 1$. La corrélation mesure la force du lien linéaire. $beta_1 = "Cov"\(X\,Y\)\/upright(V)\(X\)= rho thin sigma_Y\/sigma_X$. La pente et $rho$ ont le même signe quand $sigma_X\,sigma_Y > 0$.
])
]
]

// PDF d’origine, p. 44
#course-page([Estimation de $rho$])[
On a $rho = beta_1 sigma_X\/sigma_Y$, alors il y a un lien entre les estimations de $beta_1$ et de $rho$.

$rho$ est estimé par le coefficient de corrélation échantillonnal $r$ (lui aussi compris entre $- 1$ et $1$) : $ hat(rho) = r = hat(beta)_1 s_X / s_Y = S_(X Y) / sqrt(S_(X X) S_(Y Y)) = frac(sum_(i = 1)^n\(X_i - overline(X)\)\(Y_i - overline(Y)\), sqrt(sum_(i = 1)^n\(X_i - overline(X)\)^2sum_(i = 1)^n\(Y_i - overline(Y)\)^2)) . $

#figure(
  align(center)[#table(
    columns: 4,
    align: (right,center,center,center,),
    [], [#illustration(image("figures/p44-1.png"), w: 70%, h: 77pt)], [#illustration(image("figures/p44-2.png"), w: 70%, h: 77pt)], [#illustration(image("figures/p44-3.png"), w: 70%, h: 77pt)],
    [$rho_(upright("simulé")) =$], [$0\,9$], [$- 0\,6$], [$0\,1$],
    [$r =$], [$0\,90$], [$- 0\,640$], [$0\,041$],
    [$R^2 =$], [$0\,809$], [$0\,409$], [$0\,0017$],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([Estimation de $rho$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-44.png", width: 100%)], [
#strong[PDF d'origine, p.~44]

$s_X^2 = S_(X X)\/\(n - 1\)$ et $s_Y^2 = S_(Y Y)\/\(n - 1\)$. Une corrélation positive correspond à une pente positive et une corrélation négative à une pente négative. Pour $\|r\|approx 1$, les points sont près d'une droite. Pour $r approx 0$, il n'y a pas de lien linéaire apparent.
])
]
]

// PDF d’origine, p. 45
#course-page([Le coefficient de détermination $R^2$])[
Est-ce que $X$ « explique bien » $Y$?

Le #underline[coefficient de détermination] ($R^2$), soit #strong[la proportion de la variabilité dans les $Y_i$ qui est expliquée par le modèle de régression] (donc par $X$), est une quantité très utilisée pour juger de la qualité d'un modèle de régression linéaire. $ R^2 & = upright(S S)_R / upright(S S)_T = frac(S_(X Y)^2\/S_(X X), S_(Y Y)) = S_(X Y) / S_(X X) S_(X Y) / S_(Y Y)\
 & = hat(beta)_1 S_(X Y) / S_(Y Y) = hat(beta)_1^(thin 2) S_(X X) / S_(Y Y) = r^2 . $
]
#if notes [
#teacher-note([Le coefficient de détermination $R^2$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-45.png", width: 100%)], [
#strong[PDF d'origine, p.~45]

$upright(S S)_T = sum_i\(Y_i - overline(Y)\)^2= S_(Y Y)$, $upright(S S)_R = sum_i\(hat(Y)_i - overline(Y)\)^2$, $upright(S S)_E = sum_i\(Y_i - hat(Y)_i\)^2$. La variabilité totale est la somme des parties expliquée et résiduelle. $0 lt.eq R^2 lt.eq 1$. Les croquis comparent $R^2 approx 1$ à un $R^2$ faible.
])
]
]

// PDF d’origine, p. 46
#course-page([Exemple 3 sur le $upright(V O)_2 italic(m a x)$])[
Coefficient de détermination :

Coefficient de corrélation échantillonnal :
]
#if notes [
#teacher-note([Exemple 3 sur le $upright(V O)_2 italic(m a x)$])[
#columns((.95fr, 1.05fr), [#image("figures/annotation-46.png", width: 100%)], [
#strong[PDF d'origine, p.~46]

$R^2 = upright(S S)_R\/upright(S S)_T = hat(beta)_1^2 S_(X X)\/\[\(n - 1\)s_Y^2\]= 514\,7\/784\,3 = 0\,656$. Le temps de course explique 65,6 % de la variabilité du $upright(V O)_2 italic(m a x)$ dans le modèle. $r = "signe"\(hat(beta)_1\)sqrt(R^2) = - 0\,810$. Autre calcul : $r = hat(beta)_1 thin s_X\/s_Y = - 0\,05103 sqrt(8593\,8\/34\,1) = - 0\,810$. Forte relation linéaire négative.
])
]
]

]
