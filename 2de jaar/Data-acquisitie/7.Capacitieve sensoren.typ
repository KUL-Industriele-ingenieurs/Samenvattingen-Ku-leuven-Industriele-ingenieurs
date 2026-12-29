#import "../../school-template.typ": *

// BRON: Slides/7.capacitive.pdf | Samenvatting DAQ p.25-27 | examenvragen 23-24, 25-26

= Capacitieve sensoren <ch:capacitief>

Een capacitieve sensor meet een verplaatsing $x$ contactloos via de capaciteit $C$ tussen twee geleidende platen. Omdat er geen contact is, meet je nauwkeurig de positie van geleidende voorwerpen. Je meet zo ook de dikte van geleidende en niet-geleidende materialen.

#frm(
  "Plaatcondensator",
  $C = (epsilon_0 epsilon_r A) / x$,
  [De capaciteit verandert als de afstand $x$, de overlappende oppervlakte $A$ of het diëlektricum $epsilon_r$ verandert.],
)

met $C$ de capaciteit [F], $epsilon_0 = 8.85 dot 10^(-12) "F/m"$ de permittiviteit van vacuüm [F/m], $epsilon_r$ de relatieve permittiviteit (diëlektrische constante) van het materiaal tussen de platen [-], $A$ de overlappende oppervlakte van de platen [m#super[2]] en $x$ de afstand tussen de platen [m].

Je meet dus door één van deze drie grootheden te laten veranderen:
- *Afstand $x$:* enkelvoudige en differentiële sensor, en monopolaire sensor bij een geleidend doel.
- *Oppervlakte $A$:* lineaire capacitieve brugsensor.
- *Permittiviteit $epsilon_r$:* monopolaire sensor voor niet-geleidend materiaal ertussen.

== Enkelvoudige capacitieve sensor <sec:cap-enkelvoudig>

Bij een *enkelvoudige* capacitieve sensor vormen één vaste en één bewegende plaat een condensator $C_x = (epsilon_0 epsilon_r A) / x$. De capaciteit is omgekeerd evenredig met de afstand ($C_x prop 1 \/ x$) en dus *niet lineair*.

Om dat op te lossen zet je $C_x$ in de *feedback* van een inverterende opamp. Die heeft een vaste ingangscondensator $C_i$ en een $50 "kHz"$-sinus als ingang $V_i$. De verhouding van feedback- en ingangsimpedantie geeft:

$ V_o / V_i = - Z_f / Z_i = - (1 / (j omega C_x)) / (1 / (j omega C_i)) = - C_i / C_x quad arrow.r.double quad |V_o / V_i| = C_i / C_x $

met $Z_f$ en $Z_i$ de feedback- en ingangsimpedantie [$Omega$] en $omega = 2 pi f$ de hoekfrequentie [rad/s] bij $f = 50 "kHz"$.

Omdat $C_x$ in de noemer staat, komt de afstand $x$ in de teller terecht en wordt de uitgangsspanning exact lineair in $x$.

#frm(
  "Capacitieve sensor in de feedback",
  $|V_o| = (C_i V_i) / (epsilon_0 epsilon_r A) x = K x$,
  [Door $C_x$ in de feedback van een opamp te zetten, wordt de uitgangsspanning lineair in de afstand $x$.],
)

met $V_i$ en $V_o$ de amplitude van de $50 "kHz"$-ingangsspanning en van de uitgangsspanning [V], $C_i$ de vaste ingangscondensator [F], $x$ de afstand tussen de platen [m], $A$ de plaatoppervlakte [m#super[2]] en $K$ de gevoeligheid [V/m].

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
  caption: [Enkelvoudige sensor $C_x$ in de opamp-feedback],
  label: <fig:L7-enkelvoudig>,
)

== Differentiële condensator <sec:cap-differentieel>

De enkelvoudige sensor is wel lineair, maar blijft gevoelig voor $C_i$, de plaatoppervlakte $A$ en de permittiviteit $epsilon_r$. Vocht of temperatuur veranderen $C_i$ en $epsilon_r$ en verstoren dus de meting. Een eenvoudige kalibratie lost dat niet op, omdat die invloeden sterk gekoppeld zijn en tijdens het meten blijven verlopen. Een *differentiële condensator* lost dat op.

=== Principe <sec:cap-diff-principe>

