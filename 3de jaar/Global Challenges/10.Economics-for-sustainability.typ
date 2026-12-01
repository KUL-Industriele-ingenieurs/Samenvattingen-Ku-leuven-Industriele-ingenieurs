#import "../../school-template.typ": *

= Economics for sustainability <ch:economics-for-sustainability>

== Introduction <sec:introduction-economics-for-sustainability>

De wereldwelvaart (prosperity) is sinds 1900 sterk gegroei maar dit heeft een impact op onze planeet. We willen aan de ene kant iedereen een goede levenstaandaard geven maar aan de andere kant een minimale impact op de planeet.

In deze module bekijken we verschillende delen van de impact van ecnomische policy:
+ Ecomischische groei en omgevingsimpact: Drivers van ecologische impact en wat dat betekent voor de toekomst.
+ Duurzaamheid in relatie tot ecnomische groei, hoe vrije markten falen wanneer het gaat over omgevingsimpact maar hoe het ook een tool kan zijn voor een duurzamere toekomst. Dit vraagt slimme en sterke polices
+ We bekijken hoe policies impact kan hebben op omgevingsimpact en hoe we economische invenctives kunnen gebruiken om duurzame groei te hebben en niet duurzame groei tegen te gaan.

== Economische druk en trends <sec:economische-druk-en-trends>

Sinds eind 19e eeuw stijgt het wereldwijde GDP (Gross Domestic Product, bruto binnenlands product) sterk. GDP meet de totale productie en dient als maat voor de economische gezondheid van een land of regio. @fig:Ecnomische-groei-sinds-1900 toont die stijging per regio sinds 1820.

#figure(
  image("assets/Ecnomische-groei-sinds-1900.png", width: 5cm),
  caption: [Ecnomische-groei-sinds-1820],
  label: <fig:Ecnomische-groei-sinds-1900>,
)

Die stijging ging samen met een hogere levensverwachting en minder honger. Tegelijk nam de milieudruk toe, bijvoorbeeld uitstoot van broeikasgassen en verlies van biodiversiteit.

=== GDP <sec:gdp>

Economische groei is het percentage verschil jaarlijkt van *Real GDP.* Real GDP is de GDP gecorrigeert voor inflatie. Wat meet GDP nu eigenlijk?

==== Hoe meet je GDP? <sec:hoe-meet-je-gdp>

*Added value approach.* GDP is de waarde van alle finale goederen en diensten die een land in een jaar produceert. Daarvoor tel je per bedrijf de toegevoegde waarde (value added) op:

  Een voorbeeld wordt gemaakt met een bakker, de bakker *finale product* is brood, om dat te maken heeft hij bloem en graan nodig. Dit zijn *intermetiate goods and services*.

  #figure(
    image("assets/Added-value-GDP.png", width: 10cm),
    caption: [Added-value-GDP],
    label: <fig:Added-value-GDP>,
  )

+ GDP as income: GDP is the sum of all incomes in the economy. De bakker hun value door het verkopen van het brood is de value van zijn werk. Als dit toepassen om heel de economie kan je elke werkende krijgt een loon en dat is hun inkomen, of capitalists die investeren in een bedrijf en daar een return voor krijgen. Zij krijgen dan geld terug van interest en of dividends. Hier kan GDP dus gedefinieert worden als de som van alle inkomens dat bekregen zijn door factors of prodction in een jaar.

GDP moet je bekijken als een manier om *productie en ecomische activiteit* te meten. Het is niet direct een goede schaal voor welvaart of welzijn te meten.

Landen worden meestal vergeleken met *GDP per capita*, dit is GDP gedeeld door het aantal inwoners. Dat impliceert dat iedereen hetzelfde krijgt, maar in realiteit is inkomen heel ongelijk verdeeld.

Wat ook ontbreekt is *onbetaald werk.* Huishouden en koken zijn werk, maar er zit geen inkomen aan en het toont dus niet in GDP.

GDP bevat ook niet de kwaliteit van de omgeving. Een olielek kan GDP verhogen, omdat een bedrijf betaald wordt om het op te ruimen, terwijl de kwaliteit van de omgeving wel daalt. Bossen kappen verhoogt ook GDP, maar het vernietigt natuurlijk kapitaal en toekomstige waarde voor andere generaties.

GDP bekijkt alleen de flow van inkomen en niet de vermindering van de natuurlijke waarde en het kapitaal dat je nodig hebt om dit inkomen te krijgen.

