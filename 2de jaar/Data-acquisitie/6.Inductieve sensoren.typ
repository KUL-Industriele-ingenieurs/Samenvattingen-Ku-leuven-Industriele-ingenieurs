#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/6.induction.pdf (slides 1-30; 31-36 = potentiometer-oefening, staat in H3)
//       Samenvatting DAQ p.18-24 | examenvragen 2016, 2017, 2019, 23-24, 25-26

= Inductieve sensoren <ch:inductief>

Een inductieve sensor zet een *beweging* (verplaatsing $x$) om in een elektrisch signaal (een spanning $v$) via een magnetisch veld. Een wisselspanning (de *excitatie*) stuurt een stroom $i$ door een spoel, en die stroom wekt een wisselend magnetisch veld $B$ op. Aan het bewegende voorwerp hangt meestal een *kern* (core) van magnetisch materiaal. Verschuift die kern, dan verandert het elektrische gedrag van de spoel, en uit die verandering volgt de positie.

Bij *zelfinductie* (@sec:zelfinductie) is er één spoel. De kern verandert haar inductantie $L$, waardoor ook de stroom $i$ door de spoel verandert. Bij *mutuele inductie* (@sec:mutueel) is er een primaire spoel met excitatie en een of meer secundaire spoelen. De kern verandert daar de koppeling tussen de spoelen, en dus de spanning $v_o$ die in de secundaire spoel geïnduceerd wordt.

Hoe groot de zelfinductie van een spoel is, hangt af van het aantal windingen $N$, de vorm van de spoel en het medium erin (permeabiliteit $mu$). Elk van die drie kan met de verplaatsing $x$ veranderen en dus als meetprincipe dienen:

#frm(
  "Zelfinductie van een spoel",
  $L = N^2 G mu$,
  [Elke parameter die verandert met de verplaatsing kan als meetprincipe dienen.],
)

met:
- $L$ --- zelfinductie van de spoel [H]
- $N$ --- aantal windingen [-]
- $G$ --- vormfactor, bepaald door lengte en breedte van de spoel [m]
- $mu$ --- permeabiliteit van het medium in de spoel [H/m]

Voor een lange spoel en voor een toroïde (ringspoel) is de zelfinductie eenvoudig uit te schrijven:

$ L = (mu N^2 A) / l quad quad L_"toroïde" = (mu_0 N^2 A) / (2 pi r) $

met:
- $A$ --- oppervlakte omsloten door één winding [m#super[2]]
- $l$ --- lengte van de spoel [m]
- $r$ --- straal van de toroïde [m]
- $mu_0$ --- permeabiliteit van vacuüm [H/m]

Een veranderende stroom $i$ wekt volgens de wet van Lenz een spanning op die de verandering tegenwerkt. De spanning over de spoel is daarom $v(t) = L thin d i \/ d t$. Daardoor stijgt de stroom na het aanleggen van een gelijkspanning niet meteen, maar exponentieel met tijdconstante $tau = L \/ R$.

#figure(
  image("assets/L6-spoel.png", width: 6cm),
  caption: [Spoel met $N$ windingen, doorsnede $A$ en lengte $l$ (slide 3)],
  label: <fig:L6-spoel>,
)

== Zelfinductie <sec:zelfinductie>

Bij een *zelfinductiesensor* verandert de verplaatsing de inductantie $L$ van één spoel. Een ijzeren kern die in de spoel schuift, verandert bijvoorbeeld de permeabiliteit $mu$ en dus ook $L$.

Een zelfinductiesensor is eenvoudig en zeer compact. Het nadeel is dat de zelfinductie $L$ *niet lineair* verandert met de verplaatsing. Daarom wordt het principe vooral gebruikt in telemetrie, waar de spoel deel uitmaakt van een *LC-oscillator*. Verandert de verplaatsing $L$, dan verschuift de resonantiefrequentie $f_0$ van de kring:

#frm(
  "Resonantiefrequentie LC-kring",
  $f_0 = 1 / (2 pi sqrt(L C))$,
  [Een verandering van $L$ of $C$ verschuift de frequentie, die kan je draadloos uitlezen.],
)

