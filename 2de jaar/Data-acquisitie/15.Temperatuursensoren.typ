#import "../../school-template.typ": *

// BRON: Slides/14.temperature.pdf | transcript Eng 9 (vanaf 1:04) en Eng 10 | examenvragen 2016, 2017, 2019, 23-24, 25-26 | oefenvragen E14-E16

// --- Tekenhulp voor de 2-, 3- en 4-draadsschema's (slidefiguren onduidelijk) ---
// Weerstand als rechthoek midden op de lijn a-b (horizontaal of verticaal).
#let _wst(a, b, lbl, off, kleur: slate, lijn: none, anker: "center") = {
  import cetz.draw: *
  let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
  let hor = a.at(1) == b.at(1)
  let (w, h) = if hor { (0.36, 0.14) } else { (0.14, 0.36) }
  line(a, b, stroke: if lijn != none { lijn } else { 0.9pt + slate })
  rect((m.at(0) - w, m.at(1) - h), (m.at(0) + w, m.at(1) + h), fill: white, stroke: 0.9pt + kleur)
  content((m.at(0) + off.at(0), m.at(1) + off.at(1)), text(size: 8pt, fill: kleur, lbl), anchor: anker)
}
#let _punt(p, kleur: slate) = cetz.draw.circle(p, radius: 0.075, fill: kleur, stroke: none)
#let _klem(p) = cetz.draw.circle(p, radius: 0.07, fill: white, stroke: 0.8pt + slate)
#let _stroomloos = (paint: schoolBlue, dash: "dashed", thickness: 0.9pt)
#let _t(p, body, kleur: black, anker: "center", maat: 8pt) = cetz.draw.content(p, text(size: maat, fill: kleur, body), anchor: anker)
// Linkerhelft van de brug met voeding en massa, rechts R3 tot knoop D.
#let _brug-basis(yd) = {
  import cetz.draw: *
  line((0, 4.2), (2.6, 4.2), stroke: 0.9pt + slate)
  line((1.3, 4.2), (1.3, 4.5), stroke: 0.9pt + slate)
  _t((1.3, 4.72), $V_B$)
  _wst((0, 4.2), (0, 2.1), $R_1$, (-0.25, 0), anker: "east")
  _wst((0, 2.1), (0, 0), $R_2$, (-0.25, 0), anker: "east")
  _wst((2.6, 4.2), (2.6, yd), $R_3$, (0.25, 0), anker: "west")
  line((0, 0), (2.6, 0), stroke: 0.9pt + slate)
  line((1.3, 0), (1.3, -0.2), stroke: 0.9pt + slate)
  line((1.05, -0.2), (1.55, -0.2), stroke: 1.2pt + slate)
  _punt((0, 2.1))
}

= Temperatuursensoren <ch:temperatuur>

In de industrie meet je temperatuur met vier soorten elektrische sensoren: de *RTD* (metaalweerstand), de *thermistor* (halfgeleiderweerstand), de *junctiesensor* (transistor) en het *thermokoppel* (twee metalen). Alleen het thermokoppel wekt zelf een spanning op. De andere drie hebben een stroom nodig en warmen daardoor zichzelf op.

== Mechanische thermometers <sec:mech-thermometer>

Een mechanische thermometer zet temperatuur zonder elektronica om in uitzetting, druk of verbuiging. Hij reageert wel traag.

*Kwikthermometer:* kwik zet uit van $0$ tot $300 "°C"$, en tot $750 "°C"$ met stikstof op $30 "bar"$ erboven. Met $30$ tot $60 "s"$ reactietijd is hij te traag voor een regelkring.

$ Delta V = beta_p V_0 (T - T_0) $

met $beta_p = 18 dot 10^(-5) "K"^(-1)$ de uitzettingscoëfficiënt van kwik en $V_0$ het volume bij $T_0$ [m#super[3]].

*Fluid- en vapor-pressure thermometer:* een gesloten voeler met vloeistof of verzadigde damp bouwt druk op bij opwarming. Die druk draait via een Bourdon-buis een wijzer of bedient rechtstreeks een thermostatische klep.

*Bimetaal:* twee op elkaar bevestigde metalen zetten verschillend uit, waardoor de strip krom trekt en een contact opent (@fig:L15-bimetaal, links). In een spiraal of helix wordt de verplaatsing groot genoeg voor een wijzer.

#figure(
  grid(columns: (1fr, 1fr), column-gutter: 0.6cm, align: horizon + center,
    image("assets/L15-bimetaal-contact.png", width: 100%),
    image("assets/L15-aanuit.png", width: 100%),
  ),
  caption: [Links het bimetaalcontact, rechts de overshoot van een bang-bangregeling],
) <fig:L15-bimetaal>

