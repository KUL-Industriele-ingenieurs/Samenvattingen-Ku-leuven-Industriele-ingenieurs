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

Wetenschap geldt als een hoog goed dat vooruitgang brengt. Veel maatschappelijke vooruitgang komt van wetenschap via technologie, bijvoorbeeld antibiotica die mensen van de dood redden. Overheden, bedrijven (leerstoelen, contractonderzoek) en het FWO investeren er daarom veel in. "Wetenschap toont aan dat" weegt zwaar, ondanks fraude, de replicatiecrisis en dalend vertrouwen.

De vraag doet ertoe voor duurzaam beleid. Armoedebestrijding en preventie van natuurrampen moeten op wetenschap steunen. Wie doet alsof iets wetenschappelijk onderbouwd is, bewust of niet, kan dat beleid misleiden.

=== Rationalisme en empirisme <sec:rationalisme-empirisme>

Wetenschapsfilosofie is pas sinds het begin van de 20e eeuw een apart vak, daarvoor hoorde ze bij de kennisleer (epistemologie). Die vraagt naar de oorsprong van kennis, met twee klassieke antwoorden:

#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  [], [*Rationalisme* (rede)], [*Empirisme* (ervaring)],
  [Voorbeeld], ["Alle bachelors zijn ongetrouwde mannen"], ["De kamer is warm"],
  [Type], [analytisch a priori], [synthetisch a posteriori],
  [Informatie], [zit in de definitie, los van waarneming], [wordt toegevoegd na waarneming],
  [Waarde], [zekerheid zonder nieuwheid], [nieuw, maar onzeker],
))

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

#block(breakable: false, table(
  columns: (auto, 1fr),
  [*Claim*], [*Voorbeeld*],
  [Normatief], [Een wetenschappelijke uitspraak moet verifieerbaar en geverifieerd zijn.],
  [Descriptief], [Deze theorie is pseudowetenschappelijk, want verifieerbaar maar niet geverifieerd.],
  [Positief], [Deze zin is wetenschappelijk, want verifieerbaar en geverifieerd.],
  [Negatief], [Deze hypothese is pseudowetenschappelijk, want niet verifieerbaar en niet geverifieerd.],
))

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

Volgens Popper is een uitspraak wetenschappelijk als ze *falsifieerbaar* (weerlegbaar) is. Popper (Wenen, 1902) vluchtte voor het nazisme en pleitte in _The Open Society_ voor een samenleving die open staat voor kritiek, net zoals de wetenschap.

Popper wilde een scherp criterium dat de wetenschap en haar universele wetten redt. Zijn criterium is normatief, niet descriptief (_Logik der Forschung_, 1935; het boek zegt 1934). Anders dan de Wiener Kreis vond Popper metafysische ideeën niet waardeloos. Ze kunnen als *metafysisch onderzoeksprogramma* de wetenschap vooruithelpen, ook al zijn ze zelf nog niet testbaar. Zo noemde hij het darwinisme eerst tautologisch ("enkel overlevers overleven"), al nuanceerde hij dat later tot moeilijk te testen maar niet ontestbaar.

=== Falsificationisme <sec:falsificationisme>

*Verifiëren* is aantonen dat een uitspraak waar is, *falsifiëren* is aantonen dat ze onwaar is. "Alle wetenschappers zijn mannen" falsifieer je met één vrouwelijke wetenschapper. Een bewering is wetenschappelijk als je in theorie observaties of experimenten kunt bedenken die haar tegenspreken. Een theorie moet dus kunnen botsen met de realiteit. Falsifieerbaarheid is zo volgens Popper een noodzakelijke en voldoende voorwaarde voor wetenschap. Let op het verschil tussen *falsifieerbaar* (de jure, in theorie weerlegbaar) en *gefalsifieerd* (de facto, effectief weerlegd). "Het regent" is falsifieerbaar, ook als je het nog niet gecontroleerd hebt.

Het verschil met verificatie zit in de logica. Duizend witte zwanen bewijzen nooit dat alle zwanen wit zijn, maar één zwarte zwaan weerlegt die bewering meteen. Wetenschap is daarom geen verzameling zekerheden, maar een systeem van gissingen en verwachtingen dat standhoudt zolang het tests doorstaat. Die weerlegging volgt de *modus tollens*, een geldige redeneervorm. Zijn beide premissen waar, dan volgt de conclusie noodzakelijk. De *modus ponens* is de andere geldige vorm ("als $T$ dan $O$, en $T$, dus $O$").

#argument(
  ([Als de theorie $T$ juist is, dan doet zich $O$ voor.], [We observeren niet-$O$.]),
  [De theorie $T$ is onjuist.],
)

