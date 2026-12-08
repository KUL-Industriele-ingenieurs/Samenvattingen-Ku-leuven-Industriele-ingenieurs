#import "../../school-template.typ": *

// BRON: Slides/8.hall.pdf | Samenvatting DAQ p.33-36 | examenvragen 2015, 2016, 2017, 25-26

= Hall- en ultrasone sensoren <ch:hall>

Dit hoofdstuk behandelt twee veelgebruikte contactloze meettechnieken voor positie, snelheid en afstand: *Hall-sensoren* op basis van magnetisme en *ultrasone sensoren* op basis van geluidsgolven. Eerst leiden we het Hall-effect af en bekijken we hoe Hall-sensoren toerentallen en draairichting meten aan tandwielen, en hoe ze met een hoekbrug of multipolaire magneet continue hoeken bepalen. Daarna bespreken we de werking en beperkingen van ultrasone afstandsmeting.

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

De Hall-spanning $V_H$ is lineair evenredig met het *magneetveld zelf* (@fig:L8-hall-effect en @fig:L8-vh-b), terwijl een inductieve sensor enkel reageert op de *verandering* van de flux $Phi$ ($d Phi \/ d t$). Een Hall-sensor geeft daardoor ook een signaal bij stilstand en werkt met DC en AC. Om die reden is hij bij *lage snelheden* betrouwbaarder dan een inductieve opnemer.

#examenbox[Valkuil: een Hall-sensor meet het veld $B$ rechtstreeks ($V_H prop B$) en werkt dus zowel met DC als AC. Oefenvraag: zie @sec:ex-mc-hall.]

== Tandwielsensoren <sec:hall-tandwiel>

Een eerste grote toepassing van het Hall-effect is het tellen van omwentelingen en tanden op een draaiende as.

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een Hall-sensor met een comparator zet een draaiende magneet of een stalen tandwiel om in een blokgolf (één puls per passerende pool of tand, @fig:L8-rotatiesensor). De *hysteresis* geeft aparte schakeldrempels voor stijgen en dalen, zodat ruis rond één drempelwaarde geen schakelruis of klapperen veroorzaakt. Zo meet je toerental en positie van stilstand tot boven $100 thin 000 "rpm"$. Voor een zeer nauwkeurige hoekpositie gebruik je een resolver of encoder (@sec:resolver).
  ],
  figure(
    image("assets/L8-rotatiesensor.png", width: 95%),
    caption: [Hall-sensor met versterker en comparator geeft een blokgolf (slide 5)],
    label: <fig:L8-rotatiesensor>,
  ),
)

=== Enkelvoudige tandwielsensor <sec:hall-enkelvoudig>

Een magneet op het tandwiel plaatsen is niet altijd mogelijk. Daarom zit de *permanente magneet in de sensor zelf*, achter het Hall-element (@fig:L8-tandwiel). Een stalen tand concentreert de flux $Phi$ door het Hall-element. Bij een tussenruimte is de fluxdichtheid $B$ klein.

Bij een tand is het veld $B$ groot, dus is ook de Hall-spanning $V_H$ groot. De sensor in @fig:L8-fluxconcentratie heeft een inverterende uitgangstrap, die dat signaal omkeert. Het uitgangssignaal is daar laag bij een tand (_Tooth Position: Signal - Low_) en hoog bij een dal (_Valley Position: Signal - High_). De blokgolf volgt zo de tanden.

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

Een enkelvoudige sensor blijft gevoelig voor temperatuurdrift, externe stoorvelden en variaties in de luchtspleet. Een *differentiële* Hall-sensor lost dat op met twee Hall-elementen dicht naast elkaar en één gemeenschappelijke magneet (@fig:L8-differentieel). De uitgang is het *verschil* tussen het veld $B$ bij element 1 en bij element 2. Draait het tandwiel, dan passeert een tand eerst het ene en daarna het andere element, waardoor afwisselend positieve en negatieve pulsen ontstaan (@fig:L8-differentieel-signalen).

Temperatuurdrift, een uniform stoorveld en een variërende luchtspleet werken op beide elementen ongeveer gelijk in. Daardoor vallen ze grotendeels weg in het verschil. Het blijft wel een *incrementele* sensor: hij telt alleen veranderingen (tanden) en kent geen absolute hoek.

#figure(
  image("assets/L8-differentieel.png", width: 8.5cm),
  caption: [Differentiële Hall-sensor boven een tandwiel (slide 8)],
  label: <fig:L8-differentieel>,
)

#figure(
  image("assets/L8-differentieel-signalen.png", width: 8.5cm),
  caption: [Veld bij element 1 en 2 en de differentiële uitgang (slide 8)],
  label: <fig:L8-differentieel-signalen>,
)

=== Draairichting bepalen <sec:hall-richting>

Eén differentiële sensor telt tanden, maar weet niet in welke richting het tandwiel draait. Daarvoor zijn er *twee* nodig die in *kwadratuur* staan, zodat hun signalen $90 degree$ verschoven zijn (@fig:L8-kwadratuur). Welk signaal eerst een flank geeft, hangt af van de draairichting. Een D-flipflop klokt het ene signaal in op de flank van het andere, waardoor zijn uitgang $1$ is in de ene draairichting en $0$ in de andere (CW/CCW, @fig:L8-richting).

