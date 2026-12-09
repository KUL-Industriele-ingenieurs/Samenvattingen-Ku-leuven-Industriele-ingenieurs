#import "../../school-template.typ": *

// BRON: Samenvatting DAQ p.37-39 | examenvragen 2016, 2017, 25-26

= Snelheidssensoren <ch:snelheid>

Een snelheidssensor meet hoe snel een positie $x$ verandert, lineair [m/s] of als hoeksnelheid $omega$ [rad/s]. Welk type sensor past, hangt af van de bandbreedte van de snelheid. Bij een sinusvormige trilling met hoekfrequentie $omega = 2 pi f$ levert differentiëren naar de tijd telkens een factor $omega$ op: de amplitude van de snelheid is $omega$ keer die van de uitwijking, en die van de versnelling $omega^2$ keer.

Een trage beweging geeft daardoor een heel kleine versnelling, dus meet je ze het best via de verplaatsing. Een snelle beweging geeft een grote versnelling, dus daar past een accelerometer.

#table(
  columns: (auto, auto, auto),
  align: left,
  table.header[*Bewegingsfrequentie*][*Bandbreedte*][*Sensortype*],
  [Traag (versnelling $prop omega^2$ is heel klein)], [$< 1$ Hz], [verplaatsingssensor],
  [Gemiddeld], [$1$ Hz -- $1$ kHz], [snelheidssensor],
  [Snel (goed voor snelle versnellingen)], [$> 1$ kHz], [accelerometer (@ch:versnelling)],
)

== Afgeleide van een verplaatsingssignaal <sec:differentiatie>

Uit een verplaatsingssignaal kan je de snelheid $v$ berekenen door te differentiëren. De snelheid is namelijk de verandering van de positie per tijdseenheid.

#frm(
  "Relatieve snelheid",
  $v = (d x) / (d t)$,
  [Snelheid is de afgeleide van de positie naar de tijd.],
)

met:
- $v$ --- snelheid [m/s]
- $x$ --- positie [m]
- $t$ --- tijd [s]

Het grootste probleem is dat differentiëren hoogfrequente ruis versterkt. Een ruiscomponent met amplitude $n$ en pulsatie $omega_"ruis"$ geeft na differentiatie een component met amplitude $n omega_"ruis"$. Een snel trillende stoorterm die in $x$ heel klein is, kan daardoor een grote fout in $v$ geven. Bovendien heb je een nauwkeurige tijdsreferentie nodig en is de snelheid niet in real time beschikbaar, omdat je minstens twee opeenvolgende positiemetingen (of een tijdsvenster) moet afwachten om het verschil te berekenen.

== Directe meting <sec:directe-meting>

Om die ruisversterking te vermijden, meet een directe snelheidssensor de snelheid rechtstreeks via elektromagnetische inductie.

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een directe snelheidssensor steunt op inductie zonder een positiesignaal te differentiëren. Een draad met lengte $l$ die met snelheid $v$ dwars door een magneetveld $B$ beweegt, wekt een spanning $e$ op die rechtstreeks evenredig is met $v$ (@fig:L9-blv).
    #frm(
      "Geïnduceerde spanning in een bewegende draad",
      $e = B l v$,
      [De spanning is evenredig met de snelheid van de draad.],
    )
  ],
  figure(
    image("assets/L9-blv.png", width: 95%),
    caption: [Bewegende draad in magneetveld $B$ wekt $e = B l v$ op],
    label: <fig:L9-blv>,
  ),
)

met:
- $e$ --- uitgangsspanning [V]
- $B$, $l$, $v$ --- magnetische inductie [T], draadlengte in het veld [m] en snelheid [m/s]

=== Tachometers <sec:tachometers>

Een *tachometer* zet de hoeksnelheid $omega$ van een draaiende as rechtstreeks om in een elektrische spanning, hetzij als gelijkspanning (*DC-tachometer*), hetzij in de amplitude van een wisselspanning (*AC-tachometer*).

