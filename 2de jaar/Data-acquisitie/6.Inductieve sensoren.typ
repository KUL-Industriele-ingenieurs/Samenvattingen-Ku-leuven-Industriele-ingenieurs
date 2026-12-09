#import "../../school-template.typ": *

// BRON: Slides/6.induction.pdf (31-36 = potentiometer-oefening, staat in H3)
//       Samenvatting DAQ p.18-24 | examenvragen 2016, 2017, 2019, 23-24, 25-26

= Inductieve sensoren <ch:inductief>

Een inductieve sensor zet een *beweging* (verplaatsing $x$) om in een elektrisch signaal (een spanning $v$) via een magnetisch veld. Een wisselspanning (de *excitatie*) stuurt een stroom $i$ door een spoel, en die stroom wekt een wisselend magnetisch veld $B$ op. Aan het bewegende voorwerp hangt meestal een *core* van magnetisch materiaal. Verschuift die core, dan verandert het elektrische gedrag van de spoel, en uit die verandering volgt de positie.

Inductieve sensoren werken met *self-induction* (één spoel, onder meer in proximity sensors) of *mutual induction* (twee of meer spoelen). De belangrijkste lineaire sensor op basis van mutual induction is de *LVDT* (*linear variable differential transformer*), met fasedetectie (*PSD*, *phase sensitive detector*) en ratiometrische uitlezing. Voor hoek- en zeer fijne positiemeting dienen *synchro's*, *resolvers* (met *RDC*, *resolver-to-digital converter*) en de *inductosyn*.

Bij *self-induction* (@sec:zelfinductie) is er één spoel waarvan de core de inductantie $L$ verandert, zodat ook de stroom $i$ door die spoel verandert. Bij *mutual induction* (@sec:mutueel) wekt een primaire spoel met excitatie een spanning $v_o$ op in een of meer secundaire spoelen; de core verandert de magnetische koppeling tussen de spoelen en dus die geïnduceerde spanning.

Hoe groot de self-induction van een spoel is, hangt af van het aantal windingen $N$, de vorm van de spoel en de permeabiliteit $mu$ van het medium erin. Je meet dus een verplaatsing $x$ door één van die drie te laten veranderen:

#frm(
  "Self-induction van een spoel",
  $L = N^2 G mu$,
  [Verandert $N$, $G$ of $mu$ mee met de verplaatsing, dan kan je die uit $L$ afleiden.],
)

met:
- $L$ --- self-induction van de spoel [H]
- $N$ --- aantal windingen [-]
- $G$ --- vormfactor, bepaald door lengte en breedte van de spoel [m]
- $mu$ --- permeabiliteit van het medium in de spoel [H/m]

Voor een lange spoel (@fig:L6-spoel) en voor een toroïde (ringspoel) is de self-induction eenvoudig uit te schrijven:

$ L = (mu N^2 A) / l quad quad L_"toroïde" = (mu_0 N^2 A) / (2 pi r) $

met:
- $L$, $L_"toroïde"$ --- self-induction van de lange spoel en van de toroïde [H]
- $N$ --- aantal windingen [-]
- $A$ --- oppervlakte omsloten door één winding [m#super[2]]
- $l$ --- lengte van de spoel [m]
- $r$ --- straal van de toroïde [m]
- $mu$ --- permeabiliteit van het kernmateriaal [H/m]
- $mu_0$ --- permeabiliteit van vacuüm (of lucht) [H/m]

Een veranderende stroom $i$ wekt volgens de wet van Lenz een spanning op die de stroomverandering tegenwerkt. De spanning over de spoel is daarom $v(t) = L thin (d i) / (d t)$ (met $t$ de tijd [s]). Leg je een gelijkspanning aan een $R L$-kring met totale kringweerstand $R$ [$Omega$], dan stijgt de stroom door die tegenwerking niet meteen, maar exponentieel met tijdconstante $tau = L / R$ [s]. Voor een sensor is die tegenwerking vooral belangrijk bij een wisselspanning. De stroom verandert dan voortdurend, dus een grotere inductantie $L$ werkt de wisselstroom sterker tegen. Zo wordt een verandering van $L$ een meetbare verandering van de stroom.

#figure(
  image("assets/L6-spoel.png", width: 10cm),
  caption: [Spoel met $N$ windingen, doorsnede $A$ en lengte $l$],
  label: <fig:L6-spoel>,
)

== Self-induction <sec:zelfinductie>

Bij een *self-induction sensor* verandert de verplaatsing de inductantie $L$ van één spoel. Een ijzeren core die in de spoel schuift, verandert bijvoorbeeld de permeabiliteit $mu$ en dus ook $L$.

Zo'n sensor is eenvoudig en zeer compact, maar het nadeel is dat de self-induction $L$ *niet lineair* verandert met de verplaatsing. Men gebruikt het principe onder meer in telemetrie, waar de spoel deel uitmaakt van een *LC-oscillator* (@fig:L6-lc). Verandert $L$ door de verplaatsing, dan verschuift de resonantiefrequentie $f_0$ van de kring, die je draadloos kunt uitlezen:

