#import "../../school-template.typ": *

// BRON: Slides/14.flow.pdf | examenvragen 2015, 2016, 2017 | oefenvragen E17, E18

= Debietsensoren <ch:debiet>

Een debietsensor meet hoeveel vloeistof of gas per seconde door een leiding stroomt. Het volumedebiet $Q$ hangt af van de doorsnede van de leiding $A$ en van de gemiddelde stroomsnelheid van het medium $v$:

$ Q = A v $

met:
- $Q$ --- volumedebiet [m#super[3]/s]
- $A$ --- doorsnede van de leiding [m#super[2]]
- $v$ --- gemiddelde stroomsnelheid [m/s]

Bij een vaste doorsnede $A$ volstaat het om de stroomsnelheid $v$ te meten. Thermische anemometers en differentiële drukmeters grijpen in de stroming in, ultrasone en elektromagnetische meters niet.

== Thermische anemometers <sec:anemometer>

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *hot-wire anemometer* meet de stroomsnelheid $v$ met een heel dunne verhitte wolfraamdraad ($R_w approx 1 thin Omega$) dwars op de stroming. Die draad vormt één arm van een brug van Wheatstone (@fig:L14-hotwire).

    De stroming koelt de draad af, waardoor de draadweerstand $R_w$ daalt en de brug uit evenwicht raakt. Je verhoogt de voedingsstroom $I$ met de regelweerstand $R_I$ tot de brug weer in evenwicht is. Die stroom $I$ is dan de maat voor $v$.

    *Kenmerken:*
    - *Niet-lineair:* $I^2$ in functie van $sqrt(v)$ is een rechte
    - *Temperatuurcompensatie:* tweede draad zonder stroming compenseert de mediumtemperatuur
    - *Bereik:* werkt goed bij lage debieten, niet bij extreem hoge

    De niet-lineariteit beperkt de nauwkeurigheid tot ongeveer 3 à 5 %.
  ],
  figure(
    image("assets/L14-hotwire.png", width: 95%),
    caption: [Hot-wire anemometer],
    label: <fig:L14-hotwire>,
  ),
)

== Differentiële druksensor als debietmeter <sec:dp-debiet>

In industriële leidingen is een dunne gloeidraad vaak te kwetsbaar. Een stevigere aanpak is de *obstruction meter* (variable-pressure-drop meter), die de leiding plaatselijk vernauwt. Door die vernauwing stijgt de snelheid $v$ en daalt de statische druk $P$. Het drukverschil $Delta P = P_1 - P_2$ is dan een maat voor het debiet $Q$.

=== Orifice plate (sharp-edge orifice) <sec:orifice>

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *orifice plate* is een plaat met een scherpe opening (@fig:L14-orifice). Tussen punt 1 en 2 ontstaat door de vernauwing het gemeten *drukverschil* (pressure drop). Stroomafwaarts vertraagt de stroming weer, maar achter de scherpe rand ontstaan wervels die energie dissiperen. Daardoor herstelt de druk maar deels en blijft er een *blijvend drukverlies* (permanent pressure loss) over.

    Uit massabehoud en de wet van Bernoulli volgt het theoretische debiet $Q_t$. Dat hangt af van de doorsneden $A_(1 f)$ en $A_(2 f)$, de massadichtheid $rho$ en de drukken $P_1$ en $P_2$:
    $ Q_t = A_(2 f) / sqrt(1 - (A_(2 f) / A_(1 f))^2) sqrt((2 (P_1 - P_2)) / rho) $
    Zowel de stroomsnelheid $v_2$ als het debiet $Q_t$ is dus evenredig met $sqrt(Delta P)$.
  ],
  figure(
    image("assets/L14-orifice.png", width: 95%),
    caption: [Orifice plate en drukverloop],
    label: <fig:L14-orifice>,
  ),
)

=== Vena contracta en discharge coefficient <sec:vena-contracta>

In de praktijk valt de kleinste stromingsdoorsnede $A_(2 f)$ niet samen met de opening $A_2$ van de plaat. Voorbij de opening vernauwt de straal nog even verder tot de *vena contracta* (smalste doorsnede), die een stukje *na* de plaat ligt.

De stromingsdoorsneden $A_(1 f)$ en $A_(2 f)$ ken je in de praktijk niet. Daarom vul je de geometrische doorsneden $A_1$ (buis) en $A_2$ (opening) in. Het verschil tussen werkelijk debiet $Q_a$ en theoretisch debiet $Q_t$ vang je op met de *discharge coefficient* $C_d = Q_a \/ Q_t$.

