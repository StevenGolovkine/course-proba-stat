#import "../theme.typ": course-slides, title-slide
#import "partie_01.typ" as partie1
#import "partie_02.typ" as partie2
#import "partie_03.typ" as partie3
#import "partie_04.typ" as partie4
#import "partie_05.typ" as partie5

#let cours(corriges: false) = [
  #show: course-slides.with(
    title: [Généralités sur les probabilités],
    subtitle: [STT-1000 · Probabilités et statistique],
    footer-title: if corriges { [Module 1 · Généralités sur les probabilités · Avec corrigés] } else { [Module 1 · Généralités sur les probabilités] },
  )
  #title-slide()
  #partie1.contenu(corriges: corriges)
  #partie2.contenu(corriges: corriges)
  #partie3.contenu(corriges: corriges)
  #partie4.contenu(corriges: corriges)
  #partie5.contenu(corriges: corriges)
]
