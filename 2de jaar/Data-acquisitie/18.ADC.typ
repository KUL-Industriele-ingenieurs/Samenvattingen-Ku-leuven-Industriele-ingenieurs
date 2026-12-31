#import "../../school-template.typ": *

// BRON: Slides/16.ADC.pdf | lesvideo's 8, 9 en Eng 10-11 | examenvragen

= ADC -- Analog to Digital Conversion <ch:adc>

Een *ADC* (analog-to-digital converter) zet een analoge spanning om in een binair getal van $N$ bits, zodat een computer de meting kan verwerken. Rond de eigenlijke omzetter staan nog andere blokken (@fig:L18-blokschema).

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    // Analoge ingangen & ingangsmultiplexer links
    content((0.35, 2.7), angle: 90deg, text(size: 7.5pt)[Analoge ingangen])
    rect((1.3, 1.35), (3.05, 4.05), stroke: (paint: slate, thickness: 0.75pt, dash: "dashed"), radius: 0.1)
    content((2.18, 4.35), text(size: 7.5pt, weight: "bold")[Ingangsmultiplexer])

    for (idx, y, albl, slbl) in ((0, 3.65, $A_1$, $S_1$), (1, 2.95, $A_2$, $S_2$), (2, 1.75, $A_m$, $S_m$)) {
      circle((1.0, y), radius: 0.055, fill: white, stroke: 0.75pt + slate)
      content((0.95, y + 0.22), text(size: 7pt)[#albl])
      line((1.05, y), (1.75, y), stroke: 0.75pt + slate)
      line((1.75, y + 0.18), (2.45, y), (2.75, y), stroke: 0.85pt + schoolBlue)
      content((2.1, y + 0.28), text(size: 7pt)[#slbl])
    }
    line((1.75, 2.55), (1.75, 2.1), stroke: (paint: slate, thickness: 0.7pt, dash: "dotted"))
    line((2.75, 1.75), (2.75, 3.65), stroke: 0.8pt + slate)
    fig-pijl-lijn((2.75, 2.7), (3.65, 2.7), dubbel: false)

    // Sample-and-hold, A/D converter, Output latches
    fig-blok((3.65, 2.15), (5.55, 3.25), text(size: 8pt)[Sample \ and hold], "sh", vul: schoolBlue.lighten(93%))
    fig-pijl-lijn((5.55, 2.7), (6.35, 2.7), dubbel: false)
    fig-blok(
      (6.35, 1.25),
      (8.15, 4.15),
      text(size: 8pt)[A/D \ converter],
      "adc",
      kleur: schoolTeal,
      vul: schoolTeal.lighten(92%),
    )
    fig-blok((9.2, 1.25), (10.95, 4.15), text(size: 8pt)[Uitgangs- \ latches], "lat", vul: schoolBlue.lighten(93%))

    for (y, blbl) in ((3.75, $b_1$), (3.05, $b_2$), (1.65, $b_N$)) {
      fig-pijl-lijn((8.15, y), (9.2, y), dubbel: false)
      content((8.68, y + 0.22), text(size: 7pt)[#blbl])
      line((10.95, y), (11.55, y), stroke: 0.8pt + slate)
      rect((11.55, y - 0.16), (11.9, y + 0.16), fill: white, stroke: 0.75pt + slate)
      content((11.25, y + 0.22), text(size: 7pt)[#blbl])
    }
    line((8.68, 2.65), (8.68, 2.0), stroke: (paint: slate, thickness: 0.7pt, dash: "dotted"))
    content((12.6, 2.7), angle: -90deg, text(size: 7.5pt)[Digitale uitgangen])

    // Status- en stuurlogica onderaan
    fig-blok(
      (6.35, -0.05),
      (8.15, 0.8),
      text(size: 7.5pt)[Stuur- en \ statuslogica],
      "ctrl",
      kleur: schoolOrange,
      vul: schoolOrange.lighten(90%),
    )
    line((6.35, 0.35), (2.18, 0.35), stroke: 0.75pt + slate)
    fig-pijl-lijn((2.18, 0.35), (2.18, 1.35), dubbel: false)
    line((4.6, 0.35), (4.6, 2.15), stroke: 0.75pt + slate)
    fig-pijl-lijn((4.6, 0.35), (4.6, 2.15), dubbel: false)
    circle((4.6, 0.35), radius: 0.05, fill: slate, stroke: none)
    fig-pijl-lijn((6.85, 1.25), (6.85, 0.8), dubbel: false)
    fig-pijl-lijn((7.65, 0.8), (7.65, 1.25), dubbel: false)
    line((8.15, 0.35), (10.08, 0.35), stroke: 0.75pt + slate)
    fig-pijl-lijn((10.08, 0.35), (10.08, 1.25), dubbel: false)
  }),
  caption: [Blokschema van een basis-ADC],
  label: <fig:L18-blokschema>,
)

De *multiplexer* verbindt om de beurt één van de ingangen met de omzetter. Zo volstaat één dure ADC voor meerdere sensoren, maar die moeten de tijd dan wel delen. De *sample-and-hold* houdt het gekozen signaal vast tijdens de omzetting. De *output latches* zijn een geheugen dat het resultaat bewaart, en de stuurlogica bepaalt wanneer elk blok werkt.

== Het sensorsignaal klaarmaken <sec:signaalconditionering>

Tussen sensor en ADC zit *signal conditioning*. Een Wheatstonebrug (@sec:wheatstonebrug) geeft vaak maar enkele mV, terwijl 1 LSB van een 10-bit ADC op 5 V al 4.9 mV is. Een signaal van 10 mV beslaat dan maar twee stappen. Daarom versterk je het eerst. De *GAIN* is het getal waarmee de versterker de spanning vermenigvuldigt, en je kiest hem zo dat het grootste sensorsignaal het ADC-bereik vult.

Om 1 µV te onderscheiden op een 10 V-ADC heb je $10^7$ stappen nodig, dus *24 bit*. Versterk je eerst 1000 keer, dan wordt die 1 µV aan de ingang 1 mV en volstaan $10^4$ stappen, dus *14 bit*.

Stuur je het sensorsignaal ver door, dan gebruik je een *4--20 mA-lus* (@sec:sensoren-regellus). De *live zero* van 4 mA laat je een kabelbreuk (0 mA) onderscheiden van de kleinste meetwaarde, en een weerstand van 250 Ω maakt er 1 tot 5 V van.

=== Common mode en de instrumentatieversterker <sec:sc-inamp>

Voed je de brug met $V_"ex" = 10$ V, dan staat op *beide* uitgangsdraden ongeveer 5 V (@fig:L18-inamp). De meting zit enkel in het kleine verschil, bijvoorbeeld $V_1 = 5.0025$ V en $V_2 = 4.9975$ V. Het niveau dat beide draden delen, zegt niets over de sensor en heet de *common-mode-spanning*:

$ V_"cm" = (V_1 + V_2) / 2 $

#figure(
  image("assets/L16-inamp.png", width: 10.1cm),
  caption: [Brug met instrumentatieversterker (de figuur noemt de brugvoeding $V_B$)],
  label: <fig:L18-inamp>,
)

De versterker moet het verschil versterken en $V_"cm"$ negeren. Zijn twee ingangen zijn nooit exact gelijk, waardoor toch een deel van $V_"cm"$ naar de uitgang lekt:

$ V_"out" = A_"dm" (V_1 - V_2) + A_"cm" V_"cm" $

met $A_"dm"$ de versterking van het verschil [-] en $A_"cm"$ die van het gedeelde niveau [-]. @fig:L16-cm-opsplitsing toont beide paden voor $A_"dm" = 1000$ en $A_"cm" = 0.01$.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    let vak(x0, x1, y, inhoud, kleur) = {
      rect((x0, y - 0.55), (x1, y + 0.55), stroke: 1pt + kleur, fill: kleur.lighten(90%))
      content(((x0 + x1) / 2, y), text(size: 8pt, inhoud))
    }
    // de twee draden, elk opgesplitst
    content((1.8, 2.6), text(size: 8.5pt)[$V_1 = 5.0025 "V" = #text(fill: schoolRed)[$5 "V"$] + #text(fill: schoolBlue)[$2.5 "mV"$]$], anchor: "west")
    content((1.8, 2.0), text(size: 8.5pt)[$V_2 = 4.9975 "V" = #text(fill: schoolRed)[$5 "V"$] - #text(fill: schoolBlue)[$2.5 "mV"$]$], anchor: "west")
    // twee paden door de versterker
    vak(0, 3.4, 0.6, [verschil \ $V_1 - V_2 = 5 "mV"$], schoolBlue)
    vak(0, 3.4, -0.8, [common mode \ $V_"cm" = 5 "V"$], schoolRed)
    vak(4.6, 7.4, 0.6, [$times A_"dm" = 1000$], schoolBlue)
    vak(4.6, 7.4, -0.8, [$times A_"cm" = 0.01$], schoolRed)
    vak(8.6, 11.8, 0.6, [$5 "V"$ \ signaal], schoolBlue)
    vak(8.6, 11.8, -0.8, [$0.05 "V"$ \ fout], schoolRed)
    for y in (0.6, -0.8) {
      fig-pijl-lijn((3.4, y), (4.6, y), dubbel: false)
      fig-pijl-lijn((7.4, y), (8.6, y), dubbel: false)
    }
    content((10.2, -1.85), text(size: 8.5pt)[samen: $V_"out" = 5.05 "V"$])
  }),
  caption: [Opsplitsing in verschilsignaal en common mode],
  label: <fig:L16-cm-opsplitsing>,
)

De *CMRR* (common mode rejection ratio) zegt hoeveel keer sterker het verschil versterkt wordt:

#frm(
  "CMRR",
  $"CMRR"_"dB" = 20 log_10 abs(A_"dm" / A_"cm"), quad V_"fout,in" = V_"cm" / "CMRR"$,
  [met $"CMRR"_"dB"$ de CMRR in decibel, $"CMRR"$ de verhouding $abs(A_"dm" \/ A_"cm")$, $A_"dm"$ en $A_"cm"$ de versterking van het verschil en van de common mode, $V_"fout,in"$ de fout omgerekend naar de ingang en $V_"cm"$ de common-mode-spanning.],
)

Van decibel reken je terug met $"CMRR" = 10^("CMRR"_"dB" \/ 20)$, zodat elke 20 dB een factor 10 is. Bij 100 dB is de verhouding dus $10^5$. Met $V_"cm" = 5$ V en een signaal van 5 mV geeft dat:

$ V_"fout,in" = (5 " V") / 10^5 = 50 " µV" $

Dat is 1 % van het signaal. Storing die op beide draden evenveel binnenkomt, zoals 50 Hz-brom, is ook common mode en wordt mee onderdrukt. De CMRR moet zo groot mogelijk zijn, maar ze *daalt bij hogere frequenties* en verandert met de temperatuur door de capaciteiten in de versterker (@fig:L16-cmrr-frequentie).

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    for d in range(5) {
      for k in range(1, 10) {
        let x = (d + calc.log(k)) * 1.6
        line((x, 0), (x, 4), stroke: 0.3pt + luma(if k == 1 { 120 } else { 200 }))
      }
    }
    for i in range(1, 8) { line((0, i * 0.5), (8, i * 0.5), stroke: 0.3pt + luma(200)) }
    line((0, 4.4), (0, 0), (8.4, 0), mark: (start: ">", end: ">", fill: black))
    hobby((0, 3.35), (1.7, 3.0), (3.5, 2.55), (5.0, 1.9), (6.2, 1.25), (8, 0.15), stroke: 1.6pt + schoolBlue)
    content((-0.4, 2), [CMRR [dB]], angle: 90deg)
    content((4, -0.4), [frequentie [Hz] (log)])
  }),
  caption: [CMRR in functie van de frequentie],
) <fig:L16-cmrr-frequentie>

Een gewone versterker met één opamp, zoals de verschilversterker van @fig:L16-verschilversterker, haalt die CMRR moeilijk. Hij versterkt het verschil volgens:
$ V_"out" = (R_2 / R_1) (V_2 - V_1) $
De common mode valt enkel weg als beide weerstanden $R_1$ en beide weerstanden $R_2$ exact gelijk zijn, en hij trekt via $R_1$ stroom uit de brug.

Een *instrumentatieversterker* (inamp) is een duurdere versterker met een hoge ingangsweerstand op beide ingangen, een betere CMRR en een nauwkeurige, stabiele GAIN die je met één weerstand $R_g$ instelt. Hij lineariseert de brug niet: bij één actief element blijft $V_"out"$ niet-lineair in $Delta R$.

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    // zigzagweerstand tussen twee punten
    let res(a, b, lbl, off) = {
      let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
      let l = calc.sqrt(dx * dx + dy * dy)
      let P(f, n) = (a.at(0) + dx * f - dy / l * n, a.at(1) + dy * f + dx / l * n)
      let m = (0.28, 0.35, 0.43, 0.5, 0.57, 0.65, 0.72)
      line(a, P(0.24, 0), ..m.enumerate().map(((i, f)) => P(f, if calc.even(i) { 0.18 } else { -0.18 })), P(0.76, 0), b)
      content((P(0.5, 0).at(0) + off.at(0), P(0.5, 0).at(1) + off.at(1)), lbl)
    }
    let knoop(q) = circle(q, radius: 0.07, fill: black)
    let klem(q) = circle(q, radius: 0.09, fill: white)
    line((4, 2.1), (4, -0.1), (5.8, 1), close: true, stroke: 1pt + schoolBlue, fill: schoolBlue.lighten(88%))
    content((4.35, 1.5), $-$)
    content((4.35, 0.5), $+$)
    res((0, 1.5), (3, 1.5), $R_1$, (0, 0.5))
    res((0, 0.5), (3, 0.5), $R_1$, (0, -0.5))
    line((3, 1.5), (4, 1.5))
    line((3, 0.5), (4, 0.5))
    line((3, 1.5), (3, 2.9))
    res((3, 2.9), (6.5, 2.9), $R_2$, (0, 0.5))
    line((6.5, 2.9), (6.5, 1))
    line((5.8, 1), (7.4, 1))
    res((3, 0.5), (3, -1.5), $R_2$, (0.55, 0))
    for (i, w) in (0.35, 0.22, 0.09).enumerate() {
      line((3 - w, -1.5 - i * 0.13), (3 + w, -1.5 - i * 0.13))
    }
    for q in ((3, 1.5), (3, 0.5), (6.5, 1)) { knoop(q) }
    for q in ((0, 1.5), (0, 0.5), (7.4, 1)) { klem(q) }
    content((-0.45, 1.5), $V_1$)
    content((-0.45, 0.5), $V_2$)
    content((8, 1), $V_"out"$)
  }),
  caption: [Verschilversterker met opamp],
  label: <fig:L16-verschilversterker>,
)

