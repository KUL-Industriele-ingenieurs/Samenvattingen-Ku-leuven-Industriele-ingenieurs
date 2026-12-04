#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/14.flow.pdf | examenvragen 2015, 2016, 2017 | oefenvragen E17, E18

= Debietsensoren <ch:debiet>

Een debietsensor meet hoeveel vloeistof of gas per seconde door een leiding stroomt. Het volumedebiet $Q$ hangt af van de doorsnede van de leiding $A$ en van de snelheid van het medium $v$:

$ Q = A v $

met:
- $Q$ --- volumedebiet [m#super[3]/s]
- $A$ --- doorsnede van de leiding [m#super[2]]
- $v$ --- gemiddelde stroomsnelheid [m/s]

Omdat de doorsnede $A$ vastligt, volstaat het om de snelheid $v$ te meten of een grootheid die ervan afhangt.

== Thermische anemometers <sec:anemometer>

Een hot-wire anemometer meet de snelheid van een stroming met een verhitte draad. De draad is heel dun (wolfraam, diameter $0.0003 "in" approx 7.6 thin mu"m"$, lengte $0.04 "in" approx 1 "mm"$, $1 thin Omega$) en staat loodrecht op de stroming. Hoe sneller het medium stroomt, hoe meer warmte het van de draad afvoert.

De draad zit als weerstand $R_w$ in een brug met $R_1$, $R_2$ en $R_3$, en een galvanometer detecteert het evenwicht. Met de weerstand $R_I$ regel je de stroom zo dat de brug in evenwicht blijft. $R_I$ is veel groter dan de andere weerstanden. Meer koeling vraagt meer stroom om de draad op dezelfde weerstand te houden, dus de gemeten stroom $I$ is een maat voor de snelheid $v$.

Het verband tussen $I$ en $v$ is niet lineair. Zet je $I^2$ uit in functie van $sqrt(v)$, dan krijg je wel een rechte.

#figure(
  image("assets/L14-hotwire.png", width: 7.5cm),
  caption: [Hot-wire anemometer: draad, brug en $I^2$ in functie van $sqrt(v)$ (slide 2)],
  label: <fig:L14-hotwire>,
)

De temperatuur $T$ van het medium beïnvloedt de koeling ook. Een *tweede draad* compenseert dat. De methode kan ook *lage debieten* $Q$ meten. Een typisch toestel meet $0$ tot $25 "m/s"$ bij $-20$ tot $60 degree"C"$, met een resolutie van $0.01 "m/s"$.

== Differentiële-druk debietmeters <sec:dp-debiet>

Een differentiële-druk debietmeter bepaalt het debiet $Q$ uit het drukverschil over een vernauwing in de leiding. De stroming moet in de vernauwing versnellen, waardoor de druk $P$ daalt. Hoe groter het debiet, hoe groter het drukverschil $Delta p = P_1 - P_2$ tussen vóór en in de vernauwing. Zo'n meter heet ook een *variable-pressure-drop meter* of *obstruction meter*.

=== Orifice plate (sharp-edge orifice) <sec:orifice>

Een orifice plate is een plaat met een scherpe opening in de leiding. Tussen punt 1 en punt 2 ontstaat de *gemeten pressure drop*. Verder stroomafwaarts herstelt de druk maar gedeeltelijk, waardoor er een *permanent pressure loss* overblijft.

#figure(
  image("assets/L14-orifice.png", width: 8cm),
  caption: [Orifice plate: drukverloop, gemeten pressure drop en permanent pressure loss (slide 4)],
  label: <fig:L14-orifice>,
)

Het verband tussen debiet $Q$ en drukverschil $Delta p$ volgt uit behoud van massa en de wet van Bernoulli, voor een onsamendrukbaar medium in een horizontale leiding. Punt 1 ligt vóór de vernauwing en punt 2 in de vernauwing. $A_(1f)$ en $A_(2f)$ zijn de doorsneden van de stroming op de plaatsen waar je $P_1$ en $P_2$ meet. Door elke doorsnede gaat per seconde evenveel medium, dus:

