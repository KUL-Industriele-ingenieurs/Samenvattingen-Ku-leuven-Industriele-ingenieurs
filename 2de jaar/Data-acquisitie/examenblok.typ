#import "../../school-template.typ": *

// Zoals examenvraag, maar als gewoon blok (niet cursief, geen EXAMENTIP-label) en met
// optionele `figuur:`. Voor het hoofdstuk Examenvragen.typ. Het antwoord staat direct onder de vraag.
// `#nieuwe-sectie()` laat de nummering opnieuw bij 1 beginnen.

#let _groen = schoolGreen.darken(15%)
#let _vraag_nr = counter("examen-vraag-nr")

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
          .map(((i, optie)) => (_vakje(juist != none and letters.at(i) in upper(juist)), [#letters.at(i)], optie))
          .flatten(),
      )
    }
    block(
      width: 100%, above: 0.8em, breakable: true,
      stroke: (left: 1.5pt + _groen), inset: (left: 9pt, y: 2pt),
      [#text(weight: "bold", fill: _groen)[#if opties.len() > 0 [Waarom:] else [Antwoord:]] #uitleg],
    )
  })
}

#let nieuwe-sectie() = _vraag_nr.update(0)
