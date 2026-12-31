#import "../../school-template.typ": *

// BRON: Slides/6.induction.pdf (31-36 = potentiometer-oefening, staat in H3)
//       Samenvatting DAQ p.18-24 | examenvragen 2016, 2017, 2019, 23-24, 25-26

= Inductieve sensoren <ch:inductief>

Een inductieve sensor zet een verplaatsing $x$ contactloos om in een spanning $v$ via een magnetisch veld. Een wisselspanning (de *excitatie*) stuurt een stroom $i$ door een spoel en wekt een wisselend magnetisch veld $B$ op. Verschuift een magnetische *core* mee met het voorwerp, dan verandert de inductie en volgt daaruit de positie.

Er zijn twee werkingsprincipes:
- *Self-induction* (@sec:zelfinductie): één spoel waarvan de core de inductantie $L$ en de stroom $i$ verandert.
- *Mutual induction* (@sec:mutueel): een core die de magnetische koppeling en zo de spanning $v_o$ naar een tweede spoel regelt.

De self-induction van een spoel hangt af van het aantal windingen $N$, de geometriefactor $G$ en de permeabiliteit $mu$ van de kern:

#frm(
  "Self-induction van een spoel",
  $L = N^2 G mu$,
  [Verandert $N$, $G$ of $mu$ mee met de verplaatsing, dan kan je die uit $L$ afleiden.],
)

met $L$ de self-induction van de spoel [H], $N$ het aantal windingen [-], $G$ de vormfactor (bepaald door lengte en breedte van de spoel) [m] en $mu$ de permeabiliteit van het medium [H/m].

In de praktijk wijzig je $N$ niet, en de vormfactor $G$ verandert $L$ maar beperkt. Voor een lange spoel (@fig:L6-spoel) geldt bijvoorbeeld $G = A \/ l$, met $A$ de spoeloppervlakte [m#super[2]] en $l$ de spoellengte [m]. Meestal varieer je dus de permeabiliteit $mu$ door een magnetische core in de spoel te schuiven.

== Self-induction <sec:zelfinductie>

Bij een *self-induction sensor* verandert een verplaatsing of naderend materiaal de inductantie $L$ van één spoel (niet de excitatiespanning). Dat kan op drie manieren:

+ *Losse spoel (basisprincipe):* het materiaal (core) verandert de permeabiliteit $mu$ en dus de inductantie $L = N^2 G mu$ (@fig:L6-spoel). Volgens de wet van Lenz werkt een grotere $L$ een wisselstroom sterker tegen via $v(t) = L thin (d i) / (d t)$, met $v(t)$ de spanning over de spoel [V]. Bij dezelfde wisselspanning daalt de stroom dus, en die *stroomverandering* meet je. Het verband met de verplaatsing is niet lineair.

  #figure(
    image("assets/L6-spoel.png", width: 10cm),
    caption: [Spoel met $N$, $A$ en $l$],
    label: <fig:L6-spoel>,
  )

+ *Telemetrie (LC-oscillator):* de spoel zit in een LC-kring (@fig:L6-lc). Het materiaal verandert de inductantie $L$ (of de capaciteit $C$), waardoor de resonantiefrequentie $f_0$ verschuift. Je meet draadloos die *verschuiving van de resonantiefrequentie*.

  #frm(
    "Resonantiefrequentie LC-kring",
    $f_0 = 1 / (2 pi sqrt(L C))$,
    [Stijgt $L$ of $C$, dan daalt $f_0$.],
  )

  met $f_0$ de resonantiefrequentie [Hz] en $C$ de capaciteit in de kring [F].

  #figure(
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
  )

+ *Inductive proximity sensor (LC-kring + open spoel):* denk aan een LC-kring als een schommel die op een vaste frequentie beweegt (@fig:L6-eddy). Nadert een metalen voorwerp, dan wekt het wisselende magnetische veld kringstromen (*wervelstromen* of *eddy currents*) op in het metaal. Die werken als wrijving op de schommel en dissiperen energie in de ohmse weerstand van het metaal, waardoor de *oscillatie-amplitude daalt* en een amplitudedetector de uitgang omschakelt.

  #figure(
    image("assets/L6-eddy.png", width: 9.5cm),
    caption: [Inductive proximity sensor],
    label: <fig:L6-eddy>,
  )