Bij een differentiële condensator hangt een beweegbare middenplaat tussen twee vaste platen. De rustafstand tussen de middenplaat en elke vaste plaat is $d$, dus de totale afstand tussen beide vaste platen is $2 d$ (@fig:L7-differentieel). Verschuift de middenplaat over een afstand $x$, dan krimpt de ene spleet tot $d - x$ en groeit de andere tot $d + x$:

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
  caption: [Differentiële condensator. De streeplijn toont de ruststand.],
  label: <fig:L7-differentieel>,
)

$ C_1 = (epsilon_0 epsilon_r A) / (d - x) quad quad C_2 = (epsilon_0 epsilon_r A) / (d + x) $

Elke capaciteit apart is niet lineair. Deel je hun verschil door hun som, dan vallen $epsilon_0$, $epsilon_r$ en $A$ weg en blijft een exact lineaire verhouding over:

$ (C_1 - C_2) / (C_1 + C_2) = (1 / (d - x) - 1 / (d + x)) / (1 / (d - x) + 1 / (d + x)) = ((d + x) - (d - x)) / ((d + x) + (d - x)) = x / d $

#frm(
  "Differentiële condensator",
  $x / d = (C_1 - C_2) / (C_1 + C_2)$,
  [Exact lineair en onafhankelijk van $epsilon_r$ en $A$, dus ook ongevoelig voor temperatuur en vocht tussen de platen.],
)

met $C_1$ en $C_2$ de capaciteit tussen de middenplaat en elke vaste plaat [F], $d$ de rustafstand van de middenplaat tot elke vaste plaat [m] (buitenplaten liggen op $2 d$) en $x$ de verplaatsing van de middenplaat [m].

=== In een brug <sec:cap-diff-brug>

Om de verhouding $(C_1 - C_2) / (C_1 + C_2)$ om te zetten in een spanning $V_o$, schakel je de sensor in een wisselspanningsbrug (@fig:L7-differentieel-brug). De linkertak bevat $C_1$ en $C_2$, en de rechtertak bevat twee gelijke vaste condensatoren $C_3 = C_4$ (in de praktijk trim je $C_3$ zodat $C_3 = C_4$ bij $x = 0$). Die rechtertak geeft de referentiespanning $V_i / 2$.

#figure(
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
  caption: [Halve brug met $C_1$, $C_2$ en vaste $C_3 = C_4$],
  label: <fig:L7-differentieel-brug>,
)

De capacitieve impedantie is $Z_C = 1 / (j omega C)$ en dus omgekeerd evenredig met $C$, zodat de kleinste capaciteit de grootste spanning krijgt. De spanningsdeler over beide takken geeft de uitgangsspanning $V_o$:

$ V_o = V_i (Z_(C_2) / (Z_(C_1) + Z_(C_2)) - Z_(C_4) / (Z_(C_3) + Z_(C_4))) $

Omdat $C_3 = C_4$, staat de rechtertak op $V_i / 2$:

$ V_o = V_i (Z_(C_2) / (Z_(C_1) + Z_(C_2)) - 1 / 2) $

Vervang elke impedantie $Z_C$ door $1 / (j omega C)$:

$ V_o = V_i ((1 / (j omega C_2)) / (1 / (j omega C_1) + 1 / (j omega C_2)) - 1 / 2) $

Vermenigvuldig teller en noemer van de breuk met $j omega C_1 C_2$:

$ V_o = V_i (C_1 / (C_1 + C_2) - 1 / 2) $

Zet beide termen op gelijke noemer en vereenvoudig de teller:

$ V_o = V_i (2 C_1 - (C_1 + C_2)) / (2 (C_1 + C_2)) $

$ V_o = V_i (C_1 - C_2) / (2 (C_1 + C_2)) $

Vul nu $(C_1 - C_2) / (C_1 + C_2) = x / d$ in voor deze *halve brug*:

$ V_o = V_i x / (2 d) $

met $V_i$ en $V_o$ de excitatie- en uitgangsspanning van de brug [V], $Z_(C_1)$ tot $Z_(C_4)$ de impedanties van de vier condensatoren [$Omega$], $C_1$ tot $C_4$ de capaciteiten van de vier condensatoren [F], $omega = 2 pi f$ de hoekfrequentie van de excitatie [rad/s] en $x$ en $d$ de verplaatsing en rustafstand van de middenplaat [m].

Vervang je $C_3$ en $C_4$ door een tweede, tegengesteld bewegende differentiële condensator ($C_3 = C_2$ en $C_4 = C_1$), dan krijg je een *volle brug*. Beide takken bewegen dan tegengesteld, waardoor het verschil verdubbelt:

