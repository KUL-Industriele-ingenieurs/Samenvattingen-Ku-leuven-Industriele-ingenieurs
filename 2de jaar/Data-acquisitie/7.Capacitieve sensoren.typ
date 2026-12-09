#import "../../school-template.typ": *

// BRON: Slides/7.capacitive.pdf | Samenvatting DAQ p.25-27 | examenvragen 23-24, 25-26

= Capacitieve sensoren <ch:capacitief>

Een capacitieve sensor meet een verplaatsing $x$ contactloos via de capaciteit $C$ tussen twee geleidende platen. Omdat er geen mechanisch contact is, is deze sensor zeer geschikt voor precisiemetingen van de positie van geleidende voorwerpen en de dikte van zowel geleidende als niet-geleidende materialen. De capaciteit van een plaatcondensator hangt af van drie grootheden: de afstand $x$ tussen de platen, hun overlappende oppervlakte $A$ en het materiaal ertussen (de relatieve permittiviteit $epsilon_r$).

#frm(
  "Plaatcondensator",
  $C = (epsilon_0 epsilon_r A) / x$,
  [De capaciteit verandert als de afstand $x$, de overlappende oppervlakte $A$ of het diëlektricum $epsilon_r$ verandert.],
)

met:
- $C$ --- capaciteit [F]
- $epsilon_0 = 8.85 dot 10^(-12) "F/m"$ --- permittiviteit van vacuüm [F/m]
- $epsilon_r$ --- relatieve permittiviteit (diëlektrische constante) van het materiaal tussen de platen [-]
- $A$ --- overlappende oppervlakte van de platen [m#super[2]]
- $x$ --- afstand tussen de platen [m]

Je kan dus meten door één van deze drie te laten veranderen. De enkelvoudige en de differentiële sensor gebruiken de *afstand* $x$. De lineaire brug gebruikt de *oppervlakte* $A$. Een monopolaire sensor meet zowel de afstand tot een geleidend doel als de *permittiviteit* $epsilon_r$ van niet-geleidend materiaal ertussen.

== Enkelvoudige capacitieve sensor <sec:cap-enkelvoudig>

Bij een *enkelvoudige* capacitieve sensor vormen één vaste en één bewegende plaat samen een condensator $C_x = (epsilon_0 epsilon_r A) / x$. De capaciteit is dus omgekeerd evenredig met de afstand ($C_x prop 1 \/ x$) en bijgevolg *niet lineair*. Om dat op te lossen zet je $C_x$ in de *feedback* van een inverterende opamp met een vaste ingangscondensator $C_i$ en een $50 "kHz"$-sinus als ingang $V_i$. Bij een inverterende opamp geldt $V_o / V_i = -Z_f / Z_i$; de verhouding van beide impedanties geeft dus in grootte:

$ V_o / V_i = - Z_f / Z_i = - (1 / (j omega C_x)) / (1 / (j omega C_i)) = - C_i / C_x quad arrow.r.double quad |V_o / V_i| = C_i / C_x $

Omdat $C_x$ in de noemer staat, komt de afstand $x$ in de teller terecht en wordt de uitgangsspanning exact lineair in $x$.

#frm(
  "Capacitieve sensor in de feedback",
  $|V_o| = (C_i V_i) / (epsilon_0 epsilon_r A) x = K x$,
  [Door $C_x$ in de feedback van een opamp te zetten, wordt de uitgangsspanning lineair in de afstand $x$.],
)

