#import "../../school-template.typ": *

// BRON: Slides/12.pressure.pdf | Samenvatting DAQ p.55-58 | examenvragen 2016, 2017, 2019, 23-24, 25-26

= Druksensoren <ch:druk>

Bij een drukmeting zet een elastisch mechanisch element de druk om in een doorbuiging. Een elektrisch of optisch uitleesprincipe zet die doorbuiging om in een meetsignaal, en de drukreferentie bepaalt ten opzichte van wat je meet.

== Meetmethodes <sec:druk-methodes>

#concept(title: "Druk en referentie")[
  Een druksensor meet de druk $P$ ten opzichte van een referentie. Die referentie bepaalt het type: *absolute*, *relatieve (gage)* of *differentiële* druk.
]

#wrap-figure(
  image("assets/L12-druktypes.png", width: 8.6cm),
  caption: [Drie drukreferenties],
  label: <fig:L12-druktypes>,
  width: 8.6cm,
)[
  - *Absolute druk:* gemeten tegenover perfect vacuüm ($P_0 = 0 "Pa"$). Dit gebruik je wanneer de totale druk telt, onafhankelijk van schommelingen in de luchtdruk.
  - *Gage-druk:* gemeten tegenover de atmosferische druk ($P_0 = 101 thin 325 "Pa"$). Dit kies je meestal wanneer alleen het verschil met de omgevingslucht relevant is, zoals bij een band of drukvat.
  - *Differentiële druk:* het verschil $P_1 - P_2$ tussen twee punten (@fig:L12-druktypes). Dit gebruik je onder meer om het drukverlies of debiet over een vernauwing te meten.
]

Een elastisch element zet die druk $P$ om in een meetbare verplaatsing of rek (@fig:L12-principes). Een vlak of gegolfd membraan, capsule of balg buigt uit onder drukverschil, terwijl een gebogen *Bourdon-buis* bij stijgende druk rechter wordt.

#figure(
  image("assets/L12-principes.png", width: 10.5cm),
  caption: [Vlak (a) en gegolfd (b) membraan, capsule (c), balg (d), rechte buis (e) en Bourdon-buizen (f–i)],
  label: <fig:L12-principes>,
)

== Elektrische uitlezing <sec:druk-elektrisch>

Het elastische element zet de druk om in een doorbuiging of rek, en die moet je nog elektrisch uitlezen. De principes verschillen in wat er verandert, en dat bepaalt of je ook statische druk kunt meten:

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
    caption: [Piëzo-elektrische druksensor met membraan en kristal],
    label: <fig:L12-piezo>,
  ),
  [
    De druk $P$ duwt een membraan tegen een piëzokristal (@fig:L12-piezo), dat als *passieve* sensor een lading $Q$ afgeeft (@sec:piezo-effect). Het geheel vormt met de versterker een hoogdoorlaatfilter (@sec:piezo-circuit). Daardoor lekt de lading bij constante druk weg (@fig:L12-piezo-hoogdoorlaat) en meet je alleen *dynamische* druk, zoals explosies en schokgolven. Je kiest dit type wanneer je heel snelle drukpieken bij hoge temperatuur moet meten.

    *Kenmerken:*
    - *Bereik:* tot $50 "bar"$
    - *Temperatuur:* tot $560 degree"C"$ continu ($700 degree"C"$ kortstondig)

    *Nadelen:*
    - *Versterker:* ladingsversterker nodig
    - *Trillingen:* gevoelig voor ongewenste schokken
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
  caption: [Hoogdoorlaatgedrag: bij constante druk $P$ lekt $Q_o$ weg naar nul],
  label: <fig:L12-piezo-hoogdoorlaat>,
)

=== Capacitief <sec:druk-capacitief>

De druk $P$ buigt een geleidend membraan naar een vaste metalen plaat op keramiek of glas toe. Daardoor stijgt de capaciteit $C$ (@fig:L12-cap-opbouw links, @fig:L12-cap-keramiek a, @sec:cap-enkelvoudig). Het bereik loopt van vacuüm tot hoge druk. Een enkelvoudige sensor is wel temperatuurgevoelig, omdat thermische uitzetting en variaties in $epsilon_r$ de capaciteit verschuiven.

