#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/18.ADC.pdf | examenvragen 25-26 (vraag 20) + oefenvraag E10

= ADC -- Analog to Digital Conversion <ch:adc>

Een *ADC* (analog-to-digital converter) zet een analoge spanning om in een binair getal. Een meting is daarmee klaar voor de computer.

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
    fig-blok((6.35, 1.25), (8.15, 4.15), text(size: 8pt)[A/D \ converter], "adc", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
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
    fig-blok((6.35, -0.05), (8.15, 0.8), text(size: 7.5pt)[Stuur- en \ statuslogica], "ctrl", kleur: schoolOrange, vul: schoolOrange.lighten(90%))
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
  caption: [Basis-ADC: ingangsmultiplexer, sample-and-hold, ADC, uitgangslatches en stuurlogica (slide 4)],
  label: <fig:L18-blokschema>,
)

== Sample-and-hold <sec:sample-and-hold>

Een *sample-and-hold* (S/H) neemt de ingangsspanning $V_"in"$ op een bepaald moment over en houdt ze constant tijdens de omzetting. Dat is nodig omdat een omzetting tijd kost, van enkele milliseconden tot microseconden. Hoe hoger de gewenste resolutie en nauwkeurigheid, hoe langer de meting duurt. Het type ADC bepaalt dus hoeveel metingen per seconde mogelijk zijn.

Zonder sample-and-hold fungeert de volledige omzettijd van de ADC als de *aperture time* $T_x$. Bij bijvoorbeeld 2000 metingen per seconde mag $T_x$ hoogstens $1\/2000 = 500 mu"s"$ zijn. Verandert de ingang tijdens $T_x$, dan ontstaat er een meetfout (de aperture error). Het toevoegen van een S/H verkleint de effectieve aperture time drastisch tot de openingstijd van de schakelaar (enkele nanoseconden), waardoor snelle signalen nauwkeurig worden vastgehouden voor de ADC. Alleen integrerende ADC's hebben hier inherent minder last van, omdat ze de ingang over de meettijd uitmiddelen.

