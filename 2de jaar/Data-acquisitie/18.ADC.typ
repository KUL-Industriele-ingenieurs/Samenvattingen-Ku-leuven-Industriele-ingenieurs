#import "../../school-template.typ": *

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
  caption: [Basis-ADC: ingangsmultiplexer, sample-and-hold, ADC, uitgangslatches en stuurlogica],
  label: <fig:L18-blokschema>,
)

In @fig:L18-blokschema werken vijf bouwblokken samen tijdens een meting.

- De *ingangsmultiplexer* schakelt telkens één analoog ingangskanaal ($A_1 dots A_m$) door naar de omzetter.
- De *sample-and-hold* neemt het gekozen signaal over en houdt het constant tijdens de omzetting.
- De *A/D converter* zet de vastgehouden spanning om in een binair woord van $N$ bits ($b_1 dots b_N$).
- De *uitgangslatches* bewaren het resultaat stabiel op de digitale uitgangen tot de volgende meting klaar is.
- De *stuur- en statuslogica* regelt kanaalkeuze, sample-moment, starten, uitlezen en opslaan in de latches.

== Specificaties <sec:adc-specs>

De prestaties van een ADC hangen af van zijn precisie en zijn snelheid. Resolutie en omzettingsfouten bepalen hoe fijn en nauwkeurig de ADC een spanning in bits omzet. De *conversion time* bepaalt hoe snel de ADC één meting afrondt.

=== Resolutie en quantization <sec:adc-resolutie>

*Quantization* rondt een continue spanning af op het dichtstbijzijnde van $2^N$ discrete niveaus. De afstand tussen twee opeenvolgende niveaus is de *resolutie* $q$, ook *1 LSB* (least significant bit, @sec:dac-fractie) genoemd, omdat een verandering van het minst significante bit precies één stap $q$ oplevert.

#frm(
  "Resolutie van een ADC",
  $q = "FSR" / 2^N$,
  [De stapgrootte is het volledige ingangsbereik gedeeld door het aantal niveaus.],
)

met:
- $q$ --- resolutie, grootte van 1 LSB [V]
- $"FSR"$ --- full scale range, het volledige ingangsbereik [V]
- $N$ --- aantal bits [-]

Voor een unipolaire ADC (bereik $0$ tot referentiespanning $V_"ref"$, @sec:sc-types) is de full scale range $"FSR" = V_"ref"$, zodat $q = V_"ref" \/ 2^N$.

Door dat afronden wijkt de gekwantiseerde waarde altijd tot een halve stapgrootte af van de echte ingangsspanning. Zelfs een ideale ADC geeft dus een onvermijdelijke *quantization error* van maximaal $plus.minus q \/ 2$ (@fig:L18-kwantisatie). Dat afrondverschil werkt als *quantization noise*. Meer bits $N$ verkleinen de stapgrootte $q$, waardoor de theoretische *signaal-ruisverhouding* (*SNR*, signal to noise ratio) stijgt.

#figure(
  image("assets/L18-kwantisatie.png", width: 9.5cm),
  caption: [Quantization van een sinus op 2 bit en 3 bit],
  label: <fig:L18-kwantisatie>,
)

#frm(
  "SNR van een ideale ADC",
  $"SNR" = 6.02 N + 1.76 "dB"$,
  [Elke extra bit geeft ongeveer 6 dB meer SNR, omdat de stapgrootte $q$ halveert.],
)

met:
- $"SNR"$ --- signaal-ruisverhouding door quantization [dB]
- $N$ --- aantal bits [-]

Om resolutie $q$ en SNR te benutten, moet het signaal de full scale range $"FSR"$ goed vullen. Versterk een klein sensorsignaal (bv. $10 "mV"$ uit een brug) daarom altijd tot de volledige FSR van de ADC (@ch:signaalconditionering). Om $1 thin mu"V"$ te onderscheiden op een $10 "V"$-ADC heb je zonder versterker $"FSR" \/ q = 10 "V" \/ 1 thin mu"V" = 10^7$ stappen nodig, dus minstens 24 bit ($2^23 < 10^7 < 2^24$). Als je het $10 "mV"$-signaal eerst $1000 times$ voorversterkt tot $10 "V"$, wordt een stap van $1 thin mu"V"$ aan de ingang $1 "mV"$ op de ADC. Dan volstaan $10 "V" \/ 1 "mV" = 10^4$ stappen, en dus 14 bit ($2^14 = 16384$). Uitgewerkte voorbeelden staan in @ch:examenvragen.

