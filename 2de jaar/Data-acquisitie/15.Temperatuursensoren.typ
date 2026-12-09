#import "../../school-template.typ": *

// BRON: Slides/15.temperature.pdf | examenvragen 2016, 2017, 2019, 23-24, 25-26 | oefenvragen E14-E16

= Temperatuursensoren <ch:temperatuur>

Temperatuur is een van de meest gemeten grootheden in de industrie en de meetwereld. Omdat één enkel sensortype nooit tegelijk het hoogste bereik, de beste lineariteit en de snelste respons biedt, kies je het principe altijd op maat van je toepassing.

== Mechanische thermometers <sec:mech-thermometer>

Een mechanische thermometer zet temperatuur $T$ zonder elektronica om in uitzetting, buiging of druk, maar reageert traag.

- *Kwikthermometer:* kwik zet bij opwarming uit volgens $Delta V = beta_p V_0 (T - T_0)$, met $beta_p = 18 dot 10^(-5) "K"^(-1)$ de uitzettingscoëfficiënt van kwik bij constante (atmosferische) druk, $V_0$ het beginvolume [$"m"^3$] en $T - T_0$ het temperatuurverschil [K]. Een dun reservoir versnelt de meting en een dun capillair verhoogt de gevoeligheid. Het bereik is $0$ tot $300 degree "C"$ (tot $750 degree "C"$ met stikstof op $30 "bar"$), maar door zijn volume en de vertraging van $30$ tot $60 "s"$ is hij ongeschikt voor een regelkring.

- *Bimetal thermometer:* twee metalen met verschillende uitzettingscoëfficiënt zitten op elkaar en buigen bij opwarming (@fig:L15-bimetaal). Als thermostaat opent of sluit de buigende strip een elektrisch contact (*bang-bang*-regeling), of ze draait een wijzer. Omdat de strip traag reageert (in minuten), schiet de temperatuur voorbij het setpoint (*overshoot*). Een kleine *anticipation resistance* (een miniatuurverwarmertje) warmt de thermostaat licht voor, zodat het contact eerder opent en de verwarming iets vroeger uitschakelt voordat het setpoint bereikt is (@fig:L15-anticipatie).

#figure(
  image("assets/L15-bimetaal-types.png", width: 90%),
  caption: [Bimetal thermostat en spiraalvormige thermometer],
) <fig:L15-bimetaal>

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 1.2em,
    align: horizon,
    image("assets/L15-onoff.png", width: 90%),
    image("assets/L15-anticipator.png", width: 100%),
  ),
  caption: [Overshoot verkleinen met een anticipation resistance],
) <fig:L15-anticipatie>

- *Fluid- en vapor-pressure thermometer:* een gesloten voeler met vloeistof (kwik, ether, petroleum) of verzadigde damp (methaan, ether, kwik) bouwt bij opwarming druk $P$ op, die een Bourdon-buis omzet in een wijzerstand of klepbeweging (bv. een thermostatische klep).

== Weerstandsthermometers (RTD) <sec:rtd>

Voor automatische meting en regeling heb je een elektrisch signaal nodig. Een *RTD* (*resistance temperature detector*) levert dat door temperatuur $T$ te meten via de elektrische weerstand $R$ van een zuiver metaal. Die weerstand stijgt met de temperatuur en wordt beschreven door een veelterm, waarin de hogere termen de kromming weergeven:

#frm(
  "Weerstand van een RTD",
  $R(T) = R_0 (1 + alpha T + beta T^2 + dots)$,
  [Algemeen model voor een metaal. Platina is het populairst.],
)

met:
- $R_0$ --- weerstand bij $0 degree "C"$ [$Omega$]
- $alpha$, $beta$ --- materiaalconstanten [$1 \/ degree "C"$], [$1 \/ degree "C"^2$]
- $T$ --- temperatuur [$degree "C"$]

De opbouw bepaalt het maximale bereik van een platina-RTD (@fig:L15-rtd-types). Een *thin film* RTD gaat tot $300 degree "C"$, een *wire-wound* RTD tot $660 degree "C"$ en een *coiled* RTD (opgerolde draad) tot $850 degree "C"$. @fig:L15-rtd-tabel vergelijkt platina, nikkel en koper als RTD-metaal.

#figure(
  image("assets/L15-rtd-types.png", width: 100%),
  caption: [Dunne film, wire-wound en opgerolde draad],
) <fig:L15-rtd-types>

#figure(
  table(
    columns: (auto, auto, auto, auto, 1fr),
    align: (left, center, right, center, left),
    table.header([*Metaal*], [*Bereik [°C]*], [*$R_0$*], [*$alpha$*], [*Eigenschappen*]),
    [Platina], [$-200$ tot $850$], [$100 thin Omega$], [$0.00385$], [uitstekende stabiliteit en corrosiebestendigheid, vrij lineair],
    [Nikkel], [$-80$ tot $260$], [$120 thin Omega$], [$0.00672$], [grotere $alpha$, maar matige stabiliteit en lineariteit],
    [Koper], [$-200$ tot $260$], [$9.035 thin Omega$], [$0.00427$], [uitstekende lineariteit, matige corrosiebestendigheid],
  ),
  caption: [Vergelijking van RTD-metalen met $R_0$ bij $0 degree "C"$ en $alpha$ in $1\/degree "C"$],
) <fig:L15-rtd-tabel>

=== Pt100 en Ni100 <sec:pt100>

Een *Pt100* is een platina-RTD met $100 thin Omega$ bij $0 degree "C"$, een bereik van $-200$ tot $850 degree "C"$ en een gevoeligheid van ongeveer $0.385 thin Omega\/degree "C"$. De sensor gedraagt zich als een eerste-ordesysteem met tijdconstante $tau = 0.1$ tot $1 "s"$ ($5$ tot $10$ keer trager met beschermbuis).

#frm(
  "Pt100",
  $R(T) = 100 + 0.390803 thin T - 5.802 dot 10^(-5) thin T^2$,
  [Niet-lineariteit van $3 %$ over $0$--$400 degree "C"$ en $7 %$ over $0$--$700 degree "C"$.],
)

Een *Ni100* heeft ook $100 thin Omega$ bij $0 degree "C"$ en een hogere gevoeligheid ($0.55 thin Omega\/degree "C"$), maar een kleiner bereik ($-60$ tot $160 degree "C"$) en een sterkere kromming.

#frm(
  "Ni100",
  $R(T) = 100 + 0.5485 thin T + 6.65 dot 10^(-4) T^2 \ + 2.805 dot 10^(-9) T^4 - 2 dot 10^(-15) T^6$,
  [Hogere machten nodig omdat nikkel minder lineair is dan platina.],
)

met:
- $R(T)$ --- weerstand van de sensor [$Omega$]
- $T$ --- temperatuur [$degree "C"$]