#frm(
  "Resonantiefrequentie LC-kring",
  $f_0 = 1 / (2 pi sqrt(L C))$,
  [Een verandering van $L$ of $C$ verschuift de resonantiefrequentie, die je draadloos kan uitlezen.],
)

met:
- $f_0$ --- resonantiefrequentie [Hz]
- $L$ --- inductantie van de spoel [H]
- $C$ --- capaciteit in de kring [F]

Een andere toepassing van zo'n LC-kring (@fig:L6-lc) is de *inductive proximity sensor* (@fig:L6-eddy), die detecteert of er metaal in de buurt is. Een oscillator voedt een open spoel, die een hoogfrequent magnetisch veld opwekt. Komt er een metalen voorwerp in dat veld, dan induceert het wisselende veld daarin gesloten kringstromen: *wervelstromen* (*eddy currents*). Die stromen dissiperen energie door de ohmse weerstand van het metaal en dempen zo de oscillatie van de kring, waardoor de amplitude daalt. Een amplitudedetector merkt die daling op en schakelt de uitgang om.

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
    caption: [LC-kring],
    label: <fig:L6-lc>,
  ),
  figure(
    image("assets/L6-eddy.png", width: 100%),
    caption: [Inductive proximity sensor met eddy currents],
    label: <fig:L6-eddy>,
  ),
)

Zo'n proximity sensor levert dus een aan/uit-detectie met een bereik van enkele millimeters, geen nauwkeurige afstandsmeting. Een variant is de *ring sensor*, die kleine metalen onderdelen detecteert die door een ring vallen.

== Mutual induction <sec:mutueel>

Voor een continue verplaatsingsmeting schakelen we over naar *mutual induction*, met twee spoelen die elektrisch niet met elkaar verbonden zijn. Op de *primaire* spoel leg je een *AC-voeding* aan, een sinusvormige wisselspanning $v_i$:

$ v_i (t) = V_i sin(omega t) quad "met" quad omega = 2 pi f $

Die spanning stuurt een wisselstroom $i_p (t)$ door de primaire spoel, en die stroom wekt een wisselend magnetisch veld $B$ op. Een deel van dat veld loopt door de *secundaire* spoel. Omdat de flux daar voortdurend verandert, wordt er een spanning $v_o$ in geïnduceerd (wet van Faraday). De secundaire spoel krijgt zelf geen voeding, dus haar spanning is de uitgang van de sensor. Die uitgangsspanning is evenredig met hoe snel de primaire stroom verandert:

$ v_o (t) = M(x) (d i_p (t)) / (d t) $

In een spoel loopt de stroom achter op de spanning met een faseverschil $phi$, dus $i_p (t) = I_p sin(omega t - phi)$. Afleiden naar de tijd brengt een factor $omega$ naar voren en maakt van de sinus een cosinus:

$ v_o (t) = omega M(x) I_p cos(omega t - phi) $

met:
- $v_i$, $v_o$ --- ingangsspanning (primair) en uitgangsspanning (secundair) [V]
- $V_i$ --- amplitude van de AC-voeding [V]
- $f$, $omega$ --- frequentie [Hz] en pulsatie [rad/s] van de voeding
- $i_p$, $I_p$ --- stroom door de primaire spoel en de amplitude ervan [A]
- $phi$ --- faseverschil tussen $v_i$ en $i_p$ [rad]
- $x$ --- verplaatsing van de core [m]
- $M(x)$ --- mutuele inductantie, de maat voor de koppeling tussen beide spoelen [H]
- $t$ --- tijd [s]

Een AC-voeding is hier noodzakelijk. Bij een gelijkspanning wordt de stroom $i_p$ kort na het inschakelen constant, dus $d i_p \/ d t = 0$. Daardoor komt er niets uit de secundaire spoel, waar de core ook staat.

De beweegbare *core* bepaalt hoeveel flux van de primaire tot in de secundaire spoel raakt, en dus de mutuele inductantie $M(x)$. Verschuift de core, dan blijft de uitgang een sinus met dezelfde frequentie, maar haar *amplitude* verandert. Uit die amplitude (of de evenredige RMS-waarde) volgt de positie $x$. De uitgang hangt ook af van de geometrie van de spoelen en van de frequentie en amplitude van de stroom, dus die houd je constant.

De spoelen en de core raken elkaar niet, dus er is weinig slijtage. Het verband tussen positie en spanning is wel *niet lineair*. Met één secundaire spoel is de uitgang $v_o$ *maximaal* als de core in het midden staat (@fig:L6-mutueel). De uitgang daalt langs beide kanten van het midden. Eén amplitude past dus bij twee posities, zodat je de kant niet kent. De LVDT (@sec:lvdt) lost dat op met een tweede secundaire spoel.

