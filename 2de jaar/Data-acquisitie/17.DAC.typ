#import "../../school-template.typ": *

// BRON: Slides/17.DAC.pdf | examenvragen 25-26 (vraag 4)

// Bouwstenen voor de DAC-schema's
#let dac-stijl(aan) = if aan { 1.4pt + schoolBlue } else { 0.8pt + schoolGray }

// verticale weerstandstak van y-boven tot y-onder
#let dac-tak(x, boven, onder, naam, aan) = {
  import cetz.draw: *
  let st = dac-stijl(aan)
  let m = (boven + onder) / 2
  line((x, boven), (x, m + 0.4), stroke: st)
  rect((x - 0.14, m - 0.4), (x + 0.14, m + 0.4), stroke: st)
  line((x, m - 0.4), (x, onder), stroke: st)
  content((x - 0.2, m), text(size: 8pt, naam), anchor: "east")
}

// wisselschakelaar: links naar de uitgang (bit 1), rechts naar ground (bit 0)
#let dac-wissel(x, aan, y-uit, y-gnd) = {
  import cetz.draw: *
  let st = dac-stijl(aan)
  let cx = if aan { x - 0.22 } else { x + 0.22 }
  line((x, 2.4), (cx, 1.85), stroke: st)
  circle((x, 2.4), radius: 0.06, fill: white, stroke: st)
  circle((x - 0.22, 1.8), radius: 0.06, fill: white)
  circle((x + 0.22, 1.8), radius: 0.06, fill: white)
  line((x - 0.22, 1.74), (x - 0.22, y-uit))
  line((x + 0.22, 1.74), (x + 0.22, y-gnd))
  circle((x - 0.22, y-uit), radius: 0.05, fill: black)
  circle((x + 0.22, y-gnd), radius: 0.05, fill: black)
}

#let dac-bit(x, y, aan, tekst: none) = {
  import cetz.draw: *
  content((x, y), text(size: 9pt, weight: "bold", fill: if aan { schoolBlue } else { schoolGray }, if tekst != none { tekst } else if aan [1] else [0]))
}

#let dac-ground(x, y) = {
  import cetz.draw: *
  line((x, y), (x, y - 0.25))
  line((x - 0.22, y - 0.25), (x + 0.22, y - 0.25), (x, y - 0.55), close: true)
}

= DAC -- Digital to Analog Conversion <ch:dac>

== Basisstructuur <sec:dac-basis>

Een *DAC* (*digital-to-analog converter*) zet een binair getal om in een analoge spanning of stroom $A$. De eenvoudigste DAC heeft 1 bit. Daarin verbindt een schakelaar de uitgang met de referentiespanning $V_"ref"$ voor bit 1, of met de ground (0 V) voor bit 0. Elke complexere DAC bestaat uit zulke schakelaars, die in de praktijk transistoren zijn.

=== Binaire fractie <sec:dac-fractie>

De linkse bit $b_1$ is het *MSB* (*most significant bit*) en weegt $1\/2$. Elke volgende bit weegt de helft minder, tot het *LSB* (*least significant bit*) $b_n$ met gewicht $1\/2^n$. @fig:L17-msb-lsb toont dat voor code $101$ ($n = 3$) en $V_"ref" = 8 "V"$.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    let bits = (($b_1$, "1", $1\/2$, $4 "V"$), ($b_2$, "0", $1\/4$, $2 "V"$), ($b_3$, "1", $1\/8$, $1 "V"$))
    for (i, (naam, bit, gewicht, volt)) in bits.enumerate() {
      let x = i * 2.6
      let aan = bit == "1"
      let kleur = if aan { schoolBlue } else { schoolGray }
      content((x, 2.9), naam)
      rect((x - 0.8, 1.7), (x + 0.8, 2.6), stroke: 1pt + kleur, fill: kleur.lighten(90%))
      content((x, 2.15), text(size: 11pt, weight: "bold", bit))
      content((x, 1.2), gewicht)
      content((x, 0.5), text(fill: if aan { black } else { schoolGray }, volt))
      content((x, -0.15), text(size: 8pt, fill: kleur, if aan [telt mee] else [telt niet mee]))
    }
    content((-1.4, 2.15), [code], anchor: "east")
    content((-1.4, 1.2), [gewicht], anchor: "east")
    content((-1.4, 0.5), [$times V_"ref"$], anchor: "east")
    content((0, 3.5), text(weight: "bold", fill: schoolBlue)[MSB])
    content((5.2, 3.5), text(weight: "bold", fill: schoolBlue)[LSB])
    content((2.6, -0.95), [uitgang $= 4 "V" + 1 "V" = 5 "V"$])
  }),
  caption: [Gewicht van elke bit bij code $101$ en $V_"ref" = 8 "V"$],
  label: <fig:L17-msb-lsb>,
)

Schakelt alleen het LSB, dan verspringt de uitgang met de kleinst mogelijke stap: de resolutie $1 "LSB" = V_"ref" \/ 2^n$. In @fig:L17-msb-lsb is dat $8 "V" \/ 2^3 = 1 "V"$. Alle bits samen vormen de *binaire fractie* $D$. Zelfs als alle bits 1 zijn, bereikt $D$ niet exact $1$, maar $1 - 1\/2^n$.

#frm(
  "DAC-uitgang",
  $A = K V_"ref" D quad "met" D = b_1 / 2^1 + b_2 / 2^2 + b_3 / 2^3 + dots + b_n / 2^n$,
  [De analoge uitgang $A$ (spanning of stroom) is de referentiespanning $V_"ref"$, geschaald met versterking $K$ en binaire fractie $D$. Met $K = 1$ en een $n$-bit code $c$ is $D = c \/ 2^n$, dus $V_"out" = V_"ref" dot c \/ 2^n$.],
)

