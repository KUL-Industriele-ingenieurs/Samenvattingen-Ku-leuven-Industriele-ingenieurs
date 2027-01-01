#import "../../../school-template.typ": *

= Material selection: the basics <ch:basis>

Je kent nu de materiaaleigenschappen (@ch:eigenschappen) en de charts die ze per twee tegen elkaar uitzetten (@ch:charts). Daarmee weet je nog niet welk materiaal het beste is voor jouw onderdeel. Er bestaan meer dan 160 000 materialen, dus je kunt ze niet één voor één vergelijken. Daarom orden je ze eerst en volg je daarna een vaste strategie.

== The material universe <sec:universum>

Het universum van materialen is ingedeeld in zes *families*. Elke familie bestaat uit *classes* en *subclasses*. Een *member* is één specifiek materiaal met zijn *attributes*: zijn materiaaleigenschappen.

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
    + *Translation*: vertaal de ontwerpeisen naar function, constraints, objective en free variables.
    + *Screening*: schrap de materialen die het werk niet kunnen doen.
    + *Ranking*: rangschik de overblijvende materialen volgens het objective.
    + *Documentation*: zoek meer informatie over de best gerangschikte kandidaten.

    De stappen zijn iteratief. Blijkt in de documentation dat je een constraint vergeten bent, dan ga je terug naar de translation.
  ],
  figure(image("assets/Selectiestrategie.png", width: 6cm), caption: [Selection strategy.]),
)

=== Step 1: translation <sec:translation>

Een ontwerpeis zoals "een veilig vizier" kun je niet opzoeken in een databank. Daarom vertaal je ze met vier vragen:

#table(
  columns: (auto, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
  inset: (x: 5pt, y: 4pt),
  [*Begrip*], [*Vraag*],
  [Function], [Wat doet het onderdeel?],
  [Constraints],
  [Aan welke niet-onderhandelbare voorwaarden moet het voldoen? Welke voorwaarden zijn onderhandelbaar, maar wenselijk?],

  [Objective], [Wat moet je maximaliseren of minimaliseren?],
  [Free variables],
  [Wat mag de ontwerper vrij kiezen? Dat is het materiaal en meestal ook een geometrische grootheid, zoals de dikte.],
)

Een *constraint* beperkt altijd het streven naar het objective. Bij de bodemplaat van een racewagen is "voldoende stijf" een niet-onderhandelbare constraint. "Weinig uitzetten bij warmte" is wenselijk, maar niet nodig voor de functie.

#wrap-figure(image("assets/Vizier-helm.png", width: 3.5cm), caption: [Vizier van een helm.], label: <fig:vizier>)[
  Voor het vizier van een helm (@fig:vizier) geeft dat:
  - *Function:* helder zicht geven en het gezicht beschermen.
  - *Constraints:* optisch transparant en vormbaar, want het vizier is dubbel gekromd.
  - *Objective:* de veiligheid maximaliseren, dus een zo hoog mogelijke fracture toughness $K_(1c)$.
  - *Free:* het materiaal en de dikte.
]

#waarschuwing(title: "Mass and cost are objectives")[
  Maak van massa of kost *zelf nooit een constraint*. Je streeft naar een minimale massa of kost, niet naar een bepaalde waarde. Stijfheid, sterkte en $T_max$ zijn constraints, want ze beperken hoe licht of goedkoop je kunt gaan.

  Het objective is niet altijd massa of kost, want bij het vizier is het de veiligheid. Omgekeerd wordt kost wel een constraint als de opgave zelf een grens oplegt, zoals bij de CD case (E4.10 in @sec:oef-basis).
]

=== Step 2: screening <sec:screening>

Uit de constraints volgen *attribute limits*. Een kandidaat valt af als minstens één attribute buiten die grenzen valt. Bij het vizier valt dus elk materiaal af dat niet transparant of niet vormbaar is.

Hoe je de grens oplegt, hangt af van het soort eigenschap:
- *Quantitative*: met een waarde en een eenheid, zoals $E$, $rho$ of $sigma_y$. Daarop leg je een grenswaarde.
- *Qualitative*: zonder eenheid, zoals de corrosiebestendigheid of de transparantie. Die beoordeel je met een schaal: poor, good, excellent.

=== Step 3: ranking <sec:ranking>

Na de screening blijven enkel materialen over die het werk aankunnen, dus schrap je er geen meer. Je zet ze in volgorde volgens het objective:
- op *één eigenschap*. Voor het vizier is dat $K_(1c)$, van hoog naar laag.
- op een *combinatie van eigenschappen*, de *material index* (@sec:mi). Dat is in 99 % van de gevallen nodig.

