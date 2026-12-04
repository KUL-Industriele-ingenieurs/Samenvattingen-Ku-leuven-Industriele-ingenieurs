#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/1.DAQ_introductie.pdf | Slides/2.Sensoren_karakteristieken.pdf (slides 4-9)
//       Samenvatting DAQ p.3-4 | Samenvatting 2024-2025 p.6-7 | examenvragen 2016-2025

= Introductie <ch:introductie>

*Data-acquisitie* (DAQ) is het meten van signalen uit de fysieke wereld en het omzetten ervan naar data die een computer kan verwerken. Die weg bestaat uit vier grote blokken: *analoge sensoren*, *signaalconditionering*, *signaalverwerking* (de omzetting met een ADC of DAC) en *software-interfacing*, met als laatste stap de voorstelling van de data.

== DAQ binnen de automatisering <sec:automatiseringspiramide>

DAQ zit onderaan de *automatiseringspiramide*. Op het veldniveau (level 1) staan de sensoren en actuatoren die rechtstreeks met het proces (level 0) verbonden zijn. Daarboven komen de PLC's (control level), SCADA en HMI (supervisory level), de planning (planning level) en het management (management level). Level 1 tot 3 vormen het OT-netwerk en level 4 en 5 het IT-netwerk van de kantoren, met een air gap ertussen.

Elke laag communiceert via een gateway met de volgende en heeft een eigen tijdsvertraging en grootte van datapakketten. Onderaan gaat het om milliseconden en kleine pakketten, bovenaan om uren en grote pakketten. Een IoT-systeem (rechts in @fig:Management-Piramide) heeft die strikte lagen niet en is dus veel vlakker.

#figure(
  image("assets/Management-Piramide.png", width: 13cm),
  caption: [De automatiseringspiramide (links) en de vlakkere structuur van een IoT-systeem (rechts) (slide 15)],
  label: <fig:Management-Piramide>,
)

== Structuur van een meetsysteem <sec:meetsysteem>

Elk meetsysteem bestaat uit vier bouwblokken die na elkaar staan. De ingang is de *werkelijke waarde* van de grootheid, de uitgang de *gemeten waarde*.

#figure(
  fig-canvas({
    import cetz.draw: *
    fig-pijl-lijn((0, 0.8), (1.35, 0.8), dubbel: false)
    content((0.65, 1.1), [Input])
    content((0.65, 0.45), text(size: 7.5pt, fill: slate)[True value])
    let bw = 2.45
    let gap = 0.55
    let blokken = (
      ("b1", [Sensing \ element]),
      ("b2", [Signal \ conditioning \ element]),
      ("b3", [Signal \ processing \ element]),
      ("b4", [Data \ presentation \ element]),
    )
    for (i, (naam, titel)) in blokken.enumerate() {
      let x0 = 1.35 + i * (bw + gap)
      fig-blok((x0, 0.0), (x0 + bw, 1.6), titel, naam, vul: schoolBlue.lighten(93%))
      if i < blokken.len() - 1 {
        fig-pijl-lijn((x0 + bw, 0.8), (x0 + bw + gap, 0.8), dubbel: false)
      }
    }
    let xend = 1.35 + 4 * bw + 3 * gap
    fig-pijl-lijn((xend, 0.8), (xend + 1.45, 0.8), dubbel: false)
    content((xend + 0.72, 1.1), [Output])
    content((xend + 0.72, 0.45), text(size: 7.5pt, fill: slate)[Measured \ value])
  }),
  caption: [De vier bouwblokken van een meetsysteem (slide 16)],
  label: <fig:Structuur-van-een-meetsysteem>,
)

+ Het *meetelement* (sensing element) staat in contact met het proces en geeft een uitgang die afhangt van de te meten grootheid. Dit is de sensor zelf (@ch:potentiometer -- @ch:temperatuur).
+ Het *signaalconditioneringselement* zet de uitgang van de sensor om naar een vorm die beter verder te verwerken is, bv. met een brug, een versterker of een filter (@ch:signaalconditionering).
+ Het *signaalverwerkingselement* zet het geconditioneerde signaal om naar een vorm die geschikt is om voor te stellen, bv. met een ADC en een computer (@ch:dac -- @ch:sampling).
+ Het *datapresentatie-element* toont de meetwaarde op een manier die een mens kan lezen, bv. op een display of in een grafiek (@ch:interfacing).

