#import "../../school-template.typ": *
#import "5.Rekstroken deel 2.typ": brug

// Ingeklemde balk met de actieve strookjes boven (trek) en onder (druk)
#let balk(boven, onder) = fig-canvas(length: 0.62cm, {
  import cetz.draw: *
  line((0, -0.9), (0, 0.9), stroke: 1.2pt + slate)
  for i in range(7) { line((0, -0.9 + i * 0.28), (-0.25, -1.1 + i * 0.28), stroke: 0.6pt + slate) }
  rect((0, -0.25), (4, 0.25), fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
  rect((0.4, 0.25), (1.5, 0.43), fill: schoolRed, stroke: none)
  rect((0.4, -0.43), (1.5, -0.25), fill: schoolBlue, stroke: none)
  content((0.95, 0.8), text(fill: schoolRed)[#boven])
  content((0.95, -0.8), text(fill: schoolBlue)[#onder])
  line((3.9, 1.35), (3.9, 0.3), mark: fig-pijl-enkel, stroke: 1.2pt + slate)
  content((4.25, 1.0))[$F$]
  line((0.95, -1.35), (3.9, -1.35), mark: fig-pijl, stroke: fig-lijn)
  content((2.45, -1.75))[$L$]
})

// BRON: Slides/13.force.pdf | Samenvatting DAQ p.28-29, p.49-54 | examenvragen 2016, 2017, 23-24, 25-26 | oefenvraag E21

= Kracht- en torsiesensoren <ch:kracht>

== Hoe meet je kracht? <sec:kracht-principes>

Een kracht $F$ meet je niet rechtstreeks, maar door ze om te zetten in een grootheid die je wel elektrisch kunt uitlezen. Meestal laat je de kracht een elastisch element vervormen of een druk opbouwen (@fig:L13-hydraulisch-lvdt), omdat je die grootheden makkelijk omzet in een spanning $V$.

#table(
  columns: (auto, 1fr, auto),
  align: (left, left, left),
  table.header([*Manier*], [*Werking*], [*Keten*]),
  [balanceren], [de kracht in evenwicht brengen met de zwaartekracht op een bekende massa $m$], [$F = m g$],
  [versnelling], [de versnelling $a$ meten die de kracht aan een bekende massa $m$ geeft], [$F = m a$],
  [druk], [de kracht op een oppervlak zetten en de druk $P$ meten (hydraulische of pneumatische load cell)], [$F arrow P arrow V$],
  [elasticiteit], [de verplaatsing of rek $epsilon$ van een elastisch element meten], [$F arrow epsilon arrow V$],
)

#figure(
  image("assets/L13-hydraulisch-lvdt.png", width: 70%),
  caption: [Kracht via druk en via een veer met LVDT],
  label: <fig:L13-hydraulisch-lvdt>,
)

Een elastische krachtopnemer gedraagt zich als een massa-veer-demping-systeem (@fig:L13-elastisch). De kracht $F$ verplaatst de massa $M$ over een afstand $x$, en een rekstrook of LVDT (Linear Variable Differential Transformer) leest $x$ uit. Omdat de massa traag is en de demping $B$ energie opneemt, hangt de verhouding tussen $x$ en $F$ af van de frequentie.

#grid(
  columns: (1fr, 1.35fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-elastisch.png", width: 92%),
    caption: [Elastische krachtopnemer als tweede-ordesysteem],
    label: <fig:L13-elastisch>,
  ),
  [
    #frm(
      "Overdracht kracht naar verplaatsing",
      $(x(j omega)) / (F(j omega)) = K / ((j omega / omega_n)^2 + 2 zeta (j omega) / omega_n + 1)$,
      [Tweede-ordesysteem: bij $omega << omega_n$ geldt $x approx K F$.],
    )
  ],
)

met:
- $x$ --- verplaatsing van de massa [m]
- $F$ --- aangelegde kracht [N]
- $K = 1 \/ K_s$ --- statische gevoeligheid [m/N]
- $omega_n = sqrt(K_s \/ M)$ --- ongedempte eigenpulsatie [rad/s]
- $zeta = B \/ (2 sqrt(K_s M))$ --- damping coefficient [-]
- $K_s$ --- veerstijfheid [N/m]
- $M$ --- massa [kg]
- $B$ --- dempingsconstante [N s/m]

