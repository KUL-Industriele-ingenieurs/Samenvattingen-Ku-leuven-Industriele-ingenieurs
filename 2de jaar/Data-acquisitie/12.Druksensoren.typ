#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/12.pressure.pdf | Samenvatting DAQ p.55-58 | examenvragen 2016, 2017, 2019, 23-24, 25-26

= Druksensoren <ch:druk>

== Meetmethodes <sec:druk-methodes>

#concept(title: "Druk en referentie")[
  Een druksensor meet de druk $P$ ten opzichte van een referentie. Die referentie bepaalt het type: *absolute*, *relatieve (gage)* of *differentiële* druk.
]

Absolute druk is het verschil met een perfect vacuüm, dus met $P_0 = 0 "Pa"$. Gage-druk is het verschil met de omgevingsdruk $P_0 = 101 thin 325 "Pa"$. Differentiële druk is het verschil $P_1 - P_2$ tussen twee meetpunten.

#figure(
  image("assets/L12-druktypes.png", width: 70%),
  caption: [Drie drukmetingen, elk met een referentiekant (REF) en een manometer (slide 2)],
  label: <fig:L12-druktypes>,
)

Een elastisch element zet druk $P$ om in een beweging. Vlakke (a) en gegolfde membranen (b), een capsule (c), een balg (d) en een rechte buis (e) doen dat door te vervormen. Een bourdonbuis is een gebogen buis in C-vorm (f), getordeerde vorm (g), schroefvorm (h) of spiraalvorm (i). Een elektrische druksensor meet de beweging of de rek van zo'n element.

#figure(
  image("assets/L12-principes.png", width: 8cm),
  caption: [Elastische elementen die druk in beweging ("Motion") omzetten (slide 3)],
  label: <fig:L12-principes>,
)

Drukken staan ook in psi: $1 "psi" approx 0.06895 "bar"$.

== Elektrische uitlezing <sec:druk-elektrisch>

De doorbuiging van een membraan wordt een elektrisch signaal via een kristal, een condensator, weerstanden of licht. Niet elk principe kan een statische druk $P$ meten.

#table(
  columns: (auto, 1fr, 1.3fr),
  align: (left, left, left),
  table.header([*Principe*], [*Wat verandert*], [*Statische druk?*]),
  [Piëzo-elektrisch], [lading van een kristal], [nee, de lading lekt weg (@sec:piezo-circuit)],
  [Capacitief], [capaciteit tussen membraan en vaste plaat], [ja, met AC-excitatie (@ch:capacitief)],
  [Piëzoresistief], [weerstand van gediffundeerde strookjes], [ja, een brug leest ook DC uit],
  [Optisch], [licht op een fotodiode], [ja, ook als null-balance-transducer],
)

=== Piëzo-elektrisch <sec:druk-piezo>

Een piëzo-elektrische druksensor leest de kracht $F$ van het drukmembraan uit met een kristal. De druk $P$ duwt het membraan ("pressure sensing diaphragm") tegen het kristal, dat op een basis rust. Daardoor geeft het kristal een lading $Q$ af (@sec:piezo-effect). Het wekt zijn signaal zelf op zonder excitatie, dus de sensor is *passief*.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L12-piezo.png", width: 90%),
    caption: [Piëzo-elektrische druksensor: membraan, kristal en basis (slide 4)],
    label: <fig:L12-piezo>,
  ),
  [
    De lading $Q$ lekt weg via de ingangsweerstand van de versterker, waardoor het geheel een hoogdoorlaatfilter is (@sec:piezo-circuit). Een constante druk $P$ geeft dus na korte tijd geen signaal meer. De sensor meet daarom alleen *dynamische* druk, zoals explosies, schokgolven en snelle drukveranderingen.

    De sensor kan hoge druk $P$ en hoge temperatuur $T$ aan. Een uitvoering tot $50 "bar"$ verdraagt bijvoorbeeld continu minstens $560 degree"C"$ en kortstondig $700 degree"C"$. Nadelen zijn de nodige versterker voor het ladingssignaal en de gevoeligheid voor schokken en trillingen.
  ],
)

=== Capacitief <sec:druk-capacitief>

