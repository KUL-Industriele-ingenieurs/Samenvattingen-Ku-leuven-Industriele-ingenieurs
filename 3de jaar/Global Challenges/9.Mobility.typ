#import "../../school-template.typ": *

= Mobility <ch:mobility>
== Introductie mobiliteit <sec:intro-mobility>

In deze module bespreken we dit:
- *Uitdagingen*: vervoer van personen en goederen
- *Huidige acties*: duurzaam transport en het 4S-framework
- *Structurele oplossingen*: de echte kost aanrekenen en infrastructuur
- *Technologie*: de rol van toekomstige oplossingen

== Main challenges mobiliteit <sec:main-challenges-mobility>

Wat zijn de main challenges van mobiliteit? In België is vooral de beschikbare ruimte gelimiteerd, maar ook in andere steden in de wereld. Het is moeilijk om rail- of tramlijnen toe te voegen, of ruimte terug te geven aan voetgangers en fietsers ten koste van auto's en vrachtwagens.

De demand voor mobiliteit blijft wel verhogen, niet alleen met e-commerce zoals pakjesdiensten, maar ook door woon-werkverkeer.

#figure(
  image("assets/Mobiliteitgebruik-in-vlaanderen-over-de-tijd.png", width: 9cm),
  caption: [Mobiliteit in Vlaanderen over de tijd (voertuigkilometers)],
  label: <fig:Mobiliteitgebruik-in-vlaanderen-over-de-tijd>,
)

Let op, de y-as begint niet bij nul (@fig:Mobiliteitgebruik-in-vlaanderen-over-de-tijd). Het aantal voertuigkilometers in Vlaanderen (personen en vracht samen) is tussen 2005 en 2016 dus niet verdubbeld maar met ongeveer 9% gestegen. Bij de kleine bestelwagens voor e-commerce en pakjes is dat 23%.

Dit werd nog erger tijdens COVID-19 waarbij thuislevering explodeerde:

#figure(
  image("assets/Parcel-verhoging-.png", width: 8cm),
  caption: [Aantal geleverde pakjes door bpost],
  label: <fig:Parcel-verhoging->,
)

Het aantal pakjes in België steeg sinds 2013 met 15% per jaar en verdubbelde in 2020 ten opzichte van 2019 (@fig:Parcel-verhoging-). Vanaf 2020 is het alleen blijven groeien.

#figure(
  image("assets/Impact-van-verschillende-soorten-transport.png", width: 10.5cm),
  caption: [Externe milieukost per 100 tonkilometer voor verschillende transportmodi],
  label: <fig:Impact-van-verschillende-soorten-transport>,
)

Het is duidelijk dat kleine bestelwagens de grootste externe milieukost hebben per 100 tonkilometer (@fig:Impact-van-verschillende-soorten-transport).

Al deze verhogingen zorgen voor meer files, tijdsverspilling en vervuiling. In Vlaanderen, België en Europa is transport verantwoordelijk voor ongeveer 20% van de koolstofuitstoot.

Met internationaal transport zoals vliegtuigen en schepen erbij is dat 35-50%. Duurzame oplossingen zijn dus nodig.

== Huidige acties
=== Duurzame transport mogelijkheden <sec:duurzame-transport-mogelijkheden>

De vraag naar mobiliteit en freight transport blijft groeien bij beperkte ruimte. De uitdagingen vragen een combinatie van strategieën.

Om dit te structureren verdelen we ze in 4 categorieën, gerangschikt van meest naar minst effectief, het 4S-framework:

+ *Suppress trips*: onnodige reizen vermijden, bv. thuiswerken en online meetings
+ *Shorten distance* (Afstand verkorten): dichter bij werk wonen, basisvoorzieningen (winkels, scholen) in de buurt
+ *Shift mode*
  - auto vervangen door fiets of openbaar vervoer
  - treinen en schepen hebben veel lagere milieukost per 100 tonkilometer dan vrachtwagens
+ *Smarter technology* (Betere technologie)
  - verlaagde de milieukost tussen 2000 en 2014 (@fig:Verminderde-impact-van-transport-door-nieuwe-technolgoie)
  - technologie alleen lost niet alles op

#figure(
  image("assets/Verminderde-impact-van-transport-door-nieuwe-technolgoie.png", width: 9.5cm),
  caption: [Daling van de externe milieukost door betere technologie (2000–2014)],
  label: <fig:Verminderde-impact-van-transport-door-nieuwe-technolgoie>,
)

