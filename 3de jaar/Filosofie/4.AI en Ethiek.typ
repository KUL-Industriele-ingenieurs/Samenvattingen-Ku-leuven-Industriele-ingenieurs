#import "../../school-template.typ": *
#let kl(k) = (fill: k.lighten(90%), stroke: 0.9pt + k)

#show table: set par(justify: false)

#import "argument.typ": argument, argument-keten

= AI en Ethiek <ch:ai-en-ethiek>

Duurzaamheid gaat over nu en over later (zie @ch:duurzaamheid), en AI geeft problemen in allebei. Vandaag discrimineert AI soms en verbruikt ze veel energie en water. Later kan een zeer krachtige AI een ramp veroorzaken. Daarom gaat dit hoofdstuk eerst over ethiek en dan over veiligheid.

== Inleiding <sec:inleiding>

Technologie bracht al veel vooruitgang (zie @sec:vooruitgang). Door AI worden mensen nog optimistischer over technologie (*techno-optimisme*), omdat een superintelligentie elke sector veel sneller vooruit zou helpen.

#concept(title: "Intelligentie")[
  Het vermogen om een doel te bereiken: hoe goed en hoe snel je problemen oplost. Intelligentie bestaat uit meerdere vermogens (cognitief, sociaal, fysiek).
]

AI is veel breder dan LLM's (grote taalmodellen). Ook advertentie-algoritmes, gezichtsherkenning, zelfrijdende auto's en robots (die virtueel in simulatie trainen) zijn AI.

#theorie(title: "Expertsystemen vs Machine learning")[
  *Expertsystemen* (bv. MYCIN van Stanford voor diagnoses) volgen mensgeschreven als-dan-regels. Ze zijn transparant maar rigide.

  *Machine learning* (bv. LLM's, gezichtsherkenning) leert zelf patronen uit trainingsdata en zoekt correlaties (die niet altijd causaal zijn). Het kan bijleren, maar vraagt veel kwaliteitsvolle data (*big data*).
]

Drie soorten AI:
- *Narrow AI:* voor één doel gemaakt (bv. Google Maps).
- *General AI:* kan leren en doen wat een mens kan (LLM's zitten tussen narrow en general).
- *Superintelligence:* slimmer dan een mens (nu nog sciencefiction, volgens velen mogelijk).

Een goede video over machine learning van Kurzgesagt die een groot deel van dit hoofdstuk uitlegt: https://www.youtube.com/watch?v=fa8k8IQ1_X0

== Ethiek van AI <sec:ethiek-van-ai>

=== Filosofie van AI <sec:filosofie-van-ai>

#concept(title: "Metafysica")[
  Metafysica is een tak van de filosofie over vragen waarop wetenschap geen antwoord geeft. Denk aan bewustzijn, realiteit, tijd, ruimte, wat een object is of wat een persoon is.

  Een goede video van exurb1a die metafysica introduceert: https://www.youtube.com/watch?v=8HzIlKe--NU
]

De naam AI bestaat sinds 1956 (Dartmouth-conferentie). Bij de vroege expertsystemen (zoals MYCIN) stelde de filosofie van AI vooral metafysische vragen:
- *Denkt een AI echt?* Als denken betekent "logisch redeneren en informatie koppelen", dan doet AI dat ook, alleen met een andere architectuur.
- *Kan een AI bewust zijn?* Dit is moreel relevant: iets wat pijn voelt, krijgt morele status.

Video over bewustzijn bij AI: #link("https://www.youtube.com/watch?v=VQjPKqE39No")[_How Will We Know When AI is Conscious?_] (exurb1a)

Sinds 2010 à 2015 is de filosofie van AI vooral ethisch geworden, met drie takken:
- *Meta-ethiek:* bestaan er morele feiten?
- *Beschrijvende ethiek:* wat vinden ingenieurs zelf moreel juist? (Nuttig om bij te sturen, bv. rond privacy.)
- *Normatieve ethiek:* wat is gewenste en ongewenste AI?

