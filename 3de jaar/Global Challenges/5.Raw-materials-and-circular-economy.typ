#import "../../school-template.typ": *

// Impact-categoriefiguur: x0 = verschuiving naar rechts, met-inputs = inputs/outputs en linkse as erbij.
#let impact-schema(met-inputs: false) = {
  let cats = ("Human toxicity", "Ionising radiation", "Particulate matter", "Ozone layer depletion", "Climate Change", "Acidification", "Eutrophication", "Ecotoxicity", "Smog formation", "Land use", "Resource depletion")
  let x0 = if met-inputs { 3.0 } else { 0.0 }
  let y0 = if met-inputs { 0 } else { -2.4 }
  let cx(i) = x0 + 0.3 + i * 0.8
  fig-canvas({
    import cetz.draw: *
    fig-kader((0, if met-inputs { -2.4 } else { 0.5 }), (x0 + 9.3, 6.4))
    fig-blok((x0 + 0.3, 5.3), (x0 + 9.0, 5.95), [Impact], "imp", kleur: schoolBlue, vul: schoolBlue.lighten(75%))
    for (a, b, naam, kl) in ((0, 3, [Human Health], schoolBlue), (4, 7, [Biodiversity], schoolTeal), (8, 10, [Resource \ depletion], schoolOrange)) {
      fig-blok((cx(a), 4.2), (cx(b) + 0.7, 4.95), naam, "e" + str(a), kleur: kl, vul: kl.lighten(88%))
    }
    for (i, c) in cats.enumerate() {
      let kl = if i < 4 { schoolBlue } else if i < 8 { schoolTeal } else { schoolOrange }
      rect((cx(i), 1.0), (cx(i) + 0.7, 3.9), radius: 0.15, fill: white, stroke: 0.6pt + kl)
      content((cx(i) + 0.35, 2.45), text(size: 7pt)[#c], angle: -90deg)
    }
    if met-inputs {
      // linkse as
      content((1.4, 5.0), align(center)[*Endpoint* \ *indicators*])
      content((1.4, 2.45), align(center)[*Impact* \ *categories*])
      content((1.4, -1.1), align(center)[*Inputs and* \ *outputs*])
      line((1.4, 3.6), (1.4, 4.3), mark: fig-pijl-enkel, stroke: fig-lijn)
      line((1.4, 0.2), (1.4, 1.3), mark: fig-pijl-enkel, stroke: fig-lijn)
      // inputs
      rect((x0 + 0.3, -2.1), (x0 + 9.0, -1.55), radius: 0.2, fill: white, stroke: 0.7pt + slate)
      content((x0 + 4.65, -1.825), text(size: 7.5pt, fill: slate)[Systems, products and processes])
      let stof(x, t) = {
        line((x, -1.55), (x, -0.9), mark: fig-pijl-enkel, stroke: fig-lijn)
        content((x, -0.6), t)
      }
      stof(x0 + 0.9, [CO#sub[2]])
      stof(x0 + 2.2, [CH#sub[4]])
      stof(x0 + 3.5, [N#sub[2]O])
      stof(x0 + 5.8, [PO#sub[4]])
      content((x0 + 4.65, -0.6), [...])
      let naar = (cx(4) + 0.35, 0.95)
      line((x0 + 0.9, -0.3), (cx(4) + 0.1, 0.95), mark: fig-pijl-enkel, stroke: fig-lijn)
      line((x0 + 2.2, -0.3), (cx(4) + 0.35, 0.95), mark: fig-pijl-enkel, stroke: fig-lijn)
      line((x0 + 3.5, -0.3), (cx(4) + 0.6, 0.95), mark: fig-pijl-enkel, stroke: fig-lijn)
      line((x0 + 5.8, -0.3), (cx(6) + 0.35, 0.95), mark: fig-pijl-enkel, stroke: fig-lijn)
      content((x0 + 2.2 + 0.5 * 1.3 - 0.0, 0.33), text(size: 7pt, fill: slate)[*23×*], frame: "rect", fill: white, stroke: none, padding: 1.5pt)
      content((x0 + 3.5 + 0.5 * 0.6, 0.33), text(size: 7pt, fill: slate)[*297×*], frame: "rect", fill: white, stroke: none, padding: 1.5pt)
    }
  })
}

= Raw materials and circular economy <ch:raw-materials-and-circular-economy>

== Introductie <sec:intro-raw-materials-and-circular-economy>

De wereldwijde vraag naar *raw materials* is al meer dan 100 miljard ton per jaar en verdubbelt volgens de voorspellingen tegen 2060.

In deze module bespreken we dit:
- *Grondstoffen*: de vraag naar materialen en mogelijke tekorten
- *Afval*: productie en verwerking
- *Impact*: de levenscyclus van materialen en LCA
- *Circulaire economie*: decoupling en waarom recycleren niet genoeg is

=== Grondstoffen (raw materials) <sec:raw-materials>

Onze prosperity steunt op een bijna onbeperkte toegang tot grondstoffen. Een *raw material* is elke stof of natuurlijke bron die we verwerken tot een product. Ze komen uit drie bronnen:

- *Lithosphere* (aardkorst)
  - olie en gas, ijzererts, bauxiet (aluminium), zand, marmer, lithium brines
  - metalen zitten meestal in een erts (ore), niet zuiver in de grond
  - concentratie verschilt sterk: < 5 g goud per ton erts, 25-65 % ijzer in ijzererts
  - ertsen liggen vaak in enkele grondstofrijke regio's
- *Biosphere* (natuur): biomassa
  - planten: hout, vlas, katoen en polylactic acid (biobased polymeer uit maïs)
  - dieren: leer en wol
- *Technosphere* (economie)
  - gerecycled afval (*secundaire grondstoffen*)
  - recyclagegraad verschilt sterk: lood ongeveer 70 %, lithium < 1 %
  - 88 tot 94 % van materialen in nieuwe producten is nog primair

Grondstoffen zijn *hernieuwbaar* of *niet-hernieuwbaar*, en *eindig* of *oneindig*:

#block(breakable: false)[
#table(
  columns: 3,
  align: (left, left, left),
  table.header([], [*Oneindig*], [*Eindig*]),
  [*Hernieuwbaar*], [lucht, wind, zeewater], [biomassa, drinkwater, vruchtbare grond],
  [*Niet-hernieuwbaar*], [sommige metalen en mineralen, zoals bauxiet en ijzererts (overvloedig beschikbaar)], [andere metalen (tin, lood, indium) en fossiele brandstoffen],
)
]

Onze economie neemt grondstoffen op, verwerkt ze tot producten die een beperkte tijd een functie vervullen en gooit ze daarna weg als waste. Dat lijkt op het metabolisme van het menselijk lichaam, dat voedsel opneemt voor energie en groei en afval uitstoot. Deze dynamiek op het niveau van de economie heet het *industrial metabolism* (@fig:The-industrial-metabolism).

#figure(
  image("assets/The-industrial-metabolism.png", width: 11cm),
  caption: [Industrial metabolism: materialen en energie uit lithosphere en biosphere gaan de technosphere in, waste gaat eruit],
  label: <fig:The-industrial-metabolism>,
)

==== Case: elektrische auto <sec:case-electric-car-intro>

De energietransitie is een van de grote inspanningen tegen klimaatverandering, en elektrische mobiliteit is er een belangrijk onderdeel van. In 2022 was minstens 14 % van de nieuw verkochte auto's elektrisch, tegenover 9 % in 2021 en 5 % in 2020 (@fig:Elektrische-auto-verkoop). De verkoop steeg van ongeveer 2 miljoen in 2018 tot een geschatte 14 miljoen in 2023, waarvan 8 miljoen in China.

#figure(
  image("assets/Elektrische-auto-verkoop.png", width: 11cm),
  caption: [Verkoop van elektrische auto's, 2010-2023 (2023 geschat)],
  label: <fig:Elektrische-auto-verkoop>,
)

Een elektrische auto vervangt de verbrandingsmotor met katalysator (Pt, Pd en Rh) door een elektromotor. Die heeft veel koper en meestal een NdFeB-magneet (neodymium magnet), en draait op een Li-ion batterij. Dat roept vragen op over de lithiumvoorraad, de milieu-impact en de recyclage.

== Material demand <sec:material-demand>

=== Trends in material demand <sec:trends-in-material-demand>

De wereldwijde material demand is de voorbije 50 jaar meer dan verdrievoudigd. De wereldbevolking is maar verdubbeld, maar het wereldwijde GDP (gross domestic product) is verviervoudigd. De groei van de laatste 20 jaar ging veel sneller dan die van de dertig jaar daarvoor (@fig:Groei-Laaste-50-jaar).

#figure(
  image("assets/Groei-Laaste-50-jaar.png", width: 8cm),
  caption: [Domestic extraction wereldwijd (miljoen ton), 1970-2018],
  label: <fig:Groei-Laaste-50-jaar>,
)

Niet elk materiaal groeit even snel. De vraag stijgt het snelst bij *technologische metalen* (bv. indium voor elektronica), trager bij *moderne metalen* (bv. aluminium) en het traagst bij *basismetalen* (bv. zink), die al lang op grote schaal gebruikt worden.

De material demand hangt af van drie factoren.

+ *Population*: het aantal mensen
+ *Affluence*: gemiddeld welvaartsniveau per persoon, meestal GDP in dollar per capita
+ *Technology*: materiaalintensiteit economie: kg materiaal per dollar GDP

Om de groei in het verleden te begrijpen en die van de toekomst te voorspellen, tellen we de groeivoeten van de drie factoren op. Dat mag omdat de factoren vermenigvuldigd worden, en bij kleine percentages is de totale groei dan ongeveer hun som.

==== Population <sec:population>

De wereldbevolking blijft groeien tijdens deze hele eeuw, maar de jaarlijkse groeivoet piekte rond 1970 op 2,1 % en daalt sindsdien (@fig:Populatie-groei-rate). Daarom had de bevolkingsgroei een grotere rol in de laatste dertig jaar van de 20e eeuw (gemiddeld 1,7 % per jaar) dan in de eerste twintig jaar van de 21e eeuw (gemiddeld 1,2 %). Volgens de recentste voorspellingen zakt de groeivoet de komende decennia onder 1 % en tegen het einde van de eeuw naar 0,1 %. Bevolkingsgroei zal dus minder meetellen in de material demand.

#figure(
  image("assets/Populatie-groei-rate.png", width: 9cm),
  caption: [Groeivoet van de wereldbevolking, 1950-2021],
  label: <fig:Populatie-groei-rate>,
)

==== Affluence <sec:affluence>

De groeivoet van het GDP per persoon, gecorrigeerd voor inflatie en kosten van levensonderhoud, is over de tijd vrij constant gebleven (@fig:GDP-per-capita-groei). Daarom kunnen we die getallen naar de nabije toekomst extrapoleren.

#figure(
  image("assets/GDP-per-capita-groei.png", width: 14cm),
  caption: [Jaarlijkse groei van het totale GDP (%)],
  label: <fig:GDP-per-capita-groei>,
)

==== Technology <sec:technology>

De technology-factor is het moeilijkst te voorspellen. We vergelijken daarvoor het GDP per persoon met de material footprint per persoon (zie @sec:decoupling) voor verschillende landen (@fig:capita). Elke cirkel is een land en de grootte van de cirkel is de bevolking. Landen met een hoger GDP hebben ook een hogere material footprint, maar het verband is niet lineair. Hoe hoger het GDP, hoe kleiner de extra material footprint. Landen volgen door de jaren heen ook ongeveer dezelfde curve (@fig:GDP-footprint-1990).

#grid(
  columns: 2,
  gutter: 1em,
  [#figure(
    image("assets/GDP-footprint-1990.png", width: 100%),
    caption: [GDP en material footprint per capita in 1990],
    label: <fig:GDP-footprint-1990>,
  )],
  [#figure(
    image("assets/capita.png", width: 100%),
    caption: [Dezelfde grafiek in 2017],
    label: <fig:capita>,
  )],
)