Een *DC-tachometer* is een kleine DC-generator die hoeksnelheid $omega$ omzet in een gelijkspanning $V$ (typisch $7 "V" \/ 1000 "rpm"$, $0.07 %$ nauwkeurigheid bij $5000 "rpm"$). Keert de draairichting om, dan keert de polariteit van $V$ mee om. In de draaiende spoel ontstaat eigenlijk een wisselspanning. De commutator met borstels (@fig:L9-dc-tacho) wisselt de aansluitingen telkens om, zodat aan de uitgang een gelijkspanning verschijnt.

#frm(
  "DC-tachometer",
  $V = k omega$,
  [De gelijkspanning is evenredig met de hoeksnelheid $omega$ en haar teken geeft de draairichting.],
)

met:
- $V$, $k$, $omega$ --- uitgangsspanning [V], tachometerconstante [V/(rad/s)] en hoeksnelheid [rad/s]

#figure(
  image("assets/L9-dc-tacho.png", width: 9.5cm),
  caption: [DC-tachometer: magneten, commutator met borstels en voltmeter],
  label: <fig:L9-dc-tacho>,
)

Een *AC-tachometer* zet de hoeksnelheid $omega$ om in de amplitude van een wisselspanning (@fig:L9-ac-tacho). Hij heeft twee statorwikkelingen die loodrecht ($90 degree$) op elkaar staan, met een rotor ertussen. De eerste wikkeling krijgt een AC-excitatie. Bij stilstand koppelt het magneetveld niet naar de tweede wikkeling door die hoek van $90 degree$. De uitgangsspanning blijft dus nul.

Als de rotor draait, bewegen zijn geleiders door het veld. Daardoor ontstaan in de rotor stromen die evenredig zijn met $omega$. Die rotorstromen wekken een tweede magneetveld op loodrecht op het eerste (een kwadratuurveld), evenredig met $omega$. Dat tweede veld induceert in de uitgangswikkeling een wisselspanning met dezelfde frequentie en met een amplitude evenredig met $omega$.

Bij omgekeerde draairichting verschuift de fase van de uitgang met $180 degree$. De amplitude alleen zegt dus niets over de richting, waardoor je *phase sensitive demodulation* nodig hebt. De frequentierespons is beperkt tot $1/10$ à $1/5$ van de excitatiefrequentie.

#figure(
  image("assets/L9-ac-tacho.png", width: 10.5cm),
  caption: [AC-tachometer: excitatie $e("ex AC")$ op de ene fase, uitgang $e("out")$ op de andere],
  label: <fig:L9-ac-tacho>,
)

=== Variabele-reluctantiesensor <sec:vr-sensor>

Een variabele-reluctantiesensor (VR-sensor) bestaat uit een spoel rond een permanente magneet en geeft een spanning $e$ als een ferromagnetische tand voorbijkomt. *Reluctantie* is de magnetische weerstand die de veldlijnen ondervinden. Een tand dicht bij de sensor verlaagt de reluctantie, waardoor de flux $Phi$ door de spoel maximaal wordt. Bij een opening tussen twee tanden is de luchtspleet groot, waardoor de flux weer daalt.

Die veranderende flux $Phi$ induceert een spanning $e$ in de spoel. Er ontstaat één golf per tand, dus uit het aantal golven per seconde (gedeeld door het aantal tanden) volgt het toerental. De inductiewet zegt dat de spanning groter is naarmate de flux sneller verandert.

$ e = -N (d Phi) / (d t) $

met:
- $e$ --- geïnduceerde spanning [V]
- $N$ --- aantal windingen [-]
- $Phi$ --- magnetische flux door de spoel [Wb]

Bij stilstand verandert de flux $Phi$ niet en is $e = 0$, ook als er een tand voor de sensor staat. Draait het wiel sneller, dan verandert de flux sneller en stijgt de amplitude. Daarom meet de sensor snelheid en geen positie.

