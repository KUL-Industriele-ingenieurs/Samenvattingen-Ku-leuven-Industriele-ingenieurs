#import "../../school-template.typ": *

// BRON: Slides/1.DAQ_introductie.pdf | Slides/2.Sensoren_karakteristieken.pdf
//       Samenvatting DAQ p.3-4 | Samenvatting 2024-2025 p.6-7 | examenvragen 2016-2025

= Introductie <ch:introductie>

*Data-acquisitie* (DAQ) is het meten van signalen uit de fysieke wereld en het omzetten ervan naar data die een computer kan verwerken. Onderweg meet een sensor de grootheid, maakt *signal conditioning* het signaal bruikbaar, digitaliseert een ADC (analog-to-digital converter) het en toont software het resultaat.

== DAQ binnen de automatisering <sec:automatiseringspiramide>

DAQ zit onderaan de *automatiseringspiramide*. Op het veldniveau (level 1) staan de sensoren (die de omgeving meten) en de actuatoren (die de omgeving beïnvloeden), rechtstreeks verbonden met het proces (level 0). Daarboven staat level 2 met de PLC's (programmeerbare industriële computers, control level). Level 3 is het supervisory level met SCADA (bewaking en dataverzameling) en HMI (bedieningsscherm voor de operator). Level 4 is het planning level en level 5 het management level. Level 1 tot 3 vormen het *OT-netwerk* (*operational technology*, de fabrieksvloer). Level 4 en 5 vormen het *IT-netwerk* van de kantoren. Tussen het OT-netwerk en het IT-netwerk zit een *air gap* (fysieke netwerkscheiding).

Elke laag communiceert via een gateway met de volgende en heeft een eigen tijdsvertraging en datapakketgrootte. Onderaan gaat het om milliseconden en kleine pakketten, bovenaan om uren en grote pakketten. Een IoT-systeem (rechts in @fig:Management-Piramide) heeft die strikte lagen niet en is veel vlakker.

#figure(
  image("assets/Management-Piramide.png", width: 10cm),
  caption: [De automatiseringspiramide (links) en de vlakkere structuur van een IoT-systeem (rechts)],
  label: <fig:Management-Piramide>,
)

== Structuur van een meetsysteem <sec:meetsysteem>

Elk meetsysteem bestaat uit vier bouwblokken die na elkaar staan (@fig:Structuur-van-een-meetsysteem). De ingang van de keten is de *werkelijke waarde* van de te meten grootheid, en de uitgang is de *gemeten waarde*.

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
  caption: [De vier bouwblokken van een meetsysteem],
  label: <fig:Structuur-van-een-meetsysteem>,
)

+ Het *sensing element* staat in contact met het proces en geeft een uitgang die afhangt van de te meten grootheid. Dat is de sensor zelf (@ch:potentiometer -- @ch:temperatuur).
+ Het *signal conditioning element* zet de uitgang van de sensor om naar een vorm die beter verder te verwerken is, bv. met een weerstandsbrug, een versterker of een filter (@ch:signaalconditionering).
+ Het *signal processing element* zet het geconditioneerde signaal om naar een vorm die geschikt is om weer te geven, bv. met een ADC en een computer (@ch:dac -- @ch:sampling).
+ Het *data presentation element* toont de meetwaarde op een manier die een mens kan lezen, bv. op een display of in een grafiek (@ch:interfacing).

In @fig:Fysieke-voorbeelden-van-elke-structuur zie je de vier bouwblokken als echte toestellen. De temperatuursensor is het sensing element. De analoge ingangskaart doet de signal conditioning, de PLC de signal processing en de laptop de data presentation. Ook bij temperatuur, snelheid, debiet en gewicht verschillen de concrete toestellen per toepassing, maar dezelfde vier bouwblokken blijven (@fig:Voorbeelden-meetsysteem).

