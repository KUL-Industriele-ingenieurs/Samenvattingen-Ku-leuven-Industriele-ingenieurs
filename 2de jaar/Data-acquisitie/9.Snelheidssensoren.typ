#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/9.velocity.pdf (slide 2-13) | Samenvatting DAQ p.37-39 | examenvragen 2016, 2017, 25-26

= Snelheidssensoren <ch:snelheid>

Een snelheidssensor meet hoe snel een positie $x$ verandert, lineair [m/s] of als hoeksnelheid $omega$ [rad/s]. Welk type sensor past, hangt af van de bandbreedte van de snelheid. Bij een sinusbeweging met pulsatie $omega$ is de amplitude van de snelheid $omega$ keer die van de uitwijking, en die van de versnelling $omega^2$ keer.

Een trage beweging geeft daardoor een heel kleine versnelling, dus meet je ze het best via de verplaatsing. Een snelle beweging geeft een grote versnelling, dus daar past een versnellingssensor.

#table(
  columns: (auto, auto, auto),
  align: left,
  table.header[*Snelheid*][*Bandbreedte*][*Sensortype*],
  [Langzaam (snelle versnellingen vallen weg)], [$< 1$ Hz], [verplaatsingssensor],
  [Gemiddeld], [$< 1$ kHz], [snelheidssensor],
  [Snel (goed voor snelle versnellingen)], [$> 1$ kHz], [versnellingssensor],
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

Het grootste probleem is dat differentiëren hoogfrequente ruis versterkt. Een ruiscomponent met amplitude $n$ en pulsatie $omega_"ruis"$ geeft na differentiatie een component met amplitude $n omega_"ruis"$. Een snel trillende stoorterm die in $x$ heel klein is, kan daardoor een grote fout in $v$ geven. Bovendien heb je een nauwkeurige tijdsreferentie nodig en is de snelheid niet in real time beschikbaar.

== Directe meting <sec:directe-meting>

Een directe snelheidssensor meet de snelheid zonder een verplaatsingssignaal te differentiëren. Hij steunt op inductie, want een draad die met snelheid $v$ dwars door een magneetveld beweegt, wekt een spanning op. De magnetische inductie $B$ en de draadlengte $l$ liggen vast in de sensor. De spanning $e$ volgt daardoor lineair de snelheid.

#frm(
  "Geïnduceerde spanning in een bewegende draad",
  $e = B l v$,
  [De spanning is evenredig met de snelheid van de draad.],
)

met:
- $e$ --- uitgangsspanning [V]
- $B$ --- magnetische inductie [T]
- $l$ --- lengte van de draad in het veld [m]
- $v$ --- snelheid van de draad [m/s]

#figure(
  image("assets/L9-blv.png", width: 9cm),
  caption: [Een draad met snelheid $v$ in het veld $B$ wekt de spanning $e = B l v$ op (slide 4)],
  label: <fig:L9-blv>,
)

=== Tachometers <sec:tachometers>

Een *DC-tachometer* is een kleine DC-generator die het toerental omzet in een gelijkspanning $V$. De rotor draait tussen twee permanente magneten, en een commutator met borstels richt de opgewekte spanning gelijk. De draden op de rotor bewegen sneller als de hoeksnelheid $omega$ stijgt, waardoor de spanning evenredig toeneemt. Verandert de draairichting, dan verandert ook de polariteit van de uitgang.

#frm(
  "DC-tachometer",
  $V = k omega$,
  [De uitgangsspanning is evenredig met de hoeksnelheid.],
)

met:
- $V$ --- uitgangsspanning [V]
- $k$ --- tachometerconstante [V/(rad/s)]
- $omega$ --- hoeksnelheid [rad/s]

