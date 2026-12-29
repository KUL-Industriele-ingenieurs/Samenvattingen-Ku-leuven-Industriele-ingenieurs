#import "../../school-template.typ": *

// BRON: Samenvatting DAQ p.30-33 | studentensamenvattingen 2024-2025 en 1ste versie | examenvragen 2016, 2017, 25-26
// Geen slidedeck: voorbeeldexamen 25-26 vraag 9 vraagt dit wel.

= Optische encoders <ch:optisch>

Optische encoders vormen een extra hoofdstuk dat wel terugkomt op het examen (o.a. kwadratuur en Gray-code). Een optische encoder zet de hoekpositie $theta$ van een as om in elektrische signalen (pulsen of een digitale code) via een lichtbron, een draaiende schijf met afwisselend donkere en doorzichtige sectoren en een lichtdetector (@fig:LX-encoder-opbouw). Een *incrementele* encoder telt hoekveranderingen, terwijl een *absolute* encoder op elke hoek een unieke code leest.

#figure(
  image("assets/LX-encoder-opbouw.png", width: 11.5cm),
  caption: [Opbouw van een roterende optische encoder],
  label: <fig:LX-encoder-opbouw>,
)

== Incrementele encoder <sec:incrementele-encoder>

Een led schijnt door een draaiende schijf met afwisselend donkere en doorzichtige sectoren op een lichtsensor (@fig:LX-schijf). Na signaalconditionering geeft die een blokgolf: het aantal getelde pulsen geeft de draaihoek en de pulsfrequentie $f$ de snelheid.

Met één sensor ken je geen draairichting, omdat beide richtingen dezelfde pulstrein geven. Kan de as door de opbouw maar in één richting draaien (zoals bij een transportband), dan volstaat dat ene kanaal en spaar je kosten uit. Anders staat een tweede sensor een kwart periode ($90 degree$ faseverschuiving) verder, zodat de kanalen *A* en *B* in *kwadratuur* staan (@fig:LX-kwadratuur). Welk kanaal eerst schakelt geeft de richting: op een stijgende flank van A is B in de ene richting laag en in de andere hoog. Een derde uitgang, de *indexpuls Z*, geeft één puls per omwenteling om de teller te resetten; zodra de as na inschakelen langs Z draait, ken je ook de *absolute hoek*.

#grid(
  columns: (1fr, 1.25fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/LX-schijf.png", width: 96%),
    caption: [Schijf met lichtbronnen, sensoren, conditionering en teller],
    label: <fig:LX-schijf>,
  ),
  figure(
    image("assets/LX-kwadratuur.png", width: 100%),
    caption: [Kanalen A en B in kwadratuur],
    label: <fig:LX-kwadratuur>,
  ),
)

=== Resolutie en decodeermodes

Eén spleet op een schijf met $N$ spleten levert één periode met vier flanken (stijgend en dalend op A en B). De *mode* zegt hoeveel flanken de teller gebruikt; de tabel toont $N = 1000$.

#align(center, table(
  columns: 4,
  align: (center, left, center, center),
  table.header[*Mode*][*Getelde flanken*][*Tellen per omwenteling*][*Hoek per tel*],
  [1], [A stijgend], [1000], [$0","36 degree$],
  [2], [A stijgend en dalend], [2000], [$0","18 degree$],
  [4], [A en B, stijgend en dalend], [4000], [$0","09 degree$],
))

Mode 3 bestaat niet, omdat drie flanken ongelijk over de periode liggen (afwisselend een kwart en een halve periode), waardoor de hoek per tel niet constant zou zijn.

#frm(
  "Telwaarden per omwenteling",
  $N_"tel" = k N quad k in {1, 2, 4}$,
  [Het aantal tellen is het aantal spleten maal het modenummer.],
)

met $N_"tel"$ het aantal tellen per omwenteling [-], $N$ het aantal spleten op de schijf [-] en $k$ de modenummer, dus het aantal getelde flanken per periode [-].

De hoek per tel volgt door $360 degree$ over $N_"tel"$ te verdelen:

$ Delta theta = (360 degree) / N_"tel" $

Een hogere mode verkleint $Delta theta$ en verhoogt dus de resolutie, maar verandert de nauwkeurigheid van de schijf zelf niet. De resolutie loopt van 100 tot 65 000 stappen per omwenteling, met ongeveer 30 boogseconden nauwkeurigheid.

=== Beperkingen

De encoder meet enkel positieveranderingen en vraagt daarom een externe teller. Bij spanningsuitval gaat de telstand verloren, en vervuiling van de schijf of elektrische storing veroorzaken valse pulsen die zich in de teller opstapelen. Staat de schijf stil precies op de overgang tussen een doorzichtige en een donkere sector, dan schakelt een kleine trilling het signaal telkens aan en uit. De teller telt dan pulsen op zonder echte verplaatsing.