Je werkt het liefst in het bijna lineaire gebied, zodat de gevoeligheid constant blijft en er geen complexe veelterminterpolatie nodig is om uit $R$ de temperatuur $T$ te bepalen.

@fig:L15-pt100 vergelijkt de gevoeligheid van een Pt100 met die van een thermokoppel type S. Een thermokoppel is een andere temperatuursensor, die zelf een spanning opwekt (@sec:thermokoppel). Zijn gevoeligheid heet de *Seebeck-coëfficiënt*.

#figure(
  fig-canvas(length: 0.8cm, {
    import cetz.draw: *
    let (w, h) = (10, 6)
    let X(t) = t / 800 * w
    let L(v) = (v - 0.275) / 0.125 * h
    let R(v) = (v - 5.5) / 6 * h
    line((0, h), (0, 0), (w, 0), (w, h))
    for t in (0, 200, 400, 600, 800) {
      line((X(t), 0), (X(t), 0.12))
      content((X(t), -0.3), [#t])
    }
    for (v, l) in ((0.275, "0.275"), (0.3, "0.300"), (0.325, "0.325"), (0.35, "0.350"), (0.375, "0.375"), (0.4, "0.400")) {
      line((0, L(v)), (0.12, L(v)))
      content((-0.15, L(v)), l, anchor: "east")
    }
    for v in (5.5, 6.5, 7.5, 8.5, 9.5, 10.5, 11.5) {
      line((w, R(v)), (w - 0.12, R(v)))
      content((w + 0.15, R(v)), [#v], anchor: "west")
    }
    line((X(0), L(0.389)), (X(800), L(0.289)), stroke: 1.4pt + schoolBlue)
    let S = ((0, 6.0), (100, 7.55), (180, 8.65), (260, 9.4), (340, 9.9), (450, 10.35), (600, 10.7), (800, 11.0))
    hobby(..S.map(((t, v)) => (X(t), R(v))), stroke: (paint: schoolOrange, thickness: 1.4pt, dash: "dashed"))
    content((X(150), L(0.384)), text(fill: schoolBlue)[Pt100 (RTD)], anchor: "west")
    content((X(560), R(9.9)), text(fill: schoolOrange)[type S-thermokoppel])
    content((w / 2, -0.8), [temperatuur [°C]])
    content((-1.5, h / 2), text(fill: schoolBlue)[gevoeligheid RTD [$Omega\/degree "C"$]], angle: 90deg)
    content((w + 1.3, h / 2), text(fill: schoolOrange)[Seebeck-coëfficiënt [$mu"V"\/degree "C"$]], angle: 90deg)
  }),
  caption: [Gevoeligheid van een Pt100 vergeleken met een type S-thermokoppel (zie @sec:thermokoppel verderop)],
) <fig:L15-pt100>

#table(
  columns: (1fr, 1fr),
  table.header[*Voordelen RTD*][*Nadelen RTD*],
  [eenvoudig en universeel \ goedkoop en vervangbaar],
  [bereik stopt bij $850 degree "C"$ \ absolute nauwkeurigheid beperkt tot $0.4 degree "C"$],
)

=== Self-heating <sec:zelfopwarming>

Je meet de weerstand $R$ door een stroom $I$ door de sensor te sturen. Die stroom ontwikkelt in de weerstand $R$ een vermogen $P = I^2 R$, waardoor de sensor zichzelf opwarmt boven de omgevingstemperatuur. Omdat zijn weerstand met de temperatuur stijgt, valt de meting hoger uit dan de echte temperatuur $T$. Je beperkt dit met koeling, een lagere voedingsspanning of *stroompulsen* in plaats van een constante stroom (zodat het gemiddelde vermogen klein blijft en de sensor tussendoor afkoelt).

#oefening(title: "Self-heating van een Pt100 in een brug")[
  *Gegeven:* een Wheatstonebrug (@fig:L15-pt100-meting, @sec:wheatstonebrug) met drie vaste weerstanden $R = 100 Omega$, één Pt100 ($R + Delta R$) met $Delta R = 0.1 Omega$, en voeding $V_B = 10 "V"$. Een vermogen van $10 "mW"$ in de sensor geeft $+0.3 degree "C"$ fout.

  *Gevraagd:* de meetstroom $I_R$, het vermogen $P$ in de sensor en de temperatuurfout $Delta T$.

  *Oplossing:*
  De sensor staat in serie met de andere weerstand van zijn brugtak, dus de stroom volgt uit de wet van Ohm over die tak:
  $ I_R = V_B / (2 R + Delta R) = 10 / 200.1 approx 50 "mA" $

  Die stroom ontwikkelt in de sensor een vermogen:
  $ P = I_R^2 (R + Delta R) = (0.050)^2 dot 100.1 approx 250 "mW" $

  Stel dat de opwarming evenredig is met het vermogen. Dan schaal je de gekende fout $Delta T_10$ bij $P_10 = 10 "mW"$:
  $ Delta T = P / P_10 Delta T_10 = 250 / 10 dot 0.3 = 7.5 degree "C" $

  *Kerninzicht:* een voedingsspanning die gewoon lijkt, geeft bij een Pt100 al een grote fout. Verlaag daarom $V_B$ of meet met pulsen.
]

@fig:L15-pt100-meting toont deze opstelling. De Pt100 ($R + Delta R$) staat in één tak van de brug. Voed de brug met een kleine stroom, zodat de self-heating klein blijft.

#figure(
  fig-canvas({
    import cetz.draw: *
    let r-diag(p0, p1, dx_lbl, lbl, var: false) = {
      let mx = (p0.at(0) + p1.at(0)) / 2
      let my = (p0.at(1) + p1.at(1)) / 2
      let dx = p1.at(0) - p0.at(0)
      let dy = p1.at(1) - p0.at(1)
      let L = calc.sqrt(dx * dx + dy * dy)
      let ux = dx / L
      let uy = dy / L
      let vx = -uy
      let vy = ux
      let n = 6
      let span = 0.78
      let start = (-span / 2)
      let pts = ((mx + start * ux, my + start * uy),)
      for i in range(n) {
        let sgn = if calc.rem(i, 2) == 0 { 1 } else { -1 }
        let t = start + (i + 0.5) * span / n
        pts.push((mx + t * ux + 0.12 * sgn * vx, my + t * uy + 0.12 * sgn * vy))
      }
      pts.push((mx + (span / 2) * ux, my + (span / 2) * uy))
      line(p0, pts.at(0), stroke: 0.8pt + slate)
      for i in range(pts.len() - 1) {
        line(pts.at(i), pts.at(i + 1), stroke: 0.9pt + if var { schoolBlue } else { slate })
      }
      line(pts.last(), p1, stroke: 0.8pt + slate)
      content((mx + dx_lbl.at(0), my + dx_lbl.at(1)), text(size: 8.5pt)[#lbl])
      if var {
        fig-pijl-lijn((mx - 0.35, my - 0.38), (mx - 0.35, my + 0.42), dubbel: false)
      }
    }

    let top = (2.1, 3.8)
    let bot = (2.1, 0.4)
    let left = (0.4, 2.1)
    let right = (3.8, 2.1)

    r-diag(left, top, (-0.55, 0.35), $R$)
    r-diag(top, right, (0.55, 0.35), $R$)
    r-diag(left, bot, (-0.55, -0.35), $R$)
    r-diag(bot, right, (0.85, -0.35), $R + Delta R$, var: true)

    // Voeding V_B en ground
    line(top, (2.1, 4.25), stroke: 0.8pt + slate)
    content((2.1, 4.48), text(size: 8.5pt, weight: "bold")[$V_B$])
    line(bot, (2.1, 0.1), stroke: 0.8pt + slate)
    line((1.82, 0.1), (2.38, 0.1), (2.1, -0.25), close: true, fill: white, stroke: 0.8pt + slate)

    // Bruguitgang V_o
    line(left, (1.5, 2.1), stroke: 0.8pt + slate)
    line((2.7, 2.1), right, stroke: 0.8pt + slate)
    circle((1.5, 2.1), radius: 0.055, fill: white, stroke: 0.8pt + slate)
    circle((2.7, 2.1), radius: 0.055, fill: white, stroke: 0.8pt + slate)
    content((2.1, 2.1), text(size: 8.5pt, weight: "bold")[$V_o$])
    for pt in (top, bot, left, right) {
      circle(pt, radius: 0.05, fill: slate, stroke: none)
    }
  }),
  caption: [Pt100 in een brug met een kleine stroom],
  label: <fig:L15-pt100-meting>,
)

=== Kabelweerstand <sec:kabelweerstand>

Naast self-heating veroorzaken ook de aansluitkabels een meetfout. De twee kabelweerstanden $L_1$ en $L_2$ staan in serie met de Pt100 (@fig:L15-kabelweerstand), zodat de brug de som $R_T + L_1 + L_2$ meet in plaats van alleen $R_T$. Omdat de weerstand van een Pt100 stijgt met de temperatuur, leest de meter zo een te hoge temperatuur af.

#figure(
  fig-canvas(length: 0.85cm, {
    import cetz.draw: *
    // zigzagweerstand tussen twee punten
    let res(a, b, lbl, off) = {
      let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
      let l = calc.sqrt(dx * dx + dy * dy)
      let P(f, n) = (a.at(0) + dx * f - dy / l * n, a.at(1) + dy * f + dx / l * n)
      let m = (0.3, 0.37, 0.43, 0.5, 0.57, 0.63, 0.7)
      line(a, P(0.27, 0), ..m.enumerate().map(((i, f)) => P(f, if calc.even(i) { 0.17 } else { -0.17 })), P(0.73, 0), b)
      content((P(0.5, 0).at(0) + off.at(0), P(0.5, 0).at(1) + off.at(1)), lbl)
    }
    let knoop(p) = circle(p, radius: 0.07, fill: black)
    let (A, B, C, D) = ((3, 3), (1.5, 1.5), (3, 0), (4.5, 1.5))
    line(A, (0, 3), (0, 1.65))
    line((0, 1.35), (0, 0), C)
    line((-0.35, 1.65), (0.35, 1.65))
    line((-0.18, 1.35), (0.18, 1.35), stroke: 2pt)
    content((-0.6, 1.5), $V_B$)
    res(A, B, $R_1$, (-0.4, 0.25))
    res(B, C, $R_2$, (-0.4, -0.25))
    res(C, D, $R_3$, (0.4, -0.25))
    line(B, (2.7, 1.5))
    line((3.3, 1.5), D)
    circle((2.77, 1.5), radius: 0.07)
    circle((3.23, 1.5), radius: 0.07)
    content((3, 1.9), $V_"out"$)
    res(A, (7, 3), text(fill: schoolOrange)[$L_1$], (0, 0.45))
    res((7, 3), (7, 1.5), $R_T$, (0.55, 0))
    res((7, 1.5), D, text(fill: schoolOrange)[$L_2$], (0, -0.45))
    for p in (A, B, C, D) { knoop(p) }
  }),
  caption: [De kabelweerstanden $L_1$ en $L_2$ staan in serie met de sensor $R_T$],
) <fig:L15-kabelweerstand>

#oefening(title: "Fout door kabelweerstand")[
  *Gegeven:* temperatuurcoëfficiënt $alpha = 0.00385 thin 1\/degree"C"$ (DIN 43760), $R_0 = 100 Omega$ en totale kabelweerstand $L_1 + L_2 = 10 Omega$.

  *Gevraagd:* de temperatuurfout $Delta T$.

  *Oplossing:*
  De gevoeligheid $S$ zegt hoeveel de weerstand per graad verandert:
  $ S = alpha R_0 = 0.00385 dot 100 = 0.385 Omega\/degree "C" $

  De meter ziet de kabelweerstand als extra sensorweerstand. Delen door de gevoeligheid zet die weerstand om in graden:
  $ Delta T = (L_1 + L_2) / (alpha R_0) = 10 / 0.385 approx 26 degree "C" $

  *Kerninzicht:* een Pt100 verandert weinig per graad, dus een kleine kabelweerstand geeft al een grote fout. Een koperkabel van $10 "m"$ met ongeveer $0.5 Omega$ geeft al meer dan $1 degree "C"$ fout.
]

