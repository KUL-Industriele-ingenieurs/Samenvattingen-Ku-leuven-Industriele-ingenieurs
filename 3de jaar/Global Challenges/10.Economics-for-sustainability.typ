#import "../../school-template.typ": *

= Economics for sustainability <ch:economics-for-sustainability>

== Introduction <sec:introduction-economics-for-sustainability>

In deze module bespreken we dit:
- *Groei*: GDP, milieu-impact en de drivers van CO#sub[2]
- *Duurzame groei*: weak en strong sustainability
- *Marktfalen*: externalities en public goods
- *Beleid*: MAC-curves, emissietaksen en green tax reform

== Economische druk en trends <sec:economische-druk-en-trends>

Sinds eind 19e eeuw stijgt het wereldwijde GDP (Gross Domestic Product, bruto binnenlands product) sterk. GDP meet de totale productie en dient als maat voor de economische gezondheid van een land of regio. @fig:Ecnomische-groei-sinds-1900 toont die stijging per regio sinds 1820.

#figure(
  image("assets/Ecnomische-groei-sinds-1900.png", width: 11cm),
  caption: [Economische groei sinds 1820],
  label: <fig:Ecnomische-groei-sinds-1900>,
)

Die stijging ging samen met een hogere levensverwachting, meer geletterdheid en minder honger. Tegelijk nam de milieudruk toe, bijvoorbeeld uitstoot van broeikasgassen (opwarming van de aarde), plasticvervuiling en verlies van biodiversiteit. Het concept GDP werd in de jaren 1930 uitgevonden om de marktwaarde van de economische output te volgen, niet als maat voor welzijn of geluk.

=== GDP <sec:gdp>

Economische groei is het jaarlijkse procentuele verschil van *Real GDP.* Real GDP is het GDP gecorrigeerd voor inflatie. Wat meet GDP nu eigenlijk?

==== Hoe meet je GDP? <sec:hoe-meet-je-gdp>

+ *Added value approach:* GDP is de waarde van alle finale goederen en diensten die een land in een jaar produceert (meest gebruikte methode). Daarvoor tel je per bedrijf de toegevoegde waarde (*value added* = finale waarde $-$ intermediaire kosten) op.

  Bij een bakker is brood het *finale product*, terwijl bloem en graan *intermediate goods and services* zijn. @fig:Added-value-GDP illustreert dit principe.

  #figure(
    image("assets/Added-value-GDP.png", width: 9cm),
    caption: [GDP als toegevoegde waarde: enkel het final good telt],
    label: <fig:Added-value-GDP>,
  )

+ *Income approach*
  - som van alle inkomens voor eigenaars van *factors of production* (arbeid, kapitaal, land) per jaar
  - de waarde van het brood dat een bakker verkoopt, is het loon voor zijn arbeid
  - werkende krijgt loon, capitalists krijgen interest of dividends

GDP moet je bekijken als een manier om *productie en economische activiteit* te meten. Het is niet direct een goede schaal om welvaart of welzijn te meten.

Landen worden meestal vergeleken met *GDP per capita*, dit is GDP gedeeld door het aantal inwoners. Dat impliceert dat iedereen hetzelfde krijgt, maar in realiteit is inkomen heel ongelijk verdeeld.

Wat ook ontbreekt is *onbetaald werk.* Huishouden en koken zijn werk zonder formeel contract of loon, en verschijnen dus niet in GDP.

GDP bevat ook niet de kwaliteit van de omgeving. Een olielek kan GDP verhogen, omdat een bedrijf betaald wordt om het op te ruimen, terwijl de kwaliteit van de omgeving wel daalt. Bossen kappen verhoogt ook GDP, maar het vernietigt natuurlijk kapitaal en toekomstige waarde voor andere generaties.

GDP meet alleen de flow van inkomen. Het negeert de afname van natuurlijke waarde en het kapitaal dat dit inkomen mogelijk maakt.

=== GDP en omgevingsdruk <sec:gdp-en-omgevingsdruk>

@fig:GDP-per-capita-en-CO2-Emissies toont het GDP per capita en de per capita CO#sub[2]-emissies in productie van 2018:

#figure(
  image("assets/GDP-per-capita-en-CO2-Emissies.png", width: 80%),
  caption: [GDP per capita en CO#sub[2]-productie-emissies per capita (2018)],
  label: <fig:GDP-per-capita-en-CO2-Emissies>,
)

Er is een positieve relatie tussen GDP en CO#sub[2]-emissies. Rijkere landen hebben meer emissies en armere minder.

De grootste bubbels en dus populatie zijn China en India, maar die hebben lagere emissies per capita dan België en de US.

@fig:Verandering-CO2-per-capita-over-tijd toont hoe deze grafiek verandert over de tijd:

#figure(
  image("assets/Verandering-CO2-per-capita-over-tijd.png", width: 80%),
  caption: [Verandering van CO#sub[2]-emissies per capita en GDP per capita over de tijd],
  label: <fig:Verandering-CO2-per-capita-over-tijd>,
)

De *Environmental Kuznets curve* verschilt van Simon Kuznets' curve voor inkomensongelijkheid. Initieel hebben landen een lager GDP per capita en lage emissies, waarna beide stijgen door grote industrialisatie. Daarna dalen de emissies door een switch naar services, een duurzamere economie en milieupolicies van regeringen.

@fig:Kuznet-curve geeft deze omgekeerde U-vorm schematisch weer. De evolutie geldt echter niet universeel voor alle landen en milieu-indicatoren, want in China en India blijven de emissies bijvoorbeeld nog stijgen.

#figure(
  cetz.canvas({
    import cetz.draw: *
    line((0, 0), (6.5, 0), mark: (end: ">"))
    line((0, 0), (0, 4.3), mark: (end: ">"))
    content((3.25, -0.45), [GDP per capita])
    content((0.15, 4.45), [CO#sub[2] emissies per capita], anchor: "south-west")
    line(..range(0, 61).map(i => {
      let x = 0.3 + i * 0.095
      let t = (x - 3.15) / 2.85
      (x, 3.6 - 3.0 * t * t)
    }), stroke: schoolBlue + 1.5pt)
  }),
  caption: [Environmental Kuznets curve (schematisch)],
  label: <fig:Kuznet-curve>,
)

Let op, een correlatie is nog geen causaliteit. Je mag hieruit niet besluiten dat arme landen eerst hun emissies moeten verhogen om rijk te worden en er later uit te groeien. Je moet dus oppassen voordat je een causaal verband legt. Regeringen moeten ook policies gebruiken om emissies te verminderen.

Hoeveel een land uitstoot, hangt ook af van hoe je telt. Alle cijfers hierboven zijn productie-emissies, maar je kunt ook naar de consumptie kijken:

- *Productie-emissies*: de emissies die binnen de grenzen van het land zelf ontstaan. De Paris agreements leggen hun targets op deze emissies.
- *Consumptie-emissies*: de productie-emissies plus de emissies in geïmporteerde goederen, min die in geëxporteerde goederen.

Met alleen productie-emissies mis je dus een deel, want rijke landen gebruiken veel geïmporteerde producten waarvan de emissies buiten hun grenzen gebeuren. De werkelijke *koolstofvoetafdruk* (*carbon footprint*) kijkt daarom ook naar deze consumptiepatronen. Op mondiaal niveau zijn productie- en consumptie-emissies wel gelijk.

@fig:Belgie-consumptie-en-productie-emissies en @fig:China-consumptie-en-productie-emissies vergelijken België en China. In België liggen de consumptie-emissies veel hoger dan de productie-emissies, omdat we goederen en emissies importeren.

#figure(
  image("assets/Belgie-consumptie-en-productie-emissies.png", width: 80%),
  caption: [België: consumptie- vs. productie-emissies],
  label: <fig:Belgie-consumptie-en-productie-emissies>,
)

#figure(
  image("assets/China-consumptie-en-productie-emissies.png", width: 80%),
  caption: [China: consumptie- vs. productie-emissies],
  label: <fig:China-consumptie-en-productie-emissies>,
)

Veel Chinese emissies komen van producten die geëxporteerd worden en niet in China zelf gebruikt worden. Daardoor liggen de Chinese productie-emissies hoger dan hun consumptie-emissies.

België heeft consumptie-emissies van ongeveer 15 ton/capita en productie-emissies van ongeveer 8 ton/capita (ca. 10–12 ton/capita vóór 2010). Qua productie zit België in de middenmoot, qua consumptie zeer hoog. De consumptiepatronen en -emissies moeten dus in rekening gebracht worden.


=== Drivers van omgevingsimpact <sec:drivers-van-omgevingsimpact>

Eerst wordt IPAT geïntroduceerd:

#concept(title: "IPAT")[
  $ I = P dotproduct A dotproduct T $

  I = Impact, P = Population, A = Affluence, T = Technology

  De IPAT-relatie zegt dat milieu-impact 3 drivers heeft: Populatie, Affluence (welvaart) en Technology. Het product van de 3 drivers geeft de impact.
]

==== Kaya decompositie <sec:kaya-decompositie>

De Japanse econoom Kaya paste in de jaren 1990 IPAT toe op broeikasgasemissies en splitste technologie in twee drivers. De emissies $C$ worden zo een product van vier factoren:

$ C = P dot G/P dot E/G dot C/E $