Ook de frequentie van de excitatie bepaalt hoe groot de uitgang is, omdat de secundaire spoel een *resonantiefrequentie* heeft. Haar parasitaire wikkelingscapaciteit (of een parallelle condensator) vormt namelijk samen met de spoelinductantie een LC-kring. Als de excitatie op die resonantiefrequentie werkt, dan heffen de inductieve en de capacitieve reactantie elkaar op. Het uitgangssignaal bereikt dan zijn maximale amplitude.

#figure(
  image("assets/L6-mutueel.png", width: 7.5cm),
  caption: [Mutual induction met één secundaire spoel: de uitgang $V_o$ (RMS) is maximaal met de core in het midden],
  label: <fig:L6-mutueel>,
)

== De LVDT <sec:lvdt>

=== Werking <sec:lvdt-werking>

#concept(title: "LVDT (Linear Variable Differential Transformer)")[
  Een LVDT heeft één primaire spoel tussen twee secundaire spoelen, die *tegengesteld in serie* geschakeld zijn. De uitgang is het *verschil* $V_(o 1) - V_(o 2)$ van de twee secundaire spanningen. Een beweegbare core bepaalt hoe sterk elke secundaire gekoppeld is.
]

Een LVDT is dus een transformator met één ingang en twee uitgangen. De primaire spoel krijgt een wisselspanning en wekt in beide secundaire spoelen een spanning op (@fig:L6-lvdt). De core is een staafje dat de flux geleidt. De secundaire spoel waar het meeste van de core in zit, vangt de meeste flux en krijgt dus de grootste spanning.

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    // Core en staafje
    rect((-0.5, 1.38), (6.5, 1.62), fill: schoolGray.lighten(55%), stroke: 0.7pt + slate)
    rect((1.6, 1.25), (4.4, 1.75), fill: schoolBlue.lighten(75%), stroke: 0.9pt + schoolBlue, radius: 0.08)
    content((3.0, 1.5), text(size: 7.5pt, weight: "bold", fill: deepblue)[core])

    // Bovenste spoelen: secundair 1, primair A, secundair 2 (windingen schematisch boven de core)
    let coil(x0, x1, y, dir, kl, lbl) = {
      let n = 4
      let w = (x1 - x0) / n
      for i in range(n) {
        let cx = x0 + (i + 0.5) * w
        arc((cx - w / 2, y), start: if dir > 0 { 180deg } else { 0deg }, stop: if dir > 0 { 0deg } else { 180deg }, radius: w / 2, anchor: "origin", stroke: 1.0pt + kl)
      }
      if lbl != none { content(((x0 + x1) / 2, y + dir * 0.45), text(size: 8pt, fill: kl)[#lbl]) }
    }

    // Primaire spoel A in het midden (boven)
    coil(2.2, 3.8, 2.05, 1, schoolOrange, none)
    line((2.2, 2.05), (2.2, 2.75), (2.7, 2.75), stroke: 0.8pt + slate)
    line((3.8, 2.05), (3.8, 2.75), (3.3, 2.75), stroke: 0.8pt + slate)
    circle((3.0, 2.75), radius: 0.3, fill: white, stroke: 0.85pt + schoolOrange)
    content((3.0, 2.75), text(size: 8pt, fill: schoolOrange)[$tilde$])
    content((3.0, 3.3), text(size: 8pt, weight: "bold", fill: schoolOrange)[Primair $V_i$])

    // Secundaire spoel 1 links en 2 rechts (onder, tegengesteld in serie)
    coil(0.3, 1.9, 0.95, -1, schoolBlue, $V_(o 1)$)
    coil(4.1, 5.7, 0.95, -1, schoolTeal, $V_(o 2)$)

    // Tegengesteld in serie geschakeld: binnenklemmen gekruist/verbonden zodat V_o = V_o1 - V_o2
    line((0.3, 0.95), (0.3, -0.15), (2.4, -0.15), stroke: 0.8pt + slate)
    line((1.9, 0.95), (1.9, 0.35), (5.7, 0.35), (5.7, 0.95), stroke: 0.8pt + slate)
    line((4.1, 0.95), (4.1, -0.15), (3.6, -0.15), stroke: 0.8pt + slate)
    circle((2.4, -0.15), radius: 0.06, fill: white, stroke: 0.85pt + slate)
    circle((3.6, -0.15), radius: 0.06, fill: white, stroke: 0.85pt + slate)
    content((3.0, -0.52), text(size: 8.5pt, weight: "bold")[$V_o = V_(o 1) - V_(o 2)$])
  }),
  caption: [LVDT: primaire spoel $V_i$ in het midden, secundairen links en rechts tegengesteld in serie, beweegbare core],
  label: <fig:L6-lvdt>,
)

*Tegengesteld in serie* betekent dat de twee secundairen na elkaar geschakeld zijn, maar de tweede omgekeerd. Daardoor trekken hun spanningen elkaar af, en meet je aan de twee uiteinden één uitgangsspanning:

$ V_o = V_(o 1) - V_(o 2) $

met:
- $V_o$ --- uitgangsspanning van de LVDT [V]
- $V_(o 1)$, $V_(o 2)$ --- spanningen van de twee secundaire spoelen [V]

