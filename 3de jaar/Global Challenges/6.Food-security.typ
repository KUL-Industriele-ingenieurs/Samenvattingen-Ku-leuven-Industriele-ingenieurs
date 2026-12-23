#import "../../school-template.typ": *

= Food security <ch:food-security>

== Introduction <sec:introduction-food-security>

Voedselzekerheid betekent dat we nu en in de toekomst gezond eten: niet te weinig, niet te veel en goed in balans.

In deze module bespreken we dit:
- *Uitdagingen*: food gap, yield gap en crises
- *Omgevingsimpact*: land, water, broeikasgassen en nutriënten
- *Duurzame landbouw*: meer opbrengst, plantenbescherming en minder nutriëntenverlies
- *Duurzame consumptie*: gezondheid, omgeving en voedselverspilling

=== Definitie voedselzekerheid <sec:definitie-voedselzekerheid>

Voedselzekerheid is veel breder dan honger of ondervoeding. De Indiase econoom en filosoof Amartya Sen toonde in de jaren '80 al aan dat mensen voedselonzeker kunnen zijn in regio's waar genoeg voedsel beschikbaar is. De VN verfijnden zijn werk op de eerste World Food Summit (1996) tot de volgende definitie.

#concept(title: "Voedselzekerheid (VN-definitie)")[
  _Food security exists when all people, at all times, have physical and economic access to sufficient, safe and nutritious food that meets their dietary needs and food preferences for an active and healthy life._
]

Je kunt rijk zijn en een supermarkt om de hoek hebben en toch voedselonzeker zijn, omdat je erg ongezond eet. Hetzelfde geldt als je glutenintolerant bent en niet genoeg budget hebt voor geschikt voedsel. Bovendien kunnen te veel mensen gezond voedsel gewoon niet betalen.

Toch is er op lange termijn ook vooruitgang geboekt. Zoals @fig:Hongersnood-over-de-tijd toont, daalt het aantal doden door hongersnood sinds 1900, hoewel de wereldbevolking in de 20e eeuw groeide van minder dan 2 naar meer dan 6 miljard.

#figure(
  image("assets/Hongersnood-over-de-tijd.png", width: 11cm),
  caption: [Doden door hongersnood per decennium sinds 1900, per regio],
  label: <fig:Hongersnood-over-de-tijd>,
)

De hoge aantallen in Europa in die eeuw komen door oorlog. Vandaag zit het grootste probleem in Afrika, vooral in Sub-Sahara-Afrika, en in het Midden-Oosten. De oorzaken zijn burgeroorlogen en anarchie, en opbrengstverlies door klimaatverandering, omdat droogte en overvloedige regen oogsten vernietigen en vee doden. Daar komt in Sub-Sahara-Afrika extreme armoede bovenop.

In 2015 namen alle VN-lidstaten de 2030 Agenda for Sustainable Development aan, met 17 Sustainable Development Goals (SDG's). Doel 2 is _End hunger, achieve food security and improved nutrition and promote sustainable agriculture_, en @fig:nummer-van-ondervoeden toont hoe dicht we bij dat doel zitten.

#figure(
  image("assets/nummer-van-ondervoeden.png", width: 11cm),
  caption: [Ondervoeding in % van de wereldbevolking en in miljoen mensen, met projectie tot 2030],
  label: <fig:nummer-van-ondervoeden>,
)

In 2005 was 12,6 % van de wereldbevolking ondervoed (825,6 miljoen mensen). Dat daalde tot 8,6 % in 2014 en 8,9 % in 2019. De projectie voor 2030 is 9,8 % of 841,4 miljoen mensen, dus SDG 2 (zero hunger) wordt niet gehaald.

Vier ontwikkelingen komen samen en ondermijnen de voedselzekerheid wereldwijd: conflicten, de COVID-pandemie, klimaatverandering en groeiende ongelijkheid. Daardoor lijdt 1 op de 10 mensen honger en heeft bijna 1 op de 3 geen regelmatige toegang tot voldoende voedsel. Stijgende voedselprijzen treffen zowel het Zuiden als het Noorden.

Voedselzekerheid gaat ook verder dan hongersnood. Bij kinderen jonger dan 5 jaar onderscheiden we drie vormen van malnutrition (slechte voeding), samengevat in @fig:Ondervoeding-in-kinderen:
- *Stunting*: het kind is te klein voor zijn leeftijd, het grootste probleem (144 miljoen kinderen)
- *Wasting*: het kind is te mager voor zijn lengte (47 miljoen)
- *Overgewicht* (38 miljoen)

#figure(
  image("assets/Ondervoeding-in-kinderen.png", width: 10cm),
  caption: [Ondervoeding bij kinderen onder 5 jaar: stunting (144 miljoen), wasting (47 miljoen), overgewicht (38 miljoen)],
  label: <fig:Ondervoeding-in-kinderen>,
)

Een kind met overgewicht kan ook ondervoed zijn, omdat het niet de juiste voeding krijgt voor een gezond leven. Ongezond eten is vaak goedkoper en makkelijker dan gezond eten. Het leidt tot ziektes zoals obesitas, diabetes type 2, hart- en vaatziekten en lever- en nierziekten. Overconsumptie wordt dus steeds belangrijker om aan te pakken, zowel in het Zuiden als in het Noorden.

==== Overgewicht <sec:overgewicht>

Gewicht wordt geclassificeerd met de Body Mass Index (BMI). Overgewicht begint bij een BMI boven 25, obesitas bij een BMI boven 30. Overgewicht ontstaat doordat mensen meer eten dan ze nodig hebben. Daardoor hangen de dagelijkse calorie-inname per persoon en overgewicht en obesitas duidelijk samen (@fig:Kaloie-inname-en-BMI).

#figure(
  image("assets/Kaloie-inname-en-BMI.png", width: 12cm),
  caption: [Verband tussen dagelijkse calorie-inname en BMI],
  label: <fig:Kaloie-inname-en-BMI>,
)

In de Verenigde Staten is de situatie het meest alarmerend, met meer dan 70 % van de bevolking met overgewicht. Wereldwijd zijn er meer mensen met overgewicht dan met ondergewicht.


== Challenges voor voedselzekerheid <sec:challenges-voedselzekerheid>

