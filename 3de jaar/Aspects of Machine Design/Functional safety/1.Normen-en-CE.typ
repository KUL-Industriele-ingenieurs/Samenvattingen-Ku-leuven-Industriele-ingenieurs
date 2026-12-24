#import "../../../school-template.typ": *

= Standards, directives en CE marking <ch:normen>

== Standards en directives <sec:standards-directives>

Een *directive* of *regulation* is Europese wetgeving en dus verplicht. Ze eist dat je machine veilig is volgens de *state of the art*, de best beschikbare kennis van dat moment, maar zegt niet wat die kennis inhoudt. Voor machines geldt de *Machinery Regulation* (EU) 2023/1230. Ze vervangt de Machinery Directive (2006/42/EC) en is verplicht vanaf 20 januari 2027. Alle wetten die op je machine slaan, gelden tegelijk, dus bijvoorbeeld ook die over laagspanning, EMC (electromagnetic compatibility) en productaansprakelijkheid.

In een *standard* (norm) schrijven experten op wat de state of the art concreet is, bijvoorbeeld hoe ver een afscherming van een bewegend deel moet staan. Een standard is vrijwillig en vaak duur, terwijl een wet verplicht, openbaar en dus gratis is.

Een *harmonized standard* is een standard die officieel bij een Europese wet hoort. Volg je die, dan krijg je *presumption of conformity*: men neemt aan dat je aan de basisvereisten van die wet voldoet. Volg je ze niet, dan moet je zelf bewijzen dat je ontwerp veilig genoeg is. Een harmonized standard is dus vrijwillig, maar wel het beste vertrekpunt.

=== Waarom volgt een ingenieur standards?

In standards zit de kennis en ervaring van veel experten. Door ze te volgen vermijd je fouten die anderen al gemaakt hebben. Na een ongeval kun je ermee aantonen dat je volgens de state of the art ontworpen hebt.

Experten *updaten* een standard door nieuwe inzichten, ervaringen en ongevalrapporten in de vorige versie te verwerken. Zo leidt een onderzoek na een vliegtuigcrash tot strengere ontwerpregels. Gebruik dus altijd de recentste versie.

== Type A, B en C <sec:hierarchie>

Standards zijn ingedeeld volgens hoe specifiek ze zijn (@fig:hierarchie-normen).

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

#block(breakable: false, grid(
  columns: (1fr, 2.6cm),
  gutter: 14pt,
  align: horizon,
  [Met de *CE marking* (Conformité Européenne) verklaart de fabrikant dat de machine aan alle Europese wetten voldoet die erop slaan. Zonder CE marking mag je ze niet op de Europese markt brengen. Je doorloopt daarvoor zes stappen:],
  image("assets/CE-logo.png", width: 2.6cm),
))

+ *Scope en wetgeving bepalen.* Ga na of je product een machine is, welke andere wetten gelden (bv. EMC, of ATEX voor explosieve omgevingen) en welke rol je hebt. Wie een bestaande machine ingrijpend wijzigt, wordt voor de wet zelf fabrikant.
+ *Machine ontwerpen.* Je voldoet aan de *Essential Health and Safety Requirements* (EHSRs) uit Annex III, waar nu ook cybersecurity en AI in staan. Dat doe je met een risk assessment (@ch:en12100) en met harmonized standards.
+ *Conformity assessment uitvoeren.* Je controleert of de machine aan de eisen voldoet, zelf of met een extern keuringsbedrijf (@sec:nobo).
+ *Technical file en instructions opstellen.* Je bundelt alle bewijzen en schrijft een handleiding in de taal van de gebruiker (@sec:technical-file). Die mag digitaal zijn als ze minstens 10 jaar online staat en je op vraag gratis een papieren versie geeft. Consumenten krijgen de essentiële veiligheidsinfo altijd op papier.
+ *Declaration of Conformity (DoC) tekenen.* Hiermee verklaar je officieel dat de machine conform is.
+ *CE marking aanbrengen.* Het logo is minstens 5 mm hoog, onuitwisbaar en heeft de standaardverhoudingen. Heeft een Notified Body de productie gecontroleerd, dan staat zijn viercijferig nummer ernaast. Op de machine staan ook de gegevens van de fabrikant, het type, het serienummer en het bouwjaar.

