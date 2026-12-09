#import "../../school-template.typ": *

= Klimaat <ch:climate>

_Een aanrader die het klimaat ook bespreekt: #link("https://youtu.be/uqwvf6R1_QY?si=r2UsIExK1GKAZnO2")._

Ons klimaat verandert vandaag heel snel, en de grootste oorzaak is de uitstoot van broeikasgassen door de mens.

In dit hoofdstuk bekijken we eerst de huidige opwarming, haar gevolgen en het ontstaan van fossiele brandstoffen. Daarna vergelijken we het klimaat en de CO#sub[2]-concentratie van de voorbije 800.000 jaar met die van vandaag, zetten we de natuurlijke oorzaken naast de vijf bewijzen voor menselijke invloed en bespreken we het internationale klimaatbeleid met het carbon budget en de emissiepaden. Vervolgens onderzoeken we via klimaatscenario's wat er gebeurt als we blijven uitstoten of snel en _drastisch_ stoppen, waarbij we dieper inzoomen op de stijging van de zeespiegel. Tot slot bekijken we welke collectieve en individuele acties de grootste impact hebben en hoe klimaat samenhangt met de andere globale uitdagingen.

== Main climate challenges <sec:main-climate-challenges>

#wrap-figure(
  image("assets/Temperatuursverandering-over-20.000-jaar.png", width: 7.5cm),
  caption: [Temperatuuranomalie over de laatste 20.000 jaar],
  label: <fig:Temperatuursverandering-over-20.000-jaar>,
)[
  Om de huidige opwarming in perspectief te plaatsen, toont @fig:Temperatuursverandering-over-20.000-jaar de temperatuur van de aarde over de laatste 20.000 jaar.

  Na de laatste ijstijd begon de temperatuur te stijgen, en rond 9000 v.Chr. begon het *Holoceen* (de blauwe lijn), een periode met een heel stabiel klimaat. Dat stabiele klimaat maakte landbouw mogelijk, waardoor er meer voedsel geproduceerd kon worden, de bevolking kon groeien en de eerste samenlevingen ontstonden.

  In de tweede helft van de 18e eeuw begon de industriële revolutie, waarin mensen steenkool, olie en gas gingen gebruiken voor industrie, energie en verwarming. Dat gebruik van fossiele brandstoffen bracht veel welvaart, omdat er minder handenarbeid nodig was en samenlevingen gezonder en rijker werden.
]

=== Ontstaan van steenkool, olie en gas <sec:ontstaan-kool-en-gas>

#wrap-figure(
  image("assets/Vorming-kool,-olie-en-gas.png", width: 10cm),
  caption: [Vorming van steenkool: moeras, turf, steenkool],
  label: <fig:Vorming-kool-olie-en-gas>,
)[
  De fossiele brandstoffen uit de industriële revolutie ontstonden over miljoenen jaren uit de resten van dode planten en dieren. Die resten raakten bedolven onder nieuwe lagen en werden door de warmte en de druk in de grond langzaam omgezet.

  Steenkool komt van planten uit moerassen (@fig:Vorming-kool-olie-en-gas). De dode planten vormen eerst turf, en onder warmte en druk verandert die turf in steenkool. De meeste steenkool ontstond 360 tot 300 miljoen jaar geleden, terwijl olie en gas ontstonden uit plankton dat op de zeebodem terechtkwam.
]

Wanneer we steenkool, olie en gas verbranden, komen er broeikasgassen vrij en warmt de aarde op. Vandaag is het al 1,2 °C warmer dan voor de industrialisatie, waardoor we wereldwijd meer droogtes, meer extreme neerslag en meer overstromingen zien. Deze opwarming heeft een impact op drie soorten systemen, zoals samengevat in @tab:Impacten-Klimaat.

#figure(
  table(
    columns: (1fr, 1fr, 1fr),
    align: (left + top, left + top, left + top),
    table.header[*Fysisch systeem*][*Biologisch systeem*][*Menselijke systemen*],
    [Gletsjers, sneeuw, ijs en permafrost], [Ecosystemen op land], [Voedselproductie],
    [Neerslag], [Bosbranden], [Economische systemen],
    [Zeespiegel en kusterosie], [Mariene ecosystemen], [],
  ),
  caption: [Impact van klimaatverandering op drie systemen],
  kind: table,
)
<tab:Impacten-Klimaat>

Die gevolgen zijn al overal op aarde meetbaar. @fig:Impacten-Klimaat-wereldkaart toont per regio welke impact al is waargenomen in de fysische (blauw), biologische (groen) en menselijke (rood) systemen. Een gevuld symbool geeft aan dat klimaatverandering een grote bijdrage levert, en het staafje toont hoe zeker wetenschappers daarover zijn.

#figure(
  image("assets/Impacten-Klimaat-wereldkaart.png", width: 85%),
  caption: [Waargenomen impact van klimaatverandering per regio en per systeem],
  label: <fig:Impacten-Klimaat-wereldkaart>,
)

Door deze gevolgen staat de mensheid voor twee grote uitdagingen.

Ten eerste moeten we klimaatverandering *mitigeren*, wat betekent dat we de oorzaak aanpakken. Dat kan op twee manieren:
+ de uitstoot van broeikasgassen verminderen
+ de sinks voor broeikasgassen versterken, dus de oceanen, bossen en bodems die CO#sub[2] opnemen

Ten tweede moeten we ons *aanpassen* (*adaptatie*) aan de klimaatverandering die er al is. Omdat de opwarming nog verder zal toenemen, moet de samenleving zich voorbereiden op de gevolgen.

== Klimaatverandering over geologische tijd <sec:klimaatsverandering-over-geologische-tijd>

Om te begrijpen wat er anders is aan de opwarming van vandaag, kijken we verder terug dan 20.000 jaar. Het klimaat over lange periodes bestuderen we met het ijs van Antarctica, omdat dat ijs in lagen is opgebouwd en nog kleine luchtbelletjes bevat. Uit die opgesloten lucht leiden wetenschappers af hoe de atmosfeer toen was samengesteld en hoe warm het was.

@fig:Temperatuursverschillen-over-1MYA toont de temperatuurschommelingen op Antarctica over de laatste 800.000 jaar. Koude ijstijden wisselen daarin af met warmere periodes.

#figure(
  image("assets/Temperatuursverschillen-over-1MYA.png", width: 80%),
  caption: [Temperatuuranomalie op Antarctica over de laatste 800.000 jaar],
  label: <fig:Temperatuursverschillen-over-1MYA>,
)

Een *interglaciaal* is zo'n warmere periode tussen twee ijstijden. Op dit moment zitten we in een interglaciaal. Tijdens het vorige interglaciaal, 120.000 jaar geleden, was het 2 °C warmer dan nu en lag de zeespiegel 6 tot 9 meter hoger.

=== CO#sub[2]-concentratie <sec:co2-levels>

#wrap-figure(
  image("assets/CO2-levels-over-de-tijd.png", width: 10cm),
  caption: [CO#sub[2]-concentratie en temperatuur op Antarctica over de laatste 800.000 jaar],
  label: <fig:CO2-levels-over-de-tijd>,
)[
  Dezelfde luchtbelletjes in het Antarctische ijs geven naast de temperatuur ook de CO#sub[2]-concentratie van de voorbije 800.000 jaar (@fig:CO2-levels-over-de-tijd). In die periode schommelde de temperatuur met meer dan 12 °C tussen ijstijden en interglacialen. De warme interglacialen vallen daarbij telkens samen met een hoge CO#sub[2]-concentratie, terwijl de koude ijstijden samenvallen met een lage CO#sub[2]-concentratie.

  Sinds het ontstaan van _Homo sapiens_, ongeveer 300.000 jaar geleden, lag de CO#sub[2]-concentratie altijd tussen 180 en 280 ppmv (_parts per million volume_). Voor de industriële revolutie bedroeg ze 280 ppmv, maar in 2021 was ze al gestegen tot 416 ppmv, een toename van 50 % in 200 jaar. Die uitzonderlijk hoge CO#sub[2]-waarden vormen de belangrijkste oorzaak van de opwarming sinds de industrialisatie.
]

