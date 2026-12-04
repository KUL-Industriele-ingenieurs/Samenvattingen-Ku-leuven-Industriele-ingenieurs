#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/4.strain_gages_part1.pdf (+ slide 9 van deel 2) | Samenvatting DAQ p.13
//       Samenvatting 1ste versie p.1-2 | examenvragen 2016, 2019, 25-26

= Rekstroken deel 1 <ch:rekstroken-1>

Een *rekstrook* (strain gage) meet hoeveel een materiaal uitrekt of inkrimpt. Het is een zeer dunne draad of folie (bijvoorbeeld $25 thin mu"m"$) die meestal op het materiaal wordt gelijmd. Rekt het materiaal, dan rekt de draad mee, waardoor zijn weerstand $R$ verandert. De gebonden en ongebonden uitvoeringen staan in @sec:types-rekstroken.

== Werking <sec:rekstrook-werking>

De weerstand $R$ van een draad hangt af van zijn materiaal en zijn afmetingen. Dat verband is de wet van Pouillet.

$ R = (rho L) / A $

met:
- $R$ --- weerstand van de draad [$Omega$]
- $rho$ --- soortelijke weerstand van het materiaal [$Omega$m]
- $L$ --- lengte van de draad [m]
- $A$ --- doorsnede van de draad [m#super[2]]

Rekt de draad uit, dan veranderen drie dingen tegelijk. De *lengte* $L$ neemt toe, waardoor $R$ stijgt. De *diameter* $D$ neemt af, waardoor de doorsnede $A$ daalt en $R$ ook stijgt. Door het *piëzoresistieve effect* verandert bovendien de soortelijke weerstand $rho$ zelf, omdat er mechanische spanning in het materiaal staat.

Een rekstrook moet in het *elastische gebied* blijven. Daar is de rek evenredig met de mechanische spanning en keert het materiaal na het ontlasten terug naar zijn oorspronkelijke vorm. Voorbij de elastische grens en de vloeigrens vervormt het blijvend, tot het uiteindelijk breekt.

#figure(
  image("assets/L4-spanning-rek.png", width: 8cm),
  caption: [Spanning-rekdiagram: de rekstrook werkt in het lineaire elastische gebied, onder de vloeigrens (slide 3)],
  label: <fig:L4-spanning-rek>,
)

== De gage factor <sec:gage-factor>

=== Afleiding <sec:gf-afleiding>

De *rek* is de relatieve verlenging $epsilon = (d L) \/ L$. Bij uitrekken wordt de draad ook dunner. De mate daarvan legt de *constante van Poisson* $nu$ vast:

$ nu = - ((d D) \/ D) / ((d L) \/ L) $

met:
- $nu$ --- constante van Poisson [-]
- $D$ --- diameter van de draad [m]

Differentieer eerst $R = rho L \/ A$. Een kleine verandering van elk van de drie factoren geeft:
$ (d R) / R = (d rho) / rho + (d L) / L - (d A) / A $

De term $d A \/ A$ moet nog in functie van de rek $epsilon$ komen. De draad is rond, dus:
$ A = (pi D^2) / 4 $
Differentieer naar $D$:
$ d A = (pi dot 2 D) / 4 thin d D $
Deel door $A$, waardoor $pi$, $4$ en één $D$ wegvallen:
$ (d A) / A = 2 (d D) / D $
Uit de definitie van Poisson volgt $(d D) \/ D = - nu epsilon$, zodat:
$ (d A) / A = -2 nu epsilon $
Het minteken betekent dat de doorsnede kleiner wordt als de draad uitrekt.

Vul nu $d A \/ A = -2 nu epsilon$ en $d L \/ L = epsilon$ in de eerste vergelijking in:
$ (d R) / R = (d rho) / rho + epsilon + 2 nu epsilon $

De *gage factor* (GF) zegt hoe sterk de weerstand reageert op een bepaalde rek. Het is de relatieve weerstandsverandering per eenheid rek, $"GF" = (d R \/ R) \/ epsilon$. Deel daarom beide leden door $epsilon$.

#frm(
  "Gage factor",
  $"GF" = ((d R) \/ R) / ((d L) \/ L) = 1 + 2 nu + ((d rho) \/ rho) / ((d L) \/ L)$,
  [$1$ = langer, $2 nu$ = dunner, de laatste term = piëzoresistief effect.],
)

met:
- $"GF"$ --- gage factor [-]
- $(d R) \/ R$ --- relatieve weerstandsverandering [-]
- $(d L) \/ L = epsilon$ --- rek [-], vaak in microstrain: $1 thin mu epsilon = 10^(-6)$

