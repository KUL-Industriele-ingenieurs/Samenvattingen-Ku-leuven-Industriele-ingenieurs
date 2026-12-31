#import "../../school-template.typ": *

// BRON: Slides/7.hall.pdf | Samenvatting DAQ p.33-36 | examenvragen 2015, 2016, 2017, 25-26

= Hall- en ultrasone sensoren <ch:hall>

*Hall-sensoren* (op basis van magnetisme) en *ultrasone sensoren* (op basis van geluidsgolven) meten positie, snelheid en afstand zonder contact.

== Het Hall-effect <sec:hall-effect>

#concept(title: "Hall-effect")[
  Een stroom $I$ loopt door een dun plaatje van geleidend of halfgeleidend materiaal, met een magneetveld $B$ loodrecht erop. Dwars op de stroom en het veld ontstaat daardoor de *Hall-spanning* $V_H$.
]

De Lorentzkracht duwt de bewegende ladingsdragers opzij, waardoor ze zich aan één kant van het plaatje opstapelen. Die opstapeling wekt een elektrisch veld op dat de ladingen terugduwt. Het opstapelen stopt als de elektrische kracht even groot is als de Lorentzkracht. Dat evenwicht geeft de Hall-spanning:

#frm(
  "Hall-spanning",
  $V_H = (I B) / (n q t)$,
  [Evenredig met de stroom en het magneetveld, en groter bij een dun plaatje met weinig ladingsdragers (een halfgeleider).],
)

met $I$ de stroom door het plaatje [A], $B$ de magnetische inductie loodrecht op het plaatje [T], $n$ de dichtheid van de ladingsdragers [m$""^(-3)$], $q$ de elementaire lading [C] en $t$ de dikte van het plaatje [m].

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L8-hall-effect.png", width: 100%),
    caption: [Loodrechte richtingen van $I$, $B$ en $V_H$],
    label: <fig:L8-hall-effect>,
  ),
  figure(
    image("assets/L8-vh-b.png", width: 100%),
    caption: [$V_H$ lineair in $B$, vanaf $B = 0$],
    label: <fig:L8-vh-b>,
  ),
)

De Hall-spanning $V_H$ is lineair evenredig met het *magneetveld $B$ zelf* (@fig:L8-hall-effect en @fig:L8-vh-b). Een inductieve sensor reageert daarentegen enkel op de *verandering* van de flux $Phi$ ($d Phi \/ d t$). Daardoor geeft een Hall-sensor ook een signaal bij stilstand, en werkt hij met DC en AC. Bij *lage snelheden* is hij dus betrouwbaarder dan een inductieve opnemer. Omdat hij een stuurstroom $I$ nodig heeft, is hij een actieve sensor.

#examenbox[Een Hall-sensor meet het veld $B$ rechtstreeks ($V_H prop B$) en werkt dus zowel met DC als AC. Oefenvraag: zie @sec:ex-mc-hall.]

== Tandwielsensoren <sec:hall-tandwiel>

Hall-sensoren tellen vaak tanden of magneetpolen op een draaiende as om het toerental en de positie te meten.

Een Hall-sensor met een versterker en comparator zet een passerende magneet of stalen tand om in een blokgolf (@fig:L8-rotatiesensor). Elke pool of tand levert één puls. De comparator gebruikt *hysteresis*: stijgen en dalen hebben een aparte schakeldrempel. Daardoor veroorzaakt ruis rond één drempel geen schakelruis of klapperen.

Zo meet je toerentallen van stilstand tot boven $100 thin 000 "rpm"$. Een Hall-sensor geeft ook een *betrouwbare hoekpositie*, maar voor een zeer nauwkeurige hoek gebruik je beter een resolver of encoder (@sec:resolver).

#figure(
  image("assets/L8-rotatiesensor.png", width: 12.5cm),
  caption: [Signaalketen van een Hall-rotatiesensor],
  label: <fig:L8-rotatiesensor>,
)

=== Enkelvoudige tandwielsensor <sec:hall-enkelvoudig>

Magneten op een draaiende as lijmen is onhandig en komt makkelijk los. Daarom zit de *permanente magneet in de sensor zelf*, achter het Hall-element (@fig:L8-tandwiel). Een stalen tand concentreert de flux $Phi$ door het Hall-element. Bij een tussenruimte is de fluxdichtheid $B$ klein.