met:
- $f_0$ --- resonantiefrequentie [Hz]
- $L$ --- inductantie van de spoel [H]
- $C$ --- capaciteit in de kring [F]

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    fig-canvas({
      import cetz.draw: *
      // Boven en onder draden van LC-kring
      line((0.9, 2.45), (0.9, 2.85), (3.4, 2.85), (3.4, 1.95), stroke: 0.9pt + slate)
      line((0.9, 1.15), (0.9, 0.75), (3.4, 0.75), (3.4, 1.6), stroke: 0.9pt + slate)

      // Spoel L (4 halve bogen links)
      for i in range(4) {
        let cy = 1.3 + i * 0.34
        arc((0.9, cy), start: -90deg, stop: 90deg, radius: 0.17, anchor: "origin", stroke: 0.9pt + schoolBlue)
      }
      content((0.35, 1.8), text(fill: schoolBlue, weight: "bold")[$L$])

      // Platencondensator C rechts
      rect((2.55, 1.95), (4.25, 2.12), fill: schoolRed.lighten(75%), stroke: 0.7pt + schoolRed)
      rect((2.55, 1.43), (4.25, 1.60), fill: schoolBlue.lighten(75%), stroke: 0.7pt + schoolBlue)
      content((3.4, 2.04), text(size: 6.5pt, fill: schoolRed)[$+ \; + \; + \; + \; +$])
      content((3.4, 1.52), text(size: 6.5pt, fill: schoolBlue)[$- \; - \; - \; - \; -$])
      for x in (2.8, 3.1, 3.4, 3.7, 4.0) {
        line((x, 1.95), (x, 1.60), mark: (end: "stealth", fill: slate, scale: 0.35), stroke: 0.5pt + slate)
      }
      content((2.15, 1.75), text(fill: schoolBlue, weight: "bold")[$C$])
      content((4.55, 1.75), text(size: 8.5pt, fill: slate)[$E$])
    }),
    caption: [LC-kring (slide 5)],
    label: <fig:L6-lc>,
  ),
  figure(
    image("assets/L6-eddy.png", width: 100%),
    caption: [Inductieve naderingssensor met wervelstromen (slide 7)],
    label: <fig:L6-eddy>,
  ),
)

Een *inductieve naderingssensor* (proximity sensor) detecteert of er metaal in de buurt is. Een oscillator voedt een open spoel, die een hoogfrequent magnetisch veld opwekt. Komt er een metalen voorwerp in dat veld, dan ontstaan er wervelstromen (eddy currents) die de oscillatie dempen. Een amplitudedetector merkt die demping op en schakelt de uitgang om.

Het is dus een aan/uit-detectie met een bereik van enkele millimeters, geen nauwkeurige afstandsmeting. Een variant is de *ringsensor*, die kleine metalen onderdelen detecteert die door een ring vallen.

== Mutuele inductie <sec:mutueel>

Bij *mutuele inductie* zijn er twee spoelen die elektrisch niet met elkaar verbonden zijn. Op de *primaire* spoel steek je een *AC-voeding*, een sinusvormige wisselspanning $v_i$:

$ v_i (t) = V_i sin(omega t) quad "met" quad omega = 2 pi f $

Die spanning stuurt een wisselstroom $i_p (t)$ door de primaire spoel, en die stroom wekt een wisselend magnetisch veld $B$ op. Een deel van dat veld loopt door de *secundaire* spoel. Omdat de flux daar voortdurend verandert, wordt er een spanning $v_o$ in geïnduceerd (wet van Faraday). De secundaire spoel krijgt zelf geen voeding, dus haar spanning is de uitgang van de sensor. Die is evenredig met hoe snel de primaire stroom verandert:

$ v_o (t) = M(x) (d i_p (t)) / (d t) $

In een spoel loopt de stroom achter op de spanning met een faseverschil $phi$, dus $i_p (t) = I_p sin(omega t - phi)$. Afleiden naar de tijd brengt een factor $omega$ naar voren en maakt van de sinus een cosinus:

$ v_o (t) = omega M(x) I_p cos(omega t - phi) $

