#import "../../../school-template.typ": *

= Meerdere randvoorwaarden en tegenstrijdige doelstellingen <ch:meerdere-rv>

#waarschuwing(title: "Twee verschillende problemen")[
  #table(
    columns: (auto, 1fr, 1fr),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
    inset: (x: 5pt, y: 4pt),
    [], [*Multiple constraints*], [*Conflicting objectives*],
    [Wat], [1 objective (massa), $>=$ 2 constraints (stijf én sterk)], [$>=$ 2 objectives (massa én kost), die tegen elkaar ingaan],
    [Oplossing], [$tilde(m) = max(m_1, m_2)$, dan kleinste $tilde(m)$], [penalty function $Z = C + alpha m$, dan kleinste $Z$],
    [Grafisch], [coupling line, helling 1, log-assen], [trade-off curve + penalty-lijn, helling $-1\/alpha$, lineaire assen],
  )
  Verwar je de twee, dan is de vraag fout. Massa en kost zijn altijd objectives, nooit constraints.
]

== Multiple constraints <sec:multiple-constraints>

- Per constraint leid je een massa $m_i$ af, met de free variable geëlimineerd (zoals in @ch:basis).
- Het onderdeel moet aan *alle* constraints voldoen, dus de grootste massa beslist: dat is de *active constraint*.
- Per materiaal neem je $tilde(m) = max(m_1, m_2)$. Daarna rangschik je op de kleinste $tilde(m)$.
- Er wordt niets opgeteld. Welke constraint actief is, volgt uit de getallen, niet uit een keuze.

=== Voorbeeld: licht, stijf en sterk trekstaafje

#oefening(title: "Tie rod: analytisch")[
  - *Objective:* minimale massa $m$
  - *Constraints:* stijfheid $S$ (stiffness) en geen vloeien onder $F_f$ (strength)
  - *Free:* doorsnede $A$ en materiaal. Gegeven $L_0 = 1 "m"$, $S = 3 dot 10^7 "N/m"$, $F_f = 10^5 "N"$.

  $ "OF:" quad m = A L_0 rho $
  $ "CF"_1": " S = (E A)/L_0 quad arrow.l.r.double quad A = (S L_0)/E quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $A$)] $
  $ => quad m_1 = underbrace(S L_0^2, "extensief") dot underbrace(rho/E, "intensief" = M_1) $
  $ "CF"_2": " F_f = A sigma_y quad arrow.l.r.double quad A = F_f/sigma_y quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $A$)] $
  $ => quad m_2 = underbrace(F_f L_0, "extensief") dot underbrace(rho/sigma_y, "intensief" = M_2) $

  #table(
    columns: 5,
    align: (left, center, center, center, center),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
    inset: (x: 6pt, y: 3pt),
    [*Materiaal*], [$m_1$ [kg]], [$m_2$ [kg]], [$tilde(m)$ [kg]], [*Rank*],
    [1020 steel], [1,12], [*2,45*], [2,45], [3],
    [6061 Al], [1,16], [*2,25*], [2,25], [2],
    [Ti-6-4], [*1,15*], [0,46], [1,15], [*1*],
  )
  Vet $=$ active constraint. Ti-6-4 is per constraint nooit de lichtste bij $m_1$, maar wint omdat zijn slechtste geval het minst slecht is.
]

=== Grafisch: $m_1$ tegen $m_2$