#grid(
  columns: (1fr, 1.2fr),
  gutter: 1em,
  align: horizon,
  [
    De S/H bestaat uit een schakelaar, een condensator en een buffer. Staat de schakelaar aan (*sample*), dan volgt de condensator de ingang. Gaat de schakelaar uit (*hold*), dan houdt de condensator de spanning vast. De ADC meet de spanning van de condensator.
  ],
  figure(
    fig-canvas(length: 0.85cm, {
      import cetz.draw: *
      // Boven: schakeling V_IN -> schakelaar -> condensator C_H -> buffer A1 -> V_OUT
      circle((0.35, 4.25), radius: 0.06, fill: white, stroke: 0.8pt + slate)
      content((0.05, 4.25), text(size: 7.5pt)[$V_"IN"$])
      line((0.41, 4.25), (1.05, 4.25), (1.05, 3.95), (1.65, 3.95), (1.65, 4.25), (3.85, 4.25), stroke: 0.8pt + slate)
      line((1.05, 3.78), (1.65, 3.78), stroke: 1.0pt + schoolBlue)
      line((1.35, 3.78), (1.35, 2.85), stroke: 0.8pt + slate)
      circle((1.35, 2.78), radius: 0.06, fill: white, stroke: 0.8pt + slate)
      content((1.35, 2.38), text(size: 7pt)[Sample- \ signaal])

      // Blokgolf sample-signaal (On / Off)
      line((2.15, 2.4), (2.6, 2.4), (2.6, 3.05), (3.05, 3.05), (3.05, 2.4), (3.5, 2.4), stroke: 0.8pt + schoolBlue)
      content((4.05, 3.05), text(size: 6.5pt, fill: slate)[On])
      content((4.05, 2.4), text(size: 6.5pt, fill: slate)[Off])

      // Houdcondensator C_H naar massa
      circle((2.55, 4.25), radius: 0.045, fill: slate, stroke: none)
      line((2.55, 4.25), (2.55, 3.82), stroke: 0.8pt + slate)
      line((2.32, 3.82), (2.78, 3.82), stroke: 1.2pt + schoolBlue)
      line((2.32, 3.65), (2.78, 3.65), stroke: 1.2pt + schoolBlue)
      line((2.55, 3.65), (2.55, 3.4), stroke: 0.8pt + slate)
      line((2.38, 3.4), (2.72, 3.4), stroke: 0.8pt + slate)
      line((2.45, 3.32), (2.65, 3.32), stroke: 0.8pt + slate)

      // Unity-gain buffer opamp A_1
      line((3.85, 3.6), (3.85, 4.55), (5.0, 4.08), close: true, fill: schoolBlue.lighten(93%), stroke: 0.85pt + schoolBlue)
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
      bezier((ox, oy + 0.55), (ox + 1.4, oy + 0.9), (ox + 0.55, oy + 1.15), (ox + 0.95, oy + 1.15), stroke: (paint: slate, thickness: 0.7pt, dash: "dashed"))
      bezier((ox + 1.4, oy + 0.9), (ox + 3.0, oy + 0.45), (ox + 1.9, oy + 0.35), (ox + 2.4, oy + 0.35), stroke: (paint: slate, thickness: 0.7pt, dash: "dashed"))
      bezier((ox + 3.0, oy + 0.45), (ox + 5.2, oy + 0.75), (ox + 3.8, oy + 0.95), (ox + 4.4, oy + 0.6), stroke: (paint: slate, thickness: 0.7pt, dash: "dashed"))

      // Track-and-hold trapvormig verloop
      line((ox, oy + 0.55), (ox + 0.4, oy + 0.85), (ox + 0.7, oy + 1.0), (ox + 1.35, oy + 1.0), (ox + 1.65, oy + 0.72), (ox + 2.15, oy + 0.52), (ox + 2.85, oy + 0.52), (ox + 3.25, oy + 0.65), (ox + 3.9, oy + 0.65), (ox + 4.25, oy + 0.72), (ox + 5.05, oy + 0.72), stroke: 1.05pt + schoolBlue)
      // Sample-pulsen onderaan
      for xs in (0.4, 1.35, 2.85, 3.9) {
        line((ox + xs - 0.3, oy), (ox + xs - 0.3, oy + 0.3), (ox + xs, oy + 0.3), (ox + xs, oy), stroke: 0.7pt + schoolOrange)
        line((ox + xs, oy + 0.3), (ox + xs, oy + 1.05), stroke: (paint: schoolGray, thickness: 0.5pt, dash: "dotted"))
      }
      content((ox + 3.4, oy + 1.15), text(size: 6.5pt, fill: schoolBlue)[Track/hold uitgang])
      content((ox + 1.05, oy + 1.28), text(size: 6.5pt, fill: slate)[Ingangssignaal])
    }),
    caption: [Sample-and-hold: schakelaar, condensator en buffer, de uitgang blijft constant tijdens het hold-interval (slide 8)],
    label: <fig:L18-sample-hold>,
  ),
)

=== Aperture error <sec:aperture>

De fout $Delta V_x$ tijdens de aperture time is de verandering van de ingang in die tijd, dus $Delta V_x = (d V_a \/ d t) T_x$. Voor een sinus $V_a = V sin(2 pi f t)$ is de verandering het grootst in de nuldoorgang. Daar is $d V_a \/ d t = V 2 pi f$.

#frm(
  "Aperture error",
  $Delta V_x = V dot 2 pi f dot T_x$,
  [De fout is evenredig met de amplitude, de frequentie en de aperture time.],
)

met:
- $Delta V_x$ --- fout door verandering tijdens de omzetting [V]
- $V$ --- amplitude van de sinus [V]
- $f$ --- frequentie van het ingangssignaal [Hz]
- $T_x$ --- aperture time [s]

De fout mag niet groter zijn dan 1 LSB over het volledige bereik van $2V$ (piek tot piek). Dit levert de maximale aperture time $T_x$ op.

#frm(
  "Maximale aperture time",
  $T_x = (Delta V_x) / (2 V) dot 1 / (pi f) = 1 / 2^N dot 1 / (pi f)$,
  [Met $Delta V_x = 2V \/ 2^N$ (1 LSB) volgt dat meer bits of een hogere frequentie een kortere aperture time eisen.],
)