Als thermostaat kent het bimetaal enkel aan of uit (*bang-bang*). Omdat het pas na minuten reageert, schiet de temperatuur door (*overshoot*). Een *anticipation resistance* is een klein verwarmertje dat de strip extra opwarmt, zodat de verwarming al vóór het setpoint uitschakelt. De schommeling blijft, maar wordt ongeveer half zo groot (@fig:L15-anticipator).

#figure(
  grid(columns: 2, column-gutter: 0.6cm, align: horizon + center,
    image("assets/L15-onoff.png", width: 4.9cm),
    image("assets/L15-anticipator.png", width: 6.0cm),
  ),
  caption: [Met anticipation resistance (*cooling anticipator*) blijft $T$ dichter bij de set value],
) <fig:L15-anticipator>

== Weerstandsthermometer (RTD) <sec:rtd>

De weerstand van een zuiver metaal stijgt met de temperatuur. Een *RTD* (*resistance temperature detector*) is een metaaldraad waarvan je die weerstand meet. Hij is *actief*, want zonder meetstroom krijg je geen signaal.

#frm(
  "Weerstand van een RTD",
  $R(T) = R_0 (1 + alpha T + beta T^2 + dots)$,
  [met $R_0$ de weerstand bij $0 "°C"$ [$Omega$], $alpha$ [$1\/"°C"$] en $beta$ [$1\/"°C"^2$] materiaalconstanten en $T$ de temperatuur [$"°C"$].],
)

*Platina* is de standaard door zijn stabiliteit en bereik, ook al is nikkel gevoeliger (@fig:L15-rtd-tabel).

#figure(
  table(
    columns: 7,
    align: (left, center, center, center, center, center, center),
    table.header([*Metaal*], [*Bereik [$"°C"$]*], [*$R_0$ [$Omega$]*], [*$alpha$ [$1\/"°C"$]*], [*Stabiliteit*], [*Corrosie*], [*Lineariteit*]),
    [Platina], [$-200$ tot $850$], [$100$], [$0.00385$], [excellent], [excellent], [good],
    [Nikkel], [$-80$ tot $260$], [$120$], [$0.00672$], [fair], [good], [fair],
    [Koper], [$-200$ tot $260$], [$9.035$], [$0.00427$], [good], [fair], [excellent],
  ),
  caption: [RTD-metalen vergeleken (corrosie = weerstand tegen corrosie)],
) <fig:L15-rtd-tabel>

De bouw bepaalt hoe heet een platina-RTD mag worden. Zit het platina vast aan een drager die anders uitzet, dan verandert $R$ ook door rek. Hoe vrijer de draad ligt, hoe hoger de grens (@fig:L15-rtd-types).

#figure(
  grid(columns: (7.6cm, 5.4cm, 3.8cm), column-gutter: 0.35cm, row-gutter: 0.25cm, align: horizon + center,
    [*Thin film* ($< 300 "°C"$)], [*Wire-wound* ($< 660 "°C"$)], [*Coiled* ($< 850 "°C"$)],
    image("assets/L15-rtd-film.png", width: 100%), image("assets/L15-rtd-draad.png", width: 100%), image("assets/L15-rtd-spiraal.png", width: 100%),
  ),
  caption: [Drie uitvoeringen van een platina-RTD],
) <fig:L15-rtd-types>

=== Pt100 en Ni100 <sec:pt100>

Een *Pt100* is een platina-RTD van $100 thin Omega$ bij $0 "°C"$. Elke graad geeft er ongeveer $0.385 thin Omega$ bij.

#frm(
  "Pt100",
  $R(T) = 100 + 0.390803 thin T - 5.802 dot 10^(-5) thin T^2$,
  [met $T$ de temperatuur [$"°C"$] en $R$ de weerstand [$Omega$].],
)

#wrap-figure(
  image("assets/L15-pt100-ni100.png", width: 8.9cm),
  caption: [Pt100 buigt licht af, Ni100 is steiler],
  label: <fig:L15-pt100>,
  width: 8.4cm,
)[
  De curve buigt licht naar beneden (@fig:L15-pt100). Reken je met een rechte, dan maak je tot *3 %* fout over $0$ tot $400 "°C"$ en *7 %* over $0$ tot $700 "°C"$. Voor een nauwkeurige meting lost software $T$ op uit de formule en kiest ze de oplossing binnen het meetbereik.

  Een Pt100 is een *eersteordesysteem* met tijdconstante $tau = 0.1$ tot $1 "s"$. Een beschermbuis maakt hem $5$ tot $10$ keer trager.

  Een *Ni100* is gevoeliger ($0.55 thin Omega\/"°C"$), maar werkt enkel van $-60$ tot $160 "°C"$ en is krommer.
]

#frm(
  "Ni100",
  $R(T) = 100 + 0.5485 thin T + 6.65 dot 10^(-4) T^2 \ + 2.805 dot 10^(-9) T^4 - 2 dot 10^(-15) T^6$,
  [met $T$ de temperatuur [$"°C"$] en $R$ de weerstand [$Omega$].],
)

