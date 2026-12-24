#import "../../school-template.typ": *
#let kl(k) = (fill: k.lighten(90%), stroke: 0.9pt + k)

#show table: set par(justify: false)
#import fletcher: node, edge

// Argument in standaardvorm: premissen, streep, conclusie.
#let argument(premissen, conclusie) = block(breakable: false, above: 1em, below: 1em, inset: (left: 0.8em, y: 0.3em), stroke: (left: 1.5pt + schoolGray))[
  #table(
    columns: (auto, 1fr),
    stroke: none,
    inset: (x: 4pt, y: 3pt),
    ..premissen.enumerate().map(((i, p)) => ([*(P#(i + 1))*], p)).flatten(),
    table.hline(stroke: 0.6pt),
    [*(C)*], conclusie,
  )
]

= Wat is (pseudo)wetenschap? <ch:pseudowetenschap>

Het *demarcatieprobleem* is de vraag wat wetenschap onderscheidt van pseudowetenschap. Dat probleem is nog niet definitief opgelost. Drie stromingen geven elk een ander antwoord: de Wiener Kreis, Karl Popper en Thomas Kuhn.

== Inleiding <sec:wetenschap-inleiding>

Wetenschap brengt vooruitgang (zoals antibiotica), waardoor overheden, bedrijven en het FWO er sterk in investeren. "Wetenschap toont aan dat" weegt nog altijd zwaar, ondanks fraude, de replicatiecrisis en dalend vertrouwen.

Het onderscheid met pseudowetenschap telt ook voor duurzaam beleid. Armoedebestrijding en de preventie van natuurrampen moeten op echte wetenschap steunen. Wie doet alsof iets wetenschappelijk is, zet dat beleid op een fout spoor.

=== Rationalisme en empirisme <sec:rationalisme-empirisme>

Wetenschapsfilosofie bestaat pas sinds het begin van de 20e eeuw als apart vak. Daarvoor hoorde ze bij de kennisleer (*epistemologie*), die vraagt waar kennis vandaan komt. Daarop zijn er klassiek twee antwoorden.

*Rationalisme: kennis komt uit de rede.* Neem de uitspraak "alle bachelors zijn ongetrouwde mannen".
- Ze is *analytisch*, omdat de informatie al in de definitie van "bachelor" zit.
- Ze is *a priori*, want je hoeft niets waar te nemen om te weten dat ze klopt.
- Daardoor ben je er zeker van, maar je leert er niets nieuws uit.

*Empirisme: kennis komt uit de ervaring.* Neem de uitspraak "de kamer is warm".
- Ze is *synthetisch*, omdat ze iets toevoegt dat niet in het begrip "kamer" zit.
- Ze is *a posteriori*, want je weet het pas nadat je het hebt waargenomen.
- Daardoor leer je iets nieuws, maar je kunt je vergissen.

Waarneming is om twee redenen onzeker. Ten eerste kunnen je zintuigen je bedriegen: een stok in het water lijkt gebroken. Ten tweede geven eerdere waarnemingen geen garantie, want ook als een appel 1000 keer naar beneden viel, ben je niet zeker van de 1001ste keer.

=== De vraag precies stellen <sec:vraag-precies>

De grote vraag van dit hoofdstuk is waarmee je wetenschap van pseudowetenschap onderscheidt. Zo'n maatstaf heet een *demarcatiecriterium*. Je kunt de vraag ernaar op twee manieren bedoelen:
- *Descriptief:* je kijkt wat mensen doen en gaat na of dat aan een criterium voldoet, bijvoorbeeld of psychoanalyse wetenschap is.
- *Normatief:* je vraagt wat het criterium zou moeten zijn.

Ook het antwoord kan twee vormen hebben. Een *positief* antwoord noemt een kenmerk dat wetenschap wel heeft ("wetenschap is verifieerbaar"). Een *negatief* antwoord noemt een kenmerk dat ontbreekt ("pseudowetenschap is niet verifieerbaar").

Een goed criterium moet bovendien aan twee voorwaarden voldoen:
- Het is *noodzakelijk:* alle wetenschap heeft dat kenmerk.
- Het is *voldoende:* alles met dat kenmerk is wetenschap.

Twee criteria lijken voor de hand te liggen, maar ze halen geen van beide voorwaarden.

*Juistheid* ("wetenschap is wat waar is") werkt niet:
- Ze is niet noodzakelijk, want later weerlegde theorieën waren ook wetenschap.
- Ze is niet voldoende, want "het wordt donker in Gent" is juist, maar geen wetenschap.

*Waarneembaarheid* ("wetenschap gaat over wat je kunt waarnemen") werkt ook niet:
- Ze is niet noodzakelijk, want wiskunde en zwaartekracht kun je niet rechtstreeks waarnemen.
- Ze is niet voldoende, want ook alledaagse uitspraken gaan over iets waarneembaars.

#wrap-figure(
  fig-diagram(
    node((0, 0), align(center)[*niet-wetenschappelijk* \ "Liegen is onwenselijk" \ \ #box(fill: schoolOrange.lighten(85%), stroke: 0.9pt + schoolOrange, inset: 6pt, radius: 4pt)[*pseudowetenschappelijk* \ "De aarde is plat"]], ..kl(schoolBlue), corner-radius: 6pt, inset: 8pt),
  ),
  width: 5.6cm,
  caption: [Pseudowetenschap is een deelverzameling van niet-wetenschap.],
  label: <fig:demarcatie>,
)[
  Let ten slotte op: pseudowetenschap is niet hetzelfde als niet-wetenschap (@fig:demarcatie):
  - *Wetenschappelijk:* "Water kookt bij 100 °C."
  - *Pseudowetenschappelijk:* "De aarde is plat."
  - *Niet-wetenschappelijk (geen pseudowetenschap):* "Liegen is doorgaans onwenselijk."

  Elke pseudowetenschappelijke uitspraak is dus niet-wetenschappelijk, maar niet omgekeerd.
]

== De Wiener Kreis <sec:wiener-kreis>

Volgens de Wiener Kreis is een uitspraak wetenschappelijk als ze *verifieerbaar* (controleerbaar) en *geverifieerd* (gecontroleerd) is.

- De groep wetenschappers en filosofen ontstond na de Eerste Wereldoorlog in Wenen.
- Bekende leden waren Schlick, Carnap en Neurath, beïnvloed door Russell en Wittgenstein.
- In de jaren 1930 vluchtten leden naar de VS en verspreidden daar hun ideeën.

De leden heten *logisch positivisten* en kozen voor het empirisme. Ze wilden een heldere, logische wetenschap op basis van feiten en observaties. Metafysische uitspraken over God, de ziel of absolute waarden moesten daarom weg.

=== Het verificatieprincipe <sec:verificatieprincipe>

*Verifiëren* betekent controleren of een claim klopt met de werkelijkheid waarover ze gaat. Je verifieert dus de claim zelf, niet de werkelijkheid.

#concept(title: "Verifieerbaarheid en verificatie")[
  - *Verifieerbaarheid* (_de jure_): controle is in theorie mogelijk.
  - *Verificatie* (_de facto_): je voert de controle effectief uit.
]

Of het in Alaska regent, is verifieerbaar, ook als niemand het nakijkt. Alles wat geverifieerd is, is dus verifieerbaar, maar niet omgekeerd. Voor wetenschap zijn beide voorwaarden noodzakelijk en samen voldoende. Toch is een niet-geverifieerde uitspraak niet meteen pseudowetenschap, omdat tijd of middelen kunnen ontbreken.

Toegepast op de soorten claims uit @sec:vraag-precies geeft dat dit overzicht:

#block(breakable: false, table(
  columns: (auto, 1fr),
  [*Claim*], [*Voorbeeld*],
  [Normatief], [Een wetenschappelijke uitspraak moet verifieerbaar en geverifieerd zijn.],
  [Descriptief], [Deze theorie is pseudowetenschappelijk, want niet verifieerbaar en dus niet geverifieerd.],
  [Positief], [Deze zin is wetenschappelijk, want verifieerbaar en geverifieerd.],
  [Negatief], [Deze hypothese is pseudowetenschappelijk, want niet verifieerbaar en niet geverifieerd.],
))

