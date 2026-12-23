#import "../../../school-template.typ": *

= EN 13849: veilige sturingen <ch:en13849>

== Link met EN 12100 <sec:link-12100>

Een maatregel uit de risk reduction van EN 12100 hangt soms af van het control system (@fig:en12100-flowchart). Dan pas je EN 13849 toe om die sturing veilig genoeg te maken. Dat is stap 2 van de risk reduction: meestal 2a (collective protection), soms 2b (bv. een hold-to-run-knop, die enkel de bediener zelf beschermt).

De reliability van de sturing moet in verhouding staan tot haar bijdrage aan de veiligheid. Hangt een mensenleven van de sturing af, dan moet ze dus veel betrouwbaarder zijn.

== Kernbegrippen <sec:begrippen>

#figure(
  image("assets/SRP-CS-keten.png", width: 9cm),
  caption: [SRP/CS voor één safety function, opgedeeld in input, logic en output.],
  label: <fig:srp-cs-keten>,
)

- *Safety function* (SF): functie waarvan het falen het risico meteen kan verhogen, bv. een emergency stop.
- *Safety-related part of a control system* (SRP/CS): het deel van de sturing dat één volledige SF uitvoert, van input over logic tot output (@fig:srp-cs-keten).
- *Performance level* (PL): betrouwbaarheidsniveau van een SRP/CS, in vijf klassen van a (laag) tot e (hoog).
- *Required performance level* ($"PL"_"r"$): de PL die een SF minstens moet halen, bepaald met een risk graph (@sec:plr).
- *Safety integrity level* (SIL): vergelijkbaar niveau uit EN 62061.
- *Hourly average frequency of a dangerous failure* ($"PFH"_"D"$): kans op een gevaarlijke fout per uur. Via deze waarde kun je PL en SIL vergelijken.
- *Mission time* ($t_"m"$): voorziene gebruiksduur van de SRP/CS, meestal 20 jaar of $T_"10D"$ (@sec:data) als die korter is.

Een *failure* is de gebeurtenis dat een component stopt met werken, een *fault* is de toestand daarna. Bij een *dangerous failure* werkt de SF niet meer wanneer je ze nodig hebt.

Er zijn twee soorten failures:

#table(
  columns: (auto, 1fr, 1fr),
  align: left,
  table.header([*Type*], [*Oorzaak*], [*Voorbeeld*]),
  [*Systematic failure*], [Fout in ontwerp, specificatie of code, die in dezelfde omstandigheden telkens terugkomt], [Programmeerfout of verkeerde specificatie],
  [*Random failure*], [Toevallige uitval op een onvoorspelbaar moment], [Defecte elektronische component],
)

== De 5 stappen van EN 13849 <sec:procedure-13849>

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
    Je doorloopt de stappen in @fig:en13849-procedure voor elke safety function apart. Een functional safety plan legt voor het hele project vast wie wat doet en hoe je test, valideert en wijzigingen aanpakt.

    + *Safety requirements specification* (SRS): beschrijf de SF exact en bepaal haar $"PL"_"r"$. Schrijf dus "de beweging stopt vóór iemand erbij kan", en niet "de contactor valt af".
    + *Design*: kies een architectuur en componenten voor de SRP/CS.
    + *Evaluation*: bereken de behaalde PL uit de categorie, $"MTTF"_"D"$ (@sec:mttfd), DC en CCF (@sec:dc-ccf).
    + *Verification*: controleer in de ontwerpfase of $"PL" >= "PL"_"r"$. Zo niet, terug naar stap 2.
    + *Validation*: test tijdens de bouw of installatie of de echte machine doet wat ze moet doen.

    Denk aan een fietsslot. Verification controleert op papier of er genoeg combinaties zijn en de kabel dik genoeg is. Validation kijkt of je het slot in de praktijk niet gewoon kunt omzeilen.
  ],
  figure(
    image("assets/EN13849-procedure.png", width: 6.6cm),
    caption: [Stroomschema van de vijf stappen in EN ISO 13849-1.],
    label: <fig:en13849-procedure>,
  ),
)

== PLr bepalen met de risk graph <sec:plr>

#figure(
  image("assets/Risk-graph-13849.png", width: 7.4cm),
  caption: [EN 13849 risk graph voor de bepaling van $"PL"_"r"$ per SF.],
  label: <fig:risk-graph-13849>,
)

Je doorloopt de risk graph (@fig:risk-graph-13849) apart voor elke SF aan de hand van drie factoren:

- *Severity* ($S$): S1 is licht en omkeerbaar letsel. S2 is ernstig, onomkeerbaar of dodelijk letsel.
- *Frequency* ($F$): F1 is laag (minder dan 1 keer per 15 min en minder dan 5 % van de tijd). F2 is hoog.
- *Possibility of avoidance* ($P$): bij P1 kun je het gevaar soms nog ontwijken, bij P2 bijna nooit.

Voorbeeld: S2, F1 en P2 geven $"PL"_"r" = "d"$. Is de kans op het gevaar erg laag, dan mag $"PL"_"r"$ één niveau lager, maar dat moet je verantwoorden.

== Design guide <sec:design-guide>

#figure(
  image("assets/Design-guide.png", width: 9.5cm),
  caption: [Design guide met het haalbare PL-bereik (en $"PFH"_"D"$) per categorie.],
  label: <fig:design-guide>,
)

Met de design guide (@fig:design-guide, de "step 4 graph") kies je een architectuur (categorie, zie @sec:categorieen) die de $"PL"_"r"$ kan halen. Heb je bijvoorbeeld PL d nodig, dan vallen categorie B en 1 meteen af. Voor PL e heb je categorie 4 nodig, of categorie 3 met DC medium en $"MTTF"_"D"$ high.

#examenbox[
  Lees de behaalde PL *niet* af uit deze grafiek. Ze dient enkel om een architectuur te kiezen. De behaalde PL bereken je via $"PFH"_"D"$ met software zoals SISTEMA.
]

Elk subsystem in de keten voegt een faalkans toe. Meer dan drie subsystems met PL e geven samen daardoor nog maar PL d.

== Diagnostic coverage en CCF <sec:dc-ccf>

*Diagnostic coverage* (DC) is het deel van de gevaarlijke fouten dat het systeem zelf detecteert:

#frm("Diagnostic coverage", $ "DC" = (sum lambda_"DD") / (sum lambda_"D") $, [
  met: $lambda_"DD"$ = failure rate van de gedetecteerde gevaarlijke fouten, $lambda_"D"$ = failure rate van alle gevaarlijke fouten.
])

DC is none onder 60 %, low vanaf 60 %, medium vanaf 90 % en high vanaf 99 %.

Bij een *common cause failure* (CCF) vallen meerdere kanalen samen uit door één oorzaak. Gebruik je in beide kanalen dezelfde sensor, dan kan één spanningsdip ze allebei uitschakelen en heb je niets aan je redundancy. De oplossing is *diversity*: een ander werkingsprincipe of merk per kanaal. Maatregelen tegen CCF zijn verplicht vanaf categorie 2 en moeten minstens 65 punten halen. Die punten tel je op uit een tabel in de norm.

== Bathtub curve en MTTFD <sec:mttfd>

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
    De *failure rate* verandert tijdens de levensduur. De blauwe curve in @fig:MTTF is de som van alle curves:
    - *Early infant mortality:* productiefouten, daalt snel.
    - *Constant failure rate:* toevallige (random) fouten.
    - *Wear out:* slijtage op het einde van de levensduur.

    Omdat elk systeem uiteindelijk faalt, stel je een *mission time* in. Daarna moeten alle safety elementen vervangen worden.
  ],
  figure(
    image("assets/MTTF.png", width: 7cm),
    caption: [Bathtub curve.],
    label: <fig:MTTF>,
  ),
)

$"MTTF"_"D"$ (*Mean Time To Dangerous Failure*) is de gemiddelde operating time in jaren zonder gevaarlijke fout. Deze waarde is opgegeven door de fabrikant of je berekent ze zelf. De norm kent drie klassen: low (3 tot 10 jaar), medium (10 tot 30 jaar) en high (30 tot 100 jaar).

#figure(
  image("assets/MTTF_D-curve.png", width: 10cm),
  caption: [Percentage gevaarlijke fouten in functie van de tijd.],
  label: <fig:MTTF_D-curve>,
)

*De grafiek lezen:* volg in @fig:MTTF_D-curve de grens tussen medium en high, dus $"MTTF"_"D" = 30$ jaar. Na 3 jaar is ongeveer 10 % gevaarlijk gefaald en na 30 jaar 63 %. Na de $"MTTF"_"D"$ werkt dus nog maar 37 %, en niet de helft.

== Data determination: B10D en T10D <sec:data>

Hoe je faaldata bepaalt, hangt af van het type component:

#table(
  columns: (auto, 1fr, 1fr),
  align: left,
  table.header([*Type*], [*Foutmechanisme*], [*Methode / data*]),
  [*Mechanistic*], [Slijtage door het aantal cycli. De lichtschakelaar aan de voordeur slijt sneller dan die op zolder.], [$B_"10D"$-test],
  [*Electronic*], [Random. Het aantal cycli heeft weinig belang, de omgeving wel (bv. koeling van een PC).], [PFH volgens IEC 61508],
  [*Software*], [Systematic: software slijt niet, maar de fout zit er van in het begin in.], [Valideren (@sec:software)],
)

$B_"10D"$ is het aantal schakelcycli waarna 10 % van de componenten gevaarlijk gefaald is. De fabrikant bepaalt dit met een test op minstens 10 stuks. Falen ze allemaal op een veilige manier, dan neem je $B_"10D" = 2 dot B_"10"$.

#figure(
  image("assets/Tabel-B10D.png", width: 7cm),
  caption: [Standaardwaarden als de fabrikant geen $B_"10D"$ geeft.],
  label: <fig:Tabel-B10D>,
)

Geeft de fabrikant geen $B_"10D"$, dan neem je een waarde uit de standaardtabel (@fig:Tabel-B10D), afhankelijk van het type component.

Met het aantal cycli per jaar ($N_"op"$) reken je $B_"10D"$ om naar jaren. $T_"10D"$ is de tijd waarna 10 % gevaarlijk gefaald is:

#frm("MTTFD uit B10D", $
  N_"op" = (D_"op" dot H_"op" dot 3600) / T_"cycle" \
  T_"10D" = B_"10D" / N_"op" \
  "MTTF"_"D" = 10 dot T_"10D"
$, [
  met: $D_"op"$ = werkdagen per jaar, $H_"op"$ = werkuren per dag, $T_"cycle"$ = cyclustijd in seconden.
])

*Waarom maal 10?* De curve in @fig:MTTF_D-curve is exponentieel en niet lineair. Als 10 % gefaald is na 3 jaar, dan is 63 % gefaald na ongeveer 30 jaar, en dat is per definitie de $"MTTF"_"D"$.

$T_"10D"$ begrenst ook de mission time: je vervangt de component ten laatste na $T_"10D"$.

#examenbox[
  De formules en de grafiek kunnen op het examen gegeven zijn. Jij moet ze uitleggen.
]

#oefening(title: "Rekenvoorbeeld MTTFD (gekozen waarden)")[
  Een contactor heeft bij nominale belasting $B_"10D" = "2 000 000"$ cycli. De machine draait 220 dagen per jaar, 16 uur per dag, met één schakelcyclus elke 60 s. Bereken $N_"op"$, $T_"10D"$ en $"MTTF"_"D"$.
]
#oplossing[
  $ N_"op" = (D_"op" dot H_"op" dot 3600) / T_"cycle" = (220 dot 16 dot 3600) / 60 = "211 200 cycli/jaar" $
  $ T_"10D" = B_"10D" / N_"op" = "2 000 000" / "211 200" approx "9,5 jaar" $
  $ "MTTF"_"D" = 10 dot T_"10D" approx "95 jaar" $
  Dat is klasse high. Omdat $T_"10D"$ kleiner is dan 20 jaar, moet je de contactor al na 9,5 jaar vervangen.
]

== Software en programmeertalen <sec:software>

Softwarefouten zijn altijd systematic. Een betere component kopen helpt dus niet: je moet de software valideren. Je hebt twee soorten:

- *SRESW* (Safety Related Embedded Software): software meegeleverd met het systeem, zoals de firmware of het besturingssysteem van een safety PLC. De fabrikant valideert ze.
- *SRASW* (Safety Related Application Software): software die je zelf schrijft en zelf moet valideren.

De soort programmeertaal bepaalt of je alles kunt valideren:

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  align: left,
  table.header([*Taaltype*], [*Wat doe je*], [*Voorbeelden*], [*Validatie*]),
  [*Fixed program*], [Enkel parameters aanpassen], [PID-regelaar, drive], [Fabrikant valideert alles],
  [*Limited variability* (LVL)], [Geteste functieblokken combineren], [Ladder (LAD), function blocks (FBD), SFC], [Fabrikant valideert de blokken, jij je combinatie. Aanbevolen voor safety],
  [*Full variability* (FVL)], [Alles vrij programmeren], [C++, Python], [Bijna onmogelijk als je maar één machine bouwt (one-off). Niet verboden, maar dan geldt het strengere IEC 61508],
)

#examenbox[
  Het kernwoord is *validation*. In een full variability language kun je nooit alle combinaties testen, dus blijven er bugs over. Bij limited variability zijn de blokken al gevalideerd en controleer je enkel hoe jij ze verbindt.
]
