#import "../../../school-template.typ": *

= The designated architectures <ch:the-designated-architectures>

Je weet nu welke PL (performance level) een safety function moet halen. Dit hoofdstuk toont hoe je de schakeling daarvoor opbouwt, en hoe ze reageert als er een component stukgaat. Op het einde zie je hoe een fault zich toch nog kan verstoppen.

== De vijf categorieën <sec:categorieen>

EN 13849 beschrijft vijf vaste opbouwen, de *designated architectures* of *categories*. Het grote verschil tussen die vijf is wat er gebeurt als één component faalt.

In een *single channel* loopt er één keten van input naar output (@fig:single-channel). Faalt er één schakel, dan is de hele safety function weg. Zo'n schakel heet een *single point of failure*. Category B, 1 en 2 zijn single channel.

#figure(
  image("assets/Single-channel.png", width: 17cm),
  caption: [Single channel: één schakelaar, één controller en één contactor.],
  label: <fig:single-channel>,
)

In een *dual channel* staan er twee ketens naast elkaar (*redundancy*). Faalt er één, dan stopt de andere de machine nog. Category 3 en 4 zijn dual channel. Eén enkele schakelaar maakt het geheel wel weer single channel, ook al is de controller vanbinnen dubbel uitgevoerd.

Elke category hieronder lost een zwakte van de vorige op.

=== Category B: degelijk gebouwd

Category B is de basis: één kanaal, gebouwd met de *basic safety principles*. Dat is gewoon goede praktijk, en ze geldt ook voor alle hogere categories.

#block(breakable: false, width: 100% + 0.7cm, grid(
  columns: (1fr, 7cm),
  gutter: 14pt,
  [
    - Gebruik componenten binnen hun limieten en kies ze voor de omgeving: temperatuur, vocht, trillingen en storing.
    - Aard de 0 V en schakel de 24 V.
    - Laat een onderbroken signaal *stop* betekenen (0 = stop, 1 = run). Een gebroken draad stopt dan de machine.
    - Onderbreek alle spanningvoerende geleiders naar de motor, dus alle drie de fasen.
    - Kies de juiste draaddoorsnede en IP-graad (ingress protection).
    - Laat de kortsluitbeveiliging uitschakelen vóór de contacten dichtlassen (*trip before weld*).

    In @fig:cat-b-schakeling onderbreekt een noodstop de spoel van contactor Q1, waardoor de motor stopt. Na een stroomuitval start de motor niet vanzelf, omdat Q1 zichzelf vasthoudt via een eigen contact.
  ],
  figure(
    image("assets/Categorie-B-schakeling.png", width: 7cm),
    caption: [Single channel noodstop met contactor Q1.],
    label: <fig:cat-b-schakeling>,
  ),
))

*Zwakte:* lassen de contacten van Q1 vast, dan stopt de motor niet meer. Category B haalt hoogstens PL b. Je bouwt ze zelden, omdat category 1 bijna even eenvoudig is.

=== Category 1: betere componenten

Category 1 heeft dezelfde schakeling, maar je maakt een failure onwaarschijnlijker met *well-tried components* en *well-tried safety principles* (@fig:well-tried). Van zulke componenten weet je hoe ze falen. De principles zijn technieken waarmee je bepaalde fouten uitsluit, zoals positive-guided contacts, en gelden ook voor alle hogere categories. Well-tried components zijn enkel voor category 1 verplicht. Een *positive-opening* schakelaar bijvoorbeeld duwt zijn contact mechanisch open, zonder veer ertussen. Een vastgelast contact wordt dan gewoon losgetrokken.

#figure(
  image("assets/Well-tried-components.png", width: 13cm),
  caption: [Well-tried components, zoals positieschakelaars, contactors en noodstoppen.],
  label: <fig:well-tried>,
)

Omdat je de faalwijzen kent, mag je sommige faults met een goede verantwoording uit je berekening weglaten. Dat heet *fault exclusion*. Hoe hoger de PL, hoe minder faults je mag uitsluiten. PL e mag er nooit alleen op steunen. Well-tried geldt wel enkel in de omgeving waarvoor de component bedoeld is. Een standaard eindschakelaar kan well-tried zijn in een droge metaalwerkplaats, maar niet in een natte voedingsfabriek.