*Voordelen:*
- *Universeel:* eenvoudig, economisch en herbruikbaar
- *Stabiel:* ook op lange termijn

*Nadelen:*
- *Begrensd bereik:* maximaal $850 "°C"$
- *Absolute nauwkeurigheid:* beperkt tot $0.4 "°C"$

=== Self-heating <sec:zelfopwarming>

#wrap-figure(
  image("assets/L15-selfheating-brug.png", width: 6.8cm),
  caption: [De meetstroom $I_R$ warmt de sensor $R + Delta R$ op],
  label: <fig:L15-pt100-meting>,
  width: 5.4cm,
)[
  De meetstroom ontwikkelt warmte in de sensor, waardoor de Pt100 zijn eigen opwarming meemeet en een te hoge temperatuur geeft. In een brug met vier weerstanden $R = 100 thin Omega$ en $V_B = 10 "V"$ (@fig:L15-pt100-meting) loopt door de sensortak:
  $ I_R = V_B / (2 R) = 10 / 200 = 50 "mA" $
  Het vermogen in de sensor is dan:
  $ P = I_R^2 R = 0.05^2 dot 100 = 250 "mW" $
  Als $10 "mW"$ de sensor al $0.3 "°C"$ opwarmt, geeft $250 "mW"$ ongeveer $7.5 "°C"$ fout.
]

Je beperkt self-heating op drie manieren:
- *Koelen:* de sensor geeft zijn warmte sneller af
- *Lagere $V_B$:* minder stroom, maar ook een kleiner signaal
- *Stroompulsen:* enkel stroom tijdens de meting, daartussen koelt hij af

=== Kabelweerstand <sec:kabelweerstand>

Elke draad naar de sensor heeft zelf een weerstand $R_L$, en de brug ziet die als een temperatuurstijging. Een Pt100 bestaat daarom met twee, drie of vier draden.

#wrap-figure(
  fig-canvas(length: 0.78cm, {
    import cetz.draw: *
    _brug-basis(2.1)
    line((0, 2.1), (0.75, 2.1), stroke: 0.9pt + slate)
    line((1.85, 2.1), (2.6, 2.1), stroke: 0.9pt + slate)
    _klem((0.75, 2.1)); _klem((1.85, 2.1)); _punt((2.6, 2.1))
    _t((1.3, 2.1), $V_"out"$)
    _wst((2.6, 2.1), (5.4, 2.1), $R_L$, (0, 0.4), kleur: schoolOrange)
    _wst((2.6, 0), (5.4, 0), $R_L$, (0, -0.52), kleur: schoolOrange)
    _wst((5.4, 2.1), (5.4, 0), $R_T$, (0.25, 0), kleur: schoolBlue, anker: "west")
  }),
  caption: [2 draden: beide $R_L$ in dezelfde tak als $R_T$],
  label: <fig:L15-kabelweerstand>,
  width: 6.4cm,
)[
  *2 draden.* Beide draden staan in serie met $R_T$ (@fig:L15-kabelweerstand), dus de brug ziet $R_T + 2 R_L$. Zijn de draden samen $10 thin Omega$, dan is de fout:
  $ Delta T = (2 R_L) / (0.385 thin Omega\/"°C") = 10 / 0.385 approx 26 "°C" $
  Zelfs met tien keer minder draadweerstand blijft er $2$ tot $3 "°C"$ over. Dit is dus enkel goed voor een goedkope, onnauwkeurige meting.
]

#wrap-figure(
  fig-canvas(length: 0.78cm, {
    import cetz.draw: *
    _brug-basis(2.9)
    line((0, 2.1), (0.75, 2.1), stroke: 0.9pt + slate)
    _klem((0.75, 2.1)); _klem((1.85, 1.7))
    _t((1.3, 1.95), $V_"out"$)
    _wst((2.6, 2.9), (5.6, 2.9), $R_L$, (0, 0.4), kleur: schoolOrange)
    _wst((1.95, 1.7), (4.9, 1.7), $R_L$, (0, -0.5), kleur: schoolBlue, lijn: _stroomloos)
    line((4.9, 1.7), (5.6, 2.6), stroke: _stroomloos)
    _t((3.95, 2.2), $I = 0$, kleur: schoolBlue)
    _wst((2.6, 0), (5.6, 0), $R_L$, (0, 0.4), kleur: schoolOrange)
    line((5.6, 2.9), (5.6, 2.4), stroke: 0.9pt + slate)
    _wst((5.6, 2.4), (5.6, 0), $R_T$, (0.25, 0), kleur: schoolBlue, anker: "west")
    _punt((5.6, 2.6))
  }),
  caption: [3 draden: één $R_L$ boven en één $R_L$ onder het meetpunt],
  label: <fig:L15-driedraads>,
  width: 6.6cm,
)[
  *3 draden.* De derde draad verplaatst het meetpunt van de brug naar de sensor zelf (@fig:L15-driedraads). De bovenste $R_L$ hoort nu bij $R_3$ en de onderste bij $R_T$. De brug vergelijkt enkel hun verhouding:
  $ (R_T + R_L) / (R_3 + R_L) $
  Bij $R_T = R_3$ valt $R_L$ volledig weg, daarbuiten blijft een kleine fout. De meetdraad (stippellijn) is stroomloos, dus daar valt geen spanning over.
]