Door die opsplitsing kan je voor elke factor apart bekijken wat zijn impact op de emissies is. Stijgt een factor terwijl de andere gelijk blijven, dan stijgen de emissies evenveel mee, en omgekeerd:
- *Populatie ($P$)*: meer mensen kopen meer goederen, dus verhogen de emissies
- *GDP per capita ($G/P$, Affluence)*: meer welvaart geeft meer consumptie, dus verhoogt de emissies
- *Energy intensity ($E/G$)*: de energie per eenheid GDP. Efficiëntere technologie en een shift naar een service-economie doen ze dalen, wat de emissies verlaagt
- *Carbon intensity ($C/E$)*: de CO#sub[2] per eenheid energie. Fossiele brandstoffen verhogen ze, en *decarboniseren* via zonne- en windenergie verlaagt ze en dus ook de emissies

#figure(
  image("assets/Kaya-decompositie.png", width: 80%),
  caption: [Kaya-decompositie van de wereldwijde CO#sub[2]-emissies (verandering tegenover 1970, 1970 = 0%)],
  label: <fig:Kaya-decompositie>,
)

In @fig:Kaya-decompositie zie je dat de wereldwijde emissies sinds 1970 met ruim 200% gestegen zijn, met een recente dip door Corona. De populatie is in die tijd meer dan verdubbeld en ook het GDP per capita is gestegen. Rond 2008 zie je een kleine dip door de diepe economische crisis.

De twee andere drivers werken de emissies tegen. Energy intensity is ongeveer 50% gedaald doordat de productie veel energie-efficiënter werd. Carbon intensity daalt trager dan verwacht, ondanks grote investeringen in zonne- en windenergie, omdat veel landen nog fossiele brandstoffen gebruiken (vooral steenkool voor elektriciteit). Die twee dalingen zijn samen te klein om de groei van populatie en welvaart goed te maken, dus stijgen de emissies netto nog.

