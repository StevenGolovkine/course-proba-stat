#import "../theme.typ": *
#import "01_principes.typ" as partie1
#import "02_moyenne.typ" as partie2
#import "03_proportion_variance.typ" as partie3
#import "04_reponses.typ" as partie4

#let cours(notes: false) = [
#show: course-slides.with(
  title: [Estimation par intervalles de confiance],
  subtitle: [STT-1000 · Probabilités et statistique],
  footer-title: [Module 8],
)
#partie1.contenu(notes: notes)
#partie2.contenu(notes: notes)
#partie3.contenu(notes: notes)
#partie4.contenu(notes: notes)
]
