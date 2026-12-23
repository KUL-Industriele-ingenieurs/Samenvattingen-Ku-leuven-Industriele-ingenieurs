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

+ *Added value approach:* GDP is de waarde van alle finale goederen en diensten die een land in een jaar produceert (meest gebruikte methode). Daarvoor tel je per bedrijf de toegevoegde waarde (*value added* = finale waarde $-$ intermediaire kosten) op.

  Bij een bakker is brood het *finale product*, terwijl bloem en graan *intermediate goods and services* zijn. @fig:Added-value-GDP illustreert dit principe.

  #figure(
    image("assets/Added-value-GDP.png", width: 9cm),
    caption: [GDP als toegevoegde waarde: enkel het final good telt],
    label: <fig:Added-value-GDP>,
  )

+ *Income approach:* GDP is de som van alle inkomens die eigenaars van de *factors of production* (arbeid, kapitaal en land) in een jaar verdienen. De waarde die de bakker creëert door brood te verkopen, is het loon voor zijn arbeid. Zo krijgt elke werkende een loon, terwijl capitalists die investeren een return krijgen via interest of dividends.

GDP moet je bekijken als een manier om *productie en economische activiteit* te meten. Het is niet direct een goede schaal om welvaart of welzijn te meten.

Landen worden meestal vergeleken met *GDP per capita*, dit is GDP gedeeld door het aantal inwoners. Dat impliceert dat iedereen hetzelfde krijgt, maar in realiteit is inkomen heel ongelijk verdeeld.

Wat ook ontbreekt is *onbetaald werk.* Huishouden en koken zijn werk zonder formeel contract of loon, en verschijnen dus niet in GDP.

GDP bevat ook niet de kwaliteit van de omgeving. Een olielek kan GDP verhogen, omdat een bedrijf betaald wordt om het op te ruimen, terwijl de kwaliteit van de omgeving wel daalt. Bossen kappen verhoogt ook GDP, maar het vernietigt natuurlijk kapitaal en toekomstige waarde voor andere generaties.

GDP meet alleen de flow van inkomen. Het negeert de afname van natuurlijke waarde en het kapitaal dat dit inkomen mogelijk maakt.

=== GDP en omgevingsdruk <sec:gdp-en-omgevingsdruk>

@fig:GDP-per-capita-en-CO2-Emissies toont het GDP per capita en de per capita CO#sub[2]-emissies in productie van 2018:

#figure(
  image("assets/GDP-per-capita-en-CO2-Emissies.png", width: 11.5cm),
  caption: [GDP per capita en CO#sub[2]-productie-emissies per capita (2018)],
  label: <fig:GDP-per-capita-en-CO2-Emissies>,
)

Er is een positieve relatie tussen GDP en CO#sub[2]-emissies. Rijkere landen hebben meer emissies en armere minder.

De grootste bubbels en dus populatie zijn China en India, maar die hebben lagere emissies per capita dan België en de US.

@fig:Verandering-CO2-per-capita-over-tijd toont hoe deze grafiek verandert over de tijd:

#figure(
  image("assets/Verandering-CO2-per-capita-over-tijd.png", width: 11.5cm),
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

Nu hebben we alleen productieperspectief-emissies bekeken. Dat zijn emissies die binnen de grenzen van het land gecreëerd worden. Dit zijn de emissies waarop de Paris agreements targeten.

In rijke landen gebruiken we ook geïmporteerde producten, waarvan de emissies buiten onze grenzen gebeuren. De *consumptie-emissies* corrigeren hiervoor: ze tellen de binnenlandse emissies plus de emissies in geïmporteerde goederen, min de emissies in geëxporteerde goederen. De werkelijke *koolstofvoetafdruk* (*carbon footprint*) kijkt dus ook naar deze consumptiepatronen (op mondiaal niveau zijn productie- en consumptie-emissies wel gelijk).

@fig:Belgie-consumptie-en-productie-emissies en @fig:China-consumptie-en-productie-emissies vergelijken België en China. In België liggen de consumptie-emissies veel hoger dan de productie-emissies, omdat we goederen en emissies importeren.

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

Veel Chinese emissies komen van producten die geëxporteerd worden en niet in China zelf gebruikt worden. Daardoor liggen de Chinese productie-emissies hoger dan hun consumptie-emissies.

België heeft consumptie-emissies van ongeveer 15 ton/capita en productie-emissies van ongeveer 8 ton/capita (ca. 10–12 ton/capita vóór 2010). Qua productie zit België in de middenmoot, qua consumptie zeer hoog. De consumptiepatronen en -emissies moeten dus in rekening gebracht worden.