#wrap-figure(
  fig-canvas(length: 0.78cm, {
    import cetz.draw: *
    line((0, 1.5), (0, 3.4), stroke: 0.9pt + slate)
    line((0, 1.5), (0, -0.4), stroke: 0.9pt + slate)
    circle((0, 1.5), radius: 0.32, fill: white, stroke: 0.9pt + slate)
    line((0, 1.28), (0, 1.74), mark: fig-pijl-enkel, stroke: fig-lijn)
    _t((-0.42, 1.5), $I$, anker: "east")
    line((0, 3.4), (1.6, 3.4), stroke: 0.9pt + slate)
    circle((0.9, 3.4), radius: 0.3, fill: white, stroke: 0.9pt + slate)
    _t((0.9, 3.4), [A])
    _wst((1.6, 3.4), (5.6, 3.4), $R_L$, (0, 0.4), kleur: schoolOrange)
    _wst((0, -0.4), (5.6, -0.4), $R_L$, (0, -0.52), kleur: schoolOrange)
    _wst((1.6, 2.4), (5.6, 2.4), $R_L$, (0, 0.38), kleur: schoolBlue, lijn: _stroomloos)
    _wst((1.6, 0.6), (5.6, 0.6), $R_L$, (0, -0.5), kleur: schoolBlue, lijn: _stroomloos)
    line((1.6, 2.4), (1.6, 0.6), stroke: _stroomloos)
    circle((1.6, 1.5), radius: 0.32, fill: white, stroke: 0.9pt + schoolBlue)
    _t((1.6, 1.5), [V], kleur: schoolBlue)
    _t((3.6, 1.5), $I = 0$, kleur: schoolBlue)
    line((5.6, 3.4), (5.6, 2.4), stroke: 0.9pt + slate)
    line((5.6, 0.6), (5.6, -0.4), stroke: 0.9pt + slate)
    _wst((5.6, 2.4), (5.6, 0.6), $R_T$, (0.25, 0), kleur: schoolBlue, anker: "west")
    _punt((5.6, 2.4)); _punt((5.6, 0.6))
  }),
  caption: [4 draden: aparte stroom- en meetdraden],
  label: <fig:L15-kelvin>,
  width: 6.4cm,
)[
  *4 draden (Kelvin).* Twee draden voeren de stroom, twee andere meten de spanning vlak aan $R_T$ (@fig:L15-kelvin). De voltmeter is hoogohmig, dus door de meetdraden loopt bijna geen stroom en valt er geen spanning over hun $R_L$. De stroom $I$ is overal in de serieketen gelijk, waardoor ook de $R_L$ van de stroomdraden niet stoort:
  $ R_T = V / I $
  Dit is de nauwkeurigste methode, maar ook de duurste, omdat je $V$ én $I$ meet.
]

#waarschuwing(title: "Self-heating of kabelweerstand?")[
  Vier draden lossen self-heating *niet* op, want er loopt nog evenveel stroom door de sensor. Daarvoor dienen stroompulsen. Oefenvraag: zie @sec:ex-mc-temperatuur.
]

=== Onzekerheid van een Pt100-meting <sec:pt100-onzekerheid>

De Pt100 zet $T$ om in een weerstand $R$, en een meetmodule maakt daar een getal $N$ van. Je rekent de sensorfout dus eerst om van kelvin naar ohm, met de foutenvoortplanting uit @sec:tolerantie.

#oefening(title: "Onzekerheid van een Pt100-keten")[
  *Gegeven:* een Pt100 met meetbereik $-40$ tot $150 "°C"$ en datasheetfout $plus.minus (0.15 + 0.002 thin T) "K"$.

  *Gevraagd:* de standaardafwijking $sigma_R$ van de weerstand in het slechtste geval.

  *Oplossing:* de fout groeit met $T$, dus het slechtste geval is $T = 150 "°C"$. Een foutband deel je door $sqrt(3)$:
  $ sigma_T = (0.15 + 0.002 dot 150) / sqrt(3) = 0.26 "K" $
  De gevoeligheid is de afgeleide van de Pt100-formule:
  $ (partial R) / (partial T) = 0.390803 - 2 dot 5.802 dot 10^(-5) dot 150 = 0.373 thin Omega\/"K" $
  De foutenvoortplanting geeft dan:
  $ sigma_R = (partial R) / (partial T) sigma_T = 0.373 dot 0.26 = 0.097 thin Omega $
]

