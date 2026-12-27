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
  image("assets/L13-hydraulisch-lvdt.png", width: 85%),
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

Zolang de pulsatie $omega$ van de kracht veel kleiner is dan de eigenpulsatie $omega_n$, volgt de verplaatsing de kracht zonder fout in amplitude of fase. Daarom gebruik je de opnemer alleen in dat gebied. Rond de eigenpulsatie $omega_n$ ontstaat een resonantiepiek die lager wordt bij meer demping. Het volledige bodediagram van dit tweede-ordesysteem staat in @sec:seismisch-model.

== Force transducers <sec:force-transducers>

Een *force transducer* (krachtopnemer) zet een aangelegde kracht om in een mechanische vervorming of lading die elektrisch wordt uitgelezen. De belangrijkste types zijn:
- load cells met rekstroken (trek/druk, buiging, dubbele balk of S-balk)
- inductieve krachtopnemers met een LVDT
- balken met halfgeleiderrekstroken
- piëzo-elektrische opnemers en impedance heads
- force sensitive resistors (FSR)

=== Load cell op trek of druk <sec:loadcell-trek>

Een load cell op trek of druk is een metalen staaf of zuil met vier rekstroken in een volle brug (@fig:L13-loadcell, @sec:brugformule). De strookjes 1 en 3 liggen in de lengterichting en meten de rek $epsilon$. De strookjes 2 en 4 liggen er dwars op. Een staaf die langer wordt, wordt ook smaller, dus meten die dwarse strookjes de dwarsrek $-nu epsilon$ (met de constante van Poisson $nu$, @ch:rekstroken-1). Een zijdelingse verstijving (*side-force stiffener*) rond de zuil vangt zijdelingse krachten op.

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

Vul deze weerstanden in de brugformule van @sec:brugformule in:
$ V_o / V_("ex") = R_3 / (R_2 + R_3) - R_4 / (R_1 + R_4) $
Met $R_1 = R_3 = R + Delta R$ en $R_2 = R_4 = R - nu Delta R$ hebben beide takken dezelfde noemer $2 R + Delta R (1 - nu)$:
$ V_o / V_("ex") = (R + Delta R) / (2 R + Delta R (1 - nu)) - (R - nu Delta R) / (2 R + Delta R (1 - nu)) $
Trek de tellers van elkaar af:
$ V_o / V_("ex") = (Delta R (1 + nu)) / (2 R + Delta R (1 - nu)) $
Omdat $2 R >> Delta R (1 - nu)$, mag de tweede term in de noemer weg:
$ V_o / V_("ex") approx (Delta R) / R dot (1 + nu) / 2 $

De kracht $F$ geeft over de doorsnede $A$ de mechanische spanning $sigma = F \/ A$. De wet van Hooke en de gage factor zetten die om in een weerstandsverandering:
$ epsilon = sigma / E = F / (A E) \ (Delta R) / R = "GF" epsilon = "GF" F / (A E) $
Vul dit in de brugspanning in en deel door $F$. Zo krijg je de gevoeligheid $S$, de uitgangsspanning per newton.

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
  *Gegeven:* een stalen staaf met breedte $b = 1 "cm"$, diepte $h = 1 "cm"$, $E = 200 "GPa"$ en $nu = 0.3$. Vier actieve rekstroken met $"GF" = 2$ staan in een volle brug met $V_("ex") = 10 "V"$. De maximale rek is $epsilon_("max") = 2 "mm/m"$.

  *Gevraagd:* de gevoeligheid $S$, de uitgangsspanning $V_o$ bij $1000 "kg"$ en de maximale last $F_("max")$.

  *Oplossing:*

  De doorsnede is $A = b h$. Twee strookjes meten de langsrek en twee de dwarsrek, dus geldt:
  $ S = V_o / F = ("GF" V_("ex") (1 + nu)) / (2 b h E) $
  $ S = (2 dot 10 dot (1 + 0.3)) / (2 dot 0.01 dot 0.01 dot 200 dot 10^9) = 6.5 dot 10^(-7) "V/N" = 650 "nV/N" $

  De massa $m$ van $1000 "kg"$ geeft met $g approx 10 "m/s"^2$ de kracht en de uitgang:
  $ F = m g quad quad V_o = S F $
  $ F = 1000 dot 10 = 10^4 "N" quad quad V_o = 650 dot 10^(-9) dot 10^4 = 6.5 "mV" $
  Dit signaal ligt boven de ruis, maar je moet het nog versterken.

  De maximale rek begrenst de last. Uit $epsilon = F \/ (A E)$ volgt:
  $ F_("max") = E b h epsilon_("max") $
  $ F_("max") = 200 dot 10^9 dot 0.01 dot 0.01 dot 2 dot 10^(-3) = 40 "kN" $

  *Kerninzicht:* een dikke staaf op trek of druk heeft een lage gevoeligheid, maar kan een grote last dragen.
]

