#import "../../school-template.typ": *

= Economics for sustainability <ch:economics-for-sustainability>

== Introduction <sec:introduction-economics-for-sustainability>

De wereldwelvaart (prosperity) is sinds midden 19e eeuw sterk gegroeid, maar dit heeft een impact op onze planeet. We willen aan de ene kant iedereen een goede levensstandaard geven, maar aan de andere kant een minimale impact op de planeet.

In dit hoofdstuk volgen we drie grote stappen:
+ Eerst bekijken we het verband tussen economische groei (GDP) en milieu-impact, samen met de drivers achter CO#sub[2]-uitstoot (IPAT en Kaya) en het begrip decoupling.
+ Daarna koppelen we duurzaamheid aan kapitaalvormen (weak en strong sustainability) en leggen we uit waarom vrije markten falen bij milieuproblemen (externalities en public goods).
+ Tot slot onderzoeken we hoe overheden met slim beleid (MAC-curves, emissietaksen, green tax reform en subsidies) economische prikkels kunnen inzetten voor een duurzamere economie.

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

+ *Added value approach:* GDP is de waarde van alle finale goederen en diensten die een land in een jaar produceert (meest gebruikte methode). Daarvoor tel je per bedrijf de toegevoegde waarde (*value added* = finale waarde $-$ intermediaire kosten) op:

  Een voorbeeld wordt gemaakt met een bakker: het *finale product* van de bakker is brood, en om dat te maken heeft hij bloem en graan nodig. Dit zijn *intermediate goods and services*.

  #figure(
    image("assets/Added-value-GDP.png", width: 9cm),
    caption: [GDP als toegevoegde waarde: enkel het final good telt],
    label: <fig:Added-value-GDP>,
  )

+ *Income approach:* GDP is de som van alle inkomens die in een jaar verdiend worden door de eigenaars van de *factors of production* (arbeid, kapitaal en land). De waarde die de bakker creëert door brood te verkopen, is het loon voor zijn arbeid. Als we dit toepassen op heel de economie, krijgt elke werkende een loon als inkomen, terwijl capitalists die investeren in een bedrijf een return krijgen via interest of dividends.

GDP moet je bekijken als een manier om *productie en economische activiteit* te meten. Het is niet direct een goede schaal om welvaart of welzijn te meten.

Landen worden meestal vergeleken met *GDP per capita*, dit is GDP gedeeld door het aantal inwoners. Dat impliceert dat iedereen hetzelfde krijgt, maar in realiteit is inkomen heel ongelijk verdeeld.

Wat ook ontbreekt is *onbetaald werk.* Huishouden en koken zijn werk, maar er zit geen formeel contract of loon aan en het verschijnt dus niet in GDP.

GDP bevat ook niet de kwaliteit van de omgeving. Een olielek kan GDP verhogen, omdat een bedrijf betaald wordt om het op te ruimen, terwijl de kwaliteit van de omgeving wel daalt. Bossen kappen verhoogt ook GDP, maar het vernietigt natuurlijk kapitaal en toekomstige waarde voor andere generaties.

GDP bekijkt alleen de flow van inkomen en niet de vermindering van de natuurlijke waarde en het kapitaal dat je nodig hebt om dit inkomen te krijgen.

We bekeken dus wat GDP meet en welke concepten er niet in rekening gebracht worden.

=== GDP en omgevingsdruk <sec:gdp-en-omgevingsdruk>

In dit deel wordt de relatie tussen CO#sub[2] en evolutie van GDP gelegd, met een introductie van Kuznets-curves en het verschil tussen productie- en consumptiegebaseerde emissies.

Deze grafiek toont het GDP per capita en de per capita CO#sub[2]-emissies in productie van 2018:

#figure(
  image("assets/GDP-per-capita-en-CO2-Emissies.png", width: 11.5cm),
  caption: [GDP per capita en CO#sub[2]-productie-emissies per capita (2018)],
  label: <fig:GDP-per-capita-en-CO2-Emissies>,
)

Er is een positieve relatie tussen GDP en CO#sub[2]-emissies. Rijkere landen hebben meer emissies en armere minder.

De grootste bubbels en dus populatie zijn China en India, maar die hebben lagere emissies per capita dan België en de US.

We bekijken nu hoe deze grafiek verandert over de tijd:

#figure(
  image("assets/Verandering-CO2-per-capita-over-tijd.png", width: 11.5cm),
  caption: [Verandering van CO#sub[2]-emissies per capita en GDP per capita over de tijd],
  label: <fig:Verandering-CO2-per-capita-over-tijd>,
)

Dit is de *Environmental Kuznets curve* (niet te verwarren met Simon Kuznets' oorspronkelijke curve voor inkomensongelijkheid): initieel hebben landen een lager GDP per capita en lage emissies, dan stijgt GDP met grote industrialisatie en stijgen ook de emissies. Daarna dalen de emissies bij een switch naar meer services en een meer duurzame economie waarbij regeringen milieupolicies implementeren.

@fig:Kuznet-curve geeft deze omgekeerde U-vorm schematisch weer, maar de evolutie wordt niet universeel bij alle landen en milieu-indicatoren waargenomen (China en India blijven bijvoorbeeld nog stijgen).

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

Let op, een correlatie is nog geen causaliteit. Je kunt niet zeggen dat dit altijd moet gebeuren en dat arme landen emissies moeten verhogen om rijker te worden en dan uiteindelijk uit deze emissies te groeien. Je moet dus oppassen voordat je een causaal verband legt. Regeringen moeten ook policies gebruiken om emissies te verminderen.

Nu hebben we alleen productieperspectief-emissies bekeken. Dat zijn emissies die binnen de grenzen van het land gecreëerd worden. Dit zijn de emissies waarop de Paris agreements targeten.

In rijke landen gebruiken we ook geïmporteerde producten, waarvan de emissies buiten onze grenzen gebeuren. De *consumptie-emissies* corrigeren hiervoor: ze tellen de binnenlandse emissies plus de emissies in geïmporteerde goederen, min de emissies in geëxporteerde goederen. De werkelijke *koolstofvoetafdruk* (*carbon footprint*) kijkt dus ook naar deze consumptiepatronen (op mondiaal niveau zijn productie- en consumptie-emissies wel gelijk).

Als we China vergelijken met België liggen onze consumptie-emissies veel hoger dan onze productie-emissies. We importeren goederen en emissies.

#grid(
  columns: 2,
  gutter: 1em,
  [#figure(
    image("assets/Belgie-consumptie-en-productie-emissies.png", width: 100%),
    caption: [België: consumptie- vs. productie-emissies],
    label: <fig:Belgie-consumptie-en-productie-emissies>,
  )],
  [#figure(
    image("assets/China-consumptie-en-productie-emissies.png", width: 100%),
    caption: [China: consumptie- vs. productie-emissies],
    label: <fig:China-consumptie-en-productie-emissies>,
  )],
)

Veel van de Chinese emissies voor de producten die ze produceren worden niet in China zelf gebruikt maar geëxporteerd, dus hebben ze hogere productie-emissies dan consumptie-emissies.

België heeft consumptie-emissies van ongeveer 15 ton/capita en productie-emissies van ongeveer 8 ton/capita (ca. 10–12 ton/capita vóór 2010). De consumptiepatronen en -emissies moeten dus in rekening gebracht worden.


=== Drivers van omgevingsimpact <sec:drivers-van-omgevingsimpact>

In dit deel worden de drivers bekeken van CO#sub[2]-emissies. Waarom gaan die naar boven en beneden en wat zit daar achter? Om dit te bekijken introduceren we de decompositieanalyse.

Eerst wordt IPAT geïntroduceerd:

#concept(title: "IPAT")[
  $ I = P dotproduct A dotproduct T $

  I = Impact, P = Population, A = Affluence, T = Technology

  De IPAT-relatie zegt dat milieu-impact 3 drivers heeft: Populatie, Affluence (welvaart) en Technology. Het product van de 3 drivers geeft de impact.
]

Een applicatie van het IPAT-idee is de Kaya-decompositie van broeikasgasemissies-evolutie: deze decompositie is door een Japanse econoom, Kaya, in de jaren 1990 bedacht en maakt een distinctie tussen twee technologische drivers.

==== Kaya decompositie <sec:kaya-decompositie>