Vandaag is het wereldgemiddelde GDP ongeveer 10 000 dollar per persoon en de gemiddelde material demand ongeveer 12 ton per persoon per jaar. Voor elke dollar wereld-GDP is dus 1,2 kg materiaal nodig. In geïndustrialiseerde landen is de material footprint 2 tot 3 keer hoger dan het wereldgemiddelde, maar het GDP is 4 tot 8 keer hoger. Daardoor groeit onze absolute material footprint wel, maar daalt de material footprint per dollar GDP (relative decoupling, zie @sec:decoupling).

Landen die nog industrialiseren doen iets anders. In China groeide de material demand de voorbije 30 jaar zelfs sneller dan het GDP. De overgang van een landelijke naar een geïndustrialiseerde samenleving is erg materiaalintensief, omdat je veel staal en cement nodig hebt voor wegen en gebouwen (@fig:Shanhai-vroeger-vs-nu). Eens je een land als België bent, met overal snelwegen, heb je nog materiaal voor onderhoud nodig, maar veel minder dan voor het bouwen van nieuwe infrastructuur. Verdere GDP-groei wordt dan minder materiaalintensief, om twee redenen:
- *Dienstensector*: neemt groter deel van de groei in (software, hotel, restaurant, theater)
- *Nieuwe technologie*: vraagt minder materiaal, bv. miniaturisatie of 3D-printen (materiaal alleen waar nodig)

#figure(
  image("assets/Shanhai-vroeger-vs-nu.png", width: 12cm),
  caption: [Shanghai in 1987 en vandaag],
  label: <fig:Shanhai-vroeger-vs-nu>,
)

=== Alles tezamen en de toekomst <sec:alles-tesamen>

Met de drie factoren verklaren we de groeisnelheden van de laatste 50 jaar (@fig:Factoren-over-de-tijd).

#block(breakable: false)[
#table(
  columns: 5,
  align: (left, center, center, center, center),
  table.header([*Periode*], [*Population*], [*Affluence*], [*Technology*], [*Totale groei*]),
  [1970-2000], [1,7 %], [1,5 %], [-0,9 %], [2,3 % per jaar],
  [2000-2016], [1,2 %], [1,5 %], [+0,5 %], [3,2 % per jaar],
)
]

In *1970-2000* daalde de material demand per dollar licht, doordat geïndustrialiseerde landen meer op diensten overstapten (*servitization*). Die landen leverden het grootste deel van het wereld-GDP.

In *2000-2016* doorliepen upper-middle income landen (zoals China, Brazilië en Zuid-Afrika) de materiaalintensieve fase van industrialisatie en kregen een groter aandeel van het wereld-GDP. Daardoor steeg de material intensity per dollar en versnelde de groei.

#figure(
  image("assets/Factoren-over-de-tijd.png", width: 9cm),
  caption: [Jaarlijkse groeivoet van de materiaalextractie, verdeeld over population, affluence en technology],
  label: <fig:Factoren-over-de-tijd>,
)

Voor de toekomst geldt per factor:
- *Population*: bevolkingsgroei wordt minder belangrijk
- *Affluence*: blijft groeien voor gelijke kansen wereldwijd
- *Technology*: hangt af van het ontwikkelingsstadium van elk land

China, lange tijd de grootste afnemer van materialen, gaat naar verwachting een minder materiaalintensieve fase in. India en veel Afrikaanse landen krijgen naar verwachting nog een vergelijkbaar materiaalintensieve ontwikkeling.

Op basis hiervan verwacht de OECD een verdubbeling van de wereldwijde material demand tegen 2060, dus verdere groei maar niet steeds sneller.

Die verdubbeling is een gemiddelde, want de groei verschilt per materiaal. Materialen voor de energietransitie groeien veel sneller: de vraag naar lithium is in 2050 naar verwachting 20 keer hoger dan vandaag, en ook zeldzame aardmetalen voor magneten in elektrische voertuigen en windmolens groeien sterk.

=== Case electric car <sec:case-electric-car-demand>

Elektrische mobiliteit verhoogt ook de vraag naar nikkel en koper. Het International Energy Agency (IEA) voorspelt die vraag in twee scenario's:

- *Stated Policies Scenario (STEPS)*: huidige en aangekondigde beleid
- *Sustainable Development Scenario (SDS)*
  - haalt klimaatdoelen van Parijs volledig, universele energietoegang en minder luchtvervuiling
  - netto-nuluitstoot: 2050 geavanceerde economieën, rond 2060 China, uiterlijk 2070 rest