=== Normatieve ethiek van AI <sec:normatieve-ethiek>

Normatieve ethiek van AI (ook *responsible AI*) vraagt welke AI gewenst is. Het veld bestaat pas sinds 2010 en is nog jong. Het groeide samen met machine learning (in 2012 won AlexNet, mee ontwikkeld door Hinton, de beeldherkenningswedstrijd ImageNet).

Naast academische bronnen (filosofie, recht, economie) zijn er niet-academische mijlpalen:
- Google stopte het militaire Maven-contract na een petitie van eigen ingenieurs.
- De EU-ethische richtlijnen van 2019 vormden de basis voor de bindende *AI Act*.
- De drie robotwetten van Asimov waren een vroege blauwdruk.

Onderzoeker Bakiner somde de terugkerende thema's op: *accountability* (verantwoording kunnen afleggen), privacy, fairness, explainability, _justice_, _robustness_ en _safety_. Risico's duiken op in elke fase: voorbereiding (data), ontwikkeling en gebruik.

==== Misbruik <sec:misbruik>

AI is een *general-purpose technologie* die je voor bijna alles kan inzetten. *Misbruik* is AI bewust gebruiken voor een ongewenst doel:
- gezichtsherkenning om Oeigoeren te volgen in China;
- deepnudes en chantage;
- virussen verbeteren tot biowapens;
- bots die desinformatie verspreiden.

