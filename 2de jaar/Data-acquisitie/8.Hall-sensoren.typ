#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/8.hall.pdf | Samenvatting DAQ p.33-36 | examenvragen 2015, 2016, 2017, 25-26

= Hall- en ultrasone sensoren <ch:hall>

== Het Hall-effect <sec:hall-effect>

#concept(title: "Hall-effect")[
  Loopt er een stroom $I$ door een dun plaatje (geleider of halfgeleider) en staat er een magneetveld $B$ loodrecht op, dan ontstaat dwars op de stroom en het veld een spanning $V_H$. Dat is de *Hall-spanning*.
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
    caption: [Hall-effect: stroom $I$, veld $B$, Hall-spanning $V_H$ (slide 2)],
    label: <fig:L8-hall-effect>,
  ),
  figure(
    image("assets/L8-vh-b.png", width: 100%),
    caption: [$V_H$ is lineair in $B$, ook vanaf $B = 0$ (slide 4)],
    label: <fig:L8-vh-b>,
  ),
)

$V_H$ is evenredig met het *magneetveld zelf*, terwijl een inductieve sensor enkel reageert op de *verandering* van de flux $Phi$ ($d Phi \/ d t$). Een Hall-sensor geeft daardoor ook een signaal bij stilstand en werkt met DC en AC. Om die reden is hij bij *lage snelheden* betrouwbaarder dan een inductieve opnemer.

#examenvraag("2017 vraag 3", [Een Hall-sensor ...],
  opties: (
    [werkt met DC en AC],
    [is gemaakt van piëzo-elektrisch materiaal],
    [werkt onafhankelijk van de grootte van het magnetisch veld],
  ),
  juist: "A",
)[In $V_H = I B \/ (n q t)$ staat geen afgeleide naar de tijd, dus een constant veld geeft een constante $V_H$. C is fout, omdat $V_H$ net evenredig is met $B$. B is fout, want het plaatje is een halfgeleider. Die kies je omdat $n$ daar klein is en $V_H$ dus groot.]

== Tandwielsensoren <sec:hall-tandwiel>

Een Hall-sensor met een comparator met hysteresis maakt van een draaiende magneet of tandwiel een blokgolf met één puls per magneet of tand. Uit die pulsen haal je het toerental en de positie. Dat lukt van stilstand tot zeer hoge toerentallen (boven $100 thin 000 "rpm"$). Voor een hoekpositie met hoge nauwkeurigheid neem je een resolver of encoder (@sec:resolver).

#figure(
  image("assets/L8-rotatiesensor.png", width: 9cm),
  caption: [Hall-sensor als rotatiesensor: versterker en comparator met hysteresis geven een blokgolf (slide 5)],
  label: <fig:L8-rotatiesensor>,
)

=== Enkelvoudige tandwielsensor <sec:hall-enkelvoudig>

Een magneet op het tandwiel zetten is niet altijd mogelijk. Daarom zit de *permanente magneet in de sensor zelf*, achter het Hall-element. Een stalen tand die passeert concentreert de flux $Phi$ door het Hall-element, waardoor de uitgang hoog is. Bij een tussenruimte is de fluxdichtheid $B$ klein en is de uitgang laag. Zo volgt de uitgang de tanden.

#grid(
  columns: (1.4fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L8-tandwiel.png", width: 100%),
    caption: [Enkelvoudige tandwielsensor: magneet en Hall-element boven het tandwiel (slide 6)],
    label: <fig:L8-tandwiel>,
  ),
  figure(
    image("assets/L8-fluxconcentratie.png", width: 80%),
    caption: [Fluxconcentratie bij een tand en bij een tussenruimte (slide 7)],
    label: <fig:L8-fluxconcentratie>,
  ),
)

=== Differentiële tandwielsensor <sec:hall-differentieel>

Een *differentiële* Hall-sensor heeft twee Hall-elementen dicht naast elkaar en één magneet. De uitgang is het *verschil* tussen het veld $B$ bij element 1 en bij element 2. Draait het tandwiel, dan komt een tand eerst bij het ene en daarna bij het andere element, waardoor afwisselend positieve en negatieve pulsen ontstaan.

Temperatuurdrift, een uniform stoorveld en een variërende luchtspleet werken op beide elementen ongeveer gelijk in. Daardoor vallen ze grotendeels weg in het verschil. Het blijft wel een *incrementele* sensor, omdat hij tanden telt en geen absolute hoek kent.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L8-differentieel.png", width: 100%),
    caption: [Differentiële Hall-sensor boven een tandwiel (slide 8)],
    label: <fig:L8-differentieel>,
  ),
  figure(
    image("assets/L8-differentieel-signalen.png", width: 100%),
    caption: [Veld bij element 1 en 2 en de differentiële uitgang (slide 8)],
    label: <fig:L8-differentieel-signalen>,
  ),
)

=== Draairichting bepalen <sec:hall-richting>

Eén differentiële sensor telt tanden, maar weet niet in welke richting het tandwiel draait. Daarvoor zijn er *twee* nodig die in *kwadratuur* staan, zodat hun signalen $90 degree$ verschoven zijn. Welk signaal eerst een flank geeft, hangt af van de draairichting. Een D-flipflop klokt het ene signaal in op de flank van het andere, waardoor zijn uitgang $1$ is in de ene draairichting en $0$ in de andere (CW/CCW).

Een commerciële kwadratuursensor levert twee blokgolven met $90 degree plus.minus 45 degree$ faseverschil. Hij werkt bv. van $3 "Hz"$ tot $20 "kHz"$, op $4.5$ tot $26 "V"$ en van $-40$ tot $150 degree"C"$.