Bij een tand is het veld $B$ groot, dus is ook de Hall-spanning $V_H$ groot. De sensor in @fig:L8-fluxconcentratie heeft een inverterende uitgangstrap, die dat signaal omkeert. Daardoor is de uitgang laag bij een tand (_Tooth Position: Signal - Low_) en hoog bij een dal (_Valley Position: Signal - High_).

#grid(
  columns: (1.4fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L8-tandwiel.png", width: 100%),
    caption: [Enkelvoudige tandwielsensor],
    label: <fig:L8-tandwiel>,
  ),
  figure(
    image("assets/L8-fluxconcentratie.png", width: 80%),
    caption: [Fluxconcentratie bij tand en dal],
    label: <fig:L8-fluxconcentratie>,
  ),
)

=== Differentiële tandwielsensor <sec:hall-differentieel>

Een enkelvoudige sensor blijft gevoelig voor storingen zoals temperatuurdrift, externe stoorvelden en variaties in de luchtspleet. Je meet zo ook kleine variaties op een groot constant magneetveld, en de magneet veroudert.

Een *differentiële* Hall-sensor lost dat op met twee Hall-elementen dicht naast elkaar ($1 \/ 4$ steek of $90 degree$ uit elkaar) onder één gemeenschappelijke magneet (@fig:L8-differentieel). De uitgang is het *verschil* tussen het magneetveld $B$ bij element 1 en bij element 2. Doordat een tand eerst het ene element passeert en daarna het andere, ontstaan afwisselend negatieve en positieve pulsen (@fig:L8-differentieel-signalen).

Die drie storingen (en DC-offset of veroudering) werken op beide elementen ongeveer gelijk in. Daardoor vallen ze grotendeels weg in het verschil. De sensor blijft wel *incrementeel*: hij telt alleen tanden en kent dus geen absolute hoek. Je gebruikt hem voor toerental- en positiemeting aan een draaiende as, zoals een nokkenas of ABS-ring.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L8-differentieel.png", width: 100%),
    caption: [Differentiële Hall-sensor],
    label: <fig:L8-differentieel>,
  ),
  figure(
    image("assets/L8-differentieel-signalen.png", width: 100%),
    caption: [Negatieve en positieve pulsen uit het veldverschil],
    label: <fig:L8-differentieel-signalen>,
  ),
)

=== Draairichting bepalen <sec:hall-richting>

Eén differentiële sensor telt tanden, maar geeft de draairichting van het tandwiel niet aan. Intern gebruikt hij wel twee Hall-elementen, maar hij stuurt enkel het *verschil* als één gezamenlijk signaal naar buiten, niet de twee afzonderlijke signalen.

Voor de draairichting heb je daarom *twee* differentiële sensoren nodig die in *kwadratuur* staan, zodat hun signalen $90 degree$ verschoven zijn (@fig:L8-kwadratuur). Omdat elke differentiële sensor twee Hall-elementen bevat, gebruik je dus vier Hall-elementen in totaal (al delen geïntegreerde sensoren soms het middelste element, zodat er maar drie nodig zijn). Welk signaal eerst een flank geeft, hangt af van de draairichting. Een D-flipflop klokt het ene signaal in op de flank van het andere, zodat zijn uitgang $1$ is in de ene richting en $0$ in de andere (CW/CCW, @fig:L8-richting).

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L8-kwadratuur.png", width: 100%),
    caption: [Kwadratuursignalen ($90 degree$ verschoven)],
    label: <fig:L8-kwadratuur>,
  ),
  figure(
    image("assets/L8-richting.png", width: 100%),
    caption: [Richtingsdetectie met D-flipflop],
    label: <fig:L8-richting>,
  ),
)

De open vraag en meerkeuzevragen over differentiële Hall-sensoren staan met uitwerking in @ch:examenvragen (@sec:ex-mc-hall en @sec:ex-open-hall).

== Hoekmeting met Hall-sensoren <sec:hall-hoek>

Een tandwielsensor telt enkel tanden en kent de hoek daartussen niet. Een continue hoek of fijne verplaatsing meet je met een *Hall-hoekbrug* onder één draaiende magneet, of met een *multipolaire magneet* voor een nog hogere resolutie.

=== Hall-hoekbrug <sec:hall-hoekbrug>

Een *angular Hall bridge sensor* meet contactloos de hoek $theta$ en de draairichting van een as. Op het uiteinde van die as zit een magneet, boven vier Hall-elementen $H_1$ tot $H_4$ in een vierkant (@fig:L8-hoekbrug). Draait de as, dan verandert het magneetveld $B$ door elk element met de hoek.

