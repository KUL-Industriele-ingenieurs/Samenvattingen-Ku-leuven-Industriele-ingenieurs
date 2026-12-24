#import "../../../school-template.typ": *

= EN 12100: risk assessment en risk reduction <ch:en12100>

De Machinery Regulation (@ch:normen) verplicht een risk assessment, maar beschrijft niet hoe je die uitvoert. EN 12100 doet dat wel. Het is een harmonized type A standard, dus wie ze volgt, krijgt presumption of conformity.

== De procedure <sec:en12100-procedure>

Voor elke hazard doorloop je deze stappen, tot het risk laag genoeg is (@fig:en12100-flowchart):

+ *Scope:* baken ruimte, gebruik, tijd en omgeving af. Zo bepaal je bijvoorbeeld of de toevoerband bij jouw machine hoort.
+ *Risk sources:* zoek alle hazards tijdens elke handeling in de life cycle (@sec:hazards).
+ *Estimate:* schat elk risk in met een risk graph (@sec:risk-estimation).
+ *Evaluate:* beslis of het risk laag genoeg is. Is dat zo, dan stop je (@sec:adequate-reduction).
+ *Reduce:* verlaag het risk volgens een vaste prioriteitenlijst (@sec:risk-reduction).
+ *Control system?* Hangt de maatregel af van de sturing, zoals een deur die de machine stopt, dan pas je EN 13849 toe (@ch:en13849).
+ *New risks?* Veroorzaakt je maatregel een nieuw gevaar, dan ga je terug naar stap 2. Anders ga je opnieuw na of het risk nu laag genoeg is.

De eerste drie stappen heten samen de *risk analysis*, omdat je het risk daar alleen in kaart brengt. Neem je de evaluatie erbij, dan spreek je van de *risk assessment*.

#figure(
  image("assets/EN12100-flowchart.png", width: 17.5cm),
  caption: [Procedure van EN 12100. Het rode kader is de link met EN 13849.],
  label: <fig:en12100-flowchart>,
)

== Hazards identificeren <sec:hazards>

Je zoekt hazards systematisch, met minstens deze drie invalshoeken:

- *Human interaction tijdens de hele life cycle:* transport, montage, gebruik, onderhoud en afbraak. Vaak is niet de productie het gevaarlijkst, maar reinigen en onderhoud, omdat technici dan dicht bij bewegende delen komen.
- *All possible states:* de machine in bedrijf, tijdens het opstarten, bij een storing en na het uitschakelen.
- *Unintended behaviour of the operator* of *reasonably foreseeable misuse:* onbedoeld gedrag of verkeerd gebruik dat je kunt zien aankomen, zoals een industriële machine die iemand thuis gebruikt.

Een *nail gun* is een bekend voorbeeld van foreseeable misuse. Mensen schoten ermee op anderen, dus vuurt een moderne nail gun pas als de neus tegen een hard voorwerp drukt. Combineert een gebruiker twee machines tot een nieuwe, dan valt dat er niet onder. Die gebruiker wordt zelf ontwerper, en dat moet de fabrikant niet voorzien.

Je noteert elke hazard op een eigen lijn. @fig:hazard-identification toont zo'n tabel voor een punching press. Ze komt uit EN 14121, een standard die *withdrawn* is: ze wordt niet meer geüpdatet, maar is daarom niet fout.

Op lijn 3 houdt de bediener het werkstuk met beide handen vast tijdens het ponsen (*task*). De ponsstempel beweegt op en neer en kan een hand verbrijzelen (*hazard*). De bediener werkt dicht bij dat bewegende deel (*hazardous situation*) en raakt het, omdat er geen afscherming is (*hazardous event*). Pas als je het zo specifiek opschrijft, weet je welke maatregel helpt.

#figure(
  image("assets/EN14121-hazard-identification.png", width: 19cm),
  caption: [Hazard identification voor een punching press volgens EN 14121.],
  label: <fig:hazard-identification>,
)

== Risk graph versus Fine and Kinney <sec:risk-estimation>

=== Risk graph

In een *risk graph* kies je per factor uit enkele vaste niveaus en volg je de lijn naar een categorie. @fig:risk-graph-14121 geeft een risk index van 1 (laag) tot 6 (hoog). Meer dan zes klassen kunnen mensen niet betrouwbaar uit elkaar houden.

- *Severity (S):* hoe erg is de harm? *Slight* (S1) is licht letsel, *serious* (S2) is ernstig letsel of overlijden.
- *Exposure (F):* hoe vaak en hoe lang is iemand bij het gevaar? Dat is *seldom* (F1) of *frequent* (F2).
- *Probability (O):* hoe groot is de kans dat het misgaat terwijl iemand daar is? Dat is *very low* (O1), *low* (O2) of *high* (O3).
- *Avoidance (A):* kun je nog ontsnappen zodra het misgaat? Bij een traag bewegend deel is dat *possible* (A1), bij een ontploffing *impossible* (A2).

