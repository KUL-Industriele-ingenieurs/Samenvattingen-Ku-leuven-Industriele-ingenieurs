#import "../../../school-template.typ": *

= EN 13849: veilige sturingen <ch:en13849>

Met EN 12100 koos je maatregelen om een risk te verlagen. Sommige daarvan werken alleen als de sturing werkt, zoals een deur die de spil moet stoppen. EN ISO 13849-1 beantwoordt twee vragen over zo'n sturing: hoe betrouwbaar moet ze zijn, en hoe toon je aan dat ze dat is?

== Link met EN 12100 <sec:link-12100>

Een gevaar afschermen kan op twee manieren. Je steekt het in een kast die nooit meer opengaat, of je maakt een deur met een veilige sturing. Een vaste kast hangt niet af van de sturing, dus daarvoor blijf je in EN 12100. Een *movable guard*, zoals de deur voor onze spil, is maar veilig als de sturing de spil echt stopt. Dan pas je EN 13849 toe (het rode kader in @fig:en12100-flowchart).

EN 13849 hoort dus bij prioriteit 2 van de risk reduction. Meestal is dat 2a (collective protection), soms 2b, zoals bij een hold-to-run-knop die enkel de bediener beschermt. Na EN 13849 keer je terug naar EN 12100, met de vraag of je maatregel nieuwe risks veroorzaakt.

Het principe achter de standard is dat de betrouwbaarheid van de sturing in verhouding staat tot haar bijdrage aan de veiligheid. Hangt er een leven van af, dan moet ze veel betrouwbaarder zijn dan wanneer je hoogstens een schram oploopt. Als ingenieur moet je dat met berekeningen aantonen in de technical file.

== Kernbegrippen <sec:begrippen>

=== Safety function en SRP/CS

Een *safety function* (SF) is een functie van de machine die het risk meteen verhoogt als ze faalt. Bij ons is dat "de spil stopt zodra de deur opengaat". Een echte machine heeft meestal meerdere safety functions, en je behandelt ze elk apart.

Het deel van de sturing dat één volledige safety function uitvoert, heet de *safety-related part of a control system* (SRP/CS). Het loopt van de gebeurtenis die de functie start tot de veilige toestand, en bestaat meestal uit drie *subsystems* (@fig:srp-cs-keten). De *input* merkt dat de deur opengaat, de *logic* beslist en de *output* onderbreekt de motor.

#figure(
  image("assets/SRP-CS-keten.png", width: 14cm),
  caption: [Een SRP/CS bestaat uit input, logic en output.],
  label: <fig:srp-cs-keten>,
)

De input is bijvoorbeeld een deurschakelaar of een light curtain, en de output een contactor of een drive. Als logic gebruik je meestal een van de toestellen in @fig:safety-relay. Een *safety relay* volstaat voor één of enkele eenvoudige safety functions. Een *programmable safety relay* kan meer safety functions aan, zolang de voorwaarden niet te ingewikkeld worden. Een *safety PLC* (programmable logic controller) kies je als de functies ingewikkeld zijn of als je ze samen met het gewone programma wilt beheren.

#figure(
  image("assets/Safety-relay-en-PLC.png", width: 13.5cm),
  caption: [Safety relays (links) en een programmable safety relay (rechts).],
  label: <fig:safety-relay>,
)

Soms moet je een safety function even onderdrukken. *Muting* is het tijdelijk en automatisch uitschakelen van een SF (safety function) door de SRP/CS. Zo mag een pallet door een light curtain rijden, terwijl een mens de machine wel stopt.

=== Failure en fault

Een *failure* is de gebeurtenis waarop een component stopt met werken. Daarna bevindt de component zich in een toestand die *fault* heet. Een deurschakelaar die blijft steken is een failure, en vanaf dan heeft hij een fault. Bij een *dangerous failure* werkt de safety function niet meer of wordt de kans kleiner dat ze werkt. Valt enkel de productie stil, dan telt dat niet mee in EN 13849.

Er zijn twee soorten failures, met elk een andere oorzaak:

- *Systematic failure:* komt door een fout in ontwerp, specificatie, productie of code, en keert telkens terug onder dezelfde omstandigheden.
  - Een programmeerfout is het typische voorbeeld.
  - Het kan ook mechanisch. In het gevechtsvliegtuig Saab Gripen C wreef het opblaasbare pak van de piloot tegen de aangepaste hendel van de schietstoel, waardoor piloten ongewild uitgeschoten werden.
