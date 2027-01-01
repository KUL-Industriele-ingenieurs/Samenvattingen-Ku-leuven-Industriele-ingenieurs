#import "../../../school-template.typ": *

= Multiple constraints and conflicting objectives <ch:meerdere-rv>

Bij de performance index uit @sec:pi kies je de gewichten zelf, dus met andere gewichten kan een ander materiaal winnen. Meerdere constraints kun je zonder gewichten oplossen. Bij meerdere objectives heb je nog één weegfactor $alpha$ nodig, maar die heeft een fysische betekenis (bv. de waarde van 1 kg minder massa).

#waarschuwing(title: "Two different problems")[
  #table(
    columns: (auto, 1fr, 1fr),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
    inset: (x: 5pt, y: 4pt),
    [], [*Multiple constraints*], [*Conflicting objectives*],
    [Wat], [1 objective (bv. massa of kost), $>=$ 2 constraints (bv. stiffness én strength)], [$>=$ 2 objectives (bv. massa én kost), die tegen elkaar ingaan],
    [Oplossing], [$tilde(m) = max(m_1, m_2)$, dan kleinste $tilde(m)$], [penalty function $Z = C + alpha m$, dan kleinste $Z$],
    [Grafisch], [coupling line, helling 1, log-assen], [trade-off curve + penalty-lijn, lineaire assen],
  )
]

== Multiple constraints <sec:multiple-constraints>

Moet een licht onderdeel tegelijk stijf en sterk genoeg zijn, dan eist elke constraint een eigen minimale doorsnede. Elimineer je die free variable (zoals in @ch:basis), dan krijg je per constraint een massa $m_i$. Met de kleinste massa faalt het onderdeel op de andere constraint, dus beslist de grootste:

$ tilde(m) = max(m_1, m_2) $

De constraint die deze massa oplegt, heet de *active constraint*. Ze kan per materiaal verschillen. Daarna rangschik je de materialen op de kleinste $tilde(m)$.

=== Example: light, stiff and strong tie rod

#oefening(title: "Tie rod: analytical")[
  - *Objective:* minimale massa $m$
  - *Constraints:* stiffness $S$ en geen yielding onder de trekkracht $F_f$ (strength)
  - *Free:* doorsnede $A$ en materiaal. Gegeven $L_0 = 1 "m"$, $S = 3 dot 10^7 "N/m"$, $F_f = 10^5 "N"$.

  $ "OF:" quad m = A L_0 rho $
  $ "CF"_1": " S = (E A)/L_0 quad arrow.l.r.double quad A = (S L_0)/E quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $A$)] $
  $ => quad m_1 = underbrace(S L_0^2, "extensive") dot underbrace(rho/E, "intensive" = M_1) $
  $ "CF"_2": " F_f = A sigma_y quad arrow.l.r.double quad A = F_f/sigma_y quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $A$)] $
  $ => quad m_2 = underbrace(F_f L_0, "extensive") dot underbrace(rho/sigma_y, "intensive" = M_2) $
  $M_1$ en $M_2$ moet je hier *minimaliseren*, anders dan $M I^*$ in @ch:basis.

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
  Vet $=$ active constraint. Op stiffness alleen is staal het lichtst, maar een stalen staaf van 1,12 kg is niet sterk genoeg voor $F_f$. Ti-6-4 wint omdat zijn grootste massa kleiner is dan die van de andere twee.
]

=== Graphical: $m_1$ versus $m_2$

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

Boven de diagonaal in @fig:m1m2 is $m_2$ de grootste massa, dus beslist strength. Voor de ranking schuif je een box met zijn hoek op de diagonaal van linksonder naar rechtsboven. Het eerste materiaal in de box heeft de kleinste $tilde(m)$ en is nummer 1.

=== Coupling line on an index chart

Met massa's op de assen moet je elk punt opnieuw tekenen zodra $L_0$, $S$ of $F_f$ verandert. Met de indices $M_1$ en $M_2$ op de assen liggen de materialen vast, want een index bevat enkel materiaaleigenschappen. Dan verschuift enkel de grenslijn $m_1 = m_2$, de *coupling line*:

$ S L_0^2 M_1 = F_f L_0 M_2 => M_2 = underbrace((S L_0)/F_f, C_c) dot M_1 $

met $C_c$ de coupling constant (hier [-], maar de eenheid hangt af van de indices).