De Kaya-decompositie stelt dat de CO#sub[2]-emissies $C = P dot G/P dot E/G dot C/E$ door 4 factoren of drivers bepaald worden (gelijkaardig aan IPAT maar met opgesplitste technologie):
- Populatie ($P$): Meer mensen, meer goederen $=>$ meer emissies
- GDP per capita ($G/P$, Affluence): Meer welvaart, meer consumptie $=>$ meer emissies
- Energy intensity ($E/G$): Hoeveel energie is nodig per eenheid van GDP. Meestal verwachten we dat deze naar beneden gaat door een shift naar een service-economie en efficiëntere technologie.
- Carbon intensity ($C/E$): Hoeveel CO#sub[2]-emissies per eenheid van energie. Als we dit doen met fossiele brandstoffen gaan er meer emissies zijn. Maar als we *Decarboniseren* door te investeren in zonne- en windenergie kunnen we de intensiteit verlagen. Beide energy en carbon intensity zijn technologische drivers die een downward effect hebben op emissies.

We bekijken een grafiek van CO#sub[2]-emissies in de wereld met referentiejaar 1970:

#wrap-figure(
  image("assets/Kaya-decompositie.png", width: 9cm),
  caption: [Kaya-decompositie van de wereldwijde CO#sub[2]-emissies (1970 = 100%)],
  label: <fig:Kaya-decompositie>,
)[
  Dus we zien een groei van de CO#sub[2]-emissies van ruim 200% in vergelijking met 1970, met een recente dip tijdens de Coronacrisis. De drivers worden ook op de grafiek getoond met een groei in populatie (bijna verdubbeld) en GDP per capita (met een dip rond de financiële crisis van 2008). Beide vergroten emissies.

  Energy intensiteit is ongeveer 50% gedaald sinds 1970. Er is een grote shift naar energie-efficiëntie in productie. Carbon intensiteit is ook langzaam aan het dalen maar niet zo sterk en snel als je zou verwachten met de grote investeringen die gebeurd zijn in zonne- en windenergie. De reden is dat er nog veel fossiele brandstof wordt gebruikt zoals kool en gas om energie op te wekken.

  Alles tesamen zijn er twee groeiende drivers en twee dalende. Het net effect is nog steeds dat emissies stijgen.

  Persoonlijke note: De laatste paar jaar nadat de MOOC gemaakt is, is het effect van decarbonisatie wel sterker aan de gang omdat steenkool en gas minder economisch is geworden tegenover zonne- en windenergie. Simon Clark is een klimaatspreker die ik aanraad als je klimaatverandering wilt opvolgen en hij spreekt over deze trend: https://www.youtube.com/watch?v=F1MGJUaxQPk
]

De Kaya-decompositie wordt ook bekeken voor België:

#wrap-figure(
  image("assets/Kaya-decompositie-Belgie.png", width: 9cm),
  caption: [Kaya-decompositie van CO#sub[2]-emissies in België],
  label: <fig:Kaya-decompositie-Belgie>,
)[
  Het is duidelijk dat België een dalende carbon intensiteit en energie-intensiteit heeft met nog een groeiend GDP en licht groeiende populatie. België heeft dalende emissies sinds 1990 door betere energie-efficiëntie en decarbonisatie. De economie groeit nog en het is dus duidelijk dat er een *absolute decoupling* is tussen GDP per capita en CO#sub[2]-emissies in België.

  *Decoupling* betekent dat GDP kan groeien zonder dat de emissies mee stijgen.
]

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

Maar er zijn landen zoals België waar dit decoupled is, *absolute decoupling* (zie @sec:decoupling). Wereldwijd is er vandaag zelfs nog geen relatieve decoupling, terwijl absolute decoupling noodzakelijk is om de doelen van het Akkoord van Parijs (onder 2 °C en bij voorkeur 1,5 °C) te halen.

- / Relatieve decoupling: Groeiende GDP per capita en emissies, maar tragere groei van emissies dan GDP per capita.
- / Absolute decoupling: Groeiende GDP per capita en dalende emissies.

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

Duurzaamheid kan worden gekoppeld aan verschillende soorten kapitaal: fysiek, menselijk, natuurlijk en sociaal kapitaal. Zwakke en sterke duurzaamheid verschillen naargelang een afname in één type kapitaal gecompenseerd mag worden door een toename in een ander type kapitaal.

In dit deel wordt het verschil tussen weak en strong sustainability vergeleken en worden deze concepten toegepast op de sustainability definitie van Brundtland, zie @sec:brundtland.

De Brundtland definitie gaat als volgt: "Sustainable development is development that meets the needs of the present without compromising the ability of future generations to meet their own needs."

