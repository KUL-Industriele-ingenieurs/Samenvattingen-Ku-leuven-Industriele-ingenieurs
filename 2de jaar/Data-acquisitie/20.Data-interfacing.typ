#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: ENKEL SLIDES: data_interfacing_short.pdf (52 p, praktijkgericht) | examenvragen (MQTT, E12, E13)

= Data-interfacing <ch:interfacing>

Data-interfacing verbindt de sensor met de software. In een typische meetketen meet een NTC een temperatuur. Een versterker en een ADC zetten het signaal om in een digitaal getal, dat een Raspberry Pi via I2C leest. De Pi kan de waarde daarna via I2C op een LCD tonen, met PWM het toerental $n$ van een motor volgens de temperatuur regelen of ze via MQTT naar een server sturen.

== Sensorinterfaces op de Raspberry Pi <sec:pi-interfaces>

Een *interface* is een gedeelde grens waarover twee of meer aparte onderdelen van een computersysteem informatie uitwisselen. Dat kunnen software, hardware, randapparaten, mensen of combinaties daarvan zijn. Voor sensoren heeft de Raspberry Pi de sensorbussen *GPIO*, *I2C* en *PWM*.

De software is in vijf lagen opgebouwd (@fig:L20-lagen: toepassing, Grove.py, hardwarebibliotheken, hardwarebussen en Grove-modules), zodat de programmeur via een sensor-API werkt zonder lage-niveau hardwareadressen te moeten kennen.

#figure(
  image("assets/L20-lagen.png", width: 52%),
  caption: [Softwarelagen op de Raspberry Pi (slide 11)],
  label: <fig:L20-lagen>,
)

=== GPIO <sec:gpio>

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    *GPIO* (general purpose input/output) is de onderste digitale hardware-interface: een pin zonder vaste functie die je softwarematig instelt als in- of uitgang (hoog of laag, @fig:L20-gpio-modes). Een uitgang (WRITE) werkt in *push-pull* (PMOS duwt actief hoog naar $V_"DD"$, NMOS trekt actief laag naar massa) of in *open drain* (kan alleen naar massa trekken, een externe *pull-upweerstand* levert het hoge niveau). Open drain wordt gebruikt zodat meerdere apparaten één gedeelde lijn kunnen aansturen zonder dat er kortsluiting ontstaat wanneer het ene toestel hoog en het andere laag zou duwen. Een ingang (READ) leest de spanning op de pin.
  ],
  figure(
    image("assets/L20-gpio-modes.png", width: 95%),
    caption: [GPIO-modes: push-pull, open drain en input (slide 13)],
    label: <fig:L20-gpio-modes>,
  ),
)

== I2C <sec:i2c>

*I2C* (ontstaan in de jaren 1980 bij Philips, MAB8400B) is een *multi-master* databus over *twee draden* (*SDA* voor data en *SCL* voor de klok), tegenover vier draden bij SPI (SCLK, MOSI, MISO, SS). Een *databus* werkt als een gedeelde mand waarop een *bus master* het verkeer aanstuurt en *slaves* antwoorden. I2C is *half duplex*, dus communicatie in beide richtingen maar niet tegelijk (bij simplex maar één richting, bij full duplex beide tegelijk).

#figure(
  image("assets/L20-i2c-bus.png", width: 72%),
  caption: [I2C-bus met master, drie slaves, SDA, SCL en pull-upweerstanden $R_p$ (slide 17)],
  label: <fig:L20-i2c-bus>,
)

=== Pull-upweerstanden <sec:i2c-pullup>

Omdat alle I2C-toestellen *open-drain*-uitgangen hebben, kan geen enkel toestel de lijn actief hoog duwen en ontstaat er nooit kortsluiting tussen meerdere deelnemers. Twee *pull-upweerstanden* naar $V_"cc"$ brengen SDA en SCL hoog zodra niemand ze laag trekt. Ze laden de buscapaciteit $C_"bus"$ op, waardoor I2C trager is dan een bus met actieve uitgangen:

$ tau = R_p C_"bus" $