=== Drivers van omgevingsimpact <sec:drivers-van-omgevingsimpact>

Eerst wordt IPAT geïntroduceerd:

#concept(title: "IPAT")[
  $ I = P dotproduct A dotproduct T $

  I = Impact, P = Population, A = Affluence, T = Technology

  De IPAT-relatie zegt dat milieu-impact 3 drivers heeft: Populatie, Affluence (welvaart) en Technology. Het product van de 3 drivers geeft de impact.
]

De Kaya-decompositie is een toepassing van IPAT op broeikasgasemissies. De Japanse econoom Kaya bedacht ze in de jaren 1990 en splitst technologie op in twee drivers.

==== Kaya decompositie <sec:kaya-decompositie>

De Kaya-decompositie drukt CO#sub[2]-emissies uit als $C = P dot G/P dot E/G dot C/E$. De vier factoren of drivers zijn:
- Populatie ($P$): meer mensen en goederen leiden tot meer emissies.
- GDP per capita ($G/P$, Affluence): meer welvaart en consumptie leiden tot meer emissies.
- Energy intensity ($E/G$): benodigde energie per eenheid GDP.
- Carbon intensity ($C/E$): CO#sub[2]-emissies per eenheid energie.

Energy intensity ($E/G$) daalt meestal door efficiëntere technologie en een shift naar een service-economie. Carbon intensity ($C/E$) stijgt bij fossiele brandstoffen, maar daalt als we *decarboniseren* via zonne- en windenergie. Door technologische vooruitgang kunnen beide drivers de emissies doen dalen.

@fig:Kaya-decompositie toont de CO#sub[2]-emissies in de wereld met referentiejaar 1970:

#wrap-figure(
  image("assets/Kaya-decompositie.png", width: 9cm),
  caption: [Kaya-decompositie van de wereldwijde CO#sub[2]-emissies (verandering tegenover 1970, 1970 = 0%)],
  label: <fig:Kaya-decompositie>,
)[
  Dus we zien een groei van de CO#sub[2]-emissies van ruim 200% in vergelijking met 1970, met een recente dip tijdens de Coronacrisis. De grafiek toont ook een groei in populatie (meer dan verdubbeld) en GDP per capita. Beide vergroten emissies. De dip van 2008 zie je niet in het wereldwijde GDP, want dat heeft enkel tienjaarlijkse data. In de Belgische grafiek zie je hem wel.

  Energy intensiteit is ongeveer 50% gedaald sinds 1970 door een grote shift naar energie-efficiëntie in productie. Carbon intensiteit daalt ook langzaam, maar minder snel dan verwacht ondanks grote investeringen in zonne- en windenergie. De reden is dat veel landen nog fossiele brandstoffen gebruiken, met name steenkool voor elektriciteit.

  Alles tesamen zijn er twee groeiende drivers en twee dalende. Het net effect is nog steeds dat emissies stijgen.

  Persoonlijke note: Na het maken van de MOOC versnelde de decarbonisatie, doordat steenkool en gas minder economisch werden tegenover zonne- en windenergie. Klimaatspreker Simon Clark bespreekt deze trend (https://www.youtube.com/watch?v=F1MGJUaxQPk).
]

@fig:Kaya-decompositie-Belgie toont de Kaya-decompositie voor België:

#wrap-figure(
  image("assets/Kaya-decompositie-Belgie.png", width: 9cm),
  caption: [Kaya-decompositie van CO#sub[2]-emissies in België],
  label: <fig:Kaya-decompositie-Belgie>,
)[
  Het is duidelijk dat België een dalende carbon intensiteit en energie-intensiteit heeft met nog een groeiend GDP en licht groeiende populatie. België heeft dalende emissies sinds 1990 door betere energie-efficiëntie en decarbonisatie, al daalt de curve in de grafiek pas na ongeveer 2004. De economie groeit nog en het is dus duidelijk dat er een *absolute decoupling* is tussen GDP per capita en CO#sub[2]-emissies in België.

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

Landen zoals België tonen echter *absolute decoupling* (@fig:Decoupling-Belgie en @sec:decoupling). Dat staat tegenover de mondiale trend in @fig:GDP-per-capita-en-emissies. Wereldwijd is er vandaag zelfs nog geen relatieve decoupling. Absolute decoupling is echter nodig voor de doelen van Parijs (onder 2 °C en liefst 1,5 °C).

- / Relatieve decoupling: Groeiend GDP per capita, met tragere groei van emissies.
- / Absolute decoupling: Groeiend GDP per capita met dalende emissies.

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

De Brundtland-definitie (@sec:brundtland) gaat als volgt: "Sustainable development is development that meets the needs of the present without compromising the ability of future generations to meet their own needs."

Om dit operationeel te maken onderscheiden we weak en strong sustainability, op basis van 4 soorten kapitaal:

- / Physical capital: Fysieke infrastructuur, zoals wegen, bruggen, havens, kanalen en datanetwerken.
- / Human capital: Arbeid, dus het aantal werkkrachten en hun skill level samen.
- / Natural capital: Niet-hernieuwbare grondstoffen (fossiele brandstoffen, ijzererts), hernieuwbare grondstoffen (visserij, bossen) en het vervuilingsniveau.
- / Social capital (institutional capital): Instituties die de maatschappij laten werken, zoals rechtssysteem, politie en rechters.

*Weak sustainability:* De som van natuurlijk, menselijk, fysiek en sociaal kapitaal daalt niet over de tijd. Hierbij mag één kapitaal afnemen als een ander type kapitaal voldoende groeit (substitutie).

*Strong sustainability:* Elk van de vier capital stocks mag niet dalen in de tijd. Substitutie tussen kapitaalvormen is dus niet toegestaan.

#wrap-figure(
  image("assets/Net-savings-weak-sustainbilty-voorbeeld.png", width: 8cm),
  caption: [Adjusted Net Savings als voorbeeld van weak sustainability],
  label: <fig:Net-savings-weak-sustainbilty-voorbeeld>,
)[
  Een voorbeeld van weak sustainability zijn de Adjusted Net Savings van de World Bank (@fig:Net-savings-weak-sustainbilty-voorbeeld). Die indicator volgt per land hoe de kapitaalstocks veranderen vertrekkend van de bruto besparingen (gross savings), analoog aan GDP. Ze tellen de jaarlijkse verandering op van physical capital (investering min afschrijving), human capital (onderwijsuitgaven) en natural capital (grondstoffen min vervuilings- en klimaatschade). Social capital wordt niet meegeteld. Is de som positief, dan zit het land op een duurzaam pad. Een daling in één stock kan dan gecompenseerd worden door een stijging in een andere.
]

#wrap-figure(
  image("assets/Donet-model.png", width: 8cm),
  caption: [Donut-model van Kate Raworth],
  label: <fig:Donet-model>,
)[
  Een sterker duurzaam voorbeeld is de donut economy van Kate Raworth (@fig:Donet-model). Een economie mag niet voorbij het ecologisch plafond groeien (overshoot bij planetaire grenzen) en niet onder het sociaal fundament zakken (shortfall). Dit legt harde grenzen op waartussen de samenleving moet blijven, zodat het ene kapitaal het andere niet zomaar mag compenseren.
]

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

  - / Non rivalry: De consumptie door één persoon vermindert de beschikbaarheid niet voor een ander, zoals bij zonlicht.
  - / Non excludability: Je kunt niemand verhinderen het goed te consumeren, zoals zonlicht op een open veld.

  Internationaal kun je klimaatonderhandelingen en de vermindering van broeikasgassen als een public good zien.
]


==== Is reductie van broeikasgassen een public good? <sec:is-reductie-van-broeikasgassen-een-public-good>

- / Non rivalry: Een beter klimaat voor één land verhindert niet dat andere landen ook profiteren.
- / Non excludability: Landen die niet meedoen aan emissiereductie profiteren toch van een beter klimaat.

Het is dus een public good. Door die non-excludability kunnen sommige landen free riden, omdat ze mee profiteren van emissiereductie zonder zelf iets te doen.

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

Voor de USA (en voor China) is free riden dus de *dominante strategie*: altijd de beste keuze, wat de ander ook doet. Als alle landen dat doen volgt er een runaway klimaatverandering, wat internationale onderhandelingen moeilijk maakt. Op nationaal niveau grijpen overheden bij publieke goederen (zoals defensie, onderwijs, rechtssysteem) in via verplichte belastingen. Internationaal bestaat er geen wereldregering die dit kan opleggen en moet samenwerking komen van vrijwillige akkoorden (zoals het Akkoord van Parijs). Het is dus heel moeilijk om free riding internationaal tegen te gaan.


=== Elinor Ostrom <sec:elinor-ostrom>

Elinor Ostrom (1933 – 2012) won in 2009 als eerste vrouw de Nobelprijs voor Economie. Ze deed empirisch veldwerk naar het beheer van lokale *commons*, zoals visbestanden, bossen, irrigatiewater en graasland. Tegenover markt en overheid toonde ze een derde optie aan. Gebruikers kunnen zelf beslissings- en handhavingsregels opzetten, en overtreders of buitenstaanders desnoods met dwang uitsluiten, zonder overheidsingrijpen.

