#import "../../school-template.typ": *

= Buildings <ch:buildings>
== Introductie <sec:introductie-buildings>

In deze module bespreken we dit:
- *Omgevingsimpact*: energie en broeikasgassen over de hele levenscyclus
- *Case België*: het woningbestand en LCA op gebouw- en wijkniveau
- *Oplossingen*: duurzame constructie

== Omgevingsimpact van constructie <sec:omgevingsimpact-buildings>

=== Context <sec:context-buildings>

De bouwsector verbruikt 40 % van alle energie en veroorzaakt 36 % van de broeikasgasuitstoot.

#block(breakable: false)[
  #concept(title:"Heat-Island effect")[

    #wrap-figure(
    image("assets/Heat-Island-effect.png", width: 8cm),
    caption: [Heat-island effect: temperatuur in en rond Rome, Madrid, Parijs en Milaan],
    label: <fig:Heat-Island-effect>,
    )[
    Naast de globale bijdrage aan klimaatverandering hebben gebouwen ook een lokaal effect: steden zijn meestal veel warmer dan hun omgeving (@fig:Heat-Island-effect). Dat heet het *heat-island effect* en ontstaat doordat gebouwen en infrastructuur zoals wegen meer zonlicht absorberen.

    Vandaag woont 55 % van de wereldbevolking in steden, en naar verwachting stijgt dat aandeel tot 70 % in 2050, waardoor dit effect steeds belangrijker wordt.

Dat effect verminderen verlaagt de koelvraag in warmere klimaten en voorkomt gezondheidsproblemen tijdens hittegolven (recent bv. in Spanje en Portugal).
    ]
  ]
]

Om de impact van gebouwen op klimaatverandering te verkleinen, voerde de Europese Commissie in 2010 een richtlijn in voor de energieprestatie van gebouwen. Deze zegt dat alle nieuwe gebouwen nearly zero energy buildings moeten zijn. Member states hebben dan wetgeving, rekenmethodes, tools en energiecertificaten ontwikkeld om dit te bereiken.

Vandaag zijn nieuwe gebouwen goed geïsoleerd, luchtdicht, geventileerd en bevatten ze minstens een deel hernieuwbare energie zoals zonnepanelen.

Hierdoor is het operationeel energiegebruik en de CO2-uitstoot van nieuwe gebouwen sterk gedaald. Maar de impact van gebouwen is nog steeds niet opgelost en er zijn nog veel uitdagingen.

=== Algemene uitdagingen <sec:algemene-uitdagingen-buildings>

+ *Renovatie van oude gebouwen en minder impact op de omgeving:*
  België renoveert weinig door hoge kosten en veel privé-eigendom: minder dan 1% van de gebouwen per jaar. Het woningenpark is bovendien een van de minst energiezuinige van Europa.

  Om de 2030-doelen te halen moet 3% van de gebouwen per jaar gerenoveerd worden, en hierbij is het vervangen van isolatie en ramen niet genoeg.

  Renovaties hebben wel veel opportuniteiten. Materialen uit oude gebouwen kunnen virgin materialen vervangen. Oude gebouwen zijn dus een materiaalbank: dat heet *urban mining*.

  Dit is belangrijk want renovaties en constructie vragen materialen en broeikasgassen tijdens productie.
+ *Reduce embodied impact:* De uitstoot van een gebouw bestaat uit twee delen. De *operating impact* komt van het energieverbruik tijdens het gebruik, zoals verwarmen en koelen. De *embodied impact* (ingebedde impact) is de uitstoot die in de materialen zelf zit: bij hun productie, hun transport en hun verwerking op het einde van de levensduur.

  Tot nu toe ging de aandacht vooral naar de operating impact. Bij bestaande gebouwen is dat terecht, want de gebruiksfase veroorzaakt ongeveer 80 % van hun uitstoot. Bij nieuwe BEN-gebouwen (bijna-energieneutraal) is het energieverbruik zo sterk gedaald dat de embodied emissies even groot zijn als de operationele (@fig:Embodied-impact-afhankelijk-van-type-gebouw).

  #figure(
    image("assets/Embodied-impact-afhankelijk-van-type-gebouw.png", width: 100%),
    caption: [Operating en embodied impact voor bestaande gebouwen, de nieuwe standaard en geavanceerde nieuwbouw],
    label: <fig:Embodied-impact-afhankelijk-van-type-gebouw>,
  )

  Daarom moet je beide samen bekijken. Extra isolatie verlaagt bijvoorbeeld de operating impact, maar vraagt ook extra materiaal. Kijk je alleen naar het gebruik, dan verschuif je de uitstoot naar de materialen en kan de uitstoot over de hele levenscyclus zelfs stijgen.

  Ook het moment van de uitstoot telt. De meeste embodied emissies komen in één keer vrij bij de bouw of renovatie, en heten daarom _upfront emissions_. Ze zijn verdubbeld van de oude naar de nieuwe bouwstandaard. De operationele emissies worden daarentegen over de volgende 50 jaar uitgesmeerd. Beide zijn dus even belangrijk, maar de upfront emissions verlagen is dringender.
