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

Onze levensstijl en economie vragen enorm veel *raw materials*. De wereldwijde vraag is al meer dan 100 miljard ton per jaar en verdubbelt volgens de voorspellingen tegen 2060. In dit hoofdstuk zien we eerst wat raw materials zijn, waar we ze vinden en welke factoren de material demand bepalen. Daarna volgen drie uitdagingen: schaarste van grondstoffen, waste en impact op gezondheid en milieu. Uiteindelijk moeten we ons hele gebruik van grondstoffen herdenken, daarom eindigen we bij de *circular economy*.

=== Grondstoffen (raw materials) <sec:raw-materials>

Onze prosperity is gebouwd op een bijna onbeperkte toegang tot grondstoffen. Een raw material is elke stof of natuurlijke bron die verder wordt verwerkt en nodig is om een product te maken. We vinden raw materials in drie bronnen: de lithosphere (aardkorst), de biosphere (de natuur) en de technosphere (de economie).

*Lithosphere.* Dit zijn onder meer fossiele olie en gas, ijzererts, bauxiet (grondstof voor aluminium), mineralen zoals zand of marmer en lithium brines. Metalen komen in de lithosphere meestal niet zuiver voor maar in een erts (ore). De concentratie verschilt sterk per materiaal, van minder dan 5 g goud per ton gouderts tot 25-65 % ijzer in ijzererts. Ertsen liggen bovendien niet gelijk verdeeld over de wereld maar vaak in enkele grondstofrijke regio's.

*Biosphere.* Dit is biomassa uit de natuur. Van planten komen hout, vlas, katoen en het biobased polymeer polylactic acid (uit maïs). Van dieren komen leer en wol.

*Technosphere.* Dit zijn raw materials uit afval na recycling, ook *secundaire grondstoffen* genoemd. Het aandeel dat we uit afval terugwinnen verschilt sterk per materiaal. Bij lood is het ongeveer 70 %, wat erg goed is, bij lithium minder dan 1 %. Wereldwijd is 88 tot 94 % van de materialen in nieuwe producten nog afkomstig van primaire grondstoffen uit de lithosphere of biosphere.

Daarnaast maken we het onderscheid tussen *hernieuwbare* en *niet-hernieuwbare* grondstoffen en tussen *eindige* en *oneindige* grondstoffen:
- *Hernieuwbaar en oneindig*: lucht, wind, zeewater.
- *Hernieuwbaar maar eindig*: biomassa, drinkwater, vruchtbare grond.
- *Niet-hernieuwbaar en oneindig (overvloedig beschikbaar)*: sommige metalen en mineralen.
- *Niet-hernieuwbaar en eindig*: andere metalen en fossiele brandstoffen.

Onze economie neemt grondstoffen op, verwerkt ze tot producten die een beperkte tijd een functie vervullen en gooit ze daarna weg als waste. Dat lijkt op het metabolisme van het menselijk lichaam, dat voedsel opneemt voor energie en groei en afval uitstoot. Deze dynamiek op het niveau van de economie heet de *industrial metabolism* (@fig:The-industrial-metabolism).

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

Een elektrische auto vraagt andere materialen. De verbrandingsmotor met een katalysator voor de uitlaatgassen (met Pt, Pd en Rh) wordt vervangen door een elektromotor met veel koper en een permanente magneet, meestal van NdFeB (neodymium magnet). De elektriciteit komt meestal uit een Li-ion batterij. Dit roept drie vragen op. Hoeveel jaar hebben we genoeg lithium voor de vraag naar Li-ion batterijen? Is een elektrische auto milieuvriendelijker dan een auto met verbrandingsmotor? En hoe zit het met de recycling van die batterijen? We beantwoorden die vragen in de volgende secties.

== Material demand <sec:material-demand>

Om te begrijpen waarom de vraag naar grondstoffen zo snel stijgt, analyseren we de historische trends en de drie factoren erachter.

=== Trends in material demand <sec:trends-in-material-demand>

De wereldwijde material demand is de voorbije 50 jaar meer dan verdrievoudigd. De wereldbevolking is maar verdubbeld, maar het wereldwijde GDP (gross domestic product) is verviervoudigd. De groei van de laatste 20 jaar ging veel sneller dan die van de dertig jaar daarvoor (@fig:Groei-Laaste-50-jaar). Om te begrijpen waarom, kijken we naar de drijvende factoren.

#figure(
  image("assets/Groei-Laaste-50-jaar.png", width: 8cm),
  caption: [Domestic extraction wereldwijd (miljoen ton), 1970-2018],
  label: <fig:Groei-Laaste-50-jaar>,
)

De material demand hangt af van drie factoren.

+ *Population*, het aantal mensen.
+ *Affluence*, het gemiddelde welvaartsniveau per persoon, meestal uitgedrukt als GDP in dollar per capita.
+ *Technology*, hoe materiaalintensief onze economie is, dus hoeveel kg materiaal we per dollar GDP nodig hebben.

Om de groei in het verleden te begrijpen en die van de toekomst te voorspellen, tellen we de groeivoeten van de drie factoren op. We bekijken ze eerst apart.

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
  caption: [Jaarlijkse groei van het GDP per capita (%)],
  label: <fig:GDP-per-capita-groei>,
)

==== Technology <sec:technology>

De technology-factor is het moeilijkst te voorspellen. We vergelijken daarvoor het GDP per persoon met de material footprint per persoon voor verschillende landen (@fig:capita). Elke cirkel is een land en de grootte van de cirkel is de bevolking. Landen met een hoger GDP hebben ook een hogere material footprint, maar het verband is niet lineair. Hoe hoger het GDP, hoe kleiner de extra material footprint. Landen volgen door de jaren heen ook ongeveer dezelfde curve (@fig:GDP-footprint-1990).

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

Vandaag is het wereldgemiddelde GDP ongeveer 10.000 dollar per persoon en de gemiddelde material demand ongeveer 12 ton per persoon per jaar. Voor elke dollar wereld-GDP is dus 1,2 kg materiaal nodig. In geïndustrialiseerde landen is de material footprint 2 tot 3 keer hoger dan het wereldgemiddelde, maar het GDP is 4 tot 8 keer hoger. Daardoor groeit onze absolute material footprint wel, maar daalt de material footprint per dollar GDP (relative decoupling, zie @sec:decoupling).

