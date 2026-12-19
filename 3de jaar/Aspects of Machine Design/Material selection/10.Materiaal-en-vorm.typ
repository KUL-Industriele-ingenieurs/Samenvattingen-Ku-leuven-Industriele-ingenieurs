#import "../../../school-template.typ": *

#let uitw(v) = text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar #v)]

= Selectie van materiaal en vorm <ch:vorm>

== Wanneer telt de vorm? <sec:belastingswijze>

#figure(
  image("assets/S10-belastingswijze.png", width: 85%),
  caption: [Belastingswijzen: bij trek telt alleen de oppervlakte $A$, bij buiging, torsie en knik ook de vorm.],
) <fig:belastingswijze>

- *Trek:* $sigma = F\/A$, dus alleen $A$ telt en de vorm niet.
- *Buiging, torsie, knik:* materiaal ver van de neutrale lijn geeft een grotere $I$ of $K$ bij dezelfde $A$, dus bij dezelfde massa.

== Shape factors <sec:shape-factors>

Een shape factor $phi$ vergelijkt een doorsnede met een *volle vierkante doorsnede met dezelfde oppervlakte $A$* (en hetzelfde materiaal). Die referentie heeft $phi = 1$.

#table(
  columns: 4,
  align: (left, center, center, left),
  [], [*Elastisch (stijfheid)*], [*Failure (sterkte)*], [*Eigenschap*],
  [Buiging], [$phi_B^e = (12 I)/A^2$], [$phi_B^f = (6 Z)/A^(3\/2)$], [$I$ = traagheidsmoment [m⁴], $Z = I\/y_m$ [m³]],
  [Torsie], [$phi_T^e = (7.14 K)/A^2$], [$phi_T^f = (4.8 Q)/A^(3\/2)$], [$K$ = torsieconstante [m⁴], $Q = T\/tau$ [m³]],
)
met: $y_m$ = afstand van de neutrale lijn tot de buitenste vezel [m], $T$ = torsiemoment [Nm], $tau$ = maximale schuifspanning [Pa]

De constanten volgen uit de referentie: voor het volle vierkant $b_0^2 = A$ is $I_0 = A^2\/12$, $Z_0 = A^(3\/2)\/6$, $K_0 = 0.14 A^2$ en $Q_0 = A^(3\/2)\/4.8$. $I$, $Z$, $K$ en $Q$ van elke doorsnede staan in het formularium.

#voorbeeld(title: "Slidevoorbeelden")[
  - *Dunne buis* $r = 10$, $t = 1$: $I = pi r^3 t$, $A = 2 pi r t$, dus $phi_B^e = (3 r)/(pi t) = 9.55$ tegenover het vierkant.
  - *Koker* $100 times 100 times 5$: $A = 2000 "mm"^2$, $Z = 66 thin 667 "mm"^3$, dus $phi_B^f = 4.47$ tegenover het vierkant.
]

Op de $I$-$A$ chart volgt uit $I = phi A^2\/12$:
$ log I = 2 log A + log(phi\/12) $
Een lijn met $phi$ = constant heeft dus *helling 2*. Hoe hoger de lijn, hoe efficiënter de vorm.