Er zijn drie grote uitdagingen om wereldwijde voedselzekerheid te bereiken.
+ *Productie verhogen*: genoeg voedsel voor een groeiende bevolking
+ *Klimaatverandering*: beïnvloedt voedselproductie en wordt er zelf door beïnvloed
+ *Socio-economische duurzaamheid*: eerlijke prijs voor iedereen in de voedselketen

Zijn we niet gewoon met te veel mensen op aarde? Om dat te beoordelen vergelijken we de voedselproductie met de bevolkingsgroei. Sinds 1960 is de wereldbevolking meer dan verdubbeld, van 3 miljard naar bijna 8 miljard. Tegelijk groeiden de productiviteit en de productie van voedsel nog sneller (@fig:Voedselproductie-in-relatie-met-populatiegroei). Van 1961 tot 2021 steeg de graanproductie met 240 % en de yield met 200 %, terwijl de bevolking met ongeveer 150 % groeide.

#figure(
  image("assets/Voedselproductie-in-relatie-met-populatiegroei.png", width: 11cm),
  caption: [Graanproductie, yield, bevolking en landgebruik sinds 1961],
  label: <fig:Voedselproductie-in-relatie-met-populatiegroei>,
)

Toch is er urgentie, omdat de bevolking blijft groeien. Met de huidige bevolkingsgroei verwachten we tegen 2050 een food gap van 56 % (@fig:Food-gap). In 2010 hadden we ongeveer 13000 biljoen (10#super[12]) calorieën per jaar nodig om de wereld te voeden, tegen 2050 moeten we meer dan 20000 biljoen calorieën produceren.

#figure(
  image("assets/Food-gap.png", width: 11cm),
  caption: [Food gap van 56 % tegen 2050 (biljoen calorieën per jaar)],
  label: <fig:Food-gap>,
)

Dat is alleen haalbaar als we sterk investeren in de productiviteit van voedsel. Produceren we niet genoeg meer per hectare, dan hebben we meer hectares nodig. De *land gap* is het verschil tussen de oppervlakte die we in 2050 nodig hebben en het landbouwland van 2010.

Hoe groot die extra oppervlakte is, hangt af van hoe de yield (opbrengst per hectare) evolueert. We vergelijken twee scenario's (@fig:Land-gap):

- *Business-as-usual*: de yields blijven stijgen zoals nu, zodat er bijna 600 Mha (miljoen hectare) extra nodig is, de land gap
- *Geen productiviteitswinst*: de yields blijven op het niveau van 2010, 3200 Mha extra nodig, meer dan 3 keer de oppervlakte van de VS

#figure(
  image("assets/Land-gap.png", width: 12cm),
  caption: [Extra landbouwgrond tegen 2050 per scenario; land gap 593 Mha],
  label: <fig:Land-gap>,
)

Landbouwgrond uitbreiden is geen optie, dus moeten we de productiviteit verhogen op het land dat er al is. In sommige regio's is dat erg moeilijk, maar in andere, zoals Oost-Europa en Afrika, kunnen betere technologie en een goede balans aan inputs de productiviteit sterk verhogen. Klimaatverandering heeft wel een effect op de yield, en dat effect verschilt per regio (@fig:Impact-van-klimaatsverandering-op-landbouw). Het is het zwaarst in het Zuiden.

#figure(
  image("assets/Impact-van-klimaatsverandering-op-landbouw.png", width: 16cm),
  caption: [Verwachte graanyieldverandering per regio bij 3 °C opwarming],
  label: <fig:Impact-van-klimaatsverandering-op-landbouw>,
)

Ook de consument speelt een rol. Er is overconsumptie, vooral in het Noorden, en vandaag zijn 2 miljard mensen te zwaar. Dat zet druk op de gezondheid van individuen, op de sociale zekerheid en op het milieu. We voeren dus een strijd tegen honger en tegelijk tegen overconsumptie. Sommige uitdagingen vragen technologische innovatie, andere sociale innovatie.

=== Food gap <sec:food-gap>

Of we genoeg voedsel kunnen produceren hangt af van de bevolkingsgroei en van de oppervlakte die voor landbouw beschikbaar is.

==== Populatiegroei in relatie met voedselproductie <sec:populatiegroei-voedselproductie>

De wereldbevolking stijgt de komende 30 jaar met 2 miljard, van 7,7 miljard naar 9,7 miljard in 2050. Rond 2100 piekt ze bij bijna 11 miljard (10,9 miljard) (@fig:Populatiegroei-tegen-2100).

#figure(
  image("assets/Populatiegroei-tegen-2100.png", width: 12cm),
  caption: [Wereldbevolking van 1700 tot 2100 en jaarlijks groeipercentage],
  label: <fig:Populatiegroei-tegen-2100>,
)

Slechts 29 % van het aardoppervlak is land, en daarvan is 71 % bewoonbaar. De helft van dat bewoonbare land, ongeveer 51 miljoen km² of 5100 Mha, gaat naar landbouw (@fig:Landgebruik-voor-voedselproductie). Daardoor blijft er maar 37 % over voor bos en 11 % voor struikgewas en grasland. Van het landbouwland gaat 77 % naar livestock (dieren en veevoeder), en slechts 23 % naar gewassen voor rechtstreekse menselijke consumptie (@fig:Landgebruik-voor-voedselproductie). Die 77 % levert maar 18 % van de wereldwijde calorieën en 37 % van de proteïne.

#figure(
  image("assets/Landgebruik-voor-voedselproductie.png", width: 12cm),
  caption: [Wereldwijd landgebruik voor voedselproductie],
  label: <fig:Landgebruik-voor-voedselproductie>,
)

#wrap-figure(
  image("assets/Esther-en-thomas-hypthese.png", width: 7cm),
  caption: [Malthus (1798) en Boserup (1960)],
  label: <fig:Esther-en-thomas-hypthese>,
)[


De 3200 Mha extra zonder productiviteitswinst is meer dan drie keer het oppervlak van de VS of bijna alle grond die nu met bos bedekt is.

Zo'n probleem is niet nieuw, en er bestaan twee tegengestelde verwachtingen. De Engelse econoom Thomas Malthus voorspelde eind 18e eeuw dat de landbouwproductie de exponentiële groei van de bevolking niet zou bijhouden. De Deense econome Esther Boserup stelde dat een groeiende bevolking de intensiteit van de voedselproductie opdrijft: wie tegen zijn grenzen botst, wordt gedwongen innovatief te zijn.

De data van de afgelopen decennia geven Boserup gelijk (@fig:Esther-en-thomas-hypthese). Sinds 1961 groeide de graanproductie veel sneller dan de bevolking (@fig:Voedselproductie-in-relatie-met-populatiegroei). Landgebruik speelde daarbij een kleine rol omdat vooral de yield steeg.
]