=== Personenmobiliteit <sec:persoon-mobiliteit>

Dit deel bekijkt de *shift mode* voor persoonlijk vervoer, te beginnen met fietsen. Hoe meer mensen fietsen, hoe duurzamer ons mobiliteitssysteem wordt. Hoe zorgen we ervoor dat zoveel mogelijk mensen fietsen? In Vlaanderen groeit het fietsgebruik deels door e-bikes, maar ook door betere fietsinfrastructuur en hogere verkeersveiligheid. Onveiligheid is immers een belangrijke reden waarom mensen niet fietsen of ouders hun kinderen niet laten fietsen.

Veiligheid verhogen is dus heel belangrijk met een paar voorbeelden zoals:

- *Fietspaden*
- *Gescheiden wegen*: wegen apart van auto's
- *Circulation plans*

Een circulatieplan is een systeem waarbij je het verkeer doorheen de stad stuurt met eenrichtingsstraten en doodlopende straten.

Het duwt doorgaand verkeer over langere afstand uit de stad en laat lokaal verkeer toe.

#wrap-figure(
  image("assets/Circulair-plan-Leuven.png", width: 8.5cm),
  caption: [Circulatieplan Leuven: effect op fietsers en auto's],
  label: <fig:Circulair-plan-Leuven>,
)[
  In 2016 werd een circulatieplan ingevoerd in Leuven om het centrum meer autovrij te maken, met minder straatparkeren en meer plaats voor voetgangers en fietsers.

  Om het plan te beoordelen hebben ze de hoeveelheid fietsers en auto's voor en na het plan gemeten (@fig:Circulair-plan-Leuven). In het centrum kwamen er 44% meer fietsers en 19% minder auto's.

  In Gent werd een gelijkaardig plan ingevoerd waarbij ze 50-60% meer fietsers zagen en 17% minder auto's.
]

Nog een belangrijke shift is publiek transport. Mensen vervoeren met publiek transport zoals bussen in plaats van auto's is alleen effectief als genoeg mensen het gebruiken. Je hebt bijvoorbeeld 10 mensen nodig op een bus om minder impact te hebben dan auto's.

We kunnen publiek transport aantrekkelijker maken door:
- meer comfort
- op tijd rijden
- een hoge frequentie van bussen en treinen
- een travel time van max. 1.5x die van de auto

==== Netwerk met hiërarchie <sec:netwerk-hierarchie>

Niet elk type openbaar vervoer past bij elke verplaatsing: een bus is bijvoorbeeld niet geschikt om snel lange afstanden af te leggen, een trein wel. Daarom bouw je het netwerk op als een hiërarchie van twee lagen (@fig:Network-opdeling). De grote stromen gaan over het *core network*, met lijnen met een hoge frequentie, een hoge doorvoer (_throughput_) en een hoge snelheid. Voor de kleinere stromen zijn er *flexible flows*: flexibele, on-demand diensten die mensen zo snel mogelijk naar het core network brengen.

#figure(
  image("assets/Network-opdeling.png", width: 8cm),
  caption: [Opdeling in core network en flexible flows],
  label: <fig:Network-opdeling>,
)

==== Transit oriented development <sec:transit-oriented-development>

Zo'n netwerk kun je ook gebruiken om te sturen waar mensen gaan wonen.

#concept(title: "Transit oriented development (TOD)")[
  Ruimtelijke ontwikkeling die woningen en voorzieningen groepeert rond het openbaar vervoer. Daardoor moeten mensen minder ver verplaatsen en daalt de uitstoot van mobiliteit.
]

@fig:Hoge-en-flexiable-lijnen-Leuven- toont een van de ontwerpen voor de regio rond Leuven. De rode lijnen vormen het core network, met snelle en frequente verbindingen tussen de steden. De blauwe lijnen rijden minder vaak en brengen mensen naar die rode lijnen. In sommige gebieden is er geen vaste dienst, en daar wordt wonen afgeraden.

#figure(
  image("assets/Hoge-en-flexiable-lijnen-Leuven-.png", width: 100%),
  caption: [Core lines (rood) en feeder lines (blauw) rond Leuven],
  label: <fig:Hoge-en-flexiable-lijnen-Leuven->,
)

==== Voorbeelden van flexible flows <sec:voorbeelden-on-demand-systemen>

Twee on-demand systemen tonen hoe je mensen flexibel tot bij het core network brengt.

