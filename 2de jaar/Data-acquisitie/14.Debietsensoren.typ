#import "../../school-template.typ": *

// BRON: Slides/14.flow.pdf | examenvragen 2015, 2016, 2017 | oefenvragen E17, E18

= Debietsensoren <ch:debiet>

Een debietsensor meet hoeveel vloeistof of gas per seconde door een leiding stroomt. Die meting heb je nodig om processen te doseren, te regelen en te bewaken. Het volumedebiet $Q$ hangt af van de doorsnede van de leiding $A$ en van de gemiddelde stroomsnelheid van het medium $v$:

$ Q = A v $

met:
- $Q$ --- volumedebiet [m#super[3]/s]
- $A$ --- doorsnede van de leiding [m#super[2]]
- $v$ --- gemiddelde stroomsnelheid [m/s]

Omdat de doorsnede $A$ vastligt, volstaat het om de stroomsnelheid $v$ te meten of een grootheid die ervan afhangt. Thermische anemometers en differentiële drukmeters grijpen daarbij in de stroming in. Ultrasone en elektromagnetische debietmeters meten zonder vernauwing.

== Thermische anemometers <sec:anemometer>

De eerste aanpak meet de stroomsnelheid $v$ via de afkoeling van een verwarmde draad.

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *hot-wire anemometer* meet de stroomsnelheid $v$ met een heel dunne verhitte wolfraamdraad (draadweerstand $R_w approx 1 thin Omega$) dwars op de stroming. Die draad vormt één arm van een brug van Wheatstone (@fig:L14-hotwire). 

    De stroming koelt de draad af, waardoor de draadweerstand $R_w$ daalt en de brug uit evenwicht raakt. Een galvanometer in de brug toont dat onevenwicht. Met de regelweerstand in de voeding verhoog je dan de stroom $I$ tot de brug weer in evenwicht is. De draad heeft dan opnieuw zijn oude temperatuur, en de nodige stroom $I$ is de maat voor $v$. 

    Het verband tussen $I$ en $v$ is niet lineair, maar $I^2$ in functie van $sqrt(v)$ is een rechte. Ook een kouder medium koelt de draad af. Daarom compenseert een *tweede draad* de temperatuur van het medium. De meter werkt ook bij *lage debieten*.
  ],
  figure(
    image("assets/L14-hotwire.png", width: 95%),
    caption: [Hot-wire anemometer: draad, brug en $I^2$ vs. $sqrt(v)$],
    label: <fig:L14-hotwire>,
  ),
)

== Differentiële druksensor als debietmeter <sec:dp-debiet>

In industriële leidingen is een dunne gloeidraad vaak te kwetsbaar. Een stevigere aanpak is de *obstruction meter* (variable-pressure-drop meter), die de leiding plaatselijk vernauwt. Door die vernauwing stijgt de snelheid $v$ en daalt de statische druk $P$. Het drukverschil $Delta p = P_1 - P_2$ is dan een maat voor het debiet $Q$.

=== Orifice plate (sharp-edge orifice) <sec:orifice>

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *orifice plate* is een plaat met een scherpe opening (@fig:L14-orifice). Tussen punt 1 en 2 ontstaat door de vernauwing het gemeten *drukverschil* (pressure drop). Verder stroomafwaarts vertraagt de stroming weer, maar achter de scherpe rand ontstaan wervels en turbulentie die energie dissiperen. Daardoor herstelt de druk maar deels en blijft er een *blijvend drukverlies* (permanent pressure loss) over.

    Uit massabehoud ($A_(1 f) v_1 = A_(2 f) v_2$) en Bernoulli ($P_1 - P_2 = 1/2 rho (v_2^2 - v_1^2)$) volgt het theoretische debiet $Q_t$ met de stromingsdoorsneden $A_(1 f)$ en $A_(2 f)$:
    $ Q_t = A_(2 f) / sqrt(1 - (A_(2 f) / A_(1 f))^2) sqrt((2 (P_1 - P_2)) / rho) $
  ],
  figure(
    image("assets/L14-orifice.png", width: 95%),
    caption: [Orifice plate: drukverloop en blijvend drukverlies (permanent pressure loss)],
    label: <fig:L14-orifice>,
  ),
)