Dat los je op met twee condensatoren $C_1$ en $C_2$ rond het membraan in een *wisselspannings-Wheatstonebrug* (@fig:L12-cap-keramiek b, @sec:cap-diff-brug). In die differentiële opbouw vallen gemeenschappelijke temperatuureffecten en variaties van $epsilon_r$ weg, en meet de brug zowel statisch als dynamisch $P_1 - P_2$.

Tegen agressieve media zet je er een afscheidend membraan voor en vul je de tussenruimte met siliconenolie (@fig:L12-cap-opbouw rechts). De olie geeft de druk door aan het meetmembraan, terwijl het medium dat niet kan raken.

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L12-cap-opbouw.png", width: 100%),
    caption: [Enkelvoudig (links) en oliegevuld (rechts)],
    label: <fig:L12-cap-opbouw>,
  ),
  figure(
    image("assets/L12-cap-keramiek.png", width: 100%),
    caption: [(a) enkelvoudig $C_1$ en (b) differentieel $C_1, C_2$],
    label: <fig:L12-cap-keramiek>,
  ),
)

=== Membraan met rekstroken <sec:druk-membraan>

Een membraan met rekstroken meet druk $P$ via de rek $epsilon$ die de doorbuiging in het membraan geeft. De rekstroken (@ch:rekstroken-1) staan in een volle brug (@fig:L12-membraan, links). Ze liggen aan de rand en in het midden, omdat de spanning daar het grootst is.

#figure(
  image("assets/L12-membraan.png", width: 12.5cm),
  caption: [Ingeklemd membraan, spanningsverloop en strain gage rosette],
  label: <fig:L12-membraan>,
)

Een grotere druk $P$ geeft een grotere doorbuiging $y_c$ in het midden. Een dik, klein en stijf membraan buigt minder door, dus de dikte $t$, de straal $R$ en de elasticiteitsmodulus $E$ bepalen het verband.

#frm(
  "Doorbuiging van een ingeklemd membraan",
  $P = (16 E t^4) / (3 R^4 (1 - nu^2)) [y_c / t + 0.488 (y_c / t)^3]$,
  [De druk is evenredig met $y_c$ zolang de kubieke term klein blijft.],
)

met $P$ het drukverschil over het membraan [Pa], $E$ de elasticiteitsmodulus van het membraan [Pa], $t$ de dikte van het membraan [m], $R$ de straal van het membraan [m], $nu$ de constante van Poisson [-] en $y_c$ de doorbuiging in het midden [m].

Dat verband is alleen lineair bij kleine doorbuigingen, waarvoor de verhouding $y_c \/ t$ van middendoorbuiging tot *dikte* klein moet zijn (@fig:L12-membraan-doorbuiging). Bij kleine uitwijking ($y_c \/ t < 0.45$) buigt het membraan hoofdzakelijk: zijn neutrale middenvlak rekt nauwelijks op, zodat de terugstelkracht evenredig blijft met $y_c$ en de eerste term overheerst.

Doordat de rand stevig is ingeklemd, kan het materiaal niet naar binnen schuiven. Wordt de doorbuiging groter ten opzichte van de dikte $t$, dan moet het hele middenvlak dus mee *uitrekken* als een strak gespannen trommelvel. Die extra membraanspanning verzet zich sterk tegen verdere doorbuiging en groeit met $(y_c \/ t)^3$. Het membraan wordt stijver, waardoor dezelfde druktoename steeds minder extra doorbuiging geeft.

De kubieke term bereikt $10 %$ van de lineaire term bij:
$ 0.488 (y_c / t)^2 = 0.10 quad => quad y_c / t approx 0.45 = 45 % $