Zo zijn er drie standen van de core:
- In het midden vangen beide secundairen evenveel flux, dus $V_(o 1) = V_(o 2)$ en de uitgang $V_o$ is nul.
- Richting spoel 1 stijgt $V_(o 1)$ en daalt $V_(o 2)$, dus spoel 1 wint.
- Richting spoel 2 gebeurt het omgekeerde, dus spoel 2 wint.

Hoe verder de core uit het midden zit, hoe groter het verschil. Rond het midden is dat verband lineair, en dat is het meetbereik (@fig:L6-lvdt-verschil). In die grafiek staat $V_(o 2)$ al negatief getekend, omdat die spoel omgekeerd geschakeld is. Bij één secundaire spoel is het midden een maximum, maar bij de LVDT is het de nulpositie.

#figure(
  fig-canvas(length: 0.95cm, {
    import cetz.draw: *
    // Assen: x van -4.2 tot 4.2, V_o van -2.1 tot 2.1
    fig-pijl-lijn((-4.3, 0), (4.5, 0), dubbel: false)
    fig-pijl-lijn((0, -2.1), (0, 2.2), dubbel: false)
    content((4.75, 0), anchor: "west", text(size: 8pt)[positie $x$])
    content((0, 2.42), text(size: 8pt)[$V_o$])

    // Klokvormige curves Vo1 (positief, piek bij -1.7) en Vo2 (negatief, piek bij +1.7)
    let vo1(x) = 1.65 * calc.exp(-0.45 * calc.pow(x + 1.65, 2))
    let vo2(x) = -1.65 * calc.exp(-0.45 * calc.pow(x - 1.65, 2))
    let pts1 = range(0, 81).map(i => { let x = -4.0 + i * 0.1; (x, vo1(x)) })
    let pts2 = range(0, 81).map(i => { let x = -4.0 + i * 0.1; (x, vo2(x)) })
    let ptsd = range(0, 81).map(i => { let x = -4.0 + i * 0.1; (x, vo1(x) + vo2(x)) })

    // Lineaire werkgebied markering rond x = 0 (vóór de curves tekenen zodat vulling niet afdekt)
    rect((-1.15, -1.55), (1.15, 1.55), fill: schoolBlue.lighten(94%), stroke: (paint: schoolBlue, thickness: 0.5pt, dash: "dotted"))
    content((0.0, -1.85), text(size: 7pt, fill: schoolBlue)[lineair bereik])

    line(..pts1, stroke: (paint: schoolOrange, thickness: 1.0pt, dash: "dashed"))
    line(..pts2, stroke: (paint: schoolTeal, thickness: 1.0pt, dash: "dashed"))
    line(..ptsd, stroke: 1.6pt + schoolBlue)

    content((-2.65, 1.3), anchor: "east", text(size: 8pt, fill: schoolOrange)[$V_(o 1)$])
    content((2.65, -1.3), anchor: "west", text(size: 8pt, fill: schoolTeal)[$-V_(o 2)$])
    content((-1.55, 1.85), anchor: "south", text(size: 8.5pt, weight: "bold", fill: schoolBlue)[$V_o = V_(o 1) - V_(o 2)$])
  }),
  caption: [$V_(o 1)$, $-V_(o 2)$ en hun verschil $V_(o 1) - V_(o 2)$ in functie van de core-positie],
  label: <fig:L6-lvdt-verschil>,
)

=== Richting: de fase <sec:lvdt-fase>

De uitgang $V_o$ is geen gelijkspanning (DC) maar een sinus (AC), omdat de voeding een sinus is. Een gewone AC-voltmeter meet alleen de grootte (*amplitude* of RMS-waarde) van die sinus, zonder naar de fase te kijken. Daardoor meet je evenveel spanning bij een core 2 mm links als 2 mm rechts van het midden, en vormt de gemeten amplitude in functie van de positie een V-vorm.

Het verschil tussen links en rechts zit in de *fase*. Wint spoel 1, dan loopt de uitgang gelijk op met de excitatie (*in fase*): beide zijn tegelijk positief. Wint spoel 2, dan staat de uitgang ondersteboven (*in tegenfase*, $180 degree$ verschoven): ze is negatief terwijl de excitatie positief is (@fig:L6-lvdt-fase-signalen). De amplitude zegt dus *hoe ver* de core uit het midden zit, en de fase zegt *aan welke kant*. In @fig:L6-lvdt-fase zie je beide samen terwijl de core van de ene naar de andere kant schuift.