== Natuurlijke oorzaken van klimaatverandering <sec:oorzaken-van-klimaatverandering>

De metingen uit het Antarctische ijs tonen dat het klimaat ook zonder de mens sterk veranderde. Voordat we de menselijke oorzaken onderzoeken (@sec:bewijzen-menselijke-oorzaken-klimaatsverandering), bekijken we de drie natuurlijke factoren die het klimaat sturen.

=== De baan en de stand van de aarde <sec:baan-aarde>

De baan van de aarde rond de zon en de stand van de aardas veranderen langzaam. Daardoor verandert zowel de totale hoeveelheid zonlicht die de aarde ontvangt, als waar en wanneer dat zonlicht invalt. Er spelen drie variaties:
+ *Excentriciteit*, waardoor de baan rond de zon soms ronder en soms meer ellipsvormig is.
+ *Obliquiteit*, de hoek waaronder de aardas gekanteld staat. Die hoek schommelt tussen 22,1° en 24,5° in een cyclus van 41.000 jaar. Bij een grotere kanteling zijn de zomers op hoge breedtegraden warmer, waardoor een groot deel van de ijskappen smelt en het warmer wordt op aarde. Vandaag staat de aardas 23,4° gekanteld en neemt die hoek langzaam af.
+ *Precessie*, waarbij de aardas langzaam rondtolt zoals een draaiende tol. Daardoor verschuift het moment in het jaar waarop de aarde het dichtst bij de zon staat.

De obliquiteit weegt zwaar door, omdat smeltend ijs de opwarming zelf verder versterkt. Het deel van het zonlicht dat een oppervlak terugkaatst heet het *albedo*, waarbij ijs een hoog albedo heeft en oceaan en land een laag albedo hebben. Wanneer er minder ijs ligt, wordt er minder zonlicht teruggekaatst en neemt de aarde meer warmte op, waardoor er nog meer ijs smelt. Dat proces is een *positieve feedbackloop*, namelijk het *albedo-feedbackmechanisme* (@fig:ijs-albedo-feedback).

Tijdens die opwarming komt er bovendien extra CO#sub[2] in de atmosfeer, vooral uit de oceanen en uit bodems die onder het ijs vandaan komen. Die extra CO#sub[2] versterkt de opwarming nog verder.

#figure(
  fig-diagram(
    node-stroke: 0.7pt + schoolRed,
    fletcher.node((0, 0), [Opwarming], fill: schoolRed.lighten(90%)),
    fletcher.node((2, 0), [IJs smelt], fill: schoolBlue.lighten(90%), stroke: 0.7pt + schoolBlue),
    fletcher.node((2, 1), [Minder zonlicht \ teruggekaatst], fill: schoolBlue.lighten(90%), stroke: 0.7pt + schoolBlue),
    fletcher.node((0, 1), [Aarde neemt meer \ warmte op], fill: schoolRed.lighten(90%)),
    fletcher.edge((0, 0), (2, 0), "-|>"),
    fletcher.edge((2, 0), (2, 1), "-|>"),
    fletcher.edge((2, 1), (0, 1), "-|>"),
    fletcher.edge((0, 1), (0, 0), "-|>"),
  ),
  caption: [Positieve feedbackloop van smeltend ijs],
  label: <fig:ijs-albedo-feedback>,
)

=== De ligging van de continenten <sec:ligging-continenten>

Ook de ligging van de continenten beïnvloedt het klimaat over geologische tijd. Als er veel land rond de polen ligt, vormt zich makkelijk ijs dat veel zonlicht terugkaatst, waardoor de aarde afkoelt. Liggen er vooral oceanen rond de polen, dan vormt zich minder ijs, wordt er minder zonlicht teruggekaatst en warmt de aarde op.

=== Vulkanische activiteit <sec:vulkanen>

Op kortere tijdschaal kunnen ook vulkaanuitbarstingen het klimaat beïnvloeden, omdat ze de aarde afkoelen. Vulkanen stoten zwaveldioxide uit dat tot in de stratosfeer raakt en daar een laag vormt die zonlicht terugkaatst, zodat er minder zonlicht de aarde bereikt.

#voorbeeld(title: "Year Without a Summer (1816)")[
  In april 1815 barstte de vulkaan Tambora in Indonesië uit. Het uitgestoten zwaveldioxide vormde in de stratosfeer een laag sulfaatdeeltjes die zich binnen een jaar rond de hele aarde verspreidde. Daardoor lag de gemiddelde temperatuur op aarde in 1816 tussen 0,4 en 0,7 °C lager. In Europa en Noord-Amerika vroor het zelfs in juni, juli en augustus, waardoor de oogsten mislukten, de voedselprijzen stegen en hongersnoden volgden.
]

== Bewijzen voor menselijke oorzaken van klimaatverandering <sec:bewijzen-menselijke-oorzaken-klimaatsverandering>

Sinds de industriële revolutie is de temperatuur op aarde al met 1,2 °C gestegen. Eerst kijken we welke menselijke en versterkende factoren vandaag spelen, en daarna bekijken we vijf bewijzen die aantonen dat de mens de oorzaak is van deze opwarming.

=== De opwarming van nu <sec:opwarming-nu>

De temperatuur stijgt vandaag te snel om alleen door natuurlijke oorzaken verklaard te worden. Voor het grootste deel van de stijging zijn wij zelf verantwoordelijk door de uitstoot van broeikasgassen zoals CO#sub[2] en methaan, omdat die gassen meer warmte vasthouden in de atmosfeer.

De industrie heeft daarnaast ook één afkoelend effect, doordat kleine deeltjes in de lucht (*aerosolen*) zonlicht terugkaatsen. Omdat dat afkoelende effect veel kleiner is dan de opwarming door broeikasgassen, warmt de industrie de aarde netto op.

Bovendien ontdooit in het Noordpoolgebied nu de *permafrost*, de bodem die normaal het hele jaar door bevroren is. Omdat in die permafrost veel koolstof zit opgeslagen die bij het ontdooien vrijkomt als CO#sub[2] en methaan, versterkt dat proces de opwarming nog verder.

=== CO#sub[2]-budget <sec:co2-budget>

Het eerste bewijs is het *CO#sub[2]-budget*, dat alle CO#sub[2]-uitstoot tegenover alle CO#sub[2]-opname zet (@fig:CO2-Budget). De uitstoot komt van fossiele brandstoffen, cement en veranderend landgebruik. Het land en de oceanen nemen een groot deel van die uitstoot weer op, maar de rest blijft achter in de atmosfeer.

#figure(
  image("assets/CO2-Budget.png", width: 90%),
  caption: [Globaal CO#sub[2]-budget 2004–2013, in gigaton koolstof per jaar],
  label: <fig:CO2-Budget>,
)

De tabel hieronder vat de bronnen en sinks uit @fig:CO2-Budget samen in gigaton koolstof per jaar (GtC/jaar).

#align(center, table(
  align: left,
  columns: 2,
  [*Bron of sink*], [*GtC/jaar*],
  [Fossiele brandstoffen en cement], [$+8.9 plus.minus 0.4$],
  [Veranderend landgebruik], [$+0.9 plus.minus 0.5$],
  [Opname door de oceanen], [$-2.6 plus.minus 0.5$],
  [Opname door het land], [$-2.9 plus.minus 0.8$],
))