$ A_(1f) v_1 = A_(2f) v_2 quad arrow.double quad v_1 = A_(2f) / A_(1f) v_2 $

Bernoulli zegt dat een hogere snelheid $v$ samengaat met een lagere druk $P$:

$ P_1 + 1/2 rho v_1^2 = P_2 + 1/2 rho v_2^2 quad arrow.double quad P_1 - P_2 = 1/2 rho (v_2^2 - v_1^2) $

Vul $v_1$ uit de massabalans in:

$ P_1 - P_2 = 1/2 rho v_2^2 (1 - (A_(2f) / A_(1f))^2) $

Los op naar de snelheid in de vernauwing:

$ v_2 = 1 / sqrt(1 - (A_(2f) \/ A_(1f))^2) sqrt((2 (P_1 - P_2)) / rho) $

Het theoretische debiet is $Q_t = A_(2f) v_2$:

#frm(
  "Theoretisch debiet",
  $Q_t = A_(2f) / sqrt(1 - (A_(2f) / A_(1f))^2) sqrt((2 (P_1 - P_2)) / rho)$,
  [Het debiet is evenredig met $sqrt(Delta p)$, dus het verband is niet lineair.],
)

In de praktijk ken je alleen de geometrische doorsneden $A_1$ van de leiding en $A_2$ van de opening. De straal vernauwt voorbij de scherpe opening nog verder (de *vena contracta*), waardoor $A_(2f)$ kleiner is dan $A_2$. Er zijn ook wrijvingsverliezen. De *discharge coëfficiënt* $C_d = Q_a \/ Q_t$ corrigeert het verschil tussen het werkelijke en het theoretische debiet:

#frm(
  "Werkelijk debiet",
  $Q_a = (C_d A_2) / sqrt(1 - (A_2 / A_1)^2) sqrt((2 (P_1 - P_2)) / rho)$,
  [Het theoretische debiet met de geometrische doorsneden, gecorrigeerd met $C_d$.],
)