We bekeken dus wat GDP meet en welke concepten er niet in rekening gebracht worden.

=== GDP en omgevingsdruk <sec:gdp-en-omgevingsdruk>

In dit deel wordt de relatie tussen c02 en evolutie van GDP gelegt, introductie van Kuznet curvesen het verschil tussen productie en consumptie gebasseerde emissies.

Deze grafiek toont de GDP per capita en de per capita C02 emissies in productie van 2018:

#figure(
  image("assets/GDP-per-capita-en-CO2-Emissies.png", width: 5cm),
  caption: [GDP-per-capita-en-CO2-Emissies],
  label: <fig:GDP-per-capita-en-CO2-Emissies>,
)

Er is een positieve relatie tussen GDP en C02 emissies. Rijkere landen hebben meer emissies en lagere minder.

De grootste bubbels en dus populaite zijn China en India maar die hebben lagere emissies dan belgie en de US.

We bekijken nu hoe deze grafiek veranderd over de tijd:

#figure(
  image("assets/Verandering-CO2-per-capita-over-tijd.png", width: 5cm),
  caption: [Verandering-CO2-per-capita-over-tijd],
  label: <fig:Verandering-CO2-per-capita-over-tijd>,
)

Dit is de kuznet curve, initieel hebben landen lagere GDP per capita en lage emissies, dan stijgt GDP met grote industrialisatie en stijgt ook de emissies. Daarna daalt de emissies bij een switch naar meer services en een meer duurzame economie waarbij regeringen environmentale policies implementeren.

Deze evolutie wordt over alle landen gezien.

#figure(
  cetz.canvas({
    import cetz.draw: *
    line((0, 0), (6.5, 0), mark: (end: ">"))
    line((0, 0), (0, 4.5), mark: (end: ">"))
    content((3.2, -0.5), [GDP per capita])
    content((0, 4.9), [CO#sub[2] emissies per capita])
    catmull((0.2, 0.4), (1.5, 2), (3, 3.6), (4.5, 2.2), (6, 0.8), stroke: schoolBlue + 1.5pt)
  }),
  caption: [Kuznets curve (schematisch)],
  label: <fig:Kuznet-curve>,
)

Let op, een correlatie is nog geen causaliteit. Je kunt niet zeggen dat dit altijd moet gebeuren en dat arme landen emissies moeten verhogen om rijker te worden en dan uiteindelijk uit deze emissies te groeien. Je moet dus oppassen voordat je een causaal verband legt. Regeringen moeten ook policies gebruiken om emissies te verminderen.
// TODO: correlatie/causaliteit staat niet in 10.1 of 10.3, bron 10.2 (Kuznets) ontbreekt in de map

Nu hebben we alleen productie perspectieve emissies bekeken. Dat zijn emissies die binnen de grenzen van het land gecreëerd worden. Dit zijn de emissies waarop de Paris agreements targeten.

In rijke landen gebruiken we ook geïmporteerde producten, waarvan de emissies buiten onze grenzen gebeuren. De consumptie emissies corrigeren hiervoor.

Als we China vergelijken met Belgie ligt onze consumptie emissies veel hoger dan onze productie emissies. We importeren good en emissies.

#figure(
  image("assets/Belgie-consumptie-en-productie-emissies.png", width: 5cm),
  caption: [Belgie-consumptie-en-productie-emissies],
  label: <fig:Belgie-consumptie-en-productie-emissies>,
)

#figure(
  image("assets/China-consumptie-en-productie-emissies.png", width: 5cm),
  caption: [China-consumptie-en-productie-emissies],
  label: <fig:China-consumptie-en-productie-emissies>,
)

Veel van de china emissies voor de prodcuten die ze produceren worden niet in china zelf gebruikt en geexporteerd en hebben ze hogere productie emissies dan consumptie emissies.

Belgie heeft consumptie emissies van 15T/capita en productie emissies van 10T/capita. De consumptie patronen en emissies moeten dus in rekening gebracht worden.


=== Drivers van omgevingsimpact <sec:drivers-van-omgevingsimpact>

In dit deel worden de drivers bekeken van CO2 emissies. Waarom gaan die naar boven en bendenen en wat zit daar achter? Om dit te bekijken introduceren we de decompositie analyse,

Eerst wordt IPAT geintroduceerd

