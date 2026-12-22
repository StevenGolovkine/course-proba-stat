#import "../theme.typ": divider
#import "diapositives.typ": page, question

#let contenu(corriges: false) = [
  #divider[Dénombrement et coefficients binomiaux]

  #page([Propriété · Principe de multiplication des choix])[
    Une sélection complète se fait en $k$ étapes. Si, à l'étape $i$, le nombre
    de choix possibles est toujours $n_i$, quels que soient les choix
    effectués aux étapes précédentes, le nombre de sélections complètes est
    $ n_1 times n_2 times dots.h.c times n_k. $
  ]

  #question(corriges, [Codes postaux canadiens])[
    Le format est « ANA NAN », avec une lettre majuscule pour A et un
    chiffre de 0 à 9 pour N. Les lettres D, F, I, O, Q et U sont exclues à toutes les
    positions. W et Z sont aussi exclues de la première position.

    Combien de codes respectent ces règles de format ?
  ][
    La première lettre admet $26 - 8 = 18$ choix. Les deux autres admettent
    $26 - 6 = 20$ choix chacune. Les chiffres admettent 10 choix chacun.

    Le principe de multiplication donne
    $ 18 times 10 times 20 times 10 times 20 times 10 = 7 thin 200 thin 000. $
  ]

  #page([Définition et formule · Permutations])[
    Une *permutation* de $r$ objets parmi $n$ est une liste ordonnée de
    $r$ objets distincts choisis parmi les $n$ objets.

    Pour des entiers $n$ et $r$ tels que $0 <= r <= n$,
    $ upright(P)_r^n = frac(n!, (n-r)!). $

    Si $r >= 1$, le principe de multiplication donne
    $n (n-1) dots.h.c (n-r+1)$ arrangements. En particulier, $upright(P)_n^n=n!$ et
    $upright(P)_0^n=1$, la liste vide.
  ]

  #question(corriges, [Attribuer des gâteaux])[
    On dispose d'un gâteau au chocolat, d'un à la vanille et d'un au café. De combien
    de façons peut-on en attribuer un à chacune de deux personnes ?
    Énumérez les attributions.
  ][
    Avec $C$, $V$ et $K$ pour les trois saveurs, les couples sont
    $(C,V)$, $(C,K)$, $(V,C)$, $(V,K)$, $(K,C)$ et $(K,V)$.
    Le premier élément du couple est le gâteau de la première personne.

    Il y a $upright(P)_2^3 = 3 times 2 = 6$ attributions.
  ]

  #question(corriges, [Affecter les pilotes et les équipages])[
    + On dispose de dix pilotes pour assurer quatre liaisons distinctes.
      Chaque liaison reçoit un pilote différent. Combien d'affectations ?
    + On dispose aussi de douze équipages et chaque liaison reçoit un
      équipage différent. Combien d'affectations conjointes des pilotes et
      des équipages ?
  ][
    + Pour les pilotes, $upright(P)_4^10 = 10 times 9 times 8 times 7 = 5 thin 040$.
    + Pour chaque affectation de pilotes, il y a
      $upright(P)_4^12 = 11 thin 880$ affectations d'équipages. Le total est
      $5 thin 040 times 11 thin 880 = 59 thin 875 thin 200$.
  ]

  #page([Définition et formule · Combinaisons])[
    Une *combinaison* de $r$ objets parmi $n$ est un sous-ensemble de
    $r$ éléments parmi les $n$ objets. L'ordre de sélection est sans importance.

    Pour des entiers $n$ et $r$ tels que $0 <= r <= n$,
    $ binom(n,r) = upright(C)_r^n = frac(n!, r!(n-r)!). $

    Chaque combinaison peut être ordonnée de $r!$ façons, d'où
    $upright(P)_r^n = r! binom(n,r)$.
  ]

  #question(corriges, [Choisir deux personnes])[
    Parmi trois amis, de combien de façons peut-on en inviter deux à un voyage ?
    Énumérez les groupes possibles.
  ][
    Il y a $binom(3,2) = 6 / 2! = 3$ groupes. Si les amis se nomment $a$,
    $b$ et $c$, les groupes sont ${a,b}$, ${a,c}$ et ${b,c}$.
  ]

  #question(corriges, [Tirage de type Lotto 6/49])[
    On tire six nombres distincts parmi 49. L'ordre est sans importance et
    les tirages sont équiprobables.

    + Combien de grilles peut-on former ?
    + Quelle est la probabilité de trouver les six bons nombres avec une grille donnée ?
  ][
    + Le nombre de grilles est $binom(49,6) = 13 thin 983 thin 816$.
    + Une seule combinaison correspond à la grille donnée. Sa probabilité
      est $frac(1, 13 thin 983 thin 816)$.
  ]

  #question(corriges, [Mains de poker])[
    On tire au hasard une main de cinq cartes dans un jeu de 52 cartes.

    + Combien y a-t-il de mains distinctes ?
    + Quelle est la probabilité d'obtenir exactement une paire ?
  ][
    + Une main est un sous-ensemble de cinq cartes. Il y en a
      $binom(52,5) = 2 thin 598 thin 960$.
    + Choisir la valeur de la paire, ses deux enseignes (pique, cœur,
      carreau, trèfle), les trois autres valeurs distinctes, puis une
      enseigne pour chacune de celles-ci. Le décompte donne
      $
        binom(13,1) times binom(4,2) times binom(12,3) times 4^3
          = 1 thin 098 thin 240.
      $
      Les mains étant équiprobables, la probabilité est
      $frac(1 thin 098 thin 240, 2 thin 598 thin 960) approx 0.423$.
  ]

  #question(corriges, [Former un comité])[
    Un groupe de trente personnes doit choisir quatre représentants.
    Combien de sélections sont possibles dans chaque cas ?

    + Les quatre membres ont le même rôle.
    + Les postes de président, vice-président, trésorier et secrétaire sont distincts.
    + Il y a un président et trois autres membres sans rôle distinct.
  ][
    + Il y a $binom(30,4) = 27 thin 405$ comités sans rôles distincts.
    + Attribuer quatre postes distincts donne $upright(P)_4^30 = 657 thin 720$ comités.
    + Choisir le président, puis les trois autres membres, donne
      $30 times binom(29,3) = 109 thin 620$ comités.
      Choisir d'abord le comité, puis son président, donne aussi
      $binom(30,4) times 4 = 109 thin 620$ comités.
  ]

  #page([Propriétés · Symétrie des coefficients et identité de Pascal])[
    *Symétrie.* Pour $0 <= r <= n$, avec $n$ et $r$ entiers,
    $ binom(n,r) = binom(n,n-r). $
    Choisir les $r$ éléments revient à choisir les $n-r$ éléments à exclure.

    *Identité de Pascal.* Pour $1 <= r < n$, avec $n$ et $r$ entiers,
    $ binom(n,r) = binom(n-1,r-1) + binom(n-1,r). $
  ]

  #page([Théorème · Développement du binôme])[
    Pour deux réels $x$, $y$ et tout entier $n >= 0$,
    $ (x+y)^n = sum_(r=0)^n binom(n,r) x^r y^(n-r). $

    Au rang $n=2$, les coefficients $1,2,1$ donnent
    $ (x+y)^2 = x^2 + 2 x y + y^2. $
  ]

  #question(corriges, [Passer du rang n au rang n + 1], type: [À développer])[
    Vérifiez le théorème du binôme au rang $n=0$. Supposons la formule
    vraie au rang $n$. Après multiplication par $x+y$, quel est le
    coefficient de $x^r y^(n+1-r)$ pour $1 <= r <= n$ ?

    Traitez aussi les deux termes extrêmes.
  ][
    Au rang $0$, les deux expressions valent 1. Au rang $n+1$, supposons
    la formule vraie au rang $n$ et multiplions par $x+y$.

    - Le facteur $x$ fournit $binom(n,r-1)$ au coefficient de $x^r y^(n+1-r)$.
    - Le facteur $y$ fournit $binom(n,r)$. La somme vaut $binom(n+1,r)$
      par l'identité de Pascal.
    - Les termes extrêmes $x^(n+1)$ et $y^(n+1)$ ont coefficient 1.

    La formule est donc vraie au rang $n+1$.
  ]

  #page([Propriété · Nombre de sous-ensembles])[
    Pour tout entier $n >= 0$, un ensemble de $n$ éléments possède $2^n$
    sous-ensembles. Chaque élément peut être pris ou laissé.

    En comptant les sous-ensembles selon leur taille, on obtient
    $ sum_(r=0)^n binom(n,r) = 2^n. $

    C'est aussi la valeur du développement du binôme pour $x = y = 1$.
  ]

  #page([Sources et réalisation])[
    *Source du contenu.* Ces diapositives reprennent le chapitre 1,
    « Généralités sur les probabilités », des notes du cours STT-1000
    révisées par Steven Golovkine. Le chapitre s'appuie sur les supports
    et les notes pédagogiques de Julien Miron, Anne-Sophie Charest, Thierry Duchesne et Emmanuelle Reny-Nolin.

    *Adaptation et illustrations.* Codex (OpenAI) a servi à adapter le
    chapitre au format des diapositives. Les diagrammes sont repris des notes de cours.

    *Composition.* Les diapositives sont compilées à partir des mêmes fichiers Typst avec le thème Metropolis de Touying.
  ]
]
