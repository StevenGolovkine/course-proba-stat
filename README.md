# Course Probability and Statistics

Lecture notes for a course on probability, statistics, and data analysis.

## Project Layout

- `main.typ`: main document entry point.
- `config/course.typ`: course title and author.
- `styles/notes.typ`: shared document styling and teaching blocks.
- `styles/lecture-assets.typ`: figures, tables, and equations adapted to A4.
- `lectures/`: individual lecture note files.
- `slides/`: original Typst slides, teaching notes, and shared illustrations.
- `figures/`: generated plots and diagrams.
- `assets/`: static course assets.
- `data/`: small example datasets used in notes.
- `bibliography/references.bib`: bibliography entries.
- `build/`: compiled PDFs and other generated outputs.

## Build

Install Typst, then compile the notes:

```sh
typst compile main.typ build/lecture-notes.pdf
```

Watch for changes while editing:

```sh
typst watch main.typ build/lecture-notes.pdf
```

## Lecture Notes From The Slides

The ten chapters follow the order of the slide modules. Both parts of module 9
are combined in one chapter on hypothesis testing for one or two populations.
The former introductory files have been replaced with the corresponding course
content in French; descriptive statistics now appears in module 6.

| Slides | Lecture source |
| --- | --- |
| Module 1 | [Introduction aux probabilités](lectures/01-introduction.typ) |
| Module 2 | [Variables aléatoires](lectures/02-variables-aleatoires.typ) |
| Module 3 | [Lois discrètes](lectures/03-lois-discretes.typ) |
| Module 4 | [Lois continues et théorème central limite](lectures/04-lois-continues.typ) |
| Module 5 | [Lois conjointes](lectures/05-lois-conjointes.typ) |
| Module 6 | [Statistiques descriptives](lectures/06-descriptive-statistics.typ) |
| Module 7 | [Estimation ponctuelle](lectures/07-estimation-ponctuelle.typ) |
| Module 8 | [Intervalles de confiance](lectures/08-intervalles-confiance.typ) |
| Module 9, parts 1 and 2 | [Tests d'hypothèses](lectures/09-tests-hypotheses.typ) |
| Module 10 | [Régression linéaire simple](lectures/10-regression-lineaire.typ) |

Each lecture contains editable Typst content: definitions, results, examples,
tables, quizzes, and answers, supplemented by the teaching notes. Intermediate
animation steps are merged into their completed version. Source comments retain
the slide section and original page numbers. Several typos explicitly identified
in the teaching notes are corrected, and the module 1 examples concerning
the viaduct and postal codes state the limits of the original models.

Figures and the regression dataset remain in `slides/Module_*/figures/` and are
referenced directly. Keep `slides/` available when compiling the notes.
Lecture files import the shared styles; `main.typ` applies the document layout
once and assembles the chapters.

## Adding A Lecture

Create a new file in `lectures/`, then include it from `main.typ`:

```typst
#include "lectures/11-nouveau-chapitre.typ"
```