=== Isotopenverhouding <sec:isotopen>

Het tweede bewijs komt uit de verhouding tussen twee koolstofisotopen in de atmosfeer, die merkbaar daalt:

$ (""^13"C") / (""^12"C") $

Planten nemen bij fotosynthese relatief meer #super[12]C op dan #super[13]C. Omdat fossiele brandstoffen uit organisch materiaal zijn ontstaan, bevatten ze relatief weinig #super[13]C. Wanneer we die brandstoffen verbranden, komt er dus CO#sub[2] met een lage #super[13]C/#super[12]C-verhouding in de atmosfeer terecht. De dalende #super[13]C/#super[12]C-verhouding toont samen met de stijgende CO#sub[2]-concentratie aan dat de extra CO#sub[2] grotendeels van fossiele brandstoffen afkomstig is.

=== Broeikaseffect <sec:broeikaseffect>

#wrap-figure(
  image("assets/Broeikaseffect.png", width: 10cm),
  caption: [Het broeikaseffect],
  label: <fig:Broeikaseffect>,
)[
  Het derde bewijs volgt uit het fysische mechanisme van het *broeikaseffect* (@fig:Broeikaseffect). De aarde en de atmosfeer stralen infraroodlicht uit, wat de warmte is die de aarde afgeeft. Een deel van dat infraroodlicht gaat door de atmosfeer naar de ruimte, maar een ander deel wordt door broeikasgassen geabsorbeerd en opnieuw uitgestraald, ook terug naar de aarde. Hoe meer broeikasgassen er in de atmosfeer zitten, hoe meer infraroodlicht terug naar de aarde gaat en hoe warmer de aarde wordt.
]

=== Klimaatmodellen <sec:klimaatmodellen>

Het vierde bewijs leveren klimaatmodellen. Waar je in het echte klimaat alle factoren alleen samen kunt meten, kun je in een klimaatmodel elke factor apart doorrekenen en de effecten daarna samenvoegen.

@fig:Klimaat-model vergelijkt de echte temperatuurmetingen met vier verschillende modelruns:
- De *observaties* tonen een temperatuurstijging van ongeveer 1,2 °C sinds 1850.
- Met *alleen broeikasgassen* stijgt de temperatuur in het model sterker, tot ongeveer 1,6 °C.
- Het verschil tussen beide komt door menselijke *aerosolen*, die de aarde deels afkoelen.
- Met *alleen natuurlijke factoren* stijgt de temperatuur niet.

#figure(
  image("assets/Klimaat-model.png", width: 80%),
  caption: [Waargenomen opwarming (1850–2019) tegenover modellen met en zonder menselijke invloed],
  label: <fig:Klimaat-model>,
)

Natuurlijke factoren verklaren de temperatuurstijging dus niet. Pas wanneer het model ook de menselijke factoren meeneemt, stemt de simulatie overeen met de metingen.

=== Radiative forcing <sec:radiative-forcing>

Het vijfde bewijs komt uit de energiebalans van de aarde. Omdat de aarde alleen energie met de ruimte uitwisselt via straling, ontvangt ze zonlicht en straalt ze zelf infrarood uit.

==== Energiebalans <sec:dieper-radiative-forcing>

@fig:Straling-Zon-aarde en @fig:Straling-infrarood-aarde tonen hoe de inkomende en uitgaande straling op aarde in evenwicht zijn.

#grid(
  columns: 2,
  gutter: 1em,
  figure(
    image("assets/Straling-Zon-aarde.png", width: 100%),
    caption: [Inkomende zonnestraling],
    label: <fig:Straling-Zon-aarde>,
  ),
  figure(
    image("assets/Straling-infrarood-aarde.png", width: 100%),
    caption: [Teruggekaatste straling en infrarood],
    label: <fig:Straling-infrarood-aarde>,
  ),
)

Gemiddeld komt er 342 W/m² zonnestraling binnen. De atmosfeer absorbeert een deel en het aardoppervlak het grootste deel, terwijl het aardoppervlak, de wolken, aerosolen en gassen in de atmosfeer samen 31 % (107 W/m²) terugkaatsen (@fig:Straling-Zon-aarde).

Wat overblijft, is de *netto zonnestraling*:

$ 342 thin "W/m"^2 - 107 thin "W/m"^2 = 235 thin "W/m"^2 $

De aarde en de atmosfeer stralen zelf ook 235 W/m² aan infrarood uit aan de bovenkant van de atmosfeer (@fig:Straling-infrarood-aarde). Doordat de binnenkomende en de uitgaande straling even groot zijn, verkeert de aarde in *energiebalans*.

==== Onbalans door een forcing <sec:onbalans>

#wrap-figure(
  image("assets/Imbalanse-radiatie.png", width: 7cm),
  caption: [Onbalans van 4 W/m² bij een verdubbeling van CO#sub[2]],
  label: <fig:Imbalanse-radiatie>,
)[
  Een verandering in het klimaatsysteem, zoals meer broeikasgassen, verstoort die energiebalans. Neem bijvoorbeeld een verdubbeling van de CO#sub[2]-concentratie (@fig:Imbalanse-radiatie). Er komt dan netto 240 W/m² zonnestraling binnen, maar er gaat slechts 236 W/m² infrarood naar buiten doordat de extra CO#sub[2] een deel van het infrarood absorbeert voordat het de bovenkant van de atmosfeer bereikt. De onbalans bedraagt daardoor 4 W/m².
]

#concept(title: "Radiative forcing")[
  De onbalans in straling aan de bovenkant van de atmosfeer door één specifieke factor, zoals meer CO#sub[2]. Ze wordt gemeten _voordat_ de temperatuur van de aarde en de atmosfeer zich heeft aangepast. De eenheid is W/m².
]

Wanneer er meer energie binnenkomt dan er buitengaat, warmt de aarde op. Omdat een warmere aarde meer infrarood uitstraalt, gaat de opwarming door totdat de energiebalans opnieuw hersteld is, waardoor de onbalans die je later meet kleiner is dan de oorspronkelijke forcing. Met radiative forcing kun je verschillende factoren zoals CO#sub[2], methaan en aerosolen rechtstreeks met elkaar vergelijken, en daarom gebruiken klimaatonderzoekers en beleidsmakers dit begrip vaak.

==== Evolutie sinds 1750 <sec:evolutie-radiative-forcing>

#wrap-figure(
  image("assets/Evolutie-Radiative-forcing.png", width: 10cm),
  caption: [Evolutie van de positieve forcings sinds 1750],
  label: <fig:Evolutie-Radiative-forcing>,
)[
  @fig:Evolutie-Radiative-forcing toont hoe de positieve radiative forcing van elke opwarmende factor sinds 1750 is gegroeid:
  + CO#sub[2] (fossiele brandstoffen en cement), met de grootste stijging van alle factoren
  + methaan (fossiele brandstoffen, landbouw en afval), de tweede grootste bijdrage
  + N#sub[2]O (landbouw)
  + ozon in de troposfeer
  + halogeengassen (fossiele brandstoffen, industrie en koeling)
]

Daartegenover staan twee factoren die de aarde afkoelen, weergegeven als negatieve *effective radiative forcing* (ERF) in @fig:Negatieve-Radiative-forcing:
+ *Aerosolen*, kleine deeltjes uit onder andere het verbranden van fossiele brandstoffen die zonlicht terugkaatsen. Doordat hun hoeveelheid sinds 1750 is gestegen, nam ook hun negatieve forcing toe.
+ *Vulkanen*, waarvan de deeltjes na een uitbarsting 1 à 2 jaar lang zonlicht terugkaatsen hoog in de atmosfeer. Dat veroorzaakt grote negatieve pieken, maar op lange termijn blijft het effect klein.

