#import "../theme.typ": *
#import "01_principes.typ" as partie1
#import "02_moyenne_normale.typ" as partie2
#import "03_puissance.typ" as partie3
#import "04_autres_tests.typ" as partie4
#import "05_reponses.typ" as partie5

#let cours(notes: false) = [
#show: course-slides.with(
  title: [Tests d’hypothèses, partie 1],
  subtitle: [STT-1000 · Probabilités et statistique],
  footer-title: [Module 9 · Partie 1],
)
#partie1.contenu(notes: notes)
#partie2.contenu(notes: notes)
#partie3.contenu(notes: notes)
#partie4.contenu(notes: notes)
#partie5.contenu(notes: notes)
]
