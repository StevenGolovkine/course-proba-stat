#import "../theme.typ": *
#import "01_introduction.typ" as partie1
#import "02_position.typ" as partie2
#import "03_dispersion.typ" as partie3
#import "04_graphiques.typ" as partie4
#import "05_reponses.typ" as partie5

#let cours(notes: false) = [
#show: course-slides.with(
  title: [Statistiques descriptives],
  subtitle: [STT-1000 · Probabilités et statistique],
  footer-title: [Module 6],
)
#partie1.contenu(notes: notes)
#partie2.contenu(notes: notes)
#partie3.contenu(notes: notes)
#partie4.contenu(notes: notes)
#partie5.contenu(notes: notes)
]
