# STT-1000 · Probabilités et statistique

Le cours comprend dix modules. Le module 9 est réparti en deux parties. Les modules 1 à 5 proposent une version avec les énoncés et une version avec les énoncés suivis de leurs corrigés. Pour les modules 6 à 10, la version de projection conserve les apparitions successives et la version avec notes rassemble les étapes de chaque diapositive avant son commentaire. Les relevés renvoient aux PDF originaux annotés, fournis dans les dossiers `reference/`.

| Module | Sujet | Projection | Corrigés ou notes | Points à revoir |
| --- | --- | --- | --- | --- |
| 01 | Généralités sur les probabilités | [Énoncés · 70 pages](Module_01/module1.pdf) | [Énoncés et corrigés · 101 pages](Module_01/module1_notes.pdf) | [Relevé historique](Module_01/reference/revue_erreurs.md) |
| 02 | Variables aléatoires | [Énoncés · 53 pages](Module_02/module2.pdf) | [Énoncés et corrigés · 80 pages](Module_02/module2_notes.pdf) | [Relevé historique](Module_02/reference/revue_erreurs.pdf) |
| 03 | Lois de probabilité discrètes | [Énoncés · 58 pages](Module_03/module3.pdf) | [Énoncés et corrigés · 81 pages](Module_03/module3_notes.pdf) | [Relevé historique](Module_03/revue_erreurs.pdf) |
| 04 | Lois de probabilité continues et théorème central limite | [Énoncés · 77 pages](Module_04/module4.pdf) | [Énoncés et corrigés · 109 pages](Module_04/module4_notes.pdf) | [Relevé historique](Module_04/revue_erreurs.pdf) |
| 05 | Distributions conjointes | [Énoncés · 53 pages](Module_05/module5.pdf) | [Énoncés et corrigés · 77 pages](Module_05/module5_notes.pdf) | [Relevé historique](Module_05/revue_erreurs.pdf) |
| 06 | Statistiques descriptives | [54 pages](Module_06/module6.pdf) | [76 pages](Module_06/module6_notes.pdf) | [Relevé](Module_06/revue_erreurs.pdf) |
| 07 | Estimation ponctuelle et lois échantillonnales | [52 pages](Module_07/module7.pdf) | [62 pages](Module_07/module7_notes.pdf) | [Relevé](Module_07/revue_erreurs.pdf) |
| 08 | Estimation par intervalles de confiance | [46 pages](Module_08/module8.pdf) | [63 pages](Module_08/module8_notes.pdf) | [Relevé](Module_08/revue_erreurs.pdf) |
| 09 · partie 1 | Tests d’hypothèses, partie 1 | [81 pages](Module_09_partie1/module9_partie1.pdf) | [122 pages](Module_09_partie1/module9_partie1_notes.pdf) | [Relevé](Module_09_partie1/revue_module9_partie1.pdf) |
| 09 · partie 2 | Tests d’hypothèses, partie 2 | [44 pages](Module_09_partie2/module9_partie2.pdf) | [55 pages](Module_09_partie2/module9_partie2_notes.pdf) | [Relevé](Module_09_partie2/revue_module9_partie2.pdf) |
| 10 | Régression linéaire simple | [61 pages](Module_10/module10.pdf) | [98 pages](Module_10/module10_notes.pdf) | [Relevé](Module_10/revue_module10.pdf) |


## Modifier les diapositives

Dans chaque dossier, `cours.typ` donne le titre, le pied de page et l’ordre des sections. Les fichiers de section contiennent le texte, les formules, les tableaux et les appels aux figures. Les fichiers `correspondance_pages.csv` se rapportent à la pagination des éditions d’origine.

Les modules 1 à 5 suivent les chapitres révisés sur les [probabilités](../lectures/01-introduction.typ), les [variables aléatoires](../lectures/02-variables-aleatoires.typ), les [lois discrètes](../lectures/03-lois-discretes.typ), les [lois continues](../lectures/04-lois-continues.typ) et les [distributions conjointes](../lectures/05-lois-conjointes.typ). Dans le gabarit partagé `diapositives.typ`, un appel à `question` contient un énoncé et un corrigé. Les deux versions affichent l’énoncé avec un espace libre pour écrire au stylet dans le PDF. La version corrigée place la solution sur la page suivante. Les illustrations nécessaires à la compilation se trouvent dans le dossier `figures/` de chaque module.

Pour les modules 6 à 10, `#course-page` définit une diapositive, `#if not notes` contient une étape intermédiaire de projection et `#teacher-note` contient les commentaires de la version enseignant.

Le fichier [theme.typ](theme.typ) contient le gabarit Metropolis commun aux modules. Il règle le format 16:9, la police Libertinus Serif, les listes, le pied de page, le nom de l'auteur, l’établissement et la session. La taille de base est de 20 pt. Sur les pages chargées, le contenu est ajusté pour tenir sur une seule diapositive.

Les illustrations se trouvent dans `figures/`. Les diagrammes et les tables de référence issus de TikZ ou de PGFPlots sont fournis en SVG. Leurs sources de dessin et leurs données sont regroupées dans `figures/sources/` pour les retoucher. Le fichier `graphiques.tex` de chaque dossier de sources produit ces figures dans l’ordre de numérotation des fichiers `figure-01.svg`, `figure-02.svg`, etc. Les images extraites des supports d’origine conservent leur format matriciel ou vectoriel. Dans le module 10, le tableau sur l’absorption d’oxygène lit directement les 24 observations de `figures/vo2.csv`.

## Compiler un module

Depuis le dossier `slides/`, les commandes suivantes produisent les PDF des modules 1 à 5.

```sh
typst compile --root . Module_01/module1.typ
typst compile --root . Module_01/module1_notes.typ
typst compile --root . Module_02/module2.typ
typst compile --root . Module_02/module2_notes.typ
typst compile --root . Module_03/module3.typ
typst compile --root . Module_03/module3_notes.typ
typst compile --root . Module_04/module4.typ
typst compile --root . Module_04/module4_notes.typ
typst compile --root . Module_05/module5.typ
typst compile --root . Module_05/module5_notes.typ
```

Pour les autres modules, passer le chemin du fichier Typst en entrée. Le projet a été compilé avec Typst 0.15.1 et Touying 0.7.4. Typst récupère les paquets à la première compilation s’ils sont absents de son cache. Dans l’éditeur web Typst, importer le projet complet, puis choisir le fichier principal du module.