#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    // log-log: x = log10 A in [-4, -1] (2 cm per decade), y = log10 I in [-9.5, -2] (0.8 cm per decade)
    let X(a) = (a + 4) * 2
    let Y(i) = (i + 9.5) * 0.8
    // lijn phi = constant: log I = 2 log A + log(phi/12)
    let L(a, f) = 2 * a + calc.log(f / 12, base: 10)
    line((0, 0), (X(-0.9), 0), mark: (end: ">"))
    line((0, 0), (0, Y(-1.6)), mark: (end: ">"))
    for a in (-4, -3, -2, -1) {
      line((X(a), 0), (X(a), -0.08))
      content((X(a), -0.15), text(size: 8pt)[$10^(#a)$], anchor: "north")
    }
    for i in (-9, -7, -5, -3) {
      line((0, Y(i)), (-0.08, Y(i)))
      content((-0.15, Y(i)), text(size: 8pt)[$10^(#i)$], anchor: "east")
    }
    content((X(-0.9), -0.55), text(size: 9pt)[$A$ [m²]], anchor: "north-east")
    content((0.1, Y(-1.6)), text(size: 9pt)[$I$ [m⁴]], anchor: "south-west")
    for (f, col) in ((1, black), (10, schoolBlue), (100, gray)) {
      line((X(-4), Y(L(-4, f))), (X(-1.5), Y(L(-1.5, f))), stroke: (paint: col, thickness: 1pt))
      content((X(-1.5) + 0.1, Y(L(-1.5, f))), text(fill: col, size: 9pt)[$phi_B^e = #f$], anchor: "west")
    }
    // vierkant op phi = 1, pijlen naar phi = 10
    let S = (X(-2.5), Y(L(-2.5, 1)))
    line(S, (X(-2.5), Y(L(-2.5, 10))), stroke: (paint: schoolRed, thickness: 1.2pt), mark: (end: ">"))
    line(S, (X(-3), Y(L(-2.5, 1))), stroke: (paint: schoolPurple, thickness: 1.2pt), mark: (end: ">"))
    circle(S, radius: 0.07, fill: black, stroke: none)
    content((S.at(0) + 0.15, S.at(1) - 0.1), text(size: 9pt)[square], anchor: "north-west")
  }),
  caption: [$I$-$A$ chart met lijnen $phi_B^e$ = constant.],
)

== Grenzen aan de vorm <sec:shape-limits>

Een wand die te dun wordt, knikt lokaal of plooit voordat het materiaal bezwijkt. Daardoor heeft elk materiaal een maximale shape factor:
$ phi_(B,"max")^e approx 2.3 (E/sigma_f)^(1\/2) quad quad phi_(B,"max")^f approx sqrt(phi_(B,"max")^e) $

#table(
  columns: 5,
  [*Materiaal*], [$phi_(B,"max")^e$], [$phi_(T,"max")^e$], [$phi_(B,"max")^f$], [$phi_(T,"max")^f$],
  [Structural steels], [65], [25], [13], [7],
  [6061 aluminium], [44], [31], [10], [8],
  [GFRP en CFRP], [39], [26], [9], [7],
  [Polymers], [12], [8], [5], [4],
  [Woods], [5], [1], [3], [1],
  [Elastomers], [< 6], [3], [–], [–],
)

Ribben, webs en verstevigers laten je verder gaan dan die grens.

== Material indices met shape <sec:indices-vorm>

Je volgt dezelfde vier stappen als in @ch:basis. Het enige verschil is dat je $I$, $Z$, $K$ of $Q$ via $phi$ schrijft in functie van $A$.

#oefening(title: "Afleiding: lichte, stijve balk in buiging")[
  - *Objective:* minimale massa
  - *Constraint:* buigstijfheid $S$, lengte $L$ gegeven
  - *Free:* $A$, vorm en materiaal

  $ "OF:" quad m = A L rho $
  $
    "CF:" quad S = (C_1 E I)/L^3 = (C_1 E phi_B^e A^2)/(12 L^3) quad arrow.l.r.double quad A = ((12 S L^3)/(C_1 phi_B^e E))^(1\/2) quad #uitw($A$)
  $
  $
    => quad m = underbrace(((12 S)/C_1)^(1\/2) L^(5\/2), "extensief") dot underbrace(rho/(phi_B^e E)^(1\/2), "intensief" = M)
  $
]

De andere drie volgen op dezelfde manier. Allemaal maximaliseren:

#table(
  columns: 3,
  [*Belasting*], [*Stijfheid*], [*Sterkte*],
  [Buiging], [$M^* = (phi_B^e E)^(1\/2)\/rho$], [$M^* = (phi_B^f sigma_f)^(2\/3)\/rho$],
  [Torsie], [$M^* = (phi_T^e G)^(1\/2)\/rho$], [$M^* = (phi_T^f tau_f)^(2\/3)\/rho$],
)

Bij torsie is de massa $m = (7.14 S_T^* \/ L)^(1\/2) L^(3\/2) [rho\/(phi_T^e G)^(1\/2)]$, met $S_T = K G\/L$.

== Shaped material op de Ashby chart <sec:shaped-material>

#wrap-figure(
  image("assets/S10-Al-shape-shift.png", width: 9cm),
  caption: [Al met $phi = 1$ en met $phi = 44$: zelfde materiaal, andere shape factor.],
)[
  Je kan een vormgegeven materiaal behandelen als een *nieuw materiaal* met
  $ E^* = E/phi quad quad rho^* = rho/phi $
  Want dan geldt:
  $ (E^*)^(1\/2)/rho^* = (phi E)^(1\/2)/rho $
  Het materiaal schuift dus over een lijn van helling 1 naar linksonder, met een factor $phi$, en komt boven meer guidelines te liggen.
]

#waarschuwing[
  - Het lijkt alsof het materiaal een lagere densiteit en een lagere $E$ krijgt, maar dat is niet echt. $E^*$ en $rho^*$ dienen alleen voor de ranking.
  - De ranking kan omdraaien. Hout scoort zonder vorm als beste en mét vorm als slechtste, omdat hout maar een kleine $phi_"max"$ haalt.
]

