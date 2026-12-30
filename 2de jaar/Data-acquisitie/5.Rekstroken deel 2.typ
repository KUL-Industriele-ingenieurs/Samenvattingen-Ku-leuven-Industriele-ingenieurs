#import "../../school-template.typ": *

// BRON: Slides/5.strain_gages_part2.pdf | Slides/13.force.pdf (brug) | Samenvatting DAQ p.14-17
//       Samenvatting 1ste versie p.2 | Voorbeeldexamen 23-24, 25-26 | examenvragen 2016-2025

// Wheatstonebrug: R1 linksboven, R2 rechtsboven, R3 rechtsonder, R4 linksonder.
// Kleuren: rood = trek (+ΔR), blauw = druk (-ΔR), grijs = vaste weerstand.
#let brug(labels, kleuren) = cetz.canvas(length: 7.4mm, {
  import cetz.draw: *
  let (t, l, r, b) = ((0, 1.8), (-1.8, 0), (1.8, 0), (0, -1.8))
  line(t, l)
  line(l, b)
  line(t, r)
  line(r, b)
  let posities = ((-0.9, 0.9), (0.9, 0.9), (0.9, -0.9), (-0.9, -0.9))
  for i in range(4) {
    let (x, y) = posities.at(i)
    rect((x - 0.55, y - 0.31), (x + 0.55, y + 0.31), fill: white, stroke: kleuren.at(i) + 1.2pt)
    content((x, y), text(size: 8pt, fill: kleuren.at(i))[#labels.at(i)])
  }
  line(t, (0, 2.3), (-2.8, 2.3), (-2.8, -2.3), (0, -2.3), b)
  circle((-2.8, 0), radius: 0.32, fill: white)
  content((-2.8, 0.12), text(size: 7pt)[+])
  content((-2.8, -0.14), text(size: 7pt)[−])
  content((-3.5, 0), [$V_"ex"$])
  line((-1.6, 0), (1.6, 0), stroke: (paint: schoolGreen, dash: "dashed"), mark: (start: ">", end: ">", fill: schoolGreen))
  content((0, 0.28), text(fill: schoolGreen)[$V_o$])
  for p in (t, l, r, b) { circle(p, radius: 0.06, fill: black) }
  content((-2.05, 0), [$a$])
  content((2.05, 0), [$b$])
})

= Rekstroken deel 2 <ch:rekstroken-2>

De weerstandsverandering van een rekstrook (@ch:rekstroken-1) is uiterst klein. Daarom schakel je rekstroken meestal in een *Wheatstonebrug*. Die scheidt het kleine signaal van de grote rustweerstand en werkt temperatuurdrift weg. De toepassing in een *load cell* (5-stappenplan, weerstandsmoment $Z$ en tekenregel) staat in @ch:kracht (@sec:loadcell-oefening).

== Types rekstroken <sec:types-rekstroken>

Bij een *unbonded* rekstrook hangen de draden vrij gespannen tussen twee bevestigingspunten. Een *bonded* rekstrook is over haar hele oppervlak op een drager gelijmd of aangebracht, die zelf op het te meten materiaal zit.

=== Unbonded rekstroken <sec:unbonded>

Een unbonded rekstrook bestaat uit vier voorgespannen draden tussen een vaste basis en een beweegbare plaat (@fig:L5-unbonded en @fig:L5-unbonded-draad). Beweegt de plaat, dan worden twee draden langer en de twee andere korter. De vier draden vormen samen een Wheatstonebrug (twee spanningsdelers naast elkaar, @sec:wheatstonebrug), die dat verschil omzet in een spanning.

*Typische waarden:*
- weerstand $R$: $120$ tot $1000 thin Omega$
- excitatie $V_"ex"$: $5$ tot $10 "V"$
- uitgang $V_o$: $20$ tot $50 "mV"$

#figure(
  image("assets/L5-unbonded.png", width: 10.5cm),
  caption: [Unbonded rekstrook in een brug],
  label: <fig:L5-unbonded>,
)

Een enkele unbonded draad (@fig:L5-unbonded-draad) meet typisch $25 thin mu"m"$ in diameter en heeft een lengte rond een paar millimeter.