#frm(
  "Werkelijk debiet (obstruction meter)",
  $Q_a = (C_d A_2) / sqrt(1 - (A_2 / A_1)^2) sqrt((2 (P_1 - P_2)) / rho)$,
  [Het debiet is evenredig met $sqrt(Delta P)$ (niet lineair). De factor $sqrt(1 - (A_2 \/ A_1)^2)$ rekent de aanloopsnelheid $v_1 > 0$ in de brede buis mee.],
)

met:
- $Q_a$, $Q_t$ --- werkelijk en theoretisch debiet [m#super[3]/s]
- $A_1$, $A_2$ --- doorsnede van leiding en opening [m#super[2]]
- $rho$ --- massadichtheid van het medium [kg/m#super[3]]
- $P_1$, $P_2$ --- statische drukken op de twee meetpunten [Pa]
- $C_d$ --- discharge coefficient [-]

De drukmeetpunten (*taps*) kunnen op drie afstanden zitten (@fig:L14-taps):
- *Flange taps:* vlak voor en na de plaat (meest gebruikt).
- *Vena-contracta taps:* op de smalste doorsnede, voor het grootste drukverschil $Delta P$.
- *Pipe taps:* ver van de plaat, meten het blijvende drukverlies.

#figure(
  image("assets/L14-taps.png", width: 88%),
  caption: [Plaatsing van de drukmeetpunten],
  label: <fig:L14-taps>,
)

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    De discharge coefficient $C_d$ is bij lage debieten niet constant (@fig:L14-cd). Dat hangt af van de diameterverhouding $beta$ en van het *Reynoldsgetal* $N_R$, een dimensieloze verhouding van traagheidskrachten tot viskeuze krachten die bepaalt of de stroming laminair of turbulent is:
    $ N_R = (rho v D) / mu = (v D) / nu $
    met:
    - $D$ --- binnendiameter van de leiding [m]
    - $mu$ --- dynamische viscositeit [N s/m#super[2]]
    - $nu$ --- kinematische viscositeit [m#super[2]/s]

    Bij een laag $N_R$ hangt $C_d$ sterk af van $N_R$ en van $beta$. Pas in het turbulente gebied boven $N_R approx 10^4$ is $C_d$ vrijwel constant, rond $0.63$.
  ],
  figure(
    image("assets/L14-cd.png", width: 95%),
    caption: [$C_d$ in functie van $N_R$],
    label: <fig:L14-cd>,
  ),
)

#examenbox[Door $Q prop sqrt(Delta P)$ geeft half debiet slechts een kwart van het drukverschil ($Delta P prop Q^2$). Bij $10 %$ debiet blijft maar $1 %$ van $Delta P$ over, waardoor de relatieve meetfout stijgt en het bruikbare bereik beperkt blijft tot ongeveer 1:3 à 1:4. Oefenvraag: zie @sec:ex-mc-debiet.]

=== Flow nozzle, venturi en Dall-buis <sec:venturi>

Een flow nozzle, een venturi en een Dall-buis vernauwen de leiding geleidelijker dan een orifice plate (@fig:L14-nozzle-venturi-dall) en volgen dezelfde debietformule. Door de vloeiende inloop blijft de stroming de wand volgen, waardoor $C_d$ dichter bij 1 ligt. De uitlopende herstelconus beperkt bij een venturi en een Dall-buis de turbulentie en dus het blijvende drukverlies, terwijl een venturi wel veel inbouwruimte vraagt.

#figure(
  image("assets/L14-nozzle-venturi-dall.png", width: 9.5cm),
  caption: [Geleidelijke vernauwingen],
  label: <fig:L14-nozzle-venturi-dall>,
)

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  align: (left, left, left, left),
  table.header([*Eigenschap*], [*Flow nozzle*], [*Venturi*], [*Dall-buis*]),
  [$C_d$], [$0.94$ tot $0.99$], [$0.94$ tot $0.99$], [$0.68$ tot $0.7$, breed constant],
  [Drukverlies (pressure loss)], [zoals orifice plate], [klein ($10$ tot $15 %$), los van $beta$], [kleinste ($< 10 %$)],
  [Verstopping], [weinig], [best tegen verstopping], [weinig],
  [Nauwkeurigheid], [---], [hoogste], [---],
  [Lange termijn (na erosie)], [beter dan orifice], [beter dan orifice], [beter dan orifice],
)

=== Laminar flow element <sec:laminar>

