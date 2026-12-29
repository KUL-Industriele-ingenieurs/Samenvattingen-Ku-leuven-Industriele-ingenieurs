#import "../../school-template.typ": *

// BRON: Slides/1.DAQ_introductie.pdf | Slides/2.Sensoren_karakteristieken.pdf
//       Samenvatting DAQ p.3-4 | Samenvatting 2024-2025 p.6-7 | examenvragen 2016-2025

= Introductie <ch:introductie>

*Data-acquisitie* (DAQ) is het meten van signalen uit de fysieke wereld en het omzetten ervan naar data die een computer kan verwerken. Onderweg meet een sensor de grootheid, maakt *signal conditioning* het signaal bruikbaar, digitaliseert een ADC (analog-to-digital converter) het en toont software het resultaat.

== DAQ binnen de automatisering <sec:automatiseringspiramide>

DAQ zit onderaan de *automatiseringspiramide*:
- level 0: het proces, rechtstreeks verbonden met het veldniveau
- level 1 (veldniveau): sensoren (meten de omgeving) en actuatoren (beïnvloeden de omgeving)
- level 2 (control level): PLC's, industriële computers voor de besturing
- level 3 (supervisory level): SCADA (bewaking, dataverzameling) en HMI (bedieningsscherm voor de operator)
- level 4 (planning level) en level 5 (management level)

Level 1 tot 3 vormen het *OT-netwerk* (*operational technology*, de fabrieksvloer). Level 4 en 5 vormen het *IT-netwerk* van de kantoren. Tussen het OT-netwerk en het IT-netwerk zit een *air gap* (fysieke netwerkscheiding).

Elke laag communiceert via een gateway met de volgende, dus alleen het veldniveau heeft directe toegang tot de ruwe sensordata. Elke laag heeft een eigen tijdsvertraging en datapakketgrootte. Onderaan gaat het om milliseconden en kleine pakketten, bovenaan om uren en grote pakketten. Een IoT-systeem (Internet of Things, rechts in @fig:Management-Piramide) heeft die strikte lagen niet en is veel vlakker.

#figure(
  image("assets/Management-Piramide.png", width: 100%),
  caption: [Automatiseringspiramide (links) en IoT-systeem (rechts)],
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
+ Het *signal conditioning element* zet het sensorsignaal om naar een beter verwerkbare vorm, bv. met een weerstandsbrug, versterker of filter (@sec:signaalconditionering).
+ Het *signal processing element* zet het geconditioneerde signaal om voor weergave, bv. met een ADC en computer (@ch:dac -- @ch:sampling).
+ Het *data presentation element* toont de meetwaarde leesbaar voor een mens, bv. op een display of grafiek (@ch:interfacing).

@fig:Fysieke-voorbeelden-van-elke-structuur toont die vier blokken als echte toestellen. In @fig:Voorbeelden-meetsysteem zie je vier toepassingen (temperatuur, snelheid, debiet en gewicht): de toestellen verschillen per toepassing, maar de vier bouwblokken blijven gelijk.

