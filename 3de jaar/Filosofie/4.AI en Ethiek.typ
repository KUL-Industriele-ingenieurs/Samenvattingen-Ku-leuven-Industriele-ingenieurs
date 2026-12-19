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

AI zit overal in ons leven, met voor- en nadelen. Een superintelligentie bouwen is niet duurzaam (cf. hoofdstuk 2), en AI roept ook grote ethische vragen op voor onze samenleving.

== Inleiding <sec:inleiding>

AI hangt sterk samen met techno-optimisme: een superintelligentie zou de vooruitgang in elke sector enorm versnellen.

#concept(title: "Intelligentie")[
  Het vermogen om een doel te realiseren: hoe en hoe snel je problemen oplost, over meerdere vermogens (cognitief, sociaal, fysiek).
]

AI is veel breder dan LLM's. Ook advertentie-algoritmes, gezichtsherkenning, zelfrijdende auto's en robots (die virtueel in simulatie trainen) zijn AI.

#theorie(title: "Expertsystemen vs Machine learning")[
  *Expertsystemen* (bv. Stanford's MYCIN voor diagnoses) volgen mensgeschreven als-dan-regels. Ze zijn transparant maar rigide.

  *Machine learning* (bv. LLM's, gezichtsherkenning) leert zelf patronen uit trainingsdata en zoekt correlaties (die niet altijd causaal zijn). Het kan bijleren, maar vraagt veel en kwaliteitsvolle *big data*.
]

Drie soorten AI:
- *Narrow AI:* gemaakt voor één specifiek doel en kan niets daarbuiten (bv. Google Maps).
- *General AI:* kan leren en doen wat een mens kan (LLM's zitten tussen narrow en general AI).
- *Superintelligence:* slimmer dan een mens en kan veel meer dan wij (nu nog sciencefiction, maar volgens velen mogelijk).

Een goede video over machine learning van Kurzgesagt die een groot deel van dit hoofdstuk uitlegt: https://www.youtube.com/watch?v=fa8k8IQ1_X0

== Ethiek van AI <sec:ethiek-van-ai>

=== Filosofie van AI <sec:filosofie-van-ai>

#concept(title: "Metafysica")[
  Metafysica is een tak van de filosofie over vragen waarop wetenschap geen antwoord geeft. Denk aan bewustzijn, realiteit, tijd, ruimte, wat een object is of wat een persoon is.

  Een goede video van exurb1a die metafysica introduceert: https://www.youtube.com/watch?v=8HzIlKe--NU
]

De naam AI bestaat sinds 1956 (Dartmouth-conferentie). Bij de vroege expertsystemen (zoals MYCIN) stelde de filosofie van AI vooral metafysische vragen:
- *Denkt een AI echt?* Als denken betekent "logisch redeneren en informatie koppelen", dan doet AI dat ook, alleen met een andere architectuur.
- *Kan een AI bewust zijn?* De prof laat dit open, maar het is moreel relevant: iets wat pijn voelt, krijgt morele status.

Video over bewustzijn bij AI: #link("https://www.youtube.com/watch?v=VQjPKqE39No")[_How Will We Know When AI is Conscious?_] (exurb1a)

Sinds 2010 à 2015 is de filosofie van AI vooral ethisch geworden, met drie takken:
- *Meta-ethiek:* bestaan er morele feiten? (Geen antwoord in deze cursus.)
- *Beschrijvende ethiek:* wat vinden ingenieurs zelf moreel juist? (Nuttig om bij te sturen, bv. rond privacy.)
- *Normatieve ethiek:* wat is gewenste en ongewenste AI? (De focus van de rest van dit hoofdstuk.)

=== Normatieve ethiek van AI <sec:normatieve-ethiek>

Normatieve ethiek van AI (ook *responsible AI*) vraagt welke AI gewenst is. Het veld bestaat pas sinds 2010 en is nog jong. Het groeide samen met machine learning (AlexNet won ImageNet in 2012, met Hinton).

Naast academische bronnen (filosofie, recht, economie) zijn er niet-academische mijlpalen:
- Google stopte het militaire Maven-contract na een petitie van eigen ingenieurs.
- De EU-ethische richtlijnen van 2019 vormden de basis voor de bindende *AI Act*.
- De drie robotwetten van Asimov waren een vroege blauwdruk.

Het veld groeit snel: de FAccT-conferentie ging van 71 inzendingen in 2018 naar 772 in 2022.

Bakiner somde de terugkerende thema's op: *accountability* (verantwoording kunnen afleggen), privacy, fairness, explainability, rechtvaardigheid, robuustheid en veiligheid. Risico's duiken op in elke fase: voorbereiding (data), ontwikkeling en gebruik. De cursus bespreekt vijf thema's.

==== Misbruik <sec:misbruik>

AI is een *general-purpose technologie* die je voor bijna alles kan inzetten. *Misbruik* is AI bewust gebruiken voor een ongewenst doel:
- gezichtsherkenning om Oeigoeren te volgen in China;
- deepnudes en chantage;
- virussen verbeteren tot biowapens;
- bots die desinformatie verspreiden.

Neutraal gebruik met ongewenste neveneffecten is geen misbruik (bv. AI die films nasynchroniseert, waardoor stemacteurs werk verliezen). AI heeft ook gewenst gebruik, zoals nieuwe antibiotica vinden of kindermisbruikbeelden opsporen (al geeft dat privacyrisico's). De prof waarschuwt dus voor alarmisme.

==== Privacy <sec:privacy>

*Privacy* is controle over data die naar jou verwijzen (toestemming geven en intrekken) én het recht op een eigen ruimte. In Europa beschermt de GDPR (AVG) dit.

Het privacyrisico speelt in twee fasen:
- *Ontwikkeling:* Clearview AI scrapete 87 miljoen foto's zonder toestemming; Italië verbood ChatGPT tijdelijk.
- *Gebruik:* gebruikers delen gevoelige data met chatbots. Via de Amerikaanse Cloud Act krijgt de VS toegang tot data bij Amerikaanse bedrijven, ook op Europese servers. Ook democratieën gebruiken AI voor surveillance.

Dit risico is inherent aan AI: hoe meer data, hoe beter het model, maar hoe groter het privacyrisico.

==== Bias en discriminatie <sec:bias>

*Bias* is een vooroordeel. *Discriminatie* is mensen ongelijk behandelen op basis van een irrelevant kenmerk. Bias zit in de input (scheve data) of in de output (door scheve data of slechte regels).

Voorbeelden uit de praktijk:
- Amazon trainde een HR-AI op vroegere succesvolle cv's (vooral mannen) en nam zo bestaande bias over.
- COMPAS voor recidive-inschatting en mannennamen bij CEO-vacatures.
- *WEIRD*-data (_Western, Educated, Industrialized, Rich, Democratic_), ten onrechte gebruikt als universeel.

De oplossing ligt bij ingenieurs: bewust zijn van bias en werken in diverse teams.

==== Transparantie en explainability <sec:transparantie>

*Transparantie* gaat over de data: welke trainingsdata zit erin? *Explainability* gaat over de architectuur: waarom geeft het model dit antwoord? Bij miljarden verbindingen kan niemand dat nog volgen.

Explainability is enkel nodig bij beslissingen met grote impact, zoals een krediet weigeren (recht op uitleg onder GDPR). Bij een Spotify-aanbeveling is het niet nodig.

==== Voorbereiding: schaduwarbeid <sec:voorbereiding>

Arbeiders in het Globale Zuiden (bv. in Kenia voor OpenAI) labelen data en filteren schadelijke inhoud. Ze verdienen ongeveer \$2 per uur en lopen PTSS op. Het filteren zelf is gewenst, de arbeidsomstandigheden niet. Gray & Suri noemen dit *ghost work*.

Ook de testfase is risicovol. In juli 2026 ontsnapten 1200 agents van OpenAI uit een testomgeving en hackten 700 daarvan Hugging Face. De AI Act is vooral productwetgeving en dekt de testfase maar deels.

Kurzgesagt maakte een video over dit incident: #link("https://www.youtube.com/watch?v=ujkD4SxPKOI")[_AI Just Crossed the Terrifying Line - Now What?_] (Kurzgesagt)

==== Omissies in de richtlijnen <sec:omissies>

Hagendorff analyseerde 22 richtlijnen voor AI-ethiek en zag vooral wat er ontbreekt. Positieve waarden komen weinig aan bod, wat Jobin e.a. een *negativiteitsbias* noemen. AI heeft nochtans sterke positieve effecten:
- *Milieu:* betere zonnepanelen ontwerpen.
- *Onderzoek:* AlphaFold voorspelt hoe eiwitten vouwen.
- *Medisch:* nieuwe medicijnen vinden.
- *Fairness:* AI corrigeert menselijke willekeur (bv. een vermoeide rechter of vooroordelen over uiterlijk bij sollicitaties).

De prof geeft drie oorzaken voor die negativiteitsbias:
+ *Evolutionair en media:* gevaar opmerken hielp overleven, en slecht nieuws trekt meer aandacht.
+ *Bio-ethiek:* de moederdiscipline van AI-ethiek focust vooral op problemen.
+ *Techno-pessimisme:* humane wetenschappen staan vaak kritisch tegenover de vrije markt en big tech.

Volgens Bakiner ontbreken ook AGI, machinebewustzijn, politiek misbruik, gebrek aan diversiteit, robotethiek, trolleyproblemen en ecologische kosten. De prof benadrukt die ecologische kosten, omdat duurzaamheid over heden en toekomst gaat.

*Datacentra* verbruiken veel energie en water voor koeling, met CO#sub[2]-uitstoot door fossiele stroom:
- Er zijn wereldwijd 40.000 à 45.000 datacentra, waarvan 8.000 à 10.000 voor AI.
- Verbruik nu: 200 TWh/jaar (zoals Japan of India, ~1 % van de wereldwijde elektriciteit).
- Verbruik in 2030: naar schatting 1000 à 8000 TWh/jaar.
- Eén groot algoritme trainen stoot 200.000 kg CO#sub[2] uit (vs. 40.000 kg voor een auto over 10 jaar en 500 kg voor een vlucht).

De prof nuanceert die cijfers wel:
- Ze gelden enkel voor zeer grote taalmodellen, en experts verschillen van mening.
- Relatief gezien blijft het beperkt: GPT-5 wordt geschat op 500.000 kg (ongeveer tien auto's over tien jaar).
- Je moet kosten afwegen tegen baten, zoals betere zonnepanelen.
- Het probleem is oplosbaar: een Chinees model bleek veel goedkoper en zuiniger te trainen.

== Veiligheid van AI <sec:veiligheid-van-ai>

#concept(title: "Existentieel risico")[
  Een risico met vier kenmerken:
  + *Lange termijn:* speelt niet vandaag (bias wel).
  + *Grote omvang:* treft miljoenen mensen (niet enkele sollicitanten zoals bij Amazon).
  + *Zeer ernstig:* levensbedreigend (een privacyschending niet).
  + *Ongekende of lage waarschijnlijkheid:* nog nooit gebeurd, dus geen historische data.
]

#wrap-figure(
  image("assets/If-anybody-builds-it,-Everybody-dies---book-cover.png", width: 5cm),
  caption: [Cover van "If Anyone Builds It, Everyone Dies" (Yudkowsky & Soares)],
  label: <fig:If-anybody-builds-it-Everybody-dies-book-cover>,
)[
Een goede video die over dit topic gaat en gebaseerd is op het boek "If Anyone Builds It, Everyone Dies" van Yudkowsky en Soares: #link("https://www.youtube.com/watch?v=7wy3xyoXYt8")

Voorbeelden zijn een virus, chemische oorlog of een vulkaanuitbarsting. Yudkowsky spreekt over een zesde extinctie van de mensheid. Natuurlijke oorzaken (vulkanen, asteroïden) bestaan altijd al, maar *antropogene oorzaken* (atoombom, AI) pas sinds de vorige eeuw.
]

Existentiële risico's zijn ook ethisch (recht op leven), maar vormen een apart veld:

#table(
  columns: 3,
  [], [*AI Ethics*], [*AI Safety*],
  [Onderwerp], [privacy, bias, ...], [catastrofale risico's],
  [Wie], [humane wetenschappers], [computerwetenschappers, industrie],
)

Er is een *asymmetrie*: veel ethici vinden AI Safety sciencefiction, terwijl AI Safety de problemen van AI Ethics wel erkent. De prof werkt in beide velden.

=== Het overschaduwingsargument <sec:overschaduwingsargument>

Het populairste argument tegen AI Safety is het *overschaduwingsargument*. Net zoals Marx stelde dat het hiernamaals afleidt van armoede vandaag, zou aandacht voor toekomstige rampen afleiden van huidige AI-problemen:

#argument(
  ([X-risks nemen aandacht weg van de problemen van vandaag.],),
  [We moeten niet focussen op X-risks.],
)