#figure(
  image("assets/L5-unbonded-draad.png", width: 8.5cm),
  caption: [Unbonded draad],
  label: <fig:L5-unbonded-draad>,
)

*Voordelen:*
- *Lineair:* in het elastische gebied
- *Nauwkeurig:* kleine temperatuurcoëfficiënt
- *Excitatie:* AC of DC
- *Kleine verplaatsing:* volstaat voor een meting

*Nadelen:*
- *Klein signaal:* $"GF" = 2$ tot $4$
- *Schokgevoelig:* de draden hangen vrij
- *Constructie:* mechanisch kritisch

=== Bonded rekstroken <sec:bonded>

Een bonded rekstrook is gemaakt van metaal (draad, folie of dunne film) of van een halfgeleider. De vier uitvoeringen verschillen vooral in dwarsgevoeligheid, temperatuurgrens en gage factor.

==== Bonded metaaldraad

Een fijne draad ligt heen en weer in een *blokpatroon* op een isolerende drager. Door het kleine oppervlak is de lekstroom laag en de elektrische isolatie hoog. De bochten aan de uiteinden liggen dwars op de meetrichting en meten daardoor ook de dwarsrek mee. Dat geeft een hoge *transverse sensitivity*.

==== Metaalfolie

De meest gebruikte rekstrook is een geëtst patroon in metaalfolie:
- dikte: $0.001 "mm"$
- weerstand: $120$ tot $1000 thin Omega$ ($1 %$ nauwkeurigheid)
- maximale rek: $0.5$ tot $4 %$ (speciaal tot $10 %$)

Om de transverse sensitivity onder $1 %$ te brengen, maakt men de bochten extra breed. Dat zijn de *fat end turns* (@fig:L5-fat-end-turns, @fig:L5-folie-opbouw en @fig:L5-folie-patronen). Volgens $R = rho L \/ A$ geeft een grote doorsnede $A$ een heel kleine weerstand in de bochten. Ze vormen daardoor maar een klein deel van de totale weerstand en dragen amper bij aan de weerstandsverandering $Delta R$. Het temperatuurbereik blijft beperkt ($T < 70 degree"C"$), niet door het metaal maar doordat de *lijm* gaat kruipen (*creep*).

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    // Links: smalle bochten (metaaldraad)
    content((2.1, 3.05), text(size: 8pt, weight: "bold", fill: schoolRed)[Smalle bochten (draad)])
    let pts1 = ((0.6, 0.4), (0.6, 2.3), (1.35, 2.3), (1.35, 0.7), (2.1, 0.7), (2.1, 2.3), (2.85, 2.3), (2.85, 0.7), (3.6, 0.7), (3.6, 2.3))
    line(..pts1, stroke: 1.5pt + schoolRed)
    content((2.1, -0.15), align(center, text(size: 7.5pt, fill: slate)[bocht dun $arrow.r$ hoge $R$ \ meet dwarsrek mee]))

    // Rechts: brede bochten (fat end turns)
    let dx = 6.2
    content((dx + 2.1, 3.05), text(size: 8pt, weight: "bold", fill: schoolBlue)[Fat end turns (folie)])
    for x in (0.6, 1.35, 2.1, 2.85, 3.6) {
      line((dx + x, 0.75), (dx + x, 2.15), stroke: 1.4pt + schoolBlue)
    }
    rect((dx + 0.52, 2.15), (dx + 1.43, 2.55), fill: schoolBlue.lighten(75%), stroke: 0.9pt + schoolBlue)
    rect((dx + 2.02, 2.15), (dx + 2.93, 2.55), fill: schoolBlue.lighten(75%), stroke: 0.9pt + schoolBlue)
    rect((dx + 1.27, 0.35), (dx + 2.18, 0.75), fill: schoolBlue.lighten(75%), stroke: 0.9pt + schoolBlue)
    rect((dx + 2.77, 0.35), (dx + 3.68, 0.75), fill: schoolBlue.lighten(75%), stroke: 0.9pt + schoolBlue)
    fig-pijl-lijn((dx + 4.35, 1.1), (dx + 4.35, 1.9), dubbel: true)
    content((dx + 4.95, 1.5), text(size: 7pt, fill: slate)[meet-\ richting])
    content((dx + 2.1, -0.15), align(center, text(size: 7.5pt, fill: slate)[bocht breed $arrow.r$ kleine $R$ \ dwarsrek verwaarloosbaar]))
  }),
  caption: [Smalle draadbochten tegenover brede fat end turns],
  label: <fig:L5-fat-end-turns>,
)

