#import "../../../school-template.typ": *

= The designated architectures <ch:the-designated-architectures>

== De vijf categorieën <sec:categorieen>

Elke categorie heeft bepaalde eisen en de ene is strikter dan de andere. Categorie B, 1 en 2 zijn *single channel*, categorie 3 en 4 zijn *dual channel*.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
    *Categorie B* is de basis: goede ingenieurspraktijk (basic safety principles), zonder redundancy.
    - Schakel op de 24 V en aard de 0 V.
    - Een onderbreking betekent stop, zodat een draadbreuk veilig is.
    - De machine herstart nooit automatisch.

    *Categorie 1* gebruikt daarbovenop well-tried components en well-tried safety principles. Eén fout kan de safety function nog altijd uitschakelen, maar de kans daarop is kleiner.

    Voorbeelden van well-tried components: positive-opening switches, contactors met mirror contacts en juist gekozen zekeringen.
  ],
  figure(
    image("assets/Categorie-B-schakeling.png", width: 5.2cm),
    caption: [Single channel E-stop: één contactor -Q1.],
    label: <fig:cat-b-schakeling>,
  ),
)

#waarschuwing[
  *Well-tried* betekent niet altijd "al lang op de markt". Een nieuw component dat volgens een safety standard gebouwd en getest is, telt ook. Een gewone PLC of complexe sensor is nooit well-tried, omdat je niet alle faalwijzen kunt voorspellen.
]

*Categorie 2* test de safety function periodiek. Tussen twee tests kan één fout ze nog uitschakelen.
- De test rate is minstens 100 keer hoger dan de demand rate, of de test gebeurt bij elke demand.
- De verhouding tussen de frequentie van tests en demand is vaak moeilijk te garanderen door de designer. Meestal is deze categorie daarom niet aangeraden.
- Een light curtain kan het wel: die test zijn stralen om de beurt, zonder de machine te stoppen.

*Categorie 3* mag niet falen als er maar één ding faalt, en is dus dual channel.

#grid(
  columns: (1fr, 1fr),
  gutter: 14pt,
  figure(
    image("assets/Dual-channel.png", width: 100%),
    caption: [Dual channel.],
    label: <fig:Dual-channel>,
  ),
  figure(
    image("assets/Cross-monitoring.png", width: 100%),
    caption: [Dual channel met cross monitoring.],
    label: <fig:cross-monitoring>,
  ),
)

*Cross monitoring* is een manier om fouten te detecteren in het systeem. Het logic systeem bekijkt en vergelijkt de signalen van beide kanalen (@fig:cross-monitoring). Als er een verschil is, moet het systeem in een safe state gebracht worden.

#examenbox[
  *Waarom is er maar één logic subsystem, terwijl alles dual channel moet zijn?* Omdat de safety controller intern al redundant is (bv. drievoudig). Een input of output met maar één component maakt het geheel wel weer single channel.
]

#figure(
  image("assets/Voorbeeld-categorie-3.png", width: 11.5cm),
  caption: [E-stop circuit van categorie 3.],
  label: <fig:Voorbeeld-categorie-3>,
)

Dit is een motor met twee contactors in serie (-Q3 en -Q4), zodat één vastgelast contact de stop niet verhindert. Hun hulpcontacten zitten in de resetkring, dus je kunt enkel resetten als beide contactors echt afgevallen zijn. Beide E-stop-kanalen gebruiken dezelfde spanning (S13). Een kortsluiting tussen de kanalen kan er dus één overbruggen zonder dat het relais dat ziet. In categorie 3 mag dat.

*Categorie 4* detecteert elke fout bij of vóór de volgende demand. Lukt dat niet, dan mag een opeenstapeling van fouten de safety function niet uitschakelen.

#figure(
  image("assets/Categorie-4.png", width: 11.5cm),
  caption: [E-stop circuit van categorie 4.],
  label: <fig:cat-4-schakeling>,
)

- Elk kanaal krijgt een andere spanning (S13 en S21 in @fig:cat-4-schakeling), zodat een kortsluiting ertussen meteen opvalt.
- Elementen niet in serie schakelen: parallel wiring om masking te vermijden (@sec:fault-masking).
- Uitzondering: E-stop-knoppen met een zeer lage demand rate mogen wel in serie.