met:
- $tau$ --- tijdconstante van de stijgende flank [s]
- $R_p$ --- pull-upweerstand [$Omega$]
- $C_"bus"$ --- capaciteit van de bus [F]

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    // Zigzag-weerstand helpers
    let r-vert(x, yc, lbl, side: -1) = {
      let span = 0.65
      let y0 = yc - span / 2
      let pts = ((x, y0),)
      for i in range(6) {
        let sgn = if calc.rem(i, 2) == 0 { 1 } else { -1 }
        pts.push((x + 0.09 * sgn, y0 + (i + 0.5) * span / 6))
      }
      pts.push((x, y0 + span))
      for i in range(pts.len() - 1) {
        line(pts.at(i), pts.at(i + 1), stroke: 0.85pt + slate)
      }
      content((x + side * 0.42, yc), text(size: 7.5pt)[#lbl])
    }
    let r-horiz(xc, y, lbl) = {
      let span = 0.65
      let x0 = xc - span / 2
      let pts = ((x0, y),)
      for i in range(6) {
        let sgn = if calc.rem(i, 2) == 0 { 1 } else { -1 }
        pts.push((x0 + (i + 0.5) * span / 6, y + 0.09 * sgn))
      }
      pts.push((x0 + span, y))
      for i in range(pts.len() - 1) {
        line(pts.at(i), pts.at(i + 1), stroke: 0.85pt + slate)
      }
      content((xc, y - 0.3), text(size: 7.5pt)[#lbl])
    }
    let gnd(x, y) = {
      line((x - 0.2, y), (x + 0.2, y), stroke: 0.85pt + slate)
      line((x - 0.13, y - 0.09), (x + 0.13, y - 0.09), stroke: 0.75pt + slate)
      line((x - 0.06, y - 0.18), (x + 0.06, y - 0.18), stroke: 0.75pt + slate)
    }

    // === Links: knop met pull-up R1 en interne ingangsweerstand R2 in MCU ===
    content((2.35, 3.85), text(size: 8pt, weight: "bold", fill: schoolBlue)[Drukknop met pull-up ($R_2 >> R_1$)])
    content((1.8, 3.2), text(size: 8pt, weight: "bold")[$V_"cc"$])
    line((1.8, 2.95), (1.8, 2.6), stroke: 0.8pt + slate)
    r-vert(1.8, 2.28, $R_1$, side: -0.95)
    line((1.8, 1.95), (1.8, 1.5), stroke: 0.8pt + slate)
    circle((1.8, 1.5), radius: 0.05, fill: slate, stroke: none)

    // Knop links naar massa
    line((1.8, 1.5), (1.35, 1.5), stroke: 0.8pt + slate)
    line((1.35, 1.5), (0.85, 1.72), stroke: 0.9pt + schoolOrange)
    line((0.85, 1.5), (0.45, 1.5), (0.45, 0.75), stroke: 0.8pt + slate)
    gnd(0.45, 0.75)
    content((1.1, 1.92), text(size: 7pt)[Knop])

    // MCU behuizing rechts met R2 naar massa
    rect((2.45, 0.85), (4.45, 2.75), fill: schoolBlue.lighten(94%), stroke: 0.85pt + schoolBlue, radius: 0.1)
    content((3.45, 2.45), text(size: 8pt, weight: "bold")[MCU])
    line((1.8, 1.5), (2.8, 1.5), stroke: 0.8pt + schoolRed)
    circle((2.45, 1.5), radius: 0.055, fill: schoolRed, stroke: none)
    content((2.9, 1.85), text(size: 7pt)[input pin])
    r-horiz(3.12, 1.5, $R_2$)
    line((3.45, 1.5), (3.95, 1.5), (3.95, 0.55), stroke: 0.8pt + slate)
    gnd(3.95, 0.55)

    // === Rechts: I2C-bus met twee pull-upweerstanden naar V_cc ===
    let dx = 5.4
    content((dx + 3.25, 3.85), text(size: 8pt, weight: "bold", fill: schoolBlue)[I2C-bus met pull-upweerstanden])
    fig-blok((dx + 0.55, 2.35), (dx + 2.05, 3.05), text(size: 7.5pt)[MASTER], "mstr", kleur: schoolOrange, vul: schoolOrange.lighten(90%))

    // Buslijnen SDA en SCL
    line((dx + 0.35, 1.68), (dx + 6.3, 1.68), stroke: 0.85pt + slate)
    line((dx + 0.35, 1.25), (dx + 6.3, 1.25), stroke: 0.85pt + slate)
    content((dx + 0.05, 1.68), text(size: 7pt, weight: "bold")[SDA])
    content((dx + 0.05, 1.25), text(size: 7pt, weight: "bold")[SCL])

    // Master aansluitingen
    line((dx + 1.0, 2.35), (dx + 1.0, 1.68), stroke: 0.75pt + slate)
    line((dx + 1.6, 2.35), (dx + 1.6, 1.25), stroke: 0.75pt + slate)
    circle((dx + 1.0, 1.68), radius: 0.045, fill: slate, stroke: none)
    circle((dx + 1.6, 1.25), radius: 0.045, fill: slate, stroke: none)

    // Pull-up weerstanden naar V_cc
    line((dx + 3.45, 3.15), (dx + 5.15, 3.15), stroke: 0.85pt + slate)
    content((dx + 4.3, 3.42), text(size: 8pt, weight: "bold")[$V_"cc"$])
    line((dx + 3.85, 3.15), (dx + 3.85, 2.85), stroke: 0.8pt + slate)
    r-vert(3.85 + dx, 2.52, $R_p$, side: -0.9)
    line((dx + 3.85, 2.2), (dx + 3.85, 1.68), stroke: 0.8pt + slate)
    circle((dx + 3.85, 3.15), radius: 0.045, fill: slate, stroke: none)
    circle((dx + 3.85, 1.68), radius: 0.045, fill: slate, stroke: none)

    line((dx + 4.75, 3.15), (dx + 4.75, 2.85), stroke: 0.8pt + slate)
    r-vert(4.75 + dx, 2.52, $R_p$, side: 0.9)
    line((dx + 4.75, 2.2), (dx + 4.75, 1.25), stroke: 0.8pt + slate)
    circle((dx + 4.75, 3.15), radius: 0.045, fill: slate, stroke: none)
    circle((dx + 4.75, 1.25), radius: 0.045, fill: slate, stroke: none)

    // 3 slaves onderaan
    for (i, x0) in (0.95, 2.75, 4.55).enumerate() {
      fig-blok((dx + x0, 0.15), (dx + x0 + 1.4, 0.85), text(size: 7pt)[SLAVE \##(i + 1)], "sl" + str(i), kleur: schoolTeal, vul: schoolTeal.lighten(92%))
      line((dx + x0 + 0.45, 0.85), (dx + x0 + 0.45, 1.25), stroke: 0.75pt + slate)
      line((dx + x0 + 0.95, 0.85), (dx + x0 + 0.95, 1.68), stroke: 0.75pt + slate)
      circle((dx + x0 + 0.45, 1.25), radius: 0.045, fill: slate, stroke: none)
      circle((dx + x0 + 0.95, 1.68), radius: 0.045, fill: slate, stroke: none)
    }
  }),
  caption: [Pull-upweerstand bij een knop en bij de I2C-bus (slide 20).],
  label: <fig:L20-pullup>,
)

Los van I2C kom je een pull-upweerstand ook als apart voorbeeld tegen bij een drukknop tussen de ingangspin en de massa (@fig:L20-pullup, links). Zonder pull-upweerstand zou de ingangspin bij een open knop *zweven* (een ongedefinieerd spanningsniveau dat gevoelig is voor ruis). Met de knop open vormen de pull-upweerstand $R_1$ en de ingangsweerstand $R_2$ een spanningsdeler; omdat $R_2 >> R_1$ is, staat bijna de volledige voedingsspanning $V_"cc"$ op de pin. Met de knop dicht ligt de pin rechtstreeks aan de massa.

#frm(
  "Pull-upweerstand",
  $V_"input" = R_2 / (R_1 + R_2) V_"cc" approx V_"cc" quad "(knop open)" \ V_"input" = 0 quad "(knop dicht)"$,
  [Zonder druk op de knop leest de ingang hoog, met druk laag.],
)

met:
- $V_"input"$ --- spanning op de ingangspin [V]
- $V_"cc"$ --- voedingsspanning [V]
- $R_1$ --- pull-upweerstand [$Omega$]
- $R_2$ --- ingangsweerstand van de microcontroller [$Omega$]

=== Verloop van een transactie <sec:i2c-transactie>

Een transactie bestaat uit groepen van 8 bits, elk gevolgd door een bit waarmee de ontvanger bevestigt (*ACK*, acknowledge) of niet bevestigt (not acknowledge). De master begint met een start bit en sluit af met een stop condition van 1 bit.

De start condition ontstaat doordat SDA daalt terwijl SCL hoog is. Bij de stop condition stijgt SDA terwijl SCL hoog is. Tijdens de data blijft SDA stabiel zolang SCL hoog is, zodat de ontvanger de bit midden in de klokpuls kan lezen.

#figure(
  image("assets/L20-i2c-frame.png", width: 95%),
  caption: [I2C-frame: start, 7-bit device address met R/W, ACK, 8-bit register address, ACK, data, ACK, stop (slide 24).],
  label: <fig:L20-i2c-frame>,
)

#table(
  columns: (auto, auto, auto),
  table.header[*Stap*][*Verzender*][*Inhoud*],
  [1], [master], [start bit],
  [2], [master], [7-bit device address en R/W-bit],
  [3], [slave], [ACK],
  [4], [master], [8-bit internal register address],
  [5], [slave], [ACK],
  [6], [master of slave], [8 bits data],
  [7], [ontvanger van de data], [ACK],
  [8], [master], [stop condition],
)

