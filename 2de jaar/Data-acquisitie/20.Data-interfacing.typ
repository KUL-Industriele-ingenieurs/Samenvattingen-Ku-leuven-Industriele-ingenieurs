#import "../../school-template.typ": *

// BRON: ENKEL SLIDES: data_interfacing_short.pdf (52 p, praktijkgericht) | examenvragen (MQTT, E12, E13)

= Data-interfacing <ch:interfacing>

Data-interfacing verbindt de sensor met de software. In een typische meetketen meet een NTC een temperatuur en levert de sensorschakeling een spanning op. Een versterker en een ADC zetten die spanning om in een digitaal getal. De Raspberry Pi leest dat getal uit via I2C. Daarna toont de Pi de waarde op een LCD of stuurt hij een motor met PWM op toerental $n$. De Pi kan de waarde ook via MQTT naar een server sturen.

== Sensorinterfaces op de Raspberry Pi <sec:pi-interfaces>


Een *interface* is een gedeelde grens waarover twee of meer onderdelen van een computersysteem informatie uitwisselen. Die onderdelen zijn software, hardware, randapparaten, mensen of combinaties daarvan. Voor sensoren gebruikt de Raspberry Pi drie interfaces: *GPIO*-pinnen, de *I2C*-bus en *PWM*-uitgangen.

Het volledige systeem bestaat uit vijf lagen (@fig:L20-lagen): de toepassing (*user application*), Grove.py, de hardwarebibliotheken (*HW Lib*), de hardware-interfaces (*GPIO/I2C/PWM*) en de Grove-modules. Daardoor werkt de programmeur via een sensor-API zonder lage-niveau hardwareadressen te moeten kennen.

#figure(
  image("assets/L20-lagen.png", width: 8.5cm),
  caption: [Softwarelagen op de Raspberry Pi],
  label: <fig:L20-lagen>,
)

=== GPIO <sec:gpio>

*GPIO* (*general purpose input/output*) is een digitale pin zonder vaste functie. Je schakelt de pin softwarematig in of uit en kiest of ze ingang of uitgang is (@fig:L20-gpio-modes). Een uitgang (*WRITE*) werkt in *push-pull* of in *open drain*. Bij push-pull duwt een PMOS de pin hoog naar voedingsspanning $V_"DD"$ en trekt een NMOS haar laag naar de ground. Als bij push-pull het ene toestel de lijn hoog trekt naar $V_"DD"$ terwijl een ander toestel ze tegelijk naar de ground trekt, ontstaat een kortsluiting. Bij open drain trekt de pin alleen naar de ground, terwijl een externe *pull-upweerstand* het hoge niveau levert. Daardoor kunnen meerdere toestellen één gedeelde lijn delen zonder kortsluiting tussen hoog en laag. Een ingang (*READ*) leest een hoog of laag niveau op de pin.

#figure(
  image("assets/L20-gpio-pin.png", width: 85%),
  caption: [Opbouw van een GPIO-pin met input driver en output driver],
  label: <fig:L20-gpio-modes>,
)

#figure(
  image("assets/L20-gpio-drivers.png", width: 75%),
  caption: [Open drain met pull-upweerstand (boven) en push-pull (onder)],
)

