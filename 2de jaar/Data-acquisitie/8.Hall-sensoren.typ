#import "../../school-template.typ": *

// BRON: Slides/8.hall.pdf | Samenvatting DAQ p.33-36 | examenvragen 2015, 2016, 2017, 25-26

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

met:
- $I$ --- stroom door het plaatje [A]
- $B$ --- magnetische inductie loodrecht op het plaatje [T]
- $n$ --- dichtheid van de ladingsdragers [m$""^(-3)$]
- $q$ --- elementaire lading [C]
- $t$ --- dikte van het plaatje [m]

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

De Hall-spanning $V_H$ is lineair evenredig met het *magneetveld $B$ zelf* (@fig:L8-hall-effect en @fig:L8-vh-b). Een inductieve sensor reageert daarentegen enkel op de *verandering* van de flux $Phi$ ($d Phi \/ d t$). Daardoor geeft een Hall-sensor ook een signaal bij stilstand, en werkt hij met DC en AC. Bij *lage snelheden* is hij dus betrouwbaarder dan een inductieve opnemer. Omdat hij een stuurstroom $I$ nodig heeft, is hij een *actieve* sensor.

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

Een enkelvoudige sensor blijft gevoelig voor storingen zoals temperatuurdrift, externe stoorvelden en variaties in de luchtspleet. Je meet zo ook kleine variaties op een groot constant magneetveld, en de magneet veroudert. Een *differentiële* Hall-sensor lost dat op met twee Hall-elementen dicht naast elkaar en één gemeenschappelijke magneet (@fig:L8-differentieel). De uitgang is het *verschil* tussen het magneetveld $B$ bij element 1 en bij element 2. Doordat een tand eerst het ene element passeert en daarna het andere, ontstaan afwisselend negatieve en positieve pulsen (@fig:L8-differentieel-signalen).

Die drie storingen werken op beide elementen ongeveer gelijk in. Daardoor vallen ze grotendeels weg in het verschil. De sensor blijft wel *incrementeel*: hij telt alleen tanden en kent dus geen absolute hoek. Je gebruikt hem voor toerental- en positiemeting aan een draaiende as, zoals een nokkenas of ABS-ring.

#figure(
  image("assets/L8-differentieel.png", width: 8.5cm),
  caption: [Differentiële Hall-sensor],
  label: <fig:L8-differentieel>,
)

#figure(
  image("assets/L8-differentieel-signalen.png", width: 8.5cm),
  caption: [Negatieve en positieve pulsen uit het veldverschil],
  label: <fig:L8-differentieel-signalen>,
)

=== Draairichting bepalen <sec:hall-richting>

Eén differentiële sensor telt tanden, maar geeft de draairichting van het tandwiel niet aan. Daarvoor heb je *twee* differentiële sensoren nodig die in *kwadratuur* staan, zodat hun signalen $90 degree$ verschoven zijn (@fig:L8-kwadratuur). Omdat elke differentiële sensor twee Hall-elementen bevat, gebruik je dus vier Hall-elementen in totaal. Welk signaal eerst een flank geeft, hangt af van de draairichting. Een D-flipflop klokt het ene signaal in op de flank van het andere. Zijn uitgang is $1$ in de ene draairichting en $0$ in de andere (CW/CCW, @fig:L8-richting).

#figure(
  image("assets/L8-richting.png", width: 10cm),
  caption: [Richtingsdetectie met D-flipflop],
  label: <fig:L8-richting>,
)

#figure(
  image("assets/L8-kwadratuur.png", width: 10cm),
  caption: [Kwadratuursignalen ($90 degree$ verschoven)],
  label: <fig:L8-kwadratuur>,
)

De open vraag en meerkeuzevragen over differentiële Hall-sensoren staan met uitwerking in @ch:examenvragen (@sec:ex-mc-hall en @sec:ex-open-hall).

== Hoekmeting met Hall-sensoren <sec:hall-hoek>

Naast het tellen van tanden kunnen Hall-sensoren ook een continue hoek of fijne verplaatsing meten. Dat gebeurt met een *Hall-hoekbrug* onder één draaiende magneet, of met een *multipolaire magneet* voor een nog hogere resolutie.