Zolang $omega << omega_n$, volgt de verplaatsing $x$ de kracht $F$ zonder fout in amplitude of fase. Gebruik de opnemer daarom alleen onder $omega_n$, want rond $omega_n$ ontstaat een resonantiepiek (@sec:seismisch-model). Meer demping verlaagt die piek.

== Force transducers <sec:force-transducers>

Een *force transducer* (krachtopnemer) zet een aangelegde kracht om in een mechanische vervorming of lading die elektrisch wordt uitgelezen. De belangrijkste types zijn:
- load cells met rekstroken (trek/druk, buiging, dubbele balk of S-balk)
- inductieve krachtopnemers met een LVDT
- balken met halfgeleiderrekstroken
- piëzo-elektrische opnemers
- force sensitive resistors (FSR)

=== Load cell op trek of druk <sec:loadcell-trek>

Een load cell op trek of druk is een metalen staaf met vier rekstroken in een volle brug (@fig:L13-loadcell, @sec:brugformule). Strookjes 1 en 3 liggen in de lengterichting en meten de rek $epsilon$. Strookjes 2 en 4 liggen er dwars op en meten de dwarsrek $-nu epsilon$, omdat een uitgerekte staaf smaller wordt (@ch:rekstroken-1).

#grid(
  columns: (1fr, 1.2fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-loadcell.png", width: 80%),
    caption: [Load cell met compensatieweerstanden],
    label: <fig:L13-loadcell>,
  ),
  [
    Bij trek stijgt de weerstand van de langse strookjes met $Delta R$ en daalt die van de dwarse met $nu Delta R$:
    $ R_1 = R_3 = R + Delta R \ R_2 = R_4 = R - nu Delta R $
    Gelijke tekens zitten dus in overstaande armen, waardoor alle vier de bijdragen optellen. Bij druk keren alle tekens om.
  ],
)

Omdat $2 R >> Delta R (1 - nu)$, vereenvoudigt de brugformule van @sec:brugformule tot:
$ V_o / V_("ex") approx (Delta R) / R dot (1 + nu) / 2 $

De kracht $F$ geeft over de doorsnede $A$ de spanning $sigma = F \/ A$. Via de wet van Hooke ($epsilon = sigma \/ E$) en de gage factor ($(Delta R) \/ R = "GF" epsilon$) volgt de gevoeligheid $S$. Dat is de uitgangsspanning per newton:

#frm(
  "Gevoeligheid van een load cell op trek of druk",
  $S = V_o / F = "GF" (V_("ex") (1 + nu)) / (2 A E)$,
  [Een dikke staaf (grote $A$) geeft een lage gevoeligheid maar een hoge maximale last.],
)

met:
- $S$ --- gevoeligheid [V/N]
- $"GF"$ --- gage factor [-]
- $V_("ex")$ --- excitatiespanning van de brug [V]
- $nu$ --- constante van Poisson [-]
- $A$ --- doorsnede van de staaf [m#super[2]]
- $E$ --- elasticiteitsmodulus [Pa]

#oefening(title: "Staalstaaf van 1 cm bij 1 cm")[
  *Gegeven:* stalen staaf ($b = h = 1 "cm"$, $E = 200 "GPa"$, $nu = 0.3$, $epsilon_("max") = 2 "mm/m"$), volle brug met $"GF" = 2$ en $V_("ex") = 10 "V"$.

  *Gevraagd:* gevoeligheid $S$, uitgangsspanning $V_o$ bij $1000 "kg"$ en maximale last $F_("max")$.

  *Oplossing:* met $A = b h = 1 "cm"^2 = 10^(-4) "m"^2$ en $g = 10 "m/s"^2$ geldt:
  $ S = V_o / F = ("GF" V_("ex") (1 + nu)) / (2 A E) = (2 dot 10 dot 1.3) / (2 dot 10^(-4) dot 200 dot 10^9) = 650 "nV/N" $
  $ F = m g = 10^4 "N" quad arrow.r quad V_o = S F = 650 dot 10^(-9) dot 10^4 = 6.5 "mV" $
  $ F_("max") = E A epsilon_("max") = 200 dot 10^9 dot 10^(-4) dot 2 dot 10^(-3) = 40 "kN" $

  *Kerninzicht:* een trekstaaf heeft een lage gevoeligheid (signaal moet versterkt worden), maar draagt een grote last.
]

