#import "../theme.typ": *
#import "01_conjointes_marginales.typ" as partie1
#import "02_conditionnelles_independance.typ" as partie2
#import "03_covariance_correlation.typ" as partie3
#import "04_combinaisons_reponses.typ" as partie4

#let cours(notes: false) = [
#show: course-slides.with(
  title: [Lois conjointes pour variables discrètes],
  subtitle: [STT-1000 · Probabilités et statistique],
  footer-title: [Module 5],
)
#partie1.contenu(notes: notes)
#partie2.contenu(notes: notes)
#partie3.contenu(notes: notes)
#partie4.contenu(notes: notes)
]
