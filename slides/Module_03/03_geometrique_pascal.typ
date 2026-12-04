#import "../theme.typ": *
#let contenu(notes: false) = [
// PDF d’origine, p. 17
#divider[Loi géométrique]

// PDF d’origine, p. 18
#course-page([Loi géométrique])[
On suppose

- une suite d'essais #strong[indépendants]\;

- chaque essai résulte en un succès ou un échec;

- la probabilité de succès #strong[à chaque essai] est $p$\;

- on arrête l'expérience lorsqu'on obtient #strong[un premier succès].

Soit $X$, le #strong[nombre total d'essais nécessaires] pour obtenir ce premier succès.

On dit que $X$ suit une loi géométrique avec probabilité de succès $p$, ce qu'on dénote $ X tilde.op upright(G acute(e) o m acute(e) t r i q u e)\(p\). $
]
#if notes [
#teacher-note([Loi géométrique])[
#strong[PDF d'origine, p.~18]

$X tilde.op upright(G acute(E) O)\(p\)$. Exemple : $\(0\,0\,0\,1\)arrow.r X = 4$.
]
]

// PDF d’origine, p. 19
#course-page([Loi géométrique])[
Si $X tilde.op upright(G acute(e) o m acute(e) t r i q u e)\(p\)$, $ p\(x\)= "P"\(X = x\)= "P"\(x - 1 upright(" échecs suivis de 1 succès")\) $ Donc, $ p\(x\)= cases(delim: "{", \(1 - p\)^(x - 1)p\, & x = 1\,2\,dots.h, 0\, & upright("sinon.")) $
]
#if notes [
#teacher-note([Loi géométrique])[
#strong[PDF d'origine, p.~19]

La suite $\(0\,0\,0\,dots.h\,0\,1\)$ contient $x - 1$ échecs suivis d'un succès. Par indépendance, la probabilité est $\(1 - p\)\(1 - p\)dots.h.c\(1 - p\)p$. $bb(R)_X = { 1\,2\,3\,dots.h }$.
]
]

// PDF d’origine, p. 20
#course-page([Loi géométrique])[
Vérifiez que $p\(x\)$ donnée plus haut est bien une fonction de probabilité.
]
#if notes [
#teacher-note([Loi géométrique])[
#strong[PDF d'origine, p.~20]

$p\(x\)=\(1 - p\)^(x - 1)p gt.eq 0$ car $0 < p lt.eq 1$. $ sum_(x = 1)^oo p\(x\) & = sum_(x = 1)^oo\(1 - p\)^(x - 1)p = p sum_(k = 0)^oo\(1 - p\)^k quad \(k = x - 1\)\
 & = p dot.op frac(1, 1 -\(1 - p\)) = p / p = 1 . $ Série géométrique avec $\|1 - p\|< 1$.
]
]

// PDF d’origine, p. 21
#course-page([Loi géométrique])[
#illustration(image("figures/figure-02.svg"), w: 95%, h: 235pt) Dans tous les cas :

- Les valeurs possibles sont tous les entier positifs $\(1\,2\,dots.h\,\)$.

- La fonction de probabilité est décroissante.

- Plus $p$ est grand, plus elle décroît rapidement.
]
#if notes [
#teacher-note([Loi géométrique])[
#strong[PDF d'origine, p.~21]

Les flèches désignent le premier bâton. À gauche : $p\(1\)= p = 0\,5$. À droite : $p\(1\)= p = 0\,1$.
]
]

// PDF d’origine, p. 22
#course-page([Loi géométrique])[
Si $X tilde.op upright(G acute(e) o m acute(e) t r i q u e)\(p\)$, alors $ "E"\(X\)= 1\/p #h(2em) #h(2em) "V"\(X\)=\(1 - p\)\/p^2 $ Preuve pour l'espérance : $ "E"\(X\) & = sum_x^oo x p\(x\)= sum_(x = 1)^oo x\(1 - p\)^(x - 1)p\
 & = [frac(d, d p) sum_(x = 1)^oo \( 1 - p \)^x] p\(- 1\)\
 & = - p thin frac(d, d p) frac(1 - p, p) = - p thin frac(\(- 1\)* p -\(1 - p\)* 1, p^2)\
 & = 1 / p $
]
#if notes [
#teacher-note([Loi géométrique])[
#strong[PDF d'origine, p.~22]

$frac(d, d p)\(1 - p\)^x= - x\(1 - p\)^(x - 1)$. Série géométrique : $sum_(x = 1)^oo\(1 - p\)^x=\(1 - p\)\/p$. Le numérateur donne $- p - 1 + p = - 1$. \ Ex. : $p = 0\,1 arrow.r.double "E"\(X\)= 10$ essais en moyenne.
]
]

// PDF d’origine, p. 23
#course-page([Propriété intéressante])[
La loi géométrique est #strong[la seule loi discrète sans mémoire], c'est-à-dire que $ "P"\[X > x + s divides X > s\]= "P"\[X > x\] $ pour tous $x\,s = 1\,2\,3\,dots.h$.

En d'autres mots, le nombre d'essais pour obtenir un succès ne dépend pas du nombre d'essais déjà effectués.
]
#if notes [
#teacher-note([Propriété intéressante])[
#strong[PDF d'origine, p.~23]