met:
- $V_i$, $V_o$ --- amplitude van de $50 "kHz"$-ingangsspanning en van de uitgangsspanning [V]
- $C_i$ --- vaste ingangscondensator [F]
- $x$ --- afstand tussen de platen [m]
- $A$ --- plaatoppervlakte [m#super[2]]
- $K$ --- gevoeligheid [V/m]

De uitgangsspanning van de opamp is een $50 "kHz"$-sinus waarvan de amplitude meegroeit met $x$ (amplitudemodulatie). Een demodulator en laagdoorlaatfilter halen daaruit een gelijkspanning die evenredig is met de verplaatsing $x$ (@fig:L7-enkelvoudig).

#figure(
  fig-canvas(length: 0.88cm, {
    import cetz.draw: *
    // Ingang V_i -> C_i -> opamp met C_x in feedback -> Demodulator -> LPF -> V_o
    circle((0.35, 1.5), radius: 0.06, fill: white, stroke: 0.8pt + slate)
    content((0.35, 1.9), text(size: 7.5pt)[$V_i$ (50 kHz)])
    line((0.41, 1.5), (1.35, 1.5), stroke: 0.8pt + slate)
    line((1.35, 1.2), (1.35, 1.8), stroke: 1.5pt + schoolBlue)
    line((1.58, 1.2), (1.58, 1.8), stroke: 1.5pt + schoolBlue)
    content((1.46, 0.9), text(size: 8pt)[$C_i$])
    line((1.58, 1.5), (2.75, 1.5), stroke: 0.8pt + slate)

    // Opamp
    line((2.75, 0.7), (2.75, 1.9), (3.95, 1.3), close: true, fill: schoolBlue.lighten(93%), stroke: 0.9pt + schoolBlue)
    content((2.98, 1.52), text(size: 8pt)[$-$])
    content((2.98, 1.05), text(size: 8pt)[$+$])
    line((2.75, 1.05), (2.35, 1.05), (2.35, 0.65), stroke: 0.8pt + slate)
    line((2.15, 0.65), (2.55, 0.65), stroke: 0.85pt + slate)
    line((2.23, 0.56), (2.47, 0.56), stroke: 0.75pt + slate)

    // Feedback C_x (variabel)
    circle((2.2, 1.5), radius: 0.05, fill: slate, stroke: none)
    line((2.2, 1.5), (2.2, 2.55), (3.15, 2.55), stroke: 0.8pt + slate)
    line((3.15, 2.25), (3.15, 2.85), stroke: 1.5pt + schoolOrange)
    line((3.4, 2.25), (3.4, 2.85), stroke: 1.5pt + schoolOrange)
    fig-pijl-lijn((2.95, 2.22), (3.62, 2.88), dubbel: false)
    content((3.28, 3.12), text(size: 8pt, fill: schoolOrange)[$C_x$ (sensor)])
    line((3.4, 2.55), (4.35, 2.55), (4.35, 1.3), stroke: 0.8pt + slate)
    circle((4.35, 1.3), radius: 0.05, fill: slate, stroke: none)

    // Uitgang naar Demodulator en LPF
    fig-pijl-lijn((3.95, 1.3), (5.05, 1.3), dubbel: false)
    fig-blok((5.05, 0.8), (7.15, 1.8), text(size: 8pt)[Demodulator], "dem", vul: white)
    fig-pijl-lijn((7.15, 1.3), (7.75, 1.3), dubbel: false)
    fig-blok((7.75, 0.8), (9.65, 1.8), text(size: 8pt)[Laagdoorlaat-\ filter], "lpf", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    fig-pijl-lijn((9.65, 1.3), (10.45, 1.3), dubbel: false)
    content((10.8, 1.3), text(size: 8.5pt, weight: "bold")[$V_o$])
  }),
  caption: [Enkelvoudige capacitieve sensor $C_x$ in de feedback van een opamp],
  label: <fig:L7-enkelvoudig>,
)

== Differentiële condensator <sec:cap-differentieel>

De enkelvoudige capacitieve sensor is nu wel lineair, maar blijft gevoelig voor veranderingen in de permittiviteit $epsilon_r$ (zoals door vocht of temperatuur) en de plaatoppervlakte $A$. Een *differentiële condensator* lost dat op.

=== Principe <sec:cap-diff-principe>

Bij een differentiële condensator hangt een beweegbare middenplaat tussen twee vaste platen op rustafstand $d$ (@fig:L7-differentieel). Verschuift de middenplaat over een afstand $x$, dan krimpt de ene spleet tot $d - x$ en groeit de andere tot $d + x$:

$ C_1 = (epsilon_0 epsilon_r A) / (d - x) quad quad C_2 = (epsilon_0 epsilon_r A) / (d + x) $

Elke capaciteit apart is niet lineair. Deel je hun verschil door hun som, dan vallen $epsilon_0$, $epsilon_r$ en $A$ volledig weg en blijft een exact lineaire verhouding over.

#frm(
  "Differentiële condensator",
  $x / d = (C_1 - C_2) / (C_1 + C_2)$,
  [Exact lineair en onafhankelijk van $epsilon_r$ en $A$, dus ook ongevoelig voor temperatuur en vocht tussen de platen.],
)

met:
- $C_1$, $C_2$ --- capaciteit tussen de middenplaat en elke vaste plaat [F]
- $d$ --- rustafstand van de middenplaat tot elke vaste plaat [m]
- $x$ --- verplaatsing van de middenplaat [m]