==== Temperatuureffecten op een load cell

De brug zelf (of een dummy-strook bij een kwartbrug) compenseert de temperatuurdrift van de strookjes (@sec:temperatuurcompensatie). Vier extra effecten blijven wel over:

*Gage factor $"GF"$:* daalt of stijgt met typisch $0.01 %"/K"$, wat je zo nodig in software corrigeert.

*Elasticiteitsmodulus $E$:* bij staal daalt $E$ met ongeveer $0.02 %"/K"$, waardoor de rek stijgt. Precisieopnemers compenseren dat met temperatuurgevoelige weerstanden $R_"mc"$ (*modulus compensation*, @fig:L13-loadcell) die $V_("ex")$ verlagen, of via software met een temperatuursensor.

*Excitatiespanning $V_("ex")$:* een instabiele of temperatuurgevoelige voedingsbron verandert $V_("ex")$ en verstoort rechtstreeks $S$.

*Self-heating en adhesive creep:* de stroom warmt slecht gekoelde strookjes op zonder kracht. Boven de temperatuurgrens wordt de lijm zacht en geeft ze niet alle rek meer door. Gelijmde strookjes dienen daarom vooral voor tijdelijke testen. Definitieve load cells hebben geïntegreerde elementen.

=== Load cell op buiging <sec:loadcell-buiging>

Bij buiging aan het vrije uiteinde (@fig:L13-balk-4strookjes) wordt de bovenkant langer (*trek*, $R$ stijgt) en de onderkant korter (*druk*, $R$ daalt).

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Tussenin ligt de *neutrale lijn*, die niet van lengte verandert. De rek $epsilon$ is het grootst aan de oppervlakken. Een strook op de neutrale lijn rekt niet en werkt als vaste weerstand.
  ],
  figure(
    image("assets/L13-balk-4strookjes.png", width: 92%),
    caption: [Strookjes 1 en 3 boven (trek), 2 en 4 onder (druk)],
    label: <fig:L13-balk-4strookjes>,
  ),
)

De kracht $F$ veroorzaakt op de plaats van de strookjes het buigmoment $M_b = F L$. Het weerstandsmoment $Z$ (op het examen altijd gegeven) zet dat moment om in de buigspanning $sigma_b$, waaruit de rek $epsilon$ volgt (@sec:loadcell-oefening).

$ M_b = F L quad quad sigma_b = M_b / Z = (F L) / Z quad quad epsilon = sigma_b / E = (F L) / (E Z) $

