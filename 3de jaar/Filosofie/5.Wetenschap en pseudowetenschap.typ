#import "../../school-template.typ": *

#show table: set par(justify: false)
#import fletcher: node, edge

// Argument in standaardvorm: premissen, streep, conclusie.
#let argument(premissen, conclusie) = block(breakable: false, above: 1em, below: 1em, inset: (left: 0.8em, y: 0.3em), stroke: (left: 1.5pt + schoolGray))[
  #table(
    columns: (auto, 1fr),
    stroke: none,
    inset: (x: 4pt, y: 3pt),
    ..premissen.enumerate().map(((i, p)) => ([*(P#(i + 1))*], p)).flatten(),
    table.hline(stroke: 0.6pt),
    [*(C)*], conclusie,
  )
]

= Wat is (pseudo)wetenschap? <ch:pseudowetenschap>

Wat wetenschap onderscheidt van pseudowetenschap heet het *demarcatieprobleem*, en het is niet definitief opgelost. Dit hoofdstuk bespreekt drie antwoorden: de Wiener Kreis, Karl Popper en Thomas Kuhn.

== Inleiding <sec:wetenschap-inleiding>

Wetenschap geldt als een hoog goed dat vooruitgang brengt. Overheden, bedrijven (leerstoelen, contractonderzoek) en het FWO investeren er daarom veel in. "Wetenschap toont aan dat" weegt zwaar, ondanks fraude, de replicatiecrisis en dalend vertrouwen.

De vraag doet ertoe voor duurzaam beleid. Armoedebestrijding en preventie van natuurrampen moeten op wetenschap steunen. Wie doet alsof iets wetenschappelijk onderbouwd is, bewust of niet, kan dat beleid misleiden.

=== Rationalisme en empirisme <sec:rationalisme-empirisme>

Wetenschapsfilosofie is pas sinds het begin van de 20e eeuw een apart vak, daarvoor hoorde ze bij de kennisleer (epistemologie). Die vraagt naar de oorsprong van kennis, met twee klassieke antwoorden:

#table(
  columns: (auto, 1fr, 1fr),
  [], [*Rationalisme* (rede)], [*Empirisme* (ervaring)],
  [Voorbeeld], ["Alle bachelors zijn ongetrouwde mannen"], ["De kamer is warm"],
  [Type], [analytisch a priori], [synthetisch a posteriori],
  [Informatie], [zit in de definitie, los van waarneming], [wordt toegevoegd na waarneming],
  [Waarde], [zekerheid zonder nieuwheid], [nieuw, maar onzeker],
)

Waarneming blijft onzeker. Een stok lijkt gebroken in water. En ook al zag je de appel 1000 keer vallen, de 1001ste keer is niet gegarandeerd.

=== De vraag precies stellen <sec:vraag-precies>

De *descriptieve* vraag is welke activiteiten aan een criterium voldoen, bijvoorbeeld of psychoanalyse wetenschap is. De *normatieve* vraag is wat dat criterium zou moeten zijn. Een *positief* antwoord noemt kenmerken die wel aanwezig zijn, een *negatief* antwoord kenmerken die ontbreken. Dat heeft niets met goed of slecht te maken.

Twee voor de hand liggende criteria werken niet:

#table(
  columns: (auto, 1fr, 1fr),
  [*Criterium*], [*Niet noodzakelijk*], [*Niet voldoende*],
  [Juistheid], [Later weerlegde theorieën waren ook wetenschap.], ["Het wordt donker in Gent" is juist, maar geen wetenschap.],
  [Waarneembaarheid], [Wiskunde en zwaartekracht zijn niet waarneembaar.], [Alledaagse uitspraken zijn waarneembaar.],
)

