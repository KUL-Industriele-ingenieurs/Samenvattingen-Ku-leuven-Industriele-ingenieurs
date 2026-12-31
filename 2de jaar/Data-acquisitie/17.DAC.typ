#import "../../school-template.typ": *

// BRON: Slides/15.DAC (L17-*) | transcript NL 7, Eng 10 (vanaf 1:49) | examenvragen 25-26 vraag 4, E11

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

Een *DAC* (*digital-to-analog converter*) zet een binair getal om in een spanning of stroom, bijvoorbeeld de codes van een MP3-bestand in het signaal voor je luidspreker. Je ziet hem vóór de ADC, omdat meerdere ADC-types een DAC in hun binnenste hebben (@ch:adc). @fig:L17-opbouw toont wat erin zit.

#figure(
  image("assets/L17-opbouw.png", width: 9.0cm),
  caption: [Schakelaars sturen volgens de bits een weerstandsnetwerk, een opamp maakt van de stroom een spanning],
) <fig:L17-opbouw>

Een DAC zet veel sneller om dan een ADC. Omdat de digitale code maar heel kort op de databus van de computer staat, houdt een *latch* (geheugen) haar tijdens de omzetting vast.

#wrap-figure(
  image("assets/L17-schakelaar.png", width: 5.4cm),
  caption: [1-bit DAC],
  label: <fig:L17-schakelaar>,
  width: 5.6cm,
)[
  De eenvoudigste DAC heeft 1 bit: een schakelaar verbindt de uitgang met de referentiespanning $V_"ref"$ (bit 1) of met ground (bit 0). Alle andere types bouwen op die schakelaar, die in werkelijkheid een transistor is (@fig:L17-schakelaar).
]

== Van code naar spanning <sec:dac-fractie>

Een DAC maakt van de referentiespanning een fractie $D$, en de code bepaalt welke. De linkse bit $b_1$ is het *MSB* (most significant bit) en telt voor $1\/2$. Elke volgende bit telt voor de helft van de vorige, tot het *LSB* (least significant bit) $b_n$. @fig:L17-msb-lsb toont dat voor code $101$ en $V_"ref" = 8 "V"$.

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

#frm(
  "DAC-uitgang",
  $A = K V_"ref" D quad "met" D = b_1 / 2^1 + b_2 / 2^2 + dots + b_n / 2^n$,
  [met $A$ de analoge uitgang [V of A], $K$ de schaalfactor (versterking) [-], $V_"ref"$ de referentiespanning [V], $b_1 dots b_n$ de bits (0 of 1) en $D$ de binaire fractie van het ingangswoord [-].],
)

Voor code $101$ is $D = 1\/2 + 0\/4 + 1\/8 = 0.625$. Met $n$ bits kun je ook de code als geheel getal door $2^n$ delen ($5\/8$). Zelfs met alle bits op 1 haalt $D$ niet 1, maar $1 - 1\/2^n$.

#oefening(title: "Code omzetten naar spanning")[
  *Gegeven:* code $1010$ en $K V_"ref" = 10 "V"$.

  *Gevraagd:* de uitgang $A$.

  *Oplossing:* tel de gewichten van de enen op en vermenigvuldig.
  $ D = 1 / 2 + 0 / 4 + 1 / 8 + 0 / 16 = 0.625 $
  $ A = K V_"ref" D = 10 "V" dot 0.625 = 6.25 "V" $
]

Meestal is $V_"ref"$ vast. Hang je er een veranderlijk signaal $V_"input"$ aan, bijvoorbeeld muziek, dan regelt de code welke fractie doorkomt. Zo'n *multiplying DAC* is een digitale potentiometer:
$ A = K V_"input" D $

== 1 LSB en dynamisch bereik <sec:dac-bereik>

#wrap-figure(
  image("assets/L17-lsb.png", width: 7.2cm),
  caption: [Elke code hoger geeft één stap hoger],
  label: <fig:L17-lsb>,
  width: 7.4cm,
)[
  De uitgang kan niet elke waarde aannemen. Tel je 1 bij de code, dan springt ze één trede omhoog (@fig:L17-lsb). Die kleinste trede heet *1 LSB*, naar de bit die ze veroorzaakt, en is de *resolutie* van de DAC:

  $ 1 "LSB" = V_"FS" / 2^N $

  met $V_"FS"$ de volle schaal [V] (bij $K = 1$ is dat $V_"ref"$) en $N$ het aantal bits. Een 3-bit DAC op $8 "V"$ heeft dus treden van $8 \/ 2^3 = 1 "V"$ en haalt hoogstens $7 "V"$, één LSB onder de volle schaal.
]