=== Kritiek: te inclusief en te streng <sec:kritiek-verificatie>

Het verificatiecriterium heeft twee grote problemen: het is tegelijk te ruim en te streng.

*Te inclusief:* "Vandaag regent het" is verifieerbaar en je kunt het ook effectief controleren. Stel dat het dan niet blijkt te regenen. De uitspraak is geverifieerd maar onwaar, en toch zou ze volgens het criterium wetenschap zijn. Dat botst met onze intuïtie.

*Te streng:* universele wetten gaan over alle gevallen, zoals "elke metalen staaf zet uit bij verwarming". Je kan miljoenen staven testen, maar je weet nooit zeker of je alle gevallen gecontroleerd hebt. Dat is een *epistemisch* probleem (over wat je kunt weten).

Je zou kunnen denken dat *inductie* dat oplost. Bij inductie besluit je uit een aantal losse gevallen tot een algemene regel: staaf 1, 2, 3 en 4 zetten uit, dus alle staven zetten uit. Dat werkt om twee redenen niet:
- *De conclusie volgt niet noodzakelijk.* De volgende staaf kan zich anders gedragen. Bij *deductie* kan dat niet, want daar is de conclusie zeker waar als de premissen waar zijn.
- *Je kunt inductie niet verdedigen met het verleden.* "Inductie werkte vroeger altijd, dus ze werkt altijd" is zelf een inductie. Je gebruikt dan wat je wil bewijzen als bewijs, en dat is een cirkelredenering (_petitio principii_).