Twee verschilversterkers nemen telkens het verschil van een diagonaal paar ($H_2 - H_4$ en $H_3 - H_1$). Storingen zoals temperatuurdrift en externe velden werken op beide elementen even sterk in, dus vallen ze in dat verschil weg.

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    // Draaiende magneet op de achtergrond
    circle((1.7, 1.65), radius: 1.05, fill: schoolGray.lighten(45%), stroke: 0.6pt + slate.lighten(40%))
    // Diagonalen voor B_x (H4-H2) en B_y (H1-H3)
    line((1.05, 0.95), (2.35, 2.35), stroke: (paint: schoolBlue, thickness: 1.0pt, dash: "dashed"))
    line((1.05, 2.35), (2.35, 0.95), stroke: (paint: schoolOrange, thickness: 1.0pt, dash: "dashed"))
    // Vier Hall-elementen in vierkant
    let hall(x0, y0, naam, lbl) = {
      fig-blok((x0, y0), (x0 + 0.9, y0 + 0.8), lbl, naam, vul: white)
    }
    hall(0.6, 1.95, "h1", $H_1$)
    hall(1.9, 1.95, "h2", $H_2$)
    hall(0.6, 0.55, "h4", $H_4$)
    hall(1.9, 0.55, "h3", $H_3$)

    // Twee verschilversterkers
    let amp(x0, cy, kl) = {
      line((x0, cy - 0.65), (x0, cy + 0.65), (x0 + 1.25, cy), close: true, fill: kl.lighten(92%), stroke: 0.9pt + kl)
      content((x0 + 0.25, cy + 0.26), text(size: 8pt, weight: "bold")[$+$])
      content((x0 + 0.25, cy - 0.26), text(size: 8pt, weight: "bold")[$-$])
    }
    amp(4.65, 2.55, schoolBlue)
    amp(4.65, 0.85, schoolOrange)

    // Bedrading: bovenste (+ aan H2, - aan H4)
    line((2.8, 2.35), (3.45, 2.81), (4.65, 2.81), stroke: 0.8pt + slate)
    line((1.05, 0.55), (1.05, 0.25), (3.45, 0.25), (3.45, 2.29), (4.65, 2.29), stroke: 0.8pt + slate)

    // Bedrading: onderste (+ aan H3, - aan H1)
    line((2.8, 0.95), (3.25, 1.11), (4.65, 1.11), stroke: 0.8pt + slate)
    line((0.6, 2.35), (0.25, 1.95), (0.25, 0.0), (3.9, 0.0), (3.9, 0.59), (4.65, 0.59), stroke: 0.8pt + slate)

    // Uitgangslabels B_x en B_y tussen versterkers en ADC
    line((5.9, 2.55), (7.95, 2.55), (7.95, 2.05), stroke: 0.9pt + schoolBlue)
    fig-pijl-lijn((7.95, 2.05), (8.4, 2.05), dubbel: false)
    content((6.92, 3.00), text(size: 8pt, weight: "bold", fill: schoolBlue)[$B_x prop cos theta$])
    content((6.92, 2.10), text(size: 7.5pt, fill: schoolBlue)[$H_2 - H_4$])

    line((5.9, 0.85), (7.95, 0.85), (7.95, 1.35), stroke: 0.9pt + schoolOrange)
    fig-pijl-lijn((7.95, 1.35), (8.4, 1.35), dubbel: false)
    content((6.92, 1.30), text(size: 7.5pt, fill: schoolOrange)[$H_3 - H_1$])
    content((6.92, 0.40), text(size: 8pt, weight: "bold", fill: schoolOrange)[$B_y prop sin theta$])

    // ADC rechts
    fig-blok((8.4, 0.9), (10.6, 2.5), [6-bit \ ADC], "adc", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
  }),
  caption: [Schema van een Hall-hoekbrug met $B_x prop H_2 - H_4$ en $B_y prop H_3 - H_1$],
  label: <fig:L8-hoekbrug>,
)

Beide diagonalen staan loodrecht op elkaar, dus meten ze twee loodrechte componenten van het veld: $B_x prop cos theta$ (diagonaal $H_2 - H_4$) en $B_y prop sin theta$ (diagonaal $H_3 - H_1$). In hun verhouding valt de veldsterkte weg:

$ B_y / B_x = (sin theta) / (cos theta) = tan theta $

De hoeken $theta$ en $theta + 180 degree$ geven dezelfde $tan theta$. Daarom kijkt de elektronica ook naar de tekens van $B_x$ en $B_y$: die geven het kwadrant, en zo ken je de hoek eenduidig over $360 degree$. Een ADC zet de signalen om, dus bepaalt zijn aantal bits de hoekresolutie.