Het device address kiest het toestel, zoals een gemeente in een postadres. Het internal register address kiest daarna de plaats binnen dat toestel, zoals de straat en het huisnummer. Het device address vind je in de platforminformatie en het registeradres in de datasheet van het toestel.

#oefening(title: "I2C-frame aflezen")[
  *Gegeven:* het blauwe signaal op SDA in @fig:L20-i2c-oplossing.

  *Gevraagd:* wat de master op de blauwe lijn verstuurt.

  *Oplossing:* lees de bits vanaf de MSB, telkens op een hoge klokpuls. De eerste 7 bits na de start condition vormen het device address $0101001$. De achtste bit is de R/W-bit. Die is $1$, dus de master wil *lezen*. Daarna bevestigt de slave met een ACK. De volgende 8 bits vormen het registeradres $00110010$.

  Voor de hexadecimale waarde splits je vanaf rechts in groepen van 4 bits $b_3 b_2 b_1 b_0$. Elke groep geeft één cijfer $h$.

  $ h = 8 b_3 + 4 b_2 + 2 b_1 + b_0 $

  Het device address bestaat uit de groepen $010$ en $1001$, met waarden $2$ en $8 + 1 = 9$. Dat geeft $29_"hex"$. Het registeradres bestaat uit $0011$ en $0010$, met waarden $2 + 1 = 3$ en $2$. Dat geeft $32_"hex"$.

  *Kerninzicht:* de eerste byte bevat 7 adresbits en 1 R/W-bit. Neem de R/W-bit dus niet mee in het adres.
]

