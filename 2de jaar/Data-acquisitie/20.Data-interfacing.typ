#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: ENKEL SLIDES: data_interfacing_short.pdf (52 p, praktijkgericht) | examenvragen (MQTT, E12, E13)

= Data-interfacing <ch:interfacing>

Data-interfacing verbindt de sensor met de software. In een typische meetketen meet een NTC een temperatuur. Een versterker en een ADC zetten het signaal om in een digitaal getal, dat een Raspberry Pi via I2C leest. De Pi kan de waarde daarna via I2C op een LCD tonen, met PWM het toerental $n$ van een motor volgens de temperatuur regelen of ze via MQTT naar een server sturen.

== Sensorinterfaces op de Raspberry Pi <sec:pi-interfaces>

Een *interface* is een gedeelde grens waarover twee of meer aparte onderdelen van een computersysteem informatie uitwisselen. Dat kunnen software, hardware, randapparaten, mensen of combinaties daarvan zijn. Voor sensoren heeft de Raspberry Pi de sensorbussen *GPIO*, *I2C* en *PWM*.

De software is in lagen opgebouwd. De toepassing spreekt een sensor-API aan en niet rechtstreeks de ADC-, I2C- of SPI-sensor. Door die abstractie hoeft de programmeur de details van de hardware niet te kennen.

#figure(
  image("assets/L20-lagen.png", width: 70%),
  caption: [Lagen van de interfacing op de Pi: user application, Grove.py, hardwarebibliotheken (MRAA, UPM, SMBUS2), de GPIO/I2C/PWM-hardware en de Grove-modules (slide 11).],
  label: <fig:L20-lagen>,
)

Een veelgebruikte opstelling is de *Grove Base kit* voor de Raspberry Pi. Daarop sluit je Grove-modules aan, zoals de temperatuur- en vochtigheidssensor in @sec:libraries.

=== GPIO <sec:gpio>

*GPIO* (general purpose input/output) is een pin zonder vooraf vastgelegde functie. In de software stel je in of de pin een ingang of een uitgang is. Je kunt de pin ook in- of uitschakelen. De toestand van de pin is hoog of laag.

#figure(
  image("assets/L20-gpio-modes.png", width: 85%),
  caption: [GPIO-modes: push-pull en open drain voor WRITE, input voor READ, en de pull-upweerstand (slide 13).],
  label: <fig:L20-gpio-modes>,
)

Een uitgang schrijft (WRITE) een waarde in push-pull of in open drain. Bij *push-pull* maakt een PMOS de pin actief hoog door hem met $V_"DD"$ te verbinden. Een NMOS maakt de pin actief laag door hem met de massa te verbinden. De uitgang levert zo zelf een 1 of een 0.

Bij *open drain* kan de pin alleen naar massa trekken. Het hoge niveau komt daarom van een externe *pull-upweerstand*. Een ingang leest (READ) de spanning op de pin.

== I2C <sec:i2c>

*I2C* is een databus waarmee meerdere toestellen over twee draden communiceren. Het protocol ontstond in de jaren 1980 en Philips gebruikte het voor het eerst in de MAB8400B-microcontroller. De bus ondersteunt *multi-master*-werking, dus er mogen meerdere masters op dezelfde bus zitten.

Een *databus* is een vereenvoudigde manier om veel toestellen met elkaar te laten communiceren. Ze lijkt op een snelweg, maar eigenlijk is het een gedeelde mand waarin bijvoorbeeld de CPU, het toetsenbord en het scherm data leggen en ophalen. De *bus master* is het programma dat het verkeer op de bus bestuurt. Het draait in de microprocessor of, meestal, in een aparte I/O-controller. Een *slave* is een toestel of programma dat antwoordt op een vraag van de master.

#figure(
  image("assets/L20-i2c-bus.png", width: 85%),
  caption: [I2C-bus met een master, drie slaves, SDA, SCL en twee pull-upweerstanden $R_p$ (slide 17).],
  label: <fig:L20-i2c-bus>,
)

