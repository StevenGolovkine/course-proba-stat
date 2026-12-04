#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 41
#divider[Loi de Student]

// PDF d’origine, p. 42
#course-page([Loi de Student (loi $t_nu$)])[
- ressemble à la $cal(N)\(0\,1\)$, sauf qu'elle a des queues plus lourdes (des valeurs éloignées de 0 sont plus probables que sous la loi $cal(N)\(0\,1\)$).

- un seul paramètre appelé « degrés de liberté » (plus le nombre de degrés de liberté est faible, plus les queues sont lourdes).

#align(center)[#illustration(image("figures/student-queues.png"), w: 70%, h: 141pt)]
]
#if notes [
#teacher-note([Loi de Student (loi $t_nu$)])[
#strong[PDF d'origine, p.~42, diapo 28]

$nu$ est le nombre de degrés de liberté. Lorsque $nu$ augmente, $t_nu$ tend vers $cal(N)\(0\,1\)$. Le croquis compare $t_2$ et $cal(N)\(0\,1\)$ et signale des queues plus lourdes des deux côtés pour $t_2$.
]
]

// PDF d’origine, p. 43
#course-page([William Sealy Gosset alias Student])[
#figure(
  align(center)[#table(
    columns: 3,
    align: (center,center,center,),
    [\(1876-1937)], [Études en chimie], [Emploi à Dublin],
    [#illustration(image("figures/gosset.jpeg"), w: 70%, h: 118pt)], [#illustration(image("figures/oxford.jpeg"), w: 70%, h: 118pt)], [#illustration(image("figures/dublin.jpeg"), w: 70%, h: 131pt)],
  )]
  , kind: table
  )
]
#if notes [
#teacher-note([William Sealy Gosset alias Student])[
#strong[PDF d'origine, p.~43, diapo 29]

Publié en 1908 sous le pseudonyme « Student » (petits échantillons à la brasserie Guinness).
]
]

// PDF d’origine, p. 44–46
#if not notes [
#course-page([Propriétés de la loi $t$])[
- Si $T tilde.op t_nu$ (et $nu > 1$), alors $upright(E)\(T\)= 0$.

- Si $T tilde.op t_nu$ (et $nu > 2$), alors $upright(V)\(T\)= frac(nu, nu - 2)$.
]
]
#if not notes [
#course-page([Propriétés de la loi $t$])[
- Si $T tilde.op t_nu$ (et $nu > 1$), alors $upright(E)\(T\)= 0$.

- Si $T tilde.op t_nu$ (et $nu > 2$), alors $upright(V)\(T\)= frac(nu, nu - 2)$.

- Si $Z tilde.op cal(N)\(0\,1\)$,   $K tilde.op chi_nu^2$,   $Z$ et $K$ sont indépendantes, $ upright("alors") #h(2em) Z / sqrt(K\/nu) tilde.op t_nu $
]
]
#course-page([Propriétés de la loi $t$])[
- Si $T tilde.op t_nu$ (et $nu > 1$), alors $upright(E)\(T\)= 0$.

- Si $T tilde.op t_nu$ (et $nu > 2$), alors $upright(V)\(T\)= frac(nu, nu - 2)$.

- Si $Z tilde.op cal(N)\(0\,1\)$,   $K tilde.op chi_nu^2$,   $Z$ et $K$ sont indépendantes, $ upright("alors") #h(2em) Z / sqrt(K\/nu) tilde.op t_nu $

- Si $X_1\,dots.h\,X_n$ sont i.i.d. $cal(N)\(mu\,sigma^2\)$, alors $ frac(overline(X) - mu, S\/sqrt(n)) tilde.op t_(n - 1) . $
]
#if notes [
#teacher-note([Propriétés de la loi $t$])[
#strong[PDF d'origine, p.~46, diapo 30]

Lorsque la variance est définie, elle est supérieure à 1 et tend vers 1 lorsque $nu arrow.r + oo$. Pour le dernier point, $ Z = frac(overline(X) - mu, sigma\/sqrt(n)) tilde.op cal(N)\(0\,1\)\,#h(2em) K = frac(\(n - 1\)S^2, sigma^2) tilde.op chi_(n - 1)^2 . $ Ici, $nu = n - 1$ et $Z$ et $K$ sont indépendantes.
]
]

// PDF d’origine, p. 47
#course-page([Pourquoi $frac(overline(X) - mu, S\/sqrt(n)) tilde.op t_(n - 1)$?])[
$ Z / sqrt(K\/nu) & = frac(overline(X) - mu, sigma\/sqrt(n)) / sqrt(frac(\(n - 1\)S^2, sigma^2) #scale(x: 120%, y: 120%)[\/]\(n - 1\)) = frac(overline(X) - mu, sigma\/sqrt(n)) / sqrt(S^2\/sigma^2) = frac(overline(X) - mu, sigma\/sqrt(n)) dot.op sigma / S\
 & = frac(overline(X) - mu, S\/sqrt(n)) tilde.op t_(n - 1) . $ $sigma$ s'annule! $arrow.r$ Utilisable quand $sigma$ est inconnu.

$n - 1$ d.d.l. : ceux de $S^2$ (ou de $K$).
]

