#import "../../school-template.typ": *
#import "slidefiguur.typ": slide

// BRON: Slides/18.data_interfacing_short | transcript Eng 12 | transcript NL 6 | examenvragen (MQTT, E12, E13)

= Data-interfacing <ch:interfacing>

Data-interfacing is het doorgeven van de meetwaarde tussen de blokken van de meetketen. Op de *Grove Base Kit* voor de Raspberry Pi gaat de spanning van een NTC-sensor door een versterker en een ADC. De Pi leest het digitale getal via *I2C* en stuurt het door naar een LCD, een motor of een server (@fig:L20-keten).

#figure(
  slide("L20-keten.png", 13cm, boven: 8pt,
    (46, -5, [sensor inlezen], schoolOrange), (68, -5, [uitsturen], schoolGreen)),
  caption: [Drie meetketens met dezelfde sensor en een andere uitgang],
) <fig:L20-keten>

Een *interface* is een gedeelde grens waarover onderdelen van een computersysteem (software, hardware, randapparaten, mensen) informatie uitwisselen. De Pi heeft voor sensoren en actuatoren *GPIO*, *I2C* en *PWM*.

#wrap-figure(
  slide("L20-lagen.png", 6.2cm, onder: 12pt, (30, 102, [hoger: meer verborgen], schoolOrange)),
  caption: [De vijf lagen van hardware tot toepassing],
  label: <fig:L20-lagen>,
  width: 6.2cm,
)[
  De software zit in *vijf lagen* boven elkaar (@fig:L20-lagen):

  + *HW modules:* de Grove-sensoren en actuatoren
  + *Interface:* GPIO, I2C, PWM
  + *HW libraries:* MRAA, SMBUS2, UPM
  + *Grove library:* Grove.py
  + *App:* je eigen toepassing, bv. met MQTT
]

== GPIO <sec:gpio>

*GPIO* (*general purpose input/output*) is een digitale pin zonder vaste functie. In software zet je hem aan of uit en kies je ingang (READ) of uitgang (WRITE). Het signaal is alleen hoog (voedingsspanning) of laag (ground), dus één bit.

#figure(
  slide("L20-gpio-schema.png", 10.5cm,
    (33, 4, [filtert ruis op de ingang], schoolGreen), (36, 95, [hier kies je push-pull of open drain], schoolOrange)),
  caption: [Opbouw van een GPIO-pin],
) <fig:L20-gpio-schema>

De *Schmitt trigger* op de ingang (@fig:L20-gpio-schema) schakelt pas terug als de spanning duidelijk gezakt is. Ruis rond de drempel doet de gelezen waarde daardoor niet klapperen.

=== Push-pull of open drain <sec:open-drain>

Een uitgang kan op twee manieren werken (@fig:L20-uitgangen):

- *Push-pull:* de PMOS duwt de pin actief naar $V_"cc"$, de NMOS trekt hem naar ground. De energie komt van het board.
- *Open drain:* er is alleen de NMOS, die de pin laag kan trekken. Hoog ontstaat doordat een externe *pull-upweerstand* de lijn naar een externe $V_"cc"$ trekt.

#figure(
  slide("L20-uitgangen.png", 12cm, onder: 12pt,
    (8, 102, [twee actieve toestanden], schoolBlue), (63, 102, [NMOS uit: weerstand maakt hoog], schoolOrange)),
  caption: [Uitgang hoog bij push-pull (links) en open drain (rechts)],
) <fig:L20-uitgangen>

Delen meerdere toestellen één lijn, dan is push-pull gevaarlijk. Duwt het ene de lijn hoog terwijl een ander ze naar ground trekt, dan ontstaat er *kortsluiting*. Bij open drain kan niemand hoog duwen, dus kan dat niet.

=== Waarom een pull-up <sec:pullup>

#wrap-figure(
  slide("L20-knop.png", 5.6cm,
    pijlen: ((60, 24, 46, 32, schoolOrange),),
    (57, 7, [pull-up], schoolOrange)),
  caption: [Drukknop met pull-up],
  label: <fig:L20-knop>,
  width: 5.6cm,
)[
  Een pin die nergens aan hangt, *zweeft*: hij heeft geen vaste spanning en leest ruis. In @fig:L20-knop legt pull-upweerstand $R_1$ hem vast. Met de ingangsweerstand $R_2$ vormt $R_1$ een spanningsdeler.

  - *Knop open:* $R_2 >> R_1$, dus staat bijna heel $V_"cc"$ op de pin (1).
  - *Knop dicht:* de pin hangt aan ground en leest $0 "V"$ (0).
]