met:
- $M_b$ --- buigmoment op de plaats van de strookjes [N m]
- $L$ --- afstand van de kracht tot de strookjes (niet de totale balklengte) [m]
- $Z$ --- weerstandsmoment van de doorsnede [m#super[3]]
- $sigma_b$ --- buigspanning aan het oppervlak [Pa]
- $E$ --- elasticiteitsmodulus [Pa]

#let dim-arr = (start: "stealth", end: "stealth", fill: slate, scale: 0.4)

#figure(
  table(
    columns: (1.2fr, 1.05fr, 1.05fr),
    align: (left + horizon, center + horizon, center + horizon),
    table.header([*Doorsnede*], [*Weerstandsmoment $Z$*], [*Schets met dimensies*]),
    [
      *Rechthoek*\
      breedte $b$, hoogte $h$
    ],
    [$ (b h^2) / 6 $],
    fig-canvas(length: 0.95cm, {
      import cetz.draw: *
      rect((0.5, 0.7), (1.7, 2.3), fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
      line((0.25, 1.5), (1.95, 1.5), stroke: (paint: slate, thickness: 0.5pt, dash: "dash-dotted"))
      // Hoogte h
      line((1.7, 2.3), (2.35, 2.3), stroke: 0.5pt + slate)
      line((1.7, 0.7), (2.35, 0.7), stroke: 0.5pt + slate)
      line((2.2, 0.7), (2.2, 2.3), mark: dim-arr, stroke: 0.7pt + slate)
      content((2.48, 1.5), anchor: "west", text(size: 7.5pt)[$h$])
      // Breedte b
      line((0.5, 0.7), (0.5, 0.15), stroke: 0.5pt + slate)
      line((1.7, 0.7), (1.7, 0.15), stroke: 0.5pt + slate)
      line((0.5, 0.28), (1.7, 0.28), mark: dim-arr, stroke: 0.7pt + slate)
      content((1.1, 0.02), anchor: "north", text(size: 7.5pt)[$b$])
    }),
    [
      *Holle rechthoek*\
      breedte $b$, binnenhoogte $h_1$, buitenhoogte $h_2$
    ],
    [$ (b (h_2^3 - h_1^3)) / (6 h_2) $],
    fig-canvas(length: 0.95cm, {
      import cetz.draw: *
      rect((0.5, 0.7), (1.7, 2.3), fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
      rect((0.5, 1.05), (1.7, 1.95), fill: white, stroke: 0.75pt + schoolBlue)
      line((0.25, 1.5), (1.95, 1.5), stroke: (paint: slate, thickness: 0.5pt, dash: "dash-dotted"))
      // Binnenhoogte h_1
      line((1.4, 1.05), (1.4, 1.95), mark: dim-arr, stroke: 0.65pt + slate)
      content((1.28, 1.72), anchor: "east", text(size: 7pt)[$h_1$])
      // Buitenhoogte h_2
      line((1.7, 2.3), (2.35, 2.3), stroke: 0.5pt + slate)
      line((1.7, 0.7), (2.35, 0.7), stroke: 0.5pt + slate)
      line((2.2, 0.7), (2.2, 2.3), mark: dim-arr, stroke: 0.7pt + slate)
      content((2.46, 1.5), anchor: "west", text(size: 7.5pt)[$h_2$])
      // Breedte b
      line((0.5, 0.7), (0.5, 0.15), stroke: 0.5pt + slate)
      line((1.7, 0.7), (1.7, 0.15), stroke: 0.5pt + slate)
      line((0.5, 0.28), (1.7, 0.28), mark: dim-arr, stroke: 0.7pt + slate)
      content((1.1, 0.02), anchor: "north", text(size: 7.5pt)[$b$])
    }),
    [
      *Ronde as*\
      diameter $d$
    ],
    [$ (pi d^3) / 32 $],
    fig-canvas(length: 0.95cm, {
      import cetz.draw: *
      circle((1.2, 1.55), radius: 0.78, fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
      line((0.22, 1.55), (2.18, 1.55), stroke: (paint: slate, thickness: 0.5pt, dash: "dash-dotted"))
      line((1.2, 0.57), (1.2, 2.53), stroke: (paint: slate, thickness: 0.5pt, dash: "dash-dotted"))
      // Diameter d
      line((0.42, 1.55), (0.42, 0.22), stroke: 0.5pt + slate)
      line((1.98, 1.55), (1.98, 0.22), stroke: 0.5pt + slate)
      line((0.42, 0.35), (1.98, 0.35), mark: dim-arr, stroke: 0.7pt + slate)
      content((1.2, 0.08), anchor: "north", text(size: 7.5pt)[$d$])
    }),
    [
      *Buis*\
      binnendiameter $d_1$, buitendiameter $d_2$
    ],
    [$ (pi (d_2^4 - d_1^4)) / (32 d_2) $],
    fig-canvas(length: 0.95cm, {
      import cetz.draw: *
      circle((1.2, 1.55), radius: 0.78, fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
      circle((1.2, 1.55), radius: 0.45, fill: white, stroke: 0.8pt + schoolBlue)
      line((0.22, 1.55), (2.18, 1.55), stroke: (paint: slate, thickness: 0.5pt, dash: "dash-dotted"))
      // Binnendiameter d_1
      line((0.75, 1.55), (1.65, 1.55), mark: dim-arr, stroke: 0.65pt + slate)
      content((1.2, 1.62), anchor: "south", text(size: 7pt)[$d_1$])
      // Buitendiameter d_2
      line((0.42, 1.55), (0.42, 0.22), stroke: 0.5pt + slate)
      line((1.98, 1.55), (1.98, 0.22), stroke: 0.5pt + slate)
      line((0.42, 0.35), (1.98, 0.35), mark: dim-arr, stroke: 0.7pt + slate)
      content((1.2, 0.08), anchor: "north", text(size: 7.5pt)[$d_2$])
    }),
  ),
  caption: [Weerstandsmoment $Z$ per doorsnede],
  label: <fig:L13-weerstandsmoment>,
)

Voor een rechthoekige balk geldt $Z = (b h^2) / 6$. Invullen in $epsilon = (F L) / (E Z)$ geeft de rek aan het oppervlak en de bijhorende relatieve weerstandsverandering:

$ epsilon = (6 F L) / (E b h^2) quad arrow.double quad (Delta R) / R = "GF" dot epsilon = "GF" (6 F L) / (E b h^2) $

De strookjes bovenaan meten $+epsilon$ en die onderaan $-epsilon$. Hoeveel strookjes actief zijn, bepaalt de uitgangsspanning $V_o$ van de brug (@sec:brugtypes):

#table(
  columns: (0.8fr, 1.25fr, auto),
  align: (left + horizon, center + horizon, center + horizon),
  table.header([*Schakeling*], [*Uitgangsspanning $V_o$*], [*Opstelling en brug*]),
  [
    *Volle brug*\
    4 actief: 1 en 3 boven, 2 en 4 onder
  ],
  [
    $ V_(o,4) = V_"ex" (Delta R) / R $
    $ V_(o,4) = V_"ex" "GF" (6 F L) / (E b h^2) $
  ],
  grid(columns: 2, gutter: 0.6em, align: horizon,
    balk([1, 3], [2, 4]),
    scale(68%, reflow: true, brug(($R_1$, $R_2$, $R_3$, $R_4$), (schoolRed, schoolBlue, schoolRed, schoolBlue))),
  ),
  [
    *Halve brug*\
    2 actief in één tak: 3 boven, 2 onder
  ],
  [
    $ V_(o,2) = V_"ex" (Delta R) / (2 R) $
    $ V_(o,2) = V_"ex" "GF" (3 F L) / (E b h^2) $
  ],
  grid(columns: 2, gutter: 0.6em, align: horizon,
    balk([3], [2]),
    scale(68%, reflow: true, brug(($R$, $R_2$, $R_3$, $R$), (schoolGray, schoolBlue, schoolRed, schoolGray))),
  ),
)

Een volle brug geeft een $4$ keer groter signaal dan een kwartbrug. In beide takken vallen $+Delta R$ en $-Delta R$ weg, waardoor de noemers exact $2 R$ blijven en de brug exact lineair is. Bij temperatuurstijging schaalt elke weerstand met $1 + alpha Delta T$, wat wegvalt in teller en noemer (@sec:temperatuurcompensatie). Plak je alle vier de strookjes bovenaan, dan valt het signaal weg.

Ook een halve brug met één strook boven en één onder in dezelfde tak heeft beide voordelen. Ze is lineair omdat $+Delta R$ en $-Delta R$ wegvallen in $R_2 + R_3 = 2 R$. Ze is temperatuurgecompenseerd omdat beide strookjes in dezelfde tak zitten.

Delen door $F$ geeft de gevoeligheid. Voor een willekeurige doorsnede met weerstandsmoment $Z$ geldt $S_4 = V_("ex") "GF" L \/ (E Z)$. Bij een halve brug halveert dat tot $S_2 = V_("ex") "GF" L \/ (2 E Z)$.

#frm(
  "Gevoeligheid van een balk-load-cell",
  $S_4 = V_o / F = V_("ex") "GF" (6 L) / (E b h^2) \ S_2 = V_o / F = V_("ex") "GF" (3 L) / (E b h^2)$,
  [$S_4$ voor vier actieve strookjes (volle brug), $S_2$ voor twee (halve brug). $nu$ valt weg bij buiging.],
)

met:
- $S_4$, $S_2$ --- gevoeligheid [V/N]
- $L$ --- afstand van de strookjes tot de kracht [m]
- $b$, $h$ --- breedte en hoogte van de balk [m]
- $E$ --- elasticiteitsmodulus [Pa]

Een buigbalk is veel gevoeliger dan een trekstaaf, maar verdraagt maar kleine krachten. Een mechanische aanslag onder de balk voorkomt overbelasting.

=== Het 5-stappenplan en de tekenregel <sec:loadcell-oefening>

#examenbox[Dit is elk jaar de open vraag op 3 punten (zonder giscorrectie). In januari 2025 ging het vaak fout. Leer dit stappenplan uit het hoofd en oefen alle vier de examenversies in @sec:examen-loadcell.]

Voor elke load-cell-oefening (trekstaaf, rechthoekige balk of ronde as) volg je dezelfde vijf stappen van kracht $F$ tot uitgangsspanning $V_o$:

+ *Van kracht naar mechanische spanning $sigma$.* Bij trek of druk verdeelt de kracht $F$ zich over de doorsnede $A$:
  $ sigma = F / A $
  Bij buiging van een ingeklemde balk bepaalt het buigmoment $M$ met het weerstandsmoment $Z$ (@fig:L13-weerstandsmoment) de spanning aan het oppervlak:
  $ sigma = M / Z quad quad M = F L $
  $L$ is de afstand van de kracht tot de *stroken*, niet de totale lengte.
+ *Van spanning naar rek.* De wet van Hooke geeft
  $ epsilon = sigma / E $
+ *Van rek naar weerstandsverandering.* Volgens de definitie van de gage factor is
  $ (Delta R) / R = "GF" dot epsilon $
+ *Kies de brug.* Tel hoeveel stroken effectief rekken.
+ *Van weerstandsverandering naar spanning.* Een volle brug geeft $V_o = V_"ex" Delta R \/ R$. Een halve brug geeft $V_o = V_"ex" Delta R \/ (2 R)$ en een kwartbrug geeft $V_o approx V_"ex" Delta R \/ (4 R)$.

  Let op bij een trekstaaf: de langse stroken meten $+epsilon$ en de dwarse $-nu epsilon$. De som per tak is dan $1 + nu$, zodat $V_o = V_"ex" (1 + nu) / 2 (Delta R) / R$.

Voor het *teken* van $V_o$ gebruik je per brugtak de spanningsdeler (@fig:L5-tekenregel):
$ V_"knoop" = V_"ex" R_"onder" / (R_"boven" + R_"onder") $
Een actieve strook met $+Delta R$ onderaan verhoogt $V_"knoop"$ ($arrow.t$). Bovenaan vergroot ze alleen de noemer en *daalt* $V_"knoop"$.

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    let wire = 0.9pt + slate
    // voeding boven, massa onder
    circle((0, 4), radius: 0.07, fill: white, stroke: wire)
    content((-0.2, 4), anchor: "east", [$V_"ex"$])
    line((0, 3.93), (0, 3.5), stroke: wire)
    rect((-0.4, 2.5), (0.4, 3.5), stroke: wire)
    content((0, 3), [$R$])
    line((0, 2.5), (0, 1.6), stroke: wire)
    rect((-0.4, 0.6), (0.4, 1.6), fill: schoolOrange.lighten(90%), stroke: 0.9pt + schoolOrange)
    content((-0.6, 1.1), anchor: "east", [$R plus.minus Delta R$])
    line((0, 0.6), (0, 0.2), stroke: wire)
    line((-0.35, 0.2), (0.35, 0.2), stroke: wire)
    line((-0.22, 0.08), (0.22, 0.08), stroke: wire)
    line((-0.09, -0.04), (0.09, -0.04), stroke: wire)
    // middenknoop
    line((0, 2.05), (1.3, 2.05), stroke: 0.9pt + schoolBlue)
    circle((0, 2.05), radius: 0.07, fill: schoolBlue, stroke: none)
    circle((1.37, 2.05), radius: 0.07, fill: white, stroke: 0.9pt + schoolBlue)
    content((1.6, 2.05), anchor: "west", text(fill: schoolBlue)[$V_"knoop"$])
    // tekenregel
    content((1, 1.35), anchor: "west", text(fill: schoolGreen)[$+Delta R arrow.r V_"knoop" arrow.t$])
    content((1, 0.8), anchor: "west", text(fill: schoolRed)[$-Delta R arrow.r V_"knoop" arrow.b$])
  }),
  caption: [Tekenregel voor $V_o = V_+ - V_-$],
  label: <fig:L5-tekenregel>,
)