=== Vena contracta <sec:vena-contracta>

In de praktijk valt de kleinste stromingsdoorsnede $A_(2 f)$ niet samen met de opening $A_2$ van de plaat. Voorbij de opening vernauwt de straal nog even verder. Het smalste punt, de *vena contracta* (minimum flow area), ligt dus een stukje *na* de plaat.

De oorzaak is de traagheid van het medium. Vóór de plaat moet het medium dat langs de wand stroomt naar de as toe bewegen om door de opening te raken. Aan de scherpe rand heeft het daardoor nog een snelheid dwars op de buisas. Die snelheid kan niet plots nul worden, want daarvoor is een oneindig groot drukverschil nodig. De straal knijpt daarom verder samen tot de stroomlijnen evenwijdig lopen. Daar is de snelheid het grootst en de statische druk het kleinst. Pas daarna waaiert de straal weer uit tot de volle buis.

De doorsnede $A_"vc"$ van de straal is dus kleiner dan de opening $A_2$:

$ A_"vc" = C_c A_2 $

met:
- $A_"vc"$ --- doorsnede van de straal in de vena contracta [m#super[2]]
- $C_c$ --- contractiecoëfficiënt [-], voor een scherpe rand ongeveer $0.6$ tot $0.65$
- $A_2$ --- doorsnede van de opening [m#super[2]]

De stromingsdoorsneden $A_(1 f)$ en $A_(2 f)$ ken je in de praktijk niet. Daarom vul je de geometrische doorsneden $A_1$ (buis) en $A_2$ (opening) in. Het verschil vang je op met de *discharge coefficient* $C_d = Q_a \/ Q_t$, de verhouding tussen werkelijk debiet $Q_a$ en theoretisch debiet $Q_t$. Bij een orifice plate is $C_d$ vooral zo laag door de contractie en maar weinig door wrijving.

#frm(
  "Werkelijk debiet (obstruction meter)",
  $Q_a = (C_d A_2) / sqrt(1 - (A_2 / A_1)^2) sqrt((2 (P_1 - P_2)) / rho)$,
  [Het debiet is evenredig met $sqrt(Delta p)$ (niet lineair); de factor $sqrt(1 - (A_2 \/ A_1)^2)$ rekent de aanloopsnelheid $v_1 > 0$ in de brede buis mee.],
)

met:
- $Q_a$, $Q_t$ --- werkelijk en theoretisch debiet [m#super[3]/s]
- $A_1$, $A_2$ --- doorsnede van leiding en opening [m#super[2]]
- $rho$ --- massadichtheid van het medium [kg/m#super[3]]
- $P_1$, $P_2$ --- statische drukken op de twee meetpunten [Pa]
- $C_d$ --- discharge coefficient [-]

De drukmeetpunten (*taps*) kunnen op drie plaatsen zitten (@fig:L14-taps). *Flange taps* zitten vlak voor en na de plaat en komen het meest voor. *Vena-contracta taps* zitten op een buisdiameter $D$ vóór de plaat en $0.4 D$ tot $0.8 D$ erna, op de smalste doorsnede. Ze geven daardoor het grootste $Delta p$ en zijn iets nauwkeuriger. *Pipe taps* zitten ver van de plaat en meten het kleinere *blijvende drukverlies* (permanent pressure loss). Door de kleinere $Delta p$ is de samendrukbaarheidscorrectie bij gasmetingen kleiner.

#figure(
  image("assets/L14-taps.png", width: 88%),
  caption: [Flange taps, vena-contracta taps en pipe taps],
  label: <fig:L14-taps>,
)

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    De discharge coefficient $C_d$ is niet altijd constant (@fig:L14-cd). Het Reynoldsgetal $N_R$ is de verhouding tussen de traagheidskrachten en de viskeuze krachten in de stroming. De diameterverhouding $beta$ is de diameter van de opening gedeeld door die van de buis. Bij een laag debiet is $N_R$ klein en hangt $C_d$ sterk af van $N_R$ en $beta$. Pas in het turbulente gebied boven $N_R approx 10^4$ is $C_d$ vrijwel constant, rond $0.63$.
  ],
  figure(
    image("assets/L14-cd.png", width: 95%),
    caption: [$C_d$ in functie van het getal van Reynolds $N_R$],
    label: <fig:L14-cd>,
  ),
)

#examenbox[Valkuil: door $Q prop sqrt(Delta p)$ geeft half debiet slechts een kwart van het drukverschil ($Delta p prop Q^2$). Oefenvraag: zie @sec:ex-mc-debiet.]

=== Flow nozzle, venturi en Dall-buis <sec:venturi>

De scherpe rand van een orifice plate veroorzaakt veel turbulentie en een groot blijvend drukverlies. Een flow nozzle, een venturi en een Dall-buis vernauwen de leiding geleidelijker (@fig:L14-nozzle-venturi-dall) en volgen dezelfde debietformule. Door die vloeiende inloop volgt de stroming de wand zonder scherpe *vena contracta*, zodat de werkelijke stromingsdoorsnede bijna samenvalt met de geometrische doorsnede. De *discharge coefficient* $C_d$ stijgt daardoor tot $0.94$ à $0.99$ bij de flow nozzle en de venturi. De Dall-buis houdt een lagere $C_d$.

Een uitlopende herstelconus zorgt bij de venturi en de Dall-buis voor rustig drukherstel met weinig turbulentie. Het blijvend drukverlies daalt daardoor sterk. De flow nozzle heeft geen herstelconus en houdt dus een drukverlies zoals bij een orifice plate.

#figure(
  image("assets/L14-nozzle-venturi-dall.png", width: 9.5cm),
  caption: [Flow nozzle, venturi en Dall flow tube],
  label: <fig:L14-nozzle-venturi-dall>,
)

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  align: (left, left, left, left),
  table.header([*Eigenschap*], [*Flow nozzle*], [*Venturi*], [*Dall-buis*]),
  [$C_d$], [$0.94$ tot $0.99$], [$0.94$ tot $0.99$], [$0.68$ tot $0.7$, breed constant],
  [Drukverlies (pressure loss)], [zoals orifice plate], [klein ($10$ tot $15 %$), los van $beta$], [kleinste ($< 10 \%$)],
  [Verstopping / nauwkeurigheid], [weinig verstopping, goede nauwkeurigheid], [best tegen verstopping, hoogste nauwkeurigheid], [weinig verstopping, goede nauwkeurigheid],
  [Lange termijn (na erosie)], [beter dan orifice], [beter dan orifice], [beter dan orifice],
)