Einsteins relativiteitstheorie nam dat risico. Ze voorspelde dat de zwaartekracht van de zon sterrenlicht over een bepaalde hoek afbuigt. Een andere hoek of geen afbuiging had de theorie weerlegd, en net daarom was ze wetenschappelijk. Eddington bevestigde de voorspelling in 1919, wat Newtons theorie onder druk zette.

De psychoanalyse neemt dat risico niet. Ze stelt dat neurotische problemen uit onbewuste conflicten komen, zoals de wens van een jongen om zijn vader te doden (het Oedipuscomplex van Freud, de vader van de psychoanalyse). Toont een patiënt geen vijandigheid maar liefde, dan noemt de analyticus dat onderdrukking of reactieformatie. De tegenobservatie wordt zo nog sterker bewijs voor de theorie. Geen enkele klinische waarneming kan de psychoanalyse weerleggen, en dat heet *immunisatie*.

=== Wetenschappelijke vooruitgang <sec:popper-vooruitgang>

Wetenschap gaat bij Popper stapsgewijs vooruit (*gradualisme*), doordat onderzoekers actief naar weerlegging zoeken. Na een weerlegging formuleren ze een betere theorie die nieuwe feiten voorspelt en de oude theorie als speciaal geval behoudt.

"Water kookt altijd bij 100 °C" klopt in je keuken op zeeniveau. Op een berg kookt water al bij 90 °C, dus de oude theorie is gefalsifieerd. De betere theorie zegt dat het kookpunt van de luchtdruk afhangt. De oude regel blijft gelden als speciaal geval bij zeeniveau-druk.

Popper ziet dit als een evolutionair proces (@fig:popper). Een probleem oefent selectiedruk uit, en concurrerende theorieën vormen de variatie. Strenge tests elimineren de zwakke voorstellen via falsificatie. De overlevende theorie is niet bewezen waar, maar *gecorroboreerd* (voorlopig aanvaard). Ze moet falsifieerbaar blijven en leidt altijd tot een nieuw, dieper probleem. Hier verschilt Popper van Darwin: volgens Darwin is biologische vooruitgang enkel lokaal (*adaptedness* tegenover voorgangers), terwijl Popper wel vooruitgang ziet, in de natuur en in de wetenschap. Het boek voegt toe dat bij Popper enkel relatieve waarheden bereikbaar zijn.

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

Popper trekt ook een politieke analogie met democratie. Net zoals we slechte politici via verkiezingen kunnen afzetten, moet wetenschap foute ideeën kunnen wegselecteren. In beide gevallen draait het om fouten corrigeren.

=== Kritiek op Popper <sec:popper-kritiek>

*Normatief te streng.* Een mislukte test weerlegt een theorie niet automatisch, om drie redenen:
+ Het experiment kan fout lopen doordat niet alle condities constant bleven of interfererende factoren meespeelden.
+ De waarneming kan fout zijn door slecht afgestelde apparatuur, een afgeleide waarnemer of onwillige proefpersonen.
+ Een *ad hoc-hypothese* vangt de botsing op door de theorie licht aan te passen.

Toen Jupiter niet de baan volgde die uit Newtons theorie kwam, nam men een extra hemellichaam in de buurt aan. Die *ad hoc*-hypothese is aanvaardbaar omdat je ze zelf kunt falsifiëren. Bij telekinese gebeurt het omgekeerde: als een proef mislukt, geeft men kritische waarnemers de schuld. Dat maakt de theorie immuun voor elke test en is dus onwetenschappelijk.

*Descriptief onjuist.* Wetenschappers zijn geen "intellectuele masochisten" die meteen hun eigen theorie proberen te ontkrachten. In de praktijk zoeken ze bij de eigen theorie bevestiging en bij die van anderen weerlegging (*(dis)confirmation bias*). Soms houden ze ook dogmatisch vast aan hun hypothese. In zijn latere werk _Unended Quest_ gaf Popper toe dat wat dogmatisme vruchtbaar kan zijn en dat falsificatie minder streng werkt.

*Contra-intuïtief.* Veel astrologische uitspraken (zoals over sterrenbeeld en persoonlijkheid) zijn falsifieerbaar en zelfs al weerlegd door onderzoek (Carlson, 1985). Hetzelfde geldt voor het jonge-aarde creationisme, dat de schepping in een niet zo ver verleden plaatst (één creationist rekende 4004 v.Chr. uit). Volgens Popper zijn dat dus wetenschappelijke uitspraken, hoogstens slechte wetenschap. Een mogelijke redding is dat falsifieerbaarheid wel noodzakelijk is, maar niet voldoende.