In een brug vermijd je de offsetfout al grotendeels met een *3-draadsmeting* (@sec:sc-2draad): één kabelweerstand zit in de sensortak en één in de aangrenzende tak (enkel een kleine gainfout blijft over). De volledige oplossing is een *4-draadsmeting* (Kelvin, @fig:L15-kelvin). Twee draden voeren de stroom $I$ door $R_T$, en twee aparte meetdraden meten de spanning $V$ rechtstreeks over de sensor. Door die meetdraden naar de hoogohmige voltmeter loopt bijna geen stroom, dus valt er geen spanning over hun kabelweerstand. De ampèremeter meet exact dezelfde stroom $I$ door $R_T$, terwijl de voltmeter alleen de spanning over $R_T$ meet (dus zonder de spanningsval over de stroomdraden). Daardoor valt de kabelweerstand van alle vier de draden volledig weg uit $R_T = V \/ I$ (@sec:sc-bekabeling, @sec:sc-4draad).

#figure(
  fig-canvas(length: 0.85cm, {
    import cetz.draw: *
    // zigzagweerstand tussen twee punten
    let res(a, b, lbl, off) = {
      let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
      let l = calc.sqrt(dx * dx + dy * dy)
      let P(f, n) = (a.at(0) + dx * f - dy / l * n, a.at(1) + dy * f + dx / l * n)
      let m = (0.3, 0.37, 0.43, 0.5, 0.57, 0.63, 0.7)
      line(a, P(0.27, 0), ..m.enumerate().map(((i, f)) => P(f, if calc.even(i) { 0.17 } else { -0.17 })), P(0.73, 0), b)
      content((P(0.5, 0).at(0) + off.at(0), P(0.5, 0).at(1) + off.at(1)), lbl)
    }
    let knoop(p) = circle(p, radius: 0.07, fill: black)
    // stroomkring
    line((0, 1.65), (0, 3.5), (0.9, 3.5))
    circle((1.25, 3.5), radius: 0.35)
    content((1.25, 3.5), [A])
    line((1.6, 3.5), (3, 3.5))
    res((3, 3.5), (5, 3.5), $R_"draad"$, (0, 0.45))
    line((5, 3.5), (7, 3.5), (7, 2.2))
    res((7, 2.2), (7, 0.8), $R_T$, (0.55, 0))
    line((7, 0.8), (7, -0.5), (5, -0.5))
    res((3, -0.5), (5, -0.5), $R_"draad"$, (0, -0.45))
    line((3, -0.5), (0, -0.5), (0, 1.35))
    line((-0.35, 1.65), (0.35, 1.65))
    line((-0.18, 1.35), (0.18, 1.35), stroke: 2pt)
    // meetkring
    set-style(stroke: schoolBlue)
    res((3, 2.2), (5, 2.2), $R_"draad"$, (0, 0.4))
    line((5, 2.2), (7, 2.2))
    res((3, 0.8), (5, 0.8), $R_"draad"$, (0, -0.4))
    line((5, 0.8), (7, 0.8))
    line((3, 2.2), (1.7, 2.2), (1.7, 1.85))
    circle((1.7, 1.5), radius: 0.35)
    content((1.7, 1.5), text(fill: schoolBlue)[V])
    line((1.7, 1.15), (1.7, 0.8), (3, 0.8))
    knoop((7, 2.2))
    knoop((7, 0.8))
  }),
  caption: [4-draads Kelvin-meting met de meetdraden in blauw],
) <fig:L15-kelvin>