#figure(
  image("assets/Negatieve-Radiative-forcing.png", width: 90%),
  caption: [Effective radiative forcing sinds 1750, met de negatieve bijdrage van aerosolen en de pieken van vulkanen],
  label: <fig:Negatieve-Radiative-forcing>,
)

De schommelingen van de zon zelf zijn sinds 1750 verwaarloosbaar. @fig:Totale-algemene-effective-radiative-forcing telt alle positieve en negatieve factoren op over de periode 1750–2019.

#figure(
  image("assets/Totale-algemene-effective-radiative-forcing.png", width: 90%),
  caption: [Verandering in effective radiative forcing van 1750 tot 2019],
  label: <fig:Totale-algemene-effective-radiative-forcing>,
)

Uit @fig:Totale-algemene-effective-radiative-forcing blijken vijf kernpunten:
- CO#sub[2] levert met 2,16 W/m² de grootste bijdrage, waardoor het klimaatdebat zo vaak over CO#sub[2] gaat.
- Andere broeikasgassen (methaan, N#sub[2]O, halogeengassen) en ozon geven eveneens een positieve bijdrage.
- Kleinere positieve bijdragen komen van waterdamp in de stratosfeer, vuile sneeuw en ijs (bijvoorbeeld op Groenland, waar donkerdere sneeuw minder zonlicht terugkaatst) en condensstrepen van vliegtuigen.
- Veranderend landgebruik kaatst meer zonlicht terug en geeft daardoor een kleine negatieve forcing.
- Aerosolen leveren de grootste negatieve bijdrage, maar de onzekerheid op dit effect is groter dan bij de broeikasgassen.

Alle menselijke factoren samen geven een effective radiative forcing van 2,72 W/m². De broeikasgassen alleen geven meer dan dat totaal, maar de aerosolen compenseren een deel van hun opwarmende effect. Samen tonen de vijf bewijzen aan dat we de opwarming alleen kunnen stoppen door minder broeikasgassen uit te stoten.

== Internationale afspraken <sec:internationale-afspraken>

Omdat de opwarming wereldwijd wordt veroorzaakt en wereldwijd gevolgen heeft, sloten 196 partijen in 2015 het *Akkoord van Parijs*. Daarin spraken ze af om de globale opwarming te beperken tot ruim onder 2 °C boven het pre-industriële niveau, en bij voorkeur tot 1,5 °C.

=== Het IPCC <sec:ipcc>

De temperatuurdoelen van het Akkoord van Parijs komen uit wetenschappelijk onderzoek. Het *IPCC* (_Intergovernmental Panel on Climate Change_) brengt om de 5 à 7 jaar een _assessment report_ uit waarin staat hoe het klimaat ervoor staat en wat er nodig is om de doelen te halen. Zo'n rapport vat honderden wetenschappelijke studies samen en wordt door honderden wetenschappers nagelezen.

@fig:Alle-IPCC-reports toont hoe elk IPCC-rapport tot een volgende stap in het internationale klimaatbeleid leidde, van het VN-klimaatverdrag (UNFCCC), het Kyoto-protocol, de focus op de impact van klimaatverandering en het doel van 2 °C tot het Akkoord van Parijs en het Klimaatpact van Glasgow.

#figure(
  text(size: 8pt, fig-diagram(
    spacing: (0.3cm, 1.1cm),
    node-stroke: none,
    node-fill: none,
    node-inset: 4pt,
    ..(
      ("First", "1990", "UNFCCC"),
      ("Second", "1996", [Kyoto- \ protocol]),
      ("Third", "2001", [Focus op \ impact van \ klimaat]),
      ("Fourth", "2007", [Doel van \ 2 °C]),
      ("Fifth", "2013-14", [Akkoord \ van Parijs]),
      ("Sixth", "2021", [Klimaatpact \ van Glasgow]),
    ).enumerate().map(((i, r)) => (
      fletcher.node((i, 0), [*#r.at(0) Assessment \ Report*]),
      fletcher.node((i, 1), r.at(1)),
      fletcher.node((i, 2), r.at(2), shape: fletcher.shapes.rect, stroke: 0.7pt + schoolBlue, corner-radius: 4pt, fill: schoolBlue.lighten(90%)),
      fletcher.edge((i, 0), (i, 1), "-"),
      fletcher.edge((i, 1), (i, 2), "-|>"),
      if i < 5 { fletcher.edge((i, 1), (i + 1, 1), "-|>") },
    )).flatten().filter(x => x != none),
  )),
  caption: [De zes assessment reports van het IPCC en het klimaatbeleid dat erop volgde],
  label: <fig:Alle-IPCC-reports>,
)

=== Reasons for Concern <sec:reasons-for-concern>

Om duidelijk te maken waarom precies de grenzen van 1,5 °C en 2 °C zijn gekozen, deelt het IPCC de klimaatrisico's op in vijf *Reasons for Concern* (RFC):
+ RFC1: unieke en bedreigde systemen
+ RFC2: extreme weersomstandigheden
+ RFC3: verdeling van de impact
+ RFC4: globale, opgetelde impact
+ RFC5: grootschalige, eenmalige gebeurtenissen

@fig:RFCs visualiseert die vijf categorieën in een *burning ember diagram*.

#figure(
  image("assets/RFC's.png", width: 80%),
  caption: [Impact en risico per Reason for Concern, in functie van de opwarming],
  label: <fig:RFCs>,
)

Een burning ember diagram lees je als volgt:
- De verticale as geeft de opwarming ten opzichte van het pre-industriële niveau weer.
- De kleur van elke kolom toont hoe groot het extra risico door klimaatverandering is bij die opwarming, van wit (niet merkbaar) over geel (matig) en rood (hoog) tot paars (zeer hoog).
- De grijze band duidt de gemiddelde opwarming van 2006–2015 aan.
- De letters naast een kolom geven aan hoe zeker de overgang naar een hogere risicoklasse is (L = laag, M = gemiddeld, H = hoog, VH = zeer hoog).

Naarmate de opwarming toeneemt, stijgen de risico's sterk. Bij 1,5 °C zijn er al duidelijke risico's, maar vanaf 2~°C worden die risico's veel groter. @fig:Menselijke-concern-RCSs toont hetzelfde principe voor afzonderlijke natuurlijke, beheerde en menselijke systemen, zoals koraalriffen, het Noordpoolgebied, visserij, oogsten en hittedoden.

#figure(
  image("assets/Menselijke-concern-RCS's.png", width: 80%),
  caption: [Impact en risico voor natuurlijke, beheerde en menselijke systemen],
  label: <fig:Menselijke-concern-RCSs>,
)

Uit deze risicoanalyses volgt dat 1,5 °C de aanvaardbare grens is en 2 °C de absolute grens, omdat de risico's daarboven te groot worden.

== Carbon budget <sec:carbon-budget>

Om het temperatuurdoel van 1,5 °C of 2 °C te vertalen naar concrete uitstootgrenzen, gebruikt het klimaatbeleid het *carbon budget*.

#concept(title: "Carbon budget")[
  De hoeveelheid CO#sub[2] die we nog mogen uitstoten om onder een temperatuurdoel te blijven, zoals 1,5 °C. Zodra het carbon budget op is, halen we dat doel niet meer.
]