+ *Clustered on demand*: Hierbij rijden er constant bussen op de main road. Wie een bus nodig heeft, vraagt die aan. Dan rijdt een bus naar een cluster en brengt die mensen naar de main road.

  #figure(
  image("assets/Clustered-on-demand.png", width: 8.5cm),
  caption: [Clustered on demand],
  label: <fig:Clustered-on-demand>,
  )

+ *Zigzaglijnen* (@fig:Zig-zag-systeem)
  - ochtendspits: bus pikt mensen op langs zigzagpad naar het centrum
  - men onderzoekt of een directe terugrit de frequentie richting centrum verhoogt (@fig:Zig-Zag-direct-naar-centrum)

#grid(
  columns: 2,
  gutter: 1em,
  align: bottom,
  [#figure(
    image("assets/Zig-zag-systeem.png", width: 100%),
    caption: [Zigzagsysteem],
    label: <fig:Zig-zag-systeem>,
  )],
  [#figure(
    image("assets/Zig-Zag-direct-naar-centrum.png", width: 100%),
    caption: [Zigzaglijn met directe hoofdroute terug],
    label: <fig:Zig-Zag-direct-naar-centrum>,
  )],
)


Beide systemen hebben ook nadelen en kunnen de bereikbaarheid voor sommige reizigers verslechteren. Er moet onderzocht worden welke effecten er zijn en wat de alternatieven zijn.

==== 15-minutenstad en Mobility as a Service <sec:15-minutenstad-maas>

Twee andere concepten passen ook in het 4S-framework. In een *15-minutenstad* zijn werk, school en winkels binnen 15 minuten te voet of met de fiets bereikbaar (*shorten distance*). *Mobility as a Service (MaaS)* is een digitaal platform waarop je openbaar vervoer en deelmobiliteit plant, boekt en betaalt, zodat je geen eigen auto nodig hebt (*shift mode* en *suppress*).

@fig:Transport-percentages-201-2017-Vlaanderen toont de modale verdeling in Vlaanderen (2017, \~68% auto, waarvan bijna 50% als bestuurder, en \~11% trein):

#wrap-figure(
  image("assets/Transport-percentages-201-2017-Vlaanderen.png", width: 8.5cm),
  caption: [Modale verdeling in Vlaanderen (2017)],
  label: <fig:Transport-percentages-201-2017-Vlaanderen>,
)[
  Sommige mensen denken dat je voor 10% minder autoverkeer de treinen naar Brussel in de piekuren bijvoorbeeld moet verdubbelen. Dit lijkt onmogelijk met de huidige piekuurdrukte die er al is met treinvervoer naar Brussel en Antwerpen.

  Maar deze aanname is niet correct. Als we alleen het woon-werkverkeer in de spits naar Brussel bekijken, worden treinen al voor 36% gebruikt (tegenover 34% met de auto), met nog 17% ander openbaar vervoer. Dit toont dat een reductie van 5-10% in auto's naar Brussel, wat al enorm veel files zou verminderen, maar ongeveer 10% verhoging in treincapaciteit vraagt. Dit is wel mogelijk.
]

=== Freight mobiliteit <sec:freight-mobility>

Parcel delivery en trucktransport is een groot deel van de huidige mobiliteit challenges, wat zijn de mogelijkheden om dit te verbeteren?

Lokale regeringen kunnen beperken hoeveel vrachtwagens er mogen rijden, grote vrachtwagens limiteren of een time window opleggen in bepaalde straten.

Nog een optie is *consolidatie*. Het idee is dat alle parcels naar een hub buiten de stad gebracht worden. Van daaruit worden de pakjes op korte afstand vervoerd met kleine vrachtwagens, elektrische voertuigen of E-bikes.

#wrap-figure(
  image("assets/Consolidatie.png", width: 7cm),
  caption: [Consolidatie via een stedelijke distributiehub],
  label: <fig:Consolidatie>,
)[
  *Voordelen:*
  - minder voertuigkilometers: de kleine vrachtwagens zijn beter gevuld en de routes afgestemd op de adressen
  - modal shift van grote vrachtwagens naar kleine elektrische vrachtwagens en E-bikes
  - op langere termijn slimmere technologie, omdat één bedrijf zich op de last mile delivery kan toeleggen en erin kan investeren

  *Nadelen:*
  - sommige bedrijven verliezen hun _unique selling proposition_, zoals eigen time windows of persoonlijk contact
  - het consolideren kost extra geld en tijd
  - het loont alleen bij genoeg parcelvolume, omdat de uitgespaarde kilometers die kost moeten compenseren
]

