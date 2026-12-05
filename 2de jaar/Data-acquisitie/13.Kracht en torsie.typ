#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/13.force.pdf | Samenvatting DAQ p.28-29, p.49-54 | examenvragen 2016, 2017, 23-24, 25-26 | oefenvraag E21

= Kracht- en torsiesensoren <ch:kracht>

== Hoe meet je kracht? <sec:kracht-principes>

Een kracht $F$ meet je niet rechtstreeks, maar door ze om te zetten in een grootheid die je wel elektrisch kunt uitlezen. Meestal laat je de kracht een elastisch element vervormen, omdat je die vervorming makkelijk omzet in een spanning $V$.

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
  caption: [Kracht via druk (hydraulische en pneumatische load cell) en kracht via een veer met LVDT (slide 3)],
  label: <fig:L13-hydraulisch-lvdt>,
)

Een elastische krachtopnemer gedraagt zich als een massa-veer-demping-systeem. De kracht $F$ verplaatst de massa $M$ over een afstand $x$, en een rekstrook of LVDT (Linear Variable Differential Transformer) leest $x$ uit. Omdat de massa traag is en de demping $B$ energie opneemt, hangt de verhouding tussen $x$ en $F$ af van de frequentie.

#grid(
  columns: (1fr, 1.35fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-elastisch.png", width: 92%),
    caption: [Elastische krachtopnemer: massa $M$, veer $K_s$, demping $B$ en verplaatsingsopnemer (slide 4)],
    label: <fig:L13-elastisch>,
  ),
  [
    #frm(
      "Overdracht kracht naar verplaatsing",
      $(x(j omega)) / (F(j omega)) = K / ((j omega / omega_n)^2 + 2 zeta (j omega) / omega_n + 1)$,
      [Tweede-ordesysteem: de verplaatsing volgt de kracht tot ver onder $omega_n$.],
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

Rond de eigenpulsatie $omega_n$ ontstaat een resonantiepiek die lager wordt bij meer demping. Het volledige bodediagram van dit tweede-ordesysteem staat in @sec:seismisch-model.

== Force transducers <sec:force-transducers>

=== Load cell op trek of druk <sec:loadcell-trek>

Een load cell op trek of druk is een metalen staaf of zuil met vier rekstroken in een volle brug (@sec:brugformule). De strookjes 1 en 3 liggen in de lengterichting en meten de rek $epsilon$. De strookjes 2 en 4 liggen er dwars op. Een staaf die langer wordt, wordt ook smaller, dus meten die de dwarsrek $-nu epsilon$. Een verstijving rond de zuil vangt zijdelingse krachten op.

#grid(
  columns: (1fr, 1.2fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-loadcell.png", width: 80%),
    caption: [Load cell met rekstroken 1 tot 4 en de brug met compensatieweerstanden (slide 5)],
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
Beide takken hebben dezelfde noemer $2 R + Delta R (1 - nu)$:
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

Een goed geschakelde brug (of een dummy-strook bij een kwartbrug) compenseert de weerstandsverandering van de strookjes zelf (@sec:temperatuurcompensatie). Bij een load cell spelen daarnaast vier extra temperatuureffecten mee.

- *Gage factor $"GF"$:* verandert met typisch $0.01 %"/K"$. Dat effect is klein en corrigeer je zo nodig rekenkundig.
- *Elasticiteitsmodulus $E$:* bij staal daalt $E$ met ongeveer $0.02 %"/K"$, waardoor dezelfde kracht bij hogere temperatuur meer rek geeft. Precisieopnemers compenseren dat met extra temperatuurgevoelige weerstanden in de brug (@fig:L13-loadcell: één in een brugarm voor de onbalans, twee in de voedingsdraden voor $E$) of rekenkundig via $epsilon_("corr") = f(epsilon_("meas"), T)$.
- *Self-heating:* de excitatiespanning warmt het strookje op tegenover het meetlichaam, vooral als het meetlichaam warmte slecht geleidt.
- *Adhesive creep:* bij hoge temperatuur wordt de lijm zacht, zodat ze de rek niet meer volledig overdraagt. Dat gedraagt zich als een dalende gage factor, dus blijf onder de temperatuurgrens van de lijm.

=== Load cell op buiging <sec:loadcell-buiging>

Een load cell op buiging is een ingeklemde balk met rekstroken, belast met een kracht $F$ aan het vrije uiteinde. Duwt de kracht het uiteinde omlaag, dan wordt de bovenkant langer (*trek*) en de onderkant korter (*druk*). Een uitgerekte strook wordt smaller, waardoor haar weerstand $R$ stijgt. Een samengedrukte strook wordt dikker, waardoor haar weerstand daalt.

Tussen boven- en onderkant ligt een laag die haar lengte behoudt, de *neutrale lijn* (neutrale as). De rek $epsilon$ groeit met de afstand tot die lijn en is dus het grootst aan het boven- en onderoppervlak. Een strook op de neutrale lijn rekt niet en werkt als een vaste weerstand.

#grid(
  columns: (1fr, 1.35fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-balk-4strookjes.png", width: 95%),
    caption: [Ingeklemde balk met strookjes 1 en 3 bovenaan (trek), 2 en 4 onderaan (druk) (slide 17)],
    label: <fig:L13-balk-4strookjes>,
  ),
  figure(
    fig-canvas(length: 0.72cm, {
      import cetz.draw: *
      // 1: Rechthoek
      rect((0.3, 0.5), (1.7, 2.3), fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
      content((1.0, 0.15), text(size: 7.5pt)[$b$])
      content((0.0, 1.4), text(size: 7.5pt)[$h$])
      content((1.0, 2.75), text(size: 7.5pt, weight: "bold")[Rechthoek])

      // 2: Holle rechthoek
      rect((2.5, 0.5), (3.9, 2.3), fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
      rect((2.82, 0.85), (3.58, 1.95), fill: white, stroke: 0.8pt + schoolBlue)
      content((3.2, 0.15), text(size: 7.5pt)[$b$])
      content((3.2, 1.4), text(size: 7pt)[$h_1$])
      content((4.25, 1.4), text(size: 7.5pt)[$h_2$])
      content((3.2, 2.75), text(size: 7.5pt, weight: "bold")[Hol])

      // 3: Ronde as
      circle((5.85, 1.4), radius: 0.85, fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
      line((5.0, 1.4), (6.7, 1.4), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
      content((5.85, 1.65), text(size: 7.5pt)[$d$])
      content((5.85, 2.75), text(size: 7.5pt, weight: "bold")[Ronde as])

      // 4: Buis
      circle((8.25, 1.4), radius: 0.85, fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
      circle((8.25, 1.4), radius: 0.52, fill: white, stroke: 0.8pt + schoolBlue)
      content((8.25, 1.4), text(size: 7pt)[$d_1$])
      content((9.45, 1.4), text(size: 7.5pt)[$d_2$])
      content((8.25, 2.75), text(size: 7.5pt, weight: "bold")[Buis])
    }),
    caption: [Vier doorsneden voor het weerstandsmoment $Z$ (slide 20)],
    label: <fig:L13-weerstandsmoment>,
  ),
)

De kracht $F$ veroorzaakt op de plaats van de strookjes het buigmoment $M_b = F L$. Het weerstandsmoment $Z$ van de doorsnede zet dat moment om in de buigspanning $sigma_b$ aan het oppervlak, en de wet van Hooke geeft de rek $epsilon$ (stappenplan in @sec:loadcell-oefening).

$ M_b = F L quad quad sigma_b = M_b / Z = (F L) / Z quad quad epsilon = sigma_b / E = (F L) / (E Z) $

met:
- $M_b$ --- buigmoment op de plaats van de strookjes [N m]
- $L$ --- afstand van de kracht tot de strookjes (niet de totale balklengte) [m]
- $Z$ --- weerstandsmoment van de doorsnede [m#super[3]]
- $sigma_b$ --- buigspanning aan het oppervlak [Pa]
- $E$ --- elasticiteitsmodulus [Pa]

#table(
  columns: (auto, auto),
  align: (left, left),
  table.header([*Doorsnede*], [*Weerstandsmoment $Z$*]),
  [rechthoek, breedte $b$ en hoogte $h$], [$b h^2 \/ 6$],
  [holle rechthoek, binnenhoogte $h_1$ en buitenhoogte $h_2$], [$b (h_2^3 - h_1^3) \/ (6 h_2)$],
  [ronde as, diameter $d$], [$pi d^3 \/ 32$],
  [buis, binnendiameter $d_1$ en buitendiameter $d_2$], [$pi (d_2^4 - d_1^4) \/ (32 d_2)$],
)

Voor een rechthoekige balk met $Z = b h^2 \/ 6$ geldt $epsilon = 6 F L \/ (E b h^2)$ en $(Delta R) \/ R = "GF" dot epsilon$. Met strookjes 1 en 3 bovenaan ($+epsilon$) en 2 en 4 onderaan ($-epsilon$) vormen vier actieve strookjes een volle brug ($V_o = V_"ex" Delta R \/ R$) en twee actieve strookjes in één tak een halve brug ($V_o = V_"ex" Delta R \/ (2 R)$). Delen door $F$ geeft de gevoeligheid.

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

=== Load cell met LVDT <sec:force-lvdt>

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een veer zet de kracht $F$ om in een verplaatsing $x = F \/ K_s$, met $K_s$ de veerstijfheid [N/m]. Een LVDT leest die verplaatsing contactloos uit (@sec:lvdt-werking), waardoor er weinig wrijving en slijtage is.
  ],
  figure(
    image("assets/L13-lvdt-kracht.png", width: 92%),
    caption: [Krachtopnemer met LVDT en schroefvormige veer (helical flexure) (slide 29)],
    label: <fig:L13-lvdt-kracht>,
  ),
)

=== Dubbele balk en S-balk <sec:force-dubbele-balk>

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *dubbele buigbalk* draagt twee strookjes links (1 en 2) en twee rechts (3 en 4) in een volle brug. Ze meet krachten in beide richtingen (trek en druk), zoals in weegcellen. Een *S-balk* werkt ook op buiging en draagt hogere lasten.

    Op een halfgeleiderbalk zijn p-type stroken in een n-type drager gediffundeerd. Door de hoge gage factor geeft die opnemer een groot signaal.
  ],
  figure(
    image("assets/L13-dubbele-balk.png", width: 95%),
    caption: [Weegcel met dubbele buigbalk en volle brug (slide 25)],
    label: <fig:L13-dubbele-balk>,
  ),
)

=== Piëzo-elektrische krachtopnemer <sec:force-piezo>

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een piëzo-elektrische krachtopnemer klemt piëzo-elektrische schijven onder een instelbare voorspanning tussen basis en behuizing. De kracht $F$ wekt een lading $Q$ op (@sec:piezo-effect).

    Omdat de sensor samen met de versterkeringang een hoogdoorlaatfilter vormt (@sec:piezo-circuit), lekt de lading bij een constante kracht weg. De opnemer meet daarom *alleen veranderende (dynamische) krachten*, tot $4000 "N"$ trek en $16 thin 000 "N"$ druk ($1 %$ nauwkeurigheid, $10$ tot $300 "kHz"$). Een nadeel is de grote gevoeligheid voor dwarskrachten (*cross-axis sensitivity*, tot $10 %$).
  ],
  figure(
    image("assets/L13-piezo-kracht.png", width: 88%),
    caption: [Piëzo-elektrische krachtopnemer met schijven en voorspanningsschroef (slide 31)],
    label: <fig:L13-piezo-kracht>,
  ),
)