Die stijging komt door de Green Revolution (de derde landbouwrevolutie, tussen 1950 en eind jaren 1960). Ze berustte op een geoptimaliseerd gebruik van kunstmest, pesticiden en irrigatie en op veredelingsprogramma's voor gewassen met een hoge yield. De grote bevolking in 2050 kan dus een food gap veroorzaken, maar in zulke situaties volgen meestal innovaties die de productiviteit verhogen.


=== Yield gap <sec:yield-gap>

De yield gap is het verschil tussen de opbrengst die mogelijk is met optimaal gewasbeheer en de opbrengst die boeren in werkelijkheid halen. Ze toont dus hoeveel productiepotentieel onbenut blijft. Oorzaken van de yield gap:
- beperkte toegang tot verbeterd zaad
- te weinig kunstmest en irrigatie
- plagen en ziektes
- minder goede landbouwpraktijken

Maatregelen om de yield gap te verkleinen:
- betere landbouwinfrastructuur
- toegang tot moderne technologie en kennis
- duurzame landbouwpraktijken
- onderzoek naar productieve en weerbare graanrassen

In 2018 haalden de Verenigde Staten \~8,7 ton graan per hectare en Frankrijk \~6,9 ton (@fig:Yield-vergroting-van-verschillende-landen). Mali haalde slechts \~1,8 ton en Rwanda \~1,4 ton.

#figure(
  image("assets/Yield-vergroting-van-verschillende-landen.png", width: 10cm),
  caption: [Graanyield in ton per hectare van 1961 tot 2018 voor zeven landen],
  label: <fig:Yield-vergroting-van-verschillende-landen>,
)

Zulke verschillen veroorzaken voedselonzekerheid, armoede en economische instabiliteit. Ontwikkelingslanden hebben bovendien meestal een hogere bevolkingsgroei. Samen met de yield gap vergroot dat de food gap. In die landen zou dat een grote uitbreiding van het landbouwland vragen. Sluiten we de yield gaps, vooral in Sub-Sahara-Afrika, dan blijft het verlies aan habitat beperkt (@fig:landbouw-expansie-in-verschillende-scenarios). Als alle maatregelen samen worden toegepast, zou zelfs historisch habitat kunnen terugkeren.

#figure(
  image("assets/landbouw-expansie-in-verschillende-scenarios.png", width: 11cm),
  caption: [Verwacht habitatverlies tegen 2050 door uitbreiding van akkerland, per scenario],
  label: <fig:landbouw-expansie-in-verschillende-scenarios>,
)


=== Shocks en crises in relatie met voedselproductie <sec:shocks-en-crises-voedselproductie>

Voedselsystemen zijn kwetsbaar voor shocks en stresses, zoals droogte, COVID-19 en geopolitieke spanningen. Daarom groeit de aandacht voor de *resilience* (veerkracht) van het voedselsysteem. De Russische invasie van Oekraïne (2022) verstoorde de aanvoer van voedsel (tarwe, maïs, zonnebloempitten) en kunstmest sterk. Daardoor steeg de prijs van synthetic fertilizers en werd vooral de armere bevolking in het Zuiden getroffen.


== Impact van landbouw op de omgeving <sec:impact-landbouw-omgeving>

Voedsel produceren voor miljarden mensen laat een zware ecologische voetafdruk achter. De vier grootste milieu-impacten van landbouw zijn landgebruik, zoetwateronttrekking (freshwater withdrawals), greenhouse gas emissions en nutrient emissions, die onder andere eutrophication veroorzaken.

=== Landgebruik en biodiversiteit <sec:overview-impact-landbouw>

De helft van het bewoonbare land gaat naar landbouw, wat een grote impact heeft op de biodiversiteit. @fig:Biodiversiteitsverlies toont de directe drivers van biodiversiteitsverlies op land, in zoet water en op zee. Landgebruiksverandering voor landbouw en direct exploitation (visserij, houtkap en jacht) veroorzaken samen 50 % van het verlies.

#figure(
  image("assets/Biodiversiteitsverlies.png", width: 12cm),
  caption: [Drivers van biodiversiteitsverlies (IPBES)],
  label: <fig:Biodiversiteitsverlies>,
)

=== Waterverbruik <sec:waterverbruik-landbouw>

Landbouw neemt 70 % van de wereldwijde zoetwateronttrekking voor zijn rekening. Vlees, vooral rundvlees, vraagt over de hele keten veel meer water per ton dan de meeste vruchten, groenten en akkerbouwgewassen. Rundvlees, noten en schapen- of geitenvlees vragen het meeste water (@fig:Watergebruik-).

#figure(
  image("assets/Watergebruik-.png", width: 11cm),
  caption: [Waterbehoefte in m³ per ton voedselproduct over de hele keten],
  label: <fig:Watergebruik->,
)

=== Landbouw en broeikasgassen <sec:landbouw-broeikasgassen>

De totale uitstoot aan broeikasgassen (CO#sub[2], methaan CH#sub[4] en lachgas N#sub[2]O) is nu ongeveer 52 gigaton CO#sub[2]-equivalenten per jaar. Volgens een studie van 2018 komt 26 % daarvan van ons voedselsysteem, volgens een studie van 2021 zelfs 34 %. Ontbossing en landgebruiksverandering zijn goed voor 18 % van de totale uitstoot.

Laten we landgebruiksverandering buiten beschouwing, dan is livestock verantwoordelijk voor ongeveer 40 % van de uitstoot binnen de landbouw, door enteric fermentation. Rijstteelt geeft ook methaan. Synthetic fertilizers en mest op de bodem geven lachgas.

#concept(title: "Enteric fermentation")[
  Enteric fermentation is de grootste bron van broeikasgassen binnen de landbouw. Het is een natuurlijk deel van de spijsvertering van herkauwers zoals koeien, schapen en geiten, waarbij methaan vrijkomt. Methaan is een heel sterk broeikasgas.
]

