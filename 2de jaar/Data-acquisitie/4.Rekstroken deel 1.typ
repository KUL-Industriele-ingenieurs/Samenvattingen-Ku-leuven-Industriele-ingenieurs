#import "../../school-template.typ": *

// BRON: Slides/4.strain_gages_part1.pdf (+ slide 9 van deel 2) | Samenvatting DAQ p.13
//       Samenvatting 1ste versie p.1-2 | examenvragen 2016, 2019, 25-26

= Rekstroken deel 1 <ch:rekstroken-1>

Een *rekstrook* (strain gage) meet zeer kleine verplaatsingen, typisch op micrometerschaal. Het is een zeer dunne draad of folie, bijvoorbeeld $25 thin mu"m"$. Rekt het materiaal, dan rekt de draad mee, waardoor zijn weerstand $R$ verandert.

Meestal lijm je de rekstrook over de hele lengte op het materiaal (*bonded*). Bij een *unbonded* uitvoering zit de draad alleen aan zijn uiteinden vast (@sec:types-rekstroken).

== Werking <sec:rekstrook-werking>

De weerstand $R$ van een draad hangt af van materiaal en afmetingen volgens de wet van Pouillet:

$ R = (rho L) / A $

met $R$ de weerstand van de draad [$Omega$], $rho$ de soortelijke weerstand van het materiaal [$Omega$m], $L$ de lengte van de draad [m] en $A$ de doorsnede van de draad [m#super[2]].

Rekt de draad uit, dan stijgt de weerstand $R$ doordat de lengte $L$ toeneemt en de diameter $D$ (en dus de doorsnede $A$) afneemt, terwijl het piëzoresistief effect ook de soortelijke weerstand $rho$ verandert:
- *Lengte $L$:* wordt groter.
- *Diameter $D$:* wordt kleiner (kleinere doorsnede $A$).
- *Piëzoresistief effect:* mechanische spanning wijzigt $rho$.

Een rekstrook moet in het *elastische gebied* blijven (@fig:L4-spanning-rek). Daar is de rek evenredig met de mechanische spanning en keert het materiaal na het ontlasten terug naar zijn oorspronkelijke vorm. Voorbij de elastische grens en de vloeigrens vervormt het blijvend en met sterke hysteresis, tot het uiteindelijk breekt.

#figure(
  image("assets/L4-spanning-rek.png", width: 7cm),
  caption: [Spanning-rekdiagram],
  label: <fig:L4-spanning-rek>,
)

== De gage factor <sec:gage-factor>

De *gage factor* ($"GF"$) drukt de gevoeligheid van een rekstrook uit als de dimensieloze verhouding tussen de relatieve weerstandsverandering en de mechanische rek. Ze zegt dus hoeveel procent de weerstand verandert per procent uitrekking.

=== Afleiding <sec:gf-afleiding>

De *rek* is de relatieve verlenging $epsilon = (d L) / L$. Bij uitrekken wordt de draad ook dunner. De mate daarvan legt de *constante van Poisson* $nu$ vast:

$ nu = - ((d D) / D) / ((d L) / L) = - ((d D) / D) / epsilon $

met $nu$ de constante van Poisson [-], $D$ de diameter van de draad [m] en $epsilon$ de rek [-].

Door het minteken is $nu$ zelf positief, want de diameter $D$ neemt af als je de draad uitrekt.

*Stap 1: differentiaal van $R$.* Pas de quotiëntregel en productregel toe op $R = (rho L) / A$:

$ d R = ((rho thin d L + L thin d rho) A - rho L thin d A) / A^2 quad "[1]" $

*Stap 2: volumeverandering van de draad.* Het volume is $V = A L$. Differentiëren met de productregel geeft:

$ d V = A thin d L + L thin d A quad "[2]" $

Voor een ronde draad geldt $A = pi D^2 \/ 4$. De volumeverandering is het nieuwe volume min het oude volume:

$ d V = (L + d L) (D + d D)^2 pi / 4 - A L $

Herschrijf beide factoren met $L + d L = L (1 + epsilon)$ en $D + d D = D (1 + (d D) / D)$, waarbij:
$ (d D) / D = -epsilon nu $

$ d V = D^2 L pi / 4 (1 + epsilon) (1 + (d D) / D)^2 - A L $

$ d V = A L (1 + epsilon) (1 - epsilon nu)^2 - A L $

$ d V = A L (1 + epsilon) (1 - 2 epsilon nu + (epsilon nu)^2) - A L $

Omdat de rek klein is, verwaarloos je $(epsilon nu)^2 << 1$ en vervolgens ook $2 A L epsilon^2 nu$:

