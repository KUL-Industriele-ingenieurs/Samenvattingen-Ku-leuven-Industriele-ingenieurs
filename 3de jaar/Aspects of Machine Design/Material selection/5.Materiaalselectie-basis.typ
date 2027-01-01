#import "../../../school-template.typ": *

= Material selection: the basics <ch:basis>

Er bestaan meer dan 160 000 materialen, dus je kunt ze niet één voor één vergelijken.

== The material universe <sec:universum>

Materialen zijn ingedeeld in zes *families*, met *classes* en *subclasses*. Een *member* is één specifiek materiaal met zijn *attributes* (materiaaleigenschappen).

#figure(
  image("assets/Materiaaluniversum.png", width: 12cm),
  caption: [Van universe naar family, class, subclass en member.],
  label: <fig:universum>,
)

== The four-step strategy <sec:strategie>

#grid(
  columns: (1fr, auto),
  gutter: 12pt,
  [
    De vier stappen zijn iteratief, dus als in de documentation een constraint blijkt te ontbreken, ga je terug naar de translation.
  ],
  figure(image("assets/Selectiestrategie.png", width: 6cm), caption: [Selection strategy.]),
)

=== Step 1: translation <sec:translation>

Een ontwerpeis zoals "een veilig vizier" kun je niet in een databank opzoeken, dus vertaal je ze met vier vragen:

#table(
  columns: (auto, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
  inset: (x: 5pt, y: 4pt),
  [*Begrip*], [*Vraag*],
  [Function], [Wat doet het onderdeel?],
  [Constraints], [Welke voorwaarden gelden?],
  [Objective], [Wat moet je maximaliseren of minimaliseren?],
  [Free variables], [Wat kies je vrij: materiaal en meestal een geometrische maat?],
)

Een *constraint* beperkt altijd het objective. *Non-negotiable constraints* zijn nodig voor de functie en de screening, terwijl *negotiable constraints* enkel wenselijk zijn.

#wrap-figure(image("assets/Vizier-helm.png", width: 3.5cm), caption: [Vizier van een helm.], label: <fig:vizier>)[
  Vizier (@fig:vizier):
  - *Function:* helder zicht en gezichtsbescherming.
  - *Constraints:* transparant en vormbaar, want het is dubbel gekromd.
  - *Objective:* maximale veiligheid via hoge fracture toughness $K_(1c)$.
  - *Free:* materiaal en dikte.
]

#waarschuwing(title: "Mass and cost are objectives")[
  Minimale massa of kost is altijd een objective, nooit een constraint. Stijfheid, sterkte en $T_max$ zijn constraints, omdat ze de massa en kost beperken. Enkel een opgelegde bovengrens maakt kost of massa een constraint, zoals bij de CD case (E4.10 in @sec:oef-basis). Op het examen is het objective minimale massa en/of kost, en dient het vizier enkel als voorbeeld.
]

=== Step 2: screening <sec:screening>

Constraints geven *attribute limits*, waardoor bij het vizier ondoorzichtige of niet-vormbare materialen afvallen:
- *Quantitative*: waarde, eenheid en grenswaarde, zoals $E$, $rho$ of $sigma_y$.
- *Qualitative*: zonder eenheid, beoordeeld als poor, good of excellent, zoals corrosiebestendigheid of transparantie.

=== Step 3: ranking <sec:ranking>

Na de screening rangschik je de overblijvers volgens het objective, zonder nog te schrappen:
- op *één eigenschap*, zoals $K_(1c)$ (hoog naar laag).
- op een *combinatie*, de *material index* (@sec:mi), wat meestal nodig is.

=== Step 4: documentation <sec:documentation>

Een vergeten constraint zoals fracture toughness kan een glazen baseballbat op 1 zetten, dus controleer je de topkandidaten in handbooks en data sheets van leveranciers:
- case studies en failure analyses
- corrosiebestendigheid
- prijs en beschikbaarheid
- maakbaarheid.

== Material index <sec:mi>

