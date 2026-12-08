#import "../../school-template.typ": *

= Buildings <ch:buildings>
== Introductie <sec:introductie-buildings>

Gebouwen spelen een grote rol in klimaatverandering, omdat ze veel energie verbruiken en veel broeikasgassen uitstoten. We mogen daarbij niet alleen kijken naar het bouwen zelf, maar naar de volledige levenscyclus van een gebouw: materiaalproductie, constructie, gebruik (verwarming en koeling) en end-of-life treatment.

In dit hoofdstuk bekijken we eerst de omgevingsimpact van gebouwen (zowel de operational als de embodied impact), het Europese energiebeleid en de levenscyclusanalyse (LCA). Daarna illustreren we die principes aan de hand van het Belgische woningenpark, zowel op gebouwniveau als op wijkniveau via urban planning, en sluiten we af met strategieën voor duurzame constructie en de verbanden met andere uitdagingen.

=== Bronnen <sec:grondstoffen-buildings>

Het *Global Status Report for Buildings and Construction* (Buildings-GSR, 2022, GlobalABC onder UNEP) volgt jaarlijks of de sector via beleid, financiering en technologie op koers ligt voor de doelen van het Akkoord van Parijs en biedt bewijs voor beleidsmakers. De *International Energy Agency* (IEA) werkt met overheden en industrie aan een duurzame energietoekomst (waarom gebouwen belangrijk zijn voor de energietransitie en hoe ze moeten evolueren).

== Omgevingsimpact van constructie <sec:omgevingsimpact-buildings>

=== Context <sec:context-buildings>


#block(breakable: false)[
  #concept(title:"Heat-Island effect")[

    #wrap-figure(
    image("assets/Heat-Island-effect.png", width: 8cm),
    caption: [Heat-island effect: temperatuur in en rond Rome, Madrid, Parijs en Milaan],
    label: <fig:Heat-Island-effect>,
    )[
    De bouwsector verbruikt 40 % van alle energie en veroorzaakt 36 % van de broeikasgasuitstoot. Naast die globale bijdrage aan klimaatverandering hebben gebouwen ook een lokaal effect: steden zijn meestal veel warmer dan hun omgeving (@fig:Heat-Island-effect). Dat heet het *heat-island effect* en ontstaat doordat gebouwen en infrastructuur zoals wegen meer zonlicht absorberen.

    Vandaag woont 55 % van de wereldbevolking in steden, en naar verwachting stijgt dat aandeel tot 70 % in 2050, waardoor dit effect steeds belangrijker wordt.

Dit effect verminderen is niet alleen nodig om de koelvraag in warmere klimaten te verlagen maar ook om gezondheidsproblemen tijdens hittegolven te vermijden (recente voorbeelden zijn Spanje en Portugal).
    ]
  ]
]

Om de impact van gebouwen op klimaatverandering te verkleinen, voerde de Europese Commissie in 2010 een richtlijn in voor de energieprestatie van gebouwen. Deze zegt dat alle nieuwe gebouwen nearly zero energy buildings moeten zijn. Member states hebben dan wetgeving, rekenmethodes, tools en energiecertificaten ontwikkeld om dit te bereiken.

Vandaag zijn nieuwe gebouwen goed geïsoleerd, luchtdicht, geventileerd en bevatten ze minstens een deel hernieuwbare energie zoals zonnepanelen.

Hierdoor is het operationeel energiegebruik en de CO2-uitstoot van nieuwe gebouwen sterk gedaald. Maar de impact van gebouwen is nog steeds niet opgelost en er zijn nog veel uitdagingen.

=== Algemene uitdagingen <sec:algemene-uitdagingen-buildings>

+ *Renovatie van oude gebouwen en minder impact op de omgeving:*
  Een uitdaging is om oude gebouwen te renoveren zodat ze minder impact hebben. België renoveert niet veel door hoge kosten, en een hoog privé-eigendom van gebouwen zorgt ervoor dat er weinig renovatie gebeurt. Minder dan 1% van de gebouwen in België wordt per jaar gerenoveerd.

  Om de 2030-doelen te halen moet 3% van de gebouwen per jaar gerenoveerd worden, en hierbij is het vervangen van isolatie en ramen niet genoeg.

  Renovaties hebben wel veel opportuniteiten. Materialen uit kapotte delen van gebouwen kunnen virgin materialen vervangen, oude gebouwen kun je dus zien als een materiaalbank, urban mining.

  Dit is belangrijk want renovaties en constructie vragen materialen en broeikasgassen tijdens productie.