#waarschuwing(title: "Valkuil bij RTD's: haal deze twee oplossingen niet door elkaar")[
  - *Self-heating ($P = I^2 R$)* beperk je met *stroompulsen*, een lagere stroom of koeling.
  - *Kabelweerstand* elimineer je met een *4-draadsmeting (Kelvin)*. De meetstroom door de sensor verandert daardoor niet, dus vier draden lossen self-heating *niet* op.
]

#examenbox[Valkuil: self-heating ($I^2 R$) beperk je met *stroompulsen*; een 4-draadsmeting (Kelvin) elimineert alleen de kabelweerstand. Oefenvraag: zie @sec:ex-mc-temperatuur.]

== Halfgeleidersensoren: thermistoren en junctiesensoren <sec:thermistor>

Waar metalen RTD's vrij lineair maar weinig gevoelig zijn, bieden halfgeleidersensoren een veel grotere gevoeligheid over een kleiner temperatuurbereik. Ze benutten de sterke temperatuurafhankelijkheid van halfgeleiders, keramiek of polymeren.

- *Siliciumweerstand:* heeft een nominale weerstand van $10 thin Omega$ tot $10 "k"Omega$ ($1$ tot $20 %$ tolerantie), een bereik van $-65$ tot $200 degree "C"$ en een lineariteit van $plus.minus 0.5 %$. De gevoeligheid is $0.7 thin Omega\/degree "C"$.
- *PTC-thermistor* (*positive temperature coefficient*): de weerstand $R$ stijgt zeer steil in een klein temperatuurgebied. Wordt de sensor te warm, dan schiet zijn weerstand omhoog en begrenst hij de stroom, waardoor hij dient als overbelastingsbeveiliging (bv. in motorwikkelingen). Je kiest hem op weerstandswaarde, temperatuurcoëfficiënt, tijdconstante en maximale spanning.
- *NTC-thermistor* (*negative temperature coefficient*): de weerstand $R$ daalt exponentieel als de temperatuur $T$ stijgt. Warmte maakt in het halfgeleidermateriaal meer vrije ladingsdragers, dus het geleidt beter. Hij is zeer gevoelig maar sterk niet-lineair en heeft een klein bereik (typisch $-40$ tot $100 degree "C"$, $R_(25) = 5$ tot $220 "k"Omega$). Een parallelweerstand $R_"linear"$ over de thermistor in een spanningsdeler met $R_"bias"$ vlakt het exponentiële verloop af, zodat de uitgang rond één werkpunt bijna lineair wordt (@fig:L15-ntc).

#frm(
  "NTC-thermistor",
  $R = R_0 e^(beta (1 / T - 1 / T_0))$,
  [Zeer gevoelig rond één werkpunt, maar sterk niet-lineair en klein bereik.],
)

met:
- $R_0$ --- weerstand bij de referentietemperatuur $T_0$ [$Omega$]
- $beta$ --- materiaalconstante (in datasheets ook $B$-waarde, typisch $3435$ tot $4190 "K"$) [K]
- $T$, $T_0$ --- absolute temperatuur en referentietemperatuur [K] (zet graden Celsius altijd eerst om naar kelvin: $T["K"] = T[degree "C"] + 273.15$)

Stijgt $T$ boven $T_0$, dan wordt $(1 \/ T - 1 \/ T_0)$ negatief en daalt $R$ dus exponentieel; hoe groter $beta$, hoe steiler de daling.

#figure(
  image("assets/L15-ntc.png", width: 9.5cm),
  caption: [Exponentiële NTC-curve en linearisatie met $R_"linear"$ en $R_"bias"$],
  label: <fig:L15-ntc>,
)

=== Junctiesensoren <sec:junctiesensoren>

Een *junctiesensor* gebruikt de basis-emitterspanning $V_(B E)$ van een bipolaire transistor. Bij constante collectorstroom $I_c$ daalt $V_(B E)$ met ongeveer $-2 "mV/K"$ als de temperatuur stijgt. De spanning volgt uit:

#frm(
  "Basis-emitterspanning",
  $V_(B E) = (k T) / q ln(I_c / I_s)$,
  [Daalt netto met $T$ door de sterke temperatuurstijging van $I_s$, die bovendien per transistor verschilt.],
)

met:
- $V_(B E)$ --- basis-emitterspanning [V]
- $T$ --- absolute temperatuur [K]
- $I_c$, $I_s$ --- collectorstroom en verzadigingsstroom [A]
- $k = 1.38 dot 10^(-23) "J/K"$ --- constante van Boltzmann
- $q = 1.602 dot 10^(-19) "C"$ --- elementaire lading

