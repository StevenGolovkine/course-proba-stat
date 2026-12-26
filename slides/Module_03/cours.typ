#import "../theme.typ": course-slides, title-slide
#import "01_introduction_bernoulli.typ" as bernoulli
#import "02_binomiale.typ" as binomiale
#import "03_geometrique_pascal.typ" as attente
#import "04_poisson.typ" as poisson
#import "05_exemples.typ" as applications

#let cours(corriges: false) = [
  #show: course-slides.with(
    title: [Lois de probabilité discrètes],
    subtitle: [STT-1000 · Probabilités et statistique],
    footer-title: if corriges {
      [Module 3 · Lois de probabilité discrètes · Avec corrigés]
    } else {
      [Module 3 · Lois de probabilité discrètes]
    },
  )
  #title-slide()
  #bernoulli.contenu(corriges: corriges)
  #binomiale.contenu(corriges: corriges)
  #attente.contenu(corriges: corriges)
  #poisson.contenu(corriges: corriges)
  #applications.contenu(corriges: corriges)
]
