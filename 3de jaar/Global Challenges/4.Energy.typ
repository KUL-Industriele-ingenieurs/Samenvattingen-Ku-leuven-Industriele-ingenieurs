#import "../../school-template.typ": *

= Energy <ch:energy>

== Introductie <sec:introductie-energie>

Alles in onze maatschappij draait op energie: huizen, ziekenhuizen, scholen, voedselproductie en transport. Het grootste deel komt nog van fossiele brandstoffen. Die zijn eindig en hebben een grote impact op het klimaat.

We moeten dus overschakelen op andere bronnen, maar ook minder energie gebruiken en minder verliezen. De goedkoopste en duurzaamste kWh is de kWh die je niet moet produceren.

In deze module bekijken we de energiebronnen en hun kosten, daarna het transport, het verbruik en de opslag van energie. Als laatste kijken we naar energiemarkten en beleid.

=== Wat is energie <sec:wat-is-energie>

Bij een energietekort daalt ons comfort. Bij veel klassieke energieomzettingen komt CO#sub[2] vrij. Daarom willen we een *energietransitie* naar een duurzaam, betrouwbaar en betaalbaar energiesysteem.

#theorie(title: "Wat is energie?")[

  *Energie* is wat in fysische zin verandering veroorzaakt: arbeid verrichten, iets opwarmen of een chemische reactie op gang brengen. *Vermogen* is hoeveel energie per tijdseenheid wordt omgezet.

  De vormen waarin we energie gebruiken heten *energievectoren*:
  - warmte (warm water, stoom)
  - elektriciteit
  - chemische energie in brandstoffen (benzine, diesel, aardgas)

  #block(breakable: false)[
    #table(
      columns: 3,
      table.header([*Grootheid*], [*Eenheid*], [*Opmerking*]),
      [Energie], [joule [J]], [],
      [Vermogen], [watt [W] = J/s], [],
      [Energie (praktisch)], [kilowattuur [kWh]], [1 kW gedurende 1 uur = 3,6 MJ],
    )
  ]

  Energie gaat nooit verloren en ontstaat niet uit het niets, ze wordt alleen omgezet in een andere vorm. Een deel van die omzetting is niet nuttig, bv. warmte door wrijving. Daarom is het *rendement* (conversion efficiency) van elke omzetting belangrijk.

]

Chemische energie sla je makkelijk op, elektriciteit niet: een batterij zet elektriciteit eerst om in chemische energie.

Sommige omzettingen werken in twee richtingen (een gsm-batterij opladen en ontladen), andere maar in één richting: een verbrandingsmotor zet brandstof om in beweging, maar remmen levert geen brandstof terug.

Ingenieurs bekijken een *energiesysteem* via een *energiebalans*: ingevoerde energie (elektriciteit, gas) is gelijk aan verbruik (verlichting, verwarming) plus verliezen. Voor een heel land staan links de import (olie, gas, steenkool, elektriciteit over de grens) en rechts de verbruikende sectoren. *Industrie*, *wonen* en *transport* zijn de grootste (@fig:Energie-balans-van-nederland). De balans van je eigen land vind je bij het International Energy Agency (IEA).

#figure(
  image("assets/Energie-balans-van-nederland.png", width: 18cm),
  caption: [Energiebalans van Nederland],
  label: <fig:Energie-balans-van-nederland>,
)

== Energiebronnen <sec:energiebronnen>

#concept(title: "Primaire vs secundaire energie")[

  *Primaire energie* komt in stabiele vorm in de natuur voor: olie, steenkool, zonlicht.

  *Secundaire energie* maken we zelf uit een primaire bron, bv. elektriciteit en waterstof. Ze bestaat soms in de natuur (bliksem), maar niet stabiel of geconcentreerd genoeg om te gebruiken.

]

*Hernieuwbare* bronnen raken niet op en blijven beschikbaar in de toekomst, maar zon en wind variëren sterk.

*Fossiele brandstoffen* (steenkool, olie, gas) zijn miljoenen jaren geleden ontstaan. Ze zijn eindig, en mogelijk zitten we al voorbij hun piekproductie. Ze bevatten koolstof die planten vroeger met fotosynthese uit de lucht haalden. Verbranden we ze nu, dan stijgt het CO#sub[2]-gehalte in de atmosfeer.