Een materiaal met lage $rho$ en $E$ vraagt een dikkere plaat en kan zwaarder zijn. De *material index* $M I$ is de combinatie van *intensive* materiaaleigenschappen die het objective bepaalt. Je vindt hem in vijf stappen:

+ Stel de *objective function* (OF) op (massa of kost).
+ Stel de *constraint function* (CF) op.
+ Zonder de *free variable* af uit CF.
+ Substitueer die in OF.
+ Splits in belasting, geometrie en intensive eigenschappen. Die laatste is de $M I$.

Werk symbolisch, ook bij gegeven getallen, en laat constanten ($C_1$) staan omdat ze de ranking niet veranderen.

=== Example: floor panel of a race car <sec:mi-plaat>

#figure(
  image("assets/Bodemplaat.png", width: 7cm),
  caption: [Bodemplaat: $L$ en $w$ liggen vast, de dikte $t$ is vrij.],
  label: <fig:plaat>,
)

- *Objective:* minimale massa $m$.
- *Constraint:* voldoende stiffness $S$ (*stiffness-limited design*).
- *Free:* dikte $t$ en materiaal (@fig:plaat).

*1. Objective function:*
$ m = rho V = rho L w t $

*2. Constraint function* (formularium):
$ S = (C_1 E I) / L^3 quad "met" quad I = (w t^3) / 12 quad arrow.r.double quad S = (C_1 E w t^3) / (12 L^3) $

met $S$ de stijfheid [N/m], $C_1$ de constante voor belasting en inklemming [-] en $I$ het second moment of area [m⁴].

*3. Free variable afzonderen:*
$ t = ((12 S L^3) / (C_1 E w))^(1 slash 3) $

#block(breakable: false, width: 100%)[
  *4. Substitueren in OF:*
  $
    m = underbrace(((12 S) / C_1)^(1 slash 3), "belasting") dot underbrace(w^(2 slash 3) L^2, "geometrie") dot underbrace(rho / E^(1 slash 3), "materiaal")
  $
]

*5. Material index.* Enkel $rho$ en $E$ zijn intensive eigenschappen, dus $M I = rho slash E^(1 slash 3)$. De kleinste $M I$ wint omdat $m$ ermee evenredig is. Het handboek rangschikt dalend met $M I^* = 1 slash M I$. Gemengde eenheden ([GPa], [kg/m³]) geven een constante schaalfactor en dienen enkel voor ranking.

#frm(
  "Material index: light, stiff panel",
  $M I^* = 1 / (M I) = E^(1 slash 3) / rho quad "maximaliseren"$,
  [met: $E$ = Young's modulus [GPa], $rho$ = dichtheid [kg/m³]. Free variable: dikte $t$. Helling 3 op een $E$–$rho$-chart.],
)

=== Ranking: analytical or graphical <sec:grafisch>

*Analytical*: je berekent $M I^*$ per kandidaat. Omdat dat foutgevoelig is, gebruikt CES Edupack het gemiddelde van elk bereik.

*Graphical*: zet de teller van $M I^*$ op de y-as en de noemer op de x-as. Op log-assen geeft gelijke $M I^*$ een rechte:
$ log M I^* = 1/3 log E - log rho arrow.l.r.double log E = 3 log rho + 3 log M I^* $

Deze *material index line* (of *design line*) heeft helling $a = 3$. Een hogere $M I^*$ vergroot $b = 3 log M I^*$, waardoor ze evenwijdig omhoog en naar linksboven schuift.