Landen die nog industrialiseren doen iets anders. In China groeide de material demand de voorbije 30 jaar zelfs sneller dan het GDP. De overgang van een landelijke naar een geïndustrialiseerde samenleving is erg materiaalintensief, omdat je veel staal en cement nodig hebt voor wegen en gebouwen (@fig:Shanhai-vroeger-vs-nu). Eens je een land als België bent, met overal snelwegen, heb je nog materiaal voor onderhoud nodig, maar veel minder dan voor het bouwen van nieuwe infrastructuur. Op dat punt wordt verdere GDP-groei minder materiaalintensief, bijvoorbeeld doordat de dienstensector een groter deel van de groei inneemt (software, hotel, restaurant, theater). Ook nieuwe technologie vraagt minder materiaal, zoals miniaturisatie van elektronica of 3D-printen van onderdelen die alleen materiaal hebben waar het nodig is.

#figure(
  image("assets/Shanhai-vroeger-vs-nu.png", width: 12cm),
  caption: [Shanghai in 1987 en vandaag],
  label: <fig:Shanhai-vroeger-vs-nu>,
)

=== Alles tezamen en de toekomst <sec:alles-tesamen>

Met de drie factoren verklaren we de groeisnelheden van de laatste 50 jaar (@fig:Factoren-over-de-tijd).

- In 1970-2000 was de groei 2,3 % per jaar. Bevolking (1,7 %) en affluence (1,5 %) groeiden, maar de technology-factor was -0,9 %. De material demand per dollar daalde licht door de servitization van de geïndustrialiseerde landen, die het grootste deel van het wereld-GDP leverden.
- In 2000-2016 was de groei 3,2 % per jaar. De bevolking droeg 1,2 % bij, affluence 1,5 % en technology +0,5 %. Upper-middle income landen zoals China, Brazilië en Zuid-Afrika doorliepen de materiaalintensieve fase van industrialisatie en kregen tegelijk een groter aandeel van het wereld-GDP. Daardoor steeg de material intensity per dollar en versnelde de groei.

#figure(
  image("assets/Factoren-over-de-tijd.png", width: 9cm),
  caption: [Jaarlijkse groeivoet van de materiaalextractie, verdeeld over population, affluence en technology],
  label: <fig:Factoren-over-de-tijd>,
)

Voor de toekomst geldt het volgende. Bevolkingsgroei wordt minder belangrijk. Affluence blijft groeien, omdat iedereen op aarde gelijke kansen moet krijgen. De technology-factor hangt van het land af. China, lange tijd de grootste afnemer van materialen, gaat naar verwachting een minder materiaalintensieve fase in. India en veel Afrikaanse landen krijgen naar verwachting nog een vergelijkbaar materiaalintensieve ontwikkeling. Op basis hiervan verwacht de OECD een verdubbeling van de wereldwijde material demand tegen 2060, dus verdere groei maar niet steeds sneller.

Die verdubbeling is een gemiddelde, want de groei verschilt per materiaal. Materialen voor de energietransitie groeien veel sneller: de vraag naar lithium is in 2050 naar verwachting 20 keer hoger dan vandaag, en ook zeldzame aardmetalen voor magneten groeien sterk.

=== Case electric car <sec:case-electric-car-demand>

Elektrische mobiliteit verhoogt ook de vraag naar nikkel en koper. @fig:Nikkel-vraag-STEPS-SDS toont de verwachte vraag naar nikkel voor de komende decennia in twee scenario's van het International Energy Agency (IEA).

#figure(
  image("assets/Nikkel-vraag-STEPS-SDS.png", width: 11cm),
  caption: [Wereldwijde totale vraag naar nikkel per scenario (STEPS en SDS), in kiloton],
  label: <fig:Nikkel-vraag-STEPS-SDS>,
)

- Het *Stated Policies Scenario (STEPS)* volgt het huidige beleid, namelijk de maatregelen die vandaag gelden en die overheden aangekondigd hebben. Het toont waar dat beleid de energiesector naartoe brengt.
- Het *Sustainable Development Scenario (SDS)* volgt een pad dat de klimaatdoelen van het Akkoord van Parijs volledig haalt, met universele toegang tot energie en veel minder luchtvervuiling. Alle huidige netto-nul-beloftes worden gehaald, met netto-nuluitstoot in 2050 voor geavanceerde economieën, rond 2060 voor China en uiterlijk 2070 voor alle andere landen.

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

*Economische en geopolitieke scarcity.* Sommige ertsen liggen in maar enkele landen (@fig:Waar-raw-materialen-vindbaar-zijn). Lithium komt vandaag vooral uit Bolivia, Chili en Argentinië, kobalt en tantalum uit Centraal- en Zuid-Afrika en zeldzame aardmetalen vooral uit China. Die regio's zijn niet noodzakelijk politiek stabiel, en regionale conflicten kunnen de wereldprijs sterk beïnvloeden. In 2010 gebruikte China een embargo op de export van zeldzame aardmetalen als economisch drukmiddel in het conflict met Japan over de Senkaku-eilanden. De prijs van neodymium, essentieel in windturbines en elektromotoren, steeg tienvoudig in enkele maanden. Daarna stabiliseerde de prijs weer, maar de onzekerheid blijft. Zulke materialen noemen we economically or geopolitically scarce.

#figure(
  image("assets/Waar-raw-materialen-vindbaar-zijn.png", width: 12cm),
  caption: [Waar lithium, kobalt, tantalum en zeldzame aardmetalen vooral gewonnen worden],
  label: <fig:Waar-raw-materialen-vindbaar-zijn>,
)

*Structural scarcity.* Veel exotische elementen voor high-tech toepassingen kunnen niet op zichzelf gemijnd worden. Ze komen in kleine hoeveelheden voor als bijproduct van ertsen van andere metalen, de carrier metals. Indium (schermen) zit vooral in zinkerts, dat 3000 keer meer zink dan indium bevat. Een zinkmijn delft niet meer erts als de vraag naar indium stijgt, omdat dat de zinkprijs doet kelderen. De aanvoer van indium volgt de vraag dus niet en is structurally scarce.

=== Conclusie schaarste materialen <sec:conclusie-schaarste-materialen>