#frm(
  "Pull-upweerstand (knop open)",
  $V_"input" = R_2 / (R_1 + R_2) V_"cc" approx V_"cc"$,
  [met $V_"input"$ de spanning op de ingangspin [V], $V_"cc"$ de voedingsspanning [V], $R_1$ de pull-upweerstand [$Omega$] en $R_2$ de ingangsweerstand van de microcontroller [$Omega$].],
)

== I2C <sec:i2c>

*I2C* (*Inter-Integrated Circuit*, Philips, jaren 1980) is een *databus*: veel toestellen delen dezelfde draden in plaats van elk een eigen kabel te krijgen. Dat spaart koper, plaats en geld. Het is bedoeld voor korte afstanden, zoals tussen chips op een board.

Er zijn maar *twee lijnen*, elk met een pull-upweerstand $R_p$ (@fig:L20-i2c-bus):

- *SDA:* seriële data
- *SCL:* seriële klok

#figure(
  slide("L20-i2c-bus.png", 10cm,
    pijlen: ((75, 9, 68, 23, schoolOrange),),
    (76, 4, [houden de lijnen hoog], schoolOrange)),
  caption: [I2C-bus met één master en drie slaves],
) <fig:L20-i2c-bus>

De *bus master* stuurt het verkeer en levert de klok. Een *bus slave* antwoordt alleen op een vraag van een master. I2C is *multi-master*: meerdere toestellen kunnen om beurt master zijn.

#wrap-figure(
  slide("L20-duplex.png", 5cm),
  caption: [Drie soorten richting],
  label: <fig:L20-duplex>,
  width: 5cm,
)[
  I2C is *half duplex*: beide richtingen over dezelfde draad, maar niet tegelijk (@fig:L20-duplex).

  - *Simplex:* één richting
  - *Half duplex:* twee richtingen, om beurt
  - *Full duplex:* twee richtingen tegelijk
]

Alle I2C-uitgangen zijn *open drain*. Een toestel trekt de lijn laag voor een 0 en laat ze los voor een 1, waarna $R_p$ ze weer hoog trekt.

#examenbox[Waarom pull-upweerstanden? Open-drainuitgangen kunnen alleen laag trekken. De stijgende flank komt van $R_p$ die de buscapaciteit $C_"bus"$ oplaadt, met $tau = R_p C_"bus"$. Dat beperkt de snelheid.]

=== Verloop van een transactie <sec:i2c-transactie>

Een transactie bestaat uit groepen van 8 bits, elk gevolgd door een bevestiging van de ontvanger (@fig:L20-frame).

#figure(
  slide("L20-frame.png", 100%, onder: 13pt,
    (8, 106, [wie?], schoolBlue), (40, 106, [waar in dat toestel?], schoolBlue), (73, 106, [wat?], schoolOrange)),
  caption: [I2C-frame: S = start, A = acknowledge, rode S = stop],
) <fig:L20-frame>

+ *Start condition* (master): SDA daalt terwijl SCL hoog is.
+ *Device address* (master): 7 bits kiezen de slave, de 8ste bit is *R/W* (1 = lezen, 0 = schrijven).
+ *ACK* (slave): zonder bevestiging stopt de master.
+ *Internal register address* (master): 8 bits kiezen de plaats in het toestel. Niet elk toestel heeft dit nodig.
+ *ACK* (slave).
+ *Data:* 8 bits, van de master bij schrijven, van de slave bij lezen.
+ *ACK* (de ontvanger van de data).
+ *Stop condition* (master): SDA stijgt terwijl SCL hoog is.

#figure(
  slide("L20-timing.png", 100%, onder: 12pt,
    (1, 104, [SDA daalt, SCL hoog], schoolGreen), (83, 104, [SDA stijgt, SCL hoog], schoolRed)),
  caption: [Hetzelfde frame als signaal op SDA en SCL],
) <fig:L20-timing>

Bij gewone bits verandert SDA alleen terwijl SCL laag is, en de ontvanger leest terwijl SCL hoog is (@fig:L20-timing). Een flank op SDA bij hoge klok is daardoor uniek, en elk toestel herkent er start en stop aan. Een *ACK* is een laag niveau. Blijft SDA hoog, dan is het een *NACK*.

De adressen liggen *vast in de hardware* (datasheet). I2C is dus niet plug-and-play zoals USB, maar wel goedkoop. Hebben twee slaves hetzelfde adres (*collision*), dan antwoorden ze allebei tegelijk en is de gelezen data onbetrouwbaar.

=== Een frame aflezen <sec:i2c-oefening>