Dat $V_(B E)$ daalt, lijkt vreemd omdat $T$ in de teller staat. De verzadigingsstroom $I_s$ in de noemer van de logaritme stijgt echter veel sterker met $T$, en overheerst de factor $T$.

De stromen in de transistor staan in @fig:L15-bjt-stromen. De emitter stuurt elektronen door de dunne basis naar de collector. Een klein deel lekt weg via de basis, dus:

$ I_E = I_C + I_B quad "met" quad I_B << I_C $

#figure(
  fig-canvas(length: 0.8cm, {
    import cetz.draw: *
    let pijl = (mark: (end: ">", fill: black))
    let blauw = (stroke: 1.4pt + schoolBlue, mark: (end: ">", fill: schoolBlue))
    // symbool (NPN)
    line((0, 2), (1.5, 2))
    line((1.5, 1.2), (1.5, 2.8), stroke: 2.5pt)
    line((1.5, 2.3), (2.8, 3.2), (2.8, 4.2))
    line((1.5, 1.7), (2.8, 0.8), (2.8, -0.2))
    line((1.9, 1.42), (2.45, 1.04), mark: (end: ">", fill: black, scale: 1.4))
    line((2.8, 4.1), (2.8, 3.4), ..pijl)
    line((0.1, 2), (0.9, 2), ..pijl)
    line((2.8, 0.6), (2.8, -0.1), ..pijl)
    content((3.3, 3.8), $I_C$)
    content((0.5, 2.4), $I_B$)
    content((3.3, 0.25), $I_E$)
    content((2.8, 4.5), [C])
    content((-0.3, 2), [B])
    content((2.8, -0.5), [E])
    line((0.4, 1.7), (1.9, -0.1), stroke: schoolOrange, mark: (end: ">", fill: schoolOrange))
    content((0.5, 0.5), text(fill: schoolOrange)[$V_(B E)$])
    // binnenkant
    rect((7, 2.4), (10, 4.2), fill: schoolBlue.lighten(88%))
    rect((7, 1.6), (10, 2.4), fill: schoolOrange.lighten(80%))
    rect((7, -0.2), (10, 1.6), fill: schoolBlue.lighten(88%))
    content((7.5, 3.8), [n])
    content((7.5, 2), [p])
    content((7.5, 0.2), [n])
    line((8.5, 4.9), (8.5, 4.2), ..pijl)
    content((9.0, 4.65), $I_C$)
    line((5.9, 2), (7, 2), ..pijl)
    content((6.3, 2.4), $I_B$)
    line((8.5, -0.2), (8.5, -0.9), ..pijl)
    content((9.0, -0.65), $I_E$)
    line((8.7, 0.3), (8.7, 3.7), ..blauw)
    content((10.3, 3.3), [collector], anchor: "west")
    content((10.3, 2), [basis (dun)], anchor: "west")
    content((10.3, 0.7), [emitter], anchor: "west")
    content((10.3, -0.1), text(fill: schoolBlue)[blauw: elektronen], anchor: "west")
  }),
  caption: [NPN-transistor: symbool met de drie stromen (links) en wat er binnenin gebeurt (rechts)],
) <fig:L15-bjt-stromen>

De verzadigingsstroom $I_s$ is geen extra stroom door een van de drie aansluitingen, en heeft ook niets te maken met een transistor "in verzadiging". Het is de schaalfactor in het verband tussen $I_c$ en $V_(B E)$:

$ I_c = I_s e^(q V_(B E) \/ (k T)) $

Op een logaritmische as is dat een rechte die de as $V_(B E) = 0$ snijdt in $I_s$ (@fig:L15-is). Warmte maakt veel meer vrije ladingsdragers, dus $I_s$ stijgt sterk en de hele rechte schuift omhoog. Daardoor heb je voor dezelfde $I_c$ minder spanning $V_(B E)$ nodig.

#figure(
  fig-canvas(length: 0.8cm, {
    import cetz.draw: *
    let X(v) = v / 0.8 * 10
    let Y(e) = (e + 15) / 13 * 6
    line((0, 6.4), (0, 0), (10.4, 0), mark: (start: ">", end: ">", fill: black))
    for v in (0, 0.2, 0.4, 0.6, 0.8) {
      line((X(v), 0), (X(v), 0.12))
      content((X(v), -0.35), [#v])
    }
    for e in (-15, -12, -9, -6, -3) {
      line((0, Y(e)), (0.12, Y(e)))
      content((-0.15, Y(e)), $10^#str(e)$, anchor: "east")
    }
    content((5, -0.9), [$V_(B E)$ [V]])
    content((-1.5, 3), [$I_c$ [A] (log)], angle: 90deg)
    line((X(0), Y(-15)), (X(0.75), Y(-2.4)), stroke: 1.4pt + schoolBlue)
    line((X(0), Y(-11.84)), (X(0.68), Y(-2.05)), stroke: 1.4pt + schoolOrange)
    line((0, Y(-3)), (X(0.714), Y(-3)), stroke: (dash: "dashed", thickness: 0.7pt))
    for (v, c) in ((0.614, schoolOrange), (0.714, schoolBlue)) {
      line((X(v), Y(-3)), (X(v), 0), stroke: (paint: c, dash: "dashed"))
      circle((X(v), Y(-3)), radius: 0.08, fill: c, stroke: c)
    }
    circle((0, Y(-15)), radius: 0.1, fill: schoolBlue, stroke: schoolBlue)
    circle((0, Y(-11.84)), radius: 0.1, fill: schoolOrange, stroke: schoolOrange)
    content((X(0.12), Y(-14.3)), text(fill: schoolBlue)[$I_s$ koud], anchor: "west")
    content((0.2, Y(-9.4)), text(fill: schoolOrange)[$I_s$ warm], anchor: "west")
    content((X(0.33), Y(-5.6)), text(fill: schoolOrange)[350 K])
    content((X(0.48), Y(-8.6)), text(fill: schoolBlue)[300 K])
    content((X(0.2), Y(-2.4)), [zelfde $I_c$])
    line((X(0.71), 0.5), (X(0.62), 0.5), mark: (end: ">", fill: black))
    content((X(0.6), 0.5), [$V_(B E)$ daalt], anchor: "east")
  }),
  caption: [Rekenvoorbeeld: bij $I_c = 1 "mA"$ daalt $V_(B E)$ met ongeveer $2 "mV/K"$],
) <fig:L15-is>

Omdat $I_s$ sterk van $T$ afhangt en per exemplaar verschilt, vergelijk je één transistor met $N$ identieke transistoren in parallel die samen dezelfde stroom $I_c$ voeren (elk krijgt $I_c \/ N$). In het verschil $Delta V_(B E) = V_(B E) - V_N$ vallen $I_c$ en $I_s$ volledig weg via de logaritmeregel, zodat pas dit spanningsverschil zuiver lineair *stijgt* met de absolute temperatuur $T$:
$ ln(I_c / I_s) - ln(I_c / (N I_s)) = ln N $

#frm(
  "PTAT-spanning",
  $Delta V_(B E) = V_(B E) - V_N = (k T) / q ln N$,
  [Proportional to absolute temperature (PTAT): hangt alleen van $T$ in kelvin ($0 "V"$ bij $0 "K"$) en bekende constanten af.],
)

met:
- $Delta V_(B E)$ --- spanningsverschil [V]
- $V_N$ --- basis-emitterspanning van elk van de $N$ parallelle transistoren [V]
- $N$ --- aantal parallelle transistoren [-]

Geïntegreerde junctiesensoren (zoals de TMP35) versterken $Delta V_(B E)$ tot typisch $10$ of $20 "mV"\/degree "C"$ over $-40$ tot $125 degree "C"$ (nauwkeurigheid typisch $plus.minus 2 degree "C"$, niet-lineariteit $plus.minus 0.5 degree "C"$).

#figure(
  image("assets/L15-junction.png", width: 8.5cm),
  caption: [Eén transistor tegenover $N$ parallelle transistoren],
  label: <fig:L15-junction>,
)

