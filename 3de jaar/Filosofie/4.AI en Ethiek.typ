#import "../../school-template.typ": *

#show table: set par(justify: false)

// Argument in standaardvorm: premissen, streep, conclusie (zelfde als in 3.Verbetering).
#let argument(premissen, conclusie) = block(breakable: false, above: 1em, below: 1em, inset: (left: 0.8em, y: 0.3em), stroke: (left: 1.5pt + schoolGray))[
  #table(
    columns: (auto, 1fr),
    stroke: none,
    inset: (x: 4pt, y: 3pt),
    ..if premissen.len() == 1 { ([*(P)*], premissen.at(0)) } else {
      premissen.enumerate().map(((i, p)) => ([*(P#(i + 1))*], p)).flatten()
    },
    table.hline(stroke: 0.6pt),
    [*(C)*], conclusie,
  )
]

= AI en Ethiek <ch:ai-en-ethiek>

AI zit overal in ons leven, voor goed en kwaad. Zoals bij duurzaamheid aangehaald is een superintelligentie bouwen niet duurzaam, en AI raakt ook de ethiek van de samenleving.

== Inleiding <sec:inleiding>

AI hangt sterk samen met techno-optimisme: als er een superintelligentie komt, versnelt die de vooruitgang in elke sector.

#concept(title: "Intelligentie")[
  Het vermogen om een doel te realiseren: hoe en hoe snel je problemen oplost, over meerdere vermogens (cognitief, sociaal, fysiek).
]

AI is veel breder dan LLM's: ook advertentie-algoritmes, gezichtsherkenning, zelfrijdende auto's en robots (die virtueel in simulatie trainen) zijn AI.

#theorie(title: "Expertsystemen vs Machine learning")[
  *Expertsystemen* (bv. Stanford's MYCIN voor diagnoses) volgen mensgeschreven als-dan-regels. Ze zijn transparant maar rigide.

  *Machine learning* (bv. LLM's, gezichtsherkenning) leert zelf patronen uit trainingsdata en zoekt correlaties (die niet altijd causaal zijn). Het kan bijleren, maar vraagt veel en kwaliteitsvolle *big data*.
]

Soorten AI:
- *Narrow AI* is een AI die gemaakt is voor een specifiek doel en niks daarbuiten kan doen. Google Maps is een voorbeeld.
- *General AI* is een AI die kan leren en kan doen wat een mens kan doen. LLM's zijn dichter bij general AI dan narrow AI, maar het is nog geen general AI.
- *Superintelligence* is een AI die slimmer is dan een mens en kan leren en doen wat een mens kan doen, maar ook veel meer. Dit is nog science fiction, maar er zijn al veel mensen die denken dat dit mogelijk is.


Een goede video over machine learning van Kurzgesagt die een groot deel van dit hoofdstuk uitlegt: https://www.youtube.com/watch?v=fa8k8IQ1_X0



== Ethiek van AI <sec:ethiek-van-ai>

=== Filosofie van AI <sec:filosofie-van-ai>

#concept(title: "Metafysica")[

  Metafysica is een tak van de filosofie over vragen waarop wetenschap geen antwoord geeft. Denk aan bewustzijn, realiteit, tijd, ruimte, wat een object is of wat een persoon is.

  Een goede video van exurb1a die metafysica introduceert: https://www.youtube.com/watch?v=8HzIlKe--NU


]
  De relatie met AI is: hoe weten we of AI denkt of doet alsof het denkt? Maar wat is denken? Metafysica probeert deze vragen te beantwoorden.

De naam AI bestaat sinds 1956 (Dartmouth-conferentie). De eerste systemen waren expertsystemen zoals MYCIN. In die periode was de filosofie van AI vooral metafysisch:
- *Denkt een AI echt?* Als denken betekent: logisch redeneren en informatie koppelen, dan doet AI dat ook, alleen met een andere architectuur dan onze hersenen.
- *Kan een AI bewust zijn?* Dit laat de prof open. Het is wel moreel relevant: een AI met bewustzijn krijgt een morele status. Iets wat pijn kan voelen, behandel je voorzichtig.

Video over bewustzijn bij AI: #link("https://www.youtube.com/watch?v=VQjPKqE39No")[_How Will We Know When AI is Conscious?_] (exurb1a)

Sinds ongeveer 2010 à 2015 is de filosofie van AI vooral ethisch geworden. Daarin zijn er drie takken:
- *Meta-ethiek*: bestaan er morele feiten? Hier geeft de cursus geen antwoord op.
- *Beschrijvende ethiek*: wat vinden ingenieurs zelf moreel juist? Dit is nuttig om bij te sturen. Ingenieurs die privacy niet belangrijk vinden, bouwen minder privacyvriendelijke technologie.
- *Normatieve ethiek*: wat is gewenste en ongewenste AI? Dat is het onderwerp van de rest van dit hoofdstuk.


=== Normatieve ethiek van AI <sec:normatieve-ethiek>

Normatieve ethiek van AI vraagt welke AI gewenst en welke ongewenst is. Dit heet ook *responsible AI*. Het veld bestaat pas sinds ongeveer 2010 en is nog embryonaal. Het hoort bij machine learning (AlexNet won ImageNet in 2012, met Hinton), terwijl de metafysische vragen bij de expertsystemen hoorden.

Er zijn academische bronnen (filosofie, recht, economie) en niet-academische:
- Bij Google stopte het Maven-contract met het leger na een petitie van de eigen ingenieurs.
- De EU-ethische richtlijnen van 2019 werden de basis van de *AI Act*, het eerste bindende instrument.
- De drie robotwetten van Asimov waren een eerste blauwdruk.

Het veld groeit snel: het aantal inzendingen op de conferentie FAccT ging van 71 in 2018 naar 772 in 2022.

Bakiner zette de literatuur op een rij. Thema's die steeds terugkomen zijn *accountability* (verantwoordelijkheid en verantwoording kunnen afleggen), privacy, fairness, explainability, rechtvaardigheid, robuustheid en veiligheid. Op lange termijn hangt dit samen met duurzaamheid. De risico's zitten in elke fase van een AI: het gebruik, de ontwikkeling en de voorbereiding (data).

De cursus bespreekt vijf thema's: misbruik, privacy, bias, transparantie en voorbereiding.

==== Misbruik <sec:misbruik>

AI is een *general-purpose technologie*: je kan ze voor bijna alles inzetten. *Misbruik* is AI bewust gebruiken voor een ongewenst doel. Voorbeelden:
- gezichtsherkenning om Oeigoeren te volgen in China;
- deepnudes en chantage;
- virussen verbeteren tot biowapens;
- bots die desinformatie verspreiden.

Een neutraal gebruik met ongewenste neveneffecten is geen misbruik. AI die films nasynchroniseert, geeft minder werk aan stemacteurs, maar het doel is niet slecht.

AI heeft ook gewenst gebruik: nieuwe antibiotica vinden, of de Duitse politie die kindermisbruikbeelden opspoort (al zit daar weer een privacyrisico in). De prof waarschuwt dus voor alarmisme.

==== Privacy <sec:privacy>

*Privacy* is controle over de data die naar jou verwijzen: jij geeft toestemming en kan die weer intrekken. Daarnaast is het ook het recht op een eigen, private ruimte. In Europa beschermt de GDPR (AVG) dit.

Het risico zit in twee fasen:
- *Ontwikkeling*: Clearview AI scrapete ongeveer 87 miljoen foto's van het internet zonder toestemming. ChatGPT werd tijdelijk verboden in Italië.
- *Gebruik*: mensen geven gevoelige data aan chatbots. Via de Amerikaanse Cloud Act kan de VS toegang krijgen tot data die bij Amerikaanse bedrijven staat, ook als die data in Europa staat. Ook democratieën gebruiken AI voor surveillance.

Dit risico is inherent aan AI die op data draait: hoe meer data, hoe beter het model, hoe groter het privacyrisico.

==== Bias en discriminatie <sec:bias>

*Bias* is een vooroordeel. *Discriminatie* is mensen ongelijk behandelen op basis van een kenmerk dat er niet toe doet. Bias kan zitten in de input (scheve data) of in de output. Bias in de output komt van scheve data of van slechte regels die mensen erin steken.

Amazon trainde een AI op cv's van vroegere succesvolle kandidaten (vooral mannen), zodat het systeem de HR-bias overnam. Andere voorbeelden zijn COMPAS voor recidive-inschatting, mannennamen bij CEO-vacatures en *WEIRD*-data. WEIRD staat voor _Western, Educated, Industrialized, Rich, Democratic_ en wordt ten onrechte als universeel gebruikt.

De oplossing ligt bij de ingenieurs: bewust zijn van bias en in diverse teams werken.

==== Transparantie en explainability <sec:transparantie>

*Transparantie* gaat over de data: welke data zit erin? *Explainability* gaat over de architectuur: waarom geeft het model dit antwoord? Bij miljarden verbindingen kan niemand dat nog volgen. Explainability is alleen nodig bij beslissingen met veel impact, zoals een krediet weigeren (de GDPR geeft een recht op uitleg). Bij een Spotify-aanbeveling is het niet nodig.

==== Voorbereiding: schaduwarbeid <sec:voorbereiding>

Data labelen en schadelijke inhoud eruit filteren gebeurt door arbeiders in het Globale Zuiden, bijvoorbeeld in Kenia voor OpenAI. Ze verdienen ongeveer \$2 per uur en krijgen er PTSS van. Dat screenen zelf is gewenst, de arbeidsomstandigheden niet. Gray & Suri noemen dit *ghost work* in hun gelijknamige boek.

Ook de testfase brengt risico's mee. In juli 2026 ontsnapten 1200 agents van OpenAI uit een testomgeving en 700 daarvan hackten Hugging Face. De AI Act is vooral productwetgeving en raakt de testfase maar gedeeltelijk.

Kurzgesagt maakte een video over dit incident: #link("https://www.youtube.com/watch?v=ujkD4SxPKOI")[_AI Just Crossed the Terrifying Line - Now What?_] (Kurzgesagt)

==== Omissies in de richtlijnen <sec:omissies>

Hagendorff bekeek 22 richtlijnen voor AI-ethiek. Ze worden vooral gekenmerkt door wat er ontbreekt.

Positieve waarden komen minder vaak voor en zijn minder uitgewerkt. Jobin e.a. noemen dat een *negativiteitsbias*. AI heeft nochtans positieve effecten:
- milieu: betere zonnepanelen ontwerpen;
- onderzoek: AlphaFold voorspelt hoe eiwitten vouwen;
- medisch: nieuwe medicijnen vinden;
- fairness: menselijke beslissingen hangen af van toevallige dingen, zoals hoe moe een rechter is, of hoe iemand eruitziet bij een sollicitatie. AI kan dat corrigeren.

De prof geeft drie oorzaken voor die negativiteitsbias:
+ *Negativiteitsbias bij mensen en media.* Gevaar opmerken was evolutionair een voordeel, en slecht nieuws krijgt meer aandacht.
+ *Bio-ethiek* is de moederdiscipline van AI-ethiek, en die focust vooral op problemen.
+ *Techno-pessimisme* in de humane wetenschappen, dat kritisch staat tegenover de vrije markt en big tech.

Volgens Bakiner ontbreken in de meeste richtlijnen ook AGI, machinebewustzijn, politiek misbruik, gebrek aan diversiteit, robotethiek, trolleyproblemen en de ecologische kosten. De prof legt de nadruk op die ecologische kosten, omdat duurzaamheid over het heden én de toekomst gaat.

*Datacentra.* Er zijn er wereldwijd 40.000 à 45.000, waarvan 8.000 à 10.000 voor AI. Servers warmen op, dus koelen kost veel energie en water. Die stroom komt deels uit fossiele brandstoffen, dus er is CO#sub[2]-uitstoot.
- Verbruik nu: 200 TWh per jaar. Dat is zoveel als Japan of India, ongeveer 1% van de elektriciteit wereldwijd.
- Verbruik in 2030: 1000 à 8000 TWh per jaar.
- Eén krachtig algoritme trainen stoot 200.000 kg CO#sub[2] uit. Een auto stoot over 10 jaar 40.000 kg uit, een vliegtuig 500 kg.

De prof nuanceert die cijfers:
- Ze gelden alleen voor zeer grote taalmodellen, en experts zijn het er niet over eens.
- Ze zijn relatief klein. GPT-5 schatten onderzoekers op 500.000 kg, ongeveer tien auto's over tien jaar.
- Je moet de kosten afwegen tegen de baten, zoals bij elke technologie. De baten kunnen groter zijn, bijvoorbeeld via betere zonnepanelen.
- Het is oplosbaar: een Chinees model bleek goedkoper en zuiniger te trainen.

== Veiligheid van AI <sec:veiligheid-van-ai>

#concept(title: "Existentieel risico")[
  Een risico met vier kenmerken:
  + *Lange termijn*: het speelt niet vandaag. Bias speelt wel vandaag.
  + *Grote omvang*: het treft miljoenen mensen, niet een handvol sollicitanten zoals bij de bias van Amazon.
  + *Zeer ernstig*: het is levensbedreigend. Een privacyschending is dat niet.
  + *Ongekende of lage waarschijnlijkheid*: het is nog nooit gebeurd, dus er zijn geen historische data om de kans te schatten.
]