$ V_"links" = V_i C_1 / (C_1 + C_2) = V_i (d + x) / (2 d) $

$ V_"rechts" = V_i C_3 / (C_3 + C_4) = V_i (d - x) / (2 d) $

$ V_o = V_"links" - V_"rechts" = V_i ((d + x) - (d - x)) / (2 d) = V_i (2 x) / (2 d) = V_i x / d $

#frm(
  "Differentiële condensator in een brug",
  $V_o = V_i / (2 d) x "(halve brug)" quad quad V_o = V_i / d x "(volle brug, 2x)"$,
  [De uitgang is exact lineair in de verplaatsing $x$.],
)

met $V_i$ en $V_o$ de excitatie- en uitgangsspanning van de brug [V], $x$ de verplaatsing van de middenplaat [m] en $d$ de rustafstand van de middenplaat tot elke vaste plaat [m] (buitenplaten liggen op $2 d$).

Een condensator laat geen gelijkstroom door. Daarom werkt de brug met een *AC-excitatie*. Toch meet de sensor zowel *statische* als *dynamische* verplaatsingen, omdat de excitatie zelf wisselt en niet de verplaatsing. Net als bij de LVDT (@sec:lvdt-fase) draait de fase $180 degree$ bij negatieve $x$. Een synchrone detector bepaalt daaruit de richting.

*Typische waarden:*
- excitatie: $50$ tot $100 "kHz"$
- bereik: $10^(-3)$ tot $10 "mm"$
- capaciteit: $1$ tot $100 "pF"$

#examenbox[Halve brug: $V_"exc" x \/ (2 d)$. Volle brug: $V_"exc" x \/ d$. Ook als een examenvraag $d$ de afstand tussen de buitenplaten noemt (in de cursus $2 d$), gebruikt de sleutel toch $V_"exc" x \/ d$. Zie @sec:ex-mc-capacitief.]

=== Eigenschappen <sec:cap-eigenschappen>

#grid(
  columns: (1.45fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    *Voordelen:*
    - *Kleine massa:* volgt snelle trillingen.
    - *Breed frequentiespectrum:* bruikbaar boven $1 "kHz"$.
    - *Lineair:* kleine hysteresis over het bereik.
    - *Statisch en dynamisch:* meet beide door de AC-excitatie.
    - *Lage temperatuurgevoeligheid:* beperkte drift met de temperatuur.

    *Nadelen:*
    - *AC-excitatie nodig:* gelijkstroom loopt niet door een condensator.
    - *Elektronica nodig:* vereist extra signaalverwerking.
    - *Hoge uitgangsimpedantie:* kleine stromen zijn ruisgevoelig.
    - *Beperkt temperatuurbereik:* niet voor hoge temperaturen.
  ],
  figure(
    image("assets/L7-kamstructuur.png", width: 92%),
    caption: [Kamstructuur in MEMS-accelerometer],
    label: <fig:L7-kamstructuur>,
  ),
)

Door de kleine massa volgt de plaat snelle trillingen, wat het brede frequentiebereik verklaart. Daardoor keert de differentiële condensator als kamstructuur (@fig:L7-kamstructuur) ook terug in MEMS-accelerometers (@ch:mems). De hoge uitgangsimpedantie geeft kleine stromen die ruisgevoelig zijn, dus plaats je de versterker best dicht bij de sensor en gebruik je goed afgeschermde bekabeling. Een laagdoorlaatfilter tegen die ruis is geen optie, omdat je daarmee ook de snelle trillingen wegfiltert waarvoor je de sensor net kiest.

Tegenover een inductieve sensor kies je capacitief voor snelle trillingen of niet-metalen. Bij hoge temperaturen kies je inductief.

== Lineaire capacitieve brugsensor <sec:cap-lineaire-brug>

Je kunt de platen ook langs elkaar laten schuiven in plaats van de afstand te veranderen. De tussenafstand $d$ blijft dan vast, terwijl de *overlappende oppervlakte* $A$ verandert. De capaciteit $C$ is daardoor van nature lineair in de verplaatsing $x$. Dit principe werkt ook voor grotere slaglengtes.