+ *Omgevingsimpact van gebouwen:* De impact van gebouwen is niet alleen broeikasgassen maar ook andere impact zoals watergebruik, luchtvervuiling en biodiversiteit. Het is belangrijk om dit in rekening te brengen bij renovaties en constructie.

  Voor veel van deze effecten zitten we boven de planetaire grenzen. Het is dus ook belangrijk om deze te reduceren.

=== Life cycle analysis <sec:life-cycle-assessment-buildings>

De LCA van gebouwen is niet makkelijk te bepalen.

Om *burden shifting* (het verschuiven van milieu-impact naar een andere levensfase of een andere impactcategorie) te voorkomen, meten we de gevolgen vanuit een LCA-perspectief over alle vier de levensfasen van een gebouw (@fig:LCA-gebouwen-fases) en met alle IN- en OUT-flows (@fig:Gebouw-LCA-flows).

#figure(
  image("assets/LCA-gebouwen-fases.png", width: 10.5cm),
  caption: [De vier fases in de LCA van een gebouw],
  label: <fig:LCA-gebouwen-fases>,
)

Er zijn 4 fases:
- *Productie*
- *Constructie*
- *Gebruik*
- *End of life treatment*

Alle flows moeten in rekening gebracht worden:

- *IN flows*: energie, grondstoffen, land
- *OUT flows*: emissies naar bodem, lucht en water, afval en andere zoals warmteafgifte

#figure(
  image("assets/Gebouw-LCA-flows.png", width: 9.5cm),
  caption: [IN- en OUT-flows in de LCA van een gebouw],
  label: <fig:Gebouw-LCA-flows>,
)

Dit is de lifecycle inventory stage (LCI), zoals bij de LCA van materialen (@sec:lca-life-cycle-assesment).

Daarna wordt de impact van deze flows op ecosystemen, menselijke gezondheid en resource depletion beoordeeld. Dit is de impact assessment stage (LCIA).

De LCA is niet alleen de carbon footprint maar ook de environmental footprint, zoals ecotoxiciteit, watergebruik en biodiversiteit, resource depletion, carcinogene effecten...

== Case residentie stock België <sec:case-residentie-stock-belgie-buildings>

=== LCA op gebouwniveau <sec:lca-op-gebouw-niveau-buildings>

Er zijn meerdere strategieën nodig om de impact van gebouwen te reduceren. In België is 80% van de gebouwen residentieel en die gebruiken 25% van het eindenergieverbruik.

Er zijn 4 soorten huizen:
- *Detached houses*
- *Semi-detached houses*
- *Terraced houses*
- *Apartments*

Er kunnen daarin verschillende tijdperken onderscheiden worden:

- *Voor 1945* (pre-war)
- *1945-1970* (post-war)
- *1970-1990*
- *1990-2001*

#wrap-figure(
  image("assets/Alle-soorten-huizen-in-Belgie.png", width: 8.5cm),
  caption: [Het Belgische woningenpark: vier woningtypes en vier bouwperiodes],
  label: <fig:Alle-soorten-huizen-in-Belgie>,
)[
  Voor elk type en elke bouwperiode wordt een representatieve case gekozen, in totaal 16 case studies. Op elke case wordt een LCA toegepast en de impact bepaald.

  We bekijken 3 van de 16 cases: een rijtjeshuis van voor 1945, een vrijstaand huis (1971–1990) en een appartement (1991–2001).

  De impact wordt in 4 fases bekeken: initiële impact, periodische impact van operating use, periodische impact van maintenance en end of life treatment.

  De impact wordt in één waarde uitgedrukt, de externe milieukost in euro per bewoner. Dat is de kost om milieu-impact te vermijden of te herstellen. Per huis zijn er vier varianten: het originele huis zonder renovatie, de energienorm van 2010 en twee varianten met betere isolatie en andere materialen.
]