Los van quantization noise treden bij een echte ADC vier *hardwarematige fouten* op in de overdrachtskarakteristiek (@fig:L18-fouten).

#table(
  columns: (auto, 1fr),
  table.header([*Fout*], [*Betekenis*]),
  [*Gain error*], [de helling van de karakteristiek wijkt af van de ideale waarde],
  [*Offsetfout*], [de volledige karakteristiek verschuift ten opzichte van nul],
  [*Lineariteitsfout*], [de stapgroottes verschillen onderling, waardoor de curve buigt],
  [*Missing code*], [een digitale uitgangswaarde komt nooit voor als de ingang oploopt],
)

#figure(
  image("assets/L18-fouten.png", width: 10.5cm),
  caption: [Typische ADC-fouten: A ideaal, B gain error, C lineariteitsfout, D missing code, E offsetfout],
  label: <fig:L18-fouten>,
)

#waarschuwing[
  De toegelaten of maximale fout in LSB verschilt per situatie.
  #table(
    columns: (1fr, auto, auto),
    align: (left, left, left),
    table.header([*Situatie*], [*Maximale fout*], [*Formule*]),
    [Referentiespanning $V_"ref"$ van een DAC (@sec:dac-vref)],
    [$0.5$ LSB],
    [$(Delta V_"ref") / V_"ref" < 1 / (2 dot 2^N)$],

    [Quantization van een ADC], [$plus.minus 0.5$ LSB], [$plus.minus q \/ 2$],
    [Aperture time $T_x$ van een ADC (@sec:aperture), over piek-tot-piekbereik $2 V$], [$1$ LSB], [$T_x = 1 / (2^N pi f)$],
  )
]

=== Conversion time <sec:adc-conversietijd>

De *conversion time* is de tijd die de ADC nodig heeft voor één meting. Als je $f_"meting"$ metingen per seconde wilt uitvoeren, mag de conversion time hoogstens $1 \/ f_"meting"$ duren. Die tijd hangt af van het ADC-type. Een SAR-ADC heeft $N$ klokcycli nodig voor $N$ bits, terwijl een dual-slope-ADC een veelvoud van een vaste integratietijd gebruikt.

== Sample-and-hold <sec:sample-and-hold>

Een *sample-and-hold* (S/H) neemt de ingangsspanning $V_"in"$ op één moment over en houdt ze constant tijdens de omzetting. Dat is nodig omdat een omzetting tijd kost, van enkele microseconden tot milliseconden. Hoe hoger de gewenste resolutie en nauwkeurigheid, hoe langer de meting duurt. Het type ADC bepaalt daardoor hoeveel metingen per seconde mogelijk zijn.

Zonder sample-and-hold is de volledige omzettijd gelijk aan de *aperture time* $T_x$. Bij $f_"meting" = 2000$ metingen per seconde mag aperture time $T_x$ bijvoorbeeld hoogstens $T_x = 1 \/ f_"meting" = 1 \/ 2000 = 500 thin mu"s"$ duren. Als de ingang tijdens aperture time $T_x$ verandert, dan ontstaat een *aperture error*. Een S/H verkort de effectieve aperture time tot de korte schakeltijd bij het openen van de schakelaar (enkele nanoseconden). Daardoor blijft het signaal tijdens de hele omzetting stabiel. Alleen integrerende ADC's hebben hier minder last van, omdat ze over de meettijd uitmiddelen.

#grid(
  columns: (1fr, 1.2fr),
  gutter: 1em,
  align: horizon,
  [
    De S/H bestaat uit een schakelaar, een condensator en een spanningsvolger (buffer $A_1$) (@fig:L18-sample-hold). Als het *sample*-signaal hoog is, staat de schakelaar aan en volgt de condensator de ingangsspanning. Zodra de schakelaar uit gaat (*hold*), houdt de condensator die spanning vast. Buffer $A_1$ heeft een zeer hoge ingangsimpedantie zodat de condensator niet ontlaadt, en geeft de vastgehouden spanning door aan de ADC.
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
    caption: [Sample-and-hold: schakelaar, condensator en buffer, de uitgang blijft constant tijdens het hold-interval],
    label: <fig:L18-sample-hold>,
  ),
)