#figure(
  image("assets/Percentags-emissiesimpact-van-landbouw.png", width: 11cm),
  caption: [Bronnen van broeikasgasuitstoot in de landbouw (zonder landgebruiksverandering, 2014)],
  label: <fig:Percentags-emissiesimpact-van-landbouw>,
)

De uitstoot per kilogram voedsel, in kg CO#sub[2]-equivalenten, bevestigt dat dierlijke producten een grotere footprint hebben dan plantaardige. Rundvlees van een vleesveekudde komt op 99 kg, donkere chocolade op 47 kg en lamsvlees op 40 kg (@fig:CO2-emissies-per-kilogram-). Erwten en bananen zitten daar ver onder, met 0,98 kg en 0,86 kg. Bij de meeste voedingsmiddelen, en zeker bij de grootste uitstoters, komt de uitstoot van landgebruiksverandering en van het landbouwbedrijf zelf, inclusief enteric fermentation. Transport is maar een kleine bijdrage.

#figure(
  image("assets/CO2-emissies-per-kilogram-.png", width: 13cm),
  caption: [Uitstoot in kg CO#sub[2]-equivalenten per kg voedsel, per stap in de keten],
  label: <fig:CO2-emissies-per-kilogram->,
)

In 2010 zorgde de landbouw voor ongeveer 12 tot 13 gigaton CO#sub[2]-equivalenten (@fig:Emissies-bij-verschillende-scenarios-en-target). Voor de 600 Mha extra land van het business-as-usual scenario stijgt dat tot 15 gigaton, en voor de 3200 Mha zonder productiviteitswinst tot 37 gigaton. Het doel is dat de landbouw maar 4 gigaton per jaar uitstoot.

#figure(
  image("assets/Emissies-bij-verschillende-scenarios-en-target.png", width: 12cm),
  caption: [Uitstoot van de landbouw in 2010, drie scenario's voor 2050 en target 4 gigaton],
  label: <fig:Emissies-bij-verschillende-scenarios-en-target>,
)

Dat doel komt van de 2 °C-grens. Om de temperatuurstijging daartoe te beperken mogen we in totaal maximaal 21 gigaton CO#sub[2]-equivalenten per jaar uitstoten, wat neerkomt op een reductie van 70 %. Dezelfde 70 % reductie op de 12 tot 13 gigaton van de landbouw in 2010 geeft maximaal 4 gigaton. We zijn daar nog ver van verwijderd, en het is waarschijnlijk alleen haalbaar als we van dierlijk naar plantaardig voedsel overschakelen.


=== Nutrient emissions <sec:nutrient-emissions>

Landbouw veroorzaakt problemen met fertilizers, vooral door stikstof. In de planetary boundaries van het Stockholm Resilience Center scoort de biogeochemische stroom van stikstof en fosfor even slecht als klimaatverandering en biodiversiteitsverlies.

*Stikstof uit de lucht* (78 % van de lucht) is inert, dus organismen kunnen het niet opnemen. Ze hebben *reactive nitrogen* nodig, onder meer voor DNA en proteïnen.
- *In de natuur* ontstaat het door bliksem (stikstofoxiden) en door bacteriën in bodem en oceanen (biologische stikstoffixatie, deel van de nitrogen cycle)
  - het blijft schaars, en soorten zijn daaraan aangepast
- *In de industrie* maakt het Haber-Bosch-proces (begin 20e eeuw) uit stikstof- en waterstofgas ammoniak voor synthetic fertilizers
  - dit kost veel energie
  - zonder die meststoffen kun je maar de helft van de bevolking voeden

De mens maakt nu ongeveer evenveel reactive nitrogen als de natuur, dus er komt dubbel zoveel in de biosfeer. Die overmaat veroorzaakt fijn stof en smog (ammoniak en stikstofoxiden) en eutrophication.

==== Eutrophication <sec:eutrophication>

#concept(title: "Eutrophication")[
  Eutrophication is de vervuiling van waterwegen met nutriëntrijk water. Landbouw veroorzaakt 78 % van de eutrophication van oceanen en zoet water.
]

Fertilizers met nitraat en fosfaat zijn essentieel voor een goede yield, maar de nutriënten kunnen in rivieren terechtkomen en algen laten woekeren. @fig:Eutrophication toont dat mechanisme. De algen blokkeren het zonlicht, zodat waterplanten afsterven en minder zuurstof produceren. Bacteriën verbruiken bij de afbraak de resterende zuurstof, waardoor vissen en andere waterorganismen sterven.

#figure(
  image("assets/Euthropicatie.png", width: 9cm),
  caption: [Eutrophication door nutriëntrijk water],
  label: <fig:Eutrophication>,
)

==== Nitrogen deposition <sec:nitrogen-deposition>

Stikstofverbindingen in de lucht komen weer neer (nitrogen deposition):
- *Ammoniak*: vooral uit de landbouw, door meststoffen en livestock farming (stallen, opslag en uitrijden van mest)
- *Stikstofoxiden*: vooral uit verkeer, industrie en energieproductie

Dat heeft twee effecten (zie ook @sec:stikstofdepositie-biodiversiteit).
+ *Eutrophication op het land*: nitrofiele (stikstofminnende) soorten verdringen inheemse, dus daalt de biodiversiteit
  - in Vlaanderen: brandnetels en bramen i.p.v. lentebloemen, gras over heide
+ *Verzuring*: de pH van de bodem daalt, waardoor calcium en magnesium uitspoelen en planten ze niet meer kunnen opnemen. Vogels krijgen zo ook minder calcium voor hun eierschalen, wat hun broedsucces verlaagt.

== Duurzame landbouw <sec:sustainable-landbouw>

Hoe produceren we dan genoeg voedsel terwijl we de milieu-impact beperken? We bekijken vijf pijlers van duurzame landbouw: hogere opbrengsten om natuur te sparen, de keuze tussen extensief en intensief, gewasveredeling, plantenbescherming en minder nutriëntenverlies.

=== Yield increase to spare natural habitat <sec:yield-increase-to-spare-natural-habitat>