De vraag naar lithium groeit van 2020 tot 2050 met 8,2 % per jaar in STEPS en met 10,9 % in SDS (@fig:Lithium-vraag-STEPS-SDS). @fig:Nikkel-vraag-STEPS-SDS toont hetzelfde voor nikkel.

#figure(
  image("assets/Lithium-vraag-STEPS-SDS.png", width: 10cm),
  caption: [Wereldwijde totale vraag naar lithium per scenario (STEPS en SDS), in kiloton],
  label: <fig:Lithium-vraag-STEPS-SDS>,
)

#figure(
  image("assets/Nikkel-vraag-STEPS-SDS.png", width: 11cm),
  caption: [Wereldwijde totale vraag naar nikkel per scenario (STEPS en SDS), in kiloton],
  label: <fig:Nikkel-vraag-STEPS-SDS>,
)

== Materiaaltekorten <sec:material-scarcity>

Grondstoffen zijn niet overal even schaars. Op het niveau van chemische elementen is de aardkorst niet gelijk samengesteld (@fig:Zeldzaamheid-van-verschillende-materialen). Silicium is overvloedig en vormt ongeveer een derde van de aardkorst, aluminium 8 %. Andere elementen zijn erg zeldzaam, zoals goud. Gelukkig zijn zeldzame metalen geconcentreerd in ertsen, waardoor het economisch interessant is ze daaruit te winnen. Ertsen zijn dus de reservoirs voor raw materials in de lithosphere.

#figure(
  image("assets/Zeldzaamheid-van-verschillende-materialen.png", width: 9cm),
  caption: [Abundance van de elementen in de aardkorst (atomen per miljoen Si-atomen) in functie van het atoomnummer],
  label: <fig:Zeldzaamheid-van-verschillende-materialen>,
)

De bewering dat grondstoffen opraken steunt meestal op de grootte van de bekende reservoirs.

#concept(title: "Absolute scarcity")[
  De hoeveelheid raw material in de gekende reservoirs kan de demand voor dat materiaal nog maar een of twee decennia dekken.
]

In absolute termen is het erg moeilijk te voorspellen wanneer een grondstof opraakt. Er worden nog dagelijks nieuwe ore deposits gezocht en gevonden, en betere technologie laat toe ertsen met een lagere concentratie te benutten. Toch zijn er drie serieuze problemen met de aanvoer.

*Kwaliteit en toegankelijkheid.* De rijkste en best bereikbare raw materials raken op en de kwaliteit (de concentratie van het nuttige element) daalt. Bij koper daalde het gehalte van 3 % in het begin van de vorige eeuw naar 0,3 % vandaag (@fig:All-ore-and-concentration-ore), dus tien keer meer erts voor dezelfde hoeveelheid koper. Nieuwe deposits liggen bovendien vaak diep onder de grond of in ecologisch gevoelige gebieden zoals het Amazonewoud of de oceaanbodem. Mijnen is daar complexer en duurder, en milieuwetgeving en de publieke opinie spelen ook mee.

*Economische en geopolitieke scarcity.* Sommige ertsen liggen in maar enkele landen (@fig:Waar-raw-materialen-vindbaar-zijn).
- *Lithium*: Bolivia, Chili en Argentinië
- *Kobalt en tantalum*: Centraal- en Zuid-Afrika
- *Zeldzame aardmetalen*: vooral China

Die regio's zijn niet noodzakelijk politiek stabiel, en regionale conflicten kunnen de wereldprijs sterk beïnvloeden. In 2010 gebruikte China een embargo op de export van zeldzame aardmetalen als economisch drukmiddel in het conflict met Japan over de Senkaku-eilanden. De prijs van neodymium, essentieel in windturbines en elektromotoren, steeg tienvoudig in enkele maanden. Daarna stabiliseerde de prijs weer, maar de onzekerheid blijft. Zulke materialen noemen we economically or geopolitically scarce.

#figure(
  image("assets/Waar-raw-materialen-vindbaar-zijn.png", width: 12cm),
  caption: [Waar lithium, kobalt, tantalum en zeldzame aardmetalen vooral gewonnen worden],
  label: <fig:Waar-raw-materialen-vindbaar-zijn>,
)

*Structural scarcity.* Sommige elementen voor high-tech kun je niet apart mijnen, omdat ze alleen in kleine hoeveelheden meekomen in het erts van een ander metaal, de *carrier metal*. Hun aanvoer volgt daardoor de vraag naar dat andere metaal, niet de vraag naar henzelf.

*Indium*, gebruikt in schermen, komt vooral uit zinkerts, dat ongeveer 3000× meer zink dan indium bevat. Stijgt de vraag naar indium, dan gaat een mijn toch niet meer delven, omdat al dat extra zink de zinkprijs zou doen kelderen. *Germanium* (lenzen, optische vezels, chips, zonnepanelen) is op dezelfde manier een bijproduct van vooral zinkerts en zit ook in de vliegas van kolencentrales. *Gallium* (chips, zonnecellen, laserdiodes) bestaat enkel als bijproduct, vooral van bauxiet (aluminiumerts).

Germanium en gallium zijn ook geopolitiek schaars, omdat China een groot deel produceert en in juli 2023 exportbeperkingen aankondigde. Ze kunnen wel ook elders gewonnen worden.

=== Conclusie schaarste materialen <sec:conclusie-schaarste-materialen>

Het antwoord op de vraag of grondstoffen schaars zijn is genuanceerd. In absolute termen zijn de meeste elementen vandaag niet schaars. Door de ongelijke verdeling van ertsen, de monopolies van mijnbouwbedrijven en de structurele scarcity is er wel een groot risico dat sommige elementen op korte termijn erg duur worden. Grondstoffen waren en blijven een oorzaak van conflicten tussen landen. Daarom moeten we de afhankelijkheid van raw materials verminderen, zodat onze economie ook kan draaien zonder een voortdurende aanvoer van grondstoffen van ver weg.


==== Case absolute scarcity <sec:case-absolute-scarcity>

Absolute scarcity is de fysieke uitputting van niet-hernieuwbare grondstoffen. Om te voorspellen hoeveel tijd we nog hebben, vergelijken we de beschikbare reserve $R$ met de jaarlijkse productie of het gebruik $P$.

- *Static depletion index*: $R slash P$: resterende jaren bij huidig gebruik
- *Dynamic depletion index*: rekent ook verwachte verandering van de vraag mee

Omdat de vraag voor de meeste materialen stijgt, is de dynamic index kleiner dan de static index. Bij koper ligt hij daarom steeds eronder (@fig:Static-and-dynamic-index-copper).

#figure(
  image("assets/Static-and-dynamic-index-copper.png", width: 15cm),
  caption: [Static en dynamic index (in jaren) van koper, 1930-2000],
  label: <fig:Static-and-dynamic-index-copper>,
)

#figure(
  image("assets/All-ore-and-concentration-ore.png", width: 10cm),
  caption: [Percentage winbaar koper in het erts, 1900-2015],
  label: <fig:All-ore-and-concentration-ore>,
)

Beide indices geven voor koper sinds 1930 steeds enkele decennia aan. Koper is toch niet uitgeput geraakt doordat er nieuwe reserves gevonden worden en technologie lagere concentraties winbaar maakt (@fig:All-ore-and-concentration-ore). Dat vraagt wel meer energie bij de productie (slechter voor het milieu) en verhoogt de prijs door hogere productiekosten en strengere milieuregels.

==== Case economic and geopolitical scarcity <sec:case-economic-and-geopolitical-scarcity>

Prijs en beschikbaarheid van grondstoffen hangen ook af van de economie (vraag en aanbod) en van waar de reserves geopolitiek liggen. Kobalt, dat in lithiumbatterijen voor elektrische voertuigen zit, toont dit. De belangrijkste reserves liggen in het oosten van Congo, een politiek onstabiele regio.

Door de investeringen in elektrische voertuigen steeg de vraag naar kobalt sterk, en omdat de aanvoer onzeker is leggen batterijproducenten grotere voorraden aan, wat de vraag nog verhoogt. Daardoor steeg de kobaltprijs erg sterk (@fig:Kobalt-prijzen, pieken rond 2018 en 2022).