#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    // log-assen met even lange decades: x = log10(rho) vanaf 2, y = log10(E) vanaf -1
    let d = 1.6
    let p(x, y) = ((x - 2) * d, (y + 1) * d)
    line(p(2, -1), p(4.6, -1), mark: (end: "stealth"))
    line(p(2, -1), p(2, 3.2), mark: (end: "stealth"))
    content((2.6 * d, -0.5), [$rho$ [kg/m³]], anchor: "north-east")
    content((0.1, 4.2 * d), [$E$ [GPa]], anchor: "south-west")
    for (x, t) in ((2, "100"), (3, "1000"), (4, "10 000")) {
      line(p(x, -1), ((x - 2) * d, -0.08))
      content(((x - 2) * d, -0.14), text(size: 8pt)[#t], anchor: "north")
    }
    for (y, t) in ((-1, "0,1"), (0, "1"), (1, "10"), (2, "100"), (3, "1000")) {
      line(p(2, y), (-0.08, (y + 1) * d))
      content((-0.14, (y + 1) * d), text(size: 8pt)[#t], anchor: "east")
    }
    // MI-lijnen met helling 3: log E = 3 log rho + c, door de kandidaat
    for (c, nr) in ((-7.53, "1"), (-8.45, "2"), (-9.37, "3")) {
      line(p((-1 - c) / 3, -1), p((2.8 - c) / 3, 2.8), stroke: (
        paint: schoolRed,
        thickness: 1.2pt,
        dash: if nr == "1" { none } else { "dashed" },
      ))
      content(p((2.9 - c) / 3, 2.9), text(fill: schoolRed, size: 9pt)[#nr], anchor: "south")
    }
    // kandidaten
    for (x, y) in ((3.19, 2.04), (3.431, 1.845), (3.895, 2.316)) {
      circle(p(x, y), radius: 0.08, fill: black, stroke: none)
    }
    content(p(3.11, 2.04), text(size: 8pt)[CFRP], anchor: "east")
    content(p(3.49, 1.8), text(size: 8pt)[Al], anchor: "west")
    content(p(3.96, 2.28), text(size: 8pt)[steel], anchor: "west")
    // helling-driehoek
    line(p(3.7, -0.5), p(4.1, -0.5), p(4.1, 0.7), close: true, stroke: 0.6pt)
    content(p(3.9, -0.55), text(size: 8pt)[1], anchor: "north")
    content(p(4.15, 0.1), text(size: 8pt)[3], anchor: "west")
    line(p(2.7, 0.9), p(2.35, 1.25), stroke: 1pt + schoolGreen, mark: (end: "stealth"))
    content(p(2.06, 1.32), text(fill: schoolGreen, size: 8pt)[hogere $M I^*$], anchor: "south-west")
  }),
  caption: [Graphical ranking van drie kandidaten voor een lichte, stijve plaat (helling 3).],
  label: <fig:mi-lijn>,
)

Het laatst geraakte materiaal linksboven staat op 1, daarna schuif je naar rechtsonder (@fig:mi-lijn). Staal is het stijfste, maar eindigt laatste door zijn hoge dichtheid.

#examenbox[
  Rangschik op het examen *alle* kandidaten met parallelle lijnen (1, 2, 3, ...) en vergeet de documentation niet.
]

Helling 1, 2 en 3 horen bij $E slash rho$, $E^(1 slash 2) slash rho$ en $E^(1 slash 3) slash rho$. Per eenheid helling stijgt de lijn één decade in $E$ per decade in $rho$, dus kan een andere helling de winnaar wijzigen (@fig:mi-ces).

#figure(
  image("assets/Lichte-auto-hellingen.png", width: 9cm),
  caption: [Lichte auto in CES Edupack: $E$–$rho$-chart met lijnen van helling 1, 2 en 3 door hetzelfde punt.],
  label: <fig:mi-ces>,
)

=== From mass to cost or environmental impact <sec:kost-milieu>

De constraint blijft gelijk, dus vervang je enkel $rho$ in de noemer:
- *Minimum cost:* $C_m rho$ (prijs $C_m$ [\$/kg]), dus $M I^* = E^(1 slash 3) slash (C_m rho)$.
- *Minimum environmental impact:* $H_m rho$ (embodied energy $H_m$ [MJ/kg]), dus $M I^* = E^(1 slash 3) slash (H_m rho)$.

Op de x-as staat dan $C_m rho$ of $H_m rho$.

=== Example 1: strong, light tie rod <sec:mi-tie>

Een ronde tie rod met vaste lengte $L$ en vrije doorsnede $A$ draagt een trekkracht $F$ bij minimale massa. Uit $m = rho L A$ en de failure strength $sigma_f = F slash A$ volgt $A = F slash sigma_f$ en dus:
$ m = underbrace(F L, "extensive") dot underbrace(rho / sigma_f, "intensive" = M I) $

#frm(
  "Material index: light, strong tie rod",
  $M I^* = sigma_f / rho quad "maximaliseren"$,
  [met: $sigma_f$ = failure strength [MPa], $rho$ = dichtheid [kg/m³]. Free variable: doorsnede $A$. Helling 1 op een $sigma_f$–$rho$-chart.],
)