In een industriële opstelling gaat het signaal van een temperatuursensor bijvoorbeeld naar een analoge ingangskaart, dan naar een PLC en ten slotte naar een laptop.

#figure(
  image("assets/Fysieke-voorbeelden-van-elke-structuur.png", width: 12cm),
  caption: [Hetzelfde meetsysteem met echte toestellen: sensor, ingangskaart, PLC, laptop (slide 17)],
  label: <fig:Fysieke-voorbeelden-van-elke-structuur>,
)

Dezelfde vier blokken keren bij elke meetgrootheid terug:

#figure(
  image("assets/L1-voorbeelden-meetsystemen.png", width: 100%),
  caption: [Voorbeelden van meetsystemen: (a) temperatuur met een thermokoppel, (b) snelheid met een tachogenerator, (c) debiet met een meetflens, (d) gewicht met een rekstrook op een uitkragende balk (slide 25)],
  label: <fig:Voorbeelden-meetsysteem>,
)

== Data-acquisitiesysteem <sec:daq-systeem>

Een *DAQ-systeem* is een speciaal meetsysteem waarin de signaalverwerking altijd uit een *analoog-digitaalomzetting* (ADC) bestaat, gevolgd door software die de data verwerkt en analyseert. Het bestaat dus uit sensoren, een computer en DAQ-software.

Het ruwe sensorsignaal is klein en bevat een offset, een fout op de gevoeligheid, ruis en toevallige fouten. Versterking maakt het signaal groter, maar vergroot de fouten mee. Een filter onderdrukt daarna de hoogfrequente ruis. Kalibratie en linearisatie corrigeren de systematische offset en de gevoeligheidsfout, maar de toevallige fouten blijven. Elektrische isolatie onderbreekt ten slotte de aardlus (ground loop) zonder de golfvorm te veranderen.

#figure(
  image("assets/L1-daq-systeem.png", width: 100%),
  caption: [Van fysiek signaal naar digitale code: sensor, signaalconditionering, ADC en computer],
  label: <fig:L1-daq-systeem>,
)

De ADC doet drie dingen na elkaar (meer in @ch:adc en @ch:sampling):
+ Bij het *bemonsteren* (sampling) meet de ADC de spanning $v$ op vaste tijdstippen. Het aantal metingen per seconde is de bemonsteringsfrequentie.
+ Bij het *kwantiseren* rondt hij elke meting af naar een van de beschikbare niveaus. Een 12-bit ADC heeft $2^12 = 4096$ niveaus.
+ Bij het *coderen* kent hij aan elk niveau een binaire code toe.

== Classificatie van meetelementen <sec:classificatie>

=== Transducer of sensor <sec:transductor-vs-sensor>

#concept(title: "Transducer en sensor")[
  Een *transducer* wordt geactiveerd door energie in een systeem en zet die energie om naar een andere vorm, voor een ander systeem.

  Een *sensor* ontvangt een signaal of stimulus en zet die om naar een *elektrisch* signaal.
]

De twee woorden worden vaak door elkaar gebruikt, maar een sensor is specifieker: zijn uitgang is altijd elektrisch.

#table(
  columns: (auto, 1fr, 1fr),
  align: (left, left, left),
  table.header([], [*Transducer*], [*Sensor*]),
  [Uitgang], [Elke energievorm], [Altijd elektrisch],
  [Voorbeeld],
  [Een luidspreker zet een elektrisch signaal via een wisselend magneetveld om in een trilling. Een veer zet een kracht om in een verplaatsing.],
  [Een thermometer met elektrische uitgang. Onze zintuigen werken ook zo.],
)

Een sensor kan dus uit meerdere transducers bestaan, zolang de laatste stap een elektrisch signaal geeft.

