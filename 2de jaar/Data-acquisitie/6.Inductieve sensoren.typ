#import "../../school-template.typ": *

// BRON: Slides/6.induction.pdf (31-36 = potentiometer-oefening, staat in H3)
//       Samenvatting DAQ p.18-24 | examenvragen 2016, 2017, 2019, 23-24, 25-26

= Inductieve sensoren <ch:inductief>

Een inductieve sensor zet een verplaatsing $x$ om in een spanning $v$ via een magnetisch veld. Een wisselspanning (de *excitatie*) stuurt een stroom $i$ door een spoel en wekt een wisselend magnetisch veld $B$ op. Verschuift een magnetische *core* mee met het voorwerp, dan verandert de inductie en volgt daaruit de positie.

Er zijn twee werkingsprincipes:
- *Self-induction* (@sec:zelfinductie): één spoel waarvan de core de inductantie $L$ en dus de stroom $i$ verandert.
- *Mutual induction* (@sec:mutueel): de core verandert de magnetische koppeling tussen de gevoede primaire en een of meer secundaire spoelen, en dus de uitgangsspanning $v_o$.

Toepassingen zijn proximity sensors (self-induction), de *LVDT* (lineair), *synchro's* en *resolvers* (hoek) en de *inductosyn* (fijne positie).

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

Volgens de wet van Lenz werkt een spoel elke stroomverandering tegen. De spanning over de spoel is daarom $v(t) = L thin (d i) / (d t)$ (met $t$ de tijd [s]). Bij een gelijkspanning over een $R L$-kring met weerstand $R$ [$Omega$] stijgt de stroom daardoor exponentieel met tijdconstante $tau = L / R$ [s]. Bij wisselspanning verandert de stroom voortdurend, waardoor een grotere $L$ de stroom sterker tegenwerkt. Zo levert een verandering van $L$ een meetbare stroomverandering op.

#figure(
  image("assets/L6-spoel.png", width: 10cm),
  caption: [Spoel met $N$, $A$ en $l$],
  label: <fig:L6-spoel>,
)

== Self-induction <sec:zelfinductie>

Bij een *self-induction sensor* verandert een verplaatsing of naderend materiaal de inductantie $L$ van één spoel (niet de excitatiespanning). Schuift bijvoorbeeld een ijzeren core in de spoel, dan verandert de permeabiliteit $mu$ en dus $L$.

*Voordelen:* het concept is eenvoudig en de systemen zijn zeer compact.

*Nadelen:* de self-induction $L$ verandert *niet lineair* met de verplaatsing.

In *telemetrie* zit de spoel in een *LC-oscillator* (@fig:L6-lc). Verandert een verplaatsing of naderend materiaal de inductantie $L$ (of capaciteit $C$), dan verschuift de resonantiefrequentie $f_0$, die je draadloos uitleest:

#frm(
  "Resonantiefrequentie LC-kring",
  $f_0 = 1 / (2 pi sqrt(L C))$,
  [Een verandering van $L$ of $C$ verschuift de resonantiefrequentie, die je draadloos kan uitlezen.],
)

met:
- $f_0$ --- resonantiefrequentie [Hz]
- $L$ --- inductantie van de spoel [H]
- $C$ --- capaciteit in de kring [F]

Ook de *inductive proximity sensor* (@fig:L6-eddy) gebruikt zo'n LC-kring (@fig:L6-lc) om metaal te detecteren. Een oscillator voedt een open spoel, die een hoogfrequent magnetisch veld opwekt. In een naderend metalen voorwerp wekt dat veld *wervelstromen* (*eddy currents*) op, die energie dissiperen in de ohmse weerstand van het metaal. Daardoor daalt de oscillatie-amplitude en schakelt een amplitudedetector de uitgang om.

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
    caption: [Inductive proximity sensor],
    label: <fig:L6-eddy>,
  ),
)

Zo'n sensor geeft een aan/uit-detectie over enkele millimeters, geen nauwkeurige afstandsmeting. Een *ring sensor* detecteert op dezelfde manier kleine metalen onderdelen die door een ring vallen.