met:
- $v_i$, $v_o$ --- ingangsspanning (primair) en uitgangsspanning (secundair) [V]
- $V_i$ --- amplitude van de AC-voeding [V]
- $f$, $omega$ --- frequentie [Hz] en pulsatie [rad/s] van de voeding
- $i_p$, $I_p$ --- stroom door de primaire spoel en zijn amplitude [A]
- $phi$ --- faseverschil tussen $v_i$ en $i_p$ [rad]
- $x$ --- verplaatsing van de kern [m]
- $M(x)$ --- mutuele inductantie, de maat voor de koppeling tussen beide spoelen [H]

Een AC-voeding is hier noodzakelijk. Bij een gelijkspanning is de stroom $i_p$ na het inschakelen constant, dus $d i_p \/ d t = 0$. Daardoor komt er niets uit de secundaire spoel, waar de kern ook staat.

De beweegbare *kern* bepaalt hoeveel flux van de primaire tot in de secundaire spoel raakt, en dus de mutuele inductantie $M(x)$. Verschuift de kern, dan blijft de uitgang een sinus met dezelfde frequentie, maar haar *amplitude* verandert. Uit die amplitude (of de RMS-waarde) volgt de positie $x$. De uitgang hangt ook af van de geometrie van de spoelen en van de frequentie en amplitude van de stroom, dus die houd je constant.

Omdat de spoelen en de kern elkaar niet raken, is er weinig slijtage. Het verband is wel *niet lineair*. Met één secundaire spoel is de uitgang $v_o$ *maximaal* als de kern in het midden staat. Om de uitgang zo groot mogelijk te maken, werkt men op de resonantiefrequentie van de secundaire spoel.

#figure(
  image("assets/L6-mutueel.png", width: 9cm),
  caption: [Mutuele inductie met één secundaire spoel: de uitgang $V_o$ (RMS) is maximaal met de kern in het midden (slide 9)],
  label: <fig:L6-mutueel>,
)

== De LVDT <sec:lvdt>

=== Werking <sec:lvdt-werking>

#concept(title: "LVDT (Linear Variable Differential Transformer)")[
  Eén primaire spoel tussen twee secundaire spoelen, die *tegengesteld in serie* geschakeld zijn. De uitgang is het *verschil* $V_(o 1) - V_(o 2)$ van de twee secundaire spanningen. Een beweegbare kern bepaalt hoe sterk elke secundaire gekoppeld is.
]

Staat de kern exact in het midden, dan zijn beide secundaire spanningen $V_(o 1)$ en $V_(o 2)$ gelijk en is de uitgang *nul*. Schuift de kern naar één kant, dan wordt die secundaire sterker gekoppeld en de andere zwakker. Daardoor groeit het verschil, in een gebied rond het midden lineair met de verplaatsing. Bij één secundaire spoel is het midden dus een maximum, maar bij de LVDT is het de nulpositie.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L6-lvdt.png", width: 70%),
    caption: [LVDT: primaire spoel $A$ in het midden, secundairen links en rechts, kern erdoor (slide 11)],
    label: <fig:L6-lvdt>,
  ),
  figure(
    image("assets/L6-lvdt-verschil.png", width: 100%),
    caption: [$V_(o 1)$, $V_(o 2)$ en hun verschil $V_(o 1) - V_(o 2)$ in functie van de kernpositie (slide 13)],
    label: <fig:L6-lvdt-verschil>,
  ),
)

=== Richting: de fase <sec:lvdt-fase>

Meet je alleen de *amplitude* van de uitgang, dan krijg je een V-vorm die links en rechts van het midden even groot is. De richting zit in de *fase*. Bij het passeren van het nulpunt draait de fase van de uitgang $180 degree$. Aan de ene kant is de uitgang dus in fase met de excitatie en aan de andere kant in tegenfase.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L6-lvdt-fase-signalen.png", width: 95%),
    caption: [Excitatie en uitgang voor drie kernposities, de onderste is $180 degree$ verschoven (slide 14)],
    label: <fig:L6-lvdt-fase-signalen>,
  ),
  figure(
    image("assets/L6-lvdt-fase.png", width: 100%),
    caption: [Na fasegevoelige detectie: een uitgang die van teken wisselt (slide 14)],
    label: <fig:L6-lvdt-fase>,
  ),
)