Haar werk nuanceert het klassieke beeld van de *tragedy of the commons* van Garrett Hardin (1968, _Science_). Dat beeld stelt dat non-excludability zonder overheid altijd tot overexploitatie leidt. Bij *global commons* zoals de atmosfeer of tonijn in internationale wateren verhinderen hoge coördinatie- en transactiekosten zulke lokale mechanismen. Daar dreigt de tragedy of the commons dus nog steeds.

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

#wrap-figure(
  image("assets/MAC-curve-ander-bedrijf.png", width: 8cm),
  caption: [MAC-curve van een tweede bedrijf (steilere curve)],
  label: <fig:MAC-curve-ander-bedrijf>,
)[
  Om kostenefficiëntie uit te leggen bekijken we een tweede bedrijf (@fig:MAC-curve-ander-bedrijf). De groene curve is veel steiler, dus dit bedrijf betaalt meer voor dezelfde reductie.

  We vragen 11 ton reductie per bedrijf (samen 22 ton, @fig:MAC-curves-twee-bedrijven). Beide bedrijven doen hun eerste 4 projecten, maar bedrijf 1 betaalt 42 euro en bedrijf 2 betaalt 80 euro (samen 122 euro):
]

#figure(
  image("assets/MAC-curves-twee-bedrijven.png", width: 12cm),
  caption: [Gelijke reductie per bedrijf (11 ton elk, totale kost 122 euro)],
  label: <fig:MAC-curves-twee-bedrijven>,
)

Dit is wel niet de meest kostenefficiënte manier om te reduceren. De *marginale* reductiekost verschilt per bedrijf (8 euro/ton bij bedrijf 1 tegenover 16 euro/ton bij bedrijf 2). Het is beter om aan bedrijf 1 meer te vragen en aan bedrijf 2 minder.

Je zet de grens op 10 euro/ton (@fig:Kost-efficientie): bedrijf 1 reduceert 13 ton en bedrijf 2 reduceert 9 ton. Dat geeft dezelfde 22 ton reductie voor 110 euro, ongeveer 10% goedkoper dan 122 euro.

#figure(
  image("assets/Kost-efficientie.png", width: 12cm),
  caption: [Kostenefficiënte verdeling bij gelijke marginale reductiekost (110 euro)],
  label: <fig:Kost-efficientie>,
)

Kostenefficiëntie vraagt dus meer reductie van goedkopere maatregelen en minder van duurdere maatregelen, zodat de marginale kost van reductie gelijk is voor alle bedrijven.

=== Price based instruments vs legal standards <sec:price-based-instruments-vs-legal-standards>

Overheden gebruiken *price based instruments* (zoals een emissietaks) of *legal standards* (wettelijke emissienormen). We vergelijken ze op twee criteria:

- *Static cost efficiency*: de totale maatschappelijke kost voor een gegeven reductie is minimaal.
- *Dynamic efficiency*: er blijft een prikkel om te verbeteren en nieuwe technologie te ontwikkelen.

Terug naar de MAC curve: 15 ton is het business-as-usual-scenario en het bedrijf heeft zes projecten om emissies te reduceren, zie @fig:Kost-zonder-projecten. Stel nu dat dit bedrijf een taks krijgt van 10 euro per ton emissies. Als het geen projecten doet, heeft het een kost van $15 times 10 = 150$ euro.

#figure(
  image("assets/Kost-zonder-projecten.png", width: 9cm),
  caption: [Totale takskost zonder reductieprojecten (150 euro)],
  label: <fig:Kost-zonder-projecten>,
)

Nu loont het om projecten uit te voeren op of onder de rode lijn ($<= 10$ euro/ton), want ze kosten minder dan de taks. Project 6 is duurder dan de taks en dus niet logisch.

Als ze projecten 1-5 implementeren, betalen ze enkel nog taks op de resterende 2 ton, dus 20 euro (@fig:Resterende-tax).

#wrap-figure(
  image("assets/Resterende-tax.png", width: 8.5cm),
  caption: [Resterende taks na uitvoering van projecten 1–5 (20 euro)],
  label: <fig:Resterende-tax>,
)[
  Bedrijven met een taks voeren alle reductieprojecten uit die goedkoper zijn dan de taks. Zo wordt de marginale reductiekost automatisch gelijk voor alle bedrijven (*static cost efficiency*). Price based instruments werken dus op bedrijfsniveau. Bij een emissiestandaard kent de overheid de bedrijfskosten niet en moet ze een gemiddelde sectornorm opleggen.

  Met een emissiestandaard reduceert een bedrijf alleen tot de norm. Daarna ontbreekt de prikkel om verder te reduceren of nieuwe technologie te ontwikkelen. Met een price based instrument blijft die prikkel wel bestaan (*dynamic efficiency*), omdat het bedrijf elk jaar opnieuw de resterende taks betaalt.
]