Neutraal gebruik met ongewenste neveneffecten is geen misbruik (bv. AI die films nasynchroniseert, waardoor stemacteurs werk verliezen). AI heeft ook gewenst gebruik, zoals nieuwe antibiotica vinden of kindermisbruikbeelden opsporen (al geeft dat privacyrisico's).

==== Privacy <sec:privacy>

*Privacy* is controle over data die naar jou verwijzen (toestemming geven en intrekken) én het recht op een eigen ruimte. In Europa beschermt de GDPR (AVG) dit.

Het privacyrisico speelt in twee fasen:
- *Ontwikkeling:* Clearview AI scrapete miljarden foto's zonder toestemming, en Italië verbood ChatGPT tijdelijk wegens privacyschendingen.
- *Gebruik:* gebruikers delen gevoelige data met chatbots. Via de Amerikaanse Cloud Act krijgt de VS toegang tot data bij Amerikaanse bedrijven, ook op Europese servers. Ook democratieën gebruiken AI voor surveillance.

Dit risico is inherent aan AI: hoe meer data, hoe beter het model, maar hoe groter het privacyrisico.

==== Bias en discriminatie <sec:bias>

- *Bias:* een vooroordeel. Het zit in de input (scheve data) of in de output (door scheve data of slechte regels).
- *Discriminatie:* mensen ongelijk behandelen op basis van een irrelevant kenmerk.

Voorbeelden uit de praktijk:
- Amazon trainde een HR-AI op vroegere succesvolle cv's (vooral mannen) en nam zo bestaande bias over.
- COMPAS, dat recidive inschat, beoordeelde witte mensen systematisch anders dan mensen van kleur.
- Bij CEO-vacatures geeft AI vooral mannennamen.
- *WEIRD*-data (_Western, Educated, Industrialized, Rich, Democratic_) worden vaak als standaard of universeel gebruikt.

De oplossing ligt bij ingenieurs: bewust zijn van bias en werken in diverse teams.

==== Transparantie en explainability <sec:transparantie>

- *Transparantie* gaat over de data: welke trainingsdata zitten erin?
- *Explainability* gaat over de architectuur: waarom geeft het model dit antwoord? Bij miljarden verbindingen kan niemand dat nog volgen.

Explainability is enkel nodig bij beslissingen met grote impact, zoals een krediet weigeren (recht op uitleg onder GDPR). Bij een Spotify-aanbeveling is het niet nodig.

==== Voorbereiding: schaduwarbeid <sec:voorbereiding>

Arbeiders in het Globale Zuiden (bv. in Kenia voor OpenAI) labelen data en filteren schadelijke inhoud. Ze verdienen ongeveer \$2 per uur en lopen PTSS op. Het filteren zelf is gewenst, de arbeidsomstandigheden niet. Gray & Suri noemen dit *ghost work*.

==== Testfase <sec:testfase>

Ook de testfase is risicovol. In juli 2026 ontsnapten 1200 agents van OpenAI uit een testomgeving en hackten 700 daarvan het AI-platform Hugging Face. De AI Act is vooral productwetgeving en dekt de testfase maar deels.

Kurzgesagt maakte een video over dit incident: #link("https://www.youtube.com/watch?v=ujkD4SxPKOI")[_AI Just Crossed the Terrifying Line - Now What?_] (Kurzgesagt)

== Omissies in de richtlijnen <sec:omissies>

Hagendorff analyseerde 22 richtlijnen voor AI-ethiek en zag vooral wat er ontbreekt. Positieve waarden komen weinig aan bod, wat Jobin e.a. een *negativiteitsbias* noemen. AI heeft nochtans sterke positieve effecten:
- *Milieu:* betere zonnepanelen ontwerpen.
- *Onderzoek:* AlphaFold voorspelt hoe eiwitten vouwen.
- *Medisch:* nieuwe medicijnen vinden.
- *Fairness:* AI corrigeert menselijke willekeur (bv. een vermoeide rechter of vooroordelen over uiterlijk bij sollicitaties).

Die negativiteitsbias heeft drie oorzaken:
+ *Evolutionair en media:* gevaar opmerken hielp overleven, en slecht nieuws trekt meer aandacht.
+ *Bio-ethiek:* de moederdiscipline van AI-ethiek focust vooral op problemen.
+ *Techno-pessimisme:* humane wetenschappen staan vaak kritisch tegenover de vrije markt en big tech.

Volgens Bakiner ontbreken ook AGI, machinebewustzijn, politiek misbruik, gebrek aan diversiteit, robotethiek, trolleyproblemen (morele dilemma's, bv. wie een zelfrijdende auto spaart) en ecologische kosten. Die ecologische kosten wegen zwaar, omdat duurzaamheid over heden en toekomst gaat.

*Datacentra* verbruiken veel energie en water voor koeling, met CO#sub[2]-uitstoot door fossiele stroom:
- Er zijn wereldwijd 40.000 à 45.000 datacentra, waarvan 8.000 à 10.000 voor AI.
- Verbruik nu: 200 TWh/jaar (zoals Japan of India, ~1 % van de wereldwijde elektriciteit).
- Verbruik in 2030: naar schatting 1000 à 8000 TWh/jaar.
- Eén groot model trainen: 200.000 kg CO#sub[2] (tegenover 40.000 kg voor een auto over 10 jaar en 500 kg voor een vlucht).

Bij die cijfers horen wel nuances:
- Ze gelden enkel voor zeer grote taalmodellen, en experts verschillen van mening.
- Relatief gezien blijft het beperkt: GPT-5 wordt geschat op 500.000 kg (ongeveer 12 auto's over tien jaar).
- Je moet kosten afwegen tegen baten, zoals betere zonnepanelen.
- Het probleem is oplosbaar: een Chinees model bleek veel goedkoper en zuiniger te trainen.

== Veiligheid van AI <sec:veiligheid-van-ai>

Bias en privacyschendingen zijn problemen van vandaag. AI Safety kijkt naar een zwaarder gevaar, namelijk het existentiële risico (*X-risk*).

#concept(title: "Existentieel risico")[
  Een risico met vier kenmerken:
  + *Lange termijn:* het speelt niet vandaag (bias wel).
  + *Grote omvang:* het treft miljoenen mensen (niet enkele sollicitanten zoals bij Amazon).
  + *Zeer ernstig:* het is levensbedreigend (een privacyschending niet).
  + *Ongekende of lage waarschijnlijkheid:* het is nog nooit gebeurd, dus zijn er geen historische data.
]

Voorbeelden zijn een virus, een chemische oorlog of een vulkaanuitbarsting. Daarbij zijn er twee soorten oorzaken:
- *Natuurlijke oorzaken* (vulkanen, asteroïden) bestaan altijd al.
- *Antropogene oorzaken* (atoombom, AI) bestaan daarentegen pas sinds de vorige eeuw, omdat de mens ze zelf maakt.

Existentiële risico's zijn ook een ethische kwestie, omdat het recht op leven op het spel staat. Toch vormen ze een apart veld naast de ethiek van AI:

#block(breakable: false, table(
  columns: 3,
  [], [*AI Ethics*], [*AI Safety*],
  [Onderwerp], [privacy, bias, ...], [catastrofale risico's],
  [Wie], [humane wetenschappers], [computerwetenschappers, industrie],
))

Tussen beide velden is er bovendien een *asymmetrie*: veel ethici vinden AI Safety sciencefiction, terwijl AI Safety de problemen van AI Ethics wel erkent.

#wrap-figure(
  image("assets/If-anybody-builds-it,-Everybody-dies---book-cover.png", width: 2.6cm),
  caption: [Cover van het boek],
  label: <fig:If-anybody-builds-it-Everybody-dies-book-cover>,
)[
Over dit onderwerp bestaat een goede video, gebaseerd op het boek "If Anyone Builds It, Everyone Dies" van Yudkowsky en Soares: #link("https://www.youtube.com/watch?v=7wy3xyoXYt8")[video op YouTube]. Yudkowsky spreekt daarbij over het verdwijnen van de mensheid als een zesde extinctie.
]

