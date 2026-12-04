#import "../theme.typ": *
#import "01_repartition.typ" as partie1
#import "02_masse_densite.typ" as partie2
#import "03_moments.typ" as partie3
#import "04_reponses.typ" as partie4

#let cours(notes: false) = [
#show: course-slides.with(
  title: [Variables aléatoires à une dimension],
  subtitle: [STT-1000 · Probabilités et statistique],
  footer-title: [Module 2],
)
#partie1.contenu(notes: notes)
#partie2.contenu(notes: notes)
#partie3.contenu(notes: notes)
#partie4.contenu(notes: notes)
]