met:
- $A$ --- analoge uitgang [V of A]
- $K$ --- schaalfactor (versterking) [-]
- $V_"ref"$ --- referentiespanning [V]
- $D$ --- binaire fractie van het digitale ingangswoord [-]

Voor het binaire getal $101$ is de binaire fractie $D = 1\/2 + 0\/4 + 1\/8 = 0.625$. Dat komt overeen met $5\/8$ voor code $5$ bij $n = 3$ bits.

Meestal blijft $V_"ref"$ vast, maar een *multiplying DAC* (digitale potentiometer) gebruikt een veranderlijke ingangsspanning $V_"input"$ als referentie. Daardoor levert hij het product $A = K V_"input" D$.

#oefening(title: "Binaire code omzetten naar spanning")[
  *Gegeven:* binair ingangswoord $1010$ ($n = 4$ bits) en $K V_"ref" = 10 "V"$.

  *Gevraagd:* uitgangsspanning $A$.

  *Oplossing:*
  $ A = K V_"ref" dot c / 2^n $
  - *Stap 1, binair naar decimaal:* $1010_2 = 8 + 0 + 2 + 0 = 10$.
  - *Stap 2, deel door $2^n$:* met $n = 4$ bits zijn er $2^4 = 16$ stappen, dus $D = 10 / 16 = 0.625$ (zelfde als per bit: $1\/2 + 0\/4 + 1\/8 + 0\/16$).
  - *Stap 3, vermenigvuldig:* $A = 10 "V" times 10 / 16 = 6.25 "V"$.

  Zet het binaire woord gewoon om naar decimaal, deel door $2^n$ en vermenigvuldig met $K V_"ref"$.
]

=== Dynamisch bereik <sec:dac-bereik>

Het *dynamisch bereik* (*DR*) is de verhouding tussen de volle schaal $V_"FS"$ en 1 LSB. Omdat een DAC met $N$ bits exact $2^N$ niveaus heeft, hangt het dynamisch bereik alleen van het aantal bits $N$ af.

#frm(
  "Dynamisch bereik",
  $"DR" = V_"FS" / (1 "LSB") = 2^N \ arrow.r.double quad "DR"_"dB" = 20 log(2^N) approx 6 N "dB"$,
  [Omdat $20 log(2) approx 6 "dB"$, verdubbelt elke extra bit het aantal niveaus en voegt die 6 dB toe.],
)

met:
- $"DR"$ --- dynamisch bereik [-] (of in dB)
- $V_"FS"$ --- volle schaal [V]
- $N$ --- aantal bits [-]

Een 8-bit DAC haalt dus een dynamisch bereik van $48 "dB"$, en een 16-bit DAC haalt $96 "dB"$ (hi-fi). Voor een dynamisch bereik van $66 "dB"$ heb je $N approx 66 \/ 6 = 11$ bits nodig.

== Types DAC <sec:dac-types>

Op een echte chip wijken weerstanden altijd licht af van hun ideale waarde. Een DAC heet *monotoon* als de uitgang bij elke hogere binaire code toch stijgt of gelijk blijft (en dus nooit daalt). De opbouw bepaalt hoe gevoelig de DAC is voor weerstandsafwijkingen, hoe snel hij schakelt en hoeveel onderdelen hij telt.

=== Thermometer <sec:dac-thermometer>

Bij de *thermometer-DAC* (*fully decoded*, @fig:L17-thermometer) zet een decoder de binaire code $n$ om in $n$ aaneengesloten enen (bv. $101 arrow 0011111$). Elke 1 sluit een schakelaar met weerstand $R$ naar een virtuele ground op $0 "V"$. Daardoor staat over elke gesloten weerstand de volle spanning $V_"ref"$ en levert elke tak stroom $V_"ref" \/ R$.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    let grijs = 0.8pt + schoolGray
    let blauw = 1.4pt + schoolBlue
    // referentierail
    line((1.2, 5), (9.6, 5))
    circle((1.2, 5), radius: 0.08, fill: white)
    content((1.05, 5), $V_"ref"$, anchor: "east")
    // zeven takken, de vijf rechtse zijn gesloten (code 101)
    for i in range(7) {
      let x = 2.4 + i * 1.2
      let aan = i >= 2
      let s = if aan { blauw } else { grijs }
      line((x, 5), (x, 4.5), stroke: s)
      rect((x - 0.18, 3.6), (x + 0.18, 4.5), stroke: s)
      content((x + 0.28, 4.05), text(size: 8pt, $R$), anchor: "west")
      line((x, 3.6), (x, 3), stroke: s)
      circle((x, 3), radius: 0.07, fill: white, stroke: s)
      if aan {
        line((x, 2.93), (x, 2.2), stroke: s)
      } else {
        line((x, 2.2), (x + 0.45, 2.8), stroke: s)
      }
      line((x, 2.2), (x, 1.6), stroke: s)
      circle((x, 1.6), radius: 0.07, fill: black)
      content((x, 1.2), text(size: 9pt, weight: "bold", fill: if aan { schoolBlue } else { schoolGray }, if aan [1] else [0]))
    }
    // gemeenschappelijke uitgang
    line((2.4, 1.6), (10.6, 1.6))
    circle((10.6, 1.6), radius: 0.08, fill: white)
    content((10.8, 1.6), [$A = 5 thin V_"ref" \/ R$], anchor: "west")
    // decoder
    rect((2, -0.5), (10, 0.3), stroke: 1pt + schoolBlue, fill: schoolBlue.lighten(90%))
    content((6, -0.1), [3-naar-7 decoder])
    for i in range(7) {
      let x = 2.4 + i * 1.2
      line((x, 0.3), (x, 0.95), mark: (end: ">", fill: black))
    }
    line((6, -1.3), (6, -0.5), mark: (end: ">", fill: black))
    content((6, -1.6), [3-bit ingang: $101$])
  }),
  caption: [Thermometer-DAC bij code $101$],
  label: <fig:L17-thermometer>,
)

