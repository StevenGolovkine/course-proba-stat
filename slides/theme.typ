// Gabarit commun aux dix modules de STT-1000.
#import "@preview/touying:0.7.4": (
  config-colors, config-common, config-info, config-page, themes,
  touying-slide, touying-slide-wrapper, utils,
)
#import themes.metropolis: metropolis-theme, slide, focus-slide

// Palette de l’Université Laval · https://www.ulaval.ca/notre-universite/identite-visuelle
#let ulaval-red = rgb("#e30513")
#let ulaval-gold = rgb("#ffc103")
#let ulaval-gray = rgb("#515151")
#let ink = rgb("#1a1a1a")

// Copie du logo dans slides/assets pour la compilation autonome des diapositives.
#let ulaval-logo = image(
  "assets/logo-ulaval-dms.svg",
  width: 300pt,
  alt: "Université Laval · Faculté des sciences et de génie · Département de mathématiques et de statistique",
)

#let course-slides(
  title: [],
  subtitle: [STT-1000],
  footer-title: auto,
  author: [Steven Golovkine],
  date: [Automne 2026],
  institution: ulaval-logo,
  body,
) = {
  show: metropolis-theme.with(
    aspect-ratio: "16-9",
    config-common(breakable: false, detect-overflow: true),
    config-colors(
      primary: ulaval-red,
      primary-light: ulaval-gold,
      secondary: ulaval-red,
      neutral-lightest: white,
      neutral-dark: ulaval-gray,
      neutral-darkest: ink,
    ),
    footer: self => [STT-1000 · #if footer-title == auto { title } else { footer-title }],
    config-info(
      title: title, subtitle: subtitle, author: author,
      date: date, institution: institution,
    ),
  )
  set text(font: "Libertinus Serif", lang: "fr", size: 20pt, fill: ink)
  set par(justify: false, leading: 0.45em)
  set list(indent: 1.05em, body-indent: 0.45em, spacing: 0.44em)
  set enum(indent: 1.05em, body-indent: 0.45em, spacing: 0.42em)
  show raw: set text(size: 16pt)
  body
}

#let title-slide(config: (:), extra: none, ..args) = touying-slide-wrapper(self => {
  let band = grid(
    columns: (4fr, 1fr),
    column-gutter: 1pt,
    rect(width: 100%, height: 7pt, fill: ulaval-red, stroke: none),
    rect(width: 100%, height: 7pt, fill: ulaval-gold, stroke: none),
  )
  self = utils.merge-dicts(
    self,
    config-common(freeze-slide-counter: true),
    config-page(
      fill: self.colors.neutral-lightest,
      margin: (x: 68pt, y: 40pt),
      background: align(bottom, band),
    ),
    config,
  )
  self.info += args.named()
  let info = self.info
  let credits = (info.author, utils.display-info-date(self)).filter(item => item != none)

  let cover = align(center + horizon)[
    #set text(fill: self.colors.neutral-darkest)
    #set par(leading: 0.25em, linebreaks: "optimized")
    #set block(above: 0pt, below: 0pt)
    #if info.subtitle != none {
      block(below: 10pt, text(17pt, fill: ulaval-red, info.subtitle))
    }
    #block(width: 90%, below: 16pt, text(38pt, weight: "semibold", info.title))
    #if credits.len() > 0 {
      block(below: 24pt, text(17pt, fill: ulaval-gray, credits.map(item => [#item]).join([ · ])))
    }
    #if info.logo != none { block(below: 12pt, utils.call-or-display(self, info.logo)) }
    #if info.institution != none { block(info.institution) }
    #set text(size: 17pt, fill: ulaval-gray)
    #if info.contact != none { block(above: 8pt, info.contact) }
    #if extra != none { block(above: 8pt, extra) }
  ]
  touying-slide(self: self, cover)
})

// Conserver la taille du gabarit chaque fois que le contenu tient dans la page.
#let fit-content(body) = layout(size => {
  let compose(s) = block(width: size.width, breakable: false)[
    #set text(size: s)
    #set table(stroke: 0.45pt + ulaval-gray.lighten(50%), inset: (x: .35em, y: .16em))
    #show figure.where(kind: table): set block(above: .3em, below: .3em)
    #body
  ]
  let selected = 20pt
  for s in (20pt, 19pt, 18pt, 17pt, 16pt, 15pt, 14pt, 13pt, 12pt, 11pt) {
    selected = s
    if measure(compose(s)).height <= calc.min(size.height, 380pt) - 3pt { break }
  }
  let content = compose(selected)
  let measured = measure(content)
  let hmax = calc.min(size.height, 380pt) - 3pt
  if measured.height > hmax {
    let ratio = hmax / measured.height * 100%
    align(center, scale(x: ratio, y: ratio, reflow: true, content))
  } else { content }
})

#let course-page(title, body) = slide(title: title, align: horizon)[#fit-content(body)]
#let divider(body) = focus-slide(body)
#let teacher-note(title, body) = course-page([Notes de cours · #title], body)
#let columns(widths, ..cells) = grid(columns: widths, gutter: 1em, align: left + horizon, ..cells.pos())
#let illustration(src, w: 80%, h: 165pt) = box(width: w, height: h)[#set image(width: 100%, height: 100%, fit: "contain"); #src]
#let highlight(body) = text(fill: ulaval-red, weight: "semibold", body)