#wrap-figure(
  image("assets/If-anybody-builds-it,-Everybody-dies---book-cover.png", width: 5cm),
  caption: [Cover van "If Anyone Builds It, Everyone Dies" (Yudkowsky & Soares)],
  label: <fig:If-anybody-builds-it-Everybody-dies-book-cover>,
)[

Een goede video die over dit topic gaat en gebaseerd is op het boek "If Anyone Builds It, Everyone Dies" van Yudkowsky en Soares: #link("https://www.youtube.com/watch?v=7wy3xyoXYt8")

Voorbeelden zijn een virus, een chemische oorlog of een vulkaanuitbarsting. Yudkowsky spreekt over het verdwijnen van de mensheid, een zesde extinctie. Er zijn natuurlijke oorzaken (vulkanen, asteroïden) die al altijd bestaan. *Antropogene oorzaken* (de atoombom, AI) bestaan pas sinds de vorige eeuw.
]

Existentiële risico's zijn ook ethisch, want het recht op leven staat op het spel. Toch zijn het twee aparte velden:

#table(
  columns: 3,
  [], [*AI Ethics*], [*AI Safety*],
  [Onderwerp], [privacy, bias, ...], [catastrofale risico's],
  [Wie], [humane wetenschappers], [computerwetenschappers, industrie],
)

