#import "../theme.typ": *
#import "partie_01.typ" as partie1
#import "partie_02.typ" as partie2
#import "partie_03.typ" as partie3
#import "partie_04.typ" as partie4
#import "partie_05.typ" as partie5

#let cours(notes: false) = [
#show: course-slides.with(
  title: [Introduction aux probabilités],
  subtitle: [STT-1000 · Probabilités et statistique],
  footer-title: [Module 1],
)
#partie1.contenu(notes: notes)
#partie2.contenu(notes: notes)
#partie3.contenu(notes: notes)
#partie4.contenu(notes: notes)
#partie5.contenu(notes: notes)
]
