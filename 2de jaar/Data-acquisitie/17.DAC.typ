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

Een *DAC* (*digital-to-analog converter*) zet een binair getal om in een analoge spanning of stroom $A$. De eenvoudigste DAC heeft 1 bit. Daarin verbindt een schakelaar de uitgang met de referentiespanning $V_"ref"$ voor bit 1, of met de ground (0 V) voor bit 0. Elke complexere DAC bestaat uit zulke schakelaars.

=== Binaire fractie <sec:dac-fractie>

De bits van een binair getal tellen niet allemaal even zwaar. Het werkt zoals bij $521$, waar de $5$ het meest waard is en de $1$ het minst. Alleen is elke bit de helft waard van de bit links ervan. De linkse bit $b_1$ heet daarom het *MSB* (*most significant bit*) en de rechtse bit $b_n$ (bij een woord van $n$ bits) het *LSB* (*least significant bit*). @fig:L17-msb-lsb toont dat voor code $101$ ($n = 3$) met een referentiespanning $V_"ref" = 8 "V"$.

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

Zet je alleen het MSB om, dan verspringt de uitgang met de helft van $V_"ref"$, hier $4 "V"$. Zet je alleen het LSB om, dan verandert de uitgang met de kleinst mogelijke stap, hier $1 "V"$. Met "1 LSB" bedoelt men daarom ook die stapgrootte, de resolutie van de DAC.

$ 1 "LSB" = V_"ref" / 2^n = (8 "V") / 2^3 = 1 "V" $

Alle bits samen vormen zo een fractie $D$ tussen 0 en 1, de *binaire fractie*.

#frm(
  "DAC-uitgang",
  $A = K V_"ref" D quad "met" D = b_1 / 2^1 + b_2 / 2^2 + b_3 / 2^3 + dots + b_n / 2^n$,
  [De analoge uitgang $A$ (spanning of stroom) is de referentiespanning $V_"ref"$, geschaald met versterking $K$ en binaire fractie $D$. Met $K = 1$ en een code $c$ van $n$ bits is $D = c \/ 2^n$, dus $V_"out" = V_"ref" dot c \/ 2^n$.],
)

met:
- $A$ --- analoge uitgang [V of A]
- $K$ --- schaalfactor (versterking) [-]
- $V_"ref"$ --- referentiespanning [V]
- $D$ --- binaire fractie van het digitale ingangswoord [-]

Voor het binaire getal $101$ is de binaire fractie $D = 1\/2 + 0\/4 + 1\/8 = 0.625$. Dat komt overeen met $5\/8$ voor code $5$ bij $n = 3$ bits.

Gewoonlijk blijft de referentiespanning $V_"ref"$ vast. Een *multiplying DAC* (digitale potentiometer) gebruikt daarentegen een veranderlijke analoge ingangsspanning $V_"input"$ als referentie. Daardoor levert de DAC het product van dat analoge signaal en het digitale woord, $A = K V_"input" D$.

#oefening(title: "Binaire fractie omzetten")[
  *Gegeven:* binair ingangswoord $1010$ en product $K V_"ref" = 10 "V"$.

  *Gevraagd:* uitgangsspanning $A$.

  *Oplossing:*
  Elke bit $b_i$ van het $n$-bit woord telt mee met gewicht $2^(-i)$.
  $ D = sum_(i=1)^n b_i / 2^i quad quad A = K V_"ref" D $
  - *Stap 1, fractie:* $D = 1\/2 + 0\/4 + 1\/8 + 0\/16 = 0.5 + 0.125 = 0.625$.
  - *Stap 2, uitgang:* $A = K V_"ref" D = 10 times 0.625 = 6.25 "V"$.
  - *Check:* code $1010$ is decimaal $10$, dus $10 \/ 16 = 0.625$. Dat klopt.

  *Kerninzicht:* een digitaal woord vormt een fractie van de referentie, en het MSB bepaalt alleen al de helft.
]

=== Dynamisch bereik <sec:dac-bereik>

Het *dynamisch bereik* (*DR*) vergelijkt de grootste uitgang met de kleinste stap en is dus de verhouding tussen de volle schaal $V_"FS"$ en 1 LSB. Omdat een DAC met $N$ bits exact $2^N$ niveaus heeft, hangt het dynamisch bereik alleen van het aantal bits $N$ af.

#frm(
  "Dynamisch bereik",
  $"DR" = V_"FS" / (1 "LSB") = 2^N \ arrow.r.double quad "DR"_"dB" = 20 log(2^N) approx 6 N "dB"$,
  [Omdat $20 log(2) approx 6 "dB"$, verdubbelt elke extra bit het aantal niveaus en voegt die 6 dB toe.],
)

