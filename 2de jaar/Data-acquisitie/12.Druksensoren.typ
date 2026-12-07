#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/12.pressure.pdf | Samenvatting DAQ p.55-58 | examenvragen 2016, 2017, 2019, 23-24, 25-26

= Druksensoren <ch:druk>

Dit hoofdstuk behandelt drukmetingen: eerst de mogelijke drukreferences en elastische mechanische elementen, daarna de elektrische en optische uitleesprincipes die de doorbuiging omzetten in een meetsignaal.

== Meetmethodes <sec:druk-methodes>

#concept(title: "Druk en referentie")[
  Een druksensor meet de druk $P$ ten opzichte van een referentie. Die referentie bepaalt het type: *absolute*, *relatieve (gage)* of *differentiële* druk.
]

*Absolute druk* meet tegenover perfect vacuüm ($P_0 = 0 "Pa"$), *gage-druk* tegenover de atmosferische druk ($P_0 = 101 thin 325 "Pa"$), en *differentiële druk* het verschil $P_1 - P_2$ tussen twee punten. Een elastisch element zet die druk $P$ om in een meetbare verplaatsing of rek: een vlak of gegolfd membraan, capsule of balg buigt of zet uit onder drukverschil, terwijl een gebogen *Bourdon-buis* zich bij stijgende druk probeert recht te strekken.

#grid(
  columns: (1.05fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L12-druktypes.png", width: 95%),
    caption: [Absolute, gage- en differentiële drukmeting (slide 2)],
    label: <fig:L12-druktypes>,
  ),
  figure(
    image("assets/L12-principes.png", width: 95%),
    caption: [Elastische elementen die druk in beweging omzetten (slide 3)],
    label: <fig:L12-principes>,
  ),
)

== Elektrische uitlezing <sec:druk-elektrisch>

De doorbuiging of rek van het elastische element wordt met verschillende elektrische (en een optische) technieken omgezet in een uitgangssignaal. Onderstaande tabel vat de zes principes uit de volgende subsecties samen.

#table(
  columns: (auto, 1fr, 1.3fr),
  align: (left, left, left),
  table.header([*Principe*], [*Wat verandert*], [*Statische druk?*]),
  [Piëzo-elektrisch (@sec:druk-piezo)], [lading $Q$ van een kristal], [nee, de lading lekt weg (@sec:piezo-circuit)],
  [Capacitief (@sec:druk-capacitief)], [capaciteit $C$ tussen membraan en vaste plaat], [ja, met AC-excitatie (@ch:capacitief)],
  [Membraan met rekstroken (@sec:druk-membraan)], [weerstand $R$ van gelijmde rekstrookjes], [ja, volle brug op het membraan],
  [Piëzoresistief (@sec:druk-piezoresistief)], [weerstand $R$ van gediffundeerde strookjes], [ja, een brug leest ook DC uit],
  [Silicium-micromachined (@sec:druk-silicium)], [weerstand $R$ rond *center boss* in geëtst membraan], [ja, geïntegreerde brug],
  [Optisch (@sec:druk-optisch)], [licht op een fotodiode / interferentie], [ja, ook als null-balance-transducer],
)

=== Piëzo-elektrisch <sec:druk-piezo>