#examenvraag(
  "23-24 vraag 1, 25-26 vraag 6",
  [Een transducer is ...],
  opties: (
    [een speciaal type sensor dat enkel gebruikt wordt om fysische grootheden te meten],
    [een toestel dat energieomzettingen kan uitvoeren],
    [een sensor die een gemeten verplaatsing omzet in een elektrisch signaal],
    [een optioneel onderdeel van elk type sensor],
  ),
  juist: "B",
)[Een transducer zet energie om van de ene vorm naar de andere, in welke vorm ook. 
  - *C* is fout, dat beschrijft een sensor, die levert altijd een elektrisch signaal.
  - *A* en *D* zijn fout, ze draaien de relatie om, want een sensor kan transducers bevatten, niet omgekeerd.]

=== Actieve en passieve sensoren <sec:passief-vs-actief>

#concept(title: "Actieve en passieve sensor")[
  Een *actieve sensor* heeft een externe voeding nodig, de *excitatie*. Een voorbeeld is een RTD (Resistance Temperature Detector) die een stroom $i$ nodig heeft om zijn weerstand $R$ te meten.

  Een *passieve sensor* wekt zelf zijn uitgangssignaal op en heeft *geen excitatie* nodig. Een voorbeeld is een piëzo-elektrische sensor die een lading genereert als reactie op een kracht.
]

Zonder bronspanning of -stroom geeft een actieve sensor dus niets, zoals een RTD, thermistor, rekstrook of LVDT (Linear Variable Differential Transformer). Een thermokoppel, piëzo-elektrische sensor of fotodiode levert zelf een spanning, lading of stroom.

#align(
  center,
  table(
    columns: (auto, auto, auto, auto),
    align: (left, left, center, left),
    table.header([*Grootheid*], [*Sensor*], [*Actief/passief*], [*Uitgang*]),
    table.cell(rowspan: 4)[Temperatuur], [Thermokoppel], [passief], [spanning],
    [Silicium], [actief], [spanning/stroom],
    [RTD], [actief], [weerstand],
    [Thermistor], [actief], [weerstand],
    table.cell(rowspan: 2)[Kracht/druk], [Rekstrook], [actief], [weerstand],
    [Piëzo-elektrisch], [passief], [lading],
    [Versnelling], [Accelerometer], [actief], [capaciteit],
    [Positie], [LVDT], [actief], [AC-spanning],
    [Lichtintensiteit], [Fotodiode], [passief], [stroom],
  ),
)

Een sensor waarvan de *weerstand* of *capaciteit* verandert, is altijd actief, omdat je er een stroom door moet sturen of een spanning over moet zetten om die verandering te zien. Daardoor komt een fout van 1 % op de excitatie ook als 1 % op de uitgang terecht. Je vangt dat op door de excitatie mee te meten en de uitgang erdoor te delen.

#examenvraag(
  "2019 vraag 5, 2017 vraag 6, 2016 (januari) vraag 6, 2016 (17/06) vraag 14",
  [Een passieve sensor ...],
  opties: (
    [heeft geen excitatie nodig],
    [heeft een uitgang in functie van $R$],
    [heeft een uitgang in functie van $V$],
    [heeft een uitgang in functie van $I$],
  ),
  juist: "A",
)[Passief betekent dat de sensor zelf zijn signaal opwekt, zonder bronspanning of -stroom. Het type uitgang zegt niets: een thermokoppel (passief) geeft een spanning, maar een silicium-temperatuursensor (actief) ook. Een uitgang in functie van $R$ (B) wijst zelfs op een actieve sensor.]

=== Sensoren in een regellus <sec:sensoren-regellus>

In een industriële regellus staat de sensor ver van de controlekamer. Het signaal gaat via signaalconditionering naar een *4--20 mA-transmitter* en over een lange kabel naar een ontvanger. Daarna gaat het via signaalconditionering en een ADC naar de microcontroller, die met een host computer communiceert. De terugweg naar de actuator (hier een verwarming) loopt via een DAC en opnieuw een 4--20 mA-lus.