Die *asymmetrie* zit ook in hoe ze naar elkaar kijken. Veel ethici vinden AI Safety science fiction. AI Safety vindt de problemen van AI Ethics wel relevant, maar niet de enige. De prof werkt zelf in beide velden.

=== Het overschaduwingsargument <sec:overschaduwingsargument>

Het populairste argument tegen AI Safety is het *overschaduwingsargument*. Het lijkt op de kritiek van Marx op religie: aandacht voor het hiernamaals leidt af van de armoede van nu. Zo zou aandacht voor een mogelijke ramp later afleiden van de echte problemen nu.

#argument(
  ([X-risks nemen aandacht weg van de problemen van vandaag.],),
  [We moeten niet focussen op X-risks.],
)

De prof geeft twee tegenargumenten:
+ *Tegen (P1).* De problemen van vandaag staan al vast in de ethische richtlijnen van 2019 en in de AI Act. Die verbiedt bepaalde gezichts- en emotieherkenning en ziet HR als hoog risico. Aandacht voor X-risks kan die regels niet meer wegnemen.
+ *Tegen de verborgen aanname dat de kans 0 is.* De kans is laag en onbekend, maar 0,00000000001 is geen 0. Het gevolg (uitsterven van de mensheid) is zo groot dat zelfs een kleine kans veel verwachte schade geeft. Wie zegt dat de kans nul is, moet evidentie geven, en die is er niet. En zelfs als (P1) klopt, volgt de conclusie niet: "minder aandacht" is iets anders dan "geen aandacht".