=== Aperture error <sec:aperture>

Omdat de omzetting tijd kost, geeft een veranderend signaal $V_a$ tijdens aperture time $T_x$ een meetfout $Delta V_x = (d V_a \/ d t) T_x$. Voor het slechtste geval reken je met een sinus van volle schaal $V_a = V sin(2 pi f t)$ bij zijn nuldoorgang. Daar is de helling $d V_a \/ d t = V dot 2 pi f cos(2 pi f t)$ maximaal (want $cos(0) = 1$) en gelijk aan $V dot 2 pi f$.

#frm(
  "Aperture error",
  $Delta V_x = V dot 2 pi f dot T_x$,
  [De fout is evenredig met amplitude $V$, frequentie $f$ en aperture time $T_x$.],
)

met:
- $Delta V_x$ --- fout door verandering tijdens de omzetting [V]
- $V$ --- amplitude van de sinus [V]
- $f$ --- frequentie van het ingangssignaal [Hz]
- $T_x$ --- aperture time [s]

Meetfout $Delta V_x$ mag hoogstens 1 LSB zijn over het volledige piek-tot-piekbereik $2V$ (van $-V$ tot $+V$), dus $Delta V_x <= (2V) \/ 2^N$. Gelijkstellen geeft $(2V) \/ 2^N = V dot 2 pi f dot T_x$, waaruit amplitude $V$ wegvalt.

#frm(
  "Maximale aperture time",
  $T_x = (Delta V_x) / (2 V) dot 1 / (pi f) = 1 / 2^N dot 1 / (pi f)$,
  [Met $Delta V_x = 2V \/ 2^N$ (1 LSB) eisen meer bits of een hogere frequentie een kortere aperture time.],
)

met:
- $T_x$ --- maximale aperture time [s]
- $N$ --- aantal bits van de ADC [-]
- $f$ --- frequentie van het ingangssignaal [Hz]

#oefening(title: "Aperture time voor een sinus van 1 kHz")[
  *Gegeven:* sinus met frequentie $1 "kHz"$, ADC van 10 bit.

  *Gevraagd:* maximale aperture time $T_x$ en minimale samplefrequentie volgens Nyquist, met de bijhorende sampling period.

  *Oplossing:*
  Voor een $N$-bit ADC en een sinus met frequentie $f$ gelden onderstaande relaties (met strikte Nyquist-voorwaarde $f_s > 2 f$ volgens @sec:nyquist).
  $ T_x = 1 / (2^N pi f) quad quad f_(s,"min") = 2 f quad quad T_(s,"max") = 1 / (2 f) $
  - *Stap 1, aperture time:* $T_x = 1 / (2^10 dot pi dot 1000) = 1 / (1024 dot 3141.6) approx 311 "ns"$.
  - *Stap 2, minimale samplefrequentie:* $f_(s,"min") = 2 f = 2 dot 1000 = 2000 "Hz"$, dus de sampling period is hoogstens $T_(s,"max") = 1 \/ f_(s,"min") = 1\/2000 = 500 thin mu"s"$ (in de praktijk kies je $f_s > 2 f$).
  - *Check:* aperture time $T_x$ ($311 "ns"$) is veel korter dan de sampling period $T_(s,"max")$ ($500 thin mu"s"$). Een S/H houdt de spanning vast zodat de trage ADC genoeg tijd krijgt.

  *Kerninzicht:* de eis op aperture time $T_x$ is veel strenger dan de Nyquist-grens voor de sampling period, dus plaats je een S/H vóór de ADC (@sec:nyquist).
]

== Types ADC <sec:adc-types>

Geen enkele ADC-architectuur scoort tegelijk het best op alle vlakken. Bij elk type maak je een afweging tussen snelheid, resolutie en ruisonderdrukking.