#figure(
  image("assets/Kobalt-prijzen.png", width: 10cm),
  caption: [Kobaltprijs (USD per pond), laatste tien jaar],
  label: <fig:Kobalt-prijzen>,
)

Als reactie breidden mijnbouwbedrijven hun capaciteit uit en nam de gevaarlijke artisanale mijnbouw toe, wat kinderarbeid kan stimuleren. Tegelijk hebben batterijen bijna geen kobalt meer nodig. Groter aanbod en kleinere vraagstijging deden de prijs weer dalen.

==== Case electric car and material scarcity <sec:case-electric-car-and-material-scarcity>

De snelle opkomst van elektrische voertuigen doet de vraag naar nikkel voor batterijen sterk stijgen. Nikkel heeft geen absolute of structurele scarcity, maar in het SDS-scenario volstaat het verwachte aanbod niet (@fig:Nikkel-supply). Het aanbod verschuift naar Zuidoost-Azië, vooral Indonesië, wat de economische scarcity kan versterken.

#figure(
  image("assets/Nikkel-supply.png", width: 16cm),
  caption: [Wereldwijd aanbod en vraag van nikkel 2020-2030 (links) en nikkelmijnaanbod per regio (rechts)],
  label: <fig:Nikkel-supply>,
)

=== Biobased materialen <sec:biobased-materialen>

Bij schaarste van raw materials denken veel mensen aan biobased materialen uit biomassa. Ongeveer een achtste van de materialen voor producten is vandaag biobased, en 80 % daarvan is hout voor constructie, meubels en papier (@fig:Gtperjaar). Er zijn veel innovaties in de maak, bijvoorbeeld om fossiele plastics te vervangen.

#figure(
  image("assets/Gtperjaar.png", width: 10cm),
  caption: [Materialen per jaar uit lithosphere (23,3 Gt), biosphere (3,4 Gt) en technosphere (3,7 Gt)],
  label: <fig:Gtperjaar>,
)

De mens gebruikte lang vooral biobased materialen voor gereedschap en kleren. Pas sinds de industriële revolutie en later de uitvinding van synthetische polymeren werden ze geleidelijk vervangen. Vandaag keert die trend om, vooral bij plastics. Sommige van de nieuwe biobased plastics zijn biodegradable, maar meer dan de helft zijn *drop-in polymers*. Die hebben precies dezelfde eigenschappen als hun fossiele tegenhangers, omdat de biomassa wordt afgebroken tot de bouwstenen van de polymeerchemie.

Biobased materialen zijn hernieuwbaar, omdat ze weer aangroeien. Dat geldt enkel als we ze duurzaam winnen, dus aan een lagere snelheid dan hun regeneratietijd.

==== Nadelen van biobased materialen <sec:nadelen-biobased-materialen>

- *Landgebruik*: maïs voor PLA-plastic concurreert met voedselgewassen
- *Bodem en biodiversiteit*: te intensief gebruik put de bodem uit, nieuwe teeltgrond schaadt de biodiversiteit
- *Milieu-impact van landbouw*: fertilizers en pesticides
- *Water en energie*
  - katoen vraagt veel water, ploegen en oogsten vragen energie
  - sommige biobased plastics (polyhydroxyalkanoaten) vragen zelfs meer energie en stoten meer CO#sub[2] uit dan plastic uit aardolie

Deze nadelen horen vooral bij de eerste generatie biomassa, en er is een duidelijke evolutie naar de volgende generaties.

#concept(title: "Eerste, tweede en derde generatie biobased materialen")[
  - *Eerste generatie: voedselgewassen*
    - ook planten die enkel voor materiaal geteeld worden: maïs, graan, suikerriet, sojabonen
    - intensieve landbouw met pesticides en fertilizers
  - *Tweede generatie: afval en bijproducten*
    - uit landbouw, voedingsindustrie en consumptie (bv. notendoppen)
    - geen concurrentie met voedsel
  - *Derde generatie: micro-organismen*: algen, gisten en mycelium, zonder land
]

Biobased materialen in de plaats van niet-hernieuwbare materialen zijn veelbelovend, maar de impact over de hele levenscyclus moet goed onderzocht worden.

== Afval <sec:afval>

=== Afvalproductie <sec:afvalproductie>

#wrap-figure(
  image("assets/Waste-generation-per-inkomen.png", width: 8cm),
  caption: [Aandeel van het afval per inkomensniveau],
  label: <fig:Waste-generation-per-inkomen>,
)[
De wereld produceert jaarlijks meer dan 2 miljard ton vast gemeentelijk afval (municipal solid waste), in 2020 geschat op 2,24 miljard ton. Dat is ongeveer 7000 keer het Empire State Building. Dit omvat afval van huishoudens, bedrijven en instellingen.

De hoeveelheid hangt sterk af van het inkomen van een land. Hoge-inkomenslanden zijn ongeveer 16 % van de wereldbevolking maar produceren meer dan 30 % van het afval (@fig:Waste-generation-per-inkomen). Lage-inkomenslanden zijn ongeveer 9 % van de bevolking en produceren slechts 5 %.

Door bevolkingsgroei, verstedelijking en economische ontwikkeling stijgt de afvalproductie sterk. Zonder grote veranderingen bereikt ze in 2050 naar schatting 3,88 miljard ton, dus 73 % meer dan in 2020 (@fig:Projected-afval).
]
#figure(
  image("assets/Projected-afval.png", width: 12cm),
  caption: [Verwachte wereldwijde afvalproductie, in miljard ton],
  label: <fig:Projected-afval>,
)

Het zwaarst valt dit op in lage-inkomenslanden, waar de afvalproductie naar verwachting meer dan verdrievoudigt (@fig:Groei-afval-projecten-per-inkomen-groep).

#figure(
  image("assets/Groei-afval-projecten-per-inkomen-groep.png", width: 13cm),
  caption: [Verwachte afvalproductie per inkomensgroep, in miljoen ton],
  label: <fig:Groei-afval-projecten-per-inkomen-groep>,
)

De samenstelling van het afval is zeer heterogeen en verschilt ook per inkomensniveau (@fig:Afval-compositie). Lage-inkomenslanden hebben een groter aandeel organisch afval zoals voedselafval, hoge-inkomenslanden een groter aandeel recycleerbaar afval zoals papier, plastic, metaal en glas.

#figure(
  image("assets/Afval-compositie.png", width: 8cm),
  caption: [Samenstelling van het afval per inkomensniveau],
  label: <fig:Afval-compositie>,
)

==== Elektronisch afval <sec:elektronisch-afval>

Elektronisch afval (e-waste, WEEE) is afval van elektrische en elektronische apparaten zoals computers, gsm's en koelkasten. Het is belangrijk om twee redenen.

- *Toxisch*: kwik en lood schaden milieu en gezondheid bij slecht beheer
- *Waardevol*: goud, koper, nikkel, tantalum en gallium zijn recycleerbaar

Er wordt jaarlijks ongeveer 54 miljoen ton e-waste geproduceerd. In 2022 werden alleen al zo'n 5,3 miljard smartphones weggegooid. Het is een klein deel van het vaste afval maar een van de snelst groeiende afvalstromen. Het wordt vaak niet correct beheerd en geëxporteerd naar ontwikkelingslanden, waar het op ongecontroleerde en onveilige manieren verwerkt wordt. Het Verdrag van Bazel (Basel Convention) regelt grensoverschrijdend gevaarlijk afval, waaronder e-waste. Het moet zorgen voor een milieuverantwoord beheer en de illegale export naar die landen voorkomen.

==== Plastic afval <sec:plastic-afval>

In 2016 was plastic afval 12 % van al het vaste gemeentelijk afval wereldwijd. Een groot deel eindigt op stortplaatsen, wordt verbrand of wordt slecht beheerd (@fig:Recyclage-plastics).

#figure(
  image("assets/Recyclage-plastics.png", width: 16cm),
  caption: [Aandeel plastic afval per behandelingscategorie, 2019],
  label: <fig:Recyclage-plastics>,
)

Slecht beheer zorgt ervoor dat plastic in het milieu terechtkomt (@fig:Stroom-plastiek-afval). Tussen 1,5 % en 4 % van de wereldwijde plasticproductie (5 tot 13 miljoen ton) belandt in de oceanen. Bijna 80 % van het oceaanafval is plastic: naar schatting 30 miljoen ton in zeeën en oceanen, en nog meer in rivieren.