Het land-sparing debat, aangezwengeld door het Half-Earth Project (Wilson, 2016), pleit ervoor de helft van het door de mens gebruikte land terug te geven aan de natuur. Zo blijft de biodiversiteit beschermd en dalen andere externe effecten van landgebruik. Intensivering van de gewasproductie is een veelbelovende strategie om minder land voor landbouw nodig te hebben. Sinds 1961 werd daarmee al 1,75 miljard hectare gespaard dankzij betere yields (@fig:How-much-cropland-to-spare).

#figure(
  image("assets/How-much-cropland-to-spare.png", width: 12cm),
  caption: [Akkerland en gespaard land door hogere yields sinds 1961 (2021)],
  label: <fig:How-much-cropland-to-spare>,
)

Volgens Folberth e.a. daalt de landbehoefte voor de huidige productie met bijna 50 %. Dat lukt door fertilizers te optimaliseren en 16 belangrijke gewassen efficiënter te verdelen. Als we akkerland in biodiversity hotspots braak laten en 20 % reserveren voor landschapselementen, is nog bijna 40 % minder akkerland nodig. In dat tweede scenario dalen ook stikstof (N), fosfor (P), irrigatie en broeikasgasuitstoot.

Bij ontwikkelingslanden met grote yield gaps vraagt het sluiten van die gap een aanpak per context, aangepast aan de uitdagingen van kleine boeren. Daarvoor is samenwerking nodig tussen overheden, onderzoeksinstellingen, ontwikkelingsorganisaties en de private sector. De strategieën voor het productiesysteem zijn de volgende.
- *Betere inputs*: hoogwaardig zaad, fertilizers, veilige en efficiënte pesticiden
- *Landbouwvoorlichting* (agricultural extension services): training in gewasbeheer, goede praktijken en moderne machines
- *Efficiënte irrigatie*: druppelirrigatie en precisiewaterbeheer tegen waterverspilling
- *Duurzaam bodembeheer*: vruchtwisseling, organisch materiaal en gebalanceerde bemesting op maat
- *Climate-smart agriculture*: meer weerbaarheid tegen klimaatverandering


=== Extensive vs intensive agriculture <sec:extensive-intensive-agriculture>

Landbouw ligt ergens tussen extensief en intensief.

#concept(title: "Extensive vs intensive agriculture")[
  Intensive (conventional) agriculture gebruikt veel inputs zoals kunstmest, gewasbeschermingsmiddelen en monoculturen, en geeft een hoge yield maar een lage biodiversiteit.

  Extensive agriculture, bijvoorbeeld organic farming, gebruikt geen synthetische gewasbeschermingsmiddelen, geen synthetische kunstmest en geen genetisch gemodificeerde planten. Het geeft een lagere yield maar een hogere biodiversiteit.

  Het is een trade-off tussen yield en impact op de omgeving.
]

Een metastudie toont aan dat organic farming, afhankelijk van het gewas, de regio en de omstandigheden, 19 tot 25 % minder yield geeft dan conventionele landbouw. Het aantal soorten stijgt met 1 tot 38 %, afhankelijk van de soortengroep, en het totale aantal organismen met 40 tot 50 %. Je moet dat voorzichtig interpreteren. Conventionele landbouw geeft een zeer lage biodiversiteit, dus een stijging met 50 % is weinig vergeleken met een natuurreservaat.

#wrap-figure(
  fig-canvas({
    import cetz.draw: *
    let f(x) = 0.1 + 3.4 / (1 + 4 * x)
    line((0, 0), (0, 4.3), mark: fig-pijl-enkel, stroke: fig-lijn)
    line((0, 0), (6.4, 0), mark: fig-pijl-enkel, stroke: fig-lijn)
    content((0, 4.7), [Biodiversiteit], anchor: "south")
    content((6.4, -0.2), [Intensiteit van landgebruik], anchor: "north-east")
    line(..range(0, 61).map(i => { let x = 0.1 + i * 0.1; (x, f(x)) }), stroke: 1.5pt + schoolBlue)
    for (x, h, naam) in ((0.9, 1.9, [Natuur- \ reservaat]), (3.1, 1.0, [Organic \ farming]), (5.5, 1.0, [Conventional \ farming])) {
      line((x, f(x) + h), (x, f(x) + 0.12), mark: fig-pijl-enkel, stroke: fig-lijn)
      content((x, f(x) + h + 0.05), naam, anchor: "south")
    }
  }),
  caption: [Biodiversiteit in functie van de intensiteit van landgebruik (schematisch)],
  label: <fig:Type-landbouw-en-biodiversiteit>,
  width: 8cm,
)[
Organic farming vraagt door de lagere yield meer land. Dat is geen optie, want de helft van het bewoonbare land dient al voor landbouw. Landgebruiksverandering heeft bovendien de grootste impact op biodiversiteitsverlies en verhoogt de broeikasgasemissies. Daarom moeten we intensieve landbouw duurzamer maken, zodat we meer produceren op minder land en ruimte vrijmaken voor de natuur. Het vrijgekomen land moet dan effectief teruggaan naar de natuur, want zo stijgt de biodiversiteit en dalen de emissies.

Conventionele landbouw wordt steeds duurzamer. Met _integrated pest management_ (IPM, geïntegreerde gewasbescherming) bijvoorbeeld daalt het gebruik van meer gevaarlijke gewasbeschermingsmiddelen sterk. Duurzame intensieve landbouw moet wel samengaan met een duidelijk beleid om land aan de natuur voor te behouden. Extensieve landbouw kan nog een plaats hebben in bepaalde regio's, zoals naast natuurreservaten, waar die vorm de voorkeur heeft.
]


=== Duurzame gewassen <sec:sustainable-gewassen>

Gewassen veredelen (breeding) voor een duurzamere landbouw helpt bij voedselzekerheid, klimaatverandering en milieuduurzaamheid.

Klassieke veredeling, zoals selectieve veredeling en hybridisatie, wordt al eeuwen gebruikt om eigenschappen zoals yield, ziekteresistentie en droogtetolerantie te verbeteren. Ze steunt op de natuurlijke genetische variatie binnen een gewas: je kruist planten met gewenste eigenschappen om nakomelingen met betere kenmerken te krijgen.