Het antwoord op de vraag of grondstoffen schaars zijn is genuanceerd. In absolute termen zijn de meeste elementen vandaag niet schaars. Door de ongelijke verdeling van ertsen, de monopolies van mijnbouwbedrijven en de structurele scarcity is er wel een groot risico dat sommige elementen op korte termijn erg duur worden. Grondstoffen waren en blijven een oorzaak van conflicten tussen landen. Daarom moeten we de afhankelijkheid van raw materials verminderen, zodat onze economie ook kan draaien zonder een voortdurende aanvoer van grondstoffen van ver weg.


==== Case absolute scarcity <sec:case-absolute-scarcity>

Absolute scarcity is de fysieke uitputting van niet-hernieuwbare grondstoffen. In de reserves zit een bepaalde hoeveelheid die we kunnen winnen, en die raakt na verloop van tijd op. Om te voorspellen hoeveel tijd we nog hebben, vergelijken we de beschikbare reserve $R$ met de jaarlijkse productie of het gebruik $P$.

Als we de huidige reserve delen door het huidige gebruik, dus $R slash P$, krijgen we het aantal resterende jaren. Dit is de *static depletion index*. De vraag naar grondstoffen verandert echter, en stijgt voor de meeste materialen. Houden we rekening met de verwachte verandering van de vraag, dan krijgen we de *dynamic depletion index*. Bij stijgende vraag is die kleiner dan de static index. Bij koper in @fig:Static-and-dynamic-index-copper ligt de dynamic index daarom steeds onder de static index.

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

Hoewel zowel de statische als de dynamische index sinds 1930 steeds enkele decennia aangeven, is koper niet uitgeput geraakt doordat er nieuwe reserves gevonden worden en technologie lagere concentraties winbaar maakt (@fig:All-ore-and-concentration-ore). Dat vraagt wel meer energie bij de productie (slechter voor het milieu) en verhoogt de prijs.

==== Case structural scarcity <sec:case-structural-scarcity>

Structureel schaarse materialen ontstaan vooral als bijproduct van de winning van een ander materiaal. Twee voorbeelden zijn germanium en gallium.

Germanium komt vooral uit sfaleriet, maar zit ook in zilver-, lood- en kopererts. Een andere bron is de vliegas van kolencentrales die op germaniumhoudende kolen draaien. Het wordt gebruikt in optiek en elektronica.

Gallium wordt uitsluitend als bijproduct gewonnen bij de verwerking van ertsen van andere metalen. De belangrijkste bron is bauxiet, het voornaamste erts van aluminium, en kleinere hoeveelheden komen uit sulfidische zinkertsen (met sfaleriet als belangrijkste mineraal). Gallium zit in halfgeleiders voor chips, fotovoltaïsche cellen en laserdiodes.

Deze materialen zijn niet alleen structureel schaars, er is ook geopolitieke schaarste omdat een groot deel van de productie in China gebeurt. In juli 2023 kondigde China exportbeperkingen aan voor bepaalde gallium- en germaniumproducten. Gelukkig kunnen beide mineralen ook elders gewonnen worden.

==== Case economic and geopolitical scarcity <sec:case-economic-and-geopolitical-scarcity>

Prijs en beschikbaarheid van grondstoffen hangen ook af van de economie (vraag en aanbod) en van waar de reserves geopolitiek liggen. Kobalt, dat in lithiumbatterijen voor elektrische voertuigen zit, toont dit. De belangrijkste reserves liggen in het oosten van Congo, een politiek onstabiele regio.

Door de investeringen in elektrische voertuigen steeg de vraag naar kobalt sterk, en omdat de aanvoer onzeker is leggen batterijproducenten grotere voorraden aan, wat de vraag nog verhoogt. Daardoor steeg de kobaltprijs erg sterk (@fig:Kobalt-prijzen, pieken rond 2018 en 2022).

#figure(
  image("assets/Kobalt-prijzen.png", width: 10cm),
  caption: [Kobaltprijs (USD per pond), laatste tien jaar],
  label: <fig:Kobalt-prijzen>,
)

Als reactie breidden mijnbouwbedrijven hun capaciteit uit en nam de gevaarlijke artisanale mijnbouw toe, terwijl batterijen bijna geen kobalt meer nodig hebben. Groter aanbod en kleinere vraagstijging deden de prijs weer dalen.

==== Case electric car and material scarcity <sec:case-electric-car-and-material-scarcity>

De vraag naar sommige metalen stijgt sterk door de snelle opkomst van elektrische voertuigen. De vraag is of die metalen zullen opraken. Neem nikkel voor de batterijen van elektrische voertuigen. Nikkel heeft geen absolute en geen structurele scarcity. Toch volstaat het verwachte aanbod de komende jaren niet om de stijgende vraag te dekken in het SDS-scenario (@fig:Nikkel-supply). Er zijn dus andere maatregelen nodig. Het aanbod verschuift bovendien naar Zuidoost-Azië, wat de economische scarcity kan versterken.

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

Het gebruik van biobased materialen heeft ook nadelen.

- Groeiende biomassa heeft land nodig. Het land waarop je maïs voor PLA-plastic teelt, kan niet voor andere gewassen dienen, dus ontstaat er concurrentie tussen materialen en voedsel.
- Bij te intensief gebruik raakt de bodem uitgeput, en nieuwe teeltgrond heeft impact op de biodiversiteit.
- Landbouw gebruikt fertilizers en pesticides, waardoor de milieu-impact aanzienlijk kan zijn.
- Water en energie zijn nodig. Katoen vraagt bijvoorbeeld veel water, en de meeste gewassen vragen extra energie voor ploegen en oogsten. Sommige nieuwe biobased plastics, zoals polyhydroxyalkanoaten, vragen zelfs meer energie en veroorzaken meer CO#sub[2]-uitstoot dan een gelijkwaardig plastic uit aardolie.

Deze nadelen horen vooral bij de eerste generatie biomassa, en er is een duidelijke evolutie naar de volgende generaties.