#figure(
  image("assets/Fysieke-voorbeelden-van-elke-structuur.png", width: 9.5cm),
  caption: [Echte toestellen: sensor, ingangskaart, PLC en laptop],
  label: <fig:Fysieke-voorbeelden-van-elke-structuur>,
)

#figure(
  image("assets/L1-voorbeelden-meetsystemen.png", width: 95%),
  caption: [Meetsystemen voor temperatuur, snelheid, debiet en gewicht],
  label: <fig:Voorbeelden-meetsysteem>,
)

== Data-acquisitiesysteem <sec:daq-systeem>

Een *DAQ-systeem* is een meetsysteem waarin een *ADC* het analoge signaal digitaliseert voor verwerking in software (@fig:L1-daq-systeem). Het ruwe sensorsignaal is klein en bevat offset (een vaste verschuiving), een gevoeligheidsfout (een verkeerde schaalfactor), hoogfrequente ruis en toevallige fouten (@ch:karakteristieken). Signal conditioning bereidt dat signaal voor:
- Een versterker vergroot het signaal, maar vergroot ook de fouten mee.
- Een filter onderdrukt hoogfrequente ruis.
- Kalibratie en linearisatie corrigeren systematische fouten (de offset en de gevoeligheidsfout), maar toevallige fouten blijven bestaan (@ch:karakteristieken).
- Elektrische isolatie onderbreekt *ground loops* (storende stroomlussen die ontstaan als twee ground-punten een verschillende potentiaal hebben) zonder de golfvorm te wijzigen.

#figure(
  image("assets/L1-daq-systeem.png", width: 85%),
  caption: [Van fysiek signaal naar digitale code: sensor, signal conditioning, ADC en computer],
  label: <fig:L1-daq-systeem>,
)

De ADC voert drie stappen uit (@ch:adc en @ch:sampling):
+ *Samplen:* op vaste tijdstippen de spanning meten (aantal metingen per seconde = sampling frequency).
+ *Kwantiseren:* elke meting afronden naar een van de discrete niveaus (bij 12 bit zijn dat $2^12 = 4096$ niveaus).
+ *Coderen:* aan elk niveau een binaire code toekennen.

== Classificatie van sensing elements <sec:classificatie>

Omdat de sensor het startpunt van elke meetketen is, delen we sensing elements op twee manieren in. De eerste indeling kijkt naar het type uitgang (*transducer* of *sensor*), terwijl de tweede kijkt of het element een externe voeding nodig heeft (*actief* of *passief*).

=== Transducer of sensor <sec:transductor-vs-sensor>

#concept(title: "Transducer en sensor")[
  Een *transducer* is een toestel dat geactiveerd wordt door energie in een systeem en die energie omzet naar een andere vorm voor een ander systeem.

  Een *sensor* is een toestel dat een signaal of stimulus ontvangt en omzet naar een *elektrisch* signaal.
]

In de praktijk worden beide woorden vaak door elkaar gebruikt, maar een sensor is specifieker omdat zijn uitgang altijd elektrisch is. De volgende tabel zet dat verschil met voorbeelden naast elkaar.

#table(
  columns: (auto, 1fr, 1fr),
  align: (left, left, left),
  table.header([], [*Transducer*], [*Sensor*]),
  [Uitgang], [Elke energievorm], [Altijd elektrisch],
  [Voorbeeld],
  [Een luidspreker zet een elektrisch signaal via een wisselend magneetveld om in een trilling. Een veer zet een kracht om in een verplaatsing.],
  [Een thermometer met elektrische uitgang. Onze zintuigen (zien, horen, voelen, smaak, geur) werken ook zo.],
)

Een sensor kan dus uit meerdere transducers bestaan, zolang de laatste stap een elektrisch signaal geeft.

#examenbox[Valkuil: een transducer zet om tussen *elke* energievorm; alleen een sensor heeft altijd een *elektrische* uitgang. Oefenvraag: zie @sec:ex-mc-introductie.]