met:
- $Q_a$ --- werkelijk debiet [m#super[3]/s]
- $Q_t$ --- theoretisch debiet [m#super[3]/s]
- $A_(1f)$, $A_(2f)$ --- doorsneden van de stroming bij $P_1$ en $P_2$ [m#super[2]]
- $A_1$ --- doorsnede van de leiding [m#super[2]]
- $A_2$ --- doorsnede van de opening [m#super[2]]
- $rho$ --- massadichtheid van het medium [kg/m#super[3]]
- $P_1$, $P_2$ --- statische drukken op de twee meetpunten [Pa]
- $C_d$ --- discharge coëfficiënt [-]

De coëfficiënt $C_d$ hangt af van het getal van Reynolds $N_R$ en van de verhouding $beta$ tussen de diameter van de opening en die van de leiding. Voor $N_R$ boven ongeveer $10^4$ is $C_d$ vrijwel constant (rond $0.63$) voor $beta = 0.2$ en $beta = 0.8$.

#figure(
  image("assets/L14-cd.png", width: 9cm),
  caption: [$C_d$ in functie van het getal van Reynolds voor $beta = 0.2$ en $beta = 0.8$ (slide 7)],
  label: <fig:L14-cd>,
)

De drukmeetpunten (*taps*) kunnen op drie plaatsen zitten. *Flange taps* worden het meest gebruikt. *Vena-contracta taps* meten waar de stroming het smalst is, waardoor ze het grootste $Delta p$ geven en iets nauwkeuriger zijn. *Pipe taps* meten de permanent pressure loss, en dat kleine $Delta p$ verkleint de samendrukbaarheidscorrectie bij gasdebieten.

#examenvraag("oefenvraag E17", [Een venturi geeft bij vol debiet een drukverschil van $100 "mbar"$. Bij welk drukverschil meet je de helft van het debiet?],
  opties: ([$50 "mbar"$], [$25 "mbar"$], [$70 "mbar"$], [$10 "mbar"$]),
  juist: "B",
)[Uit $Q prop sqrt(Delta p)$ volgt $Delta p prop Q^2$, dus:
  $ Delta p_2 = Delta p_1 (Q_2 / Q_1)^2 = 100 "mbar" dot (1 / 2)^2 = 25 "mbar" $
  Dat is meteen het nadeel van deze meters. Bij een klein debiet wordt $Delta p$ zo klein dat de relatieve meetfout groot wordt. Het bruikbare bereik is daarom hooguit 1:3 tot 1:4.]

=== Flow nozzle, venturi en Dall-buis <sec:venturi>

Een flow nozzle, een venturi en een Dall-buis vernauwen de leiding geleidelijker dan een orifice plate. Ze gebruiken dezelfde formule voor $Q_a$ maar met een andere $C_d$ en een lager permanent pressure loss.

#figure(
  image("assets/L14-nozzle-venturi-dall.png", width: 7.5cm),
  caption: [Flow nozzle, venturi (met piëzometerringen) en Dall flow tube (slide 8)],
  label: <fig:L14-nozzle-venturi-dall>,
)

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  align: (left, left, left, left),
  table.header([*Eigenschap*], [*Flow nozzle*], [*Venturi*], [*Dall-buis*]),
  [Correctiecoëfficiënt $C_d$], [$0.94$ tot $0.99$, weinig correctie], [idem flow nozzle], [$0.68$ tot $0.7$, constant over een groot bereik],
  [Pressure loss], [gelijk aan orifice plate], [klein ($10$ tot $15 %$), onafhankelijk van $beta$], [kleinste ($< 10 %$)],
  [Verstopping], [klein], [best], [klein],
  [Nauwkeurigheid], [--], [best], [--],
  [Nauwkeurigheid op lange termijn (na erosie)], [beter dan orifice plate], [beter dan orifice plate], [beter dan orifice plate],
)

Een venturi combineert dus een klein permanent pressure loss met de beste nauwkeurigheid. De Dall-buis verliest nog minder druk.

=== Laminar flow element <sec:laminar>

Een laminar flow element laat het medium door veel kleine kanalen stromen. In zulke smalle kanalen blijft de stroming laminair, waardoor het drukverschil $Delta P$ lineair met het debiet $Q$ meegroeit. Dat *metering element* heeft de vorm van een *honingraat* en zit tussen twee *flow straighteners*.

#figure(
  image("assets/L14-laminair.png", width: 9cm),
  caption: [Laminar flow element met flow straighteners en een honingraatelement (slide 11)],
  label: <fig:L14-laminair>,
)

Het debiet $Q$ door zo'n smal kanaal hangt af van het drukverschil $Delta P$, de afmetingen van de buis en de viscositeit $mu$. Voor laminaire stroming door een buis geldt:

#frm(
  "Laminair debiet",
  $Q = (pi D^4) / (128 mu L) Delta P$,
  [Hier is $Q$ lineair in $Delta P$, in tegenstelling tot de orifice plate en de venturi.],
)