#wrap-figure(
  image("assets/Lineaire-relatie-temperatuur-groei-en-Co2.png", width: 10cm),
  caption: [Opwarming in functie van de totale CO#sub[2]-uitstoot sinds 1850],
  label: <fig:Lineaire-relatie-temperatuur-groei-en-Co2>,
)[
  Het carbon budget werkt omdat de opwarming bijna lineair stijgt met de totale CO#sub[2]-uitstoot sinds de industriële revolutie (@fig:Lineaire-relatie-temperatuur-groei-en-Co2). Wanneer de helft van het budget is verbruikt, is dus ook ongeveer de helft van de bijhorende opwarming bereikt.

  Gerekend vanaf het begin van de industriële revolutie is vandaag al ongeveer 80 % van het carbon budget voor 1,5 °C verbruikt, zodat er nog ongeveer 20 % overblijft. Omdat er onzekerheid zit op die lineaire relatie, moet je een kleiner budget kiezen als je zekerder wilt zijn dat je het doel haalt. Het gehanteerde budget is zo gekozen dat we 66 % kans hebben om onder de doelen van het Akkoord van Parijs te blijven.
]

=== Andere broeikasgassen <sec:gwp>

Naast CO#sub[2] dragen ook andere broeikasgassen bij aan de opwarming. Om ze eerlijk met CO#sub[2] te vergelijken, drukken wetenschappers hun sterkte uit met het *global warming potential* (GWP).

#concept(title: "Global warming potential (GWP)")[
  Je stoot eenmalig 1 kg van een gas uit en telt de radiative forcing ervan op over een vaste periode, meestal 100 jaar. Die waarde vergelijk je vervolgens met 1 kg CO#sub[2].
]

#voorbeeld(title: "Methaan")[
  Methaan heeft een GWP van 23, wat betekent dat 1 kg methaan de aarde over 100 jaar evenveel opwarmt als 23 kg CO#sub[2]. Je drukt die uitstoot dan uit als 23 kg CO#sub[2]-equivalenten.
]

@tab:gwp vergelijkt de GWP-waarden van de belangrijkste broeikasgassen over 100 jaar, gebaseerd op het IPCC-rapport van 2001.

#figure(
  table(
    columns: 2,
    align: (left, right),
    [*Broeikasgas*], [*GWP over 100 jaar*],
    [CO#sub[2]], [1],
    [CH#sub[4] (methaan)], [23],
    [N#sub[2]O], [296],
    [HFC-23], [12 000],
    [HFC-134a], [1 300],
    [SF#sub[6]], [22 200],
  ),
  caption: [Global warming potential over 100 jaar],
  label: <tab:gwp>,
)

Gelukkig stoten we van de sterkste gassen veel minder uit dan van CO#sub[2]. Het nieuwere IPCC-rapport van 2021 schat het GWP voor methaan licht hoger in op 27 à 30 en voor N#sub[2]O iets lager op 273.

_Methaan krijgt veel aandacht in het klimaatbeleid, omdat het veel korter in de atmosfeer blijft dan CO#sub[2]. Stoppen we met methaan uitstoten, dan winnen we een deel van het carbon budget terug._

== Emissiepaden <sec:emission-pathways>

Het carbon budget bepaalt hoeveel we in totaal nog mogen uitstoten om het Akkoord van Parijs te halen. Voor de eindtemperatuur maakt het weinig uit of we die uitstoot in 10 jaar of in 50 jaar afbouwen, zolang we onder het totale budget blijven.

#wrap-figure(
  image("assets/IPPC-4-pathway-emission-reduction.png", width: 9cm),
  caption: [Netto globale CO#sub[2]-uitstoot in vier modelpaden van het IPCC],
  label: <fig:IPPC-4-pathway-emission-reduction>,
)[
  Het IPCC tekende vier voorbeeldpaden (P1 tot P4) uit om de uitstoot tijdig terug te dringen (@fig:IPPC-4-pathway-emission-reduction). In elk van die paden zakt de netto uitstoot tussen 2050 en 2060 naar nul.

  De meeste paden vragen op het einde *negatieve emissies*, wat betekent dat we meer CO#sub[2] uit de lucht halen dan we nog uitstoten. P1 steunt het minst op negatieve emissies en P4 het meest, al bestaat de technologie om dat op grote schaal te doen vandaag nog niet.
]

@fig:Meer-detail-4-paden splitst de vier modelpaden op in drie bijdragen:
+ minder uitstoot uit fossiele brandstoffen en industrie
+ landbouw, bosbouw en ander landgebruik (AFOLU, _agriculture, forestry and other land use_)
+ negatieve emissies, bijvoorbeeld via BECCS (bio-energie met CO#sub[2]-opvang en -opslag) en DACCS (CO#sub[2] rechtstreeks uit de lucht halen en opslaan)

#figure(
  image("assets/Meer-detail-4-paden.png", width: 90%),
  caption: [Bijdragen aan de netto CO#sub[2]-uitstoot in de vier modelpaden],
  label: <fig:Meer-detail-4-paden>,
)

BECCS is omstreden, omdat de teelt van biomassa veel land en water vraagt die dan niet meer voor voedsel gebruikt kunnen worden. Alle vier de paden vereisen dat de economie sterk koolstofarm wordt. Omdat landgebruik maar een beperkte rol kan spelen en er veel onzekerheid blijft over negatieve emissies, zijn deze IPCC-paden op dit moment nog niet realistisch en moeten we een haalbaar pad vinden dat de uitstoot toch voldoende verlaagt.

=== Liggen we op koers? <sec:are-we-on-track>

Om na te gaan of het echte klimaatbeleid in de buurt komt van deze paden, brengt de VN elk jaar een *Emissions Gap Report* uit. Dat rapport vergelijkt de huidige en geplande uitstoot met wat nodig is voor het Akkoord van Parijs, waarbij de plannen van landen om hun uitstoot te verminderen *Nationally Determined Contributions* (NDC) heten.

@fig:NDC toont het verschil tussen het beleid van 2010, het huidige beleid en de paden voor 2 °C en 1,5 °C.

#figure(
  image("assets/NDC.png", width: 90%),
  caption: [Globale uitstoot in verschillende scenario's en de kloof met de paden voor 2 °C en 1,5 °C (UNEP, 2021)],
  label: <fig:NDC>,
)

Uit @fig:NDC blijkt dat beleid wel degelijk werkt. Met het beleid van 2010 zou de uitstoot in 2030 ongeveer 64 Gt CO#sub[2]-eq bedragen, terwijl die met het huidige beleid zakt naar ongeveer 55 Gt. Toch blijft er een grote kloof van 11 à 13 Gt voor 2 °C en 25 à 28 Gt voor 1,5 °C, waardoor landen strenger beleid moeten maken en dat ook strikt moeten uitvoeren.

We liggen dus niet op koers. Volgens het Emissions Gap Report van 2023 leiden de huidige plannen van landen tot 2,5 à 2,9 °C opwarming, en het huidige beleid zelfs tot ongeveer 3 °C, wat een enorme impact zou hebben op mens en natuur.

_Deze video toont wat het huidige scenario zou betekenen: #link("https://www.youtube.com/watch?v=LxgMdjyw8uw&t=521s")[YouTube]. Hij is 4 jaar oud, dus niet helemaal up-to-date, maar geeft een goed overzicht van de gevolgen van klimaatverandering. Een kanaal dat het klimaat goed opvolgt, is #link("https://www.youtube.com/@SimonClark")[Simon Clark]._

== Klimaatscenario's <sec:climate-scenarios>

Nu we weten dat de huidige beloftes nog niet volstaan, rijst de vraag wat we in de toekomst kunnen verwachten als we het Akkoord van Parijs wel of niet halen.

=== Representative Concentration Pathways <sec:rcp>

Klimaatscenario's worden berekend met klimaatmodellen. Omdat een klimaatmodel op een supercomputer draait en duur is, kunnen wetenschappers niet elke mogelijke toekomst tot 2100 doorrekenen. Daarom kiest het IPCC enkele *Representative Concentration Pathways* (RCP's), typische verlopen van de broeikasgasconcentratie.

Het getal achter RCP staat voor de radiative forcing (@sec:radiative-forcing) in 2100, zodat RCP8.5 overeenkomt met 8,5 W/m², RCP6 met 6 W/m², RCP4.5 met 4,5 W/m² en RCP2.6 met 2,6 W/m². @fig:RCPs toont de bijhorende uitstoot en verwachte opwarming tegen 2100.

#figure(
  image("assets/RCP's.png", width: 65%),
  caption: [Uitstoot in de verschillende RCP's, met de verwachte opwarming in 2100 (Global Carbon Project)],
  label: <fig:RCPs>,
)

In het laatste IPCC-rapport (2021) heten deze scenario's *SSP's* (_Shared Socioeconomic Pathways_), omdat ze een sociaal-economisch verhaal koppelen aan een RCP. SSP1-2.6 stelt bijvoorbeeld een duurzame wereld voor met een radiative forcing van 2,6 W/m². @tab:ssp-opwarming geeft per SSP de beste schatting van de opwarming als gemiddelde over 20 jaar, samen met het _very likely_ bereik op lange termijn.

#figure(
  table(
    columns: 5,
    align: (left, center, center, center, center),
    table.header([*Scenario*], [*2021–2040*], [*2041–2060*], [*2081–2100*], [*Bereik 2081–2100*]),
    [SSP1-1.9], [1,5], [1,6], [1,4], [1,0 – 1,8],
    [SSP1-2.6], [1,5], [1,7], [1,8], [1,3 – 2,4],
    [SSP2-4.5], [1,5], [2,0], [2,7], [2,1 – 3,5],
    [SSP3-7.0], [1,5], [2,1], [3,6], [2,8 – 4,6],
    [SSP5-8.5], [1,6], [2,4], [4,4], [3,3 – 5,7],
  ),
  caption: [Opwarming in °C ten opzichte van 1850–1900: beste schatting per periode en _very likely_ bereik op lange termijn (IPCC, 2021)],
  label: <tab:ssp-opwarming>,
)

Wanneer we @tab:ssp-opwarming naast het Akkoord van Parijs leggen, zien we duidelijke verschillen:
- Enkel met *SSP1-1.9* zijn we vrij zeker dat we ruim onder 2 °C blijven.
- Met *SSP1-2.6* hebben we nog een goede kans, met een bereik van 1,3 tot 2,4 °C tegen het einde van de eeuw.
- De hogere scenario's halen het doel niet. *SSP5-8.5* (3,3 tot 5,7 °C) past helemaal niet bij Parijs en komt overeen met een wereld zonder klimaatbeleid.

Ook de verwachte opwarming bij de huidige beloftes en het huidige beleid (@sec:are-we-on-track) wordt uit deze klimaatmodellen afgeleid.

=== Regionale verschillen <sec:regionale-verschillen>

De globale gemiddelde opwarming vertelt niet het hele verhaal, omdat de opwarming niet overal even groot is (@fig:Warming-op-de-planeet):
- *Land* warmt sterker op dan het globale gemiddelde en de *oceaan* minder sterk, omdat de oceaan een grote warmtecapaciteit heeft en dus veel meer energie nodig heeft om op te warmen.
- De *poolgebieden* warmen het sterkst op. Bij 4 °C globale opwarming wordt het in het Noordpoolgebied meer dan 7 °C warmer, met grote gevolgen voor de ijskappen en het zee-ijs.

#figure(
  image("assets/Warming-op-de-planeet.png", width: 100%),
  caption: [Gesimuleerde verandering van de jaarlijkse gemiddelde temperatuur bij 1,5 °C, 2 °C en 4 °C globale opwarming (IPCC, 2021)],
  label: <fig:Warming-op-de-planeet>,
)

Naast de temperatuur verandert ook de neerslag sterker naarmate de opwarming groter wordt (@fig:Regenval-veranderingen). In de tropen en de poolgebieden valt er meer neerslag, terwijl er in de subtropen juist minder valt. Grof gezegd worden *natte gebieden natter en droge gebieden droger*, al bestaan er regionale uitzonderingen, en extreme neerslag neemt bijna overal toe.

#figure(
  image("assets/Regenval-veranderingen.png", width: 100%),
  caption: [Gesimuleerde verandering van de jaarlijkse neerslag bij 1,5 °C, 2 °C en 4 °C globale opwarming (IPCC, 2021)],
  label: <fig:Regenval-veranderingen>,
)