=== Het overschaduwingsargument <sec:overschaduwingsargument>

Niet iedereen vindt dat we ons nu al met zulke risico's moeten bezighouden. Het populairste argument tegen AI Safety is daarom het *overschaduwingsargument*. Net zoals Marx stelde dat het hiernamaals afleidt van armoede vandaag, zou aandacht voor toekomstige rampen afleiden van huidige AI-problemen:

#argument(
  ([X-risks nemen aandacht weg van de problemen van vandaag.],),
  [We moeten niet focussen op X-risks.],
)

Dat argument houdt echter geen stand, om twee redenen:
+ *Tegen (P):* huidige problemen staan al in de EU-richtlijnen (2019) en de AI Act (bv. HR als hoog risico). Aandacht voor X-risks wist die regels niet uit.
+ *Tegen de verborgen aanname (kans = 0):* er is geen evidentie dat de kans nul is. Een kans van 0,00000000001 is geen nul, en door de enorme schade (uitsterven) blijft het verwachte risico groot. "Minder aandacht" is ook niet "geen aandacht".

#figure(
  text(size: 0.85em, fletcher.diagram(
    spacing: (16mm, 8mm),
    node-stroke: none,
    edge-stroke: 0.9pt + slate,
    node-corner-radius: 5pt,
    node-inset: 8pt,
    fletcher.node((0, 0), box(width: 4.5cm, align(center)[*Overschaduwingsargument* \ X-risks nemen aandacht weg van de problemen van vandaag]), ..kl(schoolRed)),
    fletcher.node((1, -0.5), box(width: 5cm, align(center)[*Tegen (P)* \ de problemen van vandaag staan al in de richtlijnen en de AI Act]), ..kl(schoolTeal)),
    fletcher.node((1, 0.5), box(width: 5cm, align(center)[*Tegen de verborgen aanname* \ de kans is niet 0, en "minder aandacht" is niet "geen aandacht"]), ..kl(schoolTeal)),
    fletcher.edge((0, 0), (1, -0.5), "-|>"),
    fletcher.edge((0, 0), (1, 0.5), "-|>"),
  )),
  caption: [Het overschaduwingsargument met de twee tegenargumenten],
  label: <fig:overschaduwing>,
)