#figure(
  fig-canvas(length: 0.88cm, {
    import cetz.draw: *
    let golf(y0, amp, fase, kl) = {
      line((0, y0), (5.2, y0), stroke: 0.45pt + gray)
      line(
        ..range(0, 101).map(i => {
          let t = i / 100 * 4 * calc.pi
          (i / 100 * 5.0, y0 + amp * calc.sin(t + fase))
        }),
        stroke: 1.2pt + kl,
      )
    }
    let lvdt-mini(y0, cx, lbl) = {
      rect((6.2, y0 - 0.25), (9.0, y0 + 0.25), stroke: 0.7pt + slate, fill: schoolGray.lighten(85%))
      rect((cx, y0 - 0.14), (cx + 1.5, y0 + 0.14), fill: schoolBlue.lighten(70%), stroke: 0.7pt + schoolBlue)
      content((6.7, y0 - 0.5), text(size: 7pt)[S])
      content((7.6, y0 - 0.5), text(size: 7pt)[P])
      content((8.5, y0 - 0.5), text(size: 7pt)[S])
      content((9.3, y0), anchor: "west", text(size: 7.5pt)[#lbl])
    }

    golf(4.6, 0.42, 0, slate)
    content((6.2, 4.6), anchor: "west", text(size: 8.5pt, weight: "bold")[Excitatie])

    golf(3.1, 0.36, 0, schoolBlue)
    lvdt-mini(3.1, 6.25, [links ($0 degree$ in fase)])

    golf(1.6, 0.05, 0, schoolGray)
    lvdt-mini(1.6, 6.85, [midden ($V_o approx 0$)])

    golf(0.1, 0.36, calc.pi, schoolRed)
    lvdt-mini(0.1, 7.45, [rechts ($180 degree$ tegenfase)])
  }),
  caption: [Excitatie en uitgang voor drie core-posities: rechts is $180 degree$ verschoven],
  label: <fig:L6-lvdt-fase-signalen>,
)

#figure(
  image("assets/L6-lvdt-fase.png", width: 9.5cm),
  caption: [Verplaatsing $x$ en uitgang $v_o$ in de tijd: de fase is $0 degree$ of $180 degree$ naargelang de kant],
  label: <fig:L6-lvdt-fase>,
)

Een voltmeter is niet genoeg om de kant te kennen. Daarom schakel je na de secundaire spoelen een synchrone detector. Die zet het AC-signaal om naar een gelijkspanning (DC) en behoudt het teken van de fase.

#concept(title: "Synchrone (phase sensitive) detectie")[
  Een *phase sensitive detector* (PSD) vergelijkt de fase van de sensoruitgang met die van de excitatie en geeft een gelijkspanning (DC) die *positief of negatief* kan zijn.
]

Het doel is één gelijkspanning waarvan de *grootte* de afstand geeft en het *teken* de kant. De PSD doet dat in twee stappen:

+ *Omklappen.* Een synchrone schakelaar schakelt tussen het directe sensorsignaal (versterking $+1$) en het geïnverteerde signaal (versterking $-1$), gestuurd door de excitatie als referentiesignaal. Is de excitatie positief, dan laat de schakelaar het signaal door zoals het is; is de excitatie negatief, dan draait de schakelaar het teken van de sensoruitgang om.
+ *Uitmiddelen.* Een laagdoorlaatfilter houdt van het resultaat alleen het gemiddelde over (de DC-waarde).

Staat de uitgang in fase met de excitatie, dan klapt de schakelaar precies de negatieve helften om, dus alles komt boven nul. In tegenfase worden juist de positieve helften omgeklapt, dus alles komt onder nul (@fig:L6-psd).

#figure(
  fig-canvas({
    import cetz.draw: *
    let golf(x0, y0, f, kleur) = line(
      ..range(0, 121).map(i => {
        let t = i / 120 * 4 * calc.pi
        (x0 + i / 120 * 5, y0 + 0.55 * f(t))
      }),
      stroke: 1.3pt + kleur,
    )
    let kolommen = ((2.9, 1, [in fase (spoel 1)]), (8.9, -1, [in tegenfase (spoel 2)]))
    let rijen = ((4.8, [excitatie]), (3.2, [sensoruitgang]), (1.2, [na omklappen]))
    for (y, naam) in rijen {
      content((2.6, y), anchor: "east", text(size: 9pt, naam))
    }
    for (x, teken, titel) in kolommen {
      content((x + 2.5, 5.8), text(size: 9.5pt, weight: "bold", titel))
      for (y, _) in rijen {
        line((x, y), (x + 5, y), stroke: 0.5pt + gray)
      }
      golf(x, 4.8, t => calc.sin(t), slate)
      golf(x, 3.2, t => teken * calc.sin(t), schoolBlue)
      golf(x, 1.2, t => teken * calc.abs(calc.sin(t)), schoolBlue)
      let gem = 1.2 + teken * 0.55 * 2 / calc.pi
      line((x, gem), (x + 5, gem), stroke: (paint: schoolRed, thickness: 1.4pt, dash: "dashed"))
    }
    content((8.4, -0.1), text(size: 9pt, fill: schoolRed)[streeplijn: gemiddelde na het laagdoorlaatfilter (de DC-uitgang)])
  }),
  caption: [Werking van de PSD: omklappen als de excitatie negatief is, daarna uitmiddelen],
  label: <fig:L6-psd>,
)

Hoe verder de core uit het midden zit, hoe hoger de bulten en dus hoe groter de gelijkspanning. Een gewone gelijkrichter klapt altijd de negatieve helften om, ook in tegenfase. Alles wordt dan positief en je bent de kant kwijt.