#oefening(title: "Vleugels voor een vliegtuig op spierkracht")[
  - *Objective:* minimale massa
  - *Constraints:* stijfheid en lengte gegeven
  - *Free:* materiaal, vorm en schaal van de doorsnede

  Index: $M^* = (phi_B^e E)^(1\/2)\/rho$.

  #table(
    columns: 6,
    [*Materiaal*], [$E$ [GPa]], [$rho$ [kg/m³]], [$E^(1\/2)\/rho$], [$phi_B^e$], [$(phi_B^e E)^(1\/2)\/rho$],
    [Balsa], [4.8], [210], [*10*], [2], [14],
    [Spruce], [10.3], [450], [8], [2], [11],
    [Steel], [205], [7850], [1.8], [25], [9],
    [Al 7075 T6], [70], [2700], [3], [25], [15],
    [CFRP], [115], [1650], [7], [10], [*22*],
  )
  Zonder vorm wint balsa, met vorm wint CFRP.
]

== Four-quadrant chart <sec:vier-kwadranten>

#figure(
  image("assets/S10-vier-kwadranten.png", width: 60%),
  caption: [Four-quadrant chart: van materiaal ($E$, $rho$) via vereiste stijfheid $E I$ en shape factor naar massa per lengte $rho A$.],
) <fig:vier-kwadranten>

Je leest het diagram in een rondje:
+ *Linksboven* ($E$-$rho$): kies het materiaal.
+ *Rechtsboven* ($E$-$I$): ga horizontaal tot de lijn van de vereiste $E I$ en lees $I$.
+ *Rechtsonder* ($A$-$I$): ga verticaal naar de lijn van de shape factor $phi$ en lees $A$.
+ *Linksonder* ($A$-$rho$): ga horizontaal tot de verticaal van $rho$ en lees de massa per lengte $m\/L = rho A$.

Voor sterkte gebruik je hetzelfde diagram met $sigma_f$, $Z sigma_f$ en $phi_B^f$. Bij de slidevoorbeelden:
- *Stijfheid* $E I = 10^6 thin "Nm"^2$: rolled steel $phi = 10$, extruded Al $phi = 10$, wood $phi = 2$.
- *Sterkte* $Z sigma_f = 10^4 thin "Nm"$: GFRP ($phi_B^f = 5$) $approx 2 thin "kg/m"$ is het lichtst, HS steel ($phi_B^f = 15$) $approx 2.4 thin "kg/m"$, Al 6061 ($phi_B^f = 10$) $approx 2.8 thin "kg/m"$.

== Oefeningen <sec:oef-vorm>

#oefening(title: "E10.1 en E10.2: koker of buis bij dezelfde oppervlakte")[
  Koker $h = b = 100 thin "mm"$, $t = 3 thin "mm"$ tegenover een buis $r = 50 thin "mm"$ met dezelfde $A$.

  $ "Koker:" quad A = 2 t (h + b) = 1200 thin "mm"^2 quad quad I = 1/6 h^3 t (1 + (3 b)/h) = 2.00 dot 10^6 thin "mm"^4 $
  $
    "Buis:" quad A = 2 pi r t = 1200 thin "mm"^2 quad arrow.l.r.double quad t = 3.82 thin "mm" quad #uitw($t$) quad quad I = pi r^3 t = 1.50 dot 10^6 thin "mm"^4
  $

  #table(
    columns: 5,
    [], [$I$ [mm⁴]], [$phi_B^e = 12 I\/A^2$], [$Z$ [mm³]], [$phi_B^f = 6 Z\/A^(3\/2)$],
    [Koker], [$2.00 dot 10^6$], [16.7], [$I\/(h\/2) = 40 thin 000$], [5.77],
    [Buis], [$1.50 dot 10^6$], [12.5], [$pi r^2 t approx 30 thin 000$], [4.33],
  )
  De koker is 1.33 keer stijver en sterker bij dezelfde massa.
]

#oefening(title: "E10.11: goedkope as op torsie")[
  - *Objective:* minimale kost $C$
  - *Constraint:* torsiemoment $T^*$ zonder bezwijken, $L$ gegeven
  - *Free:* $A$, vorm en materiaal

  $ "OF:" quad C = A L C_m rho $
  $
    "CF:" quad T^* = Q tau_f = (phi_T^f A^(3\/2))/4.8 tau_f quad arrow.l.r.double quad A = ((4.8 T^*)/(phi_T^f tau_f))^(2\/3) quad #uitw($A$)
  $
  $
    => quad C = underbrace((4.8 T^*)^(2\/3) L, "extensief") dot underbrace((C_m rho)/(phi_T^f tau_f)^(2\/3), "intensief" = M)
  $
  met: $C_m$ = kost per kg [€/kg], $tau_f approx sigma_f\/2$
]