Persoonlijke note: Na het maken van de MOOC versnelde de decarbonisatie, doordat steenkool en gas minder economisch werden tegenover zonne- en windenergie. Klimaatspreker Simon Clark bespreekt deze trend (https://www.youtube.com/watch?v=F1MGJUaxQPk).

==== Decoupling

De vraag is dan of een economie kan groeien zonder dat de emissies mee stijgen. Dat losmaken van de twee heet *decoupling*, en er zijn twee gradaties:

- *Relatieve decoupling*: de emissies stijgen nog, maar trager dan het GDP per capita.
- *Absolute decoupling*: het GDP per capita groeit terwijl de emissies dalen.

Wereldwijd is er vandaag zelfs nog geen relatieve decoupling, want GDP per capita en emissies stijgen samen (@fig:GDP-per-capita-en-emissies).

#figure(
  cetz.canvas({
    import cetz.draw: *
    line((0, 0), (6.2, 0), mark: (end: ">"))
    line((0, 0), (0, 4.3), mark: (end: ">"))
    content((3.1, -0.45), [tijd])
    catmull((0, 0.2), (1.5, 0.8), (3, 1.4), (4.5, 2.3), (5.8, 3.1), stroke: schoolBlue + 1.5pt)
    catmull((0, 0.3), (1.5, 1.5), (3, 2.3), (4.5, 3.4), (5.8, 4.1), stroke: schoolRed + 1.5pt)
    content((5.9, 3.1), text(fill: schoolBlue)[GDP per capita], anchor: "west")
    content((5.9, 4.1), text(fill: schoolRed)[CO#sub[2] emissies], anchor: "west")
  }),
  caption: [Wereld: GDP per capita en emissies stijgen samen (geen decoupling, schematisch)],
  label: <fig:GDP-per-capita-en-emissies>,
)

België toont wel absolute decoupling. In @fig:Kaya-decompositie-Belgie groeit het GDP per capita nog en groeit de populatie licht. Toch dalen de emissies sinds 1990, doordat energy intensity en carbon intensity genoeg zakken. In de grafiek zie je die daling pas na ongeveer 2004.

#figure(
  image("assets/Kaya-decompositie-Belgie.png", width: 80%),
  caption: [Kaya-decompositie van CO#sub[2]-emissies in België],
  label: <fig:Kaya-decompositie-Belgie>,
)

Schematisch lopen de twee curves dan uit elkaar (@fig:Decoupling-Belgie). Zo'n absolute decoupling is nodig voor de doelen van Parijs (onder 2 °C en liefst 1,5 °C). @sec:decoupling gaat hier verder op in.

#figure(
  cetz.canvas({
    import cetz.draw: *
    line((0, 0), (6.2, 0), mark: (end: ">"))
    line((0, 0), (0, 4.3), mark: (end: ">"))
    content((3.1, -0.45), [tijd])
    catmull((0, 0.2), (1.5, 1.2), (3, 2.1), (4.5, 3.1), (5.8, 3.9), stroke: schoolBlue + 1.5pt)
    catmull((0, 0.3), (1.5, 1.4), (3, 1.1), (4.5, 0.8), (5.8, 0.35), stroke: schoolRed + 1.5pt)
    content((5.9, 3.9), text(fill: schoolBlue)[GDP per capita], anchor: "west")
    content((5.9, 0.35), text(fill: schoolRed)[CO#sub[2] emissies], anchor: "west")
  }),
  caption: [België: absolute decoupling (schematisch)],
  label: <fig:Decoupling-Belgie>,
)


== Duurzame economische groei <sec:duurzame-economische-groei>

=== Framework duurzame economische groei <sec:framework-economische-duurzaamheid>

De Brundtland-definitie (@sec:brundtland) gaat als volgt: "Sustainable development is development that meets the needs of the present without compromising the ability of future generations to meet their own needs."

Die definitie zegt nog niet hoe je meet of je toekomstige generaties benadeelt. Daarvoor kijk je naar wat je hen nalaat, namelijk vier soorten kapitaal:

- *Physical capital*: fysieke infrastructuur zoals wegen, bruggen, havens, kanalen en datanetwerken
- *Human capital*: arbeid, dus het aantal werkkrachten en hun skill level samen
- *Natural capital*: niet-hernieuwbare grondstoffen (fossiele brandstoffen, ijzererts), hernieuwbare (visserij, bossen) en vervuilingsniveau
- *Social capital (institutional capital)*: instituties die de maatschappij laten werken, zoals het rechtssysteem, politie en rechters

Het verschil tussen de twee vormen is of je het ene kapitaal mag inruilen voor het andere:

- *Strong sustainability*: geen enkel soort kapitaal mag verminderen.
- *Weak sustainability*: een soort kapitaal mag verminderen als een ander soort minstens evenveel vergroot (substitutie), zodat de som niet daalt.

Een voorbeeld van weak sustainability zijn de *Adjusted Net Savings* van de World Bank. Die indicator telt per land en per jaar op of alle kapitaal samen gegroeid of gekrompen is. In @fig:Net-savings-weak-sustainbilty-voorbeeld begin je links met wat het land spaart (*gross savings*) en lees je stap voor stap naar rechts:

+ *Depreciation of physical capital*: machines en gebouwen verslijten, dus dat gaat eraf.
+ *Education expenditure*: onderwijs vergroot het human capital, dus dat komt erbij.
+ *Depletion of natural resources*: opgebruikte grondstoffen gaan eraf.
+ *Pollution damages*: de schade door vervuiling en klimaatverandering gaat er ook af.

#figure(
  image("assets/Net-savings-weak-sustainbilty-voorbeeld.png", width: 65%),
  caption: [Adjusted Net Savings als voorbeeld van weak sustainability],
  label: <fig:Net-savings-weak-sustainbilty-voorbeeld>,
)

Wat na de laatste stap overblijft, is het resultaat. Boven nul zit het land op een duurzaam pad. In dit voorbeeld eindigt het onder nul, dus het land verliest meer kapitaal dan het opbouwt. Dit is weak sustainability omdat alleen het eindresultaat telt: natural capital mag dalen als de andere posten dat goedmaken. Social capital wordt niet meegeteld.

Een sterker duurzaam voorbeeld is de donut economy (@sec:doughnut-model). Haar ecologisch plafond en sociaal fundament zijn harde grenzen, zodat het ene kapitaal het andere niet zomaar mag compenseren.

== Environmental systemic failures <sec:environmental-systemic-failures>

=== Externalities <sec:externalities>

#concept(title: "Externalities")[

  Een externaliteit is het effect van een productie- of consumptieactiviteit van een economische agent op een andere agent, zonder volledige compensatie via een marktmechanisme.

  Een papierfabriek vervuilt de rivier waardoor een viskwekerij niet meer kan vissen. Dat is een negatieve externaliteit. Het effect kan ook maatschappelijk zijn, bijvoorbeeld een stinkende rivier voor lokale mensen. Omgekeerd is er een *positieve externaliteit* als je buur zijn huis beter isoleert en jouw huis daardoor mee opwarmt. Ook ecosysteemdiensten zijn positieve externaliteiten.

  De compensatie is wat de getroffene daarvoor terugkrijgt. Wie een huis koopt bij de rivier betaalt een lagere prijs, omdat de rivier vervuild kan worden. Die lagere prijs kan de negatieve externaliteit compenseren. Bij volledige compensatie is er geen externaliteit meer.
]

==== Vleesproductie <sec:vleesproductie>


Een case is de productie van vlees (@fig:Vleesproductie-demand-en-prive-kost-met-en-zonder-externaliteit-compensatie):

#figure(
  image("assets/Vleesproductie-demand-en-prive-kost-met-en-zonder-externaliteit-compensatie.png", width: 10cm),
  caption: [Markt voor vlees met en zonder compensatie van de externaliteit],
  label: <fig:Vleesproductie-demand-en-prive-kost-met-en-zonder-externaliteit-compensatie>,
)