Sinds enkele decennia zijn er ook genetisch gemodificeerde (GM) gewassen. Hun genen komen van dezelfde soort (een andere variëteit, cisgenese) of van andere organismen (transgenese). Zo kunnen gewenste eigenschappen sneller en gerichter worden ingebracht, zoals een betere resistentie tegen plagen, tolerantie voor herbiciden en een hogere voedingswaarde. GM-gewassen kunnen de productiviteit verbeteren en het gebruik van chemische inputs verminderen, maar het gebruik en de aanvaarding ervan blijven een onderwerp van debat.

Een nieuwere techniek is genome editing, de "new breeding technology". Daarmee kun je specifieke genen in het genoom gericht aanpassen. Technieken zoals CRISPR-Cas9 maken die aanpassingen nauwkeuriger en efficiënter dan eerdere genetische modificatie.

_Kurzgesagt heeft hierover een goede video: #link("https://www.youtube.com/watch?v=7TmcXYp8xu4")[bekijk op YouTube]._


=== Plantenbescherming <sec:planten-bescherming>

Gewassen worden bedreigd door vier groepen ziekten en plagen:
- *Schimmels*: bv. grauwe schimmel op aardbei
- *Virussen*: bv. pepinomozaïekvirus op tomaat
- *Bacteriën*: bv. perenvuur op peer
- *Insecten*: bv. bladluizen op appel

Daardoor gaat wereldwijd tot 20-30 % van de productie verloren (@fig:Plantsverliezen).


#wrap-figure(
  image("assets/Plantsverliezen.png", width: 6cm),
  caption: [Gemiddeld opbrengstverlies door ziektes en plagen: tarwe 21 %, rijst 30 %, maïs 23 %, aardappel 17 %, soja 21 %],
  label: <fig:Plantsverliezen>,
)[

#concept(title: "PPP (Plant protection products)")[
  PPP's beschermen planten of plantaardige producten tijdens productie en opslag tegen plagen. Vaak spreekt men van pesticides, maar dat begrip is iets breder, dus PPP is nauwkeuriger.

  De drie belangrijkste soorten zijn insecticides, fungicides en herbiciden, die respectievelijk insecten, schimmels en onkruid bestrijden.
]

PPP's kunnen een negatieve impact hebben op het milieu en op mensen. Ze kunnen ook organismen treffen waarvoor ze niet bedoeld zijn, zoals bestuivers (pollinators). Bij frequent en onjuist gebruik kan bovendien resistentie ontstaan.

De EU heeft een van de strengste regelgevingen voor het op de markt brengen en het duurzaam gebruiken van PPP's en voor maximale residugehaltes (maximum residue levels). De Farm to Fork strategy wil het gebruik van chemisch gevaarlijke PPP's tegen 2030 met 50 % verminderen.


]
#wrap-figure(
  image("assets/Yield-vermindering-door-pesticices.png", width: 8cm),
  caption: [Opbrengstverandering bij minder PPP's (Wageningen)],
  label: <fig:Yield-vermindering-door-pesticices>,
)[

Minder PPP's gebruiken kan de yield verlagen (@fig:Yield-vermindering-door-pesticices). Een impactstudie van de Universiteit van Wageningen berekende opbrengstverliezen, vooral voor appels, tomaten, druiven en olijven. Bovendien moeten we dan meer gewassen importeren en daalt de netto-uitvoer, wat een grote economische impact heeft.

We moeten daarom onze gewasproductie verder duurzaam optimaliseren en inzetten op innovatie. Ten eerste moet IPM beter worden toegepast en opgevolgd. Het is in de EU sinds 2014 verplicht, maar er is nog ruimte voor verbetering.

#theorie(title: "IPM (Integrated Pest Management)")[
  IPM wil een gezond gewas telen met zo weinig mogelijk verstoring van het agro-ecosysteem en stimuleert biologische PPP's. Het bestaat uit vijf stappen (@fig:IPM-cyclus).
  + *Kennis*: weten welke plagen wanneer en onder welke omstandigheden schaden
  + *Preventie*
    - resistentere cultivars kiezen
    - vruchtwisseling, zodat de plaag zich niet opstapelt
    - hygiëne, bv. machines en uitrusting regelmatig reinigen
  + *Monitoring*: veldobservatie met waarschuwings-, voorspellings- en vroegdiagnosesystemen
  + *Interventie*
    - de boer beslist op basis van de monitoring of en wanneer hij ingrijpt
    - duurzame biologische/mechanische methodes boven chemische PPP's als ze volstaan
  + *Evaluatie en planning*: problemen en ingrepen evalueren voor volgend seizoen
]

]

#figure(
  image("assets/IPM-cyclus.png", width: 10cm),
  caption: [De IPM-cyclus in vijf stappen],
  label: <fig:IPM-cyclus>,
)

Naast IPM zijn er andere innovaties, zoals veredeling voor gewassen met meer resistentie, smart farming met plaatsspecifieke toepassing van pesticiden en de ontwikkeling van groene PPP's of biopesticides.

==== Biopesticides <sec:biopesticides>

De best onderzochte biopesticides zijn macrobials en microbials. Macrobials zijn nuttige organismen die plaagsoorten bestrijden, zoals roofwespen die bladluizen doden. Microbials zijn micro-organismen die de plaag of schimmel aantasten. De bacterie _Bacillus velezensis_ beperkt bijvoorbeeld grauwe schimmel op aardbei. Er is nog onderzoek nodig om de werking van biopesticides te verbeteren.

==== Conclusie plantenbescherming <sec:conclusie-planten-bescherming>

PPP's zijn een van de best onderzochte chemische stoffen ter wereld. Gewasproductie zonder PPP's kan de voedselzekerheid in gevaar brengen, maar het gebruik verder verminderen is mogelijk. Hoeveel dat kan, is moeilijk te bepalen en hangt af van innovaties in de gewasproductie.


=== Minder nutriëntenverlies <sec:minder-nutrientenverlies>

*Nitrogen use efficiency* (stikstof in het product / stikstof als input) moet omhoog.
- *Gewassen*: juiste meststof, moment en plaats, eventueel met precision agriculture
- *Livestock*: minder eiwit in het voeder, dus minder stikstof in urine en mest

*Synthetic fertilizers* kun je ook deels vervangen.
- *Mestverwerking*: producten uit mest die op kunstmest lijken, al beperkt Europa streng hoeveel dierlijke stikstof op het veld mag
- *Groenbemesters*: leguminosen (bonen, soja, kikkererwten) in de vruchtwisseling verrijken de bodem met stikstof
- *Plantaardige bodemverbeteraars*: bv. compost, verbetert ook de bodemkwaliteit