#figure(
  fig-canvas(length: 0.96cm, {
    import cetz.draw: *
    // --- Deel 1: Doorsnede ingeklemd membraan onder druk P ---
    let xL = 1.1
    let xR = 8.9
    let xC = 5.0
    let hR = 3.9
    let y0 = 5.15
    let ht = 0.14
    let yc = 1.45

    // Inklemmingen links en rechts
    rect((0.3, 4.15), (xL, 6.15), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)
    rect((xR, 4.15), (9.7, 6.15), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)
    for i in range(6) {
      let yy = 4.3 + i * 0.31
      line((0.3, yy), (0.65, yy + 0.25), stroke: 0.5pt + slate)
      line((0.65, yy - 0.05), (xL, yy + 0.25), stroke: 0.5pt + slate)
      line((xR, yy), (9.35, yy + 0.25), stroke: 0.5pt + slate)
      line((9.35, yy - 0.05), (9.7, yy + 0.25), stroke: 0.5pt + slate)
    }

    // Onbelaste dikte als stippellijn
    line((xL, y0 - ht), (xR, y0 - ht), stroke: (paint: slate, thickness: 0.65pt, dash: "dashed"))
    line((xL, y0 + ht), (xR, y0 + ht), stroke: (paint: slate, thickness: 0.65pt, dash: "dashed"))

    // Dikte t aanduiding rechts naast de inklemming
    line((xR, y0 - ht), (10.18, y0 - ht), stroke: 0.55pt + slate)
    line((xR, y0 + ht), (10.18, y0 + ht), stroke: 0.55pt + slate)
    line((10.05, y0 - ht - 0.42), (10.05, y0 - ht), mark: (end: "stealth", fill: slate, scale: 0.35), stroke: 0.7pt + slate)
    line((10.05, y0 + ht + 0.42), (10.05, y0 + ht), mark: (end: "stealth", fill: slate, scale: 0.35), stroke: 0.7pt + slate)
    content((10.45, y0), anchor: "west", text(size: 8.5pt, fill: slate)[$t$])

    // Doorbuigingsprofiel ingeklemde ronde plaat: y(xi) = yc * (1 - xi^2)^2
    let pts-top = range(0, 61).map(i => {
      let xi = -1.0 + 2.0 * i / 60
      let w = 1.0 - xi * xi
      (xC + xi * hR, y0 + yc * w * w + ht)
    })
    let pts-bot = range(0, 61).map(i => {
      let j = 60 - i
      let xi = -1.0 + 2.0 * j / 60
      let w = 1.0 - xi * xi
      (xC + xi * hR, y0 + yc * w * w - ht)
    })
    line(..pts-top, ..pts-bot, close: true, fill: schoolGray.lighten(72%), stroke: 0.6pt + slate)

    // Bovenzijde kleuren: hol = druk/stuik (blauw), bol = trek/rek (rood).
    // Buigpunten op |xi| = 1/sqrt(3) ≈ 0.577.
    let seg-left = range(0, 14).map(i => {
      let xi = -1.0 + 0.423 * i / 13
      let w = 1.0 - xi * xi
      (xC + xi * hR, y0 + yc * w * w + ht)
    })
    let seg-mid = range(0, 29).map(i => {
      let xi = -0.577 + 1.154 * i / 28
      let w = 1.0 - xi * xi
      (xC + xi * hR, y0 + yc * w * w + ht)
    })
    let seg-right = range(0, 14).map(i => {
      let xi = 0.577 + 0.423 * i / 13
      let w = 1.0 - xi * xi
      (xC + xi * hR, y0 + yc * w * w + ht)
    })
    line(..seg-left, stroke: 2.3pt + schoolBlue)
    line(..seg-mid, stroke: 2.3pt + schoolRed)
    line(..seg-right, stroke: 2.3pt + schoolBlue)

    // Rekstrookjes op het oppervlak
    let pad(xi, kleur) = {
      let w = 1.0 - xi * xi
      let xx = xC + xi * hR
      let yy = y0 + yc * w * w + ht
      rect((xx - 0.16, yy + 0.02), (xx + 0.16, yy + 0.12), fill: kleur, stroke: none)
    }
    pad(-0.84, schoolBlue)
    pad(0.84, schoolBlue)
    pad(-0.18, schoolRed)
    pad(0.18, schoolRed)

    // Labels rek (trek) en stuik (druk)
    content((xC, 7.65), text(size: 8pt, weight: "bold", fill: schoolRed)[midden (bol, convex): rek / trek ($+$)])
    content((xC, 7.12), text(size: 7.5pt, fill: schoolRed)[strookjes 2, 4 ($+$)])
    content((2.0, 6.52), text(size: 7.5pt, weight: "bold", fill: schoolBlue)[rand (hol):\ stuik / druk ($-$)])
    content((8.0, 6.52), text(size: 7.5pt, weight: "bold", fill: schoolBlue)[rand (hol):\ stuik / druk ($-$)])
    content((1.72, 5.92), text(size: 7pt, fill: schoolBlue)[1 ($-$)])
    content((8.28, 5.92), text(size: 7pt, fill: schoolBlue)[3 ($-$)])

    // Middendoorbuiging y_c
    line((xC, y0), (xC, y0 + yc), mark: (start: "stealth", end: "stealth", fill: schoolOrange, scale: 0.42), stroke: 1.1pt + schoolOrange)
    content((xC + 0.42, y0 + yc * 0.48), anchor: "west", text(size: 8.5pt, weight: "bold", fill: schoolOrange)[$y_c$])

    // Drukpijlen P van onder
    for xx in (2.2, 3.6, 5.0, 6.4, 7.8) {
      line((xx, 3.88), (xx, 4.68), mark: (end: "stealth", fill: schoolBlue, scale: 0.42), stroke: 1.0pt + schoolBlue)
    }
    content((xC, 3.45), text(size: 8pt, fill: schoolBlue)[drukverschil $P$])

    // --- Deel 2: Grafiek en schaal van y_c / t (0–45 % lineair) ---
    let gx0 = 1.1
    let gxW = 7.8
    let gy0 = 0.45
    let gyH = 1.95
    let fmax = 1.6
    let x45 = gx0 + 0.45 * gxW

    // Achtergrondvlakken lineair vs niet-lineair
    rect((gx0, gy0), (x45, gy0 + gyH), fill: schoolGreen.lighten(86%), stroke: none)
    rect((x45, gy0), (gx0 + gxW, gy0 + gyH), fill: schoolOrange.lighten(88%), stroke: none)
    line((x45, gy0), (x45, gy0 + gyH), stroke: (paint: schoolOrange, thickness: 0.85pt, dash: "dashed"))

    // Assen
    line((gx0, gy0), (gx0 + gxW + 0.35, gy0), mark: (end: "stealth", fill: slate, scale: 0.42), stroke: 0.8pt + slate)
    line((gx0, gy0), (gx0, gy0 + gyH + 0.2), mark: (end: "stealth", fill: slate, scale: 0.42), stroke: 0.8pt + slate)
    content((gx0 + gxW + 0.5, gy0), anchor: "west", text(size: 8pt, fill: slate)[$y_c \/ t$])
    content((gx0 - 0.35, gy0 + gyH + 0.08), anchor: "east", text(size: 8pt, fill: slate)[$P$])

    // Ticks op x-as
    for (u, lbl) in ((0.0, [0 %]), (0.25, [25 %]), (0.45, [45 %]), (0.75, [75 %]), (1.0, [100 %])) {
      let xx = gx0 + u * gxW
      line((xx, gy0 - 0.08), (xx, gy0 + 0.08), stroke: 0.7pt + slate)
      content((xx, gy0 - 0.36), text(size: 7pt, fill: slate)[#lbl])
    }

    // Lineaire curve (enkel buiging) en echte curve (met uitrekking)
    line((gx0, gy0), (gx0 + gxW, gy0 + 1.0 / fmax * gyH), stroke: (paint: slate, thickness: 1.0pt, dash: "dashed"))
    let curve-pts = range(0, 41).map(i => {
      let u = i / 40.0
      let fv = u + 0.488 * u * u * u
      (gx0 + u * gxW, gy0 + fv / fmax * gyH)
    })
    line(..curve-pts, stroke: 1.6pt + schoolBlue)
    circle((x45, gy0 + (0.45 + 0.488 * 0.45 * 0.45 * 0.45) / fmax * gyH), radius: 0.09, fill: schoolOrange, stroke: none)

    // Labels bij grafiek
    content(((gx0 + x45) / 2, gy0 + gyH + 0.28), text(size: 7.5pt, weight: "bold", fill: schoolGreen)[Lineair (0–45 %)])
    content(((x45 + gx0 + gxW) / 2, gy0 + gyH + 0.28), text(size: 7.5pt, weight: "bold", fill: schoolOrange)[Niet-lineair ($>$ 45 %)])
    content((6.65, 2.02), anchor: "east", text(size: 7pt, fill: schoolBlue)[met uitrekking])
    content((7.45, 0.92), text(size: 7pt, fill: slate)[enkel buiging])
  }),
  caption: [Doorbuiging van een ingeklemd membraan met $y_c$ en dikte $t$ (boven), en het lineaire gebied $0$–$45 %$ voor $y_c \/ t$ (onder)],
  label: <fig:L12-membraan-doorbuiging>,
)

De mechanische spanning $S$ in het membraan hangt af van de afstand $r$ tot het midden. Ze heeft een radiale component $S_r$ en een tangentiële component $S_t$:

#frm(
  "Radiale en tangentiële spanning",
  $S_r = (3 P R^2 nu) / (8 t^2) [(1 / nu + 1) - (3 / nu + 1) (r / R)^2] \  S_t = (3 P R^2 nu) / (8 t^2) [(1 / nu + 1) - (1 / nu + 3) (r / R)^2]$,
  [Het membraan staat onder trek in het midden en onder druk aan de rand.],
)