Zonder compensatie ligt het marktevenwicht $E_0 (Q_0, P_0)$ op het snijpunt van vraag en marginale private kost. De marginale maatschappelijke kost ligt echter hoger door externaliteiten zoals broeikasgassen, ontbossing en landgebruik voor veevoer. Het maatschappelijke optimum $E_1 (Q^*, P^*)$ ligt dus bij een lagere hoeveelheid en hogere prijs ($Q_0 > Q^*$ en $P_0 < P^*$). Dit geeft een market failure: de markt verdeelt de middelen niet optimaal voor de samenleving, met te veel vervuiling.

De huidige prijs van het product toont niet de echte prijs en de kost op de omgeving. Hetzelfde geldt voor mobiliteit en te lage transportkosten.


=== Public goods <sec:public-goods>

#concept(title: "Public goods")[

  Een public good heeft twee eigenschappen:

  - *Non rivalry*: consumptie door één persoon vermindert beschikbaarheid niet voor een ander (bv. zonlicht)
  - *Non excludability*: je kunt niemand verhinderen het goed te consumeren (bv. zonlicht op een open veld)

  Internationaal kun je klimaatonderhandelingen en de vermindering van broeikasgassen als een public good zien.
]


==== Is reductie van broeikasgassen een public good? <sec:is-reductie-van-broeikasgassen-een-public-good>

- *Non rivalry*: beter klimaat voor één land verhindert andere landen niet te profiteren
- *Non excludability*: landen die niet reduceren profiteren toch van een beter klimaat

Het is dus een public good, en daardoor ontstaat *free riding*: een land profiteert van de emissiereductie van anderen zonder er zelf voor te betalen. Uitsluiten kan niet, want het betere klimaat komt ook bij dat land terecht.

Voor elk land apart is dat aantrekkelijk, omdat reduceren veel kost en het eigen aandeel maar een klein verschil maakt. Redeneert elk land zo, dan reduceert bijna niemand. Zo leidt non-excludability tot *market failure*, wat je ziet in het voorbeeld met de USA en China. Elk land kiest tussen *contribute* (zelf reduceren) en *free ride*:

#figure(
  table(
    columns: 4,
    align: center + horizon,
    table.header([], [], table.cell(colspan: 2)[*USA*]),
    [], [], [*contribute*], [*free ride*],
    table.cell(rowspan: 2)[*China*], [*contribute*], [2], [1],
    [*free ride*], [4], [3],
  ),
  caption: [Uitkomsten voor de USA, van 1 (best) tot 4 (slechtst)],
  kind: table,
)
<tab:free-ride>

Dit is *game theorie*: je zoekt per partij de beste reactie op de keuze van de ander. Voor de USA zijn de uitkomsten van best naar slechtst:

+ *USA free ridet, China reduceert*: de USA betaalt niets en profiteert toch van de reductie van China.
+ *Beide reduceren*: het klimaat is nog beter, maar de USA moet zelf inspanningen doen, bijvoorbeeld de energie-infrastructuur groener maken.
+ *Beide free riden*: niemand betaalt, maar het klimaat gaat erop achteruit. Dit is slecht voor beide.
+ *USA reduceert, China free ridet*: de USA draagt de kost, maar het maakt weinig verschil voor het klimaat.

Voor China is de volgorde dezelfde, met de rollen omgedraaid:

+ *China free ridet, USA reduceert*: China betaalt niets en profiteert toch van de reductie van de USA.
+ *Beide reduceren*: het klimaat is nog beter, maar China moet zelf inspanningen doen.
+ *Beide free riden*: niemand betaalt, maar het klimaat gaat erop achteruit.
+ *China reduceert, USA free ridet*: China draagt de kost, maar het maakt weinig verschil voor het klimaat.

Kiest China voor reduceren, dan is free riden beter voor de USA (1 in plaats van 2). Kiest China voor free riden, dan is free riden ook beter (3 in plaats van 4). Free riden is dus de *dominante strategie*: de beste keuze, wat de ander ook doet. Voor China geldt hetzelfde, dus belanden ze allebei op 3, terwijl ze met samenwerken allebei 2 hadden gehaald.

Als alle landen zo kiezen, volgt er een runaway klimaatverandering. Op nationaal niveau lossen overheden dit bij public goods (zoals defensie, onderwijs en het rechtssysteem) op met verplichte belastingen. Internationaal bestaat er geen wereldregering die dat kan opleggen. Samenwerking moet dus komen van vrijwillige akkoorden, zoals het Akkoord van Parijs, waardoor free riding moeilijk tegen te gaan is.