#examenbox[Herken het verschil tussen de schakeling met 1 transistor en die met $N$ parallelle transistoren (@fig:L15-junction). Je hoeft ze op het examen niet zelf te tekenen.]

== Stralingsthermometrie <sec:stralingsmeting>

Een pyrometer meet de temperatuur $T$ zonder contact. Elk voorwerp zendt thermische (infrarode) straling uit. De pyrometer vangt die straling op en leidt uit de ontvangen energie de temperatuur af. Volgens de wet van Stefan-Boltzmann stijgt het uitgestraalde vermogen $P$ met de vierde macht van de absolute temperatuur $T$:

$ P = epsilon sigma A T^4 $

met:
- $P$ --- uitgestraald vermogen [W]
- $epsilon$ --- emissiviteit van het oppervlak [-]
- $sigma = 5.67 dot 10^(-8) "W/(m"^2 "K"^4")"$ --- constante van Stefan-Boltzmann
- $A$ --- stralend oppervlak [$"m"^2$]
- $T$ --- absolute temperatuur [K]

De pyrometer rekent van $P$ terug naar $T$ en moet daarvoor $epsilon$ kennen. Een verkeerd ingestelde emissiviteit is daarom een grote foutbron. Een blank metaal heeft $epsilon approx 0.1$ en geoxideerd staal $epsilon approx 0.8$. Een blinkend oppervlak straalt dus weinig uit en is zo goed als niet te meten.

#table(
  columns: (1fr, 1fr),
  table.header[*Voordelen van een pyrometer*][*Nadelen van een pyrometer*],
  [contactloos, ook voor bewegende voorwerpen], [blinkende voorwerpen niet meetbaar],
  [tot $2500 degree "C"$], [meet alleen de oppervlaktetemperatuur],
  [ook voorwerpen met een kleine thermische massa], [],
)

== Thermokoppels <sec:thermokoppel>

Wil je hoge temperaturen wel met direct contact meten zonder externe voeding, dan gebruik je een *thermokoppel* (een *passieve* sensor). Een thermokoppel zet temperatuur $T$ rechtstreeks om in een spanning $V$. Twee verschillende metalen (of legeringen) die elektrisch met elkaar verbonden zijn, vormen een *junctie*. Over die junctie ontstaat bij $T > 0 "K"$ een spanning die van de temperatuur afhangt: het *Seebeck-effect*. Solderen is daarvoor niet nodig, want een goed elektrisch contact volstaat. In een klein temperatuurgebied is die spanning ongeveer evenredig met de temperatuur:

#frm(
  "Seebeck-spanning",
  $V = alpha_s T$,
  [De coëfficiënt $alpha_s$ hangt af van het metaal en van de temperatuur.],
)

met:
- $V$ --- spanning over de junctie [$mu"V"$]
- $alpha_s$ --- Seebeckcoëfficiënt [$mu"V/K"$]
- $T$ --- temperatuur [K]

De coëfficiënt $alpha_s$ verandert zelf met de temperatuur $T$ (@fig:L15-seebeck). Een thermokoppel is daarom niet perfect lineair, en in de praktijk gebruik je tabellen of curves per type.

#figure(
  image("assets/L15-seebeck.png", width: 12cm),
  caption: [Seebeckcoëfficiënten van metalen en thermokoppels bij 273 K en 300 K],
  label: <fig:L15-seebeck>,
)

=== Meten met een thermokoppel <sec:tk-meten>

Je wilt de spanning $V_(a b)$ van de junctie tussen de metalen A en B meten. De aansluitingen van de voltmeter zijn echter van een derde metaal C. Daardoor ontstaan twee extra juncties met spanningen $V_(a c)$ en $V_(b c)$, die mee in de meting zitten (@fig:L15-tk-juncties, boven). Omdat A–C en B–C verschillende metaalcombinaties zijn, heffen $V_(a c)$ en $V_(b c)$ elkaar *niet* op, zelfs niet bij gelijke temperatuur.

#figure(
  fig-canvas({
    import cetz.draw: *
    let dot-blauw(pt) = circle(pt, radius: 0.07, fill: schoolBlue, stroke: 0.5pt + deepblue)

    // Boven: twee extra juncties V_ac en V_bc aan de klemmen
    content((3.1, 5.15), text(size: 8pt)[Metaal C])
    content((5.5, 5.15), text(size: 8pt)[Metaal A])
    content((3.1, 3.45), text(size: 8pt)[Metaal C])
    content((5.5, 3.45), text(size: 8pt)[Metaal B])
    line((1.4, 4.75), (6.0, 4.75), (6.45, 4.3), (6.0, 3.85), (1.4, 3.85), close: true, stroke: 0.8pt + slate)
    circle((1.4, 4.3), radius: 0.25, fill: white, stroke: 0.8pt + slate)
    content((1.4, 4.3), text(size: 8pt)[$V$])
    content((0.8, 4.3), text(size: 8.5pt)[$V_m$])
    dot-blauw((4.4, 4.75))
    content((4.4, 4.48), text(size: 7.5pt)[$V_(a c)$])
    dot-blauw((4.4, 3.85))
    content((4.4, 3.58), text(size: 7.5pt)[$V_(b c)$])
    dot-blauw((6.45, 4.3))
    content((7.25, 4.3), text(size: 8pt)[Junctie])

    // Onder: tweede meetjunctie tussen A en B zodat beide aansluitingen Metaal A zijn
    content((3.1, 2.55), text(size: 8pt)[Metaal C])
    content((5.5, 2.55), text(size: 8pt)[Metaal A])
    content((5.45, 1.25), text(size: 8pt)[Metaal B])
    content((3.1, -0.1), text(size: 8pt)[Metaal C])
    content((5.5, -0.1), text(size: 8pt)[Metaal A])
    line((1.4, 2.2), (6.0, 2.2), (6.45, 1.8), (6.0, 1.45), (4.6, 1.45), (4.6, 1.0), (6.0, 1.0), (6.45, 0.62), (6.0, 0.25), (1.4, 0.25), close: true, stroke: 0.8pt + slate)
    circle((1.4, 1.22), radius: 0.25, fill: white, stroke: 0.8pt + slate)
    content((1.4, 1.22), text(size: 8pt)[$V$])
    content((0.8, 1.22), text(size: 8.5pt)[$V_m$])
    dot-blauw((4.4, 2.2))
    content((4.4, 1.93), text(size: 7.5pt)[$T_3$])
    dot-blauw((4.4, 0.25))
    content((4.4, 0.52), text(size: 7.5pt)[$T_4$])
    dot-blauw((6.45, 1.8))
    content((7.35, 1.8), text(size: 8pt)[Junctie ($T_1$)])
    dot-blauw((6.45, 0.62))
    content((7.35, 0.62), text(size: 8pt)[Junctie ($T_2$)])
  }),
  caption: [Een extra metaal C geeft twee extra juncties],
  label: <fig:L15-tk-juncties>,
)