#examenvraag("23-24 vraag 3, 25-26 vraag 16, voorbeeldexamen 2024", [Een piëzo-elektrische krachtsensor ...],
  opties: (
    [kan enkel een kracht opmeten via het Coriolis-effect],
    [kan enkel dynamische krachten opmeten, dus geen statische zoals de zwaartekracht],
    [heeft een seismische massa nodig om een statische kracht te meten],
    [kan alle inwerkende krachten meten behalve de zwaartekracht],
  ),
  juist: "B",
)[De ingangsweerstand $R$ en totale capaciteit $C_T$ vormen een hoogdoorlaatfilter, waardoor de lading $Q$ onder de afsnijfrequentie weglekt (@sec:piezo-circuit).
  - *A* is fout, want Coriolis hoort bij de gyroscope.
  - *C* is fout, want een massa $M$ houdt het weglekken van de lading $Q$ niet tegen.
  - *D* is fout, want elke constante kracht $F$ verdwijnt uit het signaal, niet alleen de zwaartekracht.]

=== Impedance head <sec:impedance-head>

#grid(
  columns: (1.3fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *impedance head* combineert in één behuizing twee piëzo-elektrische schijven met aparte aansluitingen. De ene meet de kracht $F$ en de andere de versnelling $a$ op hetzelfde punt (typisch $1 "Hz"$ tot $6 "kHz"$). Door de versnelling te integreren vind je de snelheid $v$, en daarmee de *mechanische impedantie* $Z = F \/ v$ [N s/m] (niet te verwarren met het weerstandsmoment).
  ],
  figure(
    image("assets/L13-impedance-head.png", width: 88%),
    caption: [Impedance head met aparte piëzoschijven voor versnelling en kracht (slide 33)],
    label: <fig:L13-impedance-head>,
  ),
)

