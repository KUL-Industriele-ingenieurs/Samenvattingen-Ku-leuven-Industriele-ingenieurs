#import "../../school-template.typ": *

// BRON: Slides/15.temperature.pdf | examenvragen 2016, 2017, 2019, 23-24, 25-26 | oefenvragen E14-E16

= Temperatuursensoren <ch:temperatuur>

Geen enkel sensortype heeft tegelijk het hoogste bereik, de beste lineariteit en de snelste respons. Je kiest dus het principe op maat van je toepassing.

== Mechanische thermometers <sec:mech-thermometer>

Mechanische thermometers zetten temperatuur $T$ zonder elektronica om in uitzetting, druk of buiging, maar reageren traag.

*Kwikthermometer:* kwik zet bij opwarming uit over een groot bereik, van $0$ tot $300 degree "C"$ (tot $750 degree "C"$ met stikstof op $30 "bar"$). Door zijn grote volume reageert hij traag ($30$ tot $60 "s"$) en is hij ongeschikt voor een regelkring.

$ Delta V = beta_p V_0 (T - T_0) $

met:
- $Delta V$ --- volumeverandering [$"m"^3$]
- $beta_p = 18 dot 10^(-5) "K"^(-1)$ --- uitzettingscoëfficiënt van kwik bij atmosferische druk
- $V_0$ --- beginvolume [$"m"^3$]
- $T - T_0$ --- temperatuurverschil [K]

*Fluid- en vapor-pressure thermometer:* een gesloten voeler met vloeistof (kwik, ether, petroleum) of verzadigde damp (methaan, ether) bouwt bij opwarming druk $P$ op. Een Bourdon-buis zet die druk om in een wijzerstand of stuurt rechtstreeks een thermostatische klep.

*Bimetal thermometer:* twee metalen met een verschillende uitzettingscoëfficiënt buigen bij opwarming (@fig:L15-bimetaal). Als thermostaat opent of sluit die strip een elektrisch contact (*bang-bang*-regeling). Omdat de strip traag reageert (in minuten), ontstaat *overshoot*. Een *anticipation resistance* (miniatuurverwarmertje) warmt de thermostaat licht voor, zodat hij de verwarming vroeger uitschakelt vóór het setpoint bereikt is (@fig:L15-anticipatie).

#figure(
  image("assets/L15-bimetaal-types.png", width: 90%),
  caption: [Bimetal thermostat en spiraalthermometer],
) <fig:L15-bimetaal>

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 1.2em,
    align: horizon,
    image("assets/L15-onoff.png", width: 90%),
    image("assets/L15-anticipator.png", width: 100%),
  ),
  caption: [Overshoot verkleinen met anticipation resistance],
) <fig:L15-anticipatie>

== Weerstandsthermometers (RTD) <sec:rtd>

Een *RTD* (*resistance temperature detector*) meet temperatuur $T$ via de weerstand $R$ van een zuiver metaal. Hij is een *actieve* sensor en heeft dus excitatie nodig. Platina is het populairst door zijn grote bereik en uitstekende stabiliteit op lange termijn.

#frm(
  "Weerstand van een RTD",
  $R(T) = R_0 (1 + alpha T + beta T^2 + dots)$,
  [Algemeen model voor een metaal. Platina is het populairst.],
)

met:
- $R_0$ --- weerstand bij $0 degree "C"$ [$Omega$]
- $alpha$, $beta$ --- materiaalconstanten [$1 \/ degree "C"$], [$1 \/ degree "C"^2$]
- $T$ --- temperatuur [$degree "C"$]

De opbouw bepaalt het maximale bereik van een platina-RTD (@fig:L15-rtd-types):
- *thin film*: tot $300 degree "C"$
- *wire-wound*: tot $660 degree "C"$
- *coiled* (opgerolde draad): tot $850 degree "C"$

@fig:L15-rtd-tabel vergelijkt platina, nikkel en koper als RTD-metaal.

#figure(
  image("assets/L15-rtd-types.png", width: 100%),
  caption: [Dunne film, wire-wound en opgerolde draad],
) <fig:L15-rtd-types>

