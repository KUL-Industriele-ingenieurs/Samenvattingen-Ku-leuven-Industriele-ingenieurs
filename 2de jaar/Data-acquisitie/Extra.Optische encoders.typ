#import "../../school-template.typ": *

// BRON: Samenvatting DAQ p.30-33 | studentensamenvattingen 2024-2025 en 1ste versie | examenvragen 2016, 2017, 25-26
// Geen slidedeck: voorbeeldexamen 25-26 vraag 9 vraagt dit wel.

= Optische encoders <ch:optisch>

#grid(
  columns: (1.35fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Optische encoders vormen een extra hoofdstuk dat wel terugkomt op het examen (o.a. kwadratuur en Gray-code). Een optische encoder zet de hoekpositie $theta$ van een as om in elektrische signalen (pulsen of een digitale code) via een lichtbron, een draaiende schijf met afwisselend donkere en doorzichtige sectoren en een lichtdetector (@fig:LX-encoder-opbouw). Een *incrementele* encoder telt hoekveranderingen, terwijl een *absolute* encoder op elke hoek een unieke code leest.
  ],
  figure(
    image("assets/LX-encoder-opbouw.png", width: 92%),
    caption: [Opbouw van een roterende optische encoder],
    label: <fig:LX-encoder-opbouw>,
  ),
)

== Incrementele encoder <sec:incrementele-encoder>

Een incrementele encoder telt pulsen van een schijf met spleten om de draaihoek te bepalen. De led schijnt door de schijf op een lichtsensor (@fig:LX-schijf). Zwarte sectoren blokkeren het licht en transparante sectoren laten het door, waardoor bij het draaien (na signaalconditionering) een blokgolf ontstaat. Een teller telt de pulsen. Het aantal pulsen geeft de hoekverplaatsing $Delta theta$ en de pulsfrequentie $f$ geeft de draaisnelheid.

#figure(
  image("assets/LX-schijf.png", width: 7.5cm),
  caption: [Schijf met lichtbronnen, sensoren, conditionering en teller],
  label: <fig:LX-schijf>,
)

Met één lichtsensor kun je de draairichting niet bepalen, omdat in beide draairichtingen dezelfde pulstrein ontstaat. Daarom heeft de encoder een tweede sensor die een kwart periode verschoven staat, dus $90 degree$ in fase (@fig:LX-kwadratuur). De twee uitgangen heten *kanaal A* en *kanaal B*, en ze staan in *kwadratuur*. Welk kanaal eerst schakelt, geeft de richting. Bij een stijgende flank van A is B in de ene richting laag en in de andere hoog.

#figure(
  image("assets/LX-kwadratuur.png", width: 9.5cm),
  caption: [Kanalen A en B in kwadratuur],
  label: <fig:LX-kwadratuur>,
)

Een derde uitgang, de *indexpuls Z*, geeft één puls per omwenteling. Z is een referentiepunt waarmee je de teller kunt resetten. Z geeft zelf geen absolute positie na het inschakelen, omdat de as eerst voorbij het referentiepunt moet draaien voordat de teller dat punt herkent.

De *resolutie* hangt af van het aantal spleten $N$ en van de flanken die je telt. Elke spleet levert per kanaal een stijgende en een dalende flank. Hoe meer van die flanken de teller gebruikt, hoe meer tellen hij per omwenteling krijgt.

#frm(
  "Telwaarden per omwenteling",
  $N_"tel" = k N quad k in {1, 2, 4}$,
  [Mode 1 telt één flank van A, mode 2 telt beide flanken van A, mode 4 telt beide flanken van A en B.],
)

met:
- $N_"tel"$ --- aantal tellen per omwenteling [-]
- $N$ --- aantal spleten op de schijf [-]
- $k$ --- decodeerfactor: 1 voor mode 1, 2 voor mode 2, 4 voor mode 4 [-]

Eén omwenteling wordt over alle tellen verdeeld, waardoor de hoek per tel $Delta theta$ volgt uit:

$ Delta theta = (360 degree) / N_"tel" $

met:
- $Delta theta$ --- hoekstap per tel [$degree$]
- $N_"tel"$ --- aantal tellen per omwenteling [-]

Een hogere mode geeft dus een kleinere hoekstap $Delta theta$ en een hogere resolutie. De nauwkeurigheid van de schijf zelf blijft wel hetzelfde. De resolutie loopt van 100 tot 65 000 stappen per omwenteling, met een nauwkeurigheid van ongeveer 30 boogseconden.

De encoder meet alleen de verandering van de positie, waardoor je een externe teller nodig hebt om de pulsen op te tellen. Valt de spanning uit, dan gaat die telstand, en dus de positie, verloren. Vervuiling van de schijf en elektrische storing geven bovendien valse pulsen die zich opstapelen.

#examenbox[Valkuil: A en B in kwadratuur geven de richting, Z geeft één referentiepuls per omwenteling (geen absolute positie) en mode 3 bestaat niet. Je kan namelijk $1$, $2$ of $4$ flanken per periode tellen (twee kanalen met elk twee flanken). Oefenvraag: zie @sec:ex-mc-optisch.]

== Absolute encoder <sec:absolute-encoder>

Wil je de positie direct na het inschakelen kennen zonder te tellen, dan gebruik je een *absolute encoder*. Die geeft op elke hoek een unieke $n$-bit code via $n$ concentrische sporen op de schijf, elk met een eigen lichtdetector (@fig:LX-absoluut). Kwadratuur, richtingsdetectie en modes 1, 2 en 4 horen daarom alleen bij de incrementele encoder.

De schijf wordt gecodeerd met een *Gray-code*, waarin per stap maar *één bit* verandert. Bij gewoon binair schakelen soms meerdere sporen tegelijk (bv. $011 arrow 100$), en omdat detectoren nooit exact gelijktijdig omschakelen, lees je dan even een foute tussenwaarde (zoals $111$ of $000$). Met Gray-code is de grootste overgangsfout hoogstens één positie.

De detectoren geven alleen licht of donker door. Daardoor verandert een kleine storing op het signaal de gelezen code niet. De overzichtstabel rechtsonder zet de voordelen en nadelen van de absolute encoder naast elkaar.

#grid(
  columns: (1fr, 1fr, 1.35fr),
  gutter: 0.8em,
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
  table(
    columns: (1fr, 1fr),
    table.header[*Voordelen*][*Nadelen*],
    [precisie tot 16 bit \ fouten stapelen niet op \ relatief voordelig bij hoge precisie],
    [temperatuurgevoelig \ schokgevoelig \ onder 10 bit bestaan goedkopere alternatieven],
  ),
)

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

De overige vragen over optische encoders staan in @ch:examenvragen.