Zo'n sensor detecteert vooral metalen, omdat kunststoffen niet geleiden en de inductantie $L$ nauwelijks beïnvloeden. Doordat het bereik klein en sterk niet-lineair is, krijg je enkel een aan/uit-detectie over enkele millimeters tot centimeters. Een *ring sensor* detecteert op dezelfde manier kleine metalen onderdelen die door een ring vallen.

== Mutual induction <sec:mutueel>

Bij *mutual induction* zijn twee spoelen enkel magnetisch gekoppeld. Een sinusvormige wisselstroom $i_p (t)$ in de *primaire* spoel wekt een wisselend magnetisch veld op. Volgens de wet van Faraday induceert dat veld een uitgangsspanning $v_o$ in de ongevoede *secundaire* spoel:

$ v_o (t) = M(x) (d i_p (t)) / (d t) $

met $v_o$ de uitgangsspanning van de secundaire spoel [V], $M(x)$ de mutuele inductantie bepaald door core-positie $x$ [H] en $i_p$ de primaire stroom [A].

Voed je de primaire spoel met $v_i = V_i sin(omega t)$, dan loopt de stroom door de zelfinductie een hoek $phi$ achter:

$ i_p = I_p sin(omega t - phi) $

Afleiden naar de tijd geeft de uitgang:

$ v_o = omega M(x) I_p cos(omega t - phi) $

De frequentie blijft dus gelijk, en de positie $x$ zit in de *amplitude*.

*AC-voeding is noodzakelijk:* bij gelijkspanning wordt $i_p$ constant, dus $d i_p \/ d t = 0$. Daardoor blijft $v_o = 0$, waar de core ook staat. Omdat $d i_p \/ d t$ ook afhangt van de grootte en frequentie van de primaire stroom, houd je de excitatie constant.

#block(sticky: true)[*Kenmerken:*]
- *Contactloos:* nauwelijks slijtage
- *Niet lineair:* verband tussen positie en spanning
- *Symmetrisch:* met één secundaire spoel is $v_o$ maximaal in het midden (@fig:L6-mutueel)

Omdat de uitgang langs beide kanten van het midden daalt, hoort één amplitude bij twee posities en ken je de kant niet. De LVDT (@sec:lvdt) lost dat op met een tweede secundaire spoel.

#figure(
  image("assets/L6-mutueel.png", width: 7.5cm),
  caption: [Mutual induction: $V_o$ (RMS) maximaal in het midden],
  label: <fig:L6-mutueel>,
)

== De LVDT <sec:lvdt>

=== Werking <sec:lvdt-werking>

#concept(title: "LVDT (Linear Variable Differential Transformer)")[
  Een LVDT heeft één primaire spoel tussen twee secundaire spoelen, die *tegengesteld in serie* geschakeld zijn. De uitgang is het *verschil* $V_(o 1) - V_(o 2)$ van de twee secundaire spanningen. Een beweegbare core bepaalt hoe sterk elke secundaire gekoppeld is.
]

De primaire spoel krijgt een wisselspanning en wekt in beide secundaire spoelen een spanning op (@fig:L6-lvdt). De magnetische core geleidt de flux: de secundaire spoel waarin het meeste van de core zit, krijgt de grootste spanning.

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
  caption: [LVDT: primaire spoel $V_i$ tussen twee tegengestelde secundairen],
  label: <fig:L6-lvdt>,
)

Door de *tegengestelde serieschakeling* staat de tweede secundaire omgekeerd in serie met de eerste, zodat hun spanningen elkaar aftrekken:

$ V_o = V_(o 1) - V_(o 2) $

met $V_o$ de uitgangsspanning van de LVDT [V] en $V_(o 1)$ en $V_(o 2)$ de spanningen van de twee secundaire spoelen [V].

In het midden vangen beide secundaire spoelen evenveel flux, zodat $V_(o 1) = V_(o 2)$ en $V_o = 0$. Schuift de core naar één kant, dan stijgt de flux in die spoel terwijl de andere daalt, waardoor het verschil $V_(o 1) - V_(o 2)$ groeit. Rond het midden loopt dat verschil lineair met de positie, en dat is het meetbereik (@fig:L6-lvdt-verschil). Anders dan bij één secundaire spoel (maximum) is het midden hier de *nulpositie*.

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
  caption: [$V_(o 1)$, $-V_(o 2)$ en $V_(o 1) - V_(o 2)$ tegen core-positie],
  label: <fig:L6-lvdt-verschil>,
)