#frm(
  "Thermometer-DAC",
  $A = n V_"ref" / R quad "met" 0 <= n <= 7$,
  [De uitgang is evenredig met het aantal gesloten schakelaars.],
)

met:
- $A$ --- uitgangsstroom [A]
- $n$ --- aantal gesloten schakelaars [-]
- $V_"ref"$ --- referentiespanning [V]
- $R$ --- weerstand per schakelaar [$Omega$]

De thermometer-DAC is altijd monotoon, omdat een hogere code alleen extra schakelaars sluit. Voor $N$ bits zijn wel $2^N - 1$ takken nodig ($65535$ bij 16 bit). Elke schakelaar vormt ook een parasitaire condensator met $R$, waardoor veel takken een grote $R C$-vertraging geven.

=== Binary weighted <sec:dac-binary>

In een *binary-weighted DAC* (@fig:L17-binary-weighted) vervalt de decoder en stuurt elke bit rechtstreeks een eigen schakelaar aan. De weerstanden verdubbelen vanaf het MSB ($R, 2R, 4R, dots, 2^(N-1) R$), zodat een sommeeropamp stromen $I, I\/2, I\/4, dots$ optelt.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    line((0.8, 5), (7.0, 5))
    circle((0.8, 5), radius: 0.08, fill: white)
    content((0.65, 5), $V_"ref"$, anchor: "east")
    let takken = ((true, $R$, $I$), (false, $2R$, $I\/2$), (true, $4R$, $I\/4$), (false, $8R$, $I\/8$))
    for (i, (aan, naam, stroom)) in takken.enumerate() {
      let x = 2.2 + i * 1.6
      let st = dac-stijl(aan)
      dac-tak(x, 5, 3, naam, aan)
      circle((x, 3), radius: 0.06, fill: white, stroke: st)
      if aan { line((x, 2.94), (x, 2.2), stroke: st) } else { line((x, 2.2), (x + 0.45, 2.8), stroke: st) }
      line((x, 2.2), (x, 1.6), stroke: st)
      circle((x, 1.6), radius: 0.05, fill: black)
      dac-bit(x, 1.2, aan)
      dac-bit(x, 0.7, aan, tekst: stroom)
    }
    line((2.2, 1.6), (8.2, 1.6))
    circle((8.2, 1.6), radius: 0.08, fill: white)
    content((8.4, 1.6), [$A = I + I\/4$], anchor: "west")
    content((1.5, 1.2), text(size: 8pt)[bit], anchor: "east")
    content((1.5, 0.7), text(size: 8pt)[takstroom], anchor: "east")
    content((2.2, 5.35), text(size: 8pt, weight: "bold")[MSB])
    content((7.0, 5.35), text(size: 8pt, weight: "bold")[LSB])
  }),
  caption: [Binary-weighted DAC bij code $1010$, met $I = V_"ref" \/ R$ (kan ook met stroombronnen)],
  label: <fig:L17-binary-weighted>,
)

Op een chip heeft deze opbouw twee nadelen.

*Grote weerstandsverhouding.* Bij 4 bit loopt de hoogste weerstand al op tot $8 R$, en bij 8 bit tot $128 R$. Zulke grote verhoudingen zijn op een IC moeilijk en duur om nauwkeurig te maken.

*Niet monotoon.* Zodra die verhoudingen afwijken, kan de uitgang dalen bij een hogere code. Bij de overgang $011 arrow 100$ gaan alle lagere takken tegelijk uit en schakelt één grote MSB-tak aan. Als die MSB-weerstand iets te groot uitvalt, levert hij minder stroom dan de lagere takken samen net daarvoor. Daardoor daalt de uitgang terwijl de code stijgt.

=== R-2R ladder <sec:dac-r2r>

Een *R-2R ladder-DAC* (@fig:L17-r2r) vermijdt grote weerstandsverhoudingen met maar twee waarden: $R$ horizontaal en $2R$ verticaal. Onderaan elke $2R$-tak zit een wisselschakelaar die de tak verbindt met de uitgangslijn (bit 1) of met ground (bit 0). De uitgangslijn ligt op de virtuele ground ($0 "V"$) van een opamp, dus elke $2R$-tak eindigt altijd op $0 "V"$. Alleen de stromen van bits met waarde 1 vloeien naar de uitgang.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    line((0.8, 5), (2.0, 5))
    circle((0.8, 5), radius: 0.08, fill: white)
    content((0.65, 5), $V_"ref"$, anchor: "east")
    // bovenste rij: R in serie
    for i in range(3) {
      let x = 2.0 + i * 2.0
      line((x, 5), (x + 0.6, 5))
      rect((x + 0.6, 4.86), (x + 1.4, 5.14))
      line((x + 1.4, 5), (x + 2.0, 5))
      content((x + 1.0, 5.4), text(size: 8pt, $R$))
    }
    line((8.0, 5), (9.4, 5))
    let takken = ((true, $I$), (false, $I\/2$), (true, $I\/4$), (false, $I\/8$))
    for (i, (aan, stroom)) in takken.enumerate() {
      let x = 2.0 + i * 2.0
      circle((x, 5), radius: 0.05, fill: black)
      dac-tak(x, 5, 2.4, $2R$, aan)
      dac-wissel(x, aan, 1.1, 0.5)
      dac-bit(x, 0.05, aan)
      dac-bit(x, -0.45, aan, tekst: stroom)
    }
    // afsluitweerstand
    dac-tak(9.4, 5, 2.4, $2R$, false)
    line((9.4, 2.4), (9.4, 0.5))
    circle((9.4, 0.5), radius: 0.05, fill: black)
    // uitgang en ground
    line((1.78, 1.1), (10.4, 1.1))
    circle((10.4, 1.1), radius: 0.08, fill: white)
    content((10.6, 1.1), [$A = I + I\/4$], anchor: "west")
    line((2.22, 0.5), (10.0, 0.5))
    dac-ground(10.0, 0.5)
    content((1.4, 0.05), text(size: 8pt)[bit], anchor: "east")
    content((1.4, -0.45), text(size: 8pt)[takstroom], anchor: "east")
    content((2.0, 5.4), text(size: 8pt, weight: "bold")[MSB])
    content((8.0, 5.4), text(size: 8pt, weight: "bold")[LSB])
  }),
  caption: [R-2R ladder-DAC bij code $1010$, met $I = V_"ref" \/ (2R)$],
  label: <fig:L17-r2r>,
)