Ook *information asymmetry* is een marktfalen: mensen kiezen dan minder duurzame producten, omdat ze onvoldoende informatie hebben over de grondstoffen en productieprocessen. Dat een product duurder is om te maken (bv. biologisch voedsel), is daarentegen geen marktfalen.


=== Elinor Ostrom <sec:elinor-ostrom>

Een *common* is iets waarvan je moeilijk iemand kunt uitsluiten, maar dat wel opraakt als iedereen ervan neemt, zoals visbestanden, bossen, irrigatiewater en graasland. Volgens de *tragedy of the commons* van Garrett Hardin (1968, _Science_) loopt dat zonder overheid altijd uit op overexploitatie, omdat elke gebruiker zelf wint bij meer nemen en de schade over iedereen verdeeld wordt.

Elinor Ostrom (1933 – 2012) toonde met empirisch veldwerk dat dit niet altijd zo hoeft te lopen. Naast markt en overheid is er een derde optie: de gebruikers beheren de common zelf. Ze maken eigen regels over wie wat mag nemen, controleren die en sluiten overtreders of buitenstaanders desnoods uit. Daarvoor won Ostrom in 2009 als eerste vrouw de Nobelprijs voor Economie.

Dat werkt vooral lokaal. Bij *global commons*, zoals de atmosfeer of tonijn in internationale wateren, zijn er te veel partijen en kost het te veel om afspraken te maken en te controleren (hoge coördinatie- en transactiekosten). Daar dreigt de tragedy of the commons dus nog steeds.

=== Environmental policy <sec:enviromental-policy>

Door marktfalen (externaliteiten en publieke goederen) is overheidsinterventie nodig om milieu-impact te beperken, bijvoorbeeld via technische normen, verboden, subsidies, belastingen of een combinatie zoals statiegeld.

==== MAC curve <sec:mac-curve>

De EU wil de broeikasgassen tegen 2030 met 55% verminderen. Hoe haalt ze dat doel en hoe verdeelt ze het over industrie en member states?

Deze vraag wordt beantwoord via cost efficiency en de MAC-curve (Marginal Abatement Cost). In een organisatie bestaan vele reductieprojecten, zoals betere isolatie, groene energie en efficiëntere machines. Ze verschillen in kost en reductiepotentieel. Een MAC-curve helpt om die trade-offs te vergelijken.

@fig:MAC-curve toont een willekeurig bedrijf met 15 ton uitstoot in het business-as-usual-scenario:

#figure(
  image("assets/MAC-curve.png", width: 9cm),
  caption: [MAC-curve van één bedrijf (15 ton uitstoot in business-as-usual)],
  label: <fig:MAC-curve>,
)

De projecten staan als blokken van goedkoop naar duur, met elk hun kost en emissiereductie. Project 1 heeft een negatieve kost. De breedte van elk blok toont de totale reductie (niet de x-aswaarde): blok 3 geeft 4 ton reductie, project 4 geeft 2 ton.

==== Cost efficiency <sec:cost-efficiency>

*Cost efficiency* betekent dat een gegeven reductie zo weinig mogelijk kost. Stel dat een regulator van twee bedrijven samen 22 ton reductie vraagt. Naast het bedrijf van hierboven (blauw) is er een tweede (groen), met een steilere MAC-curve: het moet sneller naar dure projecten (@fig:MAC-curve-ander-bedrijf).

#figure(
  image("assets/MAC-curve-ander-bedrijf.png", width: 60%),
  caption: [MAC-curve van een tweede bedrijf (steilere curve)],
  label: <fig:MAC-curve-ander-bedrijf>,
)

Het lijkt logisch om de inspanning gelijk te verdelen, dus 11 ton per bedrijf (@fig:MAC-curves-twee-bedrijven). Beide voeren dan hun eerste 4 projecten uit, maar dat kost blauw 42 euro en groen 80 euro, samen 122 euro.

#figure(
  image("assets/MAC-curves-twee-bedrijven.png", width: 95%),
  caption: [Gelijke reductie per bedrijf (11 ton elk, totale kost 122 euro)],
  label: <fig:MAC-curves-twee-bedrijven>,
)

Goedkoper kan, want het duurste project dat blauw uitvoert kost maar 8 euro/ton, tegenover 16 euro/ton bij groen. Die kost van de laatste gereduceerde ton is de *marginale reductiekost*. Laat je groen minder doen en blauw meer, dan vervang je een duur project door een goedkoop.

Je zet de grens op 10 euro/ton (@fig:Kost-efficientie): bedrijf 1 reduceert 13 ton en bedrijf 2 reduceert 9 ton. Dat geeft dezelfde 22 ton reductie voor 110 euro, ongeveer 10% goedkoper dan 122 euro.