=== Hall-hoekbrug <sec:hall-hoekbrug>

Een *angular Hall bridge sensor* meet contactloos de hoek $theta$ en de draairichting van een as. Vier Hall-elementen $H_1$ tot $H_4$ staan in een vierkant onder een draaiende magneet (@fig:L8-hoekbrug). Elk element meet zo een magneetveld $B$ dat van de hoek afhangt. Twee verschilversterkers nemen telkens het verschil van een diagonaal paar ($H_2 - H_4$ en $H_3 - H_1$). Daardoor vallen gemeenschappelijke storingen weg, zoals temperatuurdrift en externe velden.

Beide diagonalen staan loodrecht op elkaar, dus meten ze $B_x prop cos theta$ en $B_y prop sin theta$. De verhouding $B_y \/ B_x$ is gelijk aan $tan theta$, en de tekens van $B_x$ en $B_y$ bepalen het kwadrant. Zo ken je de hoek eenduidig over $360 degree$. Een ADC zet de signalen om, dus bepaalt zijn aantal bits de hoekresolutie.

#figure(
  fig-canvas({
    import cetz.draw: *
    // Draaiende magneet op de achtergrond
    circle((1.7, 1.65), radius: 1.05, fill: schoolGray.lighten(45%), stroke: 0.6pt + slate.lighten(40%))
    // Vier Hall-elementen in vierkant
    let hall(x0, y0, naam, lbl) = {
      fig-blok((x0, y0), (x0 + 0.9, y0 + 0.8), lbl, naam, vul: white)
    }
    hall(0.6, 1.95, "h1", $H_1$)
    hall(1.9, 1.95, "h2", $H_2$)
    hall(0.6, 0.55, "h4", $H_4$)
    hall(1.9, 0.55, "h3", $H_3$)

    // Twee verschilversterkers
    let amp(x0, cy, nr) = {
      line((x0, cy - 0.65), (x0, cy + 0.65), (x0 + 1.25, cy), close: true, fill: schoolBlue.lighten(92%), stroke: 0.9pt + schoolBlue)
      content((x0 + 0.25, cy + 0.26), text(size: 8pt, weight: "bold")[$+$])
      content((x0 + 0.25, cy - 0.26), text(size: 8pt, weight: "bold")[$-$])
    }
    amp(4.65, 2.55, 1)
    amp(4.65, 0.85, 2)

    // Bedrading: bovenste (+ aan H2, - aan H4)
    line((2.8, 2.35), (3.45, 2.81), (4.65, 2.81), stroke: 0.8pt + slate)
    line((1.05, 0.55), (1.05, 0.25), (3.45, 0.25), (3.45, 2.29), (4.65, 2.29), stroke: 0.8pt + slate)

    // Bedrading: onderste (+ aan H3, - aan H1)
    line((2.8, 0.95), (3.25, 1.11), (4.65, 1.11), stroke: 0.8pt + slate)
    line((0.6, 2.35), (0.25, 1.95), (0.25, 0.0), (3.9, 0.0), (3.9, 0.59), (4.65, 0.59), stroke: 0.8pt + slate)

    // ADC rechts
    fig-blok((6.75, 0.9), (9.35, 2.5), [6-bit \ ADC], "adc", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    fig-pijl-lijn((5.9, 2.55), (6.4, 2.55), dubbel: false)
    line((6.4, 2.55), (6.4, 2.05), (6.75, 2.05), stroke: 0.8pt + slate)
    fig-pijl-lijn((5.9, 0.85), (6.4, 0.85), dubbel: false)
    line((6.4, 0.85), (6.4, 1.35), (6.75, 1.35), stroke: 0.8pt + slate)
  }),
  caption: [Schema van een Hall-hoekbrug],
  label: <fig:L8-hoekbrug>,
)

=== Multipolaire magneet <sec:hall-multipool>

Een *magnetische multipool-sensor* gebruikt een ring of strip met afwisselend N- en S-polen boven een array van Hall-elementen (@fig:L8-multipool). Met een ring meet je rotatie en met een strip lineaire verplaatsing. Eén poolpaar is bijvoorbeeld $1.2$ tot $2 "mm"$ lang en geeft bij passage een sinusvormig signaal.