#examenbox[Herken het schema van de instrumentatieversterker op de brug. Oefenvraag: zie @sec:ex-mc-sc.]

=== Galvanische isolatie <sec:sc-isolatie>

*Galvanische isolatie* geeft het signaal door zonder elektrische verbinding tussen sensorkant en computerkant. Daardoor kan er geen *ground loop* ontstaan, een stroomkring via twee ground-punten. Een kortsluiting of *overvoltage* aan de ene kant vernielt de andere kant dan niet. Er zijn drie soorten:

+ *Capacitief:* het signaal gaat via een elektrisch veld over een condensator. Kies dit voor *snelle signalen met weinig vermogen en minimale vertraging*, niet voor zeer hoge spanningen.
+ *Optisch:* een LED stuurt licht naar een fotodetector. Het is goedkoop, ongevoelig voor elektromagnetische ruis en geschikt voor veiligheidssystemen, maar de LED schakelt niet snel genoeg voor een hoge analoge bandbreedte.
+ *Inductief (magnetisch):* een transformator geeft het signaal door. Kies dit voor *hoge spanningen* (kV), pieken en energieoverdracht met een hoog rendement.

== Specificaties <sec:adc-specs>

Twee dingen bepalen hoe goed een ADC is: zijn precisie en zijn snelheid. De resolutie en de omzettingsfouten bepalen hoe nauwkeurig de code is. De *conversion time* bepaalt hoeveel metingen per seconde je haalt.