#concept(title: "Synchrone (fasegevoelige) detectie")[
  Een *phase sensitive detector* (PSD) vergelijkt de fase van de sensoruitgang met die van de excitatie en geeft een gelijkspanning die *positief of negatief* kan zijn.
]

De sensoruitgang gaat tegelijk naar een pad met versterking $+1$ en naar een inverterende versterker met versterking $-1$. Een synchrone schakelaar, gestuurd door een blokgolf in fase met de excitatie, kiest per halve periode een van beide paden. Daarna volgen een versterker en een laagdoorlaatfilter, dat de gelijkwaarde overhoudt. Is de sensoruitgang in fase met de excitatie, dan is die gelijkwaarde positief, en in tegenfase is ze negatief.

In wezen vermenigvuldigt de PSD het sensorsignaal met de excitatie. Neem een excitatie $sin(omega t)$ en een sensoruitgang $A sin(omega t + phi)$. Het product van twee sinussen is te schrijven als een verschil van cosinussen:

$ sin(omega t) dot A sin(omega t + phi) = A / 2 [cos phi - cos(2 omega t + phi)] $

met:
- $A$ --- amplitude van de sensoruitgang [V]
- $phi$ --- faseverschil tussen sensoruitgang en excitatie [rad]
- $omega$ --- hoekfrequentie van de excitatie [rad/s]

Het laagdoorlaatfilter haalt de term op $2 omega$ weg, waardoor alleen $A \/ 2 dot cos phi$ overblijft. Dat geeft $+A\/2$ bij $phi = 0 degree$ en $-A\/2$ bij $phi = 180 degree$. Een storing die $90 degree$ verschoven is (kwadratuursignaal) valt weg, omdat $cos 90 degree = 0$. Een gewone gelijkrichter zou het teken, en dus de richting, weggooien.

=== Detectiecircuit en ratiometrische meting <sec:lvdt-detectie>

Een geïntegreerde chip (bv. de AD598) kan de volledige uitlezing doen. Een oscillator voedt de primaire spoel, en de chip meet de twee secundaire spanningen $V_A$ en $V_B$ apart. Beide spanningen zijn evenredig met de excitatie. Daarom deelt de chip hun verschil door hun som:

$ V_"uit" tilde (V_A - V_B) / (V_A + V_B) $

met:
- $V_"uit"$ --- uitgangsspanning van het detectiecircuit [V]
- $V_A$, $V_B$ --- amplitudes van de twee secundaire spanningen [V]

De amplitude van de excitatie valt zo weg uit de breuk, wat men een *ratiometrische* meting noemt. Daarna volgen een filter, dat de draaggolf weghaalt, en een versterker.

