#import "../../school-template.typ": *

// BRON: Slides/5.strain_gages_part2.pdf | Slides/13.force.pdf (brug) | Samenvatting DAQ p.14-17
//       Samenvatting 1ste versie p.2 | Voorbeeldexamen 23-24, 25-26 | examenvragen 2016-2025

// Wheatstonebrug: R1 linksboven, R2 rechtsboven, R3 rechtsonder, R4 linksonder.
// Kleuren: rood = trek (+ΔR), blauw = druk (-ΔR), grijs = vaste weerstand.
#let brug(labels, kleuren, schaal: 6.8mm) = cetz.canvas(length: schaal, {
  import cetz.draw: *
  let (t, l, r, b) = ((0, 1.9), (-1.9, 0), (1.9, 0), (0, -1.9))
  line(t, l)
  line(l, b)
  line(t, r)
  line(r, b)
  let armen = (
    (-0.95, 0.95, 45deg),
    (0.95, 0.95, -45deg),
    (0.95, -0.95, 45deg),
    (-0.95, -0.95, -45deg),
  )
  for i in range(4) {
    let (x, y, ang) = armen.at(i)
    group({
      translate((x, y))
      rotate(ang)
      rect((-0.78, -0.26), (0.78, 0.26), fill: white, stroke: kleuren.at(i) + 1.2pt)
    })
    content((x, y), text(size: 7.8pt, fill: kleuren.at(i))[#labels.at(i)])
  }
  line(t, (0, 2.35), (-2.9, 2.35), (-2.9, -2.35), (0, -2.35), b)
  circle((-2.9, 0), radius: 0.34, fill: white)
  content((-2.9, 0.13), text(size: 7pt)[+])
  content((-2.9, -0.14), text(size: 7pt)[−])
  content((-3.65, 0), [$V_"ex"$])
  line((-1.65, 0), (1.65, 0), stroke: (paint: schoolGreen, dash: "dashed"), mark: (start: ">", end: ">", fill: schoolGreen))
  content((0, 0.3), text(fill: schoolGreen)[$V_o$])
  for p in (t, l, r, b) { circle(p, radius: 0.06, fill: black) }
  content((-2.18, 0), [$a$])
  content((2.18, 0), [$b$])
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

#figure(
  image("assets/L5-unbonded-draad.png", width: 8.5cm),
  caption: [Unbonded draad],
  label: <fig:L5-unbonded-draad>,
)

#table(
  columns: (1fr, 1fr),
  table.header([*Voordelen*], [*Nadelen*]),
  [lineair in het elastische gebied \ kleine temperatuurcoëfficiënt \ AC- of DC-excitatie \ nauwkeurig \ kleine verplaatsing nodig],
  [kleine gage factor ($"GF" = 2$ tot $4$) \ gevoelig voor schokken \ kritische mechanische constructie],
)

=== Bonded rekstroken <sec:bonded>

Een bonded rekstrook is gemaakt van metaal (draad, folie of dunne film) of van een halfgeleider. De vier uitvoeringen verschillen vooral in dwarsgevoeligheid, temperatuurgrens en gage factor.

==== Bonded metaaldraad

Een fijne draad ligt heen en weer in een *blokpatroon* op een drager. Door het kleine oppervlak is de lekstroom laag en de elektrische isolatie hoog. De bochten aan de uiteinden liggen echter dwars op de meetrichting en meten daardoor ook de dwarsrek mee. Dat geeft een hoge *transverse sensitivity*.

==== Metaalfolie

De meest gebruikte rekstrook is een geëtst patroon in metaalfolie:
- dikte: $0.001 "mm"$
- weerstand: $120$ tot $1000 thin Omega$ ($1 %$ nauwkeurigheid)
- maximale rek: $0.5$ tot $4 %$ (speciaal tot $10 %$)

Om de transverse sensitivity onder $1 %$ te brengen, maakt men de bochten extra breed. Dat zijn de *fat end turns* (@fig:L5-fat-end-turns, @fig:L5-folie-opbouw en @fig:L5-folie-patronen). Volgens $R = rho L \/ A$ geeft een grote doorsnede $A$ een heel kleine weerstand in de bochten. Ze vormen daardoor maar een klein deel van de totale weerstand en dragen amper bij aan de weerstandsverandering $Delta R$.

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