Hoe kunnen we deze definitie nu praktisch toepassen? Mogen we rare earth mineralen gebruiken, want als we dit doen zijn er minder voor de toekomstige generatie en is het dus niet duurzaam? Om sustainable development operationeel te maken differentiëren we weak en strong sustainability.

Eerst worden de verschillende soorten kapitaal uitgelegd want beide soorten duurzaamheid hangen daar van af. We hebben 4 soorten kapitaal:

- / Physical capital: De fysieke infrastructuur, zoals wegen, bruggen, havens, kanalen en datanetwerken.
- / Human capital: Arbeid, namelijk het aantal mensen dat kan werken en hun skill level samen.
- / Natural capital: De totale stock aan niet-hernieuwbare grondstoffen (fossiele brandstoffen, ijzererts) en hernieuwbare grondstoffen (visserij, bossen, die zichzelf herstellen), en ook het vervuilingsniveau.
- / Social capital (institutional capital): De instituties die de maatschappij laten werken, zoals het rechtssysteem, de politie en de rechters.

We definiëren nu weak en strong sustainability:

- / Weak sustainability: De som van natuurlijk, menselijk, fysiek en sociaal kapitaal daalt niet over de tijd. Wanneer we de duurzaamheid linken aan een som van kapitaal kan het zijn dat er een substitutie is van kapitaal waarbij het ene afneemt en het andere groeit. Je kan een kapitaal laten vallen met een groei in een ander en volgens deze definitie is het nog steeds duurzaam.

- / Strong sustainability: Elk van de vier capital stocks mag niet dalen in de tijd. Dit zorgt ervoor dat je geen substitutie hebt van een type kapitaal voor een ander.

#wrap-figure(
  image("assets/Net-savings-weak-sustainbilty-voorbeeld.png", width: 8cm),
  caption: [Adjusted Net Savings als voorbeeld van weak sustainability],
  label: <fig:Net-savings-weak-sustainbilty-voorbeeld>,
)[
  Een voorbeeld van weak sustainability zijn de Adjusted Net Savings van de World Bank. Dit ligt dicht bij GDP, maar volgt per land hoe de kapitaalstocks veranderen vertrekkend van de bruto besparingen (gross savings). Ze tellen de jaarlijkse verandering van physical capital (investering min afschrijving), human capital (benaderd via de uitgaven aan onderwijs) en natural capital (grondstoffen, min de schade van vervuiling en klimaatverandering) op; social capital wordt niet meegeteld. Is de som positief, dan zit het land op een duurzaam pad. Omdat de veranderingen opgeteld worden, kan een daling in één stock gecompenseerd worden door een stijging in een andere.
]

#wrap-figure(
  image("assets/Donet-model.png", width: 8cm),
  caption: [Donut-model van Kate Raworth],
  label: <fig:Donet-model>,
)[
  Een ander meer sterk duurzaam voorbeeld is de donut economy van Kate Raworth: een economie mag niet voorbij het ecologisch plafond groeien (overshoot, gebaseerd op de planetaire grenzen) en niet onder het sociaal fundament zakken (shortfall). Dit is sterk duurzaam omdat het harde grenzen legt waartussen de samenleving moet blijven, en je het ene dus niet zomaar mag laten dalen om het andere te laten stijgen.
]

== Environmental systemic failures <sec:environmental-systemic-failures>

=== Externalities <sec:externalities>

#concept(title: "Externalities")[

  Een externaliteit is het effect van een productie- of consumptieactiviteit van een economische agent op een andere agent, zonder volledige compensatie via een marktmechanisme.

  Een papierfabriek vervuilt de rivier waardoor een visfarm niet meer kan vissen. Dat is een negatieve externaliteit. Het effect kan ook maatschappelijk zijn, bijvoorbeeld een stinkende rivier voor lokale mensen. Omgekeerd is er een *positieve externaliteit* als je buur zijn huis beter isoleert en jouw huis daardoor mee opwarmt, of bij ecosysteemdiensten.

  De compensatie is wat de getroffene daarvoor terugkrijgt. Wie een huis koopt bij de rivier betaalt een lagere prijs, omdat de rivier vervuild kan worden. Die lagere prijs kan een gedeeltelijke of volledige compensatie zijn voor de negatieve externaliteit.
]

==== Vleesproductie <sec:vleesproductie>


Een case is de productie van vlees:

#figure(
  image("assets/Vleesproductie-demand-en-prive-kost-met-en-zonder-externaliteit-compensatie.png", width: 10cm),
  caption: [Markt voor vlees met en zonder compensatie van de externaliteit],
  label: <fig:Vleesproductie-demand-en-prive-kost-met-en-zonder-externaliteit-compensatie>,
)

Zonder compensatie ligt het marktevenwicht $E_0 (Q_0, P_0)$ op het snijpunt van vraag en marginale private kost, terwijl de marginale maatschappelijke kost hoger ligt door de externaliteit van vleesproductie (broeikasgassen, ontbossing, landgebruik voor veevoer). Het maatschappelijke optimum $E_1 (Q^*, P^*)$ ligt dus bij een lagere hoeveelheid en een hogere prijs ($Q_0 > Q^*$ en $P_0 < P^*$). Dit geeft een market failure: geen optimale uitkomst voor de maatschappij, met te veel vervuiling en negatieve externaliteit voor te weinig voordelen.

De huidige prijs van het product toont niet de echte prijs en de kost op de omgeving. Gelijkaardig aan mobiliteit en te lage transportkosten.


=== Public goods <sec:public-goods>

#concept(title: "Public goods")[

  Een public good heeft twee eigenschappen:

  - / Non rivalry: de consumptie van de goederen door een persoon vermindert niet de availability voor een ander persoon. Een voorbeeld is zonlicht: iedereen kan hiervan genieten en iemand die ervan geniet vermindert niet de hoeveelheid voor een ander persoon.
  - / Non excludability: Het is niet mogelijk om mensen te verhinderen het public good te consumeren. Zonlicht van iemand die op een open veld staat kan je niet afnemen zonder heel dure installaties (tickets, etc.). Het is niet mogelijk om mensen uit te sluiten van een public good.

  Internationaal kun je klimaatonderhandelingen en de vermindering van broeikasgassen als een public good zien.
]


==== Is reductie van broeikasgassen een public good? <sec:is-reductie-van-broeikasgassen-een-public-good>

- / Non rivalry: Het is non-rival, omdat als één land een beter klimaat krijgt dat andere landen niet tegenhoudt om ook een beter klimaat te hebben.
- / Non excludability: Zelfs als landen niet willen meedoen aan klimaatreductie profiteren ze nog steeds van een beter klimaat en emissiereductie.

Het is dus een public good. Dit is belangrijk om te definiëren omdat als het non-excludable is, sommige landen kunnen free riden want ze weten dat ze ook profiteren van de reductie van broeikasgassen zonder dat ze zelf iets moeten doen.

Dit zorgt voor *market failure*. Een voorbeeld wordt gemaakt met USA en China met de keuzes of ze free riden of contributen:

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

Dit is *game theorie*. Je bekijkt alle keuzes en zoekt per partij de beste reactie op de keuze van de ander:

1 is het beste voor de USA omdat zij niet hoeven te investeren in emissiereductie maar wel kunnen profiteren van de emissiereductie van China.

2 is als beide landen bijdragen. Het klimaat is dan nog beter, maar de USA moet ook zelf inspanningen doen, bijvoorbeeld om de energie-infrastructuur groener te maken.

3 is als beide landen free riden, dit is een slechte uitkomst voor beide landen.

4 is het slechtste voor de USA. Zij dragen de kost van emissiereductie, maar het maakt weinig verschil voor het klimaat omdat China free ridet.

Voor de USA (en voor China) is free riden dus de *dominante strategie*. Als alle landen dat doen volgt er een runaway klimaatverandering, wat internationale onderhandelingen moeilijk maakt. Op nationaal niveau grijpen overheden bij publieke goederen (zoals defensie, onderwijs, rechtssysteem) in via verplichte belastingen. Internationaal bestaat er geen wereldregering die dit kan opleggen en moet samenwerking komen van vrijwillige akkoorden (zoals het Akkoord van Parijs). Het is dus heel moeilijk om free riding internationaal tegen te gaan.


=== Elinor Ostrom <sec:elinor-ostrom>