#figure(
  image("assets/L8-richting.png", width: 11cm),
  caption: [Twee differentiële Hall-sensoren en de richtingsuitgang van een D-flipflop (slide 9)],
  label: <fig:L8-richting>,
)

#figure(
  image("assets/L8-kwadratuur.png", width: 9cm),
  caption: [Kwadratuuruitgang waarbij kanaal A leidt en kanaal B volgt met $90 degree$ (slide 12)],
  label: <fig:L8-kwadratuur>,
)

#examenvraag("2015 open vraag (7 punten)", [Differentiële Hall-sensor: tekening, werking, uitgangssignalen, waarom beter dan een gewone Hall-sensor, incrementeel of absoluut, toepassing, draairichting bepalen.])[
  Teken twee Hall-elementen naast elkaar met één permanente magneet erachter, boven een stalen tandwiel (@fig:L8-differentieel). De sensor geeft het verschil tussen beide elementen. Een passerende tand komt eerst bij het ene en dan bij het andere element, wat afwisselend positieve en negatieve pulsen geeft (@fig:L8-differentieel-signalen).

  Hij is beter dan een gewone Hall-sensor omdat storingen die op beide elementen gelijk inwerken (temperatuur, stoorveld, luchtspleet) in het verschil wegvallen. Hij is incrementeel, want hij telt tanden en kent geen absolute positie. Een toepassing is het meten van toerental en positie, bv. aan een nokkenas of ABS-ring.

  Voor de draairichting plaats je twee differentiële sensoren in kwadratuur en verwerk je hun signalen met een D-flipflop (@fig:L8-richting).
]

De andere examenvragen staan bij de examenvragen (@ch:examenvragen).

== Hoekmeting met Hall-sensoren <sec:hall-hoek>

=== Hall-hoekbrug <sec:hall-hoekbrug>

Een *angular Hall bridge sensor* meet contactloos de hoek $theta$ en de draairichting van een as. Vier Hall-elementen $H_1$ tot $H_4$ staan in een vierkant onder een draaiende magneet, waardoor elk element een veld $B$ ziet dat van de hoek afhangt. Twee verschilversterkers combineren de elementen en een ADC zet het resultaat om. Het aantal bits van de ADC begrenst de resolutie van de hoek.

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
  caption: [Hall-hoekbrug: vier elementen, twee verschilversterkers, ADC (slide 10)],
  label: <fig:L8-hoekbrug>,
)

=== Multipolaire magneet <sec:hall-multipool>

Een *magnetische multipool-sensor* gebruikt een ring of strip met afwisselend N- en S-polen (een poolpaar is bv. $1.2$ tot $2 "mm"$ lang) boven een array van Hall-elementen. Elk poolpaar dat passeert geeft een sinusvormig signaal. De chip interpoleert die sinus tot de kwadratuursignalen $A$ en $B$, bv. met 40 perioden per poolpaar, waardoor de resolutie veel fijner is dan de poolafstand. Daarnaast geeft hij een indexpuls. Met een ring meet je rotatie en met een strip lineaire verplaatsing.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L8-multipool.png", width: 70%),
    caption: [Multipolaire magneetring boven een Hall-array (slide 11)],
    label: <fig:L8-multipool>,
  ),
  figure(
    image("assets/L8-multipool-signalen.png", width: 80%),
    caption: [Sinus per poolpaar, geïnterpoleerd tot A, B en index (slide 11)],
    label: <fig:L8-multipool-signalen>,
  ),
)

== Ultrasone sensoren <sec:ultrasoon>

Een ultrasone sensor meet de afstand $r$ tot een voorwerp via de looptijd $t$ van geluid. Een *piëzo-elektrisch kristal* zendt geluidspulsen uit (tot $40 "kHz"$, boven het menselijk gehoor) en de sensor meet hoe lang het duurt tot de echo terugkomt. Omdat het geluid de afstand heen en terug aflegt, deel je de afgelegde weg $c t$ door 2:

#frm(
  "Ultrasone afstandsmeting",
  $r = c t / 2$,
  [In lucht reken je met $c approx 300 "m/s"$ (bij $20 degree"C"$ is het $343 "m/s"$).],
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
    caption: [Looptijdmeting: uitgezonden en teruggekaatste golf (slide 14)],
    label: <fig:L8-ultrasoon-echo>,
  ),
  figure(
    image("assets/L8-ultrasoon-bundel.png", width: 60%),
    caption: [Bundelpatroon van de zender (slide 14)],
    label: <fig:L8-ultrasoon-bundel>,
  ),
)

De nauwkeurigheid hangt af van de *hoek* en het *reflectievermogen* van het oppervlak. Ook de *temperatuur* $T$ en de *luchtvochtigheid* spelen mee, omdat ze de geluidssnelheid $c$ bepalen. Trillingen en infrarood licht hebben daarentegen geen invloed.

Zender en ontvanger zitten samen in één element of in twee aparte elementen. Een industriële sensor meet bv. van $200$ tot $2000 "mm"$, en alles dichter dan $200 "mm"$ valt in zijn blinde zone.

Onderweg verliest het geluid energie, waardoor de intensiteit $I$ exponentieel daalt met de afstand $x$:
$ I = I_0 e^(-a x) $
met:
- $I$ --- intensiteit op afstand $x$ [W/m$""^2$]
- $I_0$ --- intensiteit aan de bron [W/m$""^2$]
- $a$ --- damping coefficient [1/m]
- $x$ --- afgelegde afstand [m]

Meer examenvragen over Hall- en ultrasone sensoren staan in @ch:examenvragen.