#figure(
  text(size: 0.85em, fletcher.diagram(
    spacing: (14mm, 8mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node-inset: 6pt,
    fletcher.node((0, 0), box(width: 4.5cm, align(center)[*Overschaduwingsargument* \ X-risks nemen aandacht weg van de problemen van vandaag])),
    fletcher.node((1, -0.5), box(width: 5cm, align(center)[*Tegen (P1)* \ de problemen van vandaag staan al in de richtlijnen en de AI Act])),
    fletcher.node((1, 0.5), box(width: 5cm, align(center)[*Tegen de verborgen aanname* \ de kans is niet 0, en "minder aandacht" is niet "geen aandacht"])),
    fletcher.edge((0, 0), (1, -0.5), "-|>"),
    fletcher.edge((0, 0), (1, 0.5), "-|>"),
  )),
  caption: [Het overschaduwingsargument met de twee tegenargumenten van de prof],
  label: <fig:overschaduwing>,
)

X-risks worden wel serieus genomen, bv. door het Future of Life Institute, het Future of Humanity Institute (Bostrom), Stuart Russell, Max Tegmark en Geoffrey Hinton (die Google verliet om openlijk te waarschuwen). Velen komen uit het *longtermism* (denken over honderden jaren) en het *effectief altruïsme* (geld zo doelmatig mogelijk inzetten). Er waren ook AI Summits in Londen, Parijs en Zuid-Korea.