met:
- $"DR"$ --- dynamisch bereik [-] (of in dB)
- $V_"FS"$ --- volle schaal [V]
- $N$ --- aantal bits [-]

Een 8-bit DAC haalt dus een dynamisch bereik van $48 "dB"$, en een 16-bit DAC haalt $96 "dB"$ (hi-fi). Als je een dynamisch bereik $"DR"_"dB" = 66 "dB"$ wilt, dan heb je $N approx "DR"_"dB" \/ 6 = 66 \/ 6 = 11$ bits nodig.

== Types DAC <sec:dac-types>

Op een echte chip wijken weerstanden altijd licht af van hun ideale waarde. Een DAC heet *monotoon* als de uitgang bij elke hogere binaire code toch stijgt of gelijk blijft (en dus nooit daalt). Hoe gevoelig een DAC is voor zulke weerstandsafwijkingen, hoe snel hij schakelt en hoeveel onderdelen hij nodig heeft, hangt af van de opbouw.

=== Thermometer <sec:dac-thermometer>

Bij de *thermometer-DAC* (*fully decoded*, @fig:L17-thermometer) zet een decoder het binaire getal met decimale waarde $n$ om naar een aaneengesloten rij van $n$ enen, bijvoorbeeld $101$ ($n = 5$) naar $0011111$. Hoe hoger het getal, hoe verder de rij enen oploopt, net zoals het niveau in een thermometer. Elke 1 sluit een schakelaar in serie met een gelijke weerstand $R$ (of een eigen stroombron). De gemeenschappelijke uitgangslijn loopt naar een virtuele ground op $0 "V"$, meestal de ingang van een opamp die de stroom omzet in een spanning. Daardoor staat over elke gesloten weerstand de volle spanning $V_"ref"$ en voegt elke gesloten tak een stroom $V_"ref" \/ R$ toe. Voor een decimaal getal $n$ geeft dat uitgangsstroom $A$.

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
  caption: [Thermometer-DAC bij code $101$: de decoder sluit 5 van de 7 schakelaars],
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

De thermometer-DAC is altijd monotoon, omdat een hogere code alleen extra schakelaars sluit terwijl de al gesloten schakelaars dicht blijven. Voor $N$ bits heeft die DAC wel $2^N - 1$ schakelaars en weerstanden nodig. Bij $8$ tot $16$ bit wordt dat aantal onhaalbaar groot (van $255$ tot $65535$ takken).

Bovendien gedraagt elke schakelaar zich als een kleine parasitaire condensator. Samen met weerstand $R$ vormt die condensator een $R C$-tijdconstante. Bij elke omschakeling moeten die condensatoren laden of ontladen, waardoor een groot aantal schakelaars de omzetting vertraagt.

=== Binary weighted <sec:dac-binary>

In een *binary-weighted DAC* (@fig:L17-binary-weighted) vervalt de decoder en stuurt elke bit rechtstreeks zijn eigen schakelaar aan. Elke gesloten schakelaar verbindt een weerstandstak tussen de referentiespanning $V_"ref"$ en de virtuele ground van een sommeeropamp (*summing amplifier*), die alle takstromen optelt tot één uitgang. Vanaf het MSB krijgt elke volgende bit een dubbele weerstand ($R$, $2R$, $4R$, tot $2^(N-1) R$), zodat elke tak een stroom levert volgens zijn bitgewicht ($I$, $I\/2$, $I\/4$, ... met $I = V_"ref" \/ R$).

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

Op een chip heeft deze opbouw twee praktische nadelen. Ten eerste loopt de weerstandsverhouding snel op, bij 4 bit al tot $8 R$ en bij 8 bit tot $128 R$, wat op een IC moeilijk en duur nauwkeurig te maken is. Ten tweede wordt de DAC *niet monotoon* zodra die weerstandsverhoudingen afwijken. Bij de overgang $011 arrow 100$ gaan namelijk alle lagere takken tegelijk uit en schakelt één grote MSB-tak aan. Als die MSB-weerstand iets te groot uitvalt, levert hij minder stroom dan de lagere takken samen net daarvoor, waardoor de uitgang daalt terwijl de code stijgt.

=== R-2R ladder <sec:dac-r2r>

