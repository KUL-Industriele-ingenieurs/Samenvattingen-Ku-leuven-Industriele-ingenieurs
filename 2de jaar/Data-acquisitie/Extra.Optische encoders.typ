#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Samenvatting DAQ p.30-33 | studentensamenvattingen 2024-2025 en 1ste versie | examenvragen 2016, 2017, 25-26
// Geen slidedeck: voorbeeldexamen 25-26 vraag 9 vraagt dit wel.

= Optische encoders <ch:optisch>

#grid(
  columns: (1.35fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Optische encoders vormen een extra hoofdstuk dat wel terugkomt op het examen (o.a. kwadratuur en Gray-code). Een optische encoder zet de hoekpositie $theta$ van een as om in elektrische pulsen via een lichtbron, een draaiende schijf met afwisselend donkere en doorzichtige sectoren en een lichtdetector. Een *incrementele* encoder telt hoekveranderingen, terwijl een *absolute* encoder op elke hoek een unieke code leest.
  ],
  figure(
    image("assets/LX-encoder-opbouw.png", width: 92%),
    caption: [Opbouw van een roterende optische encoder],
    label: <fig:LX-encoder-opbouw>,
  ),
)

== Incrementele encoder <sec:incrementele-encoder>

Een incrementele encoder telt pulsen van een schijf met spleten om de draaihoek te bepalen. De led schijnt door de schijf op een lichtsensor. Zwarte sectoren blokkeren het licht en transparante sectoren laten het door, waardoor bij het draaien een blokgolf ontstaat. Een teller telt de pulsen. Het aantal pulsen geeft de hoek $theta$ en de pulsfrequentie $f$ geeft de snelheid.

#grid(
  columns: (1fr, 1.6fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/LX-schijf.png", width: 100%),
    caption: [Schijf met lichtbronnen, sensoren, conditionering en teller],
    label: <fig:LX-schijf>,
  ),
  figure(
    image("assets/LX-kwadratuur.png", width: 100%),
    caption: [Kanalen A en B in kwadratuur],
    label: <fig:LX-kwadratuur>,
  ),
)

Met één lichtsensor kun je de draairichting niet bepalen. Daarom heeft de encoder een tweede sensor die een kwart periode verschoven staat, dus $90 degree$ in fase. De twee uitgangen heten *kanaal A* en *kanaal B*, en ze staan in *kwadratuur*. Welk kanaal eerst schakelt, geeft de richting. Bij een stijgende flank van A is B in de ene richting laag en in de andere hoog.

Een derde uitgang, de *indexpuls Z*, geeft één puls per omwenteling. Z is een referentiepunt waarmee je de teller kunt resetten. Z geeft zelf geen absolute positie na het inschakelen.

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

De teller kent alleen de verandering van de positie. Daardoor gaat de positie verloren bij spanningsuitval en heb je een externe teller nodig om de absolute positie bij te houden. Vervuiling van de schijf en elektrische storing geven bovendien valse pulsen die zich opstapelen.

#examenvraag("25-26 vraag 9", [Bij een incrementele optische encoder met 3 uitgangen (A, B, Z) ...],
  opties: (
    [kan je de absolute hoekverplaatsing bepalen],
    [moet je synchrone detectie gebruiken om de richting te bepalen],
    [moet je de uitgangen in kwadratuur gebruiken om de richting te bepalen],
    [kan je de richting bepalen door mode 3 te gebruiken],
  ),
  juist: "C",
)[A en B liggen $90 degree$ uit fase, en de volgorde waarin ze schakelen geeft de richting. Z is de indexpuls, één per omwenteling. Dat geeft een referentie, maar na het inschakelen nog geen absolute positie. 
  - *A* is fout, de indexpuls geeft na het inschakelen nog geen absolute positie.
  - *B* is fout, synchrone detectie hoort bij AC-sensoren zoals de LVDT.
  - *D* is fout, er bestaat geen mode 3, alleen mode 1, 2 en 4.]

== Absolute encoder <sec:absolute-encoder>

Een *absolute encoder* geeft op elke hoek een unieke $n$-bit code via $n$ concentrische sporen op de schijf, elk met een eigen lichtdetector. De positie is dus direct na inschakelen bekend. Kwadratuur, richtingsdetectie en modes 1, 2 en 4 horen daarom alleen bij de incrementele encoder.

Men codeert de schijf met een *Gray-code*, waarin per stap maar *één bit* verandert. Bij gewoon binair schakelen soms meerdere sporen tegelijk (bv. $011 arrow 100$), en omdat detectoren nooit exact gelijktijdig omschakelen, lees je dan even een foute tussenwaarde. Met Gray-code is de grootste overgangsfout hoogstens één positie.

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
    [precisie tot 16 bit \ ongevoelig voor ruis en vuil \ relatief voordelig bij hoge precisie],
    [temperatuurgevoelig \ schokgevoelig \ onder 10 bit bestaan goedkopere alternatieven],
  ),
)

== Optische brug (vierkwadrantsensor) <sec:optische-brug>

Waar incrementele en absolute encoders een eenassige hoekverplaatsing meten, bepaalt een *optische brug* (vierkwadrantsensor) de 2D-positie $(x, y)$ van een lichtvlek. De naam verwijst naar de analogie met een elektrische meetbrug: in plaats van een enkele waarde af te lezen, vergelijkt men het verschil tussen tegenoverliggende takken.

#grid(
  columns: (1.15fr, 1.15fr),
  gutter: 1em,
  align: horizon,
  [
    De sensor bestaat uit vier lichtgevoelige fotodiodes ($V_1$ boven, $V_2$ rechts, $V_3$ onder, $V_4$ links) die elk een spanning leveren evenredig met het verlichte oppervlak van hun kwadrant. Twee verschilversterkers vormen de balansverschillen $V_2 - V_4$ (horizontaal) en $V_1 - V_3$ (verticaal). Staat de vlek exact gecentreerd, dan krijgen alle vier de segmenten evenveel licht en zijn beide verschillen nul.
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