#examenbox[A en B in kwadratuur geven de richting, Z geeft één referentiepuls per omwenteling, waarmee je de *absolute hoek* kent zodra de as langs Z gedraaid is, en mode 3 bestaat niet, enkel 1, 2 en 4. Oefenvraag: zie @sec:ex-mc-optisch.]

== Absolute encoder <sec:absolute-encoder>

Wil je de positie direct na het inschakelen kennen zonder te tellen, dan gebruik je een *absolute encoder*. Die geeft op elke hoek een unieke $n$-bit code via $n$ concentrische sporen op de schijf, elk met een eigen lichtdetector (@fig:LX-absoluut). Kwadratuur, richtingsdetectie en modes 1, 2 en 4 horen daarom alleen bij de incrementele encoder.

De schijf wordt gecodeerd met een *Gray-code*, waarin per stap maar *één bit* verandert. Bij gewoon binair schakelen soms meerdere sporen tegelijk (bv. $011 arrow 100$), en omdat detectoren nooit exact gelijktijdig omschakelen, lees je dan even een foute tussenwaarde (zoals $111$ of $000$). Met Gray-code is de grootste overgangsfout hoogstens één positie.

De detectoren geven alleen licht of donker door. Daardoor verandert een kleine storing op het signaal de gelezen code niet.

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/LX-absoluut.png", width: 95%),
    caption: [Codeschijf met meerdere sporen],
    label: <fig:LX-absoluut>,
  ),
  table(
    columns: (auto, auto, auto),
    align: center,
    table.header[*Pos.*][*Binair*][*Gray*],
    [0], [000], [000],
    [1], [001], [001],
    [2], [010], [011],
    [3], [011], [010],
    [4], [100], [110],
  ),
)

*Voordelen:*
- precisie tot 16 bit
- fouten stapelen niet op
- relatief voordelig bij hoge precisie

*Nadelen:*
- temperatuurgevoelig
- schokgevoelig
- onder 10 bit bestaan goedkopere alternatieven

== Optische brug (vierkwadrantsensor) <sec:optische-brug>

Incrementele en absolute encoders meten enkel een hoek rond één as. Een *optische brug* (vierkwadrantsensor) meet in een vlak de 2D-positie $(x, y)$ van een lichtvlek, bijvoorbeeld zonlicht dat door een spiegel op de sensor wordt gefocust (@fig:LX-vierkwadrant). Ze heet een *brug* omdat ze, net als een elektrische meetbrug, geen losse spanning afleest maar telkens het verschil tussen twee tegenoverliggende fotodiodes vergelijkt.

#grid(
  columns: (1.2fr, 1.1fr),
  gutter: 1em,
  align: horizon,
  [
    De ronde sensor bestaat uit vier gelijke fotodiodes ($1$ boven, $2$ rechts, $3$ onder en $4$ links). Elke diode levert een spanning $V_1$ tot $V_4$ evenredig met het licht op haar kwadrant. Twee verschilversterkers vormen daaruit *twee verschilsignalen*:
    - *Horizontaal ($x$):* $V_2 - V_4$ (rechts min links). Schuift de vlek naar rechts, dan groeit $V_2$ en daalt $V_4$, dus wordt $V_2 - V_4 > 0$ (en negatief naar links).
    - *Verticaal ($y$):* $V_1 - V_3$ (boven min onder). Schuift de vlek omhoog, dan groeit $V_1$ en daalt $V_3$, dus wordt $V_1 - V_3 > 0$ (en negatief naar beneden).

    Staat de lichtvlek exact in het midden, dan krijgen alle vier diodes evenveel licht ($V_1 = V_2 = V_3 = V_4$) en zijn beide signalen nul.
  ],
  figure(
    image("assets/LX-vierkwadrant.png", width: 100%),
    caption: [Vierkwadrantensensor met twee verschilversterkers],
    label: <fig:LX-vierkwadrant>,
  ),
)

#frm(
  "Positie met een vierkwadrantsensor",
  $x prop V_2 - V_4 quad quad y prop V_1 - V_3$,
  [Twee verschilversterkers geven rechtstreeks de $x$- en $y$-uitwijking van de lichtvlek.],
)

met $V_1$ tot $V_4$ de spanningen van het kwadrant boven, rechts, onder en links [V] en $x$ en $y$ de positie van de lichtvlek ten opzichte van het midden [m].

*Waarom het verschil?* Elke diode ziet naast de lichtvlek dezelfde gemeenschappelijke storingen, zoals gelijkmatig achtergrondlicht en temperatuurdrift. Doordat je twee tegenoverliggende diodes van elkaar aftrekt, vallen zulke *gemeenschappelijke (common-mode) storingen* en een gelijke drift weg uit $V_2 - V_4$ en $V_1 - V_3$. Ook verschuift een gelijkmatige verandering van de lichtsterkte het nulpunt niet (buiten het midden verandert de grootte van het verschilsignaal wel mee).