=== Resolutie en quantization <sec:adc-resolutie>

*Quantization* rondt de spanning af op een van $2^N$ niveaus. De stap tussen twee niveaus is 1 LSB (@sec:dac-bereik). Meer bits geven kleinere stappen en dus een betere benadering (@fig:L18-kwantisatie).

#figure(
  image("assets/L18-kwantisatie.png", width: 9.5cm),
  caption: [Quantization van een sinus op 2 bit en 3 bit],
  label: <fig:L18-kwantisatie>,
)

#frm(
  "Resolutie en quantization error",
  $q = "FSR" / 2^N, quad e_"max" = plus.minus q / 2, quad "SNR"_"dB" = 6.02 N + 1.76$,
  [met $q$ de resolutie of 1 LSB [V], FSR (full scale range) het ingangsbereik [V], $N$ het aantal bits, $e_"max"$ de grootste afrondfout [V] en $"SNR"_"dB"$ de signaal-ruisverhouding van een ideale ADC bij een vol uitgestuurde sinus [dB].],
)

Loopt het bereik van $0$ tot de referentiespanning $V_"ref"$ (unipolair), dan is $"FSR" = V_"ref"$ en dus $q = V_"ref" \/ 2^N$.

Zelfs een ideale ADC maakt die afrondfout, die je hoort of ziet als *quantization noise*. Voor 12 bit is de SNR ongeveer 74 dB. Meer bits zijn pas zinvol als ook de versterker en de referentiespanning ervoor even nauwkeurig zijn, want bij 16 bit wordt één stap zo klein dat ruis de onderste bits vult. Voor een sensor met $1 %$ nauwkeurigheid volstaat een 10-bit ADC ($1024$ stappen, dus $0.1 %$ resolutie) daardoor vaak ruim.

=== Fouten van een echte ADC <sec:adc-fouten>

Ideaal loopt een rechte lijn midden door de trap van uitgangscodes. Een echte ADC wijkt daarvan af (@fig:L18-fouten), en de datasheet geeft de maximale fout.

#figure(
  image("assets/L18-fouten.png", width: 10.5cm),
  caption: [ADC-fouten: A ideaal, B gain error, C linearity error, D missing code, E offset error],
  label: <fig:L18-fouten>,
)

#table(
  columns: (auto, 1fr),
  table.header([*Fout*], [*Wat je ziet*]),
  [*Gain error*], [de helling van de trap is verkeerd],
  [*Offset error*], [de hele trap is verschoven],
  [*Linearity error*], [de stappen zijn ongelijk breed, waardoor de trap kromt],
  [*Missing code*], [een code komt nooit voor als de ingang oploopt],
)

== Sample-and-hold <sec:sample-and-hold>

Een DAC reageert in nanoseconden, maar een ADC doorloopt een proces dat microseconden tot milliseconden duurt. Die tijd heet de *aperture time* $T_x$. Bij 2000 metingen per seconde mag ze hoogstens $1\/2000 = 500$ µs zijn. Verandert de ingang tijdens die tijd, dan meet je fout. Enkel integrerende types hebben daar geen last van.

Een *sample-and-hold* (S/H) lost dat op met een schakelaar, een condensator en een buffer (@fig:L18-sample-hold). Zolang de schakelaar dicht is, volgt de condensator de ingang (*sample*). Gaat de schakelaar open, dan kan de lading bijna nergens heen omdat de buffer vrijwel geen stroom trekt, zodat de spanning blijft staan (*hold*). De aperture time krimpt daardoor van de volledige omzettijd tot de korte tijd waarin de schakelaar opent (enkele nanoseconden).