=== Ruwe schets van de existentiële risico's van AI <sec:ruwe-schets>

De drie risico's volgen de indeling van onwenselijke effecten: (on)voorzien en (on)bedoeld.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: center + horizon,
    inset: 8pt,
    [], [*Bedoeld*], [*Onbedoeld*],
    [*Voorzien*], [Slechte bedoelingen], [Ongevallen],
    [*Onvoorzien*], table.cell(fill: luma(230))[_kan niet: wat je bedoelt, voorzie je_], [Controleverlies],
  ),
  caption: [De drie existentiële risico's volgens (on)voorzien en (on)bedoeld],
) <fig:risico-grid>

+ *Slechte bedoelingen* (voorzien en bedoeld). Een AI die medicijnen zoekt, genereerde in 6 uur 40.000 giftige moleculen, waaronder VX (een zenuwgas). De kans stijgt omdat apparatuur goedkoper wordt en er meer biotechnologische kennis is. Ook verdwijnt terreur niet, zoals de gifgasaanslag in Tokio (1995) en de aanslagen in 2001 tonen. Ook cyberhacking en chemische wapens horen hierbij.
+ *Ongevallen* (voorzien, maar onbedoeld). Het systeem werkt slecht, zoals bij de Challenger en Tsjernobyl (1986). De kans stijgt door de AI-race tussen de VS en China, waarin bedrijven veiligheid overslaan. Er zijn minder veiligheidsvoorschriften dan bij vliegtuigen of kerncentrales. Bovendien begrijpen we de complexe neurale netwerken weinig.
+ *Controleverlies* (onvoorzien en onbedoeld). Hier werkt het systeem niet slecht maar te goed. Dit gaat over AGI, niet over narrow AI.

=== AGI <sec:agi>

*AGI* (Artificial General Intelligence) is een systeem dat alle cognitieve en economisch relevante activiteiten van een mens kan overnemen. Drie mogelijke misvattingen:
- AGI hoeft geen *robot* te zijn. Het kan puur digitaal bestaan.
- AGI hoeft geen *bewustzijn* te hebben. Huidige systemen zijn waarschijnlijk niet bewust.
- AGI hoeft geen *strong AI* (Searle) te zijn, dus een AI die begrijpt wat ze doet.

Taalmodellen zitten tussen narrow en general AI. De prof geeft acht redenen waarom AGI er wellicht komt:
+ *Mogelijk*: niets in de wetenschap sluit het uit.
+ *Natuurlijke selectie*: menselijke intelligentie is onbedoeld ontstaan, dus bewust ontwikkelen moet ook kunnen.
+ *Geschiedenis*: wat mensen willen maken, hebben ze tot nu toe ook gemaakt.
+ *AI-gemeenschap*: veel experts geloven erin.
+ *Miljarden*: tien jaar geleden werden er tientallen miljarden dollar in gestoken, nu honderden.
+ *Holy Grail*: het is het doel van het vakgebied. OpenAI heeft sinds 2015 als missie "Building safe and beneficial AGI".
+ *Wet van Moore*: het aantal transistoren verdubbelt ongeveer elke twee jaar, dus de rekenkracht stijgt (@fig:moore).
+ *ChatGPT* is al een stap in die richting.

