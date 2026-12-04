#import "../theme.typ": *
#import "01_introduction_bernoulli.typ" as partie1
#import "02_binomiale.typ" as partie2
#import "03_geometrique_pascal.typ" as partie3
#import "04_poisson.typ" as partie4
#import "05_exemples.typ" as partie5

#let cours(notes: false) = [
#show: course-slides.with(
  title: [Quelques lois de probabilité discrètes],
  subtitle: [STT-1000 · Probabilités et statistique],
  footer-title: [Module 3],
)
#partie1.contenu(notes: notes)
#partie2.contenu(notes: notes)
#partie3.contenu(notes: notes)
#partie4.contenu(notes: notes)
#partie5.contenu(notes: notes)
]