=== Richting: de fase <sec:lvdt-fase>

Omdat de voeding een sinus is, blijft ook de uitgang $V_o$ een wisselspanning (AC) met gemiddelde waarde nul. Een gewone AC-voltmeter meet alleen de *amplitude* (of RMS-waarde), die nul is in het midden en symmetrisch stijgt naar beide kanten (V-vorm). Zo geeft 2 mm links dezelfde amplitude als 2 mm rechts.

Het verschil zit in de *fase* (@fig:L6-lvdt-fase-signalen). Wint spoel 1, dan is $V_o$ in fase ($0 degree$) met de excitatie. Wint spoel 2, dan is $V_o$ in tegenfase ($180 degree$ verschoven). De amplitude geeft dus de *afstand* tot het midden en de fase de *kant*.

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
  caption: [Excitatie en uitgang voor drie posities: rechts $180 degree$ verschoven],
  label: <fig:L6-lvdt-fase-signalen>,
)

Zo tekent de uitgangsspanning als functie van de verplaatsing $x$ een rechte lijn door nul als je ook het teken van de fase meeneemt (@fig:L6-lvdt-fase).

#figure(
  image("assets/L6-lvdt-fase.png", width: 9.5cm),
  caption: [Verplaatsing $x$ en $v_o$: fase $0 degree$ of $180 degree$ per kant],
  label: <fig:L6-lvdt-fase>,
)

#concept(title: "Synchrone (phase sensitive) detectie")[
  Een *phase sensitive detector* (PSD) heeft twee ingangen: de sensoruitgang en de excitatie als referentie. Hij vergelijkt hun fase en levert een gelijkspanning (DC) die *positief*, *negatief* of *$0 "V"$* (in het midden) is.
]

De PSD werkt in twee stappen:

+ *Omklappen:* een synchrone schakelaar geeft versterking $+1$ bij positieve excitatie, en $-1$ bij negatieve excitatie.
+ *Uitmiddelen:* een laagdoorlaatfilter behoudt enkel de gemiddelde DC-waarde.

In fase klapt de schakelaar de negatieve helften om, dus de uitgang wordt positief (@fig:L6-psd). In tegenfase klapt hij de positieve helften om, dus de uitgang wordt negatief.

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
  caption: [PSD: omklappen bij negatieve excitatie, dan uitmiddelen],
  label: <fig:L6-psd>,
)

Hoe groter de uitwijking, hoe hoger de bulten en dus hoe groter de gelijkspanning. Een gewone (dubbelzijdige) gelijkrichter klapt alles positief en verliest zo de richting.

Wiskundig vermenigvuldigt de PSD de excitatie $sin(omega t)$ met de sensoruitgang $A sin(omega t + phi)$:

$ sin(omega t) dot A sin(omega t + phi) = A / 2 [cos phi - cos(2 omega t + phi)] $

met $A$ de amplitude van de sensoruitgang [V], $phi$ het faseverschil met de excitatie [rad of $degree$] en $omega$ de hoekfrequentie [rad/s].

Het laagdoorlaatfilter haalt de term op $2 omega$ weg, waardoor alleen $A \/ 2 dot cos phi$ overblijft. Dat geeft $+A\/2$ bij $phi = 0 degree$ en $-A\/2$ bij $phi = 180 degree$. Een storing die $90 degree$ verschoven is (kwadratuursignaal) valt weg, omdat $cos 90 degree = 0$.

=== Detectiecircuit en ratiometrische meting <sec:lvdt-detectie>

Een chip zoals de AD598 (@fig:L6-ad598) voedt de primaire spoel via een ingebouwde oscillator en meet beide secundaire amplitudes $V_A$ en $V_B$ *apart*, in plaats van de spoelen in tegenserie te schakelen. Het teken van $V_A - V_B$ geeft dan meteen de kant, zonder synchrone detector.