Veel andere gevolgen komen in deze cursus niet uitgebreid aan bod, zoals het smelten van berggletsjers, verlies aan biodiversiteit, hittegolven, droogte, bosbranden en overstromingen aan de kust. Voor al die gevolgen geldt dezelfde regel: #important[hoe groter de opwarming, hoe groter de verandering], en precies daarom mikt het Akkoord van Parijs op ruim onder 2 °C.

=== Futures wheel <sec:future-wheels>

#wrap-figure(
  image("assets/Future-wheels.png", width: 6cm),
  caption: [Futures wheel voor "natte gebieden worden natter, droge gebieden droger"],
  label: <fig:Future-wheels>,
)[
  Omdat een verandering in temperatuur of neerslag een hele keten van gevolgen in gang zet, gebruiken onderzoekers soms een *futures wheel* (@fig:Future-wheels). Dat schema ordent de directe en indirecte gevolgen van één verandering in drie stappen:
  + In het midden staat de oorspronkelijke verandering.
  + Rond het midden staan de directe gevolgen.
  + Rond elk direct gevolg staan de indirecte gevolgen, enzovoort.

  In het voorbeeld van @fig:Future-wheels worden droge gebieden droger, met als direct gevolg meer bosbranden. Die bosbranden leiden tot verlies van dieren en ecosystemen, maar ook tot schade aan huizen en infrastructuur. Het verlies van ecosystemen verlaagt vervolgens de biodiversiteit, terwijl de schade aan infrastructuur economische verliezen veroorzaakt.

  In werkelijkheid heeft elk gevolg nog veel meer vertakkingen en beïnvloeden de gevolgen elkaar ook onderling. Een futures wheel toont dus niet alles, maar het helpt je wel om je gedachten te ordenen en inzicht te krijgen in de kettingreacties van een verandering.
]

== Zeespiegelstijging <sec:zeespiegel>

We zoomen nu in op één gevolg van klimaatverandering in het bijzonder, namelijk de stijging van de zeespiegel. Die vormt vooral een bedreiging voor laaggelegen landen, en bij hogere opwarming stijgt ook de kans op plotse veranderingen doordat ijskappen kunnen desintegreren.

=== Oorzaken <sec:zeespiegel-oorzaken>

De globale zeespiegel stijgt door vier oorzaken, weergegeven in @fig:Zeespiegel-steiging-redenen:
+ *Thermische uitzetting*, doordat warmer zeewater een groter volume inneemt.
+ *Smeltende gletsjers*, omdat ijs dat op land lag als water naar zee stroomt.
+ *Smeltende ijskappen* van Groenland en Antarctica, volgens hetzelfde mechanisme.
+ *Minder water op land*, vooral door grondwater dat mensen oppompen en dat uiteindelijk in zee belandt.

Daarnaast kan het kustland zelf zakken of rijzen, waardoor de *relatieve zeespiegel* op die plaats verandert, zelfs als het globale zeeniveau gelijk zou blijven.