#figure(
  image("assets/Impact-van-verschillende-soorten-gebouwen.png", width: 12.5cm),
  caption: [Impact van verschillende soorten gebouwen],
  label: <fig:Impact-van-verschillende-soorten-gebouwen>,
)
De EU-richtlijn van 2010 toont al een sterke reductie van de impact van huizen (@fig:Impact-van-verschillende-soorten-gebouwen).

Bij de oudste gebouwen is het energiegebruik voor verwarming de grootste impact. Dat toont hoe dringend het is om het bestaande park te renoveren. Bij het rijtjeshuis en het vrijstaande huis heeft de nieuwbouwvariant veel lagere impact door minder operationeel energiegebruik. Bij het appartement ligt de norm van 2010 daarentegen boven het origineel. De upfront impact stijgt maar licht. Bij energiezuinige woningen wordt de embodied impact even belangrijk of belangrijker. Daarom moet die de volgende focus zijn.

Embodied impact kan op vier manieren verlaagd worden:
+ minder materialen gebruiken
+ materialen kiezen met lagere milieu-impact
+ circulair bouwen, bv. urban mining
+ de levensduur van gebouwen verlengen

Het gebouwtype telt ook bij gelijke isolatie. Detached houses hebben een hogere operationele impact dan terraced houses door een lagere thermische compactheid. Een apartment building heeft wel een hogere materiaalimpact door gemeenschappelijke ruimtes zoals gangen, trappen en een lift. Vooral bij lage apartment buildings (hier 4 verdiepingen) weegt de lift zwaar.

#figure(
  image("assets/Kostenimpact-van-verschillende-gebouwen.png", width: 12.5cm),
  caption: [Kostenimpact van verschillende soorten gebouwen],
  label: <fig:Kostenimpact-van-verschillende-soorten-gebouwen>,
)

De kostenanalyse is geen goede representatie omdat ze geen fluctuerende prijzen in rekening brengt (@fig:Kostenimpact-van-verschillende-soorten-gebouwen). Met stijgende energieprijzen van 2022 zou de grafiek er anders uitzien.

Bij de kosten zijn investering en maintenance de grootste posten, niet het energiegebruik. Dat komt door de hoge arbeidskosten in België, die niet in de omgevingsimpact zitten.

Beslissingen op basis van kost en van omgevingsimpact vallen niet noodzakelijk samen.


=== LCA-analyse van urban planning <sec:lca-analyse-van-urban-planning-buildings>

Urban planning beïnvloedt het landgebruik door residenties.

In Vlaanderen groeide het landgebruik voor residenties met 33% in de periode 1990-2006. Dit heeft grote gevolgen voor de beperkte oppervlakte van de planeet, die ook voor andere functies nodig is.

De levenscyclusanalyse op wijkniveau vergelijkt drie woningtypes, drie isolatieniveaus en twee locaties (@tab:buildings-parameters).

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
  image("assets/Analyse-verschillende-gebouwen-in-urban-planning-impact.png", width: 100%),
  caption: [Environmental cost (euro per m² gebruiksoppervlak) per woningtype, isolatieniveau en locatie],
  label: <fig:Analyse-verschillende-gebouwen-in-urban-planning-impact>,
)

De environmental impact van gebouwen in steden is lager, omdat er minder autogebruik is en mensen meer met openbaar vervoer of met de fiets reizen. Vergelijk je enkel op basis van de koolstofvoetafdruk in plaats van de volledige milieu-impact over alle indicatoren, dan krijg je andere rangschikkingen en beslissingen.

Belangrijkste resultaten van de urban planning analyse:

- *Niet-geïsoleerd vrijstaand huis*: grootste impact is energiegebruik
- *Nearly zero energy woning*: operationele en embodied impact zijn bijna gelijk
- *Mobiliteit*: hoge impact, grootste drijver bij nearly zero energy woningen