De meetmodule voegt daar haar eigen variantie aan toe. Op het examen krijg je de datasheet van de sensor of die van de transmitter, niet beide samen. Levert een transmitter een digitale telwaarde, dan neem je een halve count als afrondfout, die je door $sqrt(3)$ deelt voor de standaardafwijking.

== Halfgeleidersensoren <sec:thermistor>

Een halfgeleider verandert veel sterker met de temperatuur dan een metaal, maar werkt in een kleiner gebied.

*Siliciumweerstand.* Hij is goedkoop en bijna lineair ($plus.minus 0.5 %$) van $-65$ tot $200 "°C"$, met ongeveer $0.7 thin Omega\/"°C"$. Hij bestaat van $10 thin Omega$ tot $10 "k"Omega$. De tolerantie is $1$ tot $20 %$, dus moet je elk exemplaar kalibreren.

=== Thermistoren: PTC en NTC <sec:ptc-ntc>

Een *thermistor* is een weerstand uit keramiek of polymeer. Hij reageert het snelst van alle types, maar is te krom voor een precieze meting over een groot gebied.

*PTC* (*positive temperature coefficient*). De weerstand stijgt zeer steil in een smal temperatuurgebied (@fig:L15-ptc, links). Dat maakt hem geschikt als *beveiliging* in een motorwikkeling: blokkeert de motor, dan warmt de wikkeling in minder dan een seconde op, schiet de weerstand omhoog en daalt de stroom vanzelf (rechts).

Je kiest hier een PTC en geen Pt100, omdat een PTC snel en steil reageert en je niet exact wilt meten maar enkel tijdig wilt uitschakelen. Je kiest een PTC op weerstand, temperatuurcoëfficiënt, tijdconstante en maximale spanning.

#figure(
  grid(columns: (6.3cm, 8.6cm), column-gutter: 0.8cm, align: horizon + center,
    image("assets/L15-ptc-ntc.png", width: 100%), image("assets/L15-ptc-motor.png", width: 100%)),
  caption: [Links stijgt de PTC en daalt de NTC, rechts beschermt een PTC in serie de motor],
) <fig:L15-ptc>

*NTC* (*negative temperature coefficient*). Warmte maakt extra ladingsdragers vrij, waardoor de weerstand exponentieel daalt.

#frm(
  "NTC-thermistor",
  $R = R_0 e^(beta (1 / T - 1 / T_0))$,
  [met $R_0$ de weerstand bij $T_0$ [$Omega$], $beta$ de materiaalconstante ($3435$ tot $4190 "K"$) en $T$, $T_0$ absolute temperaturen [K] ($T["K"] = T["°C"] + 273.15$).],
)

Een NTC werkt van $-40$ tot $100 "°C"$, met $5$ tot $220 "k"Omega$ bij $25 "°C"$. Om hem lineairder te maken zet je een vaste weerstand $R_"linear"$ parallel en vorm je met $R_"bias"$ een spanningsdeler (@fig:L15-ntc). Bij lage $T$ is de NTC zo groot dat $R_"linear"$ de deler bepaalt, waardoor het steile stuk afvlakt.

#figure(
  image("assets/L15-ntc.png", width: 9.0cm),
  caption: [De NTC alleen (blauw) en de uitgang $V_"out"$ van de spanningsdeler (rood)],
) <fig:L15-ntc>

=== Junctiesensor <sec:junctiesensoren>

De spanning tussen basis en emitter van een transistor hangt af van de temperatuur. Eén transistor is geen goede thermometer, het *verschil* tussen twee transistorgroepen wel.

*Stap 1: één transistor.* Bij een collectorstroom $I_c$ is de basis-emitterspanning:

#frm(
  "Basis-emitterspanning",
  $V_(B E) = (k T) / q ln(I_c / I_s)$,
  [met $T$ de absolute temperatuur [K], $I_c$ de collectorstroom [A], $I_s$ de verzadigingsstroom [A] (de schaalfactor in $I_c = I_s e^(q V_(B E) \/ (k T))$), $k = 1.38 dot 10^(-23) "J/K"$ de constante van Boltzmann en $q = 1.602 dot 10^(-19) "C"$ de elementaire lading.],
)

*Stap 2: het probleem.* $V_(B E)$ daalt met ongeveer $2 "mV/K"$, hoewel $T$ in de teller staat. De verzadigingsstroom $I_s$ in de logaritme stijgt namelijk veel sterker met de temperatuur en overheerst. $I_s$ verschilt bovendien per transistor, dus kun je $T$ niet zuiver uit $V_(B E)$ aflezen.

#figure(
  image("assets/L15-junction.png", width: 9.5cm),
  caption: [Zelfde totale stroom $I_c$, verdeeld over 1 of $N$ transistoren],
) <fig:L15-junction>