=== Step 4: documentation <sec:documentation>

Je kiest niet automatisch nummer 1, want de ranking kent enkel de constraints die je zelf hebt opgeschreven. Een ranking die fracture toughness vergeet, kan bijvoorbeeld een baseballbat van glas aanraden. Daarom zoek je van de beste kandidaten nog op:
- case studies van eerdere toepassingen
- failure analyses
- de corrosiebestendigheid
- de prijs en de beschikbaarheid
- of het onderdeel in dat materiaal maakbaar is.

Je vindt dat in handbooks en in data sheets van leveranciers. Voor het vizier blijken polycarbonate (PC), cellulose acetate en PMMA allemaal al gebruikt te worden voor veiligheidsbrillen en vizieren. PC is een goede kandidaat.

== Material index <sec:mi>

Het lichtste onderdeel is niet altijd dat met de laagste dichtheid. Een licht materiaal met een lage $E$ heeft een dikkere plaat nodig om even stijf te zijn, en kan daardoor toch zwaarder uitvallen. Je moet dus eigenschappen combineren.

De *material index* $M I$ is de combinatie van *intensive* materiaaleigenschappen die het objective bepaalt. Je vindt hem in vijf stappen:

+ Stel de *objective function* (OF) op: de massa of de kost.
+ Stel de *constraint function* (CF) op, bv. de stijfheid.
+ Zonder de *free variable* af uit de constraint function.
+ Substitueer de free variable in de objective function.
+ Splits het resultaat in belasting, geometrie en intensive eigenschappen. Die laatste factor is de *material index*.

Werk met symbolen, ook als de getallen gegeven zijn. Constanten zoals $C_1$ laat je staan, want ze zijn voor elk materiaal gelijk en veranderen de ranking niet.

=== Example: floor panel of a race car <sec:mi-plaat>

#figure(image("assets/Racewagen.png", width: 6cm), caption: [Racewagen: de bodemplaat draagt de bestuurder.])

De bodemplaat moet de bestuurder dragen zonder veel door te buigen en moet zo licht mogelijk zijn.

#figure(
  image("assets/Bodemplaat.png", width: 7cm),
  caption: [Bodemplaat: $L$ en $w$ liggen vast, de dikte $t$ is vrij.],
  label: <fig:plaat>,
)

- *Objective:* minimale massa $m$.
- *Constraint:* voldoende stiffness $S$. Dat heet een *stiffness-limited design*.
- *Free:* de dikte $t$ en het materiaal. $L$ en $w$ liggen vast (@fig:plaat).

*1. Objective function.* Schrijf de massa uit tot de free variable erin staat:
$ m = rho V = rho L w t $

*2. Constraint function.* De stijfheid bij buiging komt uit het formularium:
$ S = (C_1 E I) / L^3 quad "met" quad I = (w t^3) / 12 quad arrow.r.double quad S = (C_1 E w t^3) / (12 L^3) $

met $S$ de stijfheid [N/m], $C_1$ een constante die afhangt van de belasting en de inklemming [-] en $I$ het second moment of area van de doorsnede [m⁴].

*3. Free variable afzonderen:*
$ t = ((12 S L^3) / (C_1 E w))^(1 slash 3) $

#block(breakable: false, width: 100%)[
  *4. Substitueren in de objective function:*
  $
    m = underbrace(((12 S) / C_1)^(1 slash 3), "belasting") dot underbrace(w^(2 slash 3) L^2, "geometrie") dot underbrace(rho / E^(1 slash 3), "materiaal")
  $
]

*5. Material index.* Alleen $rho$ en $E$ zijn materiaaleigenschappen, dus:
$ M I = rho / E^(1 slash 3) $

De factoren voor belasting en geometrie zijn voor elk materiaal dezelfde, dus is de massa evenredig met $M I$. Het lichtste materiaal heeft daarom de *kleinste* $M I$. Het handboek rangschikt altijd van groot naar klein en draait de index om: $M I^* = 1 slash M I$. Het lichtste materiaal heeft dan de *grootste* $M I^*$.

#frm(
  "Material index: light, stiff panel",
  $M I^* = 1 / (M I) = E^(1 slash 3) / rho quad "maximaliseren"$,
  [met: $E$ = Young's modulus [GPa], $rho$ = dichtheid [kg/m³]. Free variable: dikte $t$. Helling 3 op een $E$–$rho$-chart.],
)

=== Ranking: analytical or graphical <sec:grafisch>

*Analytical*: je berekent $M I^*$ voor elke kandidaat die de screening overleefde. Dat kost veel tijd en geeft makkelijk rekenfouten. CES Edupack (software met materiaaldatabank) doet het voor jou met het gemiddelde van het bereik van elke eigenschap.