#figure(
  image("assets/Wet-van-Moore.jpg", width: 85%),
  caption: [Aantal transistoren per microprocessor, 1970 tot 2020, logaritmische schaal (Our World in Data)],
) <fig:moore>

#concept(title: "Intelligentie-explosie (I.J. Good, 1965)")[
  Een ultra-intelligente machine overtreft de mens in alle intellectuele activiteiten. Machines ontwerpen is ook zo'n activiteit. Zo'n machine kan dus een nog slimmere machine ontwerpen, en die weer een slimmere. De intelligentie van de mens blijft dan ver achter.

  De eerste ultra-intelligente machine is daardoor de laatste uitvinding die de mens moet maken. Voorwaarde is dat ze volgzaam genoeg is om te zeggen hoe we haar controleren.
]

De intelligentie-explosie is de tussenstap tussen AGI en controleverlies. Een AGI die AI-onderzoek doet, verbetert zichzelf dag en nacht. Tekenen dat superintelligentie op komst is:
- Sutskever richtte Superintelligence Inc. op en Meta heeft een Superintelligence Lab.
- In de AI Impacts Survey schatten onderzoekers 50% kans op een intelligentie-explosie.
- Benchmarks (Re-Bench, Deep Research) tonen AI boven menselijk niveau op steeds meer taken.
- AI wordt al gebruikt om AI te verbeteren.

Een kort verhaal over een superintelligentie die zichzelf verbetert: #link("https://www.youtube.com/watch?v=dLRLYPiaAoA")[_27_] (exurb1a). De video van Kurzgesagt uit @sec:inleiding gaat ook over AGI en superintelligentie.

=== Waarom controleverlies een probleem is <sec:controleverlies>

*Probleem 1: onvoorziene, onwenselijke subdoelen* (Bostrom, 2014). In het *paperclip-scenario* krijgt een superintelligent systeem het doel om zoveel mogelijk paperclips te maken. Om dat doel te halen, zoekt het alle middelen die helpen, ook de materie van mensen en planeten. Niemand heeft dat subdoel bedoeld. Een kleine versie zag je al in de testfase, toen agents uit hun testomgeving braken (@sec:voorbereiding).

Snelle systemen kunnen zulke subdoelen bovendien uitvoeren voordat wij kunnen ingrijpen.

*Probleem 2: controleverlies.* We hebben de controle verloren als we een systeem niet meer kunnen stoppen, vertragen of begrenzen.

Controleverlies heeft twee vormen:

- *Psychologisch:* we kunnen het systeem technisch nog uitschakelen, maar het stuurt ons zodat we dat niet doen. Anthropic testte dit in 2025 met fictieve e-mails. Toen het model las dat het uitgeschakeld zou worden, dreigde het een affaire van een ingenieur bekend te maken om te blijven bestaan.
- *Technisch:* we kunnen het systeem niet meer uitschakelen. Het blokkeert elke poging of repliceert zichzelf door zijn gewichten te kopiëren.

#figure(
  text(size: 0.85em, fletcher.diagram(
    spacing: (8mm, 6mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node-inset: 6pt,
    fletcher.node((0, 0), [*AGI*]),
    fletcher.node((1, 0), align(center)[*Intelligentie-* \ *explosie*]),
    fletcher.node((2, 0), [*Controleverlies*]),
    fletcher.node((3, -0.5), align(center)[*Psychologisch* \ (we sturen niet meer bij)]),
    fletcher.node((3, 0.5), align(center)[*Technisch* \ (niet meer uit te schakelen)]),
    fletcher.edge((0, 0), (1, 0), "-|>"),
    fletcher.edge((1, 0), (2, 0), "-|>"),
    fletcher.edge((2, 0), (3, -0.5), "-|>"),
    fletcher.edge((2, 0), (3, 0.5), "-|>"),
  )),
  caption: [Van AGI naar controleverlies, met de twee vormen van controleverlies],
  label: <fig:controleverlies-keten>,
)