Bij een _deposited thin metal film_ dampt of sputtert de fabrikant het metaal rechtstreeks op de drager, zonder lijm (@fig:L5-dunne-film). De strook vormt zo één geheel met de drager:
- *Warmteafvoer:* het grote, dunne oppervlak voert warmte goed af.
- *Gevoeligheid:* lasertrimmen verhoogt de gevoeligheid, maar $"GF" approx 2$ blijft klein.
- *Gedrag:* lineariteit, hysterese en stabiliteit hangen alleen van de drager af.

#figure(
  image("assets/L5-dunne-film.png", width: 10cm),
  caption: [Dunne film: opdampen en sputteren],
  label: <fig:L5-dunne-film>,
)

Een _semiconductor gage_ bestaat uit p-type silicium of uit een p-type laag gediffundeerd in een n-type drager (@fig:L5-halfgeleider). Door het sterke piëzoresistieve effect ligt de gage factor boven $100$. Door de kleine massa heeft de sensor een hoge *natural frequency* (eigenfrequentie) en zijn miniatuursensoren mogelijk.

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

De Wheatstonebrug (@fig:L5-brug) bestaat uit twee parallelle spanningsdelers ($R_1$--$R_4$ links en $R_2$--$R_3$ rechts) over dezelfde excitatiespanning $V_"ex"$. Je meet de uitgangsspanning $V_o$ tussen de twee middenknopen $a$ en $b$.

#figure(
  brug(($R_1$, $R_2$, $R_3$, $R_4$), (black, black, black, black), schaal: 9.2mm),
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
met:
- $V_o$ --- uitgangsspanning van de brug [V]
- $V_"ex"$ --- excitatiespanning [V]
- $R_1$ tot $R_4$ --- weerstanden in de vier armen [$Omega$]

De brug is in evenwicht ($V_o = 0$) als de teller nul is, dus als de producten van de overstaande armen gelijk zijn.

#frm(
  "Wheatstonebrug",
  $V_o / V_"ex" = R_3 / (R_2 + R_3) - R_4 / (R_1 + R_4)$,
  [In evenwicht ($R_1 R_3 = R_2 R_4$, bv. alle vier gelijk) is $V_o = 0$.],
)

=== Volle, halve en kwartbrug <sec:brugtypes>

Vervang je een, twee of vier weerstanden door een rekstrook, dan krijg je een kwartbrug, halve brug of volle brug. In de teller $R_1 R_3 - R_2 R_4$ doet een stijging van $R_1$ of $R_3$ de uitgang stijgen. Een stijging van $R_2$ of $R_4$ doet hem juist dalen.

#concept(title: "Tekenregel van de brug")[
  *Overstaande armen* ($R_1$ en $R_3$, of $R_2$ en $R_4$) krijgen *hetzelfde teken*, *aangrenzende armen* het *tegengestelde* teken. Zo tellen alle bijdragen op in plaats van elkaar op te heffen.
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

=== Temperatuurcompensatie <sec:temperatuurcompensatie>

Een temperatuurverandering wijzigt de weerstand van een rekstrook, net zoals rek dat doet. Twee identieke stroken op dezelfde temperatuur veranderen allebei met hetzelfde bedrag $delta$. Zet je ze in dezelfde tak (aangrenzende armen), dan blijft de deelverhouding van die tak gelijk:
$ (R + delta) / ((R + delta) + (R + delta)) = 1 / 2 $
De uitgang verandert dus niet.

Ook bij gelijktijdige rek zie je in de teller $R_1 R_3 - R_2 R_4$ waarom aangrenzende armen compenseren. Stijgen twee aangrenzende armen allebei met $delta$, dan valt $delta$ in het verschil weg. Stijgen twee overstaande armen allebei met $delta$, dan tellen hun temperatuurafwijkingen juist op. Daarom zijn de halve en de volle brug vanzelf temperatuurgecompenseerd.

Bij een kwartbrug plaats je een *dummy-strook* in een aangrenzende arm. Dat is een identieke strook die dezelfde temperatuur voelt maar niet rekt, bijvoorbeeld op een onbelast stuk van hetzelfde materiaal.