#waarschuwing[
  *Tel alleen actieve stroken.* Vier stroken zijn niet automatisch een volle brug. Een strook op de neutrale lijn (halverwege de zijkant van een buigbalk) rekt niet en werkt als vaste weerstand.

  *Haal het teken uit de tekening.* Zoek de knoop met het $+$-teken van $V_o$ en reken $V_o = V_+ - V_-$. Bereken elke knoopspanning met de onderste weerstand. De nummering $R_1$ tot $R_4$ verschilt per opgave.

  *Negeer de afleiders.* De totale staaflengte, $nu$ (bij buiging of één langsstrook) en de weerstand $R$ heb je niet nodig.

  *Reken zonder rekenmachine in SI-eenheden.* Zet oppervlakten om: $1 "cm"^2 = 10^(-4) "m"^2$ en $1 "mm"^2 = 10^(-6) "m"^2$. Schrijf alles in machten van $10$ (zoals $200 "GPa" = 2 dot 10^11 "Pa"$), en neem $g = 10 "m/s"^2$ en $pi = 3$ als de opgave dat zegt.
]

=== Load cell met LVDT <sec:force-lvdt>

Een veer zet de kracht $F$ om in een verplaatsing $x = F \/ K_s$, met $K_s$ de veerstijfheid [N/m] (@fig:L13-lvdt-kracht). Een LVDT leest die verplaatsing inductief en contactloos uit (@sec:lvdt-werking). Daardoor is de opnemer goed bestand tegen vuil en trillingen, heeft hij weinig wrijving en slijt hij nauwelijks. De richting volgt uit de fase (@sec:lvdt-fase).