- *Random failure:* gebeurt toevallig, op een moment dat je niet kunt voorspellen, zoals een elektronische component die stukgaat.

Dat verschil bepaalt wat je eraan doet. Tegen random failures helpen betere of dubbele componenten. Een systematic failure zit ook in het tweede exemplaar, dus die vermijd je alleen met een strikt ontwerpproces.

=== Performance level (PL), PFHD en safety integrity level (SIL)

De betrouwbaarheid van een SRP/CS druk je uit met de *$"PFH"_"D"$* (average frequency of a dangerous failure per hour). Dat is hoe vaak ze gemiddeld per uur gevaarlijk faalt. Omdat zulke kleine getallen lastig vergelijken, deelt de standard ze in vijf klassen in. Zo'n klasse heet een *performance level* (PL) en gaat van a (laag) tot e (hoog). Bij PL d ligt de $"PFH"_"D"$ bijvoorbeeld tussen $10^(-7)$ en $10^(-6)$ per uur. De andere grenzen staan op de linkeras van @fig:design-guide.

De *required performance level* ($"PL"_"r"$) is de PL die een safety function minstens moet halen. De PL zelf is wat jouw ontwerp haalt. Het doel is dus altijd $"PL" >= "PL"_"r"$.

De standard EN 62061 doet hetzelfde met een *safety integrity level* (SIL). Ook een SIL steunt op dezelfde grenzen van de $"PFH"_"D"$, dus kun je een subsystem met een SIL gebruiken in een ontwerp volgens EN 13849. EN 61508 is de algemene standard over functional safety, die vooral fabrikanten van safety PLC's gebruiken.

== De vijf stappen van EN 13849 <sec:procedure-13849>

De stappen in @fig:en13849-procedure doorloop je voor elke safety function apart.

+ *Safety requirements specification (SRS):* beschrijf exact wat de SF (safety function) moet doen en bepaal haar $"PL"_"r"$ (required performance level, @sec:plr).
+ *Design:* kies een stop category (@sec:stop-categories), een architectuur en componenten. Je gebruikt subsystems die al gevalideerd zijn, een eigen ontwerp of allebei.
+ *Evaluation:* bereken de PL (performance level) van je ontwerp, meestal met software zoals SISTEMA.
+ *Verification:* controleer of $"PL" >= "PL"_"r"$. Is dat niet zo, dan ga je terug naar stap 2.
+ *Validation:* test op de gebouwde machine of de SF in elke operating mode doet wat ze moet doen.

Alle stappen documenteer je in de technical file. Boven die stappen staat het *functional safety plan*. Daarin leg je vast wie wat doet, wanneer, hoe je test en hoe je wijzigingen beheert. Het plan is je wapen tegen systematic failures. Wijzig je later iets aan de SRP/CS (safety-related part of a control system), dan keer je terug naar de juiste ontwerpfase.

#block(breakable: false, width: 100% + 0.7cm, grid(
  columns: (1fr, 7.2cm),
  gutter: 14pt,
  [
    === Stap 1: beschrijf wat er moet gebeuren, niet hoe

    De SRS (safety requirements specification) moet overeenkomen met wat je in EN 12100 aannam. Stel dat daar staat: "als de deur opengaat, stopt alle beweging meteen, en herstarten kan niet zolang ze open is." In de SRS schrijft iemand dan: "de contactor van de motor moet uitschakelen." Dat lijkt hetzelfde, maar het is al een oplossing, en een verkeerde. Zonder stroom draait de spil nog uit, en een tweede motor beweegt het gereedschap verder. Op die manier raakte een operator gewond. Ken dus de mogelijkheden van componenten en drives (@ch:drives) vóór je de SRS schrijft.

    === Vermijd dat operatoren de beveiliging omzeilen

    Je moet ook de motivatie wegnemen om een safety function te omzeilen (*defeat*). Een gemotoriseerde deur werd ooit zo traag afgesteld dat de productie van 60 naar 3 stuks per twee minuten zakte. De operatoren zaagden het hekwerk open. Dat is een ontwerpfout, want je kon het zien aankomen. Let daarom op deze punten:

    - *Manual reset:* laat de reset reageren op een signaalverandering (een stijgende of dalende flank), niet op een signaal dat hoog blijft. Anders plakken operatoren de knop vast. Zet de knop waar je de hele gevarenzone ziet.
    - *Mode selection:* een keuzeschakelaar die safety functions in- of uitschakelt, is zelf ook een safety function.
    - *Remote access:* beperk de bediening op afstand, omdat je niet ziet of er iemand in de gevarenzone staat.
  ],
  figure(
    image("assets/EN13849-procedure.png", width: 7.2cm),
    caption: [De stappen van EN ISO 13849-1.],
    label: <fig:en13849-procedure>,
  ),
))