=== Example 2: stiff, cheap beam <sec:mi-balk>

Een stijve, vierkante balk moet zo goedkoop mogelijk zijn:

#figure(
  cetz.canvas(length: 0.8cm, {
    import cetz.draw: *
    // balk in zijaanzicht op twee steunpunten
    rect((0, 0), (8, 0.5), fill: rgb(120, 180, 220))
    line((0.3, 0), (-0.1, -0.6), (0.7, -0.6), close: true, fill: luma(200))
    line((7.7, 0), (7.3, -0.6), (8.1, -0.6), close: true, fill: luma(200))
    line((7.2, -0.75), (8.2, -0.75))
    line((4, 2.0), (4, 0.55), stroke: 1.4pt + schoolRed, mark: (end: "stealth"))
    content((4.4, 1.7), text(fill: schoolRed)[$F$])
    line((0.3, -1.1), (7.7, -1.1), mark: (start: "stealth", end: "stealth"))
    content((4, -1.45), [$L$])
    // vierkante doorsnede
    rect((9.8, -0.2), (10.9, 0.9), fill: rgb(120, 180, 220))
    line((9.8, -0.5), (10.9, -0.5), mark: (start: "stealth", end: "stealth"))
    content((10.35, -0.85), [$b$])
    line((11.2, -0.2), (11.2, 0.9), mark: (start: "stealth", end: "stealth"))
    content((11.55, 0.35), [$b$])
    content((10.35, 1.3), text(size: 9pt)[doorsnede])
  }),
  caption: [Vierkante balk ($b times b$): vaste $L$, vrije $b$ ($A = b^2$).],
)

Omdat $A$ in de objective function staat, herschrijf je $b^4$ als $A^2$:
$ "OF:" quad C = C_m rho L A $
$
  "CF:" quad S = (C_1 E I) / L^3 quad "met" quad I = b^4 / 12 = A^2 / 12 quad arrow.r.double quad A = ((12 S L^3) / (C_1 E))^(1 slash 2)
$
$
  C = underbrace(((12 S) / C_1)^(1 slash 2) L^(5 slash 2), "extensive") dot underbrace((C_m rho) / E^(1 slash 2), "intensive" = M I)
$

#frm(
  "Material index: cheap, stiff beam",
  $M I^* = E^(1 slash 2) / (C_m rho) quad "maximaliseren"$,
  [met: $E$ = Young's modulus [GPa], $C_m$ = prijs per kg [\$/kg], $rho$ = dichtheid [kg/m³]. Free variable: doorsnede $A$. Helling 2 op een $E$–$C_m rho$-chart.],
)

Staat de eigenschap in $M I^*$ tot de macht $n$, dan is de helling $1 slash n$:

#table(
  columns: (auto, auto, auto, auto, auto),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
  inset: (x: 5pt, y: 4pt),
  [*Minimum mass*], [*Stiffness: $M I^*$*], [*Helling ($E$–$rho$)*], [*Strength: $M I^*$*], [*Helling ($sigma_f$–$rho$)*],
  [Tie (trek)], [$E slash rho$], [1], [$sigma_f slash rho$], [1],
  [Beam (buiging, $A$ vrij)], [$E^(1 slash 2) slash rho$], [2], [$sigma_f^(2 slash 3) slash rho$], [1,5],
  [Panel (buiging, $t$ vrij)], [$E^(1 slash 3) slash rho$], [3], [$sigma_f^(1 slash 2) slash rho$], [2],
)