Duurzaamheid gaat over meer dan klimaat. Verbranding geeft ook fijn stof en stikstofoxiden (gezondheidsproblemen), er ontstaat afval en mijnbouw vernietigt landschappen.

Daarna moet de bron omgezet worden in een bruikbare vorm, zoals geraffineerde brandstof of elektriciteit. Hieronder staan de belangrijkste omzettingen.

=== Thermische energiebronnen <sec:thermic-energy>

#wrap-figure(
  image("assets/Coal-Plant.png", width: 7cm),
  caption: [Principe van een thermische centrale],
  label: <fig:Coal-Plant>,
)[

  *Steenkoolcentrale.* Bruin- of zwartkool wordt verbrand in een grote ketel (@fig:Coal-Plant). De warmte kookt water tot stoom onder hoge druk. Die stoom drijft een turbine aan, en de turbine een generator. De energie wordt dus in drie stappen omgezet: van chemisch naar thermisch (met as en CO#sub[2]), dan naar kinetisch en ten slotte naar elektrisch. Elke omzetting heeft verliezen, dus het totale rendement is *minder dan 40%*. Het grootste deel van de energie wordt nutteloze warmte. Kolencentrales zijn grote machines die hun vermogen moeilijk kunnen aanpassen.

  *Gascentrale (STEG, combined cycle).* Een moderne gascentrale heeft twee cycli. Eerst een gasturbine (compressor, verbrandingskamer, turbine, zoals een vliegtuigmotor) met een generator. De hete uitlaatgassen verwarmen daarna een ketel voor een stoomcyclus. Samen halen ze een rendement van *55 à 60%*. Gascentrales kunnen hun vermogen ook snel aanpassen.

  *WKK (warmtekrachtkoppeling, combined heat and power, CHP).* Zelfde gecombineerde cyclus, maar de restwarmte gaat naar een industrieel proces op hoge temperatuur (voedings- of chemische industrie). Ligt de uitlaattemperatuur dicht bij de procestemperatuur, dan is het totale rendement heel hoog.

  *Soorten gas.* Naast klassiek aardgas (fossiel methaan uit gasvelden) zijn er drie alternatieven:
  - *Schaliegas*: methaan uit opengebroken en chemisch behandelde gesteentelagen, met grote milieuproblemen.
  - *Biogas*: methaan uit vergisting van gewassen of organisch afval, in principe koolstofneutraal.
  - *Synthetisch gas*: chemisch gemaakt uit waterstof en een koolstofbron. Dat verschuift het probleem naar waterstofproductie.

  Biogas is koolstofneutraal omdat de planten kort ervoor evenveel CO#sub[2] opnamen. Om de gasvraag te dekken is echter enorm veel biomassa nodig, en die vraagt landbouwgrond die ook nodig is voor voedsel.

  *Kernenergie.* Ook hier wordt warmte via een stoomcyclus omgezet in elektriciteit. Kernenergie stoot geen CO#sub[2] uit, maar is *niet hernieuwbaar* omdat uranium en thorium ontgonnen moeten worden en eindig zijn:
  - *Kernsplijting (fission)*: zwaar element zoals uranium splitst in lichtere en geeft warmte. Het radioactieve afval vereist lange opslag.
  - *Kernfusie (fusion)*: lichte elementen smelten samen tot zwaardere met warmte. Commerciële werking vraagt nog decennia onderzoek.

  Commerciële splijtingscentrales zijn groot (honderden MW tot meer dan 1 GW) en weinig flexibel. Kleine, flexibele reactoren op uranium of thorium met minder afval zijn mogelijk. Ze duren echter nog decennia voor ze commercieel zijn, zodat ze het klimaatprobleem op korte termijn niet oplossen.
]

=== Hernieuwbare energiebronnen <sec:hernieuwbare-energie>

Deze bronnen maken elektriciteit rechtstreeks, zonder de verliesrijke thermodynamische omweg via stoom of gas.

*Zonne-energie.* *Fotovoltaïsche cellen (PV)* zijn halfgeleiders die direct of verstrooid zonlicht omzetten in gelijkstroom. Vermogenselektronica zet die om naar wisselstroom voor het net. Panelen liggen op daken, in velden, boven landbouwgrond of drijvend op water. Hernieuwbaar en geen CO#sub[2]-uitstoot, maar 's nachts geen productie.

*Windenergie.* Turbines met ingebouwde generator werken hernieuwbaar en zonder CO#sub[2]-uitstoot, maar zijn weerafhankelijk. Windparken op zee zijn wel vrij constant en voorspelbaar.

*Waterkracht.* Een dam houdt water tegen op een rivier of in de bergen voor een turbine met generator. De productie hangt af van regen en smeltende sneeuw. Omdat dammen en overstroomde valleien natuur vernietigen en mensen doen verhuizen, geldt waterkracht niet als echt hernieuwbaar en kan ze weinig uitbreiden.

#block(breakable: false)[
  #table(
    columns: 5,
    align: (left, center, center, center, left),
    table.header([*Bron*], [*Rendement*], [*CO#sub[2]*], [*Hernieuwbaar*], [*Grootste nadeel*]),
    [Steenkool], [< 40%], [ja], [nee], [CO#sub[2], fijn stof, weinig flexibel],
    [Gas (STEG)], [55–60%], [ja], [nee], [dure brandstof],
    [Kernsplijting], [], [nee], [nee], [radioactief afval, weinig flexibel],
    [Kernfusie], [], [nee], [nee], [nog decennia onderzoek],
    [Zon (PV)], [], [nee], [ja], [geen productie 's nachts],
    [Wind], [], [nee], [ja], [weerafhankelijk (op zee stabieler)],
    [Waterkracht], [], [nee], [niet echt], [vernietigt landschap, weinig uitbreiding],
  )
]

=== Kosten <sec:kosten-energie>

De kosten van elektriciteitsproductie vallen in twee groepen:
- *investeringskosten*: de bouw van de installatie
- *operationele kosten*: brandstof, systeemkosten, onderhoud, afvalverwerking

Een gascentrale is goedkoop om te bouwen maar heeft dure brandstof. Zon en wind kosten na de bouw bijna niets meer.

Om eerlijk te vergelijken gebruiken we de *levelized cost of electricity (LCOE)*: alle kosten over de hele levensduur, gedeeld door alle geproduceerde elektriciteit.

#frm(
  "Levelized cost of electricity",
  $"LCOE" = "totale kosten over de levensduur" / "totale geproduceerde energie over de levensduur"$,
  [met: LCOE in [€/kWh] of [\$/MWh]],
)

De meeste technologieën worden goedkoper naarmate ze rijper worden: de *leercurve*. Kernenergie is een uitzondering: strengere veiligheidseisen en afvalverwerking maakten ze duurder.

Zon en wind dalen het sterkst (@fig:Levelized-costs-of-energie-van-verschillende-technolgien). Door grootschalige productie en betere technologie daalde de PV-prijs met ongeveer een *factor 10 in tien jaar*. Zonne-energie is nu de goedkoopste elektriciteit, waardoor zon en wind snel groeiden.

#figure(
  image("assets/Levelized-costs-of-energie-van-verschillende-technolgien.png", width: 15cm),
  caption: [LCOE per technologie, wereldwijd],
  label: <fig:Levelized-costs-of-energie-van-verschillende-technolgien>,
)

Op systeemniveau moeten productie en verbruik op korte en lange termijn in evenwicht blijven. Met veel zonne-energie is er overdag een overschot en 's avonds een tekort. Dat toont de *duck curve* (@fig:System-load-en-time-of-day), zo genoemd omdat de curve op een eend lijkt. De overgang vraagt batterijen, regelbare centrales of uitwisseling met buurlanden.

Over meerdere dagen heb je ook bewolkte, windstille periodes: de *Dunkelflaute*. Ook daar is de oplossing een mix van technologieën en internationale uitwisseling.

#figure(
  image("assets/System-load-en-time-of-day.png", width: 12cm),
  caption: [Duck curve: netbelasting over een dag],
  label: <fig:System-load-en-time-of-day>,
)