#waarschuwing[
  *Well-tried* betekent niet altijd "al lang op de markt". Ook een nieuwe component telt, als ze volgens een safety standard gebouwd en getest is. Een gewone PLC (programmable logic controller) of een sensor met een microprocessor is nooit well-tried, omdat je niet alle faalwijzen kunt voorspellen.
]

*Zwakte:* de kans op een failure is kleiner, maar één fault schakelt de safety function nog altijd uit en niemand merkt het. Category 1 haalt hoogstens PL c.

=== Category 2: regelmatig testen

Category 2 blijft single channel, maar een testkanaal controleert regelmatig of input, logic en output nog werken. Zo ontdek je een fault hopelijk vóór je de safety function nodig hebt. De DC (diagnostic coverage) moet voor elk van die drie delen minstens 60 % zijn, en ook maatregelen tegen CCF (common cause failure) zijn nu verplicht. Het testkanaal zelf mag niet te snel stukgaan: zijn $"MTTF"_"D"$ (mean time to dangerous failure) is groter dan de helft van die van het functionele kanaal.

Hoe vaak moet je testen? De *test rate* $r_"t"$ moet minstens 100 keer hoger zijn dan de *demand rate* $r_"d"$, het aantal keer dat de safety function nodig is. Gaat de deur van onze spil tien keer per dag open, dan moet je dus duizend keer per dag testen, terwijl de spil draait. Bij een contactor zou elke test de motor stoppen. Daarom is category 2 meestal geen goede keuze. Je mag ook testen op het moment van de demand zelf, zolang dat snel genoeg is om het gevaar te vermijden.

#block(breakable: false, width: 100% + 0.7cm, grid(
  columns: (1fr, 5.8cm),
  gutter: 14pt,
  [
    Bij een *light curtain* lukt het wel (@fig:light-curtain). Dat is een rij lichtstralen die de machine stopt zodra je er een onderbreekt. Het toestel schakelt zijn stralen om de beurt heel kort uit en kijkt of de ontvanger dat merkt. De machine draait intussen gewoon door. Een light curtain is een voorbeeld van *electro-sensitive protective equipment* (ESPE), net als een safety laser scanner.

    *Zwakte:* tussen twee tests kan één fault de safety function nog uitschakelen. Category 2 haalt hoogstens PL d.
  ],
  figure(
    image("assets/Light-curtain.png", width: 5.8cm),
    caption: [Light curtain.],
    label: <fig:light-curtain>,
  ),
))

=== Category 3: twee kanalen

Category 3 heeft *single fault tolerance*: één fault mag de safety function nooit uitschakelen. Bijna altijd bereik je dat met een dual channel (@fig:Dual-channel). Blijft één contact van de deurschakelaar hangen, dan stopt het andere kanaal de spil.

#figure(
  image("assets/Dual-channel.png", width: 17cm),
  caption: [Dual channel: twee schakelaars en twee contactors.],
  label: <fig:Dual-channel>,
)

Werkt de machine daarna gewoon voort, dan heb je zonder het te weten nog maar één kanaal over. Daarom moet het systeem een fault ook detecteren waar dat praktisch haalbaar is. Dat gebeurt met *cross monitoring* (@fig:cross-monitoring): de logic vergelijkt de twee kanalen en verwacht dat ze bijna gelijktijdig schakelen. Doen ze dat niet, dan gaat de machine naar een veilige toestand en kun je niet herstarten. De stippellijnen aan de rechterkant doen hetzelfde voor de contactors.

#figure(
  image("assets/Cross-monitoring.png", width: 17cm),
  caption: [Dual channel met cross monitoring van input en output.],
  label: <fig:cross-monitoring>,
)

#examenbox[
  *Waarom is er maar één logic subsystem, terwijl alles dual channel moet zijn?* Een safety controller is vanbinnen al redundant. Een safety PLC heeft bijvoorbeeld drie onafhankelijke processoren van verschillende merken, die het eens moeten zijn.
]