Daarom worden X-risks wel serieus genomen, onder andere door het Future of Life Institute, het Future of Humanity Institute (Bostrom), Stuart Russell, Max Tegmark en Geoffrey Hinton (die Google verliet om te waarschuwen). Velen komen uit het *longtermism* (zie @sec:long-termisme) en het *effectief altruïsme* (geld zo doelmatig mogelijk inzetten).

=== Ruwe schets van de existentiële risico's van AI <sec:ruwe-schets>

Als we die risico's dus serieus nemen, is de vraag hoe AI ze kan veroorzaken. Er zijn drie manieren, die volgen uit de indeling (on)voorzien en (on)bedoeld:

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

+ *Slechte bedoelingen* (voorzien en bedoeld): een AI voor medicijnen genereerde in 6 uur 40.000 giftige moleculen, waaronder zenuwgas VX. Goedkopere apparatuur, meer biokennis, cyberhacking, chemische wapens en blijvende terreur (de saringasaanslag in Tokio in 1995, de aanslagen in de VS in 2001) verhogen dit risico.
+ *Ongevallen* (voorzien, onbedoeld): het systeem faalt, zoals bij de Challenger en Tsjernobyl (1986). De AI-race tussen de VS en China zet bedrijven aan om veiligheid over te slaan. Er zijn minder regels dan in de luchtvaart of kernenergie, en we begrijpen de complexe neurale netwerken slecht.
+ *Controleverlies* (onvoorzien, onbedoeld): het systeem werkt niet slecht, maar _te goed_. Dit geldt voor AGI, niet voor narrow AI.

=== AGI <sec:agi>

Van die drie risico's hangt controleverlies samen met AGI. *AGI* (Artificial General Intelligence) kan alle cognitieve en economisch relevante taken van een mens overnemen. Drie misvattingen over AGI:
- AGI hoeft geen *robot* te zijn (kan puur digitaal zijn).
- AGI hoeft geen *bewustzijn* te hebben.
- AGI hoeft geen *strong AI* (een term van filosoof Searle) te zijn die echt begrijpt wat ze doet.

Taalmodellen zitten tussen narrow en general AI. Toch zijn er acht redenen om te denken dat AGI er wellicht komt:
+ *Mogelijk:* niets in de wetenschap sluit het uit.
+ *Natuurlijke selectie:* menselijke intelligentie ontstond onbedoeld, dus bouwen moet kunnen.
+ *Geschiedenis:* wat mensen willen bouwen, bouwen ze meestal ook.
+ *AI-gemeenschap:* veel experts geloven erin.
+ *Miljarden:* investeringen stegen naar honderden miljarden dollar.
+ *Holy Grail:* hoofddoel van het vakgebied (missie OpenAI sinds 2015).
+ *Wet van Moore:* transistoren verdubbelen elke twee jaar, dus rekenkracht groeit (@fig:moore).
+ *ChatGPT* is al een stap in die richting.

#figure(
  image("assets/Wet-van-Moore.jpg", width: 85%),
  caption: [Aantal transistoren per microprocessor, 1970 tot 2020, logaritmische schaal (Our World in Data)],
) <fig:moore>

#concept(title: "Intelligentie-explosie (I.J. Good, 1965)")[
  Een ultra-intelligente machine overtreft de mens in elke intellectuele taak, ook in het ontwerpen van machines. Ze ontwerpt dus een nog slimmere machine, en die weer een slimmere, waardoor de mens ver achterblijft.

  Ze is daardoor de laatste uitvinding die de mens moet maken. Dat geldt wel alleen als ze volgzaam genoeg is om ons te vertellen hoe we haar onder controle houden.
]

