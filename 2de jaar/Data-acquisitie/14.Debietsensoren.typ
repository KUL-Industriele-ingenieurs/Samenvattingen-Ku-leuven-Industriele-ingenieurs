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

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *hot-wire anemometer* meet stroomsnelheid $v$ met een heel dunne verhitte wolfraamdraad ($R_w approx 1 thin Omega$, dwars op de stroming). Afkoeling door de stroming doet de draadtemperatuur en dus de weerstand $R_w$ dalen, waardoor de weerstandsbrug uit evenwicht raakt. De regellus (of de grote regelweerstand $R_I >> R_1, R_2, R_3, R_w$ in de voedingstak waarmee je de stroom instelt) verhoogt de stroom $I$ door de draad om $R_w$ constant te houden. Het verband tussen $I$ en $v$ is niet lineair, maar $I^2$ in functie van $sqrt(v)$ is een rechte. Een *tweede draad* compenseert de temperatuur van het medium. De meter werkt ook bij *lage debieten*.
  ],
  figure(
    image("assets/L14-hotwire.png", width: 95%),
    caption: [Hot-wire anemometer: draad, brug en $I^2$ vs. $sqrt(v)$ (slide 2)],
    label: <fig:L14-hotwire>,
  ),
)

== Differentiële-druk debietmeters <sec:dp-debiet>

Een *obstruction meter* (variable-pressure-drop meter) vernauwt de leiding. Daardoor stijgt de snelheid $v$ en daalt de druk $P$, zodat het drukverschil $Delta p = P_1 - P_2$ een maat is voor het debiet $Q$.

=== Orifice plate (sharp-edge orifice) <sec:orifice>

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *orifice plate* is een plaat met een scherpe opening. Tussen punt 1 en 2 ontstaat door de vernauwing de gemeten *pressure drop*. Verder stroomafwaarts vertraagt de stroming weer, maar achter de scherpe rand ontstaan wervels en turbulentie die energie dissiperen. Daardoor herstelt de druk maar deels en blijft er een *permanent pressure loss* over.

    Uit massabehoud ($A_(1 f) v_1 = A_(2 f) v_2$) en Bernoulli ($P_1 - P_2 = 1/2 rho (v_2^2 - v_1^2)$) volgt het theoretische debiet $Q_t$ met de stromingsdoorsneden $A_(1 f)$ en $A_(2 f)$:
    $ Q_t = A_(2 f) / sqrt(1 - (A_(2 f) / A_(1 f))^2) sqrt((2 (P_1 - P_2)) / rho) $
  ],
  figure(
    image("assets/L14-orifice.png", width: 95%),
    caption: [Orifice plate: drukverloop en permanent pressure loss (slide 4)],
    label: <fig:L14-orifice>,
  ),
)

Omdat de straal na de scherpe rand nog verder vernauwt (*vena contracta*) en wrijving meespeelt, vervang je de stromingsdoorsneden door de geometrische doorsneden $A_1$ (buis) en $A_2$ (opening) en corrigeer je met de *discharge coëfficiënt* $C_d = Q_a \/ Q_t$.

#frm(
  "Werkelijk debiet (orifice / venturi)",
  $Q_a = (C_d A_2) / sqrt(1 - (A_2 / A_1)^2) sqrt((2 (P_1 - P_2)) / rho)$,
  [Het debiet is evenredig met $sqrt(Delta p)$ (niet lineair); de factor $sqrt(1 - (A_2 \/ A_1)^2)$ rekent de aanloopsnelheid $v_1 > 0$ in de brede buis mee.],
)