Zakt de excitatie (spanning of stroom) 10 %, dan dalen $V_A$ en $V_B$ ook 10 %, wat een schijnbare verplaatsing geeft. Daarom deelt de chip het verschil door de som:

$ V_"uit" tilde (V_A - V_B) / (V_A + V_B) $

met $V_"uit"$ de uitgangsspanning van het detectiecircuit [V] en $V_A$ en $V_B$ de amplitudes van de twee secundaire spanningen [V].

In teller en noemer valt dezelfde factor $0.9$ weg, zodat de uitkomst enkel van de core-positie afhangt (*ratiometrische* meting). Daarna haalt een filter de draaggolf (de wisselspanning van de voeding) weg en versterkt een versterker het signaal.

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    // AD598 chip kader
    rect((3.4, 0.25), (11.4, 3.95), fill: schoolBlue.lighten(96%), stroke: 1.1pt + schoolBlue, radius: 0.15)
    content((9.7, 2.95), text(weight: "bold", size: 10pt, fill: deepblue)[AD598])

    // LVDT links: primaire spoel, core, twee secundaire spoelen met middenaftakking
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
    content((1.38, 0.35), text(size: 8pt, weight: "bold")[LVDT])

    // Excitatieleidingen (van pin 3 en pin 2 naar de primaire spoel)
    line((6.95, 3.95), (6.95, 4.45), (0.8, 4.45), (0.8, 2.52), stroke: 0.8pt + slate, mark: (end: "stealth", fill: slate, scale: 0.45))
    line((7.85, 3.95), (7.85, 4.95), (0.3, 4.95), (0.3, 1.15), (0.8, 1.15), (0.8, 1.4), stroke: 0.8pt + slate, mark: (end: "stealth", fill: slate, scale: 0.45))
    content((4.1, 5.35), text(size: 7.5pt, weight: "bold")[EXCITATION (CARRIER)])

    // Blokken binnen AD598: bovenste rij (OSC -> AMP -> beide uitgangspinnen 3 en 2)
    fig-blok((4.0, 2.65), (5.2, 3.35), text(size: 8pt)[OSC], "osc", vul: white)
    fig-blok((5.65, 2.65), (6.95, 3.35), text(size: 8pt)[AMP], "amp1", vul: white)
    fig-pijl-lijn((5.2, 3.0), (5.65, 3.0), dubbel: false)
    line((6.95, 3.18), (7.3, 3.18), (7.3, 3.55), (6.95, 3.55), (6.95, 3.73), stroke: 0.8pt + slate, mark: (end: "stealth", fill: slate, scale: 0.4))
    line((6.95, 2.82), (7.85, 2.82), (7.85, 3.73), stroke: 0.8pt + slate, mark: (end: "stealth", fill: slate, scale: 0.4))

    // Onderste rij: (A - B) / (A + B) -> FILTER -> AMP -> V_OUT
    fig-blok((4.15, 0.6), (6.55, 1.8), text(size: 8pt)[$(A - B) / (A + B)$], "ab", vul: white)
    fig-blok((7.05, 0.8), (8.65, 1.6), text(size: 8pt)[FILTER], "flt", vul: white)
    fig-blok((9.15, 0.8), (10.75, 1.6), text(size: 8pt)[AMP], "amp2", vul: white)
    fig-pijl-lijn((6.55, 1.2), (7.05, 1.2), dubbel: false)
    fig-pijl-lijn((8.65, 1.2), (9.15, 1.2), dubbel: false)
    fig-pijl-lijn((10.75, 1.2), (12.15, 1.2), dubbel: false)
    content((12.3, 1.2), anchor: "west", text(size: 8pt)[$V_"OUT"$])

    // Secundaire verbindingen V_A (pin 11) en V_B (pin 10) naar (A - B)/(A + B)
    line((2.05, 2.98), (3.4, 2.98), stroke: 0.8pt + slate)
    line((3.4, 2.98), (3.78, 2.98), (3.78, 1.5), (4.15, 1.5), stroke: 0.8pt + slate, mark: (end: "stealth", fill: slate, scale: 0.4))
    line((2.05, 0.9), (3.4, 0.9), stroke: 0.8pt + slate)
    line((3.4, 0.9), (4.15, 0.9), stroke: 0.8pt + slate, mark: (end: "stealth", fill: slate, scale: 0.4))
    content((2.75, 3.38), text(size: 7.5pt)[$V_A$])
    content((2.75, 0.5), text(size: 7.5pt)[$V_B$])

    // Middenaftakking naar ground en pin 17
    line((2.05, 1.85), (3.4, 1.85), stroke: 0.8pt + slate)
    line((2.55, 1.85), (2.55, 1.48), stroke: 0.8pt + slate)
    circle((2.55, 1.85), radius: 0.05, fill: slate, stroke: none)
    line((2.35, 1.48), (2.75, 1.48), stroke: 0.9pt + slate)
    line((2.43, 1.39), (2.67, 1.39), stroke: 0.9pt + slate)
    line((2.50, 1.30), (2.60, 1.30), stroke: 0.9pt + slate)

    let pin(x, y, nr) = {
      circle((x, y), radius: 0.22, fill: white, stroke: 0.8pt + slate)
      content((x, y), text(size: 7.5pt, weight: "bold")[#nr])
    }
    pin(3.4, 2.98, "11")
    pin(3.4, 1.85, "17")
    pin(3.4, 0.9, "10")
    pin(6.95, 3.95, "3")
    pin(7.85, 3.95, "2")
    pin(11.4, 1.2, "16")
  }),
  caption: [AD598: oscillator, $(A - B) / (A + B)$, filter en versterker],
  label: <fig:L6-ad598>,
)