#figure(
  fig-canvas({
    import cetz.draw: *
    // AD598 chip kader
    rect((3.3, 0.3), (10.3, 3.95), fill: schoolBlue.lighten(96%), stroke: 1.1pt + schoolBlue, radius: 0.15)
    content((8.5, 2.25), text(weight: "bold", size: 10pt, fill: deepblue)[AD598])

    // LVDT links
    for i in range(4) {
      arc((0.8, 1.4 + i * 0.28), start: -90deg, stop: 90deg, radius: 0.14, anchor: "origin", stroke: 0.9pt + slate)
    }
    rect((1.3, 0.8), (1.46, 3.05), fill: schoolGray.lighten(40%), stroke: 0.7pt + slate)
    line((1.38, 3.05), (1.38, 3.55), stroke: 0.8pt + slate)
    for i in range(3) {
      arc((2.05, 2.2 + i * 0.26), start: 90deg, stop: 270deg, radius: 0.13, anchor: "origin", stroke: 0.9pt + slate)
      arc((2.05, 0.9 + i * 0.26), start: 90deg, stop: 270deg, radius: 0.13, anchor: "origin", stroke: 0.9pt + slate)
    }
    line((2.05, 2.2), (2.05, 1.68), stroke: 0.8pt + slate)
    circle((2.05, 1.85), radius: 0.05, fill: slate, stroke: none)
    content((1.38, 0.4), text(size: 8pt, weight: "bold")[LVDT])

    // Excitatieleidingen
    line((0.8, 2.52), (0.8, 4.45), (6.55, 4.45), (6.55, 3.95), stroke: 0.8pt + slate)
    line((0.8, 1.4), (0.8, 1.15), (0.3, 1.15), (0.3, 4.95), (7.45, 4.95), (7.45, 3.95), stroke: 0.8pt + slate)
    content((3.9, 5.2), text(size: 7.5pt, weight: "bold")[EXCITATION (CARRIER)])

    // Blokken binnen AD598
    fig-blok((4.15, 2.65), (5.35, 3.35), text(size: 8pt)[OSC], "osc", vul: white)
    fig-blok((5.8, 2.65), (7.0, 3.35), text(size: 8pt)[AMP], "amp1", vul: white)
    line((5.35, 3.0), (5.8, 3.0), stroke: 0.8pt + slate)
    line((7.0, 3.0), (7.45, 3.0), (7.45, 3.95), stroke: 0.8pt + slate)
    line((6.55, 3.35), (6.55, 3.95), stroke: 0.8pt + slate)

    fig-blok((4.0, 0.65), (5.5, 1.65), text(size: 8pt)[$(A - B) / (A + B)$], "ab", vul: white)
    fig-blok((6.0, 0.75), (7.45, 1.55), text(size: 8pt)[FILTER], "flt", vul: white)
    fig-blok((7.95, 0.75), (9.35, 1.55), text(size: 8pt)[AMP], "amp2", vul: white)
    line((5.5, 1.15), (6.0, 1.15), stroke: 0.8pt + slate)
    line((7.45, 1.15), (7.95, 1.15), stroke: 0.8pt + slate)
    line((9.35, 1.15), (10.95, 1.15), stroke: 0.8pt + slate)
    content((11.35, 1.15), text(size: 8pt)[$V_"OUT"$])

    // Secundaire + A/B verbindingen en pinnen
    line((2.05, 2.98), (3.3, 2.98), stroke: 0.8pt + slate)
    line((3.3, 2.98), (3.65, 2.98), (3.65, 1.38), (4.0, 1.38), stroke: 0.8pt + slate)
    line((2.05, 0.9), (4.0, 0.9), stroke: 0.8pt + slate)
    content((2.85, 3.22), text(size: 7.5pt)[$V_A$])
    content((2.85, 0.65), text(size: 7.5pt)[$V_B$])

    // Massa aan pin 17
    line((2.05, 1.85), (3.3, 1.85), stroke: 0.8pt + slate)
    line((2.55, 1.85), (2.55, 1.48), stroke: 0.8pt + slate)
    circle((2.55, 1.85), radius: 0.05, fill: slate, stroke: none)
    line((2.35, 1.48), (2.75, 1.48), stroke: 0.9pt + slate)
    line((2.43, 1.39), (2.67, 1.39), stroke: 0.9pt + slate)
    line((2.50, 1.30), (2.60, 1.30), stroke: 0.9pt + slate)

    let pin(x, y, nr) = {
      circle((x, y), radius: 0.22, fill: white, stroke: 0.8pt + slate)
      content((x, y), text(size: 7.5pt, weight: "bold")[#nr])
    }
    pin(3.3, 2.98, "11")
    pin(3.3, 1.85, "17")
    pin(3.3, 0.9, "10")
    pin(6.55, 3.95, "3")
    pin(7.45, 3.95, "2")
    pin(10.3, 1.15, "16")
  }),
  caption: [Detectiecircuit met de AD598: oscillator, $(A - B) \/ (A + B)$, filter en versterker (slide 16)],
  label: <fig:L6-ad598>,
)

#examenvraag("23-24 vraag 5, 25-26 vraag 17, voorbeeldexamen 2024", [Je kan de uitgangsspanning van een LVDT ongevoelig maken voor de amplitude van de excitatiespanning door ...],
  opties: (
    [een stroomsturing te gebruiken voor de excitatie in plaats van een spanningssturing],
    [een volledige Wheatstonebrug (4 sensoren) te gebruiken],
    [de uitgangsspanning om te vormen tot $(A - B) \/ (A + B)$, met $A$ en $B$ de twee uitgangsspanningen van de LVDT],
    [een fasedetectieschakeling te gebruiken],
  ),
  juist: "C",
)[$A$ en $B$ zijn allebei evenredig met de excitatie. In de verhouding $(A - B) \/ (A + B)$ valt die factor weg. 
  - *D* is fout, fasedetectie geeft de *richting* (het teken), niet de ongevoeligheid voor de amplitude.
  - *B* is fout, een Wheatstonebrug hoort bij weerstandssensoren.]