Een *pull-upweerstand* zie je bijvoorbeeld bij een drukknop tussen de ingangspin en de ground (@fig:L20-pullup, links). Zonder pull-upweerstand zweeft een open knop op een onbepaalde spanning, wat gevoelig is voor ruis. Als de knop open is, vormen de pull-upweerstand $R_1$ en de ingangsweerstand $R_2$ samen een spanningsdeler. Omdat de ingangsweerstand $R_2 >> R_1$ is, staat bijna de hele voedingsspanning $V_"cc"$ op de pin. Als de knop dicht is, ligt de pin rechtstreeks aan de ground.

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

    // Knop links naar ground
    line((1.8, 1.5), (1.35, 1.5), stroke: 0.8pt + slate)
    line((1.35, 1.5), (0.85, 1.72), stroke: 0.9pt + schoolOrange)
    line((0.85, 1.5), (0.45, 1.5), (0.45, 0.75), stroke: 0.8pt + slate)
    gnd(0.45, 0.75)
    content((1.1, 1.92), text(size: 7pt)[Knop])

    // MCU behuizing rechts met R2 naar ground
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
    fig-blok(
      (dx + 0.55, 2.35),
      (dx + 2.05, 3.05),
      text(size: 7.5pt)[MASTER],
      "mstr",
      kleur: schoolOrange,
      vul: schoolOrange.lighten(90%),
    )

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
      fig-blok(
        (dx + x0, 0.15),
        (dx + x0 + 1.4, 0.85),
        text(size: 7pt)[SLAVE \##(i + 1)],
        "sl" + str(i),
        kleur: schoolTeal,
        vul: schoolTeal.lighten(92%),
      )
      line((dx + x0 + 0.45, 0.85), (dx + x0 + 0.45, 1.25), stroke: 0.75pt + slate)
      line((dx + x0 + 0.95, 0.85), (dx + x0 + 0.95, 1.68), stroke: 0.75pt + slate)
      circle((dx + x0 + 0.45, 1.25), radius: 0.045, fill: slate, stroke: none)
      circle((dx + x0 + 0.95, 1.68), radius: 0.045, fill: slate, stroke: none)
    }
  }),
  caption: [Pull-upweerstand bij een knop en bij de I2C-bus.],
  label: <fig:L20-pullup>,
)

== PWM <sec:pwm>

*PWM* (*pulse width modulation*, ook *PDM*, *pulse duration modulation*) regelt het gemiddelde vermogen van een elektrisch signaal door het in pulsen te hakken. Je gebruikt PWM bijvoorbeeld voor DC-motoren, LED's en audio. De *duty cycle* $D$ is de fractie van elke periode $T$ waarin de puls aan staat (@fig:L20-duty-cycles).

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    #frm(
      "Duty cycle",
      $D = t_"aan" / T quad arrow.r.double quad overline(V) = D dot V$,
      [Gemiddelde spanning $overline(V)$ is duty cycle $D$ maal piekspanning $V$.],
    )
    met:
    - $D$, $t_"aan"$, $T$ --- duty cycle [-], pulsbreedte [s] en periode [s]
    - $overline(V)$, $V$ --- gemiddelde spanning en pulsspanning [V]
  ],
  figure(
    image("assets/L20-duty-cycles.png", width: 95%),
    caption: [Duty cycles van 100 % tot 0 % bij 5 V],
    label: <fig:L20-duty-cycles>,
  ),
)

=== Waarom PWM <sec:pwm-voordelen>

Bij een klassieke lineaire regeling staat een regelweerstand of serietransistor in serie met de belasting als spanningsdeler. Om de spanning op de belasting te verlagen, zet dat regelelement het overige vermogen om in warmte. Bij PWM schakelt de transistor alleen tussen volledig aan en volledig uit, eventueel gevolgd door een laagdoorlaatfilter om de pulsen uit te middelen. Als de schakelaar aan staat, is de schakelaarspanning $U approx 0$. Als de schakelaar uit staat, is de stroom $I = 0$. Daardoor is het verliesvermogen $P = U I$ in de schakelaar bijna nul en gaat bijna alle energie naar de belasting. PWM verbruikt dus weinig vermogen en weerstaat ruis goed, maar de steile schakelflanken veroorzaken elektromagnetische ruis (spikes) en verhogen de kostprijs (een PWM-sturing vraagt meer componenten dan een eenvoudige regelweerstand of transistor).

== I2C <sec:i2c>

*I2C* ontstond in de jaren 1980 bij Philips en is een *multi-master* databus (meerdere masters kunnen om beurt de bus aansturen) over *twee draden* (*SDA* voor seriële data en *SCL* voor de seriële klok, @fig:L20-i2c-bus). *Serial Peripheral Interface* (*SPI*) gebruikt daarentegen vier draden: SCLK voor de klok, MOSI (*Master Out Slave In*) van master naar slave, MISO (*Master In Slave Out*) van slave naar master en SS (*Slave Select*) om een slave te kiezen. Op zo'n *databus* delen alle toestellen dezelfde draden om met elkaar te communiceren. De *bus master* stuurt het verkeer op de bus aan, terwijl *bus slaves* antwoorden op een verzoek. I2C werkt *half duplex*: communicatie gaat in beide richtingen, maar nooit tegelijkertijd (bij *simplex* één richting, bij *full duplex* beide tegelijk).