#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let sx = 2.4
    let sy = 2.0
    // gebieden
    line((0, 0), (3 * sx, 3 * sy), stroke: (paint: schoolBlue, thickness: 1.2pt))
    // assen
    line((0, 0), (3.2 * sx, 0), mark: (end: ">"))
    line((0, 0), (0, 3.2 * sy), mark: (end: ">"))
    content((3.2 * sx, -0.6), [$m_1$ (stiffness) [kg]], anchor: "north-east")
    content((-0.15, 3.2 * sy), [$m_2$ (strength) [kg]], anchor: "east")
    for v in (1, 2, 3) {
      line((v * sx, 0), (v * sx, -0.1))
      content((v * sx, -0.15), [#v], anchor: "north")
      line((0, v * sy), (-0.1, v * sy))
      content((-0.15, v * sy), [#v], anchor: "east")
    }
    content((3 * sx, 3 * sy + 0.1), text(fill: schoolBlue)[$m_1 = m_2$], anchor: "south")
    content((0.35 * sx, 2.9 * sy), text(fill: schoolRed, size: 9pt)[strength actief \ (boven de lijn)], anchor: "west")
    content((2.2 * sx, 0.45 * sy), text(fill: schoolGreen, size: 9pt)[stiffness actief \ (onder de lijn)], anchor: "west")
    // punten
    let pts = (("Steel", 1.12, 2.45, schoolRed, "east"), ("Al", 1.16, 2.25, schoolRed, "east"), ("Ti-6-4", 1.15, 0.46, schoolGreen, "west"))
    for (n, x, y, c, a) in pts {
      circle((x * sx, y * sy), radius: 0.08, fill: c, stroke: none)
      content((x * sx + (if a == "west" { 0.15 } else { -0.15 }), y * sy), text(size: 9pt)[#n], anchor: a)
    }
    // projectie naar de diagonaal: m~ = max
    line((1.12 * sx, 2.45 * sy), (2.45 * sx, 2.45 * sy), stroke: (paint: schoolRed, dash: "dashed"))
    line((1.16 * sx, 2.25 * sy), (2.25 * sx, 2.25 * sy), stroke: (paint: schoolRed, dash: "dashed"))
    line((1.15 * sx, 0.46 * sy), (1.15 * sx, 1.15 * sy), stroke: (paint: schoolGreen, dash: "dashed"))
    for (v, lab) in ((2.45, "3"), (2.25, "2"), (1.15, "1")) {
      circle((v * sx, v * sy), radius: 0.07, fill: white, stroke: schoolBlue)
    }
    content((2.5 * sx, 2.42 * sy), text(size: 8pt)[$tilde(m)$ = 2,45 kg (3)], anchor: "west")
    content((2.3 * sx, 2.2 * sy), text(size: 8pt)[$tilde(m)$ = 2,25 kg (2)], anchor: "west")
    content((1.2 * sx, 1.15 * sy), text(size: 8pt)[$tilde(m)$ = 1,15 kg (1)], anchor: "west")
  }),
  caption: [Elk punt schuift naar de diagonaal langs zijn kleinste massa: dat geeft $tilde(m)$. Hoe lager op de diagonaal, hoe beter.],
) <fig:m1m2>

=== Coupling line op een chart van indices

Op de massa's staan nog $L_0$, $S$ en $F_f$. Gelijkstellen van $m_1 = m_2$ ontkoppelt de geometrie van de materiaaleigenschappen:

$ S L_0^2 M_1 = F_f L_0 M_2 => M_2 = underbrace((S L_0)/F_f, C_c) dot M_1 $

met: $C_c$ = coupling constant [-], enkel bepaald door de ontwerpdata.

#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    line((0, 0), (7, 0), mark: (end: ">"))
    line((0, 0), (0, 5.2), mark: (end: ">"))
    content((7, -0.3), [$log M_1 = log(rho\/E)$], anchor: "north-east")
    content((0.1, 5.3), [$log M_2 = log(rho\/sigma_y)$], anchor: "south-west")
    // twee coupling lines
    line((0.3, 0.3), (5.3, 5.3), stroke: (paint: schoolBlue, thickness: 1.2pt))
    line((1.3, 0.3), (6.3, 5.3), stroke: (paint: schoolBlue, dash: "dashed"))
    content((5.3, 5.4), text(fill: schoolBlue, size: 9pt)[$C_c$ groot], anchor: "south-east")
    content((6.3, 5.4), text(fill: schoolBlue, size: 9pt)[$C_c$ klein], anchor: "south-west")
    content((3.6, 1.25), text(size: 9pt)[helling 1: $log M_2 = log M_1 + log C_c$], anchor: "west")
    // search box, hoek op de lijn
    let c = (2.6, 2.6)
    line((2.6, 0), c, (0, 2.6), stroke: (paint: schoolRed, thickness: 1.2pt))
    rect((0, 0), c, fill: schoolRed.transparentize(88%), stroke: none)
    content((0.95, 2.0), text(fill: schoolRed, size: 9pt)[search \ region])
    circle(c, radius: 0.08, fill: schoolRed, stroke: none)
    line((4.2, 2.45), (2.75, 2.6), stroke: 0.6pt, mark: (end: ">", size: 0.15))
    content((4.3, 2.45), text(size: 9pt)[hoek op de lijn, \ schuif naar linksonder], anchor: "west")
    content((0.5, 4.2), text(size: 9pt)[strength actief], anchor: "west")
    content((4.4, 0.6), text(size: 9pt)[stiffness actief], anchor: "west")
  }),
  caption: [De coupling line deelt het chart in twee. De L-vormige box met hoek op de lijn bevat de beste materialen voor beide constraints.],
) <fig:coupling>