met:
- $Q$ --- volumedebiet [m#super[3]/s]
- $D$ --- binnendiameter van de buis [m]
- $mu$ --- viscositeit van het medium [N s/m#super[2]]
- $L$ --- lengte van de buis tussen de drukmeetpunten [m]
- $Delta P$ --- drukverschil [Pa]

Het drukverschil $Delta P$ meet je met een differentiële-drukzender. Zo'n toestel haalt een nauwkeurigheid tot $0.05 %$, met bereiken van $10 "mbar"$ tot $250 "bar"$ en een werktemperatuur van $-40$ tot $110 degree"C"$.

== Ultrasone debietmeters <sec:ultrasoon-debiet>

Een transit-time debietmeter meet de stroomsnelheid $v$ uit het verschil in looptijd $Delta T$ van een geluidspuls stroomafwaarts en stroomopwaarts. Hij gebruikt dus *geen Doppler-effect*.

Twee transducers A en B zitten schuin tegenover elkaar op de leiding. Het geluidspad tussen A en B heeft lengte $D$ en maakt een hoek $theta$ met de stroming. De stroming levert langs dat pad een snelheidscomponent $v cos theta$. Stroomafwaarts telt die bij de geluidssnelheid $c$ op en stroomopwaarts gaat ze eraf. Zonder stroming zijn beide looptijden gelijk. Bij een *clamp-on* uitvoering kaatst de puls via een reflector van de ene transducer naar de andere.

#figure(
  fig-canvas({
    import cetz.draw: *
    // Links: leiding met transducers A en B onder hoek theta
    rect((0.4, 1.05), (4.8, 3.05), fill: schoolBlue.lighten(94%), stroke: none)
    rect((0.4, 3.05), (4.8, 3.38), fill: schoolGray.lighten(45%), stroke: 0.8pt + slate)
    rect((0.4, 0.72), (4.8, 1.05), fill: schoolGray.lighten(45%), stroke: 0.8pt + slate)

    // Stromingspijl v
    fig-pijl-lijn((1.4, 2.05), (3.85, 2.05), dubbel: false)
    content((3.6, 2.3), text(size: 8.5pt, weight: "bold")[$v$])

    // Geluidspad A -> B en hoekboog theta
    line((1.7, 3.1), (3.7, 1.0), stroke: (paint: schoolOrange, thickness: 1.0pt, dash: "dashed"))
    arc((2.7, 2.05), start: 0deg, stop: -46deg, radius: 0.55, anchor: "origin", stroke: 0.8pt + slate)
    content((3.45, 1.75), text(size: 8pt)[$theta$])

    // Transducers A en B
    rect((1.35, 2.9), (1.95, 3.25), fill: deepblue, stroke: 0.7pt + slate)
    rect((3.45, 0.85), (4.05, 1.2), fill: deepblue, stroke: 0.7pt + slate)
    content((1.65, 3.62), text(size: 8.5pt, weight: "bold")[A])
    content((3.75, 0.48), text(size: 8.5pt, weight: "bold")[B])

    // Afstand D loodrecht/schuin tussen A en B
    line((1.7, 3.1), (0.85, 2.28), stroke: 0.5pt + slate)
    line((3.7, 1.0), (2.85, 0.18), stroke: 0.5pt + slate)
    fig-pijl-lijn((0.95, 2.38), (2.95, 0.28), dubbel: true)
    content((1.55, 1.15), text(size: 8pt)[$D$])

    // Rechts: uitgezonden en ontvangen puls + zoom op tijdsverschil Delta t
    let dx = 5.6
    line((dx + 0.1, 2.95), (dx + 6.4, 2.95), stroke: 0.7pt + slate)
    // Transmitted pulse
    for (i, x0) in (0.5, 0.75, 1.0, 1.25).enumerate() {
      bezier((dx + x0, 2.95), (dx + x0 + 0.125, 2.95), (dx + x0 + 0.06, 3.35), (dx + x0 + 0.06, 3.35), stroke: 0.9pt + schoolBlue)
      bezier((dx + x0 + 0.125, 2.95), (dx + x0 + 0.25, 2.95), (dx + x0 + 0.19, 2.55), (dx + x0 + 0.19, 2.55), stroke: 0.9pt + schoolBlue)
    }
    content((dx + 1.05, 2.35), text(size: 7.5pt)[uitgezonden puls])

    // Received pulse cirkel
    circle((dx + 4.45, 2.95), radius: 0.55, fill: white, stroke: 0.7pt + slate)
    for x0 in (4.05, 4.3, 4.55) {
      bezier((dx + x0, 2.95), (dx + x0 + 0.125, 2.95), (dx + x0 + 0.06, 3.15), (dx + x0 + 0.06, 3.15), stroke: 0.8pt + slate)
      bezier((dx + x0 + 0.125, 2.95), (dx + x0 + 0.25, 2.95), (dx + x0 + 0.19, 2.75), (dx + x0 + 0.19, 2.75), stroke: 0.8pt + slate)
    }
    content((dx + 4.45, 3.8), text(size: 7.5pt)[ontvangen puls])

    // Looptijd T
    line((dx + 0.5, 2.95), (dx + 0.5, 4.15), stroke: 0.5pt + slate)
    line((dx + 4.05, 2.95), (dx + 4.05, 4.15), stroke: 0.5pt + slate)
    fig-pijl-lijn((dx + 0.5, 4.05), (dx + 4.05, 4.05), dubbel: true)
    content((dx + 2.28, 4.3), text(size: 8pt)[$T$])

    // Zoom-cirkel onderaan
    line((dx + 4.3, 2.42), (dx + 3.85, 1.9), stroke: 0.6pt + slate)
    circle((dx + 3.25, 1.05), radius: 1.05, fill: schoolBlue.lighten(96%), stroke: 0.8pt + slate)
    for (shift, kl, dsh) in ((-0.16, schoolBlue, "solid"), (0.0, slate, "solid"), (0.16, schoolOrange, "dashed")) {
      for k in range(3) {
        let x0 = dx + 2.55 + k * 0.46 + shift
        bezier((x0, 1.05), (x0 + 0.23, 1.05), (x0 + 0.11, 1.65), (x0 + 0.12, 1.65), stroke: (paint: kl, thickness: 0.85pt, dash: dsh))
        bezier((x0 + 0.23, 1.05), (x0 + 0.46, 1.05), (x0 + 0.34, 0.45), (x0 + 0.35, 0.45), stroke: (paint: kl, thickness: 0.85pt, dash: dsh))
      }
    }
    line((dx + 3.25 - 0.16, 0.4), (dx + 3.25 - 0.16, 0.12), stroke: 0.6pt + slate)
    line((dx + 3.25 + 0.16, 0.4), (dx + 3.25 + 0.16, 0.12), stroke: 0.6pt + slate)
    fig-pijl-lijn((dx + 2.6, 0.22), (dx + 3.09, 0.22), dubbel: false)
    fig-pijl-lijn((dx + 3.9, 0.22), (dx + 3.41, 0.22), dubbel: false)
    content((dx + 3.25, -0.2), text(size: 7.5pt)[$Delta T$])

    content((dx + 1.15, 1.3), text(size: 7.5pt, fill: schoolBlue)[stroomafwaarts])
    content((dx + 5.35, 1.3), text(size: 7.5pt, fill: schoolOrange)[stroomopwaarts])
    content((dx + 5.2, 0.72), text(size: 7.5pt, fill: slate)[nuldebiet])
  }),
  caption: [Transit-time debietmeter: A en B, en de uitgezonden en ontvangen puls (slide 13)],
  label: <fig:L14-transit-time>,
)

#frm(
  "Looptijd van een geluidspuls",
  $T = D / (c plus.minus v cos theta)$,
  [Het plusteken geldt stroomafwaarts, het minteken stroomopwaarts.],
)