#grid(
  columns: (1fr, 1.15fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L5-folie-opbouw.png", width: 75%),
    caption: [Opbouw van een foliestrook],
    label: <fig:L5-folie-opbouw>,
  ),
  figure(
    image("assets/L5-folie-patronen.png", width: 90%),
    caption: [Foliepatronen: $45 degree$ (torsie), enkelvoudig en twee richtingen],
    label: <fig:L5-folie-patronen>,
  ),
)

==== Opgedampte dunne metaalfilm en halfgeleiderrekstrook

Bij een _deposited thin metal film_ dampt of sputtert de fabrikant het metaal rechtstreeks op de drager, zonder lijm (@fig:L5-dunne-film). Daardoor vormt de strook één geheel met de drager. Eigenschappen:
- *Warmteafvoer:* de dunne laag met groot oppervlak voert warmte goed af.
- *Balans:* lasertrimmen trekt de brugweerstanden na het sputteren gelijk naar $0 "V"$, maar $"GF" approx 2$ blijft klein.
- *Gedrag:* lineariteit, hysterese en stabiliteit hangen alleen van de drager af.

#figure(
  image("assets/L5-dunne-film.png", width: 10cm),
  caption: [Dunne film: opdampen en sputteren],
  label: <fig:L5-dunne-film>,
)

Een _semiconductor gage_ bestaat uit een klein stukje p-type siliciumkristal of uit een p-type laag die in een n-type siliciumdrager is gediffundeerd (@fig:L5-halfgeleider). De stroom loopt door die gediffundeerde p-type laag tussen de twee contacten, terwijl de n-type drager als substraat dient.

Bij een halfgeleider vervormt rek het kristal, waardoor de soortelijke weerstand $rho$ sterk verandert en de piëzoresistieve term in $"GF" = 1 + 2 nu + ((d rho) / rho) / ((d L) / L)$ (@sec:gf-afleiding) overheerst. Omdat p-type een positieve en n-type een negatieve gage factor heeft, combineer je ze naast elkaar in een brug. Door de kleine massa haalt de sensor een hoge eigenfrequentie. Hij is wel sterk temperatuurgevoelig, maar de drift is voorspelbaar genoeg om op de chip te compenseren met een temperatuursensor.

- *Grote gevoeligheid:* $|"GF"| > 100$.
- *Kleine bouw:* hoge eigenfrequentie, miniatuurvorm mogelijk.
- *Temperatuurgevoeligheid:* grote temperatuurcoëfficiënt, bereik $T < 120 degree"C"$.

#figure(
  image("assets/L5-halfgeleider.png", width: 8.5cm),
  caption: [Gediffundeerde halfgeleiderrekstrook],
  label: <fig:L5-halfgeleider>,
)

#table(
  columns: (auto, auto, 1fr, 1fr),
  align: (left, center, left, left),
  table.header([*Bonded type*], [*GF*], [*Voordelen*], [*Nadelen*]),
  [metaaldraad], [$approx 2$], [lage lekstroom, goede isolatie], [hoge transverse sensitivity],
  [metaalfolie], [$approx 2$], [stevig (robust), weinig schokgevoelig, kleine temperatuurcoëfficiënt, AC en DC], [klein signaal, $T < 70 degree"C"$ omdat de lijm gaat kruipen (creep)],
  [dunne film], [$approx 2$], [geen lijm, zeer nauwkeurig, reproduceerbaar, stabiel, weinig temperatuurafhankelijk], [klein signaal],
  [halfgeleider], [$> 100$], [zeer gevoelig, nauwkeurig, stabiel, voorspelbare (dus compenseerbare) temperatuurcoëfficiënt], [$T < 120 degree"C"$, zeer grote temperatuurcoëfficiënt],
)