- $C_c$ verandert de ranking. Bij $L_0 = 1 "m"$ is $C_c = 300$: enkel Ti-6-4 ligt onder de lijn (stiffness actief).
- Bij $L_0 = 2 "m"$ wordt $C_c = 600$ en schuift de lijn op. Ook Al valt dan onder de lijn, zodat zijn stijfheid beslist.
- Bij drie constraints (de drijfstang: fatigue, buckling en slaglengte $L$) teken je per paar een coupling line en kies je in het snijgebied.

== Conflicting objectives <sec:conflicting>

Twee objectives die tegen elkaar ingaan, bijvoorbeeld massa en kost: het lichtste materiaal is bijna nooit het goedkoopste.

#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    line((0, 0), (7.5, 0), mark: (end: ">"))
    line((0, 0), (0, 5), mark: (end: ">"))
    content((7.5, -0.3), [kost $C$ (lineair)], anchor: "north-east")
    content((0.1, 5.1), [massa $m$ (lineair)], anchor: "south-west")
    // trade-off curve
    let curve = ((0.7, 4.3), (1.0, 2.8), (1.6, 1.8), (2.6, 1.15), (4.0, 0.75), (6.5, 0.45))
    catmull(..curve, stroke: (paint: schoolBlue, thickness: 1.2pt))
    for p in curve { circle(p, radius: 0.08, fill: schoolBlue, stroke: none) }
    // gedomineerde punten
    for p in ((2.2, 3.4), (3.4, 2.3), (4.6, 3.0), (5.3, 2.25), (2.9, 4.1), (6.2, 2.6)) {
      circle(p, radius: 0.08, fill: luma(180), stroke: none)
    }
    content((7.4, 4.7), text(fill: luma(110), size: 9pt)[grijs = dominated: een ander \ punt is lichter én goedkoper], anchor: "north-east")
    content((6.6, 0.6), text(fill: schoolBlue, size: 9pt)[trade-off curve \ (non-dominated)], anchor: "south")
    // penalty line, raakt in (2.6, 1.15), helling -1/alpha = -0.45
    let s = -0.45
    line((2.6 - 2.4, 1.15 - s * 2.4), (2.6 + 2.5, 1.15 + s * 2.5), stroke: (paint: schoolRed, thickness: 1pt))
    line((2.6 - 2.4, 0.4 - s * 2.4), (2.6 + 0.85, 0.4 + s * 0.85), stroke: (paint: schoolRed, dash: "dashed"))
    circle((2.6, 1.15), radius: 0.12, stroke: (paint: schoolRed, thickness: 1.2pt))
    content((5.2, 0.15), text(fill: schoolRed, size: 9pt)[helling $-1\/alpha$], anchor: "west")
    line((2.72, 1.25), (3.95, 1.75), stroke: (paint: schoolRed, thickness: 0.5pt))
    content((4.0, 1.75), text(fill: schoolRed, size: 9pt)[optimum: raakpunt], anchor: "west")
    content((0.25, 0.9), text(fill: schoolRed, size: 8pt)[lagere $Z$: \ geen materiaal], anchor: "north-west")
  }),
  caption: [Trade-off plot. Schuif de penalty-lijn naar linksonder tot hij de curve raakt.],
) <fig:tradeoff>

Drie strategieën:
- *A. Trade-off curve:* hou enkel de non-dominated oplossingen en kies met intuïtie.
- *B. Objective als constraint:* leg een maximum kost op en minimaliseer de massa. Dat werkt, maar de grens is willekeurig.
- *C. Penalty function:* giet beide objectives in één getal. Dit is de betere manier.

