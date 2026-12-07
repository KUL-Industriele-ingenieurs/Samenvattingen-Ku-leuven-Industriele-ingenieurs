#import "../../school-template.typ": *

// Zoals examenvraag, maar als gewoon blok (niet cursief, geen EXAMENTIP-label) en met
// optionele `figuur:`. Voor het hoofdstuk Examenvragen.typ.

#let _groen = schoolGreen.darken(15%)
#let _vraag_nr = counter("examen-vraag-nr")
#let _sectie_antwoorden = state("examen-sectie-antwoorden", ())

#let _vakje(juist) = box(
  width: 0.8em,
  height: 0.8em,
  baseline: 0.1em,
  radius: 1pt,
  stroke: 0.6pt + if juist { _groen } else { schoolGray },
  fill: if juist { _groen } else { none },
  if juist { align(center + horizon, text(fill: white, size: 0.65em, weight: "bold")[✓]) },
)

#let examenblok(bron, vraag, opties: (), juist: none, figuur: none, breedte: 55%, toon-figuur: false, uitleg) = {
  _vraag_nr.step()
  _sectie_antwoorden.update(arr => {
    arr.push((bron: bron, juist: juist, uitleg: uitleg, is_mc: opties.len() > 0))
    arr
  })
  block(width: 100%, above: 1.4em, below: 1.4em, breakable: true, {
    set text(size: 9pt)
    set par(leading: 0.65em, spacing: 0.9em)
    block(sticky: true, below: 0.55em)[#text(weight: "bold")[Vraag #context _vraag_nr.display() (#bron):] #vraag]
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
      v(0.2em)
      grid(
        columns: (auto, auto, 1fr),
        column-gutter: 0.45em,
        row-gutter: 0.5em,
        ..opties
          .enumerate()
          .map(((i, optie)) => (_vakje(false), [#letters.at(i)], optie))
          .flatten(),
      )
    }
  })
}

#let antwoorden() = {
  context {
    let items = _sectie_antwoorden.get()
    if items.len() > 0 {
      block(
        width: 100%,
        above: 1.0em,
        below: 1.8em,
        breakable: true,
        fill: luma(248),
        stroke: (left: 2pt + _groen),
        inset: (left: 10pt, right: 10pt, y: 8pt),
        {
          set text(size: 8.8pt)
          set par(leading: 0.62em, spacing: 0.7em)
          block(sticky: true, below: 0.6em, text(weight: "bold", fill: _groen)[Antwoorden en uitleg])
          for (i, item) in items.enumerate() {
            block(below: 0.65em, breakable: true, {
              text(weight: "bold")[Vraag #(i + 1)]
              text(fill: schoolGray)[ (#item.bron)]
              if item.is_mc and item.juist != none {
                [ — #text(fill: _groen, weight: "bold")[Juist: #upper(str(item.juist))]]
              }
              [\ ]
              item.uitleg
            })
          }
        },
      )
    }
  }
  _sectie_antwoorden.update(_ => ())
  _vraag_nr.update(0)
}