#figure(
  image("assets/L20-i2c-oplossing.png", width: 85%),
  caption: [Oplossing van de oefening: device address $0101001$, read $= 1$, registeradres $00110010$ (slide 26).],
  label: <fig:L20-i2c-oplossing>,
)

== PWM <sec:pwm>

*PWM* (pulse width modulation, ook PDM) regelt het gemiddelde vermogen van een signaal door het in pulsen te hakken (bv. voor DC-motoren, LED's en audio). De *duty cycle* $D$ is de fractie van elke periode $T$ waarin het signaal hoog staat.

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    #frm(
      "Duty cycle",
      $D = t_"aan" / T quad arrow.r.double quad overline(V) = D dot V$,
      [Gemiddelde spanning is de duty cycle maal de piekspanning.],
    )
    met:
    - $D$, $t_"aan"$, $T$ --- duty cycle [-], pulsbreedte [s] en periode [s]
    - $overline(V)$, $V$ --- gemiddelde spanning en pulsspanning [V]
  ],
  figure(
    image("assets/L20-duty-cycles.png", width: 95%),
    caption: [Duty cycles van 100 % tot 0 % bij 5 V (slide 29)],
    label: <fig:L20-duty-cycles>,
  ),
)

=== Waarom PWM <sec:pwm-voordelen>

Bij een klassieke lineaire sturing werkt een regelweerstand (serietransistor) in serie met de belasting als een spanningsdeler: om de spanning over de belasting te verlagen, wordt het resterende vermogen als warmte in die serieweerstand opgestookt (directe stroomsturing met blijvend warmteverlies). Bij PWM schakelt de transistor daarentegen alleen tussen volledig aan (spanning over de schakelaar $U approx 0$) en volledig uit (stroom $I = 0$), eventueel gevolgd door een laagdoorlaatfilter; daardoor is het verlies $P = U I$ in de schakelaar bijna nul en neemt enkel de belasting vermogen op. PWM is dus zuinig en goed bestand tegen ruis, maar de steile schakelflanken wekken elektromagnetische ruis (spikes) op en de schakeling is duurder.

== Hardwarebibliotheken <sec:libraries>

Bibliotheken laten je pinnen en bussen vanuit Python of C aansturen zonder telkens ruwe hardware-instructies te schrijven (@fig:L20-lagen). Als concreet voorbeeld lezen we een BMP085-druksensor (die ook temperatuur meet) uit via I2C: volgens zijn datasheet heeft die sensor slave-adres `0x77` en start je een meting door commando `0x2e` naar controleregister `0xf4` te schrijven.