#wrap-figure(
  fig-diagram(
    node((0, 0), align(center)[*niet-wetenschappelijk* \ "Liegen is onwenselijk" \ \ #box(stroke: 0.8pt, inset: 6pt, radius: 4pt)[*pseudowetenschappelijk* \ "De aarde is plat"]], stroke: 0.8pt, corner-radius: 6pt, inset: 8pt),
  ),
  width: 5.6cm,
  caption: [Pseudowetenschap is een deelverzameling van niet-wetenschap.],
  label: <fig:demarcatie>,
)[
  Pseudowetenschap is ook niet hetzelfde als niet-wetenschap (@fig:demarcatie). "Water kookt bij 100 °C" is een wetenschappelijke uitspraak. "De aarde is plat" is pseudowetenschappelijk. "Liegen is doorgaans onwenselijk" is niet-wetenschappelijk, zonder pseudowetenschap te zijn. Elke pseudowetenschappelijke uitspraak is dus niet-wetenschappelijk, maar niet omgekeerd.
]

== De Wiener Kreis <sec:wiener-kreis>

De Wiener Kreis stelt dat een uitspraak wetenschappelijk is als ze *verifieerbaar* en *geverifieerd* is. Deze groep van wetenschappers en filosofen ontstond na de Eerste Wereldoorlog in Wenen, met onder anderen Moritz Schlick, Rudolf Carnap en Otto Neurath. Ze waren sterk beïnvloed door Bertrand Russell en Ludwig Wittgenstein. In de jaren 1930 vluchtten leden naar de VS en verspreidden daar hun ideeën.

Deze *logisch positivisten* kozen volmondig voor het empirisme. Ze wilden een heldere, logische wetenschap op basis van feiten en observaties. Metafysische uitspraken over God, de ziel of absolute waarden moesten weg.

=== Het verificatieprincipe <sec:verificatieprincipe>

*Verifiëren* is controleren of een claim overeenstemt met de werkelijkheid waarover ze gaat. Je verifieert dus de claim, niet de werkelijkheid.

#concept(title: "Verifieerbaarheid en verificatie")[
  - *Verifieerbaarheid* (de jure): controle is theoretisch mogelijk.
  - *Verificatie* (de facto): de controle wordt effectief gedaan.
]

Of het in Alaska regent, is verifieerbaar, ook als niemand het nagaat. Wat geverifieerd is, is dus altijd verifieerbaar, maar niet omgekeerd. Beide voorwaarden zijn noodzakelijk en samen zijn ze voldoende. Een niet-geverifieerde uitspraak is niet automatisch pseudowetenschappelijk, want tijd of middelen kunnen ontbreken.

De soorten claims uit @sec:vraag-precies zien er dan zo uit:

#table(
  columns: (auto, 1fr),
  [*Claim*], [*Voorbeeld*],
  [Normatief], [Een wetenschappelijke uitspraak moet verifieerbaar en geverifieerd zijn.],
  [Descriptief], [Deze theorie is pseudowetenschappelijk, want niet verifieerbaar en geverifieerd.],
  [Positief], [Deze zin is wetenschappelijk, want verifieerbaar en geverifieerd.],
  [Negatief], [Deze hypothese is pseudowetenschappelijk, want niet verifieerbaar en niet geverifieerd.],
)

=== Kritiek: te inclusief en te streng <sec:kritiek-verificatie>

Het criterium is *te inclusief*. "Vandaag regent het" is verifieerbaar en wordt geverifieerd, maar kan onwaar blijken. Het botst met onze intuïtie dat zo'n uitspraak wetenschap zou zijn.

Het criterium is ook *te streng*, door de universele wetten. "Elke metalen staaf zet uit als je ze verwarmt" gaat over alle staven. Je kan er miljoenen verwarmen, maar nooit weten of je alle gevallen en omstandigheden hebt gecontroleerd. Dit is een epistemisch probleem.

*Inductie* lost dat niet op. Uit "staaf 1, 2, 3 en 4 zetten uit" volgt niet noodzakelijk dat alle staven uitzetten. Bij deductie volgt de conclusie wel noodzakelijk. Zeggen dat inductie betrouwbaar is omdat ze tot nu toe werkte, gebruikt zelf inductie. Dat is een cirkelredenering (_petitio principii_).

#argument(
  (
    [Verificatie onderscheidt wetenschap van pseudowetenschap.],
    [Wetenschap bestaat uit universele wetten.],
    [Universele wetten kan je niet effectief verifiëren.],
  ),
  [Verificatie maakt wetenschap onmogelijk.],
)

=== Confirmatie of corroboratie <sec:confirmatie>

Als reactie verzwakten sommige positivisten het criterium. Ze vroegen geen definitief bewijs meer, maar *confirmatie* (corroboratie): ondersteuning. Elke witte zwaan maakt "alle zwanen zijn wit" aannemelijker.

Nu is het criterium *te inclusief*. Vage claims worden bijna onvermijdelijk bevestigd, zoals de astrologische voorspelling "Je zult deze week een ervaring van groei meemaken". Zo krijgt pseudowetenschap toegang.

== Karl Popper <sec:popper>

#TODO[Vanaf hier (Popper, Kuhn, slot: slides 28 tot 70) is de stof nog niet in de les uitgelegd. De tekst steunt op de slides en het boekhoofdstuk.]