Elinor Ostrom (1933 – 2012) won in 2009 als eerste vrouw de Nobelprijs voor Economie. Ze deed uitgebreid empirisch veldwerk naar het beheer van lokale *commons* (gedeelde natuurlijke hulpbronnen zoals visbestanden in een meer of langs de kust, bossen, irrigatiewater en graasland). In plaats van de klassieke tegenstelling tussen markt en overheid toonde ze een derde optie aan: gebruikers kunnen zelf beslissings- en handhavingsregels opzetten (tot het uitsluiten van overtreders en buitenstaanders, desnoods met dwang) om commons duurzaam te beheren zonder overheidsingrijpen.

Haar werk vult dus het klassieke beeld aan dat non-excludability zonder overheid altijd tot overexploitatie leidt: de *tragedy of the commons* uit het artikel van Garrett Hardin (1968, _Science_). Bij *global commons* zoals de atmosfeer of tonijn in internationale wateren verhinderen hoge coördinatie- en transactiekosten zulke lokale mechanismen. Daar dreigt de tragedy of the commons dus nog steeds.

=== Environmental policy <sec:enviromental-policy>

Door marktfalen (externaliteiten en publieke goederen) is overheidsinterventie nodig om milieu-impact te beperken, bijvoorbeeld via technische normen, verboden, subsidies of belastingen.

==== MAC curve <sec:mac-curve>

De EU heeft een target gezet om een reductie van 55% van broeikasgassen te hebben tegen 2030. Hoe moet deze target gehaald worden en verdeeld worden over verschillende industriëlen en member states?

Deze vraag wordt beantwoord met het concept van cost efficiency, en om dit uit te leggen wordt het concept van een MAC (Marginal abatement cost) curve uitgelegd. In een organisatie zijn er vele manieren om emissies te reduceren: betere isolatie, goede energie, efficiëntere machines... Maar ze verschillen in kost en reductiepotentieel. Een MAC curve helpt ons de trade-offs van deze projecten te vergelijken.

Een voorbeeld wordt gemaakt van een willekeurig bedrijf met 15 ton uitstoot in het business-as-usual-scenario:

#figure(
  image("assets/MAC-curve.png", width: 9cm),
  caption: [MAC-curve van één bedrijf (15 ton uitstoot in business-as-usual)],
  label: <fig:MAC-curve>,
)

De verschillende projecten worden getoond in blokken en tonen hoe ze verschillen in kost en emissiereductie. Ze hebben een verschillende breedte die de totale reductie toont (niet de x-aswaarde aflezen, maar de breedte van het blok): blok 3 geeft 4 ton reductie, project 4 geeft 2 ton.

==== Cost efficiency <sec:cost-efficiency>

#wrap-figure(
  image("assets/MAC-curve-ander-bedrijf.png", width: 8cm),
  caption: [MAC-curve van een tweede bedrijf (steilere curve)],
  label: <fig:MAC-curve-ander-bedrijf>,
)[
  Om kostenefficiëntie uit te leggen bekijken we een ander bedrijf met een andere MAC curve: de groene curve is veel steiler en je moet dus meer spenderen voor dezelfde reductie.

  We vragen 11 ton reductie per bedrijf (samen 22 ton). Je ziet dat bedrijf 1 de eerste 4 projecten moet doen voor deze reductie, en hetzelfde voor bedrijf 2. De totale kost verschilt sterk: bedrijf 1 betaalt 42 euro en bedrijf 2 betaalt 80 euro (samen 122 euro):
]

#figure(
  image("assets/MAC-curves-twee-bedrijven.png", width: 12cm),
  caption: [Gelijke reductie per bedrijf (11 ton elk, totale kost 122 euro)],
  label: <fig:MAC-curves-twee-bedrijven>,
)

Dit is wel niet de meest kostenefficiënte manier om te reduceren. De *marginale* reductiekost verschilt per bedrijf (8 euro/ton bij bedrijf 1 tegenover 16 euro/ton bij bedrijf 2). Het is beter om aan bedrijf 1 meer te vragen en aan bedrijf 2 minder.

Je zet een grens bij een marginale kost van 10 euro/ton: bedrijf 1 doet dan 13 ton reductie en bedrijf 2 doet 9 ton reductie. Dat geeft dezelfde totale reductie van 22 ton voor een totale kost van 110 euro (ongeveer 10% goedkoper dan 122 euro).

#figure(
  image("assets/Kost-efficientie.png", width: 12cm),
  caption: [Kostenefficiënte verdeling bij gelijke marginale reductiekost (110 euro)],
  label: <fig:Kost-efficientie>,
)