#examenbox[De ratiometrische meting deelt het verschil $A - B$ door de som $A + B$. Daardoor is de LVDT ongevoelig voor variaties van de excitatie. De fasedetectie geeft alleen de richting. Oefenvraag: zie @sec:ex-mc-inductief.]

=== Eigenschappen <sec:lvdt-eigenschappen>

*Voordelen:*
- *Lineair bereik:* lineariteitsfout $plus.minus 0.25 %$ over een groot bereik.
- *Tweerichtingsmeting:* faseomkering in het nulpunt geeft de richting.
- *Gevoelig:* $0.5$ tot $2 "mV"$ per $0.01 "mm"$ per volt (hoger dan rekstroken).
- *Meetbereik:* $0.1$ tot $250 "mm"$.
- *Contactloos:* amper wrijving of slijtage mogelijk.
- *Precies en duurzaam:* bestand tegen water, olie, stof en schokken.
- *Lange levensduur:* meer dan $10$ miljoen bewegingen, kleine hysteresis.

*Nadelen:*
- *AC-voeding nodig:* onhandig voor batterijtoepassingen.
- *Detectiecircuit nodig:* brengt een extra kost met zich mee.

== Resolvers <sec:resolver>

Een *resolver* meet een *hoek* $theta$ met het principe van de LVDT: een spoel op de rotor wekt in vaste statorspoelen een spanning op die afhangt van de rotorstand.

=== Werking <sec:resolver-werking>

Op de rotorspoel staat de excitatie $V sin(omega t)$. Haar wisselveld draait met de rotor mee, dus hangt het van $theta$ af hoeveel een statorspoel ervan opvangt: niets als ze loodrecht op het veld staat, het maximum als ze ermee in lijn ligt, en een halve toer verder weer het maximum met omgekeerd teken. De amplitude volgt dus een sinus van $theta$.

Eén sinuswaarde past bij twee hoeken ($sin 30 degree = sin 150 degree$). Daarom staat er een tweede statorspoel $90 degree$ verder, die $sin(theta + 90 degree) = cos theta$ geeft. Bij beide waarden samen past maar één hoek, dus meet je *absoluut* over $360 degree$, meteen na het inschakelen.

#frm(
  "Resolver",
  $V_(S 1 - S 3) = V sin(omega t) sin theta quad quad V_(S 4 - S 2) = V sin(omega t) cos theta$,
  [met $V_(S 1 - S 3)$ en $V_(S 4 - S 2)$ de spanning over de sinus- en de cosinuswikkeling [V], $V$ de excitatieamplitude [V], $omega$ de hoekfrequentie van de excitatie [rad/s] en $theta$ de rotorhoek [$degree$ of rad].],
)

=== Rotor voeden zonder borstels