met:
- $N$ --- aantal bits van de ADC [-]

#oefening(title: "Aperture time voor een sinus van 1 kHz")[
  *Gegeven:* sinus van $1 "kHz"$, ADC van 10 bit.

  *Gevraagd:* maximale aperture time $T_x$, en de bemonsteringsperiode volgens Nyquist.

  *Oplossing:*
  Voor een $N$-bit ADC en een sinus met frequentie $f$ geldt
  $ T_x = 1 / (2^N pi f) quad quad f_s = 2 f quad quad T_"nyq" = 1 / f_s $
  - *Stap 1, aperture time:* $T_x = 1 \/ (2^10 dot pi dot 1000) = 1 \/ (1024 dot 3141.6) approx 311 "ns"$.
  - *Stap 2, Nyquist:* $f_s = 2 dot 1000 = 2000 "Hz"$, dus $T_"nyq" = 1\/2000 = 500 mu"s"$.
  - *Check:* de aperture time (311 ns) is veel korter dan de bemonsteringsperiode (500 µs). Een S/H houdt de waarde vast zodat de trage ADC genoeg tijd krijgt.

  *Kerninzicht:* de eis op $T_x$ is veel strenger dan de bemonsteringsperiode, dus komt er een S/H vóór de ADC. Het bemonsteringstheorema staat in @sec:nyquist.
]

== Specificaties <sec:adc-specs>

=== Resolutie en kwantisatie <sec:adc-resolutie>

*Kwantisatie* is het afronden van een continue spanning op het dichtstbijzijnde van $2^N$ discrete niveaus. De afstand tussen twee niveaus is de resolutie $q$, ook de grootte van 1 LSB genoemd.

#frm(
  "Resolutie van een ADC",
  $q = "FSR" / 2^N$,
  [De stapgrootte is het volledige bereik gedeeld door het aantal niveaus.],
)

met:
- $q$ --- resolutie, grootte van 1 LSB [V]
- $"FSR"$ --- full scale range, het volledige ingangsbereik [V]
- $N$ --- aantal bits [-]

Een ADC rondt af naar het dichtstbijzijnde niveau. De *kwantisatiefout* is dus maximaal $plus.minus q \/ 2$. Een ADC met meer bits $N$ kwantiseert fijner.

#grid(
  columns: (1.3fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L18-kwantisatie.png", width: 100%),
    caption: [Kwantisatie van een sinus op 2 bit en 3 bit (slide 9)],
    label: <fig:L18-kwantisatie>,
  ),
  figure(
    image("assets/L18-fouten.png", width: 100%),
    caption: [Typische ADC-fouten: A ideaal, B gain error, C lineariteitsfout, D missing code, E offsetfout (slide 10)],
    label: <fig:L18-fouten>,
  ),
)

#waarschuwing[
  De toegelaten of maximale fout in LSB verschilt per situatie.
  #table(
    columns: (1fr, auto, auto),
    align: (left, left, left),
    table.header([*Situatie*], [*Maximale fout*], [*Formule*]),
    [Referentiespanning $V_"ref"$ van een DAC (@sec:dac-vref)], [$0.5$ LSB], [$(Delta V_"ref") / V_"ref" < 1 / (2 dot 2^N)$],
    [Kwantisatie van een ADC], [$plus.minus 0.5$ LSB], [$plus.minus q \/ 2$],
    [Aperture time van een ADC, over $2V$], [$1$ LSB], [$T_x = 1 / (2^N pi f)$],
  )
]

Ook de overdrachtskarakteristiek zelf kan fouten hebben. Bij een *gain error* is de helling verkeerd en bij een *offsetfout* is de karakteristiek verschoven. Een *lineariteitsfout* buigt de karakteristiek, en bij een *missing code* komt een digitale waarde nooit voor.

De theoretische signaal-ruisverhouding (SNR, signal to noise ratio) door kwantisatie hangt alleen van het aantal bits $N$ af.

#frm(
  "SNR van een ideale ADC",
  $"SNR" = 6.02 N + 1.76 "dB"$,
  [Elke extra bit geeft 6 dB meer SNR, en dus een halvering van de kwantisatiestap.],
)

