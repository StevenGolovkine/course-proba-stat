#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 25
#course-page([Mesures de dispersion])[
Deux types d'asphalte peuvent avoir des durées de vie moyennes ou médianes très similaires, mais la durée de vie d'un type d'asphalte serait beaucoup plus variable que l'autre.

En plus des mesures de position, une autre caractéristique importante d'une distribution est la #strong[dispersion des valeurs autour du centre de la distribution]. #illustration(image("figures/figure-04.svg"), w: 95%, h: 235pt)
]

// PDF d’origine, p. 26
#course-page([Étendue échantillonnale])[
La mesure la plus simple de la dispersion des données :

#strong[Étendue échantillonnale]

Différence entre les valeurs maximale et minimale d'un échantillon : $ R = x_(\(n\)) - x_(\(1\)) $

- Ne tient compte que des 2 valeurs les plus extrêmes

- Pas de lien avec les mesures de tendance centrale
]
#if notes [
#teacher-note([Étendue échantillonnale])[
#strong[PDF d'origine, p.~26, diapo 21]

$R = max - min$. Cette mesure est très sensible aux valeurs extrêmes. Dans l'exemple 3, $R = x_(\(11\)) - x_(\(1\)) = 17 - 1 = 16$.
]
]

// PDF d’origine, p. 27
#course-page([Variance échantillonnale])[
#strong[Variance et écart-type échantillonnaux]

La #strong[variance échantillonnale] d'un échantillon $x_1\,dots.h\,x_n$ est donnée par $ s^2 = frac(1, n - 1) sum_(i = 1)^n\(x_i - macron(x)\)^2. $ L'#strong[écart-type échantillonnal] est $s = sqrt(s^2)$.

Un truc pour calculer $s^2$ plus rapidement : $ s^2 = frac(1, n - 1) sum_(i = 1)^n\(x_i - macron(x)\)^2= frac(1, n - 1) [sum_(i = 1)^n x_i^2 - n \( macron(x)^(thin 2) \)] . $
]
#if notes [
#teacher-note([Variance échantillonnale])[
#strong[PDF d'origine, p.~27, diapo 22]

Le dénominateur est $n - 1$, et non $n$ (l'annotation renvoie à l'absence de biais de $s^2$, module 7). $s$ a les mêmes unités que les $x_i$. L'application à l'exemple 3 suit deux pages plus loin.
]
]

// PDF d’origine, p. 28
#course-page([Écart interquartile])[
Une mesure alternative de dispersion est l'#strong[écart interquartile].

#strong[Écart interquartile]

L'écart interquartile d'un échantillon est la distance entre le $1^(upright(e r))$ et le $3^(upright(e))$ quartiles : $ upright(E I Q) = Q_3 - Q_1 = q_(0\,75) - q_(0\,25) $

- L'EIQ est l'étendue de la moitié centrale des données

- Loi normale : l'EIQ vaut environ $1\,34 sigma$ \ (à vérifier en exercice!)

- Exemple 3 : l'étendue vaut $R = 16$, \ l'écart-type échantillonnal est de $s = 5\,9$, \ l'écart interquartile est $upright(E I Q) = 14 - 2\,5 = 11\,5$
]
#if notes [
#teacher-note([Écart interquartile])[
#strong[PDF d'origine, p.~28, diapo 23]

Les annotations donnent $Q_1 = mu - 0\,6745 sigma$, $Q_3 = mu + 0\,6745 sigma$, puis $upright(E I Q) = 1\,349 sigma$. Les calculs de l'exemple 3 sont sur la page suivante.
]
]

// PDF d’origine, p. 29
#course-page([Exemple 3 (suite)])[
$1\,2\,2\,4\,4\,5\,9\,11\,15\,15\,17$  ($n = 11$) $ R & = x_(\(11\)) - x_(\(1\)) = 17 - 1 = 16\
macron(x) & = 85 / 11 = 7\,727 &  & \(tilde(x) = 5 < macron(x) : med upright("asymétrie à droite")\)\
sum x_i^2 & = 1^2 + 2^2 + 2^2 + dots.h.c + 17^2 = 1007\
s^2 & = frac(1, n - 1) [sum x_i^2 - n macron(x)^2] = 1 / 10 [1007 - 11 \( 7 \, 727 \)^2]\
 & = frac(1007 - 656\,82, 10) = 35\,02\
s & = sqrt(35\,02) = 5\,92 tilde.eq 5\,9 &  & upright("Sensible aux données extrêmes")\
upright(E I Q) & = Q_3 - Q_1 = 14 - 2\,5 = 11\,5 &  & \(Q_1\,Q_3 : med upright("exemple 3")\) $
]

]
