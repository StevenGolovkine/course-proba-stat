#import "../theme.typ": *
#import "01_introduction.typ" as partie1
#import "02_moyennes_independantes.typ" as partie2
#import "03_appariement.typ" as partie3
#import "04_proportions_reponses.typ" as partie4

#let cours(notes: false) = [
#show: course-slides.with(
  title: [Tests d’hypothèses, partie 2],
  subtitle: [STT-1000 · Probabilités et statistique],
  footer-title: [Module 9 · Partie 2],
)
#partie1.contenu(notes: notes)
#partie2.contenu(notes: notes)
#partie3.contenu(notes: notes)
#partie4.contenu(notes: notes)
]