Voor strength-indices neem je een ingeklemde balk (cantilever) met $F$ op het vrije uiteinde (moment $F L$). Met $y_m$ de afstand van neutral axis tot buitenste vezel [m] geldt $sigma_f = F L y_m slash I$. Voor een *panel* ($I = w t^3 slash 12$, $y_m = t slash 2$):
$ F = (w t^2 sigma_f) / (6 L) arrow.l.r.double t = ((6 F L) / (w sigma_f))^(1 slash 2) arrow.r.double m = rho L w t = (6 F w)^(1 slash 2) L^(3 slash 2) dot rho / sigma_f^(1 slash 2) $

Dus $M I^* = sigma_f^(1 slash 2) slash rho$. De balk (vrije $A$) staat in E4.13 (@sec:oef-basis).

== Performance index <sec:pi>

Bij tegenstrijdige constraints combineert de *performance index* meerdere indices snel en *subjectief*. Noem elke $M I^*$ eerst $M_i$ (groter is beter), anders beloon je slechte materialen.
+ Geef elke $M_i$ een weight factor $w_i$ tussen 0 en 1, met $sum w_i = 1$.
+ Deel elke $M_i$ door het kolommaximum $(M_i)_max$, zodat alles dimensieloos tussen 0 en 1 ligt.
+ Vermenigvuldig met $w_i$ en tel op. De hoogste som staat op 1.

#frm(
  "Performance index",
  $W_i = w_i M_i / (M_i)_max quad quad P I = sum_i W_i$,
  [met: $w_i$ = weight factor ($0 <= w_i <= 1$, $sum w_i = 1$) [-], $M_i$ = waarde van index $i$ voor het materiaal (groter is beter), $(M_i)_max$ = grootste waarde van index $i$ over alle kandidaten, $W_i$ = gewogen index [-], $P I$ = performance index [-]. Hoogste $P I$ wint.],
)

Een objectieve aanpak volgt in @ch:meerdere-rv.

== Exercises <sec:oef-basis>

#oefening(title: "E4.1 and E4.2 Objective, constraint and free variable")[
  De definities staan in @sec:translation. Het verschil zit in het gebruik: met het objective *rangschik* je, met een constraint *screen* je of elimineer je de free variable.
]

#oefening(title: "E4.4 Translation: bicycle frames")[
  De function is telkens de fietser dragen, met de doorsnede en het materiaal als free variables. Het gebruik bepaalt de constraints en het objective:

  #table(
    columns: (auto, 1fr, auto),
    align: (left, left, left),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
    inset: (x: 5pt, y: 3pt),
    [*Bike*], [*Constraints*], [*Objective*],
    [Sprint], [stiffness, fatigue strength], [minimale massa],
    [Touring], [strength, fatigue strength, toughness], [minimale massa en kost],
    [Mountain], [strength, toughness bij stoten, fatigue strength], [minimale massa],
    [Shopping], [strength, corrosiebestendig], [minimale kost],
    [Children's], [strength, toughness], [minimale kost],
    [Folding], [stiffness, strength, compact], [minimale massa],
  )
  Andere constraints zijn ook goed als je ze uit het gebruik kunt verantwoorden.
]