#concept(title: "Eerste, tweede en derde generatie biobased materialen")[
  - Eerste generatie komt uit voedselgewassen of planten die enkel voor materiaal geteeld worden, zoals maïs, graan, suikerriet en sojabonen. Dat is intensieve landbouw met pesticides en fertilizers.
  - Tweede generatie gebruikt bijproducten en afval van landbouw, voedingsindustrie en consumptie (bijvoorbeeld notendoppen), waardoor er geen concurrentie met voedsel is.
  - Derde generatie komt uit micro-organismen zoals algen, gisten en mycelium en heeft geen land nodig.
]

Biobased materialen in de plaats van niet-hernieuwbare materialen zijn veelbelovend, maar de impact over de hele levenscyclus moet goed onderzocht worden.

== Afval <sec:afval>

Na materiaalschaarste bekijken we de tweede grote uitdaging van ons grondstoffengebruik: de groeiende afvalberg en de gevolgen van slecht afvalbeheer.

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

Twee afvalstromen krijgen extra aandacht, namelijk elektronisch afval en plastic afval. Industrieel afval bekijken we daarna kort.

==== Elektronisch afval <sec:elektronisch-afval>

Elektronisch afval (e-waste, WEEE) is afval van elektrische en elektronische apparaten zoals computers, gsm's en koelkasten. Het is belangrijk om twee redenen.

- Het bevat toxische stoffen zoals kwik en lood, die ernstige gevolgen voor milieu en gezondheid kunnen hebben als het niet goed beheerd wordt.
- Het bevat waardevolle materialen zoals goud, koper, nikkel, tantalum en gallium die gerecycleerd kunnen worden.

Er wordt jaarlijks ongeveer 54 miljoen ton e-waste geproduceerd. In 2022 werden alleen al zo'n 5,3 miljard smartphones weggegooid. Het is een klein deel van het vaste afval maar een van de snelst groeiende afvalstromen. Het wordt vaak niet correct beheerd en geëxporteerd naar ontwikkelingslanden, waar het op ongecontroleerde en onveilige manieren verwerkt wordt. Het Verdrag van Bazel (Basel Convention) moet zorgen voor een milieuverantwoord beheer en de illegale export naar die landen voorkomen.

==== Plastic afval <sec:plastic-afval>

In 2016 was plastic afval 12 % van al het vaste gemeentelijk afval wereldwijd. Een groot deel eindigt op stortplaatsen, wordt verbrand of wordt slecht beheerd (@fig:Recyclage-plastics).

#figure(
  image("assets/Recyclage-plastics.png", width: 16cm),
  caption: [Aandeel plastic afval per behandelingscategorie, 2019],
  label: <fig:Recyclage-plastics>,
)

Slecht beheer zorgt ervoor dat plastic in het milieu terechtkomt (@fig:Stroom-plastiek-afval). Tussen 1,5 % en 4 % van de wereldwijde plasticproductie (5 tot 13 miljoen ton) belandt in de oceanen. Bijna 80 % van het afval in de oceanen is plastic, en er ligt naar schatting zo'n 30 miljoen ton plastic afval in zeeën en oceanen, nog meer in rivieren. Plastic blijft zeer lang in het milieu en breekt na verloop van tijd af tot microplastics. In 2019 breidde het Verdrag van Bazel zich uit naar plastic afval, met acties om de productie van plastic afval te voorkomen en te beperken en om een milieuverantwoord beheer te garanderen.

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

De huidige trends in afvalproductie en afvalbeheer hebben grote gevolgen voor milieu, maatschappij en economie. Van de meer dan 2 miljard ton afval wordt meer dan 30 % nog niet milieuveilig beheerd. Wereldwijd wordt minder dan 20 % gerecycleerd (13,5 % volgens @fig:Afval-management), ongeveer 11 % verbrand en het meeste gaat naar stortplaatsen of open dumps.

#figure(
  image("assets/Afval-management.png", width: 8cm),
  caption: [Wereldwijde afvalbehandeling en -verwijdering, in procent],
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
    - Vast afval is verantwoordelijk voor 3 % van de wereldwijde broeikasgasuitstoot (@fig:Global-greenhouse-gasses-fval), en zonder verbeteringen stijgt die uitstoot tegen 2050 naar 2,6 miljard ton CO#sub[2]-equivalent. De hoeveelheid hangt af van de samenstelling van het afval en van de behandeling. Organisch afval op stortplaatsen en open dumps produceert bij afbraak een gas van vooral CO#sub[2] en methaan, dat bij slecht beheer in de lucht terechtkomt, terwijl ongecontroleerd verbranden gevaarlijke emissies en fijn stof vrijzet met gezondheidsproblemen als gevolg.
    - Niet-beheerde afbraak van afval kan *leachate* veroorzaken, een gevaarlijke vloeistof die water en bodem verontreinigt. Zo kan drinkwater besmet raken en kunnen ziektes zich verspreiden. De afbraaktijd hangt van de samenstelling af en is bij plastics erg lang (@fig:Plastics-denegeration-time). Luiers en plastic zakken blijven bijvoorbeeld 500 tot 1000 jaar in het milieu. Mensen bij ongecontroleerde stortplaatsen lopen ook risico op aardverschuivingen en branden.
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

Goed afvalbeheer is dus nodig voor milieu en gezondheid, maar er is geen oplossing die overal past. Het hangt af van de beschikbare technologie, het inkomensniveau, de samenstelling van het afval en lokaal geschikte oplossingen. Het is ook erg duur, want het behandelen en opruimen van al het afval dat we produceren kost naar schatting meer dan 200 miljard euro per jaar. Dat vraagt grote investeringen en institutionele, politieke en wettelijke kaders. Uitstoot kan verminderd worden door afvalreductie, betere inzameling, hergebruik van producten, recyclage, beheer van organisch afval en opvang van broeikasgassen.
#grid(
  columns: (1fr, 8.5cm),
  gutter: 1em,
  align: top,
  [
    De Europese Commissie definieerde de *waste hierarchy* als leidraad voor duurzaam en geïntegreerd afvalbeheer (@fig:Afval-hierarchy). Ze rangschikt de opties volgens hun potentieel om milieu-impact en gezondheidsrisico's te beperken en grondstoffen terug te winnen.

    + Prevention staat bovenaan, om afvalproductie te minimaliseren.
    + Is preventie niet mogelijk, dan komen re-use van materialen en componenten.
    + Recycling is de volgende beste oplossing.
    + Als niets hiervan kan, volgt recovery, namelijk energieterugwinning uit afval.
    + Disposal (storten) is de minst gewenste optie en moet zoveel mogelijk beperkt worden.
  ],
  [#figure(
    image("assets/Afval-hierarchy.png", width: 100%),
    caption: [Waste hierarchy van de Europese Commissie],
  ) <fig:Afval-hierarchy>],
)