=== Staircase ramp (niet-integrerend) <sec:adc-staircase>

Een *staircase ramp-ADC* telt stap voor stap omhoog tot een interne DAC dezelfde spanning levert als ingangsspanning $V_"in"$ (@fig:L18-staircase):

+ Bij `Start` reset de teller naar nul en laat de stuurlogica klokpulsen door naar de teller.
+ Bij elke klokpuls stijgt de teller met één stap ($0000, 0001, 0010, dots$) en stuurt die code naar de interne DAC, zodat DAC-uitgang $V_"out"$ als een trap oploopt.
+ Zolang $V_"out" < V_"in"$ blijft de comparator hoog en telt de teller verder.
+ Zodra $V_"out"$ gelijk wordt aan of groter wordt dan $V_"in"$, schakelt de comparator om en stopt de stuurlogica de teller. De tellerstand op dat moment is het binaire resultaat.

Het nadeel is dat de omzettijd afhangt van de grootte van ingangsspanning $V_"in"$. Voor een $N$-bit ADC zijn in het slechtste geval tot $2^N$ klokpulsen nodig; een grote spanning duurt daardoor veel langer dan een kleine.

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
  caption: [Staircase ramp-ADC: teller, DAC en comparator],
  label: <fig:L18-staircase>,
)

=== Successive approximation (SAR) <sec:adc-sar>

Een *SAR-ADC* (*successive approximation register*) zoekt de juiste code niet door vanaf nul te tellen, maar via een binaire zoektocht vanaf het midden van het bereik (@fig:L18-sar, @fig:L18-sar-boom):

+ De S/H houdt ingangsspanning $V_"in"$ vast tijdens de hele omzetting.
+ Voor de MSB zet het SAR-register eerst bit 1 op $1$ en alle lagere bits op $0$ (bij 3 bit is dat `100`, goed voor $V_"ref" \/ 2$). De interne DAC maakt daarvan de testspanning $V_"DAC"$.
+ De comparator vergelijkt $V_"in"$ met $V_"DAC"$. Als $V_"in" >= V_"DAC"$ blijft de bit $1$; als $V_"in" < V_"DAC"$ zet de stuurlogica die bit terug op $0$.
+ In elke volgende klokcyclus herhaalt de SAR dit voor de volgende bit (bv. `110` of `010`, dus $3\/4 V_"ref"$ of $1\/4 V_"ref"$), zodat het resterende spanningsinterval telkens halveert tot de LSB vastligt (@fig:L18-sar-verloop).

Elke bit kost precies één klokcyclus, dus maximale omzettijd $t_"max"$ is altijd vast en onafhankelijk van $V_"in"$.

#frm(
  "Omzettijd SAR",
  $t_"max" = N dot T$,
  [Een N-bit SAR heeft altijd N klokcycli nodig, één per bit.],
)

met:
- $t_"max"$ --- maximale omzettijd [s]
- $N$ --- aantal bits [-]
- $T$ --- klokperiode [s], met klokfrequentie $f = 1\/T$ en maximale sampling frequency $1 \/ (N T)$

Je kunt de omzetting ook vroeger stoppen met minder bits en dus minder precisie. Je gebruikt een SAR voor een sampling frequency $f_s$ onder $1 "MHz"$. De grens komt doordat elke meting $N$ klokcycli na elkaar kost.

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
  caption: [SAR-ADC: comparator, SAR-register en DAC],
  label: <fig:L18-sar>,
)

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

=== Integrerende ADC <sec:adc-integrerend>

Een *integrerende ADC* middelt ingangsspanning $V_"in"$ uit over een meettijd en onderdrukt daardoor ruis. De eenvoudigste variant is een *spanning-naar-frequentie-omzetter* (*V-to-F-omzetter*). Daarin wekt een spanningsgestuurde oscillator (VCO) pulsen op met een frequentie evenredig met ingangsspanning $V_"in"$. Een teller telt die pulsen over een vaste meettijd.