In wezen vermenigvuldigt de PSD het sensorsignaal met de excitatie. Neem een excitatie $sin(omega t)$ en een sensoruitgang $A sin(omega t + phi)$. Het product van twee sinussen is te schrijven als een verschil van cosinussen:

$ sin(omega t) dot A sin(omega t + phi) = A / 2 [cos phi - cos(2 omega t + phi)] $

met:
- $A$ --- amplitude van de sensoruitgang [V]
- $phi$ --- faseverschil tussen sensoruitgang en excitatie [rad of $degree$]
- $omega$ --- hoekfrequentie van de excitatie [rad/s]
- $t$ --- tijd [s]

Het laagdoorlaatfilter haalt de term op $2 omega$ weg, waardoor alleen $A \/ 2 dot cos phi$ overblijft. Dat geeft $+A\/2$ bij $phi = 0 degree$ en $-A\/2$ bij $phi = 180 degree$. Een storing die $90 degree$ verschoven is (kwadratuursignaal) valt weg, omdat $cos 90 degree = 0$.

=== Detectiecircuit en ratiometrische meting <sec:lvdt-detectie>

Je kan de uitlezing ook door één chip laten doen, bijvoorbeeld de AD598 (@fig:L6-ad598). Die bevat een oscillator die de primaire spoel voedt. De chip meet de twee secundairen *apart*, niet als één verschil. Hij kent dus de amplitude van elke spoel, en het teken van $V_A - V_B$ zegt meteen welke spoel wint.

Het verschil alleen heeft nog een probleem. Zakt de voedingsspanning 10 %, dan zakken $V_A$ en $V_B$ ook 10 %, en lijkt het alsof de core verschoven is. Daarom deelt de chip het verschil door de som:

$ V_"uit" tilde (V_A - V_B) / (V_A + V_B) $

met:
- $V_"uit"$ --- uitgangsspanning van het detectiecircuit [V]
- $V_A$, $V_B$ --- amplitudes van de twee secundaire spanningen [V]

Boven en onder de breukstreep komt dan dezelfde factor $0.9$, die in de verhouding wegvalt. De uitkomst hangt alleen nog van de positie van de core af, wat men een *ratiometrische* meting noemt. Daarna volgen een filter, dat de draaggolf (de wisselspanning van de voeding) weghaalt, en een versterker.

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

    // Ground aan pin 17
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
  caption: [Detectiecircuit met de AD598: oscillator, $(A - B) / (A + B)$, filter en versterker],
  label: <fig:L6-ad598>,
)

#examenbox[Valkuil: de ratiometrische meting deelt het verschil $A - B$ door de som $A + B$. Daardoor is de LVDT ongevoelig voor variaties van de excitatie. De fasedetectie geeft alleen de richting. Oefenvraag: zie @sec:ex-mc-inductief.]

=== Eigenschappen <sec:lvdt-eigenschappen>

#table(
  columns: (1fr, 1fr),
  table.header([*Voordelen*], [*Nadelen*]),
  [lineair over een groot bereik (lineariteitsfout $plus.minus 0.25 %$) \ verplaatsing in twee richtingen meetbaar door de faseomkering in het nulpunt \ zeer gevoelig, $0.5$ tot $2 "mV"$ per $0.01 "mm"$ per volt excitatie (veel meer dan rekstroken) \ bereik $0.1$ tot $250 "mm"$ \ contactloos mogelijk \ zeer hoge precisie, lange levensduur, kleine hysteresis],
  [AC-voeding nodig \ detectiecircuit nodig],
)

== Synchro's en resolvers <sec:resolver>

Om een *hoek* $theta$ te meten gebruikt men een roterende transformator. Een rotorspoel wordt gevoed met $V sin(omega t)$ en induceert een spanning in de statorspoelen. Hoe groot die spanning is, hangt af van de rotorhoek $theta$.

=== Synchro <sec:synchro>

Een *synchro* heeft drie statorspoelen die onder $120 degree$ in ster (Y) geschakeld zijn (@fig:L6-synchro). De spanning tussen twee aansluitingen is de vectorsom van twee statorspanningen:

$ V_(S 1 - S 3) = V sin(omega t) sin theta \ V_(S 3 - S 2) = V sin(omega t) sin(theta + 120 degree) \ V_(S 2 - S 1) = V sin(omega t) sin(theta + 240 degree) $

met:
- $V_(S 1 - S 3)$, $V_(S 3 - S 2)$, $V_(S 2 - S 1)$ --- spanningen tussen twee statorklemmen [V]
- $V$ --- amplitude van de excitatiespanning [V]
- $omega$ --- hoekfrequentie van de excitatie [rad/s]
- $t$ --- tijd [s]
- $theta$ --- hoek van de rotor [$degree$ of rad]

Synchro's worden vandaag *niet meer gebruikt*: door hun drie statorspoelen zijn ze omvangrijker en complexer dan moderne alternatieven, en ze werden vervangen door compactere 2-wikkelingsresolvers (@sec:resolver-werking) en digitale encoders (@ch:optisch).