#figure(
  slide("L20-oefening.png", 11cm),
  caption: [Oefening: wat staat er op de blauwe lijn?],
) <fig:L20-oefening>

*Gevraagd:* wat wordt er verstuurd in @fig:L20-oefening?

*Oplossing:* lees SDA bij elke klokpuls waarop SCL hoog is, met het MSB eerst.

- *Device address:* 0101001 (7 bits)
- *R/W:* 1, dus lezen
- *ACK:* 0
- *Register address:* 00110010

Voor *hexadecimaal* (voorvoegsel `0x`) neem je vanaf rechts groepen van 4 bits met gewichten 8, 4, 2, 1. De waarden 10 tot 15 schrijf je a tot f. Zo is 010 1001 gelijk aan `0x29` en 0011 0010 aan `0x32`. Tel de R/W-bit niet bij het adres.

== PWM <sec:pwm>

Een Pi kan een pin alleen hoog of laag zetten, en toch wil je een motor op halve kracht laten draaien. *PWM* (*pulse width modulation*, ook *PDM*) hakt de spanning in pulsen en regelt zo het gemiddelde vermogen. De *duty cycle* $D$ is het deel van de periode $T$ dat de puls aan staat (@fig:L20-pwm-golf).

#figure(
  slide("L20-pwm-golf.png", 9cm, onder: 14pt, (18, 107, [$t_"aan"$ = pulse width, $T$ = wave period], schoolBlue)),
  caption: [Pulsbreedte en periode],
) <fig:L20-pwm-golf>

#frm(
  "Duty cycle",
  $D = t_"aan" / T quad quad overline(V) = D dot V$,
  [met $D$ de duty cycle [-], $t_"aan"$ de pulsbreedte [s], $T$ de periode [s], $overline(V)$ de gemiddelde spanning [V] en $V$ de pulsspanning [V].],
)

#wrap-figure(
  slide("L20-duty-cycles.png", 6cm),
  caption: [Duty cycles van 100 tot 0 % bij 5~V],
  label: <fig:L20-duty-cycles>,
  width: 6cm,
)[
  De schakelfrequentie ligt veel hoger dan wat de belasting kan volgen. Een motor reageert dus alleen op het gemiddelde: bij $V = 5 "V"$ en $D = 25 %$ is dat $0.25 dot 5 = 1.25 "V"$ (@fig:L20-duty-cycles). Een LED schakel je boven 2 à 3 kHz, anders zie je ze knipperen.

  Toepassingen zijn *DC-motoren*, *LED's* dimmen en *audio*. Bij de motor is het open lus: je regelt de spanning, niet het toerental.
]

=== Waarom PWM <sec:pwm-voordelen>

Het alternatief is een regelbare weerstand (potentiometer of MOSFET) als spanningsdeler. Die zet het overschot om in warmte, $P = I^2 (R_1 + R_2)$ (@fig:L20-pot-mosfet, links). Bij PWM is de schakelaar ofwel dicht (spanning erover $approx 0$) ofwel open (stroom 0), dus verliest hij bijna niets.

#figure(
  slide("L20-pot-mosfet.png", 10cm, onder: 16pt,
    (2, 107, [verlies in beide weerstanden], schoolRed), (62, 107, [als schakelaar: verlies vooral in $R_(1 b)$], schoolGreen)),
  caption: [Potentiometer (links) en MOSFET (rechts)],
) <fig:L20-pot-mosfet>

*Voordelen:*
- *Laag vermogensverbruik*
- *Ruisbestendig:* ruis middelt uit

*Nadelen:*
- *Elektromagnetische ruis:* spikes door de flanken en motorinductantie
- *Duurder:* 0.5 à 2 euro tegenover 0.1 à 0.2 euro

Die paar cent tellen alleen bij grote productievolumes.

== De interfaces vergeleken <sec:bussen>

*SPI* (_Serial Peripheral Interface_) is de concurrent van I2C. Het heeft vier draden: klok `SCLK`, data van master naar slave `MOSI`, data terug `MISO` en `SS` (_slave select_) die de slave kiest (@fig:L20-spi). *SSI* (_Synchronous Serial Interface_) heeft zes draden, met klok en data *differentieel* (plus en min), waardoor ruis wegvalt.

#figure(
  slide("L20-spi.png", 5.5cm, (104, 82, [eigen data-\ en selectlijnen], schoolOrange)),
  caption: [SPI: master met drie slaves],
) <fig:L20-spi>