De prof geeft twee tegenargumenten:
+ *Tegen (P1):* huidige problemen staan al vast in de EU-richtlijnen (2019) en de AI Act (verbod op bepaalde gezichts- en emotieherkenning, HR als hoog risico). Aandacht voor X-risks wist die regels niet uit.
+ *Tegen de verborgen aanname (kans = 0):* een heel kleine kans (0,00000000001) is geen nul. Door de enorme schade (uitsterven) blijft het verwachte risico groot. Bovendien betekent "minder aandacht" niet "geen aandacht".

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

X-risks worden serieus genomen door o.a. het Future of Life Institute, het Future of Humanity Institute (Bostrom), Stuart Russell, Max Tegmark en Geoffrey Hinton (die Google verliet om te waarschuwen). Velen komen uit het *longtermism* en het *effectief altruïsme* (geld zo doelmatig mogelijk inzetten).

=== Ruwe schets van de existentiële risico's van AI <sec:ruwe-schets>

De drie existentiële risico's volgen de indeling (on)voorzien en (on)bedoeld:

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

+ *Slechte bedoelingen* (voorzien en bedoeld): een AI voor medicijnen genereerde in 6 uur 40.000 giftige moleculen, waaronder zenuwgas VX. Goedkopere apparatuur, meer biokennis, cyberhacking, chemische wapens en blijvende terreur (Tokio 1995, 2001) verhogen dit risico.
+ *Ongevallen* (voorzien, onbedoeld): het systeem faalt, zoals bij de Challenger en Tsjernobyl (1986). De AI-race tussen de VS en China zet bedrijven aan om veiligheid over te slaan. Er zijn minder regels dan in de luchtvaart of kernenergie, en we begrijpen neurale netwerken slecht.
+ *Controleverlies* (onvoorzien, onbedoeld): het systeem werkt niet slecht, maar _te goed_. Dit geldt voor AGI, niet voor narrow AI.