== Thomas Kuhn <sec:kuhn>

Volgens Kuhn verloopt wetenschap sprongsgewijs, via *paradigmaverschuivingen*. Kuhn (1922) was theoretisch fysicus (Ph.D. Harvard) en werd later wetenschapshistoricus. Bij het lezen van Aristoteles' fysica besefte hij dat oude wetenschap niet dom was, maar *coherent binnen haar eigen begrippenkader* (de "Aristoteles-ervaring"). Zijn hoofdwerk is _The Structure of Scientific Revolutions_ (1962).

Popper stelt een normatieve vraag: hoe moet wetenschap werken? Kuhn stelt een descriptieve vraag: hoe werkte wetenschap feitelijk in de geschiedenis?

=== Paradigma en normale wetenschap <sec:paradigma>

#concept(title: "Paradigma")[
  Het volledige gedeelde denkkader (regels, waarden, aannames, technieken) van een wetenschappelijke gemeenschap. Het bepaalt wat wetenschappers zien en wat een geldig probleem en een aanvaardbare oplossing is.
]

Binnen een paradigma doen wetenschappers *normale wetenschap*: puzzels oplossen. Het paradigma zelf staat niet ter discussie, want handboeken geven het als dogma door aan nieuwe generaties. Wetenschap is dus conservatief: wetenschappers verdedigen en verfijnen hun paradigma, terwijl Popper juist wil dat ze hun theorie blijven proberen te weerleggen. Het paradigma werkt als een *filter* dat bepaalt wat onderzoekers verwachten te zien: als je een planeet verwacht, zie je minder snel een komeet. Een *anomalie* (afwijkende waarneming) wijt men daarom eerst aan de onderzoeker of de methode, of vangt men op met een *ad hoc*-hypothese.

In het ptolemeïsche paradigma stond de aarde onbeweeglijk in het centrum. Planeten maakten aan de hemel soms een lusbeweging, wat niet strookte met perfecte cirkelbanen. Astronomen hielden toch de aarde in het centrum en voegden *epicycli* toe (cirkels op cirkels), waardoor het model steeds ingewikkelder werd.

=== Wetenschappelijke revoluties <sec:revoluties>

Een paradigma valt pas als de anomalieën zich opstapelen en niet meer te negeren zijn (@fig:kuhn). Dan volgt een *crisis*, waarin het vertrouwen wegzakt en wetenschappers *buitengewoon wetenschappelijk onderzoek* doen met rivaliserende paradigma's. Uiteindelijk aanvaardt de gemeenschap een nieuw kader, vaak via een *Gestaltswitch*, en begint een nieuwe normale wetenschap. Dat verloop lijkt op Goulds _punctuated equilibrium_ (1972) in de evolutie: lange periodes van stilstand afgewisseld met plotse schokken, tegenover Poppers *gradualisme*.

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

Bij de overgang naar het heliocentrisme werden de berekeningen voor onder meer Mars en Mercurius onhandelbaar complex. In die crisis stelde Copernicus de zon in het centrum, wat de waarnemingen veel eenvoudiger verklaarde. Door Galileo en Kepler volgden steeds meer wetenschappers in de 16e en 17e eeuw.

Moderne voorbeelden zijn AI en de cosmologie. Daar krijgen oude pijlers (Lambda-CDM, Hubble-constante, dark matter, dark energy) steeds meer tegenobservaties, dus er moet een nieuwe theorie komen die alles verklaart. Kurzgesagt maakte hierover een video: #link("https://www.youtube.com/watch?v=zozEm4f_dlw")

=== Incommensurabiliteit en vooruitgang <sec:incommensurabiliteit>

Paradigma's zijn *incommensurabel* ("geen gemene maat"): ze delen geen standaarden, definities, problemen of methoden om te bepalen welke beter is. Hetzelfde begrip betekent iets anders in elk kader. Massa is bij Einstein omzetbaar in energie en bij Newton niet, zodat een gesprek tussen beide paradigma's een dovemansgesprek wordt. Wetenschappers zien daardoor letterlijk een andere wereld.

De overstap is daarom geen puur rationele keuze. Retoriek, propaganda en een overtuigend boegbeeld helpen om collega's te "bekeren". Bij Popper drijven feiten de verandering, bij Kuhn de overtuiging van de gemeenschap. Een nieuw paradigma wint omdat wetenschappers inschatten dat het meer problemen kan oplossen (_the proof of the pudding is in the eating_). Daarna herschrijven handboeken de geschiedenis vanuit de winnaar (*whiggish* geschiedschrijving), zodat de huidige stand van zaken het onvermijdelijke hoogtepunt lijkt.