Is GF gekend en wordt $d R \/ R$ gemeten, dan volgt de rek rechtstreeks: $epsilon = (d R \/ R) \/ "GF"$. De relatieve weerstandsverandering is dus *evenredig* met de relatieve verlenging.

=== Grenzen van $nu$ <sec:poisson-grenzen>

Bij het uitrekken verandert ook het volume $V = A L$, en dat begrenst de waarde van $nu$. Na het uitrekken is de lengte $L (1 + epsilon)$ en de diameter $D (1 - nu epsilon)$. De volumeverandering $d V$ is het nieuwe volume min het oude:
$ d V = pi / 4 D^2 (1 - nu epsilon)^2 L (1 + epsilon) - A L $
Omdat $A = pi D^2 \/ 4$, wordt dit:
$ d V = A L (1 + epsilon) (1 - nu epsilon)^2 - A L $
Werk het kwadraat uit en verwaarloos $(nu epsilon)^2$, want dat is veel kleiner dan $1$:
$ d V = A L (1 + epsilon) (1 - 2 nu epsilon) - A L $
Werk de haakjes uit:
$ d V = A L (1 + epsilon - 2 nu epsilon - 2 nu epsilon^2) - A L $
De term $2 nu epsilon^2$ is ook verwaarloosbaar klein en $A L$ valt weg:
$ d V = A L epsilon (1 - 2 nu) $
met:
- $V$ --- volume van de draad [m#super[3]]
- $epsilon$ --- rek [-]
- $nu$ --- constante van Poisson [-]

Het volume $V$ neemt bij uitrekken niet af, dus $d V >= 0$. Daarvoor moet $1 - 2 nu >= 0$, dus geldt $0 <= nu <= 0.5$. Een *vloeistof* is onsamendrukbaar, waardoor $d V = 0$ en $nu = 0.5$.

#examenvraag("2019 vraag 3, 25-26 vraag 14", [De gage factor van vloeistoffen is ...],
  opties: ([$0.5$], [$0$], [$2$], [$1$]),
  juist: "C",
)[Een vloeistof heeft $nu = 0.5$ en geen piëzoresistief effect ($d rho = 0$). Vul dit in de formule van de gage factor in:
  $ "GF" = 1 + 2 nu + ((d rho) \/ rho) / epsilon $
  $ "GF" = 1 + 2 dot 0.5 + 0 = 2 $
  Een metaalfolie komt ook op ongeveer $2$ uit, maar langs een andere weg. Met $nu approx 0.3$ geeft de vormverandering $1.6$, en het piëzoresistieve effect levert de rest.]

De gage factor $"GF"$ stijgt lineair met $nu$. Een grotere $nu$ betekent dat de draad sterker dwars inkrimpt, waardoor $A$ meer daalt en $R$ extra stijgt.

== Materialen <sec:gf-materialen>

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

De meeste *metaallegeringen* hebben een gage factor $"GF"$ van ongeveer $2$ tot $4$, omdat de vormverandering ($1 + 2 nu$) daar de grootste bijdrage levert. Manganin (kleiner dan $1$) en nikkel (negatief) wijken daarvan af. *Halfgeleiders* halen in absolute waarde $100$ en meer, omdat het piëzoresistieve effect domineert. Bij p-type is de gage factor positief, bij n-type negatief, zodat de weerstand dan daalt bij uitrekken.

Het nadeel van halfgeleiders is dat ze veel *temperatuurgevoeliger* zijn. Constantan is een veelgebruikt materiaal omdat zijn temperatuurcoëfficiënt zeer klein is.

Ook de gage factor $"GF"$ zelf hangt van de temperatuur af, typisch $0.01 %"/K"$ ($100 "ppm/K"$). Dat effect is meestal te verwaarlozen, behalve in zeer nauwkeurige meetsystemen.

#examenvraag("juni 2016 vraag 4", [De gage factor van rekstrookjes ...],
  opties: (
    [is nooit 0],
    [is nooit groter dan 2],
    [is onafhankelijk van de temperatuur],
    [kan negatief zijn],
  ),
  juist: "D",
)[Een n-type halfgeleider heeft een GF van $-100$ tot $-140$ en nikkel een GF van $-12$ tot $-20$.
  - *B* is fout, halfgeleiders halen meer dan $100$.
  - *C* is fout, de GF heeft zelf een temperatuurcoëfficiënt.]

Meer examenvragen over rekstroken en de gage factor staan in @ch:examenvragen.
