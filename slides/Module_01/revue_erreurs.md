# STT-1000 - Module 1 : relevé des points à revoir

**Aucune correction de fond n'a été appliquée à la transcription.**
Les formulations proposées ci-dessous sont uniquement soumises à discussion.
Les repères désignent les pages physiques du PDF fourni ; la numérotation
imprimée des diapositives est indiquée séparément.

## Erreurs de modélisation et énoncés incomplets

| Repère | Nature | Point à examiner |
| --- | --- | --- |
| PDF p. 61, diapo 50 ; corrigé p. 86, diapo 67 | Information insuffisante | Un effondrement huit ans après la construction n'est pas le même événement que le complément de « résiste plus de dix ans sans travaux majeurs ». Le résultat 6/17 ne découle pas de l'énoncé précis. |
| PDF p. 63, page manuscrite | Modèle de dénombrement incorrect pour des codes postaux réels | Le produit avec 26 lettres à chacune des trois positions ne respecte pas les lettres autorisées au Canada. |
| PDF p. 52, diapo 41 | Hypothèse manquante | Les termes P(A sachant B_i) supposent P(B_i) > 0. Une partition ne le garantit pas. |
| PDF p. 59, diapo 48 | Hypothèses manquantes | Bayes exige P(A) > 0 ; les probabilités P(A sachant B_i) utilisées dans cette version demandent aussi P(B_i) > 0. |
| PDF p. 80, diapo 61 | Domaine incorrectement précisé | Le développement fini du binôme est annoncé pour « un entier n » ; il faut un entier non négatif. |

### 1. Quiz du viaduc effondré : le calcul répond à une autre question

Le document définit R comme « résister plus de dix ans sans travaux majeurs ».
Il donne les probabilités conditionnelles de R selon les matériaux et permet
de calculer :

$$
P(R)=0{,}5(0{,}9)+0{,}3(0{,}8)+0{,}2(0{,}7)=0{,}83.
$$

Le calcul du corrigé est arithmétiquement juste pour :

$$
P(B\mid R^c)
=\frac{0{,}3(0{,}2)}{1-0{,}83}
=\frac6{17}\simeq0{,}353.
$$

Cependant, l'énoncé informe d'un **effondrement après huit ans** :

- Un viaduc peut avoir nécessité des travaux majeurs sans s'effondrer.
- Même si l'on assimilait travaux majeurs et défaillance, connaître une
  défaillance après huit ans donne une information sur sa date que les
  probabilités à dix ans ne décrivent pas.

Il n'est donc pas possible de déterminer la probabilité demandée sans
préciser le modèle ou l'information effectivement utilisée. Par exemple,
on peut construire deux modèles ayant exactement les mêmes proportions de
défaillances avant dix ans, mais dans lesquels toutes les défaillances à
huit ans concernent, dans le premier, le matériau B et, dans le second,
les matériaux A et C. La probabilité conditionnelle correspondante peut
alors être 1 ou 0.

**Formulation possible à examiner :** demander la probabilité du type B
sachant que le viaduc n'a pas résisté plus de dix ans sans travaux majeurs.
Cette question correspond au calcul 6/17, sans hypothèse supplémentaire sur
le mécanisme ou la date de l'effondrement.

Point connexe : le complément de « plus de dix ans » inclut la borne dix.
Les expressions « moins de dix ans » des pages 58 et 86 supposent qu'on
néglige cette borne, ou qu'elle a une probabilité nulle. Ce n'est pas précisé.

### 2. Codes postaux canadiens : 26 lettres ne sont pas possibles

La page manuscrite propose :

$$
26\times10\times26\times10\times26\times10=17\,576\,000.
$$

L'arithmétique est exacte pour des chaînes alternant trois lettres libres et
trois chiffres libres. Le contexte « codes postaux canadiens » impose
cependant des restrictions :

- D, F, I, O, Q et U ne sont pas utilisés ;
- W et Z ne sont pas utilisés en première position.

En tenant compte uniquement de ces contraintes d'alphabet et du format,
on obtient :

$$
18\times10\times20\times10\times20\times10=7\,200\,000.
$$

Ce nombre compte des chaînes respectant ces contraintes ; **il ne compte
pas les codes postaux effectivement attribués**. Les affectations
géographiques et administratives imposent d'autres restrictions.

**Formulation possible à examiner :** conserver le produit avec 26 lettres
en parlant de « codes fictifs de format lettre-chiffre-lettre-chiffre-
lettre-chiffre, sans restriction sur les lettres ».

Sources officielles consultées le 18 novembre 2026 :