#figure(
  fig-canvas({
    import cetz.draw: *
    rect((0.6, 2.75), (3.6, 3.2), fill: schoolGray.lighten(40%), stroke: 0.8pt + slate)
    rect((0.6, 0.4), (3.6, 0.85), fill: schoolGray.lighten(40%), stroke: 0.8pt + slate)
    line((0.6, 1.8), (3.6, 1.8), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
    line((0.6, 2.15), (4.85, 2.15), stroke: 1.1pt + schoolBlue)
    fig-pijl-lijn((3.95, 1.8), (3.95, 2.15), dubbel: false)
    content((4.18, 1.98), text(size: 8pt, fill: schoolBlue)[$x$])
    fig-pijl-lijn((0.35, 1.8), (0.35, 2.75), dubbel: true)
    content((0.15, 2.28), text(size: 8pt)[$d$])
    fig-pijl-lijn((0.35, 0.85), (0.35, 1.8), dubbel: true)
    content((0.15, 1.32), text(size: 8pt)[$d$])
    line((2.1, 3.2), (2.1, 3.6), (5.55, 3.6), stroke: 0.8pt + slate)
    line((4.85, 2.15), (4.85, 2.65), (5.55, 2.65), stroke: 0.8pt + slate)
    line((4.85, 2.15), (4.85, 1.35), (5.55, 1.35), stroke: 0.8pt + slate)
    line((2.1, 0.4), (2.1, 0.0), (5.55, 0.0), stroke: 0.8pt + slate)
    for pt in ((5.55, 3.6), (5.55, 2.65), (5.55, 1.35), (5.55, 0.0)) {
      circle(pt, radius: 0.05, fill: white, stroke: 0.8pt + slate)
    }
    content((5.55, 3.12), text(weight: "bold", fill: schoolBlue)[$C_1$])
    content((5.55, 0.68), text(weight: "bold", fill: schoolBlue)[$C_2$])
  }),
  caption: [Differentiële condensator: middenplaat op afstand $d plus.minus x$ van de vaste platen. De streeplijn is de ruststand, $C_1$ en $C_2$ meet je telkens tussen twee klemmen],
  label: <fig:L7-differentieel>,
)

=== In een brug <sec:cap-diff-brug>

Om de verhouding $(C_1 - C_2) / (C_1 + C_2)$ praktisch om te zetten in een meetbare uitgangsspanning $V_o$, schakel je de differentiële condensator in een wisselspanningsbrug. Zet je $C_1$ en $C_2$ in één tak en twee gelijke vaste condensatoren $C_3 = C_4$ in de andere tak (referentie op $V_i / 2$, @fig:L7-differentieel-brug), dan meet je aan de middenknoop de spanning over $C_2$ tegenover die referentie. Omdat de capacitieve impedantie $Z_C = 1 \/ (j omega C)$ omgekeerd evenredig is met de capaciteit, krijgt de kleinste capaciteit de grootste spanning; de spanningsdeler over $C_1$ en $C_2$ geeft $V_i Z_(C_2) \/ (Z_(C_1) + Z_(C_2)) = V_i C_1 \/ (C_1 + C_2)$. Trek je daar de referentie $V_i \/ 2$ van af, dan volgt:

#block(breakable: false)[
$ V_o = V_i (C_1 / (C_1 + C_2) - 1 / 2) = V_i (C_1 - C_2) / (2 (C_1 + C_2)) $

met:
- $V_i$, $V_o$ --- excitatie- en uitgangsspanning van de brug [V]
- $C_1$, $C_2$ --- capaciteiten van de differentiële condensator [F]
]

Omdat $(C_1 - C_2) / (C_1 + C_2)$ gelijk is aan $x / d$, wordt dit $V_o = V_i x \/ (2 d)$. Deze schakeling met één differentiële condensator is de *halve brug*. Vervang je de vaste condensatoren $C_3$ en $C_4$ door een tweede, tegengesteld bewegende differentiële condensator (*volle brug*), dan verdubbelt de uitgang.

#frm(
  "Differentiële condensator in een brug",
  $V_o = V_i / (2 d) x "(halve brug)" quad quad V_o = V_i / d x "(volle brug, 2x)"$,
  [De uitgang is exact lineair in de verplaatsing $x$.],
)

met:
- $V_i$, $V_o$ --- excitatie- en uitgangsspanning van de brug [V]
- $x$ --- verplaatsing van de middenplaat [m]
- $d$ --- rustafstand tot elke vaste plaat [m]