Een typische waarde is 7 V per 1000 rpm, met een nauwkeurigheid van 0,07 % bij 5000 rpm. Speciale uitvoeringen met hoge gevoeligheid halen 500 V tot 30 000 V per 1000 rpm.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L9-dc-tacho.png", width: 100%),
    caption: [DC-tachometer: magneten, commutator met borstels en voltmeter (slide 5)],
    label: <fig:L9-dc-tacho>,
  ),
  figure(
    image("assets/L9-ac-tacho.png", width: 100%),
    caption: [AC-tachometer: excitatie $e("ex AC")$ op de ene fase, uitgang $e("out")$ op de andere (slide 7)],
    label: <fig:L9-ac-tacho>,
  ),
)

Een *AC-tachometer* zet de hoeksnelheid $omega$ om in de amplitude van een wisselspanning. Hij heeft twee spoelen of fasen, waarvan de ene een wisselspanning als excitatie krijgt. In de tweede fase ontstaat dan een spanning met dezelfde frequentie. Haar amplitude is nul bij stilstand en evenredig met de hoeksnelheid.

Bij omgekeerde draairichting verschuift de fase van de uitgang met $180 degree$. De amplitude alleen zegt dus niets over de richting, waardoor je *fasegevoelige demodulatie* nodig hebt. De frequentierespons is beperkt tot $1/10$ à $1/5$ van de excitatiefrequentie.

=== Variabele-reluctantiesensor <sec:vr-sensor>

Een variabele-reluctantiesensor (VR-sensor) is een spoel rond een permanente magneet die een spanning $e$ geeft als een ferromagnetische tand voorbijkomt. *Reluctantie* is de magnetische weerstand die de veldlijnen ondervinden. Een tand dicht bij de sensor verlaagt de reluctantie, waardoor de flux $Phi$ door de spoel maximaal wordt. Bij een opening tussen twee tanden is de luchtspleet groot, waardoor de flux weer daalt.

Die veranderende flux $Phi$ induceert een spanning $e$ in de spoel. Er ontstaat één golf per tand, dus het aantal golven per seconde geeft het toerental. De inductiewet zegt dat de spanning groter is naarmate de flux sneller verandert.

$ e = -N (d Phi) / (d t) $

met:
- $e$ --- geïnduceerde spanning [V]
- $N$ --- aantal windingen [-]
- $Phi$ --- magnetische flux door de spoel [Wb]

Bij stilstand verandert de flux $Phi$ niet en is $e = 0$, ook als er een tand voor de sensor staat. Draait het wiel sneller, dan verandert de flux sneller en stijgt de amplitude. Daarom meet de sensor snelheid en geen positie.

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
  caption: [VR-sensor: doel, spoel met magneet, signaalverwerking tot digitale uitgang (slide 8)],
  label: <fig:L9-vr>,
)

#table(
  columns: (1fr, 1fr),
  align: left,
  table.header[*Voordelen*][*Nadelen*],
  [passief, dus geen excitatie nodig], [werkt niet bij lage snelheid omdat het signaal te klein wordt],
  [goedkoop, behalve de elektronica], [de amplitude hangt van de snelheid af, dus de detectiedrempel moet meebewegen],
  [bruikbaar tot 300 °C], [niet bruikbaar voor positiebepaling omdat er bij stilstand geen signaal is],
  [heel robuust, ook tegen vuil en olie], [],
)

Een Hall-sensor (@ch:hall) meet het veld $B$ zelf en werkt daardoor ook bij stilstand. Een antiblokkeersysteem (ABS) dat tot 0 km/u moet meten, gebruikt daarom een Hall-sensor.

#examenvraag("25-26 vraag 23", [Een variabele-reluctantiesensor ...],
  opties: (
    [is gevoelig voor de aardversnelling],
    [meet statische magnetische velden],
    [kan gebruikt worden als snelheidssensor],
    [kan gebruikt worden om statische afstanden te meten],
  ),
  juist: "C",
)[De spanning groeit met de snelheid, dus het is een snelheidssensor. 
  - *B* en *D* zijn fout, zonder beweging is er geen fluxverandering en dus geen signaal.
  - *A* is fout, een spoel met magneet reageert niet op de aardversnelling, dat doet een accelerometer.]

