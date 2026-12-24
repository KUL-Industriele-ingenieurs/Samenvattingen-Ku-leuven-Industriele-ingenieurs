#import "../../../school-template.typ": *

#let _groen = schoolGreen.darken(15%)
#let _functies = ("STO", "SS1", "SS2", "SOS", "SLS", "SLI", "SSR", "SBC", "SBT", "SDI", "SLP")

#let _vakje(juist) = box(
  width: 0.8em, height: 0.8em, baseline: 0.1em, radius: 1pt,
  stroke: 0.6pt + if juist { _groen } else { schoolGray },
  fill: if juist { _groen } else { none },
  if juist { align(center + horizon, text(fill: white, size: 0.65em, weight: "bold")[✓]) },
)

// Meerkeuze: icoon links, de 11 functies rechts, juiste vakje ingekleurd.
#let icoonvraag(bron, vraag, icoon, juist, uitleg) = block(breakable: false, examenbox({
  [*#bron:* #vraag]
  v(0.3em)
  grid(
    columns: (3.2cm, 1fr),
    column-gutter: 14pt,
    align: horizon,
    image(icoon, width: 3.2cm),
    grid(
      columns: (1fr,) * 4,
      row-gutter: 0.9em,
      .._functies.map(f => {
        let j = f == juist
        [#_vakje(j) #h(0.3em) #if j { text(fill: _groen, weight: "bold", f) } else { f }]
      }),
    ),
  )
  v(0.3em)
  [*Waarom:* #uitleg]
}))

#let openvraag(bron, vraag, antwoord) = examenbox[
  *#bron:* #vraag

  *Antwoord:* #antwoord
]

= Examenvragen <ch:examenvragen>

Het deel safety telt op het voorbeeldexamen voor 10 punten: één meerkeuzevraag over een icoon (2 punten) en twee open vragen (elk 4 punten).

== Meerkeuze: iconen van drive functions <sec:examen-meerkeuze>

Een juist antwoord geeft +2, een fout antwoord -1 en geen antwoord 0. Voor de hele vraag kun je nooit lager dan -1 scoren.

#icoonvraag(
  "Voorbeeldexamen 2026",
  [Select (encircle) the right description for this figure.],
  "assets/STO.png",
  "STO",
)[
  De snelheid $v$ zakt vanaf $t_1$ in een kromme, dus de motor loopt vrij uit. Alles na $t_1$ is rood, omdat de stroom meteen wegvalt. Bij SS1 (Safe Stop 1) en SS2 (Safe Stop 2) daalt $v$ volgens een rechte, omdat de drive dan gecontroleerd remt.
]

#icoonvraag(
  "Studforum 2025",
  [Koppel het icoon aan de juiste functie.],
  "assets/SLS.png",
  "SLS",
)[
  Na $t_1$ moet $v$ onder $v_"max"$ blijven, dus enkel het vlak erboven is rood. De motor mag blijven draaien. Bij SSR (Safe Speed Range) ligt er ook onderaan een rood vlak, omdat daar ook een minimumsnelheid geldt.
]

#icoonvraag(
  "Studforum 2024",
  [Link the icon to the function.],
  "assets/SS1-diagram.png",
  "SS1",
)[
  $v$ daalt volgens een rechte naar 0, dus de drive remt gecontroleerd. Daarna is alles rood, omdat STO (Safe Torque Off) de stroom uitschakelt. Bij SS2 (Safe Stop 2) blijft er na stilstand een witte strook rond $s$, omdat SOS (Safe Operating Stop) de positie vasthoudt.
]

== Open vragen: standards en directives <sec:examen-normen>

#openvraag(
  "Voorbeeldexamen 2026",
  [Explain the role of standards and directives in engineering, how is a standard updated? (4 punten)],
)[
  - *Directive of regulation:* een wet, dus verplicht. Ze geeft algemene principes en eist state of the art, maar zegt niet hoe je die haalt.
  - *Standard:* vrijwillig. Ze bundelt de know-how van experten en definieert zo wat state of the art is.
  - *Samen:* de wet zegt _wat_ je moet bereiken, de standard helpt je met _hoe_. Na een ongeval kun je met de standard bewijzen dat je de best beschikbare kennis gebruikte.
  - *Update:* teams van experten verwerken nieuwe inzichten in de vorige versie, onder andere uit ongevalrapporten zoals die van vliegtuigcrashes.

  Voorbeeld: de Machinery Regulation verplicht een risk assessment en EN 12100 beschrijft hoe je die maakt.
]

#openvraag(
  "Voorbeeldexamen 2026",
  [What's the difference between a directive and a harmonized standard? (4 punten)],
)[
  Een *directive* is een wet en dus verplicht. Een *harmonized standard* is een standard die onder zo'n directive of regulation hoort, en ze blijft vrijwillig.

  De link tussen beide is de *presumption of conformity*: volg je de harmonized standard, dan neemt men aan dat je aan de basisvereisten van die wet voldoet. Volg je ze niet, dan moet je zelf bewijzen dat je ontwerp minstens even veilig is.

  Een directive is algemeen en gratis, een standard is concreter maar vaak duur. Voorbeeld: de Machinery Regulation (EU) 2023/1230 is de wet, EN ISO 12100 is een harmonized standard eronder.
]