#grid(
  columns: (1fr, 1.25fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L12-piezo.png", width: 85%),
    caption: [Piëzo-elektrische druksensor: membraan, kristal en basis (slide 4)],
    label: <fig:L12-piezo>,
  ),
  [
    De druk $P$ duwt een membraan tegen een piëzokristal, dat als *passieve* sensor een lading $Q$ afgeeft (@sec:piezo-effect). Omdat het geheel met de versterker een hoogdoorlaatfilter vormt (@sec:piezo-circuit), lekt de lading bij constante druk weg (@fig:L12-piezo-hoogdoorlaat) en meet je alleen *dynamische* druk (explosies, schokgolven). De sensor verdraagt hoge druk en temperatuur (bv. $50 "bar"$ tot $560 degree"C"$ continu en $700 degree"C"$ kortstondig), maar vraagt een ladingsversterker en is gevoelig voor trillingen.
  ],
)

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    // Verticale hulplijnen bij de druksprongen
    line((2.7, 0.05), (2.7, 4.65), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
    line((6.3, 0.05), (6.3, 4.65), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))

    // --- Bovenste grafiek: Druk P(t) ---
    let yP0 = 3.25
    line((1.5, yP0), (10.1, yP0), mark: (end: "stealth", fill: slate, scale: 0.45), stroke: 0.8pt + slate)
    line((1.5, yP0 - 0.15), (1.5, 4.95), mark: (end: "stealth", fill: slate, scale: 0.45), stroke: 0.8pt + slate)
    content((1.3, 4.8), anchor: "east", text(size: 8.5pt, weight: "bold", fill: schoolBlue)[$P$])
    content((1.3, yP0), anchor: "east", text(size: 7.5pt, fill: slate)[$0$])
    content((10.25, yP0), anchor: "west", text(size: 8pt, fill: slate)[$t$])

    line(
      (1.5, yP0), (2.7, yP0), (2.7, 4.45), (6.3, 4.45), (6.3, yP0), (9.9, yP0),
      stroke: 1.6pt + schoolBlue,
    )
    content((4.5, 4.72), text(size: 7.5pt, fill: schoolBlue)[constante (statische) druk])

    // --- Onderste grafiek: Uitgangslading Q_o(t) ---
    let yQ0 = 1.2
    let tau_val = 0.78
    line((1.5, yQ0), (10.1, yQ0), mark: (end: "stealth", fill: slate, scale: 0.45), stroke: 0.8pt + slate)
    line((1.5, 0.0), (1.5, 2.65), mark: (end: "stealth", fill: slate, scale: 0.45), stroke: 0.8pt + slate)
    content((1.3, 2.5), anchor: "east", text(size: 8.5pt, weight: "bold", fill: schoolRed)[$Q_o$])
    content((1.3, yQ0), anchor: "east", text(size: 7.5pt, fill: slate)[$0$])
    content((10.25, yQ0), anchor: "west", text(size: 8pt, fill: slate)[$t$])

    let decay-pos = range(0, 61).map(i => {
      let x = 2.7 + i / 60 * 3.6
      (x, yQ0 + 1.15 * calc.exp(-(x - 2.7) / tau_val))
    })
    let y-at-drop = yQ0 + 1.15 * calc.exp(-3.6 / tau_val)
    let decay-neg = range(0, 61).map(i => {
      let x = 6.3 + i / 60 * 3.5
      (x, yQ0 + (y-at-drop - 1.15 - yQ0) * calc.exp(-(x - 6.3) / tau_val))
    })
    line((1.5, yQ0), (2.7, yQ0), ..decay-pos, ..decay-neg, stroke: 1.6pt + schoolRed)
    content((4.75, 2.15), text(size: 7.5pt, fill: schoolRed)[lading lekt weg ($tau = R C_T$)])
    content((8.25, 0.52), text(size: 7.5pt, fill: schoolRed)[druk valt weg])
  }),
  caption: [Hoogdoorlaatgedrag van een piëzo-elektrische druksensor: bij constante druk $P$ zakt de uitgangslading $Q_o$ weg naar nul],
  label: <fig:L12-piezo-hoogdoorlaat>,
)

=== Capacitief <sec:druk-capacitief>

De druk $P$ buigt een geleidend membraan naar een vaste metalen plaat op keramiek of glas toe, waardoor de capaciteit $C$ stijgt (@sec:cap-enkelvoudig). Het bereik loopt van vacuüm tot hoge druk, maar een enkelvoudige sensor is temperatuurgevoelig (thermische uitzetting en variaties in $epsilon_r$ verschuiven de capaciteit). Dat los je op door een *differentiële* opbouw met twee condensatoren $C_1$ en $C_2$ rond het membraan in een *wisselspannings-Wheatstonebrug* te schakelen (@sec:cap-diff-brug): gemeenschappelijke temperatuureffecten vallen daarin weg en de brug meet het drukverschil $P_1 - P_2$. Een afscheidend membraan met siliconenolie beschermt het meetmembraan tegen agressieve media.

#figure(
  image("assets/L12-cap-opbouw.png", width: 95%),
  caption: [Capacitief membraan (links) en uitvoering met siliconenolie (rechts) (slide 6)],
  label: <fig:L12-cap-opbouw>,
)

#figure(
  image("assets/L12-cap-keramiek.png", width: 7cm),
  caption: [(a) enkelvoudig $C_1$ en (b) differentieel $C_1, C_2$ (slide 8)],
  label: <fig:L12-cap-keramiek>,
)

=== Membraan met rekstroken <sec:druk-membraan>