#oefening(title: "E4.5 to E4.10 Translation of everyday products")[
  #show table: set text(hyphenate: false)
  #table(
    columns: (1fr, 2fr, 1fr),
    align: (left, left, left),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
    inset: (x: 5pt, y: 3pt),
    [*Product*], [*Constraints*], [*Objective*],
    [Sauna heater windings (E4.5)], [bruikbaar tot 800 °C, oxidatiebestendig in lucht, elektrisch geleidend met een hoge resistivity, tot draad vormbaar], [minimale materiaalprijs],
    [Office scissors (E4.6)], [hard (papier is abrasief), sterk, voldoende $K_(1c)$ (nietjes), corrosiebestendig], [minimale materiaalprijs],
    [Heat exchanger, marine engine (E4.7)], [bruikbaar tot 120 °C, bestand tegen zout water, geen yielding onder druk, hoge thermal conductivity, vormbaar], [minimale materiaalprijs],
    [Disposable fork (E4.8)], [stijf, sterk en taai genoeg, voedselveilig, bestand tegen warm eten, vormbaar], [minimale environmental impact of kost],
    [CD case (E4.10)], [transparant, injection moldable, kost vergelijkbaar met PS], [maximale $K_(1c)$],
  )
  Het materiaal is telkens vrij. Bij de CD case is de kost een constraint, omdat de opgave eist dat de nieuwe doos in prijs kan concurreren met die van polystyrene (PS). Het objective is dat de doos minder snel barst.
]

#oefening(title: "E3.2, E3.3, E3.9 and E3.29 Screening with charts")[
  Teken de grens van de constraint op het chart (@ch:charts) en hou over wat aan de goede kant ligt.

  #table(
    columns: (1fr, 1fr),
    align: (left, left),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
    inset: (x: 5pt, y: 3pt),
    [*Vraag*], [*Antwoord*],
    [Drie metalen stijver dan brass (E3.2)], [steels, Ni alloys, W alloys],
    [$E > 50$ GPa en $rho < 2000$ kg/m³ (E3.3)], [CFRP. Mg alloys liggen net op de grens van 50 GPa.],
    [Voering van een fietshelm: crushing tussen 8 en 12 MPa, zo licht mogelijk (E3.9)], [rigid polymer foam],
    [Polymeren bruikbaar boven 200 °C (E3.29)], [PTFE en silicone],
  )
]

#oefening(title: "E3.13 Fracture toughness and toughness")[
  - *Gevraagd:* zijn PC, ABS en PS taaier dan alumina?

  De fracture toughness $K_(1c)$ van deze polymeren is kleiner dan of vergelijkbaar met die van alumina. Voor de energie die een scheur opneemt, tel je ook $E$ mee:
  $ G_(1c) approx K_(1c)^2 / E $
  De $E$ van de polymeren is ongeveer 100 keer kleiner, dus is hun toughness $G_(1c)$ veel groter. Daarom breekt een polymeer bij een stoot minder snel dan alumina.
]

#oefening(title: "E4.13 Light, strong beam")[
  - *Objective:* minimale massa $m$
  - *Constraints:* lengte $L$, geen failure onder de kracht $F$ op het uiteinde, $K_(1c) > 15 "MPa" dot "m"^(1 slash 2)$
  - *Free:* zijde $t$ van de vierkante doorsnede ($A = t^2$) en materiaal. De balk is een cantilever.

  $ "OF:" quad m = rho L A $
  De balk faalt als de buitenste vezel aan de inklemming $sigma_f$ bereikt, zoals in @sec:mi-balk. De neutral axis van een vierkant ligt in het midden, dus is $y_m$ de halve zijde:
  $ "CF:" quad F = (I sigma_f) / (y_m L) quad "met" quad I = t^4 / 12 = A^2 / 12 quad "en" quad y_m = t / 2 = A^(1 slash 2) / 2 $
  $ => quad F = (A^(3 slash 2) sigma_f) / (6 L) $
  $ arrow.l.r.double quad A = ((6 F L) / sigma_f)^(2 slash 3) quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $A$)] $
  $ => quad m = underbrace((6 F)^(2 slash 3) L^(5 slash 3), "extensive") dot underbrace(rho / sigma_f^(2 slash 3), "intensive" = M I) $
  $ M I^* = sigma_f^(2 slash 3) / rho quad "maximaliseren, helling 1,5" $

  In de eis op $K_(1c)$ staat geen free variable, dus die gebruik je vooraf als screening. Glass en technical ceramics vallen daardoor af, hoe hoog hun $M I^*$ ook is.
]