met:
- $Q_a$, $Q_t$ --- werkelijk en theoretisch debiet [m#super[3]/s]
- $A_1$, $A_2$ --- doorsnede van leiding en opening [m#super[2]]
- $rho$ --- massadichtheid van het medium [kg/m#super[3]]
- $P_1$, $P_2$ --- statische drukken op de twee meetpunten [Pa]
- $C_d$ --- discharge coëfficiënt [-] (boven $N_R approx 10^4$ vrijwel constant rond $0.63$)

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    De drukmeetpunten (*taps*) kunnen op drie plaatsen zitten. *Flange taps* komen het meest voor. *Vena-contracta taps* meten op de smalste doorsnede, geven het grootste $Delta p$ en zijn iets nauwkeuriger. *Pipe taps* meten het kleinere permanente drukverlies, wat de samendrukbaarheidscorrectie bij gassen verkleint.

    Zoals @fig:L14-cd toont, hangt de discharge coëfficiënt $C_d$ bij lagere debieten sterk af van het Reynoldsgetal $N_R$ en de diameterverhouding $beta$ (opening tegenover buis). Pas in het turbulente gebied boven $N_R approx 10^4$ wordt $C_d$ vrijwel constant rond $0.63$.
  ],
  figure(
    image("assets/L14-cd.png", width: 95%),
    caption: [$C_d$ in functie van het getal van Reynolds $N_R$ (slide 7)],
    label: <fig:L14-cd>,
  ),
)

#examenvraag("oefenvraag E17", [Een venturi geeft bij vol debiet een drukverschil van $100 "mbar"$. Bij welk drukverschil meet je de helft van het debiet?],
  opties: ([$50 "mbar"$], [$25 "mbar"$], [$70 "mbar"$], [$10 "mbar"$]),
  juist: "B",
)[Uit $Q prop sqrt(Delta p)$ volgt $Delta p prop Q^2$, dus:
  $ Delta p_2 = Delta p_1 (Q_2 / Q_1)^2 = 100 "mbar" dot (1 / 2)^2 = 25 "mbar" $
  Dat is meteen het nadeel van deze meters. Bij een klein debiet wordt $Delta p$ zo klein dat de relatieve meetfout groot wordt. Het bruikbare bereik is daarom hooguit 1:3 tot 1:4.]

=== Flow nozzle, venturi en Dall-buis <sec:venturi>

Deze drie vormen vernauwen de leiding geleidelijker dan een orifice plate en volgen dezelfde debietformule. Door de vloeiende inloop volgt de stroming de wand zonder scherpe *vena contracta*, zodat de werkelijke stromingsdoorsnede vrijwel samenvalt met de geometrische doorsnede en $C_d$ stijgt (tot $0.94$ à $0.99$ bij flow nozzle en venturi). Een geleidelijk uitlopende herstelconus stroomafwaarts zorgt bij de venturi en Dall-buis voor een rustige drukherwinning zonder zware turbulentie, wat het blijvend drukverlies sterk verlaagt. De flow nozzle mist zo'n herstelconus en houdt dus een drukverlies vergelijkbaar met een orifice plate.

#figure(
  image("assets/L14-nozzle-venturi-dall.png", width: 6.8cm),
  caption: [Flow nozzle, venturi en Dall flow tube (slide 8)],
  label: <fig:L14-nozzle-venturi-dall>,
)

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  align: (left, left, left, left),
  table.header([*Eigenschap*], [*Flow nozzle*], [*Venturi*], [*Dall-buis*]),
  [$C_d$], [$0.94$ tot $0.99$], [$0.94$ tot $0.99$], [$0.68$ tot $0.7$, breed constant],
  [Pressure loss], [zoals orifice plate], [klein ($10$ tot $15 %$), los van $beta$], [kleinste ($< 10 \%$)],
  [Verstopping / nauwkeurigheid], [klein / goed], [best tegen verstopping, hoogste nauwkeurigheid], [klein / goed],
  [Lange termijn (na erosie)], [beter dan orifice], [beter dan orifice], [beter dan orifice],
)

=== Laminar flow element <sec:laminar>

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *laminar flow element* stuurt het medium door een honingraat van heel smalle kanalen tussen twee *flow straighteners*. Daardoor blijft de stroming laminair en groeit het drukverschil $Delta P$ *lineair* met het debiet $Q$.
  ],
  figure(
    image("assets/L14-laminair.png", width: 95%),
    caption: [Laminar flow element met honingraat en flow straighteners (slide 11)],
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

== Elektromagnetische debietmeters <sec:em-debiet>

Een *elektromagnetische debietmeter* past de wet van Faraday toe op een *geleidende* vloeistof die door een magnetisch veld $B$ stroomt. Twee elektroden dwars op stroming en veld meten de opgewekte spanning $e$, terwijl een isolerende buiswand voorkomt dat die spanning kortsluit.

#frm(
  "Geïnduceerde spanning",
  $e = B l v$,
  [Lineair met de snelheid $v$, dus ook lineair met het debiet $Q = (pi l e) / (4 B)$.],
)