Binnen normale wetenschap is er cumulatieve vooruitgang: laat-ptolemeïsche astronomen wisten meer dan vroege. Over een revolutie heen is er geen cumulatieve vooruitgang. Elk paradigma creëert namelijk zijn eigen problemen en antwoorden, dus de overgang is een breuk en geen stap dichter bij de absolute waarheid.

Toch is Kuhn geen extreme relativist. In crisisperiodes duiken telkens dezelfde wetenschappelijke standaarden op, vooral *eenvoud* en *vruchtbaarheid*. Vruchtbaarheid betekent dat een theorie voorspellingen doet en nieuwe technologie mogelijk maakt, zoals hersenscanners en straalmotoren. Alleen het gewicht van die standaarden verschilt per tijdperk en per onderzoeker. Vroeger woog interne consistentie zwaar, terwijl de huidige fysica niet-consistente relativiteits- en kwantumtheorie naast elkaar aanvaardt omwille van hun vruchtbaarheid.

=== Kuhn en het demarcatieprobleem <sec:kuhn-demarcatie>

Er bestaat bij Kuhn geen universeel demarcatiecriterium, want het hangt af van het paradigma. Binnen een paradigma is normale wetenschap *problem solving*: constructief puzzels oplossen volgens gedeelde regels. Pseudowetenschap zoekt geen problemen op en lost ze niet op, maar verzamelt alleen bevestiging en bespreekt zijn problemen niet. Het is ook pseudowetenschap als iemand de regels van het gevestigde paradigma systematisch negeert en daardoor buiten de erkende gemeenschap valt. Wat als wetenschap geldt, is dus consensus in een sociaal-historische context (de *sociologische wending*).

=== Science wars <sec:science-wars>

#block(breakable: false)[
  #table(
    columns: (auto, 1fr, 1fr),
    [], [*Popper*], [*Kuhn*],
    [Waarheid], [objectieve werkelijkheid die we benaderen], [relatief aan het paradigma (relativisme)],
    [Verandering], [falsificatie, rationeel en universeel], [revolutie, ook sociaal],
    [Vooruitgang], [gradueel (*gradualisme*)], [cumulatief binnen een paradigma, niet over een revolutie heen (*punctuated equilibrium*)],
  )
]

De *science wars* draaien rond de vraag of feiten ontdekt of geconstrueerd worden. Bepalen de feiten de uitkomst van een discussie, of bepaalt de uitkomst van het dispuut wat als feit geldt? De eerste positie heet *neoconservatief* (feiten sturen de wetenschap), de tweede *postmodern* (het is cultuur- of paradigma-afhankelijk). Kuhn staat aan de postmoderne kant.

*Probleem met Kuhn:* hij overschat sociale druk en onderschat de dwingende kracht van empirische feiten. Het experiment van Michelson en Morley (1887) vond herhaaldelijk geen ether. Dat leidde tot Einsteins relativiteitstheorie. Die harde feiten dwongen fysici om het etherparadigma te verlaten, ongeacht sociale voorkeuren.

*Voordeel van Kuhn:* zijn model geeft een historisch realistisch beeld van hoe wetenschap echt werkt, inclusief sociale, psychologische en historische factoren. Die sociale processen zijn congressen, conferenties, workshops, gezamenlijk publiceren en het onderwijs, waarmee het paradigma wordt overgedragen.

== Slot <sec:wetenschap-slot>

#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  [*Positie*], [*Criterium*], [*Belangrijkste probleem*],
  [Logisch positivisme], [verifieerbaar en geverifieerd], [te inclusief en te streng],
  [Popper], [falsifieerbaar], [te streng, descriptief onjuist, contra-intuïtief],
  [Kuhn], [problem solving, afhankelijk van het paradigma], [onderschat de dwingende kracht van feiten],
))

Het demarcatieprobleem is niet definitief beantwoord.

== Literatuur: _Denken over leven_, "Wat is wetenschap?" <sec:denken-over-leven>

Het verplichte boekhoofdstuk volgt dezelfde lijn. Hieronder staan de begrippen en voorbeelden die het toevoegt aan de slides.

=== Maatschappelijk belang en mislukte criteria <sec:boek-inleiding>

Het demarcatieprobleem raakt drie maatschappelijke domeinen (Hansson, 2014):
- *Gezondheidszorg:* alleen behandelingen met wetenschappelijk bewijs (zoals dubbelblind gerandomiseerd onderzoek) worden terugbetaald. Over de wetenschappelijkheid van homeopathie en psychoanalyse wordt uitvoerig gediscussieerd.
- *Milieuzorg:* preventie tegen overstromingen of bosbranden moet op wetenschap steunen, niet op wichelarij of tarotkaarten.
- *Onderwijs:* in de VS willen creationisten hun leer naast de evolutietheorie in de biologieles krijgen.