#figure(
  image("assets/L6-synchro.png", width: 7.5cm),
  caption: [Synchro: drie statorspoelen in Y],
  label: <fig:L6-synchro>,
)

=== Resolver <sec:resolver-werking>

Een *resolver* heeft twee statorspoelen die onder $90 degree$ staan. Doordat de tweede spoel $90 degree$ verschoven is ($sin(theta + 90 degree) = cos theta$), geeft de ene spoel een sinusuitgang en de andere een cosinusuitgang:

#frm(
  "Resolver",
  $V_(S 1 - S 3) = V sin(omega t) sin theta quad quad V_(S 4 - S 2) = V sin(omega t) cos theta$,
  [Samen bepalen de sinus en de cosinus de *absolute* hoek $theta$ van de rotor.],
)

met:
- $V_(S 1 - S 3)$, $V_(S 4 - S 2)$ --- spanningen over de sinus- en de cosinuswikkeling [V]
- $V$ --- amplitude van de excitatiespanning [V]
- $omega$ --- hoekfrequentie van de excitatie [rad/s]
- $t$ --- tijd [s]
- $theta$ --- hoek van de rotor [$degree$ of rad]

Bij een *borstelloze resolver* wordt de rotor gevoed via een roterende transformator, zodat er geen sleepcontacten nodig zijn (@fig:L6-resolver).

#figure(
  image("assets/L6-resolver.png", width: 10cm),
  caption: [Resolver zonder borstelcontact],
  label: <fig:L6-resolver>,
)

De resolver geeft twee wisselspanningen, maar een computer wil één getal voor de hoek. Dat doet de *resolver-to-digital converter* (RDC, @fig:L6-rdc). Hij rekent de hoek niet rechtstreeks uit, maar *schat* een hoek $phi$, controleert hoe fout die schatting is en past ze via een gesloten regellus stapsgewijs aan tot ze gelijk is aan de echte hoek $theta$. @fig:L6-rdc-lus toont die lus.

#figure(
  fig-canvas({
    import cetz.draw: *
    fig-blok((0, 1.8), (3, 2.8), [Fout van de gok], "f")
    fig-blok((4.2, 1.8), (7.2, 2.8), [Detector], "d")
    fig-blok((8.4, 1.8), (11.4, 2.8), [Integrator], "i")
    fig-blok((8.4, 0), (11.4, 1), [VCO], "v")
    fig-blok((0, 0), (3, 1), [Teller $= phi$], "t")
    fig-pijl-lijn((3, 2.3), (4.2, 2.3), dubbel: false)
    fig-pijl-lijn((7.2, 2.3), (8.4, 2.3), dubbel: false)
    fig-pijl-lijn((9.9, 1.8), (9.9, 1), dubbel: false)
    fig-pijl-lijn((8.4, 0.5), (3, 0.5), dubbel: false)
    fig-pijl-lijn((1.5, 1), (1.5, 1.8), dubbel: false)
    content((5.7, 0.8), text(size: 8pt)[pulsen])
    content((2.5, 1.4), text(size: 8pt)[nieuwe gok])
  }),
  caption: [De regellus van de RDC: de gok $phi$ wordt aangepast tot de fout nul is],
  label: <fig:L6-rdc-lus>,
)

*Stap 1: hoe fout is de gok?* De RDC vermenigvuldigt de sinusuitgang met $cos phi$ en de cosinusuitgang met $sin phi$, en trekt de twee van elkaar af. Dat is precies de goniometrische formule voor de sinus van een verschil:

$ V sin(omega t) (sin theta cos phi - cos theta sin phi) = V sin(omega t) sin(theta - phi) $

met:
- $V sin(omega t)$ --- excitatie van de rotor, met $V$ de amplitude [V], $omega$ de hoekfrequentie [rad/s] en $t$ de tijd [s]
- $theta$ --- werkelijke hoek van de rotor [rad]
- $phi$ --- digitale gok van de hoek [rad]

*Stap 2: de wisselspanning wegwerken.* Het resultaat wisselt nog mee met de excitatie. De detector vergelijkt het met de excitatie (de _rotor reference_), net zoals de phase sensitive detector bij de LVDT (@sec:lvdt-fase). Er blijft een foutsignaal $K sin(theta - phi)$ over, met $K$ een constante evenredig met de amplitude [V]. Het teken zegt in welke richting de gok fout zit:
- positief: $phi$ is te klein, dus hoger gokken
- negatief: $phi$ is te groot, dus lager gokken
- nul: $phi = theta$, de gok is juist