#figure(
    fig-canvas(length: 1.1cm, {
      import cetz.draw: *
      // Boven: schakeling V_IN -> schakelaar -> condensator C_H -> buffer A1 -> V_OUT
      circle((0.35, 4.25), radius: 0.06, fill: white, stroke: 0.8pt + slate)
      content((0.05, 4.25), text(size: 7.5pt)[$V_"IN"$])
      line((0.41, 4.25), (1.05, 4.25), (1.05, 3.95), (1.65, 3.95), (1.65, 4.25), (3.85, 4.25), stroke: 0.8pt + slate)
      line((1.05, 3.78), (1.65, 3.78), stroke: 1.0pt + schoolBlue)
      line((1.35, 3.78), (1.35, 2.85), stroke: 0.8pt + slate)
      circle((1.35, 2.78), radius: 0.06, fill: white, stroke: 0.8pt + slate)
      content((1.35, 2.3), text(size: 7pt)[Sample- \ signaal])

      // Blokgolf sample-signaal (On / Off)
      line((2.15, 2.4), (2.6, 2.4), (2.6, 3.05), (3.05, 3.05), (3.05, 2.4), (3.5, 2.4), stroke: 0.8pt + schoolBlue)
      content((4.05, 3.05), text(size: 6.5pt, fill: slate)[On])
      content((4.05, 2.4), text(size: 6.5pt, fill: slate)[Off])

      // Houdcondensator C_H naar ground
      circle((2.55, 4.25), radius: 0.045, fill: slate, stroke: none)
      line((2.55, 4.25), (2.55, 3.82), stroke: 0.8pt + slate)
      line((2.32, 3.82), (2.78, 3.82), stroke: 1.2pt + schoolBlue)
      line((2.32, 3.65), (2.78, 3.65), stroke: 1.2pt + schoolBlue)
      line((2.55, 3.65), (2.55, 3.4), stroke: 0.8pt + slate)
      line((2.38, 3.4), (2.72, 3.4), stroke: 0.8pt + slate)
      line((2.45, 3.32), (2.65, 3.32), stroke: 0.8pt + slate)

      // Unity-gain buffer opamp A_1
      line(
        (3.85, 3.6),
        (3.85, 4.55),
        (5.0, 4.08),
        close: true,
        fill: schoolBlue.lighten(93%),
        stroke: 0.85pt + schoolBlue,
      )
      content((4.05, 4.25), text(size: 7pt)[$+$])
      content((4.05, 3.85), text(size: 7pt)[$-$])
      content((4.35, 4.08), text(size: 7pt)[$A_1$])
      line((3.85, 3.85), (3.45, 3.85), (3.45, 3.35), (5.35, 3.35), (5.35, 4.08), stroke: 0.8pt + slate)
      circle((5.35, 4.08), radius: 0.045, fill: slate, stroke: none)
      line((5.0, 4.08), (5.85, 4.08), stroke: 0.8pt + slate)
      circle((5.91, 4.08), radius: 0.06, fill: white, stroke: 0.8pt + slate)
      content((6.35, 4.08), text(size: 7.5pt)[$V_"OUT"$])

      // Onder: verloop van ingangssignaal (gestippeld/dun) en track/hold-uitgang (blauw)
      let ox = 0.6
      let oy = 0.0
      bezier((ox, oy + 0.55), (ox + 1.4, oy + 0.9), (ox + 0.55, oy + 1.15), (ox + 0.95, oy + 1.15), stroke: (
        paint: slate,
        thickness: 0.7pt,
        dash: "dashed",
      ))
      bezier((ox + 1.4, oy + 0.9), (ox + 3.0, oy + 0.45), (ox + 1.9, oy + 0.35), (ox + 2.4, oy + 0.35), stroke: (
        paint: slate,
        thickness: 0.7pt,
        dash: "dashed",
      ))
      bezier((ox + 3.0, oy + 0.45), (ox + 5.2, oy + 0.75), (ox + 3.8, oy + 0.95), (ox + 4.4, oy + 0.6), stroke: (
        paint: slate,
        thickness: 0.7pt,
        dash: "dashed",
      ))

      // Track-and-hold trapvormig verloop
      line(
        (ox, oy + 0.55),
        (ox + 0.4, oy + 0.85),
        (ox + 0.7, oy + 1.0),
        (ox + 1.35, oy + 1.0),
        (ox + 1.65, oy + 0.72),
        (ox + 2.15, oy + 0.52),
        (ox + 2.85, oy + 0.52),
        (ox + 3.25, oy + 0.65),
        (ox + 3.9, oy + 0.65),
        (ox + 4.25, oy + 0.72),
        (ox + 5.05, oy + 0.72),
        stroke: 1.05pt + schoolBlue,
      )
      // Sample-pulsen onderaan
      for xs in (0.4, 1.35, 2.85, 3.9) {
        line(
          (ox + xs - 0.3, oy),
          (ox + xs - 0.3, oy + 0.3),
          (ox + xs, oy + 0.3),
          (ox + xs, oy),
          stroke: 0.7pt + schoolOrange,
        )
        line((ox + xs, oy + 0.3), (ox + xs, oy + 1.05), stroke: (paint: schoolGray, thickness: 0.5pt, dash: "dotted"))
      }
      content((ox + 3.4, oy + 1.15), text(size: 6.5pt, fill: schoolBlue)[Track/hold uitgang])
      content((ox + 1.05, oy + 1.28), text(size: 6.5pt, fill: slate)[Ingangssignaal])
    }),
    caption: [Sample-and-hold: schakeling en uitgangssignaal],
    label: <fig:L18-sample-hold>,
  )

=== Aperture error <sec:aperture>

Hoe kort moet $T_x$ zijn zonder S/H? De ingang verandert tijdens de omzetting met:

$ Delta V_x = (dif V_a) / (dif t) T_x $

Het slechtste geval is een sinus $V_a = V sin(2 pi f t)$ bij zijn nuldoorgang, waar de helling het grootst is. Afleiden en de cosinus gelijk aan 1 stellen geeft:

$ Delta V_x = V 2 pi f T_x $

Die verandering mag hoogstens een *halve LSB* zijn: zowel de quantization error als de aperture error moet binnen $0.5 "LSB"$ blijven. De sinus gebruikt het volle bereik $2V$, dus:

$ Delta V_(x,"max") = 1/2 dot (2 V) / 2^N = (2 V) / 2^(N+1) $

Gelijkstellen en oplossen naar $T_x$ laat de amplitude $V$ wegvallen:

#frm(
  "Maximale aperture time",
  $T_x = 1 / (2^(N+1) pi f)$,
  [met $T_x$ de maximale aperture time [s], $N$ het aantal bits en $f$ de frequentie van de ingangssinus [Hz].],
)

Meer bits of een hogere frequentie eisen dus een snellere omzetting.

#oefening(title: "Heb je een S/H nodig?")[
  *Gegeven:* $f = 1$ kHz, $N = 10$ bit.

  *Gevraagd:* maximale aperture time $T_x$, vergeleken met de Nyquist-eis (@sec:nyquist).

  *Oplossing:*
  $ T_x = 1 / (2^(N+1) pi f) = 1 / (2^11 dot pi dot 1000 " Hz") = 155 " ns" $
  $ T_"Nyquist" = 1 / (2 f) = 1 / (2 dot 1000 " Hz") = 500 " µs" $

  De aperture-eis is veel strenger. Geen gewone ADC zet in 155 ns om met deze nauwkeurigheid, dus plaats je een S/H ervoor.
]

#examenbox[Controleer twee dingen: is de ADC snel genoeg voor $T_x$ (anders een S/H), en sample je snel genoeg voor Nyquist?]

== Types ADC <sec:adc-types>

Geen enkel type scoort het best op snelheid, resolutie en ruisonderdrukking tegelijk. Let daarom bij elk type op wat het opoffert.

=== Staircase ramp <sec:adc-staircase>