Daardoor komt het verificatiecriterium zelf in de problemen, zoals dit argument toont:

#argument(
  (
    [Alleen wat je kunt verifiëren, is wetenschap.],
    [Wetenschap bestaat uit universele wetten.],
    [Universele wetten kun je niet effectief verifiëren.],
  ),
  [Volgens het verificatiecriterium is wetenschap onmogelijk.],
)

Die conclusie is onaanvaardbaar, want we weten dat er wetenschap bestaat. Dus moet (P1) fout zijn: verificatie is een te strenge eis.

=== Confirmatie of corroboratie <sec:confirmatie>

Sommige positivisten verzwakten het criterium daarom tot *confirmatie* (*corroboratie*): geen definitief bewijs meer, maar ondersteuning. Elke witte zwaan maakt "alle zwanen zijn wit" aannemelijker.

Daardoor wordt het criterium opnieuw *te inclusief*. Vage claims raken bijna altijd bevestigd, zoals de horoscoop "Je zult deze week een ervaring van groei meemaken". Zo krijgt pseudowetenschap opnieuw toegang.

== Karl Popper <sec:popper>

Volgens Popper is een uitspraak wetenschappelijk als ze *falsifieerbaar* (weerlegbaar) is.

- Popper (Wenen, 1902) vluchtte voor het nazisme.
- In _The Open Society_ pleit hij voor een open, kritische samenleving, net zoals wetenschap.
- Zijn criterium (_Logik der Forschung_, 1934) is normatief, niet descriptief.
- Hij wil er de wetenschap en haar universele wetten mee redden.

Anders dan de Wiener Kreis vindt Popper metafysische ideeën niet waardeloos. Als *metafysisch onderzoeksprogramma* kan een nog ontestbaar idee de wetenschap vooruithelpen. Het darwinisme noemde hij eerst een tautologie ("enkel overlevers overleven"). Later zei hij dat het moeilijk te testen is, maar niet ontestbaar.

=== Falsificationisme <sec:falsificationisme>

Je kan een uitspraak op twee manieren toetsen:
- *Verifiëren:* aantonen dat ze waar is.
- *Falsifiëren:* aantonen dat ze onwaar is (bv. "alle wetenschappers zijn mannen" met één vrouw).

Een bewering is wetenschappelijk als je in theorie een observatie kan bedenken die haar tegenspreekt. Popper ziet falsifieerbaarheid als noodzakelijk en voldoende, al toont latere kritiek dat ze niet voldoende is. Hij onderscheidt twee begrippen:
- *Falsifieerbaar* (_de jure_): in theorie weerlegbaar, ook zonder controle (bv. "Het regent").
- *Gefalsifieerd* (_de facto_): effectief weerlegd.

Duizend witte zwanen bewijzen nooit dat alle zwanen wit zijn, maar één zwarte zwaan weerlegt het meteen. Wetenschap is dus geen verzameling zekerheden, maar een systeem van gissingen dat tests doorstaat.