#figure(
  image("assets/Fysieke-voorbeelden-van-elke-structuur.png", width: 9.5cm),
  caption: [Sensor, ingangskaart, PLC en laptop],
  label: <fig:Fysieke-voorbeelden-van-elke-structuur>,
)

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    let keten(y0, label-rij, in-lbl, out-lbl, blokken, signalen) = {
      content((-0.25, y0 + 0.30), anchor: "east", text(size: 7pt, weight: "bold", fill: slate)[#label-rij])
      // In-pijl
      fig-pijl-lijn((0.0, y0 + 0.30), (1.05, y0 + 0.30), dubbel: false)
      content((0.525, y0 + 0.64), text(size: 5.5pt)[#in-lbl])
      let x = 1.05
      let bw = 1.50
      let gap = 0.65
      for (i, b) in blokken.enumerate() {
        fig-blok((x, y0 - 0.08), (x + bw, y0 + 0.68), text(size: 5.5pt)[#b], label-rij + str(i), vul: schoolBlue.lighten(93%))
        if i < blokken.len() - 1 {
          let x1 = x + bw
          let x2 = x1 + gap
          fig-pijl-lijn((x1, y0 + 0.30), (x2, y0 + 0.30), dubbel: false)
          content(((x1 + x2) / 2, y0 + 0.56), text(size: 5pt, fill: slate)[#signalen.at(i)])
        }
        x += bw + gap
      }
      // Out-pijl
      let xend = x - gap
      fig-pijl-lijn((xend, y0 + 0.30), (xend + 1.05, y0 + 0.30), dubbel: false)
      content((xend + 0.525, y0 + 0.64), text(size: 5.5pt)[#out-lbl])
    }

    keten(
      5.25, "(a)", [True \ temp.], [Measured \ temp.],
      ([Thermocouple], [Auto ref. junction \ compensation], [Amplifier], [ADC], [Computer], [VDU]),
      ([mV], [mV], [V], [digitaal], [digitaal]),
    )
    keten(
      3.5, "(b)", [True \ speed], [Measured \ speed],
      ([Tacho- \ generator], [Schmitt \ trigger], [Counter], [Computer], [Digital \ display]),
      ([freq.], [freq.], [digitaal], [digitaal]),
    )
    keten(
      1.75, "(c)", [True \ flow rate], [Measured \ flow rate],
      ([Orifice \ plate], [Diff. pressure \ transmitter], [ADC], [Computer], [Chart \ recorder]),
      ([ΔP], [stroom], [digitaal], [digitaal]),
    )
    keten(
      0.0, "(d)", [True \ weight], [Measured \ weight],
      ([Cantilever], [Strain \ gauge], [Deflection \ bridge], [Amplifier], [ADC], [Computer], [Digital \ display]),
      ([rek], [$R$], [mV], [V], [digitaal], [digitaal]),
    )
  }),
  caption: [Meetsystemen voor temperatuur, snelheid, debiet en gewicht],
  label: <fig:Voorbeelden-meetsysteem>,
)

== Data-acquisitiesysteem <sec:daq-systeem>

Een *DAQ-systeem* is een meetsysteem waarin een *ADC* het analoge signaal digitaliseert voor verwerking in software (@fig:L1-daq-systeem). Het ruwe sensorsignaal is klein en bevat offset (een vaste verschuiving), een gevoeligheidsfout (een verkeerde schaalfactor), hoogfrequente ruis en toevallige fouten (@ch:karakteristieken). Signal conditioning bereidt dat signaal voor:
- Een versterker vergroot het signaal, maar vergroot ook de fouten mee.
- Een filter onderdrukt hoogfrequente ruis.
- Kalibratie en linearisatie corrigeren systematische fouten (de offset en de gevoeligheidsfout), maar toevallige fouten blijven bestaan (@ch:karakteristieken).
- Elektrische isolatie onderbreekt *ground loops* (storende stroomlussen tussen ground-punten) zonder de golfvorm te wijzigen.

#figure(
  image("assets/L1-daq-systeem.png", width: 85%),
  caption: [Van fysiek signaal naar digitale code],
  label: <fig:L1-daq-systeem>,
)

De ADC voert drie stappen uit (@ch:adc en @ch:sampling):
+ *Samplen:* op vaste tijdstippen de spanning meten (aantal metingen per seconde = sampling frequency).
+ *Kwantiseren:* elke meting afronden naar een van de discrete niveaus (bij 12 bit zijn dat $2^12 = 4096$ niveaus).
+ *Coderen:* aan elk niveau een binaire code toekennen.

== Classificatie van sensing elements <sec:classificatie>

Sensing elements delen we in naar type uitgang (*transducer* of *sensor*) en naar externe voeding (*actief* of *passief*).

=== Transducer of sensor <sec:transductor-vs-sensor>

#concept(title: "Transducer en sensor")[
  Een *transducer* is een toestel dat geactiveerd wordt door energie in een systeem en die energie omzet naar een andere vorm voor een ander systeem.

  Een *sensor* is een toestel dat een signaal of stimulus ontvangt en omzet naar een *elektrisch* signaal.
]

Een sensor is dus een specifieker soort transducer: zijn uitgang is altijd elektrisch.

#table(
  columns: (auto, 1fr, 1fr),
  align: (left, left, left),
  table.header([], [*Transducer*], [*Sensor*]),
  [Uitgang], [Elke energievorm], [Altijd elektrisch],
  [Voorbeeld],
  [Een luidspreker zet elektrische energie via een magneetveld om in trillingen. Een veer zet kracht om in verplaatsing.],
  [Een thermometer met elektrische uitgang. Onze zintuigen (zien, horen, voelen, smaak, geur) werken ook zo.],
)

Een sensor kan dus uit meerdere transducers bestaan, zolang de laatste stap een elektrisch signaal geeft.

#examenbox[Een transducer zet om tussen *elke* energievorm. Alleen een sensor heeft altijd een *elektrische* uitgang. Oefenvraag: zie @sec:ex-mc-introductie.]

=== Actieve en passieve sensoren <sec:passief-vs-actief>

#concept(title: "Actieve en passieve sensor")[
  Een *actieve sensor* heeft een externe voeding nodig, de *excitatie*. Een voorbeeld is een RTD (Resistance Temperature Detector) die een stroom $i$ nodig heeft om zijn weerstand $R$ te meten.

  Een *passieve sensor* wekt zelf zijn uitgangssignaal op en heeft *geen excitatie* nodig. Een voorbeeld is een piëzo-elektrische sensor die een lading genereert als reactie op een kracht.
]

Zonder bronspanning of -stroom geeft een actieve sensor dus niets.

#align(
  center,
  block(
    breakable: false,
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
      [Positie], [LVDT (Linear Variable \ Differential Transformer)], [actief], [AC-spanning],
      [Lichtintensiteit], [Fotodiode], [passief], [stroom],
    ),
  ),
)

Een sensor waarvan de *weerstand* of *capaciteit* verandert, is altijd actief. Je moet er namelijk een stroom of spanning op zetten om die verandering te meten.

Een spanning of stroom als uitgang zegt niets over actief of passief. Zowel actieve als passieve sensoren kunnen die leveren. In de tabel zie je dat bij het thermokoppel, de siliciumsensor en de fotodiode.

#examenbox[Een *passieve sensor* heeft *geen excitatie nodig* (niet het type uitgang zoals $R$, $V$ of $I$ bepaalt dat). Oefenvraag: zie @sec:ex-mc-introductie.]

Als de uitgang evenredig is met de excitatie, geeft een fout van $1 %$ op de excitatie direct een fout van $1 %$ op de uitgang. Je werkt die fout weg met een *ratiometrische meting*. Daarbij meet je de excitatie mee en deel je de uitgang door die excitatie, waardoor de fout wegvalt.

=== Sensoren in een regellus <sec:sensoren-regellus>

In een industriële regellus staat de sensor ver van de controlekamer (@fig:Sensoren-in-een-regellus). Een *4--20 mA-transmitter* stuurt het geconditioneerde signaal over een lange kabel naar de controlekamer. Daar gaat het signaal via een ontvanger, signal conditioning en een ADC naar de microcontroller, die met een host computer communiceert. De terugweg naar de actuator (hier een verwarming of _heater_) loopt via een DAC (digital-to-analog converter) en opnieuw een 4--20 mA-lus.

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

Het nulpunt ligt op $4 "mA"$ en niet op $0 "mA"$. Meet de ontvanger toch $0 "mA"$, dan is de kabel onderbroken en gaat het niet om een meetwaarde nul. Daarom blijft de 4--20 mA-lus populair bij onderhoud: je vindt een kabelbreuk zonder software of netwerkadressen. Heb je veel sensoren of wil je de data elders hergebruiken, dan kies je een digitale veldbus. Meer over transmitters staat in @sec:signaalconditionering.

=== Smart sensors <sec:slimme-sensoren>

In plaats van een aparte $4$--$20 "mA"$-kabel per sensor naar de controlekamer gebruiken fabrieken vaak *smart sensors*. Een smart sensor integreert het sensorelement, een precisieversterker, een hoge-resolutie-ADC en een microcontroller, en dat kan samen op één chip.

Door die ingebouwde elektronica kalibreert en lineariseert hij zichzelf. Hij zet de meting om naar een digitale uitgang op een veldbus, zodat honderden sensoren op één bus hangen. Een smart sensor is geen zelfstandig controlesysteem, want hij geeft alleen meetdata door en stuurt geen actuatoren aan. Omdat het sensorelement zelf onveranderd blijft, wordt hij ook niet nauwkeuriger dan een gewone sensor.

@fig:L1-slimme-sensoren toont de opbouw van een veldbus:
- *node:* aansluitpunt op een netwerk
- *field network:* hoofdbus door de fabriek, waarop smart sensors rechtstreeks als node hangen
- *branch:* aftakking van de hoofdbus
- *device network:* kleinere bus aan een branch die enkele smart sensors dicht bij elkaar verbindt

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
