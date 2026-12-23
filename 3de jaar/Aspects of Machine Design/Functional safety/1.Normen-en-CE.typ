#import "../../../school-template.typ": *

= Standards, directives en CE marking <ch:normen>

== Standards en directives <sec:standards-directives>

#table(
  columns: (auto, 1fr, 1fr),
  align: left,
  table.header([*Kenmerk*], [*Standard*], [*Directive of regulation*]),
  [Statuut], [Vrijwillig], [Wet, dus verplicht],
  [Inhoud], [Algemeen of specifiek, bundelt know-how], [Algemene principes],
  [State of the art], [Definieert state of the art], [Eist state of the art zonder definitie],
  [Toegang en kost], [Duur en betalend (bv. via NBN)], [Publiek en gratis op internet],
  [Voorbeeld], [EN ISO 12100, EN ISO 13850], [Machinery Regulation, Electromagnetic Compatibility (EMC)],
)

Een *harmonized standard* is een standard onder een directive of regulation, zoals de Machinery Regulation (EU) 2023/1230. Volg je zo'n standard, dan krijg je *presumption of conformity* met de basisvereisten van die wet.

*Hoe wordt een standard geüpdatet?* Teams van experten verwerken de nieuwste inzichten in de vorige versie. Ze gebruiken daarvoor onder andere ongevalrapporten, zoals die van vliegtuigcrashes. Eén ingenieur haalt dat kennisniveau nooit alleen, dus volg je beter de standard. Zo kun je achteraf ook bewijzen dat je de best beschikbare kennis gebruikte.

== Type A, B en C <sec:hierarchie>

#figure(
  image("assets/Hierarchie-normen.png", width: 8cm),
  caption: [Type A, B en C standards voor machineveiligheid.],
  label: <fig:hierarchie-normen>,
)

#table(
  columns: (auto, 1fr, 1fr),
  align: left,
  table.header([*Type*], [*Bereik*], [*Voorbeelden*]),
  [*A*], [Algemene ontwerpprincipes], [EN ISO 12100 (met oude EN ISO 14121-1)],
  [*B1*], [Algemene veiligheidsaspecten], [EN 999 (safety distances), EN IEC 60204-1 (elektrische uitrusting)],
  [*B2*], [Specifieke beveiligingsmiddelen], [EN 574 (two-hand control devices), EN ISO 13850 (emergency stop)],
  [*C*], [Specifieke machinetypes], [EN 775 (robots), EN 60825 (lasers)],
)

Bestaat er voor jouw machine een type C standard, dan verkies je die, omdat die het meest specifiek is. Type B en C bouwen verder op type A (@fig:hierarchie-normen).

== Zes stappen naar CE marking <sec:ce-stappen>

De *Machinery Regulation* (EU) 2023/1230 wordt verplicht vanaf 20 januari 2027 en vervangt de Machinery Directive (2006/42/EC). Je doorloopt zes stappen:

+ *Scope en legislation*: bepaal het producttype, andere EU-wetgeving (bv. EMC) en je wettelijke rol.
+ *Design*: voldoe aan de Essential Health and Safety Requirements (EHSRs) via risk assessment en harmonized standards.
+ *Conformity assessment*: bepaal via Annex I welke procedure geldt, met of zonder Notified Body (NoBo).
+ *Technical documentation en instructions*: stel de technical file en duidelijke gebruiks- en veiligheidsinstructies op.
+ *Declaration of Conformity (DoC)*: stel de verklaring op volgens Annex V en laat ze tekenen.
+ *CE marking en labels*: breng het CE-logo (minstens 5 mm hoog) blijvend aan, samen met naam, adres, type, serienummer en bouwjaar. Volgde een NoBo de productie op, dan komt zijn viercijferig nummer ernaast.

*Partly completed machinery* krijgt geen CE marking. Daarvoor lever je een aparte EU *Declaration of Incorporation* en assembly instructions.

== Wanneer is een Notified Body nodig? <sec:nobo>

#figure(
  image("assets/Conformity-assessment.png", width: 14cm),
  caption: [Keuzeschema voor conformity assessment en betrokkenheid van een NoBo.],
  label: <fig:conformity-assessment>,
)

Een NoBo is een onafhankelijke instantie die nagaat of een machine aan de eisen voldoet. Annex I somt machines met een verhoogd risico op en bepaalt of een NoBo tussenkomt (@fig:conformity-assessment).

#table(
  columns: (auto, auto, 1fr),
  align: left,
  table.header([*Categorie (Annex I)*], [*NoBo nodig?*], [*Procedure*]),
  [Part A], [*Ja*], [Derdepartijbeoordeling door een EU-erkende NoBo],
  [Part B], [*Voorwaardelijk*], [Enkel als je niet alle relevante harmonized standards volledig toepast],
  [Niet in Annex I], [*Nee*], [Self-assessment via Module A (interne productiecontrole)],
)

== Technical file en DoC <sec:technical-file>

De *technical file* (Annex IV) stel je op vóór je de machine op de EU-markt brengt. Je bewaart het dossier minstens 10 jaar voor markttoezichthouders.

Na een ongeval bewijs je met dit dossier dat je volgens de state of the art ontwierp. Ontbreekt de technical file, dan geldt dat als nalatigheid. Er staat bijvoorbeeld in:

- de risk assessment en risk reduction
- tekeningen en elektrische schema's
- de lijst van toegepaste harmonized standards
- berekeningen en testresultaten
- de handleiding en een kopie van de DoC

Met de *Declaration of Conformity (DoC)* verklaar je dat de machine voldoet aan Regulation (EU) 2023/1230 en alle andere EU-wetgeving. Een bevoegde vertegenwoordiger ondertekent de DoC en neemt daarmee de verantwoordelijkheid op.

== Aansprakelijkheid als ontwerper <sec:aansprakelijkheid>

#table(
  columns: (auto, 1fr, 1fr),
  align: left,
  table.header([*Kenmerk*], [*Civil law (burgerlijk recht)*], [*Criminal law (strafrecht)*]),
  [Waarom], [Kost, terugbetalingen en boetes voor vertraging], [Harm (lichamelijke schade of letsel)],
  [Wie], [Fabrikant of leverancier (je baas)], [Ontwerper van de machine (jijzelf)],
  [Verzekering], [Dekt de schade], [Dekt enkel je verdedigingskost in de rechtbank],
)

#waarschuwing[
  Sommige managers noemen harmonized standards vrijwillig en beloven zelf de verantwoordelijkheid te nemen. In criminal law draag jij als ontwerper toch persoonlijk de gevolgen bij harm door een onveilig ontwerp.
]