met:
- $T$ --- looptijd tussen zender en ontvanger [s]
- $D$ --- afstand tussen de twee transducers [m]
- $c$ --- geluidssnelheid in het medium [m/s]
- $v$ --- stroomsnelheid [m/s]
- $theta$ --- hoek tussen het geluidspad en de stroming [rad]

De looptijd stroomopwaarts is $T_(arrow.t)$ en stroomafwaarts $T_(arrow.b)$. Het looptijdverschil is

$ Delta T = T_(arrow.t) - T_(arrow.b) = D / (c - v cos theta) - D / (c + v cos theta) $

Zet beide breuken op dezelfde noemer:

$ Delta T = (D (c + v cos theta) - D (c - v cos theta)) / (c^2 - v^2 cos^2 theta) = (2 D v cos theta) / (c^2 - v^2 cos^2 theta) $

De stroomsnelheid is veel kleiner dan de geluidssnelheid, dus je mag $v^2 cos^2 theta$ in de noemer verwaarlozen:

$ Delta T approx (2 D v cos theta) / c^2 quad arrow.double quad v = (c^2 Delta T) / (2 D cos theta) $

Je meet dus $Delta T$ en rekent daaruit $v$ uit.

Ook andere factoren dan $v$ beïnvloeden de meting. De geluidssnelheid $c$ hangt af van temperatuur $T$, druk $P$ en samenstelling. Omdat $c$ in het kwadraat in de formule staat, is dit de grootste foutbron. Het *stromingsprofiel* (laminair of turbulent) verandert de gemiddelde snelheid langs het pad, en *bellen of vaste deeltjes* verstrooien de bundel.

