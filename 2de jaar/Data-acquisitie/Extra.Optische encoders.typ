#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Samenvatting DAQ p.30-33 | studentensamenvattingen 2024-2025 en 1ste versie | examenvragen 2016, 2017, 25-26
// Geen slidedeck: voorbeeldexamen 25-26 vraag 9 vraagt dit wel.

= Optische encoders <ch:optisch>

Een optische encoder zet de hoekpositie $theta$ van een as om in elektrische pulsen met een lichtbron en lichtsensoren. Op een schijf wisselen ondoorzichtige en transparante sectoren elkaar af, waardoor het licht bij het draaien onderbroken wordt. Een *incrementele* encoder leidt uit die onderbrekingen de verandering van de hoek af. Een *absolute* encoder leest bij elke hoek een unieke code.

#figure(
  image("assets/LX-encoder-opbouw.png", width: 8cm),
  caption: [Opbouw van een roterende encoder: led, optische schijf, referentieraster en detector],
  label: <fig:LX-encoder-opbouw>,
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

Een absolute encoder geeft bij elke hoek een unieke code, zodat de positie direct bekend is. De codeschijf heeft meerdere sporen of ringen. Elke ring heeft een eigen patroon van transparante en ondoorzichtige segmenten, en elke ring geeft één bit. Een lichtdetector per ring leest 1 bij licht en 0 zonder licht. Met $n$ sporen krijg je zo per positie een code van $n$ bit.

#figure(
  image("assets/LX-absoluut.png", width: 7.0cm),
  caption: [Absolute optische encoder: codeschijf met meerdere sporen en detectoren],
  label: <fig:LX-absoluut>,
)

De code is een *Gray-code*, waarin per stap precies één bit verandert. Bij gewoon binair veranderen op sommige overgangen meerdere bits tegelijk, bijvoorbeeld $011 arrow 100$ van 3 naar 4. De detectoren schakelen nooit exact gelijktijdig, waardoor je dan even een willekeurige tussenwaarde leest. Met een Gray-code is de grootste mogelijke fout op een overgang maar één positie.

Een absolute encoder kent zijn positie meteen. Kwadratuur, richtingsdetectie en de modes 1, 2 en 4 bestaan daarom alleen bij de incrementele encoder.

#table(
  columns: (auto, auto, auto),
  align: center,
  table.header[*Positie*][*Binair*][*Gray*],
  [0], [000], [000],
  [1], [001], [001],
  [2], [010], [011],
  [3], [011], [010],
  [4], [100], [110],
)

#table(
  columns: (auto, auto),
  table.header[*Voordelen*][*Nadelen*],
  [hoge precisie tot 16 bit], [temperatuurgevoelig],
  [weinig gevoelig voor ruis en vervuiling], [schokgevoelig],
  [relatief goedkoop voor die precisie], [goedkopere alternatieven onder 10 bit],
)

== Optische brug (vierkwadrantsensor) <sec:optische-brug>

Een vierkwadrant optische sensor bepaalt de positie van een lichtvlek of lichtbron in twee richtingen. De sensor heeft vier lichtgevoelige segmenten (kwadranten). Elk segment geeft een signaal $V_1$ tot $V_4$ evenredig met het ontvangen licht. De signalen worden gecombineerd tot twee verschillen.

#figure(
  image("assets/LX-vierkwadrant.png", width: 11cm),
  caption: [Vierkwadrantensensor met segmenten 1 (boven), 2 (rechts), 3 (onder), 4 (links) en twee verschilversterkers],
  label: <fig:LX-vierkwadrant>,
)

Verschuift de lichtvlek naar één kant, dan krijgt het segment aan die kant meer licht dan het segment ertegenover. De $x$-positie volgt daarom uit het verschil tussen het rechter- en het linkersegment. De $y$-positie volgt uit het verschil tussen het bovenste en het onderste segment.

#frm(
  "Positie met een vierkwadrantsensor",
  $x prop V_2 - V_4 quad y prop V_1 - V_3$,
  [Elk verschilsignaal is nul als de lichtvlek gecentreerd staat.],
)

met:
- $V_1$, $V_2$, $V_3$, $V_4$ --- signalen van het kwadrant boven, rechts, onder en links [V]
- $x$, $y$ --- positie van de lichtvlek ten opzichte van het midden [m]

Staat de lichtvlek in het midden, dan krijgen alle vier de segmenten evenveel licht en zijn beide verschillen nul.

De andere vragen over optische encoders staan in @ch:examenvragen.