Kostenefficiëntie vraagt dus meer reductie van goedkopere maatregelen en minder van duurdere maatregelen, zodat de marginale kost van reductie gelijk is voor alle bedrijven.

=== Price based instruments vs legal standards <sec:price-based-instruments-vs-legal-standards>

Overheden gebruiken *price based instruments* (zoals een emissietaks) of *legal standards* (wettelijke emissienormen). We vergelijken ze op twee criteria:

- *Static cost efficiency*: de totale kost voor de maatschappij om een gegeven reductie te halen is zo laag mogelijk.
- *Dynamic efficiency*: er blijft een prikkel om verder te verbeteren en nieuwe technologie te ontwikkelen.

Terug naar de MAC curve: 15 ton is het business-as-usual-scenario en het bedrijf heeft zes projecten om emissies te reduceren, zie @fig:Kost-zonder-projecten. Stel nu dat dit bedrijf een taks krijgt van 10 euro per ton emissies. Als het geen projecten doet, heeft het een kost van $15 times 10 = 150$ euro.

#figure(
  image("assets/Kost-zonder-projecten.png", width: 9cm),
  caption: [Totale takskost zonder reductieprojecten (150 euro)],
  label: <fig:Kost-zonder-projecten>,
)

Nu is er een incentive om projecten uit te voeren op of onder de rode lijn ($<= 10$ euro/ton), want ze kosten minder dan de taks. Project 6 is niet logisch om te implementeren want het kost meer dan de taks.

Als ze projecten 1-5 implementeren, komen ze neer op een resterende taks op 2 ton en dus 20 euro.

#wrap-figure(
  image("assets/Resterende-tax.png", width: 8.5cm),
  caption: [Resterende taks na uitvoering van projecten 1–5 (20 euro)],
  label: <fig:Resterende-tax>,
)[
  Bedrijven die een taks krijgen doen dus alle reductieprojecten die goedkoper zijn dan de taks. Zo wordt de marginale reductiekost automatisch gelijk voor alle bedrijven (*static cost efficiency*). Met price based instruments kan je dus op bedrijfsniveau werken, terwijl een overheid bij een emissiestandaard de bedrijfskosten niet kent en dus een gemiddelde norm per sector moet opleggen.

  Met een emissiestandaard reduceert een bedrijf alleen tot de norm: er is dan geen incentive om verder te reduceren of nieuwe technologie te ontwikkelen die de kost verlaagt. Met een price based instrument wordt het bedrijf elk jaar opnieuw herinnerd aan de resterende taks en blijft die prikkel er wel (*dynamic efficiency*).
]

=== Green tax reform <sec:green-tax-reform>

In dit deel wordt een green tax reform en double dividend uitgelegd.

Als er een taks wordt opgelegd op emissies vloeit er geld naar regeringen, die vaak kampen met krappe budgetten of grote begrotingstekorten. Dit geld kan geïnvesteerd worden in onder meer:

+ / Klimaatmitigatie-policies: Subsidies aan huizen of bedrijven om zonnepanelen te plaatsen, windenergie te zetten of in nieuwe technologie te investeren. Dit zijn populaire subsidies want mensen krijgen iets terug van die taks en ze zijn aantrekkelijk voor politici die budget willen besteden.
+ / Investering in social policy: Meestal is een carbon tax regressief en maakt ze inkomensongelijkheid erger. Fossiele brandstoffen wegen procentueel zwaarder in het budget van armere huishoudens dan van rijkere. Een deel van de taks kan die regressiviteit verhelpen via betere sociale uitkeringen of investeringen om de woningen van armere gezinnen energiezuiniger te maken.
+ / Labour market policies: In veel Europese landen zijn de belastingen op arbeid hoog, wat het duurder maakt voor bedrijven om mensen aan te werven en minder incentive geeft om te werken. De regering kan de carbon tax gebruiken om arbeidsbelastingen te verlagen en meer jobs te creëren. Dit idee is de *double dividend*: het eerste dividend is minder uitstoot (beter voor het milieu), het tweede is meer werkgelegenheid door lagere arbeidsbelastingen.

  Research toont dat het niet in elke situatie een win-win is, maar het geeft wel een richting hoe regeringen de carbon tax kunnen inzetten.

Algemeen is het goed voor regeringen om de schadelijke zaken ("bads", zoals uitstoot) te belasten en niet de nuttige zaken ("goods", zoals arbeid).