=== Force sensitive resistor <sec:fsr>

#grid(
  columns: (1fr, 1.25fr),
  gutter: 1em,
  align: horizon,
  [
    Een *force sensitive resistor* (FSR, niet te verwarren met full scale range) heeft een halfgeleidende polymeerlaag tegenover verweven elektroden. Meer kracht $F$ geeft meer contactoppervlak, waardoor de weerstand $R$ sterk *daalt*. De FSR is goedkoop en heeft een groot weerstandsbereik, maar het verband is niet lineair, verzadigt bij grote kracht en heeft een lage nauwkeurigheid ($10 %$).
  ],
  figure(
    image("assets/L13-fsr.png", width: 98%),
    caption: [FSR: opbouw en weerstand in functie van de kracht met verzadiging (slide 35)],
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
  [Piëzo-elektrisch], [tot $16 thin 000 "N"$ druk], [$1 %$], [$10$ tot $300 "kHz"$, cross-axis sensitivity tot $10 %$],
  [FSR], [-], [$10 %$], [goedkoop, groot weerstandsbereik, niet lineair],
)

== Torque transducers <sec:torque>

Een *torque transducer* meet het koppel (moment) om een as met vier rekstroken in een Wheatstonebrug (@sec:brugtypes).

=== Draaiarm met unbonded draden