=== Laminar flow element <sec:laminar>

Bij alle bovenstaande vernauwingen is het debiet evenredig met $sqrt(Delta p)$ en dus niet lineair. Wil je toch een lineair verband tussen drukverschil $Delta P$ en debiet $Q$, dan moet je de stroming laminair houden.

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *laminar flow element* stuurt het medium door een honingraat van heel smalle kanalen tussen twee *flow straighteners* (@fig:L14-laminair). Daardoor blijft de stroming laminair en groeit het drukverschil $Delta P$ *lineair* met het debiet $Q$.
  ],
  figure(
    image("assets/L14-laminair.png", width: 95%),
    caption: [Laminar flow element met honingraat en flow straighteners],
    label: <fig:L14-laminair>,
  ),
)

#frm(
  "Laminair debiet",
  $Q = (pi D^4) / (128 mu L) Delta P$,
  [$Q$ is hier lineair in $Delta P$, in tegenstelling tot de orifice plate en de venturi.],
)

met:
- $Q$, $Delta P$ --- volumedebiet [m#super[3]/s] en drukverschil [Pa]
- $D$, $L$ --- binnendiameter en meetlengte van de buis [m]
- $mu$ --- viscositeit van het medium [N s/m#super[2]]

== Ultrasone debietmeters <sec:ultrasoon-debiet>

Elke obstruction meter en elk laminar flow element veroorzaakt nog steeds drukverlies in de leiding. Een ultrasone debietmeter vermijdt dat door de stroomsnelheid $v$ te meten met geluidsgolven.

Een transit-time debietmeter bepaalt de stroomsnelheid $v$ uit het verschil in looptijd $Delta T$ van een geluidspuls stroomafwaarts en stroomopwaarts. Deze meter gebruikt dus *geen Doppler-effect*.

Twee transducers A en B zitten schuin tegenover elkaar op de leiding (@fig:L14-transit-time). Het geluidspad tussen A en B heeft lengte $D$ en maakt een hoek $theta$ met de stroming. Langs dat pad levert de stroming een snelheidscomponent $v cos theta$, die stroomafwaarts bij geluidssnelheid $c$ optelt en stroomopwaarts ervan aftrekt. Zonder stroming zijn beide looptijden gelijk. Bij een *clamp-on* uitvoering klem je de transducers aan de buitenkant op de leiding, zodat er niets in de stroming steekt. De puls kaatst dan via een reflector van de ene transducer naar de andere.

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
  caption: [Transit-time debietmeter: A en B, en de uitgezonden en ontvangen puls],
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

Ook andere factoren dan $v$ beïnvloeden de meting. De geluidssnelheid $c$ hangt af van temperatuur $T$, druk $P$ en samenstelling. Omdat $c$ in het kwadraat in de formule staat, is een verandering van $c$ de grootste foutbron. Het *stromingsprofiel* (laminair of turbulent) verandert de gemiddelde snelheid langs het pad, en *bellen of vaste deeltjes* verstrooien de bundel.

== Elektromagnetische debietmeters <sec:em-debiet>

Een tweede techniek zonder drukverlies werkt magnetisch in plaats van akoestisch, maar vraagt wel een geleidende vloeistof.

Een *elektromagnetische debietmeter* meet de stroomsnelheid $v$ van een *geleidende* vloeistof met de wet van Faraday. Spoelen wekken een magneetveld $B$ op dwars door de buis. Twee *elektroden* (kleine metalen contacten) steken tegenover elkaar door de isolerende buiswand en raken de vloeistof. Die elektroden staan dwars op zowel de stroming als het magneetveld (@fig:L14-em-doorsnede).

#figure(
  fig-canvas(length: 0.88cm, {
    import cetz.draw: *
    // magneetpolen
    rect((-1.7, 2.75), (1.7, 3.55), fill: schoolOrange.lighten(80%), stroke: 0.8pt + slate)
    content((0, 3.15))[*spoel (N)*]
    rect((-1.7, -3.55), (1.7, -2.75), fill: schoolBlue.lighten(80%), stroke: 0.8pt + slate)
    content((0, -3.15))[*spoel (Z)*]
    // buis met isolerende voering en vloeistof
    circle((0, 0), radius: 2.45, fill: schoolGray.lighten(45%), stroke: 0.9pt + slate)
    circle((0, 0), radius: 2.1, fill: schoolBlue.lighten(90%), stroke: 0.9pt + slate)
    // magneetveld
    for x in (-1.1, 0, 1.1) {
      line((x, 1.65), (x, 0.65), mark: (end: ">", fill: schoolOrange), stroke: 1.1pt + schoolOrange)
      line((x, -0.65), (x, -1.65), mark: (end: ">", fill: schoolOrange), stroke: 1.1pt + schoolOrange)
    }
    content((0.35, 1.2), text(fill: schoolOrange)[$B$])
    // stroming uit het blad
    circle((0, 0), radius: 0.26, fill: white, stroke: 0.9pt + deepblue)
    circle((0, 0), radius: 0.07, fill: deepblue, stroke: none)
    content((0, -0.48))[$v$ (naar je toe)]
    // elektroden
    rect((-2.55, -0.35), (-1.95, 0.35), fill: deepblue, stroke: 0.8pt + slate)
    rect((1.95, -0.35), (2.55, 0.35), fill: deepblue, stroke: 0.8pt + slate)
    content((-1.45, 0))[*$minus$*]
    content((1.45, 0))[*$plus$*]
    // meting
    line((-2.55, 0), (-3.4, 0), (-3.4, -4.3), (-0.45, -4.3), stroke: 0.9pt + slate)
    line((2.55, 0), (3.4, 0), (3.4, -4.3), (0.45, -4.3), stroke: 0.9pt + slate)
    circle((0, -4.3), radius: 0.45, fill: white, stroke: 0.9pt + slate)
    content((0, -4.3))[$e$]
    // labels
    line((-2.4, 0.4), (-3.1, 1.5), stroke: 0.5pt + slate)
    content((-3.2, 1.75))[*elektrode*]
    line((2.4, 0.4), (3.1, 1.5), stroke: 0.5pt + slate)
    content((3.2, 1.75))[*elektrode*]
    line((1.62, -1.62), (2.9, -2.2), stroke: 0.5pt + slate)
    content((3.0, -2.25), anchor: "west")[isolerende \ voering]
  }),
  caption: [Doorsnede van de buis, gezien tegen de stroming in],
  label: <fig:L14-em-doorsnede>,
)

De spanning ontstaat in vier stappen:

+ De vloeistof bevat ionen, dus vrije ladingen die met snelheid $v$ meebewegen.
+ Het veld $B$ oefent op die bewegende ladingen een kracht uit, dwars op $v$ en $B$.
+ Positieve ionen worden naar de ene elektrode geduwd en negatieve naar de andere.
+ Door die scheiding van lading staat er tussen de elektroden een spanning $e$.

#frm(
  "Geïnduceerde spanning",
  $e = B l v$,
  [Lineair met de snelheid $v$, dus ook lineair met het debiet $Q = (pi l e) / (4 B)$.],
)