Een membraan met rekstroken meet druk $P$ via de rek $epsilon$ die de doorbuiging in het membraan geeft. De rekstroken (@ch:rekstroken-1) staan in een volle brug. Ze liggen aan de rand en in het midden, omdat de spanning daar het grootst is.

#figure(
  image("assets/L12-membraan.png", width: 8.0cm),
  caption: [Ingeklemd membraan met strookjes 1 tot 4, spanningsverloop en strain gage rosette (slide 12)],
  label: <fig:L12-membraan>,
)

Een grotere druk $P$ geeft een grotere doorbuiging $y_c$ in het midden. Een dik, klein en stijf membraan buigt minder door, dus de dikte $t$, de straal $R$ en de elasticiteitsmodulus $E$ bepalen het verband.

#frm(
  "Doorbuiging van een ingeklemd membraan",
  $P = (16 E t^4) / (3 R^4 (1 - nu^2)) [y_c / t + 0.488 (y_c / t)^3]$,
  [De druk is evenredig met $y_c$ zolang de kubieke term klein blijft.],
)

met:
- $P$ --- drukverschil over het membraan [Pa]
- $E$ --- elasticiteitsmodulus van het membraan [Pa]
- $t$ --- dikte van het membraan [m]
- $R$ --- straal van het membraan [m]
- $nu$ --- constante van Poisson [-]
- $y_c$ --- doorbuiging in het midden [m]

Het verband tussen $P$ en $y_c$ is alleen lineair bij een kleine doorbuiging, waarvoor een kleine verhouding $y_c \/ d$ geldt (met $d$ de diameter van het membraan). Wordt de doorbuiging groot, dan wordt het ingeklemde membraan niet alleen gebogen maar ook mee uitgerekt, waardoor het stijver wordt en de kubieke term $(y_c / t)^3$ meetelt.

De spanning $S$ in het membraan hangt af van de afstand $r$ tot het midden. Ze heeft een radiale component $S_r$ en een tangentiële component $S_t$.

#frm(
  "Radiale en tangentiële spanning",
  $S_r = (3 P R^2 nu) / (8 t^2) [(1 / nu + 1) - (3 / nu + 1) (r / R)^2] \  S_t = (3 P R^2 nu) / (8 t^2) [(1 / nu + 1) - (1 / nu + 3) (r / R)^2]$,
  [Het membraan staat onder trek in het midden en onder druk aan de rand.],
)

met:
- $S_r$ --- radiale spanning [Pa]
- $S_t$ --- tangentiële spanning [Pa]
- $r$ --- afstand tot het midden van het membraan [m]

In het midden ($r = 0$) zijn $S_r$ en $S_t$ gelijk en positief, dus daar staat het membraan onder trek ("convex" in de figuur). Aan de rand ($r = R$) zijn beide negatief, dus daar staat het onder druk ("concave"). Vult men $r = R$ in de bovenstaande formules in, dan volgen aan de rand van het ingeklemde membraan:

$ S_r = - (3 P R^2) / (4 t^2) quad quad S_t = - (3 nu P R^2) / (4 t^2) $

De radiale spanning aan de rand is een factor $1 \/ nu$ groter dan de tangentiële. Daarom liggen strookjes 1 en 3 *radiaal aan de rand* (compressie, $-Delta R$). Strookjes 2 en 4 liggen *tangentieel in het midden* (trek, $+Delta R$). Zo zitten $+Delta R$ en $-Delta R$ op één membraan en vormen ze een volle brug.

Een strain gage rosette zet de strookjes samen op één drager. De uitgangsspanning $e_0$ van die brug is evenredig met de druk $P$ en hangt ook af van de excitatiespanning $E_("ex")$.

#frm(
  "Uitgang van een rosette-druksensor",
  $e_0 / E_("ex") = 820 (P R^2 (1 - nu^2)) / (E t^2) quad ["mV/V"]$,
  [De constante $820$ hoort bij deze rosette-geometrie.],
)

met:
- $e_0$ --- uitgangsspanning van de brug [mV]
- $E_("ex")$ --- excitatiespanning [V]
- $P$ --- drukverschil over het membraan [Pa]
- $R$ --- straal van het membraan [m]
- $nu$ --- constante van Poisson [-]
- $E$ --- elasticiteitsmodulus van het membraan [Pa]
- $t$ --- dikte van het membraan, niet van de rosette-film [m]