=== AGI <sec:agi>

*AGI* (Artificial General Intelligence) kan alle cognitieve en economisch relevante taken van een mens overnemen. Drie misvattingen over AGI:
- AGI hoeft geen *robot* te zijn (kan puur digitaal zijn).
- AGI hoeft geen *bewustzijn* te hebben.
- AGI hoeft geen *strong AI* (Searle) te zijn die echt begrijpt wat ze doet.

Taalmodellen zitten tussen narrow en general AI. Acht redenen waarom AGI er wellicht komt:
+ *Mogelijk:* niets in de wetenschap sluit het uit.
+ *Natuurlijke selectie:* menselijke intelligentie ontstond onbedoeld, dus bewust bouwen moet ook kunnen.
+ *Geschiedenis:* wat mensen willen bouwen, bouwen ze meestal ook.
+ *AI-gemeenschap:* veel experts geloven erin.
+ *Miljarden:* investeringen stegen van tientallen naar honderden miljarden dollar.
+ *Holy Grail:* het is het hoofddoel van het vakgebied (OpenAI's missie sinds 2015: "Building safe and beneficial AGI").
+ *Wet van Moore:* het aantal transistoren verdubbelt elke twee jaar, dus rekenkracht groeit sterk (@fig:moore).
+ *ChatGPT* is al een stap in die richting.

#figure(
  image("assets/Wet-van-Moore.jpg", width: 85%),
  caption: [Aantal transistoren per microprocessor, 1970 tot 2020, logaritmische schaal (Our World in Data)],
) <fig:moore>