==== Biofertilizers <sec:biofertilizers>

Een fertilizer (meststof) bevat de nutriënten die planten nodig hebben om te groeien. Je moet ze aanvullen, omdat de bodem dat niet elk jaar zelf kan. Voor de Green Revolution gebruikten boeren vooral organisch materiaal van het eigen bedrijf, zoals mest en oogstresten. Daarna kwamen synthetic fertilizers op voor hoge yields, terwijl nu ook bio-based fertilizers gestimuleerd worden.

#block(breakable: false)[
  #table(
    columns: 3,
    [*Eigenschap*], [*Synthetic fertilizers*], [*Bio-based fertilizers*],
    [Grondstof], [Anorganisch en fossiele brandstoffen (industrie)], [Mest of organisch stedelijk afval],
    [Vrijgave], [Snel opneembaar, makkelijk via irrigatie], [Langzaam vrij, kleinere milieu-impact],
    [Bodem], [Geen organische stof], [Micro-organismen en organische stof],
  )
]

Overdadig gebruik van synthetic fertilizers veroorzaakt eutrophication (@sec:eutrophication). Bio-based fertilizers bouwen op lange termijn organische stof op, zodat je minder vaak moet bemesten. Planten reageren er wel trager op, waardoor sommige boeren liever synthetic fertilizers kiezen.

De Farm to Fork strategy en de Green Deal leggen daarom de nadruk op bio-fertilizers. Beide types zullen elkaar deels aanvullen, want het inkomen van boeren hangt van de yield af. Ook de opleiding van agronomen moet meegaan.


==== Farm to Fork Strategy <sec:farm-to-fork-nutrienten>

De Farm to Fork Strategy (Europese Green Deal) wil tegen 2030 *50 % minder nutriëntenverliezen* en *20 % minder fertilizers*. Dat lijkt haalbaar met precision agriculture en gewasveredeling, ook genome editing met CRISPR-Cas (in Europa nog niet toegestaan).

Ze noemt bijna niet de *overstap naar plantaardige en microbiële eiwitten*, hoewel die zou helpen:
- plantaardige productie heeft een veel hogere nitrogen use efficiency
- leguminosen fixeren zelf stikstof
- er is minder land nodig

Meer natuur beschermen zonder minder dierlijke producten te eten, verplaatst ons landgebruik alleen naar andere regio's. Kunstvlees is nu nog erg duur en vraagt veel hulpbronnen.

==== Stikstoftekort in Sub-Sahara-Afrika <sec:stikstoftekort>

In Sub-Sahara-Afrika is er net een tekort. Boeren hebben er geen toegang tot fertilizers, dus elke teelt put de arme bodem verder uit. Goedkope synthetic fertilizers verhogen daar de yield en verlichten honger en armoede. Dieren blijven er essentieel voor de nutriëntenkringloop.


== Duurzame voedselconsumptie <sec:sustainable-voedselconsumptie>

Voedselzekerheid is alleen mogelijk als onze productie én onze consumptie duurzamer worden. Ook als consument kunnen we een verschil maken. Sinds enkele jaren tonen veel mensen wereldwijd meer interesse in duurzamer voedsel, maar ze verdwalen in de labels en adviezen in de winkel.

Duurzaam voedsel op zich bestaat niet, want je moet naar het hele dieet kijken en niet naar één product. Dat doe je met drie vragen.
+ *Gezondheid*: is mijn dieet gezond?
+ *Omgeving*: wat is de impact op milieu en klimaat?
+ *Sociaal*: is de prijs eerlijk voor elke producent?

=== Gezondheid <sec:gezondheid>

Wereldwijd heeft bijna 10 % van de volwassenen ondergewicht en meer dan 30 % overgewicht of obesitas (zie ook @sec:overgewicht). Ondergewicht is vooral een probleem in het Zuiden, overgewicht komt in het Noorden en het Zuiden voor, dus moeten we gezonde diëten promoten. Ongezonde consumptie veroorzaakt ook ziektes, medische behandeling en medicijngebruik, met een milieu-impact die in het voedseldebat vaak vergeten wordt. Meer dan 500 miljoen mensen hebben diabetes type 2 en nog eens 500 miljoen volwassenen lopen een verhoogd risico.

=== Omgeving <sec:omgeving>

Er zijn eindeloos veel labels die milieuvriendelijk voedsel claimen. Kijk je naar de broeikasgasuitstoot van ons voedsel, dan telt vooral wat er op je bord ligt (@fig:Impact-van-verschillende-voedsels). Hoe het geproduceerd is, waar het vandaan komt en hoe het verwerkt of verpakt is, weegt veel minder door. De meeste footprint komt van landgebruik en landbouw.

#figure(
  image("assets/Impact-van-verschillende-voedsels.png", width: 12cm),
  caption: [Uitstoot per kg voor rundvlees (vleesvee en melkvee), kaas, eieren en bananen, per stap in de keten],
  label: <fig:Impact-van-verschillende-voedsels>,
)

Het gemiddelde Amerikaanse dieet toont dat goed. Vervangt een Amerikaan rundvlees deels door varken en kip, dan eet hij 43 % minder herkauwersvlees. Zijn landgebruik daalt dan met ongeveer 17 % en zijn emissies met ongeveer 19 % (@fig:Aanpassingen-aan-dieet-en-welk-impact).

#figure(
  image("assets/Aanpassingen-aan-dieet-en-welk-impact.png", width: 12cm),
  caption: [Effect van dieetaanpassingen op landgebruik en broeikasgasuitstoot, ten opzichte van het gemiddelde Amerikaanse dieet (2010)],
  label: <fig:Aanpassingen-aan-dieet-en-welk-impact>,
)

Met een vegetarisch dieet (95 % minder herkauwersvlees) daalt het landgebruik met ongeveer 48 % en de emissies met ongeveer 53 %. Zo'n protein shift van vlees naar plantaardige eiwitten verlaagt onze footprint sterk en is bovendien gezonder.

=== Sociaal <sec:sociaal>