*Graphical*: je zet op een Ashby chart de eigenschap uit de teller van $M I^*$ op de y-as en die uit de noemer op de x-as. Materialen met dezelfde $M I^*$ liggen dan op een rechte, want de assen zijn logaritmisch:
$ log M I^* = 1/3 log E - log rho $
$ arrow.l.r.double quad log E = 3 log rho + 3 log M I^* quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $log E$)] $

Dat is een rechte $y = a x + b$ met helling $a = 3$: de *material index line* of *design line*. Alle materialen op die lijn presteren even goed. Een hogere $M I^*$ verandert enkel $b = 3 log M I^*$, dus schuift de lijn evenwijdig omhoog.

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

Schuif de lijn evenwijdig zo ver mogelijk naar *linksboven*. Het laatste materiaal dat ze daar nog raakt, heeft de hoogste $M I^*$ en staat op 1. Schuif ze daarna terug naar rechtsonder: het volgende materiaal dat ze raakt is nummer 2, enzovoort (@fig:mi-lijn). Staal is hier het stijfste materiaal, maar eindigt toch laatste omdat zijn dichtheid te hoog is.

#examenbox[
  Op het examen stoppen veel studenten na het afleiden van de index, of ze duiden alleen het beste materiaal aan. Ranking betekent dat je *alle* overblijvende kandidaten in volgorde zet: 1, 2, 3, 4, ... met parallelle lijnen. Vergeet daarna de documentation niet.
]

De helling hangt af van de index, en een andere helling kan een andere winnaar geven. Een lijn met helling 1 stijgt één decade in $E$ per decade in $rho$, een lijn met helling 3 drie decades (@fig:mi-ces).

#figure(
  image("assets/Lichte-auto-hellingen.png", width: 9cm),
  caption: [Lichte auto in CES Edupack: $E$–$rho$-chart met lijnen van helling 1, 2 en 3 door hetzelfde punt.],
  label: <fig:mi-ces>,
)

=== From mass to cost or environmental impact <sec:kost-milieu>

Wil je een goedkope of milieuvriendelijke auto in plaats van een lichte, dan blijft de constraint dezelfde. Enkel $rho$ verandert, en die staat in de noemer van $M I^*$:
- *Minimum cost*: de kost is $C = C_m m = C_m rho V$, dus wordt $rho$ vervangen door $C_m rho$, met $C_m$ de prijs per kg [\$/kg].
- *Minimum environmental impact*: $rho$ wordt vervangen door $H_m rho$, met $H_m$ de embodied energy [MJ/kg].

Voor de plaat wordt dat $M I^* = E^(1 slash 3) slash (C_m rho)$ en $M I^* = E^(1 slash 3) slash (H_m rho)$. Op de x-as van het chart staat dan $C_m rho$ of $H_m rho$.

=== Example 1: strong, light tie rod <sec:mi-tie>

#figure(image("assets/Dubbeldekker.png", width: 5cm), caption: [Dubbeldekker: tie rods tussen de vleugels.])

De tie rods tussen de vleugels van een dubbeldekker moeten een trekkracht $F$ dragen en zo licht mogelijk zijn. De lengte $L$ ligt vast. De doorsnede is rond, maar de oppervlakte $A$ is vrij.

$ "OF:" quad m = rho L A $
$
  "CF:" quad sigma_f = F / A quad arrow.l.r.double quad A = F / sigma_f quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $A$)]
$
$ m = underbrace(F L, "extensive") dot underbrace(rho / sigma_f, "intensive" = M I) $

met $sigma_f$ de failure strength [MPa].

#frm(
  "Material index: light, strong tie rod",
  $M I^* = sigma_f / rho quad "maximaliseren"$,
  [met: $sigma_f$ = failure strength [MPa], $rho$ = dichtheid [kg/m³]. Free variable: doorsnede $A$. Helling 1 op een $sigma_f$–$rho$-chart.],
)

=== Example 2: stiff, cheap beam <sec:mi-balk>

Een balk met een vierkante doorsnede mag niet te veel doorbuigen en moet zo goedkoop mogelijk zijn. De lengte $L$ ligt vast. De zijde $b$, en dus $A = b^2$, is vrij.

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
  caption: [Stijve balk met een vierkante doorsnede $b times b$: $L$ ligt vast, $b$ (en dus $A = b^2$) is vrij.],
)

In de objective function staat $A$, dus moet $A$ ook in de constraint function verschijnen. Daarom herschrijf je $b^4$ als $A^2$.