Sleepcontacten verslijten. Een *borstelloze resolver* voedt de draaiende rotorspoel (blauw) daarom via een *roterende transformator* (geel) (@fig:L6-resolver-opbouw en @fig:L6-resolver).

#figure(
  image("assets/L6-resolver-opbouw.png", width: 11cm),
  caption: [Opbouw van een borstelloze resolver (de rotorhoek heet hier $phi$, in de tekst $theta$)],
  label: <fig:L6-resolver-opbouw>,
)

#figure(
  image("assets/L6-resolver.png", width: 8.5cm),
  caption: [Elektrisch schema van dezelfde resolver, met de excitatie op R1--R2],
  label: <fig:L6-resolver>,
)

Een permanente magneet op de rotor volstaat niet: zijn veld verandert enkel door te draaien, dus meet je bij stilstand of lage snelheid niets of te weinig.

=== Van twee spanningen naar een digitale hoek

Een *resolver-to-digital converter* (RDC) berekent $theta$ niet rechtstreeks. Hij gokt een hoek $phi$, meet hoe ver die ernaast zit en past de gok aan tot $phi = theta$ (@fig:L6-rdc-lus).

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
  caption: [Regellus van de RDC: gok $phi$ aanpassen tot fout nul],
  label: <fig:L6-rdc-lus>,
)

+ *Vergelijken:* vermenigvuldig de sinusuitgang met $cos phi$ en de cosinusuitgang met $sin phi$, en trek af:
  $ V sin(omega t) (sin theta cos phi - cos theta sin phi) = V sin(omega t) sin(theta - phi) $
+ *Demoduleren:* de detector vergelijkt met de excitatie, zodat $sin(omega t)$ verdwijnt en een gelijkspanning evenredig met $sin(theta - phi)$ overblijft. Is ze positief, dan is $phi$ te klein. Is ze negatief, dan is $phi$ te groot.
+ *Bijregelen:* een integrator telt die fout op en stuurt een spanningsgestuurde oscillator (VCO), die sneller pulsen geeft bij een hogere ingangsspanning ($f_"out" = k V_"in"$). Een up/down-teller telt de pulsen omhoog of omlaag, en zijn stand is de nieuwe gok $phi$.

De lus stopt als de fout nul is, dus bij $phi = theta plus.minus 1 "LSB"$ (*least significant bit*, de kleinste stap van de teller). De latches in @fig:L6-rdc houden de tellerstand vast terwijl je hem uitleest. Bij een constante draaisnelheid moet de teller even snel meelopen, dus is de integratoruitgang meteen een maat voor de hoeksnelheid (*velocity*).

#figure(
  image("assets/L6-rdc.png", width: 100%),
  caption: [Resolver-to-digital converter],
  label: <fig:L6-rdc>,
)

=== Kalibratiefout

Na montage vallen het elektrische en het mechanische nulpunt niet precies samen (*electrical angular error*, bijvoorbeeld $10'$). Zonder kalibratie overheerst die ene fout vaak de volledige meetonzekerheid. Omdat ze constant is, kun je ze wegwerken: zet de as op een gekende nulstand, lees de uitgang af en trek die waarde van elke meting af. Voor een hoekverschil valt ze vanzelf weg.

=== Eigenschappen van de resolver

*Voordelen:*
- *Lange levensduur:* enkel beperkt door de lagers.
- *Absolute meting:* de hoek is direct bekend.
- *Betaalbaar voor deze precisie:* goedkoper dan optische encoders.
- *Compact en stevig:* klein en *very robust*.
- *Standaard elektronica:* verwerkingselektronica is standaard beschikbaar.

*Nadelen:*
- *Elektronica nodig:* vereist elektronische verwerking van het signaal.

=== Voorloper: de synchro

De *synchro* heeft drie statorspoelen in ster (Y) onder $120 degree$ in plaats van twee onder $90 degree$ (@fig:L6-synchro). Omdat twee spoelen al volstaan, wordt hij niet meer gebruikt.

$ V_(S 1 - S 3) &= V sin(omega t) sin theta \
  V_(S 3 - S 2) &= V sin(omega t) sin(theta + 120 degree) \
  V_(S 2 - S 1) &= V sin(omega t) sin(theta + 240 degree) $

#figure(
  image("assets/L6-synchro.png", width: 6.5cm),
  caption: [Synchro met drie statorspoelen in ster],
  label: <fig:L6-synchro>,
)