#frm("Penalty function", $ Z = C + alpha m quad <=> quad m = -1/alpha C + Z/alpha $, [$Z$ = penalty [\$], $alpha$ = exchange constant [\$/kg]: wat 1 kg minder massa waard is. Kleinste $Z$ wint.])

- Groot $alpha$: lijn bijna horizontaal, massa telt (luchtvaart). Klein $alpha$: lijn steil, kost telt.
- $alpha$ hangt af van de sector: staal 3 tot 6, auto 6 tot 20, luchtvaart 100 tot 600, ruimtevaart 5000 tot 10 000 \$/kg.
- De penalty-lijn is enkel recht op *lineaire* assen. Op log-assen is hij gekromd, maar het raakpunt blijft hetzelfde.

#frm("Relatieve penalty function", $ Z^* = C/C_0 + alpha^* m/m_0 quad "met" quad alpha^* = alpha m_0/C_0 $, [$C_0$, $m_0$ = kost en massa van het referentieontwerp (zacht staal), $alpha^*$ = relatieve exchange constant [-].])

== Oefeningen <sec:oef-meerdere-rv>

#oefening(title: "E8.2 Goedkope kolom: multiple constraints met kost")[
  - *Objective:* minimale kost $C$
  - *Constraints:* niet pletten ($sigma_c$), niet knikken (Euler)
  - *Free:* diameter $D$ en materiaal. Gegeven $F = 10^6 "N"$, $H = 3 "m"$.

  $ "OF:" quad C = C_m rho A H $
  $ "CF"_1": " F = A sigma_c quad arrow.l.r.double quad A = F/sigma_c quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $A$)] $
  $ => quad C_1 = underbrace(F H, "extensief") dot underbrace((C_m rho)/sigma_c, "intensief" = M_1) $
  $ "CF"_2": " F = (pi^2 E I)/H^2 quad "met" quad I = (pi D^4)/64 = A^2/(4 pi) quad => quad F = (pi E A^2)/(4 H^2) $
  $ arrow.l.r.double quad A = 2 H (F/(pi E))^(1\/2) quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $A$)] $
  $ => quad C_2 = underbrace((2 sqrt(F) H^2)/sqrt(pi), "extensief") dot underbrace((C_m rho)/E^(1\/2), "intensief" = M_2) $
  $ C = max(C_1, C_2) $

  Resultaat: hout en beton ongeveer \$42 (pletten actief), baksteen en gietijzer \$50 (knikken actief), staal \$70, Al \$125.
]

#oefening(title: "Light truck: exchange constant")[
  - *Objectives:* minimale kost $C$, minimale massa $m$
  - *Gegeven:* $alpha = 12 "$/kg"$, staal als referentie
  - *Opties:* Al: $+2500 "$"$ en $-300 "kg"$; CFRP: $+8000 "$"$ en $-500 "kg"$

  $ Delta Z = Delta C + alpha Delta m $
  $ Delta Z_"Al" = 2500 - 12 dot 300 = -1100 "$" quad quad Delta Z_"CFRP" = 8000 - 12 dot 500 = +2000 "$" $

  Aluminium is de beste koop. CFRP kost 16 \$ per bespaarde kg, en dat is meer dan $alpha = 12 "$/kg"$.
]

#oefening(title: "E8.4 Exchange constant van een auto")[
  $ alpha = "levenskost brandstof"/"massa" = (11 thin 455 "$")/(2315 "kg") = "4,95 $/kg" $
  Dit klopt omdat het verbruik evenredig is met de massa. In Europa (duurdere benzine) wordt het $27 thin 500 \/ 2315 = "11,9 $/kg"$.
]