met $S_r$ de radiale spanning [Pa], $S_t$ de tangentiële spanning [Pa] en $r$ de afstand tot het midden van het membraan [m].

In het midden ($r = 0$) zijn $S_r$ en $S_t$ gelijk en positief, dus daar staat het membraan onder trek (*convex*). Aan de rand ($r = R$) zijn beide negatief, dus daar staat het onder druk (*concave*). Vul je $r = R$ in de bovenstaande formules in, dan volgen aan de rand van het ingeklemde membraan:

$ S_r = - (3 P R^2) / (4 t^2) quad quad S_t = - (3 nu P R^2) / (4 t^2) $

De radiale spanning aan de rand is in grootte een factor $1 \/ nu$ groter dan de tangentiële. Daarom liggen strookjes 1 en 3 *radiaal aan de rand* (compressie, $-Delta R$). Strookjes 2 en 4 liggen *tangentieel in het midden* (trek, $+Delta R$). Hoewel $S_r = S_t$ geldt in het centrum, legt men ze tangentiaal als boogjes of spiralen zodat ze netjes naast elkaar passen en eenvoudiger te etsen of monteren zijn. Zo zitten $+Delta R$ en $-Delta R$ op één membraan en vormen ze een volle brug.

Een *strain gage rosette* zet de vier strookjes samen op één rond folie (@fig:L12-membraan, rechts). De waaiers langs de rand meten de radiale rek, en de spiralen in het midden de tangentiële rek. De aansluitpunten I tot VI verbinden ze tot een brug. De uitgangsspanning $e_0$ van die brug is evenredig met de druk $P$ en hangt ook af van de excitatiespanning $E_("ex")$.

