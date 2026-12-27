#import "../theme.typ": course-slides, title-slide
#import "01_conjointes_marginales.typ" as conjointes
#import "02_conditionnelles_independance.typ" as conditionnelles
#import "03_covariance_correlation.typ" as covariance
#import "04_combinaisons_reponses.typ" as combinaisons

#let cours(corriges: false) = [
  #show: course-slides.with(
    title: [Distributions conjointes],
    subtitle: [STT-1000 · Probabilités et statistique],
    footer-title: if corriges {
      [Module 5 · Distributions conjointes · Avec corrigés]
    } else {
      [Module 5 · Distributions conjointes]
    },
  )
  #title-slide()
  #conjointes.contenu(corriges: corriges)
  #conditionnelles.contenu(corriges: corriges)
  #covariance.contenu(corriges: corriges)
  #combinaisons.contenu(corriges: corriges)
]