#concept(title: "IPAT")[
  $ I = P dotproduct A dotproduct T $

  I = Impact, P = Population, A = Affluence, T = Technology

  De IPAD relatie zegt dat de drivers van CO2 emissies 3 drivers heeft: Populatie, Affluence (welvaard) en Technology. Het product van de 3 drivers geeft de impact.
]

Een applicatie van het IPAD idee is de kaya decompositie van broeikasgas emissies evolutie: Deze decompositie is door een jappannese economist, Kaya in de 1990 bedacht die een distinctie maakt tussen twee technologische drivers

==== Kaya decompositie <sec:kaya-decompositie>

De kaya decompositie dat de CO2 emissies door 4 factoren of drivers bepaald kan worden (gelijkaardig aan IPAT maar niet exact hetzelfde):
- populaitie: Meer mensen, meer goederen => meer emissies
- GDP per capita (Affluence): Meer welvaart, meer consumptie => meer emissies
- Energy intensity: Hoeveel energie is nodig per eenheid van GDP. Meestal verwachten we dat deze naar beneden gaat naar een schift naar een service economie en meer efficiënte technologie.
- Carbon intensity: Hoeveel CO2 emissies per eenheid van energie. Als we dit doen met fossiele brandstoffen gaan er meer emissies zijn. Maar als we *Decarboniseren* door te investeren in zonne en wind kunnen we de intesteit verlagen. Beide energie en carbon intensity zijn technologische drivers die een downward effect hebben op emissies.

We bekijken een grafiek van CO2 emissies in de werelden met referentiejaar 1970:

#figure(
  image("assets/Kaya-decompositie.png", width: 5cm),
  caption: [Kaya-decompositie],
  label: <fig:Kaya-decompositie>,
)



Dus we zien een groei van 200% in vergelijking met 1970 met een recente dip tijdens de Corona Crisis. De drivers worden ook op op de grafiek getoont met een groei in populatie en GDP per capita. Beide vergrote emissies.

Energy intestiteit is 50% gedaalt sinds 1970. Er is een grote shift naar energie efficiëntie in productie. Carbon intesiteit is ook langzaam aan het dalen maar niet zo sterk en snel wat je niet zou verwachten met de grote investeringen die gebeurt zijn in zonne en wind energie. De reden is dat er nog veel fossiele brandstof wordt gebruikt zoals kool en gas om energie op te wekken.

Alles tesamen zijn er twee groeiende drivers en twee dalende. Het net effect is nog steeds dat emissies stijgen.

Persoonlijke note: De laatste paar jaar na dat de MOOC gemaakt is, is het effect van decarbonisatie wel sterker aan de gang omdat steenkool en gas minder ecnomisch is geworden tegen zonne en wind. Simon Clark is een klimaatsspreker die ik aanraad als je klimaatsverandering wilt opvolgen en spreekt over deze trend: https://www.youtube.com/watch?v=F1MGJUaxQPk

De kaya decompositie word ook bekeken op Belgie:

#figure(
  image("assets/Kaya-decompositie-Belgie.png", width: 5cm),
  caption: [Kaya-decompositie-Belgie],
  label: <fig:Kaya-decompositie-Belgie>,
)

Het is duidelijk dat belgie een dalende carbon intesiteit en energie intesiteit heeft met nog een groeiende GDP en ligt groeiende populatie. Belgie heeft wel dalende emissies sinds 1970 door betere energie efficiëntie en decarbonisatie. De economie groei nog en het is dus duidleijk dat er een betere *decoupling* is van fossiele brandstof in Belgie.

Decoupling is de term waarbij GDP per capita in relatie staat met emissies. Decoupling is waarbij een economie niet meer geconnecteerd is met dit effect waarbij GDP kan groeien zonder dat emissies stijgen.