#frm(
  "Uitgang van een rosette-druksensor",
  $e_0 / E_("ex") = 820 (P R^2 (1 - nu^2)) / (E t^2) quad ["mV/V"]$,
  [De constante $820$ hoort bij deze rosette-geometrie.],
)

met $t$ de dikte van het membraan [m] (let op: niet van de rosette-film; $P$, $R$, $nu$ en $E$ zijn dezelfde als bij de drukformule hierboven).

#examenbox[De verplaatsing is enkel evenredig met de druk bij een kleine verhouding verplaatsing\/*dikte* ($y_c \/ t$), niet verplaatsing\/diameter. Oefenvraag: zie @sec:ex-mc-druk.]

=== Piëzoresistief <sec:druk-piezoresistief>

Een *piëzoresistieve* druksensor diffundeert p-type weerstanden rechtstreeks in een n-type siliciummembraan, met $+$ in het midden (trek) en $-$ aan de rand (druk) (@fig:L12-piezores-schijf). Door de hoge gage factor ($"GF" > 100$, @sec:gf-materialen) is de sensor heel gevoelig. Hier verandert een weerstand $R$ en wordt geen lading opgewekt. Er kan dus niets weglekken: zolang de druk aanhoudt, blijft de brug uit evenwicht. Daarom meet deze sensor *ook statische druk*. Een ladingsversterker hoort enkel bij piëzo-*elektrische* sensoren.