Wil je een lineair verband tussen drukverschil $Delta P$ en debiet $Q$, dan moet je de stroming laminair houden.

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *laminar flow element* stuurt het medium door een honingraat van heel smalle kanalen tussen twee *flow straighteners* (@fig:L14-laminair). Daardoor blijft de stroming laminair en groeit het drukverschil $Delta P$ *lineair* met het debiet $Q$. De fijne kanalen verstoppen wel snel door deeltjes en veroorzaken een zeer groot drukverlies.
  ],
  figure(
    image("assets/L14-laminair.png", width: 95%),
    caption: [Laminar flow element],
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

Een ultrasone debietmeter vermijdt drukverlies door de stroomsnelheid $v$ te meten met geluidsgolven.

Een transit-time debietmeter bepaalt de stroomsnelheid $v$ uit het verschil in looptijd $Delta T$ van een geluidspuls stroomafwaarts en stroomopwaarts. Deze meter gebruikt dus *geen Doppler-effect*.

Twee transducers A en B zitten schuin tegenover elkaar op de leiding (@fig:L14-transit-time). Het geluidspad tussen A en B heeft lengte $D$ en maakt een hoek $theta$ met de stroming. Langs dat pad heeft de stroming een snelheidscomponent $v cos theta$, die stroomafwaarts optelt bij de geluidssnelheid $c$ en stroomopwaarts ervan aftrekt.

Bij een *clamp-on* uitvoering klem je de transducers aan de buitenkant op de leiding, zodat er niets in de stroming steekt. De puls kaatst dan via een reflector van de ene transducer naar de andere.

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
  caption: [Transit-time debietmeter],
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

Het looptijdverschil tussen stroomopwaarts ($T_(arrow.t)$) en stroomafwaarts ($T_(arrow.b)$) is:

$ Delta T = T_(arrow.t) - T_(arrow.b) = D / (c - v cos theta) - D / (c + v cos theta) $

Op één noemer:

$ Delta T = (D (c + v cos theta) - D (c - v cos theta)) / (c^2 - v^2 cos^2 theta) = (2 D v cos theta) / (c^2 - v^2 cos^2 theta) $

Omdat $v << c$, valt $v^2 cos^2 theta$ in de noemer weg:

$ Delta T approx (2 D v cos theta) / c^2 quad arrow.double quad v = (c^2 Delta T) / (2 D cos theta) $

Ook andere factoren dan $v$ beïnvloeden de meting:
- *Geluidssnelheid $c$:* hangt af van temperatuur, druk en samenstelling.
- *Stromingsprofiel:* een laminair of turbulent profiel verandert de gemiddelde snelheid langs het geluidspad.
- *Bellen of vaste deeltjes:* verstrooien de geluidsbundel.

Omdat $c$ in het kwadraat in de formule staat, is een verandering van $c$ de grootste foutbron.

== Elektromagnetische debietmeters <sec:em-debiet>

Een elektromagnetische debietmeter werkt ook zonder drukverlies, maar vraagt een geleidende vloeistof. Spoelen wekken een magneetveld $B$ op dwars door de buis, terwijl twee *elektroden* door de isolerende buiswand steken en de vloeistof raken (@fig:L14-em-doorsnede). Die elektroden staan dwars op zowel de stroming als het magneetveld.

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

Het magneetveld $B$ oefent een kracht uit op de bewegende ionen in de vloeistof, dwars op $v$ en $B$. Daardoor scheiden positieve en negatieve ionen naar tegengestelde elektroden en ontstaat er een spanning $e$. De richting vind je met de *rechterhandregel* (@fig:L14-rechterhandregel): wijs met de duim in de richting van $v$ (uit het blad) en met de wijsvinger in de richting van $B$ (omlaag), dan wijst de middelvinger naar de $+$-elektrode (rechts).

#figure(
  image("assets/L14-rechterhandregel.png", width: 92%),
  caption: [Rechterhandregel voor $e = B l v$ in dezelfde oriëntatie als @fig:L14-em-doorsnede],
  label: <fig:L14-rechterhandregel>,
)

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

De meetbuiswand moet isoleren, anders sluit een metalen buis de elektroden kort. Doordat de aansluitende metalen buisstukken aan de ground liggen, staat het midden van de vloeistof op groundpotentiaal (@fig:L14-em-schema). Elke elektrode levert zo $e \/ 2$ in serie met de vloeistofweerstand $R_"fluid" \/ 2$.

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
  caption: [Vervangschema ($f$, $g$ = elektrodeaansluitingen)],
  label: <fig:L14-em-schema>,
)

De versterker en $R_"fluid"$ vormen een spanningsdeler:

$ U_"in" = e R_"in" / (R_"in" + R_"fluid") $

met:
- $U_"in"$ --- spanning aan de versterkeringang [V]
- $R_"in"$ --- ingangsweerstand van de versterker [$Omega$]

Die weerstand $R_"fluid"$ hangt niet af van de stroming, maar wel van de vloeistof en de elektrodediameter $d$.

=== Geleidbaarheid van de vloeistof <sec:em-geleiding>

De ingangsweerstand $R_"in"$ van de versterker moet veel groter zijn dan $R_"fluid"$. Anders valt het kleine meetsignaal (enkele mV) grotendeels weg over de vloeistofweerstand.