Volgens Popper is een uitspraak wetenschappelijk als ze *falsifieerbaar* (weerlegbaar) is. Popper (geboren in Wenen, 1902) kwam jong in contact met het marxisme en de Wiener Kreis. Na de vlucht voor het nazisme naar Nieuw-Zeeland schreef Popper _The Open Society_, een pleidooi tegen totalitaire ideologieën.

Popper wilde een scherp criterium dat de wetenschap en haar universele wetten redt. Het is normatief, niet descriptief (_Logik der Forschung_).

=== Falsificationisme <sec:falsificationisme>

*Verifiëren* is aantonen dat een uitspraak waar is, *falsifiëren* is aantonen dat ze onwaar is. "Alle wetenschappers zijn mannen" falsifieer je met één vrouwelijke wetenschapper. Een bewering is wetenschappelijk als het in theorie mogelijk is ze te weerleggen. Een theorie moet dus kunnen botsen met de realiteit. Falsifieerbaarheid is zo een noodzakelijke en voldoende voorwaarde om wetenschappelijk te zijn.

Het verschil met verificatie is logisch. Witte zwanen bewijzen nooit dat alle zwanen wit zijn, maar één zwarte zwaan weerlegt het wel. Die weerlegging volgt de *modus tollens*:

#argument(
  ([Als de theorie $T$ juist is, dan doet zich $O$ voor.], [We observeren niet-$O$.]),
  [De theorie $T$ is onjuist.],
)

Einsteins relativiteitstheorie voorspelde dat de zwaartekracht van de zon licht afbuigt over een bepaalde hoek. Een andere hoek of geen afbuiging had de theorie weerlegd. Door dat risico was ze wetenschap. Eddington bevestigde de voorspelling in 1919.

De psychoanalyse neemt dat risico niet. Stel dat neurotische problemen uit onbewuste conflicten komen, zoals de wens van een jongen om zijn vader te doden. Toont een patiënt geen vijandigheid, dan noemt de analyticus dat onderdrukking of reactieformatie. De tegenobservatie wordt zo nog sterker "bewijs". Geen enkele observatie kan de theorie weerleggen. Dat heet *immunisatie*.

=== Wetenschappelijke vooruitgang <sec:popper-vooruitgang>

Wetenschap gaat bij Popper stapsgewijs vooruit, doordat onderzoekers actief proberen te weerleggen. Na een weerlegging komt een betere theorie die de oude én de nieuwe feiten verklaart.

"Water kookt altijd bij 100 °C" klopt in je keuken op zeeniveau. Op een berg kookt water al bij 90 °C, dus de theorie is gefalsifieerd. De betere theorie zegt dat het kookpunt van de luchtdruk afhangt. De oude regel blijft gelden als speciaal geval, bij de druk op zeeniveau.

Popper ziet dit als een evolutionair proces (@fig:popper). Een probleem oefent selectiedruk uit, en concurrerende theorieën vormen de variatie. Strenge tests elimineren de zwakke. De overlevende theorie is niet bewezen waar, maar *gecorroboreerd* (voorlopig aanvaard). Ze moet falsifieerbaar blijven en leidt tot een nieuw, dieper probleem.

#figure(
  fig-diagram(
    spacing: (9mm, 8mm),
    node-stroke: 0.8pt,
    node-corner-radius: 4pt,
    node((0, 0), [probleem \ (selectiedruk)]),
    edge("->"),
    node((1, 0), [theorieën \ (variatie)]),
    edge("->"),
    node((2, 0), [falsificatie \ (selectie)]),
    edge("->"),
    node((3, 0), [beste theorie \ (voorlopig)]),
    edge((3, 0), (0, 0), "->", [nieuw, dieper probleem], bend: 25deg),
  ),
  caption: [Poppers evolutionaire wetenschapsfilosofie.],
) <fig:popper>

Popper trekt ook een politieke analogie. In een democratie moet je slechte politici via verkiezingen kunnen afzetten. In beide gevallen draait het om het vermogen fouten te corrigeren.

=== Kritiek op Popper <sec:popper-kritiek>

*Normatief te streng.* Een mislukte test weerlegt niet noodzakelijk de theorie, om drie redenen:
+ Het experiment kan fout lopen, bijvoorbeeld omdat een conditie niet constant bleef.
+ De waarneming kan fout zijn door een afgeleide waarnemer of slecht afgestelde apparatuur.
+ Een *ad hoc-hypothese* kan de botsing opvangen door de theorie wat aan te passen.

Toen Jupiter niet de baan volgde die uit Newtons theorie kwam, nam men een extra hemellichaam in de buurt aan. Dat is aanvaardbaar, omdat die hypothese zelf falsifieerbaar is.

*Descriptief onjuist.* Wetenschappers zoeken vooral bevestiging (confirmation bias) en houden soms dogmatisch vast aan hun theorie.