#examenbox[Je moet de waste hierarchy kunnen uitleggen: de structuur geven en wat ze wil tonen.]

==== Case elektrische auto en afval <sec:case-elektrische-auto-en-afval>

Dankzij een *extended producer responsibility* schema werd in België in 2020 93 % van de afgedankte auto's hergebruikt of gerecycleerd. Elektrische auto's vragen andere technologieën, vooral voor de batterijen: nikkel recycleren kan perfect, maar lithium ligt nog dicht bij nul. Ook met betere lithiumrecyclage komt een grote hoeveelheid af te danken EV's pas binnen 10 tot 20 jaar (@fig:Lithium-recyclage-STEPS).

#figure(
  image("assets/Lithium-recyclage-STEPS.png", width: 13cm),
  caption: [Lithium: potentieel aanbod uit recyclage (links) en effect op de primaire vraag (rechts), STEPS-scenario],
  label: <fig:Lithium-recyclage-STEPS>,
)

== Impacts material lifecycle <sec:impacts-material-lifecycle>

De derde uitdaging is de milieu- en gezondheidsimpact over de hele levenscyclus van grondstoffen. We bekijken eerst het globale overzicht en de broeikasgasuitstoot, en daarna hoe we die impact systematisch meten met een *Life Cycle Assessment* (LCA).

=== Overview impact lifecycle <sec:overview-impact-lifecycle>

In 2019 publiceerde het United Nations Environment Programme (UNEP) de Global Resources Outlook, een analyse van de groeiende negatieve impact van het gebruik van natuurlijke hulpbronnen op milieu en gezondheid. @fig:Deel-globale-impact toont het aandeel in de wereldwijde impact van vier soorten resources (biomass, metals, non-metallic minerals en fossil fuels) op vier categorieën (climate change, particulate matter health, water stress en land-use related biodiversity loss). De impact omvat de winning van de resource en de verwerking tot materialen, brandstoffen en voedsel.

Samen zijn de vier resourcetypes verantwoordelijk voor meer dan 50 % van de wereldwijde broeikasgasuitstoot (zonder klimaatimpact van landgebruik) en voor meer dan 90 % van het biodiversiteitsverlies en de water stress. De belangrijkste drijfveer is landbouw, vooral de voedselconsumptie van huishoudens. Niet in de grafiek zitten effecten zoals eutrofiëring, verzuring, aantasting van de ozonlaag en toxisch afval.

#wrap-figure(
  image("assets/Deel-globale-impact.png", width: 10cm),
  caption: [Wereldwijde impact per resourcetype, resterende economie en huishoudens (UNEP, 2019)],
  label: <fig:Deel-globale-impact>,
)[

- *Biomass* (voedsel, grondstof, energie): bijna 90 % van de water stress, bijna 90 % van het biodiversiteitsverlies door landgebruik en meer dan 30 % van de resourcegerelateerde broeikasgasuitstoot (zonder landgebruikswijziging).
- *Metals*: de impact op klimaat en gezondheid verdubbelde tussen 2000 en 2015, vooral door ijzer- en staalproductie (een vierde van de industriële energievraag) en aluminium. Bij koper en edelmetalen is toxiciteit het grootste probleem.
- *Non-metallic minerals*: meer dan 45 % van de gewonnen massa, maar beperkte impact per categorie. De grootste bijdrage komt van clinker (hoofdbestanddeel van cement), en door de enorme volumes beton is de totale impact toch belangrijk.
- *Fossil fuels* (kolen, olie, aardgas): energie en grondstof voor plastics, verf en farmaceutica, met vooral luchtvervuiling. Centrales zijn duur en gaan lang mee, waardoor overschakelen op minder schadelijke technologieën weinig interessant is.
]

=== Broeikasgassen <sec:broeikasgassen>

Meer dan de helft van alle broeikasgasuitstoot hangt samen met het beheer van materialen. Alleen al voor materiaalproductie steeg de uitstoot van 5 GtCO#sub[2]eq in 1995 naar 11,5 GtCO#sub[2]eq in 2019, en tegen 2060 stijgt ze naar verwachting tot ongeveer 50 GtCO#sub[2]eq.

De grootste bijdrage (linkerkant van @fig:CO2-geaccoceert-met-materialen-) komt van de productie van bulkmaterialen zoals ijzer en staal, cement, kalk en gips, andere mineralen voor bouwproducten, en plastics en rubber. Twee derde van de materialen gaat (rechterkant) naar kapitaalgoederen, waaronder vooral gebouwen en voertuigen.

#figure(
  image("assets/CO2-geaccoceert-met-materialen-.png", width: 13cm),
  caption: [Uitstoot (GtCO2e) van materiaalproductie per materiaal (links) en per eerste gebruik (rechts)],
  label: <fig:CO2-geaccoceert-met-materialen->,
)

*Landen vergelijken.* Tussen 1995 en 2015 bleef de uitstoot voor de productie van materialen die geïndustrialiseerde landen consumeren binnen 2 tot 3 GtCO2eq. De groei komt vooral van ontwikkelende en opkomende economieën. Ontwikkelde landen hebben echter veel zware industrie uitbesteed aan ontwikkelingslanden. Bij een vergelijking van landen zijn er daarom twee perspectieven. Het *production perspective* telt alle materiaal dat in een land geproduceerd wordt. Het *consumption perspective* telt alle materialen die geproduceerd zijn voor de goederen die in een land gebruikt worden, dus ook de uitstoot in het buitenland. Traditioneel gebruikt men enkel het production perspective. Doordat de zware industrie naar ontwikkelingslanden verhuisde, is de impact vanuit het consumption perspective voor ontwikkelde landen meestal (veel) hoger dan vanuit het production perspective, en bij ontwikkelingslanden omgekeerd.

*Cement en staal* hebben een groot aandeel in de broeikasgasuitstoot en hun gebruik blijft stijgen. Er zijn drie manieren om die uitstoot te verlagen.

