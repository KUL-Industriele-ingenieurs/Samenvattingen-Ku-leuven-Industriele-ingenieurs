#import "../../school-template.typ": *

// BRON: Slides/4.strain_gages_part1.pdf (+ slide 9 van deel 2) | Samenvatting DAQ p.13
//       Samenvatting 1ste versie p.1-2 | examenvragen 2016, 2019, 25-26

= Rekstroken deel 1 <ch:rekstroken-1>

Een *rekstrook* (strain gage) meet hoeveel een materiaal uitrekt of inkrimpt. Het is een zeer dunne draad of folie, bijvoorbeeld $25 thin mu"m"$. Rekt het materiaal, dan rekt de draad mee, waardoor zijn weerstand $R$ verandert.

Meestal lijm je de rekstrook over de hele lengte op het materiaal (*bonded*). Bij een *unbonded* uitvoering zit de draad alleen aan zijn uiteinden vast (@sec:types-rekstroken).

== Werking <sec:rekstrook-werking>

De weerstand $R$ van een draad hangt af van materiaal en afmetingen volgens de wet van Pouillet:

$ R = (rho L) / A $

met:
- $R$ --- weerstand van de draad [$Omega$]
- $rho$ --- soortelijke weerstand van het materiaal [$Omega$m]
- $L$ --- lengte van de draad [m]
- $A$ --- doorsnede van de draad [m#super[2]]

Rekt de draad uit, dan veranderen drie dingen tegelijk:
- *Lengte $L$:* neemt toe, waardoor $R$ stijgt.
- *Diameter $D$:* neemt af, waardoor de doorsnede $A$ daalt en $R$ stijgt.
- *Piëzoresistief effect:* de mechanische spanning verandert de soortelijke weerstand $rho$.

Een rekstrook moet in het *elastische gebied* blijven (@fig:L4-spanning-rek). Daar is de rek evenredig met de mechanische spanning en keert het materiaal na het ontlasten terug naar zijn oorspronkelijke vorm. Voorbij de elastische grens en de vloeigrens vervormt het blijvend, tot het uiteindelijk breekt.

#figure(
  image("assets/L4-spanning-rek.png", width: 11cm),
  caption: [Spanning-rekdiagram],
  label: <fig:L4-spanning-rek>,
)

== De gage factor <sec:gage-factor>

De *gage factor* ($"GF"$) drukt de gevoeligheid van een rekstrook uit als de dimensieloze verhouding tussen de relatieve weerstandsverandering en de mechanische rek. Ze zegt dus hoeveel procent de weerstand verandert per procent uitrekking.

=== Afleiding <sec:gf-afleiding>

De *rek* is de relatieve verlenging $epsilon = (d L) / L$. Bij uitrekken wordt de draad ook dunner. De mate daarvan legt de *constante van Poisson* $nu$ vast:

$ nu = - ((d D) \/ D) / ((d L) \/ L) $

met:
- $nu$ --- constante van Poisson [-]
- $D$ --- diameter van de draad [m]

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    // Oorspronkelijk blok (streeplijn)
    rect((1.2, 0.5), (5.8, 2.1), stroke: (paint: slate, thickness: 0.9pt, dash: "dashed"), fill: schoolGray.lighten(85%))
    // Uitgerekt en dunner blok (Poisson-effect)
    rect((1.2, 0.75), (7.0, 1.85), stroke: 1.3pt + schoolBlue, fill: schoolBlue.lighten(88%))
    // Trekkrachten F
    fig-pijl-lijn((1.2, 1.3), (0.0, 1.3), dubbel: false)
    content((0.55, 1.65), text(fill: schoolRed, weight: "bold")[$F$])
    fig-pijl-lijn((7.0, 1.3), (8.2, 1.3), dubbel: false)
    content((7.65, 1.65), text(fill: schoolRed, weight: "bold")[$F$])
    // Maatlijnen L en dL
    line((1.2, 0.25), (5.8, 0.25), mark: (start: ">", end: ">", fill: slate), stroke: 0.7pt + slate)
    content((3.5, -0.05), text(size: 8pt)[$L$])
    line((5.8, 0.25), (7.0, 0.25), mark: (start: ">", end: ">", fill: schoolBlue), stroke: 0.8pt + schoolBlue)
    content((6.4, -0.05), text(size: 8pt, fill: schoolBlue)[$d L$])
    // Maatlijnen D en inkrimping dD
    line((3.5, 0.5), (3.5, 2.1), stroke: (paint: slate, thickness: 0.6pt, dash: "dotted"))
    content((2.6, 2.45), text(size: 8pt)[$D$ (rust)])
    line((4.8, 2.1), (4.8, 1.85), mark: (end: ">", fill: schoolRed), stroke: 0.8pt + schoolRed)
    line((4.8, 0.5), (4.8, 0.75), mark: (end: ">", fill: schoolRed), stroke: 0.8pt + schoolRed)
    content((5.55, 2.38), text(size: 7.5pt, fill: schoolRed)[dwarskrimp $d D < 0$])
  }),
  caption: [Poisson-effect: bij trek ($d L > 0$) wordt de staaf dunner ($d D < 0$)],
  label: <fig:L4-poisson>,
)

Neem eerst de natuurlijke logaritme van $R = rho L \/ A$ en differentieer. Zo krijg je de relatieve verandering van elke grootheid. Omdat de doorsnede $A$ in de noemer staat, krijgt haar bijdrage een minteken.

$ (d R) / R = (d rho) / rho + (d L) / L - (d A) / A $

Voor een ronde draad geldt $A = pi D^2 \/ 4$. Omdat $A$ evenredig is met $D^2$, is de relatieve verandering van $A$ dubbel zo groot als die van $D$. Vervang daarna $(d D) \/ D$ door $-nu epsilon$ uit de definitie van Poisson:

$ (d A) / A = 2 (d D) / D = -2 nu epsilon $

Het minteken betekent dat de draad dunner wordt als je hem uitrekt. Vul $(d A) \/ A$ en $(d L) \/ L = epsilon$ in de vergelijking voor $(d R) \/ R$ in:

$ (d R) / R = (d rho) / rho + epsilon + 2 nu epsilon $

De *gage factor* ($"GF"$) volgt door beide leden door de rek $epsilon$ te delen:

#frm(
  "Gage factor",
  $"GF" = ((d R) / R) / ((d L) / L) = 1 + 2 nu + ((d rho) / rho) / ((d L) / L)$,
  [$1$ = langer worden, $2 nu$ = dunner worden, de laatste term = piëzoresistief effect.],
)

met:
- $"GF"$ --- gage factor [-]
- $d R \/ R$ --- relatieve weerstandsverandering [-]
- $d L \/ L = epsilon$ --- rek [-], vaak in microstrain ($1 thin mu epsilon = 10^(-6)$)

Ken je de gage factor $"GF"$ en meet je de relatieve weerstandsverandering $(d R) / R$, dan bereken je de rek rechtstreeks uit:
$ epsilon = 1 / "GF" (d R) / R $
De relatieve weerstandsverandering is dus *evenredig* met de relatieve verlenging.

=== Grenzen van $nu$ <sec:poisson-grenzen>

Het volume van de draad is $V = A L$. Met dezelfde regel voor kleine veranderingen als hierboven tel je de relatieve veranderingen van lengte en doorsnede op.

$ (d V) / V = (d L) / L + (d A) / A = epsilon - 2 nu epsilon = epsilon (1 - 2 nu) $

met:
- $V$ --- volume van de draad [m#super[3]]
- $epsilon$ --- rek [-]
- $nu$ --- constante van Poisson [-]

Een materiaal wordt niet kleiner als je eraan trekt ($epsilon > 0$). Daarom geldt $d V >= 0$, zodat $1 - 2 nu >= 0$ en dus $nu <= 0.5$. Omdat de draad bij uitrekken dunner wordt, is $nu$ positief. Zo ligt $nu$ tussen $0$ en $0.5$.

Een *vloeistof* is onsamendrukbaar, waardoor $d V = 0$ en $nu = 0.5$. Dat geval komt terug bij de kwikbuis (@sec:kwikbuis), een rekbaar buisje gevuld met kwik.

#examenbox[Een onsamendrukbare vloeistof ($nu = 0.5$, geen piëzoresistief effect) heeft precies $"GF" = 1 + 2(0.5) + 0 = 2$. Oefenvraag: zie @sec:ex-mc-rekstroken-1.]

De gage factor $"GF"$ stijgt lineair met $nu$. Een grotere $nu$ betekent dat de draad sterker dwars inkrimpt, waardoor $A$ meer daalt en $R$ extra stijgt.

== Materialen <sec:gf-materialen>

Bij het kiezen van een rekstrookmateriaal weeg je *gevoeligheid* af tegen *temperatuurdrift*. De temperatuurcoëfficiënt geeft aan hoeveel de weerstand relatief per graad verandert.

#block(breakable: false)[
  #table(
    columns: (auto, auto, auto, auto),
    align: (left, left, center, center),
    table.header([*Materiaal*], [*Samenstelling*], [*GF*], [*Temp.coëff. [$10^(-5)$/°C]*]),
    [Constantan], [Ni45 Cu55], [2.1], [$plus.minus 2$],
    [Isoelastic], [Ni36 Cr8 (Mn,Si,Mo)4 Fe32], [3.52--3.6], [+17],
    [Karma], [Ni74 Cr20 Fe3 Cu3], [2.1], [+2],
    [Manganin], [Cu84 Mn12 Ni4], [0.3--0.47], [$plus.minus 2$],
    [Alloy 479], [Pt92 W8], [3.6--4.4], [+24],
    [Nikkel], [Ni100], [$-12$ tot $-20$], [670],
    [Nikkel-chroom], [Ni80 Cr20], [2.1--2.63], [10],
    [Silicium], [p-type], [100--170], [70 tot 700],
    [Silicium], [n-type], [$-100$ tot $-140$], [70 tot 700],
    [Germanium], [p-type], [102], [],
    [Germanium], [n-type], [$-150$], [],
  )
]

#block(breakable: false)[
  #table(
    columns: (auto, 1fr, 1fr),
    align: (left, left, left),
    table.header([*Eigenschap*], [*Metaallegeringen*], [*Halfgeleiders*]),
    [Gage factor $"GF"$], [meestal $2$ tot $4$], [$|"GF"| > 100$],
    [Dominante bijdrage], [vormverandering ($1 + 2 nu$)], [piëzoresistief effect],
    [Temperatuurgevoeligheid], [laag], [hoog (sterke drift)],
    [Teken van $"GF"$], [meestal positief], [p-type positief, n-type negatief],
  )
]

Constantan is veelgebruikt omdat zijn temperatuurcoëfficiënt zeer klein is. Manganin ($"GF" < 1$) en nikkel ($"GF" < 0$) wijken af van de andere metaallegeringen. Omdat $1 + 2 nu$ altijd minstens $1$ is, moet het piëzoresistieve effect bij beide metalen negatief zijn. Bij nikkel en n-type halfgeleiders is dat effect zo groot dat de weerstand daalt bij uitrekken.

Ook de gage factor $"GF"$ zelf hangt van de temperatuur af, typisch $0.01 %"/K"$ ($100 "ppm/K"$). Dat effect is meestal te verwaarlozen, behalve in zeer nauwkeurige meetsystemen.