== Mutual induction <sec:mutueel>

Bij *mutual induction* zijn twee spoelen enkel magnetisch gekoppeld, niet elektrisch. Op de *primaire* spoel leg je een sinusvormige *AC-voeding* $v_i$ aan:

$ v_i (t) = V_i sin(omega t) quad "met" quad omega = 2 pi f $

De primaire wisselstroom $i_p (t)$ wekt een wisselend magnetisch veld $B$ op. Volgens de wet van Faraday induceert die veranderende flux een uitgangsspanning $v_o$ in de ongevoede *secundaire* spoel:

$ v_o (t) = M(x) (d i_p (t)) / (d t) $

De stroom loopt met faseverschil $phi$ achter op de spanning, dus $i_p (t) = I_p sin(omega t - phi)$. Afleiden naar de tijd geeft:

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

*AC-voeding is noodzakelijk:* bij gelijkspanning wordt $i_p$ constant, dus $d i_p \/ d t = 0$. Daardoor blijft $v_o = 0$, waar de core ook staat.

De beweegbare *core* bepaalt de koppeling $M(x)$ tussen beide spoelen. Verschuift de core, dan behoudt $v_o$ dezelfde frequentie, maar verandert haar *amplitude* (en de evenredige RMS-waarde). Omdat $v_o$ ook afhangt van de spoelgeometrie en van $omega$ en $I_p$, houd je de excitatie constant.

*Kenmerken:*
- contactloos, dus nauwelijks slijtage
- *niet lineair* verband tussen positie en spanning
- met één secundaire spoel is $v_o$ *maximaal* als de core in het midden staat (@fig:L6-mutueel)

Omdat de uitgang langs beide kanten van het midden daalt, hoort één amplitude bij twee posities en ken je de kant niet. De LVDT (@sec:lvdt) lost dat op met een tweede secundaire spoel.

Je krijgt een maximale uitgang als de excitatie werkt op de *resonantiefrequentie* van de secundaire spoel. Haar spoelinductantie vormt met de parasitaire wikkelingscapaciteit (of een parallelle condensator) een LC-kring. Op die resonantiefrequentie heffen de inductieve en de capacitieve reactantie elkaar op, waardoor het uitgangssignaal zijn maximale amplitude bereikt.

#figure(
  image("assets/L6-mutueel.png", width: 11.5cm),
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

met:
- $V_o$ --- uitgangsspanning van de LVDT [V]
- $V_(o 1)$, $V_(o 2)$ --- spanningen van de twee secundaire spoelen [V]

Er zijn drie standen van de core:
- Midden: beide secundairen vangen evenveel flux, dus $V_(o 1) = V_(o 2)$ en $V_o = 0$.
- Richting spoel 1: $V_(o 1)$ stijgt en $V_(o 2)$ daalt, dus spoel 1 wint.
- Richting spoel 2: het omgekeerde, dus spoel 2 wint.

Rond het midden loopt dat verschil lineair met de positie, en dat is het meetbereik (@fig:L6-lvdt-verschil). Daar staat $-V_(o 2)$ al negatief getekend omdat die spoel omgekeerd geschakeld is. Anders dan bij één secundaire spoel (maximum) is het midden hier de *nulpositie*.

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

Het verschil zit in de *fase* (@fig:L6-lvdt-fase-signalen). Wint spoel 1, dan is $V_o$ *in fase* ($0 degree$) met de excitatie. Wint spoel 2, dan is $V_o$ *in tegenfase* ($180 degree$ verschoven). De amplitude geeft dus de *afstand* tot het midden en de fase de *kant* (@fig:L6-lvdt-fase).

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

met:
- $A$ --- amplitude van de sensoruitgang [V]
- $phi$ --- faseverschil tussen sensoruitgang en excitatie [rad of $degree$]
- $omega$ --- hoekfrequentie van de excitatie [rad/s]
- $t$ --- tijd [s]