=== Verification is niet validation

#block(breakable: false, width: 100% + 0.7cm, grid(
  columns: (1fr, 6.2cm),
  gutter: 14pt,
  [
    *Verification* gebeurt tijdens het ontwerp en vergelijkt je berekening met de eis. *Validation* gebeurt tijdens de bouw of installatie en zoekt fouten die je in het ontwerp niet voorzien had.

    Neem het fietsslot in @fig:fietsslot. Bij de verification ga je na of de kabel dik genoeg is en of het cijferslot genoeg combinaties heeft. Dat klopt allemaal. Bij de validation kijk je naar de echte situatie, en dan zie je dat je de fiets met slot en al over het paaltje tilt.
  ],
  figure(
    image("assets/Validation-fietsslot.png", width: 6.2cm),
    caption: [Een sterk slot dat je kunt omzeilen.],
    label: <fig:fietsslot>,
  ),
))

== PLr bepalen met de risk graph <sec:plr>

In stap 1 bepaal je $"PL"_"r"$ (required performance level) met de risk graph in @fig:risk-graph-13849. Ze lijkt op die van EN 12100, maar beantwoordt een andere vraag: niet hoe groot het risk van de machine is, maar hoe betrouwbaar deze ene safety function moet zijn. Je begint links en kiest bij elke splitsing.

#block(breakable: false, width: 100% + 0.7cm, grid(
  columns: (1fr, 9.4cm),
  gutter: 14pt,
  [
    - *Severity (S):* S1 is licht letsel dat geneest. S2 is ernstig, blijvend of dodelijk letsel.
    - *Frequency (F):* F1 is zelden en kort, dus minder dan één keer per 15 min en minder dan 5 % van de tijd. F2 is vaker of langer.
    - *Possibility of avoidance (P):* P1 kies je alleen als iemand het gevaar realistisch kan ontwijken of de schade sterk kan beperken. Anders is het P2.

    Is de kans dat het gevaar optreedt aantoonbaar laag, dan mag $"PL"_"r"$ één niveau zakken. Dat is de rechtse kolom in de figuur. Je moet die keuze verantwoorden en documenteren.
  ],
  figure(
    image("assets/Risk-graph-13849.png", width: 9.4cm),
    caption: [Risk graph voor $"PL"_"r"$ per safety function.],
    label: <fig:risk-graph-13849>,
  ),
))

#voorbeeld(title: "PLr voor de spil achter de deur (gekozen situatie)")[
  Een draaiende spil kan een vinger amputeren, dus S2. De operator opent de deur één keer per uur om een werkstuk te wisselen, en dat duurt kort, dus F1. Draait de spil nog als hij zijn hand binnensteekt, dan is hij te laat om te reageren, dus P2. Het pad S2, F1, P2 eindigt bij $"PL"_"r" = "d"$.
]

== Waarvan hangt de PL af? <sec:pijlers>

#block(breakable: false, width: 100% + 0.7cm, grid(
  columns: (1fr, 8.2cm),
  gutter: 14pt,
  [
    De PL (performance level) steunt op vijf pijlers (@fig:pl-pijlers). Is er één zwak, dan zakt het geheel.

    - *Category:* de structuur van de schakeling, bijvoorbeeld één of twee kanalen (@sec:categorieen).
    - *$"MTTF"_"D"$ (mean time to dangerous failure):* hoe lang de componenten meegaan zonder gevaarlijke failure (@sec:mttfd).
    - *DC (diagnostic coverage):* hoeveel gevaarlijke failures het systeem zelf ontdekt (@sec:dc-ccf).
    - *CCF (common cause failure):* hoe goed het systeem bestand is tegen één oorzaak die alles tegelijk uitschakelt (@sec:dc-ccf).
    - *Test:* het ontwerpproces, met testen, validation en software (@sec:procedure-13849, @sec:software).
  ],
  figure(
    image("assets/PL-pijlers.png", width: 8.2cm),
    caption: [De vijf pijlers van de PL.],
    label: <fig:pl-pijlers>,
  ),
))