I2C is *half duplex*, dus data kan in beide richtingen maar niet tegelijk. Bij simplex gaat de communicatie in slechts één richting. Full duplex laat beide richtingen tegelijk toe.

I2C gebruikt de lijn *SDA* voor de data en de lijn *SCL* voor de klok. SPI heeft ter vergelijking vier draden, namelijk SCLK, MOSI, MISO en SS.

=== Pull-upweerstanden <sec:i2c-pullup>

Een pull-upweerstand brengt een lijn hoog zodra niemand haar laag trekt. SDA en SCL hebben elk zo'n weerstand naar de voedingsspanning $V_"cc"$ nodig, omdat de uitgangen van de toestellen open drain zijn. Een toestel kan de lijn dus laag trekken, maar niet hoog duwen. Daardoor ontstaat er nooit kortsluiting tussen een toestel dat hoog duwt en een toestel dat laag trekt, ook niet met veel toestellen op de bus.

De stijgende flank ontstaat doordat de pull-upweerstand de buscapaciteit $C_"bus"$ oplaadt. Dat gebeurt met de tijdconstante $tau = R_p C_"bus"$, waardoor I2C trager is dan een bus met actieve uitgangen.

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

Hetzelfde principe werkt bij een knop tussen de ingangspin en de massa. Met de knop open vormen de pull-upweerstand $R_1$ en de ingangsweerstand $R_2$ een spanningsdeler. Omdat $R_2 >> R_1$ is, staat bijna de volledige voedingsspanning $V_"cc"$ op de pin. Met de knop dicht ligt de pin rechtstreeks aan de massa.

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

*PWM* (pulse width modulation), ook pulse duration modulation (PDM) genoemd, verlaagt het gemiddelde vermogen van een signaal door het in pulsen te hakken. Bredere pulsen houden het signaal langer hoog, waardoor de belasting meer vermogen krijgt. Met de Grove Base kit stuur je zo een DC-motor of LED's aan en maak je audiosignalen.

De duty cycle $D$ geeft aan welk deel van elke periode $T$ het signaal hoog is. Omdat het signaal de rest van de tijd nul is, schaalt de gemiddelde spanning $overline(V)$ evenredig met $D$.

#frm(
  "Duty cycle",
  $D = t_"aan" / T quad arrow.r.double quad overline(V) = D dot V$,
  [De duty cycle is de pulsbreedte gedeeld door de periode. Het gemiddelde is de duty cycle maal de piekspanning.],
)

met:
- $D$ --- duty cycle [-] (of in %)
- $t_"aan"$ --- pulsbreedte [s]
- $T$ --- periode van het signaal [s]
- $overline(V)$ --- gemiddelde spanning [V]
- $V$ --- spanning tijdens de puls [V]

#figure(
  image("assets/L20-duty-cycles.png", width: 70%),
  caption: [Signalen met duty cycle 100 %, 75 %, 50 %, 25 % en 0 % bij 5 V. 50 % is de ideale blokgolf (slide 29).],
  label: <fig:L20-duty-cycles>,
)

=== Waarom PWM <sec:pwm-voordelen>

PWM verbruikt weinig, omdat het geen vermogen $P$ hoeft te verstoken om de spanning te verlagen. Een lineaire regeling doet dat wel met een regelbare weerstand $R_(2 a)$ in serie met een vaste weerstand $R_(1 a)$. Beide weerstanden zetten dan vermogen om in warmte.

$ P = i^2 (R_(1 a) + R_(2 a)) $

Een PWM-schakelaar staat volledig aan of volledig uit. Aan staat er bijna geen spanning $U$ over de schakelaar en uit loopt er geen stroom $I$, waardoor het vermogen $P = U I$ in de schakelaar in beide standen bijna nul is. Tijdens een puls blijft dus enkel het vermogen in de weerstand $R_(1 b)$ achter de schakelaar over.

$ P = i^2 R_(1 b) $