Helemaal rechts staat de LSB-tak van $2R$ parallel met de afsluitweerstand $2R$ naar ground, wat samen $R$ geeft. In serie met de horizontale weerstand $R$ links ervan ziet het vorige knooppunt naar rechts dus weer $2R$. Daardoor splitst de stroom zich op elk knooppunt in twee gelijke helften ($I, I\/2, I\/4, dots$).

Op een chip stem je gelijke weerstanden (*matchen*) veel nauwkeuriger af dan een reeks over $2^N$, door $2R$ uit twee weerstanden $R$ te bouwen. Wijken $R$ en $2R$ toch af, dan wordt ook deze DAC niet monotoon bij overgangen zoals $011 arrow 100$.

=== Segmented <sec:dac-segmented>

Een *segmented DAC* (@fig:L17-segmented) combineert thermometer- en R-2R-opbouw. De 3 MSB's sturen een thermometer-DAC van $2^3 - 1 = 7$ takken aan. Dat levert grote stappen, zoals $5 V_"ref" \/ R$ bij code $101$, en garandeert monotonie bij grote overgangen. De 4 LSB's sturen een R-2R-trap aan voor fijne tussenstappen, hier $0.625 V_"ref" \/ R$ bij code $1010$. Zo heb je maar 11 schakelaars nodig in plaats van $2^7 - 1 = 127$.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    let stap = 1.2
    line((0.4, 5), (9.4, 5))
    circle((0.4, 5), radius: 0.08, fill: white)
    content((0.25, 5), $V_"ref"$, anchor: "east")
    // thermometerdeel: code 101, vijf van de zeven aan
    for i in range(7) {
      let x = 1.2 + i * stap
      let aan = i >= 2
      circle((x, 5), radius: 0.05, fill: black)
      dac-tak(x, 5, 2.4, $R$, aan)
      dac-wissel(x, aan, 1.1, 0.5)
      dac-bit(x, 0.05, aan)
    }
    // R-2R-deel: code 1010
    for (i, aan) in (true, false, true, false).enumerate() {
      let x = 9.4 + i * stap
      if i > 0 {
        rect((x - 0.9, 4.86), (x - 0.3, 5.14))
        line((x - stap, 5), (x - 0.9, 5))
        line((x - 0.3, 5), (x, 5))
        content((x - 0.6, 5.35), text(size: 8pt, $R$))
      }
      circle((x, 5), radius: 0.05, fill: black)
      dac-tak(x, 5, 2.4, $2R$, aan)
      dac-wissel(x, aan, 1.1, 0.5)
      dac-bit(x, 0.05, aan)
    }
    // afsluitweerstand
    line((13.0, 5), (14.1, 5))
    dac-tak(14.1, 5, 2.4, $2R$, false)
    line((14.1, 2.4), (14.1, 0.5))
    circle((14.1, 0.5), radius: 0.05, fill: black)
    // uitgang en ground
    line((0.98, 1.1), (14.8, 1.1))
    circle((14.8, 1.1), radius: 0.08, fill: white)
    content((14.95, 1.1), $A$, anchor: "west")
    line((1.42, 0.5), (14.5, 0.5))
    dac-ground(14.5, 0.5)
    // accolades
    for (van, tot, titel) in ((0.9, 8.7, [3 MSB: thermometer]), (9.0, 14.1, [4 LSB: R-2R])) {
      line((van, 5.6), (van, 5.8), (tot, 5.8), (tot, 5.6), stroke: 0.8pt + schoolBlue)
      content(((van + tot) / 2, 6.15), text(weight: "bold", fill: schoolBlue, titel))
    }
  }),
  caption: [Segmented DAC bij code $101 thin 1010$: $A = (5 + 0.625) V_"ref" \/ R$ (kan ook met stroombronnen)],
  label: <fig:L17-segmented>,
)

=== Oversampling en interpolerende DAC <sec:dac-oversampling>

Een gewone DAC werkt zijn uitgang bij op de bemonsteringsfrequentie $f_s$. Daardoor krijg je een trapjessignaal met ongewenste kopieën van het signaal (*spiegelspectra*) rond veelvouden van $f_s$ (@ch:sampling). Een analoog laagdoorlaatfilter (*anti-imaging filter*) moet die kopieën wegsnijden. Zonder oversampling (grafiek A in @fig:L17-oversampling) staat het eerste spiegelspectrum vlak naast het nuttige signaal, waardoor dat filter heel steil en dus duur moet zijn.