=== Green tax reform <sec:green-tax-reform>

Als er een taks wordt opgelegd op emissies vloeit er geld naar regeringen, die vaak kampen met krappe budgetten of grote begrotingstekorten. Dit geld kan geïnvesteerd worden in onder meer:

+ / Klimaatmitigatie-policies: Subsidies aan huizen of bedrijven om zonnepanelen te plaatsen, windenergie te zetten of in nieuwe technologie te investeren. Dit zijn populaire subsidies want mensen krijgen iets terug van die taks en ze zijn aantrekkelijk voor politici die budget willen besteden.
+ / Investering in social policy: Meestal is een carbon tax regressief en maakt ze inkomensongelijkheid erger. Fossiele brandstoffen wegen procentueel zwaarder in het budget van armere huishoudens dan van rijkere. Een deel van de taks kan die regressiviteit verhelpen via betere sociale uitkeringen of investeringen om de woningen van armere gezinnen energiezuiniger te maken.
+ / Labour market policies: In veel Europese landen zijn de belastingen op arbeid hoog. Dat maakt het duurder voor bedrijven om aan te werven en verlaagt de prikkel om te werken. De regering kan de carbon tax gebruiken om arbeidsbelastingen te verlagen en meer jobs te creëren. Dit idee is de *double dividend*: het eerste dividend is minder uitstoot (beter voor het milieu), het tweede is meer werkgelegenheid door lagere arbeidsbelastingen.

  Research toont dat het niet in elke situatie een win-win is, maar het geeft wel een richting hoe regeringen de carbon tax kunnen inzetten.

Algemeen is het goed voor regeringen om de schadelijke zaken ("bads", zoals uitstoot) te belasten en niet de nuttige zaken ("goods", zoals arbeid).

== Taxes vs subsidies <sec:taxes-vs-subsidies>

Er zijn veel subsidies bedoeld om emissies te reduceren via zonnepanelen of elektrische auto's. Oppervlakkig lijken subsidies en taksen hetzelfde effect te hebben, maar er zijn belangrijke verschillen:

*Rebound effect:* Subsidies voor elektrische auto's subsidiëren nog altijd privémobiliteit. De milieu-impact daalt minder dan verwacht omdat autorijden goedkoper wordt en niet wordt ontmoedigd (meer kilometers). Bovendien gaat het uitgespaarde geld door het inkomenseffect naar andere consumptie zoals reizen.

*Additionality:* Subsidies moeten mensen over de streep trekken die anders niet zouden investeren. Ze falen op additionality als ook mensen die toch al gingen investeren de subsidie krijgen (geen extra reductie).

*Matthew effect:* Subsidies worden vaker gebruikt door midden- en hoge inkomensklassen dan door lage inkomensklassen. Een subsidie voor zonnepanelen helpt bijvoorbeeld geen lagere inkomensgezinnen in een huurappartement. Subsidies zijn dus vaak *regressief*.

*Subsidies zijn duur:* Al het geld voor subsidies moet uit belastingen komen, meestal op arbeid.

Regeringen kunnen dus dit doen:
+ / Slechte subsidies identificeren: Bedrijfsauto's worden gesubsidieerd waardoor bedrijven bijna gratis een auto aan werkenden kunnen geven. Dit is financieel aantrekkelijk voor de werkende, maar leidt tot meer autogebruik, emissies, files, vervuiling en ongevallen. Meer besproken in @sec:prijs-van-mobiliteit.

+ / Milieutaksen opleggen: Carbon taxes bijvoorbeeld.

  #figure(
    image("assets/Carbon-tax-in-percentage-van-CO2%.png", width: 10.5cm),
    caption: [Effective carbon rate (EUR/ton CO#sub[2]) tegenover % van de emissies uit energiegebruik, België 2018],
    label: <fig:Carbon-tax-in-percentage-van-CO2>,
  )

  @fig:Carbon-tax-in-percentage-van-CO2 toont dat ongeveer 25% van die emissies niets betaalt, terwijl transport €200 tot €300 per ton betaalt.

  Met deze grafieken kun je bekijken welke delen niet belast zijn en welke delen meer of minder belast kunnen worden zonder grote sociale kost.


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