#figure(
  image("assets/Zeespiegel-steiging-redenen.png", width: 80%),
  caption: [Componenten van de zeespiegelstijging: gletsjers, grondwater, thermische uitzetting en ijskappen],
  label: <fig:Zeespiegel-steiging-redenen>,
)

=== Opwarming van de oceaan <sec:zeewarming>

De eerste oorzaak, thermische uitzetting, hangt samen met de enorme warmteopname door de zee. De oceanen hebben ongeveer #important[90 % van de extra warmte] door klimaatverandering opgenomen (@fig:Zeewarming). Daarmee hebben ze de opwarming van de atmosfeer sterk afgeremd, maar omdat het zeewater daardoor uitzet, was thermische uitzetting de grootste oorzaak van de zeespiegelstijging in de voorbije eeuw.

#figure(
  image("assets/Zeewarming.png", width: 85%),
  caption: [Opgenomen warmte in de oceaan sinds 1940, in zettajoule, voor de lagen 0–700 m en 700–2000 m (Carbon Brief, 2018)],
  label: <fig:Zeewarming>,
)

=== Gletsjers <sec:gletchers>

De tweede oorzaak zijn de gletsjers, die overal ter wereld krimpen. @fig:Smelten-Gletchers toont modelsimulaties voor de *Aletschgletsjer*, een van de grootste gletsjers van de Alpen.

#figure(
  image("assets/Smelten-Gletchers.png", width: 90%),
  caption: [De Aletschgletsjer in 2017 en de prognose voor 2100 bij ongeveer 4,3 °C en 2 °C opwarming],
  label: <fig:Smelten-Gletchers>,
)

De simulaties laten een duidelijk verschil zien tussen de scenario's:
- De gletsjertong die nu laag in het dal ligt, verdwijnt tegen 2100 zeker, ook bij een lage opwarming.
- Bij 2 °C opwarming blijft er enkel ijs hoog in de bergen over.
- Bij 4,3 °C opwarming verdwijnt de gletsjer bijna volledig.

=== IJskappen <sec:polar-ice-caps>

De derde oorzaak vormen de ijskappen van Groenland en Antarctica, waarvan wetenschappers de massa opvolgen met satellieten. De GRACE-satellieten meten bijvoorbeeld kleine veranderingen in het zwaartekrachtveld van de aarde. Uit die metingen blijkt dat Antarctica sinds 2002 gemiddeld 149 gigaton ijs per jaar verliest (@fig:Antartica-Smelten), vooral in West-Antarctica rond de Pine Island-gletsjer waar gletsjers in de oceaan uitmonden. Ook Groenland verliest veel ijs.

#figure(
  image("assets/Antartica-Smelten.png", width: 70%),
  caption: [Massaverlies van de Antarctische ijskap volgens de GRACE-satellieten, 2002–2020 (NASA/JPL, 2021)],
  label: <fig:Antartica-Smelten>,
)

Als al het ijs zou smelten, stijgt de zeespiegel met 58 m voor Antarctica en met 7 m voor Groenland, zodat zelfs een klein massaverlies van deze ijskappen al zwaar doorweegt. Hoewel Antarctica het grootste totale potentieel heeft, zal Groenland de komende eeuw naar verwachting meer bijdragen aan de stijging.

=== Waargenomen en verwacht <sec:zeespiegelstijging>

Sinds 1970 is de zeespiegel al met ongeveer 11 cm gestegen. @fig:zeespiegel-stijging splitst die waargenomen stijging op per oorzaak:
- De opwarming van de oceaan, vooral in de bovenste lagen, verklaart ongeveer de helft van de stijging.
- De gletsjers vormen de tweede grootste bijdrage.
- De ijskappen van Groenland en Antarctica dragen tot nu toe nog minder bij, maar hun aandeel groeit.
- Ook de afname van grondwater op land draagt bij.

#figure(
  image("assets/zeespiegel-stijging.png", width: 45%),
  caption: [Bijdragen aan de globale zeespiegelstijging, 1971–2018 (IPCC, 2021)],
  label: <fig:zeespiegel-stijging>,
)

Hoeveel de zeespiegel nog verder stijgt, hangt af van onze uitstoot en dus van het klimaatscenario. Volgens het vijfde IPCC-rapport (2014) stijgt de zeespiegel tegen 2100 met ongeveer 25 cm tot 1 m, afhankelijk van het verschil tussen RCP2.6 en RCP8.5 (@fig:Global-Sea-level-rise).

#figure(
  image("assets/Global-Sea-level-rise.png", width: 45%),
  caption: [Verwachte globale zeespiegelstijging tot 2100 voor RCP2.6 (blauw) en RCP8.5 (rood) (IPCC, 2014)],
  label: <fig:Global-Sea-level-rise>,
)

Ook in de toekomst blijven thermische uitzetting en gletsjers belangrijke bijdragen leveren, maar het aandeel van de ijskappen groeit tegen het einde van de eeuw (@fig:Projection-zeespiegel-stijging). Bij Antarctica is de onzekerheid het grootst, omdat de ijskap kan desintegreren en dat proces moeilijk terug te draaien is, waardoor de impact op langere termijn nog veel groter kan worden.

#figure(
  image("assets/Projection-zeespiegel-stijging.png", width: 100%),
  caption: [Verwachte bijdragen aan de zeespiegelstijging onder SSP1-2.6 en SSP5-8.5; de pijl wijst op de grote onzekerheid bij Antarctica (IPCC, 2021)],
  label: <fig:Projection-zeespiegel-stijging>,
)

Doordat de zeespiegel al stijgt en ook bij lage uitstoot zal blijven stijgen, moeten we zowel de opwarming zo laag mogelijk houden (*mitigatie*) als ons voorbereiden op een hogere zee (*adaptatie*).

=== Risico voor kustgebieden <sec:risico-kustgebieden>

Het risico voor kustgebieden wordt net als bij de Reasons for Concern (@sec:reasons-for-concern) weergegeven in een burning ember diagram (@fig:Burning-ember-diagram-zeespiegelstijging). Links staat de verwachte zeespiegelstijging tegen 2100, met een mediaan van ongeveer 43 cm bij RCP2.6 en 84 cm bij RCP8.5 en een bovengrens rond 110 cm. Per type kustgebied toont de figuur twee kolommen, namelijk het risico zonder of met weinig aanpassing en het risico bij maximaal mogelijke aanpassing.

#figure(
  image("assets/Burning-ember-diagram-zeespiegelstijging.png", width: 90%),
  caption: [Extra risico door zeespiegelstijging voor vier types kustgebieden tegen het einde van de eeuw, zonder en met maximale aanpassing (IPCC, 2019)],
  label: <fig:Burning-ember-diagram-zeespiegelstijging>,
)

Hoewel het risico in elk gebied stijgt met de zeespiegel en overal al merkbaar is, verschilt het aanpassingsvermogen sterk per type kust:
- *Rijke kuststeden* lopen een matig tot hoog risico en hebben veel ruimte om zich aan te passen, maar ze kunnen zich toch niet tegen alles beschermen.
- *Stedelijke atollen en eilanden* worden het zwaarst getroffen, omdat het risico bij 1 m stijging zelfs met maximale aanpassing zeer hoog blijft. Dat toont de #important[grenzen van adaptatie].
- *Grote tropische landbouwdelta's* hebben enige ruimte voor aanpassing, maar het risico blijft matig tot hoog.
- *Arctische gemeenschappen* lopen een hoog risico dat maar deels weg te werken is met aanpassing.

=== Kosten van overstromingen <sec:kosten-overstromingen>