Logisch werkt weerlegging via de *modus tollens*. Noem de theorie $T$ en de observatie die ze voorspelt $O$. Zie je die observatie niet, dan is de theorie fout. De andere geldige vorm is de *modus ponens*: als $T$ juist is, dan doet $O$ zich voor, en $T$ is juist, dus doet $O$ zich voor. Omgekeerd mag je uit $O$ niet besluiten dat $T$ juist is, want een andere theorie kan $O$ ook verklaren.

#argument(
  ([Als de theorie $T$ juist is, dan doet zich $O$ voor.], [We observeren niet-$O$.]),
  [De theorie $T$ is onjuist.],
)

*Voorbeeld van wetenschap (Einstein):* de relativiteitstheorie voorspelde hoeveel de zon sterrenlicht afbuigt. Een andere hoek had haar weerlegd, en net dat risico maakt ze wetenschappelijk. Eddington bevestigde de voorspelling in 1919 en weerlegde daarmee Newton.

*Voorbeeld van pseudowetenschap (Freud):* bij het Oedipuscomplex wil een jongen zijn vader doden. Ontbreekt die vijandigheid, dan noemt de analyticus dat *onderdrukking* of *reactieformatie*. De tegenobservatie wordt zo zelf bewijs voor de theorie. Geen klinische waarneming kan haar weerleggen, en dat heet *immunisatie*.

*Voorbeeld (Russells theepot):* een bekend gedachte-experiment is de theepot van de filosoof Bertrand Russell. Stel dat iemand beweert dat er een kleine theepot rond de zon draait, tussen de aarde en Mars. Dat is hoogstwaarschijnlijk niet waar, maar niemand kan het weerleggen, omdat de theepot te klein is om met de huidige telescopen te zien. Dat je iets niet kan weerleggen, maakt het dus nog niet waar. De bewijslast ligt bij wie de bewering doet, niet bij wie eraan twijfelt.

=== Wetenschappelijke vooruitgang <sec:popper-vooruitgang>

Bij Popper groeit wetenschap stapsgewijs (*gradualisme*), doordat onderzoekers actief naar weerlegging zoeken. Na een weerlegging formuleren ze een nieuwe, betere theorie. Die verklaart oude én nieuwe feiten en behoudt de oude theorie als speciaal geval.

*Voorbeeld:* "Water kookt altijd bij 100 °C" klopt in je keuken op zeeniveau. Op een berg kookt water al bij 90 °C, dus de oude regel is gefalsifieerd. De betere theorie koppelt het kookpunt aan de luchtdruk. Op zeeniveau blijft 100 °C gelden als speciaal geval.

Popper ziet die vooruitgang als een evolutionair proces (@fig:popper):
- Een probleem oefent selectiedruk uit.
- Concurrerende theorieën vormen de variatie.
- Strenge tests elimineren zwakke voorstellen via falsificatie.
- De overlevende theorie is *gecorroboreerd* (voorlopig aanvaard, niet bewezen waar).
- Ze blijft falsifieerbaar en leidt altijd tot een nieuw, dieper probleem.

Hier verschilt Popper van Darwin. Voor Darwin is vooruitgang in de natuur enkel lokaal: een soort is alleen beter aangepast dan haar voorgangers (*adaptedness*). Popper ziet wel echte vooruitgang in natuur en wetenschap, want elke betere theorie is een stap dichter bij de absolute waarheid.

#figure(
  fig-diagram(
    spacing: (9mm, 8mm),
    node-inset: 8pt,
    node-corner-radius: 4pt,
    node((0, 0), [probleem \ (selectiedruk)], ..kl(schoolRed)),
    edge("->"),
    node((1, 0), [theorieën \ (variatie)], ..kl(schoolPurple)),
    edge("->"),
    node((2, 0), [falsificatie \ (selectie)], ..kl(schoolOrange)),
    edge("->"),
    node((3, 0), [beste theorie \ (voorlopig)], ..kl(schoolTeal)),
    edge((3, 0), (0, 0), "->", [nieuw, dieper probleem], bend: 25deg),
  ),
  caption: [Poppers evolutionaire wetenschapsfilosofie.],
) <fig:popper>

Popper vergelijkt dit met democratie: net zoals verkiezingen slechte politici afzetten, selecteert wetenschap foute ideeën weg.

=== Kritiek op Popper <sec:popper-kritiek>

