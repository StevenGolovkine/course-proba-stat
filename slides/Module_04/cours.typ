#import "../theme.typ": *
#import "01_uniforme_exponentielle.typ" as partie1
#import "02_gamma_weibull.typ" as partie2
#import "03_normale.typ" as partie3
#import "04_tcl_approximation.typ" as partie4
#import "05_reponses.typ" as partie5

#let cours(notes: false) = [
#show: course-slides.with(
  title: [Quelques lois de probabilité continues et théorème central limite],
  subtitle: [STT-1000 · Probabilités et statistique],
  footer-title: [Module 4],
)
#partie1.contenu(notes: notes)
#partie2.contenu(notes: notes)
#partie3.contenu(notes: notes)
#partie4.contenu(notes: notes)
#partie5.contenu(notes: notes)
]
