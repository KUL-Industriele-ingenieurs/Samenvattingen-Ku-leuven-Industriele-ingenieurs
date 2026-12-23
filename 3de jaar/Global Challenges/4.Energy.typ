#import "../../school-template.typ": *

= Energy <ch:energy>

== Introductie <sec:introductie-energie>

Alles in onze maatschappij draait op energie: huizen, ziekenhuizen, scholen, voedselproductie en transport. Het grootste deel komt nog van fossiele brandstoffen. Die zijn eindig en hebben een grote impact op het klimaat.

We moeten dus overschakelen op andere bronnen, maar ook minder energie gebruiken en minder verliezen. De goedkoopste en duurzaamste kWh is de kWh die je niet moet produceren.

=== Wat is energie <sec:wat-is-energie>

Bij een energietekort daalt ons comfort. Bij veel klassieke energieomzettingen komt CO#sub[2] vrij. Daarom willen we een *energietransitie* naar een duurzaam, betrouwbaar en betaalbaar energiesysteem.

#theorie(title: "Wat is energie?")[

  *Energie* is wat in fysische zin verandering veroorzaakt: arbeid verrichten, iets opwarmen of een chemische reactie op gang brengen. *Vermogen* is hoeveel energie per tijdseenheid wordt omgezet.

  De vormen waarin we energie gebruiken heten *energievectoren*:
  - *Warmte*: warm water, stoom
  - *Elektriciteit*
  - *Chemische energie*: brandstoffen (benzine, diesel, aardgas)

  #block(breakable: false)[
    #table(
      columns: 3,
      table.header([*Grootheid*], [*Eenheid*], [*Opmerking*]),
      [Energie], [joule [J]], [],
      [Vermogen], [watt [W] = J/s], [],
      [Energie (praktisch)], [kilowattuur [kWh]], [1 kW gedurende 1 uur = 3,6 MJ],
    )
  ]

  Energie gaat nooit verloren en ontstaat niet uit het niets, ze wordt alleen omgezet in een andere vorm. Dat is de *eerste wet van de thermodynamica*. De *tweede wet* zegt dat een deel van elke omzetting niet nuttig is, bv. warmte door wrijving. Daarom is het *rendement* (conversion efficiency) van elke omzetting belangrijk.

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
  image("assets/Coal-Plant.png", width: 6cm),
  caption: [Principe van een thermische centrale],
  label: <fig:Coal-Plant>,
)[
  Een thermische centrale maakt van warmte elektriciteit.

  In een *steenkoolcentrale* (@fig:Coal-Plant) maakt de verbranding stoom, die een turbine met generator aandrijft. Het rendement blijft *onder 40%*, omdat elke omzetting (chemisch, thermisch, kinetisch, elektrisch) verliezen heeft. Het grootste deel van de energie wordt dus nutteloze warmte. De centrale stoot CO#sub[2] en fijn stof uit en is weinig flexibel.

  Een *gascentrale (STEG, combined cycle)* haalt *55 à 60%* doordat ze twee cycli na elkaar gebruikt. Eerst drijft het gas een turbine aan, en daarna maken de hete uitlaatgassen stoom voor een tweede turbine. Haar vermogen is snel regelbaar, maar ze stoot ook CO#sub[2] uit.

  Bij *WKK (CHP)* gaat de restwarmte naar een industrieel proces, zoals in de voeding of de chemie. Het totale rendement is hoog als de uitlaattemperatuur dicht bij de procestemperatuur ligt.
]

Naast fossiel aardgas bestaan er nog andere *soorten gas*:
- *Schaliegas* komt uit opengebroken schalielagen en geeft grote milieuproblemen.
- *Biogas* ontstaat door gewassen of organisch afval te vergisten. Het is koolstofneutraal omdat de planten kort ervoor evenveel CO#sub[2] opnamen, maar de biomassa concurreert met voedsel om landbouwgrond.
- *Synthetisch gas* maak je uit waterstof en koolstof, waardoor het probleem verschuift naar de productie van waterstof.

*Kernenergie* drijft ook een stoomcyclus aan, maar de warmte komt van kernreacties en er komt geen CO#sub[2] vrij. Ze is *niet hernieuwbaar*, want uranium en thorium raken op. Bij *fission* splits je zware kernen, en dat geeft radioactief afval dat je lang moet opslaan. De huidige centrales zijn groot (honderden MW tot meer dan 1 GW) en weinig flexibel. Kleine flexibele reactoren geven minder afval, maar zijn pas over decennia commercieel en lossen het klimaatprobleem dus niet op korte termijn op. *Fusion*, het samensmelten van lichte kernen, vraagt nog decennia onderzoek.

=== Hernieuwbare energiebronnen <sec:hernieuwbare-energie>

Deze bronnen maken elektriciteit zonder verliesrijke stoom- of gascyclus en stoten daarbij geen CO#sub[2] uit.

*Zonnepanelen (PV)* zijn halfgeleiders die direct en verstrooid zonlicht omzetten in gelijkstroom, die vermogenselektronica dan omvormt tot wisselstroom. Je kunt ze op daken, in velden, boven landbouwgrond of drijvend op water plaatsen, maar 's nachts produceren ze niets.

*Windturbines* hebben een ingebouwde generator. Hun productie hangt af van het weer, maar op zee is de wind vrij constant en voorspelbaar.

*Waterkracht* gebruikt een dam met een turbine en hangt af van regen en smeltwater. Een dam vernietigt natuur en verplaatst mensen, waardoor waterkracht niet echt hernieuwbaar is en weinig kan uitbreiden.