Een *R-2R ladder-DAC* (@fig:L17-r2r) lost die grote weerstandsverhoudingen op door maar twee weerstandswaarden te gebruiken, $R$ in de horizontale lijn en $2R$ in elke verticale aftakking. Onderaan elke $2R$-tak zit een wisselschakelaar die de tak verbindt met de uitgangslijn (bit 1) of met ground (bit 0). Omdat de uitgangslijn op de virtuele ground ($0 "V"$) van een opamp ligt, staat de onderkant van elke $2R$-tak in beide standen op $0 "V"$, terwijl alleen de stromen van bits met waarde 1 naar de uitgang vloeien.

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

De halvering van de takstromen volgt van rechts naar links uit het schema. Helemaal rechts staat de LSB-tak van $2R$ parallel met een extra afsluitweerstand van $2R$ naar ground, wat samen een vervangingsweerstand van $R$ geeft. In serie met de horizontale weerstand $R$ links ervan ziet het vorige knooppunt naar rechts dus opnieuw $R + R = 2R$. Dat herhaalt zich bij elk knooppunt. De binnenkomende stroom ziet overal $2R$ omlaag en $2R$ naar rechts, waardoor hij zich op elk knooppunt in twee gelijke helften splitst ($I$, $I\/2$, $I\/4$, $I\/8$).

Op een chip stem je gelijke weerstanden veel nauwkeuriger op elkaar af (*matchen*, door $2R$ uit twee weerstanden $R$ op te bouwen) dan een reeks over $2^N$. Als de weerstanden toch afwijken van $R$ en $2R$, dan wordt ook deze DAC niet monotoon bij grote overgangen zoals $011 arrow 100$.

=== Segmented <sec:dac-segmented>

Een zuivere thermometer-DAC heeft bij veel bits te veel takken nodig, terwijl een zuivere R-2R ladder bij grote bitovergangen niet-monotoon kan worden. Een *segmented DAC* (@fig:L17-segmented) combineert beide door het binaire getal in twee delen te splitsen.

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

De MSB's (bijvoorbeeld 3 bits) sturen een thermometer-DAC van $2^3 - 1 = 7$ takken aan, en de LSB's (bijvoorbeeld 4 bits, zoals in @fig:L17-segmented) een binaire of R-2R-trap van 4 takken. Met 11 schakelaars in plaats van $2^7 - 1 = 127$ blijft de schakeling compact. Het thermometerdeel levert de grote stappen van elk $V_"ref" \/ R$ (hier $5 V_"ref" \/ R$ voor MSB-code $101$) en blijft bij die grote overgangen zeker monotoon. Het R-2R-deel verdeelt één zo'n grote stap verder in fijne tussenstappen (hier $0.625 V_"ref" \/ R$ voor LSB-code $1010$).

=== Oversampling en interpolerende DAC <sec:dac-oversampling>

Een gewone DAC werkt zijn uitgang bij op de samplefrequentie (*sampling frequency*) $f_s$ en houdt elke spanning vast tot het volgende sample. Dat trapjessignaal bevat scherpe sprongen op tempo $f_s$, die in het frequentiespectrum terugkomen als kopieën van het signaalspectrum rond veelvouden van $f_s$, de *spiegelspectra* (@ch:sampling). Om van de trapjes een vloeiend analoog signaal te maken, staat na de DAC een analoog laagdoorlaatfilter (*anti-imaging filter*) dat alleen het nuttige signaal onder $f_s \/ 2$ doorlaat. Zonder oversampling, bij (A) in @fig:L17-oversampling, ligt het eerste spiegelspectrum rond $f_s$ vlak naast het nuttige signaal. De rode filterlijn moet daardoor over een smalle zone heel steil dalen, en zo'n steil analoog filter is complex en duur.

Een *oversampling interpolating DAC* (@fig:L17-oversampling) verplaatst dat zware filterwerk naar het digitale deel vóór de DAC. Een *PLL*-klokvermenigvuldiger (*phase-locked loop*) versnelt de klok eerst met een oversamplingsfactor $K$ van $f_s$ naar $K f_s$. Op dat hogere tempo berekent een *digitaal interpolatiefilter* extra tussenliggende $N$-bit waarden tussen de oorspronkelijke samples, zodat de DAC zijn uitgang $K$ keer vaker met kleinere stapjes bijwerkt.

Dat snellere bijwerken levert twee voordelen op. Ten eerste schuift het eerste spiegelspectrum mee op van $f_s$ naar $K f_s$, zie (B) in @fig:L17-oversampling. Door de brede lege band tussen het signaal en dat spiegelspectrum mag de rode filterlijn veel flauwer dalen en volstaat een eenvoudig analoog laagdoorlaatfilter. Ten tweede stijgt de *signaal-ruisverhouding* (*SNR*, signal to noise ratio). Het afronden op $N$ bits geeft een vast kwantisatieruisvermogen (de afrondingsruis, @ch:adc), dat zich nu over een $K$-maal bredere frequentieband uitsmeert (tot $K f_s \/ 2$ in plaats van $f_s \/ 2$). Het analoge filter snijdt al die ruis buiten de smalle signaalband weg, zodat er minder ruis in de uitgang overblijft.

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
  caption: [Oversampling DAC: interpolatiefilter, DAC en anti-imaging filter],
  label: <fig:L17-oversampling>,
)