Vier unbonded draden ($R_1$ tot $R_4$, @sec:unbonded) hangen vrij gespannen tussen het vaste chassis en een draaiarm op de as. Het koppel verdraait de arm licht, waardoor twee draden langer en twee korter worden en de brug uit evenwicht raakt.

#figure(
  image("assets/L13-torque-balk.png", width: 8.5cm),
  caption: [Torque transducer met draaiarm, as en unbonded draden $R_1$ tot $R_4$ (slide 37)],
  label: <fig:L13-torque-balk>,
)

=== Rekstroken onder 45° op een ronde as

Torsie rekt het asoppervlak het sterkst uit onder $45 degree$ met de aslijn en drukt het onder $45 degree$ in de andere richting even sterk samen. Vier strookjes op die twee diagonalen vormen een volle brug waarin alle vier de bijdragen optellen. Een *rosette* zet twee of drie strookjes onder $45 degree$ samen op één drager, wat de nauwkeurigheid verhoogt en de hysteresis verlaagt. Gecombineerde opnemers meten kracht en koppel tegelijk (tot $plus.minus 20 "kN"$ en $plus.minus 200 "Nm"$).

#grid(
  columns: (1.45fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-torque-45.png", width: 96%),
    caption: [Vier strookjes onder $45 degree$ op een as in een volle brug (slide 38)],
    label: <fig:L13-torque-45>,
  ),
  figure(
    image("assets/L13-rosette.png", width: 80%),
    caption: [Rosettes onder $45 degree$ met drie en twee elementen (slide 39)],
    label: <fig:L13-rosette>,
  ),
)

Meer oefenvragen over kracht- en torsiesensoren staan in @ch:examenvragen.