#figure(
  table(
    columns: (auto, auto, auto, auto, 1fr),
    align: (left, center, right, center, left),
    table.header([*Metaal*], [*Bereik [°C]*], [*$R_0$ [$Omega$]*], [*$alpha$ [$1\/degree "C"$]*], [*Eigenschappen*]),
    [Platina], [$-200$ tot $850$], [$100$], [$0.00385$], [uitstekende stabiliteit en corrosiebestendigheid, vrij lineair],
    [Nikkel], [$-80$ tot $260$], [$120$], [$0.00672$], [grotere $alpha$, maar matige stabiliteit en lineariteit],
    [Koper], [$-200$ tot $260$], [$9.035$], [$0.00427$], [uitstekende lineariteit, matige corrosiebestendigheid],
  ),
  caption: [Vergelijking van RTD-metalen bij $0 degree "C"$],
) <fig:L15-rtd-tabel>

=== Pt100 en Ni100 <sec:pt100>

Een *Pt100* is een platina-RTD met:
- $100 thin Omega$ bij $0 degree "C"$
- bereik: $-200$ tot $850 degree "C"$
- gevoeligheid: ongeveer $0.385 thin Omega\/degree "C"$
- eerste-ordesysteem met tijdconstante $tau = 0.1$ tot $1 "s"$ ($5$ tot $10$ keer trager met beschermbuis)

#frm(
  "Pt100",
  $R(T) = 100 + 0.390803 thin T - 5.802 dot 10^(-5) thin T^2$,
  [Niet-lineariteit van $3 %$ over $0$--$400 degree "C"$ en $7 %$ over $0$--$700 degree "C"$.],
)

Een *Ni100* heeft ook $100 thin Omega$ bij $0 degree "C"$ en een hogere gevoeligheid ($0.55 thin Omega\/degree "C"$). Zijn bereik is wel kleiner ($-60$ tot $160 degree "C"$) en de curve is krommer.

#frm(
  "Ni100",
  $R(T) = 100 + 0.5485 thin T + 6.65 dot 10^(-4) T^2 \ + 2.805 dot 10^(-9) T^4 - 2 dot 10^(-15) T^6$,
  [Hogere machten nodig omdat nikkel minder lineair is dan platina.],
)

Je werkt het liefst in het bijna lineaire gebied. Dan blijft de gevoeligheid constant en heb je geen complexe veelterminterpolatie nodig om $T$ uit $R$ te bepalen.

@fig:L15-pt100 vergelijkt de gevoeligheid van een Pt100 met de *Seebeck-coëfficiënt* van een thermokoppel type S (@sec:thermokoppel).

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
  caption: [Gevoeligheid van Pt100 versus type S-thermokoppel],
) <fig:L15-pt100>

#table(
  columns: (1fr, 1fr),
  table.header[*Voordelen RTD*][*Nadelen RTD*],
  [eenvoudig en universeel \ goedkoop en vervangbaar],
  [bereik stopt bij $850 degree "C"$ \ absolute nauwkeurigheid beperkt tot $0.4 degree "C"$],
)

=== Self-heating <sec:zelfopwarming>

Je meet de weerstand $R$ door een stroom $I$ door de sensor te sturen. Die stroom ontwikkelt in $R$ een vermogen $P = I^2 R$, waardoor de sensor zichzelf opwarmt en de meting te hoog uitvalt. In een Wheatstonebrug met $R = 100 Omega$ en voeding $V_B = 10 "V"$ loopt al $I_R approx 50 "mA"$ (@fig:L15-pt100-meting). Dat geeft $P = I_R^2 R approx 250 "mW"$, goed voor $7.5 degree "C"$ fout als $10 "mW"$ al $+0.3 degree "C"$ veroorzaakt.

Je beperkt self-heating met:
- koeling
- een lagere voedingsspanning $V_B$
- *stroompulsen* in plaats van een constante stroom (klein gemiddeld vermogen, sensor koelt tussendoor af)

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

    line(top, (2.1, 4.25), stroke: 0.8pt + slate)
    content((2.1, 4.48), text(size: 8.5pt, weight: "bold")[$V_B$])
    line(bot, (2.1, 0.1), stroke: 0.8pt + slate)
    line((1.82, 0.1), (2.38, 0.1), (2.1, -0.25), close: true, fill: white, stroke: 0.8pt + slate)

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