De oplossing is een tweede junctie tussen A en B, zodat beide aansluitdraden naar de voltmeter uit metaal A bestaan (@fig:L15-tk-juncties, onder). De kring telt dan vier juncties: twee meetjuncties op $T_1$ en $T_2$, en twee klemmen op $T_3$ en $T_4$. De voltmeter meet hun som:
$ V_m = V_(c a)(T_3) + V_(a b)(T_1) + V_(b a)(T_2) + V_(a c)(T_4) $

Hieruit volgen twee basisregels voor elk thermokoppelcircuit:

1. *Gelijke klemtemperaturen:* De twee klemmen aan het meettoestel zijn nu dezelfde metaalovergang in omgekeerde volgorde (C naar A en A naar C). Houd je ze op *dezelfde temperatuur* ($T_3 = T_4$), dan is $V_(c a) = -V_(a c)$ en vallen de externe juncties tegen elkaar weg.
2. *Verschilmeting:* Wat overblijft is het spanningsverschil tussen de twee juncties A–B:

#frm(
  "Gemeten spanning",
  $V_m = V_(a b) + V_(b a)$,
  [De spanning hangt af van het temperatuurverschil tussen de twee juncties, niet van de absolute temperatuur van één junctie.],
)

met:
- $V_m$ --- spanning die de voltmeter meet [V]
- $V_(a b)$, $V_(b a)$ --- spanning van de junctie A naar B en van de junctie B naar A [V]

Deze som is in werkelijkheid een verschil. De tweede junctie staat omgekeerd in de kring, van B naar A, dus $V_(b a)(T_2) = -V_(a b)(T_2)$. Invullen geeft:
$ V_m = V_(a b)(T_1) - V_(a b)(T_2) $

Zijn beide juncties even warm ($T_1 = T_2$), dan is $V_m = 0$. Je kent de temperatuur van het meetpunt dus pas als je die van de andere junctie, de referentie, kent. In de klassieke opstelling zit de referentiejunctie in een ijsbad van $0 degree "C"$. In de figuur hieronder is junctie $T_1$ het meetpunt en junctie $T_2$ die referentie.

#figure(
  image("assets/L15-tk-twee.png", width: 10cm),
  caption: [Thermokoppel met twee juncties en twee aansluitklemmen],
  label: <fig:L15-tk-twee>,
)

Met koperen meetdraden werkt de opstelling met twee juncties precies zo: beide klemmen raken dan metaal A (A naar koper en koper naar A). Hebben beide klemmen dezelfde temperatuur ($T_3 = T_4$), dan heffen die twee overgangen elkaar op en meet de voltmeter $V = V_1 - V_2$, met $V_1 = V_(a b)(T_1)$ en $V_2 = V_(a b)(T_2)$ de junctiespanningen over het meetpunt en de referentie.

Je kunt metalen A en B ook rechtstreeks verbinden met koper op éénzelfde temperatuur $T_2$ (@sec:koude-las). Omdat beide overgangen op dezelfde temperatuur $T_2$ zitten, valt het tussengevoegde koper weg en werken die twee overgangen samen exact als één referentiejunctie tussen A en B op temperatuur $T_2$. Sluit je metalen A en B zonder hoogohmige voltmeter rechtstreeks in een gesloten lus met totale weerstand $R$, dan drijft dat spanningsverschil een kringstroom $I = (V_1 - V_2) / R$ aan; voor een spanningsmeting gebruik je daarom een hoogohmige voltmeter.

=== Types <sec:tk-types>

Thermokoppels worden gestandaardiseerd aangeduid met een lettercode per metaalcombinatie. @fig:L15-tk-types geeft een overzicht van de belangrijkste types, hun temperatuurbereik en hun gevoeligheid.

#figure(
  image("assets/L15-tk-types.png", width: 13.0cm),
  caption: [Types thermokoppels: bereik, gevoeligheid en eigenschappen],
  label: <fig:L15-tk-types>,
)

Het metaalpaar bepaalt het bereik en de gevoeligheid. Type K (NiCr-NiAl, $approx 40 mu"V"\/degree "C"$) is vrij lineair en heeft een groot bereik, en type N lijkt daarop. Type T (koper-constantaan) is nauwkeurig tot $plus.minus 1 degree "C"$ en bruikbaar tot $-200 degree "C"$. Type J is goedkoop en type E het gevoeligst. De platina-types S, R en B dienen voor hoge temperaturen, maar zijn weinig gevoelig en niet lineair. Voor nog hogere temperaturen, tot ongeveer $2300 degree "C"$, bestaat type C (wolfraam-renium).

=== Cold junction reference <sec:koude-las>

De junctie op temperatuur $T_1$ in het meetpunt heet de *hot junction*, terwijl de referentiejunctie op temperatuur $T_2$ aan de kant van de meter de *cold junction* (referentielas) heet (@fig:L15-koudelas-principe). Omdat je alleen het verschil meet (@sec:tk-meten), moet je $T_2$ kennen.

