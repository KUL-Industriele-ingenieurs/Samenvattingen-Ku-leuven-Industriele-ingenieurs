#import "../../school-template.typ": *

// BRON: Slides/18.data_interfacing_short | transcript Eng 12 | transcript NL 6 | examenvragen (MQTT, E12, E13)

= Data-interfacing <ch:interfacing>

Data-interfacing is het doorgeven van de meetwaarde tussen de blokken van de meetketen. Op de *Grove Base Kit* voor de Raspberry Pi gaat de spanning van een NTC-sensor door een versterker en een ADC. De Pi leest het digitale getal via *I2C* en stuurt het door naar een LCD, een motor of een server (@fig:L20-keten).

#figure(
  image("assets/L20-keten.png", width: 13.0cm),
  caption: [Drie meetketens met dezelfde sensor en een andere uitgang],
) <fig:L20-keten>

Een *interface* is een gedeelde grens waarover onderdelen van een computersysteem (software, hardware, randapparaten, mensen) informatie uitwisselen. De Pi heeft voor sensoren en actuatoren *GPIO*, *I2C* en *PWM*.

#wrap-figure(
  image("assets/L20-lagen.png", width: 6.2cm),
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
  image("assets/L20-gpio-schema.png", width: 10.5cm),
  caption: [Opbouw van een GPIO-pin],
) <fig:L20-gpio-schema>

De *Schmitt trigger* op de ingang (@fig:L20-gpio-schema) schakelt pas terug als de spanning duidelijk gezakt is. Ruis rond de drempel doet de gelezen waarde daardoor niet klapperen.

=== Push-pull of open drain <sec:open-drain>

Een uitgang kan op twee manieren werken (@fig:L20-uitgangen):

- *Push-pull:* de PMOS duwt de pin actief naar $V_"cc"$, de NMOS trekt hem naar ground. De energie komt van het board.
- *Open drain:* er is alleen de NMOS, die de pin laag kan trekken. Hoog ontstaat doordat een externe *pull-upweerstand* de lijn naar een externe $V_"cc"$ trekt.

#figure(
  image("assets/L20-uitgangen.png", width: 12.2cm),
  caption: [Uitgang hoog bij push-pull (links) en open drain (rechts)],
) <fig:L20-uitgangen>

Delen meerdere toestellen één lijn, dan is push-pull gevaarlijk. Duwt het ene de lijn hoog terwijl een ander ze naar ground trekt, dan ontstaat er *kortsluiting*. Bij open drain kan niemand hoog duwen, dus kan dat niet.

=== Waarom een pull-up <sec:pullup>

Een pin die nergens aan hangt, *zweeft*: hij heeft geen vaste spanning en leest ruis. In @fig:L20-knop legt pull-upweerstand $R_1$ hem vast. Met de ingangsweerstand $R_2$ vormt $R_1$ een spanningsdeler.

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
  caption: [Pull-upweerstand bij knop (links) en I2C-bus (rechts)],
  label: <fig:L20-knop>,
)

Omdat $R_2 >> R_1$, staat bij een open knop bijna heel $V_"cc"$ op de pin (logische 1), terwijl een gesloten knop de pin aan ground legt en $0 "V"$ (logische 0) geeft.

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
  image("assets/L20-i2c-bus.png", width: 10.6cm),
  caption: [I2C-bus met één master en drie slaves],
) <fig:L20-i2c-bus>

De *bus master* stuurt het verkeer en levert de klok. Een *bus slave* antwoordt alleen op een vraag van een master. I2C is *multi-master*: meerdere toestellen kunnen om beurt master zijn.

#wrap-figure(
  image("assets/L20-duplex.png", width: 5cm),
  caption: [Drie soorten richting],
  label: <fig:L20-duplex>,
  width: 5cm,
)[
  I2C is *half duplex*: beide richtingen over dezelfde draad, maar niet tegelijk (@fig:L20-duplex).

  - *Simplex:* één richting
  - *Half duplex:* twee richtingen, om beurt
  - *Full duplex:* twee richtingen tegelijk
]

Alle I2C-uitgangen zijn *open drain*. Een toestel trekt de lijn laag voor een 0 en laat ze los voor een 1, waarna $R_p$ ze weer hoog trekt. Die stijgende flank heeft de tijdconstante $tau = R_p C_"bus"$, met $C_"bus"$ de capaciteit van de bus. Een kleinere $R_p$ geeft een snellere flank, maar er loopt meer stroom zolang een toestel de lijn laag houdt.