Een capacitieve druksensor meet hoe ver de druk $P$ een membraan naar een vaste plaat buigt. De afstand tussen de platen daalt, dus de capaciteit $C$ stijgt (@sec:cap-enkelvoudig). Het membraan is geleidend en ligt boven een keramisch of glazen substraat met een metaallaag. Het drukbereik is breed, van hoge druk tot vacuüm, maar de sensor is sterk temperatuurafhankelijk.

#figure(
  image("assets/L12-cap-opbouw.png", width: 100%),
  caption: [Capacitieve druksensor: afgebogen membraan voor een vaste plaat (links) en een uitvoering met siliconenolie en een afscheidend membraan (rechts) (slide 6)],
  label: <fig:L12-cap-opbouw>,
)

Een uitvoering met twee condensatoren $C_1$ en $C_2$ rond het membraan werkt als een *differentiële condensator*. Die wordt uitgelezen zoals in @sec:cap-diff-brug. De drukken $P_1$ en $P_2$ staan op beide kanten van het membraan, dus de sensor meet het verschil. De uitvoering met siliconenolie en een afscheidend membraan voert de druk naar het meetmembraan en vermindert storende effecten.

#figure(
  image("assets/L12-cap-keramiek.png", width: 60%),
  caption: [(a) één condensator $C_1$ en (b) twee condensatoren $C_2$ en $C_1$, met doorgang voor druk $P_2$ (slide 8)],
  label: <fig:L12-cap-keramiek>,
)

Er bestaan druktransmitters voor mobiele machines die aan schokken en trillingen blootstaan, bijvoorbeeld tot $400 "bar"$ en van $-40$ tot $100 degree"C"$.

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

Het verband tussen $P$ en $y_c$ is alleen lineair voor een kleine doorbuiging. Bij een grote doorbuiging werkt het membraan als een gespannen vlies, waardoor de kubieke term meetelt. Als voorwaarde voor lineariteit geldt een kleine verhouding $y_c \/ d$, met $d$ de diameter van het membraan.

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

In het midden ($r = 0$) zijn $S_r$ en $S_t$ gelijk en positief, dus daar staat het membraan onder trek ("convex" in de figuur). Aan de rand ($r = R$) zijn beide negatief, dus daar staat het onder druk ("concave").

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

#examenvraag("2017 vraag 13, 2016 (januari) vraag 8, juni 2016 vraag 9", [Bij druksensoren met een vastgeklemd membraan ...],
  opties: (
    [zitten de strookjes tangentieel aan de uiteinden en radiaal in het midden],
    [zitten de strookjes radiaal aan de uiteinden en tangentieel in het midden],
    [is de verplaatsing van het centrum evenredig met de wortel van de druk],
    [is de verplaatsing evenredig met de druk, enkel voor kleine verplaatsing/diameter],
  ),
  juist: "B",
)[Aan de rand is de radiale spanning het grootst en negatief. In het midden is ze gelijk aan de tangentiële spanning en positief. Zo krijg je $+Delta R$ en $-Delta R$ op één membraan.
  - *A* is fout, omdat die de plaatsing omdraait.
  - *C* is fout, omdat de verplaatsing bij kleine doorbuiging lineair is met de druk en niet wortelvormig.
  - *D* gaat over de verplaatsing, terwijl de juiste uitspraak hier de plaatsing van de strookjes is.]