== Inductosyn <sec:inductosyn>

Een *inductosyn* is een resolver die langs een rechte lijn is uitgerold. Ze meet een *lineaire* verplaatsing $X$ veel nauwkeuriger dan een LVDT, bijvoorbeeld in een CNC-machine. Op de vaste *schaal* ligt een geleider in een blokpatroon met spoed $S$ (@fig:L6-meander), gevoed met $V sin(omega t)$. Vlak erboven beweegt de *glijder* (_slider_) met hetzelfde patroon (@fig:L6-inductosyn).

#grid(
  columns: (0.9fr, 1.3fr),
  gutter: 1em,
  align: horizon,
  figure(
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
    caption: [Blokpatroon met spoed $S$],
    label: <fig:L6-meander>,
  ),
  figure(
    image("assets/L6-inductosyn.png", width: 100%),
    caption: [Lineaire inductosyn: schaal en glijder],
    label: <fig:L6-inductosyn>,
  ),
)

In twee naburige geleiders van de schaal loopt de stroom in tegengestelde zin. De spanning in de glijder hangt daarom af van zijn plaats (@fig:L6-inductosyn-posities):
- *Uitgelijnd ($X = 0$):* de geleiders liggen recht boven elkaar, dus is de koppeling maximaal ($+E$).
- *Een kwart spoed verder:* elke glijdergeleider ligt midden tussen twee tegengestelde stromen, die elkaar opheffen, dus meet je 0 V.
- *Een halve spoed verder:* elke glijdergeleider ligt boven de volgende schaalgeleider, waar de stroom omgekeerd loopt ($-E$).

#figure(
  image("assets/L6-inductosyn-posities.png", width: 8cm),
  caption: [Drie posities van de inductosyn: uitgelijnd ($V_2 = +E$), kwart spoed verschoven ($V_2 = 0$) en halve spoed verschoven ($V_2 = -E$)],
  label: <fig:L6-inductosyn-posities>,
)

Na een volledige spoed herhaalt dat zich, dus komt $X$ overeen met een hoek $2 pi X \/ S$ en geeft deze wikkeling de cosinus daarvan. Een tweede wikkeling, een kwart spoed ($90 degree$) verschoven, geeft de sinus.

#frm(
  "Inductosyn",
  $V_"sin" = K V sin(omega t) sin((2 pi X) / S) \  V_"cos" = K V sin(omega t) cos((2 pi X) / S)$,
  [met $V_"sin"$ en $V_"cos"$ de sinus- en cosinusuitgang [V], $V$ de excitatieamplitude [V], $omega$ de hoekfrequentie van de excitatie [rad/s], $X$ de verplaatsing van de glijder [m], $S$ de spoed (_pitch_) [m] en $K < 1$ de koppelfactor [-], omdat de glijder maar een deel van het veld opvangt.],
)

Na versterking maakt dezelfde lus als in de RDC er een digitale positie van. Die is enkel *binnen één spoed* absoluut, dus moet je de volledige spoeden tellen. Omdat $S$ maar enkele millimeters is, meet je tot in het micrometergebied.

Er bestaat ook een *roterende* inductosyn voor hoeken, met een continue wikkeling op de rotor en een gesegmenteerde wikkeling op de stator (@fig:L6-inductosyn-rot). Verwante moderne inductieve encoders meten absoluut over $360 degree$ met een resolutie van 10 tot 17 bit.

#figure(
  image("assets/L6-inductosyn-rot.png", width: 8cm),
  caption: [Roterende inductosyn],
  label: <fig:L6-inductosyn-rot>,
)

#examenbox[Verwissel in $V_"out" = V sin(omega t) sin(2 pi X \/ S)$ de verplaatsing $X$ niet met de spoed (pitch) $S$. Bovendien laten foute keuzes soms $pi$ weg ($2 X \/ S$ in plaats van $2 pi X \/ S$). Oefenvraag: zie @sec:ex-mc-inductief.]

Meer examenvragen over inductieve sensoren, synchrone detectie en de LVDT staan met uitwerking bij de examenvragen (@ch:examenvragen).