==== Temperatuureffecten op een load cell

Een goed geschakelde brug (of een dummy-strook bij een kwartbrug) compenseert de weerstandsverandering van de strookjes zelf door temperatuurverandering (@sec:temperatuurcompensatie). Bij een load cell spelen vier extra temperatuureffecten mee.

*Gage factor $"GF"$:* verandert met typisch $0.01 %"/K"$. Dat kleine effect corrigeer je zo nodig rekenkundig.

*Elasticiteitsmodulus $E$:* bij staal daalt $E$ met ongeveer $0.02 %"/K"$, waardoor dezelfde kracht bij hogere temperatuur meer rek geeft. Precisieopnemers compenseren dat met twee temperatuurgevoelige weerstanden $R_"mc"$ (*modulus compensation*) in de voedingsdraden (@fig:L13-loadcell). Stijgt de temperatuur $T$, dan stijgt hun weerstand en daalt $V_("ex")$, wat de grotere rek opheft. Je kunt ook rekenkundig corrigeren met de gemeten temperatuur $T$.

*Self-heating:* de excitatiespanning warmt het strookje op, vooral als het meetlichaam warmte slecht geleidt. Het strookje wordt warmer dan het meetlichaam en verandert van weerstand zonder kracht, wat een meetfout geeft.

*Adhesive creep:* bij hoge temperatuur wordt de lijm zacht. Hij draagt de rek dan niet meer volledig over, wat lijkt op een dalende gage factor. Blijf daarom onder de temperatuurgrens van de lijm.

In het schema van @fig:L13-loadcell zitten naast $R_"mc"$ nog drie extra weerstanden voor kalibratie en temperatuurcompensatie:
- $R_"gc"$ in een brugarm compenseert het verloop van het nulpunt (de nulpuntsonbalans bij temperatuurverandering).
- $R_"ss"$ stelt de gevoeligheid van elk exemplaar op dezelfde waarde in.
- $R_"irs"$ stelt de ingangsweerstand van de load cell op een vaste waarde in.

=== Load cell op buiging <sec:loadcell-buiging>

Een load cell op buiging is een ingeklemde balk met rekstroken, belast met een kracht $F$ aan het vrije uiteinde (@fig:L13-balk-4strookjes). Duwt de kracht het uiteinde omlaag, dan wordt de bovenkant langer (*trek*) en de onderkant korter (*druk*). Een uitgerekte strook wordt langer en dunner, waardoor de weerstand $R$ stijgt. Een samengedrukte strook wordt korter en dikker, waardoor de weerstand daalt.

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Tussen boven- en onderkant ligt een laag die haar lengte behoudt, de *neutrale lijn* (neutrale as). De rek $epsilon$ groeit met de afstand tot die lijn en is dus het grootst aan het boven- en onderoppervlak. Een strook op de neutrale lijn rekt niet en werkt als een vaste weerstand.
  ],
  figure(
    image("assets/L13-balk-4strookjes.png", width: 92%),
    caption: [Strookjes 1 en 3 boven (trek), 2 en 4 onder (druk)],
    label: <fig:L13-balk-4strookjes>,
  ),
)

De kracht $F$ veroorzaakt op de plaats van de strookjes het buigmoment $M_b = F L$. Het weerstandsmoment $Z$ van de doorsnede zet dat moment om in de buigspanning $sigma_b$ aan het oppervlak. De wet van Hooke geeft dan de rek $epsilon$ (stappenplan in @sec:loadcell-oefening).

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