+ Een deel van de uitstoot komt van de energie voor de productie. Efficiëntere processen en meer hernieuwbare energie verlagen die.
+ Een ander deel hangt samen met het materiaal zelf. Bij cementproductie komt CO2 vrij door een chemisch proces. Bij staalproductie wordt cokes gebruikt om ijzer uit ijzererts te halen, waarbij veel CO2 vrijkomt. Oplossingen zijn andere grondstoffen (waterstof in plaats van cokes bij staal, wat grote investeringen en extra energie vraagt) of CO2 afvangen en opslaan (Carbon Capture Storage, CCS) of elders gebruiken (Carbon Capture and Utilization, CCU).
+ Hergebruik en recyclage van afval, waardoor de vraag naar nieuwe materialen daalt.

*Biobased polymers* nemen CO2 op tot ze weggegooid en verbrand worden, maar de productie van biomassa en de omzetting tot polymeren stoot ook CO2 uit. Die uitstoot hangt sterk af van de gebruikte grondstof. PLA uit maïs heeft bijvoorbeeld een veel grotere broeikasgasuitstoot dan PLA uit suikerriet, en kan vergelijkbaar of groter zijn dan polymeren uit aardolie. Biobased polymers kunnen dus een lagere impact hebben, maar dat moet voor het hele productieproces geëvalueerd worden.

=== Impact meten <sec:impact-meten>

Tot nu was omgevingsimpact een vaag begrip. Om producten en systemen te vergelijken moeten we de impact systematisch kwantificeren en in één waarde kunnen uitdrukken. Daarvoor bekijken we eerst welke soorten impact er zijn en hoe we ze meten.

Vraag je mensen wat voor hen belangrijk is, dan noemen ze impacts van verschillende aard. Daarom splitsen we in drie *endpoint indicators* (*schadecategorieën*).

+ *Human health* gaat over de gezondheid van mensen. Die meten we met DALY's (Disability Adjusted Life Years). Een DALY houdt niet alleen rekening met of iemand leeft, maar ook met de kwaliteit van het leven, dus ook ziektes tellen mee. Het is het aantal verloren jaren in goede gezondheid door een bepaalde impact.
+ *Biodiversity* gaat over de gezondheid van andere soorten (flora en fauna). Dat meten we met de PDF (Potentially Disappeared Fraction of species), uitgedrukt per oppervlakte-eenheid per jaar ($"m"^(-2) dot "jaar"^(-1)$).
+ *Resource depletion* gaat over materialen die voor toekomstige generaties minder beschikbaar zijn. Neem koper. Als het opraakt, komt onze strategie om de maatschappij te elektrificeren in gevaar. We meten het met de kost om materiaal te vervangen. Moet je dieper graven en zijn de concentraties lager, dan stijgt de marginale kost om een verloren kilogram koper te vervangen door een nieuw gewonnen kilogram. Het is dus een monetaire maat voor de extra inspanning.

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

+ *Goal and scope* bepaalt wat binnen en buiten de studie valt.
+ *Inventory* verzamelt alle inputs en outputs, wat maanden tot jaren kan duren.
+ *Impact analysis* bepaalt hun bijdrage aan de impact categories.
+ *Interpretation* haalt eruit wat we leren voor het gebruik in de figuur. Voor marketing schrijft de standaard een externe auditor voor.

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

- Er gaan product materials (en processen) in, en er komt een product uit, soms met een nuttig byproduct. Je moet bepalen hoe je de impact over product en byproduct verdeelt.
- Er zijn inputs van energie en process consumables.
- Er zijn ongewenste outputs, namelijk emissions en waste streams.
- Sommige stromen gaan via recycling terug naar het proces.

Bij een steady state systeem moet de massabalans kloppen. Daarna bepaal je hoe elke stroom bijdraagt aan de midpoint categorieën.

#figure(
  image("assets/LCA-analysis.png", width: 11cm),
  caption: [Inventory van een proces met inputs (product materials, energy, process consumables) en outputs (product, byproduct, emissions, waste streams), met recycling],
  label: <fig:LCA-analysis>,
)

==== Normalisatie en weging <sec:normalisatie-en-weging>

Na de impact analysis hebben we impacts op human health, biodiversity en resource depletion. Ze zijn van een totaal andere aard en hebben verschillende eenheden. Om ze te vergelijken, moeten we ze op dezelfde schaal brengen, en dat doen we met *normalisatie*. De vraag is welke referentie je neemt. Dat kan de gemiddelde impact van een Europeaan zijn, of van een wereldburger. Het hangt ook af van welke data beschikbaar zijn.

Zijn alle impact categories even belangrijk? Nee, normaliseren betekent niet dat ze evenveel wegen. Wat belangrijk is, verschilt per persoon. Mensen zijn statistisch in clusters ingedeeld en daarvoor zijn gewichtsfactoren (*weight factors*) beschikbaar, maar de clusters komen niet overeen. Je moet een keuze maken, en wat je kiest, is vatbaar voor kritiek (@fig:Schaaloverweging). Er is geen objectieve uitkomst.

#figure(
  image("assets/Schaaloverweging.png", width: 8cm),
  caption: [Weging van de drie endpoints (ecosystem health, resources, human health) in een driehoek, hier met een voorbeeldkeuze van 40 %, 20 % en 40 %],
  label: <fig:Schaaloverweging>,
)

De impact assessment tot de midpoints is vrij goed gedocumenteerd en wetenschappelijk correct. Naar de endpoints toe wordt ze onzekerder, en de gewogen combinatie van de drie endpoints is erg subjectief. ISO 14040 laat die optioneel en raadt aan om de onderliggende data te bewaren, omdat die de eigenlijke wetenschappelijke basis zijn.

==== Case electric car en LCA <sec:case-electric-car-lca>

Er is veel discussie of elektrische voertuigen (EV's) milieuvriendelijker zijn dan voertuigen met een verbrandingsmotor (ICEV's). De conclusie hangt sterk af van de system boundaries en van de impacts die je meeneemt.

Het doel van de overstap naar EV's is minder broeikasgasuitstoot. Dat blijkt ook zo, zelfs als je de productie van de auto's en batterijen meetelt (@fig:Impact-elektrische-auto). Het hangt af van de bron van de elektriciteit. Het voordeel is groter als de verbruikte energie een lage CO2-footprint heeft, zoals in Zweden of Frankrijk.