Een *oversampling interpolating DAC* (@fig:L17-oversampling) lost dat op door de klok met een *PLL* (*phase-locked loop*) $K$ keer sneller te maken (naar $K f_s$). Tussen twee oorspronkelijke samples berekent een digitaal interpolatiefilter $K - 1$ extra tussenwaarden. De DAC werkt daardoor $K$ keer vaker bij en maakt kleinere stapjes.

Dat geeft twee grote voordelen:
- *Eenvoudiger filter:* doordat de DAC op $K f_s$ werkt, schuift het eerste spiegelspectrum mee op naar $K f_s$ (grafiek B). Tussen het signaal en die kopie ontstaat zo een brede lege band, waardoor een goedkoop, flauw laagdoorlaatfilter volstaat.
- *Hogere SNR (signal-to-noise ratio):* afronden op $N$ bits geeft altijd evenveel kwantisatieruis (@ch:adc). Door de $K$ keer bredere frequentieband (tot $K f_s \/ 2$) wordt die ruis over een veel breder gebied uitgesmeerd. Het laagdoorlaatfilter snijdt alle ruis boven de signaalband weg, zodat in het nuttige signaal minder ruis overblijft.

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    // Boven: blokschema met PLL-klok K * f_s
    circle((0.35, 3.85), radius: 0.08, fill: white, stroke: 0.8pt + slate)
    content((0.05, 3.85), text(size: 7.5pt)[$N$-bits \ $@ f_s$])
    fig-pijl-lijn((0.43, 3.85), (1.35, 3.85), dubbel: false)
    line((0.72, 3.68), (0.95, 4.02), stroke: 0.7pt + slate)

    fig-blok((1.35, 3.15), (3.95, 4.55), text(size: 8pt)[Digitaal \ interpolatiefilter], "flt", vul: schoolBlue.lighten(93%))
    fig-pijl-lijn((3.95, 3.85), (5.05, 3.85), dubbel: false)
    line((4.38, 3.68), (4.62, 4.02), stroke: 0.7pt + slate)
    content((4.5, 4.32), text(size: 7pt)[$N$-bits \ $@ K f_s$])

    fig-blok((5.05, 3.15), (6.85, 4.55), text(size: 8pt)[DAC], "dac", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    fig-pijl-lijn((6.85, 3.85), (7.6, 3.85), dubbel: false)
    fig-blok((7.6, 3.15), (9.8, 4.55), text(size: 8pt)[Anti-imaging \ filter], "aif", vul: schoolBlue.lighten(93%))
    fig-pijl-lijn((9.8, 3.85), (10.7, 3.85), dubbel: false)
    circle((10.78, 3.85), radius: 0.08, fill: white, stroke: 0.8pt + slate)
    content((11.55, 3.85), text(size: 7.5pt)[Analoge \ uitgang])

    // Kloklijn K * f_s vanaf PLL
    circle((1.15, 5.05), radius: 0.08, fill: white, stroke: 0.8pt + slate)
    content((0.75, 5.05), text(size: 7.5pt)[$K f_s$])
    line((1.23, 5.05), (5.95, 5.05), stroke: 0.8pt + slate)
    fig-pijl-lijn((2.65, 5.05), (2.65, 4.55), dubbel: false)
    fig-pijl-lijn((5.95, 5.05), (5.95, 4.55), dubbel: false)
    circle((2.65, 5.05), radius: 0.05, fill: slate, stroke: none)
    content((3.9, 5.3), text(size: 7pt, fill: slate)[uit PLL-klokvermenigvuldiger])

    // Onder links: (A) Nyquist
    let ax(x0, y0, lbl) = {
      fig-pijl-lijn((x0, y0), (x0 + 4.3, y0), dubbel: false)
      fig-pijl-lijn((x0, y0), (x0, y0 + 2.0), dubbel: false)
      content((x0 + 4.45, y0), text(size: 7.5pt)[$f$])
      content((x0 + 2.05, y0 + 2.15), text(size: 7.5pt, weight: "bold")[#lbl])
    }
    ax(0.6, 0.35, [(A) Nyquist])
    line((0.6, 1.35), (1.0, 1.35), (1.28, 0.35), stroke: 0.85pt + slate)
    content((0.90, 0.58), text(size: 5.2pt, fill: slate)[signaal])
    line((1.72, 0.35), (2.0, 1.35), (2.8, 1.35), (3.08, 0.35), stroke: 0.85pt + slate)
    content((2.55, 1.58), text(size: 5.6pt, fill: slate)[spiegelspectrum])
    line((1.5, 0.35), (1.5, 1.85), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
    line((2.4, 0.35), (2.4, 1.43), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
    content((1.5, 0.0), text(size: 7pt)[$f_s \/ 2$])
    content((2.4, 0.0), text(size: 7pt)[$f_s$])
    // Steile filterhelling (rood)
    line((0.6, 1.65), (0.98, 1.65), (1.72, 0.35), stroke: 1.0pt + schoolRed)

    // Onder rechts: (B) Oversampling met interpolatie
    ax(6.2, 0.35, [(B) Oversampling met interpolatie])
    line((6.2, 1.35), (6.6, 1.35), (6.88, 0.35), stroke: 0.85pt + slate)
    content((6.50, 0.58), text(size: 5.2pt, fill: slate)[signaal])
    line((8.9, 0.35), (9.18, 1.35), (9.95, 1.35), (10.22, 0.35), stroke: 0.85pt + slate)
    content((9.56, 1.58), text(size: 5.6pt, fill: slate)[spiegelspectrum])
    line((7.9, 0.35), (7.9, 1.85), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
    line((9.56, 0.35), (9.56, 1.43), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
    content((7.9, 0.0), text(size: 7pt)[$K f_s \/ 2$])
    content((9.56, 0.0), text(size: 7pt)[$K f_s$])
    // Flauwe filterhelling (rood)
    line((6.2, 1.65), (6.6, 1.65), (8.9, 0.35), stroke: 1.0pt + schoolRed)
    content((5.2, 1.85), text(size: 7pt, fill: schoolRed)[anti-imaging \ filterrespons])
  }),
  caption: [Oversampling DAC],
  label: <fig:L17-oversampling>,
)

=== Sigma-delta DAC <sec:dac-sigma-delta>

Een *sigma-delta DAC* (@fig:L17-sigma-delta) combineert oversampling met een *1-bit DAC*. Die schakelt alleen tussen $+V_"ref"$ (bit 1) en $-V_"ref"$ (bit 0), waardoor je geen dure, exact passende weerstanden nodig hebt. Een digitaal interpolatiefilter versnelt eerst de ingang (bv. 16 bit bij $8 "kHz"$ naar $1 "MHz"$).

Daarna zet de terugkoppellus dat signaal om in een snelle reeks enen en nullen waarvan het gemiddelde precies gelijk is aan de ingang:
1. Het optelpunt trekt de huidige 1-bit uitgang ($+V_"ref"$ of $-V_"ref"$) af van de gewenste ingang.
2. De *integrator* telt die fout telkens op bij de vorige fouten.
3. Is die som positief, dan stuurt de *comparator* $+V_"ref"$ (bit 1) naar buiten; is ze negatief, dan $-V_"ref"$ (bit 0).

Staat de uitgang op $+V_"ref"$ terwijl de ingang lager ligt, dan is het verschil negatief. Daardoor zakt de integrator tot de comparator vanzelf terugschakelt naar $-V_"ref"$. Zo dwingt de lus het gemiddelde precies naar de ingangswaarde. Voor $+0.5 V_"ref"$ stuurt de modulator bijvoorbeeld $75 %$ enen en $25 %$ nullen uit:

$ 0.75 V_"ref" - 0.25 V_"ref" = +0.5 V_"ref" $

Een analoog laagdoorlaatfilter (*output filter*) vlakt de snelle blokgolf uit en houdt enkel dat gemiddelde over (bv. DC tot $4 "kHz"$).

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    // Terugkoppellus sigma-delta modulator + 1-bit DAC
    content((0.35, 2.7), text(size: 7.5pt)[Input])
    circle((0.9, 2.7), radius: 0.07, fill: white, stroke: 0.8pt + slate)
    fig-pijl-lijn((0.97, 2.7), (1.72, 2.7), dubbel: false)
    circle((2.05, 2.7), radius: 0.33, fill: white, stroke: 0.8pt + slate)
    content((1.55, 2.92), text(size: 7.5pt)[$+$])
    content((2.28, 2.2), text(size: 7.5pt)[$-$])

    fig-pijl-lijn((2.38, 2.7), (3.1, 2.7), dubbel: false)
    line((3.1, 2.15), (3.1, 3.25), (4.25, 2.7), close: true, fill: schoolBlue.lighten(93%), stroke: 0.85pt + schoolBlue)
    content((3.45, 2.7), text(size: 9pt)[$integral$])
    content((3.65, 3.45), text(size: 7pt)[Integrator])

    line((4.25, 2.7), (4.9, 2.7), stroke: 0.8pt + slate)
    line((4.9, 2.15), (4.9, 3.25), (6.05, 2.7), close: true, fill: schoolTeal.lighten(92%), stroke: 0.85pt + schoolTeal)
    content((5.15, 2.9), text(size: 7pt)[$+$])
    content((5.15, 2.5), text(size: 7pt)[$-$])
    content((5.5, 3.45), text(size: 7pt)[Comparator])
    // Ground op comparator -
    line((4.9, 2.5), (4.6, 2.5), (4.6, 2.2), stroke: 0.7pt + slate)
    line((4.42, 2.2), (4.78, 2.2), (4.6, 1.98), close: true, fill: white, stroke: 0.7pt + slate)

    // Uitgang en bitstroom
    fig-pijl-lijn((6.05, 2.7), (7.15, 2.7), dubbel: false)
    circle((7.22, 2.7), radius: 0.07, fill: white, stroke: 0.8pt + slate)
    line((7.5, 2.55), (7.85, 2.55), (7.85, 2.95), (8.2, 2.95), (8.2, 2.55), (8.45, 2.55), (8.45, 2.95), (8.95, 2.95), (8.95, 2.55), (9.2, 2.55), stroke: 0.85pt + schoolBlue)
    content((8.35, 2.15), text(size: 7pt)[Modulator- \ uitgang])

    // 1-bit DAC terugkoppeling
    circle((6.55, 2.7), radius: 0.05, fill: slate, stroke: none)
    line((6.55, 2.7), (6.55, 1.15), (5.65, 1.15), stroke: 0.8pt + slate)
    fig-blok((3.0, 0.65), (5.65, 1.65), text(size: 7.5pt)[1-bit DAC \ (referentie)], "sd_dac", kleur: schoolOrange, vul: schoolOrange.lighten(90%))
    line((3.0, 1.15), (2.05, 1.15), stroke: 0.8pt + slate)
    fig-pijl-lijn((2.05, 1.15), (2.05, 2.37), dubbel: false)
    content((2.6, 1.48), text(size: 7pt)[$plus.minus V_"ref"$])
    content((6.85, 1.45), text(size: 7pt)[$1 \/ 0$])
  }),
  caption: [Sigma-delta DAC],
  label: <fig:L17-sigma-delta>,
)

=== Counting / PWM-DAC <sec:dac-pwm>

Een *counting DAC* of *PWM-DAC* (*pulse width modulated*) maakt een blokgolf waarvan de *duty cycle* $D$ (hier het aandeel hoge tijd, @sec:pwm) het signaal voorstelt. Een laagdoorlaatfilter (*LPF*) neemt daar het gemiddelde van.

In @fig:L17-pwm-dac laadt elke *LOAD*-puls ($6 "kHz"$) de digitale code in de 5-bit teller en zet die de flip-flop (*FF*) via Set ($S$) hoog. De teller telt op de $600 "kHz"$-klok door tot alle vijf bits 1 zijn ($11111$). Op dat moment reset de onderste AND-poort de flip-flop via $R$, zodat de uitgang daalt tot de volgende LOAD-puls. Een hogere code begint dichter bij $11111$, zodat de puls korter is en een omgekeerd verband ontstaat.

Dit ontwerp is strikt monotoon, omdat één code hoger altijd één klokpuls verschil geeft. Wel koppelt het updatesnelheid aan resolutie: elke extra bit verdubbelt het aantal telstappen en halveert de updatesnelheid.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    // D-vormige AND-poort helper
    let and-gate(x0, yc, w: 0.75, h: 0.44) = {
      let r = h / 2
      line((x0, yc - r), (x0, yc + r), (x0 + w - r, yc + r), stroke: 0.75pt + slate)
      line((x0, yc - r), (x0 + w - r, yc - r), stroke: 0.75pt + slate)
      arc((x0 + w - r, yc), start: -90deg, stop: 90deg, radius: r, anchor: "origin", stroke: 0.75pt + slate)
    }

    // Data input + 5 AND-poorten naar 5-bit teller
    content((0.9, 5.55), text(size: 7pt, weight: "bold")[DATA INPUT])
    for i in range(5) {
      let y = 5.05 - i * 0.45
      circle((0.35, y + 0.08), radius: 0.06, fill: white, stroke: 0.75pt + slate)
      line((0.41, y + 0.08), (1.15, y + 0.08), stroke: 0.7pt + slate)
      and-gate(1.15, y, w: 0.65, h: 0.34)
      let xtap = 2.65 + i * 0.36
      line((1.8, y), (xtap, y), stroke: 0.7pt + slate)
      fig-pijl-lijn((xtap, y), (xtap, 2.52), dubbel: false)
    }
    // LOAD-lijn vanuit ÷ 100 omhoog door de 5 poorten
    line((1.05, 0.0), (0.8, 0.0), (0.8, 4.97), (1.15, 4.97), stroke: 0.7pt + slate)
    fig-pijl-lijn((0.8, 1.35), (0.8, 1.85), dubbel: false)
    for i in range(1, 5) {
      let y = 4.97 - i * 0.45
      circle((0.8, y), radius: 0.04, fill: slate, stroke: none)
      line((0.8, y), (1.15, y), stroke: 0.7pt + slate)
    }
    content((0.25, 1.85), text(size: 6.5pt)[LOAD \ 6 kHz])

    // Klok 600 kHz en delen door 100
    fig-blok((1.05, 0.75), (2.35, 1.45), text(size: 6.2pt)[CLOCK \ 600 kHz], "clk", vul: white)
    fig-blok((1.05, -0.35), (2.35, 0.35), text(size: 6.5pt)[÷ 100], "div", vul: white)
    fig-pijl-lijn((1.7, 0.75), (1.7, 0.35), dubbel: false)
    // Uitgang ÷ 100 onderaan naar S van FF
    line((1.7, -0.35), (1.7, -0.58), (6.05, -0.58), (6.05, 1.55), stroke: 0.7pt + slate)
    fig-pijl-lijn((6.05, 1.55), (6.35, 1.55), dubbel: false)

    // Klok-AND-poort vóór CK van de 5-bit counter
    and-gate(1.42, 2.12, w: 0.56, h: 0.36)
    line((1.22, 1.45), (1.22, 2.02), (1.42, 2.02), stroke: 0.7pt + slate)
    fig-pijl-lijn((1.98, 2.12), (2.35, 2.12), dubbel: false)

    // 5-bit counter
    fig-blok((2.35, 1.72), (4.3, 2.52), text(size: 7pt)[], "cnt", vul: schoolBlue.lighten(93%))
    content((2.54, 2.12), text(size: 5.8pt)[CK])
    content((3.45, 2.12), text(size: 6.8pt, weight: "bold")[5-BIT \ COUNTER])

    // Onderste grote AND-poort (5 uitgangen van de 5-bit teller)
    and-gate(4.85, 0.88, w: 0.9, h: 0.84)
    for i in range(5) {
      let xc = 2.65 + i * 0.36
      let yt = 1.18 - i * 0.15
      line((xc, 1.72), (xc, yt), stroke: 0.7pt + slate)
      fig-pijl-lijn((xc, yt), (4.85, yt), dubbel: false)
    }

    // RS Flip-Flop & LPF -> Analoge uitgang
    fig-blok((6.35, 1.3), (7.35, 2.45), text(size: 7.5pt)[FF], "ff", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    content((6.52, 2.2), text(size: 6.5pt)[$R$])
    content((6.52, 1.55), text(size: 6.5pt)[$S$])
    line((5.75, 0.88), (6.05, 0.88), (6.05, 2.2), stroke: 0.7pt + slate)
    fig-pijl-lijn((6.05, 2.2), (6.35, 2.2), dubbel: false)

    line((7.35, 2.2), (7.95, 2.2), stroke: 0.75pt + slate)
    content((7.65, 2.98), text(size: 6pt)[PWM])
    // Terugkoppeling van PWM naar bovenste ingang van de klok-AND-poort
    line((7.65, 2.2), (7.65, 2.82), (1.22, 2.82), (1.22, 2.22), (1.42, 2.22), stroke: 0.65pt + slate)
    circle((7.65, 2.2), radius: 0.045, fill: slate, stroke: none)

    fig-blok((7.95, 1.8), (8.95, 2.55), text(size: 7.5pt)[LPF], "lpf", vul: schoolBlue.lighten(93%))
    fig-pijl-lijn((8.95, 2.2), (9.6, 2.2), dubbel: false)
    content((9.35, 2.78), text(size: 6.5pt)[Analoge \ uitgang])
  }),
  caption: [Counting / PWM-DAC],
  label: <fig:L17-pwm-dac>,
)