#block(breakable: false)[
  #table(
    columns: 4,
    align: (left, center, center, center),
    table.header([*Bron*], [*Rendement*], [*CO#sub[2]*], [*Hernieuwbaar*]),
    [Steenkool], [< 40%], [ja], [nee],
    [Gas (STEG)], [55–60%], [ja], [nee],
    [Kernenergie], [–], [nee], [*nee*],
    [Zon (PV)], [–], [nee], [ja],
    [Wind], [–], [nee], [ja],
    [Waterkracht], [–], [nee], [niet echt],
  )
]

=== Kosten <sec:kosten-energie>

De kosten van elektriciteitsproductie vallen in twee groepen:
- *Investeringskosten*: bouw van de installatie
- *Operationele kosten*: brandstof, systeemkosten, onderhoud, afvalverwerking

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

- *Transmissienet* (hoogspanning)
  - lijnen en kabels over honderden km
  - *mazen*: elk onderstation hangt aan meerdere lijnen voor betrouwbaarheid
- *Distributienet*
  - kabels onder straten tot aan meter
  - *radiaal*, transformator verlaagt naar veilige spanning
- *Huisinstallatie*: zekeringkast naar stopcontacten en PV, radiaal

Elektriciteit kan ook via ondergrondse kabels en zeekabels. Met wisselstroom zijn die duur en halen ze maar een beperkte afstand. Met *gelijkstroom (DC)* heb je dat probleem niet. Op zee breidt het transmissienet uit om windparken aan te sluiten.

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


  Een toestel dat 10× zuiniger is, verlaagt je verbruik niet met een factor 10. Dat komt door het *rebound-effect*. Bij het *direct rebound* gebruik je het zuinige toestel meer, je laat de LED bijvoorbeeld langer branden, wat ongeveer *20%* van de mogelijke besparing opeet. Bij het *indirect rebound* geef je het uitgespaarde geld uit aan andere dingen die energie verbruiken, goed voor nog ongeveer *10%*.

  Het *prebound-effect* speelt nog vóór de aankoop: veel mensen kunnen zich nieuwe zuinige technologie niet veroorloven, zodat de mogelijke besparing er nooit komt.
]

=== Energieconsumptie <sec:energieconsumptie>

Een gezin in België verbruikt ongeveer *4 MWh elektriciteit per jaar*. Verwarming (bv. met aardgas) vraagt *3 à 4× meer*. Hoe verlaag je dat verbruik en maak je het duurzamer? Het antwoord verschilt voor gebouwen, transport en industrie.

==== Gebouwen

*Zonnepanelen* produceren op alle daken tegelijk, vaak wanneer er niemand thuis is. Het overschot gaat naar het net en kan het lokale net overbelasten. Daarom verbruik je de stroom best lokaal of sla je ze op in een thuisbatterij.

*Isolatie* is altijd een goed idee. Voor de verwarming zelf is de *warmtepomp* de beste vervanger van gas en olie, omdat ze met elektriciteit omgevingswarmte opwaardeert. Daardoor heeft ze *3 à 5× minder energie* nodig en stoot ze veel minder CO#sub[2] uit.

*Waterstof in het gasnet* is geen goed alternatief, omdat je bij elke stap verliest: bij de elektrolyse (elektriciteit splitst water in waterstof en zuurstof), bij het comprimeren en verdelen, en bij het verbranden of in de brandstofcel. Zo is het *5 à 6× minder efficiënt* dan een warmtepomp.

==== Transport

Een *batterij-elektrische auto* verbruikt ongeveer 15 kWh per 100 km. Hij stoot *minstens 3× minder* CO#sub[2] uit dan een benzine- of dieselwagen, en niets als de stroom duurzaam is. Hij is ook stiller en geeft geen stikstofoxiden of fijn stof uit zijn uitlaat. Met dezelfde primaire energie rijdt hij *3 à 4× verder* dan een waterstofauto.

Voor lange afstanden, zoals scheepvaart en vliegtuigen, blijft volledig elektrisch moeilijk. Daar komt waarschijnlijk synthetische brandstof uit waterstof (*indirecte elektrificatie*).

==== Industrie

In de industrie kunnen elektrische processen veel fossiele processen vervangen (*elektrificatie*). Niet alles kan rechtstreeks elektrisch, want chemische producten hebben koolstof en waterstof als bouwsteen nodig, die nu uit fossiele bronnen komen. Voor koolstof moet er dus een circulaire bron komen, en waterstof maken vraagt veel elektriciteit.

== Energieopslag <sec:energieopslag>

Opslag van elektriciteit is nodig voor de elektrische auto en de thuisbatterij. De *lithiumbatterij* maakt de energietransitie mogelijk. Door massaproductie daalde haar prijs met een *factor 10 in tien jaar*.

Moderne lithiumbatterijen:
- *Lange levensduur*: honderden tot duizenden cycli met weinig capaciteitsverlies
- *Compact*: hoge energie- en vermogensdichtheid
- *Geen kobalt meer*: oudere types wel (kobalt is giftig)
- *Volledig recycleerbaar*

Batterijen balanceren productie en verbruik op *korte termijn*: binnen een dag of een week. Voor *lange termijn*, tussen seizoenen, zijn andere vormen nodig: *thermische opslag* of *pompcentrales* met grote waterbekkens.

== Energiebeleid <sec:energiebeleid>

=== Energiemarkten <sec:energiemarkten>

Sinds de eeuwwisseling is de Europese elektriciteits- en gasmarkt een *vrije markt* waarin vraag en aanbod de prijs bepalen in plaats van een vaste prijs.

Vroeger betaalde je per verbruikte kWh, liter of m#super[3]. Omdat zon en wind bijna zonder productiekosten werken en het net zwaarder belast wordt, hangt de prijs vooral af van investeringen. Nieuwe tarieven verschuiven daarom van verbruik (kWh) naar kapitaalkosten (*capaciteitstarief*): je betaalt dus voor capaciteit, niet per kWh.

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