*Contra-intuïtief.* Veel astrologische uitspraken zijn falsifieerbaar, dus astrologie wordt dan wetenschap, ook al zijn sommige van die uitspraken al weerlegd.

== Thomas Kuhn <sec:kuhn>

Volgens Kuhn verloopt wetenschap sprongsgewijs, via *paradigmaverschuivingen*. Kuhn (geboren in 1922) was theoretisch fysicus (Ph.D. Harvard) en werd later wetenschapshistoricus. Bij het bestuderen van Aristoteles' fysica zag Kuhn dat oude wetenschap binnen haar eigen context samenhangt (de "Aristoteles-ervaring"). Het hoofdwerk is _The Structure of Scientific Revolutions_ (1962).

Popper stelt een normatieve vraag: hoe moet wetenschap werken? Kuhn stelt een descriptieve vraag: hoe werkte ze feitelijk in de geschiedenis?

=== Paradigma en normale wetenschap <sec:paradigma>

#concept(title: "Paradigma")[
  Het volledige gedeelde denkkader (regels, waarden, aannames, technieken) van een wetenschappelijke gemeenschap. Het bepaalt wat wetenschappers zien en wat een geldig probleem en een aanvaardbare oplossing is.
]

Binnen een paradigma doen wetenschappers *normale wetenschap*: puzzels oplossen. Het paradigma zelf staat niet ter discussie, en handboeken geven het als dogma door. Een *anomalie* wijt men daarom aan de onderzoeker of de methode, niet aan de theorie.

In het ptolemeïsche paradigma stond de aarde onbeweeglijk in het centrum. Planeten maakten aan de hemel soms een lus, wat niet strookte met cirkelbanen. Astronomen hielden de aarde in het centrum en voegden *epicycli* toe (cirkels op cirkels). Het model werd steeds ingewikkelder.

=== Wetenschappelijke revoluties <sec:revoluties>

Een paradigma valt pas als de anomalieën niet meer te negeren zijn (@fig:kuhn). Dan volgt een *crisis*, waarin rivaliserende paradigma's concurreren. Uiteindelijk aanvaardt de gemeenschap een nieuw kader, vaak via een *Gestaltswitch*, en begint een nieuwe normale wetenschap.

#figure(
  fig-diagram(
    spacing: (8mm, 8mm),
    node-stroke: 0.8pt,
    node-corner-radius: 4pt,
    node((0, 0), [normale \ wetenschap]),
    edge("->"),
    node((1, 0), [anomalieën]),
    edge("->"),
    node((2, 0), [crisis]),
    edge("->"),
    node((3, 0), [concurrentie]),
    edge("->"),
    node((4, 0), [paradigma- \ verschuiving]),
    edge((4, 0), (0, 0), "->", [nieuw paradigma], bend: 25deg),
  ),
  caption: [Kuhns cyclus van wetenschappelijke revoluties.],
) <fig:kuhn>

Bij de overgang naar het heliocentrisme werden de berekeningen voor onder meer Mars steeds complexer. In die crisis stelde Copernicus de zon in het centrum, wat de waarnemingen eenvoudiger verklaarde. Door Galileo en Kepler volgden steeds meer wetenschappers (16e en 17e eeuw).

Een voorbeeld van een moderne wetenschappelijke revolutie is AI maar ook cosmologie waarbij vele oude vaste pilaren van dat deel van de wetenschap meer en meer tegenobservaties krijgen (lamda-cdm, hubble constant, dark matter, dark energy, etc.) en er een nieuwe theorie moet komen die alles kan verklaren. Een video hierrond is die van Kurzgesagt: https://www.youtube.com/watch?v=zozEm4f_dlw

=== Incommensurabiliteit en vooruitgang <sec:incommensurabiliteit>

Paradigma's zijn *incommensurabel*: ze delen geen standaarden, definities of methoden om te bepalen welke beter is. Hetzelfde begrip betekent iets anders, zoals massa, die bij Einstein omzetbaar is en bij Newton niet. Wetenschappers zien daardoor letterlijk een andere wereld.

Daarom is de overstap geen pure rationele keuze. Retoriek en de "bekering" van collega's zijn nodig. Bij Popper drijven feiten de verandering, bij Kuhn de overtuiging van de gemeenschap.

Binnen normale wetenschap is er cumulatieve vooruitgang: late ptolemeïsche astronomen wisten meer dan vroege. Over een revolutie heen is die er niet. De overgang is een breuk, geen stap dichter bij de absolute waarheid.

=== Kuhn en het demarcatieprobleem <sec:kuhn-demarcatie>