#oefening(title: "E10.12: statief dat niet mag knikken")[
  - *Objective:* minimale massa
  - *Constraint:* draagt $F = 100 dot 9.81 = 981 thin "N"$ zonder te knikken, hoogte $h$ gegeven
  - *Free:* $A$, vorm en materiaal

  $ "OF:" quad m = A h rho $
  $
    "CF:" quad F = (n pi^2 E I)/h^2 = (n pi^2 E phi_B^e A^2)/(12 h^2) quad arrow.l.r.double quad A = ((12 F)/(n pi^2))^(1\/2) h/(phi_B^e E)^(1\/2) quad #uitw($A$)
  $
  $
    => quad m = underbrace(((12 F)/(n pi^2))^(1\/2) h^2, "extensief") dot underbrace(rho/(phi_B^e E)^(1\/2), "intensief" = M)
  $
  Knik is een stijfheidsprobleem, dus je krijgt dezelfde index als bij de stijve balk.
]

#oefening(title: "E10.16: stijve balk, staal of CFRP")[
  Vereiste stijfheid $E I = 10^5 thin "Nm"^2$. Staal met $phi_B^e = 20$, CFRP met $phi_B^e = 10$.

  $ I = (E I)/E quad quad A = ((12 I)/phi_B^e)^(1\/2) quad #uitw($A$) quad quad m/L = rho A $

  #grid(
    columns: (1fr, 1fr),
    gutter: 10pt,
    align: horizon,
    image("assets/S10-E10-16-stijfheid.png", width: 100%),
    table(
      columns: 4,
      [], [$I$ [m⁴]], [$A$ [m²]], [$m\/L$ [kg/m]],
      [Staal], [$4.76 dot 10^(-7)$], [$5.35 dot 10^(-4)$], [4.22],
      [CFRP], [$1.43 dot 10^(-6)$], [$1.31 dot 10^(-3)$], [*2.09*],
    ),
  )
  CFRP is ongeveer 2 keer lichter, ook al heeft staal de grotere shape factor.
]

#oefening(title: "E10.18 en E10.19: sterke balk, Al of Ti")[
  Vereist faalmoment $Z sigma_f = 10^4 thin "Nm"$. Al 6061 met $phi_B^f = 3$, Ti met $phi_B^f = 10$.

  $ Z = (Z sigma_f)/sigma_f quad quad A = ((6 Z)/phi_B^f)^(2\/3) quad #uitw($A$) quad quad m/L = rho A $

  #table(
    columns: 4,
    [], [$Z$ [m³]], [$A$ [m²]], [$m\/L$ [kg/m]],
    [Al 6061], [$5.00 dot 10^(-5)$], [$2.15 dot 10^(-3)$], [5.82],
    [Ti], [$2.08 dot 10^(-5)$], [$5.39 dot 10^(-4)$], [*2.38*],
  )
  Ti is ongeveer 2.4 keer lichter. E10.19 controleert dat met de index $M^* = (phi_B^f sigma_f)^(2\/3)\/rho$: de verhouding van de indices geeft dezelfde massaverhouding.
]

#oefening(title: "Table legs met shape factor")[
  GFRP-buis met $phi_"max" = 10$ ($r\/t = 10.5$), $L = 1 thin "m"$, $F = 500 thin "N"$, dus $E I >= 203 thin "Nm"^2$ tegen knik.

  #let W = 13cm
  #let px(v) = v / 1108 * W
  #let lbl(x, y, body) = place(top + left, dx: px(x), dy: px(y), box(
    fill: white.transparentize(10%),
    inset: 2pt,
    radius: 2pt,
    stroke: 0.5pt + schoolRed,
    text(size: 7.5pt, fill: schoolRed, weight: "bold", body),
  ))
  #figure(
    box(width: W)[
      #image("assets/S10-table-legs.png", width: W)
      #lbl(295, 250)[① GFRP: $E$ en $rho$ aflezen]
      #lbl(705, 245)[② $E I >= 203 "Nm"^2$ geeft $I$]
      #lbl(640, 760)[③ $phi_B^e$-lijn geeft $A$]
      #lbl(55, 790)[④ $phi_B^e = 1$: referentie (massief) \ #h(9pt) $phi_B^e = 10$: kleinere $A$, minder massa]
    ],
    caption: [Hetzelfde materiaal met een hogere shape factor: bij dezelfde $I$ is $A$ kleiner, dus $m\/L = rho A$ ook.],
  )
]

#examenbox[Je moet de vier indices met shape factor kunnen afleiden, en tonen hoe het materiaal grafisch ($E^* = E\/phi$, $rho^* = rho\/phi$) én numeriek opschuift.]