=== Eigenschappen <sec:lvdt-eigenschappen>

#table(
  columns: (1fr, 1fr),
  table.header([*Voordelen*], [*Nadelen*]),
  [lineair over een groot bereik ($0.25 %$) \ verplaatsing in twee richtingen meetbaar door de faseomkering in het nulpunt \ zeer gevoelig, $0.5$ tot $2 "mV"$ per $0.01 "mm"$ per volt excitatie (veel meer dan rekstroken) \ bereik $0.1$ tot $250 "mm"$ \ contactloos mogelijk \ zeer hoge precisie, lange levensduur, kleine hysteresis],
  [AC-voeding nodig \ detectiecircuit nodig],
)

== Synchro's en resolvers <sec:resolver>

Om een *hoek* $theta$ te meten gebruikt men een roterende transformator. Een rotorspoel wordt gevoed met $V sin(omega t)$ en induceert een spanning in de statorspoelen. Hoe groot die spanning is, hangt af van de rotorhoek $theta$.

=== Synchro <sec:synchro>

Een *synchro* heeft drie statorspoelen die onder $120 degree$ in ster (Y) geschakeld zijn. De spanning tussen twee aansluitingen is de vectorsom van twee statorspanningen:

$ V_(S 1 - S 3) = V sin(omega t) sin theta \ V_(S 3 - S 2) = V sin(omega t) sin(theta + 120 degree) \ V_(S 2 - S 1) = V sin(omega t) sin(theta + 240 degree) $

met:
- $V$ --- amplitude [V]
- $omega$ --- hoekfrequentie van de excitatie [rad/s]
- $theta$ --- hoek van de rotor [rad]

Synchro's worden *niet meer gebruikt*.

=== Resolver <sec:resolver-werking>

Een *resolver* heeft twee statorspoelen die onder $90 degree$ staan. Door die hoek geeft de ene spoel een sinusuitgang en de andere een cosinusuitgang:

#frm(
  "Resolver",
  $V_(S 1 - S 3) = V sin(omega t) sin theta quad quad V_(S 4 - S 2) = V sin(omega t) cos theta$,
  [Samen bepalen de sinus en de cosinus de *absolute* hoek $theta$ van de rotor.],
)

met:
- $V_(S 1 - S 3)$, $V_(S 4 - S 2)$ --- spanningen over de sinus- en de cosinuswikkeling [V]
- $V$ --- amplitude [V]
- $omega$ --- hoekfrequentie van de excitatie [rad/s]
- $theta$ --- hoek van de rotor [rad]

Bij een *borstelloze resolver* wordt de rotor gevoed via een roterende transformator, zodat er geen sleepcontacten nodig zijn.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L6-synchro.png", width: 90%),
    caption: [Synchro: drie statorspoelen in Y (slide 19)],
    label: <fig:L6-synchro>,
  ),
  figure(
    image("assets/L6-resolver.png", width: 100%),
    caption: [Resolver zonder borstelcontact (slide 20)],
    label: <fig:L6-resolver>,
  ),
)

Een *resolver-to-digital converter* (RDC) zet de twee uitgangen om in een digitale hoek. Hij houdt een digitale schatting $phi$ van de hoek bij en stuurt die bij tot ze gelijk is aan $theta$. Daarvoor vermenigvuldigt hij de sinusuitgang met $cos phi$ en de cosinusuitgang met $sin phi$, en trekt hij beide producten van elkaar af:

$ V sin(omega t) (sin theta cos phi - cos theta sin phi) = V sin(omega t) sin(theta - phi) $

met:
- $theta$ --- werkelijke hoek van de rotor [rad]
- $phi$ --- digitale schatting van de hoek [rad]