Bij de *staircase ramp ADC* telt een teller vanaf nul op, en een DAC (@ch:dac) zet elke telwaarde om in een spanning (@fig:L18-staircase). Zodra die trap de ingangsspanning $V_"in"$ bereikt, klapt de comparator om en stopt de teller. De telwaarde is het resultaat.

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    // Comparator bovenaan links (- aan V_in, + aan DAC)
    circle((0.35, 3.7), radius: 0.06, fill: white, stroke: 0.8pt + slate)
    content((0.0, 3.7), text(size: 7.5pt)[$V_"in"$])
    fig-pijl-lijn((0.41, 3.7), (1.15, 3.7), dubbel: false)
    line(
      (1.15, 2.9),
      (1.15, 4.0),
      (2.25, 3.45),
      close: true,
      fill: schoolBlue.lighten(93%),
      stroke: 0.85pt + schoolBlue,
    )
    content((1.35, 3.7), text(size: 7pt)[$-$])
    content((1.35, 3.18), text(size: 7pt)[$+$])
    content((1.7, 2.7), text(size: 7pt)[Comparator])

    // Control logic + Start + Clock
    line((2.25, 3.45), (3.65, 3.45), stroke: 0.8pt + slate)
    fig-pijl-lijn((3.65, 3.45), (3.65, 2.95), dubbel: false)
    fig-pijl-lijn((4.65, 3.85), (4.65, 2.95), dubbel: false)
    content((4.65, 4.08), text(size: 7pt)[Start])
    fig-blok(
      (3.3, 2.05),
      (5.0, 2.95),
      text(size: 7.5pt)[Stuurlogica],
      "ctl",
      vul: schoolOrange.lighten(90%),
      kleur: schoolOrange,
    )
    fig-blok((5.7, 2.15), (6.75, 2.85), text(size: 7.5pt)[Klok], "clk", vul: white)
    fig-pijl-lijn((5.7, 2.5), (5.0, 2.5), dubbel: false)

    // Counter & DAC
    fig-pijl-lijn((4.15, 2.05), (4.15, 1.45), dubbel: false)
    fig-blok(
      (3.3, 0.55),
      (5.0, 1.45),
      text(size: 7.5pt)[Teller],
      "cnt",
      kleur: schoolTeal,
      vul: schoolTeal.lighten(92%),
    )
    fig-blok((1.35, 0.55), (2.55, 1.45), text(size: 7.5pt)[DAC], "dac", vul: schoolBlue.lighten(93%))
    line((3.3, 1.0), (2.55, 1.0), stroke: 0.8pt + slate)
    line((1.35, 1.0), (0.55, 1.0), (0.55, 3.18), stroke: 0.8pt + slate)
    fig-pijl-lijn((0.55, 3.18), (1.15, 3.18), dubbel: false)

    // Digitale uitgangen
    for i in range(4) {
      let x = 3.62 + i * 0.35
      fig-pijl-lijn((x, 0.55), (x, 0.05), dubbel: false)
    }
    content((4.15, -0.22), text(size: 7pt)[Digitale uitgang])

    // Rechts: trapvormige benadering V_out tot V_in
    let gx = 7.65
    let gy = 0.65
    fig-pijl-lijn((gx, gy), (gx + 2.6, gy), dubbel: false)
    fig-pijl-lijn((gx, gy), (gx, gy + 2.6), dubbel: false)
    content((gx - 0.35, gy + 2.45), text(size: 7.5pt)[$V_"out"$])
    content((gx + 0.15, gy - 0.25), text(size: 7pt)[Start])
    content((gx + 2.1, gy - 0.25), text(size: 7pt)[Stop])

    line((gx, gy + 1.82), (gx + 2.15, gy + 1.82), stroke: (paint: schoolRed, thickness: 0.7pt, dash: "dashed"))
    content((gx + 1.0, gy + 2.02), text(size: 7pt, fill: schoolRed)[$V_"in"$])
    line((gx + 1.8, gy), (gx + 1.8, gy + 1.82), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))

    // 6 traptreden
    line(
      (gx, gy),
      (gx + 0.3, gy),
      (gx + 0.3, gy + 0.34),
      (gx + 0.6, gy + 0.34),
      (gx + 0.6, gy + 0.68),
      (gx + 0.9, gy + 0.68),
      (gx + 0.9, gy + 1.02),
      (gx + 1.2, gy + 1.02),
      (gx + 1.2, gy + 1.36),
      (gx + 1.5, gy + 1.36),
      (gx + 1.5, gy + 1.7),
      (gx + 1.8, gy + 1.7),
      (gx + 1.8, gy + 2.04),
      (gx + 2.15, gy + 2.04),
      stroke: 1.0pt + schoolBlue,
    )
  }),
  caption: [Staircase ramp-ADC],
  label: <fig:L18-staircase>,
)

De omzettijd hangt af van de grootte van $V_"in"$: een kleine spanning is snel klaar, een grote kan $2^N$ klokpulsen vragen. Je moet op het slechtste geval rekenen, dus het type is traag. Het is wel goedkoop en volstaat bij enkele bits.

=== Successive approximation (SAR) <sec:adc-sar>

Een *SAR ADC* (successive approximation register) zoekt binair in plaats van stap voor stap, zoals een getal raden door telkens het bereik te halveren (@fig:L18-sar).

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    let vul = schoolBlue.lighten(90%)
    content((0.2, 2.3), $V_"in"$)
    fig-pijl-lijn((0.6, 2.3), (1.5, 2.3), dubbel: false)
    fig-blok((1.5, 1.8), (3.1, 2.8), [S/H], "sh", vul: vul)
    fig-pijl-lijn((3.1, 2.3), (4.4, 2.3), dubbel: false)
    line((4.4, 2.7), (4.4, 1.0), (6.0, 1.85), close: true, stroke: 1pt + schoolBlue, fill: vul)
    content((4.65, 2.3), $+$)
    content((4.65, 1.4), $-$)
    content((5.0, 3.0), text(size: 8pt)[comparator])
    fig-pijl-lijn((6.0, 1.85), (7.0, 1.85), dubbel: false)
    fig-blok((7.0, 1.35), (8.9, 2.35), text(size: 8pt)[Control \ circuit], "cc", vul: vul)
    fig-pijl-lijn((8.9, 1.85), (9.9, 1.85), dubbel: false)
    fig-blok((9.9, 1.35), (11.7, 2.35), [SAR], "sar", vul: vul)
    fig-pijl-lijn((11.7, 1.85), (13.1, 1.85), dubbel: false)
    content((14.1, 1.85), text(size: 8pt)[binaire \ uitgang])
    line((10.8, 1.35), (10.8, 0.5), stroke: 2.4pt + schoolOrange, mark: (end: "stealth", fill: schoolOrange))
    content((11.45, 0.95), text(size: 8pt)[$N$ bits])
    fig-blok((9.9, -0.5), (11.7, 0.5), [DAC], "dac", vul: vul)
    fig-pijl-lijn((13.1, 0), (11.7, 0), dubbel: false)
    content((13.6, 0), $V_"ref"$)
    line((9.9, 0), (3.7, 0), (3.7, 1.4), stroke: fig-lijn)
    fig-pijl-lijn((3.7, 1.4), (4.4, 1.4), dubbel: false)
    content((6.8, 0.25), $V_"DAC"$)
  }),
  caption: [SAR-ADC],
  label: <fig:L18-sar>,
)