@fig:Voorbeeld-categorie-3 toont zo'n schakeling met een safety relay. Met gewone relais of contactors als logic wordt category 3 of 4 erg onpraktisch, dus gebruik je een safety relay, een programmable safety relay of een safety PLC.

- *Input:* de noodstop heeft twee contacten, één per kanaal.
- *Output:* contactors Q3 en Q4 staan in serie met de motor. Last er één vast, dan onderbreekt de andere de motor nog.
- *Monitoring:* hulpcontacten van Q3 en Q4 zitten in de resetkring. Je kunt dus pas resetten als beide contactors echt afgevallen zijn.

#figure(
  image("assets/Voorbeeld-categorie-3.png", width: 16cm),
  caption: [Noodstop van category 3 met een safety relay.],
  label: <fig:Voorbeeld-categorie-3>,
)

Ook een drive kan zo'n dubbele ingang hebben (@fig:sto-aansluiting). De STO-functie (Safe Torque Off) schakelt het koppel van de motor uit (@ch:drives) en wordt hier met twee contacten aangestuurd, die samen moeten openen. Na de stop toont een lamp dat STO actief is. Brandt ze niet, dan is er misschien een fault en mag je de machine niet benaderen.

#figure(
  image("assets/Categorie-3-STO.png", width: 9.5cm),
  caption: [Drive met een dubbel uitgevoerde STO-ingang.],
  label: <fig:sto-aansluiting>,
)

*Zwakte:* niet elke fault wordt gedetecteerd. In @fig:Voorbeeld-categorie-3 krijgen beide kanalen dezelfde spanning (S13). Maken hun draden kortsluiting, dan merkt het relais dat niet, en een tweede fault kan de safety function dan uitschakelen. Category 3 haalt meestal hoogstens PL d, en PL e enkel als de DC (diagnostic coverage) medium en de $"MTTF"_"D"$ (mean time to dangerous failure) high is.

=== Category 4: elke fault opvangen

In category 4 moet elke fault ontdekt zijn vóór of bij de volgende demand, bijvoorbeeld bij het inschakelen of op het einde van een cyclus. Kan dat niet, dan mag een opeenstapeling van faults de safety function niet uitschakelen. In de praktijk volstaat het om combinaties van twee faults te bekijken.

Vergelijk @fig:cat-4-schakeling met de vorige schakeling. Elk kanaal krijgt nu een eigen spanning (S13 en S21), dus een kortsluiting tussen de kanalen valt meteen op. Daarnaast zet je detecties zoals deurschakelaars niet in serie, omdat faults zich dan kunnen verstoppen (@sec:fault-masking). Noodstoppen mogen wel in serie, omdat je ze zo zelden gebruikt. Met een hoge DC (diagnostic coverage), een hoge $"MTTF"_"D"$ (mean time to dangerous failure) en maatregelen tegen CCF (common cause failure) haalt category 4 PL e.

#figure(
  image("assets/Categorie-4.png", width: 16cm),
  caption: [Noodstop van category 4 met een safety relay.],
  label: <fig:cat-4-schakeling>,
)

=== Vergelijking

De tabel vat samen wat er bij elke category bijkomt. Dual channel alleen volstaat niet voor een hoge PL: je hebt ook goede componenten, foutdetectie en maatregelen tegen CCF nodig. In de tabel staat SF voor safety function, $"MTTF"_"D"$ voor mean time to dangerous failure, DC voor diagnostic coverage, CCF voor common cause failure en PL voor performance level.

#block(breakable: false, table(
  columns: (auto, auto, 1fr, auto, auto, auto, auto),
  align: left,
  table.header([*Cat.*], [*Kanaal*], [*Bij één fault*], [*MTTF#sub[D]*], [*DC*], [*CCF*], [*Max. PL*]),
  [*B*], [single], [SF kan wegvallen], [low tot medium], [none], [nee], [b],
  [*1*], [single], [SF kan wegvallen, maar de kans is kleiner], [high], [none], [nee], [c],
  [*2*], [single + test], [SF kan wegvallen tussen twee tests], [low tot high], [low tot medium], [ja], [d],
  [*3*], [dual], [SF blijft werken, niet elke fault wordt ontdekt], [low tot high], [low tot medium], [ja], [e],
  [*4*], [dual], [SF blijft werken, fault wordt op tijd ontdekt], [high], [high], [ja], [e],
))

