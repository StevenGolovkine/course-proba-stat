#import "config/course.typ": *
#import "styles/notes.typ": apply_notes_style, main-outline

#show: apply_notes_style.with(
  title: course_title,
  author: course_author,
)

Ces notes de cours s'appuient sur les diapositives de Julien Miron pour le cours STT-1000. Elles même sont basées sur les diapositives d'Anne-Sophie Charest pour le cours STT-1000 et de celles de Thierry Duchesne et d'Emmanuelle Reny-Nolin pour le cours STT-1900.

ChatGPT a été utilisé comme assistant pour la rédaction et la révision. Le contenu est donc susceptible de contenir des erreurs. N'hésitez pas à me signaler toute erreur ou omission.

#v(1.6em)
#main-outline()

#pagebreak()

#include "lectures/01-introduction.typ"
#include "lectures/02-variables-aleatoires.typ"
#include "lectures/03-lois-discretes.typ"
#include "lectures/04-lois-continues.typ"
#include "lectures/05-lois-conjointes.typ"
// #include "lectures/06-descriptive-statistics.typ"
// #include "lectures/07-estimation-ponctuelle.typ"
// #include "lectures/08-intervalles-confiance.typ"
// #include "lectures/09-tests-hypotheses.typ"
// #include "lectures/10-regression-lineaire.typ"

#{
  pagebreak(weak: true)
  show heading.where(level: 1): it => block(sticky: true, below: 1em)[
    #text(size: 17pt, weight: "bold", fill: rgb("#24313a"))[#it.body]
  ]
  bibliography("bibliography/references.bib", title: "Références")
}