Typisch is de fout $1.0 %$ van de uitlezing voor $3$ tot $40 "m/s"$ en $2.0 %$ voor $0.3$ tot $3 "m/s"$, bij een getal van Reynolds van minstens $10 thin 000$.

== Elektromagnetische debietmeters <sec:em-debiet>

Een elektromagnetische debietmeter meet de snelheid $v$ van een geleidende vloeistof met de wet van Faraday. Een geleider die door een magneetveld $B$ beweegt, wekt een spanning $e$ op. De vloeistof zelf is hier die geleider. Staan veld, beweging en geleider loodrecht op elkaar, dan geldt:

#frm(
  "Geïnduceerde spanning",
  $e = B l v$,
  [De spanning is recht evenredig met de snelheid, dus de meter is lineair.],
)

met:
- $e$ --- opgewekte spanning [V]
- $B$ --- magnetische inductie [T], met $1 "T" = 1 "Wb/m"^2 = 1 "V s/m"^2$
- $l$ --- lengte van de geleider [m], hier de binnendiameter van de buis
- $v$ --- snelheid van de geleider [m/s], hier de gemiddelde stroomsnelheid

Magneetspoelen met een gelamelleerde core, buiten de buis, maken het veld $B$ loodrecht op de stroming. Twee elektroden zitten tegenover elkaar in de buiswand, dwars op het veld en op de stroming. De buis is van plastic of heeft een isolerende voering, omdat een geleidende wand de spanning zou kortsluiten. De vloeistof is geaard, waardoor de ene elektrode $+e \/ 2$ ziet en de andere $-e \/ 2$. In het vervangschema is de meter een bron $e = B D_p v$ met $D_p$ de diameter van de buis, en de vloeistofweerstand zit voor de helft in elke aansluiting.

De spanning geeft ook het debiet. Voor een ronde buis met diameter $l$ geldt:

$ Q = (pi l^2) / 4 v quad "en" quad v = e / (B l) quad arrow.double quad Q = (pi l e) / (4 B) $

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L14-em-principe.png", width: 100%),
    caption: [Geleider in een magneetveld, sensoren $S_1$ en $S_2$ in de buis (slide 17)],
    label: <fig:L14-em-principe>,
  ),
  figure(
    image("assets/L14-em-opbouw.png", width: 100%),
    caption: [Metalen of plastic buis met elektroden en vervangschema, opbouw met magneetspoel en flens (slide 18)],
    label: <fig:L14-em-opbouw>,
  ),
)

=== Geleidbaarheid van de vloeistof <sec:em-geleiding>

De vloeistof moet geleiden, anders komt de opgewekte spanning $e$ niet tot aan de versterker. De vloeistof tussen de elektroden is de bronweerstand van de meter. De ingangsweerstand van de versterker moet daarom veel groter zijn. De vloeistofweerstand is

#frm(
  "Weerstand van de vloeistof",
  $R_("fluid") = 1 / (sigma_("fluid") d)$,
  [Een lagere geleidbaarheid geeft een hogere bronweerstand.],
)

met:
- $R_("fluid")$ --- weerstand van de vloeistof [$Omega$]
- $sigma_("fluid")$ --- specifieke geleidbaarheid van de vloeistof [S/m]
- $d$ --- diameter van de elektrode [m]

Voor kraanwater ($sigma = 200 thin mu"S/cm" = 0.02 "S/m"$) en een elektrode van $0.64 "cm"$ geeft dat:

$ R_("fluid") = 1 / (sigma_("fluid") d) = 1 / (0.02 dot 0.0064) approx 7800 thin Omega $