== De Wheatstonebrug <sec:wheatstonebrug>

=== Waarom een brug? <sec:waarom-brug>

Een rekstrook van $120 thin Omega$ verandert typisch maar $8 thin "m"Omega$ (@sec:rekstrook-voorbeeld). De relatieve verandering $d R \/ R$ is dus ongeveer $10^(-4)$.

Zet je een spanningsbron $V_"ex"$ rechtstreeks over de strook en meet je de stroom $I$, dan krijg je
$ I = V_"ex" / (R + d R) $
Je moet dan een heel kleine verandering zoeken bovenop een grote stroom.

Een spanningsdeler met een vaste weerstand $R$ heeft hetzelfde probleem. De uitgang is
$ V = V_"ex" (R + d R) / (2 R + d R) $
Die blijft ongeveer $V_"ex" \/ 2$, met daarbovenop een zeer klein signaal.

Een *Wheatstonebrug* zet twee spanningsdelers naast elkaar en meet het *verschil* tussen hun middenknopen. Dat verschil is in rust exact $0$. Je meet dus alleen de verandering, die je zonder grote offset kunt versterken.

=== Brugformule <sec:brugformule>

De Wheatstonebrug (@fig:L5-brug) bestaat uit twee parallelle spanningsdelers over dezelfde excitatiespanning $V_"ex"$, met $R_1$ en $R_4$ in de linkertak en $R_2$ en $R_3$ in de rechtertak. Je meet de uitgangsspanning $V_o$ tussen de twee middenknopen $a$ en $b$.

#figure(
  brug(($R_1$, $R_2$, $R_3$, $R_4$), (black, black, black, black)),
  caption: [Wheatstonebrug als twee spanningsdelers],
  label: <fig:L5-brug>,
)

Je meet de uitgangsspanning $V_o$ met een zeer hoge ingangsimpedantie, dus er loopt geen stroom van knoop $a$ naar knoop $b$. Daardoor staan $R_1$ en $R_4$ in serie, net als $R_2$ en $R_3$. De stroom per tak volgt uit de wet van Ohm:
$ I_a = V_"ex" / (R_1 + R_4) wide I_b = V_"ex" / (R_2 + R_3) $

De spanning van een knoop ten opzichte van de onderkant is de spanning over de onderste weerstand van die tak:
$ V_a = I_a R_4 = V_"ex" R_4 / (R_1 + R_4) wide V_b = I_b R_3 = V_"ex" R_3 / (R_2 + R_3) $

De uitgang is het verschil tussen beide knopen:
$ V_o = V_b - V_a = V_"ex" (R_3 / (R_2 + R_3) - R_4 / (R_1 + R_4)) $
Deel door $V_"ex"$ en zet op gelijke noemer:
$ V_o / V_"ex" = (R_3 (R_1 + R_4) - R_4 (R_2 + R_3)) / ((R_1 + R_4) (R_2 + R_3)) $
Werk de haakjes in de teller uit:
$ V_o / V_"ex" = (R_1 R_3 + R_3 R_4 - R_2 R_4 - R_3 R_4) / ((R_1 + R_4) (R_2 + R_3)) $
De term $R_3 R_4$ valt weg:
$ V_o / V_"ex" = (R_1 R_3 - R_2 R_4) / ((R_1 + R_4) (R_2 + R_3)) $
met $V_o$ de uitgangsspanning van de brug [V], $V_"ex"$ de excitatiespanning [V] en $R_1$ tot $R_4$ de weerstanden in de vier armen [$Omega$].

De brug is in evenwicht ($V_o = 0$) als de teller nul is, dus als de producten van de overstaande armen gelijk zijn.

#frm(
  "Wheatstonebrug",
  $V_o / V_"ex" = R_3 / (R_2 + R_3) - R_4 / (R_1 + R_4)$,
  [In evenwicht ($R_1 R_3 = R_2 R_4$, bv. alle vier gelijk) is $V_o = 0$.],
)