met:
- $e$ --- opgewekte spanning [V]
- $B$ --- magnetische inductie [T] ($1 "T" = 1 "Wb/m"^2 = 1 "V s/m"^2$)
- $l$ --- lengte van de geleider, gelijk aan de binnendiameter van de buis [m]
- $v$ --- gemiddelde stroomsnelheid [m/s]

#grid(
  columns: (1fr, 1.15fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L14-em-principe.png", width: 92%),
    caption: [Geleidende vloeistof in magneetveld $B$ (slide 17)],
    label: <fig:L14-em-principe>,
  ),
  figure(
    image("assets/L14-em-opbouw.png", width: 95%),
    caption: [Geïsoleerde buis, elektroden en vervangschema (slide 18)],
    label: <fig:L14-em-opbouw>,
  ),
)

=== Geleidbaarheid van de vloeistof <sec:em-geleiding>

De vloeistof tussen de elektroden vormt de bronweerstand $R_"fluid"$ van de meter. De versterkeringang moet veel groter zijn dan $R_"fluid"$, anders stort het kleine signaal (enkele mV) in.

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

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een constant *DC-veld* polariseert de elektroden. Een wisselend veld voorkomt polarisatie, maar volgens de inductiewet van Faraday wekt elke verandering van het magneetveld ($d B / d t != 0$) zelf een stoorspanning op in de elektrodelus. Een *50 Hz-sinusveld* heeft continu $d B / d t != 0$ en veroorzaakt dus voortdurend storing, terwijl een *blokgolfveld* door zijn steile flanken grote schakelpieken geeft. De oplossing is een *trapeziumvormig veld*: zachtere flanken beperken $d B / d t$ en dus de inschakelstoring, en je meet stabiel op het vlakke plateau waar $d B / d t = 0$.
  ],
  figure(
    image("assets/L14-trapezium.png", width: 95%),
    caption: [Trapeziumvormig magneetveld: meting op het vlakke deel (slide 23)],
    label: <fig:L14-trapezium>,
  ),
)

=== Eigenschappen <sec:em-eigenschappen>

#table(
  columns: (1.4fr, 1fr),
  align: (left, left),
  table.header([*Voordelen*], [*Nadelen*]),
  [lineair over een groot bereik (100:1) en nauwkeurig \ bidirectioneel ($e$ keert om met $v$) \ *geen pressure loss* en geen verstopping (zelfs geschikt voor bloedstroom)],
  [duur en complexe elektronica \ vereist een geleidende vloeistof ($>= 5 thin mu"S/cm"$)],
)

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

=== Vergelijking van debietmeters <sec:debiet-vergelijking>

#table(
  columns: (auto, auto, auto, 1fr),
  align: (left, center, left, left),
  table.header([*Type*], [*Lineair?*], [*Pressure loss*], [*Beperking / opmerking*]),
  [Hot-wire anemometer], [nee ($I^2 prop sqrt(v)$)], [zeer klein], [kwetsbare draad, ook bij lage debieten],
  [Orifice plate], [nee ($Q prop sqrt(Delta p)$)], [groot (permanent)], [goedkoop, klein bereik (1:3 à 1:4)],
  [Venturi / Dall-buis], [nee ($Q prop sqrt(Delta p)$)], [klein ($< 15 \%$)], [bestand tegen verstopping, duurder],
  [Laminar flow element], [ja ($Q prop Delta p$)], [laag], [vereist laminaire stroming (honingraat)],
  [Ultrasoon (transit-time)], [ja], [geen (clamp-on)], [afhankelijk van $c(T, P)$, profiel en bellen],
  [Elektromagnetisch], [ja ($e = B l v$)], [geen], [enkel geleidende vloeistoffen ($>= 5 thin mu"S/cm"$)],
)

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