=== Gemiddelde snelheid uit $Delta x$ en $Delta t$ <sec:gemiddelde-snelheid>

Je kan een snelheid ook bepalen door te meten hoelang een object doet over de weg tussen twee nauwkeurig gekende punten. De passage detecteer je bijvoorbeeld met een Hall-sensor of een optische encoder. De afstand $Delta x$ gedeeld door die tijd $Delta t$ geeft de gemiddelde snelheid $macron(v)$ over het interval.

#frm(
  "Gemiddelde snelheid",
  $macron(v) = (Delta x) / (Delta t)$,
  [De afstand tussen twee detectiepunten gedeeld door de tijd die het object ertussen nodig heeft.],
)

met:
- $macron(v)$ --- gemiddelde snelheid over het interval [m/s]
- $Delta x$ --- afstand tussen de twee punten [m]
- $Delta t$ --- gemeten passeertijd [s]

Bij constante snelheid mag de afstand $Delta x$ willekeurig zijn. Bij veranderlijke snelheid moet $Delta x$ klein zijn, omdat je anders over een te lang interval uitmiddelt. Een kleine $Delta x$ geeft echter een korte tijd $Delta t$, waardoor de tijdmeting heel nauwkeurig moet zijn. ABS-systemen gebruiken dit principe om de wielsnelheid te meten.

#figure(
  image("assets/L9-abs.png", width: 9cm),
  caption: [Wieldetectie bij ABS: tandring en sensor (slide 10)],
  label: <fig:L9-abs>,
)

== Gyroscoop <sec:gyroscoop>

Een gyroscoop meet de *absolute hoeksnelheid* $omega$ van een voorwerp in de ruimte. Hij heeft daarvoor geen vaste referentie nodig, in tegenstelling tot de relatieve snelheidssensoren. De hoek krijg je door het signaal te integreren. Daarbij telt een kleine offset steeds verder op, waardoor de berekende hoek wegdrijft (drift).

Een gyroscoop kan de rotatie rond de X-as (roll), de Y-as (pitch) en de Z-as (yaw) meten. Vroeger waren gyroscopen enkelassig, maar een dual-axis uitvoering meet twee assen met één sensor. X- en Y-gyroscopen dienen vaak voor beeldstabilisatie en trillingsmeting. Z-as-gyroscopen komen minder voor omdat hun ontwerp complexer en duurder is.

Een gyroscoop in MEMS-technologie (Micro-Electro-Mechanical Systems), zoals in digitale camera's, gebruikt de *Corioliskracht*. Een massa die in een draaiend frame beweegt, ondervindt een kracht loodrecht op haar snelheid en op de rotatie-as. De massa trilt, zodat ze altijd een snelheid heeft zonder rond te draaien (@ch:mems).

#figure(
  image("assets/L9-gyro-assen.png", width: 10cm),
  caption: [Rotatieassen: pitch, yaw en roll (slide 11)],
  label: <fig:L9-gyro-assen>,
)

#examenvraag("2016 (17/06) vraag 13", [Een gyroscoop ...],
  opties: (
    [meet de rechtstreekse hoekverplaatsing],
    [meet de rechtstreekse versnelling zonder gravitatie],
    [baseert op corioliskrachten en heeft daarom altijd een ronddraaiende massa],
    [meet de rechtstreekse hoeksnelheid van een voorwerp in de ruimte],
  ),
  juist: "D",
)[Een gyroscoop geeft de hoeksnelheid rechtstreeks. 
  - *A* is fout, de hoek krijg je pas door te integreren.
  - *B* is fout, hij meet geen versnelling.
  - *C* is bijna juist, een MEMS-gyroscoop gebruikt de Corioliskracht, maar met een trillende massa, en niet met een ronddraaiende.]

De andere examenvragen over snelheidssensoren staan met uitwerking bij de examenvragen (@ch:examenvragen).