Ook de aansluitkabels veroorzaken een meetfout. De twee kabelweerstanden $L_1$ en $L_2$ staan in serie met de Pt100 (@fig:L15-kabelweerstand). Daardoor meet de brug $R_T + L_1 + L_2$ in plaats van alleen $R_T$. Omdat een Pt100 maar $0.385 thin Omega\/degree "C"$ verandert, geeft $L_1 + L_2 = 10 Omega$ al $10 \/ 0.385 approx 26 degree "C"$ fout.

#figure(
  fig-canvas(length: 0.85cm, {
    import cetz.draw: *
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

Er zijn twee oplossingen:
- *3-draadsmeting* (@sec:sc-2draad): kabelweerstand in sensortak en aangrenzende brugtak heft de offsetfout grotendeels op.
- *4-draadsmeting* (Kelvin, @fig:L15-kelvin): twee draden voeren stroom $I$, twee aparte meetdraden meten spanning $V$ over $R_T$.

Door de meetdraden naar de hoogohmige voltmeter loopt bijna geen stroom, dus valt er geen spanning over hun kabelweerstand. De ampèremeter meet exact $I$ en de voltmeter alleen de spanning over $R_T$. Zo valt elke kabelweerstand weg uit $R_T = V \/ I$ (@sec:sc-bekabeling, @sec:sc-4draad).

#figure(
  fig-canvas(length: 0.85cm, {
    import cetz.draw: *
    let res(a, b, lbl, off) = {
      let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
      let l = calc.sqrt(dx * dx + dy * dy)
      let P(f, n) = (a.at(0) + dx * f - dy / l * n, a.at(1) + dy * f + dx / l * n)
      let m = (0.3, 0.37, 0.43, 0.5, 0.57, 0.63, 0.7)
      line(a, P(0.27, 0), ..m.enumerate().map(((i, f)) => P(f, if calc.even(i) { 0.17 } else { -0.17 })), P(0.73, 0), b)
      content((P(0.5, 0).at(0) + off.at(0), P(0.5, 0).at(1) + off.at(1)), lbl)
    }
    let knoop(p) = circle(p, radius: 0.07, fill: black)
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
  - *Kabelweerstand* elimineer je met een *4-draadsmeting (Kelvin)*. De meetstroom door de sensor verandert niet, dus vier draden lossen self-heating *niet* op.

  Oefenvraag: zie @sec:ex-mc-temperatuur.
]

== Halfgeleidersensoren: thermistoren en junctiesensoren <sec:thermistor>

Halfgeleidersensoren bieden een veel grotere gevoeligheid dan metalen RTD's, maar over een kleiner temperatuurbereik.

*Siliciumweerstand:*
- nominale weerstand: $10 thin Omega$ tot $10 "k"Omega$ ($1$ tot $20 %$ tolerantie)
- bereik: $-65$ tot $200 degree "C"$, lineariteit $plus.minus 0.5 %$
- gevoeligheid: $0.7 thin Omega\/degree "C"$

Door de grote productietolerantie moet je elke siliciumweerstand vooraf kalibreren.

Bij een *PTC-thermistor* (*positive temperature coefficient*) stijgt de weerstand $R$ zeer steil in een klein temperatuurgebied. Wordt de sensor te warm, dan schiet zijn weerstand omhoog en begrenst hij de stroom. Daardoor dient hij als snelle overbelastingsbeveiliging, bijvoorbeeld in motorwikkelingen (selectieparameters: $R$, temperatuurcoëfficiënt, tijdconstante en maximale spanning).

Bij een *NTC-thermistor* (*negative temperature coefficient*) daalt de weerstand $R$ exponentieel als $T$ stijgt, omdat warmte meer vrije ladingsdragers vrijmaakt. Een NTC reageert zeer snel, maar is sterk niet-lineair en heeft een klein bereik ($-40$ tot $100 degree "C"$, $R_(25) = 5$ tot $220 "k"Omega$). Een parallelweerstand $R_"linear"$ in een spanningsdeler met $R_"bias"$ vlakt de curve rond één werkpunt af (@fig:L15-ntc).

#frm(
  "NTC-thermistor",
  $R = R_0 e^(beta (1 / T - 1 / T_0))$,
  [Zeer gevoelig rond één werkpunt, maar sterk niet-lineair en klein bereik.],
)

met:
- $R_0$ --- weerstand bij referentietemperatuur $T_0$ [$Omega$]
- $beta$ --- materiaalconstante (ook $B$-waarde, typisch $3435$ tot $4190 "K"$) [K]
- $T$, $T_0$ --- absolute temperaturen [K] ($T["K"] = T[degree "C"] + 273.15$)

#figure(
  image("assets/L15-ntc.png", width: 9.5cm),
  caption: [Exponentiële NTC-curve en linearisatie met $R_"linear"$ en $R_"bias"$],
  label: <fig:L15-ntc>,
)

=== Junctiesensoren <sec:junctiesensoren>

Een *junctiesensor* gebruikt de basis-emitterspanning $V_(B E)$ van een bipolaire transistor bij constante collectorstroom $I_c$. Hoewel $T$ in de teller staat, daalt $V_(B E)$ met ongeveer $-2 "mV/K"$ omdat de verzadigingsstroom $I_s$ veel sterker met $T$ stijgt.

#frm(
  "Basis-emitterspanning",
  $V_(B E) = (k T) / q ln(I_c / I_s)$,
  [Daalt netto met $T$ door de sterke temperatuurstijging van $I_s$, die ook per transistor verschilt.],
)