#block(breakable: false, table(
  columns: (auto, auto, 1fr, auto, auto, auto, auto),
  align: left,
  table.header([*Cat.*], [*Kanaal*], [*Gedrag bij een fout*], [*MTTF#sub[D]*], [*DC*], [*CCF*], [*Max. PL*]),
  [*B*], [single], [Eén fout kan de SF uitschakelen.], [low tot medium], [none], [nee], [b],
  [*1*], [single], [Zoals B, maar de kans is kleiner.], [high], [none], [nee], [c],
  [*2*], [single + test], [Een fout tussen twee tests kan de SF uitschakelen.], [low tot high], [low tot medium], [ja], [d],
  [*3*], [dual], [Eén fout schakelt de SF niet uit, een opeenstapeling soms wel.], [low tot high], [low tot medium], [ja], [e],
  [*4*], [dual], [De fout wordt op tijd gedetecteerd.], [high], [high], [ja], [e],
))

Categorie 3 haalt PL e enkel met DC medium en $"MTTF"_"D"$ high. SF = safety function, de andere afkortingen staan in @ch:en13849.

== Fault masking <sec:fault-masking>

Deze figuur moet je bekijken als verschillende situaties van een systeem met schakelaars die open of gesloten zijn. Er zijn drie movable guards (deuren) in serie, elk met een dual channel detectie. Het *evaluation device* is de safety relay of safety PLC.

#figure(
  image("assets/Fault-making-verschillende-situaties.png", width: 100%),
  caption: [Fault masking als een strip: lees van links naar rechts.],
  label: <fig:Fault-making-verschillende-situaties>,
)

+ Alle deuren zijn open. De machine kan niet starten.
+ Alle deuren zijn dicht en beide kanalen zijn hoog. Na een reset mag de machine draaien.
+ De bovenste deur gaat open, maar één contact is defect en blijft dicht (rood). Het andere kanaal valt weg, dus de machine stopt toch.
+ De bovenste deur gaat dicht. Beide kanalen zijn hoog, maar ze keerden niet gelijktijdig terug. Het evaluation device weigert de reset.
+ De operator opent een *andere* deur, die wel werkt. Beide kanalen vallen samen weg.
+ Hij sluit die deur en beide kanalen komen samen terug. Het evaluation device denkt dat de fout hersteld is en laat de reset toe.

Bij 5 en 6 zegt het systeem dat beide kanalen gelijk zijn, maar er is wel nog een fout. Dit heet *masking*. In categorie 3 mag dit risico bestaan, in categorie 4 niet.

#examenbox[
  *Waarom mag je bij situatie 4 niet verder werken? De stop werkt toch nog?* Uit de risk assessment bleek dat deze safety function redundancy nodig heeft. Door de fout hangt de veiligheid nu af van één component, dus die redundancy is weg en de analyse klopt niet meer. Eerst het defecte contact vervangen, dan pas resetten.
]

=== Oplossing voor fault masking <sec:oplossing-voor-fault-masking>

Je gaat elk systeem *parallel* bekijken, dus elke detectie apart evalueren. Dat kan op drie manieren:

- *Rechtstreeks parallel:* elke schakelaar heeft eigen draden naar het evaluation device. Dat vraagt veel kabels en inputs.
- *Zoning:* de schakelaars gaan naar safety inputs op de machine zelf, en een safety fieldbus brengt de info naar de controller.
- *OSSD* (Output Signal Switching Device): elk toestel beslist lokaal en geeft het resultaat door.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
    Een OSSD-toestel (receiver in @fig:Fault-masking-oplossing-diagram) controleert twee dingen:
    + Schakelen beide inputs van het vorige toestel gelijktijdig?
    + Schakelen beide kanalen van zijn eigen deur gelijktijdig?

    Pas als beide kloppen, schakelt het zijn twee outputs in. Een fout bij de bovenste deur blijft daardoor geblokkeerd, ook als je een andere deur opent en sluit. Zo mag je de toestellen toch in serie bekabelen.

    RFID tags zijn niet relevant voor masking. Ze maken het vooral moeilijk om de deurschakelaar te omzeilen.
  ],
  figure(
    image("assets/Fault-masking-oplossing-diagram.png", width: 7.5cm),
    caption: [Drie OSSD-toestellen in serie.],
    label: <fig:Fault-masking-oplossing-diagram>,
  ),
)