Open drain maakt ook *clock stretching* mogelijk: een trage slave houdt SCL laag tot hij klaar is om te antwoorden. Voor snelle verbindingen zoals tussen CPU en scherm is I2C wel veel te traag, waardoor het beperkt blijft tot lokale sensoren en randmodules.

#examenbox[Waarom pull-upweerstanden? Open-drainuitgangen kunnen alleen laag trekken. De stijgende flank komt van $R_p$ die de buscapaciteit $C_"bus"$ oplaadt, met $tau = R_p C_"bus"$. Dat beperkt de snelheid.]

=== Verloop van een transactie <sec:i2c-transactie>

Een transactie bestaat uit groepen van 8 bits, elk gevolgd door een bevestiging van de ontvanger (@fig:L20-frame).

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
  caption: [I2C-frame: S = start, A = ACK, P = stop],
  label: <fig:L20-frame>,
)

+ *Start condition* (master): SDA daalt terwijl SCL hoog is.
+ *Device address* (master): 7 bits kiezen de slave, de 8ste bit is *R/W* (1 = lezen, 0 = schrijven).
+ *ACK* (slave): zonder bevestiging stopt de master.
+ *Internal register address* (master): 8 bits kiezen de plaats in het toestel. Niet elk toestel heeft dit nodig.
+ *ACK* (slave).
+ *Data:* 8 bits, van de master bij schrijven, van de slave bij lezen.
+ *ACK* (de ontvanger van de data).
+ *Stop condition* (master): SDA stijgt terwijl SCL hoog is.

Een register lezen gaat in twee delen: eerst schrijft de master het registeradres (R/W = 0). Daarna volgt een *repeated start* met R/W = 1, waarop de slave de data stuurt en de master afsluit met een NACK (*not acknowledge*, hij verwacht geen bytes meer) en een stop.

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
  caption: [Timingdiagram van een I2C-frame op SDA en SCL],
  label: <fig:L20-timing>,
)

Bij gewone bits verandert SDA alleen terwijl SCL laag is, en de ontvanger leest terwijl SCL hoog is (@fig:L20-timing). Een flank op SDA bij hoge klok is daardoor uniek, en elk toestel herkent er start en stop aan. Een *ACK* is een laag niveau. Blijft SDA hoog, dan is het een *NACK*.

De adressen liggen *vast in de hardware* (datasheet). I2C is dus niet plug-and-play zoals USB, maar wel goedkoop. Hebben twee slaves hetzelfde adres (*collision*), dan antwoorden ze allebei tegelijk en is de gelezen data onbetrouwbaar.

=== Een frame aflezen <sec:i2c-oefening>

Op een oscilloscoop zie je enkel de spanning op SDA en SCL. Met de regels hierboven vertaal je die naar bits en bytes:

#figure(
  image("assets/L20-oefening.png", width: 11cm),
  caption: [Oefening: wat staat er op de blauwe lijn?],
) <fig:L20-i2c-opgave>

*Gevraagd:* wat wordt er verstuurd in @fig:L20-i2c-opgave?

*Oplossing:* lees SDA bij elke klokpuls waarop SCL hoog is, met het MSB eerst (@fig:L20-oefening).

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
    for (a, b, l) in ((0, 7, [7-bit device address]), (7, 8, [R/W]), (8, 9, [ACK]), (9, 17, [8-bit register address])) {
      line((x(a) + 0.05, 2.65), (x(a) + 0.05, 2.8), (x(b) - 0.05, 2.8), (x(b) - 0.05, 2.65), stroke: 0.6pt + slate)
      content((x((a + b) / 2), 3.05), text(size: 7.5pt, l))
    }
  }),
  caption: [I2C-signaal bij de oefening],
  label: <fig:L20-oefening>,
)

- *Device address:* 0101001 (7 bits)
- *R/W:* 1 (lezen)
- *ACK:* 0
- *Register address:* 00110010

De oefening is vereenvoudigd: in een echte leesactie schrijft de master het registeradres eerst met R/W = 0 (@sec:i2c-transactie).

Voor *hexadecimaal* (voorvoegsel `0x`) neem je vanaf rechts groepen van 4 bits met gewichten 8, 4, 2, 1. De waarden 10 tot 15 schrijf je a tot f. Zo is 010 1001 gelijk aan `0x29` en 0011 0010 aan `0x32`. Tel de R/W-bit niet bij het adres.

== PWM <sec:pwm>

Een Pi kan een pin alleen hoog of laag zetten, en toch wil je een motor op halve kracht laten draaien. *PWM* (*pulse width modulation*, ook *PDM*) hakt de spanning in pulsen en regelt zo het gemiddelde vermogen. De *duty cycle* $D$ is het deel van de periode $T$ dat de puls aan staat (@fig:L20-pwm-golf).

