#import "../theme.typ": *
#import "01_modele.typ" as partie1
#import "02_estimation.typ" as partie2
#import "03_intervalles.typ" as partie3
#import "04_ajustement.typ" as partie4
#import "05_validation.typ" as partie5

#let cours(notes: false) = [
#show: course-slides.with(
  title: [Régression linéaire simple],
  subtitle: [STT-1000 · Probabilités et statistique],
  footer-title: [Module 10],
)
#partie1.contenu(notes: notes)
#partie2.contenu(notes: notes)
#partie3.contenu(notes: notes)
#partie4.contenu(notes: notes)
#partie5.contenu(notes: notes)
]