met:
- $V_(B E)$ --- basis-emitterspanning [V]
- $T$ --- absolute temperatuur [K]
- $I_c$, $I_s$ --- collectorstroom en verzadigingsstroom [A]
- $k = 1.38 dot 10^(-23) "J/K"$ --- constante van Boltzmann
- $q = 1.602 dot 10^(-19) "C"$ --- elementaire lading

Omdat $I_s$ sterk van $T$ afhangt en per exemplaar verschilt, vergelijk je één transistor met $N$ identieke transistoren in parallel die samen $I_c$ voeren (@fig:L15-junction). In het verschil $Delta V_(B E) = V_(B E) - V_N$ vallen $I_c$ en $I_s$ weg, waardoor de spanning zuiver lineair *stijgt* met $T$.

#frm(
  "PTAT-spanning",
  $Delta V_(B E) = V_(B E) - V_N = (k T) / q ln N$,
  [Proportional to absolute temperature (PTAT): hangt alleen van $T$ in kelvin ($0 "V"$ bij $0 "K"$) en bekende constanten af.],
)

met:
- $Delta V_(B E)$ --- spanningsverschil [V]
- $V_N$ --- basis-emitterspanning van elk van de $N$ parallelle transistoren [V]
- $N$ --- aantal parallelle transistoren [-]

Geïntegreerde junctiesensoren zoals de TMP35 versterken $Delta V_(B E)$ tot $10$ of $20 "mV"\/degree "C"$. Ze werken van $-40$ tot $125 degree "C"$ met een nauwkeurigheid van $plus.minus 2 degree "C"$. Je gebruikt zulke chips standaard op een printplaat om temperatuureffecten van andere sensoren te compenseren.

#figure(
  image("assets/L15-junction.png", width: 7.5cm),
  caption: [Eén transistor tegenover $N$ parallelle transistoren],
  label: <fig:L15-junction>,
)

#examenbox[Herken het verschil tussen de schakeling met 1 transistor en die met $N$ parallelle transistoren (@fig:L15-junction). Je hoeft ze op het examen niet zelf te tekenen.]

== Stralingsthermometrie <sec:stralingsmeting>

Een pyrometer meet de temperatuur $T$ zonder contact door de uitgezonden infrarode straling op te vangen. Volgens de wet van Stefan-Boltzmann stijgt het uitgestraalde vermogen $P$ met $T^4$:

$ P = epsilon sigma A T^4 $