=== Design guide <sec:design-guide>

In stap 2 moet je een architectuur kiezen vóór je iets kunt berekenen. De design guide (@fig:design-guide), in de leerdoelen de *step 4 graph*, toont welke PL je met een combinatie van category, DC (diagnostic coverage) en $"MTTF"_"D"$ (mean time to dangerous failure) ongeveer kunt halen. Kort gezegd hebben category B, 1 en 2 één kanaal, en category 3 en 4 twee. @ch:the-designated-architectures legt ze uit.

Onze spil vraagt PL d. Zoek die rij en kijk welke kolommen er een balk hebben. Category B en 1 vallen meteen af, terwijl category 2 en 3 het wel kunnen halen als $"MTTF"_"D"$ en DC hoog genoeg zijn. Voor PL e heb je category 4 nodig, of category 3 met DC medium en $"MTTF"_"D"$ high.

#figure(
  image("assets/Design-guide.png", width: 14cm),
  caption: [Design guide: haalbare PL en $"PFH"_"D"$ per category, DC en $"MTTF"_"D"$.],
  label: <fig:design-guide>,
)

#examenbox[
  Lees de behaalde PL *niet* af uit deze grafiek. Ze helpt je enkel om een architectuur te kiezen. De behaalde PL bereken je via de $"PFH"_"D"$ (average frequency of a dangerous failure per hour) met software zoals SISTEMA.
]

=== PL van een keten

#block(breakable: false, width: 100% + 0.7cm, grid(
  columns: (1fr, 7.5cm),
  gutter: 14pt,
  [
    Een SRP/CS is een keten van subsystems die elk kunnen falen. Hoe meer schakels, hoe groter de kans dat er één faalt. @fig:gecombineerde-pl geeft de PL van het geheel. Je zoekt eerst de laagste PL in de keten ($"PL"_"low"$) en telt daarna hoeveel subsystems die laagste PL hebben ($N_"low"$).

    Drie subsystems met PL e geven samen nog PL e. Voeg je een vierde toe, dan zakt het geheel naar PL d. Met input, logic en output zit je dus net goed.
  ],
  figure(
    image("assets/Gecombineerde-PL.png", width: 7.5cm),
    caption: [PL van subsystems in serie.],
    label: <fig:gecombineerde-pl>,
  ),
))

== Diagnostic coverage (DC) en common cause failure (CCF) <sec:dc-ccf>

Een schakeling die haar eigen fouten ontdekt, kan de machine stoppen vóór het misloopt. De *failure rate* $lambda$ is het aantal failures per tijdseenheid. De *diagnostic coverage* (DC) zegt welk deel van de gevaarlijke failures zo ontdekt wordt:

#frm("Diagnostic coverage", $ "DC" = (sum lambda_"DD") / (sum lambda_"D") $, [
  met: $lambda_"DD"$ = failure rate van de gedetecteerde gevaarlijke failures, $lambda_"D"$ = failure rate van alle gevaarlijke failures.
])

De standard maakt er vier klassen van: *none* (onder 60 %), *low* (60 tot 90 %), *medium* (90 tot 99 %) en *high* (vanaf 99 %).

Een tweede kanaal helpt alleen als de twee kanalen niet samen uitvallen. Bij een *common cause failure* (CCF) schakelt één oorzaak ze allebei uit. Zet je op de deur twee identieke optische sensoren, dan kan stof ze allebei verblinden. De oplossing is *diversity*: je kiest per kanaal een ander merk of werkingsprincipe, bijvoorbeeld een optische en een inductieve sensor. Die werken wel nog allebei op elektriciteit, dus een te lage spanning kan ze samen treffen. Een pneumatische sensor in één kanaal vermijdt ook dat. Vanaf category 2 zijn maatregelen tegen CCF verplicht. Category 2 heeft wel maar één kanaal voor de safety function, maar ook een testkanaal dat niet door dezelfde oorzaak mag uitvallen. Elke maatregel levert punten op volgens een tabel in de standard, en je moet er minstens 65 halen.