=== Volle, halve en kwartbrug <sec:brugtypes>

Vervang je een, twee of vier weerstanden door een rekstrook, dan krijg je een kwartbrug, halve brug of volle brug. In de teller $R_1 R_3 - R_2 R_4$ doet een stijging van $R_1$ of $R_3$ de uitgang stijgen. Een stijging van $R_2$ of $R_4$ doet hem juist dalen.

#concept(title: "Tekenregel van de brug")[
  *Overstaande armen* krijgen *hetzelfde teken*, *aangrenzende armen* het *tegengestelde* teken. Zo tellen de bijdragen van $R_1, R_3$ enerzijds en $R_2, R_4$ anderzijds op in plaats van elkaar op te heffen.
]

In de drie schakelingen hieronder staat rood voor trek ($+Delta R$), blauw voor druk ($-Delta R$) en grijs voor een vaste weerstand ($R$).

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 1.2em,
  figure(
    brug(($+Delta R$, $-Delta R$, $+Delta R$, $-Delta R$), (schoolRed, schoolBlue, schoolRed, schoolBlue)),
    caption: [Volle brug: 4 actief],
  ),
  figure(
    brug(($R$, $-Delta R$, $+Delta R$, $R$), (schoolGray, schoolBlue, schoolRed, schoolGray)),
    caption: [Halve brug: 2 actief in één tak],
  ),
  figure(
    brug(($R$, $R$, $+Delta R$, $R$), (schoolGray, schoolGray, schoolRed, schoolGray)),
    caption: [Kwartbrug: 1 actief],
  ),
)

In de formules hieronder heeft elke weerstand in rust dezelfde waarde $R$ en verandert een actieve strook met $Delta R$.

Bij de *volle brug* is $R_1 = R_3 = R + Delta R$ en $R_2 = R_4 = R - Delta R$. Elke tak bevat één strook in trek en één in druk. Beide noemers worden dus exact $(R + Delta R) + (R - Delta R) = 2 R$:
$ V_o / V_"ex" = (R + Delta R) / ((R - Delta R) + (R + Delta R)) - (R - Delta R) / ((R + Delta R) + (R - Delta R)) = (R + Delta R) / (2 R) - (R - Delta R) / (2 R) = (2 Delta R) / (2 R) = (Delta R) / R $

Bij de *halve brug* zitten de twee actieve stroken in de rechtertak: $R_2 = R - Delta R$ en $R_3 = R + Delta R$. Ook daar blijft de noemer dus exact $2 R$. De linkertak heeft twee vaste weerstanden $R$ ($R_1 = R_4 = R$) en staat altijd op $V_"ex" \/ 2$:
$ V_o / V_"ex" = (R + Delta R) / ((R - Delta R) + (R + Delta R)) - R / (R + R) = (R + Delta R) / (2 R) - 1 / 2 = (Delta R) / (2 R) $

Bij de *kwartbrug* is alleen $R_3 = R + Delta R$ actief en geldt $R_1 = R_2 = R_4 = R$. Daardoor blijft $Delta R$ in de noemer staan:
$ V_o / V_"ex" = (R + Delta R) / (2 R + Delta R) - 1 / 2 $
Zet op gelijke noemer:
$ V_o / V_"ex" = (2 (R + Delta R) - (2 R + Delta R)) / (2 (2 R + Delta R)) = (Delta R) / (4 R + 2 Delta R) $
Omdat $Delta R$ veel kleiner is dan $R$, mag je $2 Delta R$ in de noemer verwaarlozen:
$ V_o / V_"ex" approx (Delta R) / (4 R) $

#frm(
  "Uitgang van de brug",
  $V_o = V_"ex" (Delta R) / R "(vol)" \  V_o = V_"ex" (Delta R) / (2 R) "(half)" \  V_o approx V_"ex" (Delta R) / (4 R) "(kwart)"$,
  [Met $Delta R \/ R = "GF" dot epsilon$. Vol en half zijn exact lineair, kwart alleen bij benadering.],
)