Er bestaat bij Kuhn geen universeel criterium, want het hangt af van het paradigma. Binnen het huidige paradigma is wetenschap *problem solving*. Wie niet aan puzzels oplossen kan doen of de regels van het paradigma systematisch negeert, valt erbuiten als pseudowetenschap. Wat als wetenschap geldt, is dus consensus in een sociaal-historische context (de *sociologische wending*).

=== Science wars <sec:science-wars>

#table(
  columns: (auto, 1fr, 1fr),
  [], [*Popper*], [*Kuhn*],
  [Waarheid], [objectieve werkelijkheid die we benaderen], [relatief aan het paradigma (relativisme)],
  [Verandering], [falsificatie, rationeel en universeel], [revolutie, ook sociaal],
  [Vooruitgang], [gradueel], [alleen binnen een paradigma],
)

De *science wars* draaien rond de vraag of feiten ontdekt of geconstrueerd worden. Bepalen de feiten de uitkomst van een dispuut, of bepaalt die uitkomst wat de feiten zijn?

Het probleem met Kuhn is dat die de dwingende kracht van feiten onderschat. Het experiment van Michelson en Morley (1887) vond herhaaldelijk geen ether. Die feiten dwongen de fysica het etherparadigma te verlaten, wat tot de relativiteitstheorie leidde. Het voordeel van Kuhn is een realistisch beeld van hoe wetenschap zich ontwikkelt, met sociale, psychologische en historische factoren.

== Slot <sec:wetenschap-slot>

#table(
  columns: (auto, 1fr, 1fr),
  [*Positie*], [*Criterium*], [*Belangrijkste probleem*],
  [Logisch positivisme], [verifieerbaar en geverifieerd], [te inclusief en te streng],
  [Popper], [falsifieerbaar], [te streng, onrealistisch, contra-intuïtief],
  [Kuhn], [problem solving, afhankelijk van het paradigma], [onderschat de kracht van feiten],
)

Het demarcatieprobleem is niet definitief beantwoord.

== Literatuur: _Denken over leven_, "Wat is wetenschap?" <sec:denken-over-leven>

Het boekhoofdstuk volgt dezelfde lijn. Hieronder staat wat het toevoegt aan de slides.

Het demarcatieprobleem speelt in de gezondheidszorg (welke behandeling wordt terugbetaald), de milieuzorg (preventie van rampen) en het onderwijs (creationisme in de les biologie). Het onderscheid was historisch niet altijd scherp: Copernicus deed onderzoek in de medische astrologie. Het is moeilijk, omdat wetenschappen veranderlijk en onderling heel verschillend zijn.

Het boek verwerpt drie antwoorden: pseudowetenschap is onjuist, niet op observatie gebaseerd, of niet verifieerbaar. Bij het tweede wijst het op Hume: we nemen oorzaken nooit als oorzaken waar.

=== Popper in het boek <sec:boek-popper>

Popper vond metafysische ideeën niet waardeloos, in tegenstelling tot de Wiener Kreis. Ze kunnen als *metafysisch onderzoeksprogramma* de wetenschap vooruithelpen. Een ad hoc-hypothese mag, zolang ze de theorie niet immuun maakt. Wie bij een mislukte telekinese de aanwezigheid van critici de schuld geeft, maakt de theorie onfalsifieerbaar.

Falsifieerbaar is niet hetzelfde als gefalsifieerd. Weerlegde astrologische of creationistische uitspraken blijven daardoor wetenschappelijk. Een mogelijke verdediging is dat falsifieerbaarheid wel noodzakelijk is, maar niet voldoende.

=== Kuhn in het boek <sec:boek-kuhn>

Een nieuw paradigma wint niet altijd omdat het meer problemen oplost, wel omdat wetenschappers dat zo inschatten. Handboeken herschrijven de geschiedenis daarna vanuit de winnaar. Toch is Kuhn geen extreme relativist: eenvoud en vruchtbaarheid komen in crisisperiodes telkens terug, al verschilt hun gewicht.

Kuhns schokken lijken op Goulds _punctuated equilibrium_ in de evolutie, Poppers kleine stappen op het gradualisme.

*Intelligent Design* beweert dat sommige eigenschappen, zoals het zweepstaartje van _E. coli_, *onreduceerbaar complex* zijn. Zonder één onderdeel werken ze niet, dus kunnen ze niet stapsgewijs geëvolueerd zijn. Daniel Dennett antwoordt dat ID geen testbare alternatieve hypothese, experimenten of problemen aanbrengt. Volgens het criterium van problem solving is ID dus geen wetenschap.