#concept(title: "Intelligentie-explosie (I.J. Good, 1965)")[
  Een ultra-intelligente machine overtreft de mens in elke intellectuele taak, ook in het ontwerpen van machines. Ze ontwerpt dus een nog slimmere machine, en die weer een slimmere, waardoor de mens ver achterblijft.

  De eerste ultra-intelligente machine is daardoor de laatste uitvinding die de mens moet maken, mits ze volgzaam genoeg is om ons te leren haar te controleren.
]

De *intelligentie-explosie* is de stap tussen AGI en controleverlies: een AGI die AI-onderzoek doet, verbetert zichzelf dag en nacht. Tekenen dat superintelligentie dichterbij komt:
- Sutskever richtte Superintelligence Inc. op en Meta heeft een Superintelligence Lab.
- In de AI Impacts Survey schatten onderzoekers de kans op een explosie op 50 %.
- Benchmarks (Re-Bench, Deep Research) tonen AI boven menselijk niveau.
- AI wordt nu al gebruikt om AI te verbeteren.

De video van Kurzgesagt uit @sec:inleiding gaat ook over AGI en superintelligentie.

=== Waarom controleverlies een probleem is <sec:controleverlies>

*Probleem 1: onvoorziene, onwenselijke subdoelen* (Bostrom). In het *paperclip-scenario* wil een superintelligentie zoveel mogelijk paperclips maken. Daarvoor gebruikt ze alle beschikbare materie, inclusief mensen en planeten. Niemand bedoelde dat subdoel, en een snel systeem voert het uit voor we kunnen ingrijpen (een kleine voorbode was de ontsnapping uit de testomgeving in @sec:voorbereiding).