#figure(
  fig-canvas({
    import cetz.draw: *
    content((3.15, 6.25), text(weight: "bold", fill: schoolBlue)[REMOTE])
    content((9.75, 6.25), text(weight: "bold", fill: schoolBlue)[CONTROL ROOM])
    line((6.45, -0.2), (6.45, 6.45), stroke: (paint: slate, thickness: 0.7pt, dash: "dashed"))

    // Remote links
    fig-blok((0.4, 4.9), (3.0, 5.85), [Signal \ conditioning], "r_sc1", vul: schoolBlue.lighten(93%))
    fig-blok((0.4, 3.65), (3.0, 4.45), [Temp sensor], "r_ts", kleur: schoolOrange, vul: schoolOrange.lighten(90%))
    circle((1.7, 2.7), radius: 0.68, fill: schoolGray.lighten(60%), stroke: 0.7pt + slate, name: "proc")
    content("proc", text(weight: "bold", size: 8.5pt)[PROCESS])
    fig-blok((0.4, 1.15), (3.0, 1.85), [Heater], "r_ht", kleur: schoolOrange, vul: schoolOrange.lighten(90%))
    fig-blok((0.4, 0.0), (3.0, 0.9), [Signal \ conditioning], "r_sc2", vul: schoolBlue.lighten(93%))

    fig-blok((3.55, 4.9), (6.15, 5.85), [4--20 mA \ transmitter], "r_tx", vul: schoolBlue.lighten(93%))
    fig-blok((3.55, 0.0), (6.15, 0.9), [4--20 mA \ receiver], "r_rx", vul: schoolBlue.lighten(93%))

    // Control room rechts
    fig-blok((6.75, 4.9), (9.35, 5.85), [4--20 mA \ receiver], "c_rx", vul: schoolBlue.lighten(93%))
    fig-blok((6.75, 2.25), (9.35, 3.15), [Host \ computer], "c_host", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    fig-blok((6.75, 0.0), (9.35, 0.9), [4--20 mA \ transmitter], "c_tx", vul: schoolBlue.lighten(93%))

    fig-blok((9.95, 4.9), (12.55, 5.85), [Signal \ conditioning], "c_sc1", vul: schoolBlue.lighten(93%))
    fig-blok((9.95, 3.65), (12.55, 4.4), [ADC], "c_adc", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    fig-blok((9.95, 2.25), (12.55, 3.15), [Micro- \ controller], "c_uc", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    fig-blok((9.95, 1.15), (12.55, 1.85), [DAC], "c_dac", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    fig-blok((9.95, 0.0), (12.55, 0.9), [Signal \ conditioning], "c_sc2", vul: schoolBlue.lighten(93%))

    // Verbindingen
    fig-pijl-lijn((1.7, 3.38), (1.7, 3.65), dubbel: false)
    fig-pijl-lijn((1.7, 4.45), (1.7, 4.9), dubbel: false)
    fig-pijl-lijn((3.0, 5.38), (3.55, 5.38), dubbel: false)
    fig-pijl-lijn((6.15, 5.38), (6.75, 5.38), dubbel: false)
    fig-pijl-lijn((9.35, 5.38), (9.95, 5.38), dubbel: false)
    fig-pijl-lijn((11.25, 4.9), (11.25, 4.4), dubbel: false)
    fig-pijl-lijn((11.25, 3.65), (11.25, 3.15), dubbel: true)
    fig-pijl-lijn((9.35, 2.7), (9.95, 2.7), dubbel: true)
    fig-pijl-lijn((11.25, 2.25), (11.25, 1.85), dubbel: true)
    fig-pijl-lijn((11.25, 1.15), (11.25, 0.9), dubbel: false)
    fig-pijl-lijn((9.95, 0.45), (9.35, 0.45), dubbel: false)
    fig-pijl-lijn((6.75, 0.45), (6.15, 0.45), dubbel: false)
    fig-pijl-lijn((3.55, 0.45), (3.0, 0.45), dubbel: false)
    fig-pijl-lijn((1.7, 0.9), (1.7, 1.15), dubbel: false)
    fig-pijl-lijn((1.7, 1.85), (1.7, 2.02), dubbel: false)
  }),
  caption: [Typische industriële regellus (slide 8 van Sensoren -- karakteristieken)],
  label: <fig:Sensoren-in-een-regellus>,
)

Het signaal wordt als stroom $i$ verstuurd en niet als spanning $v$. Over de weerstand $R$ van een lange kabel valt namelijk een deel van de spanning weg, wat een onzichtbare meetfout geeft. De stroom in een gesloten lus is daarentegen overal gelijk, zodat de kabelweerstand de meting niet verstoort.

Het nulpunt ligt op $4 "mA"$ en niet op $0 "mA"$. Meet de ontvanger toch $0 "mA"$, dan is de kabel onderbroken en gaat het niet om een meetwaarde nul. Meer over transmitters staat in @ch:signaalconditionering.

=== Slimme sensoren <sec:slimme-sensoren>

Zet je een ADC en een microcontroller mee op de sensor, dan krijg je een *slimme sensor* (smart sensor). Daardoor kan de sensor meer dan alleen meten. Hij kan bijvoorbeeld
- zichzelf kalibreren,
- de karakteristiek lineariseren,
- uitwisselbaar zijn met andere sensoren,
- communiceren over een standaard digitale interface.

Omdat alles digitaal is, hangen veel slimme sensoren samen op één veldbus in plaats van elk op een eigen 4--20 mA-kabel. Dat is handig als een machine honderden sensoren heeft.

#figure(
  fig-canvas({
    import cetz.draw: *
    // Field network bus
    rect((0.0, 4.55), (12.2, 5.05), fill: schoolBlue.lighten(93%), stroke: 0.7pt + schoolBlue)
    content((4.65, 4.8), text(weight: "bold", size: 8.5pt)[FIELD NETWORK])

    // Device network verticale bus
    rect((1.3, 0.0), (1.8, 4.55), fill: schoolBlue.lighten(93%), stroke: 0.7pt + schoolBlue)
    fig-pijl-lijn((0.45, 0.5), (0.45, 4.0), dubbel: true)
    content((0.2, 2.25), angle: 90deg, text(size: 7.5pt, fill: slate, weight: "bold")[DEVICE NETWORK])

    // Nodes
    fig-blok((0.8, 4.35), (2.3, 5.25), [BRANCH], "br", vul: white)
    fig-blok((7.4, 4.35), (8.9, 5.25), [NODE], "n1", vul: white)
    fig-blok((9.9, 4.35), (11.4, 5.25), [NODE], "n2", vul: white)
    fig-blok((0.85, 2.8), (2.25, 3.85), text(size: 8pt)[NODE], "dn1", vul: white)
    fig-blok((0.85, 0.9), (2.25, 1.95), text(size: 8pt)[NODE], "dn2", vul: white)

    // Smart sensors op field network
    for (naam, x0, x1) in (("s1", 7.6, 8.7), ("s2", 10.1, 11.2)) {
      let cx = (x0 + x1) / 2
      line((cx - 0.15, 4.35), (cx - 0.15, 4.15), stroke: 2pt + slate)
      line((cx + 0.15, 4.35), (cx + 0.15, 4.15), stroke: 2pt + slate)
      fig-blok((x0, 2.35), (x1, 4.15), text(size: 7.5pt)[SMART \ SENSOR], naam, kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    }

    // Smart sensors op device network
    for (naam, y0, y1) in (("ds1", 2.9, 3.75), ("ds2", 1.0, 1.85)) {
      let cy = (y0 + y1) / 2
      line((2.25, cy - 0.15), (2.55, cy - 0.15), stroke: 2pt + slate)
      line((2.25, cy + 0.15), (2.55, cy + 0.15), stroke: 2pt + slate)
      fig-blok((2.55, y0), (5.55, y1), text(size: 8pt)[SMART SENSOR], naam, kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    }

    fig-lijstblok(
      (6.4, 0.15), (12.2, 2.05),
      [Smart sensors bieden:],
      (
        [• _Self-calibration_ (zelfkalibratie)],
        [• Linearisatie],
        [• Uitwisselbaarheid (_interchangeability_)],
        [• Standaard digitale interfaces],
      ),
      "voordelen",
      kleur: schoolBlue,
    )
  }),
  caption: [Slimme sensoren op een veldbus (slide 9)],
) <fig:L1-slimme-sensoren>

In de slimme sensor zelf zitten na elkaar het sensorelement, een precisieversterker, een ADC met hoge resolutie en een microcontroller.

Die onderdelen kunnen samen op één chip geïntegreerd worden. Meer examenvragen over dit hoofdstuk staan in @ch:examenvragen.