met:
- $P$ --- opgenomen vermogen [W]
- $i$ --- stroom door de keten [A]
- $R_(1 a)$, $R_(1 b)$ --- vaste weerstand bij lineaire regeling en bij schakelen [$Omega$]
- $R_(2 a)$ --- regelbare weerstand [$Omega$]
- $U$ --- spanning over de schakelaar [V]
- $I$ --- stroom door de schakelaar [A]

PWM is ook goed bestand tegen ruis. Daar staat tegenover dat de steile pulsflanken elektromagnetische ruis (spikes) veroorzaken. De schakeling is bovendien duurder.

#examenvraag("oefenvraag E13", [Een PWM-signaal van 24 V met een duty cycle van 30 %. Wat is de gemiddelde spanning, en waarom is PWM efficiënter dan een lineaire regeling?],
  opties: (
    [7,2 V, de schakelaar staat altijd volledig aan of volledig uit, dus er is nauwelijks dissipatie],
    [7,2 V, het rendement is gelijk aan dat van een lineaire regeling],
    [16,8 V, PWM is niet efficiënter],
    [12 V, het gemiddelde is altijd de helft],
  ),
  juist: "A",
)[$overline(V) = D dot V = 0,3 times 24 = 7,2 "V"$. Bij "aan" is de spanning over de schakelaar bijna nul en bij "uit" is de stroom nul, dus er is in beide standen bijna geen verlies. Een lineaire regelaar laat het verschil $Delta V = V - overline(V) = 24 - 7,2 = 16,8 "V"$ over zichzelf vallen en zet dat om in warmte.
  - *B* beweert het tegenovergestelde van *A*.
  - *C* is $0,7 times 24$, de gemiddelde spanning bij 70 %.
  - *D* geldt alleen bij 50 %.]

== Hardwarebibliotheken <sec:libraries>

Een bibliotheek laat je de pinnen en bussen van de Pi aansturen vanuit een hogere programmeertaal. MRAA, SMBUS2 en UPM zijn hardwarebibliotheken. Grove.py is een toestelbibliotheek die daar bovenop ligt (@fig:L20-lagen).

=== MRAA <sec:mraa>

*MRAA* is een C/C++ bibliotheek met bindings naar Python, Javascript en Java. Ze geeft op verschillende platformen toegang tot de I/O via een gestructureerde en volwassen API. Ontwikkelaars en sensorfabrikanten kunnen hun sensoren en actuatoren daardoor makkelijker op de ondersteunde hardware aansluiten. Je bestuurt er een communicatieprotocol op laag niveau mee met een taal op hoog niveau.

```python
import mraa as m           # importeer de mraa-bibliotheek
x = m.I2c(0)               # initialiseer i2c bus 0
x.address(0x77)            # kies het slave-adres
x.writeReg(0xf4, 0x2e)     # schrijf 0x2e naar register 0xf4
```

Om de temperatuur te meten schrijft de code de waarde `0x2e` in het controleregister `0xf4` van de slave met adres `0x77`. In het hexadecimale stelsel staan de letters a tot f voor 10 tot 15, en elk cijfer komt overeen met 4 bits. Zo is `0xf4` gelijk aan 1111 0100 en `0x2e` aan 0010 1110. Het adres `0x77` is een 7-bit device address (111 0111), waar de R/W-bit achter komt.

=== SMBUS2 <sec:smbus2>

*SMBUS2* is een pure Python-implementatie van het pakket `python-smbus` en moet dat zonder aanpassingen kunnen vervangen. Ze gebruikt de i2c-structs en -unions sterker dan andere pure Python-implementaties. Daardoor biedt ze meer functies en is ze makkelijker uit te breiden.

```python
from smbus2 import SMBus
bus = SMBus(0)                          # open i2c bus 0
bus.write_byte_data(0x77, 0xf4, 0x2e)   # adres, register, data
```

=== UPM <sec:upm>