=== Sigma-delta DAC <sec:dac-sigma-delta>

Een *sigma-delta DAC* (@fig:L17-sigma-delta) combineert sterke oversampling met een *1-bit DAC*, zodat hij helemaal geen reeks nauwkeurige weerstanden nodig heeft. Een binnenkomend meervoudig-bits signaal (bijvoorbeeld 16 bit bij $8 "kHz"$) wordt eerst door een digitaal interpolatiefilter versneld (bijvoorbeeld naar $1 "MHz"$). Daarna zet een digitale *sigma-delta modulator* die woorden om in een snelle stroom van enkele bits (1 of 0 op $1 "MHz"$). De 1-bit DAC zet die bitstroom om in maar twee analoge spanningen, $+V_"ref"$ voor bit 1 en $-V_"ref"$ voor bit 0.

De modulator kiest tussen 1 en 0 in een terugkoppellus (@fig:L17-sigma-delta). In elke stap wordt de teruggekoppelde 1-bit waarde ($+V_"ref"$ of $-V_"ref"$) van de ingang afgetrokken. De *integrator* telt dat verschil, de fout, telkens op bij zijn vorige som. Is die som positief, dan geeft de *comparator* een 1 ($+V_"ref"$), anders een 0 ($-V_"ref"$). Zodra de uitgang $+V_"ref"$ hoger ligt dan de gewenste waarde, wordt het verschil negatief en zakt de som in de integrator weer tot de comparator terug naar 0 schakelt (en omgekeerd). Zo dwingt de lus het gemiddelde van de snelle pulsen naar de ingangswaarde.

Hoe meer enen de bitstroom bevat, hoe hoger de gemiddelde spanning. Bij 75 % enen en 25 % nullen is dat gemiddelde:

$ 0.75 V_"ref" - 0.25 V_"ref" = +0.5 V_"ref" $

Een analoog laagdoorlaatfilter (*output filter*) na de 1-bit DAC houdt van die snelle pulsen alleen het gemiddelde over, en dat is het analoge uitgangssignaal (van DC tot $4 "kHz"$).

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
  caption: [Sigma-delta DAC: 1-bit DAC met integrator in de lus],
  label: <fig:L17-sigma-delta>,
)

=== Counting / PWM-DAC <sec:dac-pwm>

Een *counting DAC* of *PWM-DAC* (*pulse width modulated*) maakt een blokgolf waarvan de *duty cycle* $D$, het aandeel van de periode waarin de puls hoog is (@sec:pwm), de digitale waarde voorstelt (@fig:L17-pwm-dac). Symbool $D$ staat hier voor de duty cycle, niet voor de binaire fractie $D$ uit @sec:dac-fractie. Een laagdoorlaatfilter (*LPF*) neemt het gemiddelde van die blokgolf.

In het voorbeeld van @fig:L17-pwm-dac deelt het blok "÷ 100" de klok van $600 "kHz"$ naar een *LOAD*-puls van $6 "kHz"$ (één cyclus per 100 kloktikken). Elke LOAD-puls laadt via de vijf ingangs-AND-poorten de digitale waarde in de 5-bit teller en zet tegelijk de flip-flop (*FF*) via zijn Set-ingang ($S$) op 1, waardoor de PWM-uitgang hoog start.

Zolang de uitgang van de flip-flop 1 is, laat de AND-poort vóór de klokingang (*CK*) de klokpulsen van $600 "kHz"$ door naar de teller. De teller telt vanaf de geladen waarde omhoog totdat alle vijf zijn bits 1 zijn ($11111$). Op dat moment geeft de grote AND-poort onderaan een 1 naar de Reset-ingang ($R$) van de flip-flop, valt de PWM-uitgang terug naar 0 en stopt het tellen tot de volgende LOAD-puls. Omdat een hoger geladen getal dichter bij de eindstand $11111$ begint, telt de teller minder klokpulsen en wordt de puls korter. In deze schakeling geldt dus een omgekeerd verband, want hoe hoger de geladen code, hoe lager de duty cycle en dus de gemiddelde spanning.