met:
- $"SNR"$ --- signaal-ruisverhouding door kwantisatie [dB]
- $N$ --- aantal bits [-]

=== Conversietijd <sec:adc-conversietijd>

De conversietijd is de tijd die de ADC nodig heeft voor één meting. Bij $f_"meting"$ metingen per seconde mag de omzettijd hoogstens $1 \/ f_"meting"$ zijn. De conversietijd hangt af van het type: de ene ADC heeft $N$ klokcycli nodig (SAR), de andere een veelvoud van een vaste integratietijd (dual slope).

#oefening(title: "Resolutie en SNR van een 12-bit ADC")[
  *Gegeven:* 12-bit ADC met een bereik van $10 "V"$.

  *Gevraagd:* resolutie $q$ en theoretische SNR.

  *Oplossing:*
  Met het bereik $"FSR"$ (full scale range) en $N$ bits geldt
  $ q = "FSR" / 2^N quad quad "SNR" = 6.02 N + 1.76 quad ["dB"] $
  - *Stap 1, resolutie:* $q = 10 \/ 2^12 = 10 \/ 4096 = 2.44 "mV"$.
  - *Stap 2, SNR:* $"SNR" = 6.02 dot 12 + 1.76 = 74 "dB"$.
  - *Check:* de kwantisatiefout is maximaal $q\/2 = 1.22 "mV"$.

  *Kerninzicht:* $q$ is de volledige stap, de kwantisatiefout is maar de helft daarvan. Vergeet ook de term $1.76 "dB"$ niet.
]

#oefening(title: "Hoeveel bits voor een brugsignaal?")[
  *Gegeven:* brugsignaal van $10 "mV"$ volle schaal, ADC met een bereik van $10 "V"$, gewenste resolutie $1 mu"V"$.

  *Gevraagd:* aantal bits.

  *Oplossing:*
  Het bereik wordt in $M$ stappen van de resolutie $q$ verdeeld, en $N$ bits moeten al die stappen kunnen voorstellen:
  $ M = "FSR" / q quad quad N >= log_2 M $
  - *Stap 1, aantal niveaus:* $M = 10 "V" \/ 1 mu"V" = 10^7$.
  - *Stap 2, bits:* $N >= log_2(10^7) approx 23.3$, dus 24 bit.
  - *Stap 3, alternatief:* versterk het brugsignaal $1000 times$, zodat het het bereik van $10 "V"$ vult. De resolutie op de ingang blijft $1 mu"V"$, dus $10 "mV" \/ 1 mu"V" = 10^4$ niveaus. Dat past in 14 bit.
  - *Check:* $2^14 = 16384 > 10^4$ en $2^13 = 8192 < 10^4$.

  *Kerninzicht:* versterken tot het volle ADC-bereik spaart veel bits uit. Daarom staat er in een brugschakeling een instrumentatieversterker vóór de ADC (@ch:signaalconditionering).
]

== Types ADC <sec:adc-types>

=== Staircase ramp (niet-integrerend) <sec:adc-staircase>