*UPM* is een bibliotheek met softwaredrivers voor veelgebruikte sensoren en actuatoren. De drivers spreken de hardware en de sensoren aan via de API's van MRAA. Ze heeft dezelfde voordelen als MRAA. Daarbovenop verbergt ze de hexadecimale adressen zoals `0x77`, `0xf4` en `0x2e`, omdat die in de driver vastliggen. Het voorbeeld leest een temperatuursensor op de analoge ingang 0.

```python
from upm import pyupm_temperature as upm
temp = upm.Temperature(0)    # sensor op AIO pin 0
T = temp.read()              # lees de temperatuur
del temp                     # geef de sensor vrij
```

=== Grove.py <sec:grove>

*Grove.py* is een Python-bibliotheek voor Grove-devices van Seeed Studio op embedded Linux. Ze steunt op hardwarebibliotheken zoals mraa, smbus2, rpi.gpio en rpi_ws281x. Net als UPM verbergt ze de adressen, waardoor ze makkelijk te gebruiken is. Het Grove-systeem is ook cross-platform, want het werkt met Arduino en met Raspberry Pi.

```python
from grove.grove_temperature_humidity_sensor import DHT
sensor = DHT('11', 5)          # DHT11 op poort D5
humi, temp = sensor.read()     # vochtigheid en temperatuur
```

== MQTT <sec:mqtt>

*MQTT* (Message Queue Telemetry Transport) is een lichtgewicht, event- en berichtgeoriënteerd protocol voor asynchrone communicatie tussen toestellen en externe systemen over netwerken met beperkte capaciteit. Op de Pi draait het als user application.

Andy Stanford-Clark (IBM) en Arlen Nipper (Arcom, nu Cirrus Link) bedachten MQTT in 1999. Ze zochten een protocol met minimaal batterijverlies en minimale bandbreedte om via satelliet met olieleidingen te communiceren.

=== Light weight <sec:mqtt-light>

Een MQTT-pakket heeft heel weinig overhead, waardoor een bericht weinig batterij en bandbreedte kost. De vaste header is altijd aanwezig. Ze bestaat uit een control header van 1 byte en een packet length van 1 tot 4 bytes, samen dus 2 tot 5 bytes.

Daarna kunnen een variable length header en een payload met de eigenlijke data volgen. Beide zijn niet altijd aanwezig, zo heeft een CONNACK-bericht geen payload. Met 1 byte packet length kan dit deel tot 127 B groot zijn en met 4 bytes tot 256 MB.

#figure(
  image("assets/L20-mqtt-pakket.png", width: 85%),
  caption: [MQTT-pakketstructuur met beperkte vaste overhead (slide 49).],
  label: <fig:L20-mqtt-pakket>,
)

=== Event- en berichtgeoriënteerd <sec:mqtt-broker>

MQTT werkt met een client-servermodel waarin de server een *broker* is. Een *publisher* stuurt een bericht naar de broker over een *topic*, een virtueel kanaal. Een *subscriber* abonneert zich bij de broker op een topic. De broker stuurt elk bericht door naar de subscribers van dat topic.

Een alternatief model is producer-consumer. Daarbij staat een blocking queue tussen de producers en de consumers.

#figure(
  image("assets/L20-mqtt-broker.png", width: 85%),
  caption: [MQTT-model met een broker tussen publishers en subscribers (slide 50).],
  label: <fig:L20-mqtt-broker>,
)

=== Asynchroon <sec:mqtt-async>

MQTT is asynchroon omdat het publish-subscribe gebruikt. Zender en ontvanger praten alleen met de broker, waardoor ze los van elkaar staan in synchroniciteit, tijd en ruimte. De publisher hoeft de ontvangers dus niet te kennen en niet op hen te wachten. Eén bericht kan zo ook meerdere ontvangers bereiken (one-to-many).

#figure(
  image("assets/L20-mqtt-async.png", width: 85%),
  caption: [Asynchrone communicatie via publish-subscribe, ontkoppeld in tijd, ruimte en synchroniciteit (slide 51).],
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