#figure(
  cetz.canvas({
    import cetz.draw: *
    line((0, 0), (6.5, 0), mark: (end: ">"))
    line((0, 0), (0, 4.5), mark: (end: ">"))
    content((3.2, -0.5), [tijd])
    catmull((0, 0.2), (1.5, 0.8), (3, 1.4), (4.5, 2.3), (6, 3.2), stroke: schoolBlue + 1.5pt)
    catmull((0, 0.3), (1.5, 1.5), (3, 2.3), (4.5, 3.4), (6, 4.3), stroke: schoolRed + 1.5pt)
    content((7.9, 3.2), text(fill: schoolBlue)[GDP per capita])
    content((7.9, 4.3), text(fill: schoolRed)[CO#sub[2] emissies])
  }),
  caption: [Wereld, GDP per capita en emissies stijgen samen (schematisch)],
  label: <fig:GDP-per-capita-en-emissies>,
)

Maar er zijn landen zoals belgie waar dit decoupled is, *absolute decoupling* (zie ander hoofdstuk over decoupling).

- / Relatieve decoupling: Groeiende GDP per capita en emissies maar tragere groei van emissies dan GDP per capita.
- / Absolute: Groeiende GDP per capita en dalende emissies.

#figure(
  cetz.canvas({
    import cetz.draw: *
    line((0, 0), (6.5, 0), mark: (end: ">"))
    line((0, 0), (0, 4.5), mark: (end: ">"))
    content((3.2, -0.5), [tijd])
    catmull((0, 0.2), (1.5, 1.3), (3, 2.2), (4.5, 3.2), (6, 4), stroke: schoolBlue + 1.5pt)
    catmull((0, 0.3), (1.5, 1.8), (3, 1.6), (4.5, 1.2), (6, 0.4), stroke: schoolRed + 1.5pt)
    content((7.9, 4), text(fill: schoolBlue)[GDP per capita])
    content((7.9, 0.4), text(fill: schoolRed)[CO#sub[2] emissies])
  }),
  caption: [België, absolute decoupling (schematisch)],
  label: <fig:Decoupling-Belgie>,
)


== Duurzame economische groei <sec:duurzame-economische-groei>

=== Framework duurzame economische groei <sec:framework-economische-duurzaamheid>

Sustainability can be linked to different types of capital, in particular physical, human, natural and social capital. Weak and strong sustainability can be distinguished based on the idea whether or not a decrease in one type of capital can be compensated by an increase in another type of capital.

In dit deel wordt het verschil tussen weak en strong sustainability vergeleken en deze concepten toepassen op de sustainability definietie van Brundtland, zie hoofdstuk x.

De Brundtland definitie gaat als volgt: "Sustainable development is development that meets the needs of the present without compromising the ability of future generations to meet their own needs."

Hoe kunnen we deze definitie nu pratische toepassen. Mogen we rare earth mineralen gebruiken want als we dit doen zijn er minder voor de toekmistige generatie en is het dus niet duurzaam? Om sustainabily developemnent operationeel te maken differenceren we weak en strong sustainability.

Eerst worden verschillen soorten kapitaal uitgelegd want beide soorten duurzaamheid hangen daar van af. We hebben 4 soorten kapitaal:

- / Physical capital: De fysieke infrastructuur, zoals wegen, bruggen, havens, kanalen en datanetwerken.
- / Human capital: Het aantal mensen dat kan werken en hun skill level samen.
- / Natural capital: De totale stock aan niet-hernieuwbare grondstoffen (fossiele brandstoffen, ijzererts) en hernieuwbare grondstoffen (visserij, bossen, die zichzelf herstellen), en ook het vervuilingsniveau.
- / Social capital: De instituties die de maatschappij laten werken, zoals het rechtssysteem, de politie en de rechters.

We defineren nu weak en strong sustainability:

- / Weak sustainability: De som van natuurlijk, mensenlijke, fysieke en sociale kapitaal daalt niet over de tijd. Wanneer we de duurzaamheid linken aan een som van kapitaal kan het zijn dat er een substitutie is van kapitaal waarbij ene afneemt en andere groeit. Je kan een kapitaal laten vallen met een groei in een ander en volgens deze definitie is het nog steeds duurzaam.

- / Strong sustainability: Elke vier capital stocks mogen niet dalen in de tijd. Dit zorgt ervoor dat je geen subsitutie hebt van een type kapitaal voor een ander.

Een voorbeeld van weak sustainability zijn de Adjusted Net Savings van de World Bank. Dit ligt dicht bij GDP, maar volgt per land hoe de kapitaalstocks veranderen. Ze tellen de jaarlijkse verandering van physical capital (investering min afschrijving), human capital (benaderd via de uitgaven aan onderwijs) en natural capital (grondstoffen, min de schade van vervuiling en klimaatverandering) op. Is de som positief, dan zit het land op een duurzaam pad. Omdat de veranderingen opgeteld worden, kan een daling in één stock gecompenseerd worden door een stijging in een andere.

#figure(
  image("assets/Net-savings-weak-sustainbilty-voorbeeld.png", width: 5cm),
  caption: [Net-savings-weak-sustainbilty-voorbeeld],
  label: <fig:Net-savings-weak-sustainbilty-voorbeeld>,
)


Een ander meer sterk duurzaam voorbeeld is het donut economy van Kate Raworth:
Een economie mag niet verder groeien of dalen binnen de grenzen. Je hebt een ecologische plafond en sociale basis. Dit is wel sterk duurzaam omdat het een grens legt waar je niet mag zijn maar wel nog een sociale structuur geeft. Je kunt niet een laten dalen en andere stijgen voor duurzaam te zijn.

#figure(
  image("assets/Donet-model.png", width: 5cm),
  caption: [Donut-model],
  label: <fig:Donet-model>,
)