#table(
  columns: (auto, auto, 1fr, 1fr),
  table.header[*Interface*][*Draden*][*Snelheid en kost*][*Typisch gebruik*],
  [*GPIO*], [1 per signaal], [1 bit, punt-tot-punt], [aan/uit-sensor],
  [*I2C*], [2 (SDA, SCL)], [niet de snelste, wel goedkoopste bus], [sensoren, LCD op het board],
  [*SPI*], [4], [sneller en duurder dan I2C], [meer data per tijd],
  [*SSI*], [6], [duurst, robuust tegen ruis], [industriële sensoren],
  [*PWM*], [1], [uitgang, gemiddelde spanning], [motor, LED, audio],
)

== Hardwarebibliotheken <sec:libraries>

Een bibliotheek maakt de bits op de bus voor je, inclusief ACK en stop. Hoe lager de laag, hoe meer controle en hoe meer je zelf moet weten. Als voorbeeld vraag je een temperatuur op door `0x2e` in register `0xf4` van toestel `0x77` te schrijven.

#table(
  columns: (auto, 1fr, 1fr),
  table.header[*Bibliotheek*][*Wat*][*Adressen*],
  [*MRAA*], [C/C++ met bindings voor Python, JavaScript en Java, voor veel platformen], [zelf meegeven],
  [*SMBUS2*], [puur Python, vervangt `python-smbus`, voor Linux], [zelf meegeven, in één commando],
  [*UPM*], [drivers voor veel sensoren en actuatoren, bovenop MRAA], [verborgen in de driver],
  [*Grove.py*], [Python voor de Grove-modules (meer dan 250), bouwt op o.a. MRAA en SMBUS2], [verborgen: enkel sensortype en poort],
)

Met Grove.py schrijf je dus alleen `DHT('11', 5).read()`. Dat is makkelijk en werkt op meerdere platformen, maar alleen voor ondersteunde modules.

== MQTT <sec:mqtt>

*MQTT* (*Message Queue Telemetry Transport*) is een *lichtgewicht*, event- en berichtgeoriënteerd protocol voor asynchrone communicatie over beperkte netwerken. IBM en Arcom maakten het in 1999 om oliepijpleidingen via satelliet te volgen, met weinig batterijverbruik en bandbreedte.

=== Waarom lichtgewicht <sec:mqtt-pakket>

Elk pakket heeft maar weinig vaste *overhead*, dus bytes die geen data zijn (@fig:L20-mqtt-pakket). De vaste header is 1 byte control header plus 1 tot 4 bytes packet length. Daarna volgen eventueel een variabele header en de *payload*. Met één lengtebyte kan een pakket tot 127 B dragen, met vier tot 256 MB. Het oorspronkelijke protocol heeft geen encryptie of foutcorrectie.

#figure(
  slide("L20-mqtt-pakket.png", 9cm, (3, 66, [samen 2 tot 5 bytes], schoolRed)),
  caption: [Structuur van een MQTT-pakket],
) <fig:L20-mqtt-pakket>

#examenbox[MQTT is *light weight* door de kleine overhead per pakket, niet door publish-subscribe, asynchrone werking of de broker.]

=== Publish-subscribe <sec:mqtt-broker>

De server is een *broker*. Een *publisher* (producer) stuurt een bericht op een *topic*, een virtueel kanaal, zodra er iets te melden is. De broker stuurt het door naar elke *subscriber* (consumer) van dat topic (@fig:L20-broker).

#figure(
  slide("L20-broker-topic.png", 7cm, (20, 22, [verdeelt per topic], schoolGreen)),
  caption: [Publisher, broker en twee subscribers],
) <fig:L20-broker>

Bij *client-server* (HTTP) vraagt een client telkens iets aan de server en wacht op het antwoord. Bij MQTT abonneer je je één keer en komen de berichten daarna vanzelf (@fig:L20-mqtt-http).

#figure(
  slide("L20-mqtt-http.png", 8cm, boven: 8pt,
    (10, -3, [broker duwt door], schoolGreen), (64, -3, [client moet vragen], schoolRed)),
  caption: [MQTT (links) tegenover HTTP (rechts)],
) <fig:L20-mqtt-http>

*Asynchroon* betekent dat zender en ontvanger losstaan in tijd, ruimte en synchronisatie. Ze hoeven niet tegelijk actief te zijn of elkaar te kennen, en één zender kan veel ontvangers bereiken. Er is dus geen garantie dat data op tijd aankomt. MQTT is daarom ongeschikt voor een *regelkring*, maar ideaal voor logging en *IoT*.

*IoT* (*Internet of Things*) verbindt toestellen met elektronica, software, sensoren en actuatoren in een netwerk. *IoE* (*Internet of Everything*) verbindt ook mensen, processen en data.

Examenvragen staan in @sec:ex-mc-interfacing.