#figure(
  image("assets/Impact-elektrische-auto.png", width: 12cm),
  caption: [Life cycle emissions (gCO2eq/km) van een benzineauto en een EV per land: -37 % in het slechtste geval tot -83 % in het beste geval (T&E, 2022)],
  label: <fig:Impact-elektrische-auto>,
)

Tegelijk draagt de productie van batterijen sterk bij aan andere impacts, zoals human toxicity en ecotoxicity. Daardoor is de impact in die categorieën volgens de huidige stand van de techniek groter voor EV's dan voor ICEV's (@fig:Vergelijking-impact-elektrische-autos).

#figure(
  image("assets/Vergelijking-impact-elektrische-autos.png", width: 12cm),
  caption: [Genormaliseerde impact van de productie van ICEV's en BEV's in zes impact categories, met het aandeel van de batterij (EEA, 2018)],
  label: <fig:Vergelijking-impact-elektrische-autos>,
)

== Circulaire economie <sec:circulaire-economie>

Nu we de schaarste, de afvalberg en de levenscyclusimpact kennen, bekijken we hoe we ons grondstoffengebruik fundamenteel kunnen omvormen via decoupling en de circulaire economie.

=== Decoupling <sec:decoupling>

Onze moderne maatschappij heeft steeds meer resources nodig, terwijl de hoeveelheid beperkt is. Daarom stelden de VN en de Europese Commissie voor om het resourcegebruik los te koppelen van de economische groei.

#concept(title: "Decoupling")[
  Decoupling betekent dat de nood aan resources niet meer meegroeit met de economie (*resource decoupling*).

  Groeit de nood aan resources trager dan de economie, dan is er *relatieve decoupling*, zoals bij de material footprint per dollar GDP in geïndustrialiseerde landen. Daalt de nood aan resources terwijl de economie groeit, dan is er *absolute decoupling*. Neemt tegelijk de milieu-impact af, dan spreken we van *impact decoupling* (tweeledige ontkoppeling).
]

#figure(
  image("assets/Decoupling.png", width: 11cm),
  caption: [Resource decoupling (resource use groeit trager dan GDP) en impact decoupling (environmental impact daalt), UNEP 2011],
  label: <fig:Decoupling>,
)

Of dit gebeurt, bekijken we met de grootte van de economie via het GDP (Gross Domestic Product) en de resourcenood via de domestic material consumption (DMC). In Europa groeit de economie licht terwijl de DMC daalt of stabiel blijft (@fig:DMC-en-GDP). Globaal groeit de DMC sneller dan het GDP, dus is er helemaal geen decoupling.

#figure(
  image("assets/DMC-en-GDP.png", width: 11cm),
  caption: [DMC en GDP in Europa en wereldwijd, 2000-2015 (index 2000 = 100)],
  label: <fig:DMC-en-GDP>,
)

Is de Europese economie dan gewoon veel efficiënter? Niet per se, want de DMC telt enkel de materialen die in het land gewonnen of rechtstreeks geïmporteerd worden, min de geëxporteerde materialen. De grondstoffen die op andere continenten nodig waren om de geïmporteerde producten te maken, tellen niet mee. De *material footprint* per capita lost dit op, omdat die ook die productie in het buitenland meetelt (@fig:Material-footprint-per-capita). Hoge-inkomenslanden hebben een grote material footprint (hoger dan hun DMC) met een minder duidelijke groei, en lage-inkomenslanden hebben een lagere footprint (lager dan hun DMC) doordat veel productie naar het buitenland verschoof.

#figure(
  image("assets/Material-footprint-per-capita.png", width: 15cm),
  caption: [DMC per capita (links) en material footprint per capita (rechts) per inkomensgroep (UNEP, 2019)],
  label: <fig:Material-footprint-per-capita>,
)

Decoupling is een goed concept, maar op dit moment is er geen decoupling tussen de economie en de resourcenood.

=== Circular economy <sec:circular-economy>

Hoe gaan we beter om met resources als er weinig van zijn? Een circular economy staat tegenover de lineaire economie, waarin grondstoffen gewonnen, verwerkt, gebruikt en dan weggegooid worden (mined, processed, used, waste). De lineaire economie put grondstoffen onbeperkt uit, verwerkt ze inefficiënt met veel schade voor het milieu, gebruikt ze kort en dumpt ze dan als afval. Een circular economy belooft geen verdere uitputting en milieuschade.

#concept(title: "Circular economy")[
  Een circular economy is een economie waarin de waarde van materialen zo lang mogelijk gemaximaliseerd en bewaard wordt. De input van nieuwe materialen en hun consumptie zijn minimaal, afvalproductie is minimaal en de negatieve milieu-impact is verminderd over de hele levenscyclus van materialen.
]

Het gaat dus om het bewaren van de maatschappelijke waarde van materiële goederen. Dat is een ander denkkader dan nu, waarin we vooral op transacties mikken en zoveel mogelijk kopen en verkopen. In een circular economy is het doel om te behouden wat er is, zo lang en zo goed mogelijk.

