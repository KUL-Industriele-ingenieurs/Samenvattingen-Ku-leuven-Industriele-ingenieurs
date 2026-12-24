#import "../../../school-template.typ": *

= Standards, directives en CE marking <ch:normen>

Dit hoofdstuk beantwoordt twee vragen: aan welke regels moet je machine voldoen, en hoe toon je dat aan? De regels komen uit wetten en uit standards. Met de CE marking verklaar je dat je ze gevolgd hebt.

== Standards en directives <sec:standards-directives>

Een *directive* of *regulation* is Europese wetgeving en dus verplicht. Ze geeft algemene principes en eist dat je machine veilig is volgens de *state of the art*, de best beschikbare kennis van dat moment. Wat die kennis precies inhoudt, staat er niet in. Voor machines is dat de *Machinery Regulation* (EU) 2023/1230. Ze vervangt de Machinery Directive (2006/42/EC) en is verplicht vanaf 20 januari 2027. Alle wetten die op je machine slaan, gelden tegelijk, dus bijvoorbeeld ook die over laagspanning, EMC (electromagnetic compatibility) en productaansprakelijkheid.

Een *standard* (norm) vult dat gat op. Daarin schrijven experten op wat de state of the art concreet is, bijvoorbeeld hoe ver een afscherming van een bewegend deel moet staan. Een standard is vrijwillig en je moet ervoor betalen, terwijl de wet gratis op het internet staat.

De twee zijn verbonden via de *harmonized standard*. Dat is een standard die officieel bij een Europese wet hoort. Volg je die, dan krijg je *presumption of conformity*: men neemt aan dat je aan de basisvereisten van die wet voldoet. Volg je ze niet, dan moet je zelf bewijzen dat je ontwerp veilig genoeg is. Een harmonized standard is dus vrijwillig, maar wel het beste vertrekpunt.

=== Waarom volgt een ingenieur standards?

Een knutselaar kan creatiever zijn en meer ervaring hebben dan jij. Een bedrijf betaalt een ingenieur omdat die systematisch alle beschikbare kennis gebruikt en zo dure fouten vermijdt. Die kennis zit in standards, en na een ongeval kun je ermee aantonen dat je ze gebruikt hebt.

Standards blijven bruikbaar omdat experten ze *updaten*. Ze verwerken nieuwe inzichten, ervaringen en ongevalrapporten in de vorige versie. Na de ramp met de Titanic (1912) werden bijvoorbeeld genoeg reddingsboten verplicht, en uit elke vliegtuigcrash leert men wat er in het ontwerp beter moet. Eén ingenieur kan al die ervaring nooit alleen verzamelen. Gebruik dus altijd de recentste versie.

== Type A, B en C <sec:hierarchie>

Er bestaan honderden standards. Ze zijn ingedeeld volgens hoe specifiek ze zijn (@fig:hierarchie-normen).

#block(breakable: false, table(
  columns: (auto, 1fr, 1.4fr),
  align: left,
  table.header([*Type*], [*Gaat over*], [*Voorbeelden*]),
  [*A*], [Ontwerpprincipes voor alle machines], [EN ISO 12100 (risk assessment)],
  [*B1*], [Eén veiligheidsaspect], [EN 999 (safety distances), EN IEC 60204-1 (elektrische uitrusting)],
  [*B2*], [Eén beveiligingsmiddel], [EN 574 (two-hand control), EN ISO 13850 (emergency stop)],
  [*C*], [Eén soort machine], [EN 775 (robots), EN 60825 (lasers)],
))

Zoek altijd eerst of er een type C standard voor jouw machine bestaat. Die is het meest specifiek en krijgt daarom voorrang op type B en A. De relevante eisen uit type A en B zitten er al in. Bestaat ze niet, dan combineer je type A met de type B standards die je nodig hebt.

#figure(
  image("assets/Hierarchie-normen.png", width: 11.5cm),
  caption: [Type A, B en C standards voor machineveiligheid.],
  label: <fig:hierarchie-normen>,
)

== Zes stappen naar CE marking <sec:ce-stappen>

Met de *CE marking* (Conformité Européenne) verklaart de fabrikant dat de machine aan alle Europese wetten voldoet die erop slaan. Zonder CE marking mag je ze niet op de Europese markt brengen. Je doorloopt daarvoor zes stappen:

+ *Scope en wetgeving bepalen.* Ga na of je product een machine is, welke andere wetten gelden (bv. EMC, of ATEX voor explosieve omgevingen) en welke rol je hebt. Wie een bestaande machine ingrijpend wijzigt, wordt voor de wet zelf fabrikant.
+ *Machine ontwerpen.* Je voldoet aan de *Essential Health and Safety Requirements* (EHSRs) uit Annex III, waar nu ook cybersecurity en AI in staan. Dat doe je met een risk assessment (@ch:en12100) en met harmonized standards.
+ *Conformity assessment uitvoeren.* Je controleert of de machine aan de eisen voldoet, zelf of met een externe instantie (@sec:nobo).
+ *Technical file en instructions opstellen.* Je bundelt alle bewijzen en schrijft een handleiding in de taal van de gebruiker (@sec:technical-file). Die mag digitaal zijn als ze minstens 10 jaar online staat en je op vraag gratis een papieren versie geeft. Consumenten krijgen de essentiële veiligheidsinfo altijd op papier.
+ *Declaration of Conformity (DoC) tekenen.* Hiermee verklaar je officieel dat de machine conform is.
+ *CE marking aanbrengen.* Het logo is minstens 5 mm hoog en onuitwisbaar. Ernaast staan de gegevens van de fabrikant, het type, het serienummer en het bouwjaar.

*Partly completed machinery* is nog geen volledige machine, bijvoorbeeld een robotarm die je in een productielijn inbouwt. Ze krijgt geen CE marking, maar een *Declaration of Incorporation* en assembly instructions. Wie er een volledige machine van maakt, zorgt voor de CE marking.

== Wanneer is een Notified Body nodig? <sec:nobo>

In stap 3 mag je de meeste machines zelf beoordelen. Bij gevaarlijke machines moet een *Notified Body* (NoBo) dat doen. Dat is een onafhankelijke, door de EU erkende instantie, zoals TÜV. Annex I van de Machinery Regulation somt op om welke machines het gaat (@fig:conformity-assessment).

- *Annex I, part A* (bv. voertuigliften): een NoBo (Notified Body) is altijd verplicht.
- *Annex I, part B* (bv. persen en houtbewerkingsmachines): een NoBo is verplicht, tenzij je alle relevante harmonized standards volledig toepast.
- *Alle andere machines:* geen NoBo nodig. Je doet zelf de *internal production control* (Module A), dus je controleert of elke gebouwde machine overeenkomt met je technical file.

#figure(
  image("assets/Conformity-assessment.png", width: 18.5cm),
  caption: [Keuzeschema voor de conformity assessment.],
  label: <fig:conformity-assessment>,
)

Een NoBo kan op verschillende manieren controleren. Bij een *type examination* keurt hij één exemplaar, zoals bij een crashtest met één auto. De fabrikant garandeert daarna dat elk volgend exemplaar hetzelfde is. Bij *unit verification* keurt hij één specifieke, vaak complexe machine. Volgt een NoBo de productie op, dan staat zijn viercijferig nummer naast het CE-logo.

== Technical file en Declaration of Conformity (DoC) <sec:technical-file>

De *technical file* (Annex IV) is het dossier waarmee je bewijst dat je machine aan de wet voldoet. Het is wettelijk verplicht. Je stelt het op vóór je de machine op de markt brengt en bewaart het daarna minstens 10 jaar, zodat de overheid het kan opvragen. Gebeurt er een ongeval, dan toon je hiermee dat je volgens de state of the art ontworpen hebt. Zonder dossier kun je dat niet bewijzen en lijkt het alsof je nalatig was. In de technical file zitten onder andere:

- de beschrijving van de machine en haar bedoeld gebruik
- de risk assessment en de gekozen maatregelen
- tekeningen, elektrische schema's en onderdelenlijsten
- de lijst van toegepaste standards
- berekeningen en testresultaten
- de handleiding en een kopie van de DoC (Declaration of Conformity)

De *Declaration of Conformity* (DoC, Annex V) is veel korter. In dat document verklaart de fabrikant dat de machine voldoet aan de Machinery Regulation en aan alle andere wetten die erop slaan. Een bevoegde persoon van het bedrijf ondertekent het. Je mag de DoC ook digitaal meegeven, via een permanent webadres op de machine. De DoC is dus de verklaring en de technical file het bewijs erachter.

== Aansprakelijkheid als ontwerper <sec:aansprakelijkheid>

Stel dat je baas zegt: "Verlies geen tijd met veiligheid, de klant wacht. Standards zijn toch vrijwillig, ik neem de verantwoordelijkheid wel." Dat kan hij maar voor een deel beloven, omdat er na een ongeval twee soorten recht spelen.

In *civil law* (burgerlijk recht) gaat het om geld: kosten, terugbetalingen en boetes voor vertraging. Daarvoor is de fabrikant of leverancier aansprakelijk, dus het bedrijf van je baas, en de verzekering betaalt. In *criminal law* (strafrecht) gaat het om de harm zelf. Als er iemand gewond raakt, kan de ontwerper van de machine persoonlijk vervolgd worden, en dat ben jij. Geen enkele verzekering neemt die straf over. Ze betaalt hoogstens je advocaat.

Voor de rechter moet je dus kunnen tonen wat je gedaan hebt om het ongeval te vermijden. "Er is een noodstop" en "er is nog nooit een ongeval gebeurd" zijn daarbij geen argumenten. Een noodstop werkt pas als iemand het gevaar al opgemerkt heeft, en een machine zonder ongevallen kan gewoon geluk gehad hebben.