+ *Reduce embodied impact:* Naast de *operating impact* uit de gebruiksfase (die bij oude gebouwen ongeveer 80 % van de emissies uitmaakt) moeten we ook de *embodied impact* verlagen, namelijk de broeikasgassen uit materiaalproductie, transport en end-of-life treatment (@fig:Embodied-impact-afhankelijk-van-type-gebouw).

  #figure(
  image("assets/Embodied-impact-afhankelijk-van-type-gebouw.png", width: 11cm),
  caption: [Embodied impact afhankelijk van het type gebouw],
  label: <fig:Embodied-impact-afhankelijk-van-type-gebouw>,
)

  Om de carbon footprint te verminderen is het niet alleen belangrijk om de operating impact te verminderen maar ook de embodied impact. Als er te veel enkel op de operating impact gefocust wordt (bv. via zware isolatie), kan de embodied impact en de bijhorende broeikasgasuitstoot net stijgen. Het is dus belangrijk om een balans te vinden tussen beide.

  Het tijdsperspectief van de emissies is ook belangrijk. Het grootste deel van embodied emissies gebeurt bij renovaties en constructie, dit noemen we _upfront emissions_. Upfront emissies gebeuren nu terwijl operating emissies over de volgende 50 jaar gebeuren. Het is dus belangrijk om upfront emissies te reduceren.
+ *Omgevingsimpact van gebouwen:* De impact van gebouwen is niet alleen broeikasgassen maar ook andere impact zoals watergebruik, luchtvervuiling en biodiversiteit. Het is belangrijk om dit in rekening te brengen bij renovaties en constructie.

  Plastieken, mijnen en constructie hebben allemaal impact op de omgeving.
  Voor veel van deze effecten zitten we boven de planetaire grenzen. Het is dus ook belangrijk om deze te reduceren.

=== Life cycle analysis <sec:life-cycle-assessment-buildings>

De LCA van gebouwen is niet makkelijk te bepalen. Een combinatie van strategieën is nodig voor de transitie van gebouwen.

Om *burden shifting* (het verschuiven van milieu-impact naar een andere levensfase of een andere impactcategorie) te voorkomen, meten we de gevolgen vanuit een LCA-perspectief over alle vier de levensfasen van een gebouw (@fig:LCA-gebouwen-fases) en met alle IN- en OUT-flows (@fig:Gebouw-LCA-flows).

#figure(
  image("assets/LCA-gebouwen-fases.png", width: 10.5cm),
  caption: [De vier fases in de LCA van een gebouw],
  label: <fig:LCA-gebouwen-fases>,
)

Er zijn 4 fases:
- Productie
- Constructie
- Gebruik
- End of life treatment

Alle flows moeten in rekening gebracht worden:

- IN flows: energie, grondstoffen, land
- OUT flows: emissies naar bodem, lucht en water, afval, en andere zoals warmteafgifte

#figure(
  image("assets/Gebouw-LCA-flows.png", width: 9.5cm),
  caption: [IN- en OUT-flows in de LCA van een gebouw],
  label: <fig:Gebouw-LCA-flows>,
)

Dit is de lifecycle inventory stage (LCI), zoals in een ander hoofdstuk gezien.

Daarna wordt de impact van deze flows op ecosystemen, menselijke gezondheid en resource depletion geassesseerd. Dit is de impact assessment stage (LCIA).

De LCA is niet alleen de carbon footprint maar ook de environmental footprint, zoals ecotoxiciteit, watergebruik en biodiversiteit, resource depletion, carcinogene effecten...

== Case residentie stock België <sec:case-residentie-stock-belgie-buildings>

=== LCA op gebouwniveau <sec:lca-op-gebouw-niveau-buildings>

Er zijn meerdere strategieën nodig om de impact van gebouwen te reduceren. In België is 80% van de gebouwen residentieel en die gebruiken 25% van het eindenergieverbruik.

Er wordt dus gefocust op residenties om strategieën te ontwikkelen die de omgevingsimpact reduceren.

Er zijn 4 soorten huizen:
- Detached houses
- Semi-detached houses
- Terraced houses
- Apartments

Er kunnen daarin verschillende tijdperken onderscheiden worden:

- voor 1945 (pre-war)
- 1945-1970 (post-war)
- 1970-1990
- 1990-2001

#wrap-figure(
  image("assets/Alle-soorten-huizen-in-Belgie.png", width: 8.5cm),
  caption: [Het Belgische woningenpark: vier woningtypes en vier bouwperiodes],
  label: <fig:Alle-soorten-huizen-in-Belgie>,
)[
  Voor elk type en elke bouwperiode wordt een representatieve case gekozen, in totaal 16 case studies. Op elke case wordt een LCA toegepast en de impact bepaald.

  We bekijken 3 van de 16 cases:

  De impact wordt in 4 fases bekeken: initiële impact, periodische impact van operating use, periodische impact van maintenance en end of life treatment.

  De impact wordt in één waarde uitgedrukt, de externe milieukost in euro. Dat is de kost om milieu-impact te vermijden of te herstellen. Per huis zijn er vier varianten: het originele huis zonder renovatie, hetzelfde huis gebouwd volgens de energienorm van 2010 en twee varianten met betere isolatie en andere materialen.
]