Op log-log-assen is de helling altijd 1 en lees je $C_c$ af als de $y$-waarde bij $M_1 = 1$, omdat $log 1 = 0$. Op lineaire assen is $C_c$ de helling.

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
    content((4.3, 2.45), text(size: 9pt)[hoek op de lijn, schuif van \ linksonder naar rechtsboven], anchor: "west")
    content((0.5, 4.2), text(size: 9pt)[strength actief], anchor: "west")
    content((4.4, 0.6), text(size: 9pt)[stiffness actief], anchor: "west")
  }),
  caption: [De coupling line deelt het chart in twee. De L-vormige box met hoek op de lijn bevat de beste materialen voor beide constraints.],
) <fig:coupling>

Bij $L_0 = 1 "m"$ is $C_c = 300$ en ligt enkel Ti-6-4 onder de lijn (stiffness actief). Bij $L_0 = 2 "m"$ wordt $C_c = 600$ en valt ook Al onder de lijn, zodat ook daar stiffness beslist. De ranking kan daardoor veranderen, maar blijft hier Ti-6-4, Al, staal.

Kijk altijd eerst wat er op de assen staat. $M_1$ en $M_2$ minimaliseer je, want de massa is er evenredig mee, dus de box start linksonder (@fig:coupling). Staan $M_1^* = E\/rho$ en $M_2^* = sigma_y\/rho$ op de assen, dan maximaliseer je en *start de box rechtsboven*. Nummer de materialen daarna expliciet (1, 2, 3), want zonder ranking verlies je op het examen veel punten.

== Conflicting objectives <sec:conflicting>

Wil je massa én kost minimaliseren, dan gaan die objectives tegen elkaar in: het lichtste materiaal is bijna nooit het goedkoopste.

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
  caption: [Trade-off plot. Schuif de penalty-lijn van linksonder naar rechtsboven. Het eerste punt dat ze raakt, heeft de kleinste $Z$.],
) <fig:tradeoff>

Een materiaal is *dominated* als een ander materiaal lichter én goedkoper is, dus dat kies je nooit. De *non-dominated* materialen vormen de trade-off curve in @fig:tradeoff. Daar wordt je ontwerp enkel nog lichter als je meer betaalt. Er zijn drie strategieën om te kiezen:
- *A. Trade-off curve:* hou enkel de non-dominated oplossingen en kies met intuïtie.
- *B. Objective als constraint:* leg een maximum kost op en minimaliseer de massa. Dat werkt, maar de grens is willekeurig. Een objective en een constraint omwisselen is een veelgemaakte examenfout.
- *C. Penalty function:* giet beide objectives in één getal. Dat is beter dan B, omdat het gewicht uit een echte waarde komt en niet uit een willekeurige grens.

=== Penalty function

Kilo's en dollars kun je niet optellen. Daarom reken je de massa eerst om naar geld met de *exchange constant* $alpha$: wat 1 kg minder massa over de levensduur waard is. Bij $alpha = 12 "$/kg"$ levert elke kg minder \$12 op en kost elke kg extra \$12. Daarna kun je kost en massa wel optellen:

#frm("Penalty function", $ Z = C + alpha m $, [$Z$ = penalty [\$], $C$ = kost [\$], $m$ = massa [kg], $alpha$ = exchange constant [\$/kg]. Kleinste $Z$ wint.])

Voor twee willekeurige objectives $P_1$ en $P_2$ krijgt elk objective zijn eigen exchange constant:

$ Z = alpha_1 P_1 + alpha_2 P_2 $

Hierboven is $alpha_1 = 1$, omdat de kost al in dollar staat, en $alpha_2 = alpha$.

Je schat $alpha$ uit de brandstofbesparing, de waarde van extra payload of historische data. Daarom verschilt ze per toepassing:

#table(
  columns: 6,
  align: (left, center, center, center, center, center),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
  inset: (x: 5pt, y: 3pt),
  [], [family car], [truck], [civil aircraft], [military aircraft], [space vehicle],
  [$alpha$ [\$/kg]], [1 tot 2], [5 tot 20], [100 tot 500], [500 tot 1000], [3000 tot 10 000],
)

Om de kleinste $Z$ op de trade-off plot te vinden, los je de penalty function op naar de grootheid op de verticale as:

$ m = -1/alpha C + Z/alpha $