De minimale geleidbaarheid is $5 thin mu"S/cm"$. Benzine en alcohol halen maar ongeveer $10^(-8) thin mu"S/cm"$. Bij $d = 5 "cm"$ ligt de weerstand dan ver boven $1 "G"Omega$, waardoor je ze niet kunt meten. De signalen zijn ook klein, want een buis van $6 "cm"$ bij $400 "l/min"$ geeft ongeveer $3 "mV"$.

=== Magnetisch veld: de evolutie <sec:em-veld>

Een constant DC-veld duwt de ionen altijd naar dezelfde elektrode, waardoor de elektroden *polariseren*. Een sinusvormig AC-veld van $50 "Hz"$ vermijdt polarisatie en laat AC-versterking toe. Dat sterke wisselende veld veroorzaakt wel veel storing in de meetketen. Een blokgolfveld geeft op zijn beurt veel storing tijdens het schakelen.

De oplossing is een *trapeziumvormig* veld. De flanken zijn minder steil, dus $d B \/ d t$ is kleiner en de storing ook. De meting gebeurt op het vlakke deel.

#figure(
  image("assets/L14-trapezium.png", width: 9cm),
  caption: [Trapeziumvormig magneetveld: meting op het vlakke deel (slide 23)],
  label: <fig:L14-trapezium>,
)

=== Eigenschappen <sec:em-eigenschappen>

Er steekt niets in de leiding, dus de meter geeft geen pressure loss en kan niet verstoppen. Daarom is hij ook geschikt voor bloedstroom. Keert de stroming om, dan keert het teken van $e$ mee om.

#table(
  columns: (1fr, 1fr),
  align: (left, left),
  table.header([*Voordelen*], [*Nadelen*]),
  [lineair verband tussen debiet en spanning], [duur],
  [nauwkeurig], [complexe elektronica],
  [groot lineair bereik (100:1)], [],
  [meet in twee richtingen], [],
  [geen pressure loss], [],
  [geen verstopping of obstructie], [],
)

Een typisch toestel meet $0.02$ tot $20 thin 000 "l/min"$, met een nauwkeurigheid van $0.5 %$ van de uitlezing voor $0.3$ tot $12 "m/s"$.

#examenvraag("2016 (januari) vraag 9", [Een elektromagnetische debietmeter ...],
  opties: (
    [is niet bidirectioneel],
    [vereist een isolerende vloeistof (mazout)],
    [geeft geen pressure loss],
    [kan enkel met AC werken],
  ),
  juist: "C",
)[Er steekt niets in de leiding, dus er is geen pressure loss.
  - *A* is fout, $e = B l v$ keert van teken met $v$, dus de meter meet in twee richtingen.
  - *B* is fout, de vloeistof moet net *geleiden* (zie @sec:em-geleiding). Water, zuren en pulp werken, maar olie, benzine en gedestilleerd water niet.
  - *D* is fout, de basisversie werkt met een DC-veld, AC is een verbetering tegen polarisatie.]

De andere examenvragen over debietmeters, waaronder de open vraag met de afleiding van de ultrasone meter, staan in @ch:examenvragen.

== Kalibratie van debietmeters <sec:debiet-kalibratie>

Een debietmeter kan op drie manieren gekalibreerd zijn. Elk type stelt andere eisen (algemene kalibratie: @sec:kalibratie).

#table(
  columns: (2fr, auto, auto, auto),
  align: (left, center, center, center),
  table.header([*Eis*], [*Geaccrediteerd*], [*Traceerbaar*], [*Fabrikant*]),
  [Herleidbaar naar nationale standaarden], [ja], [ja], [niet vereist],
  [Competentie van het personeel gedocumenteerd], [ja], [niet vereist], [niet vereist],
  [Testprocedure gedocumenteerd], [ja], [niet vereist], [niet vereist],
  [Onzekerheden gedocumenteerd], [ja], [niet vereist], [niet vereist],
  [Informatie op het certificaat voldoet aan specifieke eisen], [ja], [niet vereist], [niet vereist],
  [Laboratorium voldoet aan ISO/IEC 17025 (aangetoond door beoordeling)], [ja], [niet vereist], [niet vereist],
)