*Normatief te streng:* een mislukte test weerlegt een theorie niet automatisch, om drie redenen:
+ Het experiment loopt fout door wisselende condities of interfererende factoren.
+ De waarneming is fout door slechte apparatuur, een afgeleide waarnemer of onwillige proefpersonen.
+ Een *ad hoc-hypothese* past de theorie licht aan om de botsing op te vangen.

Zo'n *ad hoc-hypothese* mag alleen als ze zelf falsifieerbaar is:
- *Aanvaardbaar (Newton):* bij Jupiters afwijkende baan namen astronomen een extra hemellichaam aan, wat testbaar was.
- *Onwetenschappelijk (telekinese):* bij een mislukte proef krijgen kritische waarnemers de schuld, wat elke test onmogelijk maakt.

*Descriptief onjuist:* wetenschappers zijn geen "intellectuele masochisten" die meteen hun eigen theorie proberen te ontkrachten:
- Ze zoeken bevestiging voor eigen theorieën en weerlegging voor die van anderen (*(dis)confirmation bias*).
- Soms houden ze dogmatisch vast aan hun hypothese.

In _Unended Quest_ gaf Popper toe dat dogmatisme vruchtbaar kan zijn. Falsificatie werkt in de praktijk dus minder streng.

*Contra-intuïtief:* sommige uitspraken zijn falsifieerbaar en al weerlegd, dus volgens Popper zijn ze (slechte) wetenschap:
- astrologische uitspraken over sterrenbeeld en persoonlijkheid (weerlegd door onderzoek van natuurkundige Shawn Carlson);
- jonge-aardecreationisme (één creationist berekende dat de aarde in 4004 v.Chr. ontstond).

Een mogelijke redding is om falsifieerbaarheid als noodzakelijk te zien, maar niet als voldoende.

== Thomas Kuhn <sec:kuhn>

Volgens Kuhn verloopt wetenschap niet geleidelijk, maar sprongsgewijs via *paradigmaverschuivingen*.

- Kuhn (1922) was theoretisch fysicus en werd wetenschapshistoricus.
- Zijn hoofdwerk is _The Structure of Scientific Revolutions_ (1962).
- Bij Aristoteles' fysica besefte hij dat oude wetenschap *logisch klopte binnen haar eigen begrippen* ("Aristoteles-ervaring").

Popper vraagt hoe wetenschap moet werken (normatief). Kuhn beschrijft hoe wetenschap feitelijk werkte (descriptief).

=== Paradigma en normale wetenschap <sec:paradigma>

#concept(title: "Paradigma")[
  Het volledige gedeelde denkkader (regels, waarden, aannames, technieken) van een wetenschappelijke gemeenschap. Het bepaalt wat wetenschappers zien, wat een geldig probleem is en welke oplossing telt.
]

Binnen een paradigma doen wetenschappers *normale wetenschap*: puzzels oplossen. Dat werkt op drie manieren:
- Handboeken geven het paradigma door als dogma, dus het staat niet ter discussie.
- Het paradigma werkt als *filter*: je ziet vooral wat je verwacht. Een astronoom die een planeet verwacht, zal een komeet aan de hemel gemakkelijk voor een planeet houden.
- Een *anomalie* (afwijkende waarneming) wijten wetenschappers aan de onderzoeker of methode, of vangen ze *ad hoc* op.

Normale wetenschap is dus conservatief. Dat botst met Popper, die wil dat onderzoekers hun theorie blijvend proberen te weerleggen.