=== Actieve en passieve sensoren <sec:passief-vs-actief>

Naast het type uitgang is ook de voeding van belang.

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
    [Versnelling], [Accelerometer (capacitief)], [actief], [capaciteit],
    [Positie], [LVDT], [actief], [AC-spanning],
    [Lichtintensiteit], [Fotodiode], [passief], [stroom],
  ),
)

Een sensor waarvan de *weerstand* of *capaciteit* verandert, is altijd actief, omdat je er een stroom of spanning op moet zetten om die verandering te meten. Let op: het type uitgang (weerstand, spanning of stroom) bepaalt niet of een sensor actief of passief is, want zowel actieve als passieve sensoren kunnen een spanning of stroom leveren. Alleen de nood aan een externe excitatie bepaalt dat: een *passieve sensor* heeft *geen excitatie* nodig.

#examenbox[Valkuil: een *passieve sensor* heeft *geen excitatie nodig* (niet het type uitgang zoals $R$, $V$ of $I$ bepaalt dat). Oefenvraag: zie @sec:ex-mc-introductie.]

Als de uitgang evenredig is met de excitatie, geeft een fout van $1 %$ op de excitatie direct een fout van $1 %$ op de uitgang. Je werkt die fout weg met een *ratiometrische meting*: je meet de excitatie mee en deelt de uitgang door die excitatie, waardoor de fout wegvalt.

=== Sensoren in een regellus <sec:sensoren-regellus>

In een industriële regellus staat de sensor ver van de controlekamer (@fig:Sensoren-in-een-regellus). Het signaal gaat via signal conditioning naar een *4--20 mA-transmitter* en over een lange kabel naar een ontvanger. Daarna gaat het via signal conditioning en een ADC naar de microcontroller, die met een host computer communiceert. De terugweg naar de actuator (hier een verwarming of _heater_) loopt via een DAC (digital-to-analog converter) en opnieuw een 4--20 mA-lus.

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
  caption: [Typische industriële regellus],
  label: <fig:Sensoren-in-een-regellus>,
)

Het signaal wordt als stroom $i$ verstuurd en niet als spanning $v$. Over de weerstand $R$ van een lange kabel valt namelijk een deel van de spanning weg, wat een onzichtbare meetfout geeft. De stroom in een gesloten lus is daarentegen overal gelijk, zodat de kabelweerstand de meting niet verstoort.

Het nulpunt ligt op $4 "mA"$ en niet op $0 "mA"$. Meet de ontvanger toch $0 "mA"$, dan is de kabel onderbroken en gaat het niet om een meetwaarde nul. Meer over transmitters staat in @ch:signaalconditionering.

=== Smart sensors <sec:slimme-sensoren>

In plaats van elke sensor met een eigen $4$--$20 "mA"$-kabel naar de controlekamer te trekken, gebruiken moderne fabrieken vaak *smart sensors*. Een smart sensor combineert het sensorelement, een precisieversterker, een hoge-resolutie-ADC en een microcontroller, en kan samen geïntegreerd worden op één chip. Daardoor kalibreert en lineariseert de sensor zichzelf en communiceert hij rechtstreeks over een digitale veldbus, zodat honderden sensoren op één bus kunnen hangen. Het sensorelement zelf blijft echter onveranderd, dus een smart sensor wordt er niet automatisch nauwkeuriger van.

@fig:L1-slimme-sensoren toont hoe dat bekabeld is. Een *node* is een aansluitpunt op een netwerk. Het *field network* is de hoofdbus door de fabriek, waar smart sensors rechtstreeks als node op hangen. Een *branch* is een aftakking van die hoofdbus. Daaraan hangt een *device network*, een kleinere bus die enkele smart sensors dicht bij elkaar verbindt.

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
  caption: [Smart sensors op een veldbus],
) <fig:L1-slimme-sensoren>

Meer examenvragen over dit hoofdstuk staan in @ch:examenvragen.