Plastic blijft zeer lang in het milieu en breekt na verloop van tijd af tot microplastics. In 2019 breidde het Verdrag van Bazel zich uit naar plastic afval. Het voorziet acties om plastic afval te voorkomen, te beperken en milieuverantwoord te beheren.

#figure(
  image("assets/Stroom-plastiek-afval.png", width: 17cm),
  caption: [Hoe plastic in de oceanen terechtkomt],
  label: <fig:Stroom-plastiek-afval>,
)

==== Industrieel afval <sec:industriele-afval>

Industrieel afval is afval van industriële activiteiten en is wereldwijd bijna 18 keer groter dan het vaste gemeentelijk afval. De hoeveelheden verschillen per land en inkomensniveau. De samenstelling is homogener en beter gekend dan die van gemeentelijk afval (@fig:Europa-industriele-waste), waardoor het beter gesorteerd en behandeld kan worden.

#figure(
  image("assets/Europa-industriele-waste.png", width: 10cm),
  caption: [Afvalstromen in Europa, 2010: per bron en per type afval],
  label: <fig:Europa-industriele-waste>,
)

=== Waste management <sec:waste-management>

Van de meer dan 2 miljard ton afval wordt meer dan 30 % nog niet milieuveilig beheerd. Wereldwijd wordt minder dan 20 % gerecycleerd, ongeveer 11 % verbrand en het meeste gaat naar stortplaatsen of open dumps (@fig:Afval-management).

#figure(
  image("assets/Afval-management.png", width: 8cm),
  caption: [Wereldwijde afvalbehandeling en -verwijdering, in procent (recyclage: 13,5 %)],
  label: <fig:Afval-management>,
)

Het afvalbeheer verschilt per inkomensniveau (@fig:Afval-disposal-afhaneklijk-van-inkomen). Hoge-inkomenslanden produceren meer afval maar hebben ook betere verwerkingsinstallaties, met gemiddeld 29 % recyclage. Lage-inkomenslanden storten vooral in open dumps, waar 93 % van het afval gedumpt of verbrand wordt zonder behoorlijk beheer.

#figure(
  image("assets/Afval-disposal-afhaneklijk-van-inkomen.png", width: 16cm),
  caption: [Verwerkingsmethodes van afval per inkomensniveau],
  label: <fig:Afval-disposal-afhaneklijk-van-inkomen>,
)

Slecht afvalbeheer zorgt voor verlies van grondstoffen en voor gevolgen voor milieu en gezondheid.

==== Afval en de omgeving <sec:afval-en-de-omgeving>
#grid(
  columns: (1fr, 9cm),
  gutter: 1em,
  align: top,
  [
    Vast afval is verantwoordelijk voor 3 % van de wereldwijde broeikasgasuitstoot (@fig:Global-greenhouse-gasses-fval). Zonder verbeteringen stijgt die tegen 2050 naar 2,6 miljard ton CO#sub[2]-equivalent. De hoeveelheid hangt af van de samenstelling van het afval en van de behandeling.

    Organisch afval op stortplaatsen en open dumps produceert bij afbraak een gas van vooral CO#sub[2] en methaan. Bij slecht beheer komt dat in de lucht terecht.

    Ongecontroleerd verbranden zet gevaarlijke emissies en fijn stof vrij, met gezondheidsproblemen als gevolg.

    Niet-beheerde afbraak van afval kan *leachate* veroorzaken, een gevaarlijke vloeistof die water en bodem verontreinigt. Zo kan drinkwater besmet raken en kunnen ziektes zich verspreiden.

    De afbraaktijd hangt van de samenstelling af en is bij plastics erg lang (@fig:Plastics-denegeration-time). Luiers en plastic zakken blijven bijvoorbeeld 500 tot 1000 jaar in het milieu. De figuur van WWF geeft lagere waarden: 500 jaar voor een luier en 20 jaar voor een zak.

    Mensen bij ongecontroleerde stortplaatsen lopen ook risico op aardverschuivingen en branden.
  ],
  [#figure(
    image("assets/Global-greenhouse-gasses-fval.png", width: 100%),
    caption: [Wereldwijde broeikasgasuitstoot per sector (2016)],
  ) <fig:Global-greenhouse-gasses-fval>],
)

#figure(
  image("assets/Plastics-denegeration-time.png", width: 11cm),
  caption: [Afbraaktijd van plasticproducten],
  label: <fig:Plastics-denegeration-time>,
)

Goed afvalbeheer is dus nodig voor milieu en gezondheid, maar er is geen oplossing die overal past. Het hangt af van de beschikbare technologie, het inkomensniveau, de samenstelling van het afval en lokaal geschikte oplossingen. Het is ook erg duur: het behandelen en opruimen van al het afval dat we produceren kost naar schatting meer dan 200 miljard euro per jaar. Dat vraagt grote investeringen en institutionele, politieke en wettelijke kaders.

De uitstoot kan verminderd worden door:
- minder afval en betere inzameling
- producten hergebruiken en recycleren
- organisch afval beter beheren
- broeikasgassen opvangen

#grid(
  columns: (1fr, 8.5cm),
  gutter: 1em,
  align: top,
  [
    De Europese Commissie definieerde de *waste hierarchy* als leidraad voor duurzaam en geïntegreerd afvalbeheer (@fig:Afval-hierarchy). Ze rangschikt de opties volgens hun potentieel om milieu-impact en gezondheidsrisico's te beperken en grondstoffen terug te winnen.

    + *Prevention*: afval vermijden
    + *Preparing for re-use*: materialen en componenten hergebruiken
    + *Recycling*
    + *Recovery*: energie terugwinnen uit afval
    + *Disposal* (storten): zoveel mogelijk beperken
  ],
  [#figure(
    image("assets/Afval-hierarchy.png", width: 100%),
    caption: [Waste hierarchy van de Europese Commissie],
  ) <fig:Afval-hierarchy>],
)

#examenbox[Je moet de waste hierarchy kunnen uitleggen: de structuur geven en wat ze wil tonen.]

==== Case elektrische auto en afval <sec:case-elektrische-auto-en-afval>

In België werd in 2020 93 % van de afgedankte auto's hergebruikt of gerecycleerd, dankzij *extended producer responsibility*. Bij elektrische auto's kun je nikkel goed recycleren, maar lithiumrecyclage is nu bijna nul. Veel afgedankte EV's komen bovendien pas over 10 tot 20 jaar (@fig:Lithium-recyclage-STEPS).

#figure(
  pad(left: -1.5cm, right: -0.8cm, image("assets/Lithium-recyclage-STEPS.png", width: 100%)),
  caption: [Lithium: potentieel aanbod uit recyclage (links) en effect op de primaire vraag (rechts), STEPS-scenario],
  label: <fig:Lithium-recyclage-STEPS>,
)

== Impacts material lifecycle <sec:impacts-material-lifecycle>

De derde uitdaging is de milieu- en gezondheidsimpact over de hele levenscyclus van grondstoffen. Die meten we systematisch met een *Life Cycle Assessment* (LCA).

=== Overview impact lifecycle <sec:overview-impact-lifecycle>

In 2019 publiceerde het United Nations Environment Programme (UNEP) de Global Resources Outlook, een analyse van de groeiende negatieve impact van het gebruik van natuurlijke hulpbronnen op milieu en gezondheid. @fig:Deel-globale-impact toont het aandeel van vier soorten resources in de wereldwijde impact: biomass, metals, non-metallic minerals en fossil fuels. Ze doet dat voor vier categorieën (climate change, particulate matter health, water stress en land-use related biodiversity loss). De impact omvat de winning van de resource en de verwerking tot materialen, brandstoffen en voedsel.

Samen zijn de vier resourcetypes verantwoordelijk voor meer dan 50 % van de wereldwijde broeikasgasuitstoot (zonder klimaatimpact van landgebruik) en voor meer dan 90 % van het biodiversiteitsverlies en de water stress. De belangrijkste drijfveer is landbouw, vooral de voedselconsumptie van huishoudens. Niet in de grafiek zitten effecten zoals eutrofiëring, verzuring, aantasting van de ozonlaag en toxisch afval.