*Voorbeeld (Ptolemeus):* in het ptolemeïsche paradigma stond de aarde onbeweeglijk in het centrum. Planeten maakten soms een lusbeweging, wat botste met perfecte cirkelbanen. Astronomen voegden daarom *epicycli* toe (cirkels op cirkels), waardoor het model steeds ingewikkelder werd.

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    let R = 2.3
    let r = 0.75
    let aarde(x) = {
      circle((x, 0), radius: 0.22, fill: schoolBlue, stroke: none)
      content((x, -0.45), [aarde])
    }
    // links: het principe
    circle((0, 0), radius: R, stroke: 1pt + slate)
    let M = (R * calc.cos(35deg), R * calc.sin(35deg))
    let P = (M.at(0) + r * calc.cos(65deg), M.at(1) + r * calc.sin(65deg))
    circle(M, radius: r, stroke: 1pt + schoolOrange)
    line((0, 0), M, stroke: (paint: slate, dash: "dashed", thickness: 0.6pt))
    line(M, P, stroke: 0.8pt + schoolOrange)
    circle(M, radius: 0.07, fill: slate, stroke: none)
    circle(P, radius: 0.14, fill: schoolRed, stroke: none)
    aarde(0)
    content((P.at(0), P.at(1) + 0.35), text(fill: schoolRed)[planeet])
    content((M.at(0) + r + 0.15, M.at(1)), anchor: "west", text(fill: schoolOrange)[epicykel])
    content((-1.75, 2.15), anchor: "east", text(fill: slate)[deferent])
    content((0, -3.1), [*principe:* cirkel op cirkel])
    // rechts: de baan die je daardoor vanaf de aarde ziet
    let c = 8.6
    let punten = range(0, 721).map(i => {
      let t = i * 0.5deg
      (c + R * calc.cos(t) + r * calc.cos(7 * t), R * calc.sin(t) + r * calc.sin(7 * t))
    })
    line(..punten, stroke: 1pt + schoolRed)
    circle((c, 0), radius: R, stroke: (paint: slate, dash: "dashed", thickness: 0.5pt))
    aarde(c)
    content((c, -3.45), [*resultaat:* de planeet maakt lussen])
  }),
  caption: [Een epicykel: de planeet draait op een kleine cirkel, waarvan het middelpunt over een grote cirkel (deferent) rond de aarde loopt],
) <fig:epicykel>

=== Wetenschappelijke revoluties <sec:revoluties>

Een paradigma valt pas als de anomalieën zich opstapelen (@fig:kuhn):
+ Er ontstaat een *crisis*: het vertrouwen zakt weg en onderzoekers testen rivaliserende paradigma's (*buitengewoon wetenschappelijk onderzoek*).
+ De gemeenschap aanvaardt een nieuw kader, vaak via een *Gestaltswitch* (een plotse omslag in hoe je dezelfde gegevens ziet).
+ Een nieuwe fase van normale wetenschap begint.

Dat lijkt op de _punctuated equilibrium_ van bioloog Gould: lange stilstand afgewisseld met plotse schokken, tegenover Poppers *gradualisme*.

#figure(
  fig-diagram(
    spacing: (9mm, 8mm),
    node-inset: 8pt,
    node-corner-radius: 4pt,
    node((0, 0), [normale \ wetenschap], ..kl(schoolBlue)),
    edge("->"),
    node((1, 0), [anomalieën], ..kl(schoolOrange)),
    edge("->"),
    node((2, 0), [crisis], ..kl(schoolRed)),
    edge("->"),
    node((3, 0), [concurrentie], ..kl(schoolPurple)),
    edge("->"),
    node((4, 0), [paradigma- \ verschuiving], ..kl(schoolTeal)),
    edge((4, 0), (0, 0), "->", [nieuw paradigma], bend: 25deg),
  ),
  caption: [Kuhns cyclus van wetenschappelijke revoluties.],
) <fig:kuhn>

*Historisch voorbeeld (heliocentrisme):* de berekeningen voor Mars en Mercurius werden steeds ingewikkelder. In die crisis zette Copernicus de zon in het centrum, en daarmee kon je de waarnemingen veel eenvoudiger verklaren. In de 16e en 17e eeuw volgden Galileo, Kepler en steeds meer andere wetenschappers.

*Moderne voorbeelden:* AI en de kosmologie. In de kosmologie passen steeds meer waarnemingen niet bij de oude pijlers (Lambda-CDM, Hubble-constante, dark matter, dark energy), dus is er een nieuwe theorie nodig. Kurzgesagt maakte hierover een video: #link("https://www.youtube.com/watch?v=zozEm4f_dlw")[_kosmologie in crisis_].

=== Incommensurabiliteit en vooruitgang <sec:incommensurabiliteit>

Paradigma's zijn *incommensurabel* ("geen gemene maat"): je kunt ze niet objectief vergelijken, omdat ze geen gedeelde standaarden, definities of methoden hebben. Zelfs hetzelfde woord betekent iets anders. Bij Einstein kan massa omzetten in energie, bij Newton niet. Wetenschappers uit twee paradigma's praten dus langs elkaar heen, want ze zien letterlijk een andere wereld.