== Environmental systemic failures <sec:environmental-systemic-failures>

=== Externalities <sec:externalities>

#concept(title: "Externalities")[

  Een externaliteit is het effect van een productie of consumptie activiteit van een economische agent op een andere agent, zonder compensatie via een markt mechanisme.

  Een papierfabriek vervuilt de rivier waardoor een visfarm niet meer kan vissen. Dat is een negatieve externaliteit. Het effect kan ook maatschappelijk zijn, bijvoorbeeld een stinkende rivier voor lokale mensen.

  De compensatie is wat de getroffene daarvoor terugkrijgt. Wie een huis koopt bij de rivier betaalt een lagere prijs, omdat de rivier vervuild kan worden. Die lagere prijs is de compensatie voor de negatieve externaliteit.
]

==== Vleesproductie <sec:vleesproductie>


Een case is is de productie van vlees:

#figure(
  image("assets/Vleesproductie-demand-en-prive-kost-met-en-zonder-externaliteit-compensatie.png", width: 10cm),
  caption: [Vleesproductie-demand-en-prive-kost-met-en-zonder-externaliteit-compensatie],
  label: <fig:Vleesproductie-demand-en-prive-kost-met-en-zonder-externaliteit-compensatie>,
)

Als er geen compensatie is voor de externaliteit van vleesproductie (broeikasgassen, onbossing, land gebruik voor veevoer) dan is er een Market failure. De uitkomst is geen goede markt en geen optimale uitkomst voor de maatschappij met teveel vervuiling en negatieve externaliteit voor te weinig voordelen voor de maatschappij.

De huidige prijs van het product toont niet de echte prijs en de kost op de omgeving. Gelijkaardig aan mobilteit en te lage transportkosten.


=== Public goods <sec:public-goods>

#concept(title: "Public goods")[

  Een public good heeft twee eigenschappen:

  - / Non rivalry: de consumptie van de goederen door een persoon vermindert niet de avalability van een ander persoon. Een voorbeeld is zonnelicht, iedereen kan hiervan genieten en iemand die er van geniet vermindert niet de hoeveelheid voor een ander persoon.
  - / Non excludability: Het is niet mogelijk om mensen niet het public good te laten consumeren. Zonnelicht van iemand die op een openveld staat kan je niet afnemen zonder dat je heel dure installaties zou zetten (tickets, etc.). Het is niet mogelijk om mensen uit te sluiten van een public good.

  Internationaal kun je klimaatsnegotiaties en de vermindering van broeikasgassen als een public good.
]


==== Is reductie van broeikasgassen een public good? <sec:is-reductie-van-broeikasgassen-een-public-good>

- / Non rivalry: Het is non rival omdat als een land een betere klimaat heeft dat houdt niemand tegen voor anderel andere landen om ook een beter klimaat te hebben.
- / Non excludability: Zelfs als landen niet willen meedoen aan klimaatsreductie profiteren ze nog steeds van een beter klimaat en emissiereductie.

Het is dus een public good. Dit is belangrijk om te definieren omdat als het non excludiable is kunnen sommige landen free riden want ze weten dat ze ook profiteren van de reductie van broeikasgassen zonder dat ze zelf iets moeten doen.

Dit zogt voor *market failure*. Een voorbeeld wordt gemaakt met USA en China met de keuzes of ze free riden of contributen:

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

Dit is *game theorie* waarbij je alle keuzes bekijkt en elke partij hun keuze belijst en welke in reactie tot een ander de beste optie is voor jou:

1 is het beste voor de USA omdat zij niet hoeven te investeren in emissiereductie maar wel kunnen profiteren van de emissiereductie van China.

2 is als beide landen bijdragen. Het klimaat is dan nog beter, maar de USA moet ook zelf inspanningen doen, bijvoorbeeld om de energie-infrastructuur groener te maken.