Die *intelligentie-explosie* is dus de stap tussen AGI en controleverlies: een AGI die AI-onderzoek doet, verbetert zichzelf dag en nacht. Tekenen dat superintelligentie dichterbij komt:
- Ilya Sutskever, medeoprichter van OpenAI, richtte Safe Superintelligence Inc. op en Meta heeft een Superintelligence Lab.
- In de AI Impacts Survey schatten onderzoekers de kans op een explosie op 50 %.
- Benchmarks (Re-Bench) en tools als Deep Research tonen AI boven menselijk niveau.
- AI wordt nu al gebruikt om AI te verbeteren.

De video van Kurzgesagt uit @sec:inleiding gaat ook over AGI en superintelligentie.

=== Waarom controleverlies een probleem is <sec:controleverlies>

Zodra een AI zo slim is, ontstaan er twee problemen.

*Probleem 1: onvoorziene, onwenselijke subdoelen* (Bostrom). In het *paperclip-scenario* wil een superintelligentie zoveel mogelijk paperclips maken en verbruikt ze alle materie, inclusief mensen en planeten. Niemand bedoelde dat subdoel, en een snel systeem voert het uit voor we ingrijpen. Een kleine voorbode was de testontsnapping in @sec:testfase.

*Probleem 2: controleverlies.* Bovendien kunnen we zo'n subdoel misschien niet meer tegenhouden. We verliezen de controle als we een systeem niet meer kunnen stoppen, vertragen of begrenzen. Dat heeft twee vormen (@fig:controleverlies-keten):
- *Psychologisch:* we kunnen het systeem technisch nog uitzetten, maar het manipuleert ons om dat niet te doen. In een test van Anthropic (2025) dreigde een model met chantage over een affaire toen het las dat het uitgeschakeld zou worden.
- *Technisch:* we kunnen het niet meer uitschakelen omdat het zichzelf kopieert (*zelfreplicatie*) of té intelligent is en elke ingreep blokkeert.