*Stap 3: de gok aanpassen.*
+ De *integrator* telt de fout op in de tijd. Zolang er een fout is, verandert zijn uitgangsspanning.
+ Een *VCO* (voltage controlled oscillator) maakt van die spanning pulsen: $f_"uit" = k V_"in"$, met $f_"uit"$ de pulsfrequentie [Hz], $V_"in"$ de ingangsspanning [V] en $k$ een constante [Hz/V]. Hoe hoger de spanning, hoe sneller de pulsen.
+ Een *up/down-teller* telt die pulsen op of af naargelang het teken van de fout. De stand van de teller *is* de gok $phi$, die teruggaat naar stap 1.
+ In de volledige omzetter (@fig:L6-rdc) houden *latches* (tijdelijk geheugen) de stand even vast, zodat je ze kan uitlezen terwijl de teller doorloopt.

Is de fout nul, dan blijft de teller staan en is $phi = theta plus.minus 1 "LSB"$ (least significant bit, de kleinste stap van de teller).

*Gratis erbij: de snelheid.* Draait de rotor aan een constante snelheid, dan moet de teller even snel blijven meelopen. De uitgang van de integrator bepaalt hoe snel de teller loopt, dus die spanning is meteen een maat voor de hoeksnelheid (_velocity_ in de figuur).

#figure(
  image("assets/L6-rdc.png", width: 100%),
  caption: [Resolver-to-digital converter],
  label: <fig:L6-rdc>,
)

#table(
  columns: (1fr, 1fr),
  table.header([*Voordelen resolver*], [*Nadelen*]),
  [lange levensduur (hangt af van de lagers) \ absolute hoekmeting \ niet duur voor deze precisie (vergeleken met optische encoders) \ klein, zeer robuust (*very robust*) \ standaard verwerkingselektronica beschikbaar],
  [elektronische verwerking nodig],
)

== Inductosyn <sec:inductosyn>

De *inductosyn* werkt als een resolver, maar meet een *lineaire* verplaatsing $X$. Op een vaste schaal (liniaal) ligt één lange geleider die op en neer loopt in een *blokpatroon* (@fig:L6-meander en @fig:L6-inductosyn). Die geleider wordt gevoed met $V sin(omega t)$. Een glijder (slider) erboven heeft twee wikkelingen die een kwart periode ($90 degree$) verschoven zijn. Door die verschuiving geeft de ene een sinus- en de andere een cosinusuitgang:

#figure(
  fig-canvas({
    import cetz.draw: *
    let pts = ((0, 0),)
    for i in range(5) {
      let x = i * 1.4
      pts += ((x + 0.35, 0), (x + 0.35, 1.2), (x + 1.05, 1.2), (x + 1.05, 0), (x + 1.4, 0))
    }
    line(..pts, stroke: 1.4pt + schoolBlue)
    line((0.35, -0.35), (1.75, -0.35), mark: (start: "stealth", end: "stealth", fill: slate, scale: 0.4), stroke: 0.6pt + slate)
    content((1.05, -0.65), [$S$])
  }),
  caption: [Blokpatroon van de geleider op de vaste schaal, met spoed $S$],
  label: <fig:L6-meander>,
)

#frm(
  "Inductosyn",
  $V_"sin" = K V sin(omega t) sin((2 pi X) / S) \  V_"cos" = K V sin(omega t) cos((2 pi X) / S)$,
  [Binnen één spoed geeft de verhouding van beide de fijne positie; het aantal doorlopen spoeden geeft de grove positie.],
)

met:
- $V_"sin"$, $V_"cos"$ --- sinus- en cosinusuitgangsspanning van de glijder [V]
- $X$ --- verplaatsing van de glijder [m]
- $S$ --- spoed (pitch): afstand tussen opeenvolgende blokken van de schaal [m]
- $V sin(omega t)$ --- excitatiespanning, met $V$ de amplitude [V], $omega$ de hoekfrequentie [rad/s] en $t$ de tijd [s]
- $K$ --- koppelfactor [-]

De signalen zijn klein (millivolt), dus ze moeten versterkt worden. Een omzetter met dezelfde lus als de RDC maakt er een digitale positie van. Door over veel spoeden te middelen bereikt een lineaire inductosyn een resolutie tot $0.5 thin mu"m"$.

#figure(
  image("assets/L6-inductosyn.png", width: 9.5cm),
  caption: [Lineaire inductosyn: schaal en glijder met sinus- en cosinuswikkeling],
  label: <fig:L6-inductosyn>,
)

Er bestaat ook een *roterende* inductosyn, met een continue wikkeling op de rotor en een gesegmenteerde wikkeling op de stator (@fig:L6-inductosyn-rot). Verwante moderne inductieve encoders meten absoluut over $360 degree$ met een resolutie van 10 tot 17 bit.

#figure(
  image("assets/L6-inductosyn-rot.png", width: 8cm),
  caption: [Roterende inductosyn: rotor en stator],
  label: <fig:L6-inductosyn-rot>,
)

#examenbox[Valkuil: verwissel in $V_"out" = V sin(omega t) sin(2 pi X \/ S)$ de verplaatsing $X$ niet met de spoed (pitch) $S$. Oefenvraag: zie @sec:ex-mc-inductief.]

Meer examenvragen over inductieve sensoren, synchrone detectie en de LVDT staan met uitwerking bij de examenvragen (@ch:examenvragen).