Bij een *single-slope-ADC* laadt een inverterende integrator een condensator lineair op volgens $V_"int" (t) = -(V_"in" t) / (R C)$. Zodra integratorspanning $V_"int"$ drempelspanning $-V_"ref"$ bereikt, reset een schakelaar de condensator en begint een nieuwe cyclus. De periodetijd bedraagt daardoor $T = (V_"ref" R C) / V_"in"$, zodat herhaalfrequentie $f_"out"$ rechtstreeks evenredig is met de gemiddelde ingangsspanning $V_"in"$. Omdat weerstand $R$ en capaciteit $C$ (en bij het tellen van pulsen over een vaste meettijd ook klokfrequentie $f_"clock"$) in het resultaat blijven staan, veroorzaken veroudering en temperatuurdrift meetfouten.

#frm(
  "Single slope",
  $f_"out" = 1 / T = V_"in" / (V_"ref" R C)$,
  [Uitgangsfrequentie evenredig met de gemiddelde ingangsspanning $V_"in"$, maar afhankelijk van $R$ en $C$.],
)

met:
- $f_"out"$ --- uitgangsfrequentie [Hz]
- $T$ --- periodetijd [s]
- $V_"in"$, $V_"ref"$ --- gemiddelde ingangsspanning en referentiespanning [V]
- $R$, $C$ --- weerstand [$Omega$] en condensator [F] van de integrator

Bij een *dual-slope-ADC* (@fig:L18-dual-slope) gebeurt de meting in twee opeenvolgende hellingen, zodat $R$, $C$ en $f_"clock"$ elkaar precies opheffen:

+ *Reset:* bij de start sluit een schakelaar condensator $C$ kort naar $0 "V"$, reset de teller naar nul en schakelt een multiplexer de integrator naar ingangsspanning $V_"in"$.
+ *Oplaadfase (vaste tijd $t_1$):* de inverterende integrator ($V_o = -1 / (R C) integral V_"in" thin d t$) laadt op gedurende een vast aantal klokpulsen $"MC"$. Na tijd $t_1 = "MC" / f_"clock"$ bereikt de integrator de eindspanning $V_o = -(V_"in" dot "MC") / (R C f_"clock")$. Een grotere $V_"in"$ laadt de condensator dus dieper negatief op.
+ *Ontlaadfase (variabele tijd $t_2$):* zodra de teller overloopt bij $"MC"$, schakelt de stuurlogica (D-flip-flop in @fig:L18-dual-slope) de ingang over op vaste referentiespanning $-V_"ref"$ met tegengesteld teken. De condensator ontlaadt nu met een constante helling terug richting $0 "V"$, terwijl de teller opnieuw klokpulsen telt ($"Count"$), met $V_o = -(V_"in" dot "MC") / (R C f_"clock") + (V_"ref" dot "Count") / (R C f_"clock")$.
+ *Nuldoorgang:* zodra de nuldoorgangsdetector $V_o = 0 "V"$ meet, blokkeert het AND-poortje verdere klokpulsen naar de teller.

Omdat op- en ontlading bij $V_o = 0 "V"$ even groot zijn, vallen de gedeelde componenten $R$, $C$ en klokfrequentie $f_"clock"$ volledig weg.

$
  (V_"in" dot "MC") / (R C f_"clock") = (V_"ref" dot "Count") / (R C f_"clock") quad arrow.r.double quad "Count" = V_"in" dot "MC" / V_"ref"
$

#frm(
  "Dual slope",
  $"Count" = V_"in" dot "MC" / V_"ref"$,
  [Onafhankelijk van $R$, $C$ en $f_"clock"$, waardoor de precisie zeer hoog is.],
)

met:
- $"Count"$, $"MC"$ --- uiteindelijke digitale code en vaste maximale telwaarde van fase 1 [-]
- $V_"in"$, $V_"ref"$ --- ingangsspanning en grootte van de referentiespanning [V]

#figure(
  image("assets/L18-dual-slope.png", width: 80%),
  caption: [Dual-slope-ADC: eerst integreren over vaste tijd met $V_"in"$, dan ontladen met $-V_"ref"$],
  label: <fig:L18-dual-slope>,
)

==== Onderdrukking van 50 Hz <sec:adc-50hz>