#figure(
  text(size: 0.85em, fletcher.diagram(
    spacing: (9mm, 7mm),
    node-stroke: none,
    edge-stroke: 0.9pt + slate,
    node-corner-radius: 5pt,
    node-inset: 8pt,
    fletcher.node((0, 0), [*AGI*], ..kl(schoolBlue)),
    fletcher.node((1, 0), align(center)[*Intelligentie-* \ *explosie*], ..kl(schoolPurple)),
    fletcher.node((2, 0), [*Controleverlies*], ..kl(schoolRed)),
    fletcher.node((3, -0.5), box(width: 4cm, align(center)[#{align(center)[*Psychologisch* \ (de AI manipuleert ons)]}]), ..kl(schoolOrange)),
    fletcher.node((3, 0.5), box(width: 4cm, align(center)[#{align(center)[*Technisch* \ (niet meer uit te schakelen)]}]), ..kl(schoolOrange)),
    fletcher.edge((0, 0), (1, 0), "-|>"),
    fletcher.edge((1, 0), (2, 0), "-|>"),
    fletcher.edge((2, 0), (3, -0.5), "-|>"),
    fletcher.edge((2, 0), (3, 0.5), "-|>"),
  )),
  caption: [Van AGI naar controleverlies, met de twee vormen van controleverlies],
  label: <fig:controleverlies-keten>,
)

Stuart Russell toont met twee vergelijkingen dat dit scenario realistisch is:
+ *Chimpansee-probleem:* mensen beheersen andere soorten door cognitie, niet door spierkracht, dus chimpansees hebben hun lot niet meer in handen.
+ *Onvoorziene-effecten-probleem:* menselijke cognitie leidde tot fossiele brandstoffen, met onvoorziene gevolgen voor klimaat, migratie en biodiversiteit.

=== Verplichte literatuur: Vold & Harris <sec:vold-harris>

De verplichte tekst _How Does AI Pose an Existential Risk?_ zet die redenering stap voor stap in een argument en bespreekt daarna de kritiek.

Een *global catastrophic risk* is minder erg dan een X-risk: het treft minder mensen, of de schade is minder ernstig. Een *existentieel risico* (X-risk) treft alle toekomstige generaties, via uitsterven of via *suffering risks* (enorm veel lijden). Een *direct* X-risk doodt iedereen rechtstreeks, bij een *indirect* X-risk kunnen mensen na een tijd niet meer overleven. Bij AI is een indirect risico waarschijnlijker.

Het kernargument is het *control problem argument* (CPAX), een reconstructie van Vold & Harris:

#argument-keten(
  ("P1", [Een AI kan een beslissend strategisch voordeel krijgen (_decisive strategic advantage_).]),
  ("P2", [Als een AI zo'n voordeel krijgt, kan ze mogelijk niet meer gecontroleerd worden.]),
  ("C1", [Het is mogelijk een AI te bouwen die we niet kunnen controleren (uit P1 en P2).]),
  ("P3", [*Orthogonaliteitsthese*: elk niveau van intelligentie kan samengaan met elk doel.]),
  ("C2", [Het is mogelijk een AI te bouwen die we niet kunnen controleren en waarvan de doelen niet overeenkomen met menselijke waarden (uit C1 en P3).]),
  ("P4", [*Instrumentele convergentie*: bijna elk doel leidt tot dezelfde subdoelen, zoals zelfbehoud en middelen verzamelen, en die kunnen vijandig zijn aan menselijke belangen.]),
  ("C3", [Een AI die een existentiële bedreiging vormt, is mogelijk (uit C2 en P4).]),
)

Controle is moeilijk omdat zulke systemen ondoorzichtig en onvoorspelbaar zijn. Een voorbeeld is AlphaGo, een AI van DeepMind die het bordspel Go speelt. In 2016 deed ze tegen wereldtopper Lee Sedol een zet die experts eerst voor een fout hielden, maar waarmee ze de partij won. Volgens de tekst kunnen we de controle (C1) zelfs verliezen zonder superintelligentie of intelligentie-explosie.

==== Kritieken op het argument <sec:kritieken-cpax>

#block(sticky: true)[*Orthogonaliteitsthese (P3)*]
- *Steun:* Hume zegt dat uit wat _is_ niet volgt wat _moet_. Een slimme machine ontdekt dus niet vanzelf wat moreel is.
- *Kritiek:* volgens psycholoog Pinker is het onwaarschijnlijk dat een superintelligentie blind één eng doel najaagt. Loosemore noemt dat de _fallacy of dumb superintelligence_.

#block(sticky: true)[*Is het argument te menselijk?*]
- *Kritiek:* AI-onderzoekers Ng en LeCun vinden dat het argument AI menselijke trekken geeft (*antropomorfisme*).
- *Antwoord:* CPAX heeft geen bewustzijn of haat nodig. Volgens fysicus Hawking zit het risico in pure competentie, net zoals wij zonder haat mieren laten verdrinken als we een stuwdam bouwen.

#block(sticky: true)[*Intelligentie-explosie*]
- *Kritiek 1:* waarom zou een AI zichzelf verbeteren alleen omdat ze dat kan? Het antwoord is instrumentele convergentie: een slimmere AI bereikt bijna elk doel beter.
- *Kritiek 2:* misschien botst intelligentie op een grens (Bengio's _wall of complexity_) of op obstakels zoals te weinig middelen (Chalmers).
- *Besluit van de tekst:* een explosie is niet onvermijdelijk, maar ook niet onmogelijk.

==== Aanvullingen uit de tekst <sec:aanvullingen-cpax>

*Value alignment problem:* een AI moet onze waarden volgen, maar welke zijn dat als er meerdere waarden naast elkaar bestaan (*waardepluralisme*)? Vergeet je er één, dan gaat het mis. Russell geeft het voorbeeld van een AI die de pH van de oceanen herstelt, maar daarbij een kwart van onze zuurstof opgebruikt. Er zijn nog twee moeilijkheden:
- *King Midas-probleem:* we formuleren doelen vaak slordig. Een stofzuigrobot die punten krijgt per opgezogen vuil, kan hetzelfde vuil telkens uitstorten en weer opzuigen.
- *Morele onvolmaaktheid:* onze eigen waarden kunnen fout zijn. Een AI die ze voor altijd vastlegt, houdt morele vooruitgang tegen.

*Race dynamics:* wie in een race zit, bespaart op veiligheid om niet achterop te raken. Zo'n wedloop tussen landen kan ook tot conflict leiden. AI kan bijvoorbeeld verborgen kernonderzeeërs opsporen, waardoor kernwapens minder goed afschrikken.

*Weaponization:* AI als wapen gebruiken is misbruik, en dat probleem is niet uniek voor AI. Het debat over autonome wapens (LAWS, _lethal autonomous weapons systems_) draait om menselijke waardigheid, verantwoordelijkheid en oorlogsrecht.

=== Hoe omgaan met ASI? <sec:omgaan-met-asi>

Als controleverlies realistisch is, moeten we beslissen wat we met superintelligentie doen. Met *ASI* (Artificial Superintelligence) heb je drie opties:
+ laisser-faire (overlaten aan de markt)
+ versnellen (om andere problemen sneller op te lossen)
+ stoppen (een tijdelijke pauze of een definitief verbod, met een vaste of flexibele grens op rekenkracht en chips)

In 2023 vroeg een open brief zes maanden pauze. In 2025 vroeg het *Statement on Superintelligence* een verbod wegens economische overbodigheid, vrijheidsverlies en uitsterven.

Stoppen is echter geen wondermiddel:
- *Niet eenvoudig:* het kan ook niet meteen.
- *Niet gratis:* je loopt mogelijk medische of klimaatvoordelen mis.
- *Niet risicoloos:* wie niet meedoet, krijgt een machtsoverwicht (_extreme asymmetrie_).

Een verbod hoeft wel niet alles stil te leggen, want je kan ASI verbieden en toch investeren in medische narrow AI.

Een betere aanpak is daarom een *dynamisch internationaal model van governance*. De AI Act volstaat niet, omdat die enkel in de EU geldt en pas zodra een product op de markt komt. Het model bestaat uit vier delen:
- een internationaal verdrag, ook voor training en testen
- een internationaal AI-agentschap (zoals voor atoomenergie)
- onderzoek naar een grens op rekenkracht, die kan verschuiven als de kennis groeit (daarom _dynamisch_)
- echte handhaving met sancties

Sommigen zeggen dat stoppen niet haalbaar is. Daarvoor geven ze twee redenen, maar die houden geen stand:
+ *Technologisch determinisme ("het komt er toch"):* AI kent sinds 1956 afwisselend *AI-zomers* en *AI-winters*. De ontwikkeling ligt dus niet vast.
+ *Competitieve voordelen ("wie stopt, verliest"):* bij kernwapens, klonen, CRISPR en antipersoonsmijnen hielden landen zich toch in. Bovendien draagt _elk_ land het risico op controleverlies door het *alignment problem* (een AI krijgt andere doelen dan wij), wat een gezamenlijke stop makkelijker maakt.

Een verbod geeft geen 100 % garantie (een Chinese wetenschapper paste CRISPR toch toe op embryo's en werd veroordeeld), maar verlaagt de kans sterk.

== Conclusie <sec:ai-conclusie>

We moeten nu én later op AI letten. Vandaag gaat het om misbruik, privacy, bias, transparantie en duurzaamheid. Later gaat het om rampen en om de vraag of we AI nog onder controle hebben.