#wrap-figure(
  image("assets/Deel-globale-impact.png", width: 10cm),
  caption: [Wereldwijde impact per resourcetype, resterende economie en huishoudens (UNEP, 2019)],
  label: <fig:Deel-globale-impact>,
)[

- *Biomass* (voedsel, grondstof, energie)
  - bijna 90 % van water stress en biodiversiteitsverlies door landgebruik
  - ruim 30 % van resourcegerelateerde broeikasgasuitstoot (zonder landgebruikswijziging)
  - landgebruik vernietigt habitats en tast bodem aan
- *Metals*
  - klimaat- en gezondheidsimpact verdubbelde (2000–2015)
  - vooral ijzer/staal (kwart industriële energievraag) en aluminium
  - bij koper en edelmetalen is toxiciteit grootste probleem
- *Non-metallic minerals*
  - ruim 45 % van gewonnen massa, beperkte impact per categorie
  - clinker (cement) en enorme betonvolumes geven toch grote totale impact
  - zandwinning kan lokale ecosystemen ernstig schaden
- *Fossil fuels* (kolen, olie, aardgas)
  - energie en grondstof (plastics, verf, farmaceutica), vooral luchtvervuiling
  - fossiele elektriciteitscapaciteit groeide de voorbije jaren ruim 70 %
  - een nieuwe centrale is duur en gaat lang mee, dus vervang je ze niet snel
]

=== Broeikasgassen <sec:broeikasgassen>

Meer dan de helft van alle broeikasgasuitstoot hangt samen met het beheer van materialen. Alleen al voor materiaalproductie steeg de uitstoot van 5 GtCO#sub[2]eq in 1995 naar 11,5 GtCO#sub[2]eq in 2019, en tegen 2060 stijgt ze naar verwachting tot ongeveer 50 GtCO#sub[2]eq.

De grootste bijdrage (linkerkant van @fig:CO2-geaccoceert-met-materialen-) komt van de productie van bulkmaterialen zoals ijzer en staal, cement, kalk en gips, andere mineralen voor bouwproducten, en plastics en rubber. Twee derde van de materialen gaat (rechterkant) naar kapitaalgoederen, waaronder vooral gebouwen en voertuigen.

#figure(
  image("assets/CO2-geaccoceert-met-materialen-.png", width: 13cm),
  caption: [Uitstoot (GtCO#sub[2]e) van materiaalproductie per materiaal (links) en per eerste gebruik (rechts)],
  label: <fig:CO2-geaccoceert-met-materialen->,
)

*Landen vergelijken.* Tussen 1995 en 2015 bleef de uitstoot voor de productie van materialen die geïndustrialiseerde landen consumeren binnen 2 tot 3 GtCO#sub[2]eq. De groei komt vooral van ontwikkelende en opkomende economieën. Ontwikkelde landen hebben echter veel zware industrie uitbesteed aan ontwikkelingslanden. Bij een vergelijking van landen zijn er daarom twee perspectieven:
- *Production perspective*: telt alle materiaal geproduceerd in een land (traditionele maatstaf)
- *Consumption perspective*: telt alle materialen voor gebruikte goederen, inclusief buitenlandse uitstoot

De zware industrie is naar ontwikkelingslanden verhuisd. Daardoor hebben ontwikkelde landen meestal een (veel) hogere impact vanuit het consumption perspective dan vanuit het production perspective. Bij ontwikkelingslanden is het omgekeerd.

*Cement en staal* hebben een groot aandeel in de broeikasgasuitstoot en hun gebruik blijft stijgen. Er zijn drie manieren om die uitstoot te verlagen.

+ *Productie-energie verduurzamen*: efficiëntere processen en meer hernieuwbare energie verlagen de uitstoot van de productie
+ *Uitstoot van het materiaal zelf aanpakken*
  - cement: CO#sub[2] komt vrij door een chemisch proces
  - staal: cokes haalt het ijzer uit ijzererts, waarbij veel CO#sub[2] vrijkomt
  - andere grondstoffen, zoals waterstof in plaats van cokes (grote investeringen en extra energie)
  - CO#sub[2] afvangen en opslaan (Carbon Capture Storage, CCS) of elders gebruiken (Carbon Capture and Utilization, CCU)
+ *Hergebruik en recyclage*: de vraag naar nieuwe materialen daalt

*Biobased polymers* nemen CO#sub[2] op tot ze weggegooid en verbrand worden, maar de productie van biomassa en de omzetting tot polymeren stoot ook CO#sub[2] uit. Die uitstoot hangt sterk af van de gebruikte grondstof. PLA uit maïs heeft bijvoorbeeld een veel grotere broeikasgasuitstoot dan PLA uit suikerriet, en kan vergelijkbaar of groter zijn dan polymeren uit aardolie. Biobased polymers kunnen dus een lagere impact hebben, maar dat moet voor het hele productieproces geëvalueerd worden.

=== Impact meten <sec:impact-meten>

Om producten en systemen te vergelijken moeten we de omgevingsimpact systematisch kwantificeren en in één waarde kunnen uitdrukken.

Vraag je mensen wat voor hen belangrijk is, dan noemen ze impacts van verschillende aard. Daarom splitsen we in drie *endpoint indicators* (*schadecategorieën*).

+ *Human health*
  - gemeten met DALY's (Disability Adjusted Life Years): verloren jaren in goede gezondheid
  - telt sterfte én ziektes (levenskwaliteit) mee
+ *Biodiversity*
  - gezondheid van flora en fauna
  - gemeten met PDF (Potentially Disappeared Fraction of species) per m² per jaar
+ *Resource depletion*
  - minder beschikbare materialen voor toekomstige generaties (bv. koper voor elektrificatie)
  - gemeten als marginale vervangingskost (dieper graven, lagere concentraties, monetaire maat)

We beïnvloeden deze drie categorieën niet rechtstreeks maar via fysische en chemische fenomenen, de *impact categories* (@fig:Impact-categorien). Klimaatverandering is op zich nog geen schade. Pas doordat ze de menselijke gezondheid en de biodiversiteit aantast en materialen wegneemt, treft ze ons.

#figure(
  impact-schema(),
  caption: [Impact categories (midpoints) per endpoint indicator: human health, biodiversity en resource depletion],
  label: <fig:Impact-categorien>,
)

Neem klimaatverandering als impact category. Naast CO#sub[2] dragen ook andere stoffen bij, zoals methaan (CH#sub[4]) uit de veeteelt, dat een veel sterker effect heeft dan CO#sub[2]. Omdat je een kilogram methaan niet zomaar bij een kilogram CO#sub[2] kunt optellen, gebruiken we CO#sub[2]-equivalenten: ongeveer 23 keer voor methaan en 297 keer voor N#sub[2]O (@fig:Inputs-Impact-categorien-Endpoints-indicators).

#figure(
  impact-schema(met-inputs: true),
  caption: [Van inputs en outputs van een systeem via de impact categories naar de endpoint indicators],
  label: <fig:Inputs-Impact-categorien-Endpoints-indicators>,
)

We kwantificeren dus alle inputs en outputs van systemen, producten en processen. Die zetten we om in effecten via de impact categories (de *midpoint* categorieën), en die dragen bij aan de endpoints waar we echt om geven, namelijk human health, biodiversity en resource depletion. De gevestigde en goed gedocumenteerde methode hiervoor is de *life cycle assessment* (LCA), met software die ze ondersteunt.

=== LCA (Life Cycle Assessment) <sec:lca-life-cycle-assesment>

De LCA vergelijkt alternatieve ontwerpen of systemen systematisch op hun impact, en toont wat we kunnen doen om die impact te verminderen. Het is geen nieuwe discipline, want de standaarden ISO 14040 en 14044 leggen de procedure vast. Die moet je correct volgen.

De LCA bestaat uit vier blokken (@fig:LCA-process).

+ *Goal and scope*: bepaalt wat binnen en buiten de studie valt
+ *Inventory*: verzamelt alle inputs en outputs (maanden tot jaren werk)
+ *Impact analysis*: bepaalt bijdrage aan impact categories
+ *Interpretation*
  - lessen voor product development, strategic planning, policy making of marketing
  - marketing vereist volgens de standaard een externe auditor