Een *staircase ramp-ADC* telt omhoog tot een interne DAC dezelfde spanning geeft als de ingang $V_"in"$. Een teller geeft de code aan een DAC. Een comparator vergelijkt de DAC-uitgang met $V_"in"$. Zodra de DAC-uitgang $V_"in"$ bereikt, stopt de teller en geeft hij de code. Het nadeel is dat de omzettijd van de grootte van de ingang afhangt. Een grote spanning duurt langer dan een kleine.

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    // Comparator bovenaan links (- aan V_in, + aan DAC)
    circle((0.35, 3.7), radius: 0.06, fill: white, stroke: 0.8pt + slate)
    content((0.0, 3.7), text(size: 7.5pt)[$V_"in"$])
    fig-pijl-lijn((0.41, 3.7), (1.15, 3.7), dubbel: false)
    line((1.15, 2.9), (1.15, 4.0), (2.25, 3.45), close: true, fill: schoolBlue.lighten(93%), stroke: 0.85pt + schoolBlue)
    content((1.35, 3.7), text(size: 7pt)[$-$])
    content((1.35, 3.18), text(size: 7pt)[$+$])
    content((1.7, 2.7), text(size: 7pt)[Comparator])

    // Control logic + Start + Clock
    line((2.25, 3.45), (3.65, 3.45), stroke: 0.8pt + slate)
    fig-pijl-lijn((3.65, 3.45), (3.65, 2.95), dubbel: false)
    fig-pijl-lijn((4.65, 3.85), (4.65, 2.95), dubbel: false)
    content((4.65, 4.08), text(size: 7pt)[Start])
    fig-blok((3.3, 2.05), (5.0, 2.95), text(size: 7.5pt)[Stuurlogica], "ctl", vul: schoolOrange.lighten(90%), kleur: schoolOrange)
    fig-blok((5.7, 2.15), (6.75, 2.85), text(size: 7.5pt)[Klok], "clk", vul: white)
    fig-pijl-lijn((5.7, 2.5), (5.0, 2.5), dubbel: false)

    // Counter & DAC
    fig-pijl-lijn((4.15, 2.05), (4.15, 1.45), dubbel: false)
    fig-blok((3.3, 0.55), (5.0, 1.45), text(size: 7.5pt)[Teller], "cnt", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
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
      (gx, gy), (gx + 0.3, gy),
      (gx + 0.3, gy + 0.34), (gx + 0.6, gy + 0.34),
      (gx + 0.6, gy + 0.68), (gx + 0.9, gy + 0.68),
      (gx + 0.9, gy + 1.02), (gx + 1.2, gy + 1.02),
      (gx + 1.2, gy + 1.36), (gx + 1.5, gy + 1.36),
      (gx + 1.5, gy + 1.7), (gx + 1.8, gy + 1.7),
      (gx + 1.8, gy + 2.04), (gx + 2.15, gy + 2.04),
      stroke: 1.0pt + schoolBlue,
    )
  }),
  caption: [Staircase ramp-ADC: teller, DAC en comparator (slide 12)],
  label: <fig:L18-staircase>,
)

=== Successive approximation (SAR) <sec:adc-sar>

Een *SAR-ADC* (successive approximation register) zoekt de code bit per bit, te beginnen in het midden van het bereik. Voor elk bit zet de SAR de DAC in het midden van het resterende interval. De comparator zegt of $V_"in"$ erboven of eronder ligt. De omzettijd $t_"max"$ is vast.

#frm(
  "Omzettijd SAR",
  $t_"max" = N dot T$,
  [Een N-bit SAR heeft N klokcycli nodig, één per bit.],
)

met:
- $N$ --- aantal bits [-]
- $T$ --- klokperiode [s], met klokfrequentie $f = 1\/T$ en maximale bemonsteringsfrequentie $1 \/ (N T)$

De omzetting kan ook vroeger stoppen, met minder bits en dus minder precisie. De SAR wordt gebruikt voor bemonsteringsfrequenties $f_s$ onder 1 MHz.

#figure(
  image("assets/L18-sar.png", width: 75%),
  caption: [SAR-ADC: comparator, SAR-register en DAC, de zoekboom halveert het interval bij elke bit (slide 13)],
  label: <fig:L18-sar>,
)

=== Integrerende ADC <sec:adc-integrerend>

Een *integrerende ADC* integreert de ingangsspanning over een bepaalde tijd en leidt daaruit de code af. Omdat hij over de tijd uitmiddelt, onderdrukt hij ruis.

Een eenvoudige vorm is de *spanning-naar-frequentie-omzetter*. Een VCO (voltage controlled oscillator) maakt pulsen met een frequentie evenredig met de ingangsspanning $V_"in"$. Een poort laat die pulsen een vaste tijd door, en een teller telt ze.

*Single slope.* De integrator laadt de condensator op, waardoor zijn uitgang lineair verloopt:
$ V_"int" = -(V_"in" t) / (R C) $
Een teller meet de tijd $T$ tot $V_"int" = -V_"ref"$. Invullen van $t = T$ geeft
$ -V_"ref" = -(V_"in" T) / (R C) quad arrow.r.double quad T = (V_"ref" R C) / V_"in" $
De uitgangsfrequentie $f_"out"$ is het omgekeerde van die tijd.

