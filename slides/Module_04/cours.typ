#import "../theme.typ": course-slides, title-slide
#import "01_uniforme_exponentielle.typ" as uniforme-exponentielle
#import "02_gamma_weibull.typ" as gamma-weibull
#import "03_normale.typ" as normale
#import "04_tcl_approximation.typ" as approximations
#import "05_sources.typ" as sources

#let cours(corriges: false) = [
  #show: course-slides.with(
    title: [Lois de probabilité continues],
    subtitle: [STT-1000 · Probabilités et statistique],
    footer-title: if corriges {
      [Module 4 · Lois de probabilité continues · Avec corrigés]
    } else {
      [Module 4 · Lois de probabilité continues]
    },
  )
  #title-slide()
  #uniforme-exponentielle.contenu(corriges: corriges)
  #gamma-weibull.contenu(corriges: corriges)
  #normale.contenu(corriges: corriges)
  #approximations.contenu(corriges: corriges)
  #sources.contenu()
]