met:
- $e$ --- opgewekte spanning [V]
- $B$ --- magnetische inductie [T] ($1 "T" = 1 "Wb/m"^2 = 1 "V s/m"^2$)
- $l$ --- afstand tussen de elektroden, gelijk aan de binnendiameter van de buis [m]
- $v$ --- gemiddelde stroomsnelheid [m/s]

De meetbuiswand moet isoleren, anders sluit een metalen buis de elektroden kort en valt $e$ weg. De aansluitende metalen buisstukken aan beide kanten van de isolerende meetbuis zijn met de ground verbonden. Daardoor ligt het midden van de vloeistof op groundpotentiaal en levert elke elektrode de helft van de spanning (@fig:L14-em-schema). Voor de versterker gedraagt de meter zich daardoor als een spanningsbron $e$ in serie met de weerstand van de vloeistof $R_"fluid"$.

#figure(
  fig-canvas(length: 0.88cm, {
    import cetz.draw: *
    let weerstand(x, y) = {
      rect((x - 0.6, y - 0.22), (x + 0.6, y + 0.22), fill: white, stroke: 0.9pt + slate)
      content((x, y + 0.65))[$R_"fluid" \/ 2$]
    }
    let bron(x, y) = {
      circle((x, y), radius: 0.38, fill: white, stroke: 0.9pt + slate)
      content((x, y))[$tilde$]
      content((x, y + 0.7))[$e \/ 2$]
    }
    rect((-4.3, -0.75), (4.3, 1.25), stroke: (paint: schoolBlue, dash: "dashed"))
    content((0, 1.55), text(fill: schoolBlue)[meetbuis met vloeistof])
    line((-5.2, 0), (5.2, 0), stroke: 0.9pt + slate)
    weerstand(-3.1, 0)
    bron(-1.3, 0)
    bron(1.3, 0)
    weerstand(3.1, 0)
    // aarde in het midden
    circle((0, 0), radius: 0.07, fill: slate, stroke: none)
    line((0, 0), (0, -1.2), stroke: 0.9pt + slate)
    for (i, w) in (0.35, 0.23, 0.11).enumerate() {
      line((-w, -1.2 - i * 0.13), (w, -1.2 - i * 0.13), stroke: 0.9pt + slate)
    }
    // versterker
    line((-5.2, 0), (-5.2, -2.4), (-1.2, -2.4), stroke: 0.9pt + slate)
    line((5.2, 0), (5.2, -2.4), (1.2, -2.4), stroke: 0.9pt + slate)
    rect((-1.2, -2.85), (1.2, -1.95), fill: schoolBlue.lighten(90%), stroke: 0.9pt + slate)
    content((0, -2.4))[versterker $R_"in"$]
    for x in (-4.65, 4.65) { circle((x, 0), radius: 0.1, fill: deepblue, stroke: none) }
    content((-4.8, 0.35))[$f$]
    content((4.8, 0.35))[$g$]
  }),
  caption: [Vervangschema van de meter met versterker ($f$ en $g$ zijn de elektrodeaansluitingen)],
  label: <fig:L14-em-schema>,
)