Een computer kan pulsen tellen, maar niet rechtstreeks iets met een analoge golf. De _signal processing_ in @fig:L9-vr zet de analoge golf daarom om in een digitale blokgolf: die schakeling geeft een puls telkens als het signaal een detectiedrempel kruist.

#figure(
  fig-canvas({
    import cetz.draw: *
    // Doel (tandwiel/nok links)
    line((0.2, 0.35), (0.85, 0.35), (0.85, 1.2), (1.25, 1.2), (1.25, 1.9), (0.85, 1.9), (0.85, 2.75), (0.2, 2.75), close: true, fill: schoolGray.lighten(35%), stroke: 0.8pt + slate)
    content((0.6, 3.05), text(size: 8pt)[Target])

    // VR-transducer behuizing
    rect((1.65, 0.35), (4.85, 2.75), radius: 0.15, fill: schoolBlue.lighten(95%), stroke: 0.9pt + schoolBlue)
    content((3.25, 0.05), text(size: 8pt, weight: "bold")[VR-transducer])

    // Magneetkern en wikkelingen
    rect((1.45, 1.3), (4.25, 1.8), fill: schoolGray.lighten(25%), stroke: 0.8pt + slate)
    for x in (2.15, 2.4, 2.65, 2.9, 3.15, 3.4, 3.65) {
      rect((x, 1.05), (x + 0.14, 2.05), radius: 0.06, fill: schoolOrange.lighten(75%), stroke: 0.6pt + schoolOrange)
    }
    line((2.65, 2.05), (2.25, 2.85), stroke: 0.6pt + slate)
    content((2.25, 3.1), text(size: 7.5pt)[Spoel])
    line((3.95, 1.8), (4.3, 2.85), stroke: 0.6pt + slate)
    content((4.35, 3.1), text(size: 7.5pt)[Magneet])

    // Kabel naar signaalverwerking + analoog golfvormpje
    line((4.85, 1.55), (7.85, 1.55), stroke: 1.0pt + slate)
    bezier((5.35, 2.15), (5.7, 2.15), (5.45, 2.7), (5.6, 2.7), stroke: 0.8pt + schoolBlue)
    bezier((5.7, 2.15), (6.05, 2.15), (5.8, 1.6), (5.95, 1.6), stroke: 0.8pt + schoolBlue)
    bezier((6.15, 2.15), (6.5, 2.15), (6.25, 2.7), (6.4, 2.7), stroke: 0.8pt + schoolBlue)
    bezier((6.5, 2.15), (6.85, 2.15), (6.6, 1.6), (6.75, 1.6), stroke: 0.8pt + schoolBlue)
    fig-pijl-lijn((6.75, 2.5), (7.4, 2.5), dubbel: false)
    content((6.35, 2.85), text(size: 7.5pt)[Analog In])

    // Signal processing + Digital Out
    fig-blok((7.85, 0.95), (10.2, 2.15), [Signal \ processing], "sp", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    fig-pijl-lijn((10.2, 1.55), (10.95, 1.55), dubbel: false)
    line((11.1, 1.25), (11.1, 1.85), (11.8, 1.85), (11.8, 1.25), (12.45, 1.25), (12.45, 1.85), (13.0, 1.85), stroke: 0.9pt + schoolBlue)
    content((12.05, 2.2), text(size: 7.5pt)[Digital Out])
  }),
  caption: [VR-sensor: doel, spoel met magneet, signal processing tot digitale uitgang],
  label: <fig:L9-vr>,
)

#table(
  columns: (1fr, 1fr),
  align: left,
  table.header[*Voordelen*][*Nadelen*],
  [passief, dus geen excitatie nodig], [werkt niet bij lage snelheid omdat het signaal te klein wordt],
  [goedkoop, behalve de elektronica], [de amplitude hangt van de snelheid af, dus de detectiedrempel moet meebewegen],
  [bruikbaar tot 300 °C], [niet bruikbaar voor positiebepaling omdat er bij stilstand geen signaal is],
  [mechanisch zeer stevig, ook bestand tegen vuil en olie], [],
)