== Fault masking <sec:fault-masking>

Stel dat een machine drie deuren heeft. Om kabels te sparen, zet je de schakelaars in serie op één dual channel-ingang. De safety relay (het *evaluation device*) ziet dan alleen of alle deuren samen dicht zijn, niet welke deur er schakelt. Daardoor kan een goede deur de fault van een kapotte deur verbergen. Dat heet *fault masking*.

@fig:Fault-making-verschillende-situaties toont het verloop. Elke deur heeft twee contacten, één per kanaal, en een groene draad staat onder spanning.

+ Alle deuren zijn open. Beide kanalen zijn laag.
+ Alle deuren zijn dicht. Beide kanalen zijn hoog en na een reset mag de machine draaien.
+ De bovenste deur gaat open, maar één contact blijft hangen (rood). Het andere kanaal valt wel weg, dus de machine stopt.
+ De bovenste deur gaat weer dicht. Maar één kanaal is van laag naar hoog gegaan, dus het evaluation device ziet de fault en weigert de reset.
+ De operator denkt dat er iets klemt en opent een *andere* deur, die wel goed werkt. Beide kanalen vallen samen weg.
+ Die deur gaat dicht en beide kanalen komen samen terug. Voor het evaluation device lijkt alles in orde, dus het laat de reset toe.

#figure(
  image("assets/Fault-making-verschillende-situaties.png", width: 19.2cm),
  caption: [Fault masking in zes situaties, van links naar rechts.],
  label: <fig:Fault-making-verschillende-situaties>,
)

De machine draait weer, maar het contact in de bovenste deur hangt nog altijd vast. Gaat nu ook het tweede contact van die deur stuk, dan stopt de machine niet meer als iemand ze opent. In category 3 mag dat risk bestaan, in category 4 niet.

#examenbox[
  *Waarom mag je bij situatie 4 niet verder werken? De stop werkt toch nog?* Uit de risk assessment bleek dat deze safety function twee kanalen nodig heeft. Nu hangt de veiligheid af van één contact, dus je haalt de vereiste PL (performance level) niet meer. Je vervangt eerst het defecte contact en reset dan pas.
]

=== Oplossingen <sec:oplossing-voor-fault-masking>

Masking ontstaat omdat het evaluation device enkel het gecombineerde signaal ziet. Elke oplossing beoordeelt daarom elke deur apart:

- *Parallel bedraden:* elke deur krijgt eigen draden naar de safety relay of safety PLC. Dat is eenvoudig, maar vraagt veel kabels en ingangen.
- *Zoning:* lokale safety I/O (inputs en outputs) op de machine leest elke deur apart in en stuurt alles over één safety fieldbus naar de safety PLC (programmable logic controller).
- *OSSD* (*output signal switching device*): elke deur krijgt een toestel dat zelf beslist, en die toestellen zet je in serie.

#block(breakable: false, width: 100% + 0.7cm, grid(
  columns: (1fr, 9.8cm),
  gutter: 14pt,
  [
    @fig:Fault-masking-oplossing-diagram toont de oplossing met OSSD (output signal switching device). Elk toestel controleert of de twee signalen van zijn voorganger gelijktijdig schakelen, en of de twee kanalen van zijn eigen deur dat ook doen. Pas als beide kloppen, zet het zijn twee uitgangen hoog.

    Hangt de bovenste deur vast, dan houdt haar toestel zijn uitgangen laag. Een andere deur openen en sluiten verandert daar niets aan, dus de fault blijft zichtbaar. De safety relay op het einde ziet enkel het eindsignaal. Verbind je elk toestel ook met de PLC, dan weet je meteen welke deur het probleem geeft.

    RFID-tags (radio-frequency identification) in een deurschakelaar lossen masking *niet* op. Ze maken het alleen moeilijker om de schakelaar te omzeilen.
  ],
  figure(
    image("assets/Fault-masking-oplossing-diagram.png", width: 9.8cm),
    caption: [Drie OSSD-toestellen (output signal switching device) in serie.],
    label: <fig:Fault-masking-oplossing-diagram>,
  ),
))