Het *dynamisch bereik* (DR) zegt hoeveel treden er in de volle schaal passen. Het hangt enkel van het aantal bits af.

#frm(
  "Dynamisch bereik",
  $"DR" = V_"FS" / (1 "LSB") = 2^N quad quad "DR"_"dB" = 20 log_10 (2^N) approx 6 N$,
  [met $"DR"$ het dynamisch bereik [-], $"DR"_"dB"$ hetzelfde in dB, $V_"FS"$ de volle schaal [V] en $N$ het aantal bits [-].],
)

Elke extra bit verdubbelt het aantal treden en geeft dus $6 "dB"$ erbij: 8 bit haalt $48 "dB"$ en 16 bit (cd, hifi) haalt $96 "dB"$. Omgekeerd vraagt een bereik van $66 "dB"$ dus $66 \/ 6 = 11$ bit.

== Types DAC <sec:dac-types>

De types verschillen in hoe ze de gewichten maken. Op een chip wijken weerstanden altijd wat af. Een DAC is *monotoon* als de uitgang bij een hogere code nooit daalt.

=== Thermometer (fully decoded) <sec:dac-thermometer>

De eenvoudigste aanpak gebruikt geen gewichten maar gelijke stappen. Een decoder zet de 3-bit code om in evenveel enen als het getal ($101$ wordt $0011111$), zoals een thermometer die volloopt. Elke 1 sluit een schakelaar, en de stromen van alle gesloten takken tellen op in een virtuele ground (@fig:L17-thermometer).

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
  [met $A$ de uitgangsstroom [A], $n$ het aantal gesloten schakelaars [-], $V_"ref"$ de referentiespanning [V] en $R$ de weerstand per tak [$Omega$].],
)

Een hogere code sluit enkel schakelaars *bij*, dus is deze DAC altijd monotoon. De prijs is het aantal takken: $2^N - 1$, of $65 thin 535$ bij 16 bit.

Hij kan ook traag zijn. Over een open schakelaar staat $V_"ref"$, dus gedraagt hij zich als een condensator die bij het sluiten eerst moet ontladen. Met stroombronnen kun je dat vermijden: elke schakelaar stuurt zijn stroom naar de uitgang of naar de tweede uitgang. Beide liggen op $0 "V"$, waardoor de spanning over de schakelaar niet verandert en er niets moet opladen (@fig:L17-thermometer-stroom).

#figure(
  image("assets/L17-thermo-i.png", width: 12.6cm),
  caption: [Thermometer-DAC met omschakelende stroombronnen],
) <fig:L17-thermometer-stroom>

=== Binary weighted <sec:dac-binary>

Geef je elke bit meteen zijn eigen gewicht, dan heb je geen decoder en maar $N$ takken nodig. De weerstanden verdubbelen vanaf het MSB ($R, 2R, 4R, 8R$), waardoor de takstromen halveren ($I, I\/2, I\/4, I\/8$). Je kunt ook stroombronnen met die waarden gebruiken (@fig:L17-binary).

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
  label: <fig:L17-binary>,
)

*Nadelen:*
- *Grote weerstandsverhouding:* $8 R$ bij 4 bit, $128 R$ bij 8 bit, duur op chip
- *Niet monotoon:* als de weerstanden niet exact kloppen

Dat tweede zie je bij de overgang $011 -> 100$: drie takken gaan uit en één grote MSB-tak gaat aan. Is de MSB-weerstand iets te groot, dan levert hij minder stroom dan de drie samen deden, en de uitgang daalt terwijl de code stijgt.

=== R-2R ladder <sec:dac-r2r>

De *R-2R ladder* maakt dezelfde halverende stromen met maar twee waarden. Elke schakelaar kiest tussen de virtuele ground (bit 1) en ground (bit 0). Beide zijn $0 "V"$, dus loopt de takstroom altijd, wat de bit ook is (@fig:L17-r2r).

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

Dat de stromen halveren, zie je door van rechts te beginnen. De LSB-tak ($2R$) staat parallel met de afsluitweerstand ($2R$), samen $R$. Met de $R$ in serie links ervan is dat weer $2R$, parallel met de volgende tak. Elk knooppunt ziet dus twee gelijke weerstanden $2R$, zodat de stroom er in twee gelijke helften splitst en de spanning per knooppunt halveert.

*Voordelen:*
- *Twee waarden:* gelijke weerstanden zijn op een chip goed te matchen
- *Weinig takken:* één per bit

*Nadelen:*
- *Niet gegarandeerd monotoon:* afwijkingen geven fouten bij $011 -> 100$

=== Segmented <sec:dac-segmented>