*Partly completed machinery* is nog geen volledige machine, bijvoorbeeld een robotarm die je in een productielijn inbouwt. Ze krijgt geen CE marking, maar een *Declaration of Incorporation* en assembly instructions. Wie er een volledige machine van maakt, zorgt voor de CE marking.

== Notified Body: wat en wanneer? <sec:nobo>

Een *Notified Body* (NoBo) is een onafhankelijk keuringsbedrijf dat door de EU erkend is, zoals TÜV. Het controleert of je ontwerp aan alle wettelijke eisen voldoet en of de machine volgens dat ontwerp gebouwd is. Zo moet elke personenlift door een NoBo gekeurd worden.

De meeste machines mag je in stap 3 zelf beoordelen (*self-assessment*). Een NoBo kan enkel verplicht zijn als je machine in Annex I van de Machinery Regulation staat, de lijst van gevaarlijke machines (@fig:conformity-assessment):

- *Annex I, part A* (bv. voertuigliften): een NoBo is altijd verplicht.
- *Annex I, part B* (bv. persen en houtbewerkingsmachines): een NoBo is verplicht, tenzij je alle relevante harmonized standards volledig toepast.
- *Alle andere machines:* geen NoBo nodig. Je doet zelf de *internal production control* (Module A), dus je controleert of elke gebouwde machine overeenkomt met je technical file.

Een NoBo kan onder andere op deze manieren keuren:

- *Type examination:* de NoBo keurt het technisch ontwerp van één type machine. De fabrikant garandeert daarna dat elk gebouwd exemplaar met dat type overeenkomt.
- *Unit verification:* de NoBo test en keurt één specifieke, vaak complexe machine.

#figure(
  image("assets/Conformity-assessment.png", width: 18.5cm),
  caption: [Keuzeschema voor de conformity assessment.],
  label: <fig:conformity-assessment>,
)

== Technical file en Declaration of Conformity (DoC) <sec:technical-file>

De *technical file* (Annex IV) is het wettelijk verplichte dossier waarmee je bewijst dat je machine aan de wet voldoet. Je stelt het op vóór je de machine op de markt brengt en bewaart het daarna minstens 10 jaar, zodat de overheid het kan opvragen. Gebeurt er een ongeval, dan toon je hiermee dat je volgens de state of the art ontworpen hebt. Zonder dossier lijkt het alsof je nalatig was. In de technical file zitten onder andere:

- de beschrijving van de machine en haar bedoeld gebruik
- de risk assessment en de gekozen maatregelen
- tekeningen, elektrische schema's en onderdelenlijsten
- de lijst van toegepaste standards
- berekeningen en testresultaten
- de handleiding en een kopie van de DoC (Declaration of Conformity)

In de *Declaration of Conformity* (DoC, Annex V) verklaart de fabrikant dat de machine voldoet aan de Machinery Regulation en aan alle andere wetten die erop slaan. Een bevoegde persoon van het bedrijf ondertekent ze. Je mag de DoC ook digitaal meegeven, via een permanent webadres op de machine.

== Aansprakelijkheid als ontwerper <sec:aansprakelijkheid>

Je baas kan de verantwoordelijkheid voor veiligheid niet volledig van je overnemen, omdat er na een ongeval twee soorten recht spelen.

In *civil law* (burgerlijk recht) gaat het om geld: kosten, terugbetalingen en boetes voor vertraging. Daarvoor is de fabrikant of leverancier aansprakelijk, dus het bedrijf van je baas, en de verzekering betaalt. In *criminal law* (strafrecht) gaat het om de harm zelf. Als er iemand gewond raakt, kun jij als ontwerper persoonlijk vervolgd worden. Geen enkele verzekering neemt die straf over.

Voor de rechter moet je dus kunnen tonen wat je gedaan hebt om het ongeval te vermijden. "Er is een noodstop" en "er is nog nooit een ongeval gebeurd" zijn daarbij geen argumenten. Een noodstop werkt pas als iemand het gevaar al opgemerkt heeft, en een machine zonder ongevallen kan gewoon geluk gehad hebben.