Het laagdoorlaatfilter haalt de term op $2 omega$ weg, waardoor alleen $A \/ 2 dot cos phi$ overblijft. Dat geeft $+A\/2$ bij $phi = 0 degree$ en $-A\/2$ bij $phi = 180 degree$. Een storing die $90 degree$ verschoven is (kwadratuursignaal) valt weg, omdat $cos 90 degree = 0$.

=== Detectiecircuit en ratiometrische meting <sec:lvdt-detectie>

Een chip zoals de AD598 (@fig:L6-ad598) voedt de primaire spoel via een ingebouwde oscillator en meet beide secundaire amplitudes $V_A$ en $V_B$ *apart*. Het teken van $V_A - V_B$ geeft meteen de kant.

Zakt de excitatie (spanning of stroom) 10 %, dan dalen $V_A$ en $V_B$ ook 10 %, wat een schijnbare verplaatsing geeft. Daarom deelt de chip het verschil door de som:

$ V_"uit" tilde (V_A - V_B) / (V_A + V_B) $

met:
- $V_"uit"$ --- uitgangsspanning van het detectiecircuit [V]
- $V_A$, $V_B$ --- amplitudes van de twee secundaire spanningen [V]

In teller en noemer valt dezelfde factor $0.9$ weg, zodat de uitkomst enkel van de core-positie afhangt (*ratiometrische* meting). Daarna haalt een filter de draaggolf (de wisselspanning van de voeding) weg en versterkt een versterker het signaal.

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
  caption: [AD598: oscillator, $(A - B) / (A + B)$, filter en versterker],
  label: <fig:L6-ad598>,
)

#examenbox[De ratiometrische meting deelt het verschil $A - B$ door de som $A + B$. Daardoor is de LVDT ongevoelig voor variaties van de excitatie. De fasedetectie geeft alleen de richting. Oefenvraag: zie @sec:ex-mc-inductief.]

=== Eigenschappen <sec:lvdt-eigenschappen>

*Voordelen:*
- lineair over een groot bereik (lineariteitsfout $plus.minus 0.25 %$)
- verplaatsing in twee richtingen meetbaar door de faseomkering in het nulpunt
- zeer gevoelig, $0.5$ tot $2 "mV"$ per $0.01 "mm"$ per volt excitatie (veel meer dan rekstroken)
- bereik $0.1$ tot $250 "mm"$
- contactloos mogelijk (amper wrijving of slijtage)
- zeer hoge precisie, lange levensduur, kleine hysteresis

*Nadelen:*
- AC-voeding nodig
- detectiecircuit nodig

== Synchro's en resolvers <sec:resolver>

Een roterende transformator meet een *hoek* $theta$. Een rotorspoel met excitatie $V sin(omega t)$ induceert in de statorspoelen spanningen die van $theta$ afhangen.

De wisselstroom in de rotor wekt een *wisselend* magneetveld op, waardoor ook bij stilstand spanning wordt geïnduceerd. De rotor werkt als primaire van een transformator en elke statorspoel als secundaire.

De rotorstand bepaalt hoeveel flux door elke statorspoel gaat, zodat je de hoek uit de *amplitude* afleest. Staat de rotorspoel in het verlengde van een statorspoel, dan is de spanning maximaal. Staat ze er dwars op, dan is de spanning nul.

=== Synchro <sec:synchro>

Een *synchro* heeft drie statorspoelen die onder $120 degree$ in ster (Y) geschakeld zijn (@fig:L6-synchro). De spanning tussen twee aansluitingen is de vectorsom van twee statorspanningen:

$ V_(S 1 - S 3) = V sin(omega t) sin theta \ V_(S 3 - S 2) = V sin(omega t) sin(theta + 120 degree) \ V_(S 2 - S 1) = V sin(omega t) sin(theta + 240 degree) $

met:
- $V_(S 1 - S 3)$, $V_(S 3 - S 2)$, $V_(S 2 - S 1)$ --- spanningen tussen twee statorklemmen [V]
- $V$ --- amplitude van de excitatiespanning [V]
- $omega$ --- hoekfrequentie van de excitatie [rad/s]
- $t$ --- tijd [s]
- $theta$ --- hoek van de rotor [$degree$ of rad]