#frm(
  "Weerstand van de vloeistof",
  $R_("fluid") = 1 / (sigma_("fluid") d)$,
  [Grotere elektrode $d$ = groter contactoppervlak = lagere weerstand. Minimale geleidbaarheid is $5 thin mu"S/cm"$. Isolerende vloeistoffen zoals olie, benzine of mazout werken niet.],
)

met:
- $R_("fluid")$, $sigma_("fluid")$ --- vloeistofweerstand [$Omega$] en specifieke geleidbaarheid [S/m]
- $d$ --- diameter van de elektrode [m]

Voor kraanwater ($sigma = 200 thin mu"S/cm"$) en $d = 0.64 "cm"$ is $R_"fluid" approx 7800 thin Omega$. Bij benzine, mazout of alcohol loopt $R_"fluid"$ op tot boven $1 "G"Omega$, waardoor het meetsignaal volledig wegvalt.

=== Magnetisch veld: de evolutie <sec:em-veld>

Een constant *DC-veld* polariseert de elektroden doordat ionen zich ophopen en een stoorspanning opwekken. Een wisselend veld voorkomt die polarisatie, maar wekt via de *inductiewet van Faraday* zelf een stoorspanning $e_"ind"$ op in de elektrodelus (met één winding, $N = 1$):

$ e_"ind" = -(upright(d) Phi) / (upright(d) t) = -A (upright(d) B) / (upright(d) t) $

met:
- $e_"ind"$ --- geïnduceerde stoorspanning in de elektrodelus [V]
- $Phi$ --- magnetische flux door de lus [Wb]
- $A$ --- omsloten oppervlak van de elektrodelus [m#super[2]]

Omdat het nuttige meetsignaal $e = B l v$ maar enkele mV bedraagt, overstemt een veranderend magneetveld de meting zodra $upright(d) B \/ upright(d) t != 0$.

Een *50 Hz-sinusveld* stoort daardoor voortdurend, terwijl een *blokgolfveld* grote schakelpieken geeft door zijn steile flanken (@fig:L14-veld-vergelijking). De oplossing is een *trapeziumvormig veld*. De zachte flanken beperken $upright(d) B \/ upright(d) t$, en je meet op het vlakke plateau waar $upright(d) B \/ upright(d) t = 0$ zodat $e_"ind" = 0$.

#figure(
  image("assets/L14-veld-vergelijking.png", width: 98%),
  caption: [Magneetveld $B(t)$ en bijhorende inductiestoring $e_"ind"$ voor een sinus-, blokgolf- en trapeziumveld],
  label: <fig:L14-veld-vergelijking>,
)

=== Eigenschappen <sec:em-eigenschappen>

*Voordelen:*
- lineair over een groot bereik (100:1) en nauwkeurig
- bidirectioneel ($e$ keert om met $v$)
- *geen drukverlies* (pressure loss) en geen verstopping, dus ook geschikt voor bloedstroom

*Nadelen:*
- duur en complexe elektronica
- vereist een geleidende vloeistof ($>= 5 thin mu"S/cm"$)
- gevoelig voor elektromagnetische storingen (zoals motoren in de buurt)
- ongeschikt voor heel lage debieten (signaal verdwijnt in de ruis)

#examenbox[Een elektromagnetische debietmeter geeft geen drukverlies, meet bidirectioneel en vereist een *geleidende* vloeistof. Oefenvraag: zie @sec:ex-mc-debiet.]

== Vergelijking van debietmeters <sec:debiet-vergelijking>

#table(
  columns: (auto, auto, auto, 1fr),
  align: (left, center, left, left),
  table.header([*Type*], [*Lineair?*], [*Drukverlies (pressure loss)*], [*Beperking / opmerking*]),
  [Hot-wire anemometer], [nee ($I^2 prop sqrt(v)$)], [zeer klein], [kwetsbare draad, ook bij lage debieten],
  [Orifice plate], [nee ($Q prop sqrt(Delta P)$)], [groot (permanent)], [goedkoop, klein bereik (1:3 à 1:4)],
  [Venturi / Dall-buis], [nee ($Q prop sqrt(Delta P)$)], [klein ($< 15 %$)], [bestand tegen verstopping, duurder],
  [Laminar flow element], [ja ($Q prop Delta P$)], [zeer groot], [vereist laminaire stroming, verstopt snel],
  [Ultrasoon (transit-time)], [ja (voor $v << c$)], [geen (clamp-on)], [afhankelijk van $c(T, P)$, profiel en bellen],
  [Elektromagnetisch], [ja ($e = B l v$)], [geen], [enkel geleidende vloeistoffen ($>= 5 thin mu"S/cm"$)],
)

De examenvragen over debietmeters staan in @ch:examenvragen (@sec:ex-mc-debiet en @sec:ex-open-debiet).