3 is als beide landen free riden, dit is een slechte uitkomst voor beide landen.

4 is het slechtste voor de USA. Zij dragen de kost van emissiereductie, maar het maakt weinig verschil voor het klimaat omdat China free ridet.

Voor de USA is het beter voor hun om te free riden. Dus als alle landen dat nu doen dan gaat er een runaway klimaatsveranderen zijn, dit maakt internationale negotiaties moeilijk. Bij een non excludability is dit altijd een risico. Hierbij moeten landen en regeringen inspringen om policies en taxes op te leggen.

Internationaal is dit minder het geval er is geen grote regering van de wereld die dit kan opleggen. Het is dus heel moeilijk om free riding tegen te gaan.


=== Elinor Ostrom <sec:elinor-ostrom>

Elinor Ostrom (1933 – 2012)

Dat vult het klassieke beeld aan dat non-excludability zonder overheid tot overexploitatie leidt: de *tragedy of the commons* uit het artikel van Garrett Hardin (1968, Science).

Ostroms voorbeelden zijn kleine lokale gemeenschappen, zoals een vissersdorp, waar wie de vangstlimiet overschrijdt uit de gemeenschap gezet kan worden. Bij *global commons* zoals de atmosfeer of tonijn in internationale wateren verhinderen hoge coördinatiekosten dat. Daar dreigt de tragedy of the commons nog steeds.

=== Enviromental policy <sec:enviromental-policy>

==== MAC curve <sec:mac-curve>

De EU heeft een target gezet om een reductie van 55% van broeikasgassen te hebben tegen 2030. Hoe moet deze target gehaalt worden en verdeeld worden over verschillend industrielen en member states?

Deze vraag wordt beantwoord met het concept van cost efficiency, om dit uit te leggen word het concept van een MAC (Marginal abatement cost) curve uitgelegd. In een organisatie zijn er vele manieren om emissies te reduceren, betere insulatie, goede energie, effecientere machines... Maar ze verschillen in kost en hoeveelheid cost effiencie dat die kunnen leveren. Een MAC curve geeft ons de trade offs van deze projecten vergelijken.

Een voorbeeld wordt gemaakt van een random bedrijf:

#figure(
  image("assets/MAC-curve.png", width: 5cm),
  caption: [MAC-curve],
  label: <fig:MAC-curve>,
)

De verschillende projecten worden getoont in blokken en hoe ze verschillen in kost en emissies reductie. Ze hebben een verschillende dikte die de totale reductie toont (de as niet nemen maar de dikte van het blok) blok drie kan 4 ton reductie hebben project 4, 2 ton.

==== cost efficiency <sec:cost-efficiency>

#figure(
  image("assets/MAC-curve-ander-bedrijf.png", width: 5cm),
  caption: [MAC-curve-ander-bedrijf],
  label: <fig:MAC-curve-ander-bedrijf>,
)

Om de kost efficientie uit te leggen bekijken we een ander bedrijf met een andere MAC curve, de groene curve is veel stijler en je moet dus meer spenderen voor dezelfde reductie.

We vragen 11 reductie per bedrijf. Je ziet dat bedrijf 1 de eerste 4 projecten moet doen voor deze reductie, hetzelfde met bedrijf 2. De kost is wel anders met een kost van bedrijft 1 42 euro per ton en bedrijf 2 80 euro per ton:

#figure(
  image("assets/MAC-curves-twee-bedrijven.png", width: 5cm),
  caption: [MAC-curves-twee-bedrijven],
  label: <fig:MAC-curves-twee-bedrijven>,
)

Dit is wel niet de meest kost effectieve manier om te reduceren. De gemiddelde kost is anders per bedrijf. Het is beter om aan bedrijf 1 meer te vragen en aan bedrijf 2 minder.

Je zet een grens per cost van 10, bedrijf 1 heeft dan 13 ton reductie en bedrijf 2 9 ton reductie. met een totale reductie van 22 ton met een kost van 110.

#figure(
  image("assets/Kost-efficientie.png", width: 5cm),
  caption: [Kost-efficientie],
  label: <fig:Kost-efficientie>,
)

Een kost efficientie gaat meer vragen van goedkopere reducties en minder van duurdere reducties met een marginale kost van reductie gelijk voor alle bedrijven.

=== Price based instruments vs legal standards <sec:price-based-instruments-vs-legal-standards>