Je meet dus drie amplitudes, en elke stand van de rotor geeft een andere combinatie. Met $V = 10 "V"$ en $theta = 30 degree$ (en een wikkelverhouding van 1):

#table(
  columns: 3,
  table.header([*Spanning*], [*Amplitude*], [*Fase t.o.v. excitatie*]),
  [$V_(S 1 - S 3)$], [$10 dot sin 30 degree = 5 "V"$], [in fase],
  [$V_(S 3 - S 2)$], [$10 dot sin 150 degree = 5 "V"$], [in fase],
  [$V_(S 2 - S 1)$], [$10 dot sin 270 degree = -10 "V"$], [tegenfase],
)

Synchro's worden *niet meer gebruikt* omdat drie statorspoelen ze complexer en omvangrijker maken dan 2-wikkelingsresolvers (@sec:resolver-werking) en digitale encoders (@ch:optisch).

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

De verhouding van de twee amplitudes is $tan theta$, want $V sin(omega t)$ valt weg. Met $V = 10 "V"$ (en een wikkelverhouding van 1) meet je bij $theta = 30 degree$ een amplitude van $5 "V"$ op de sinuswikkeling en $8.66 "V"$ op de cosinuswikkeling:

$ theta = arctan(5 / 8.66) = 30 degree $

Eén spoel volstaat niet, omdat $sin 30 degree = sin 150 degree$. Bij $150 degree$ is de cosinus negatief, wat je ziet doordat die uitgang in *tegenfase* staat met de excitatie.

Bij een *borstelloze resolver* wordt de rotor gevoed via een roterende transformator, zodat er geen sleepcontacten nodig zijn (@fig:L6-resolver en @fig:L6-resolver-opbouw). In @fig:L6-resolver-opbouw geeft de gele primaire wikkeling van de roterende transformator de excitatie $v_r$ contactloos door aan de blauwe rotorspoel. De groene sinuswikkeling en de roze cosinuswikkeling vangen de flux van de rotor op.

#figure(
  image("assets/L6-resolver.png", width: 10cm),
  caption: [Resolver zonder borstelcontact],
  label: <fig:L6-resolver>,
)

#figure(
  image("assets/L6-resolver-opbouw.png", width: 11cm),
  caption: [Schema van een borstelloze resolver (de rotorhoek heet hier $phi$, in de tekst $theta$)],
  label: <fig:L6-resolver-opbouw>,
)

Een *resolver-to-digital converter* (RDC, @fig:L6-rdc) zet die twee wisselspanningen om in één digitale hoek. Hij *schat* een hoek $phi$ en past die via een regellus aan tot $phi = theta$ (@fig:L6-rdc-lus).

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

*Stap 1: fout bepalen.* De RDC vermenigvuldigt de sinusuitgang met $cos phi$, de cosinusuitgang met $sin phi$, en neemt het verschil:

$ V sin(omega t) (sin theta cos phi - cos theta sin phi) = V sin(omega t) sin(theta - phi) $

met:
- $V sin(omega t)$ --- excitatie van de rotor, met $V$ de amplitude [V], $omega$ de hoekfrequentie [rad/s] en $t$ de tijd [s]
- $theta$ --- werkelijke hoek van de rotor [rad]
- $phi$ --- digitale gok van de hoek [rad]

*Stap 2: demoduleren (de wisselspanning wegwerken).* Het resultaat wisselt nog mee met de excitatie. Een detector vergelijkt dit signaal met de excitatie (_rotor reference_), zoals de PSD bij de LVDT (@sec:lvdt-fase). Zo blijft het foutsignaal $K sin(theta - phi)$ over, met $K$ een constante evenredig met de amplitude [V]:
- positief: $phi$ is te klein, dus verhogen
- negatief: $phi$ is te groot, dus verlagen
- nul: $phi = theta$, de gok klopt