=== Energienetwerken <sec:energie-network>

Netwerken brengen energie naar de verbruiker (elektriciteits-, warmte-, gas- en datanetwerken) op elke schaal: continent, land, stad, straat en in je eigen huis.

==== Elektriciteitsnet <sec:elektriciteit-netwerken>

@fig:Elektriciteit-grid toont de drie niveaus van het elektriciteitsnet:

#figure(
  image("assets/Elektriciteit-grid.png", width: 12cm),
  caption: [Opbouw van het elektriciteitsnet],
  label: <fig:Elektriciteit-grid>,
)

#block(breakable: false)[
  #table(
    columns: 3,
    align: (left, left, left),
    table.header([*Niveau*], [*Uitvoering*], [*Topologie*]),
    [Transmissienet (hoogspanning)],
    [hoogspanningslijnen, ondergrondse kabels, zeekabels; honderden km],
    [*mazen*: elk onderstation via meerdere lijnen verbonden (betrouwbaarheid)],

    [Distributienet], [ondergrondse kabels onder de straten, meerdere spanningen], [*radiaal*],
    [Huisinstallatie],
    [transformator verlaagt naar veilige spanning; net stopt formeel aan de meter],
    [radiaal: van zekeringkast naar stopcontacten en PV],
  )
]

Ondergrondse kabels zijn duurder en werken over beperkte afstand, tenzij je *gelijkstroom (DC)* gebruikt in plaats van wisselstroom. Het transmissienet ligt vooral op land, maar breidt uit op zee voor offshore windparken.