In @fig:L12-piezores-brug tonen de pijltjes welke brugweerstanden stijgen en welke dalen. Vier regelweerstanden stellen de schakeling in:
- *Zero:* twee regelweerstanden onder de brug brengen de brug in evenwicht bij druk nul.
- *Null:* telt via een buffer een regelbare spanning bij $V_o$ op om het nulpunt te verschuiven.
- *Gain:* regelt de versterking van de instrumentatieversterker.
- *TC (Gage Factor):* compenseert in de voeding de temperatuurgevoeligheid van de gage factor.

#grid(
  columns: (1fr, 1.35fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L12-piezores-schijf.png", width: 80%),
    caption: [Siliciumschijf met gediffundeerde weerstanden],
    label: <fig:L12-piezores-schijf>,
  ),
  figure(
    image("assets/L12-piezores-brug.png", width: 98%),
    caption: [Brug met instrumentatieversterker en Zero/Gain/Null],
    label: <fig:L12-piezores-brug>,
  ),
)

#examenbox[Herken het schema in @fig:L12-piezores-brug als piëzoresistieve druksensor met instrumentatieversterker (@sec:sc-inamp). Je hoeft het niet zelf te tekenen.]

=== Silicium-micromachined <sec:druk-silicium>

Bij een *silicon micromachined* chip wordt het membraan gericht uit silicium geëtst rond een verdikt midden (*center boss*), met binnen- en buitenweerstanden. Silicium is vrijwel perfect elastisch (nauwelijks hysterese) en sterker dan staal, en de chip past rechtstreeks op een printplaat. Dat stijve middenstuk concentreert de rek in de dunne randzones en houdt het membraan vlakker bij doorbuiging, wat de lineariteit verbetert.

*Opbouw (@fig:L12-silicium-opbouw, @sec:mems-druk):*
- *Anodic bonding:* lijmloze verbinding (*silicon-to-glass anodic bonding*) op de glasdrager.
- *Back-side pressure inlet:* druk komt aan de achterkant binnen via een gat in de glasdrager.
- *Bond wires:* verbinden de weerstanden met de aansluitingen.
- *Die attach material:* kleeft het geheel in de behuizing.

#figure(
  image("assets/L12-silicium-opbouw.png", width: 12cm),
  caption: [Silicium-drukchip op glasdrager in behuizing],
  label: <fig:L12-silicium-opbouw>,
)

=== Optisch <sec:druk-optisch>

Een plaatje (_vane_) op het membraan schuift in de lichtbundel van een led naar een *meetfotodiode* (@fig:L12-optisch). Bij kleine verhoudingen $y_c \/ t$ verandert de uitgangsspanning lineair met de druk. Een tweede *referentiefotodiode* meet de lichtsterkte van de led zelf. Door beide signalen te delen (*ratiometrische meting*) valt de veroudering van de led weg. Doordat er geen elektrische stroom door het meetpunt loopt, is de meting volledig elektrisch geïsoleerd. Dat maakt de sensor geschikt voor medische toepassingen en explosiegevaarlijke omgevingen.

#figure(
  image("assets/L12-optisch.png", width: 13cm),
  caption: [Led, referentie- en meetfotodiode],
  label: <fig:L12-optisch>,
)

In een *null-balance pressure transducer* gebruikt een terugkoppelingslus het optische foutsignaal om het membraan op zijn nulstand te houden. Daardoor vallen doorbuiging en niet-lineariteit weg.

Glasvezeluitvoeringen hebben een *Fabry-Pérot-holte*, een kleine spleet tussen het vezeluiteinde en het membraan. Het licht weerkaatst aan beide kanten van die spleet, en de twee weerkaatsingen versterken of verzwakken elkaar (*optische interferentie*). De druk verandert de diepte van de spleet, dus verandert de interferentie mee.

*Voordelen glasvezel:*
- *Veiligheid:* intrinsiek veilig (explosiegevaarlijke zones)
- *Stoorongevoelig:* immuun voor EMI en bliksem
- *Stabiliteit:* driftvrij
- *Afstand:* kabel tot $3 "km"$ (uitleeselektronica ver weg)

Meer oefenvragen over druksensoren staan in @ch:examenvragen.