*Stap 3: gok bijsturen.*
+ De *integrator* telt de fout op in de tijd, zodat zijn uitgangsspanning verandert zolang er een fout is.
+ Een *VCO* (voltage controlled oscillator) zet die spanning om in pulsen volgens $f_"uit" = k V_"in"$. Hierin is $f_"uit"$ de pulsfrequentie [Hz], $V_"in"$ de ingangsspanning [V] en $k$ een constante [Hz/V].
+ Een *up/down-teller* telt die pulsen op of af volgens het foutteken. Zijn stand is de nieuwe gok $phi$ voor stap 1.
+ *Latches* (@fig:L6-rdc) houden die stand vast voor uitlezing terwijl de teller doorloopt.

Bij fout nul stopt de teller op $phi = theta plus.minus 1 "LSB"$ (least significant bit, kleinste telstap).

*Hoeksnelheid:* bij een constante rotatiesnelheid blijft de teller even snel meelopen. De integratoruitgang stuurt die snelheid en is dus meteen een maat voor de hoeksnelheid (_velocity_ in @fig:L6-rdc).

#figure(
  image("assets/L6-rdc.png", width: 100%),
  caption: [Resolver-to-digital converter],
  label: <fig:L6-rdc>,
)

*Voordelen:*
- lange levensduur (hangt af van de lagers)
- absolute hoekmeting
- niet duur voor deze precisie (vergeleken met optische encoders)
- klein, zeer robuust (*very robust*)
- standaard verwerkingselektronica beschikbaar

*Nadelen:*
- elektronische verwerking nodig

== Inductosyn <sec:inductosyn>

De *inductosyn* is een uitgerolde resolver en meet een *lineaire* verplaatsing $X$ (@fig:L6-inductosyn). Hij bestaat uit twee delen:
- de vaste *schaal* (_scale_): een lange geleider in een blokpatroon, gevoed met de excitatie $V sin(omega t)$
- de schuivende *glijder* (_slider_): twee kleine wikkelingen met hetzelfde patroon, een kwart periode ($90 degree$) t.o.v. elkaar verschoven, die elk een spanning opmeten

#figure(
  image("assets/L6-inductosyn.png", width: 13cm),
  caption: [Lineaire inductosyn: schaal en glijder (onderaan uitvergroot)],
  label: <fig:L6-inductosyn>,
)

Hoeveel spanning een wikkeling van de glijder opmeet, hangt af van hoe haar patroon boven dat van de schaal ligt. Liggen ze precies boven elkaar, dan is de spanning maximaal. Een kwart spoed verder is ze nul, een halve spoed verder weer maximaal maar in tegenfase, en na een hele spoed begint het opnieuw. Eén spoed $S$ doet dus wat één omwenteling doet bij de resolver:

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

Met $S = 2 "mm"$ en twee even grote amplitudes in fase is $2 pi X \/ S = 45 degree$, dus zit de glijder $0.25 "mm"$ ver in een spoed. In welke spoed hij zit, zie je niet aan de spanningen, omdat het patroon zich herhaalt. Daarom telt de elektronica de gepasseerde spoeden: na 3 hele spoeden is $X = 6.25 "mm"$.

De signalen zijn klein (millivolt), dus ze moeten versterkt worden. Een omzetter met dezelfde lus als de RDC maakt er een digitale positie van. Door over veel spoeden te middelen bereikt een lineaire inductosyn een resolutie tot $0.5 thin mu"m"$.

Er bestaat ook een *roterende* inductosyn, met een continue wikkeling op de rotor en een gesegmenteerde wikkeling op de stator (@fig:L6-inductosyn-rot). Verwante moderne inductieve encoders meten absoluut over $360 degree$ met een resolutie van 10 tot 17 bit.

#figure(
  image("assets/L6-inductosyn-rot.png", width: 11.5cm),
  caption: [Roterende inductosyn],
  label: <fig:L6-inductosyn-rot>,
)

#examenbox[Verwissel in $V_"out" = V sin(omega t) sin(2 pi X \/ S)$ de verplaatsing $X$ niet met de spoed (pitch) $S$. Oefenvraag: zie @sec:ex-mc-inductief.]