#table(
  columns: (auto, auto, auto, 1fr),
  align: (left, center, center, left),
  table.header([*Brug*], [*Actief*], [*$V_o \/ V_"ex"$*], [*Eigenschap*]),
  [Vol], [4], [$Delta R \/ R$], [grootste signaal, exact lineair, temperatuur gecompenseerd],
  [Half], [2], [$Delta R \/ (2 R)$], [exact lineair, temperatuur gecompenseerd],
  [Kwart], [1], [$approx Delta R \/ (4 R)$], [niet lineair, niet gecompenseerd],
)

Een volle brug is het gevoeligst, dus je kiest alleen voor een halve of kwartbrug wanneer er mechanisch geen plaats is voor vier actieve strookjes. De overige armen vul je dan bij voorkeur met identieke onbelaste strookjes in plaats van gewone weerstanden, zodat alle armen hetzelfde temperatuurgedrag houden.

Voed je de brug met een *stroombron* $I_B$ in plaats van een spanningsbron, dan worden *beide* halve-brugopstellingen ($V_o = I_B \/ 2 dot Delta R$) en de volle brug ($V_o = I_B Delta R$) exact lineair, met een groter uitgangssignaal omdat $R$ uit de noemer wegvalt en zonder fout door kabelweerstand. Een *kwartbrug* blijft ook met een stroombron *niet-lineair* ($V_o = (I_B R) / 4 dot (Delta R) / (R + Delta R \/ 4)$, fout $0.25 %\/%$, half zo groot als bij een spanningsbron). Een stroombron is wel duurder en gevoeliger voor temperatuurschommelingen dan een spanningsbron.

=== Temperatuurcompensatie <sec:temperatuurcompensatie>

Een temperatuurverandering wijzigt de weerstand van een rekstrook, net zoals rek dat doet. Twee identieke stroken op dezelfde temperatuur veranderen allebei met hetzelfde bedrag $delta$. Zet je ze in dezelfde tak (aangrenzende armen), dan blijft de deelverhouding van die tak gelijk:
$ (R + delta) / ((R + delta) + (R + delta)) = 1 / 2 $
De uitgang verandert dus niet.

Ook bij gelijktijdige rek zie je in de teller $R_1 R_3 - R_2 R_4$ waarom aangrenzende armen compenseren. Stijgen twee aangrenzende armen allebei met $delta$, dan valt $delta$ in het verschil weg. Voor $R_1$ en $R_2$ verandert de teller bijvoorbeeld met $delta (R_3 - R_4)$, en dat is nul omdat $R_3 = R_4$. Stijgen twee overstaande armen allebei met $delta$, dan tellen hun temperatuurafwijkingen juist op:
$ (R + delta)^2 - R^2 = 2 R delta + delta^2 $
 Omdat de halve en de volle brug actieve stroken in aangrenzende armen hebben, zijn ze vanzelf temperatuurgecompenseerd.

Bij een kwartbrug plaats je een *dummy-strook* in een aangrenzende arm. Dat is een identieke strook die dezelfde temperatuur voelt maar niet rekt, bijvoorbeeld op een onbelast stuk van hetzelfde materiaal.

#examenbox[Temperatuurcompensatie werkt alleen met twee identieke strookjes in *aangrenzende* armen, nooit in overstaande armen. Oefenvraag: zie @sec:examen-loadcell.]

== Rekenvoorbeeld: foliestrook op een stalen staaf <sec:rekstrook-voorbeeld>

Het brugsignaal is zo klein dat je het moet vergelijken met de ruis. Elke weerstand geeft door de warmtebeweging van zijn elektronen zelf een ruisspanning $e_n$, de *Johnson-ruis*. Een signaal dat kleiner is dan die ruis kan je niet meten.

#frm(
  "Thermische ruis (Johnson-ruis)",
  $e_n = sqrt(4 k T R Delta f)$,
  [Ruisspanning van elke weerstand, groeit met temperatuur, weerstand en bandbreedte.],
)

met $e_n$ de effectieve ruisspanning [V], $k = 1.38 dot 10^(-23) "J/K"$ de constante van Boltzmann, $T$ de absolute temperatuur [K], $R$ de weerstand [$Omega$] en $Delta f$ de bandbreedte van de meting [Hz].