== Bathtub curve en MTTFD <sec:mttfd>

De failure rate verandert tijdens het leven van een component volgens de *bathtub curve* (@fig:MTTF).

#block(breakable: false, width: 100% + 0.7cm, grid(
  columns: (1fr, 8.6cm),
  gutter: 14pt,
  [
    De blauwe lijn is wat je waarneemt. Ze is de som van drie soorten failures:

    - *Early infant mortality:* productiefouten, zoals een contactveer met een onzuiverheid in het metaal. Die duiken snel op en verdwijnen daarna.
    - *Random failures:* toevallige uitval, met een constante failure rate.
    - *Wear out:* slijtage, die op het einde snel toeneemt.

    In de wear-outfase mag een SRP/CS (safety-related part of a control system) nooit komen. Daarom heeft ze een *mission time* $t_"m"$, meestal 20 jaar. Je vervangt de componenten vóór die tijd om is, ook als ze nog werken.
  ],
  figure(
    image("assets/MTTF.png", width: 8.6cm),
    caption: [Bathtub curve.],
    label: <fig:MTTF>,
  ),
))

De *$"MTTF"_"D"$* (mean time to dangerous failure) is de gemiddelde tijd in jaren tot een gevaarlijke failure. Er zijn drie klassen: *low* (3 tot 10 jaar), *medium* (10 tot 30 jaar) en *high* (30 tot 100 jaar). @fig:MTTF_D-curve toont wat zo'n waarde in de praktijk betekent.

Neem de grens tussen medium en high, dus $"MTTF"_"D" = 30$ jaar. Na 1 jaar is 3 % van de componenten gevaarlijk gefaald, na 3 jaar ongeveer 10 % en na 30 jaar 63 %. Na de $"MTTF"_"D"$ werkt dus nog maar 37 %, en niet de helft zoals je zou verwachten. Dat komt doordat het percentage bij een constante failure rate exponentieel verloopt:

$ 1 - e^(-t \/ "MTTF"_"D") quad arrow.r quad 1 - e^(-1) approx 63 % "bij" t = "MTTF"_"D" $

#figure(
  image("assets/MTTF_D-curve.png", width: 14cm),
  caption: [Percentage gevaarlijke failures in functie van de tijd.],
  label: <fig:MTTF_D-curve>,
)

== Van B10D naar MTTFD <sec:data>

Waar je de betrouwbaarheid van een component vindt, hangt af van hoe ze stukgaat. Er zijn drie types:

- *Mechanistic* (contactors, schakelaars, ventielen): slijt door gebruik. Een lichtschakelaar aan de voordeur gaat sneller stuk dan die op zolder. Zulke mechanismen zijn meestal uniek, dus er bestaan geen oudere gegevens over. De fabrikant test ze daarom en geeft een aantal schakelcycli op, de $B_"10D"$.
- *Electronic:* heeft geen bewegende delen, dus het aantal cycli telt nauwelijks mee. Failures zijn random, en hitte is de grote vijand. De fabrikant berekent de betrouwbaarheid uit de deelcomponenten volgens IEC 61508 en geeft meteen een $"PFH"_"D"$ (average frequency of a dangerous failure per hour) of $"MTTF"_"D"$ (mean time to dangerous failure).
- *Software:* slijt niet. Een fout zit er vanaf het begin in, dus ze is altijd systematic (@sec:software).

De *$B_"10D"$* is het aantal schakelcycli waarna 10 % van de geteste componenten gevaarlijk gefaald is. De fabrikant test er meestal minstens tien. Falen ze allemaal op een veilige manier, dan ken je enkel de $B_"10"$, het aantal cycli waarna 10 % veilig gefaald is. Je mag dan $B_"10D" = 2 dot B_"10"$ nemen. Geeft de fabrikant niets op, dan gebruik je de waarden in @fig:Tabel-B10D.

#figure(
  image("assets/Tabel-B10D.png", width: 10.5cm),
  caption: [Standaardwaarden als de fabrikant geen $B_"10D"$ geeft.],
  label: <fig:Tabel-B10D>,
)

Een contactor bij maximale belasting haalt veel minder cycli dan bij lage belasting, omdat zijn contacten sneller inbranden. Om van cycli naar jaren te gaan, moet je weten hoe vaak de component per jaar schakelt:

#frm("MTTFD uit B10D", $
  N_"op" = (D_"op" dot H_"op" dot 3600) / T_"cycle" quad quad
  T_"10D" = B_"10D" / N_"op" quad quad
  "MTTF"_"D" = 10 dot T_"10D"
$, [
  met: $N_"op"$ = schakelcycli per jaar, $D_"op"$ = werkdagen per jaar, $H_"op"$ = werkuren per dag, $T_"cycle"$ = tijd tussen twee schakelcycli [s], $T_"10D"$ = tijd waarna 10 % gevaarlijk gefaald is [jaar].
])

*Waarom maal 10?* Dat volgt uit @fig:MTTF_D-curve. Bij $"MTTF"_"D" = 30$ jaar is na 3 jaar 10 % gefaald. $T_"10D"$ is daar dus 3 jaar, tien keer kleiner dan de $"MTTF"_"D"$. Die verhouding geldt voor elke curve in de figuur.

Je moet de component vervangen vóór $T_"10D"$ bereikt is. Is $T_"10D"$ korter dan 20 jaar, dan wordt dat dus de mission time.

#oefening(title: "MTTFD van een contactor (gekozen waarden)")[
  Een contactor heeft bij nominale belasting $B_"10D" = "2 000 000"$ cycli. De machine draait 220 dagen per jaar, 16 uur per dag, met één schakelcyclus elke 60 s. Bereken $N_"op"$, $T_"10D"$ en $"MTTF"_"D"$.
]
#oplossing[
  $ N_"op" = (220 dot 16 dot 3600) / 60 = "211 200 cycli/jaar" $
  $ T_"10D" = "2 000 000" / "211 200" approx "9,5 jaar" quad quad "MTTF"_"D" = 10 dot T_"10D" approx "95 jaar" $
  Dat is klasse high. Toch moet je de contactor al vóór 9,5 jaar vervangen, omdat $T_"10D"$ kleiner is dan 20 jaar.
]

#examenbox[
  De formules en de grafiek kunnen op het examen gegeven zijn. Jij moet ze uitleggen.
]

== Software en programmeertalen <sec:software>

Omdat softwarefouten systematic zijn, helpt een duurdere controller niet. Je moet bewijzen dat het programma juist is, dus je moet het valideren. Voor *embedded software* (SRESW, safety-related embedded software), zoals de firmware van een safety PLC, doet de fabrikant dat. *Application software* (SRASW, safety-related application software) schrijf je zelf, dus die valideer je ook zelf.

Hoe moeilijk dat is, hangt af van hoeveel vrijheid de programmeertaal je geeft:

#block(breakable: false, table(
  columns: (auto, 1fr, 1fr, 1.4fr),
  align: left,
  table.header([*Taal*], [*Wat kun je doen?*], [*Voorbeeld*], [*Wie valideert?*]),
  [*Fixed program*], [Enkel parameters instellen], [PID-regelaar (proportional-integral-derivative), drive], [De fabrikant, voor alle instellingen],
  [*Limited variability* (LVL)], [Kant-en-klare blokken verbinden], [LAD (ladder diagram), FBD (function block diagram), SFC (sequential function chart)], [De fabrikant de blokken, jij de verbindingen en parameters],
  [*Full variability* (FVL)], [Alles vrij programmeren], [C++, Pascal], [Jij alles, volgens het strengere IEC 61508],
))

@fig:lvl-blokken toont een programma in een LVL (limited variability language). Is de machine in automode, dan moet de deur dicht zijn. In servicemode moet de technicus een enabling switch indrukken. Eén van beide volstaat (>=1), maar de noodstop moet altijd in orde zijn. De blokken zelf zijn al getest, dus je hoeft enkel die paar combinaties van ingangen na te gaan.

#figure(
  image("assets/LVL-blokken.png", width: 17cm),
  caption: [Safety-programma in FBD (function block diagram), een limited variability language.],
  label: <fig:lvl-blokken>,
)

Een programma in een full variability language is bijna niet te *valideren* voor een machine die je maar één keer bouwt, omdat je niet alle combinaties kunt testen. Fabrikanten gebruiken zo'n taal wel voor embedded software. Ze is niet verboden, maar voor een safety application kies je daarom bijna altijd een LVL (limited variability language), zoals IEC 61511 aanbeveelt.