Een dual-slope-ADC onderdrukt $50 "Hz"$-netruis volledig als je integratietijd $T_1$ juist kiest. Neem $T_1$ als een geheel veelvoud van één netperiode ($20 "ms"$ bij $50 "Hz"$, of $16.67 "ms"$ bij $60 "Hz"$). Het gemiddelde van een volledige sinusperiode is namelijk exact nul, waardoor de netstoring wegvalt zonder extra filter.

#frm(
  "Integratietijd voor 50 Hz",
  $T_1 = n dot 20 "ms"$,
  [Geheel aantal ($n$) periodes van $50 "Hz"$-netruis, waardoor het gemiddelde nul wordt.],
)

met:
- $T_1$ --- integratietijd voor 50 Hz [ms]
- $n$ --- geheel aantal netperiodes [-]

=== Sigma-delta <sec:adc-sigma-delta>

Een *sigma-delta ADC* (@fig:L18-sigma-delta) heeft geen nauwkeurige componenten nodig. Hij meet met maar 1 bit, maar doet dat heel vaak: op een hoge klokfrequentie $K f_s$, met oversamplingsfactor $K$ en uiteindelijke sampling frequency $f_s$ (*oversampling*).

De omzetting verloopt in vier stappen binnen de terugkoppellus en het digitale filter:

+ *Verschil vormen:* een sommatieknooppunt trekt de uitgang van een 1-bit DAC ($+V_"ref"$ bij een 1, $-V_"ref"$ bij een 0) af van ingangsspanning $V_"in"$.
+ *Integreren:* een integrator telt dat verschilsignaal continu op.
+ *1-bit vergelijken:* op het ritme van klok $K f_s$ vergelijkt een comparator (1-bit ADC) de integratorspanning met $0 "V"$ en stuurt hij een $1$ of een $0$ uit.
+ *Bitstroom en gemiddelde:* omdat de bitstroom via de 1-bit DAC terugkoppelt naar de ingang, regelt de lus de gemiddelde DAC-spanning gelijk aan $V_"in"$. Bij $V_"in" = 0 "V"$ wisselt de bitstroom gelijkmatig af (`010101...`, $50 %$ enen). Bij $V_"in" = +0.5 V_"ref"$ levert de modulator drie enen op vier bits (`01110111...`, $75 %$ enen), want $(3 dot (+V_"ref") + 1 dot (-V_"ref")) / 4 = +0.5 V_"ref"$.

Een digitaal filter middelt die snelle 1-bit stroom daarna uit tot een binair getal van $N$ bits (tot 32 bit). De *decimator* verlaagt daarbij de datasnelheid van $K f_s$ terug naar $f_s$.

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
  caption: [Sigma-delta ADC: integrator, comparator en 1-bit DAC in de lus, gevolgd door een digitaal filter],
  label: <fig:L18-sigma-delta>,
)

=== Vergelijking <sec:adc-vergelijking>

De overzichtstabel (@fig:L18-overzicht) vergelijkt de ADC-types op resolutie, conversion time, vermogen en toepassing.

#figure(
  table(
    columns: (auto, auto, auto, auto, 1fr),
    align: (left, left, left, left, left),
    table.header([*Type*], [*Resolutie*], [*Conversion time*], [*Vermogen*], [*Toepassing*]),
    [Integrerend],
    [hoog (tot 20 bit)],
    [traag ($> 100 mu"s"$)],
    [matig tot hoog],
    [multimeter, paneelmeters, telemetrie],

    [SAR],
    [matig (14 bit)],
    [matig ($> 1 mu"s"$)],
    [laag tot matig],
    [datacommunicatie, telecom, real-time DAQ, embedded],

    [Sigma-delta],
    [zeer hoog (tot 32 bit)],
    [traagst ($> 1 "ms"$)],
    [matig tot hoog],
    [hoogwaardige audio, precisiemeting],
  ),
  caption: [Overzicht van de ADC-types],
  label: <fig:L18-overzicht>,
)

#examenbox[Valkuil: een trage, zeer nauwkeurige personenweegschaal vraagt een *sigma-delta ADC* (hoogste resolutie), geen snelle flash-ADC (parallelle comparatoren) of SAR-ADC. Oefenvraag: zie @sec:ex-mc-adc.]

De andere vragen over de ADC staan bij de examenvragen (@ch:examenvragen).
