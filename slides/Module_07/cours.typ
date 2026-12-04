#import "../theme.typ": *
#import "01_inference.typ" as partie1
#import "02_estimation.typ" as partie2
#import "03_normale_khi.typ" as partie3
#import "04_student_reponses.typ" as partie4

#let cours(notes: false) = [
#show: course-slides.with(
  title: [Estimation ponctuelle et lois échantillonnales],
  subtitle: [STT-1000 · Probabilités et statistique],
  footer-title: [Module 7],
)
#partie1.contenu(notes: notes)
#partie2.contenu(notes: notes)
#partie3.contenu(notes: notes)
#partie4.contenu(notes: notes)
]