#figure(
  image("assets/Impact-van-verschillende-soorten-gebouwen.png", width: 12.5cm),
  caption: [Impact van verschillende soorten gebouwen],
  label: <fig:Impact-van-verschillende-soorten-gebouwen>,
)
De EU-richtlijn van 2010 toont al een sterke reductie van de impact van huizen.

Bij de oudste gebouwen is het energiegebruik voor verwarming de grootste impact. Dat toont hoe dringend het is om het bestaande park te renoveren. De nieuwbouwvariant heeft veel lagere impact door minder operationeel energiegebruik. De upfront impact stijgt maar licht. Bij energiezuinige woningen wordt de embodied impact even belangrijk of belangrijker. Daarom moet die de volgende focus zijn.

Embodied impact kan op vier manieren verlaagd worden:
+ Minder materialen gebruiken.
+ Materialen kiezen met een lagere milieu-impact.
+ Circulair bouwen (bv. urban mining).
+ De levensduur van gebouwen verlengen.

Het gebouwtype telt ook bij gelijke isolatie. Detached houses hebben een hogere operationele impact dan terraced houses door een lagere thermische compactheid. Een apartment building heeft wel een hogere materiaalimpact door gemeenschappelijke ruimtes zoals gangen, trappen en een lift. Vooral bij lage apartment buildings (hier 4 verdiepingen) weegt de lift zwaar.

#figure(
  image("assets/Kostenimpact-van-verschillende-gebouwen.png", width: 12.5cm),
  caption: [Kostenimpact van verschillende soorten gebouwen],
  label: <fig:Kostenimpact-van-verschillende-soorten-gebouwen>,
)

De kostenanalyse is wel geen goede representatie omdat ze niet fluctuerende prijzen in rekening brengt. Met stijgende energieprijzen van 2022 zou de grafiek er anders uitzien.

Bij de kosten zijn investering en maintenance de grootste posten, niet het energiegebruik. Dat komt door de hoge arbeidskosten in België, die niet in de omgevingsimpact zitten.

Beslissingen op basis van kost en van omgevingsimpact vallen niet noodzakelijk samen.


=== LCA analyse van urban planning <sec:lca-analyse-van-urban-planning-buildings>

We hebben nu de impact van gebouwen op een individueel niveau bekeken, maar het is ook belangrijk om de impact van gebouwen op een hogere schaal te bekijken. Urban planning heeft een impact op het land dat gebruikt wordt door residenties.

In Vlaanderen groeide het landgebruik voor residenties met 33% in de periode 1990-2006. Dit heeft grote gevolgen voor de beperkte oppervlakte van de planeet, die ook voor andere functies nodig is.

De levenscyclusanalyse op wijkniveau vergelijkt drie woningtypes, drie isolatieniveaus en twee locaties (@tab:buildings-parameters).

==== Analyse van de impact van gebouwen op landgebruik in de context van urban planning <sec:analyse-van-de-impact-van-gebouwen-op-landgebruik-buildings>

#figure(
  table(
  columns: (auto, 1fr),
  align: (left + top, left + top),
  table.header[*Parameter*][*Varianten*],
  [Woningtype], [detached house, terraced house, apartment building],
  [Isolatieniveau], [geen isolatie, wetgeving van 2017, nearly zero energy building],
  [Locatie], [city centre, suburban area],
),
  caption: [Parameters en varianten van de LCA van urban planning],
  kind: table,
) <tab:buildings-parameters>

De scope is breder dan op gebouwniveau. Hij omvat het land van het gebouw en van de toegangsinfrastructuur, de materialen voor wegen, service systems en parkings, en de mobiliteit van de bewoners. Men neemt het gemiddelde mobiliteitsgedrag in de stad of in een suburban area, gelijk voor alle woningtypes. Enkel de locatie verandert dus de mobiliteit.

==== Resultaten <sec:resultaten-urban-planning-buildings>

@fig:Analyse-verschillende-gebouwen-in-urban-planning-impact toont de environmental cost per m² gebruiksoppervlak, opgedeeld in materials, operational energy use, operational water use, primary land use en transportation residents.

#figure(
  image("assets/Analyse-verschillende-gebouwen-in-urban-planning-impact.png", width: 12cm),
  caption: [Environmental cost (euro per m² gebruiksoppervlak) per woningtype, isolatieniveau en locatie],
  label: <fig:Analyse-verschillende-gebouwen-in-urban-planning-impact>,
)

De environmental impact is lager van gebouwen in steden omdat er minder autogebruik is en mensen meer met openbaar vervoer of met de fiets reizen. Vergelijk je enkel op basis van de koolstofvoetafdruk in plaats van de volledige milieu-impact over alle indicatoren, dan krijg je andere rangschikkingen en beslissingen.