#examenvraag("25-26 vraag 15", [Een druksensor op basis van de verplaatsing van het midden van een ingeklemd membraan ...],
  opties: (
    [heeft een verplaatsing evenredig met de wortel van de druk],
    [heeft een verplaatsing evenredig met de druk, enkel voor kleine verplaatsing\/*dikte*-verhoudingen],
    [heeft altijd een verplaatsing evenredig met de druk],
    [heeft een verplaatsing evenredig met de druk, enkel voor kleine verplaatsing\/*diameter*-verhoudingen],
  ),
  juist: "D",
)[Door de kubieke term in de drukformule is het verband alleen lineair voor kleine doorbuiging. De voorwaarde uit de cursus is een kleine verhouding $y_c \/ d$ met $d$ de *diameter* (D), niet de dikte (B).]

=== Piëzoresistief <sec:druk-piezoresistief>

Een *piëzoresistieve* druksensor diffundeert p-type weerstanden rechtstreeks in een n-type siliciummembraan. Door de hoge gage factor ($"GF" > 100$, @sec:gf-materialen) is de sensor heel gevoelig. Omdat de weerstand $R$ verandert in een Wheatstonebrug, meet deze sensor *ook statische druk* (een ladingsversterker hoort enkel bij piëzo-*elektrische* sensoren). De regelaars *Zero* en *Null* zetten het nulpunt juist, *Gain* regelt de versterking en een temperatuurcompensatieweerstand (TC) compenseert de temperatuurgevoeligheid van de gage factor.

#grid(
  columns: (1fr, 1.1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L12-piezores-schijf.png", width: 95%),
    caption: [Siliciumschijf met gediffundeerde weerstanden (slide 14)],
    label: <fig:L12-piezores-schijf>,
  ),
  figure(
    image("assets/L12-piezores-brug.png", width: 98%),
    caption: [Brug met instrumentatieversterker en Zero/Gain/Null (slide 15)],
    label: <fig:L12-piezores-brug>,
  ),
)

#examenbox[Herken het schema in @fig:L12-piezores-brug als piëzoresistieve druksensor met instrumentatieversterker (@sec:sc-inamp). Je hoeft het niet zelf te tekenen.]

=== Silicium-micromachined <sec:druk-silicium>

#grid(
  columns: (1.1fr, 1.25fr),
  gutter: 1em,
  align: horizon,
  [
    Anders dan bij de algemene piëzoresistieve sensor met vlak membraan hierboven, wordt bij een *silicon micromachined* chip het membraan gericht uit silicium geëtst rond een verdikt midden (*center boss*), met binnen- en buitenweerstanden. Dat stijve middenstuk concentreert de rek in de dunne randzones en houdt het membraan vlakker bij doorbuiging, wat de lineariteit verbetert. De chip zit via *silicon-to-glass anodic bonding* op een glasdrager met drukinlaat aan de achterkant (@sec:mems-druk).
  ],
  figure(
    image("assets/L12-silicium-opbouw.png", width: 95%),
    caption: [Silicium-drukchip op glasdrager in behuizing (slide 18)],
    label: <fig:L12-silicium-opbouw>,
  ),
)

=== Optisch <sec:druk-optisch>

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een plaatje (*vane*) op het membraan schuift in de lichtbundel van een led naar een *meetfotodiode* (lineair voor kleine $y_c \/ d$). Een tweede *referentiefotodiode* meet de lichtsterkte van de led zelf. Door beide signalen te delen (*ratiometrische meting*) valt de veroudering van de led weg. De meting is volledig elektrisch geïsoleerd. In een *null-balance pressure transducer* gebruikt een terugkoppelingslus het optische foutsignaal om het membraan op zijn nulstand te houden, zodat doorbuiging en niet-lineariteit wegvallen.

    Glasvezeluitvoeringen met een *Fabry-Pérot-holte* laten licht tussen het vezeluiteinde en het membraan weerkaatsen: wanneer druk de holtediepte verandert, verschuift de *optische interferentie* mee met de membraanuitwijking. Zulke sensoren zijn intrinsiek veilig, immuun voor EMI en bliksem, driftvrij en laten tot $3 "km"$ kabellengte toe.
  ],
  figure(
    image("assets/L12-optisch.png", width: 95%),
    caption: [Optische druksensor met led, referentie- en meetfotodiode (slide 19)],
    label: <fig:L12-optisch>,
  ),
)

Meer oefenvragen over druksensoren staan in @ch:examenvragen.