+ Zet de MSB (most significant bit) op 1, zodat de DAC de helft van het bereik uitstuurt.
+ Is $V_"in"$ groter dan de DAC-spanning, dan blijft de bit 1. Anders wordt hij 0.
+ Doe hetzelfde met de volgende bit, tot en met de LSB.

@fig:L18-sar-boom toont alle paden voor 3 bit, @fig:L18-sar-verloop het verloop van één 6-bit omzetting.

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    let knoop(p, code, drempel, aan) = {
      rect(
        (p.at(0) - 0.45, p.at(1) - 0.24),
        (p.at(0) + 0.45, p.at(1) + 0.24),
        radius: 0.2,
        fill: if aan { schoolOrange.lighten(80%) } else { white },
        stroke: 0.7pt + schoolBlue,
      )
      content(p, text(size: 8pt, code))
      if drempel != none { content((p.at(0), p.at(1) - 0.5), text(size: 7pt, fill: slate, drempel)) }
    }
    let tak(a, b, bit, aan) = {
      line((a.at(0) + 0.45, a.at(1)), (b.at(0) - 0.45, b.at(1)), stroke: if aan { 1.6pt + schoolOrange } else {
        0.7pt + slate
      })
      content(((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2 + 0.2), text(size: 7.5pt, weight: "bold", bit))
    }
    let r = (0, 0)
    let m = ((3, 1.9), (3, -1.9))
    let k = ((6, 2.85), (6, 0.95), (6, -0.95), (6, -2.85))
    let bl = range(8).map(i => (9, 3.325 - 0.95 * i))
    tak(r, m.at(0), "1", true)
    tak(r, m.at(1), "0", false)
    tak(m.at(0), k.at(0), "1", false)
    tak(m.at(0), k.at(1), "0", true)
    tak(m.at(1), k.at(2), "1", false)
    tak(m.at(1), k.at(3), "0", false)
    for i in range(4) {
      tak(k.at(i), bl.at(2 * i), "1", i == 1)
      tak(k.at(i), bl.at(2 * i + 1), "0", false)
    }
    knoop(r, "100", [test $1 \/ 2$], true)
    knoop(m.at(0), "110", [test $3 \/ 4$], true)
    knoop(m.at(1), "010", [test $1 \/ 4$], false)
    for (i, (c, d)) in (("111", $7 \/ 8$), ("101", $5 \/ 8$), ("011", $3 \/ 8$), ("001", $1 \/ 8$)).enumerate() {
      knoop(k.at(i), c, [test #d], i == 1)
    }
    for (i, c) in ("111", "110", "101", "100", "011", "010", "001", "000").enumerate() {
      knoop(bl.at(i), c, none, i == 2)
    }
    for (x, t) in ((0, "MSB"), (3, "bit 2"), (6, "LSB"), (9, "resultaat")) {
      content((x, 3.9), text(size: 8pt, weight: "bold", t))
    }
  }),
  caption: [Binaire zoektocht van een 3-bit SAR: tak 1 als $V_"in"$ boven de geteste fractie van $V_"ref"$ ligt],
  label: <fig:L18-sar-boom>,
)

@fig:L18-sar-verloop toont hoe $V_"DAC"$ zo bij elke klokpuls dichter naar $V_"in"$ toeloopt.

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    let h = 4.6
    fig-pijl-lijn((0, 0), (10.2, 0), dubbel: false)
    fig-pijl-lijn((0, 0), (0, 5.0), dubbel: false)
    content((0, 5.3), text(size: 8pt)[$V_"DAC" \/ V_"ref"$])
    content((10.9, 0), text(size: 8pt)[klok])
    for (v, l) in ((0.25, $1 \/ 4$), (0.5, $1 \/ 2$), (0.75, $3 \/ 4$), (1.0, $1$)) {
      line((-0.08, v * h), (0.08, v * h), stroke: 0.7pt + slate)
      content((-0.45, v * h), text(size: 8pt, l))
    }
    line((0, 0.634 * h), (9.8, 0.634 * h), stroke: (paint: schoolOrange, thickness: 0.9pt, dash: "dashed"))
    content((10.25, 0.634 * h), text(fill: schoolOrange)[$V_"in"$])
    let v = (0.5, 0.75, 0.625, 0.6875, 0.65625, 0.640625)
    let pts = ()
    for (i, y) in v.enumerate() {
      pts.push((i * 1.6, y * h))
      pts.push(((i + 1) * 1.6, y * h))
      content(((i + 0.5) * 1.6, 0.45), text(weight: "bold", ("1", "0", "1", "0", "0", "0").at(i)))
      content(((i + 0.5) * 1.6, -0.35), text(size: 8pt, str(i + 1)))
    }
    line(..pts, stroke: 1.3pt + schoolBlue)
  }),
  caption: [6-bit SAR: per klokpuls blijft de bit 1 als $V_"DAC"$ niet boven $V_"in"$ komt, resultaat $101000$],
  label: <fig:L18-sar-verloop>,
)

Elke bit kost één klokperiode, dus de omzettijd is voorspelbaar en hangt niet van $V_"in"$ af:

#frm(
  "Omzettijd SAR",
  $t_"max" = N dot T$,
  [met $t_"max"$ de omzettijd [s], $N$ het aantal bits en $T = 1\/f$ de klokperiode bij klokfrequentie $f$ [s].],
)

Met een klok van 1 MHz duurt 10 bit dus 10 µs. Je kunt vroeger stoppen en krijgt dan sneller een resultaat met minder bits. De S/H is nodig, want als $V_"in"$ halverwege verandert, kloppen de al gekozen bits niet meer. De SAR is het meest gebruikte compromis tussen snelheid en resolutie (audio, real-time DAQ).

=== Flash <sec:adc-flash>

Een *flash ADC* (parallel converter) vergelijkt $V_"in"$ in één keer met alle niveaus. Een weerstandsladder verdeelt $V_"ref"$, elk niveau heeft een eigen comparator en een *priority encoder* maakt van hun uitgangen een binaire code (@fig:L18-flash).

#figure(
  image("assets/L18-flash.png", width: 6.1cm),
  caption: [3-bit flash ADC],
  label: <fig:L18-flash>,
)

*Voordelen:*
- *Snelste type:* nanoseconden
- *S/H:* vaak niet nodig

*Nadelen:*
- *Schaalt slecht:* $2^N - 1$ comparatoren, al 1023 bij 10 bit
- *Resolutie:* praktisch onder 11 bit

Je ziet hem in oscilloscopen, video en camerasensoren.

=== Integrerende ADC's <sec:adc-integrerend>