Belangrijkste resultaten van de urban planning analyse:

- Een niet-geïsoleerd vrijstaand huis heeft als grootste impact het energiegebruik.
- Bij een nearly zero energy woning zijn operationele en embodied impact ongeveer even groot.
- Mobiliteit heeft een hoge impact en is bij nearly zero energy woningen de grootste drijver.
- Terraced houses hebben per m² lagere impact dan detached houses, door hun compactheid.
- Apartment buildings hebben op hoger niveau lagere impact, want dezelfde straat dient veel meer mensen.
- Locatie telt zwaarder dan isolatie: een nearly zero energy vrijstaand huis in de suburbs scoort slechter dan een niet-geïsoleerd appartement in de stad.
- De laagste impact heeft een nearly zero energy appartement in de stadskern.


== Duurzame constructie <sec:duurzame-constructie-buildings>


Samengevat is er geen simpele oplossing. Een combinatie van stappen en strategieën is nodig.

Meerdere strategieën zijn nodig om de impact en het energiegebruik van bestaande gebouwen te verminderen:
- Renovatie rate verhogen
- In-depth energetic renovaties


Soms is het gebouw afbreken en een nieuw gebouw bouwen beter dan een renovatie. De operationele impact van een nieuw gebouw is lager dan van een oud gebouw, maar afbreken en een nieuw gebouw bouwen heeft een vaste embodied impact.

Zowel urban mining (materialen terugwinnen uit bestaande gebouwen) als aanpasbaar en demonteerbaar bouwen (*adaptable and dismantable design*) zijn belangrijk in de context van circulaire gebouwen, die steeds meer aandacht krijgen.

Door EU policy is de operationele impact van nieuwe gebouwen goed. Alle stakeholders hebben een belangrijke transitie in de sector gebracht.

De volgende challenges blijven over:
+ De impact van materialen: beter ontworpen gebouwen om materiaalgebruik te beperken, materialen met lagere omgevingsimpact en circulaire gebouwen met hoogwaardig hergebruik en recyclage.
+ De impact van transport door goede urban planning te doen en gemengd gebruik te verdichten (*mixed-use densification*), wat ook openbaar vervoer betaalbaarder maakt.
+ De impact van landgebruik door densificatie.

Densificatie is belangrijk, maar onze steden moeten leefbaar zijn. Dingen zoals het heat island effect moeten vermeden worden door irrigatie en groen te voorzien. Goed waterbeheer is nodig, water moet nog steeds kunnen wegstromen. Integratie met andere services is ook belangrijk, zoals voedselproductie om freight mobility te beperken.

Het is belangrijk om een lifecycle approach toe te passen zodat je geen burden shifting hebt, waarbij je de impact op een andere fase van de levenscyclus verhoogt.

Wanneer de gebouwen energie-efficiënt zijn, zijn de embodied emissies van materialen en het operationele watergebruik de volgende challenges. Ook het verschil tussen investeringskost en levenscycluskost speelt mee: beslissingen op basis van een lagere levenscycluskost geven vaak een lagere milieu-impact. Tot slot vraagt *dynamic building and living* om woningen waarvan de grootte mee kan evolueren wanneer gezinsbehoeften veranderen (zodat ouderen na het vertrek van kinderen compacter of met meerdere bewoners samen kunnen wonen).


== Links met andere challenges <sec:links-met-andere-challenges-buildings>

@fig:Buildings-links toont hoe de bouwsector samenhangt met de andere globale uitdagingen.

#figure(
  image("assets/Buildings-links.png", width: 6.5cm),
  caption: [Links met andere challenges: Buildings],
  label: <fig:Buildings-links>,
)

- / Raw materials: De bouwsector verbruikt enorme hoeveelheden mineraalgebaseerde grondstoffen (vraag bijna verdubbeld tegen 2060 volgens OECD) en produceert grote stromen bouw- en sloopafval dat nog te vaak gestort wordt (_Buildings-GSR 2022_).
- / Energy: Verwarming en koeling op fossiele brandstoffen plus energie-intensieve materialen zoals cement, staal en aluminium zorgen samen voor zowat een derde van alle energie- en procesgerelateerde CO#sub[2]-uitstoot (_IEA_).
- / Demography and migration: Het wereldwijde vloeroppervlak stijgt tegen 2030 met ca. 20% (_IEA_), waardoor anders en compacter ontwerpen en bouwen nodig is om binnen de planetaire grenzen te blijven.
- / Climate and biodiversity: De bouw veroorzaakt 36–40% van de broeikasgasuitstoot en drukt via grondstoffenwinning, houtkap en ruimtebeslag zwaar op biodiversiteit en ecosystemen.