Overheden gebruiken *price based instruments* (zoals een emissietaks) of *legal standards* (wettelijke emissienormen). We vergelijken ze op twee criteria:

- *Static cost efficiency*: de totale kost voor de maatschappij om een gegeven reductie te halen is zo laag mogelijk.
- *Dynamic efficiency*: er blijft een prikkel om verder te verbeteren en nieuwe technologie te ontwikkelen.

- / Kost efficientie: Prijs gebasseerde instrumenten zijn meer kost efficient omdat het voor bedrijven statisch een kost effectieve manier is om emissies te reduceren.

Terug op de MAC curve, 15 is het business as usual scenario en het bedrijf heeft zes projecten om emissies te reduceren, zie @fig:Kost-zonder-projecten. Stel nu dat dit bedrijf een tax krijgt van 10 euro per ton emissies. Als het geen projecten doet, heeft het een kost van $15 times 10 = 150$ euro.

#figure(
  image("assets/Kost-zonder-projecten.png", width: 5cm),
  caption: [Kost-zonder-projecten],
  label: <fig:Kost-zonder-projecten>,
)

Nu is er een incentive om projecten te doen om kosten te verminderen onder de rode lijn want ze zijn lager dan de kost van de tax. Project 6 is niet logisch om te implemteren want het kost meer dan de tax.

Als ze de projecten van 1-5 implementeren komen ze neer op een resterende tax op 2 ton en dus 20 euro.

#figure(
  image("assets/Resterende-tax.png", width: 5cm),
  caption: [Resterende-tax],
  label: <fig:Resterende-tax>,
)

Bedrijven die een tax krijgen doen dus de reductie projecten die goedkoper zijn dan de tax. Zo is de marginale kost van reductie gelijk voor alle bedrijven.

Met price based instruments kan je per bedrijf werken, een emissie standaard kan dat alleen per sector.

Met een emissie standaard reduceert een bedrijf alleen tot de standaard. Er is dan geen incentive om verder te reduceren of nieuwe technologie te ontwikkelen die de kost van reductie verlaagt. Met een price based instrument is die incentive er wel (dynamic efficiency).

=== Green tax reform <sec:green-tax-reform>

In dit deel wordt een green tax reform en double dividend uitgelegd.

Als er een tax wordt opgelegt op emissies kan er meer geld vloeien naar regeringen die meestal sterke budjetten liggen en of grote leningen. Maar dit geld kan betere in andere dingen geinvsteerd worden zoals:

+ / Klimaats mitigatie policies: Subsidies aan huizen en of bedrijven om zonepanelen te plaatsen of windenergie te zetten en in nieuwe technologie te investeren. Dit zijn populaire subsidies want mensen krijgen iets terug van die tax en goed voor politiekers die iets willen spenderen.
+ / Investering social policy: Meestal is een carbon tax regressief en maakt het inkomen ongelijkheid erger. Meestal is fossiele brandstof percentage gewijs belangrijker voor armere huishouden dan rijkere. Dit weegt harder over op armere. Een deel van de tax kan deze regressievetijd verhelpen en armere gezinnen betere sociale benefits of in huizen spenderen en het huis meer decarbonizeren.
+ Labour market policies: In veel europese landen is er veel werkerstaxen, dit maakt het duurder voor bedrijven om mensen aan te werven maar ook minder incentive voor mensen om te werken. De regering kan de carbon tax gebruiken om werktaxen te verlagen om meer werk te creeren en meer jobs. Dit idee is de *double dividend*, een carbon tax met een lagere werkerstax kan een win-win zijn voor de economie en het milieu.

  Research toont dat het niet voor iedereen een win win is maar geeft wel een lijn van hoe regereingen de carbon tax kunenn gebruiken.

Algemeen is het goed voor regereingen om de slechte dingen te taxeren en niet goederen of good te taxeren (basis good, werk,).

== Taxes vs subsidies <sec:taxes-vs-subsidies>

In dit deel worden de impact en verschillen van taxen en subsidies uitgelegt in context van omgevingspolicy.

Er zijn veel subsidies die bedoeld zijn om emissies te reduceren van zonnepannelen, elektrische autos... Je kunt oppervlakkig kijken dan subsidies en taxen hetzelfde effect hebben maar er zijn belangrijke verschillen die we nu uitleggen:

- / Rebound effect: Als je subsidies geeft voor elektische autos te kopen zijn we wel prive mobiliteit van mensen aan het subsideren. De omgevingsimpact kan niet even sterk verlaggen als verwacht want we taxer en dus disincentivise niet de consumptie activeit van prive mobilen en mobiliteit. Het probleem dat de emissies creert namelijk prive auto mobiliteit wordt niet aangepakt. Deze subsidie kan het zelf incentiveren bijvoorbeeld dat mensen meer gaan reizen.
- / Additionality: Subsidies willen mensen die op de grens zitten van te investeren in zonnepannelen of elektrische autos dat laatste push te geven. We willen niet dat mensen die al gingen investeren erin dat ze nu een subsidie krijgen ook al gingen ze dat al doen
- / Matthew effect: Subsidies worden vaak gebruikt door middel en hoge klassen en minder door lage inkomen klasse. Een subsidie die mensen helpt met zonnepannelen op hun huis te zetten heeft geen impact op lagere inkom families die in een appartement wonen. Ze zijn soms *regressief*.
- / Subsidies zijn duur: Subsidies zijn duur want al het geld moet uit taxen komen.


In conclusie kunnen regereningen dit doen:
+ / Slechte subsidies identificeren: Bedrijfsautos worden gesubsidieerd waardoor bedrijven bijna gratis een auto kunnen geven aan werkende, dit is goed voor de werkende maar dit leidt tot veel meer auto gebruik en emissies en filles, vervuiling en accidenten. Meer besproken in @sec:prijs-van-mobiliteit.

+ / Omgevings taxes opleggen: Carbon taxex bijvoorbeeld.

  #figure(
    image("assets/Carbon-tax-in-percentage-van-CO2%.png", width: 5cm),
    caption: [Carbon-tax-in-percentage-van-CO2%],
    label: <fig:Carbon-tax-in-percentage-van-CO2>,
  )

  Je kunt zien van de grafiek dat sommige delen van de energie gebruik sterk getaxed word, vooral transport maar vele delen van energie die geproduceerd wordt die CO2 produceerd geen tax hebben.

  Met deze grafieken kune je bekijken welke delen niet getaxed zijn en welke delen meer of minder getaxed worden zonder grote impact op sociale kost.


== Links met andere challenges duurzame economie <sec:links-met-andere-challenges-duurzame-economie>


#figure(
  image("assets/Links-met-andere-challenges-duurzame-economie.png", width: 5cm),
  caption: [Links-met-andere-challenges-duurzame-economie],
  label: <fig:Links-met-andere-challenges-duurzame-economie>,
)

#figure(
  table(
    columns: (auto, 1fr),
    align: (left + top, left + top),
    table.header[*Challenge*][*Link*],
    [Climate and Biodiversity], [Fossiele brandstoffen veroorzaken negatieve externalities en duwen het klimaat buiten de veilige zone. Ecosysteemdiensten van biodiversiteit zijn positieve externalities die onvoldoende in prijzen zitten, dus ze worden te weinig geleverd. Internationaal klimaatbeleid is een puur public good, omdat geen land van de voordelen uitgesloten kan worden.],
    [Demography/Migration], [Bevolkingsgroei is één van de vier Kaya-drivers en bemoeilijkt decoupling. Een hoger inkomen per capita gaat meestal samen met lagere vruchtbaarheid en dus lagere groei van de uitstoot.],
    [Buildings/Mobility], [Zonder beleid veroorzaken autobestuurders in de spits negatieve externalities, want elke extra auto vertraagt alle anderen. Slimme tarifering naar plaats en tijd (road pricing) helpt. Bedrijfsauto's zijn een milieuschadelijke subsidie en eerste doelwit van een green tax reform.],
    [Raw materials and circular economy], [Grondstoffenwinning heeft negatieve externalities (water, chemicaliën) die niet in de prijs zitten, dus er is overmatig gebruik. Een statiegeldsysteem voor PET-flessen combineert een taks en een subsidie en geeft een prikkel voor hervulbare flessen.],
    [Energy], [Energie-efficiëntie en hernieuwbare energie zijn volgens Kaya allebei nodig om te decarboniseren. Subsidies voor zon, batterijen en elektrische auto's lijden onder het Matthew effect. Het slaat ook nergens op dat elektriciteit zwaarder belast wordt dan aardgas voor verwarming: de prijzen moeten de volledige maatschappelijke kost weerspiegelen.],
  ),
  caption: [Verbanden met andere challenges],
  kind: table,
)
<tab:links>