#figure(
  image("assets/L20-i2c-bus.png", width: 72%),
  caption: [I2C-bus met master, drie slaves, SDA, SCL en pull-upweerstanden $R_p$],
  label: <fig:L20-i2c-bus>,
)

=== Pull-upweerstanden <sec:i2c-pullup>

Omdat alle I2C-toestellen *open-drainuitgangen* hebben, kan geen enkel toestel de lijn actief hoog duwen. Daardoor ontstaat er nooit kortsluiting tussen deelnemers. Twee *pull-upweerstanden* $R_p$ naar voedingsspanning $V_"cc"$ trekken SDA en SCL hoog zodra niemand ze laag trekt. De stijgende flank verloopt daardoor niet actief via een transistor, maar via $R_p$ die buscapaciteit $C_"bus"$ oplaadt. Dat beperkt de maximale kloksnelheid, waardoor I2C trager is dan een bus met actieve uitgangen.

$ tau = R_p C_"bus" $

met:
- $tau$ --- tijdconstante van de stijgende flank [s]
- $R_p$ --- pull-upweerstand [$Omega$]
- $C_"bus"$ --- capaciteit van de bus [F]

@fig:L20-pullup (rechts) toont beide weerstanden op de bus.

=== Verloop van een transactie <sec:i2c-transactie>

Een transactie bestaat uit groepen van 8 bits. Na elke groep stuurt de ontvanger een *ACK*-bit (*acknowledge*) om te bevestigen, of een *NACK* bij een fout. De master begint elke transactie met een *start condition* en eindigt ze met een *stop condition* (@fig:L20-i2c-opbouw, @fig:L20-i2c-frame).