==== Andere netwerken <sec:gas-netwerken>

Het *gasnet* heeft dezelfde opbouw met een landelijk transmissiedeel en een lokaal distributiedeel. *Warmtenetten* bestaan alleen lokaal en verbinden een warmtebron (bv. industriële restwarmte) met nabije afnemers.

Al die netten werken niet zonder digitale sturing en beveiliging. Een betrouwbaar communicatienetwerk is dus nodig. Het energiesysteem is een *system of systems*.

== Energiegebruik <sec:energiegebruik>

=== Efficiëntie <sec:efficiency>

In de meeste Europese landen gaat ongeveer *1/3 naar industrie*, *1/3 naar transport* en de rest naar de gebouwde omgeving (verwarming, verlichting).

Consumenten zuinig laten zijn is moeilijk omdat de meeste mensen energiehoeveelheden en hun totale energiekost niet kennen. Verlichting toont hoe sterk het rendement kan stijgen:



#wrap-figure(
  image("assets/Energielabel-EU.png", width: 4cm),
  caption: [EU-energielabel van een wasmachine],
  label: <fig:Energielabel-EU>,
)[

  #block(breakable: false)[
    #table(
      columns: 2,
      align: (left, left),
      table.header([*Technologie*], [*Verbruik voor hetzelfde licht*]),
      [Gloeilamp (Edison)], [rendement < 20%: 80% wordt warmte],
      [Spaarlamp (eind 20e eeuw)], [ongeveer 4× minder dan gloeilamp],
      [LED], [8 à 10× minder dan gloeilamp, en gaat veel langer mee],
    )
  ]

  Bij een aankoop (bv. wasmachine) kijk je naar prestaties en prijs. Bijna niemand rekent de *terugverdientijd* uit. Daarom tonen *energielabels* (@fig:Energielabel-EU) kwalitatief (klasse A–G) en kwantitatief (kWh per 100 cycli) het verbruik. Soms verbiedt de overheid een technologie, zoals de verkoop van gloeilampen.


  Een toestel dat 10× zuiniger is, geeft geen 10× lager verbruik. Dat komt door het *rebound-effect*:
  - *Direct rebound*: mensen laten een zuinige LED langer branden. Dat compenseert ongeveer *20%* van de mogelijke besparing.
  - *Indirect rebound*: het bespaarde geld gaat naar andere producten die energie verbruiken. Ongeveer *10%* van de besparing.

  Het *prebound-effect*: veel mensen hebben een klein budget en kunnen zich nieuwe zuinige technologie niet veroorloven.
]

=== Energieconsumptie <sec:energieconsumptie>

Een gezin in België verbruikt ongeveer *4 MWh elektriciteit per jaar*. Voor verwarming (bv. met aardgas) is dat *3 à 4× meer*.

*Gebouwen.* Steeds meer daken krijgen PV-panelen. Omdat overdag niemand thuis is en de zon overal tegelijk schijnt, gaat het overschot naar het net, wat het lokale net kan overbelasten. Oplossingen: lokaal verbruik activeren of een thuisbatterij.

Gebouwen isoleren is altijd goed. Voor verwarming willen we weg van gas en olie. De beste technologie is de *warmtepomp*: een elektrisch aangedreven thermodynamische machine die warmte uit de omgeving opwaardeert. Ze verbruikt *3 à 5× minder energie* en stoot veel minder CO#sub[2] uit.