Een volle brug met gelijke tekens in overstaande armen geeft maximale nauwkeurigheid. Het signaal is $4$ keer groter dan bij een kwartbrug. In beide takken vallen $+Delta R$ en $-Delta R$ weg, waardoor de noemers exact $2 R$ blijven en de brug exact lineair is. Bij een gelijke temperatuurverandering $Delta T$ schaalt elke weerstand met $1 + alpha Delta T$, met $alpha$ de temperatuurcoëfficiënt [K#super[-1]]. Die factor valt weg in teller en noemer (@sec:temperatuurcompensatie). Plak je alle vier de strookjes bovenaan, dan meten ze hetzelfde teken en valt het signaal weg.

Ook een halve brug met één strook boven en één onder in dezelfde tak heeft beide voordelen. Ze is exact lineair omdat $+Delta R$ en $-Delta R$ wegvallen in de noemer $R_2 + R_3 = 2 R$. Ze is temperatuurgecompenseerd omdat beide strookjes in dezelfde tak zitten, zodat $1 + alpha Delta T$ wegvalt in teller en noemer.

Delen door $F$ geeft de gevoeligheid. Voor een willekeurige doorsnede met weerstandsmoment $Z$ geldt $S_4 = V_("ex") "GF" L \/ (E Z)$ en $S_2 = V_("ex") "GF" L \/ (2 E Z)$.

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

  Let op bij een trekstaaf met twee langse stroken ($+epsilon$) en twee dwarse stroken ($-nu epsilon$). In een gewone volle brug (zoals bij buiging) meten de stroken $+epsilon$ en $-epsilon$. Elke tak levert dan een verschil van $1 + 1 = 2$, gedeeld door $2$ door de twee weerstanden per tak, dus factor $1$. Op een trekstaaf meten de dwarse stroken maar $-nu epsilon$, dus is de som per tak $1 + nu$. De uitgangsspanning wordt dan $V_o = V_"ex" (1 + nu) / 2 (Delta R) / R$.

Om op het examen zeker te zijn van het *teken* van $V_o$, pas je per brugtak de spanningsdelerregel toe (@fig:L5-tekenregel):
$ V_"knoop" = V_"ex" R_"onder" / (R_"boven" + R_"onder") $
Staat een actieve strook met $+Delta R$ in de onderste *arm*, dan stijgt de knoopspanning $V_"knoop"$ ($arrow.t$). Staat de actieve strook bovenaan (met een vaste weerstand onderaan), dan vergroot $+Delta R$ alleen de noemer en *daalt* $V_"knoop"$.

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

  *Reken zonder rekenmachine.* Schrijf alles in machten van $10$, zoals $200 "GPa" = 2 dot 10^11 "Pa"$. Neem $g = 10 "m/s"^2$, en $pi = 3$ als de opgave dat zegt.
]

=== Load cell met LVDT <sec:force-lvdt>

Een veer zet de kracht $F$ om in een verplaatsing $x = F \/ K_s$, met $K_s$ de veerstijfheid [N/m] (@fig:L13-lvdt-kracht). Een LVDT leest die verplaatsing contactloos uit (@sec:lvdt-werking), waardoor er weinig wrijving en slijtage is.

#figure(
  image("assets/L13-lvdt-kracht.png", width: 8.5cm),
  caption: [LVDT-krachtopnemer met schroefvormige veer (*helical flexure*)],
  label: <fig:L13-lvdt-kracht>,
)

De core beweegt met de veer mee en verandert de koppeling tussen de primaire spoel en de twee secundaire spoelen (volledig in @sec:lvdt). Met de primaire stroom $i_p$ zijn de secundaire spanningen:

$ V_(o 1) = M_1 (x) (d i_p) / (d t) quad quad V_(o 2) = M_2 (x) (d i_p) / (d t) $

De secundairen staan *tegengesteld in serie*, dus hun spanningen worden van elkaar afgetrokken:

$ V_o = V_(o 1) - V_(o 2) = (M_1 (x) - M_2 (x)) (d i_p) / (d t) $

met:
- $V_o$ --- uitgangsspanning van de LVDT [V]
- $V_(o 1)$, $V_(o 2)$ --- spanningen van de twee secundaire spoelen [V]
- $M_1 (x)$, $M_2 (x)$ --- mutuele inductantie tussen de primaire en elke secundaire spoel [H]
- $i_p$ --- stroom door de primaire spoel [A]
- $x$ --- verplaatsing van de core [m]

In het midden is $M_1 = M_2$, dus $V_o = 0$. Rond het midden stijgt de amplitude van $V_o$ lineair met $x$, en de fase ($0 degree$ of $180 degree$) zegt aan welke kant de core zit (@sec:lvdt-fase).