Dat is een rechte met helling $-1\/alpha$, en alle punten op die rechte hebben dezelfde $Z$. Hoe dichter de lijn bij de oorsprong ligt, hoe kleiner $Z$. Daarom schuif je ze in @fig:tradeoff vanaf linksonder naar boven. De volgorde waarin ze de materialen raakt, is de ranking.

De helling toont welk objective doorweegt. Bij een groot $alpha$ is de lijn bijna horizontaal en telt vooral massa, bij een klein $alpha$ is ze steil en telt vooral kost. Let op twee dingen:
- Staat de kost op de verticale as, dan is de helling $-alpha$.
- De penalty-lijn is enkel recht op *lineaire* assen. Op log-assen is ze gekromd, maar het raakpunt blijft hetzelfde.

Deel je kost en massa door die van een referentieontwerp, dan wordt de penalty function dimensieloos.

#frm("Relative penalty function", $ Z^* = C/C_0 + alpha^* m/m_0 quad "met" quad alpha^* = alpha m_0/C_0 $, [$C_0$, $m_0$ = kost en massa van het referentieontwerp (bv. mild steel), $alpha^*$ = relative exchange constant [-].])

== Exercises <sec:oef-meerdere-rv>

#oefening(title: "E8.2 Cheap column: multiple constraints with cost")[
  - *Objective:* minimale kost $C$
  - *Constraints:* geen crushing ($sigma_c$), geen buckling (Euler)
  - *Free:* diameter $D$ en materiaal. Gegeven $F = 10^6 "N"$, $H = 3 "m"$.

Hierin is $C_m$ de prijs per kg.

  $ "OF:" quad C = C_m rho A H $
  $ "CF"_1": " F = A sigma_c quad arrow.l.r.double quad A = F/sigma_c quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $A$)] $
  $ => quad C_1 = underbrace(F H, "extensive") dot underbrace((C_m rho)/sigma_c, "intensive" = M_1) $
  $ "CF"_2": " F = (pi^2 E I)/H^2 quad "met" quad I = (pi D^4)/64 = A^2/(4 pi) quad => quad F = (pi E A^2)/(4 H^2) $
  $ arrow.l.r.double quad A = 2 H (F/(pi E))^(1\/2) quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $A$)] $
  $ => quad C_2 = underbrace((2 sqrt(F) H^2)/sqrt(pi), "extensive") dot underbrace((C_m rho)/E^(1\/2), "intensive" = M_2) $
  $ C = max(C_1, C_2) $

  Resultaat: wood en concrete ongeveer \$42 (crushing actief), brick en cast iron \$50 (buckling actief), steel \$70, Al \$125.
]

