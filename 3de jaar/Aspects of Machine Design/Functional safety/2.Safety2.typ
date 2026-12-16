#import "../../../school-template.typ": *

= The designated architectures <ch:the-designated-architectures>

Vijft soorten architecturen:
+ Categorie B:
+ Categorie 1
+ Categorie 2
+ Categorie 3
+ Categorie 4

Elke categorie heeft bepaalde eisen en safety standaard met de ene strikter dan andere.

*Categorie B*:

UITLEG

*Categorie 1*

voorbeeld van well tried components:

*Categorie 2*

UITLEG

- Test rate 100 keer hoger dan demand rate

vaak is de relatie tussen frequentie van tests en demand is vaak de moeilijk om te garanederen van de designer, meestal is deze niet gerecommendeerd.

*Categorie 3*: Mag niet falen als er maar een ding faalt => Dual channel.

#figure(
  image("assets/Dual-channel.png", width: 5cm),
  caption: [Dual-channel],
  label: <fig:Dual-channel>,
)

Cross monitoring is een manier om fouten te detecteren in het systeem waarbij het logic systeem de outputs van beide systemen bekijkt en vergelijkt en als er een verschil is moet het systeem in een safe stand gebracht worden.

Voorbeeld:

#figure(
  image("assets/Voorbeeld-categorie-3.png", width: 5cm),
  caption: [Voorbeeld-categorie-3],
  label: <fig:Voorbeeld-categorie-3>,
)

Dit is een motor met...


*Categorie 4*: Elementen niet in serie schakelen

parallel wiring om masking te vermijden


HIER SUMMARY VAN ALLES ZETTEN

== Fault Masking <sec:fault-masking>

Deze figuur moet je bekijken als verschillende situaties van een systeem met relais die open of gesloten geschakeld wordt


#figure(
  image("assets/Fault-making-verschillende-situaties.png", width: 5cm),
  caption: [Fault-making-verschillende-situaties],
  label: <fig:Fault-making-verschillende-situaties>,
)

Bij 5 en 6 ga je beide schakelingen resetten en dan openen en dan terug samen openen, waarbij het systeem zegt dat ze gelijk zijn, maar er is wel nog een fout. Dit noemt *Masking*.

HIER UIT TRANSCRIPT IN ZETTEN GENUMMERD

=== Oplossing voor fault masking <sec:oplossing-voor-fault-masking>

#figure(
  image("assets/Fault-masking-oplossing-diagram.png", width: 5cm),
  caption: [Fault-masking-oplossing-diagram],
  label: <fig:Fault-masking-oplossing-diagram>,
)

Er is een evaluatie device zoals een safety relay of controller.

*OSSD* (Output Signal Switching Device):

Checks inputs van device en
inputs van actuator dual channels
⇒ lokale decision making
⇒ Beschermt tegen masking

Je gaat elke systeem parallel bekijken en lokaal beslissing maken en vergelijken om te zien of er een fout is. Voorkomt masking.

RFID tags niet relevant voor dit, is redundancie.

=== MTTF_D <sec:mttf-d>

MTTF staat voor _Mean Time To Failure_:

De figuur toont alle soorten van failure rates afhankelijk van welk effect je bekijkt.:
- / Early infant mortality rates:
- / Constant failure rate:
- / Wear out rate:


Blauwe curve is de som van alle curves.

#figure(
  image("assets/MTTF.png", width: 5cm),
  caption: [MTTF],
  label: <fig:MTTF>,
)

Omdat elke systeem uiteindelijk faalt moet je een *mission time* instellen waar alle safety elementen moeten werken en erna allemaal vervangen moeten worden.

MTTF_D _Mean Time To Dangerous Failure_: is de average afhankelijk van operating time zonder een gevaalrlijke fout over jaren. Dit is opgegeven door de fabrikant.

Er zijn verschillende van common failures van drie verschillende componenten:

- / Mechanistic:
- / Electrical:
- / Software:

=== Mechanistic <sec:mechanistic>

=== B10D <sec:b10d>
B10D: For wear sensitive components the lifespan depends on the number of switching cycles. The B10D value should be specified by the manufacturer.

Of kan je in een standaardtabel vinden afhankelijk van het type component:

#figure(
  image("assets/Tabel-B10D.png", width: 5cm),
  caption: [Tabel-B10D],
  label: <fig:Tabel-B10D>,
)

#frm[][][]

FORMULE OP CALCULATING MTTFD
#examenbox[Kan gevraagd worden op het examen, je krijgt het op het examen en jij moet uitleggen]

OEFENING UIT SLIDES TOEVOEGEN



#figure(
  image("assets/MTTF_D-curve.png", width: 5cm),
  caption: [MTTF_D-curve],
  label: <fig:MTTF_D-curve>,
)



=== Electronic <sec:electronic>

Meestal heeft de cycles en operating time niet van belang en beinvloed het niet de wear van electronic. De omgevingsfactoren bepalen dat vooral zoals cooling van een PC.

=== Software-faults <sec:software>

Je hebt twee soorten software:

- / SRESW (Safety Related Embedded Software): Software meegeven met systeem zoals windows met een PC. Wordt gevalideerd door de fabrikant en is niet zelf geschreven.

- / SRASW (Safety Related Application Software): software self geschreven en moet zelf gevalideerd worden.

Failures of software are inherently systematic in nature


Er zijn 3 basic software languages:
fixed program, limited variability, and full variability

- / Fixed program:

- / Limited variability:

- / Full variability: Bekende codeertalen zoals python, C, C++. Deze kunnen niet 100% gevalideerd worden en er worden altijd nog fouten en bugs vonden in deze talen. Worden niet gebruikt in safety critical systems.




== Safert function examples: Emergency stop  and VFD (variable frequency drive) <sec:safert-function-examples-emergency-stop>


Er zijn verschillende soorten van emergency stops:

STO (Safe Torque Off):

- *SS1 (Safe Stop 1):* Safe Stop 1 employs a pre-defined deceleration profile (typically a fast ramp-down) to safely stop the motor. STO function is enabled, which removes power to the motor and ensures that the motor cannot be accidentally restarted
#figure(
  image("assets/SS1.png", width: 5cm),
  caption: [STO],
  label: <fig:STO>,
)

- *SS2 (Safe Stop 2):* NOG INVULLEN

#figure(
  image("assets/SS2.png", width: 5cm),
  caption: [SS2],
  label: <fig:SS2>,
)


=== Basic stop functions for drives <sec:basic-stop-function>


#examenbox[Je krijgt een diagram van een van deze en jij moet bepalen welke stop functie het is]

Rood is de no-go zone

GEWOON BELIJSTEN EN KORT HOUDEN WAT ZE WILT TONEN
#figure(
  image("assets/STO.png", width: 5cm),
  caption: [STO],
  label: <fig:STO>,
)

#figure(
  image("assets/SS1-diagram.png", width: 5cm),
  caption: [SS1-diagram],
  label: <fig:SS1-diagram>,
)

#figure(
  image("assets/SS2-diagram.png", width: 5cm),
  caption: [SS2-diagram],
  label: <fig:SS2-diagram>,
)


#figure(
  image("assets/SOS.png", width: 5cm),
  caption: [SOS],
  label: <fig:SOS>,
)


#figure(
  image("assets/SLS.png", width: 5cm),
  caption: [SLS],
  label: <fig:SLS>,
)

#figure(
  image("assets/SLI.png", width: 5cm),
  caption: [SLI],
  label: <fig:SLI>,
)

#figure(
  image("assets/SSR.png", width: 5cm),
  caption: [SSR],
  label: <fig:SSR>,
)

#figure(
  image("assets/SDI.png", width: 5cm),
  caption: [SDI],
  label: <fig:SDI>,
)

#figure(
  image("assets/Safe-brake-test-SBT.png", width: 5cm),
  caption: [Safe-brake-test-SBT],
  label: <fig:Safe-brake-test-SBT>,
)


#figure(
  image("assets/Safe-Brake-Control-SBC.png", width: 5cm),
  caption: [Safe-Brake-Control-SBC],
  label: <fig:Safe-Brake-Control-SBC>,
)


#figure(
  image("assets/Safe-Limited-Position-SLP.png", width: 5cm),
  caption: [Safe-Limited-Position-SLP],
  label: <fig:Safe-Limited-Position-SLP>,
)