#grid(
  columns: (1.1fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Omdat een condensator geen gelijkstroom doorlaat, werkt de brug met een *AC-excitatie* van typisch $50$ tot $100 "kHz"$. De sensor meet daarmee toch zowel *statische* als *dynamische* verplaatsingen (van $10^(-3)$ tot $10 "mm"$, capaciteiten van $1$ tot $100 "pF"$), omdat de excitatie zelf wisselt. Net als bij de LVDT (@sec:lvdt-fase) draait de fase $180 degree$ bij negatieve $x$, waardoor synchrone detectie de richting bepaalt.
  ],
  figure(
    fig-canvas(length: 0.78cm, {
      import cetz.draw: *
      let cap-diag(p0, p1, lbl, nx, ny, kl) = {
        let mx = (p0.at(0) + p1.at(0)) / 2
        let my = (p0.at(1) + p1.at(1)) / 2
        let dx = p1.at(0) - p0.at(0)
        let dy = p1.at(1) - p0.at(1)
        let L = calc.sqrt(dx * dx + dy * dy)
        let ux = dx / L
        let uy = dy / L
        let vx = -uy
        let vy = ux
        line(p0, (mx - 0.1 * ux, my - 0.1 * uy), stroke: 0.8pt + slate)
        line((mx + 0.1 * ux, my + 0.1 * uy), p1, stroke: 0.8pt + slate)
        line((mx - 0.1 * ux - 0.24 * vx, my - 0.1 * uy - 0.24 * vy), (mx - 0.1 * ux + 0.24 * vx, my - 0.1 * uy + 0.24 * vy), stroke: 1.5pt + kl)
        line((mx + 0.1 * ux - 0.24 * vx, my + 0.1 * uy - 0.24 * vy), (mx + 0.1 * ux + 0.24 * vx, my + 0.1 * uy + 0.24 * vy), stroke: 1.5pt + kl)
        content((mx + nx * 0.58, my + ny * 0.58), text(size: 8pt, fill: kl)[#lbl])
      }
      let top = (2.2, 3.6)
      let bot = (2.2, 0.2)
      let left = (0.5, 1.9)
      let right = (3.9, 1.9)
      cap-diag(left, top, $C_1$, -1, 1, schoolBlue)
      cap-diag(left, bot, $C_2$, -1, -1, schoolBlue)
      cap-diag(top, right, $C_3$, 1, 1, slate)
      cap-diag(bot, right, $C_4$, 1, -1, slate)
      line(top, (2.2, 4.05), (5.0, 4.05), (5.0, 2.22), stroke: 0.8pt + slate)
      line(bot, (2.2, -0.25), (5.0, -0.25), (5.0, 1.58), stroke: 0.8pt + slate)
      circle((5.0, 1.9), radius: 0.32, fill: white, stroke: 0.85pt + slate)
      content((5.0, 1.9), text(size: 8pt)[$tilde$])
      content((5.65, 1.9), text(size: 8pt)[$V_i$])
      line(left, (1.65, 1.9), stroke: 0.8pt + slate)
      line((2.75, 1.9), right, stroke: 0.8pt + slate)
      circle((1.65, 1.9), radius: 0.055, fill: white, stroke: 0.8pt + slate)
      circle((2.75, 1.9), radius: 0.055, fill: white, stroke: 0.8pt + slate)
      content((2.2, 1.9), text(size: 8.5pt, weight: "bold", fill: schoolGreen)[$V_o$])
    }),
    caption: [Differentiële condensator $C_1$-$C_2$ in een halve brug met $C_3 = C_4$],
    label: <fig:L7-differentieel-brug>,
  ),
)

#examenbox[Valkuil: een halve brug geeft $V_"exc" x \/ (2 d)$, een volle brug met twee differentiële condensatoren geeft $V_"exc" x \/ d$. Oefenvraag: zie @sec:ex-mc-capacitief.]

=== Eigenschappen <sec:cap-eigenschappen>

#grid(
  columns: (1.5fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    #table(
      columns: (1fr, 1fr),
      table.header([*Voordelen*], [*Nadelen*]),
      [kleine massa \ breed frequentiespectrum ($> 1 "kHz"$) \ lineair, kleine hysteresis \ statische én dynamische metingen \ lage temperatuurgevoeligheid],
      [AC-excitatie nodig \ elektronische verwerking nodig \ hoge uitgangsimpedantie \ beperkt temperatuurbereik],
    )
    Door de kleine massa en het brede frequentiebereik keert de differentiële condensator als kamstructuur (@fig:L7-kamstructuur) terug in MEMS-accelerometers (@ch:mems).
  ],
  figure(
    image("assets/L7-kamstructuur.png", width: 92%),
    caption: [Kamstructuur met spleet van $1.3 thin mu"m"$],
    label: <fig:L7-kamstructuur>,
  ),
)