#openvraag(
  "Studforum 2025",
  [Wat is het verschil tussen standard a/b/c, richtlijn en harmonized standard? (4 punten)],
)[
  Richtlijn en harmonized standard: zie de vorige vraag. Type A, B en C zeggen hoe specifiek een standard is:
  - *Type A:* algemene ontwerpprincipes voor alle machines, bv. EN ISO 12100.
  - *Type B:* één veiligheidsaspect (B1, bv. safety distances) of één beveiligingsmiddel (B2, bv. emergency stop, EN ISO 13850).
  - *Type C:* één soort machine, bv. robots (EN 775).

  Bestaat er een type C standard voor jouw machine, dan verkies je die, omdat ze het meest specifiek is. "Harmonized" staat daar los van: het zegt dat de standard bij een Europese wet hoort, en niet hoe specifiek ze is.
]

== Open vragen: risk assessment <sec:examen-risk>

#openvraag(
  "Studforum 2024 en 2025",
  [NBN-oefening zoals in de les: lees en beoordeel een voorbeelddocument uit EN 14121. (4 punten)],
)[
  De opgave zelf is niet bekend, dus dit is het voorbeeld uit de les: een machine die een stapel papier aandrukt en snijdt.

  *Hoe lees je de tabel?* Het cijfer in "Solution" is het nummer van de hazard in de tabel met hazards van deze machine. De letter onderscheidt de oplossingen voor die hazard. Let op: 2a en 2b zijn hier dus _niet_ de prioriteiten 2a en 2b uit EN 12100. Vet zijn de waarden die door de maatregel veranderen.

  #figure(
    image("assets/EN14121-papiersnijmachine.png", width: 18cm),
    caption: [Risk reduction voor een papiersnijmachine volgens EN 14121.],
    label: <fig:en14121-papier>,
  )

  #table(
    columns: (auto, 1fr, auto, 1fr),
    align: left,
    table.header([*Oplossing*], [*Maatregel*], [*Risk index*], [*Waarom*]),
    [*2a*], [Two-hand control], [4 #sym.arrow 2], [Je handen zijn aan de knoppen, dus de kans op een ongeval daalt.],
    [*2b*], [Training], [4 #sym.arrow 3], [Prioriteit 3, dus zwak. Alleen is dit niet genoeg.],
    [*2c*], [Pedal control], [3 #sym.arrow 2], [Start van 3, omdat de training er al bij gerekend is.],
    [*2d*], [Pedal control en minder druk], [3 #sym.arrow 1], [De beste: door de lagere druk daalt ook de severity van S2 naar S1.],
    [*3a*], [Two-hand control], [4 #sym.arrow 2], [Zoals 2a, maar dan voor het mes.],
    [*3b*], [Safety light curtain], [3 #sym.arrow 2], [Detecteert de handen. Zelfde resultaat als 3a.],
  )

  *Controleer de risk index* met @fig:risk-graph-14121. Voor 2b is dat S2 (serious), F1 (seldom), O2 (low) en A2 (impossible), dus risk index 3.

  *Wat hoort bij EN 13849?* Two-hand control, pedal control en light curtain hangen af van het control system. Voor die maatregelen moet je dus een $"PL"_"r"$ (required performance level) bepalen en EN 13849 toepassen. Voor training niet.
]

#openvraag(
  "Studforum 2024",
  [May the machine automatically restart? (extra vraag bij de NBN-oefening, met een light curtain)],
)[
  *Nee.* Iemand kan door het light curtain gestapt zijn en nu in de gevarenzone staan. Het light curtain is dan weer vrij, maar de zone is niet leeg. Daarom vraagt een herstart altijd een *manual reset*, nadat iemand gecontroleerd heeft dat er niemand in de zone is.
]

#pagebreak(weak: true)
#openvraag(
  "Studforum 2024",
  [Explain and compare risk graph (EN 13849) / Fine and Kinney. When use Fine and Kinney or why not?],
)[
  - *Risk graph:* je kiest per factor (S, F, P) uit twee niveaus en leest $"PL"_"r"$ (required performance level) a tot e af. De risk graph van ISO 14121 (@fig:risk-graph-14121) werkt ook met vaste niveaus, maar heeft vier factoren (S, F, O, A) en geeft een risk index van 1 tot 6. Door de weinige keuzes komen verschillende mensen op hetzelfde resultaat uit.
  - *Fine and Kinney:* je geeft elke factor een getal en vermenigvuldigt ze: Risk = $S dot F dot P$. Daarna moet je de waarde toch nog in een categorie indelen.

  *Waarom niet F&K?* De getallen zijn subjectief en de factoren compenseren elkaar. Een dodelijk maar zeldzaam ongeval krijgt daardoor een te lage waarde, terwijl de risk graph het in de juiste categorie houdt.

  *Wanneer wel?* Om je baas of klant te tonen dat een kleine maatregel helpt. De F&K-waarde daalt dan, terwijl de categorie in de risk graph vaak gelijk blijft.
]

#openvraag(
  "Studforum 2024",
  [Explain how EN 13849 is linked to EN 12100.],
)[
  EN 12100 beschrijft de risk assessment en risk reduction van de hele machine. Bij elke maatregel stel je de vraag: _is the measure dependent on the control system?_
  - *Nee* (bv. een vast hekwerk): je blijft in EN 12100 en gaat na of er nieuwe risico's zijn.
  - *Ja* (bv. een deur die de machine stopt als ze opengaat): je past EN 13849 toe. Dat hoort bij prioriteit 2 van de risk reduction, meestal 2a en soms 2b (hold-to-run). Met EN 13849 bepaal je hoe betrouwbaar de sturing moet zijn ($"PL"_"r"$, required performance level) en controleer je of je ontwerp dat haalt ($"PL" >= "PL"_"r"$).

  Daarna keer je terug naar EN 12100, met de vraag of de maatregel nieuwe risico's veroorzaakt (@fig:en12100-flowchart).
]