#figure(
  image("assets/L13-lvdt-kracht.png", width: 8.5cm),
  caption: [LVDT-krachtopnemer met schroefvormige veer (*helical flexure*)],
  label: <fig:L13-lvdt-kracht>,
)

=== Dubbele balk en S-balk <sec:force-dubbele-balk>

Een *dubbele buigbalk* is een blok met een uitsparing (@fig:L13-dubbele-balk). Onder een centrale kracht $F$ buigen beide balken S-vormig. De vier strookjes liggen bovenaan, van links naar rechts als 1, 2 (links) en 4, 3 (rechts). De buitenste strookjes (1, 3) en de binnenste (2, 4) krijgen tegengestelde tekens en vormen een volle brug.

Die symmetrie maakt de opnemer ongevoelig voor dwarskrachten en het aangrijpingspunt, zoals in weegcellen. Een *S-balk* vormt twee tegengestelde buigzones of meet schuifspanning, en kan grotere trek- en drukkrachten aan.

#figure(
  image("assets/L13-dubbele-balk.png", width: 13.5cm),
  caption: [Dubbele buigbalk met volle brug],
  label: <fig:L13-dubbele-balk>,
)

=== Balk met halfgeleiderrekstroken <sec:force-halfgeleider>

Op een halfgeleiderbalk (silicium) zijn p-type stroken in een n-type drager gediffundeerd. Door het piëzoresistieve effect hebben ze een veel hogere gage factor dan metaalfoliestroken. Dat geeft al bij kleine vervorming en lasten boven $20 thin 000 "N"$ een groot signaal.