Daarom kies je een nieuw paradigma niet alleen op basis van argumenten. Bij Popper zorgen feiten voor de verandering, bij Kuhn de mening van de groep:
- Wetenschappers overtuigen elkaar ook met retoriek, propaganda en een sterk boegbeeld (ze "bekeren" collega's).
- Het paradigma dat wint, belooft meer problemen op te lossen (_the proof of the pudding is in the eating_).

Achteraf schrijven handboeken de geschiedenis vanuit de winnaar (*whiggish* geschiedschrijving), waardoor het lijkt alsof het zo moest uitdraaien.

*Vooruitgang bij Kuhn* hangt af van waar je kijkt:
- *Binnen normale wetenschap:* kennis stapelt zich op, dus latere ptolemeïsche astronomen wisten meer dan de eerste.
- *Over een revolutie heen:* geen opstapeling maar een breuk. Het nieuwe paradigma stelt andere vragen en komt niet dichter bij de absolute waarheid.

*Geen extreem relativisme:* toch vindt Kuhn niet dat elke theorie even goed is. Paradigma's verschillen in regels en definities, maar in elke crisis wegen wetenschappers theorieën af met dezelfde algemene maatstaven, vooral deze twee:
- *Eenvoud:* de theorie verklaart de waarnemingen zonder onnodig ingewikkeld te zijn.
- *Vruchtbaarheid:* de theorie levert veel op, zoals nieuwe voorspellingen en technologie (hersenscanners, straalmotoren).

Die maatstaven liggen dus vast, maar hoe zwaar elke maatstaf doorweegt, verschilt per tijdperk en per onderzoeker. Vroeger moest een theorie bijvoorbeeld vooral consistent zijn. Vandaag gebruiken fysici de relativiteitstheorie en de kwantumtheorie naast elkaar, hoewel die elkaar tegenspreken, omdat ze allebei zoveel opleveren.

=== Kuhn en het demarcatieprobleem <sec:kuhn-demarcatie>

Kuhn geeft geen universeel demarcatiecriterium, omdat wat wetenschap is afhangt van het paradigma:
- *Wetenschap* is *problem solving*: puzzels oplossen volgens de gedeelde regels van het paradigma.
- *Pseudowetenschap* lost geen problemen op, zoekt alleen bevestiging en zwijgt over haar eigen problemen.
- Wie de regels van het gevestigde paradigma systematisch negeert, valt ook buiten de wetenschap.

Wat als wetenschap telt, is dus een afspraak binnen de wetenschappelijke gemeenschap, op een bepaalde plaats en tijd (de *sociologische wending*).

=== Science wars <sec:science-wars>

#block(breakable: false)[
  #table(
    columns: (auto, 1fr, 1fr),
    [], [*Popper*], [*Kuhn*],
    [Waarheid], [objectieve werkelijkheid die we benaderen], [relatief aan het paradigma (relativisme)],
    [Verandering], [falsificatie, rationeel en universeel], [revolutie, ook sociaal],
    [Vooruitgang], [gradueel (*gradualisme*)], [cumulatief binnen een paradigma, niet over een revolutie heen (vergelijkbaar met Goulds _punctuated equilibrium_)],
  )
]

De *science wars* draaien om de vraag of we feiten ontdekken of construeren. Bepalen feiten de uitkomst van een discussie, of bepaalt de uitkomst wat als feit geldt?
- *Neoconservatief:* feiten sturen de wetenschap.
- *Postmodern:* feiten zijn cultuur- of paradigma-afhankelijk (Kuhn staat aan deze kant).

*Probleem met Kuhn:* hij overschat sociale druk en onderschat de kracht van empirische feiten. Michelson en Morley (1887) vonden herhaaldelijk geen ether (het veronderstelde medium voor licht), wat leidde tot Einsteins relativiteitstheorie. Die feiten dwongen fysici het etherparadigma te verlaten, ongeacht sociale voorkeuren.

*Voordeel van Kuhn:* zijn model geeft een realistisch beeld van hoe wetenschap echt werkt. Het neemt sociale processen mee, zoals congressen, workshops, gezamenlijk publiceren en onderwijs. Via die kanalen dragen wetenschappers een paradigma over.

== Slot <sec:wetenschap-slot>