#figure(
  image("assets/L17-pwm-dac.png", width: 98%),
  caption: [PWM-uitgang voor een lage en hoge 5-bit code (ter illustratie met periode $T = 32$ tikken). Een hogere code begint dichter bij $11111$, reset sneller en geeft dus een *lagere* gemiddelde spanning $V_"gem"$.],
  label: <fig:L17-pwm-grafiek>,
)

=== Vergelijking <sec:dac-vergelijking>

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: (left, left, left, left),
    table.header([*Type*], [*Resolutie*], [*Snelheid*], [*Opmerking*]),
    [R-2R ladder], [tot 16 bit], [100 kSPS tot 1 MSPS], [goed, begrensd door de weerstandstolerantie],
    [Sigma-delta], [16 tot 24 bit], [tot 1 MSPS], [zeer weinig vervorming, digitaal filter nodig],
    [PWM], [8 tot 10 bit], [10 tot 100 kSPS], [eenvoudig met een microcontroller, filter nodig],
    [Binary weighted], [8 tot 10 bit], [100 kSPS], [goedkoop, nauwkeurigheid begrensd door matching],
  ),
  caption: [Overzicht van de DAC-types. kSPS staat voor kilosamples per seconde en MSPS voor megasamples per seconde.],
  label: <fig:L17-overzicht>,
)