#frm(
  "Single slope",
  $f_"out" = 1 / T = V_"in" / (V_"ref" R C)$,
  [De uitgangsfrequentie is evenredig met de ingangsspanning.],
)

met:
- $V_"in"$ --- gemiddelde ingangsspanning [V]
- $V_"ref"$ --- referentiespanning [V]
- $R, C$ --- weerstand [$Omega$] en condensator [F] van de integrator

De nauwkeurigheid hangt hier nog af van $R$, $C$ en de klok. De dual-slope-variant lost dat op.

*Dual slope.* De omzetting heeft twee fasen:

+ De teller start op nul en de condensator wordt kortgesloten om hem te ontladen. Daarna integreert de integrator $V_"in"$ tot de teller zijn maximale telwaarde $"MC"$ bereikt. De integratietijd is dus vast.
+ De ingang schakelt om naar $-V_"ref"$ en de teller begint opnieuw. De condensator ontlaadt met een vaste helling. Een nuldoorgangsdetector stopt de klok zodra de uitgang 0 V bereikt, en de stand van de teller is de code.

Fase 1 duurt $"MC" \/ f_"clock"$, waardoor de integrator uitkomt op
$ V_o = -(V_"in" "MC") / (R C f_"clock") $
Fase 2 duurt $"Count" \/ f_"clock"$ en telt daar een tegengestelde term bij op:
$ V_o = -(V_"in" "MC") / (R C f_"clock") + (V_"ref" "Count") / (R C f_"clock") $
Bij de nuldoorgang is $V_o = 0$, dus zijn beide termen even groot:
$ (V_"in" "MC") / (R C f_"clock") = (V_"ref" "Count") / (R C f_"clock") $

#frm(
  "Dual slope",
  $"Count" = V_"in" dot "MC" / V_"ref"$,
  [De teller staat bij de nuldoorgang op een waarde evenredig met $V_"in"$. $R$, $C$ en $f_"clock"$ vallen weg.],
)

met:
- $"Count"$ --- tellerstand bij de nuldoorgang, de digitale code [-]
- $"MC"$ --- maximale telwaarde van fase 1 [-]
- $V_"in"$ --- ingangsspanning [V]
- $V_"ref"$ --- grootte van de referentiespanning [V]

Omdat $"MC"$ en $V_"ref"$ constant zijn, hangt de nauwkeurigheid niet af van $R$, $C$ of de klok $f_"clock"$. De precisie kan dus zeer hoog zijn.

#figure(
  image("assets/L18-dual-slope.png", width: 80%),
  caption: [Dual-slope-ADC: integrator, nuldoorgangsdetector en teller, de integratorspanning loopt eerst met $V_"in"$, dan met $-V_"ref"$ terug naar 0 (slide 17)],
  label: <fig:L18-dual-slope>,
)

==== Onderdrukking van 50 Hz <sec:adc-50hz>

Een dual-slope-ADC onderdrukt 50 Hz netruis als de integratietijd $T_1$ een veelvoud van 20 ms is. De periode van 50 Hz is 20 ms, en het gemiddelde over een volledige sinusperiode is nul. Integreert de ADC dus over $n dot 20 "ms"$, dan valt de netstoring weg uit het resultaat.

#frm(
  "Integratietijd voor 50 Hz",
  $T_1 = n dot 20 "ms"$,
  [Een geheel aantal periodes van de netfrequentie.],
)

met:
- $n$ --- natuurlijk getal [-]

#examenvraag("oefenvraag E10", [Waarom onderdrukt een integrerende (dual-slope) ADC netruis van 50 Hz?],
  opties: (
    [omdat hij een ingebouwd filter heeft],
    [omdat hij integreert over een veelvoud van 20 ms, en de gemiddelde waarde van een volledige sinusperiode nul is],
    [omdat hij traag is],
    [omdat hij differentieel meet],
  ),
  juist: "B",
)[50 Hz heeft een periode van 20 ms. Integreer je over 20, 40, 60 ms enzovoort, dan is de bijdrage van de netspanning exact nul. 
  - *A* is fout, er zit geen filter in, de uitmiddeling is het filter.
  - *C* is fout, trage ADC's zonder dit integratiegedrag onderdrukken netruis niet.
  - *D* heeft er niets mee te maken. Is de netfrequentie 60 Hz, dan kies je $T_1$ als veelvoud van 16,67 ms.]