#examenvraag("25-26 vraag 15", [Een druksensor op basis van de verplaatsing van het midden van een ingeklemd membraan ...],
  opties: (
    [heeft een verplaatsing evenredig met de wortel van de druk],
    [heeft een verplaatsing evenredig met de druk, enkel voor kleine verplaatsing\/*dikte*-verhoudingen],
    [heeft altijd een verplaatsing evenredig met de druk],
    [heeft een verplaatsing evenredig met de druk, enkel voor kleine verplaatsing\/*diameter*-verhoudingen],
  ),
  juist: "D",
)[In de formule voor $P$ staat naast de term in $y_c$ een kubieke term. Daardoor is het verband niet altijd lineair (C fout) en zeker niet wortelvormig (A fout). B en D verschillen in één woord. De voorwaarde voor lineariteit is een kleine $y_c \/ d$ met $d$ de diameter, dus D is juist en B fout.]

=== Piëzoresistief <sec:druk-piezoresistief>

Een piëzoresistieve druksensor leest de doorbuiging van een siliciummembraan uit met weerstanden die in het silicium gediffundeerd zijn. De druk $P$ buigt de schijf, waardoor de weerstanden rekken en hun waarde verandert (@sec:gage-factor). Silicium is het meest gebruikte materiaal omdat het piëzoresistieve effect er sterk is. De gage factor $"GF"$ is ongeveer 2 bij metalen en kan bij silicium meer dan 100 bedragen. De weerstanden zitten in de chip, dus de sensor kan zeer klein zijn.

Piëzoresistief betekent dat een weerstand $R$ verandert, dus de sensor meet ook statisch. Een piëzo-elektrische sensor levert een lading $Q$ die weglekt, dus die meet enkel dynamisch. Een condensator parallel over een opamp (ladingsversterker) hoort daarom alleen bij piëzo-elektrische sensoren.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L12-piezores-schijf.png", width: 100%),
    caption: [Siliciumschijf (n-type) met gediffundeerde p-type weerstanden. $P_1$ en $P_2$ staan op beide kanten (slide 14)],
    label: <fig:L12-piezores-schijf>,
  ),
  figure(
    image("assets/L12-piezores-brug.png", width: 100%),
    caption: [Rekstrookbrug met instrumentatieversterker en regelaars Zero, Gain en Null (slide 15)],
    label: <fig:L12-piezores-brug>,
  ),
)

Weerstanden bij de rand en in het midden veranderen in tegengestelde zin (de + en - in de figuur). Samen vormen ze een brug, gevolgd door een instrumentatieversterker. De regelaars *Zero* en *Null* stellen de nul af en *Gain* de versterking. Een TC-weerstand ("TC Gage Factor") compenseert de temperatuurafhankelijke gage factor.

#examenbox[Herken het schema in @fig:L12-piezores-brug als piëzoresistieve druksensor met instrumentatieversterker; je hoeft dit op het examen niet zelf te tekenen.]

Een industriële uitvoering geeft bijvoorbeeld $4$ tot $20 "mA"$ of $0$ tot $10 "V"$ en werkt van $-20$ tot $85 degree"C"$.

=== Silicium-micromachined <sec:druk-silicium>

Een silicium-micromachined druksensor is een chip waarin het membraan uit het silicium geëtst is. Op het membraan zitten binnenste en buitenste piëzoresistieve weerstanden, rond een verdikt midden ("center boss"). De chip is op een glazen drager vastgezet ("silicon-to-glass anodic bond"). Een gat aan de achterkant laat de druk tot bij het membraan (zie ook @sec:mems-druk).

#figure(
  image("assets/L12-silicium-opbouw.png", width: 85%),
  caption: [Opbouw van een silicium-drukchip: membraan, gediffundeerde rekstrook, glasdrager en behuizing (slide 18)],
  label: <fig:L12-silicium-opbouw>,
)

=== Optisch <sec:druk-optisch>

Een optische druksensor meet de doorbuiging van een membraan met licht. Een led schijnt op twee fotodiodes. Een plaatje (vane) op het membraan schuift in de lichtbundel, waardoor de druk bepaalt hoeveel licht de *meetfotodiode* bereikt. Het licht op de *referentiefotodiode* hangt niet van de druk af.

#figure(
  image("assets/L12-optisch.png", width: 8cm),
  caption: [Optische druksensor: led, referentiefotodiode en meetfotodiode (slide 19)],
  label: <fig:L12-optisch>,
)

Een led wordt met de jaren zwakker. Door het meetsignaal te delen door het referentiesignaal valt die veroudering weg (ratiometrische meting). De referentiefotodiode dient dus voor die deling en niet voor synchrone detectie. Bij een vast membraan is de uitgang lineair voor kleine $y_c \/ d$. Het principe is ook bruikbaar als "null balance pressure transducer", en de meting is volledig elektrisch geïsoleerd.

Er bestaan ook optische druksensoren met glasvezel, waarbij de druk $P$ de weglengte van het licht in een Fabry-Pérot-holte (twee evenwijdige spiegels met een spleet) verandert. Ze zijn intrinsiek veilig, klein, immuun voor elektromagnetische interferentie (EMI) en bliksem, driftvrij en weinig temperatuurgevoelig, en de uitleeseenheid mag tot $3 "km"$ verder staan.

Meer oefenvragen over druksensoren staan in @ch:examenvragen.