De start condition ontstaat als SDA daalt terwijl kloklijn SCL hoog is. De stop condition ontstaat als SDA stijgt terwijl kloklijn SCL hoog is. Tijdens de databits blijft SDA stabiel zolang kloklijn SCL hoog is, zodat de ontvanger elke bit midden in de klokpuls leest.

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    let w = 0.56
    let cel(i, t, kleur) = {
      rect((i * w, 0), ((i + 1) * w, 0.6), fill: kleur.lighten(75%), stroke: 0.6pt + kleur)
      content(((i + 0.5) * w, 0.3), text(size: 7pt, weight: "bold", t))
    }
    let groep(a, b, t) = {
      line(
        (a * w + 0.05, -0.1),
        (a * w + 0.05, -0.22),
        (b * w - 0.05, -0.22),
        (b * w - 0.05, -0.1),
        stroke: 0.6pt + slate,
      )
      content(((a + b) / 2 * w, -0.5), text(size: 7.5pt, t))
    }
    let rij = (
      "S",
      "A6",
      "A5",
      "A4",
      "A3",
      "A2",
      "A1",
      "A0",
      "R/W",
      "A",
      "B7",
      "B6",
      "B5",
      "B4",
      "B3",
      "B2",
      "B1",
      "B0",
      "A",
      "D7",
      "D6",
      "D5",
      "D4",
      "D3",
      "D2",
      "D1",
      "D0",
      "A",
      "P",
    )
    for (i, t) in rij.enumerate() {
      let kleur = if t == "S" or t == "P" { schoolGreen } else if t == "A" { slate } else if i < 9 {
        deepblue
      } else if i < 19 { schoolBlue } else { schoolOrange }
      cel(i, t, kleur)
    }
    groep(0, 1, [start])
    groep(1, 9, [device (slave) address])
    groep(9, 10, [ACK])
    groep(10, 18, [internal register address])
    groep(19, 27, [data])
    groep(28, 29, [stop])
  }),
  caption: [Opbouw van een I2C-frame: S = start, A = ACK, P = stop],
  label: <fig:L20-i2c-opbouw>,
)

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    let w = 0.55
    let x0 = 1.2
    let x(i) = x0 + i * w
    let st = 0.9pt + black
    let t = 0.07
    // klok
    let scl = ((0, 0.7), (x0 - 0.2, 0.7), (x0 - 0.12, 0))
    for i in range(27) { scl += ((x(i) + 0.13, 0), (x(i) + 0.19, 0.7), (x(i) + 0.38, 0.7), (x(i) + 0.44, 0)) }
    scl += ((x(27) + 0.1, 0), (x(27) + 0.18, 0.7), (x(27) + 1.0, 0.7))
    line(..scl, stroke: st)
    // data: beide niveaus
    line((0, 1.9), (x0 - 0.55, 1.9), (x0 - 0.45, 1.1), (x0 - t, 1.1), stroke: st)
    for i in range(27) {
      let a = x(i)
      let b = x(i + 1)
      line((a - t, 1.1), (a + t, 1.9), (b - t, 1.9), (b + t, 1.1), stroke: st)
      line((a - t, 1.9), (a + t, 1.1), (b - t, 1.1), (b + t, 1.9), stroke: st)
    }
    line((x(27) + t, 1.1), (x(27) + 0.45, 1.1), (x(27) + 0.55, 1.9), (x(27) + 1.0, 1.9), stroke: st)
    for (i, l) in ((0, "MSB"), (6, "LSB"), (7, "R/W"), (8, "ACK"), (17, "ACK"), (26, "ACK")) {
      rect((x(i) + 0.05, 1.25), (x(i + 1) - 0.05, 1.75), fill: white, stroke: none)
      content((x(i) + w / 2, 1.5), text(size: 6pt, weight: "bold", l))
    }
    content((-0.4, 1.5), text(weight: "bold")[SDA])
    content((-0.4, 0.35), text(weight: "bold")[SCL])
    let groep(a, b, l) = {
      line((x(a) + 0.05, 2.05), (x(a) + 0.05, 2.2), (x(b) - 0.05, 2.2), (x(b) - 0.05, 2.05), stroke: 0.6pt + slate)
      content((x((a + b) / 2), 2.45), text(size: 7.5pt, l))
    }
    groep(0, 7, [7-bit device address])
    groep(9, 17, [8-bit register address])
    groep(18, 26, [data])
    fig-pijl-lijn((x(7.5), 2.8), (x(7.5), 1.95), dubbel: false)
    content((x(7.1), 3.0), text(size: 7.5pt)[R/W])
    fig-pijl-lijn((x(8.5), 2.8), (x(8.5), 1.95), dubbel: false)
    content((x(9.4), 3.0), text(size: 7.5pt)[ACK / NACK])
    for (a, l) in ((x0 - 0.75, [start]), (x(27) + 0.15, [stop])) {
      rect((a, -0.15), (a + 0.65, 2.05), stroke: (paint: schoolOrange, thickness: 0.8pt, dash: "dashed"))
      content((a + 0.32, 2.35), text(size: 7.5pt, l))
    }
  }),
  caption: [I2C-frame op SDA en SCL: start, device address met R/W, ACK, register address, ACK, data, ACK, stop],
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

De tabel geeft de volgorde bij *schrijven*, met R/W $= 0$. Wil de master een register *lezen*, dan moet hij eerst nog altijd dat registeradres schrijven. Daarom bestaat lezen uit twee delen:

+ start condition, device address met R/W $= 0$, registeradres
+ een nieuwe start condition (_repeated start_), device address met R/W $= 1$, data van de slave, NACK (de master geeft zo aan dat hij geen verdere bytes verwacht) en stop condition

Het *device address* kiest het toestel op de bus, zoals een gemeente in een postadres. Het *internal register address* kiest de plaats binnen dat toestel, zoals straat en huisnummer. Je vindt het device address in de platforminformatie en het registeradres in de datasheet van de sensor.