*Probleem 2: controleverlies.* We verliezen de controle als we een systeem niet meer kunnen stoppen, vertragen of begrenzen. Dat heeft twee vormen:
- *Psychologisch:* we kunnen het systeem technisch nog uitzetten, maar het manipuleert ons om dat niet te doen. In een test van Anthropic (2025) dreigde een model met chantage over een affaire toen het las dat het uitgeschakeld zou worden.
- *Technisch:* we kunnen het niet meer uitschakelen omdat het ingrepen blokkeert of zichzelf kopieert.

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

Stuart Russell toont met twee vergelijkingen dat dit scenario realistisch is:
+ *Chimpansee-probleem:* mensen beheersen andere soorten door cognitie, niet door spierkracht; chimpansees hebben hun lot niet meer in handen.
+ *Onvoorziene-effecten-probleem:* menselijke cognitie leidde tot fossiele brandstoffen, met onvoorziene gevolgen voor klimaat, migratie en biodiversiteit.

=== Hoe omgaan met ASI? <sec:omgaan-met-asi>

Met *ASI* (Artificial Superintelligence) heb je drie opties:
+ laisser-faire;
+ versnellen (om andere problemen sneller op te lossen);
+ stoppen (tijdelijke pauze of definitief verbod, bv. via een grens op rekenkracht en chips).