=== Piëzo-elektrische krachtopnemer <sec:force-piezo>

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een piëzo-elektrische krachtopnemer is een *passieve* *ladingsgenerator* (@fig:L13-piezo-kracht). De kristallen staan onder drukvoorspanning omdat ze zelf geen trek verdragen. Een trekkracht verlaagt die voorspanning en wordt zo toch gemeten. De kracht wekt een lading $Q$ op (@sec:piezo-effect).

    Samen met de versterkeringang vormt de sensor een hoogdoorlaatfilter (@sec:piezo-circuit), waardoor constante lading weglekt. Hij meet daarom *alleen dynamische krachten*, geen statische krachten zoals zwaartekracht. Ook een ladingsversterker (@sec:piezo-ladingsversterker) maakt statisch meten onmogelijk.
  ],
  figure(
    image("assets/L13-piezo-kracht.png", width: 88%),
    caption: [Piëzo-elektrische krachtopnemer],
    label: <fig:L13-piezo-kracht>,
  ),
)

#examenbox[Ook een seismische massa, instrumentatieversterker of ladingsversterker maakt statische metingen met een piëzo-sensor niet mogelijk. Een datasheet met zowel een *minimale* als een *maximale* frequentie wijst daarom op een piëzo-sensor. Oefenvraag: zie @sec:ex-mc-kracht.]