#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  [*Positie*], [*Criterium*], [*Belangrijkste probleem*],
  [Logisch positivisme], [verifieerbaar en geverifieerd], [te inclusief en te streng],
  [Popper], [falsifieerbaar], [te streng, descriptief onjuist, contra-intuïtief],
  [Kuhn], [problem solving, afhankelijk van het paradigma], [onderschat de dwingende kracht van feiten],
))

Het demarcatieprobleem is niet definitief beantwoord.

== Literatuur: _Denken over leven_, "Wat is wetenschap?" <sec:denken-over-leven>

Het verplichte boekhoofdstuk volgt dezelfde lijn als de les. Het voegt vooral toe waarom het onderscheid ertoe doet en geeft extra voorbeelden.

=== Maatschappelijk belang en mislukte criteria <sec:boek-inleiding>

Het demarcatieprobleem is niet enkel theoretisch. Volgens filosoof Hansson speelt het in drie domeinen van de samenleving:
- *Gezondheidszorg:* we willen enkel behandelingen terugbetalen waarvan bewezen is dat ze werken, bijvoorbeeld met dubbelblind gerandomiseerd onderzoek. Daarom is er discussie over homeopathie en psychoanalyse.
- *Milieuzorg:* wie overstromingen of bosbranden wil voorkomen, moet op wetenschap steunen en niet op wichelarij of tarotkaarten.
- *Onderwijs:* in de VS willen creationisten dat hun leer in de biologieles naast de evolutietheorie staat.

Vroeger was de grens minder duidelijk. Copernicus deed bijvoorbeeld nog onderzoek naar medische astrologie. Een scherpe definitie blijft ook vandaag moeilijk, omdat wetenschappen veranderen en onderling sterk verschillen.

#block(sticky: true)[Om wetenschap van pseudowetenschap te scheiden, liggen drie criteria voor de hand. Het boek toont met een voorbeeld waarom ze alle drie tekortschieten.]

*Criterium 1: "pseudowetenschap is wat onjuist is".* Jonge-aardecreationisme lijkt dit te bevestigen: dateringen tonen dat de aarde minstens 4,5 miljard jaar oud is en het leven 2,5 miljard jaar, dus de theorie is onjuist. Toch werkt het criterium niet, omdat ook echte wetenschap fout kan blijken. Omgekeerd is niet elke juiste uitspraak wetenschap, zoals "moorden is verwerpelijk".

*Criterium 2: "wetenschap is wat op observatie steunt".* Volgens David Hume kun je een oorzakelijk verband zelf niet waarnemen. Je ziet alleen dat $B$ telkens na $A$ komt, niet dat $A$ de oorzaak van $B$ is. Wetenschap spreekt wel over oorzaken, dus zou dit criterium ook echte wetenschap uitsluiten.

*Criterium 3: "wetenschap is wat verifieerbaar is".* Sommigen geloven in kwaadaardige aardstralen (radiësthesie). Niemand kan die meten, dus dit criterium sluit ze terecht uit. Pas je het streng toe, dan vallen echter ook de universele wetten weg (zie @sec:kritiek-verificatie).

=== Intelligent Design vs. Daniel Dennett <sec:boek-id-dennett>

*Intelligent Design* (ID), verdedigd door onder anderen biochemicus Michael Behe, aanvaardt veel van het darwinisme, maar vindt dat het niet alles verklaart. Volgens ID bezitten sommige structuren *onreduceerbare complexiteit*.

*Voorbeeld:* het zweepstaartje (_flagellum_) van _E. coli_ telt ongeveer 30 eiwitcomponenten die allemaal nodig zijn. Een voorloper met 17 of 29 onderdelen zou niet werken en geen selectievoordeel bieden. Stapsgewijze evolutie lijkt dus onmogelijk, waardoor ID besluit dat een Intelligente Ontwerper dit vooruitziend ontwierp.

Filosoof Daniel Dennett ziet twee grote tekorten bij ID:
- Het levert geen testbare alternatieve hypothese, geen experiment en geen onderzoeksprogramma.
- Het zegt niet wie of wat de ontwerper is.

Met testbare details zouden jonge wetenschappers er volgens Dennett enthousiast aan werken. Volgens Kuhns criterium van *problem solving* is ID dus geen wetenschap. Let op: dit is een ander ID dan het intelligent design-argument uit @sec:intelligent-design-argument, dat over een vaste hiërarchie en ethiek gaat.