== Lineaire capacitieve brugsensor <sec:cap-lineaire-brug>

Je kunt de platen ook langs elkaar laten schuiven in plaats van de afstand te veranderen. De tussenafstand $d$ blijft dan vast, terwijl de *overlappende oppervlakte* $A$ verandert. De capaciteit $C$ is daardoor van nature lineair in de verplaatsing $x$. Dit principe werkt ook voor grotere slaglengtes.

Concreet schuiven twee bewegende platen ($P$, $Q$) van lengte $L$ en breedte $b$ op vaste afstand $d$ langs vier vaste platen ($K$, $M$, $N$, $S$) met lucht ertussen ($epsilon_r approx 1$). In de ruststand ($x = 0$) overlapt elke bewegende plaat over lengte $L / 2$ met elk van haar twee vaste platen (@fig:L7-lineaire-brug). Bij een verplaatsing $x$ groeien de overlappingen tussen $K$-$P$ ($C_1$) en $Q$-$S$ ($C_3$) tot $L / 2 + x$, terwijl die tussen $N$-$Q$ ($C_2$) en $P$-$M$ ($C_4$) krimpen tot $L / 2 - x$:

$ C_1 = C_3 = (epsilon_0 b (L / 2 + x)) / d quad quad C_2 = C_4 = (epsilon_0 b (L / 2 - x)) / d $

In de volle brug (@fig:L7-lineaire-brug-schema) zijn de bewegende platen $P$ en $Q$ de twee uitgangsknopen, met spanningen $V_P$ en $V_Q$. De excitatie $V_i$ staat over de twee andere knopen. Daardoor geven de twee spanningsdelers $V_P = V_i C_1 \/ (C_1 + C_4) = V_i (1 / 2 + x / L)$ en $V_Q = V_i C_2 \/ (C_2 + C_3) = V_i (1 / 2 - x / L)$. In het verschil $V_o = V_P - V_Q$ vallen $epsilon_0$, $b$ en $d$ weg en is de uitgang exact lineair in $x$.

#frm(
  "Lineaire capacitieve brugsensor",
  $V_o = V_i (2 x) / L$,
  [Vier capaciteiten in een volle brug, gevolgd door een synchrone detector voor het teken.],
)

