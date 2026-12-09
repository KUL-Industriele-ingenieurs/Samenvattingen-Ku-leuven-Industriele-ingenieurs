#import "../../school-template.typ": *

// BRON: Slides/4.strain_gages_part1.pdf (+ slide 9 van deel 2) | Samenvatting DAQ p.13
//       Samenvatting 1ste versie p.1-2 | examenvragen 2016, 2019, 25-26

= Rekstroken deel 1 <ch:rekstroken-1>

Een *rekstrook* (strain gage) meet hoeveel een materiaal uitrekt of inkrimpt. Het is een zeer dunne draad of folie (bijvoorbeeld $25 thin mu"m"$). Meestal lijm je de rekstrook over de hele lengte op het materiaal (*bonded*). Bij een *unbonded* uitvoering is de draad alleen aan zijn uiteinden bevestigd (@sec:types-rekstroken). Rekt het materiaal, dan rekt de draad mee, waardoor zijn weerstand $R$ verandert.

== Werking <sec:rekstrook-werking>

De weerstand $R$ van een draad hangt af van zijn materiaal en zijn afmetingen. Dat verband is de wet van Pouillet.

$ R = (rho L) / A $

met:
- $R$ --- weerstand van de draad [$Omega$]
- $rho$ --- soortelijke weerstand van het materiaal [$Omega$m]
- $L$ --- lengte van de draad [m]
- $A$ --- doorsnede van de draad [m#super[2]]

Rekt de draad uit, dan veranderen drie dingen tegelijk. De *lengte* $L$ neemt toe, waardoor $R$ stijgt. De *diameter* $D$ neemt af, waardoor de doorsnede $A$ daalt en $R$ ook stijgt. Door het *piëzoresistieve effect* verandert bovendien de soortelijke weerstand $rho$ zelf, omdat er mechanische spanning in het materiaal staat.

Een rekstrook moet in het *elastische gebied* blijven (@fig:L4-spanning-rek). Daar is de rek evenredig met de mechanische spanning en keert het materiaal na het ontlasten terug naar zijn oorspronkelijke vorm. Voorbij de elastische grens en de vloeigrens vervormt het blijvend, tot het uiteindelijk breekt.

#figure(
  image("assets/L4-spanning-rek.png", width: 7cm),
  caption: [Spanning-rekdiagram: de rekstrook werkt in het lineaire elastische gebied, onder de vloeigrens],
  label: <fig:L4-spanning-rek>,
)

== De gage factor <sec:gage-factor>

Nu we weten welke drie effecten de weerstand doen veranderen, vatten we de gevoeligheid van een rekstrook samen in één getal: de *gage factor*.

=== Afleiding <sec:gf-afleiding>

De *gage factor* ($"GF"$) meet hoe gevoelig een rekstrook is: het is de dimensieloze verhouding tussen de relatieve weerstandsverandering en de mechanische rek. Ze zegt dus hoeveel procent de weerstand verandert per procent uitrekking. Om dat verband af te leiden uit de geometrie en de materiaaleigenschappen, definiëren we eerst de rek en de dwarsinkrimping.

De *rek* is de relatieve verlenging $epsilon = (d L) / L$. Bij uitrekken wordt de draad ook dunner. De mate daarvan legt de *constante van Poisson* $nu$ vast:

$ nu = - ((d D) \/ D) / ((d L) \/ L) $

met:
- $nu$ --- constante van Poisson [-]
- $D$ --- diameter van de draad [m]

Neem eerst de natuurlijke logaritme van $R = rho L \/ A$ en differentieer. Zo krijg je de relatieve verandering van elke grootheid. Omdat de doorsnede $A$ in de noemer staat, krijgt haar bijdrage een minteken.

$ (d R) / R = (d rho) / rho + (d L) / L - (d A) / A $

Om de doorsnede $A$ uit te drukken in de rek $epsilon$, gebruik je dat de draad rond is ($A = pi D^2 \/ 4$). De oppervlakte gaat met het kwadraat van de diameter $D$, waardoor de relatieve verandering van $A$ twee keer zo groot is als die van $D$. Vul daarna $(d D) \/ D = -nu epsilon$ uit de definitie van Poisson in.