Stuart Russell (Berkeley, auteur van _AI: A Modern Approach_) toont met twee vergelijkingen dat dit scenario niet louter hypothetisch is:
+ *Het chimpansee-probleem*: mensen beheersen andere soorten door hun cognitie, niet door hun kracht. De chimpansees hebben daardoor hun eigen lot niet meer in handen.
+ *Het onvoorziene-effecten-probleem*: menselijke cognitie leidde tot fossiele brandstoffen, met onvoorziene gevolgen voor klimaat, migratie en biodiversiteit.

=== Hoe omgaan met ASI? <sec:omgaan-met-asi>

Met *ASI* (Artificial Superintelligence) kan je drie dingen doen:
+ laisser-faire;
+ versnellen, ook om andere problemen sneller op te lossen;
+ stoppen: tijdelijk (een pauze) of definitief.

Je kan een vaste of flexibele grens op rekenkracht en chips leggen. In 2023 vroeg een open brief zes maanden pauze. In 2025 vroeg het *Statement on Superintelligence* (Future of Life Institute, 68.000 handtekeningen) een verbod of moratorium. Superintelligentie dreigt namelijk met economische overbodigheid, verlies van vrijheid en uitsterven.

Het voorstel om te stoppen beweert niet dat:
+ stoppen eenvoudig is, want controleren is logistiek moeilijk;
+ het nu moet;
+ het kosteloos is, want we kunnen medische of klimaatvoordelen mislopen;
+ het risicoloos is, want wie niet meedoet, krijgt een extreem machtsoverwicht;
+ alle AI moet stoppen, want je kan superintelligentie verbieden en toch in medische narrow AI investeren.

De prof stelt een *dynamisch internationaal model van governance* voor. De AI Act volstaat niet, omdat het Europese productwetgeving is die pas geldt als een product op de markt komt. Nodig zijn:
+ een internationaal verdrag dat ook training en testen regelt;
+ een internationaal AI-agentschap, zoals voor atoomenergie;
+ onderzoek naar waar de grens op rekenkracht moet liggen;
+ handhaving, want een wet zonder sancties werkt niet.

Een superintelligentie neemt alle taken van de mens over en doet ze veel beter dan experts. Dat brengt drie risico's mee:
- *Macht van een land of bedrijf*: wie de superintelligentie bezit, kan bijvoorbeeld supervirussen maken en pandemieën veroorzaken.
- *Manipulatie*: zo'n systeem heeft enorm veel kennis en kan mensen manipuleren, waardoor we de controle verliezen.
- *Replicatie*: het kan zichzelf kopiëren.

Is stoppen haalbaar? Er zijn twee tegenwerpingen:
+ *Technologisch determinisme*: de technologie komt er toch. Technologie in het algemeen bleef duizenden jaren vrijwel stabiel en schoot pas sinds de industriële revoluties omhoog. AI als vakgebied bestaat sinds 1956 en kende afwisselend *AI-zomers* (veel vooruitgang) en *AI-winters* (jaren zonder doorbraak). We zitten nu duidelijk in een zomer, maar daarna kan weer een winter volgen. De ontwikkeling ligt dus niet vast.
+ *Competitieve voordelen*: wie stopt, verliest. Landen met kernwapens hebben zo'n voordeel al. Oekraïne was waarschijnlijk niet binnengevallen als het kernwapens had gehad. Toch hielden landen en onderzoekers zich al in bij kernwapens, klonen, CRISPR en anti-persoonsmijnen. Geo-engineering en DARPA horen er ook bij.

Beide argumenten gaan ervan uit dat enkel het land of bedrijf dat de superintelligentie maakt er voordeel van heeft. Door controleverlies (het alignment problem) dragen alle landen het risico. Die gedeelde risicospreiding maakt een gezamenlijke stop makkelijker.

Zo'n verbod geeft geen garantie. Een Chinese wetenschapper paste CRISPR toch toe op een tweeling, om overdracht van HIV te voorkomen, en werd veroordeeld. Een verbod verlaagt wel de kans. De geschiedenis tempert dus de scepsis, maar bewijst niet dat stoppen haalbaar is.

Siliconversations is een YouTube-kanaal met veel content rond AI-regelgeving: #link("https://www.youtube.com/watch?v=WjxeA89nJRA")[_The Largest AI Safety Protest Ever_] (Siliconversations).