Twee bewegende platen ($P$, $Q$) schuiven langs vier vaste platen ($K$, $M$, $N$, $S$) in lucht ($epsilon_r approx 1$). Ze hebben lengte $L$, breedte $b$ en een vaste tussenafstand $d$. In de ruststand ($x = 0$) overlapt elke bewegende plaat over lengte $L / 2$ met elk van haar twee vaste platen (@fig:L7-lineaire-brug). Schuiven $P$ en $Q$ over $x$ naar rechts, dan groeien de overlappingen $K$-$P$ ($C_1$) en $Q$-$S$ ($C_3$) tot $L / 2 + x$. De overlappingen $N$-$Q$ ($C_2$) en $P$-$M$ ($C_4$) krimpen tot $L / 2 - x$:

#figure(
  image("assets/L7-lineaire-brug.png", width: 10.5cm),
  caption: [Opbouw lineaire capacitieve brugsensor],
  label: <fig:L7-lineaire-brug>,
)

$ C_1 = C_3 = (epsilon_0 b (L / 2 + x)) / d $

$ C_2 = C_4 = (epsilon_0 b (L / 2 - x)) / d $

Door de draadbruggen ($K$-$N$ en $M$-$S$) staat de excitatie $V_i$ tussen de twee vaste paren. In de volle brug (@fig:L7-lineaire-brug-schema) zijn de bewegende platen $P$ en $Q$ de twee uitgangsknopen:

#figure(
  fig-canvas(length: 0.85cm, {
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
)

De twee spanningsdelers geven:

$ V_P = V_i C_1 / (C_1 + C_4) = V_i (1 / 2 + x / L) $

$ V_Q = V_i C_2 / (C_2 + C_3) = V_i (1 / 2 - x / L) $

In het verschil $V_o = V_P - V_Q$ vallen $epsilon_0$, $b$ en $d$ weg, zodat de uitgang exact lineair is in $x$:

$ V_o = V_i ((1 / 2 + x / L) - (1 / 2 - x / L)) = V_i (2 x) / L $

#frm(
  "Lineaire capacitieve brugsensor",
  $V_o = V_i (2 x) / L$,
  [Vier capaciteiten in een volle brug, gevolgd door een synchrone detector voor het teken.],
)

met $V_i$ en $V_o$ de excitatie- en uitgangsspanning van de brug [V], $x$ de verplaatsing van de bewegende plaat [m] en $L$, $b$ en $d$ de lengte, de breedte en de vaste tussenafstand van de platen [m].

== Monopolaire capacitieve sensor <sec:cap-monopolair>

Soms kun je geen tweede condensatorplaat op het voorwerp monteren. Een *monopolaire* capacitieve sensor heeft daarom maar één elektrode, aangesloten via een coaxkabel. Die elektrode stuurt een elektrisch veld $E$ uit (@fig:L7-monopolair).

- *Geleidend doelobject:* het voorwerp verstoort $E$ en vormt zelf de tweede plaat voor contactloze afstandsmetingen.
  - typisch bereik: $50$ tot $100 thin mu"m"$
  - resolutie: $0.001 %$
- *Niet-geleidend materiaal:* het materiaal verandert $epsilon_r$ en verstoort $E$, om dikte of aanwezigheid te meten.

In tegenstelling tot inductieve naderingssensoren detecteer je zo ook niet-metalen en meet je door glas heen.

#figure(
  image("assets/L7-monopolair.png", width: 7.5cm),
  caption: [Monopolaire sensor met doel als tweede plaat],
  label: <fig:L7-monopolair>,
)

Zonder afscherming koppelt het veld $E$ ook met de behuizing en de coaxkabel. Dat geeft ongewenste *parasitaire capaciteiten*. Een *driven shield* lost dat op. Een buffer (spanningsvolger) houdt het scherm op precies dezelfde spanning als de elektrode (@fig:L7-driven-shield). Daardoor is het veld tussen elektrode en scherm nul ($E = 0$), zodat het veld van de elektrode enkel naar het doelobject loopt.

#figure(
  image("assets/L7-driven-shield.png", width: 9cm),
  caption: [Driven shield tegen parasitaire capaciteiten],
  label: <fig:L7-driven-shield>,
)

== Capacitieve array-sensor <sec:cap-array>

Voor druk- of aanraakgevoelige oppervlakken gebruik je een *capacitieve array-sensor*: een matrix van kruisende elektroden onder en boven een samendrukbaar diëlektricum. Druk je ergens, dan verkleint daar de plaatafstand $x$, waardoor de capaciteit $C$ van dat kruispunt stijgt. Zo weet je waar er gedrukt wordt.

Meer examenvragen over capacitieve sensoren staan met uitwerking bij de examenvragen (@ch:examenvragen).