#figure(
  image("assets/L20-pwm-golf.png", width: 9.0cm),
  caption: [Pulsbreedte en periode],
) <fig:L20-pwm-golf>

#frm(
  "Duty cycle",
  $D = t_"aan" / T quad quad overline(V) = D dot V$,
  [met $D$ de duty cycle [-], $t_"aan"$ de pulsbreedte [s], $T$ de periode [s], $overline(V)$ de gemiddelde spanning [V] en $V$ de pulsspanning [V].],
)

#wrap-figure(
  image("assets/L20-duty-cycles.png", width: 6cm),
  caption: [Duty cycles van 100 tot 0 % bij 5~V],
  label: <fig:L20-duty-cycles>,
  width: 6cm,
)[
  De schakelfrequentie ligt veel hoger dan wat de belasting kan volgen. Een motor reageert dus alleen op het gemiddelde: bij $V = 5 "V"$ en $D = 25 %$ is dat $0.25 dot 5 = 1.25 "V"$ (@fig:L20-duty-cycles). Een LED schakel je boven 2 à 3 kHz, anders zie je ze knipperen.

  Toepassingen zijn *DC-motoren*, *LED's* dimmen en *audio*. Bij de motor is het open lus: je regelt de spanning, niet het toerental.
]

=== Waarom PWM <sec:pwm-voordelen>

Het alternatief is een regelbare weerstand (potentiometer of MOSFET) als spanningsdeler. Die zet het overschot om in warmte, $P = I^2 (R_1 + R_2)$, met $R_1$ de vaste weerstand aan de voeding en $R_2$ de regelbare weerstand aan ground. Bij PWM is de schakelaar ofwel dicht (spanning erover $approx 0$) ofwel open (stroom 0), dus verliest hij bijna niets.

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
  image("assets/L20-spi.png", width: 9.3cm),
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

Elk pakket heeft maar weinig vaste *overhead*, dus bytes die geen data zijn (@fig:L20-mqtt-pakket). De vaste header is 1 byte control header plus 1 tot 4 bytes packet length, gevolgd door eventueel een variabele header en de *payload*. Met één lengtebyte kan een pakket tot 127 B dragen, met vier tot 256 MB.

Het oorspronkelijke protocol heeft geen encryptie of foutcorrectie. Industriële veldbussen zoals ProfiNet of CAN besteden daarentegen vaak $10$ tot $20 %$ van een pakket aan overhead, onder meer om bitfouten te detecteren.

Doordat MQTT enkel zendt wanneer er een nieuwe meting is (*event-triggered*), blijft ook het batterijverbruik laag in netwerken waar de verbinding soms wegvalt.

#figure(
  image("assets/L20-mqtt-pakket.png", width: 9.0cm),
  caption: [Structuur van een MQTT-pakket],
) <fig:L20-mqtt-pakket>

#examenbox[MQTT is *light weight* door de kleine overhead per pakket, niet door publish-subscribe, asynchrone werking of de broker.]

=== Publish-subscribe <sec:mqtt-broker>

De server is een *broker*. Een *publisher* (producer) stuurt een bericht op een *topic*, een virtueel kanaal, zodra er iets te melden is. De broker stuurt het door naar elke *subscriber* (consumer) van dat topic (@fig:L20-broker).

#figure(
  image("assets/L20-broker-topic.png", width: 7.0cm),
  caption: [Publisher, broker en twee subscribers],
) <fig:L20-broker>

Bij *client-server* (HTTP) vraagt een client telkens iets aan de server en wacht op het antwoord. Bij MQTT abonneer je je één keer en komen de berichten daarna vanzelf (@fig:L20-mqtt-http).

#figure(
  image("assets/L20-mqtt-http.png", width: 8.6cm),
  caption: [MQTT (links) tegenover HTTP (rechts)],
) <fig:L20-mqtt-http>

*Asynchroon* betekent dat zender en ontvanger losstaan in tijd, ruimte en synchronisatie. Ze hoeven niet tegelijk actief te zijn of elkaar te kennen, en één zender kan veel ontvangers bereiken. Er is dus geen garantie dat data op tijd aankomt. MQTT is daarom ongeschikt voor een *regelkring*, maar ideaal voor logging en *IoT*.

*IoT* (*Internet of Things*) verbindt toestellen met elektronica, software, sensoren en actuatoren in een netwerk. *IoE* (*Internet of Everything*) verbindt ook mensen, processen en data.

Examenvragen staan in @sec:ex-mc-interfacing.