Kuststeden overstromen door de combinatie van een hogere zeespiegel, extreme neerslag en *stormvloed* (wind die het zeewater landinwaarts duwt). Veel grote steden, zoals Mumbai en Ho Chi Minh-stad, liggen precies aan de kust omdat de zee handel en verbindingen mogelijk maakt, en ongeveer 25 % van alle bedreigde stedelingen woont in China.

De Wereldbank schat de jaarlijkse kosten van overstromingen tegen het midden van de eeuw op miljarden dollars per stad (@fig:Annual-Flood-cost). Tegen dan krijgen meer dan 570 laaggelegen kuststeden te maken met minstens 0,5 m zeespiegelstijging, waardoor meer dan 800 miljoen mensen risico lopen door de stijgende zee en stormvloeden.

#figure(
  image("assets/Annual-Flood-cost.png", width: 90%),
  caption: [Geschatte jaarlijkse overstromingskosten per stad tegen het midden van de eeuw (Wereldbank)],
  label: <fig:Annual-Flood-cost>,
)

In België is de impact het grootst rond Antwerpen. De havens van Antwerpen en Rotterdam, de twee grootste van Europa, en de industrie errond zullen zich dus grondig moeten aanpassen.

== Wat kunnen we doen? <sec:collective-individual-action>

Gezien de grote gevolgen van verdere opwarming en zeespiegelstijging rijst de vraag wat we zelf en als samenleving kunnen ondernemen. De eerste stap is jezelf goed informeren.

=== Collectieve actie <sec:collective-action>

*Drawdown* is het kantelpunt waarop de hoeveelheid broeikasgassen in de atmosfeer stopt met stijgen en begint te dalen. Omdat de concentratie nog elk jaar toeneemt, hebben we dat punt nog niet bereikt.

De organisatie Project Drawdown rangschikt per sector (energie, transport, landgebruik, industrie, gebouwen, voedsel, ...) de oplossingen die tussen 2020 en 2050 de meeste uitstoot besparen, allemaal op basis van technologie die vandaag al bestaat. Hun Scenario 1 komt ongeveer overeen met een opwarming van 2 °C (@fig:Oplossingen-klimaatverandering).

#figure(
  image("assets/Oplossingen-klimaatverandering.png", width: 100%),
  caption: [Oplossingen met de grootste reductie tussen 2020 en 2050 in Scenario 1 van Project Drawdown, in Gt CO#sub[2]-eq],
  label: <fig:Oplossingen-klimaatverandering>,
)

De rechterkolom in @fig:Oplossingen-klimaatverandering toont hoeveel gigaton CO#sub[2]-equivalent elke oplossing kan besparen. Bovenaan staan minder voedselverspilling (88,5 Gt), een plantaardiger dieet (78,3 Gt) en gezinsplanning en onderwijs (68,9 Gt).

=== Individuele actie <sec:individual-action>

Naast collectieve maatregelen kun je ook als individu bijdragen op zes manieren:
+ *Stemmen* op politici die klimaatverandering ernstig nemen en de uitstoot willen verminderen.
+ *Je eigen carbon footprint verkleinen*, bijvoorbeeld door minder vlees te eten, minder te vliegen, minder met de auto te rijden, meer het openbaar vervoer en de fiets te nemen, hernieuwbare energie te gebruiken en meer te recycleren.
+ *Minder vliegen*, omdat vliegen een grote effective radiative forcing (ERF) heeft. Het grootste deel daarvan komt niet van de CO#sub[2]-uitstoot, maar van condensstrepen die cirruswolken vormen (geel in @fig:ERF-vliegen).
+ *Je eetpatroon aanpassen*, want voedsel heeft een grote impact op de uitstoot, vooral vlees. @fig:Impact-Voedsel toont de uitstoot per kilogram voedsel over de hele keten (landgebruik, boerderij, veevoer, transport, verpakking, ...). Een kilogram rundvlees veroorzaakt 99 kg CO#sub[2]-eq, terwijl een kilogram erwten minder dan 1~kg veroorzaakt.
+ *Investeren in hernieuwbare energie*, zoals zonnepanelen, windmolens, waterkracht en geothermie.
+ *Anderen motiveren* om hun carbon footprint te verkleinen, bijvoorbeeld via sociale media of door erover te praten met vrienden en familie.

#figure(
  image("assets/ERF-vliegen.png", width: 50%),
  caption: [ERF van de luchtvaart in 2018 (de eenheid op de as is mW/m²)],
  label: <fig:ERF-vliegen>,
)

#figure(
  image("assets/Impact-Voedsel.png", width: 100%),
  caption: [Uitstoot van broeikasgassen per kilogram voedsel, over de hele keten],
  label: <fig:Impact-Voedsel>,
)

_Persoonlijke note: De carbon footprint werd populair door een reclamecampagne van het oliebedrijf BP (2004–2006). Die campagne legde de verantwoordelijkheid voor klimaatverandering bij het individu, in plaats van bij de producenten van fossiele brandstoffen. Meer daarover: #link("https://www.wbur.org/onpoint/2023/12/19/how-big-oil-helped-push-the-idea-of-a-carbon-footprint")[WBUR, "How Big Oil helped push the idea of a carbon footprint"]._

== Links met andere challenges <sec:klimaat-links>

Zoals in het gelaagde model werd aangekondigd, staat klimaatverandering niet op zichzelf. @fig:Links-met-andere-challenges toont de voornaamste verbanden met de andere globale uitdagingen.

#figure(
  image("assets/Links-met-andere-challenges.png", width: 60%),
  caption: [De verbanden tussen klimaat en de andere uitdagingen in het gelaagde model],
  label: <fig:Links-met-andere-challenges>,
)

/ Demografie en migratie: Klimaatverandering stuurt migratie door extreem weer, zeespiegelstijging en tekorten aan voedsel en water, waardoor armoede en politieke instabiliteit toenemen. De meeste migranten blijven in eigen land en trekken van het platteland naar de stad, en vooral jongeren in het globale Zuiden voelen de gevolgen het hardst.

/ Grondstoffen: De productie van materialen stoot veel broeikasgassen uit. Minder gebruik, recycleren en hergebruik zijn daarom belangrijke stappen richting een circulaire economie.

/ Voedselzekerheid: Het weer tijdens het groeiseizoen bepaalt de oogst, en droogte en overstromingen vernietigen oogsten en verstoren aanvoerketens. Internationale handel kan regionale gevolgen opvangen, terwijl ons eigen eetpatroon sterk mee onze carbon footprint bepaalt.

/ Ongelijkheid: Het globale Zuiden droeg historisch het minst bij aan de uitstoot, maar wordt het hardst getroffen door de gevolgen. Het Green Climate Fund onder het VN-klimaatverdrag ondersteunt ontwikkelingslanden, en op COP27 (Sharm el-Sheikh, 2022) spraken landen voor het eerst een _loss and damage_-fonds af voor armere landen.

/ Energie: Fossiele brandstoffen veroorzaken veel broeikasgasuitstoot, maar energie-efficiëntie en hernieuwbare energie (zon, wind en waterkracht) verlagen die uitstoot en worden steeds competitiever. Ook kernenergie is koolstofarm.

/ Economie en global governance: Klimaatverandering heeft een grote economische impact en vraagt internationale samenwerking. De UNFCCC-conferenties op basis van de IPCC-rapporten hebben het beleid vooruitgeholpen, want het Emissions Gap Report toont dat beleid de verwachte uitstoot verlaagt, al is dat nog niet genoeg.

/ Urbanisatie en mobiliteit: Transport stoot veel broeikasgassen uit, vooral door fossiele voertuigen, terwijl compacte steden minder energie verbruiken. Steden hebben daarnaast eigen adaptatie nodig tegen hitte-eilanden en overstromingen, omdat verharde oppervlakken het regenwater niet laten infiltreren.