Dit ontwerp is strikt monotoon, omdat één code hoger altijd één klokpuls verschil geeft. Wel koppelt het updatesnelheid en resolutie aan elkaar, omdat de teller bij elke extra bit dubbel zoveel stappen moet kunnen tellen en dus trager bijwerkt.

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

=== Vergelijking <sec:dac-vergelijking>

De overzichtstabel (@fig:L17-overzicht) vergelijkt vier van deze DAC-architecturen op resolutie, snelheid (in kSPS of MSPS, kilo- of megasamples per seconde) en belangrijkste beperkingen.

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
  caption: [Overzicht van de DAC-types],
  label: <fig:L17-overzicht>,
)

== Selectiecriteria <sec:dac-selectie>

Bij het kiezen van een geschikte DAC weeg je deze criteria tegen elkaar af.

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

De referentiespanning $V_"ref"$ bepaalt de schaal van de hele uitgang. Uit de formule $A = K V_"ref" D$ volgt dat een relatieve fout op de referentiespanning $V_"ref"$ dezelfde relatieve fout op elke uitgang $A$ geeft. Daarom moet $V_"ref"$ stabiel blijven, ook als de temperatuur verandert. Met periodiek bijregelen (*trimmen*) werk je een vaste afwijking weg, maar niet het verloop door temperatuurschommelingen (*temperatuurdrift*).

Bij bijna volle uitgang ($D approx 1$) werkt een afwijking $Delta V_"ref"$ vrijwel volledig door op de uitgang $A$. Die fout mag hoogstens een halve LSB ($0.5 dot V_"ref" \/ 2^N$) bedragen, want bij een grotere fout staat de uitgang $A$ meer dan een halve stap verkeerd en verliest het laagste bit zijn betekenis. De relatieve fout $Delta V_"ref" \/ V_"ref"$ moet dus kleiner blijven dan de helft van de resolutie $1 \/ 2^N$.

#frm(
  "Toegelaten drift van de referentie",
  $Delta V_"ref" / V_"ref" < 1 / 2^N dot 1 / 2 quad arrow.r.double quad "drift" < 1 / 2^N dot 1 / (Delta T) dot 1 / 2$,
  [De halve LSB, gedeeld door het temperatuurbereik $Delta T$, geeft de toegelaten drift per graad (vaak uitgedrukt in ppm per graad, met $1 "ppm" = 10^(-6)$).],
)

met:
- $Delta V_"ref" \/ V_"ref"$ --- relatieve fout op de referentiespanning [-]
- $"drift"$ --- relatieve temperatuurdrift van de referentie [$1 \/ degree "C"$]
- $N$ --- aantal bits van de DAC [-]
- $Delta T$ --- temperatuurbereik [$degree "C"$]

#oefening(title: "Drift van de referentie voor 8 bit en 12 bit")[
  #set list(spacing: 0.95em)
  *Gegeven:* temperatuurbereik van $-50 degree "C"$ tot $50 degree "C"$.

  *Gevraagd:* maximale drift van de referentiespanning $V_"ref"$ voor een 8-bit DAC en een 12-bit DAC.

  *Oplossing:*
  De fout door drift moet over het hele temperatuurbereik $Delta T$ kleiner blijven dan $1\/2$ LSB. Relatief per graad geeft dat de volgende grens.
  $ (Delta V_"ref") / (V_"ref" Delta T) <= 1 / (2^N dot 2 dot Delta T) $
  - *Stap 1, bereik:* temperatuurbereik $Delta T = 100 degree "C"$.
  - *Stap 2, 8 bit:* $1 / (2^8 dot 100 dot 2) = 1 / 51200 approx 20 "ppm/"degree "C"$.
  - *Stap 3, 12 bit:* $1 / (2^12 dot 100 dot 2) = 1 / 819200 approx 1.2 "ppm/"degree "C"$. Afgerond is dat 1 ppm per graad.
  - *Check:* 4 bits meer betekent een $2^4 = 16$ keer strengere eis. Inderdaad is $20 \/ 16 approx 1.2$.

  *Kerninzicht:* elke extra bit en elk groter temperatuurbereik maken de eis strenger. Een referentie van 1 ppm per graad is duur, waardoor een 12-bit DAC bij grote temperatuurvariaties kostbaar wordt.
]

#examenbox[Valkuil: de fout op $V_"ref"$ mag algemeen maximaal $0.5 "LSB"$ ($0.5 dot 1\/2^N$) bedragen; ppm/°C-eisen hangen af van het gekozen temperatuurbereik. Oefenvraag: zie @sec:ex-mc-dac.]

De andere vragen over de DAC staan bij de examenvragen (@ch:examenvragen).