Een *segmented DAC* neemt van twee types het beste. De 3 MSB's gaan via een decoder naar 7 thermometertakken, de lagere bits (in de figuur 4) naar een R-2R ladder (@fig:L17-segmented). De grote stappen zijn zo monotoon. Een weerstandsfout in de ladder heeft weinig effect, omdat die bits weinig wegen. Voor 7 bits volstaan $7 + 4 = 11$ schakelaars in plaats van $2^7 - 1 = 127$.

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

=== Oversampling interpolating DAC <sec:dac-oversampling>

Een DAC geeft bij elke sample een nieuwe trede, aan een tempo $f_s$. In het spectrum staan daardoor kopieën van je signaal (*spiegelspectra*) rond $f_s$ en zijn veelvouden. Een analoog *anti-imaging filter* (laagdoorlaat) moet die wegsnijden. Zit de eerste kopie vlak naast het signaal (grafiek A in @fig:L17-oversampling), dan moet dat filter heel steil en dus duur zijn.

Daarom laat je de DAC $K$ keer zo snel werken, op een klok $K f_s$ uit een PLL (*phase-locked loop*). Je digitale ingang levert nog altijd maar $f_s$ samples per seconde, dus berekent een digitaal *interpolatiefilter* de ontbrekende tussenwaarden. De eerste kopie ligt nu pas rond $K f_s$ (grafiek B). Tussen het signaal en die kopie is er dan zoveel ruimte dat een flauw en goedkoop filter volstaat, zoals een RC-filter.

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

De kwantisatieruis (@ch:adc) is in totaal even groot als voordien, maar spreidt zich nu uit tot $K f_s \/ 2$. Het filter snijdt alles boven de signaalband weg, zodat er minder ruis overblijft.

*Voordelen:*
- *Goedkoop filter:* de kopie ligt ver van het signaal
- *Hogere SNR* (*signal-to-noise ratio*): minder ruis in de signaalband

=== Sigma-delta <sec:dac-sigma-delta>

Een *sigma-delta DAC* gebruikt maar een *1-bit DAC*, die schakelt tussen $+V_"ref"$ en $-V_"ref"$. Je hebt dus geen nauwkeurig gematchte weerstanden nodig. De fijne tussenwaarden komen uit de tijd: hij schakelt zo snel en in zo'n verhouding dat het *gemiddelde* gelijk is aan de ingang.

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

De lus van @fig:L17-sigma-delta herhaalt bij elke klokpuls drie stappen:
1. Het optelpunt trekt de 1-bit uitgang ($plus.minus V_"ref"$) af van de ingang.
2. De integrator telt die fout op bij de vorige.
3. De comparator stuurt $+V_"ref"$ als de som positief is, anders $-V_"ref"$.

Staat de uitgang op $+V_"ref"$ terwijl de ingang lager ligt, dan is de fout negatief. De integrator zakt tot de comparator omschakelt. Voor een ingang van $+0.5 V_"ref"$ krijg je zo $75 %$ enen en $25 %$ nullen:
$ 0.75 V_"ref" - 0.25 V_"ref" = +0.5 V_"ref" $

Rond de lus staat een interpolatiefilter dat de ingang versnelt (16 bit van $8 "kHz"$ naar ongeveer $1 "MHz"$) en een uitgangsfilter dat de bitstroom uitmiddelt tot het signaal (DC tot ongeveer $4 "kHz"$, @fig:L17-sd-keten).

#figure(
  image("assets/L17-sd-keten.png", width: 10.5cm),
  caption: [De volledige sigma-delta DAC],
) <fig:L17-sd-keten>

=== Counting / PWM <sec:dac-pwm>

Een *counting DAC* maakt een blokgolf waarvan de duty cycle (het deel van de tijd dat ze hoog is, @sec:pwm) van de code afhangt. Dat heet *PWM* (*pulse width modulation*). Een laagdoorlaatfilter neemt het gemiddelde en geeft zo de analoge spanning.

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

In @fig:L17-pwm-dac laadt de teller om de 100 klokpulsen (6 kHz) de code en gaat de flip-flop (FF) hoog. De teller telt op $600 "kHz"$ tot alle bits 1 zijn, waarna de AND-poort de FF reset. De uitgang wordt laag en blokkeert zo de klok, zodat de teller wacht op de volgende laadpuls. Een hogere code start dichter bij $11111$ en geeft dus een *kortere* puls: in deze schakeling is het verband omgekeerd (@fig:L17-pwm-grafiek).

#figure(
  image("assets/L17-pwm-dac.png", width: 98%),
  caption: [PWM-uitgang voor een lage en hoge 5-bit code (ter illustratie met periode $T = 32$ tikken). Een hogere code begint dichter bij $11111$, reset sneller en geeft dus een *lagere* gemiddelde spanning $V_"gem"$.],
  label: <fig:L17-pwm-grafiek>,
)