== Taxes vs subsidies <sec:taxes-vs-subsidies>

In dit deel worden de impact en verschillen van taksen en subsidies uitgelegd in context van omgevingspolicy.

Er zijn veel subsidies die bedoeld zijn om emissies te reduceren van zonnepanelen, elektrische auto's... Oppervlakkig lijken subsidies en taksen hetzelfde effect te hebben, maar er zijn belangrijke verschillen:

- / Rebound effect: Als je subsidies geeft voor elektrische auto's, subsidieer je nog altijd privémobiliteit. De milieu-impact daalt minder sterk dan verwacht doordat de activiteit niet belast en dus niet ontmoedigd wordt (gedragsverandering: goedkoper rijden geeft meer autokilometers) én door het inkomenseffect (het uitgespaarde geld gaat naar andere consumptie zoals reizen).
- / Additionality: Subsidies zijn bedoeld als extra duwtje om mensen over de streep te trekken die anders niet zouden investeren. Ze falen op vlak van additionality als ook mensen die toch al gingen investeren de subsidie krijgen (geen extra reductie bovenop het basisscenario).
- / Matthew effect: Subsidies worden vaak gebruikt door midden- en hoge inkomensklassen en minder door lage inkomensklassen. Een subsidie die mensen helpt met zonnepanelen op hun dak heeft geen nut voor lagere inkomensgezinnen in een huurappartement. Ze zijn dus vaak *regressief*.
- / Subsidies zijn duur: Subsidies zijn duur want al het geld moet uit belastingen komen.


In conclusie kunnen regeringen dit doen:
+ / Slechte subsidies identificeren: Bedrijfsauto's worden gesubsidieerd waardoor bedrijven bijna gratis een auto kunnen geven aan werkenden; dit is financieel aantrekkelijk voor de werkende maar leidt tot veel meer autogebruik, emissies, files, vervuiling en ongevallen. Meer besproken in @sec:prijs-van-mobiliteit.

+ / Milieutaksen opleggen: Carbon taxes bijvoorbeeld.

  #figure(
    image("assets/Carbon-tax-in-percentage-van-CO2%.png", width: 10.5cm),
    caption: [Carbon tax als percentage van de CO#sub[2]-emissies],
    label: <fig:Carbon-tax-in-percentage-van-CO2>,
  )

  Je kunt zien van de grafiek dat sommige delen van het energiegebruik sterk belast worden, vooral transport, maar veel delen van energie die CO#sub[2] produceren hebben geen taks.

  Met deze grafieken kun je bekijken welke delen niet belast zijn en welke delen meer of minder belast kunnen worden zonder grote sociale kost.


== Links met andere challenges duurzame economie <sec:links-met-andere-challenges-duurzame-economie>

@fig:Links-met-andere-challenges-duurzame-economie toont de voornaamste verbanden tussen duurzame economie en de andere globale uitdagingen.

#figure(
  image("assets/Links-met-andere-challenges-duurzame-economie.png", width: 6.5cm),
  caption: [Links met andere challenges: Duurzame economie],
  label: <fig:Links-met-andere-challenges-duurzame-economie>,
)

- / Climate and Biodiversity: Fossiele brandstoffen veroorzaken negatieve externalities die het klimaat uit balans brengen, terwijl ecosysteemdiensten positieve externalities zijn die onvoldoende in prijzen zitten. Internationaal klimaatbeleid is bovendien een puur public good.
- / Demography en Migration: Bevolkingsgroei is één van de vier Kaya-drivers en bemoeilijkt decoupling, al gaat een hoger inkomen per capita meestal samen met lagere vruchtbaarheid.
- / Buildings en Mobility: Spitsverkeer geeft negatieve congestie-externalities die met slimme tarifering (road pricing) aangepakt kunnen worden; bedrijfsauto's vormen een milieuschadelijke subsidie voor green tax reform.
- / Raw materials and circular economy: Niet-beprijsde milieu-externalities bij grondstoffenwinning leiden tot overmatig gebruik; een statiegeldsysteem combineert taks en subsidie om hergebruik te stimuleren.
- / Energy: Energie-efficiëntie en hernieuwbare energie zijn volgens Kaya samen nodig om te decarboniseren. Groene subsidies kennen echter het Matthew-effect, en prijzen moeten de volledige maatschappelijke kost weerspiegelen (zonder elektriciteit zwaarder te belasten dan aardgas).