#table(
  columns: (auto, auto, 1fr, 1fr),
  table.header([*Bibliotheek*], [*Laag*], [*Kenmerken*], [*Abstractie van adressen*]),
  [*MRAA*], [HW-lib], [C/C++ met Python/JS/Java-bindings, gestructureerde en volwassen low-level I/O-API], [geen: je geeft zelf slave-adres en register mee (`0x77`, `0xf4`, `0x2e`)],
  [*SMBUS2*], [HW-lib], [pure Python drop-in vervanger voor `python-smbus` met volledige I2C-structs/unions], [geen: je schrijft zelf bytes naar `0x77`, `0xf4`, `0x2e`],
  [*UPM*], [HW-lib], [sensordrivers bovenop MRAA-API's], [wel: hex-adressen zitten verborgen in de driver (`upm.Temperature(0)`)],
  [*Grove.py*], [Device-lib], [Python-bibliotheek voor Seeed Studio Grove-modules (bovenop MRAA/SMBUS2/RPi.GPIO), cross-platform (Arduino en Pi)], [wel: adres- en protocolstappen zitten verborgen (`DHT('11', 5).read()`)],
)

In lage-niveau code (MRAA en SMBUS2) stuur je die BMP085-adressen en registers in hexadecimale vorm rechtstreeks zelf mee (zoals uitgelegd in @sec:i2c-transactie). Hoge-niveau drivers (UPM en Grove.py) verbergen die adressen:

```python
# Low-level (MRAA / SMBUS2): adressen zelf meegeven
x = m.I2c(0); x.address(0x77); x.writeReg(0xf4, 0x2e)   # MRAA
SMBus(0).write_byte_data(0x77, 0xf4, 0x2e)              # SMBUS2
# High-level (UPM / Grove.py): adressen verborgen in driver
T = upm.Temperature(0).read()                           # UPM op AIO 0
humi, temp = DHT('11', 5).read()                        # Grove.py op D5
```

== MQTT <sec:mqtt>

MQTT (*Message Queue Telemetry Transport*) werd in 1999 bedacht door Andy Stanford-Clark (IBM) en Arlen Nipper (Arcom/Cirrus Link) om met minimaal batterijverlies en bandbreedte via satelliet olieleidingen uit te lezen. Het is een lichtgewicht, event- en berichtgeoriënteerd protocol voor asynchrone communicatie over beperkte netwerken.

- *Light weight:* een MQTT-pakket heeft minimale vaste overhead: een vaste header van $2$ tot $5$ bytes ($1$ byte control header + $1$ tot $4$ bytes packet length). De optionele variabele header en payload (bv. afwezig bij CONNACK) gaan van $127 "B"$ (1 byte lengteveld) tot $256 "MB"$ (4 bytes).
- *Event- en berichtgeoriënteerd:* client-servermodel waarin de server een *broker* is. Een *publisher* stuurt een bericht op een *topic* (virtueel kanaal) en de broker stuurt het door naar elke *subscriber* op dat topic (alternatief model: producer--consumer met een blocking queue).
- *Asynchroon:* door publish--subscribe staan zender en ontvanger volledig los in tijd, ruimte en synchroniciteit (geen direct wachten, en one-to-many mogelijk).

#grid(
  columns: (1fr, 1fr),
  gutter: 0.9em,
  align: horizon,
  figure(
    image("assets/L20-mqtt-pakket.png", width: 98%),
    caption: [MQTT-pakket met kleine overhead (slide 49)],
    label: <fig:L20-mqtt-pakket>,
  ),
  figure(
    image("assets/L20-mqtt-broker.png", width: 98%),
    caption: [Broker tussen publishers en subscribers (slide 50)],
    label: <fig:L20-mqtt-broker>,
  ),
)

#figure(
  image("assets/L20-mqtt-async.png", width: 8.5cm),
  caption: [Asynchroon publish--subscribe (slide 51)],
  label: <fig:L20-mqtt-async>,
)

#examenvraag("23-24 vraag 7 / 25-26 vraag 1 / voorbeeldexamen vraag 8", [MQTT wordt omschreven als "light weight" omdat ...],
  opties: (
    [de overhead in het datapakket veel kleiner is dan bij andere protocollen],
    [publish-subscribe zorgt voor een beperkt aantal datapakketten],
    [een asynchrone datastroom een beperkte impact op het netwerk heeft],
    [een broker slechts een beperkte impact op het netwerk heeft],
  ),
  juist: "A",
)["Light weight" slaat op het formaat van het pakket, want de vaste header is maar enkele bytes groot. B, C en D gaan over het aantal pakketten of de netwerkbelasting en verklaren de term niet.]

De andere vragen over interfacing staan in @ch:examenvragen.