#figure(
  fig-canvas({
    fig-kader((0, 0), (7.2, 6.4))
    fig-blok((0.3, 4.5), (3.4, 5.9), [Goal and scope], "g", sub: [system boundaries], nr: 1)
    fig-blok((0.3, 2.5), (3.4, 3.9), [Inventory], "i", sub: [alle inputs en outputs], nr: 2)
    fig-blok((0.3, 0.5), (3.4, 1.9), [Impact analysis], "a", sub: [per impact category], nr: 3)
    fig-blok((4.2, 0.5), (6.9, 5.9), [Interpretation], "t", kleur: schoolTeal, vul: schoolTeal.lighten(80%), nr: 4)
    fig-pijl-lijn("g.south", "i.north")
    fig-pijl-lijn("i.south", "a.north")
    fig-pijl-lijn((3.4, 5.2), (4.2, 5.2))
    fig-pijl-lijn((3.4, 3.2), (4.2, 3.2))
    fig-pijl-lijn((3.4, 1.2), (4.2, 1.2))
    fig-lijstblok((8.4, 1.6), (11.6, 4.8), [Use], ([Product development], [Strategic planning], [Policy making], [Marketing]), "u")
    fig-pijl-lijn((6.9, 3.2), (8.4, 3.2))
  }),
  caption: [De vier blokken van een LCA en hun gebruik],
  label: <fig:LCA-process>,
)

#examenbox[Je moet kunnen uitleggen uit welke blokken een LCA bestaat en daarna hoe je ze gebruikt.]

==== Goal and scope en inventory <sec:process-en-scope>

Bij de *system boundaries* beslis je wat in je analyse zit en wat niet. Het is belangrijk om te weten welke data je kunt krijgen en welke effecten je uitsluit als je de grenzen te strak trekt.

Daarna bepaal je wat je precies bekijkt, een product of een functionaliteit (de *functional unit*). Bij verf is een liter geen goede eenheid, want je kiest beter het bedekken van een muur gedurende een bepaalde periode, omdat goedkopere verf misschien vaker of in meerdere lagen aangebracht moet worden.

Pas als de functional unit vastligt, bekijk je in de *inventory* wat er in en uit het systeem gaat om die functie te leveren (@fig:LCA-analysis).

- *Materialen en product*
  - product materials en processen in, product uit
  - bij nuttig byproduct: impact over beide verdelen
- *Inputs*: energie en process consumables
- *Ongewenste outputs*: emissions en waste streams
- *Recycling*: sommige stromen gaan terug naar het proces

Bij een steady state systeem moet de massabalans kloppen: alle inputs en outputs zijn in evenwicht. Daarna bepaal je hoe elke stroom bijdraagt aan de midpoint categorieën.

#figure(
  image("assets/LCA-analysis.png", width: 11cm),
  caption: [Inventory van een proces met inputs (product materials, energy, process consumables) en outputs (product, byproduct, emissions, waste streams), met recycling],
  label: <fig:LCA-analysis>,
)

==== Normalisatie en weging <sec:normalisatie-en-weging>

Na de impact analysis hebben we impacts op human health, biodiversity en resource depletion. Ze zijn van een totaal andere aard en hebben verschillende eenheden. Om ze te vergelijken, moeten we ze op dezelfde schaal brengen, en dat doen we met *normalisatie*. De vraag is welke referentie je neemt. Dat kan de gemiddelde impact van een Europeaan zijn, of van een wereldburger. Het hangt ook af van welke data beschikbaar zijn.

Zijn alle impact categories even belangrijk? Nee, normaliseren betekent niet dat ze evenveel wegen. Wat belangrijk is, verschilt per persoon. Statistici delen mensen in clusters in volgens wat ze belangrijk vinden, en per cluster bestaan er gewichtsfactoren (*weight factors*). De clusters zijn het onderling wel niet eens, dus er is geen objectieve weging. Je moet dus een keuze maken, en wat je kiest, is vatbaar voor kritiek (@fig:Schaaloverweging).

#figure(
  image("assets/Schaaloverweging.png", width: 8cm),
  caption: [Weging van de drie endpoints (ecosystem health, resources, human health) in een driehoek, hier met een voorbeeldkeuze van 40 %, 20 % en 40 %],
  label: <fig:Schaaloverweging>,
)

De impact assessment tot de midpoints is vrij goed gedocumenteerd en wetenschappelijk correct. Naar de endpoints toe wordt ze onzekerder, en de gewogen combinatie van de drie endpoints is erg subjectief. ISO 14040 laat die optioneel en raadt aan om de onderliggende data te bewaren, omdat die de eigenlijke wetenschappelijke basis zijn.

==== Case electric car en LCA <sec:case-electric-car-lca>

Of elektrische voertuigen (EV's) milieuvriendelijker zijn dan voertuigen met een verbrandingsmotor (ICEV's), hangt sterk af van de system boundaries en de gekozen impacts. Over de hele levenscyclus stoten ze minder broeikasgassen uit. Het voordeel is het grootst bij elektriciteit met een lage CO#sub[2]-footprint, zoals in Zweden of Frankrijk (@fig:Impact-elektrische-auto).

#figure(
  image("assets/Impact-elektrische-auto.png", width: 12cm),
  caption: [Life cycle emissions (gCO#sub[2]eq/km) van een benzineauto en een EV per land: -37 % in het slechtste geval tot -83 % in het beste geval (T&E, 2022)],
  label: <fig:Impact-elektrische-auto>,
)

De batterijproductie verhoogt wel de human toxicity en ecotoxicity, waardoor EV's in die categorieën voorlopig slechter scoren (@fig:Vergelijking-impact-elektrische-autos).

#figure(
  image("assets/Vergelijking-impact-elektrische-autos.png", width: 12cm),
  caption: [Genormaliseerde impact van de productie van ICEV's en BEV's in zes impact categories, met het aandeel van de batterij (EEA, 2018)],
  label: <fig:Vergelijking-impact-elektrische-autos>,
)

== Circulaire economie <sec:circulaire-economie>

=== Decoupling <sec:decoupling>

Onze moderne maatschappij heeft steeds meer resources nodig, terwijl de hoeveelheid beperkt is. Daarom stelden de VN en de Europese Commissie voor om het resourcegebruik los te koppelen van de economische groei.

#concept(title: "Decoupling")[
  Decoupling betekent dat de nood aan resources niet meer meegroeit met de economie (*resource decoupling*).

  - *Relatieve decoupling*: resourcenood groeit trager dan economie (bv. material footprint per dollar GDP, geïndustrialiseerde landen)
  - *Absolute decoupling*: resourcenood daalt terwijl economie groeit
  - *Impact decoupling* (tweeledige ontkoppeling): milieu-impact neemt tegelijk af
]

#figure(
  image("assets/Decoupling.png", width: 11cm),
  caption: [Resource decoupling (resource use groeit trager dan GDP) en impact decoupling (environmental impact daalt), UNEP 2011],
  label: <fig:Decoupling>,
)

Of dit gebeurt, meet je met het *GDP* (Gross Domestic Product) voor de grootte van de economie en de *DMC* (Domestic Material Consumption) voor de resourcenood. De DMC is wat een land wint plus import min export.

In Europa groeit het GDP traag (1 tot 1,5 % per jaar) terwijl de DMC daalt of stabiel blijft, dus is er decoupling (@fig:DMC-en-GDP). Wereldwijd groeit het GDP met 2,5 tot 3 % per jaar en de DMC nog sneller, dus is er geen decoupling.

#figure(
  image("assets/DMC-en-GDP.png", width: 11cm),
  caption: [DMC en GDP in Europa en wereldwijd, 2000-2015 (index 2000 = 100)],
  label: <fig:DMC-en-GDP>,
)

Is de Europese economie dan efficiënter? Niet per se, want de DMC telt de grondstoffen niet mee die elders nodig waren om de geïmporteerde producten te maken. De *material footprint* per capita telt die wel mee (@fig:Material-footprint-per-capita).

- *Hoge-inkomenslanden*: footprint hoger dan hun DMC, de groei is minder duidelijk
- *Lage- en middeninkomenslanden*: footprint lager dan hun DMC, ze winnen en exporteren grondstoffen

#figure(
  image("assets/Material-footprint-per-capita.png", width: 15cm),
  caption: [DMC per capita (links) en material footprint per capita (rechts) per inkomensgroep (UNEP, 2019)],
  label: <fig:Material-footprint-per-capita>,
)