#figure(
  image("assets/Kost-efficientie.png", width: 95%),
  caption: [Kostenefficiënte verdeling bij gelijke marginale reductiekost (110 euro)],
  label: <fig:Kost-efficientie>,
)

Een kostenefficiënte verdeling vraagt dus meer van wie goedkoop kan reduceren, tot de marginale reductiekost bij alle bedrijven gelijk is. Een regulator kent de kosten van elk bedrijf meestal niet. Een emissietaks bereikt die verdeling vanzelf, zoals hieronder blijkt.

=== Price based instruments vs legal standards <sec:price-based-instruments-vs-legal-standards>

Overheden gebruiken *price based instruments* (zoals een emissietaks) of *legal standards* (wettelijke emissienormen). We vergelijken ze op twee criteria:

- *Static cost efficiency*: totale maatschappelijke kost voor een gegeven reductie is minimaal
- *Dynamic efficiency*: een bedrijf heeft er ook later nog voordeel bij om verder te reduceren, bijvoorbeeld met nieuwe technologie

Terug naar de MAC curve: 15 ton is het business-as-usual-scenario en het bedrijf heeft zes projecten om emissies te reduceren, zie @fig:Kost-zonder-projecten. Stel nu dat dit bedrijf een taks krijgt van 10 euro per ton emissies. Als het geen projecten doet, heeft het een kost van $15 times 10 = 150$ euro.

#figure(
  image("assets/Kost-zonder-projecten.png", width: 9cm),
  caption: [Totale takskost zonder reductieprojecten (150 euro)],
  label: <fig:Kost-zonder-projecten>,
)

De taks maakt investeren voordelig: elk project op of onder de rode lijn ($<= 10$ euro/ton) kost minder dan de taks die het bedrijf ermee uitspaart. Project 6 kost 22 euro/ton, meer dan de taks, dus daar is betalen goedkoper dan investeren.

Als ze projecten 1-5 implementeren, betalen ze enkel nog taks op de resterende 2 ton, dus 20 euro (@fig:Resterende-tax).

#figure(
  image("assets/Resterende-tax.png", width: 65%),
  caption: [Resterende taks na uitvoering van projecten 1–5 (20 euro)],
  label: <fig:Resterende-tax>,
)

Met dit voorbeeld zie je het verschil tussen de twee criteria. Het eerste gaat over één moment (goedkoop reduceren nu), het tweede over de jaren erna (blijven verbeteren):

*Static cost efficiency*: elk bedrijf vergelijkt per project de kost per ton met de taks en voert uit wat goedkoper is.

- Zo wordt de marginale reductiekost bij alle bedrijven gelijk aan de taks, en is de totale kost voor de maatschappij zo laag mogelijk.
- Een emissiestandaard haalt dit meestal niet: de overheid kent de kosten per bedrijf niet en legt een gemiddelde sectornorm op.

*Dynamic efficiency*: het blijft ook later voordelig om verder te reduceren.

- Met een taks betaalt het bedrijf elk jaar opnieuw voor de resterende 2 ton, dus 20 euro per jaar.
- Stel dat project 6 door nieuwe technologie nog maar 8 euro/ton kost in plaats van 22. Dan is investeren goedkoper dan de taks, dus voert het bedrijf het alsnog uit. Zo blijven bedrijven zoeken naar nieuwe of goedkopere technologie.
- Met een emissiestandaard levert verder reduceren niets op zodra de norm gehaald is. Nieuwe technologie kost dan alleen geld.

=== Green tax reform <sec:green-tax-reform>

Als er een taks wordt opgelegd op emissies vloeit er geld naar regeringen, die vaak kampen met krappe budgetten of grote begrotingstekorten. Dit geld kan geïnvesteerd worden in onder meer:

+ *Klimaatmitigatie-policies*: Subsidies aan huizen of bedrijven om zonnepanelen te plaatsen, windenergie te zetten of in nieuwe technologie te investeren. Dit zijn populaire subsidies want mensen krijgen iets terug van die taks en ze zijn aantrekkelijk voor politici die budget willen besteden.
+ *Investering in social policy*: Meestal is een carbon tax regressief en maakt ze inkomensongelijkheid erger. Fossiele brandstoffen wegen procentueel zwaarder in het budget van armere huishoudens dan van rijkere. Een deel van de taks kan die regressiviteit verhelpen via betere sociale uitkeringen of investeringen om de woningen van armere gezinnen energiezuiniger te maken.
+ *Labour market policies*: In veel Europese landen zijn de belastingen op arbeid hoog. Dat maakt het duurder voor bedrijven om aan te werven en maakt werken minder aantrekkelijk. De regering kan de carbon tax gebruiken om arbeidsbelastingen te verlagen en meer jobs te creëren. Dit idee is de *double dividend*: het eerste dividend is minder uitstoot (beter voor het milieu), het tweede is meer werkgelegenheid door lagere arbeidsbelastingen.

  Research toont dat het niet in elke situatie een win-win is, maar het geeft wel een richting hoe regeringen de carbon tax kunnen inzetten.