De vorige types meten de waarde op één moment. Een *integrerende ADC* middelt de ingang over een meettijd, zoals een emmer die vult met wat er in die tijd binnenkomt. Ruis met gemiddelde nul valt daardoor grotendeels weg, en een S/H is niet nodig. Daar staat tegenover dat hij traag is.

==== Voltage-to-frequency <sec:adc-vf>

Een *VCO* (voltage controlled oscillator) maakt pulsen met een frequentie die stijgt met de ingangsspanning. Een poort laat ze een vaste tijd door en een teller telt ze (@fig:L18-vf).

#figure(
  image("assets/L18-vf.png", width: 9.0cm),
  caption: [Voltage-to-frequency: meer spanning geeft meer pulsen per meettijd],
  label: <fig:L18-vf>,
)

De uitgang is maar *één draad*, wat handig is over lange afstand en makkelijk optisch te isoleren. Je kunt de omzetter met een integrator en comparator bouwen (@fig:L18-integrator). De integrator loopt op tot de referentiespanning $V_"ref"$, wordt dan ontladen en begint opnieuw:

#figure(
  image("assets/L18-integrator.png", width: 7.0cm),
  caption: [Integrator met comparator (de reset is niet getekend)],
  label: <fig:L18-integrator>,
)

#frm(
  "Voltage-to-frequency",
  $V_"int" = -(V_"in" t) / (R C), quad f_"out" = 1 / T_"int" = V_"in,mean" / (V_"ref" R C)$,
  [met $V_"int"$ de uitgang van de integrator [V], $V_"in"$ de ingang en $V_"in,mean"$ haar gemiddelde over $T_"int"$ [V], $t$ de tijd [s], $R$ en $C$ de weerstand en condensator, $T_"int"$ de tijd tot $V_"ref"$ [s], $V_"ref"$ de referentiespanning [V] en $f_"out"$ de pulsfrequentie [Hz].],
)

==== Single slope <sec:adc-single-slope>

Bij *single slope* loopt de integrator op met een vaste helling, tot hij even groot is als $V_"in"$. Een teller telt intussen klokpulsen, dus een grotere spanning geeft een hoger getal. Het probleem is dat de helling van $R$, $C$ en de klok afhangt. Vooral een condensator verandert met temperatuur en tijd, en die drift komt rechtstreeks in het resultaat.

==== Dual slope <sec:adc-dual-slope>

*Dual slope* meet met twee hellingen door dezelfde integrator, zodat die drift wegvalt. De schakeling staat in @fig:L18-dual-schema, de hellingen in @fig:L18-dual-slope.

#figure(
  image("assets/L18-ds-schema.png", width: 10.1cm),
  caption: [Schakeling van de dual slope ADC],
  label: <fig:L18-dual-schema>,
)

+ *Reset:* de condensator wordt ontladen en de teller staat op 0.
+ *Opladen:* de integrator integreert $V_"in"$ tot de teller overloopt bij zijn maximum MC. Die tijd $T_1$ ligt vast.
+ *Ontladen:* de schakelaar kiest $V_"ref"$ met een teken tegengesteld aan $V_"in"$, zodat de integrator met een vaste helling terug naar 0 V loopt. De teller begint weer bij 0.
+ *Stop:* bij 0 V blokkeert de nuldoorgangsdetector de klok. De tellerstand is het resultaat.

#figure(
  image("assets/L18-ds-hellingen.png", width: 8cm),
  caption: [Een grotere $V_"in"$ laadt dieper op en heeft dus een langere ontlaadtijd $t_r$],
  label: <fig:L18-dual-slope>,
)

De teller doet MC klokpulsen over het opladen, dus is $T_1 = "MC" \/ f_"clock"$. Daarna staat op de integrator:

$ V_o = -(V_"in" "MC") / (R C f_"clock") $

Het ontladen duurt $t_r = "Count" \/ f_"clock"$. In die tijd brengt $V_"ref"$ de uitgang terug naar nul:

$ 0 = -(V_"in" "MC") / (R C f_"clock") + (V_"ref" "Count") / (R C f_"clock") $

De factor $R C f_"clock"$ valt weg:

#frm(
  "Dual slope",
  $"Count" = V_"in" "MC" / V_"ref"$,
  [met Count de tellerstand na het ontladen, MC de maximale tellerstand, $V_"in"$ de ingangsspanning [V] en $V_"ref"$ de grootte van de referentiespanning [V].],
)

De nauwkeurigheid hangt dus niet af van $R$, $C$ of de klok, enkel van $V_"ref"$. Daarom wordt dual slope veel gebruikt in digitale multimeters en paneelmeters.

*50 Hz-netbrom* verdwijnt als $T_1$ een geheel aantal netperiodes duurt. $V_"in"$ wordt namelijk enkel tijdens $T_1$ geïntegreerd, en het gemiddelde van een volle sinusperiode is nul:

#frm(
  "Integratietijd tegen netbrom",
  $T_1 = n dot 20 " ms"$,
  [met $T_1$ de oplaadtijd [ms] en $n$ een geheel aantal periodes van het 50 Hz-net.],
)

Bij een net van 60 Hz neem je veelvouden van 16.67 ms. Sommige multimeters integreren over $100 "ms"$, een geheel veelvoud van zowel $20 "ms"$ ($50 "Hz"$) als $16.67 "ms"$ ($60 "Hz"$), waardoor beide netfrequenties tegelijk wegvallen. Ken voor het examen de schakelingen van de dual-slope-, de V/F- en de SAR-ADC.

=== Sigma-delta <sec:adc-sigma-delta>

