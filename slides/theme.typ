// Gabarit commun aux dix modules de STT-1000.
#import "@preview/touying:0.7.4": config-common, config-info, themes
#import themes.metropolis: metropolis-theme, title-slide, slide, focus-slide

#let ink = rgb("#23373b")
#let course-slides(
  title: [],
  subtitle: [STT-1000],
  footer-title: auto,
  author: [Steven Golovkine],
  date: [Automne 2026],
  institution: [Université Laval],
  body,
) = {
  show: metropolis-theme.with(
    aspect-ratio: "16-9",
    config-common(breakable: false, detect-overflow: true),
    footer: self => [STT-1000 · #if footer-title == auto { title } else { footer-title }],
    config-info(
      title: title, subtitle: subtitle, author: author,
      date: date, institution: institution,
    ),
  )
  set text(font: "Libertinus Serif", lang: "fr", size: 20pt, fill: ink)
  set par(justify: false, leading: 0.45em)
  set list(indent: 1.05em, body-indent: 0.45em, spacing: 0.32em)
  set enum(indent: 1.05em, body-indent: 0.45em, spacing: 0.3em)
  show raw: set text(size: 16pt)
  body
}

// Conserver la taille du gabarit chaque fois que le contenu tient dans la page.
#let fit-content(body) = layout(size => {
  let compose(s) = block(width: size.width, breakable: false)[
    #set text(size: s)
    #set table(stroke: 0.45pt + rgb("#aab6b6"), inset: (x: .35em, y: .16em))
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
#let highlight(body) = text(fill: rgb("#a9510c"), weight: "semibold", body)