=== Dubbele balk en S-balk <sec:force-dubbele-balk>

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *dubbele buigbalk* is een blok met een uitsparing. Onder een centrale belasting $F$ buigen de boven- en onderbalk S-vormig mee (@fig:L13-dubbele-balk). Links en rechts van het aangrijpingspunt wordt de balk aan het ene uiteinde bol en aan het andere hol. De vier strookjes liggen bovenaan, van links naar rechts in de volgorde 1, 2 (links) en 4, 3 (rechts). Door de S-vorm krijgen de buitenste strookjes (1 en 3) en de binnenste (2 en 4) een tegengesteld teken. Zo vormen ze een volle brug.

    Door die symmetrie is de opnemer ongevoelig voor zijdelingse krachten en het precieze aangrijpingspunt. Hij meet zowel trek als druk, zoals in weegcellen.

    Een *S-balk* vormt bij belasting twee tegenovergestelde buigzones, of meet de schuifspanning op het middengedeelte. Daardoor kan hij grotere trek- en drukkrachten aan.
  ],
  figure(
    image("assets/L13-dubbele-balk.png", width: 95%),
    caption: [Dubbele buigbalk met volle brug],
    label: <fig:L13-dubbele-balk>,
  ),
)

=== Balk met halfgeleiderrekstroken <sec:force-halfgeleider>

Op een halfgeleiderbalk (silicium) zijn p-type stroken rechtstreeks in een n-type drager gediffundeerd. Door het piëzoresistieve effect hebben die stroken een veel hogere gage factor dan klassieke metaalfoliestroken. Daardoor levert de opnemer bij kleine vervorming al een groot signaal, ook voor grote lasten tot meer dan $20 thin 000 "N"$.

=== Piëzo-elektrische krachtopnemer <sec:force-piezo>

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een piëzo-elektrische krachtopnemer is een *passieve* sensor en een *ladingsgenerator*. Hij klemt piëzo-elektrische schijven onder voorspanning tussen basis en behuizing (@fig:L13-piezo-kracht). Piëzokristallen kunnen zelf geen trek opnemen, omdat de schijven dan loskomen of breken. Door de voorspanning staan de schijven altijd onder druk. Een trekkracht verlaagt die drukvoorspanning, en zo meet de sensor toch trek. De krachtvariatie $F$ wekt een lading $Q$ op (@sec:piezo-effect).

    Omdat de sensor samen met de versterkeringang een hoogdoorlaatfilter vormt (@sec:piezo-circuit), lekt de lading bij een constante kracht weg. De opnemer meet daarom *alleen veranderende (dynamische) krachten*, geen statische krachten zoals de zwaartekracht. Een ladingsversterker (@sec:piezo-ladingsversterker) verlaagt de ondergrens $f_0$, maar echt statisch meten blijft onmogelijk.
  ],
  figure(
    image("assets/L13-piezo-kracht.png", width: 88%),
    caption: [Piëzo-elektrische krachtopnemer],
    label: <fig:L13-piezo-kracht>,
  ),
)

#examenbox[Valkuil: ook een seismische massa, instrumentatieversterker of ladingsversterker maakt statische metingen met een piëzo-sensor niet mogelijk. Oefenvraag: zie @sec:ex-mc-kracht.]

=== Impedance head <sec:impedance-head>

#grid(
  columns: (1.3fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *impedance head* combineert in één behuizing twee sets piëzo-elektrische schijven met aparte aansluitingen (@fig:L13-impedance-head). De ene meet de kracht $F$ en de andere de versnelling $a$ op hetzelfde punt (typisch $1 "Hz"$ tot $6 "kHz"$). Door de versnelling te integreren vind je de snelheid $v$. Zo bereken je de *mechanische impedantie* $Z = F \/ v$ [N s/m], niet te verwarren met het weerstandsmoment.
  ],
  figure(
    image("assets/L13-impedance-head.png", width: 88%),
    caption: [Impedance head],
    label: <fig:L13-impedance-head>,
  ),
)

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

Torsie geeft aan het asoppervlak een zuivere schuifspanning. Die komt overeen met trek en druk in de twee richtingen onder $45 degree$. Daardoor rekt het asoppervlak het sterkst uit onder $45 degree$ met de aslijn. Onder $45 degree$ in de andere richting wordt het even sterk samengedrukt. Vier strookjes op die twee diagonalen vormen een volle brug waarin alle vier de bijdragen optellen (@fig:L13-torque-45).

Een *rosette* zet twee of drie strookjes onder $45 degree$ samen op één drager (@fig:L13-rosette), wat de nauwkeurigheid verhoogt en de hysteresis verlaagt. Gecombineerde opnemers meten kracht en koppel tegelijk (tot $plus.minus 20 "kN"$ en $plus.minus 200 "Nm"$).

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