- [Statistique Canada, FCCP, guide de référence 2017, section sur le code postal](https://www150.statcan.gc.ca/n1/pub/92-154-g/92-154-g2017001-fra.htm)
- [Postes Canada, structure du code postal et première position](https://www.canadapost-postescanada.ca/cpc/en/support/articles/addressing-guidelines/postal-codes.page)

### 3. Loi des probabilités totales : événements de probabilité nulle

La formule faisant intervenir P(A sachant B_i) est annoncée pour une
partition quelconque. Or même un ensemble non vide peut avoir une
probabilité nulle. Dans ce cas, la définition par quotient donnée dans
le module ne définit pas P(A sachant B_i).

**Hypothèse possible à ajouter, après validation :**

$$
P(B_i)>0,\qquad i=1,\ldots,k.
$$

Autre possibilité : sommer uniquement sur les indices de probabilité
strictement positive. La formule avec les intersections,

$$
P(A)=\sum_i P(A\cap B_i),
$$

reste valable sans cette restriction. Pour le cas particulier avec B et
son complément, l'écriture avec les deux conditionnelles demande
0 < P(B) < 1.

### 4. Théorème de Bayes : dénominateur non nul

La diapositive ne précise pas P(A) > 0. Cette condition est nécessaire pour
P(B_j sachant A) et pour éviter un dénominateur nul. Par exemple, si A est
l'ensemble vide, l'énoncé affiché produit 0/0.

**Hypothèses possibles à ajouter, après validation :** P(A) > 0 et
P(B_i) > 0 pour tous les termes conditionnels utilisés. Une version plus
générale pourrait écarter les éléments de la partition de probabilité nulle.

### 5. Théorème du binôme : n doit être non négatif

L'énoncé utilise « un entier n ». La somme finie de r = 0 à n et les
coefficients définis par factorielles correspondent à :

$$
n\in\{0,1,2,\ldots\}.
$$

Pour n négatif, l'expression affichée n'est pas le développement fini
annoncé ; il existe des développements en série, sous d'autres conditions.

**Formulation possible à examiner :** « un entier n supérieur ou égal à 0 ».

## Points de rigueur à distinguer des erreurs précédentes

### 6. Non dénombrable ne veut pas dire loi continue

**PDF p. 8, diapo 6.** Le document appelle « continu » un espace
échantillonnal non dénombrable, et l'annotation associe cela à « sur un
intervalle ». Ce vocabulaire est un raccourci pédagogique qui mérite
d'être distingué de la nature de la loi d'une variable aléatoire.

Un univers non dénombrable peut porter une loi avec des masses ponctuelles
ou une loi mixte. L'exemple de la pluie est parlant : un modèle peut
attribuer une probabilité strictement positive à une quantité nulle et
utiliser une densité pour les quantités positives.

À titre d'exemple mathématique, sur [0,1], une loi composée à moitié
d'une masse en 0 et à moitié d'une loi uniforme a un support non
dénombrable et P(X=0)=1/2. Elle n'a donc pas de densité sur tout [0,1].
Un ensemble non dénombrable n'est pas nécessairement un intervalle non plus.

Ce point est signalé comme **vocabulaire à nuancer**, car le texte parle
ici de l'univers, sans encore définir une loi continue.

### 7. Domaines des formules de dénombrement et de Pascal

**PDF pp. 66 à 68 et 74 à 75, diapos 53 et 56.** Les formules par
factorielles demandent n et r entiers non négatifs et 0 <= r <= n.
Ces restrictions sont implicites dans le contexte du dénombrement,
mais ne sont pas écrites.

**PDF p. 81, diapo 62.** L'identité de Pascal, avec les factorielles
présentées dans ce module, est directement définie pour
n >= 2 et 1 <= r <= n-1. Pour couvrir aussi les bords r=0 et r=n,
on peut donner la convention usuelle selon laquelle un coefficient
binomial est nul lorsque son indice inférieur sort de 0,...,n-1.

## Vérification des résultats numériques

Les valeurs numériques des corrigés des exemples 2 à 8, des pilotes et
équipages, du poker et des comités ont été recalculées. Aucune erreur
arithmétique n'a été repérée dans ces résultats. En particulier :

- probabilités totales des viaducs : 0,83 ;
- bonne humeur sachant un bon enseignement : 27/29 ;
- affectations pilotes et équipages : 59 875 200 ;
- mains avec exactement une paire : 1 098 240 sur 2 598 960 ;
- comités : 27 405, 657 720 et 109 620 selon les rôles.

Pour le viaduc effondré, le problème concerne le lien entre l'énoncé et
le conditionnement, pas le calcul de 6/17.

La notation d'inclusion avec le symbole « sous-ensemble » utilisé dans le
document n'a pas été traitée comme une erreur : certaines conventions
autorisent l'égalité avec ce symbole.