#oefening(title: "E8.3 Coupling lines for two columns")[
  - *Objective, constraints en free:* zoals in E8.2
  - *Gegeven:* kolom A met $F = 10^6 "N"$ en $H = 3 "m"$, kolom B met $F = 10^3 "N"$ en $H = 20 "m"$
  - *Gevraagd:* de coupling line van elke kolom op een chart van $M_1$ en $M_2$, met $sigma_c$ en $E$ in MPa

  Op de coupling line geven crushing en buckling dezelfde kost. Stel dus $C_1 = C_2$ en los op naar $M_2$.
  $ F H M_1 = (2 sqrt(F) H^2)/sqrt(pi) M_2 $
  $ M_2 = underbrace(sqrt(pi)/2 dot sqrt(F)/H, C_c) dot M_1 quad "(in SI)" $
  Op het chart staan $sigma_c$ en $E$ in MPa. Die getallen zijn $10^6$ keer kleiner dan in Pa. Ze staan in de noemer van $M_1$ en $M_2$, dus worden de indices groter:
  $ M_1 = (C_m rho)/sigma_c quad => quad M_(1,"chart") = 10^6 M_(1,"SI") $
  $ M_2 = (C_m rho)/E^(1\/2) quad => quad M_(2,"chart") = (10^6)^(1\/2) M_(2,"SI") = 10^3 M_(2,"SI") $
  Vul dat in de coupling line $M_(2,"SI") = C_c M_(1,"SI")$ in:
  $ M_(2,"chart")/10^3 = C_c M_(1,"chart")/10^6 quad => quad M_(2,"chart") = 10^(-3) C_c M_(1,"chart") $
  $ "Kolom A:" quad M_2 = sqrt(pi)/2 dot sqrt(10^6)/3 dot 10^(-3) dot M_1 = "0,295" M_1 $
  $ "Kolom B:" quad M_2 = sqrt(pi)/2 dot sqrt(10^3)/20 dot 10^(-3) dot M_1 = "1,40" dot 10^(-3) M_1 $

  #align(center, cetz.canvas(length: 1cm, {
    import cetz.draw: *
    // log-assen: x = log10(M1), y = log10(M2), onderrand bij M2 = 0,1
    let s = 2.6
    let p(x, y) = (x * s, (y + 1) * s)
    for x in (1, 2, 3) { line(p(x, -1), p(x, 1.6), stroke: 0.3pt + luma(210)) }
    for y in (0, 1) { line(p(0, y), p(3.6, y), stroke: 0.3pt + luma(210)) }
    // search boxes met de hoek op de coupling line
    rect(p(0, -1), p(1.151, 0.621), fill: schoolBlue.transparentize(90%), stroke: none)
    line(p(1.151, -1), p(1.151, 0.621), p(0, 0.621), stroke: 0.8pt + schoolBlue)
    line(p(2.968, -1), p(2.968, 0.114), p(0, 0.114), stroke: (paint: schoolRed, thickness: 0.8pt, dash: "dashed"))
    line(p(0, -1), p(3.7, -1), mark: (end: ">"))
    line(p(0, -1), p(0, 1.7), mark: (end: ">"))
    for (x, t) in ((0, "1"), (1, "10"), (2, "100"), (3, "1000")) {
      content((x * s, -0.12), text(size: 8pt)[#t], anchor: "north")
    }
    for (y, t) in ((-1, "0,1"), (0, "1"), (1, "10")) {
      content((-0.12, (y + 1) * s), text(size: 8pt)[#t], anchor: "east")
    }
    content((3.7 * s, -0.5), text(size: 9pt)[$M_1 = C_m rho \/ sigma_c$], anchor: "north-east")
    content((0, 2.75 * s), text(size: 9pt)[$M_2 = C_m rho \/ E^(1\/2)$], anchor: "south-west")
    // coupling lines
    line(p(0, -0.53), p(2.13, 1.6), stroke: 1.2pt + schoolBlue)
    line(p(1.854, -1), p(3.6, 0.746), stroke: 1.2pt + schoolRed)
    content(p(2.2, 1.5), text(fill: schoolBlue, size: 9pt)[kolom A: $C_c = "0,295"$], anchor: "west")
    content(p(3.6, 0.83), text(fill: schoolRed, size: 9pt)[kolom B: $C_c = "1,40" dot 10^(-3)$], anchor: "south-east")
    content(p(0.06, 1.45), text(size: 9pt)[boven de lijn: buckling actief], anchor: "west")
    content(p(3.05, -0.75), text(size: 9pt)[onder de lijn: \ crushing actief], anchor: "west")
    // kandidaten uit de tabel van E8.2
    for (x, y) in ((1.146, 0.544), (0.889, 0.695), (1.017, 1.043), (1.151, 0.114), (0.951, 0.695), (1.020, 0.836), (1.334, 1.091)) {
      circle(p(x, y), radius: 0.06, fill: black, stroke: none)
    }
    content(p(1.25, 0.50), text(size: 8pt)[wood], anchor: "west")
    content(p(1.25, 0.24), text(size: 8pt)[concrete], anchor: "west")
    content(p(0.84, 0.70), text(size: 8pt)[brick, cast iron], anchor: "east")
    content(p(0.97, 0.845), text(size: 8pt)[steel], anchor: "east")
    content(p(0.97, 1.06), text(size: 8pt)[granite], anchor: "east")
    content(p(1.334, 1.13), text(size: 8pt)[Al], anchor: "south")
  }))
  De punten zijn de kandidaten uit de opgave van E8.2. Bij kolom A liggen enkel wood en concrete onder de lijn, dus daar beslist crushing. De ranking is 1 wood en concrete (bijna even duur), 2 brick en cast iron, 3 steel, 4 granite, 5 Al.

  Kolom B is lang en licht belast, waardoor haar lijn veel lager ligt en alle kandidaten erboven vallen. Buckling beslist dan overal, dus telt enkel $M_2$. Concrete staat nu alleen op 1, gevolgd door wood.
]