=== Multipolaire magneet <sec:hall-multipool>

De hoekbrug heeft maar één magneetperiode per omwenteling. Een *magnetische multipool-sensor* haalt een hogere resolutie met een ring of strip met afwisselend N- en S-polen boven een array van Hall-elementen (@fig:L8-multipool). Met een ring meet je rotatie en met een strip lineaire verplaatsing. Eén poolpaar is bijvoorbeeld $1.2$ tot $2 "mm"$ lang en geeft bij passage een sinusvormig signaal.

#figure(
  image("assets/L8-multipool.png", width: 6.2cm),
  caption: [Multipolaire magneetring boven een AS5304 Hall-array],
  label: <fig:L8-multipool>,
)

De chip *interpoleert* die sinus tot de kwadratuursignalen $A$ en $B$ (@fig:L8-multipool-signalen), bijvoorbeeld met 40 perioden per poolpaar. Daardoor is de resolutie veel fijner dan de poolafstand. Het faseverschil tussen $A$ en $B$ geeft de richting (@sec:hall-richting). Omdat $A$ en $B$ enkel stappen tellen, levert de chip ook een indexpuls als referentie (één per poolpaar).

Magneetpolen kun je niet zo fijn maken als de wikkelingen van een inductosyn, dus haalt deze sensor geen sub-millimeter-nauwkeurigheid.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    // Links: multipolaire magneetring met afwisselend N en S + Hall-sensor
    let cx = 1.55
    let cy = 2.40
    let R = 1.35
    let r = 0.78
    for k in range(12) {
      let a0 = k * 30deg
      let a1 = (k + 1) * 30deg
      let isN = calc.even(k)
      let outer = range(0, 7).map(i => {
        let a = a0 + (a1 - a0) * i / 6
        (cx + R * calc.cos(a), cy + R * calc.sin(a))
      })
      let inner = range(0, 7).map(i => {
        let a = a1 - (a1 - a0) * i / 6
        (cx + r * calc.cos(a), cy + r * calc.sin(a))
      })
      line(..outer, ..inner, close: true, fill: if isN { schoolRed.lighten(75%) } else { schoolBlue.lighten(75%) }, stroke: 0.6pt + slate)
      let am = (a0 + a1) / 2
      content((cx + 1.06 * calc.cos(am), cy + 1.06 * calc.sin(am)), text(size: 6.5pt, weight: "bold", fill: if isN { schoolRed } else { schoolBlue }, if isN [N] else [S]))
    }
    circle((cx, cy), radius: 0.35, fill: schoolGray.lighten(55%), stroke: 0.6pt + slate)
    content((cx, cy), text(size: 6.5pt, fill: slate)[as])
    // Draairichtingspijl
    line(
      ..range(0, 17).map(i => {
        let a = 125deg - 70deg * i / 16
        (cx + 1.56 * calc.cos(a), cy + 1.56 * calc.sin(a))
      }),
      stroke: 0.75pt + slate,
      mark: (end: "stealth", fill: slate, scale: 0.4),
    )
    // Hall-sensor naast de ring
    rect((3.10, 1.95), (3.70, 2.85), radius: 0.06, fill: schoolGreen.lighten(82%), stroke: 0.85pt + schoolGreen)
    content((3.40, 1.32), text(size: 7pt, weight: "bold", fill: schoolGreen)[Hall- \ sensor])
    fig-pijl-lijn((3.70, 2.40), (4.20, 2.40), dubbel: false)

    // Rechts: afgerolde polen, Hall-sinus, kwadratuur A/B en index
    let x0 = 6.0
    let pw = 1.8
    // Polenstrip S | N | S | N
    for (i, isN) in ((0, false), (1, true), (2, false), (3, true)) {
      let xa = x0 + i * pw
      rect((xa, 4.20), (xa + pw, 4.65), fill: if isN { schoolRed.lighten(75%) } else { schoolBlue.lighten(75%) }, stroke: 0.6pt + slate)
      content((xa + pw / 2, 4.42), text(size: 7pt, weight: "bold", fill: if isN { schoolRed } else { schoolBlue }, if isN [N] else [S]))
    }
    content((5.80, 4.42), anchor: "east", text(size: 7pt, fill: slate)[polen])

    // Verticale streeplijnen op de poolovergangen
    for xd in (x0 + pw, x0 + 2 * pw, x0 + 3 * pw) {
      line((xd, 0.25), (xd, 4.20), stroke: (paint: gray, thickness: 0.45pt, dash: "dashed"))
    }

    // Hall-sinus (1 periode per poolpaar)
    line((x0, 3.30), (x0 + 4 * pw, 3.30), stroke: 0.45pt + gray)
    line(
      ..range(0, 81).map(i => {
        let x = x0 + 4 * pw * i / 80
        (x, 3.30 + 0.42 * calc.sin((x - (x0 + pw)) / (2 * pw) * 2 * calc.pi))
      }),
      stroke: 1.1pt + slate,
    )
    content((5.80, 3.30), anchor: "east", text(size: 7pt, fill: slate)[Hall-sinus])

    // Blokgolf A (4 geïnterpoleerde perioden per poolpaar)
    line((x0, 2.05), (x0 + 4 * pw, 2.05), stroke: 0.4pt + gray)
    let ptsA = ()
    for k in range(8) {
      let x = x0 + k * 0.9
      ptsA += ((x, 2.05), (x, 2.48), (x + 0.45, 2.48), (x + 0.45, 2.05), (x + 0.9, 2.05))
    }
    line(..ptsA, stroke: 1.05pt + schoolBlue)
    content((5.80, 2.26), anchor: "east", text(size: 7.5pt, weight: "bold", fill: schoolBlue)[$A$])

    // Blokgolf B (90 graden verschoven ten opzichte van A)
    line((x0, 1.20), (x0 + 4 * pw, 1.20), stroke: 0.4pt + gray)
    let ptsB = ((x0, 1.20),)
    for k in range(7) {
      let x = x0 + 0.225 + k * 0.9
      ptsB += ((x, 1.20), (x, 1.63), (x + 0.45, 1.63), (x + 0.45, 1.20), (x + 0.9, 1.20))
    }
    let xb = x0 + 0.225 + 7 * 0.9
    ptsB += ((xb, 1.20), (xb, 1.63), (xb + 0.45, 1.63), (xb + 0.45, 1.20), (x0 + 4 * pw, 1.20))
    line(..ptsB, stroke: 1.05pt + schoolOrange)
    content((5.80, 1.42), anchor: "east", text(size: 7.5pt, weight: "bold", fill: schoolOrange)[$B$])

    // Indexpuls (één per poolpaar, op de S-naar-N-overgang)
    line(
      (x0, 0.35), (x0 + pw, 0.35), (x0 + pw, 0.78), (x0 + pw + 0.225, 0.78), (x0 + pw + 0.225, 0.35),
      (x0 + 3 * pw, 0.35), (x0 + 3 * pw, 0.78), (x0 + 3 * pw + 0.225, 0.78), (x0 + 3 * pw + 0.225, 0.35),
      (x0 + 4 * pw, 0.35),
      stroke: 1.05pt + schoolGreen,
    )
    content((5.80, 0.56), anchor: "east", text(size: 7pt, weight: "bold", fill: schoolGreen)[Index])

    // Aanduiding 1 poolpaar
    fig-pijl-lijn((x0 + pw, -0.10), (x0 + 3 * pw, -0.10), dubbel: true)
    content((x0 + 2 * pw, -0.50), text(size: 7pt, fill: slate)[1 poolpaar (1.2--2 mm; bv. 40 perioden)])
  }),
  caption: [Multipolaire magneetring met Hall-sensor en geïnterpoleerde signalen $A$, $B$ en index],
  label: <fig:L8-multipool-signalen>,
)