met:
- $P$ --- uitgestraald vermogen [W]
- $epsilon$ --- emissiviteit van het oppervlak [-]
- $sigma = 5.67 dot 10^(-8) "W/(m"^2 "K"^4")"$ --- constante van Stefan-Boltzmann
- $A$ --- stralend oppervlak [$"m"^2$]
- $T$ --- absolute temperatuur [K]

Om $T$ uit $P$ te berekenen moet de pyrometer $epsilon$ kennen, dus een verkeerde emissiviteit is de grootste foutbron. Blinkende metalen ($epsilon approx 0.1$) stralen weinig uit en zijn zo goed als niet meetbaar (geoxideerd staal: $epsilon approx 0.8$).

#table(
  columns: (1fr, 1fr),
  table.header[*Voordelen van een pyrometer*][*Nadelen van een pyrometer*],
  [contactloos, ook voor bewegende voorwerpen \ tot $2500 degree "C"$ \ geschikt voor kleine thermische massa],
  [blinkende voorwerpen niet meetbaar \ meet alleen de oppervlaktetemperatuur],
)

== Thermokoppels <sec:thermokoppel>

Een *thermokoppel* is een *passieve* sensor die temperatuur $T$ rechtstreeks omzet in spanning $V$. Twee verschillende metalen in direct elektrisch contact vormen een *junctie* (solderen hoeft niet). Bij $T > 0 "K"$ ontstaat daarover een spanning door het *Seebeck-effect*:

#frm(
  "Seebeck-spanning",
  $V = alpha_s T$,
  [De coëfficiënt $alpha_s$ hangt af van het metaal en van de temperatuur.],
)

met:
- $V$ --- spanning over de junctie [$mu"V"$]
- $alpha_s$ --- Seebeckcoëfficiënt [$mu"V/K"$]
- $T$ --- temperatuur [K]

Omdat $alpha_s$ zelf met $T$ verandert (@fig:L15-seebeck), is een thermokoppel niet perfect lineair en gebruik je tabellen of curves per type.

#figure(
  image("assets/L15-seebeck.png", width: 12cm),
  caption: [Seebeckcoëfficiënten van metalen en thermokoppels bij 273 K en 300 K],
  label: <fig:L15-seebeck>,
)

=== Meten met een thermokoppel <sec:tk-meten>

Om de junctiespanning $V_(a b)(T_1)$ te meten, moet je de twee metalen A en B aansluiten op een voltmeter. Die aansluitdraden bestaan meestal uit een derde metaal C (koper). Zo ontstaan er in elke opstelling extra overgangen tussen metalen.

*Probleem (twee verschillende extra juncties):* sluit je A en B rechtstreeks aan op de draden van metaal C (@fig:L15-tk-juncties, boven), dan ontstaan de overgangen $V_(c a)$ (tussen C en A) en $V_(b c)$ (tussen B en C). Dat zijn twee *verschillende* metaalparen, dus hun Seebeckspanningen verschillen en heffen elkaar *niet* op, zelfs niet als beide klemmen dezelfde temperatuur hebben.

*Oplossing (twee gelijke extra juncties):* voeg een extra junctie tussen A en B toe (@fig:L15-tk-juncties, onder). Beide draden naar de voltmeter bestaan nu uit metaal A, waardoor beide klemovergangen hetzelfde metaalpaar (C en A) vormen. Loop je met de klok mee door de kring, dan meet de voltmeter de som van vier junctiespanningen:

$ V_m = V_(c a)(T_3) + V_(a b)(T_1) + V_(b a)(T_2) + V_(a c)(T_4) $

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    let dot(pt, kleur) = circle(pt, radius: 0.09, fill: kleur, stroke: 0.7pt + white)

    // --- Boven: Fout (twee verschillende metaalparen bij de voltmeter) ---
    content((0.0, 5.55), anchor: "west", text(size: 8.5pt, weight: "bold", fill: rgb("#B42828"))[Fout: klemmen zijn C–A en B–C (heffen elkaar niet op)])

    // Voltmeter
    line((1.2, 4.95), (1.2, 4.48), stroke: 1.1pt + slate)
    line((1.2, 3.92), (1.2, 3.45), stroke: 1.1pt + slate)
    circle((1.2, 4.2), radius: 0.28, fill: white, stroke: 1.0pt + slate)
    content((1.2, 4.2), text(size: 8.5pt, weight: "bold")[$V$])
    content((0.55, 4.2), text(size: 8.5pt)[$V_m$])

    // Draden metaal C (lei)
    line((1.2, 4.95), (4.0, 4.95), stroke: 1.6pt + slate)
    line((1.2, 3.45), (4.0, 3.45), stroke: 1.6pt + slate)
    content((2.6, 5.2), text(size: 7.5pt, fill: slate)[Metaal C (koper)])
    content((2.6, 3.2), text(size: 7.5pt, fill: slate)[Metaal C (koper)])

    // Draden metaal A (blauw) en B (oranje)
    line((4.0, 4.95), (6.4, 4.95), (7.1, 4.2), stroke: 1.6pt + schoolBlue)
    line((4.0, 3.45), (6.4, 3.45), (7.1, 4.2), stroke: 1.6pt + schoolOrange)
    content((5.3, 5.2), text(size: 7.5pt, fill: schoolBlue, weight: "bold")[Metaal A])
    content((5.3, 3.2), text(size: 7.5pt, fill: rgb("#B04A00"), weight: "bold")[Metaal B])

    // Junctiepunten
    dot((4.0, 4.95), slate)
    content((4.0, 4.62), text(size: 7.3pt, fill: slate)[$V_(c a)$])
    dot((4.0, 3.45), slate)
    content((4.0, 3.78), text(size: 7.3pt, fill: slate)[$V_(b c)$])
    dot((7.1, 4.2), rgb("#B42828"))
    content((7.35, 4.2), anchor: "west", text(size: 7.5pt)[Junctie $T_1$ ($V_(a b)$)])

    // --- Onder: Goed (twee keer C–A en twee keer A–B) ---
    content((0.0, 2.55), anchor: "west", text(size: 8.5pt, weight: "bold", fill: rgb("#00756A"))[Goed: beide klemmen zijn C–A (vallen weg bij $T_3 = T_4$)])

    // Voltmeter
    line((1.2, 1.95), (1.2, 1.28), stroke: 1.1pt + slate)
    line((1.2, 0.72), (1.2, 0.05), stroke: 1.1pt + slate)
    circle((1.2, 1.0), radius: 0.28, fill: white, stroke: 1.0pt + slate)
    content((1.2, 1.0), text(size: 8.5pt, weight: "bold")[$V$])
    content((0.55, 1.0), text(size: 8.5pt)[$V_m$])

    // Draden metaal C (lei)
    line((1.2, 1.95), (4.0, 1.95), stroke: 1.6pt + slate)
    line((1.2, 0.05), (4.0, 0.05), stroke: 1.6pt + slate)
    content((2.6, 2.2), text(size: 7.5pt, fill: slate)[Metaal C (koper)])
    content((2.6, -0.2), text(size: 7.5pt, fill: slate)[Metaal C (koper)])

    // Draden metaal A (blauw)
    line((4.0, 1.95), (6.4, 1.95), (7.1, 1.5), stroke: 1.6pt + schoolBlue)
    line((4.0, 0.05), (6.4, 0.05), (7.1, 0.5), stroke: 1.6pt + schoolBlue)
    content((5.3, 2.2), text(size: 7.5pt, fill: schoolBlue, weight: "bold")[Metaal A])
    content((5.3, -0.2), text(size: 7.5pt, fill: schoolBlue, weight: "bold")[Metaal A])

    // Draad metaal B (oranje) tussen de twee juncties
    line((7.1, 1.5), (6.1, 1.5), (6.1, 0.5), (7.1, 0.5), stroke: 1.6pt + schoolOrange)
    content((5.85, 1.0), anchor: "east", text(size: 7.5pt, fill: rgb("#B04A00"), weight: "bold")[Metaal B])

    // Richtingspijl (met de klok mee)
    line((2.0, 1.52), (3.1, 1.52), mark: (end: ">", fill: slate), stroke: 0.7pt + slate)
    content((2.55, 1.28), text(size: 7pt, fill: slate)[sommeer →])

    // Junctiepunten met spanning en temperatuur
    dot((4.0, 1.95), slate)
    content((4.0, 1.62), text(size: 7.3pt, fill: slate)[$V_(c a)(T_3)$])
    dot((4.0, 0.05), slate)
    content((4.0, 0.38), text(size: 7.3pt, fill: slate)[$V_(a c)(T_4)$])
    dot((7.1, 1.5), rgb("#00756A"))
    content((7.35, 1.5), anchor: "west", text(size: 7.5pt)[Junctie $T_1$: $V_(a b)(T_1)$])
    dot((7.1, 0.5), rgb("#00756A"))
    content((7.35, 0.5), anchor: "west", text(size: 7.5pt)[Junctie $T_2$: $V_(b a)(T_2)$])
  }),
  caption: [Kleurcode: metaal A (blauw), metaal B (oranje) en voltmeterdraden van metaal C (grijs). Alleen onderaan vormen beide klemmen hetzelfde metaalpaar C–A.],
  label: <fig:L15-tk-juncties>,
)