#figure(
  image("assets/L8-richting.png", width: 10cm),
  caption: [Twee differentiële Hall-sensoren en richtingsdetectie met D-flipflop (slide 9)],
  label: <fig:L8-richting>,
)

#figure(
  image("assets/L8-kwadratuur.png", width: 10cm),
  caption: [Kwadratuuruitgang met $90 degree$ faseverschil (slide 12)],
  label: <fig:L8-kwadratuur>,
)

De open vraag en overige meerkeuzevragen over differentiële Hall-sensoren staan met uitwerking in @ch:examenvragen.

== Hoekmeting met Hall-sensoren <sec:hall-hoek>

Naast het tellen van tanden kunnen Hall-sensoren ook een continue hoek of fijne verplaatsing meten. Dat gebeurt met een *Hall-hoekbrug* onder één draaiende magneet, of met een *multipolaire magneet* voor een nog hogere resolutie.

=== Hall-hoekbrug <sec:hall-hoekbrug>

Een *angular Hall bridge sensor* meet contactloos de hoek $theta$ en de draairichting van een as. Vier Hall-elementen $H_1$ tot $H_4$ staan in een vierkant onder een draaiende magneet (@fig:L8-hoekbrug), waardoor elk element een veld $B$ ziet dat van de hoek afhangt. Twee verschilversterkers nemen telkens het verschil van een overstaand paar ($H_2 - H_4$ en $H_3 - H_1$). Zo middelen ze gemeenschappelijke storingen (zoals temperatuurdrift en externe velden) uit en meten ze twee orthogonale componenten $B_x prop cos theta$ en $B_y prop sin theta$, waaruit de hoek eenduidig over $360 degree$ volgt. De verhouding $B_y \/ B_x$ is namelijk $tan theta$, en de tekens van $B_x$ en $B_y$ geven het kwadrant. Een ADC zet het resultaat om, waardoor het aantal bits van die ADC de resolutie van de hoek begrenst.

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

Een *magnetische multipool-sensor* gebruikt een ring of strip met afwisselend N- en S-polen (een poolpaar is bv. $1.2$ tot $2 "mm"$ lang) boven een array van Hall-elementen (@fig:L8-multipool). Elk poolpaar dat passeert geeft een sinusvormig signaal. De chip interpoleert die sinus tot de kwadratuursignalen $A$ en $B$ (@fig:L8-multipool-signalen), bv. met 40 perioden per poolpaar, waardoor de resolutie veel fijner is dan de poolafstand. Daarnaast geeft hij een indexpuls (één referentiepuls per omwenteling). Met een ring meet je rotatie en met een strip lineaire verplaatsing.

#figure(
  image("assets/L8-multipool.png", width: 6.5cm),
  caption: [Multipolaire magneetring boven een Hall-array (slide 11)],
  label: <fig:L8-multipool>,
)

#figure(
  image("assets/L8-multipool-signalen.png", width: 9.5cm),
  caption: [Sinus per poolpaar, geïnterpoleerd tot A, B en index (slide 11)],
  label: <fig:L8-multipool-signalen>,
)

== Ultrasone sensoren <sec:ultrasoon>

Naast magnetische Hall-sensoren meet ook een *ultrasone sensor* contactloos afstand, maar dan via geluid. Hij meet de afstand $r$ tot een voorwerp via de looptijd $t$ van dat geluid. Een *piëzo-elektrisch kristal* trilt als je er een wisselspanning op zet (@sec:piezo-effect). Zo zendt het geluidspulsen uit (tot $40 "kHz"$, boven het menselijk gehoor) en meet de sensor hoe lang het duurt tot de echo terugkomt (@fig:L8-ultrasoon-echo). Omdat het geluid de afstand heen en terug aflegt, deel je de afgelegde weg $c t$ door 2:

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

Zender en ontvanger zitten samen in één behuizing of apart. Dicht bij de sensor ontstaat altijd een *blinde zone* waarin geen meting mogelijk is (bij een bereik tot $2000 "mm"$ ligt die zone typisch onder $200 "mm"$). De oorzaak hangt af van de opbouw:
- Bij één gedeeld piëzo-element trilt het kristal na het uitzenden nog even na (*ring-down*), waardoor dat natrillen zeer vroege echo's overstemt.
- Bij een aparte zender en ontvanger overlappen de twee geluidsbundels (@fig:L8-ultrasoon-bundel) dicht bij de sensor nog niet.

Onderweg verliest de geluidsgolf bovendien energie, waardoor de intensiteit exponentieel daalt met de totale afgelegde geluidsweg $x$ (heen en terug $x = 2 r$):

$ I = I_0 e^(-a x) $

met:
- $I$, $I_0$ --- intensiteit na geluidsweg $x$ en aan de bron [W/m#super[2]]
- $a$ --- dempingscoëfficiënt [1/m]
- $x$ --- totale afgelegde geluidsweg (heen en terug $x = 2 r$) [m]

Daardoor is de echo van een ver voorwerp zwak, wat het meetbereik beperkt.

Meer examenvragen over Hall- en ultrasone sensoren staan in @ch:examenvragen.
