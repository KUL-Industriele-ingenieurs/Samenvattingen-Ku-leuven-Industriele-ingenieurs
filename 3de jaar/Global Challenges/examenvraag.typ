#import "../../school-template.typ": *

// Examenvraag als gewoon blok, zonder EXAMENTIP-label: opties met een vakje,
// het juiste vakje ingekleurd, daaronder waarom. Zonder opties (open/theorievraag) wordt de
// laatste parameter het uitgewerkte antwoord.
//   #examenvraag("23-24 vraag 1", [Een transducer is ...],
//     opties: ([..], [..], [..], [..]), juist: "B")[uitleg]
// Optioneel `figuur: "assets/x.png"` (en `breedte`) zet de figuur onder de vraag.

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

#let examenvraag(bron, vraag, opties: (), juist: none, figuur: none, breedte: 70%, uitleg) = block(width: 100%, above: 1.25em, below: 1.25em, breakable: false, {
  [#text(weight: "bold")[#bron:] #vraag]
  if figuur != none {
    v(0.3em)
    align(center, image(figuur, width: breedte))
  }
  if opties.len() > 0 {
    let letters = ("A", "B", "C", "D", "E", "F")
    let juist_up = if juist != none { upper(str(juist)) } else { none }
    v(0.3em)
    grid(
      columns: (auto, auto, 1fr),
      column-gutter: 0.5em,
      row-gutter: 0.6em,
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
  v(0.3em)
  [#text(weight: "bold")[#if opties.len() > 0 [Waarom:] else [Antwoord:]] #uitleg]
})