== Ultrasone sensoren <sec:ultrasoon>

Een *ultrasone sensor* meet contactloos de afstand $r$ tot een voorwerp via de looptijd $t$ van geluid. Een *piëzo-elektrisch kristal* trilt onder een wisselspanning (@sec:piezo-effect) en zendt geluidspulsen uit tot $40 "kHz"$, boven het menselijk gehoor. De sensor meet hoe lang het duurt tot de echo terugkomt (@fig:L8-ultrasoon-echo). Omdat het geluid heen en terug reist, deel je de afgelegde weg $c t$ door 2:

#frm(
  "Ultrasone afstandsmeting",
  $r = c t / 2$,
  [Reken in oefeningen met $c approx 300 "m/s"$. De werkelijke waarde in lucht bij $20 degree"C"$ is $343 "m/s"$.],
)

met $r$ de afstand tot het voorwerp [m], $c$ de geluidssnelheid in lucht [m/s] en $t$ de looptijd van zenden tot ontvangen echo [s].

#grid(
  columns: (1.6fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    box(
      width: 100%,
      layout(maat => {
        let img = image("assets/L8-ultrasoon-echo.png", width: maat.width)
        let (width: w, height: h) = measure(img)
        img
        place(
          top + left,
          dx: 14.5 / 100 * w,
          dy: 20 / 100 * h,
          rect(
            width: 9.5 / 100 * w,
            height: 59 / 100 * h,
            fill: schoolRed.transparentize(84%),
            stroke: (paint: schoolRed, thickness: 0.75pt, dash: "dashed"),
          ),
        )
        place(
          top + left,
          dx: 9.5 / 100 * w,
          dy: 5 / 100 * h,
          text(size: 7.5pt, weight: "bold", fill: schoolRed)[blinde zone],
        )
      }),
    ),
    caption: [Looptijdmeting met echo en blinde zone vlak voor de sensor],
    label: <fig:L8-ultrasoon-echo>,
  ),
  figure(
    image("assets/L8-ultrasoon-bundel.png", width: 60%),
    caption: [Bundelpatroon van de zender],
    label: <fig:L8-ultrasoon-bundel>,
  ),
)