Een *sigma-delta ADC* gebruikt enkel een 1-bit DAC en 1-bit comparator, maar werkt veel sneller dan de gevraagde datasnelheid (*oversampling*, @fig:L18-sigma-delta).

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    // Sigma-delta modulator stippelkader
    rect((1.05, 0.15), (7.65, 4.15), stroke: (paint: slate, thickness: 0.65pt, dash: "dashed"), radius: 0.12)
    content((3.15, 4.38), text(size: 7pt, fill: slate)[Sigma-delta modulator])

    // V_IN -> Sommatieknooppunt -> Integrator -> Latched Comparator -> 1-bit stream -> Filter+Decimator
    circle((0.55, 2.75), radius: 0.065, fill: white, stroke: 0.8pt + slate)
    content((0.15, 2.75), text(size: 7.5pt)[$V_"IN"$])
    fig-pijl-lijn((0.62, 2.75), (1.35, 2.75), dubbel: false)
    content((1.22, 2.98), text(size: 7pt)[$+$])

    circle((1.7, 2.75), radius: 0.35, fill: white, stroke: 0.85pt + slate)
    content((1.7, 2.75), text(size: 10pt)[$Sigma$])
    content((1.4, 2.2), text(size: 7.5pt)[$-$])

    fig-pijl-lijn((2.05, 2.75), (2.75, 2.75), dubbel: false)
    line(
      (2.75, 2.15),
      (2.75, 3.35),
      (3.95, 2.75),
      close: true,
      fill: schoolBlue.lighten(93%),
      stroke: 0.85pt + schoolBlue,
    )
    content((3.12, 2.75), text(size: 9.5pt)[$integral$])
    content((3.35, 3.55), text(size: 7pt)[Integrator])

    fig-pijl-lijn((3.95, 2.75), (4.65, 2.75), dubbel: false)
    line(
      (4.65, 2.05),
      (4.65, 3.35),
      (6.05, 2.7),
      close: true,
      fill: schoolTeal.lighten(92%),
      stroke: 0.85pt + schoolTeal,
    )
    content((4.85, 2.92), text(size: 7pt)[$+$])
    content((4.85, 2.45), text(size: 7pt)[$-$])
    // Hysterese/latch symbooltje in comparator
    line((5.0, 2.55), (5.2, 2.55), (5.2, 2.85), (5.4, 2.85), stroke: 0.7pt + slate)
    // Ground aan comparator -
    line((4.65, 2.45), (4.35, 2.45), (4.35, 2.15), stroke: 0.75pt + slate)
    line((4.18, 2.15), (4.52, 2.15), (4.35, 1.92), close: true, fill: white, stroke: 0.75pt + slate)
    // Klok K*f_s
    circle((5.35, 3.85), radius: 0.055, fill: white, stroke: 0.75pt + slate)
    fig-pijl-lijn((5.35, 3.79), (5.35, 3.04), dubbel: false)
    content((5.85, 3.85), text(size: 7pt)[Klok $K f_s$])
    content((6.35, 3.35), text(size: 7pt)[Comparator \ (1-bit ADC)])

    // Naar digitaal filter en decimator
    fig-pijl-lijn((6.05, 2.7), (9.05, 2.7), dubbel: false)
    content((8.35, 2.3), text(size: 6.8pt)[1-bit data, \ $K f_s$])
    fig-blok(
      (9.05, 2.0),
      (11.05, 3.4),
      text(size: 7.5pt)[Digitaal filter \ & decimator],
      "df",
      kleur: schoolOrange,
      vul: schoolOrange.lighten(90%),
    )
    circle((10.05, 3.95), radius: 0.055, fill: white, stroke: 0.75pt + slate)
    fig-pijl-lijn((10.05, 3.89), (10.05, 3.4), dubbel: false)
    content((10.35, 3.95), text(size: 7pt)[$f_s$])
    fig-pijl-lijn((11.05, 2.7), (12.05, 2.7), dubbel: false)
    line((11.4, 2.52), (11.65, 2.88), stroke: 0.75pt + slate)
    content((11.65, 3.1), text(size: 7pt)[$N$ bits \ $@ f_s$])

    // 1-bit DAC in de feedback-lus
    circle((7.15, 2.7), radius: 0.05, fill: slate, stroke: none)
    line((7.15, 2.7), (7.15, 1.15), stroke: 0.8pt + slate)
    fig-pijl-lijn((7.15, 1.15), (4.65, 1.15), dubbel: false)
    rect((2.75, 0.75), (4.65, 1.55), fill: white, stroke: 0.85pt + schoolOrange, radius: 0.1)
    circle((3.2, 1.15), radius: 0.055, fill: slate, stroke: none)
    circle((4.1, 1.4), radius: 0.055, fill: white, stroke: 0.8pt + slate)
    circle((4.1, 0.9), radius: 0.055, fill: white, stroke: 0.8pt + slate)
    line((3.2, 1.15), (4.05, 1.38), stroke: 0.85pt + schoolOrange)
    line((4.1, 1.46), (4.1, 1.72), stroke: 0.7pt + slate)
    content((3.72, 1.78), text(size: 6.5pt)[$+V_"REF"$])
    line((4.1, 0.84), (4.1, 0.56), stroke: 0.7pt + slate)
    content((4.1, 0.42), text(size: 6.5pt)[$-V_"REF"$])
    content((2.2, 0.65), text(size: 7pt)[1-bit DAC])

    line((2.75, 1.15), (1.7, 1.15), stroke: 0.8pt + slate)
    fig-pijl-lijn((1.7, 1.15), (1.7, 2.4), dubbel: false)
  }),
  caption: [Sigma-delta ADC],
  label: <fig:L18-sigma-delta>,
)

+ Het verschil tussen $V_"in"$ en de uitgang van de 1-bit DAC ($plus.minus V_"ref"$) gaat naar de integrator.
+ Op elke klokpuls (frequentie $K f_s$, met $K$ de oversamplingfactor en $f_s$ de uiteindelijke samplefrequentie) kijkt de comparator of de integrator boven of onder 0 V staat. Die bit stuurt ook de DAC, die de integrator zo terugduwt.
+ Die terugkoppeling houdt de gemiddelde DAC-spanning gelijk aan $V_"in"$. Een hogere $V_"in"$ vraagt dus meer $+V_"ref"$-pulsen, waardoor het *aandeel enen* in de bitstroom een maat is voor $V_"in"$ (@fig:L18-sd-golf).
+ Een *digital filter* middelt de bits tot een getal van $N$ bits en een *decimator* verlaagt de datasnelheid naar $f_s$.

#figure(
  image("assets/L18-sd-golf.png", width: 10.0cm),
  caption: [Bij $V_"in" = 0$ is de helft van de bits 1, bij $+V_"ref" \/ 2$ driekwart],
  label: <fig:L18-sd-golf>,
)

De resolutie gaat tot 32 bit, maar het type is het traagste.

== Welke ADC kies je? <sec:adc-vergelijking>

@fig:L18-overzicht zet de types naast elkaar.

#figure(
  table(
    columns: (auto, auto, auto, auto, 1fr),
    align: left,
    table.header([*Type*], [*Resolutie*], [*Snelheid*], [*Vermogen*], [*Toepassing*]),
    [Integrerend], [hoog (tot 20 bit)], [traag (> 100 µs)], [matig tot hoog], [multimeter, paneelmeter, telemetrie op afstand],
    [SAR], [matig (tot 14 bit)], [matig (> 1 µs)], [laag tot matig], [datacommunicatie, telecom, real-time DAQ, embedded],
    [Sigma-delta], [zeer hoog (tot 32 bit)], [traagst (> 1 ms)], [matig tot hoog], [audio met hoge resolutie, precisiemeting],
    [Flash], [laag (< 11 bit)], [snelst (ns)], [--], [oscilloscoop, camerasensor],
  ),
  caption: [Overzicht van de ADC-types],
  label: <fig:L18-overzicht>,
)

- *Traag signaal, veel precisie:* integrerend of sigma-delta.
- *Real-time met gewone snelheid:* SAR.
- *Zeer snel, weinig bits:* flash.

#examenbox[Een *personenweegschaal* meet een traag signaal dat schommelt terwijl je staat. Kies *integrerend (dual slope)*, dat die schommeling uitmiddelt. SAR en flash meten één moment en zijn nodeloos snel. Oefenvraag: zie @sec:ex-mc-adc.]
