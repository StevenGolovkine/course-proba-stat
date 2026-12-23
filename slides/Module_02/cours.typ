#import "../theme.typ": course-slides, title-slide
#import "01_repartition.typ" as repartition
#import "02_masse_densite.typ" as masse-densite
#import "03_moments.typ" as moments
#import "04_transformations.typ" as transformations

#let cours(corriges: false) = [
  #show: course-slides.with(
    title: [Variables aléatoires],
    subtitle: [STT-1000 · Probabilités et statistique],
    footer-title: if corriges {
      [Module 2 · Variables aléatoires · Avec corrigés]
    } else {
      [Module 2 · Variables aléatoires]
    },
  )
  #title-slide()
  #repartition.contenu(corriges: corriges)
  #masse-densite.contenu(corriges: corriges)
  #moments.contenu(corriges: corriges)
  #transformations.contenu(corriges: corriges)
]