Een Hall-sensor (@ch:hall) meet het veld $B$ zelf en werkt daardoor ook bij stilstand. Een antiblokkeersysteem (ABS) dat tot 0 km/u moet meten, gebruikt daarom een Hall-sensor.

#table(
  columns: (auto, 1fr, 1fr),
  align: (left, left, left),
  table.header([*Eigenschap*], [*Hall-sensor (@ch:hall)*], [*VR-sensor*]),
  [Actief / passief], [actief (voeding nodig)], [passief (geen voeding)],
  [Meetgrootheid], [magnetische fluxdichtheid $B$], [fluxverandering $d Phi \/ d t$],
  [Werkt bij $0 "rpm"$?], [ja (statisch en dynamisch)], [nee ($e = 0$ bij stilstand)],
  [Amplitude vs. snelheid], [constant (blokgolf)], [stijgt lineair met toerental],
  [Max. temperatuur], [beperkt door halfgeleider ($approx 150 degree"C"$)], [zeer hoog (tot $300 degree"C"$)],
  [Typische toepassing], [ABS vanaf $0 "km/u"$, positie + richting], [hoge-temperatuur toerentalmeting],
)

#examenbox[Valkuil: een VR-sensor reageert op $d Phi \/ d t$ en geeft bij stilstand dus nul; hij meet snelheid, geen statische afstand. Oefenvraag: zie @sec:ex-mc-snelheid.]

== Gemiddelde snelheid uit $Delta x$ en $Delta t$ <sec:gemiddelde-snelheid>

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    In plaats van directe elektromagnetische inductie kan je snelheid ook bepalen met een discrete tijds- en pulsmeting: je meet de tijd $Delta t$ tussen twee bekende detectiepunten op afstand $Delta x$ (bv. met een Hall-sensor of encoder uit @ch:optisch, zoals bij ABS-wielsensoren in @fig:L9-abs). Bij veranderlijke snelheid moet $Delta x$ klein zijn om niet te grof uit te middelen, wat een heel nauwkeurige tijdmeting vraagt.
    #frm(
      "Gemiddelde snelheid",
      $macron(v) = (Delta x) / (Delta t)$,
      [Afstand tussen twee detectiepunten gedeeld door de passeertijd.],
    )
  ],
  figure(
    image("assets/L9-abs.png", width: 92%),
    caption: [Wieldetectie bij ABS: tandring en sensor],
    label: <fig:L9-abs>,
  ),
)

met:
- $macron(v)$, $Delta x$, $Delta t$ --- gemiddelde snelheid [m/s], afstand [m] en passeertijd [s]

== Gyroscope <sec:gyroscoop>

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    De vorige sensoren meten altijd een *relatieve* snelheid ten opzichte van een vast punt. Een *gyroscope* meet daarentegen rechtstreeks de *absolute hoeksnelheid* $omega$ rond roll (X), pitch (Y) of yaw (Z) (@fig:L9-gyro-assen), zonder vaste buitenreferentie. Hij meet geen hoek en geen versnelling. De hoek krijg je pas door $omega$ te integreren, en daarbij stapelt elke kleine offset op tot *drift*.

    Klassieke mechanische gyroscopen berusten op het behoud van *impulsmoment* van een snel draaiende rotor. Een MEMS-gyroscope gebruikt de *Corioliskracht* op een *trillende* massa (niet op een ronddraaiende massa, @ch:mems), onder meer voor beeldstabilisatie in digitale camera's. Draait de sensor, dan duwt die kracht de trillende massa dwars op haar trilrichting. De kracht is evenredig met $omega$, dus de dwarse uitwijking is een maat voor de hoeksnelheid.
  ],
  figure(
    image("assets/L9-gyro-assen.png", width: 95%),
    caption: [Rotatieassen: roll (X), pitch (Y) en yaw (Z)],
    label: <fig:L9-gyro-assen>,
  ),
)

De overige examenvragen over snelheidssensoren en gyroscopes staan met uitwerking in @ch:examenvragen.