=== Force sensitive resistor <sec:fsr>

#grid(
  columns: (1fr, 1.25fr),
  gutter: 1em,
  align: horizon,
  [
    Een *force sensitive resistor* (FSR, niet te verwarren met full scale range) heeft een halfgeleidende polymeerlaag tegenover verweven elektroden (@fig:L13-fsr). Meer kracht $F$ of druk geeft meer contactoppervlak, waardoor de weerstand $R$ sterk *daalt*. De curve is niet lineair en verzadigt bij grote kracht.
  ],
  figure(
    image("assets/L13-fsr.png", width: 98%),
    caption: [FSR-opbouw en weerstandscurve],
    label: <fig:L13-fsr>,
  ),
)

=== Vergelijking <sec:force-vergelijking>

#table(
  columns: (auto, 1fr, auto, 1fr),
  align: (left, left, left, left),
  table.header([*Type*], [*Bereik*], [*Nauwkeurigheid*], [*Opmerking*]),
  [Balk met halfgeleiderrekstroken], [$10 "N"$ tot $20 thin 000 "N"$ en meer], [$1 %$], [temperatuurafhankelijkheid $0.005 %$, nulverschuiving $0.01 %$],
  [LVDT], [$0.1 "N"$ tot $5000 "N"$], [$0.2 %$], [zeer kleine temperatuurafhankelijkheid],
  [Piëzo-elektrisch], [tot $4000 "N"$ trek en $16 thin 000 "N"$ druk], [$1 %$], [max. freq. $10 "kHz"$ tot $300 "kHz"$, cross-axis sensitivity (gevoeligheid voor dwarskrachten) tot $10 %$],
  [FSR], [-], [$10 %$], [goedkoop, groot weerstandsbereik, niet lineair],
)

== Torque transducers <sec:torque>

Een *torque transducer* meet het koppel (moment) om een as met vier rekstroken in een Wheatstonebrug (@sec:brugtypes).

=== Draaiarm met unbonded draden

Vier unbonded draden ($R_1$ tot $R_4$, @sec:unbonded) hangen vrij gespannen tussen het vaste chassis en een draaiarm op de as (@fig:L13-torque-balk). Het koppel verdraait de arm licht, waardoor twee draden langer en twee korter worden en de brug uit evenwicht raakt.

#figure(
  image("assets/L13-torque-balk.png", width: 8.5cm),
  caption: [Torque transducer met unbonded draden],
  label: <fig:L13-torque-balk>,
)

=== Rekstroken onder 45° op een ronde as

Torsie geeft aan het asoppervlak een zuivere schuifspanning, wat overeenkomt met maximale trek en druk onder $45 degree$ met de aslijn. Vier strookjes op beide diagonalen vormen een volle brug (@fig:L13-torque-45).

Een *rosette* combineert twee of drie strookjes onder $45 degree$ op één drager (@fig:L13-rosette) voor hogere nauwkeurigheid en lagere hysteresis. Gecombineerde opnemers meten kracht en koppel tegelijk (tot $plus.minus 20 "kN"$ en $plus.minus 200 "Nm"$).

#grid(
  columns: (1.45fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-torque-45.png", width: 96%),
    caption: [Vier strookjes onder $45 degree$],
    label: <fig:L13-torque-45>,
  ),
  figure(
    image("assets/L13-rosette.png", width: 80%),
    caption: [Rosettes onder $45 degree$],
    label: <fig:L13-rosette>,
  ),
)

Meer oefenvragen over kracht- en torsiesensoren staan in @ch:examenvragen.
