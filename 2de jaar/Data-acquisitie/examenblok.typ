#import "../../school-template.typ": *

// Zoals examenvraag, maar als gewoon blok (niet cursief, geen EXAMENTIP-label) en met
// optionele `figuur:`. Voor het hoofdstuk Examenvragen.typ.

#let _groen = schoolGreen.darken(15%)

#let _vakje(juist) = box(
  width: 0.8em,
  height: 0.8em,
  baseline: 0.1em,
  radius: 1pt,
  stroke: 0.6pt + if juist { _groen } else { schoolGray },
  fill: if juist { _groen } else { none },
  if juist { align(center + horizon, text(fill: white, size: 0.65em, weight: "bold")[✓]) },
)

#let examenblok(bron, vraag, opties: (), juist: none, figuur: none, breedte: 55%, toon-figuur: false, uitleg) = block(width: 100%, above: 0.7em, below: 0.7em, breakable: true, {
  set text(size: 9pt)
  set par(leading: 0.55em, spacing: 0.65em)
  block(sticky: true, below: 0.2em)[#text(weight: "bold")[#bron:] #vraag]
  if toon-figuur and figuur != none {
    v(0.2em)
    // compacte hoogte, zodat figuren geen halve pagina innemen
    align(center, layout(maat => {
      let img = image(figuur, width: breedte)
      if measure(img, width: maat.width).height > 3.8cm { image(figuur, height: 3.8cm) } else { img }
    }))
  }
  if opties.len() > 0 {
    let letters = ("A", "B", "C", "D", "E", "F")
    let juist_up = if juist != none { upper(str(juist)) } else { none }
    v(0.2em)
    grid(
      columns: (auto, auto, 1fr),
      column-gutter: 0.45em,
      row-gutter: 0.35em,
      ..opties
        .enumerate()
        .map(((i, optie)) => {
          let j = letters.at(i) == juist_up
          let opmaak = c => if j { text(fill: _groen, weight: "bold", c) } else { c }
          (_vakje(j), opmaak[#letters.at(i)], opmaak(optie))
        })
        .flatten(),
    )
  }
  v(0.2em)
  [#text(weight: "bold")[#if opties.len() > 0 [Waarom:] else [Antwoord:]] #uitleg]
})
