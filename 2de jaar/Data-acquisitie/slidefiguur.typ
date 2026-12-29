// Slidefiguur met korte labels en pijlen erop. Alle posities in % van de figuur, vanaf linksboven.
//   #slide("L15-x.png", 8cm, onder: 10pt,
//     pijlen: ((60, 20, 48, 35, schoolRed),),          // van (x1, y1) naar (x2, y2), punt aan het einde
//     (61, 15, [valt weg], schoolRed), (5, 101, [meetpunt], schoolGreen))
// boven/onder: extra ruimte voor labels buiten de figuur. wit: laat een label de figuur eronder afdekken.
#let slide(bestand, breedte, boven: 0pt, onder: 0pt, wit: false, pijlen: (), ..labels) = pad(top: boven, bottom: onder, box(
  width: breedte,
  layout(maat => {
    let img = image("assets/" + bestand, width: maat.width)
    let (width: w, height: h) = measure(img)
    img
    for (x1, y1, x2, y2, kleur) in pijlen {
      let (ax, ay, bx, by) = (x1 / 100 * w, y1 / 100 * h, x2 / 100 * w, y2 / 100 * h)
      let hoek = calc.atan2((bx - ax) / 1pt, (by - ay) / 1pt)
      let kop(d, r) = (bx - d * calc.cos(hoek) - r * calc.sin(hoek), by - d * calc.sin(hoek) + r * calc.cos(hoek))
      place(top + left, line(start: (ax, ay), end: kop(4pt, 0pt), stroke: 0.9pt + kleur))
      place(top + left, polygon(fill: kleur, (bx, by), kop(5.5pt, 2.2pt), kop(5.5pt, -2.2pt)))
    }
    for (x, y, inhoud, kleur) in labels.pos() {
      place(top + left, dx: x / 100 * w, dy: y / 100 * h, box(
        fill: if wit { white } else { none }, outset: if wit { 1.5pt } else { 0pt },
        text(size: 8pt, weight: "medium", fill: kleur, inhoud)))
    }
  }),
))
