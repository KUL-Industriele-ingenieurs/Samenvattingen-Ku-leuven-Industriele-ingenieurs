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

Een incrementele encoder bepaalt de draaihoek door pulsen te tellen. Een led schijnt door een draaiende schijf op een lichtsensor (@fig:LX-schijf). De zwarte sectoren van de schijf blokkeren het licht en de transparante sectoren laten het door, waardoor de sensor bij het draaien na signaalconditionering een blokgolf geeft. Een teller telt de pulsen van die blokgolf. Het aantal pulsen zegt hoeveel de as gedraaid is, en de pulsfrequentie $f$ zegt hoe snel ze draait.

#figure(
  image("assets/LX-schijf.png", width: 7.5cm),
  caption: [Schijf met lichtbronnen, sensoren, conditionering en teller],
  label: <fig:LX-schijf>,
)

Met één lichtsensor kun je de draairichting niet bepalen, omdat beide richtingen dezelfde pulstrein geven. Daarom heeft de encoder een tweede sensor, die een kwart periode ($90 degree$ in fase) verschoven staat (@fig:LX-kwadratuur). De twee uitgangen heten *kanaal A* en *kanaal B*, en door die verschuiving staan ze in *kwadratuur*. De richting volgt uit welk kanaal eerst schakelt: bij een stijgende flank van A is B in de ene draairichting laag en in de andere hoog.

#figure(
  image("assets/LX-kwadratuur.png", width: 9.5cm),
  caption: [Kanalen A en B in kwadratuur],
  label: <fig:LX-kwadratuur>,
)

Een derde uitgang, de *indexpuls Z*, geeft één puls per omwenteling. Die puls is een referentiepunt waarmee je de teller kunt resetten. Na het inschakelen moet de as eerst voorbij dat referentiepunt draaien. Vanaf dan ken je ook de absolute hoek.

=== Resolutie en decodeermodes

De *resolutie* hangt af van het aantal spleten $N$ op de schijf en het aantal getelde flanken per spleet. Eén spleet geeft één periode van de blokgolf met vier flanken (stijgend en dalend op A en B).

De *mode* is gelijk aan hoeveel van die vier flanken de teller gebruikt. De tabel toont het voorbeeld voor $N = 1000$ spleten.

#align(center, table(
  columns: 4,
  align: (center, left, center, center),
  table.header[*Mode*][*Getelde flanken*][*Tellen per omwenteling*][*Hoek per tel*],
  [1], [A stijgend], [1000], [$0","36 degree$],
  [2], [A stijgend en dalend], [2000], [$0","18 degree$],
  [4], [A en B, stijgend en dalend], [4000], [$0","09 degree$],
))

Mode 3 bestaat niet. Met drie van de vier flanken liggen de tellen niet gelijk verdeeld over de periode: tussen twee tellen zit dan soms een kwart periode en soms een halve, waardoor de hoek per tel niet constant zou zijn.

#frm(
  "Telwaarden per omwenteling",
  $N_"tel" = k N quad k in {1, 2, 4}$,
  [Het aantal tellen is het aantal spleten maal het modenummer.],
)

met:
- $N_"tel"$ --- aantal tellen per omwenteling [-]
- $N$ --- aantal spleten op de schijf [-]
- $k$ --- modenummer, dus het aantal getelde flanken per periode [-]

Eén omwenteling van $360 degree$ wordt over alle tellen verdeeld. De hoek per tel $Delta theta$ is daarom:

$ Delta theta = (360 degree) / N_"tel" $

Een hogere mode telt meer flanken op dezelfde schijf, waardoor $Delta theta$ kleiner wordt en de resolutie hoger. De nauwkeurigheid van de schijf zelf verandert daarbij niet. De resolutie loopt van 100 tot 65 000 stappen per omwenteling, met een nauwkeurigheid van ongeveer 30 boogseconden.

=== Beperkingen

De encoder meet alleen veranderingen van de positie, dus heb je een externe teller nodig die de pulsen optelt. Valt de spanning uit, dan gaat de telstand en daarmee de positie verloren. Vervuiling van de schijf en elektrische storing geven bovendien valse pulsen, en die fouten stapelen zich op in de teller.

#examenbox[A en B in kwadratuur geven de richting, Z geeft één referentiepuls per omwenteling, waarmee je de *absolute hoek* kunt bepalen, en mode 3 bestaat niet, enkel 1, 2 en 4. Oefenvraag: zie @sec:ex-mc-optisch.]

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

Incrementele en absolute encoders meten alleen een hoek rond één as. Soms moet je weten waar een lichtvlek in een vlak staat, dus in twee richtingen. Daarvoor dient een *optische brug* (vierkwadrantsensor), die de 2D-positie $(x, y)$ van de vlek bepaalt. De naam verwijst naar de analogie met een elektrische meetbrug: in plaats van een enkele waarde af te lezen, vergelijkt men het verschil tussen tegenoverliggende takken.

#grid(
  columns: (1.15fr, 1.15fr),
  gutter: 1em,
  align: horizon,
  [
    De sensor bestaat uit vier lichtgevoelige fotodiodes ($V_1$ boven, $V_2$ rechts, $V_3$ onder, $V_4$ links, @fig:LX-vierkwadrant) die elk een spanning leveren evenredig met het verlichte oppervlak van hun kwadrant. Twee verschilversterkers vormen de balansverschillen $V_2 - V_4$ (horizontaal) en $V_1 - V_3$ (verticaal). Staat de vlek exact gecentreerd, dan krijgen alle vier de segmenten evenveel licht en zijn beide verschillen nul.
    #frm(
      "Positie met een vierkwadrantsensor",
      $x prop V_2 - V_4 quad quad y prop V_1 - V_3$,
      [Twee verschilversterkers geven rechtstreeks de $x$- en $y$-uitwijking.],
    )
  ],
  figure(
    image("assets/LX-vierkwadrant.png", width: 98%),
    caption: [Vierkwadrantensensor met twee verschilversterkers],
    label: <fig:LX-vierkwadrant>,
  ),
)

met:
- $V_1$ tot $V_4$ --- signalen van het kwadrant boven, rechts, onder en links [V]
- $x$, $y$ --- positie van de lichtvlek ten opzichte van het midden [m]