== Selectiecriteria <sec:dac-selectie>

#table(
  columns: (auto, 1fr),
  table.header([*Criterium*], [*Typisch bereik en afweging*]),
  [Resolutie], [$8$ tot $24$ bit. Meer bits geven kleinere stappen, wat audio en metingen nodig hebben.],
  [Sampling rate], [kHz tot GHz. De DAC moet de snelheid van je signaal volgen (audio bv. $44.1 "kHz"$).],
  [Uitgangsbereik], [Het bereik moet passen bij wat de belasting nodig heeft.],
  [Vermogen], [$1 "mW"$ tot $5 "W"$. Een toestel op batterij vraagt een laag verbruik.],
  [Interface], [I2C, SPI of UART (@ch:interfacing). De DAC moet dezelfde bus gebruiken als je controller.],
  [Kost], [Een betere DAC is duurder, dus kies niet meer prestatie dan je toepassing vraagt.],
)

=== De referentiespanning als foutbron <sec:dac-vref>

De fout door de referentiespanning $V_"ref"$ mag maximaal een *halve LSB* zijn ($0.5 dot V_"ref" \/ 2^N$), anders verliest het laagste bit zijn betekenis. Uit $A = K V_"ref" D$ werkt een afwijking $Delta V_"ref"$ bij volle schaal ($D approx 1$) rechtstreeks door op $A$. Een vaste fout werk je weg met *trimmen*, maar *temperatuurdrift* blijft en moet daarom binnen één halve stap blijven:

#frm(
  "Toegelaten drift van de referentie",
  $Delta V_"ref" / V_"ref" < 1 / 2^N dot 1 / 2 quad arrow.r.double quad "drift" < 1 / 2^N dot 1 / (Delta T) dot 1 / 2$,
  [De halve LSB gedeeld door het temperatuurbereik $Delta T$ geeft de toegelaten drift per graad, vaak in $"ppm/"degree "C"$ met $1 "ppm" = 10^(-6)$.],
)

met:
- $Delta V_"ref" \/ V_"ref"$ --- relatieve fout op de referentiespanning [-]
- $"drift"$ --- relatieve temperatuurdrift van de referentie [$1 \/ degree "C"$]
- $N$ --- aantal bits van de DAC [-]
- $Delta T$ --- temperatuurbereik [$degree "C"$]

#oefening(title: "Drift van de referentie voor 8 bit en 12 bit")[
  #set list(spacing: 0.95em)
  *Gegeven:* temperatuurbereik van $-50 degree "C"$ tot $50 degree "C"$ ($Delta T = 100 degree "C"$).

  *Gevraagd:* maximale drift van $V_"ref"$ voor een 8-bit en een 12-bit DAC.

  *Oplossing:*
  $ (Delta V_"ref") / (V_"ref" Delta T) <= 1 / (2^N dot 2 dot Delta T) $
  - *8 bit:* $1 / (2^8 dot 2 dot 100) = 1 / 51200 approx 20 "ppm/"degree "C"$.
  - *12 bit:* $1 / (2^12 dot 2 dot 100) = 1 / 819200 approx 1.2 approx 1 "ppm/"degree "C"$.

  4 extra bits maken de eis $2^4 = 16$ keer strenger, waardoor een 12-bit DAC bij grote temperatuurschommelingen een dure referentie vereist.
]

#examenbox[De fout op $V_"ref"$ mag algemeen maximaal $0.5 "LSB"$ ($0.5 dot 1\/2^N$) bedragen. De ppm/°C-eisen hangen af van het gekozen temperatuurbereik. Oefenvraag: zie @sec:ex-mc-dac.]