#oefening(title: "E4.15 Stiff plate and hemispherical shell")[
  - *Objective:* minimale massa $m$
  - *Constraints:* straal $a$ en stiffness $S = W slash delta$, met $W$ de last en $delta$ de doorbuiging
  - *Free:* dikte $t$ en materiaal

  De opgave geeft $delta$ voor beide vormen. De factoren met Poisson's ratio $nu$ zijn voor alle materialen bijna gelijk, dus zitten ze hier in de constanten $k_p$ en $k_s$.

  *Plate:*
  $ "OF:" quad m = pi a^2 t rho $
  $ "CF:" quad delta = k_p (W a^2) / (E t^3) quad => quad S = (E t^3) / (k_p a^2) $
  $ arrow.l.r.double quad t = ((k_p S a^2) / E)^(1 slash 3) quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $t$)] $
  $ => quad m = underbrace(pi (k_p S)^(1 slash 3) a^(8 slash 3), "extensive") dot underbrace(rho / E^(1 slash 3), "intensive" = M I) quad => quad M I^* = E^(1 slash 3) / rho $

  *Hemispherical shell:*
  $ "OF:" quad m = 2 pi a^2 t rho $
  $ "CF:" quad delta = k_s (W a) / (E t^2) quad => quad S = (E t^2) / (k_s a) $
  $ arrow.l.r.double quad t = ((k_s S a) / E)^(1 slash 2) quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $t$)] $
  $ => quad m = underbrace(2 pi (k_s S)^(1 slash 2) a^(5 slash 2), "extensive") dot underbrace(rho / E^(1 slash 2), "intensive" = M I) quad => quad M I^* = E^(1 slash 2) / rho $

  De macht van $t$ in de constraint function bepaalt de helling: 3 voor de plate, 2 voor de shell.
]

#oefening(title: "E4.20 Springs for trucks")[
  - *Objective:* minimale massa $m$
  - *Constraints:* lengte $L$, stiffness $S$ en maximale doorbuiging $delta_max$ zonder failure
  - *Free:* dikte $t$, breedte $b$ en materiaal

  $ "OF:" quad m = b t L rho $
  $ "CF"_1": " delta_max = (sigma_f L^2) / (6 t E) quad arrow.l.r.double quad t = (sigma_f L^2) / (6 E delta_max) quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $t$)] $
  $ "CF"_2": " S = (48 E I) / L^3 quad "met" quad I = (b t^3) / 12 quad => quad S = (4 E b t^3) / L^3 $
  $ arrow.l.r.double quad b = (S L^3) / (4 E t^3) quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $b$)] $
  Vul eerst $b$ in en daarna $t$:
  $ m = (S L^4 rho) / (4 E t^2) = underbrace(9 S delta_max^2, "extensive") dot underbrace((rho E) / sigma_f^2, "intensive" = M I) $
  $ M I^* = sigma_f^2 / (rho E) quad "maximaliseren" $

  #table(
    columns: 6,
    align: (left, center, center, center, center, center),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
    inset: (x: 5pt, y: 3pt),
    [*Materiaal*], [$sigma_f$ [MPa]], [$E$ [GPa]], [$rho$ [Mg/m³]], [$M I^*$], [*Rank*],
    [CFRP], [800], [110], [1,55], [3750], [1],
    [Ti alloys], [750 tot 975], [115], [4,6], [1060 tot 1800], [2],
    [Low alloy steel], [950], [209], [7,85], [550], [3],
    [High carbon steel], [780], [207], [7,85], [374], [4],
  )
  De waarden zijn schattingen. Er zijn twee constraints, maar ook twee geometrische free variables. Elke constraint legt er één vast, dus blijft er één index over. Een lage $E$ is hier gunstig, omdat de veer dan ver kan doorbuigen zonder te falen.
]