#oefening(title: "Signaal en ruis van een foliestrook")[
  *Gegeven:*
  - foliestrook: $"GF" = 2$, $R = 120 thin Omega$, maximale stroom $I_"max" = 30 "mA"$
  - stalen staaf: doorsnede $A = 1 "cm"^2 = 10^(-4) "m"^2$ en $E = 210 "GPa"$
  - belasting: $70 "kg"$ ($F approx 700 "N"$)
  - kwartbrug (in serie met $120 thin Omega$), $T = 20 degree"C" = 293 "K"$, bandbreedte $Delta f = 100 "kHz"$

  *Gevraagd:* de uitgangsspanning $V_o$ en de signaal-ruisverhouding $V_o \/ e_n$.

  *Oplossing:*
  De strook ($R = 120 thin Omega$) staat in serie met een vaste weerstand van $120 thin Omega$. De takweerstand is dus $2 R = 240 thin Omega$. De maximale stroom $I_"max"$ door die tak begrenst de excitatiespanning $V_"ex"$:
  $ V_"ex" = 2 R I_"max" = 2 dot 120 dot 0.030 = 7.2 "V" $

  De belasting geeft de spanning $sigma = F \/ A = 700 \/ 10^(-4) = 7 dot 10^6 "Pa"$. De wet van Hooke geeft de rek $epsilon$, en de gage factor geeft de weerstandsverandering $d R$.
  $ epsilon = sigma / E = (7 dot 10^6) / (210 dot 10^9) = 33 thin mu epsilon quad quad d R = "GF" dot epsilon dot R = 2 dot 33 dot 10^(-6) dot 120 = 8 thin "m"Omega $

  Vul dit in de kwartbrugformule (@sec:brugtypes) in en bereken de Johnson-ruis $e_n$.
  $ V_o approx V_"ex" (d R) / (4 R) = 7.2 dot (8 dot 10^(-3)) / (4 dot 120) = 120 thin mu"V" $
  $ e_n = sqrt(4 k T R Delta f) = sqrt(4 dot 1.38 dot 10^(-23) dot 293 dot 120 dot 10^5) = 0.45 thin mu"V" $
  $ V_o / e_n = 120 / 0.45 = 267 $

  Een verhouding van $267$ volstaat. Hang je $70 "g"$ in plaats van $70 "kg"$ aan de staaf, dan wordt het signaal duizend keer kleiner ($0.12 thin mu"V"$). Het zakt dan onder de ruis van $0.45 thin mu"V"$ en gaat verloren. Versterken helpt dan niet, omdat een versterker die ruis even sterk vergroot. Je verlaagt de Johnson-ruis wel door de bandbreedte $Delta f$ te beperken met een filter.
]

== Toepassing in load cells <sec:loadcell-link>

De uitwerking voor trekstaven en buigbalken staat in @ch:kracht (@sec:loadcell-oefening).

#examenbox[De 3-puntsvraag op het examen is elk jaar een load-cell-berekening. Oefen het 5-stappenplan in @sec:loadcell-oefening en maak de vier uitgewerkte examenversies (waaronder de aluminium trekstaaf) in @sec:examen-loadcell.]

== Speciaal type: elastische kwikbuis <sec:kwikbuis>

Een elastische buis gevuld met kwik (of een andere geleidende vloeistof) werkt als een heel rekbare rekstrook. Rek je de buis uit, dan wordt de vloeistofkolom langer en dunner, waardoor haar weerstand stijgt. Je gebruikt ze voor grote verplaatsingen bij kleine krachten, bijvoorbeeld om de ademhaling van een baby te volgen.

*Kenmerken:*
- *Weerstand:* $0.02$ tot $2 thin Omega"/cm"$
- *Lineariteit:* binnen $1 %$ bij $10 %$ rek, binnen $4 %$ bij $30 %$ rek

*Nadelen:*
- *Bereik:* klein lineair bereik en klein temperatuurbereik
- *Kalibratie:* moeilijk
- *Levensduur:* de buis rekt blijvend uit