Nieuwe technologieën kunnen ook bekeken worden zoals drone deliveries, publiek transport als delivery-mogelijkheden, of een aanhangwagen voor pakjes aan trams koppelen.

Elektrificatie is hier ook belangrijk om minder luid te zijn (zodat leveringen 's nachts makkelijker worden) en minder emissies uit te stoten.

== Structurele oplossingen <sec:structurele-oplossingen>

De vraag naar mobiliteit blijft groeien, terwijl de ruimte beperkt is. Policy makers, bedrijven en individuen moeten dus op lange termijn duurzamer gaan kiezen. Het grootste struikelblok is dat mobiliteit nu te goedkoop is.

=== Mobiliteit is te goedkoop <sec:mobiliteit-te-goedkoop>

Omdat mobiliteit zo weinig kost, weegt ze nauwelijks mee wanneer mensen en bedrijven beslissen. Dat zie je op twee niveaus.

Bij de *ruimtelijke planning* wordt vaak geen rekening gehouden met vervoer. In Vlaanderen willen veel mensen een huis op het rustige platteland, maar ook publiek transport voor de deur. Industriële sites liggen vaak dicht bij een snelweg en ver van openbaar vervoer, waardoor de auto voor werknemers bijna de enige optie is.

Bij *individuele keuzes* zie je de *SUV-trend*. Mensen kopen grotere auto's voor het comfort, de veiligheid en ook om te stoefen. Met de hogere emissies en de extra dodelijke ongevallen met voetgangers en fietsers houden ze te weinig rekening. We zouden dus net naar kleinere auto's moeten.

=== De echte kost aanrekenen <sec:echte-kost-mobiliteit>

De oplossing is de prijs van mobiliteit verhogen tot ze de echte milieu- en sociale kost weerspiegelt. Dat gebeurt in twee stappen:

+ Systemen afbouwen die transport kunstmatig goedkoop maken, zoals bedrijfswagens en gratis pakjesleveringen.
+ Waar nodig transport duurder maken, bijvoorbeeld met een prijs op CO#sub[2].

Tegelijk moeten de alternatieven financieel aantrekkelijker worden. Klopt de prijs, dan verwachten we op lange termijn vier effecten:

- mensen gaan dichter bij hun werk wonen
- mensen gaan dichter bij elkaar wonen
- meer mensen werken van thuis
- pakjes- en vrachtvervoer wordt meer gebundeld

Samen raken ze het hele 4S-framework: minder trips, kortere afstanden, een modal shift en slimmere technologie. Wat er concreet in Vlaanderen moet veranderen, staat in @sec:prijs-van-mobiliteit.

=== Infrastructuur <sec:infrastructuur-mobiliteit>

Een tweede soort structurele oplossing is de infrastructuur aanpassen. Een *low emission zone* verlaagt de emissies (vooral NO#sub[x] en NO#sub[2], door minder oude dieselwagens) en verbetert zo de stedelijke luchtkwaliteit (@fig:Lage-emissies-zone-in-Antwerpen).

#figure(
  image("assets/Lage-emissies-zone-in-Antwerpen.png", width: 11cm),
  caption: [Effect van de low emission zone in Antwerpen],
  label: <fig:Lage-emissies-zone-in-Antwerpen>,
)

Tegen sommige opinies in is een lage-emissiezone vooral gunstig voor kwetsbare mensen, want de luchtkwaliteit verbetert, behalve als zij een oude auto hebben.

Circulatieplannen met een duidelijke keuze voor openbaar vervoer, fietsers en voetgangers hebben ook een grote impact, zoals in Leuven.


=== Impact op kwetsbare mensen <sec:impact-op-kwetsbare-mensen>

Iedereen betaalt een prijs voor mobiliteit: tijd van reizen in files, en een gezondheidsimpact door vervuiling.

Persoonlijke noot: Luchtvervuiling door gas- en koolenergiecentrales en vervuiling van transport heeft in totaal meer mensen gedood dan enige rampen die gebeurd zijn door nucleaire energie zoals Fukushima en Tsjernobyl (zie #link("https://www.youtube.com/watch?v=J3znG6_vla0")[de video] van Kurzgesagt). Dan stel ik toch de vraag waarom nucleaire energie een slechte reputatie heeft?

#figure(
  cetz.canvas({
    import cetz.draw: *
    let bronnen = (
      ("Bruinkool", 32.72, schoolRed),
      ("Steenkool", 24.62, schoolRed),
      ("Olie", 18.43, schoolOrange),
      ("Biomassa", 4.63, schoolOrange),
      ("Aardgas", 2.82, amber),
      ("Waterkracht*", 1.30, schoolTeal),
      ("Wind", 0.04, schoolBlue),
      ("Kernenergie", 0.03, schoolBlue),
      ("Zon", 0.02, schoolBlue),
    )
    let sx = 0.24
    let maxx = 35 * sx
    for x in (0, 10, 20, 30) {
      line((x * sx, 0.2), (x * sx, 4.9), stroke: 0.4pt + gray.lighten(40%))
      content((x * sx, 0), text(size: 8pt)[#x], anchor: "north")
    }
    line((0, 0.2), (maxx, 0.2), stroke: 0.8pt + black)
    line((0, 0.2), (0, 4.9), stroke: 0.8pt + black)
    content((maxx / 2, -0.55), text(size: 8.5pt)[Doden per TWh (luchtvervuiling + ongevallen)])
    for (i, (naam, val, kl)) in bronnen.enumerate() {
      let y = 4.55 - i * 0.50
      let w = calc.max(val * sx, 0.04)
      rect((0, y - 0.16), (w, y + 0.16), fill: kl, stroke: none)
      content((-0.18, y), text(size: 8pt)[#naam], anchor: "east")
      content((w + 0.15, y), text(size: 7.5pt)[#str(val).replace(".", ",")], anchor: "west")
    }
  }),
  caption: [Doden per TWh elektriciteit door luchtvervuiling en ongevallen (Our World in Data, op basis van Markandya & Wilkinson, _The Lancet_ 2007, en Sovacool et al., 2016, incl. Tsjernobyl en Fukushima; \*waterkracht is 0,04 zonder de Banqiao-damramp van 1975). De Kurzgesagt-video toont oudere cijfers van Conca (_Forbes_, 2012) per 1.000 TWh (kolen 100.000, zon 440, wind 150, kernenergie 90).],
  label: <fig:Impact-en-doden-Per-TWh-verschillende-soorten-energie>,
)

Als we de prijs van mobiliteit verhogen, moet de sociale impact wel bekeken worden. Armere mensen zouden gecompenseerd moeten worden. Niet met gratis publiek transport of brandstof maar met financiële support of andere opties.

=== Prijs van mobiliteit in Vlaanderen <sec:prijs-van-mobiliteit>

In Vlaanderen weerspiegelt de prijs bij drie activiteiten niet de echte kost.

+ *Bedrijfswagens (company car):* Bedrijven geven liever een auto met gratis brandstof dan een hoger salaris. Voor werknemers is dat financieel aantrekkelijk zonder transportkost, maar het is niet duurzaam. De overheid zou dit systeem moeten terugdraaien.

+ *De kost van publiek transport:* Openbaar vervoer moet financieel aantrekkelijk zijn, maar gratis of te goedkoop leidt tot overconsumptie. Leuvense studenten namen zo op de drukste trajecten de gratis bus voor een paar honderd meter in plaats van te wandelen. Terugbetalingen door bedrijven stimuleren publiek transport, maar zijn minder duurzaam als mensen ver wonen en vaak grote afstanden afleggen.

+ *Pakjestransport (parcel delivery):* 71% van de consumenten wil thuislevering en 65% verwacht die gratis, terwijl 60% same-day of next-day delivery niet nodig vindt. Leveren op één vaste dag per week zou vrachtwagens beter vullen en kilometers besparen. Steeds meer bedrijven vragen intussen terecht geld voor leveringen.

Overconsumptie is algemeen een probleem aangehaald in het boek _Prosperity without growth_ van Tim Jackson:

#quote(block: true)[
  _We spend money we sometimes don't even have, to buy things we don't really need, to pretend we are better than we actually are, to people we don't really care about._
]

#block(breakable: false)[
  #concept(title: "Rekeningrijden")[
    Rekeningrijden (road pricing) betekent dat autobestuurders een prijs betalen naargelang wanneer en waar ze rijden.

    Alle onderzoekers in verkeer en mobiliteit zien het als een cruciaal deel van de oplossing. Het stuurt mobiliteit binnen het 4S-framework (*suppress trips*, *shorten distance* en *shift mode*). Bestuurders gaan op andere momenten rijden om files te vermijden, alternatieven worden aantrekkelijker, carpooling wordt gesteund en kleinere, groenere auto's worden interessanter. Hangt het tarief ook af van het voertuigtype, dan stimuleert het ook *smarter technology*, dus alle vier de S'en.

    Wat de overheid met de opbrengst doet, is minder belangrijk. Ze kan er bijvoorbeeld de belasting op arbeid mee verlagen. Het maatschappelijk draagvlak is wel groter als het geld naar mobiliteit gaat, zoals beter openbaar vervoer.
  ]
]

Types rekeningrijden:
- *Cordon tolling*: betalen bij binnenrijden van zone zoals stad (bv. Londen, Stockholm)
- *GPS- of autogebaseerd*: betalen volgens wanneer en waar je rijdt
- *Road based tolling*: betalen voor gebruik bepaalde wegen (bv. "péage" in Frankrijk)

Welk type de beste keuze is, hangt af van de situatie.


Als mobiliteit duurder wordt of een juistere prijs krijgt, gaat dat een groot long term effect hebben en ervoor zorgen dat alle stakeholders mobiliteit sterker meenemen in hun beslissingen.







== Rol van technologie <sec:rol-van-technologie>

=== Toekomstige technologische oplossingen mobiliteit <sec:toekomstige-technologieen-oplossingen-mobiliteit>

Technologie lost niet alle mobiliteitsproblemen op. Autonome voertuigen (self driving cars) hebben wel een grote impact op freight mobiliteit en op persoonlijke mobiliteit, zowel individueel als met openbaar vervoer (@tab:self-driving-cars).

#figure(
  table(
    columns: (1fr, 1fr),
    align: (left + top, left + top),
    table.header[*Voordelen:*][*Nadelen:*],
    [Waarschijnlijk veiliger met minder ongevallen.], [Mobiliteit wordt goedkoper en aangenamer, want je kan lezen, werken of ontspannen tijdens de rit. Files storen minder, maar de congestie en de emissies nemen waarschijnlijk toe.],
    [Auto's kunnen samenwerken, wat de doorstroming en throughput verbetert.], [Kinderen en ouderen kunnen zonder chauffeur rijden en leggen waarschijnlijk veel meer kilometers af.],
    [Kan car- en ride-sharing verhogen, als we enkele sociale drempels wegnemen.], [Het duurt lang. Al meer dan 20 jaar zegt men dat het binnen 20 jaar zover is, en 2050 is te dicht om klimaatverandering nog te voorkomen.],
  ),
  caption: [Pros en cons van self driving cars],
  kind: table,
) <tab:self-driving-cars>


Kunnen Uber-systemen hier helpen om het duurzaam te maken? In theorie ja, want als je al van A naar B rijdt kun je iemand meenemen. Ride sharing (autodelen) kan helpen om de hoeveelheid auto's en het aantal kilometers te verminderen.

In de praktijk is het vandaag meer een goedkope taxiservice door slecht beschermde chauffeurs die het openbaar vervoer of verplaatsingen te voet vervangt. Op een maatschappelijk vlak moet dat model in vraag gesteld worden.

Op grote schaal kan ride sharing duurzaam zijn, als je mensen meeneemt die toch al van A naar B rijden. Zoals het vandaag gebeurt, is het dat niet.

Technologie kan dus helpen, maar ze moet goed beheerd worden en samengaan met maatregelen met meer impact, zoals een hogere prijs voor mobiliteit.

== Links met andere challenges mobiliteit <sec:links-met-andere-challenges-mobility>

@fig:Links-met-andere-challenges-mobility toont hoe mobiliteit verbonden is met de andere globale uitdagingen.

#figure(
  image("assets/Links-met-andere-challenges-mobility.png", width: 6.5cm),
  caption: [Links met andere challenges: Mobiliteit],
  label: <fig:Links-met-andere-challenges-mobility>,
)

- *Climate and biodiversity*
  - zowat een vijfde van wereldwijde CO#sub[2]-uitstoot (ca. 75 % wegvervoer)
  - stoot ook NOx, SOx en fijn stof uit
- *Raw materials and circular economy*: elektrische voertuigen vragen schaarse grondstoffen, niet altijd duurzaam beschikbaar
- *Economy and governance*: wereldwijde of Europese CO#sub[2]-taks werkt positief op klimaat en duurzame mobiliteit
- *Energy*: elektrische mobiliteit pas echt duurzaam bij duurzame grondstoffen en stroomproductie
- *Inequality*: maatregelen vragen flankerend beleid voor sociale aanvaardbaarheid en betaalbaarheid