Uit die som van vier juncties volgen twee basisregels:

1. *Gelijke klemtemperaturen:* houd beide aansluitklemmen op *dezelfde temperatuur* ($T_3 = T_4$). Omdat je de tweede klem in omgekeerde richting passeert (A naar C in plaats van C naar A), geldt $V_(a c)(T_4) = -V_(c a)(T_3)$. Beide termen vallen dus exact tegen elkaar weg.
2. *Verschilmeting:* ook de tweede junctie tussen A en B passeer je omgekeerd (B naar A), waardoor $V_(b a)(T_2) = -V_(a b)(T_2)$. Je meet daardoor altijd het *verschil* tussen beide juncties (@fig:L15-tk-twee):

#frm(
  "Gemeten spanning",
  $V_m = V_(a b)(T_1) + V_(b a)(T_2) = V_(a b)(T_1) - V_(a b)(T_2)$,
  [De spanning hangt enkel af van het temperatuurverschil $T_1 - T_2$. Wil je $T_1$ kennen, dan moet je de referentietemperatuur $T_2$ dus altijd kennen.],
)

met:
- $V_m$ --- gemeten spanning [V]
- $V_(a b)(T_1)$ --- junctiespanning van A naar B op meettemperatuur $T_1$ [V]
- $V_(b a)(T_2)$ --- junctiespanning van B naar A op referentietemperatuur $T_2$ [V]

In essentie is $V_m$ evenredig met $T_1 - T_2$. Dat de Seebeckcoëfficiënt $alpha_s$ licht verandert met $T$, maakt de curve niet exact lineair, maar verandert dat principe niet.

#figure(
  image("assets/L15-tk-twee.png", width: 8cm),
  caption: [Twee juncties en twee aansluitklemmen],
  label: <fig:L15-tk-twee>,
)

=== Types <sec:tk-types>

Het gestandaardiseerde metaalpaar bepaalt het bereik, de gevoeligheid en de kostprijs (@fig:L15-tk-types):
- type K (NiCr-NiAl, $approx 40 mu"V"\/degree "C"$): vrij lineair en groot bereik tot $1200 degree "C"$ (type N lijkt daarop)
- type T (koper-constantaan): nauwkeurig tot $plus.minus 1 degree "C"$ en bruikbaar tot $-200 degree "C"$
- type J (ijzer-constantaan): goedkoopst
- type E: het gevoeligst
- types S, R en B (platina): hoge temperaturen, duur, weinig gevoelig en niet lineair
- type C (wolfraam-renium): tot ongeveer $2300 degree "C"$

#figure(
  image("assets/L15-tk-types.png", width: 13.0cm),
  caption: [Types thermokoppels: bereik, gevoeligheid en eigenschappen],
  label: <fig:L15-tk-types>,
)

=== Cold junction reference <sec:koude-las>

De meetjunctie op $T_1$ heet de *hot junction*, de referentiejunctie op $T_2$ de *cold junction* (@fig:L15-koudelas-principe). Omdat het thermokoppel alleen het verschil meet, moet je $T_2$ kennen en altijd optellen bij het omgerekende temperatuurverschil:

$ U = S (T_1 - T_2) quad arrow.r.double quad T_1 = U / S + T_2 $