// PDF d’origine, p. 48
#course-page([Table de la loi de Student])[
#align(center)[#illustration(image("figures/figure-06.svg"), w: 100%, h: 361pt)]
]
#if notes [
#teacher-note([Table de la loi de Student])[
#strong[PDF d'origine, p.~48, diapo 31]

$t_(alpha\;nu)$ est le quantile tel que $upright(P)\(T > t_(alpha\;nu)\)= alpha$, où $T tilde.op t_nu$. Pour l'exemple 4, $2\,896 < 3 < 3\,355$ entraîne $upright(P)\(T > 3\)in\]0\,005\;0\,01\[$ pour $T tilde.op t_8$. Par symétrie, $upright(P)\(T < - 1\,860\)= 0\,05 = upright(P)\(T > 1\,860\)$.
]
]

// PDF d’origine, p. 49
#course-page([Exemple 4])[
On effectue 9 forages sur un terrain afin de déterminer la profondeur à laquelle un certain minerai peut être extrait.

- $X_i =$ profondeur du minerai lors du forage $i$.

- On suppose que les $X_i$ sont i.i.d. $cal(N)\(mu\,sigma^2\)$.

Quelle est la probabilité que la moyenne échantillonnale soit supérieure à la vraie moyenne $mu$ par plus d'un écart-type échantillonnal?
]
#if notes [
#teacher-note([Exemple 4])[
#strong[PDF d'origine, p.~49, diapo 32]

Pour $n = 9$, $frac(overline(X) - mu, S\/sqrt(n)) = sqrt(n)\(overline(X) - mu\)\/S$. $ upright(P)\(overline(X) > mu + S\) & = upright(P)\(overline(X) - mu > S\)= upright(P)\(\(overline(X) - mu\)\/S > 1\)\
 & = upright(P) #h(-1em) (frac(overline(X) - mu, S\/sqrt(n)) > sqrt(n)) = upright(P)\(T > sqrt(9)\)= upright(P)\(T > 3\)\,#h(2em) T tilde.op t_8 . $ D'où $upright(P)\(T > 3\)in\]0\,005\;0\,01\[$ (table à 8 d.d.l. : $t_(0\,01\;8) = 2\,896$, $t_(0\,005\;8) = 3\,355$).
]
]

// PDF d’origine, p. 50
#divider[Réponses des exemples]

// PDF d’origine, p. 51
#course-page([Réponses des exemples])[
- #strong[Exemple 3 (four à peinture], $X tilde.op cal(N)\(197\,38\)$, $n = 20$#strong[)] : $frac(19 S^2, 38) tilde.op chi_19^2$\; \ $S > 7\,38 arrow.l.r.double chi_19^2 > 19 times 7\,38^2\/38 approx 27\,23$, #strong[donc] $upright(P)\(S > 7\,38\)approx 0\,10$ #strong[\(table du khi-carré, 19 d.l., puisque] $chi_(0\,10\;19)^2 = 27\,204$#strong[)].

- #strong[Exemple 4 (9 forages], $X_i$ #strong[i.i.d.] $cal(N)\(mu\,sigma^2\)$#strong[)] : $T = frac(overline(X) - mu, S\/sqrt(n)) tilde.op t_8$\; #strong[l'événement] $overline(X) - mu > S$ #strong[équivaut à] $T > sqrt(9) = 3$, #strong[donc] $upright(P)\(T_8 > 3\)$ #strong[est entre] $0\,005$ #strong[et] $0\,01$ #strong[\(table de Student, 8 d.l.), soit environ] $0\,01$.
]
#if notes [
#teacher-note([Réponses des exemples])[
#strong[PDF d'origine, p.~51, diapo 34]

Vérification (logiciel) indiquée sur la diapositive : $upright(P)\(chi_19^2 > 27\,23\)= 0\,0994$ et $upright(P)\(T_8 > 3\)= 0\,0085 in\]0\,005\;0\,01\[$.
]
]

// PDF d’origine, p. 52
#course-page([Bibliographie])[
Ce document est rédigé avec Beamer ainsi qu'une classe \.cls fournie par Jérôme Soucy. Les diapositives sont adaptées des diapositives créées par Thierry Duchesne et Emmanuelle Reny-Nolin pour le cours STT-1900. Les graphiques proviennent de ces mêmes diapositives.

Pour signaler une erreur dans ce document, veuillez écrire à l'adresse : #link("mailto:julien.miron@mat.ulaval.ca")[julien.miron\@mat.ulaval.ca].
]

]