*Stap 3: een tweede groep.* Stuur dezelfde stroom $I_c$ door $N$ identieke transistoren in parallel (@fig:L15-junction). Elke transistor krijgt dan $I_c \/ N$, dus is zijn spanning kleiner:

$ V_N = (k T) / q ln(I_c / (N I_s)) $

*Stap 4: trek af.* Beide groepen zitten op dezelfde chip en hebben dus dezelfde $T$ en $I_s$:

$ Delta V_(B E) = V_(B E) - V_N = (k T) / q [ln(I_c / I_s) - ln(I_c / (N I_s))] $

In het quotiënt van beide argumenten vallen $I_c$ en $I_s$ weg:

#frm(
  "PTAT-spanning",
  $Delta V_(B E) = (k T) / q ln N$,
  [met $T$ de absolute temperatuur [K], $N$ het aantal parallelle transistoren [-], $k$ de constante van Boltzmann en $q$ de elementaire lading.],
)

De uitgang is *proportional to absolute temperature* (PTAT). Een grotere $N$ geeft een grotere gevoeligheid.

Een chip versterkt dat kleine verschil. De *TMP35* geeft $10 "mV"\/"°C"$ en dus $250 "mV"$ bij $25 "°C"$. De TMP36 werkt van $-40$ tot $125 "°C"$, de TMP37 geeft $20 "mV"\/"°C"$. Ze zijn nauwkeurig tot $plus.minus 2 "°C"$ en zitten vaak op een print om andere sensoren te compenseren.

#examenbox[Je moet beide schakelingen (1 en $N$ transistoren) herkennen, niet tekenen.]

== Thermokoppel <sec:thermokoppel>

#wrap-figure(
  image("assets/L15-tk-junctie.png", width: 5.4cm),
  caption: [Eén junctie van twee metalen],
  label: <fig:L15-tk-principe>,
  width: 5.4cm,
)[
  Raken twee verschillende metalen elkaar, dan ontstaat over het contact een kleine spanning die stijgt met de temperatuur. Dat is het *Seebeck-effect*, en het contactpunt heet een *junctie* (@fig:L15-tk-principe). Fysiek contact volstaat, solderen hoeft niet.

  Een thermokoppel is dus *passief*. Het warmt zichzelf niet op en is veilig in een explosieve omgeving.
]

#frm(
  "Seebeck-spanning",
  $V = alpha_s T$,
  [met $V$ de spanning over de junctie [$mu"V"$], $alpha_s$ de Seebeckcoëfficiënt van het metaalpaar [$mu"V/K"$] en $T$ de absolute temperatuur [K]. $alpha_s$ verandert zelf licht met $T$.],
)

=== Waarom je twee juncties nodig hebt <sec:tk-meten>

*Het probleem.* Je wilt $V_(a b)$ op temperatuur $T_1$ meten, maar de draden van je voltmeter zijn van koper (metaal C). Waar koper metaal A en B raakt, ontstaan twee nieuwe juncties (@fig:L15-tk-probleem). De voltmeter meet dan drie spanningen samen. De extra juncties zijn *verschillende* metaalparen (C–A en B–C), dus heffen ze elkaar niet op, zelfs niet bij gelijke temperatuur.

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
  }),
  caption: [Aansluiten met koper maakt twee extra juncties],
) <fig:L15-tk-probleem>

*De oplossing.* Maak met opzet een tweede A–B-junctie op temperatuur $T_2$ (@fig:L15-tk-juncties). Nu komt aan beide klemmen van de voltmeter metaal A toe. De twee koperjuncties zijn daardoor van *hetzelfde* metaalpaar.

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    let dot(pt, kleur) = circle(pt, radius: 0.09, fill: kleur, stroke: 0.7pt + white)

    // --- Onder: Goed (twee keer C–A en twee keer A–B) ---
    content((0.0, 2.55), anchor: "west", text(size: 8.5pt, weight: "bold", fill: rgb("#00756A"))[Goed: beide klemmen zijn C–A (heffen elkaar op bij $T_3 = T_4$)])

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
    content((2.55, 1.28), text(size: 7pt, fill: slate)[optelrichting])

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
  caption: [Twee A–B-juncties en twee gelijke koperklemmen],
  label: <fig:L15-tk-juncties>,
)

Loop de kring één keer rond vanaf de voltmeter en tel de vier spanningen op:

$ V_m = V_(c a)(T_3) + V_(a b)(T_1) + V_(b a)(T_2) + V_(a c)(T_4) $

Houd beide klemmen op *dezelfde temperatuur* ($T_3 = T_4$). Je doorloopt de ene van C naar A en de andere van A naar C, dus vallen hun spanningen tegen elkaar weg:

$ V_m = V_(a b)(T_1) + V_(b a)(T_2) $

Ook de tweede A–B-junctie doorloop je omgekeerd, van B naar A. Haar spanning krijgt daardoor een minteken:

#frm(
  "Gemeten spanning van een thermokoppel",
  $V_m = V_(a b)(T_1) - V_(a b)(T_2) approx S (T_1 - T_2)$,
  [met $V_m$ de gemeten spanning [V], $V_(a b)$ de junctiespanning van metaalpaar A–B [V], $S$ de gevoeligheid van het type [V/$"°C"$], $T_1$ de temperatuur van het meetpunt en $T_2$ die van de referentie [$"°C"$].],
)

Een thermokoppel meet dus *enkel een temperatuurverschil*. Zijn beide juncties even warm, dan is $V_m = 0$, hoe heet het er ook is.

=== De referentietemperatuur kennen <sec:koude-las>

Uit $V_m$ haal je alleen $T_1 - T_2$. Om $T_1$ zelf te kennen, moet je $T_2$ dus apart kennen:

$ T_1 = V_m / S + T_2 $

De junctie op $T_1$ heet de *hot junction*, die op $T_2$ de *cold junction* (@fig:L15-koudelas-principe).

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

#wrap-figure(
  image("assets/L15-ijsbad.png", width: 7.0cm),
  caption: [Referentie vastgelegd op $0 "°C"$],
  label: <fig:L15-koudelas-ijs>,
  width: 7cm,
)[
  *Vastleggen met een ijsbad.* Smeltend ijs blijft precies op $0 "°C"$, dus een junctie in een ijsbad heeft een bekende $T_2$ (@fig:L15-koudelas-ijs). Dat is nauwkeurig, maar in een fabriek niet te onderhouden.
]

*Meten met een aparte sensor.* Een sensor zoals de TMP35 (@sec:junctiesensoren) meet $T_2$ veel goedkoper dan een ijsbad. De sensor en cold junction zitten op een *isotherm blok*, dat warmte zo goed geleidt dat alles erop even warm is (@fig:L15-koudelas-sensor, links). Zou één draad warmer zijn dan de andere, dan meet je dat verschil als fout mee.

#figure(
  grid(columns: (1fr, 1fr), column-gutter: 0.6cm, align: horizon + center,
    image("assets/L15-isotherm-sensor.png", width: 100%),
    image("assets/L15-isotherm-blok.png", width: 100%),
  ),
  caption: [Cold junction compensation, links met een tweede A–B-junctie en rechts zonder],
  label: <fig:L15-koudelas-sensor>,
)

Eindigen beide thermokoppeldraden zelf op het blok (rechts), dan is de aparte A–B-junctie niet meer nodig. De twee koperovergangen gedragen zich samen als één referentiejunctie, want bij gelijke $T_2$ valt de bijdrage van het koper weg: $V_(b c)(T_2) + V_(c a)(T_2) = V_(b a)(T_2)$.

De schakeling telt bij $V_m$ de spanning op die een thermokoppel tussen $0 "°C"$ en $T_2$ geeft:

$ V_"comp" = V(T_2) - V(0 "°C") $

Daardoor valt $V(T_2)$ weg, net als met een ijsbad:

$ V_"out" = V(T_1) - V(T_2) + V_"comp" = V(T_1) - V(0 "°C") $

met $V_"comp"$ de compensatiespanning en $V_"out"$ de uitgangsspanning [V].

*Voorbeeld: een oven met thermokoppel type K*

*Gegeven:* $V_m = 11.3 "mV"$, $S = 41 thin mu"V"\/"°C"$ en $T_2 = 25 "°C"$.

*Gevraagd:* de oventemperatuur $T_1$.

*Oplossing:* de spanning geeft eerst het verschil met de referentie:
$ T_1 - T_2 = V_m / S = (11.3 dot 10^(-3)) / (41 dot 10^(-6)) approx 275 "°C" $
Tel daar de referentie bij op:
$ T_1 = 275 + 25 = 300 "°C" $

#examenbox[De klemmen moeten op dezelfde temperatuur staan, maar een ijsbad is niet verplicht. Oefenvragen: zie @sec:ex-mc-temperatuur.]

=== Types kiezen <sec:tk-types>

De letter van een thermokoppel staat voor een genormeerd metaalpaar (@fig:L15-seebeck). Type *K* is de gewone keuze, want het is lineair over een groot bereik. Type J is goedkoper en type T gaat lager. De platinatypes S, R en B halen hoge temperaturen, maar zijn weinig gevoelig en niet lineair.