De nauwkeurigheid hangt af van de *hoek* en het *reflectievermogen* van het oppervlak. Temperatuur $T$ en luchtvochtigheid beïnvloeden de nauwkeurigheid, omdat ze de geluidssnelheid $c$ veranderen. Trillingen en infrarood licht hebben daarentegen geen invloed, maar omgevingsgeluid in hetzelfde frequentiegebied kan de meting wel verstoren. Doordat geluid veel trager is dan licht, is de looptijd $t$ veel langer en dus goedkoper te meten dan bij een laser.

Zender en ontvanger zitten samen in één behuizing of apart. Dicht bij de sensor ontstaat altijd een *blinde zone* zonder meting (bij een bereik tot $2000 "mm"$ typisch onder $200 "mm"$). Voor heel korte afstanden wordt de looptijd te klein om zonder dure nanosecondeklok te meten, en ook de constructie beperkt het nabije bereik:
- *Eén gedeeld element:* het piëzo-element trilt even na (*ring-down*) en overstemt vroege echo's.
- *Aparte zender en ontvanger:* de geluidsbundels (@fig:L8-ultrasoon-bundel) overlappen vlakbij nog niet.
Daardoor zien mobiele robots obstakels vlakbij niet en nemen lasersensoren die rol vaak over.

#wrap-figure(
  fig-canvas(length: 0.78cm, {
    import cetz.draw: *
    // Assen
    line((0, 0), (4.6, 0), stroke: 0.8pt + slate, mark: (end: "stealth", fill: slate, scale: 0.4))
    line((0, 0), (0, 2.9), stroke: 0.8pt + slate, mark: (end: "stealth", fill: slate, scale: 0.4))
    content((4.6, -0.42), text(size: 7.5pt)[$x$])
    content((-0.42, 2.75), text(size: 7.5pt)[$I$])

    // I_0 markering
    line((-0.12, 2.2), (0.12, 2.2), stroke: 0.8pt + schoolBlue)
    content((-0.52, 2.2), text(size: 7.5pt, fill: schoolBlue)[$I_0$])

    // Exponentiële daling I = I_0 e^(-a x)
    line(
      ..range(0, 61).map(i => {
        let x = i / 60 * 4.2
        (x, 2.2 * calc.exp(-0.75 * x))
      }),
      stroke: 1.4pt + schoolBlue,
    )
    content((2.0, 1.25), anchor: "west", text(size: 7.5pt, fill: schoolBlue)[$I_0 e^(-a x)$])
  }),
  caption: [Exponentiële demping van $I$ met $x$],
  label: <fig:L8-demping>,
  width: 5.0cm,
)[
  Onderweg verliest de geluidsgolf energie, waardoor de intensiteit exponentieel daalt met de totale afgelegde geluidsweg $x$ (@fig:L8-demping):

  $ I = I_0 e^(-a x) $

  met $I$ en $I_0$ de intensiteit na geluidsweg $x$ en aan de bron [W/m#super[2]], $a$ de dempingscoëfficiënt [1/m] en $x$ de totale afgelegde geluidsweg (heen en terug $x = 2 r$) [m].

  Daardoor is de echo van een ver voorwerp zwak, wat het meetbereik beperkt.
]

Meer examenvragen over Hall- en ultrasone sensoren staan in @ch:examenvragen.