De macht in het voedselsysteem is zeer slecht verdeeld, en boeren zijn de zwakste schakel in de keten, met weinig onderhandelingskracht tegenover grote bedrijven. Fair trade labels moeten het systeem eerlijker maken (@fig:Fair-trade-labels). Toch zijn structurele maatregelen en politieke actie nodig om het voedselsysteem te herbalanceren.

#figure(
  image("assets/Fair-trade-labels.png", width: 8cm),
  caption: [Voorbeelden van fair trade labels],
  label: <fig:Fair-trade-labels>,
)

=== Voedselverspilling <sec:voedselverspilling>

Voedselverspilling moet vermeden worden, dus kijken we bij duurzame voedselconsumptie niet alleen naar wat we eten maar ook naar wat we weggooien. Ongeveer 8 % van alle voedselverspilling en voedselverliezen gebeurt in je eigen huis.

Sustainable Development Goal 12.3 wil tegen 2030 de voedselverspilling per inwoner bij retail en consument halveren. Ook moeten de voedselverliezen in productie- en toeleveringsketens dalen, inclusief verliezen na de oogst. Wat onder food waste valt, staat in het UNEP Food Waste Index Report van 2021.

#concept(title: "Food waste (UNEP Food Waste Index)")[
  _For the purposes of the Food Waste Index, "food waste" is defined as food and the associated inedible parts removed from the human food supply chain in the sectors of retail, food service and households._
]

Met food bedoelt men elke stof (verwerkt, half verwerkt of ruw) die voor menselijke consumptie bedoeld is. Dat omvat ook drank en elke stof voor de bereiding of behandeling van voedsel. Food waste omvat zowel de eetbare delen als de bijbehorende niet-eetbare delen, zoals botten, schillen en pitten. Wat uit de keten gaat, wordt gestort, verbrand, vergist, gecomposteerd, geloosd of op land gebracht.

Food waste verminderen is goed voor mens en planeet. Het verbetert de voedselzekerheid, helpt tegen klimaatverandering, bespaart geld en verlaagt de druk op land, water, biodiversiteit en afvalbeheer. Dat potentieel is nog niet benut, waarschijnlijk omdat de echte omvang en impact van food waste slecht gekend zijn. Wereldwijde schattingen zijn extrapolaties van vaak oude gegevens uit weinig landen. Weinig overheden hebben dus betrouwbare data om actie en prioriteiten te onderbouwen.


== Bigger picture voedselzekerheid <sec:bigger-picture-voedselzekerheid>

Kunnen alle strategieën samen de land gap van 600 Mha sluiten? Het World Resources Report _Creating a Sustainable Food Future_ rekent dat uit. De baseline zijn die 600 Mha, waarin de verwachte verbeteringen in de landbouw al zitten.

@fig:Verschillende-scenarios-en-landgebruik-impact toont het "highly ambitious" scenario: een sterke wereldwijde inzet en betere technologieën, ook als die duurder zijn of nu nog weinig praktisch lijken. De netto uitbreiding zakt dan onder nul, dus de gap is meer dan gesloten. Elke kleur is een groep strategieën:
- *Rood: de vraag verlagen*, met een grote rol voor andere diëten
  - minder voedselverlies en voedselverspilling
  - biobrandstoffen uit gewassen uitfaseren
  - vruchtbaarheidsgraad op vervangingsniveau (ongeveer 2,1 kinderen per vrouw)
- *Groen: meer produceren op het bestaande land*
  - hogere yields
  - akkerland vaker beplanten
  - productievere weiden
- *Paars: meer vis*
  - beter beheer van wilde visserij
  - productievere aquacultuur

#figure(
  image("assets/Verschillende-scenarios-en-landgebruik-impact.png", width: 14cm),
  caption: [Effect van de strategieën op landbouwuitbreiding tegen 2050, highly ambitious scenario (GlobAgri-WRR)],
  label: <fig:Verschillende-scenarios-en-landgebruik-impact>,
)

=== Generational renewal <sec:generational-renewal>

Generational renewal is een generatiewissel: jonge mensen die een boerderij overnemen of starten. Die is nodig om nu en later genoeg voedsel te produceren, want boeren vergrijzen. Hun gemiddelde leeftijd is wereldwijd ongeveer 60 jaar (67 in Japan, 57 in Europa), en ook in Afrika is de vergrijzing dringend. In Europa is maar 11,9 % van de bedrijfsleiders jonger dan 40, en ongeveer 6 % jonger dan 35.

Toch aarzelen jongeren om in de landbouw te stappen. Volgens CEJA (European Council of Young Farmers) komt dat door vijf zaken:
- een slecht pensioenstelsel
- een hoog kapitaal- en schuldenrisico
- grond die duur en moeilijk te verkrijgen is
- klimaatverandering
- hoge fysieke risico's, want in Ierland gebeurt \~50 % van de arbeidsongevallen op boerderijen

De sector moet dus aantrekkelijker worden. Daarvoor zijn goede plattelandsdiensten en internet, een waardig inkomen en pensioen, steun voor innovatie en voorspelbare regelgeving nodig. Ook de Green Deal en Farm to Fork slagen alleen als er geïnvesteerd wordt in capacity building, jongeren aan land geraken en de waardeketen eerlijker wordt.


=== Links met andere challenges over voedselzekerheid <sec:links-met-andere-challenges-over-voedselzekerheid>

Voedselzekerheid hangt samen met de andere modules van de cursus:
- *Climate en Biodiversity*: de link is landgebruik, want de helft van het bewoonbare land gaat naar landbouw. Dat geeft ontbossing, watervervuiling, broeikasgasuitstoot en biodiversiteitsverlies.
- *Demography en Migration*: ze hangen af van de beschikbaarheid van voedsel, en bevolkingsgroei en migratie zetten zelf druk op de landbouw.
- *Economy en Global governance*: stabiliteit en beleid (fair trade, landbouwinvesteringen) bepalen wie toegang heeft tot betaalbaar en voedzaam voedsel.
- *Inequality*: gemarginaliseerde gemeenschappen zijn vaker voedselonzeker.
- *Energy*: je hebt energie nodig voor irrigatie, transport, verwerking en opslag, en gewassen leveren zelf biobrandstoffen.
- *Raw materials en circular economy*: efficiënter met grondstoffen omgaan geeft minder afval en helpt ecosystemen herstellen.