De versterker en $R_"fluid"$ vormen een spanningsdeler:

$ U_"in" = e R_"in" / (R_"in" + R_"fluid") $

met:
- $U_"in"$ --- spanning aan de versterkeringang [V]
- $R_"in"$ --- ingangsweerstand van de versterker [$Omega$]

De stroming verandert alleen $e$, niet $R_"fluid"$. Die weerstand hangt af van de soort vloeistof en de grootte van de elektroden.

=== Geleidbaarheid van de vloeistof <sec:em-geleiding>

De vloeistof tussen de elektroden vormt de bronweerstand $R_"fluid"$ van de meter. De ingangsweerstand $R_"in"$ van de versterker moet veel groter zijn dan $R_"fluid"$, anders gaat het kleine signaal (enkele mV) grotendeels verloren over die weerstand.

#frm(
  "Weerstand van de vloeistof",
  $R_("fluid") = 1 / (sigma_("fluid") d)$,
  [Grotere elektrode $d$ = groter contactoppervlak = lagere weerstand. Minimale geleidbaarheid is $5 thin mu"S/cm"$; isolerende vloeistoffen zoals olie, benzine of mazout werken niet.],
)

met:
- $R_("fluid")$, $sigma_("fluid")$ --- vloeistofweerstand [$Omega$] en specifieke geleidbaarheid [S/m]
- $d$ --- diameter van de elektrode [m]