$ "OF:" quad C = C_m rho L A $
$
  "CF:" quad S = (C_1 E I) / L^3 quad "met" quad I = b^4 / 12 = A^2 / 12 quad arrow.r.double quad S = (C_1 E A^2) / (12 L^3)
$
$
  arrow.l.r.double quad A = ((12 S L^3) / (C_1 E))^(1 slash 2) quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $A$)]
$
$
  C = underbrace(((12 S) / C_1)^(1 slash 2) L^(5 slash 2), "extensive") dot underbrace((C_m rho) / E^(1 slash 2), "intensive" = M I)
$

#frm(
  "Material index: cheap, stiff beam",
  $M I^* = E^(1 slash 2) / (C_m rho) quad "maximaliseren"$,
  [met: $E$ = Young's modulus [GPa], $C_m$ = prijs per kg [\$/kg], $rho$ = dichtheid [kg/m³]. Free variable: doorsnede $A$. Helling 2 op een $E$–$C_m rho$-chart.],
)

Dezelfde afleiding geeft voor elke belasting een eigen index. Staat de eigenschap in $M I^*$ tot de macht $n$, dan is de helling $1 slash n$:

#table(
  columns: (auto, auto, auto, auto, auto),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
  inset: (x: 5pt, y: 4pt),
  [*Minimum mass*], [*Stiffness: $M I^*$*], [*Helling ($E$–$rho$)*], [*Strength: $M I^*$*], [*Helling ($sigma_f$–$rho$)*],
  [Tie (trek)], [$E slash rho$], [1], [$sigma_f slash rho$], [1],
  [Beam (buiging, $A$ vrij)], [$E^(1 slash 2) slash rho$], [2], [$sigma_f^(2 slash 3) slash rho$], [1,5],
  [Panel (buiging, $t$ vrij)], [$E^(1 slash 3) slash rho$], [3], [$sigma_f^(1 slash 2) slash rho$], [2],
)

De strength-indices bij buiging volgen uit de kracht $F$ waarbij de buitenste vezel de failure strength $sigma_f$ bereikt. Voor een balk die aan één kant is ingeklemd, met $F$ op het vrije uiteinde, is het grootste buigmoment $F L$. Met $y_m$ de afstand van de neutral axis tot de buitenste vezel [m] geeft dat:
$ sigma_f = (F L y_m) / I quad arrow.l.r.double quad F = (I sigma_f) / (y_m L) quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $F$)] $

Bij een panel is $I = w t^3 slash 12$ en $y_m = t slash 2$, dus:
$ F = (w t^2 sigma_f) / (6 L) quad arrow.l.r.double quad t = ((6 F L) / (w sigma_f))^(1 slash 2) quad #text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar $t$)] $
$ m = rho L w t = underbrace((6 F w)^(1 slash 2) L^(3 slash 2), "extensive") dot underbrace(rho / sigma_f^(1 slash 2), "intensive" = M I) $

De beam met vrije $A$ staat uitgewerkt in E4.13 (@sec:oef-basis). Voor minimum cost vervang je in de hele tabel $rho$ door $C_m rho$.

== Performance index <sec:pi>

Heb je meerdere constraints, dan krijg je meerdere indices en dus meerdere rankings, die elkaar kunnen tegenspreken. Een vlugge maar *subjectieve* manier om ze te combineren is de *performance index*. Schrijf elke index $M_i$ eerst zo dat groter beter is (de vorm $M I^*$), want anders beloon je een slecht materiaal.
+ Geef elke index $M_i$ een weight factor $w_i$ tussen 0 en 1, met $sum w_i = 1$. Bijvoorbeeld: stiffness 0,5, strength 0,3, fracture toughness 0,1 en thermal conductivity 0,1.
+ Deel elke index door zijn maximum over alle kandidaten. De indices hebben verschillende eenheden en grootteordes, en zo wordt elke index een getal tussen 0 en 1 dat je mag optellen.
+ Vermenigvuldig met de weight factor en tel op. Het materiaal met de hoogste som staat op 1.

#frm(
  "Performance index",
  $W_i = w_i M_i / (M_i)_max quad quad P I = sum_i W_i$,
  [met: $w_i$ = weight factor ($0 <= w_i <= 1$, $sum w_i = 1$) [-], $M_i$ = waarde van index $i$ voor het materiaal (groter is beter), $(M_i)_max$ = grootste waarde van index $i$ over alle kandidaten, $W_i$ = gewogen index [-], $P I$ = performance index [-]. Hoogste $P I$ wint.],
)

De gewichten kies je zelf, dus de uitkomst is subjectief. Een objectieve aanpak voor meerdere constraints en tegenstrijdige objectives volgt in @ch:meerdere-rv.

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