Decoupling is een goed concept. Wereldwijd is er nu geen decoupling tussen de economie en de resourcenood. Europa toont ze wel als je naar de DMC kijkt.

=== Circular economy <sec:circular-economy>

Hoe gaan we beter om met schaarse resources? In de *lineaire economie* worden grondstoffen gewonnen, verwerkt, gebruikt en weggegooid (mine, process, use, waste). Dat put ze uit en schaadt het milieu. Een circular economy belooft dat te vermijden.

#concept(title: "Circular economy")[
  Een circular economy maximaliseert en bewaart de waarde van materialen zo lang mogelijk. Nieuwe input, afval en milieu-impact over de hele levenscyclus zijn minimaal.
]

Nu mikken we op transacties: zoveel mogelijk kopen en verkopen. Een circular economy wil behouden wat er is, zo lang en zo goed mogelijk.

We vervullen behoeften zoals mobiliteit, wonen en communicatie met materiële goederen. Hoe kan dat met drastisch minder nieuwe grondstoffen en impact? Daarvoor stellen we drie vragen.

+ *Minder producten*: kan dezelfde behoefte met minder producten vervuld worden, door ze langer en intensiever te gebruiken?
  - *makkelijkere herstelling*: een defect product blijft in gebruik
  - *hergebruik*: een ander gebruikt het product verder
  - *product sharing*: de stilstaande tijd delen of enkel lenen als je het nodig hebt (car sharing)
  - *servitisation*: een nieuw businessmodel dat dit ondersteunt
+ *Minder materiaal*: kunnen dezelfde producten met minder materiaal gemaakt worden?
  - ecodesign
  - process intensification: minder productieafval
  - componenten terugwinnen en remanufacturen (refurbishing)
+ *Andere grondstoffen*: kunnen we nieuwe grondstoffen verminderen en vervangen door duurzamere, hernieuwbare of gerecycleerde?

Veel mensen denken bij circular economy vooral aan recycling, en het is ook de meest gebruikte strategie. Toch is *recycling de laatste optie*, omdat je waarde beter bewaart door materiaal niet of zo laat mogelijk weg te doen.

Het verschil zie je aan een T-shirt (@fig:Circulaire-economie-T-shirt).

*Lineair:* ik koop een katoenen T-shirt volgens de laatste mode en gooi het weg zodra de mode verandert. De productie en verwerking van katoen zijn erg schadelijk voor het milieu.

*Circulair:* ik koop een shirt van lokaal geteelde hennep en leen voor een gelegenheid een ander in een clothing library. Defecten laat ik herstellen en daarna verkoop of ruil ik het tweedehands. Als het versleten is, wordt het een poetsdoek (de knopen hergebruik ik) en uiteindelijk gaat het naar textielrecyclage.

#figure(
  image("assets/Circulaire-economie-T-shirt.png", width: 12cm),
  caption: [Het T-shirt in een circular economy: herstellen, lenen via een clothing library, tweedehands, poetsdoek en uiteindelijk recycling],
  label: <fig:Circulaire-economie-T-shirt>,
)

@fig:Circulaire-strategieen-kader ordent de drie vragen hierboven in kolommen (meer functie uit één product, minder materiaal per product, minder resources per materiaal), met per kolom strategieën die reduceren, verbeteren (improve) of vernieuwen (renew).

#figure(
  image("assets/Circulaire-strategieen-kader.png", width: 12cm),
  caption: [Kader van strategieën om de nood aan virgin resources te verminderen: reduce, improve en renew per kolom],
  label: <fig:Circulaire-strategieen-kader>,
)

=== Recycleren is niet genoeg <sec:recycleren-is-niet-genoeg>

Koper terugwinnen uit afgedankte producten lijkt een eenvoudige oplossing: een EV bevat er tot 80 kg van. Toch zijn er vier problemen.

+ *Dissipation*: door slijtage raakt materiaal verspreid, zodat je het niet meer efficiënt terugwint. Zware metalen die zo in onze leefomgeving komen, zijn bovendien toxisch.
+ *Lage concentratie*: zit er maar heel weinig in een product, zoals de dunne laag indium-tinoxide in schermen, dan kost scheiden te veel. De recyclagekost wordt dan even hoog als de verkoopprijs van het product.
+ *Materiaaldegradatie*: de kwaliteit daalt bij hergebruik. Bij polymeren worden de ketens korter bij elke herversmelting. Uit aluminium krijg je de legeringselementen er door herversmelten niet meer uit, en verdunnen met zuiver metaal kost veel energie en schaadt het milieu.
+ *Complexe recyclage*: sommige materialen moet je terug afbreken tot moleculen of atomen. Thermosets smelten bijvoorbeeld niet meer en vragen pyrolyse (verhitten zonder zuurstof). Dat kan technisch, maar is vaak duurder dan nieuwe polymeren maken.

Daarom zijn ook afvalpreventie (dematerialiseren), een langere levensduur en hergebruik van componenten nodig. Zelfs dan blijft *entropie* spelen: materialen raken steeds meer verspreid en terugwinnen kost steeds meer energie.

=== Case electric car en circulaire economie <sec:case-electric-car-en-circulaire-economie>

De huidige wetgeving mikt vooral op betere recyclage, maar volgens studies vermindert car sharing het grondstofverbruik nog meer. Auto's staan namelijk meer dan 90 % van de tijd stil. Door ze te delen zijn er minder auto's en parkeerplaatsen nodig (@fig:Hoeveelheid-autodelen-in-Vlaanderen).

#figure(
  image("assets/Hoeveelheid-autodelen-in-Vlaanderen.png", width: 9cm),
  caption: [Aantal autodelers in Vlaanderen, 2012-2021 (Circular Flanders, 2023)],
  label: <fig:Hoeveelheid-autodelen-in-Vlaanderen>,
)

== Materialen links met andere challenges <sec:materialen-links-met-andere-challenges>

Grondstoffen hangen samen met de andere challenges (@fig:Materials-links-met-andere-challenges).

#figure(
  image("assets/Materials-links-met-andere-challenges.png", width: 11cm),
  caption: [Raw materials en hun verbanden met de andere global challenges],
  label: <fig:Materials-links-met-andere-challenges>,
)

*Climate en biodiversity.* Het gebruik van grondstoffen heeft een dubbele impact op ons milieu. Productie en afval van materialen geven broeikasgasuitstoot, en voor duurzamere energiesystemen hebben we specifieke en vaak zeldzame materialen nodig. Ecosystemen zijn een bron van hernieuwbare grondstoffen voor een circulaire biobased economie, op voorwaarde dat we ze duurzaam produceren en gebruiken.

*Buildings en mobility.* De bouwsector verbruikt nog altijd het grootste volume aan resources. De impact per kg is misschien niet het hoogst, maar door de enorme volumes is de totale impact wel de grootste. De productie van beton staat al voor ongeveer 8 % van de wereldwijde CO#sub[2]-uitstoot. Duurzame mobiliteit (zoals elektrische voertuigen en hun batterijen) vraagt op haar beurt veel kritische en schaarse materialen.

*Social and economic inequality.* Streven naar een gelijkere wereld doet de vraag naar grondstoffen en productie stijgen, omdat de productie van goederen nodig is om die economische gelijkheid te garanderen.

*Economy.* De economie beïnvloedt ook de beschikbaarheid van grondstoffen, want materiaalprijzen zijn erg volatiel, vooral door economische scarcity, en houden onvoldoende rekening met externalities.

*Food security.* Afval van voedselproductie en -consumptie kan een hernieuwbare grondstof worden in de materiaalcyclus. Gewassen die enkel voor biobased materialen of biobrandstof geteeld worden, kunnen wel concurreren met voedselproductie.

*Energy.* Omdat grondstoffen schaarser worden, is er meer energie nodig om dezelfde hoeveelheid en kwaliteit te winnen. De energie-intensiteit van winning kan dus dienen als maat voor resource depletion. De beperkte beschikbaarheid of productiecapaciteit van bepaalde grondstoffen is bovendien een knelpunt voor de energietransitie. Een circulair gebruik van materialen kan veel energie vragen als we systematische terugwinning met beperkt kwaliteitsverlies nastreven.