Voor kraanwater ($sigma = 200 thin mu"S/cm" = 0.02 "S/m"$) en $d = 0.64 "cm"$ is $R_"fluid" = 1 / (0.02 dot 0.0064) approx 7800 thin Omega$. Bij benzine of alcohol ($10^(-8) thin mu"S/cm"$) loopt $R_"fluid"$ ver boven $1 "G"Omega$ op.

=== Magnetisch veld: de evolutie <sec:em-veld>

Een constant *DC-veld* polariseert de elektroden. De ionen hopen zich dan op aan de elektroden en geven een eigen spanning die het meetsignaal verstoort. Een wisselend veld voorkomt die polarisatie, maar brengt een nieuw probleem mee. Volgens de inductiewet van Faraday wekt elke verandering van het magneetveld #box[($upright(d) B \/ upright(d) t != 0$)] zelf een stoorspanning op in de elektrodelus.

Een *50 Hz-sinusveld* verandert voortdurend en stoort dus de hele tijd. Een *blokgolfveld* geeft door zijn steile flanken grote schakelpieken.

De oplossing is een *trapeziumvormig veld* (@fig:L14-trapezium). De zachtere flanken beperken $upright(d) B \/ upright(d) t$ en dus de inschakelstoring. Je meet op het vlakke plateau, waar $upright(d) B \/ upright(d) t = 0$.

