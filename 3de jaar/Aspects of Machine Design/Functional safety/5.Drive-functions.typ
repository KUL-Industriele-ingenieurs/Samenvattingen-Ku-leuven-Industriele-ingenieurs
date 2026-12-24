#import "../../../school-template.typ": *

= Safety functions voor drives <ch:drives>

De sturing weet nu betrouwbaar dat ze moet ingrijpen. Dan blijft de vraag wat de motor precies moet doen. Gewoon de stroom wegnemen is namelijk niet altijd veilig. Onze spil heeft veel inertie en draait dan nog lang door, terwijl de deur al open is. Een last aan een verticale as valt zelfs naar beneden zodra het koppel wegvalt.

Een drive of *variable frequency drive* (VFD) stuurt de motor elektronisch aan, dus die kan ook gecontroleerd remmen of een positie vasthouden. Moderne drives hebben daarvoor ingebouwde safety functions, beschreven in EN 61800-5-2.

== Stop categories <sec:stop-categories>

IEC 60204-1 kent drie manieren om te stoppen. Verwar deze *stop categories* niet met de categories uit @ch:the-designated-architectures: die gaan over de schakeling, deze over de motor. Het verschil zit in wanneer de voeding wegvalt.

#block(breakable: false, table(
  columns: (auto, auto, auto, 1fr),
  align: left,
  table.header([*Stop category*], [*Type*], [*Functie*], [*Voeding naar de motor*]),
  [*0*], [Uncontrolled], [STO (Safe Torque Off)], [Valt meteen weg. De motor loopt vrij uit.],
  [*1*], [Controlled], [SS1 (Safe Stop 1)], [Blijft tijdens het remmen en valt weg bij stilstand.],
  [*2*], [Controlled], [SS2 (Safe Stop 2)], [Blijft ook na stilstand, om de positie vast te houden.],
))

*Safe Torque Off* (STO) neemt het koppel weg. Dat volstaat als de motor vanzelf snel stopt, door weinig inertie of veel wrijving, zoals bij een wormwielreductor. Duurt dat uitlopen te lang, dan kies je SS1 (Safe Stop 1) of SS2 (Safe Stop 2).

Een *emergency stop* mag enkel stop category 0 of 1 zijn. Na de stop moet de voeding weg zijn, en dat is bij category 2 niet zo. Een emergency stop heeft ook voorrang op alle andere functies, en herstarten kan pas na een *manual reset*.

== Safe Stop (SS1, SS2) en Safe Operating Stop (SOS) <sec:ss1-ss2>

*Safe Stop 1* (SS1) en *Safe Stop 2* (SS2) remmen allebei af volgens een vast profiel. Ze verschillen pas als de motor stilstaat.

Bij *SS1* schakelt STO (Safe Torque Off) na stilstand het koppel uit, zodat de motor niet onverwacht kan herstarten (@fig:ss1-profiel). Dit is de oplossing voor onze spil, en ook voor ventilatoren, zagen en slijpschijven. De drive remt de spil af, STO wordt actief en pas daarna ontgrendelt de deur.

Bij *SS2* blijft de motor onder spanning en neemt *Safe Operating Stop* (SOS) het over (@fig:ss2-profiel). SOS houdt de motor op zijn positie en bewaakt die. Schuift de as toch uit haar positievenster, dan schakelt de drive veilig uit. Je gebruikt dit bij een verticale as met een last, omdat die bij STO zou vallen. Het is ook handig bij een *tool change*, omdat de machine daarna zonder precisieverlies verder werkt.

#block(breakable: false, width: 100% + 0.7cm, grid(
  columns: (1fr, 1fr),
  gutter: 0.4cm,
  figure(
    image("assets/SS1.png", width: 8.9cm),
    caption: [SS1 (Safe Stop 1): remmen, daarna STO (Safe Torque Off).],
    label: <fig:ss1-profiel>,
  ),
  figure(
    image("assets/SS2.png", width: 8.9cm),
    caption: [SS2 (Safe Stop 2): remmen, daarna SOS (Safe Operating Stop).],
    label: <fig:ss2-profiel>,
  ),
))

== Iconen herkennen <sec:iconen>

Naast de stopfuncties zijn er functies die de motor laten draaien, maar binnen grenzen. Elke functie heeft een vast icoon.

#examenbox[
  Op het examen krijg je één van deze elf iconen in zwart-wit en zonder naam, als meerkeuzevraag (+2 juist, -1 fout, 0 blanco).
]

Elk icoon is een grafiek met de tijd op de horizontale as. Het rode vlak is verboden gebied: komt het signaal daar, dan grijpt de drive in. Bij STO en SBC betekent het iets anders, namelijk dat het koppel weg is of dat de rem dicht is. In zwart-wit is dat het donkere vlak. Stel jezelf twee vragen:

+ *Wat staat er op de verticale as?* Dat is de snelheid $v$, de positie $s$ of het koppel $M$.
+ *Waar ligt het rode vlak?* Alles rood betekent dat de motor niet meer mag aandrijven. Rood aan één kant is een grens, rood aan twee kanten is een venster.

#table(
  columns: (auto, auto, 1.1fr, 1fr),
  align: left + horizon,
  table.header([*Icoon*], [*Functie*], [*Herken aan*], [*Voorbeeld*]),
  [#image("assets/STO.png", width: 3.4cm)], [*STO* \ Safe Torque Off], [$v$ zakt in een kromme, omdat de motor vrij uitloopt. Vanaf $t_1$ is alles rood.], [Machine met weinig inertie of veel wrijving.],
  [#image("assets/SS1-diagram.png", width: 3.4cm)], [*SS1* \ Safe Stop 1], [$v$ daalt in een rechte lijn, omdat de drive remt. Na stilstand is alles rood.], [Spil, zaag, slijpschijf of grote ventilator.],
  [#image("assets/SS2-diagram.png", width: 3.4cm)], [*SS2* \ Safe Stop 2], [Zoals SS1, maar na stilstand blijft er een witte strook rond $s$.], [Verticale as met een last.],
  [#image("assets/SOS.png", width: 3.4cm)], [*SOS* \ Safe Operating Stop], [Twee kleine rode vlakken rond $s$, pas vanaf stilstand.], [Tool change: de as mag niet verschuiven.],
  [#image("assets/SLS.png", width: 3.4cm)], [*SLS* \ Safely Limited Speed], [$v$ blijft onder $v_"max"$. Enkel erboven is het rood.], [Een robot afstellen op lage snelheid.],
  [#image("assets/SSR.png", width: 3.4cm)], [*SSR* \ Safe Speed Range], [$v$ blijft tussen $v_1$ en $v_2$. Rood erboven en eronder.], [Twee assen op vaste afstand: vertraagt er één plots, dan kan er iemand gekneld raken.],
  [#image("assets/SDI.png", width: 3.4cm)], [*SDI* \ Safe Direction], [$v$ gaat door de tijdas. Aan één kant van die as is alles rood, want draaien in die richting is verboden.], [Een klem die wel mag openen maar niet sluiten.],
  [#image("assets/SLI.png", width: 3.4cm)], [*SLI* \ Safely Limited Increment], [$s$ en $v$ staan samen in de grafiek. $s$ mag maar één stap $Delta s$ veranderen.], [Een klem enkele millimeters bewegen om te testen.],
  [#image("assets/Safe-Limited-Position-SLP.png", width: 3.4cm)], [*SLP* \ Safely Limited Position], [Enkel $s$, die blijft bewegen tussen $s_1$ en $s_2$.], [Verticale as die niet voorbij een vaste grens mag. De drive moet de absolute positie kennen.],
  [#image("assets/Safe-brake-test-SBT.png", width: 3.4cm)], [*SBT* \ Safe Brake Test], [De enige met $M$. Bij stilstand geeft de motor een koppelpuls tegen de rem.], [Rem van een havenkraan, die bijna nooit gebruikt wordt.],
  [#image("assets/Safe-Brake-Control-SBC.png", width: 3.4cm)], [*SBC* \ Safe Brake Control], [*Brake on* in het rode vlak, na stilstand. De drive stuurt een externe rem veilig aan.], [Rem die een veer dichtduwt zodra de stroom wegvalt. De rem van een vrachtwagentrailer werkt net zo, maar met luchtdruk.],
)

Je combineert deze functies vaak. Wordt de snelheidsgrens van SLS (Safely Limited Speed) overschreden, dan stopt de drive best via SS1 (Safe Stop 1). SDI (Safe Direction) werkt vaak samen met SLS, zodat een technicus de as traag en maar in één richting kan bewegen. Bij een hangende last stuurt SBC (Safe Brake Control) de rem aan en controleert SBT (Safe Brake Test) regelmatig of die rem nog houdt.

== Iconen die op elkaar lijken <sec:verwarparen>

Vier paren worden makkelijk verward. Het verschil zit telkens in één detail:

- *SS1 (Safe Stop 1) en SS2 (Safe Stop 2):* na stilstand is bij SS1 alles rood (koppel weg). Bij SS2 blijft er een witte strook (koppel blijft).
- *SLS (Safely Limited Speed) en SSR (Safe Speed Range):* SLS heeft alleen een bovengrens, SSR ook een ondergrens.
- *SOS (Safe Operating Stop) en SLP (Safely Limited Position):* bij SOS staat de as stil, bij SLP beweegt ze tussen twee grenzen.
- *SBT (Safe Brake Test) en SBC (Safe Brake Control):* SBT test de rem met een koppelpuls, SBC laat de rem ingrijpen.