De chip interpoleert die sinus tot de kwadratuursignalen $A$ en $B$ (@fig:L8-multipool-signalen), bijvoorbeeld met 40 perioden per poolpaar. Daardoor is de resolutie veel fijner dan de poolafstand. De chip levert ook een indexpuls als referentie (één per poolpaar). Omdat je magneetpolen niet zo fijn kunt maken als de wikkelingen van een inductosyn, haalt deze sensor geen sub-millimeter-nauwkeurigheid.

#figure(
  image("assets/L8-multipool.png", width: 6.5cm),
  caption: [Multipolaire magneetring],
  label: <fig:L8-multipool>,
)

#figure(
  image("assets/L8-multipool-signalen.png", width: 9.5cm),
  caption: [Interpolatie tot A, B en index],
  label: <fig:L8-multipool-signalen>,
)

== Ultrasone sensoren <sec:ultrasoon>

Een *ultrasone sensor* meet contactloos de afstand $r$ tot een voorwerp via de looptijd $t$ van geluid. Een *piëzo-elektrisch kristal* trilt onder een wisselspanning (@sec:piezo-effect) en zendt geluidspulsen uit tot $40 "kHz"$, boven het menselijk gehoor. De sensor meet hoe lang het duurt tot de echo terugkomt (@fig:L8-ultrasoon-echo). Omdat het geluid heen en terug reist, deel je de afgelegde weg $c t$ door 2:

#frm(
  "Ultrasone afstandsmeting",
  $r = c t / 2$,
  [Reken in oefeningen met $c approx 300 "m/s"$. De werkelijke waarde in lucht bij $20 degree"C"$ is $343 "m/s"$.],
)

met:
- $r$ --- afstand tot het voorwerp [m]
- $c$ --- geluidssnelheid in lucht [m/s]
- $t$ --- looptijd van zenden tot ontvangen echo [s]

#grid(
  columns: (1.6fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L8-ultrasoon-echo.png", width: 100%),
    caption: [Looptijdmeting met echo],
    label: <fig:L8-ultrasoon-echo>,
  ),
  figure(
    image("assets/L8-ultrasoon-bundel.png", width: 60%),
    caption: [Bundelpatroon van de zender],
    label: <fig:L8-ultrasoon-bundel>,
  ),
)

De nauwkeurigheid hangt af van de *hoek* en het *reflectievermogen* van het oppervlak. Temperatuur $T$ en luchtvochtigheid beïnvloeden de nauwkeurigheid, omdat ze de geluidssnelheid $c$ veranderen. Trillingen en infrarood licht hebben daarentegen geen invloed.

Zender en ontvanger zitten samen in één behuizing of apart. Dicht bij de sensor ontstaat altijd een *blinde zone* zonder meting. Bij een bereik tot $2000 "mm"$ ligt die zone typisch onder $200 "mm"$. Voor heel korte afstanden wordt de looptijd te klein om zonder dure nanosecondeklok te meten. De constructie is een tweede oorzaak:
- *Eén gedeeld element:* het piëzo-element trilt na het uitzenden even na (*ring-down*), waardoor het vroege echo's overstemt.
- *Aparte zender en ontvanger:* de twee geluidsbundels (@fig:L8-ultrasoon-bundel) overlappen dicht bij de sensor nog niet.

Onderweg verliest de geluidsgolf energie, waardoor de intensiteit exponentieel daalt met de totale afgelegde geluidsweg $x$:

$ I = I_0 e^(-a x) $

met:
- $I$, $I_0$ --- intensiteit na geluidsweg $x$ en aan de bron [W/m#super[2]]
- $a$ --- dempingscoëfficiënt [1/m]
- $x$ --- totale afgelegde geluidsweg (heen en terug $x = 2 r$) [m]

Daardoor is de echo van een ver voorwerp zwak, wat het meetbereik beperkt.

Meer examenvragen over Hall- en ultrasone sensoren staan in @ch:examenvragen.