#figure(
  image("assets/L14-trapezium.png", width: 65%),
  caption: [Trapeziumvormig magneetveld: meting op het vlakke deel],
  label: <fig:L14-trapezium>,
)

=== Eigenschappen <sec:em-eigenschappen>

#table(
  columns: (1.4fr, 1fr),
  align: (left, left),
  table.header([*Voordelen*], [*Nadelen*]),
  [lineair over een groot bereik (100:1) en nauwkeurig \ bidirectioneel ($e$ keert om met $v$) \ *geen drukverlies* (pressure loss) en geen verstopping (zelfs geschikt voor bloedstroom)],
  [duur en complexe elektronica \ vereist een geleidende vloeistof ($>= 5 thin mu"S/cm"$)],
)

#examenbox[Valkuil: een elektromagnetische debietmeter geeft geen drukverlies, meet bidirectioneel en vereist een *geleidende* vloeistof. Oefenvraag: zie @sec:ex-mc-debiet.]

== Vergelijking van debietmeters <sec:debiet-vergelijking>

#table(
  columns: (auto, auto, auto, 1fr),
  align: (left, center, left, left),
  table.header([*Type*], [*Lineair?*], [*Drukverlies (pressure loss)*], [*Beperking / opmerking*]),
  [Hot-wire anemometer], [nee ($I^2 prop sqrt(v)$)], [zeer klein], [kwetsbare draad, ook bij lage debieten],
  [Orifice plate], [nee ($Q prop sqrt(Delta p)$)], [groot (permanent)], [goedkoop, klein bereik (1:3 à 1:4)],
  [Venturi / Dall-buis], [nee ($Q prop sqrt(Delta p)$)], [klein ($< 15 \%$)], [bestand tegen verstopping, duurder],
  [Laminar flow element], [ja ($Q prop Delta p$)], [laag], [vereist laminaire stroming (honingraat)],
  [Ultrasoon (transit-time)], [ja], [geen (clamp-on)], [afhankelijk van $c(T, P)$, profiel en bellen],
  [Elektromagnetisch], [ja ($e = B l v$)], [geen], [enkel geleidende vloeistoffen ($>= 5 thin mu"S/cm"$)],
)

== Kalibratie van debietmeters <sec:debiet-kalibratie>

Voor een debietmeter gelden dezelfde kalibratieprincipes als voor andere sensoren (@sec:kalibratie). Er zijn drie soorten kalibratie, die verschillen in wat verplicht is:

#table(
  columns: (1.6fr, 1fr, 1fr, 1fr),
  align: (left, center, center, center),
  table.header([*Vereiste*], [*Accredited*], [*Traceable*], [*Manufacturer's*]),
  [Herleidbaar tot nationale standaarden], [ja], [ja], [nee],
  [Bekwaamheid van het personeel gedocumenteerd], [ja], [nee], [nee],
  [Testprocedure gedocumenteerd], [ja], [nee], [nee],
  [Onzekerheden gedocumenteerd], [ja], [nee], [nee],
  [Certificaat voldoet aan specifieke eisen], [ja], [nee], [nee],
  [Labo voldoet aan ISO/IEC 17025, na beoordeling], [ja], [nee], [nee],
)

De andere examenvragen over debietmeters, waaronder de open vraag met de afleiding van de ultrasone meter, staan in @ch:examenvragen.