Historisch was die grens minder scherp, want Copernicus deed nog onderzoek in de medische astrologie. Bovendien zijn wetenschappen veranderlijk en onderling sterk verschillend, wat één scherpe definitie bemoeilijkt.

#block(sticky: true)[Het boek verwerpt drie intuïtieve antwoorden:]
+ *Pseudowetenschap is onjuist:* ook wetenschap kan fout zijn, en alledaagse of morele uitspraken ("moorden is verwerpelijk") zijn juist zonder wetenschap te zijn. Jonge-aarde creationisme (4004 v.Chr.) botst wel met wetenschappelijke dateringen. De aarde is minstens 4,5 miljard jaar oud en het leven minstens 2,5 miljard jaar, maar onjuistheid alleen verklaart pseudowetenschap niet.
+ *Niet op observatie gebaseerd:* wetenschap gebruikt ook onobserveerbare zaken zoals zwaartekracht en oorzakelijkheid. David Hume wees er al op dat we een oorzaak nooit zelf waarnemen, alleen dat gebeurtenis $B$ telkens volgt op $A$.
+ *Niet verifieerbaar:* claims over kwaadaardige aardstralen (radiësthesie) zijn niet meetbaar en dus niet verifieerbaar, maar strenge verificatie sluit ook universele wetten uit.

=== Intelligent Design vs. Daniel Dennett <sec:boek-id-dennett>

*Intelligent Design* (ID), verdedigd door onder anderen biochemicus Michael Behe, aanvaardt veel van het darwinisme maar beperkt de reikwijdte ervan. Volgens ID bezitten sommige structuren *onreduceerbare complexiteit* (_irreducible complexity_). Het zweepstaartje (_flagellum_) van _E. coli_ bestaat bijvoorbeeld uit ongeveer 30 eiwitcomponenten die allemaal nodig zijn. Een voorloper met 17 of 29 onderdelen zou niet werken en dus geen selectievoordeel bieden, zodat stapsgewijze evolutie onmogelijk lijkt. ID besluit dat een Intelligente Ontwerper zulke eigenschappen vooruitziend ontwierp.

Filosoof Daniel Dennett (2005) antwoordt dat ID geen enkele testbare alternatieve hypothese, geen experiment en geen onderzoeksprogramma levert. ID-aanhangers zeggen niet wie of wat die ontwerper is. Volgens Dennett zouden jonge wetenschappers er enthousiast in hun labs aan werken als er testbare details waren. Volgens Kuhns criterium van *problem solving* is ID dus geen wetenschap. Dit is een ander ID dan het intelligent design-argument uit @sec:intelligent-design-argument, dat gaat over een vaste hiërarchie en ethiek.

== Overhoorvragen <sec:overhoor-wetenschap>

+ *Waarom maakt het verificatiecriterium universele wetten onmogelijk?* \ Je kunt nooit alle gevallen en omstandigheden controleren, en inductie wettigen met vroeger succes is een cirkelredenering (_petitio principii_).
+ *Hoe gebruikt Popper de modus tollens, en hoe ontsnapt de psychoanalyse daaraan?* \ Als theorie $T$ observatie $O$ voorspelt maar we niet-$O$ meten, is $T$ onwaar. De psychoanalyse voorkomt dit via immunisatie, door tegenbewijs als onderdrukking te verklaren.
+ *Noem drie redenen waarom Poppers criterium te streng, descriptief onjuist of contra-intuïtief is.* \ Normatief te streng door meetfouten of falsifieerbare *ad hoc*-hypotheses (Jupiter), descriptief onjuist door *confirmation bias*, en contra-intuïtief omdat weerlegde astrologie toch falsifieerbaar blijft.
+ *Wat betekent incommensurabiliteit bij Kuhn, en welk gevolg heeft dat voor vooruitgang?* \ Opeenvolgende paradigma's delen geen standaarden of definities (massa bij Newton vs. Einstein), dus is er enkel cumulatieve vooruitgang binnen normale wetenschap en niet over revoluties heen.
+ *Waarom is Intelligent Design volgens Daniel Dennett geen wetenschap?* \ ID verklaart het zweepstaartje van _E. coli_ met onreduceerbare complexiteit, maar biedt geen testbare hypothese of onderzoeksprogramma en faalt dus op Kuhns *problem solving*.