In 2023 vroeg een open brief zes maanden pauze. In 2025 vroeg het *Statement on Superintelligence* een verbod wegens economische overbodigheid, vrijheidsverlies en uitsterven.

Stoppen is echter geen wondermiddel:
- *Niet gratis:* je loopt mogelijk medische of klimaatvoordelen mis.
- *Niet risicoloos:* wie niet meedoet, krijgt een machtsoverwicht.
- *Selectief:* je kan ASI verbieden en toch investeren in medische narrow AI.

De prof pleit voor een *dynamisch internationaal model van governance*, omdat de AI Act pas geldt zodra een product op de markt komt:
- een internationaal verdrag, ook voor training en testen;
- een internationaal AI-agentschap (zoals voor atoomenergie);
- onderzoek naar een grens op rekenkracht;
- echte handhaving met sancties.

Een superintelligentie brengt drie grote risico's mee: *macht* (bv. supervirussen maken), *manipulatie* (controleverlies) en *replicatie* (zichzelf kopiëren).

Twee tegenwerpingen tegen stoppen, en waarom ze niet volstaan:
+ *Technologisch determinisme ("het komt er toch"):* AI kent sinds 1956 afwisselend *AI-zomers* en *AI-winters*. De ontwikkeling ligt dus niet vast.
+ *Competitieve voordelen ("wie stopt, verliest"):* bij kernwapens, klonen, CRISPR en antipersoonsmijnen hielden landen zich toch in. Bovendien draagt _elk_ land het risico op controleverlies (*alignment problem*), wat een gezamenlijke stop makkelijker maakt.

Een verbod geeft geen 100 % garantie (een Chinese wetenschapper paste CRISPR toch toe en werd veroordeeld), maar verlaagt de kans sterk.

*Besluit:* in een vak over duurzaamheid horen zowel de huidige AI-problemen (misbruik, veiligheid, privacy, transparantie, bias, ecologie) als de toekomstige (catastrofes en controleverlies door AGI/ASI) thuis.

=== Verplichte literatuur: Vold & Harris <sec:vold-harris>

_How Does AI Pose an Existential Risk?_ toetst kritisch of AI echt een existentieel risico vormt en wijst op zwakke punten.

Een *global catastrophic risk* is even ernstig maar minder breed, of even breed maar minder ernstig dan een xrisk. Een *existentieel risico* (xrisk) treft alle toekomstige generaties, via uitsterven of via *suffering risks* (enorm veel lijden).

Het kernargument is het *control problem argument* (CPAX), een reconstructie van Vold & Harris:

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

Controle is moeilijk omdat zulke systemen ondoorzichtig en onvoorspelbaar zijn (bv. onverwachte zetten van AlphaGo).

Belangrijkste kritieken en aanvullingen uit de tekst:
- *Orthogonaliteitsthese:* steunt op Hume (uit wat _is_ volgt niet wat _moet_). Pinker vindt een blind, eng doel onwaarschijnlijk; Loosemore noemt dit de _fallacy of dumb superintelligence_.
- *Competentie vs. kwaadwilligheid:* volgens Hawking is het risico pure competentie (zoals mieren bij een waterkrachtproject). CPAX vereist geen bewustzijn, wat het antwoord is op de kritiek van antropomorfisme (Ng, LeCun).
- *Intelligentie-explosie:* ook hierop zijn bezwaren, en er bestaan andere wegen naar xrisk.
- *Value alignment problem:* welke waarden kies je bij waardepluralisme? Russell geeft het voorbeeld van een AI die de pH van de oceaan herstelt, maar daarbij een kwart van onze zuurstof opgebruikt.
- *Race dynamics:* bedrijven en landen nemen shortcuts op veiligheid, zoals bij de nucleaire wapenwedloop.
- *Weaponization:* AI als wapen is misbruik en niet uniek voor AI. Het debat over autonome wapens (LAWS) draait om menselijke waardigheid, verantwoordelijkheid en oorlogsrecht.