#oefening(title: "I2C-frame aflezen")[
  *Gegeven:* het blauwe signaal op datalijn SDA in @fig:L20-i2c-oplossing.

  *Gevraagd:* wat er op de blauwe lijn verstuurd wordt.

  *Oplossing:*
  Lees elke bit vanaf het MSB op het moment dat kloklijn SCL hoog is. De eerste 7 bits na de start condition vormen het device address $0101001$. De achtste bit is de R/W-bit. Omdat die $1$ is, wil de master *lezen*. Daarna bevestigt de slave met een ACK. Bij lezen stuurt de slave daarna de data, dus de volgende 8 bits zijn de databyte $00110010$.

  Om naar hexadecimaal om te zetten, splits je vanaf rechts in groepen van 4 bits $b_3 b_2 b_1 b_0$. Elke groep geeft één hexadecimaal cijfer $h$.

  $ h = 8 b_3 + 4 b_2 + 2 b_1 + b_0 $

  met:
  - $h$ --- hexadecimaal cijfer (0--9, A--F) [-]
  - $b_3 b_2 b_1 b_0$ --- vier opeenvolgende bits, met $b_3$ het MSB [-]

  Het device address heeft de groepen $0010$ (links aangevuld met een nul) en $1001$, met waarden $2$ en $8 + 1 = 9$. Dat geeft $29_"hex"$. De databyte bestaat uit $0011$ en $0010$, met waarden $2 + 1 = 3$ en $2$. Dat geeft $32_"hex"$.

  *Kerninzicht:* de eerste byte bevat 7 adresbits en 1 R/W-bit, dus tel de R/W-bit niet mee bij het adres.
]

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    let w = 0.82
    let x0 = 1.2
    let x(i) = x0 + i * w
    let st = 0.9pt + black
    let t = 0.08
    let scl = ((0, 0.7), (x0 - 0.2, 0.7), (x0 - 0.12, 0))
    for i in range(18) { scl += ((x(i) + 0.2, 0), (x(i) + 0.27, 0.7), (x(i) + 0.55, 0.7), (x(i) + 0.62, 0)) }
    scl.push((x(18), 0))
    line(..scl, stroke: st)
    let bits = "010100110" + "00110010"
    let sda = ((0, 1.9), (x0 - 0.55, 1.9), (x0 - 0.45, 1.1))
    for (i, b) in bits.clusters().enumerate() {
      let y = if b == "1" { 1.9 } else { 1.1 }
      sda.push((x(i) + t, y))
      sda.push((x(i + 1) - t, y))
    }
    line(..sda, stroke: 1.5pt + schoolBlue)
    for (i, b) in bits.clusters().enumerate() {
      line((x(i) + 0.41, 0), (x(i) + 0.41, 2.1), stroke: (paint: slate.lighten(40%), thickness: 0.5pt, dash: "dotted"))
      content((x(i) + w / 2, 2.35), text(
        weight: "bold",
        fill: if i == 8 { slate } else if i == 7 { schoolOrange } else { schoolBlue },
        if i == 8 [A] else { b },
      ))
    }
    content((-0.4, 1.5), text(weight: "bold")[SDA])
    content((-0.4, 0.35), text(weight: "bold")[SCL])
    rect((x0 - 0.75, -0.15), (x0 - 0.08, 2.05), stroke: (paint: schoolOrange, thickness: 0.8pt, dash: "dashed"))
    content((x0 - 0.42, 2.35), text(size: 7.5pt)[start])
    for (a, b, l) in ((0, 7, [7-bit device address]), (7, 8, [R/W]), (8, 9, [ACK]), (9, 17, [8-bit data])) {
      line((x(a) + 0.05, 2.65), (x(a) + 0.05, 2.8), (x(b) - 0.05, 2.8), (x(b) - 0.05, 2.65), stroke: 0.6pt + slate)
      content((x((a + b) / 2), 3.05), text(size: 7.5pt, l))
    }
  }),
  caption: [Oplossing van de oefening: device address $0101001$, read $= 1$, databyte $00110010$],
  label: <fig:L20-i2c-oplossing>,
)

== Hardwarebibliotheken <sec:libraries>

Bibliotheken sturen pinnen en bussen aan vanuit Python of C zonder dat je lage-niveau hardware-instructies moet schrijven (@fig:L20-lagen). Als voorbeeld lezen we een BMP085-druksensor uit via I2C. Volgens zijn datasheet heeft de sensor slave-adres `0x77` en start je een meting door commando `0x2e` naar controleregister `0xf4` te schrijven.

