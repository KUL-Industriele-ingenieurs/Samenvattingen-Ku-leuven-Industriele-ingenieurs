// Argument in standaardvorm: premissen, dunne streep, conclusie.
// Rustig grijs vlak zonder rand of streep links, zodat het niet op een sidenote lijkt.

// Voor een keten met tussenconclusies: #argument-keten(("P1", [..]), ("C1", [..]), ...).
// Elk label dat met C begint, krijgt een streep erboven.
#let argument-keten(..stappen) = align(center, block(
  breakable: false, width: 92%, above: 1.2em, below: 1.2em,
  fill: luma(247), radius: 3pt, inset: (x: 10pt, y: 5pt),
  {
    set align(left)
    set par(justify: false)
    // grid, want het sjabloon maakt de eerste rij van een table vet
    grid(
      columns: (auto, 1fr),
      inset: (x: 4pt, y: 5pt),
      ..stappen.pos().enumerate().map(((i, (naam, inhoud))) => {
        let is-c = naam.starts-with("C")
        (
          ..if is-c { (grid.hline(y: i, stroke: 0.5pt + luma(150)),) },
          text(fill: luma(90), weight: "semibold")[(#naam)],
          if is-c [Dus: #inhoud] else { inhoud },
        )
      }).flatten(),
    )
  },
))

#let argument(premissen, conclusie) = argument-keten(
  ..premissen.enumerate().map(((i, p)) => (if premissen.len() == 1 { "P" } else { "P" + str(i + 1) }, p)),
  ("C", strong(conclusie)),
)