De figuur gebruikt de woorden, een ingevulde risk assessment meestal de codes (@fig:en14121-papier). Staat er *All*, dan maakt die factor voor de risk index niet uit.

Exposure en probability worden vaak verward. Een operator die om de paar minuten een werkstuk wisselt, is vaak bij het gevaar, dus de exposure is groot. De probability is de kans dat het tijdens zo'n wissel ook echt misgaat, en die kan klein zijn.

#figure(
  image("assets/Risk-graph-14121.png", width: 13cm),
  caption: [Risk graph uit ISO 14121 met risk index 1 tot 6.],
  label: <fig:risk-graph-14121>,
)

Je leest de figuur van links naar rechts. Neem een hazard met ernstig letsel (serious, S2), waar zelden iemand bij komt (seldom, F1), met een lage kans dat het misgaat (low, O2) en zonder kans om te ontsnappen (impossible, A2). Dat pad eindigt bij risk index 3.

=== Fine and Kinney

Bij *Fine and Kinney* (F&K) geef je elke factor een getal en vermenigvuldig je die:

#frm("Fine and Kinney", $ "Risk" = S dot F dot P $, [
  met: $S$ = severity, $F$ = frequency, $P$ = possibility of avoiding hazard.
])

Dat lijkt nauwkeuriger dan een risk graph, maar het is minder betrouwbaar. Je hebt zelden genoeg gegevens om objectief te kiezen tussen veel niveaus, dus geeft elk team andere getallen. Door te vermenigvuldigen kan een lage factor een hoge ook *compenseren*, waardoor een extreem risk in het midden belandt.

#voorbeeld(title: "Compenseren (gekozen scores van 1 tot 10)")[
  Een ketel die kan ontploffen, is dodelijk maar faalt bijna nooit: $S dot F dot P = 10 dot 1 dot 5 = 50$. Een scherpe rand geeft vaak een schram: $2 dot 5 dot 5 = 50$. Volgens F&K zijn beide even dringend, terwijl niemand een dodelijke ontploffing gelijkstelt aan een schram. In de risk graph kan dat niet, omdat S1 en S2 meteen naar een andere tak leiden.
]

Op het einde moet je de vele uitkomsten van F&K toch weer in een vijftal categorieën groeperen om prioriteiten te stellen. Nieuwere standards zoals EN 62061 stappen daarom af van het vermenigvuldigen.

Het voordeel van F&K is dat het getal ook bij een kleine maar zinvolle maatregel zichtbaar daalt, terwijl de categorie in een risk graph dan vaak gelijk blijft. Daarmee kun je je baas of klant overtuigen om die maatregel toch te betalen. Voor de risk assessment zelf gebruik je de risk graph. Deze vergelijking geldt ook voor de risk graph van EN 13849 (@sec:plr), die op dezelfde manier werkt.

#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  align: left,
  table.header([], [*Risk graph*], [*Fine and Kinney*]),
  [*Keuze per factor*], [Weinig niveaus: objectief, snel en reproduceerbaar], [Veel niveaus: subjectief],
  [*Extreem risk*], [Komt in de juiste categorie], [Schuift naar het midden],
  [*Kleine maatregel*], [Verlaagt de categorie vaak niet], [Verlaagt het getal wel],
))

== Risk reduction <sec:risk-reduction>

Is een risk te hoog, dan verlaag je het in een vaste volgorde. Je begint bij maatregelen die altijd werken en eindigt bij maatregelen die afhangen van hoe oplettend iemand is.

- *1. Inherently safe design:* je past het ontwerp aan zodat het gevaar verdwijnt of kleiner wordt. Een scherpe rand rond je bijvoorbeeld af.
- *2a. Collective protection:* het gevaar blijft, maar je schermt het af voor iedereen in de buurt. Voorbeelden zijn een hekwerk, een deur die de machine stopt of een light curtain voor een pers.
- *2b. Individual protection:* je beschermt één persoon, bijvoorbeeld met een veiligheidsbril.
- *3. Information for use:* je waarschuwt voor wat overblijft, op de machine en in de handleiding. Een pictogram bij een heet oppervlak is een voorbeeld. Zo'n pictogram werkt beter dan een tekst in de handleiding, en training vaak nog beter.

De standard noemt 2a en 2b samen *safeguarding and complementary protective measures*. Collective protection gaat voor op individual protection omdat je zelf kunt controleren of een afscherming er staat. Of iedereen altijd zijn veiligheidsbril draagt, kun je niet controleren.

Neem een machine die een stapel papier eerst met een pers aandrukt en daarna met een mes snijdt. De bediener legt het papier met de hand onder de pers en het mes, en kan dus een hand verliezen. Je loopt de lijst dan zo af:

#block(breakable: false, table(
  columns: (auto, 1.1fr, 1.3fr),
  align: left,
  table.header([*Prioriteit*], [*Maatregel op de papiersnijmachine*], [*Wat dat oplost en wat niet*]),
  [*1*], [Laat de pers met minder kracht aandrukken tot ze het papier raakt.], [Een hand onder de pers raakt minder zwaar gewond: S2 wordt S1. Het mes blijft gevaarlijk, want zonder scherp mes snijd je geen papier.],
  [*2a*], [Zet een light curtain voor het mes.], [Het mes stopt zodra er een hand door de stralen gaat, van wie ook.],
  [*2b*], [Laat het mes enkel bewegen zolang de bediener een *hold-to-run*-knop indrukt.], [De bediener kan het mes meteen stoppen. Een collega met een hand bij het mes is niet beschermd.],
  [*3*], [Plak een pictogram bij het mes en geef training.], [Werkt alleen als iedereen eraan denkt, dus enkel voor het risk dat overblijft.],
))

Je mag pas naar de volgende prioriteit als de vorige *exhausted* is: je hebt alle mogelijke maatregelen van dat niveau bekeken en kunt dat bewijzen. Een maatregel die je onderzocht maar niet gebruikt, schrijf je daarom op als *consider but reject*, met de datum van je brainstorm, de literatuur die je bekeek en de reden van afwijzing. Voor het mes is dat bijvoorbeeld: "bot mes overwogen, afgewezen omdat het geen papier snijdt".

#examenbox[
  Gebruik exact de nummering 1, 2a, 2b, 3. Je hoeft *niet* elke prioriteit te gebruiken, maar je mag er geen overslaan die nog mogelijk is. Een waarschuwing (3) is dus fout als een veilig ontwerp (1) kon.
]

Ook deze stap leg je vast in een tabel. Per lijn staan daar de hazard, de risk index vóór de maatregel, de gekozen maatregel en de nieuwe risk index. @fig:en14121-papier toont die van de papiersnijmachine, met uitleg over hoe je ze leest.

== Wanneer is het risk genoeg verlaagd? <sec:adequate-reduction>

Een risk van nul bestaat niet. Het doel is een risk *as low as reasonably practicable*, maar de standard zegt niet wat *reasonably* en *practicable* precies betekenen. Wel eist ze voor *adequate risk reduction* dat je minstens aan de wet voldoet en rekening houdt met de *state of the art*. Enkel de wet volgen kan dus te weinig zijn. Je controleert daarvoor of:

- alle bedrijfstoestanden en ingrepen bekeken zijn
- elke hazard weg is of het risk zo laag is als haalbaar
- nieuwe hazards door je eigen maatregelen ook aangepakt zijn
- gebruikers gewaarschuwd zijn voor de *residual risks*, de risks die overblijven
- de maatregelen elkaar en het werk van de operator niet hinderen
- de gevolgen van niet-professioneel gebruik van een professionele machine bekeken zijn

== Waarom vroeg in het ontwerp? <sec:vroeg>

Maak de risk assessment aan het begin van het ontwerp, niet als de machine bijna af is.

#block(breakable: false, width: 100% + 0.7cm, grid(
  columns: (1fr, 8.3cm),
  gutter: 14pt,
  [
    De eerste reden is de *kost*. In het begin van een project kun je een hazard nog wegontwerpen. Later daalt je invloed op het ontwerp, terwijl elke wijziging meer kost. Je grijpt dan naar extra beveiliging zoals een light curtain, omdat herontwerpen te duur is geworden. Was het gevaar met een ander ontwerp (1) te vermijden, dan is die beveiliging (2) waarschijnlijk geen aanvaardbare oplossing.
  ],
  figure(
    image("assets/Invloed-vs-kost.png", width: 8.3cm),
    numbering: none,
  ),
))

De tweede reden is de *wet*. De Machinery Directive eist dat je een machine ontwerpt en bouwt "taking into account the results of the risk assessment". Dat kan alleen als die resultaten er vóór het ontwerp zijn, zoals in dit schema:

#figure(
  image("assets/Risk-assessment-proces.png", width: 15cm),
  numbering: none,
)

Ook voor een rechter volstaat een waarschuwing meestal niet. In Zwitserland liep iemand een zware handwonde op aan een automatische cirkelzaag, omdat uitdraaiende delen na het uitschakelen nog bereikbaar waren. De fabrikant zei dat het ongeval niet gebeurd was als de bediener de handleiding gevolgd had. De rechter oordeelde dat de machine niet aan de wet voldeed (C-5864/2009). Een waarschuwing (3) volstaat pas als andere maatregelen onmogelijk zijn of het gebruik te veel hinderen.