#oefening(title: "Light truck: exchange constant")[
  - *Objectives:* minimale kost $C$, minimale massa $m$
  - *Gegeven:* $alpha = 12 "$/kg"$, staal als referentie
  - *Opties:* Al ($+2500 "$"$ en $-300 "kg"$) of CFRP ($+8000 "$"$ en $-500 "kg"$)

  $ Delta Z = Delta C + alpha Delta m $
  $ Delta Z_"Al" = 2500 - 12 dot 300 = -1100 "$" quad quad Delta Z_"CFRP" = 8000 - 12 dot 500 = +2000 "$" $

  Aluminium is de beste koop. CFRP kost 16 \$ per bespaarde kg, en dat is meer dan $alpha = 12 "$/kg"$. De ranking is 1 Al, 2 staal ($Delta Z = 0$), 3 CFRP.
]

#oefening(title: "E8.4 Exchange constant of a car")[
  $ alpha = "levenskost brandstof"/"massa" = (11 thin 455 "$")/(2315 "kg") = "4,95 $/kg" $
  Dit klopt omdat het verbruik evenredig is met de massa. In Europa (duurdere benzine) wordt het $27 thin 500 \/ 2315 = "11,9 $/kg"$.
]

#oefening(title: "E8.7bis Air cylinder: relative penalty function")[
  - *Objectives:* minimale massa en kost van een pressure vessel
  - *Constraint:* geen yielding bij gegeven druk, dus $m prop rho\/sigma_y$ en $C prop C_m rho\/sigma_y$
  - *Referentie:* mild steel ($m_0$, $C_0$)

  $ m/m_0 = rho/sigma_y dot sigma_(y,0)/rho_0 quad quad C/C_0 = (C_m rho)/sigma_y dot sigma_(y,0)/(C_(m,0) rho_0) $

  #table(
    columns: 5,
    align: (left, center, center, center, center),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
    inset: (x: 5pt, y: 3pt),
    [], [$m\/m_0$], [$C\/C_0$], [$Z^*_(alpha^*=1)$], [$Z^*_(alpha^*=100)$],
    [Mild steel], [1], [1], [2,00], [101],
    [Low alloy], [0,405], [0,626], [*1,03*], [41,1],
    [CFRP], [0,082], [6,24], [6,33], [*14,4*],
  )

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

#oefening(title: "E8.8 Foam for a refrigerated truck panel: penalty function without cost")[
  - *Objectives:* minimale thermal conductivity $lambda$ en maximale modulus $E$, want een stijve core laat dunnere skins toe en maakt het paneel lichter
  - *Constraint:* wanddikte van het paneel ligt vast
  - *Free:* materiaal

  Een penalty function minimaliseert beide objectives. Daarom gebruik je $1\/E$ in plaats van $E$.
  $ Z = lambda + alpha 1/E $
  $ lambda = -alpha 1/E + Z $

  De foams met de laagste $lambda$ zijn het minst stijf, dus moet je kiezen op de trade-off curve van $lambda$ tegen $1\/E$. Op lineaire assen schuif je een lijn met helling $-alpha$ van linksonder naar rechtsboven. De eerste foam die ze raakt, heeft de kleinste $Z$. Een groot $alpha$ geeft een stijvere foam, een klein $alpha$ een beter isolerende. De opgave geeft geen $alpha$, dus is er geen unieke beste foam.
]

#block(breakable: false, width: 100%)[
  #oefening(title: "Table legs: conflicting objectives")[
    - *Objectives:* minimale massa $m = pi r^2 L rho$ en minimale straal $r$ (slender)
    - *Constraint:* geen buckling, met $n$ de inklemmingsfactor [-]
    - *Free:* $r$ en materiaal

    $ "CF:" quad F = (n pi^2 E I)/L^2 = (n pi^3 E r^4)/(4 L^2) quad <=> quad r = underbrace(((4 F)/(n pi^3))^(1\/4) L^(1\/2), "extensive") dot underbrace(1/E^(1\/4), "intensive") $
    $ "OF:" quad m = pi r^2 L rho = underbrace(((4 F)/(n pi))^(1\/2) L^2, "extensive") dot underbrace(rho/E^(1\/2), "intensive" = M_1) $

    Hoe groter $E$, hoe kleiner $r$. Daarom mag je $M_2 = 1\/E$ nemen, want dat geeft dezelfde ranking als $1\/E^(1\/4)$. Er is geen exchange constant tussen $m$ en $r$ gegeven, dus gebruik je strategie A: plot $M_1$ tegen $M_2$ en kies op de trade-off curve. Composieten liggen daar, want ze zijn licht én stijf.
  ]
]