#table(
  columns: (auto, auto, 1fr, 1fr),
  table.header([*Bibliotheek*], [*Laag*], [*Kenmerken*], [*Abstractie van adressen*]),
  [*MRAA*],
  [HW-lib],
  [C/C++ met Python/JS/Java-bindings, gestructureerde low-level I/O-API],
  [geen: je geeft zelf slave-adres en register mee (`0x77`, `0xf4`, `0x2e`)],

  [*SMBUS2*],
  [HW-lib],
  [pure Python-vervanger voor `python-smbus`],
  [geen: je schrijft zelf bytes naar `0x77`, `0xf4`, `0x2e`],

  [*UPM*],
  [HW-lib],
  [sensordrivers bovenop MRAA-API's],
  [wel: hex-adressen zitten verborgen in de driver (`upm.Temperature(0)`)],

  [*Grove.py*],
  [Device-lib],
  [Python-bibliotheek voor Seeed Studio Grove-modules op Arduino en Pi],
  [wel: adres- en protocolstappen zitten verborgen (`DHT('11', 5).read()`)],
)

In lage-niveau code (MRAA en SMBUS2) geef je de hexadecimale adressen van de BMP085 zelf mee (@sec:i2c-transactie). Drivers op een hoger abstractieniveau (UPM en Grove.py) verbergen zulke details. Hun voorbeelden hieronder gebruiken andere sensoren zonder I2C: een analoge temperatuursensor op ingang AIO 0 en een DHT11 op pin D5.

```python
# Low-level (MRAA / SMBUS2): adressen zelf meegeven
x = m.I2c(0); x.address(0x77); x.writeReg(0xf4, 0x2e)   # MRAA
SMBus(0).write_byte_data(0x77, 0xf4, 0x2e)              # SMBUS2
# High-level (UPM / Grove.py): adressen verborgen in driver
T = upm.Temperature(0).read()                           # UPM op AIO 0
humi, temp = DHT('11', 5).read()                        # Grove.py op D5
```

== MQTT <sec:mqtt>

*MQTT* (*Message Queue Telemetry Transport*) is een lichtgewicht protocol voor asynchrone communicatie over beperkte netwerken. Andy Stanford-Clark (IBM) en Arlen Nipper (Arcom) bedachten het in 1999 voor olieleidingen via satelliet. Het protocol moest werken met minimaal batterijverlies en minimale bandbreedte.

- *Light weight:* elk datapakket heeft weinig vaste overhead (@fig:L20-mqtt-pakket). De vaste header telt maar $2$ tot $5$ bytes ($1$ byte control header en $1$ tot $4$ bytes packet length). Daarachter volgt de payload. Hoe groot die mag zijn, hangt af van het lengteveld: met $1$ byte tot $127 "B"$, met $4$ bytes tot $256 "MB"$.
#figure(
  image("assets/L20-mqtt-pakket.png", width: 9.5cm),
  caption: [MQTT-pakket met kleine overhead],
  label: <fig:L20-mqtt-pakket>,
)

- *Event- en berichtgeoriënteerd:* via een client-servermodel werkt de server als *broker* (@fig:L20-mqtt-broker). Een *publisher* stuurt een bericht op een *topic* (virtueel kanaal), waarna de broker het doorstuurt naar elke *subscriber* op dat topic.
#figure(
  image("assets/L20-mqtt-broker.png", width: 10.5cm),
  caption: [Broker tussen publishers en subscribers],
  label: <fig:L20-mqtt-broker>,
)

- *Asynchroon publish--subscribe:* zender en ontvanger staan volledig los in tijd, ruimte en synchroniciteit (ze hoeven elkaars netwerkadres niet te kennen, niet tegelijk actief te zijn en niet op elkaar te wachten), en één zender kan tegelijk aan vele ontvangers leveren (@fig:L20-mqtt-async).
#figure(
  image("assets/L20-mqtt-async.png", width: 8.5cm),
  caption: [Asynchroon publish--subscribe],
  label: <fig:L20-mqtt-async>,
)

#examenbox[Valkuil: MQTT heet *light weight* door de kleine vaste pakketheader ($2$--$5$ bytes), niet door publish--subscribe of het aantal berichten. Oefenvraag: zie @sec:ex-mc-interfacing.]

De andere vragen over interfacing staan in @ch:examenvragen.