=== Sigma-delta <sec:adc-sigma-delta>

Een *sigma-delta ADC* meet met oversampling en heeft maar een 1-bit DAC nodig. Een modulator bemonstert zeer snel met 1 bit. Een digitaal decimatiefilter maakt daaruit een getal met veel bits. Zo haalt hij de hoogste resolutie, maar tegen de laagste snelheid.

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
    line((2.75, 2.15), (2.75, 3.35), (3.95, 2.75), close: true, fill: schoolBlue.lighten(93%), stroke: 0.85pt + schoolBlue)
    content((3.12, 2.75), text(size: 9.5pt)[$integral$])
    content((3.35, 3.55), text(size: 7pt)[Integrator])

    fig-pijl-lijn((3.95, 2.75), (4.65, 2.75), dubbel: false)
    line((4.65, 2.05), (4.65, 3.35), (6.05, 2.7), close: true, fill: schoolTeal.lighten(92%), stroke: 0.85pt + schoolTeal)
    content((4.85, 2.92), text(size: 7pt)[$+$])
    content((4.85, 2.45), text(size: 7pt)[$-$])
    // Hysterese/latch symbooltje in comparator
    line((5.0, 2.55), (5.2, 2.55), (5.2, 2.85), (5.4, 2.85), stroke: 0.7pt + slate)
    // Massa aan comparator -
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
    fig-blok((9.05, 2.0), (11.05, 3.4), text(size: 7.5pt)[Digitaal filter \ & decimator], "df", kleur: schoolOrange, vul: schoolOrange.lighten(90%))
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
  caption: [Sigma-delta ADC: integrator, comparator en 1-bit DAC in de lus, gevolgd door een digitaal filter (slide 20)],
  label: <fig:L18-sigma-delta>,
)

=== Vergelijking <sec:adc-vergelijking>

#figure(
  table(
    columns: (auto, auto, auto, auto, 1fr),
    align: (left, left, left, left, left),
    table.header([*Type*], [*Resolutie*], [*Conversietijd*], [*Vermogen*], [*Toepassing*]),
    [Integrerend], [hoog (tot 20 bit)], [traag ($> 100 mu"s"$)], [matig tot hoog], [multimeter, paneelmeters, telemetrie],
    [SAR], [matig (14 bit)], [matig ($> 1 mu"s"$)], [laag tot matig], [datacommunicatie, telecom, real-time DAQ, embedded],
    [Sigma-delta], [zeer hoog (tot 32 bit)], [traagst ($> 1 "ms"$)], [matig tot hoog], [hoogwaardige audio, precisiemeting],
  ),
  caption: [Overzicht van de ADC-types (slide 21)],
  label: <fig:L18-overzicht>,
)

Een weegschaal geeft enkele mV uit een brug, verandert traag en vraagt veel bits. Dat past bij sigma-delta.

#examenvraag("25-26 vraag 20", [Stel dat je een digitale personenweegschaal moet voorzien van een ADC. Welk type zou het best gebruikt worden?],
  opties: (
    [integrerende dual-slope ADC],
    [successive approximation (SAR) ADC],
    [sigma-delta ADC],
    [thermometer ADC],
  ),
  juist: "C",
)[Een weegschaal heeft een traag signaal en veel bits nodig. Sigma-delta haalt de hoogste resolutie (tot 32 bit) en mag hier traag zijn.
  - *A* is traag en nauwkeurig, maar haalt de resolutie van sigma-delta niet.
  - *B* is sneller maar heeft een beperkte resolutie (14 bit).
  - *D* (thermometer of flash) vergelijkt het signaal tegelijk met $2^N - 1$ niveaus en is razendsnel maar grof, het omgekeerde van wat hier nodig is.]

De andere vragen over de ADC staan bij de examenvragen (@ch:examenvragen).