$ (d A) / A = 2 (d D) / D = -2 nu epsilon $

Het minteken betekent dat de draad dunner wordt als je hem uitrekt. Vul nu $(d A) \/ A = -2 nu epsilon$ en $(d L) \/ L = epsilon$ in de vergelijking voor $(d R) \/ R$ in.

$ (d R) / R = (d rho) / rho + epsilon + 2 nu epsilon $

De *gage factor* ($"GF"$) volgt door beide leden door de rek $epsilon$ te delen:

#frm(
  "Gage factor",
  $"GF" = ((d R) / R) / ((d L) / L) = 1 + 2 nu + ((d rho) / rho) / ((d L) / L)$,
  [$1$ = langer worden, $2 nu$ = dunner worden, de laatste term = piëzoresistief effect.],
)

met:
- $"GF"$ --- gage factor [-]
- $(d R) / R$ --- relatieve weerstandsverandering [-]
- $(d L) / L = epsilon$ --- rek [-], vaak in microstrain ($1 thin mu epsilon = 10^(-6)$)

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

Een materiaal wordt niet kleiner wanneer je eraan trekt ($epsilon > 0$), dus $d V >= 0$ en daarmee $1 - 2 nu >= 0$. De constante van Poisson $nu$ is bovendien positief, omdat de draad dunner wordt als je hem uitrekt. De constante van Poisson ligt daarom tussen $0$ en $0.5$. Een *vloeistof* is onsamendrukbaar, waardoor $d V = 0$ en $nu = 0.5$.

Dat geval komt terug bij de kwikbuis (@sec:kwikbuis), een rekbaar buisje gevuld met kwik.

#examenbox[Valkuil: een onsamendrukbare vloeistof ($nu = 0.5$, geen piëzoresistief effect) heeft precies $"GF" = 1 + 2(0.5) + 0 = 2$. Oefenvraag: zie @sec:ex-mc-rekstroken-1.]

De gage factor $"GF"$ stijgt lineair met $nu$. Een grotere $nu$ betekent dat de draad sterker dwars inkrimpt, waardoor $A$ meer daalt en $R$ extra stijgt.

== Materialen <sec:gf-materialen>

In de tabel hieronder geeft de temperatuurcoëfficiënt aan hoeveel de weerstand relatief per graad verandert. Bij het kiezen van een rekstrookmateriaal maak je een afweging tussen *gevoeligheid* en *temperatuurdrift*. Metaallegeringen hebben een bescheiden gage factor ($"GF" approx 2$ tot $4$), maar zijn weinig temperatuurgevoelig. Halfgeleiders daarentegen leveren een veel sterker signaal ($|"GF"| > 100$), maar driften sterk met de temperatuur.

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

De meeste *metaallegeringen* hebben een gage factor $"GF"$ van ongeveer $2$ tot $4$, omdat de vormverandering ($1 + 2 nu$) daar de grootste bijdrage levert. Manganin (kleiner dan $1$) en nikkel (negatief) wijken daarvan af. De term $1 + 2 nu$ is altijd positief. Een gage factor kleiner dan $1$ of negatief betekent dus dat het piëzoresistieve effect negatief is. Bij nikkel is het zo groot dat de weerstand daalt wanneer je de draad uitrekt. *Halfgeleiders* halen in absolute waarde $100$ en meer, omdat het piëzoresistieve effect domineert. Bij p-type is de gage factor positief, bij n-type negatief, zodat de weerstand dan daalt bij uitrekken.

Het nadeel van halfgeleiders is dat ze veel *temperatuurgevoeliger* zijn. Constantan is een veelgebruikt materiaal omdat zijn temperatuurcoëfficiënt zeer klein is.

Ook de gage factor $"GF"$ zelf hangt van de temperatuur af, typisch $0.01 %"/K"$ ($100 "ppm/K"$). Dat effect is meestal te verwaarlozen, behalve in zeer nauwkeurige meetsystemen.

Meer examenvragen over rekstroken en de gage factor staan in @ch:examenvragen.