#grid(
  columns: (1fr, 1fr),
  gutter: 1.5em,
  figure(
    brug(([R], [D], [A], [R]), (schoolGray, schoolOrange, schoolRed, schoolGray), schaal: 6.8mm),
    caption: [Aangrenzend ($R_2 = "D"$, $R_3 = "A"$): compenseert],
  ),
  figure(
    brug(([D], [R], [A], [R]), (schoolOrange, schoolGray, schoolRed, schoolGray), schaal: 6.8mm),
    caption: [Overstaand ($R_1 = "D"$, $R_3 = "A"$): compenseert niet!],
  ),
)

#examenbox[Temperatuurcompensatie werkt alleen met twee identieke strookjes in *aangrenzende* armen, nooit in overstaande armen. Oefenvraag: zie @sec:examen-loadcell.]

== Rekenvoorbeeld: foliestrook op een stalen staaf <sec:rekstrook-voorbeeld>

Het brugsignaal is zo klein dat je het moet vergelijken met de ruis. Elke weerstand geeft door de warmtebeweging van zijn elektronen zelf een ruisspanning $e_n$, de *Johnson-ruis*. Een signaal dat kleiner is dan die ruis kan je niet meten.

#frm(
  "Thermische ruis (Johnson-ruis)",
  $e_n = sqrt(4 k T R Delta f)$,
  [Ruisspanning van elke weerstand, groeit met temperatuur, weerstand en bandbreedte.],
)

met:
- $e_n$ --- effectieve ruisspanning [V]
- $k = 1.38 dot 10^(-23) "J/K"$ --- constante van Boltzmann
- $T$ --- absolute temperatuur [K]
- $R$ --- weerstand [$Omega$]
- $Delta f$ --- bandbreedte van de meting [Hz]

#oefening(title: "Signaal en ruis van een foliestrook")[
  *Gegeven:*
  - foliestrook: $"GF" = 2$, $R = 120 thin Omega$, maximale stroom $I_"max" = 30 "mA"$
  - stalen staaf: doorsnede $A = 1 "cm"^2 = 10^(-4) "m"^2$ en $E = 210 "GPa"$
  - belasting: $70 "kg"$ ($F approx 700 "N"$)
  - kwartbrug met $120 thin Omega$, $T = 20 degree"C" = 293 "K"$, $Delta f = 100 "kHz"$

  #figure(
    brug(($120 Omega$, $120 Omega$, $R+d R$, $120 Omega$), (schoolGray, schoolGray, schoolRed, schoolGray)),
    caption: [Kwartbrug met de strook (rood) in de rechtertak],
  )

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

  Een verhouding van $267$ volstaat. Hang je $70 "g"$ in plaats van $70 "kg"$ aan de staaf, dan wordt het signaal duizend keer kleiner ($0.12 thin mu"V"$). Het zakt dan onder de ruis van $0.45 thin mu"V"$ en gaat verloren.
]

== Toepassing in load cells <sec:loadcell-link>

De uitwerking voor trekstaven en buigbalken staat in @ch:kracht (@sec:loadcell-oefening).

#examenbox[De 3-puntsvraag op het examen is elk jaar een load-cell-berekening. Oefen het 5-stappenplan in @sec:loadcell-oefening en maak de vier uitgewerkte examenversies (waaronder de aluminium trekstaaf) in @sec:examen-loadcell.]

== Speciaal type: elastische kwikbuis <sec:kwikbuis>

Voor grote rek volstaat een gewone rekstrook niet. Daarvoor gebruik je een elastische buis gevuld met kwik of een andere geleidende vloeistof. Rek je de buis uit, dan wordt de vloeistofkolom langer en dunner, waardoor haar weerstand stijgt.

- weerstand: $0.02$ tot $2 thin Omega"/cm"$
- lineariteit: binnen $1 %$ bij $10 %$ rek, binnen $4 %$ bij $30 %$ rek

*Voordelen:*
- grote verplaatsingen en kleine krachten (bv. ademhaling van een baby meten)

*Nadelen:*
- klein lineair bereik
- klein temperatuurbereik
- moeilijk te kalibreren
- rekt op lange termijn blijvend uit