*Woningtype en locatie:*
- *Terraced vs. detached*: terraced houses hebben per m² lagere impact door compactheid
- *Apartment buildings*: lagere impact op wijkniveau, omdat dezelfde straat meer mensen bedient
- *Locatie vs. isolatie*: locatie telt zwaarder, want een vrijstaand *nearly zero energy building* (NZEB) in de suburbs scoort slechter dan een ongeïsoleerd stadsappartement
- *Laagste impact*: nearly zero energy appartement in de stadskern


== Duurzame constructie <sec:duurzame-constructie-buildings>


Meerdere strategieën zijn nodig om de impact en het energiegebruik van bestaande gebouwen te verminderen:
- *Renovatie rate*: aantal renovaties per jaar verhogen
- *In-depth renovaties*: grondige energetische renovaties


Soms is het gebouw afbreken en een nieuw gebouw bouwen beter dan een renovatie. De operationele impact van een nieuw gebouw is lager dan van een oud gebouw, maar afbreken en een nieuw gebouw bouwen heeft een vaste embodied impact.

Zowel urban mining (materialen terugwinnen uit bestaande gebouwen) als aanpasbaar en demonteerbaar bouwen (*adaptable and dismantable design*) zijn belangrijk in de context van circulaire gebouwen, die steeds meer aandacht krijgen.

Door EU policy is de operationele impact van nieuwe gebouwen al laag. Alle stakeholders hebben een belangrijke transitie in de sector gebracht.

De volgende challenges blijven over:
+ *Impact van materialen*
  - beter ontwerp voor minder materiaalgebruik
  - materialen met lagere omgevingsimpact en circulair bouwen (hoogwaardig hergebruik en recyclage)
+ *Impact van transport*: goede urban planning en *mixed-use densification* (maakt openbaar vervoer betaalbaarder)
+ *Impact van landgebruik*: beperken door densificatie

Densificatie is belangrijk, maar onze steden moeten leefbaar zijn. Dingen zoals het heat island effect moeten vermeden worden door irrigatie en groen te voorzien. Het *(urban) heat island effect* betekent dat het in een stad warmer is dan in het omringende gebied, omdat gebouwen en infrastructuur meer zonnestraling absorberen. Goed waterbeheer is nodig, zodat regenwater in de grond kan infiltreren. Integratie met andere services is ook belangrijk, zoals voedselproductie om freight mobility te beperken.

Het is belangrijk om een lifecycle approach toe te passen om burden shifting naar een andere levensfase te voorkomen.

Wanneer gebouwen energie-efficiënt zijn, worden embodied emissies van materialen en operationeel watergebruik de volgende uitdagingen. Beslissingen op basis van een lagere levenscycluskost (in plaats van alleen investeringskost) geven vaak een lagere milieu-impact. Daarnaast vraagt *dynamic building and living* om woningen waarvan de grootte mee kan evolueren met gezinsbehoeften. Zo kunnen ouderen compacter of met meerdere bewoners samenwonen.


== Links met andere challenges <sec:links-met-andere-challenges-buildings>

@fig:Buildings-links toont hoe de bouwsector samenhangt met de andere globale uitdagingen.

#figure(
  image("assets/Buildings-links.png", width: 6.5cm),
  caption: [Links met andere challenges: Buildings],
  label: <fig:Buildings-links>,
)

- *Raw materials*
  - verbruikt enorme hoeveelheden minerale grondstoffen (vraag bijna verdubbeld tegen 2060, OECD)
  - grote stromen bouw- en sloopafval, nog te vaak gestort (_Buildings-GSR 2022_)
- *Energy*
  - fossiele verwarming/koeling en cement, staal, aluminium
  - samen zowat een derde van alle energie- en procesgerelateerde CO#sub[2]-uitstoot (_IEA_)
- *Demography and migration*: Het wereldwijde vloeroppervlak stijgt tegen 2030 met ca. 20% (_IEA_), waardoor anders en compacter ontwerpen en bouwen nodig is om binnen de planetaire grenzen te blijven.
- *Climate and biodiversity*
  - 36–40 % van de broeikasgasuitstoot
  - grondstoffenwinning, houtkap en ruimtebeslag drukken op biodiversiteit en ecosystemen
