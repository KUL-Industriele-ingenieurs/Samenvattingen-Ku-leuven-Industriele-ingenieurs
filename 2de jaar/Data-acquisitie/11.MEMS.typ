#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/11.mems.pdf (slide 2-18) | Samenvatting DAQ p.45-48 | examenvragen 2019, oefenvraag E20

= MEMS <ch:mems>

MEMS (Micro-Electro-Mechanical Systems) combineren mechanische en elektrische onderdelen van enkele micrometer groot op één siliciumchip. Ze worden gemaakt door micromachining, waarbij silicium bewerkt wordt tot kleine mechanische structuren. Zo ontstaan sensoren en actuatoren die vaak als één component verpakt zijn. Een condensator kan veel kleiner gemaakt worden dan een weerstand of een spoel, dus is de capacitieve uitlezing het meest gebruikt.

== Capacitieve MEMS-accelerometer <sec:mems-cap>

Een capacitieve MEMS-accelerometer meet versnelling $a$ met een heel kleine differentiële condensator. Het is de seismische massa-veer-demper uit @ch:versnelling, maar dan uit silicium. De massa hangt aan veren en heeft vingers die tussen vaste vingers grijpen. Elke bewegende vinger vormt met de vaste vingers aan weerszijden twee condensatoren.

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L11-kam-rust.png", width: 100%),
    caption: [Kamstructuur in rust en onder versnelling: de massa verschuift ten opzichte van de vaste platen (slide 2)],
    label: <fig:L11-kam-rust>,
  ),
  figure(
    image("assets/L11-kam-structuur.png", width: 100%),
    caption: [Seismische massa, veren, ankers en sensing fingers (slide 3)],
    label: <fig:L11-kam-structuur>,
  ),
)

Bij een versnelling $a$ blijft de massa achter. Elke bewegende vinger komt dan dichter bij de ene vaste vinger en verder van de andere. Daardoor stijgt de ene capaciteit $C_1$ en daalt de andere $C_2$. Door het verschil te delen door de som vallen de permittiviteit en het plaatoppervlak weg, zodat alleen de verschuiving $Delta d$ overblijft.

$ (C_1 - C_2) / (C_1 + C_2) = (Delta d) / d_0 $

met:
- $C_1$, $C_2$ --- capaciteit van de twee condensatoren [F]
- $Delta d$ --- verschuiving van de massa [m]
- $d_0$ --- plaatafstand in rust [m]

Dit is dezelfde uitlezing als bij de differentiële capacitieve sensor (@ch:capacitief). De sensor meet ook een constante versnelling $a$, omdat een blijvende uitwijking een blijvend capaciteitsverschil geeft. De vingers verschuiven maar een fractie van de kleine spleet, dus de meting vraagt nauwkeurige elektronica en een terugkoppeling.

#figure(
  image("assets/L11-cap-doorsnede.png", width: 11cm),
  caption: [Doorsnede met $C_1$ en $C_2$ rond de seismische massa tussen twee elektroden (slide 9)],
  label: <fig:L11-cap-doorsnede>,
)

In een commerciële chip van $500 times 625 space mu"m"$ vormen 42 siliciumvingers van $100 space mu"m"$ met een spleet van $2 space mu"m"$ samen maar $0","1 space "pF"$. De versterker onderscheidt nog $20 times 10^(-18) space "F"$ (20 aF), waardoor de chip een verplaatsing van $20 times 10^(-12) space "m"$ meet. Voor crashdetectie (airbags) bestaan sensoren met een bereik van 50 g tot 500 g en een instelbare filterbandbreedte van 100 tot 800 Hz.

Een accelerometer van de tweede generatie meet twee assen. De massa in het midden kan in twee loodrechte richtingen bewegen en heeft daarvoor kamstructuren aan haar vier zijden.

#figure(
  image("assets/L11-2as.png", width: 9cm),
  caption: [Tweede generatie: accelerometer met twee assen (slide 8)],
  label: <fig:L11-2as>,
)

Een *vibratiesensor* meet een trilling via de capaciteitsverandering tussen bewegende en vaste vingers. De bewegende structuur wordt vrijgemaakt door offerlagen (sacrificial layers) weg te etsen. Door de trilling verandert het overlappende oppervlak van de vingers, en dus de capaciteit.

Het bewegende deel hangt aan een voorgespannen, afstelbare veer (tunable spring). Een voorgespannen kam (pre-stress comb drive) verandert elektrisch de veerconstante en daarmee de gevoeligheid, wat je via software kan instellen. Een slappere veer geeft meer uitwijking bij dezelfde versnelling $a$. Een hogere gevoeligheid gaat daardoor samen met een kleiner werkgebied.

#figure(
  image("assets/L11-vibratie.png", width: 7.5cm),
  caption: [Vibratiesensor: voorgespannen kam, afstelbare veer en sensing-elektroden (slide 11)],
  label: <fig:L11-vibratie>,
)

== Piezoresistieve MEMS-accelerometer <sec:mems-piezoresistief>

Een piëzoresistieve MEMS-accelerometer meet versnelling via de rek in dunne balkjes. De seismische massa hangt met die balkjes aan een frame. Door haar traagheid buigen de balkjes bij een versnelling $a$. Een piëzoresistief element op een balkje verandert daardoor van weerstand, zoals een rekstrook (@ch:rekstroken-1).

#figure(
  image("assets/L11-piezoresistief.png", width: 9cm),
  caption: [Piëzoresistieve MEMS-accelerometer: frame, balken, seismische massa en piëzoresistief element (slide 10)],
  label: <fig:L11-piezoresistief>,
)