$ d V = A L - 2 A L epsilon nu + A L epsilon - 2 A L epsilon^2 nu - A L $

$ d V = A L epsilon (1 - 2 nu) quad "[3]" $

Bij staal blijft de elastische rek onder ongeveer $0.2 %$, zodat $(epsilon nu)^2$ inderdaad verwaarloosbaar klein is. Op het examen moet je vooral de drie termen van de eindformule kunnen verklaren, niet de hele afleiding uitschrijven.

*Stap 3: vervang $L thin d A$ in [1].* Stel vergelijkingen [2] en [3] aan elkaar gelijk en vul $L epsilon = d L$ in:

$ A thin d L + L thin d A = A L epsilon (1 - 2 nu) = A thin d L - 2 nu A thin d L $

$ L thin d A = -2 nu A thin d L $

Vul dit resultaat in vergelijking [1] in:

$ d R = ((rho thin d L + L thin d rho) A + 2 rho nu A thin d L) / A^2 $

Deel teller en noemer door $A$ en groepeer de termen met $d L$:

$ d R = (rho thin d L (1 + 2 nu) + L thin d rho) / A $

Deel beide leden door $R = (rho L) / A$:

$ (d R) / R = (d L) / L (1 + 2 nu) + (d rho) / rho $

De *gage factor* ($"GF"$) volgt door beide leden door de rek $(d L) / L$ te delen:

#frm(
  "Gage factor",
  $"GF" = ((d R) / R) / ((d L) / L) = 1 + 2 nu + ((d rho) / rho) / ((d L) / L)$,
  [$1$ = langer worden, $2 nu$ = dunner worden, de laatste term = piëzoresistief effect.],
)

met $"GF"$ de gage factor [-], $(d R) / R$ de relatieve weerstandsverandering [-] en $(d L) / L = epsilon$ de rek [-], vaak in microstrain ($1 thin mu epsilon = 10^(-6)$).

De eerste twee termen ($1 + 2 nu$) zijn zuiver geometrisch en liggen samen tussen $1$ en $2$. Enkel het piëzoresistieve effect kan $"GF"$ veel groter dan $2$ of negatief maken. Verwar dat effect niet met het piëzo-elektrische effect.

Ken je de gage factor $"GF"$ en meet je de relatieve weerstandsverandering $(d R) / R$, dan bereken je de rek rechtstreeks uit:
$ epsilon = 1 / "GF" (d R) / R $
De relatieve weerstandsverandering is dus *evenredig* met de relatieve verlenging.

=== Grenzen van $nu$ <sec:poisson-grenzen>

Uit vergelijking [3] volgt de relatieve volumeverandering:

$ (d V) / V = epsilon (1 - 2 nu) $

met $V$ het volume van de draad [m#super[3]], $epsilon$ de rek [-] en $nu$ de constante van Poisson [-].

Een materiaal wordt niet kleiner als je eraan trekt ($epsilon > 0$). Daarom geldt $d V >= 0$, zodat $1 - 2 nu >= 0$ en dus $nu <= 0.5$. Omdat de draad bij uitrekken dunner wordt, is $nu$ positief. Zo ligt $nu$ tussen $0$ en $0.5$.

Een *vloeistof* is onsamendrukbaar, waardoor $d V = 0$ en $nu = 0.5$. Dat geval komt voor bij een rekbaar buisje gevuld met kwik.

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
    [Gage factor $"GF"$], [meestal $2$ tot $4$], [$|"GF"| >= 100$],
    [Dominante bijdrage], [vormverandering ($1 + 2 nu$)], [piëzoresistief effect],
    [Temperatuurgevoeligheid], [meestal laag], [hoog (sterke drift)],
    [Teken van $"GF"$], [meestal positief], [p-type positief, n-type negatief],
  )
]

Constantan is veelgebruikt omdat zijn temperatuurcoëfficiënt zeer klein is. Manganin ($"GF" < 1$) en nikkel ($"GF" < 0$) wijken af van de meeste metalen. Omdat $1 + 2 nu$ altijd minstens $1$ is, moet het piëzoresistieve effect bij beide metalen negatief zijn. Bij nikkel en n-type halfgeleiders is dat effect zo groot dat de weerstand daalt bij uitrekken.

Ook de gage factor $"GF"$ zelf hangt van de temperatuur af, typisch $0.01 %"/K"$ ($100 "ppm/K"$). Dat effect is meestal te verwaarlozen, behalve in zeer nauwkeurige meetsystemen.

Meer examenvragen over rekstroken en de gage factor staan in @ch:examenvragen.