#block(sticky: true)[*Voordelen:*]
- *Strikt monotoon:* één code verschil is altijd één klokpuls
- *Eenvoudig:* teller en filter, ook met een microcontroller

*Nadelen:*
- *Trager bij meer resolutie:* elke extra bit verdubbelt de teltijd

== Welke DAC kies je? <sec:dac-vergelijking>

Geen enkel type wint op resolutie, snelheid en prijs tegelijk, dus kijk je eerst welke van de drie je toepassing het strengst begrenst (@fig:L17-overzicht).

#figure(
  {
    set par(justify: false)
    table(
      columns: (auto, auto, auto, 1fr, 1fr),
      align: left,
      table.header([*Type*], [*Resolutie*], [*Snelheid*], [*Nauwkeurigheid*], [*Kost, complexiteit, gebruik*]),
      [R-2R ladder], [tot 16 bit], [100 kSPS tot 1 MSPS], [goed, begrensd door weerstandstolerantie], [gemiddeld: audio, embedded, eenvoudige regeling],
      [Sigma-delta], [16 tot 24 bit], [tot 1 MSPS], [uitstekend, zeer weinig vervorming], [hoog (digitale filtering): hifi, meetinstrumenten],
      [PWM], [8 tot 10 bit], [10 tot 100 kSPS], [matig, hangt van filter af], [laag: motorsturing, eenvoudige audio],
      [Binary weighted], [8 tot 10 bit], [100 kSPS], [matig, begrensd door matching], [laag: goedkope toepassingen],
    )
  },
  caption: [De DAC-types vergeleken (kSPS = duizend samples per seconde)],
) <fig:L17-overzicht>

Naast de kolommen in @fig:L17-overzicht kies je ook op het uitgangsbereik, het verbruik ($1 "mW"$ tot $5 "W"$) en de interface (I2C, SPI of UART, @ch:interfacing).

== De referentiespanning als foutbron <sec:dac-vref>

Omdat $A = K V_"ref" D$, komt een relatieve fout op $V_"ref"$ onveranderd op de uitgang terecht. Wijkt $V_"ref"$ bijvoorbeeld $1 %$ af, dan is bij een 8-bit DAC (1 LSB $approx 0.4 %$) de fout al groter dan twee treden. De toegelaten fout is *een halve LSB*, anders is de laatste bit niet meer betrouwbaar:

#frm(
  "Toegelaten fout op de referentie",
  $(Delta V_"ref") / V_"ref" < 1 / 2 dot 1 / 2^N quad quad "drift" < 1 / (2^N dot 2 dot Delta T)$,
  [met $Delta V_"ref"$ de afwijking van $V_"ref"$ [V], $N$ het aantal bits [-], $Delta T$ het temperatuurbereik [°C] en drift de relatieve verandering van $V_"ref"$ per graad [1/°C], vaak in ppm/°C ($1 "ppm" = 10^(-6)$).],
)

De schakelaars zijn gewoon open of dicht en veroorzaken geen schaalfout, waardoor vooral $V_"ref"$ de nauwkeurigheid bepaalt. Een vaste afwijking regel je weg door af en toe te *trimmen*, en bij ratiometrische metingen (waar je een verhouding meet) valt een gezamenlijke schaalfout weg. De *temperatuurdrift* blijft, dus daarop selecteer je de referentie.

#oefening(title: "Drift bij 8 en 12 bit")[
  *Gegeven:* een temperatuur van $-50$ tot $50 "°C"$, dus $Delta T = 100 "°C"$.

  *Gevraagd:* de maximale drift van $V_"ref"$ voor 8 en 12 bit.

  #block(sticky: true)[*Oplossing:*]
  $ 8 "bit:" quad 1 / (2^8 dot 2 dot 100) = 1 / (51 thin 200) approx 20 "ppm/°C" $
  $ 12 "bit:" quad 1 / (2^12 dot 2 dot 100) = 1 / (819 thin 200) approx 1 "ppm/°C" $
]

Een heel goede weerstand haalt al maar $50 "ppm/°C"$. Een 12-bit referentie is dus duur (soms in een verwarmde behuizing op vaste temperatuur) en kost al snel meer dan de DAC zelf.

#examenbox[De fout op $V_"ref"$ mag hoogstens $0.5 "LSB"$ zijn, dus $0.5 dot 1\/2^N$. De waarden in ppm/°C gelden enkel bij het gekozen temperatuurbereik. Oefenvraag: zie @sec:ex-mc-dac.]
