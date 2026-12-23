#import "../../../school-template.typ": *

= EN 12100: risk assessment en risk reduction <ch:en12100>

== De procedure <sec:en12100-procedure>

De Machinery Regulation (EU) 2023/1230 verplicht een risk assessment, maar zegt niet hoe je die uitvoert. EN 12100 is de harmonized type A standard die dat wel doet. Als je ze volgt, krijg je dus presumption of conformity.

#figure(
  image("assets/EN12100-flowchart.png", width: 12.5cm),
  caption: [Procedure van EN 12100. Het rode kader is de link met EN 13849.],
  label: <fig:en12100-flowchart>,
)

+ *Scope:* baken ruimte, gebruik, tijd en omgeving van de machine af.
+ *Risk sources:* zoek de gevaren bij alle handelingen in de hele levenscyclus.
+ *Estimate:* schat elk risico met een risk graph.
+ *Evaluate:* beslis of er actie nodig is.
+ *Adequately reduced?* Zo ja, dan ben je klaar.
+ *Reduce:* verlaag het risico volgens de prioriteitenlijst (@sec:risk-reduction).
+ *Hangt de maatregel af van het control system?* Zo ja, dan pas je EN 13849 toe (@ch:en13849).
+ *New risks?* Zo ja, terug naar stap 2. Zo nee, terug naar stap 5.

Stap 1 tot 3 heten samen *risk analysis*. Met de evaluatie erbij (stap 4 en 5) spreek je van *risk assessment*.

== Hazards identificeren <sec:hazards>

De ontwerper houdt minstens rekening met:

+ *Human interaction* tijdens de hele life cycle van de machine.
+ *All possible states* van de machine, dus ook storing, reinigen en onderhoud.
+ *Unintended behaviour* van de operator, of *reasonably foreseeable misuse*.

Een industriële machine in een niet-industriële context gebruiken is voorzienbaar misbruik. Een ander voorbeeld zijn dakwerkers die met een nail gun op collega's schoten. Daarom vuurt die nu enkel als de neus tegen een hard voorwerp drukt.

== Risk graph vs Fine and Kinney <sec:risk-estimation>

#figure(
  image("assets/Risk-graph-14121.png", width: 8.5cm),
  caption: [Risk graph uit ISO 14121 met risk index 1 tot 6.],
  label: <fig:risk-graph-14121>,
)

In een *risk graph* kies je per factor een niveau en lees je de categorie af. @fig:risk-graph-14121 dient voor het risico van een machine. De risk graph van EN 13849 werkt hetzelfde met severity (S), frequency (F) en avoidance (P), maar geeft de vereiste betrouwbaarheid van een safety function (@sec:plr).

Bij *Fine and Kinney* (F&K) vermenigvuldig je de factoren:

#frm("Fine and Kinney", $ "Risk" = S dot F dot P $, [
  met: $S$ = severity, $F$ = frequency, $P$ = possibility of avoiding hazard.
])

#table(
  columns: (auto, 1fr, 1fr),
  align: left,
  table.header([], [*Risk graph*], [*Fine and Kinney*]),
  [*Schatting*], [Weinig niveaus per factor (hoog/laag), dus objectief en snel], [Veel niveaus per factor, dus subjectief],
  [*Uitkomst*], [Enkele vaste categorieën, reproduceerbaar], [Heel veel waarden, die je daarna toch moet groeperen],
  [*Extreme risico's*], [Komen in de juiste categorie], [Factoren compenseren elkaar, dus komen ze soms in het midden],
  [*Kleine maatregel*], [Verlaagt de categorie vaak niet], [Verlaagt de waarde wel],
)

*Wanneer F&K?* Enkel om je baas of klant te overtuigen van een nuttige maatregel die de categorie niet verlaagt. Gebruik F&K niet voor de echte risk assessment. Een ongeval dat heel zeldzaam maar dodelijk is, krijgt door de vermenigvuldiging een te lage waarde.

== Risk reduction <sec:risk-reduction>

#table(
  columns: (auto, 1fr, 1fr),
  align: left,
  table.header([*Prioriteit*], [*Maatregel*], [*Voorbeeld: een beer in de tuin van een café*]),
  [*1*], [*Inherently safe design:* vervang het gevaarlijke proces of onderdeel], [Neem een eekhoorn in plaats van een beer],
  [*2a*], [*Collective protection:* scherm het gevaar af], [Zet de beer in een gesloten kooi],
  [*2b*], [*Individual protection:* persoonlijke bescherming, zoals een veiligheidsbril], [Werkt hier niet. In een labo: labjas en veiligheidsbril],
  [*3*], [*Information for use:* op de machine en in de handleiding], [Hang een bord "pas op voor de beer"],
)

2a gaat voor 2b, omdat je zelf controleert of de afscherming er staat. Of iemand zijn veiligheidsbril draagt, controleer je niet.

- *Exhausted:* je gaat pas naar de volgende prioriteit als er in de vorige geen maatregelen meer mogelijk zijn.
- *Consider but reject:* je documenteert ook wat je zocht en niet kon toepassen. Schrijf op wanneer je brainstormde, welke literatuur je bekeek en waarom het niet kon.

#examenbox[
  Gebruik exact de nummering 1, 2a, 2b, 3. Je hoeft *niet* elke categorie te gebruiken, maar je mag er geen overslaan die nog mogelijk is. Een waarschuwing (3) is dus fout als een veilig ontwerp (1) kon.
]

*Voorbeelddocument (EN 14121) lezen:* de eerste tabel geeft per lijn een hazard met zijn risk index. De tweede tabel verwijst met hetzelfde nummer naar die hazard en geeft de mogelijke maatregelen met de nieuwe risk index. Let op drie dingen:
- Is de hazard specifiek beschreven: waar, bij welke taak en wat er misgaat?
- Is de volgorde 1, 2a, 2b, 3 gevolgd?
- Soms daalt de risk index pas als je meerdere maatregelen combineert.

== Wanneer is het risico genoeg verlaagd? <sec:adequate-reduction>

Het risico moet *as low as reasonably practicable* zijn. Je volgt dus minstens de wet en haalt de huidige *state of the art*. In de praktijk ga je door tot je dit bekeken hebt:

- alle gebruik en voorzienbaar misbruik, in alle omstandigheden
- alle relevante delen van standards en directives
- alle voor de hand liggende risico's en maatregelen, ook de nieuwe risico's die een maatregel zelf veroorzaakt
- alle beschikbare ervaring uit het verleden

== Waarom vroeg in het ontwerp? <sec:vroeg>

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
    + *Kost en invloed:* in het begin kun je een gevaar nog wegontwerpen. Later kost een wijziging veel meer en grijp je naar dure beveiligingen, zoals een light curtain (@fig:invloed-vs-kost).
    + *De wet:* een machine moet ontworpen en gebouwd zijn "taking into account the results of the risk assessment". Dat kan enkel als je die vooraf maakt.
  ],
  figure(
    image("assets/Invloed-vs-kost.png", width: 6cm),
    caption: [Invloed en kost tijdens een project.],
    label: <fig:invloed-vs-kost>,
  ),
)

Een beveiliging uit stap 2 volstaat meestal niet als je het gevaar in stap 1 had kunnen wegnemen. Na een ongeval met een cirkelzaag verwees de fabrikant naar zijn handleiding, maar de rechter vond dat de machine niet aan de wet voldeed. Een waarschuwing volstaat pas als andere maatregelen niet mogelijk zijn of het gebruik onevenredig hinderen.