met:
- $V_i$, $V_o$ --- excitatie- en uitgangsspanning van de brug [V]
- $x$ --- verplaatsing van de bewegende plaat [m]
- $L$, $b$, $d$ --- lengte van de bewegende platen, breedte en vaste tussenafstand [m]

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L7-lineaire-brug.png", width: 95%),
    caption: [Lineaire capacitieve brugsensor: vaste en bewegende platen],
    label: <fig:L7-lineaire-brug>,
  ),
  figure(
    fig-canvas(length: 0.82cm, {
      import cetz.draw: *
      let top = (2.1, 3.9)
      let bot = (2.1, 0.3)
      let left = (0.3, 2.1)
      let right = (3.9, 2.1)
      let cap-diag(p0, p1, lbl, p_lbl, k_lbl, nx, ny) = {
        let mx = (p0.at(0) + p1.at(0)) / 2
        let my = (p0.at(1) + p1.at(1)) / 2
        let dx = p1.at(0) - p0.at(0)
        let dy = p1.at(1) - p0.at(1)
        let L = calc.sqrt(dx * dx + dy * dy)
        let ux = dx / L
        let uy = dy / L
        let vx = -uy
        let vy = ux
        let gap = 0.09
        let hw = 0.22
        line(p0, (mx - gap * ux, my - gap * uy), stroke: 0.8pt + slate)
        line((mx + gap * ux, my + gap * uy), p1, stroke: 0.8pt + slate)
        line((mx - gap * ux - hw * vx, my - gap * uy - hw * vy), (mx - gap * ux + hw * vx, my - gap * uy + hw * vy), stroke: 1.6pt + schoolBlue)
        line((mx + gap * ux - hw * vx, my + gap * uy - hw * vy), (mx + gap * ux + hw * vx, my + gap * uy + hw * vy), stroke: 1.6pt + schoolBlue)
        content((mx + nx * 0.56, my + ny * 0.56), text(size: 8pt)[#lbl])
        content((mx - nx * 0.44, my - ny * 0.44), text(size: 6pt, fill: slate)[#k_lbl])
      }
      cap-diag(left, top, $C_1$, [P], [K/P], -1, 1)
      cap-diag(top, right, $C_4$, [P], [P/M], 1, 1)
      cap-diag(left, bot, $C_2$, [Q], [N/Q], -1, -1)
      cap-diag(bot, right, $C_3$, [Q], [Q/S], 1, -1)
      line(left, (1.78, 2.1), stroke: 0.8pt + slate)
      line((2.42, 2.1), right, stroke: 0.8pt + slate)
      circle((2.1, 2.1), radius: 0.32, fill: white, stroke: 0.9pt + slate)
      content((2.1, 2.1), text(size: 8pt)[$tilde$])
      content((2.1, 2.6), text(size: 7.5pt)[$V_i$])
      line(top, (4.35, 3.9), (4.35, 2.42), (4.7, 2.42), stroke: 0.8pt + slate)
      line(bot, (4.35, 0.3), (4.35, 1.78), (4.7, 1.78), stroke: 0.8pt + slate)
      content((2.1, 4.22), text(size: 8pt, weight: "bold", fill: schoolBlue)[$P$])
      content((2.1, -0.02), text(size: 8pt, weight: "bold", fill: schoolBlue)[$Q$])
      line((4.7, 1.4), (4.7, 2.8), (5.8, 2.1), close: true, fill: schoolGray.lighten(60%), stroke: 0.9pt + slate)
      content((4.92, 2.38), text(size: 7.5pt)[$+$])
      content((4.92, 1.82), text(size: 7.5pt)[$-$])
      fig-pijl-lijn((5.8, 2.1), (6.5, 2.1), dubbel: false)
      content((6.25, 2.42), text(size: 8pt, style: "italic")[out])
    }),
    caption: [De vier capaciteiten in een brug],
    label: <fig:L7-lineaire-brug-schema>,
  ),
)

== Monopolaire capacitieve sensor <sec:cap-monopolair>

Soms kun je geen tweede condensatorplaat op het voorwerp monteren. Een *monopolaire* capacitieve sensor heeft daarom slechts één elektrode (aangesloten via een coaxkabel), die een elektrisch veld $E$ uitstuurt naar de omgeving (@fig:L7-monopolair). Komt er een geleidend *doelobject* dichtbij, dan verstoort dat het elektrisch veld $E$ en vormt het doel zelf de tweede condensatorplaat. Door die capaciteitsverandering te meten, bepaal je contactloos en uiterst nauwkeurig kleine afstanden (typisch $50$ tot $100 thin mu"m"$ met een resolutie van $0.001 %$). Schuift er een niet-geleidend materiaal tussen de elektrode en het doel, dan verandert de permittiviteit $epsilon_r$ en verstoort dat eveneens $E$, waarmee je materiaaldikte of -aanwezigheid meet.

#figure(
  image("assets/L7-monopolair.png", width: 7.5cm),
  caption: [Monopolaire sensor: het doel is de tweede plaat],
  label: <fig:L7-monopolair>,
)

Zonder extra afscherming koppelt het elektrisch veld $E$ van de elektrode echter ook met de behuizing en de coaxkabel, wat ongewenste *parasitaire capaciteiten* oplevert. Een *driven shield* lost dat op: een buffer (spanningsvolger) houdt het scherm op exact dezelfde spanning als de elektrode (@fig:L7-driven-shield). Daardoor ontstaat er tussen beide geen elektrisch veld ($E = 0$) en gaan alle veldlijnen enkel naar het doelobject.

#figure(
  image("assets/L7-driven-shield.png", width: 9cm),
  caption: [Driven shield via een volger schakelt parasitaire capaciteiten uit],
  label: <fig:L7-driven-shield>,
)

== Capacitieve array-sensor <sec:cap-array>

Voor druk- of aanraakgevoelige oppervlakken gebruik je een *capacitieve array-sensor*: een matrix van kruisende elektroden onder en boven een samendrukbaar diëlektricum. Door plaatselijk in te drukken verkleint de afstand $x$ op dat kruispunt, waardoor de capaciteit $C$ daar stijgt en je de exacte drukplaats kunt bepalen.

Meer examenvragen over capacitieve sensoren staan met uitwerking bij de examenvragen (@ch:examenvragen).