met:
- $U$ --- gemeten spanning [V]
- $S$ --- gevoeligheid van het thermokoppel [$"V/"degree"C"$]
- $T_1$, $T_2$ --- temperatuur van hot junction en cold junction [$degree "C"$]

Meet je bijvoorbeeld $U = 11.3 "mV"$ met type K ($S = 41 thin mu"V/"degree"C"$) bij $T_2 = 25 degree "C"$? Dan geeft $U \/ S = 275 degree "C"$, zodat $T_1 = 275 + 25 = 300 degree "C"$.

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

Er zijn twee manieren om $T_2$ te kennen:
- *IJsbad:* houdt $T_2$ vast op $0 degree "C"$ (@fig:L15-koudelas-ijs), nauwkeurig maar onhandig buiten een labo.
- *Compensatie:* een aparte sensor op een *isotherm blok* meet $T_2$ (@fig:L15-koudelas-sensor, @fig:L15-koudelas-blok).

Op een goed warmtegeleidend isotherm blok hebben beide koperovergangen dezelfde temperatuur $T_2$, zodat het koper wegvalt en ze één referentiejunctie op $T_2$ vormen. De compensatieschakeling maakt $V_"comp" = V(T_2) - V(0 degree "C")$, zodat de uitgang overeenkomt met een meting met een ijsbad op $0 degree "C"$:

$ V_"out" = V(T_1) - V(T_2) + V_"comp" = V(T_1) - V(0 degree "C") $

met:
- $V_"out"$ --- gecompenseerde uitgangsspanning [V]
- $V(T)$ --- thermokoppelspanning bij temperatuur $T$ [V]
- $V_"comp"$ --- compensatiespanning uit de sensor op het isotherme blok [V]

#grid(
  columns: (1fr, 1fr),
  gutter: 1.2em,
  align: horizon,
  [#figure(
    image("assets/L15-koudelas-ijs.png", width: 100%),
    caption: [Referentielas in een ijsbad],
    label: <fig:L15-koudelas-ijs>,
  )],
  [#figure(
    image("assets/L15-koudelas-sensor.png", width: 100%),
    caption: [Compensatie met aparte sensor],
    label: <fig:L15-koudelas-sensor>,
  )],
)

#figure(
  image("assets/L15-koudelas-blok.png", width: 6.5cm),
  caption: [Draden op een isotherm blok],
  label: <fig:L15-koudelas-blok>,
)

#examenbox[Herken het basisprincipe en de opstellingen voor cold junction compensation (@fig:L15-tk-twee, @fig:L15-koudelas-ijs en @fig:L15-koudelas-sensor). Vergeet bij berekeningen nooit $T_2$ op te tellen: $T_1 = U / S + T_2$.]

#table(
  columns: (1fr, 1fr),
  table.header[*Voordelen van een thermokoppel*][*Nadelen van een thermokoppel*],
  [eenvoudig, universeel, goedkoop en vervangbaar \ tot $1700 degree "C"$ (speciale types hoger) \ explosieveilig met transmitter in de kop],
  [minder geschikt voor lage temperaturen \ nauwkeurige bekabeling is duur],
)

Bij lage temperaturen en slechte bekabeling verdrinkt de kleine millivoltspanning gemakkelijk in de ruis.

#examenbox[De uitgangsspanning van een thermokoppel is in essentie evenredig met het *temperatuurverschil* $T_1 - T_2$ tussen de twee juncties (niet met de absolute temperatuur). Dat $alpha_s$ met $T$ verandert, verandert dat werkingsprincipe niet. Oefenvraag: zie @sec:ex-mc-temperatuur.]

== Vergelijking van temperatuursensoren <sec:temp-vergelijking>

@fig:L15-overzicht zet de vier belangrijkste industriële types naast elkaar. Voor industrieel gebruik telt vooral de stabiliteit op lange termijn, waar RTD's en thermokoppels het best scoren.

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
  caption: [Vergelijking van de vier belangrijkste temperatuursensoren],
) <fig:L15-overzicht>

De overige examenvragen over temperatuursensoren staan in @ch:examenvragen.