#oefening(title: "E8.7bis Luchtcilinder: relatieve penalty")[
  - *Objectives:* minimale massa en kost van een drukvat
  - *Constraint:* niet vloeien bij gegeven druk, dus $m prop rho\/sigma_y$ en $C prop C_m rho\/sigma_y$
  - *Referentie:* mild steel ($m_0$, $C_0$)

  $ m/m_0 = rho/sigma_y dot sigma_(y,0)/rho_0 quad quad C/C_0 = (C_m rho)/sigma_y dot sigma_(y,0)/(C_(m,0) rho_0) $

  #table(
    columns: 5,
    align: (left, center, center, center, center),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
    inset: (x: 5pt, y: 3pt),
    [], [$m\/m_0$], [$C\/C_0$], [$Z^*_(alpha^*=1)$], [$Z^*_(alpha^*=100)$],
    [Mild steel], [1], [1], [2,00], [101],
    [Low alloy], [0,41], [0,63], [*1,03*], [41,1],
    [CFRP], [0,082], [6,24], [6,33], [*14,4*],
  ),

  #align(center, cetz.canvas(length: 1.15cm, {
    import cetz.draw: *
    // x = C/C0 (1 eenheid), y = m/m0 geschaald met sy
    let sy = 4.0
    line((0, 0), (7.3, 0), mark: (end: ">"))
    line((0, 0), (0, 1.2 * sy), mark: (end: ">"))
    for x in (1, 2, 3, 4, 5, 6) {
      line((x, 0), (x, -0.08))
      content((x, -0.15), text(size: 8pt)[#x], anchor: "north")
    }
    for (v, t) in ((0.5, "0,5"), (1, "1")) {
      line((0, v * sy), (-0.08, v * sy))
      content((-0.15, v * sy), text(size: 8pt)[#t], anchor: "east")
    }
    content((7.3, -0.15), text(size: 9pt)[$C\/C_0$], anchor: "north-east")
    content((0.1, 1.2 * sy), text(size: 9pt)[$m\/m_0$], anchor: "south-west")
    // alpha* = 1: m = 1.03 - C
    line((0, 1.03 * sy), (1.03, 0), stroke: (paint: schoolGreen, thickness: 1pt))
    // alpha* = 100: m = (14.4 - C)/100
    line((0, 0.144 * sy), (7, 0.074 * sy), stroke: (paint: schoolRed, thickness: 1pt))
    for (x, y) in ((1, 1), (0.63, 0.41), (6.24, 0.082)) {
      circle((x, y * sy), radius: 0.07, fill: black, stroke: none)
    }
    content((1.18, 1 * sy), text(size: 9pt)[mild steel], anchor: "west")
    content((0.82, 0.41 * sy), text(size: 9pt)[low alloy], anchor: "west")
    content((6.24, 0.082 * sy + 0.15), text(size: 9pt)[CFRP], anchor: "south")
    content((0.75, 0.72 * sy), text(fill: schoolGreen, size: 9pt)[$alpha^* = 1$: helling $-1$], anchor: "west")
    content((2.6, 0.29 * sy), text(fill: schoolRed, size: 9pt)[$alpha^* = 100$: bijna vlak], anchor: "west")
  }))
  Bij $alpha^* = 1$ wint low alloy steel, bij $alpha^* = 100$ wint CFRP. Low alloy steel verslaat mild steel altijd, want hij is lichter én goedkoper.
]

#oefening(title: "Table legs: conflicting objectives")[
  - *Objectives:* minimale massa $m$ en zo slank mogelijk (minimale straal $r$)
  - *Constraint:* niet knikken, $F <= n pi^2 E I \/ L^2$ met $I = pi r^4 \/ 4$
  - *Free:* $r$ en materiaal

  $ "OF"_1": " m = pi r^2 L rho quad quad "OF"_2": " r $
  $ "CF:" quad F = (n pi^2 E)/L^2 dot (pi r^4)/4 $
  $ arrow.l.r.double quad r = underbrace(((4 F)/(n pi^3))^(1\/4) L^(1\/2), "extensief") dot underbrace(1/E^(1\/4), "intensief": M_2 prop 1\/E) quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $r$)] $
  $ m = pi L rho dot ((4 F)/(n pi^3))^(1\/2) L/E^(1\/2) = underbrace(((4 F)/(n pi))^(1\/2) L^2, "extensief") dot underbrace(rho/E^(1\/2), "intensief" = M_1) $

  Plot $M_1$ tegen $M_2$ en kies op de trade-off curve. Composieten liggen daar, want ze zijn licht én stijf.
]

#examenbox[Krijg je een grafiek met een lijn van helling 1 op log-assen, dan is het een coupling line (multiple constraints). Een rechte met negatieve helling op lineaire assen is een penalty-lijn (conflicting objectives).]