#figure(
  {
    set par(justify: false)
    table(
      columns: (auto, auto, auto, auto, auto, 1fr),
      align: (center, left, center, center, center, left),
      table.header([*Type*], [*Metalen*], [*Bereik [$"°C"$]*], [*Gevoeligheid [$mu"V"\/"°C"$]*], [*$alpha_s$ bij 273 / 300 K*], [*Eigenschap*]),
      [T], [Cu – CuNi], [$-40$ tot $350$], [$40$], [$39$ / $41$], [nauwkeurig ($plus.minus 1 "°C"$), kan tot $-200 "°C"$],
      [J], [Fe – CuNi], [$-40$ tot $750$], [$50$], [$50$ / $51$], [goedkoop],
      [E], [NiCr – CuNi], [$-40$ tot $900$], [$60$], [], [gevoeligst],
      [K], [NiCr – NiAl], [$-40$ tot $1200$], [$40$], [$39$ / $41$], [lineair, groot bereik],
      [N], [NiCrSi – NiSi], [$-40$ tot $1200$], [$36$], [], [lineair, vergelijkbaar met K],
      [S], [Pt – PtRh10], [$0$ tot $1600$], [$9$], [$5$ / $7$], [hoge $T$, niet lineair],
      [R], [Pt – PtRh13], [$0$ tot $1600$], [$9$], [$5$ / $6$], [hoge $T$, niet lineair],
      [B], [PtRh6 – PtRh30], [$600$ tot $1700$], [$5$], [], [hoge $T$],
    )
  },
  caption: [Thermokoppeltypes. $alpha_s$ stijgt met de temperatuur, dus de gevoeligheid is niet constant.],
) <fig:L15-seebeck>

*Voordelen:*
- *Universeel:* eenvoudig, economisch en herbruikbaar
- *Groot bereik:* tot $1700 "°C"$, type C zelfs tot $2300 "°C"$
- *Explosieveilig:* ook met een explosieveilige transmitter in de kop

*Nadelen:*
- *Lage temperaturen:* de spanning verdwijnt in de ruis
- *Bekabeling:* duur als het millivoltsignaal nauwkeurig moet blijven

== Stralingsthermometer <sec:stralingsmeting>

Hoe warmer een voorwerp, hoe meer infrarood het uitstraalt. Een *pyrometer* vangt die straling op en meet dus zonder contact:

$ P = epsilon sigma A T^4 $

met $P$ het uitgestraalde vermogen [W], $epsilon$ de emissiviteit van het oppervlak [-], $sigma = 5.67 dot 10^(-8) "W/(m"^2 "K"^4")"$ de constante van Stefan-Boltzmann, $A$ het stralende oppervlak [m#super[2]] en $T$ de absolute temperatuur [K].

De pyrometer rekent $T$ uit met een ingestelde $epsilon$, dus een verkeerde *emissiviteit* is de grootste foutbron (blinkend metaal heeft $epsilon approx 0.1$, geoxideerd staal $epsilon approx 0.8$). Blinkend metaal straalt zelf nauwelijks uit, waardoor je het niet kunt meten.

*Voordelen:*
- *Contactloos:* geschikt voor bewegende delen en tot $2500 "°C"$
- *Geen warmteafname:* ook voor voorwerpen met kleine thermische massa

*Nadelen:*
- *Blinkende voorwerpen:* niet meetbaar
- *Enkel het oppervlak:* niet de temperatuur binnenin

== Welke sensor kies je? <sec:temp-vergelijking>

In de industrie telt *stabiliteit op lange termijn* het zwaarst, dus kies je er meestal een RTD of een thermokoppel (@fig:L15-overzicht).

#figure(
  {
    set par(justify: false)
    table(
      columns: 5,
      align: (left, center, center, center, center),
      table.header[][*RTD*][*Thermokoppel*][*Thermistor*][*Junctiesensor*],
      [Bereik [$"°C"$]], [$-200$ tot $850$], [$-200$ tot $2000$], [$-55$ tot $125$], [$-50$ tot $150$],
      [Lineariteit], [vrij lineair], [vrij lineair], [exponentieel], [best],
      [Gevoeligheid], [laag], [middel], [hoog], [hoogst],
      [Respons], [traag], [snel tot traag], [snel], [traag],
      [Excitatie], [nodig], [niet nodig], [nodig], [nodig],
      [Stabiliteit op lange termijn], [*hoog*], [*hoog*], [laag], [middel],
      [Self-heating], [ja], [nee], [ja], [ja],
      [Kost], [laag (film) tot \ hoog (draad)], [middel tot hoog], [laag], [laag tot middel],
    )
  },
  caption: [De vier elektrische temperatuursensoren vergeleken],
) <fig:L15-overzicht>

- *RTD:* nauwkeurig en stabiel onder $850 "°C"$
- *Thermokoppel:* boven $850 "°C"$, of zonder voeding in explosiegevaar
- *Thermistor:* snelle reactie of beveiliging rond één temperatuur
- *Junctiesensor:* temperatuur op een print meten en compenseren

Een junctiesensor is niet geschikt voor twintig tot dertig jaar industrieel gebruik, omdat diode-eigenschappen na jaren verlopen, terwijl een RTD en een thermokoppel wel stabiel blijven. Zo'n vergelijking (@fig:L15-overzicht) kan op het examen komen.

De examenvragen over temperatuur staan in @ch:examenvragen.