$"P"\(X > 12 divides X > 10\)= "P"\(X > 2\)$. \ Preuve : $"P"\(X > x\)=\(1 - p\)^x$ ($x$ échecs de suite). $ "P"\(X > x + s divides X > s\)= frac("P"\(X > x + s\), "P"\(X > s\)) = frac(\(1 - p\)^(x + s), \(1 - p\)^s) =\(1 - p\)^x= "P"\(X > x\). $
]
]

// PDF d’origine, p. 24
#divider[Loi binomiale négative (Pascal)]

// PDF d’origine, p. 25
#course-page([Loi binomiale négative (Pascal)])[
Comme pour la loi géométrique (essais #strong[indépendants], chaque essai résulte en un succès ou un échec, probabilité de succès #strong[à chaque essai] égale à $p$), mais on arrête l'expérience lorsqu'on obtient #strong[un $r$-ème succès] (plutôt qu'un premier succès).

Soit $X$, le #strong[nombre total d'essais nécessaires] pour obtenir ces $r$ succès.

On dit que $X$ suit une loi négative binomiale avec paramètres $r$ et $p$, ce qu'on dénote $ X tilde.op "NB"\(r\,p\). $ À noter, le livre utilise le terme «loi de Pascal», ce qui est peu utilisé en pratique.
]
#if notes [
#teacher-note([Loi binomiale négative (Pascal)])[
#strong[PDF d'origine, p.~25]

$upright(N B)\(r\,p\)= upright(P A S C A L)\(r\,p\)$ dans le livre. $upright(N B)\(1\,p\)= upright(G acute(E) O)\(p\)$ ($r = 1$ : un seul succès). Le titre et l'expression imprimée « négative binomiale » sont surlignés.
]
]

// PDF d’origine, p. 26
#course-page([Loi binomiale négative])[
Si $X tilde.op "NB"\(r\,p\)$, $ p\(x\)= "P"\(X = x\)= "P"\(x upright(" essais avant d’avoir ") r upright(" succès")\) $ Donc,

- On doit obtenir $r$ succès et $x - r$ échecs.

- Le dernier essai doit être un succès.

- Les autres $r - 1$ succès peuvent être positionnés de n'importe quelle façon dans les premiers $x - 1$ essais.

Donc, $ p\(x\)= cases(delim: "{", binom(x - 1, r - 1) p^r\(1 - p\)^(x - r)\, & x = r\,r + 1\,dots.h, 0\, & upright("sinon.")) $
]
#if notes [
#teacher-note([Loi binomiale négative])[
#strong[PDF d'origine, p.~26]

Schéma : $\(underbrace(0\,0\,0\,1\,0\,1\,dots.h\,0, x - 1 upright(" essais : ") r - 1 upright(" succès"))\,1\)$, soit $x$ essais au total. \ « Le $r$-ème succès arrive exactement à l'essai $x$. » \ Ex. : $"NB"\(5\;0\,5\)$, $bb(R)_X = { 5\,6\,7\,dots.h }$.
]
]

// PDF d’origine, p. 27
#course-page([Loi binomiale négative])[
#illustration(image("figures/figure-03.svg"), w: 95%, h: 235pt) Dans tous les cas :

- Les valeurs possibles sont tous les entiers positifs plus grands que $r$ $\(r\,r + 1\,dots.h\)$.

- Plus $p$ est petit, plus les valeurs probables sont grandes.

- Plus $r$ est grand, plus les valeurs probables sont grandes.
]
#if notes [
#teacher-note([Loi binomiale négative])[
#strong[PDF d'origine, p.~27]

À gauche, $"E"\(X\)= 6\/0\,7 approx 8\,6$. À droite, $"E"\(X\)= 6\/0\,3 = 20$. L'expression « plus grands que » est soulignée \; l'annotation ajoute « ou égaux à ».
]
]

// PDF d’origine, p. 28
#course-page([Espérance et variance])[
#strong[Si $X tilde.op "NB"\(r\,p\)$, alors on peut écrire] $ X = Y_1 + dots.h + Y_r $ #strong[où les $Y_i$ sont indépendantes et $Y_i tilde.op upright(G acute(e) o m acute(e) t r i q u e)\(p\)$ pour tout $i$.]

Donc, $ "E"\(X\)= r / p $ et $ "V"\(X\)= r frac(\(1 - p\), p^2) $
]
#if notes [
#teacher-note([Espérance et variance])[
#strong[PDF d'origine, p.~28]

Exemple $"NB"\(4\;0\,5\)$ : $\(underbrace(0\,1, Y_1 = 2)\,thin underbrace(0\,0\,1, Y_2 = 3)\,thin underbrace(0\,1, Y_3 = 2)\,thin underbrace(1, Y_4 = 1)\)arrow.r X = 8$. $ "E"\[X\]= "E"\[Y_1\]+ dots.h.c + "E"\[Y_r\]= 1 / p + dots.h.c + 1 / p = r / p . $ $"V"\[X\]= "V"\[Y_1\]+ dots.h.c + "V"\[Y_r\]$ (car les $Y_i$ sont indépendantes) $= r\(1 - p\)\/p^2$.
]
]

]