De rest van de lus werkt die fout weg:
+ Een detector vergelijkt het verschil met de rotorreferentie en haalt zo de factor $sin(omega t)$ weg, waardoor de fout $K sin(theta - phi)$ overblijft.
+ Een integrator telt de fout op en stuurt een spanningsgestuurde oscillator (VCO, $f_"uit" = k V_"in"$).
+ De pulsen van de VCO laten een up/down-teller lopen, waarvan de stand de schatting $phi$ is. Latches houden die stand vast om ze uit te lezen.
+ De lus stopt als de fout nul is, dus bij $phi = theta plus.minus 1 "LSB"$.

De uitgang van de integrator bepaalt hoe snel de teller loopt. Daarom is ze meteen een maat voor de hoeksnelheid.

#figure(
  image("assets/L6-rdc.png", width: 11cm),
  caption: [Resolver-to-digital converter (slide 23)],
  label: <fig:L6-rdc>,
)

#table(
  columns: (1fr, 1fr),
  table.header([*Voordelen resolver*], [*Nadelen*]),
  [lange levensduur (hangt af van de lagers) \ absolute hoekmeting \ niet duur voor deze precisie (vergeleken met optische encoders) \ klein, zeer robuust \ standaard verwerkingselektronica beschikbaar],
  [elektronische verwerking nodig],
)

== Inductosyn <sec:inductosyn>

De *inductosyn* werkt als een resolver, maar meet een *lineaire* verplaatsing $X$. Een vaste schaal met een meanderpatroon wordt gevoed met $V sin(omega t)$. Een glijder (slider) erboven heeft twee wikkelingen die een kwart periode ($90 degree$) verschoven zijn. Door die verschuiving geeft de ene een sinus- en de andere een cosinusuitgang:

#frm(
  "Inductosyn",
  $V_"sin" = K V sin(omega t) sin((2 pi X) / S) \  V_"cos" = K V sin(omega t) cos((2 pi X) / S)$,
  [Binnen één spoed geeft de verhouding van beide de positie, het aantal doorlopen spoeden geeft de grove positie.],
)

met:
- $X$ --- verplaatsing van de glijder [m]
- $S$ --- spoed (pitch): afstand tussen de geleiders van de schaal [m]
- $V sin(omega t)$ --- excitatiespanning, met $V$ de amplitude en $omega$ de hoekfrequentie [V, rad/s]
- $K$ --- koppelfactor [-]

De signalen zijn klein (millivolt), dus ze moeten versterkt worden. Een omzetter met dezelfde lus als de RDC maakt er een digitale positie van. Door over veel spoeden te middelen bereikt een lineaire inductosyn een resolutie tot $0.5 thin mu"m"$.

Er bestaat ook een *roterende* inductosyn, met een continue wikkeling op de rotor en een gesegmenteerde wikkeling op de stator. Verwante moderne inductieve encoders meten absoluut over $360 degree$ met een resolutie van 10 tot 17 bit.

#grid(
  columns: (1.4fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L6-inductosyn.png", width: 100%),
    caption: [Lineaire inductosyn: schaal en glijder met sinus- en cosinuswikkeling (slide 27)],
    label: <fig:L6-inductosyn>,
  ),
  figure(
    image("assets/L6-inductosyn-rot.png", width: 100%),
    caption: [Roterende inductosyn: rotor en stator (slide 29)],
    label: <fig:L6-inductosyn-rot>,
  ),
)

#examenvraag("2019 vraag 8, 2017 vraag 7", [$V_"out" = V sin(omega t) sin(2 pi X \/ S)$ is de formule van één van de uitgangsspanningen bij een lineaire inductosyn ...],
  opties: (
    [$V$ is de amplitude van de excitatie],
    [$X$ is de spoed van de sensor (pitch)],
    [$S$ is de verplaatsing],
    [de formule is fout],
  ),
  juist: "A",
)[$X$ is de verplaatsing en $S$ de spoed, dus B en C verwisselen ze net. De formule klopt, dus ook D is fout.]

Meer examenvragen over inductieve sensoren, synchrone detectie en de LVDT staan met uitwerking bij de examenvragen (@ch:examenvragen).