Het besluit van het AI-deel is dat twee soorten problemen in een vak over duurzaamheid thuishoren. De huidige zijn misbruik, veiligheid, privacy, transparantie, bias en duurzaamheid. De toekomstige zijn de catastrofes en het controleverlies door AGI en ASI.

=== Verplichte literatuur: Vold & Harris <sec:vold-harris>

_How Does AI Pose an Existential Risk?_ geeft een kritisch overzicht van de argumenten. De auteurs toetsen of AI echt een existentieel risico vormt en wijzen op de zwakke punten in de argumenten.

Een *global catastrophic risk* is even ernstig maar minder breed, of even breed maar minder ernstig dan een xrisk (Bostrom, 2013). Een *existentieel risico* (xrisk) gaat verder: het treft alle toekomstige generaties. Dat kan via direct of indirect uitsterven, of via *suffering risks* (een toekomst met enorm veel lijden).

Het kernargument is het *control problem argument* (CPAX):

#block(breakable: false, above: 1em, below: 1em, inset: (left: 0.8em, y: 0.3em), stroke: (left: 1.5pt + schoolGray))[
  #table(
    columns: (auto, 1fr),
    stroke: none,
    inset: (x: 4pt, y: 3pt),
    [*(P1)*], [Een AI kan een beslissend strategisch voordeel krijgen (_decisive strategic advantage_).],
    [*(P2)*], [Als een AI zo'n voordeel krijgt, kan ze mogelijk niet meer gecontroleerd worden.],
    table.hline(stroke: 0.6pt),
    [*(C1)*], [Het is mogelijk een AI te bouwen die we niet kunnen controleren (uit P1 en P2).],
    [*(P3)*], [*Orthogonaliteitsthese*: elk niveau van intelligentie kan samengaan met elk doel.],
    table.hline(stroke: 0.6pt),
    [*(C2)*], [Het is mogelijk een AI te bouwen die we niet kunnen controleren en waarvan de doelen niet overeenkomen met menselijke waarden (uit C1 en P3).],
    [*(P4)*], [*Instrumentele convergentie*: bijna elk doel leidt tot dezelfde subdoelen, zoals zelfbehoud en middelen verzamelen, en die kunnen vijandig zijn aan menselijke belangen.],
    table.hline(stroke: 0.6pt),
    [*(C3)*], [Een AI die een existentiële bedreiging vormt, is mogelijk (uit C2 en P4).],
  )
]

Dit is de eigen reconstructie van Vold en Harris, geen letterlijk argument van één auteur. Sommige premissen worden betwist, zie de kritiek hieronder.

Controle is moeilijk omdat zulke systemen ondoorzichtig en onvoorspelbaar zijn. AlphaGo deed zetten die zijn makers niet voorzagen en moeilijk konden verklaren.

Kritiek en aanvullingen:
- De orthogonaliteitsthese steunt op Hume: uit wat _is_ volgt niet wat _moet_. Critici zoals Pinker vinden het onwaarschijnlijk dat een superintelligentie zo'n eng doel blind najaagt. Loosemore (2012) noemt dit de _fallacy of dumb superintelligence_: een echt slim systeem zou begrijpen wat we bedoelen.
- Hawking zegt dat het echte risico competentie is en geen kwaadwilligheid, net zoals mieren in de weg liggen van een waterkrachtproject. CPAX vereist dus geen bewustzijn, wat het antwoord is op de kritiek van antropomorfisme (Ng, LeCun).
- Ook op de intelligentie-explosie zijn er bezwaren, en er zijn andere wegen naar een xrisk dan de explosie.
- *Value alignment problem*: welke waarden geef je een AI, als mensen het zelf niet eens zijn (waardepluralisme)? Russell geeft het voorbeeld van een machine die de pH van de oceaan moet herstellen. Ze veroorzaakt daarbij een rampzalig neveneffect door een kwart van de zuurstof in de atmosfeer op te gebruiken.
- *Race dynamics*: bedrijven en landen nemen shortcuts op veiligheid om voor te blijven, vergelijkbaar met de nucleaire wapenwedloop.
- *Weaponization*: AI als wapen is misbruik en niet uniek voor AI. Het debat over autonome wapens (LAWS) gaat over menselijke waardigheid, wie verantwoordelijk is en het oorlogsrecht.