Algemeen is het goed voor regeringen om de schadelijke zaken ("bads", zoals uitstoot) te belasten en niet de nuttige zaken ("goods", zoals arbeid).

== Taxes vs subsidies <sec:taxes-vs-subsidies>

Er zijn veel subsidies bedoeld om emissies te reduceren via zonnepanelen of elektrische auto's. Oppervlakkig lijken subsidies en taksen hetzelfde effect te hebben, maar er zijn belangrijke verschillen:

*Rebound effect:* Subsidies voor elektrische auto's subsidiëren nog altijd privémobiliteit. De milieu-impact daalt minder dan verwacht omdat autorijden goedkoper wordt en niet wordt ontmoedigd (meer kilometers). Bovendien gaat het uitgespaarde geld door het inkomenseffect naar andere consumptie zoals reizen.

*Additionality:* Subsidies moeten mensen over de streep trekken die anders niet zouden investeren. Ze falen op additionality als ook mensen die toch al gingen investeren de subsidie krijgen (geen extra reductie).

*Matthew effect:* Subsidies worden vaker gebruikt door midden- en hoge inkomensklassen dan door lage inkomensklassen. Een subsidie voor zonnepanelen helpt bijvoorbeeld geen lagere inkomensgezinnen in een huurappartement. Subsidies zijn dus vaak *regressief*.

*Subsidies zijn duur:* Al het geld voor subsidies moet uit belastingen komen, meestal op arbeid.

Regeringen kunnen dus dit doen:
+ *Slechte subsidies identificeren*: Bedrijfsauto's worden gesubsidieerd waardoor bedrijven bijna gratis een auto aan werkenden kunnen geven. Dit is financieel aantrekkelijk voor de werkende, maar leidt tot meer autogebruik, emissies, files, vervuiling en ongevallen. Meer besproken in @sec:prijs-van-mobiliteit.

+ *Milieutaksen opleggen*: Carbon taxes bijvoorbeeld.

  #figure(
    image("assets/Carbon-tax-in-percentage-van-CO2%.png", width: 95%),
    caption: [Effective carbon rate (EUR/ton CO#sub[2]) tegenover % van de emissies uit energiegebruik, België 2018],
    label: <fig:Carbon-tax-in-percentage-van-CO2>,
  )

  @fig:Carbon-tax-in-percentage-van-CO2 toont dat ongeveer 25 % van die emissies niets betaalt, terwijl transport €200 tot €300 per ton betaalt. Met deze grafieken kun je bekijken welke delen niet belast zijn en welke meer of minder belast kunnen worden zonder grote sociale kost.


== Links met andere challenges duurzame economie <sec:links-met-andere-challenges-duurzame-economie>

@fig:Links-met-andere-challenges-duurzame-economie toont de voornaamste verbanden tussen duurzame economie en de andere globale uitdagingen.

#figure(
  image("assets/Links-met-andere-challenges-duurzame-economie.png", width: 6.5cm),
  caption: [Links met andere challenges: Duurzame economie],
  label: <fig:Links-met-andere-challenges-duurzame-economie>,
)

*Climate and Biodiversity:* Fossiele brandstoffen veroorzaken negatieve externalities die het klimaat uit balans brengen. Ecosysteemdiensten zijn positieve externalities die onvoldoende in prijzen zitten, en internationaal klimaatbeleid is een puur public good.

*Demography en Migration:* Bevolkingsgroei is één van de vier Kaya-drivers en bemoeilijkt decoupling. Een hoger inkomen per capita gaat echter meestal samen met lagere vruchtbaarheid.

*Buildings en Mobility:* Spitsverkeer geeft negatieve congestie-externalities die met slimme tarifering (road pricing) aangepakt kunnen worden. Bedrijfsauto's vormen een milieuschadelijke subsidie voor green tax reform.

*Raw materials and circular economy:* Niet-beprijsde milieu-externalities bij grondstoffenwinning leiden tot overmatig gebruik. Een statiegeldsysteem combineert taks en subsidie om hergebruik te stimuleren.

*Energy:* Energie-efficiëntie en hernieuwbare energie zijn volgens Kaya samen nodig om te decarboniseren. Groene subsidies kennen echter het Matthew-effect. Prijzen moeten de volledige maatschappelijke kost weerspiegelen, zonder elektriciteit zwaarder te belasten dan aardgas.
