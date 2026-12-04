// Adaptation des illustrations et des objets larges des slides au format A4.
// La mise en forme pédagogique reste celle de notes.typ.
#let illustration(src, w: 80%, h: 165pt) = block(
  width: w,
  breakable: false,
)[
  #set image(width: 100%, height: calc.min(h, 260pt), fit: "contain")
  #src
]

#let fit-width(body, kind) = layout(size => {
  let width = measure(body).width
  if width > size.width {
    let ratio = size.width / width
    if sys.inputs.at("check-layout", default: "false") == "true" {
      metadata((kind: kind, ratio: ratio, width: width))
    }
    scale(x: ratio * 100%, y: ratio * 100%, reflow: true, body)
  } else {
    body
  }
})

#let fit-table(body) = fit-width(body, "table-width")
#let fit-equation(body) = align(center, fit-width(body, "equation-width"))