Vier piëzoresistieve elementen vormen samen een Wheatstonebrug. Als ze alle vier dezelfde weerstandsverandering hebben, geeft de brug geen uitgangsspanning. Daarom zijn twee elementen van het n-type en twee van het p-type, waardoor hun weerstand bij dezelfde rek tegengesteld verandert.

== MEMS-gyroscoop en MEMS-druksensor <sec:mems-gyro-druk>

=== MEMS-gyroscoop <sec:mems-gyro>

Een MEMS-gyroscoop meet de hoeksnelheid $omega$ via de Corioliskracht $F_C$ op een trillende massa $m$. Draait de sensor om zijn gevoelige as (sensitive axis), dan duwt die kracht de massa in een andere richting dan de trilling. De kracht groeit met de massa, haar snelheid en de hoeksnelheid.

#frm(
  "Corioliskracht",
  $F_C = 2 m (v times omega)$,
  [De kracht staat loodrecht op de snelheid van de massa en op de rotatie-as.],
)

met:
- $F_C$ --- Corioliskracht [N]
- $m$ --- massa [kg]
- $v$ --- snelheid van de massa in het draaiende frame [m/s]
- $omega$ --- hoeksnelheid van het frame [rad/s]

De massa $m$ en de snelheid $v$ zijn door het ontwerp en de aandrijving gekend, dus uit de gemeten Corioliskracht $F_C$ volgt de hoeksnelheid $omega$. Zonder snelheid is er geen kracht, daarom wordt de massa in trilling gehouden. Haar snelheid wisselt dan van richting, en de kracht dus ook. Een continu ronddraaiende massa is niet haalbaar, omdat lagers op micrometerschaal niet te maken zijn.

#grid(
  columns: (1fr, 1fr),
  gutter: 0.8em,
  align: horizon,
  figure(
    image("assets/L11-gyro-coriolis.png", width: 100%),
    caption: [Snelheid $v_"rad"$ in een draaiend vlak geeft een kracht $F_C$ opzij (slide 13)],
    label: <fig:L11-gyro-coriolis>,
  ),
  figure(
    image("assets/L11-gyro-frame.png", width: 100%),
    caption: [Drive frame met veren en sensing fingers (slide 15)],
    label: <fig:L11-gyro-frame>,
  ),
  figure(
    image("assets/L11-gyro-vork.png", width: 70%),
    caption: [Stemvork met aandrijf- en sensorelektroden (slide 16)],
    label: <fig:L11-gyro-vork>,
  ),
)

MEMS-gyroscopen worden gebouwd met een opgehangen massa (*suspended mass*), een draaiende plaat (*rotating plate*) of een stemvork (*tuning fork*). Bij de opgehangen massa trilt een *drive frame* in één richting. De sensing fingers meten capacitief de uitwijking loodrecht daarop, opnieuw met een differentiële condensator. Bij de tuning fork trillen twee tanden uit piëzo-elektrisch materiaal, met elektroden voor de aandrijving en de meting.

#examenvraag("oefenvraag E20", [Waarom heeft een MEMS-gyroscoop een trillende en geen draaiende massa?],
  opties: (
    [omdat draaien te veel energie kost],
    [omdat de corioliskracht alleen een snelheid nodig heeft, en een trillende massa die op een chip haalbaar maakt],
    [omdat een draaiende massa niet nauwkeurig genoeg is],
    [omdat het goedkoper is],
  ),
  juist: "B",
)[$F_C = 2 m (v times omega)$: er moet een snelheid $v$ zijn ten opzichte van het draaiende frame. Een trillende massa heeft die snelheid afwisselend in twee richtingen. Lagers en roterende delen zijn op micrometerschaal niet te maken. De uitwijking loodrecht op de trilling wordt capacitief uitgelezen. A, C en D noemen een eigenschap die niet de reden is.]

=== MEMS-druksensor <sec:mems-druk>

Een MEMS-druksensor meet druk via de doorbuiging van een dun siliciummembraan voor een referentieholte. Die doorbuiging lees je capacitief of piëzoresistief uit.

Bij de *capacitieve* uitvoering vormen het membraan en een vaste elektrode een condensator. De druk duwt het membraan naar de elektrode toe, waardoor de spleet kleiner wordt en de capaciteit stijgt. Het is een enkelvoudige (niet-differentiële) meting. De capaciteit hangt ook van onder meer de temperatuur af, en zonder referentiecondensator kan je die invloed niet wegwerken.

Bij de *piëzoresistieve* uitvoering vormen weerstanden op het membraan een brug. Buigt het membraan, dan worden $R_1$ en $R_2$ groter en $R_3$ en $R_4$ kleiner. Zo ontstaat een brugspanning die de druk weergeeft. Je meet de druk ten opzichte van de referentiedruk achter het membraan, dus het is een relatieve meting.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L11-druk-cap.png", width: 100%),
    caption: [Capacitieve MEMS-druksensor met glas, spacer, Si-membraan en substraat (slide 17)],
    label: <fig:L11-druk-cap>,
  ),
  figure(
    image("assets/L11-druk-piezo.png", width: 100%),
    caption: [Piëzoresistieve druksensor: membraan, weerstanden $R_1$ tot $R_4$ in een brug (slide 18)],
    label: <fig:L11-druk-piezo>,
  ),
)

Meer over druksensoren vind je in @ch:druk. De andere examenvragen over MEMS staan met uitwerking bij de examenvragen (@ch:examenvragen).