#figure(
  fig-canvas(length: 0.8cm, {
    import cetz.draw: *
    line((0, 1), (1.5, 2), (6.5, 2), stroke: 1.2pt + schoolBlue)
    line((0, 1), (1.5, 0), (6.5, 0), stroke: 1.2pt + schoolOrange)
    line((6.5, 2), (9, 2), (9, 1.35))
    line((6.5, 0), (9, 0), (9, 0.65))
    circle((9, 1), radius: 0.35)
    content((9, 1), [V])
    content((9.8, 1), $U$)
    rect((5.9, -0.5), (7.1, 2.5), stroke: (dash: "dashed"))
    circle((0, 1), radius: 0.12, fill: black)
    circle((6.5, 2), radius: 0.12, fill: black)
    circle((6.5, 0), radius: 0.12, fill: black)
    content((3.5, 2.35), text(fill: schoolBlue)[metaal A])
    content((3.5, -0.35), text(fill: schoolOrange)[metaal B])
    content((7.9, 2.35), [koper])
    content((7.9, -0.35), [koper])
    content((-0.2, 1), [hot junction $T_1$ \ (meetpunt)], anchor: "east")
    content((6.5, -1.05), [cold junction $T_2$ (isotherm blok)])
  }),
  caption: [Hot junction in het meetpunt en cold junction bij de meter],
) <fig:L15-koudelas-principe>

In een klein temperatuurgebied is de gemeten verschilspanning $U = V_1 - V_2$ evenredig met dat temperatuurverschil, dus tel je de klemtemperatuur $T_2$ er achteraf bij:

$ U = S (T_1 - T_2) quad arrow.r.double quad T_1 = U / S + T_2 $

met:
- $U$ --- gemeten spanning [V]
- $S$ --- gevoeligheid van het thermokoppel [$"V/"degree"C"$]
- $T_1$, $T_2$ --- temperatuur van hot junction en cold junction [$degree "C"$]

Meet je bijvoorbeeld $U = 11.3 "mV"$ met een type K ($S = 41 thin mu"V/"degree"C"$), dan is het temperatuurverschil $Delta T = U \/ S = (11.3 dot 10^(-3)) \/ (41 dot 10^(-6)) approx 275 degree "C"$. Staan de klemmen op $T_2 = 25 degree "C"$, dan is het meetpunt $T_1 = Delta T + T_2 approx 300 degree "C"$.

Er zijn twee manieren om $T_2$ te kennen:

- *IJsbad:* je dwingt $T_2$ op $0 degree "C"$, zodat de meting rechtstreeks $T_1$ geeft (@fig:L15-koudelas-ijs). Dat is nauwkeurig, maar onhandig buiten een labo.
#figure(
  image("assets/L15-koudelas-ijs.png", width: 8.5cm),
  caption: [Referentielas in een ijsbad],
  label: <fig:L15-koudelas-ijs>,
)

- *Compensatie:* $T_2$ blijft de omgevingstemperatuur. Een aparte temperatuursensor meet $T_2$ en een compensatieschakeling (bv. een opamp-circuit of een geïntegreerde compensatiechip) telt de ontbrekende spanning bij (@fig:L15-koudelas-sensor).
#figure(
  image("assets/L15-koudelas-sensor.png", width: 9.5cm),
  caption: [Compensatie met aparte sensor],
  label: <fig:L15-koudelas-sensor>,
)

  Bij compensatie eindigen beide draden op een goed warmtegeleidend *isotherm blok* (@fig:L15-koudelas-blok). Daardoor hebben beide overgangen naar koper dezelfde temperatuur $T_2$ en vormen de twee overgangen samen één referentiejunctie op temperatuur $T_2$ (alsof A en B daar rechtstreeks verbonden zijn). De aparte sensor zit veilig in dat blok, terwijl het thermokoppel de hitte van het meetpunt moet verdragen.

#figure(
  image("assets/L15-koudelas-blok.png", width: 7.5cm),
  caption: [Draden op een isotherm blok],
  label: <fig:L15-koudelas-blok>,
)

  De compensatieschakeling maakt de spanning $V_"comp" = V(T_2) - V(0 degree "C")$, zodat de uitgang overeenkomt met een meting met een ijsbad op $0 degree "C"$ (waarop de thermokoppeltabellen zijn gebaseerd):

$ V_"out" = V(T_1) - V(T_2) + V_"comp" = V(T_1) - V(0 degree "C") $

met:
- $V_"out"$ --- gecompenseerde uitgangsspanning, identiek aan meten met een ijsbad [V]
- $V(T)$ --- thermokoppelspanning bij temperatuur $T$ [V]
- $V_"comp"$ --- compensatiespanning uit de sensor op het isotherme blok [V]

#examenbox[Herken het basisprincipe en de opstellingen voor cold junction compensation (@fig:L15-tk-twee, @fig:L15-koudelas-ijs en @fig:L15-koudelas-sensor). Vergeet bij berekeningen nooit $T_2$ op te tellen: $T_1 = U / S + T_2$ (bv. $(11.3 "mV") / (41 thin mu"V/"degree"C") + 25 degree"C" approx 300 degree"C"$).]

#table(
  columns: (1fr, 1fr),
  table.header[*Voordelen van een thermokoppel*][*Nadelen van een thermokoppel*],
  [eenvoudig, universeel, goedkoop en vervangbaar \ tot $1700 degree "C"$ (speciale types hoger) \ explosieveilig met transmitter in de kop],
  [minder geschikt voor lage temperaturen \ nauwkeurige bekabeling is duur],
)

#examenbox[Valkuil: een thermokoppel meet altijd het *temperatuurverschil* tussen de twee juncties (niet de absolute temperatuur). Oefenvraag: zie @sec:ex-mc-temperatuur.]

== Vergelijking van temperatuursensoren <sec:temp-vergelijking>

@fig:L15-overzicht zet de vier belangrijkste types temperatuursensoren naast elkaar.

#figure(
  {
    set par(justify: false)
    table(
      columns: 5,
      align: (left, center, center, center, center),
      table.header[][Thermistor][RTD][Thermokoppel][Halfgeleider],
      [Bereik [$degree "C"$]], [$-55$ tot $125$], [$-200$ tot $850$], [$-200$ tot $2000$], [$-50$ tot $150$],
      [Lineariteit], [exponentieel], [vrij lineair], [vrij lineair], [best],
      [Gevoeligheid], [hoog], [laag], [middel], [hoogst],
      [Respons], [snel], [traag], [snel tot traag], [traag],
      [Excitatie], [nodig], [nodig], [niet nodig], [nodig],
      [Stabiliteit op lange termijn], [laag], [hoog], [hoog], [middel],
      [Self-heating], [ja], [ja], [nee], [ja],
      [Kost], [laag], [laag (film) tot \ hoog (draad)], [middel tot hoog], [laag tot middel],
    )
  },
  caption: [Vergelijking van temperatuursensoren: thermistor, RTD, thermokoppel en halfgeleidersensor],
  label: <fig:L15-overzicht>,
)

De overige examenvragen over temperatuursensoren staan in @ch:examenvragen.