Waterstof in het gasnet in plaats van aardgas lijkt een optie, maar het rendement is slecht. De keten is lang:
+ duurzame waterstof maken met *elektrolyse* (elektriciteit splitst water in waterstof en zuurstof)
+ comprimeren en verdelen
+ thuis verbranden, of in een brandstofcel terug omzetten in elektriciteit
Elke stap heeft verliezen. De waterstofroute is daardoor *5 à 6× minder efficiënt* dan een warmtepomp.

*Transport.* Een batterij-elektrische auto biedt grote voordelen tegenover fossiele en waterstofauto's:
- verbruik: ongeveer 15 kWh per 100 km
- CO#sub[2]-uitstoot: *minstens 3× lager* dan benzine of diesel, en nul bij volledig duurzame elektriciteit
- stiller, en geen uitstoot van stikstofoxiden of fijn stof
- rijdt met dezelfde primaire energie *3 à 4× verder* dan een waterstofauto

Voor lange afstanden (scheepvaart, vliegtuigen) blijft volledig elektrisch moeilijk. Daar komen waarschijnlijk *synthetische brandstoffen* op basis van waterstof: een *indirecte elektrificatie*.

*Industrie.* Elektrische processen vervangen fossiele, maar niet alles kan direct elektrisch omdat chemische processen koolstof en waterstof (nu uit fossiele brandstof) als bouwstenen nodig hebben. Voor koolstof is een circulaire bron nodig en voor waterstof veel elektriciteit.

== Energieopslag <sec:energieopslag>

Opslag van elektriciteit is nodig voor de elektrische auto en de thuisbatterij. De *lithiumbatterij* maakt de energietransitie mogelijk. Door massaproductie daalde haar prijs met een *factor 10 in tien jaar*.

Moderne lithiumbatterijen:
- kunnen honderden tot duizenden keren geladen en ontladen worden zonder veel capaciteit te verliezen
- zijn compact: hoge energie- en vermogensdichtheid
- bevatten geen kobalt meer (oudere types wel, en kobalt is giftig)
- zijn volledig recycleerbaar

Batterijen balanceren productie en verbruik op *korte termijn*: binnen een dag of een week. Voor *lange termijn*, tussen seizoenen, zijn andere vormen nodig: *thermische opslag* of *pompcentrales* met grote waterbekkens.

== Energiebeleid <sec:energiebeleid>

=== Energiemarkten <sec:energiemarkten>

Sinds de eeuwwisseling is de Europese elektriciteits- en gasmarkt een *vrije markt* waarin vraag en aanbod de prijs bepalen in plaats van een vaste prijs.

Vroeger betaalde je per verbruikte kWh, liter of m#super[3]. Omdat zon en wind bijna zonder productiekosten werken en het net zwaarder belast wordt, hangt de prijs vooral af van investeringen. Nieuwe tarieven verschuiven daarom van verbruik (kWh) naar kapitaalkosten (*capaciteitstarief*).

Voor dynamische tarieven zijn nieuwe businessmodellen en *digitale meters* nodig. Elke Europese verbruiker krijgt binnenkort een digitale meter, wat databeheer tot een grote uitdaging maakt.

=== Energiebeleid <sec:energiepolicy>

De transitie vraagt samenwerking tussen alle bestuursniveaus: Europa, land en lokaal bestuur. *Europese richtlijnen* (directives) leggen de basis van de energiemarkten en zetten doelen voor efficiëntie en decarbonisatie.

Een voorbeeld is het *Emission Trading System (ETS)*: bedrijven krijgen verhandelbare CO#sub[2]-uitstootrechten waarvan het aantal sterk daalt tegen het midden van de eeuw. Zo winnen de technologieën die CO#sub[2] het goedkoopst vermijden. In de praktijk werkt dit als een *koolstoftaks* op elektriciteit en industriële producten, waarschijnlijk later uitgebreid naar transport en ander fossiel gebruik.

== Bigger picture <sec:bigger-picture>

De energietransitie gebeurt geleidelijk over generaties. Omdat de meeste technologie al bestaat en betaalbaar wordt via nieuwe businessmodellen, hoeven we niet in te leveren op comfort en wordt energie niet onbetaalbaar. @fig:Energie-Links-met-andere-challenges vat de verbanden tussen energie en de andere uitdagingen samen.

#figure(
  image("assets/Energie-Links-met-andere-challenges.png", width: 10cm),
  caption: [Links van energie met de andere challenges],
  label: <fig:Energie-Links-met-andere-challenges>,
)