Om te weten welke strategieën bijdragen, vragen we hoe we comfortabel kunnen leven en onze behoeften kunnen vervullen met een drastisch lagere nood aan nieuwe grondstoffen en een drastisch lagere impact. Behoeften zoals mobiliteit, wonen en communicatie vervullen we meestal met materiële goederen (auto's, huizen, smartphones). Daarom stellen we drie vragen.

+ Kunnen we dezelfde behoefte met minder producten vervullen? Dat kan door producten langer te gebruiken, met een langere levensduur dankzij makkelijkere herstelling en door hergebruik. Het product wordt dan meer gebruikt per exemplaar, op vier manieren:
  - *makkelijkere herstelling*: een defect product blijft in gebruik;
  - *hergebruik*: een ander gebruikt het product verder;
  - *product sharing*: je deelt de stilstaande tijd met anderen of leent het enkel als je het nodig hebt, zoals bij car sharing;
  - *servitisation*: een nieuw businessmodel dat dit ondersteunt.
+ Kunnen we dezelfde of gelijkaardige producten met minder materiaal maken? Dat kan met ecodesign van producten, en met process intensification om afval tijdens de productie te verminderen. Ook door componenten van een afgedankt product terug te winnen en te remanufacturen (refurbishing) besparen we materiaal.
+ Kunnen we de input van nieuwe grondstoffen verminderen en vervangen door duurzamere, hernieuwbare of gerecycleerde grondstoffen?

Veel mensen denken bij circular economy vooral aan recycling. Het is de meest gebruikte strategie, en veel wetgeving, onderzoek en innovatie gaat over meer en betere recyclage. Toch is het de laatste optie van de strategieën. Het is beter om materiaal niet te moeten wegdoen, of het moment van wegdoen zo lang mogelijk uit te stellen, omdat het doel is om waarde te bewaren.

Het verschil tussen een lineaire en circulaire economie zie je aan het voorbeeld van een T-shirt. In de lineaire economie koop ik een katoenen T-shirt volgens de laatste mode, en gooi ik het weg zodra de mode verandert. De productie en verwerking van katoen zijn erg schadelijk voor het milieu. In de circulaire economie koop ik een shirt van lokaal geteelde hennep, leen ik er voor een gelegenheid een in een clothing library, laat ik defecten herstellen en verkoop of ruil ik het tweedehands. Als het te versleten is, wordt het poetsdoek (de knopen hergebruik ik) en uiteindelijk textielrecyclage (@fig:Circulaire-economie-T-shirt).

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

Recycleren lijkt een eenvoudige oplossing voor beperkte grondstoffen. Dreigt koper op te raken, dan winnen we het gewoon terug op het einde van de levensduur van onze producten. Een EV bevat tot 80 kg koper, dus die terugwinning kan ook winstgevend zijn. Dat beeld is te simpel om meerdere redenen.

+ *Dissipation*. Door slijtage verspreiden we kleine hoeveelheden materiaal over grote oppervlakken, waardoor we ze niet efficiënt kunnen terugwinnen. In het beste geval verliezen we waardevolle materialen, in het slechtste geval ontstaan toxiciteitsproblemen, want zware metalen in de bovenste lagen van onze leefomgeving zijn niet verenigbaar met een gezond leefmilieu.
+ *Lage concentratie*. De concentraties van materialen in producten zijn soms zo laag dat scheiden economisch niet haalbaar is. Laptops en tablets bevatten bijvoorbeeld dunne coatings van indium-tinoxide als transparante geleidende laag in de schermen. Het zeldzame metaal recycleren kan technisch misschien, maar tegen zo'n hoge kost dat de recyclagekost even groot wordt als de verkoopprijs van het oorspronkelijke product. De marktwaarde van het metaal is dus geen basis voor systematische terugwinning.
+ *Materiaaldegradatie*. Materialen veranderen telkens ze hergebruikt worden. Bij polymeren worden de ketens korter bij elke herversmelting. Bij aluminium kun je legeringselementen toevoegen maar niet door herversmelten verwijderen. Zout en peper toevoegen aan een gerecht is makkelijker dan ze eruit halen. De concentratie van legeringselementen in lichte legeringen zoals aluminium of magnesium verlagen betekent verdunnen met nieuw, zuiver metaal, en dat kost veel energie en doet veel milieuschade.
+ *Complexe recyclage*. Voor veel materialen betekent recyclage teruggaan naar de basismoleculen of zelfs atomen. Thermosets kunnen niet herversmolten worden maar moeten via processen zoals pyrolyse afgebroken worden tot de chemische basisstoffen. Dat kan technisch, maar is vaak economisch niet haalbaar, omdat nieuwe polymeren veel goedkoper zijn dan recyclaten die uit thermosets heropgebouwd zijn.

Daarom vullen afvalpreventie (door functionaliteit te dematerialiseren), verlenging van de levensduur en hergebruik van componenten de systematische recyclage aan. Zelfs met al deze maatregelen blijft *entropie* een rol spelen, want materialen verspreiden zich in steeds lagere concentraties en vragen steeds meer energie om ze beschikbaar te maken voor nieuwe producten.

=== Case electric car en circulaire economie <sec:case-electric-car-en-circulaire-economie>

De huidige wetgeving richt zich vooral op meer recyclage van auto's en op innovatie voor betere recyclage van batterijen en elektromotoren. Er zijn echter meer strategieën om de circulariteit van EV's te verbeteren.

Een daarvan is car sharing als nieuw circulair businessmodel. Auto's staan meer dan 90 % van de tijd stil, dus er is veel tijd voor een andere bestuurder. Omdat auto's intensiever gebruikt worden, zijn er minder auto's en parkeerplaatsen nodig. Studies tonen dat de mogelijke vermindering van het grondstofverbruik groter is dan bij betere recyclage. In Vlaanderen groeide het aantal autodelers van ongeveer 7000 in 2012 tot ruim 80 000 in 2021 (@fig:Hoeveelheid-autodelen-in-Vlaanderen).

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

*Buildings en mobility.* De bouwsector verbruikt nog altijd het grootste volume aan resources. De impact per kg is misschien niet het hoogst, maar door de enorme volumes is de totale impact wel de grootste. De productie van beton staat al voor ongeveer 8 % van de wereldwijde CO2-uitstoot. Duurzame mobiliteit (zoals elektrische voertuigen en hun batterijen) vraagt op haar beurt veel kritische en schaarse materialen.

*Social and economic inequality.* Streven naar een gelijkere wereld doet de vraag naar grondstoffen en productie stijgen, omdat de productie van goederen nodig is om die economische gelijkheid te garanderen.

*Economy.* De economie beïnvloedt ook de beschikbaarheid van grondstoffen, want materiaalprijzen zijn erg volatiel, vooral door economische scarcity, en houden onvoldoende rekening met externalities.

*Food security.* Afval van voedselproductie en -consumptie kan een hernieuwbare grondstof worden in de materiaalcyclus.

*Energy.* Omdat grondstoffen schaarser worden, is er meer energie nodig om dezelfde hoeveelheid en kwaliteit te winnen. De energie-intensiteit van winning kan dus dienen als maat voor resource depletion. De beperkte beschikbaarheid of productiecapaciteit van bepaalde grondstoffen is bovendien een knelpunt voor de energietransitie. Een circulair gebruik van materialen kan veel energie vragen als we systematische terugwinning met beperkt kwaliteitsverlies nastreven.
