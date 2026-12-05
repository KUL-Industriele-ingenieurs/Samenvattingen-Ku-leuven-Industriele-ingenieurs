#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/16.signal_conditioning.pdf | examenvragen 25-26 | oefenvragen E1-E4

= Signal conditioning <ch:signaalconditionering>

== Types signal conditioning <sec:sc-types>

*Signal conditioning* zit tussen de sensor en de ADC en maakt van een klein, ruizig sensorsignaal een zuiver signaal op het juiste niveau. Ze omvat zeven stappen: excitatie en brug (@sec:sc-excitatie), versterking (@sec:sc-versterking), bekabeling (@sec:sc-bekabeling), AC-excitatie (@sec:sc-ac), filtering (@sec:sc-filtering), galvanische isolatie (@sec:sc-isolatie) en industriële transmitters (@sec:sc-transmitters).

== Excitatie: bron en brug <sec:sc-excitatie>

Sensoren waarvan alleen een parameter zoals de weerstand, capaciteit of inductantie verandert (in deze cursus *actieve sensoren* genoemd, @sec:passief-vs-actief, zoals een RTD of rekstrook), wekken uit zichzelf geen spanning of stroom op. Ze hebben dus een externe voedingsbron (*excitatie*) nodig om de weerstandsverandering om te zetten in een uitleesbaar elektrisch signaal. De opbouw en evenwichtsvoorwaarde van een Wheatstonebrug staan in @sec:wheatstonebrug; hier ligt de focus op de keuze van de voedingsbron en het opheffen van offsetfouten.

=== Spanningsbron of stroombron <sec:sc-bron>

Voed je één sensorweerstand met een constante stroombron $I$, dan volgt de spanning rechtstreeks uit de wet van Ohm ($V_"OUT" = I (R + Delta R)$). Om self-heating te beperken kan je de stroom in pulsen van breedte $T_w$ per periode $T$ sturen, zodat de gemiddelde stroom laag blijft ($I_"gem" = I T_w \/ T$).

Ook een volledige brug kan je voeden met een spanningsbron $V_B$ of een stroombron $I_B$. In opstelling A verandert één element, in B twee overstaande elementen ($+Delta R$), in C twee elementen in dezelfde tak ($plus.minus Delta R$) en in D alle vier (@sec:brugtypes).

#table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr),
  align: (left, center, center, center, center),
  table.header([*Voeding*], [*A: 1 element*], [*B: 2 overstaand*], [*C: 2 in één tak*], [*D: 4 actief*]),
  [*Spanningsbron $V_B$*], [$V_B / 4 (Delta R) / (R + (Delta R) / 2)$ \ fout $0.5 %\/%$], [$V_B / 2 (Delta R) / (R + (Delta R) / 2)$ \ fout $0.5 %\/%$], [$V_B / 2 (Delta R) / R$ \ fout $0$], [$V_B (Delta R) / R$ \ fout $0$],
  [*Stroombron $I_B$*], [$(I_B R) / 4 (Delta R) / (R + (Delta R) / 4)$ \ fout $0.25 %\/%$], [$I_B / 2 Delta R$ \ fout $0$], [$I_B / 2 Delta R$ \ fout $0$], [$I_B Delta R$ \ fout $0$],
)

Een stroombron halveert de lineariteitsfout bij één actief element van $0.5 %\/%$ naar $0.25 %\/%$ (dat betekent $0.5 %$ respectievelijk $0.25 %$ lineariteitsfout per $1 %$ relatieve weerstandsverandering $Delta R \/ R$) en maakt opstelling B exact lineair, omdat beide takken dan dezelfde weerstand houden en elk altijd $I_B \/ 2$ krijgen. In C en D blijft de totale weerstand per tak constant, zodat beide bronnen lineair zijn.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L16-brug-spanning.png", width: 92%),
    caption: [Brug met spanningsbron (slide 7)],
    label: <fig:L16-brug-spanning>,
  ),
  figure(
    image("assets/L16-brug-stroom.png", width: 92%),
    caption: [Brug met stroombron (slide 8)],
    label: <fig:L16-brug-stroom>,
  ),
)

=== AC-excitatie <sec:sc-ac>

#grid(
  columns: (1.35fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    *AC-excitatie* elimineert alle DC-offsetfouten $E_"OS"$ in het meetpad door de polariteit van de brugvoeding om te keren. Die offset $E_"OS"$ bestaat uit de ingangsoffsetspanning van de versterkers (opamps) en parasitaire thermo-elektrische contactspanningen (Seebeck-effect aan soldeer- en klemverbindingen). Omdat $E_"OS"$ uit de schakeling en temperatuurverschillen ontstaat en niet van de brugvoeding afhangt, blijft $E_"OS"$ constant wanneer de excitatie van polariteit wisselt, terwijl het brugsignaal $V_o$ mee omkeert. Meet je eerst normaal ($V_A = V_o + E_"OS"$) en daarna omgekeerd ($V_B = -V_o + E_"OS"$), dan valt de offset weg in het verschil:

    $ V_A - V_B = (V_o + E_"OS") - (-V_o + E_"OS") = 2 V_o $
  ],
  figure(
    image("assets/L16-ac-excitatie.png", width: 92%),
    caption: [Normale en omgekeerde brugvoeding (slide 21)],
    label: <fig:L16-ac-excitatie>,
  ),
)

== Versterking <sec:sc-versterking>

Een versterker maakt een brugsignaal $V_o$ van enkele mV groot genoeg voor de ADC.

=== Verschilversterker <sec:sc-verschil>

Een verschilversterker versterkt het *verschil* tussen zijn twee ingangen $V_1$ en $V_2$. Geen van beide ingangen moet aan massa liggen. Daarom is hij geschikt om de spanning tussen twee zwevende punten te meten, zoals de uitgang van een brug. Hij ontvangt ook differentieel gecodeerde signalen, zoals bij USB en CAN. De uitgangsspanning $V_"out"$ is de differentiële versterking maal het verschil van de ingangen:

#frm(
  "Verschilversterker",
  $V_"out" = A_(d m) (V_1 - V_2)$,
  [Met een opamp en weerstanden is $A_(d m) = -R_2 \/ R_1$.],
)

met:
- $A_(d m)$ --- differentiële versterking [-]
- $V_1$, $V_2$ --- de twee ingangsspanningen [V]
- $R_1$, $R_2$ --- ingangsweerstand en feedback-weerstand van de opamp (@fig:L16-verschilversterker) [$Omega$]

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
  caption: [Verschilversterker met opamp (slide 10)],
  label: <fig:L16-verschilversterker>,
)

=== Common mode en CMRR <sec:sc-cmrr>

Een *common-modesignaal* $V_(c m)$ staat identiek op beide ingangen, bijvoorbeeld ruis die even sterk op beide draden inkoppelt. Een ideale verschilversterker versterkt het niet. Een echte versterker laat toch een klein deel door, met de common-mode versterking $A_(c m)$:

$ V_"out" = A_(d m) (V_1 - V_2) + A_(c m) V_(c m) $

met:
- $V_(c m)$ --- common-modespanning [V]
- $A_(c m)$ --- common-mode versterking [-]

De *CMRR* (common mode rejection ratio) vergelijkt de gewenste versterking met de ongewenste:

#frm(
  "CMRR",
  $"CMRR" = abs(A_(d m) / A_(c m)), quad "CMRR"_"dB" = 20 log_10 (A_(d m) / abs(A_(c m)))$,
  [Hoe groter de CMRR, hoe beter de versterker common mode onderdrukt.],
)

met:
- $A_(d m)$ --- differentiële versterking [-]
- $A_(c m)$ --- common-mode versterking [-]

Een ideale versterker heeft $A_(c m) = 0$ en dus een oneindige CMRR. De CMRR hangt vooral af van het ontwerp van de versterker, met zijn opamps en weerstanden. Bij hoge frequenties speelt ook een verschil in ingangscapaciteit tussen beide ingangen mee. Daarom daalt de CMRR met de frequentie.

Een datasheet geeft de CMRR als één waarde bij een bepaalde frequentie ($N$ dB bij $X$ Hz) of als grafiek. Bij een brug is een hoge CMRR nodig, omdat beide uitgangen rond $V_B \/ 2$ liggen. Die common-modespanning $V_(c m)$ is veel groter dan het nuttige signaal.

#figure(
  fig-canvas(length: 0.9cm, {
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
    content((0, 1.9), $V_1$)
    content((0, 0.1), $V_2$)
    content((8, 1), $V_"out"$)
    // common-modebron op beide ingangen
    set-style(stroke: schoolOrange)
    line((0, 1.41), (0, 0.59))
    line((0, 1), (-1.5, 1), (-1.5, -0.35))
    circle((-1.5, -0.8), radius: 0.45)
    content((-1.5, -0.8), text(fill: schoolOrange)[$V_(c m)$])
    line((-1.5, -1.25), (-1.5, -1.5))
    for (i, w) in (0.35, 0.22, 0.09).enumerate() {
      line((-1.5 - w, -1.5 - i * 0.13), (-1.5 + w, -1.5 - i * 0.13))
    }
    circle((0, 1), radius: 0.07, fill: schoolOrange)
  }),
  caption: [Common-modesignaal op beide ingangen (naar slide 11)],
) <fig:L16-common-mode>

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
  caption: [CMRR daalt met de frequentie door onvolkomenheden in de versterker (naar slide 13)],
) <fig:L16-cmrr-frequentie>

#examenvraag("oefenvraag E1", [Een instrumentatieversterker heeft een CMRR van $100 "dB"$. Het brugsignaal is $5 "mV"$ en er staat $2 "V"$ common-mode ruis op beide draden. Hoe groot is de fout aan de uitgang, uitgedrukt aan de ingang?],
  opties: ([$2 "mV"$], [$20 mu"V"$], [$200 mu"V"$], [$2 mu"V"$]),
  juist: "B",
)[De versterker geeft de common-modespanning CMRR keer zwakker door dan het nuttige signaal. De fout aan de ingang $V_"fout"$ is dus
  $ V_"fout" = V_(c m) / "CMRR" = V_(c m) / 10^("CMRR"_"dB" / 20) $
  Invullen geeft $V_"fout" = (2 "V") / 10^(100 / 20) = 20 mu"V"$. Vergeleken met het brugsignaal $V_"brug"$ is dat
  $ V_"fout" / V_"brug" = (20 mu"V") / (5 "mV") = 0.4 % $]

=== Instrumentatieversterker <sec:sc-inamp>

Een *instrumentatieversterker* (inamp) versterkt de uitgang $V_o$ van de brug nauwkeurig. Beide ingangen hebben een hoge ingangsweerstand, waardoor hij de brug niet belast. De versterking (GAIN) stel je nauwkeurig in met de weerstand $R_g$ en de CMRR is zeer goed. Daar staan een hogere prijs en een niet-lineaire uitgang tegenover.

Bij een brug met één veranderend element is de uitgang $V_"OUT"$:

$ V_"OUT" = V_B / 4 (Delta R) / (R + (Delta R) / 2) dot "GAIN" $

met:
- $V_B$ --- brugspanning [V]
- $R$ --- nominale brugweerstand [$Omega$]
- $Delta R$ --- weerstandsverandering van de sensor [$Omega$]
- GAIN --- versterking van de inamp [-]

De term $(Delta R) / 2$ in de noemer komt van de kwartbrug. De inamp vermenigvuldigt alleen, dus die niet-lineariteit blijft in de uitgang zitten.

#figure(
  image("assets/L16-inamp.png", width: 11cm),
  caption: [Instrumentatieversterker met brug en $R_g$ (slide 14)],
  label: <fig:L16-inamp>,
)

#examenbox[Herken het schema van de instrumentatieversterker (@fig:L16-inamp). Je hoeft het op het examen niet uit het hoofd te tekenen.]

=== Versterken en lineariseren

Door opamps in de brug op te nemen, blijft de stroom door de sensor constant en wordt ook een brug met één actief element exact lineair. Daarbij gebruik je telkens de ideale opampregel: geen ingangsstroom en $V^- = V^+$ (zolang er tegenkoppeling is). Het nadeel is dat brug en versterker één geïntegreerd geheel vormen.

- *Methode 1 (één opamp, boven in @fig:L16-lineariserend):* de linkse spanningsdeler legt $V^+ = V_B / 2$ vast, en door tegenkoppeling is ook $V^- = V^+ = V_B / 2$. Over de bovenste weerstand $R$ in de rechtertak valt dus $V_B - V_B / 2 = V_B / 2$, zodat er een vaste stroom $I = V_B / (2 R)$ door de sensor $R + Delta R$ in de terugkoppeling loopt:
  $ V_"OUT" = V_B / 2 - I (R + Delta R) = V_B / 2 - V_B / (2 R) (R + Delta R) = -V_B (Delta R) / (2 R) $
- *Methode 2 (twee opamps, onder in @fig:L16-lineariserend):* de linkse opamp houdt een virtuele massa ($V^- = V^+ = 0 "V"$) aan, zodat een vaste stroom $I = V_B / R$ door de sensor loopt en de opampuitgang gelijk wordt aan $V_("out",L) = -I (R + Delta R) = -V_B (R + Delta R) / R$. De twee gelijke weerstanden $R$ rechts vormen een spanningsdeler tussen $V_B$ en $V_("out",L)$, die het gemiddelde aanlegt op $V^+$ van de rechtse opamp:
  $ V^+ = (V_B + V_("out",L)) / 2 = (V_B - V_B (R + Delta R) / R) / 2 = -V_B (Delta R) / (2 R) $
  De rechtse niet-inverterende opamp versterkt $V^+$ met $(1 + R_2 / R_1)$, wat de volgende uitgangsspanning voor Methode 2 geeft:

$ V_"OUT" = -V_B / 2 (Delta R) / R (1 + R_2 / R_1) $

met:
- $V_B$ --- brugspanning [V]
- $R$, $Delta R$ --- nominale weerstand en weerstandsverandering van de sensor [$Omega$]
- $R_1$, $R_2$ --- versterkingsweerstanden van de rechtse opamp [$Omega$]

#figure(
  fig-canvas({
    import cetz.draw: *
    // Verticale zigzag-weerstand helper
    let r-vert(x, yc, lbl, side: -1, var: false) = {
      let span = 0.72
      let n = 6
      let y0 = yc - span / 2
      let pts = ((x, y0),)
      for i in range(n) {
        let sgn = if calc.rem(i, 2) == 0 { 1 } else { -1 }
        pts.push((x + 0.11 * sgn, y0 + (i + 0.5) * span / n))
      }
      pts.push((x, y0 + span))
      for i in range(pts.len() - 1) {
        line(pts.at(i), pts.at(i + 1), stroke: 0.85pt + if var { schoolBlue } else { slate })
      }
      content((x + side * 0.48, yc), text(size: 8pt)[#lbl])
      if var {
        line((x - 0.25, yc - 0.25), (x + 0.25, yc + 0.25), mark: (end: "stealth", fill: schoolBlue, scale: 0.4), stroke: 0.7pt + schoolBlue)
      }
    }
    let gnd(x, y) = {
      line((x, y), (x, y - 0.18), stroke: 0.8pt + slate)
      line((x - 0.2, y - 0.18), (x + 0.2, y - 0.18), (x, y - 0.42), close: true, fill: white, stroke: 0.8pt + slate)
    }

    // === METHODE 1 (boven) ===
    content((2.6, 6.95), text(weight: "bold", size: 8.5pt, fill: schoolBlue)[Methode 1: 1 opamp])
    content((2.6, 6.55), text(size: 8.5pt, weight: "bold")[$V_B$])
    line((1.2, 6.2), (4.0, 6.2), stroke: 0.8pt + slate)
    line((2.6, 6.38), (2.6, 6.2), stroke: 0.8pt + slate)
    circle((2.6, 6.2), radius: 0.05, fill: slate, stroke: none)

    // Linkertak: R, R naar GND
    line((1.2, 6.2), (1.2, 5.95), stroke: 0.8pt + slate)
    r-vert(1.2, 5.58, $R$, side: -0.9)
    line((1.2, 5.22), (1.2, 4.78), stroke: 0.8pt + slate)
    r-vert(1.2, 4.42, $R$, side: -0.9)
    line((1.2, 4.06), (1.2, 3.85), stroke: 0.8pt + slate)
    gnd(1.2, 3.85)

    // Rechtertak: R, R + Delta R naar V_OUT
    line((4.0, 6.2), (4.0, 5.95), stroke: 0.8pt + slate)
    r-vert(4.0, 5.58, $R$, side: 0.9)
    line((4.0, 5.22), (4.0, 4.78), stroke: 0.8pt + slate)
    r-vert(4.0, 4.42, $R + Delta R$, side: 1.5, var: true)
    line((4.0, 4.06), (4.0, 3.65), stroke: 0.8pt + slate)

    // Opamp (punt naar beneden, + links, - rechts)
    line((1.2, 5.0), (2.15, 5.0), (2.15, 4.82), stroke: 0.8pt + slate)
    content((1.7, 5.22), text(size: 7.5pt)[$V^+$])
    line((4.0, 5.0), (3.05, 5.0), (3.05, 4.82), stroke: 0.8pt + slate)
    line((1.85, 4.82), (3.35, 4.82), (2.6, 3.85), close: true, fill: schoolBlue.lighten(93%), stroke: 0.9pt + schoolBlue)
    content((2.18, 4.62), text(size: 7.5pt)[$+$])
    content((3.02, 4.62), text(size: 7.5pt)[$-$])
    line((2.6, 3.85), (2.6, 3.65), (5.05, 3.65), stroke: 0.8pt + slate)
    circle((4.0, 3.65), radius: 0.05, fill: slate, stroke: none)
    circle((5.05, 3.65), radius: 0.055, fill: white, stroke: 0.8pt + slate)
    content((6.5, 3.65), text(size: 8.5pt)[$V_"OUT" = -V_B (Delta R) / (2 R)$])

    // === METHODE 2 (onder) ===
    content((2.6, 2.95), text(weight: "bold", size: 8.5pt, fill: schoolBlue)[Methode 2: 2 opamps + extra versterking])
    content((3.4, 2.55), text(size: 8.5pt, weight: "bold")[$V_B$])
    line((2.65, 2.22), (4.15, 2.22), stroke: 0.8pt + slate)
    line((3.4, 2.4), (3.4, 2.22), stroke: 0.8pt + slate)
    circle((3.4, 2.22), radius: 0.05, fill: slate, stroke: none)

    // Middenbrugtakken: (x=2.65: R en R+Delta R; x=4.15: R en R)
    line((2.65, 2.22), (2.65, 2.02), stroke: 0.8pt + slate)
    r-vert(2.65, 1.66, $R$, side: -0.9)
    line((2.65, 1.3), (2.65, 0.9), stroke: 0.8pt + slate)
    r-vert(2.65, 0.54, $R + Delta R$, side: 1.45, var: true)
    line((2.65, 0.18), (2.65, -0.05), stroke: 0.8pt + slate)

    line((4.15, 2.22), (4.15, 2.02), stroke: 0.8pt + slate)
    r-vert(4.15, 1.66, $R$, side: 0.9)
    line((4.15, 1.3), (4.15, 0.9), stroke: 0.8pt + slate)
    r-vert(4.15, 0.54, $R$, side: 0.9)
    line((4.15, 0.18), (4.15, -0.05), stroke: 0.8pt + slate)
    line((1.0, -0.05), (4.15, -0.05), stroke: 0.8pt + slate)
    circle((2.65, -0.05), radius: 0.05, fill: slate, stroke: none)

    // Linkse opamp (punt naar beneden: + links geaard, - aan R/R+Delta R)
    line((0.35, 1.45), (0.65, 1.45), (0.65, 1.15), stroke: 0.8pt + slate)
    gnd(0.35, 1.45)
    line((2.65, 1.12), (1.35, 1.12), (1.35, 1.15), stroke: 0.8pt + slate)
    line((0.35, 1.15), (1.65, 1.15), (1.0, 0.25), close: true, fill: schoolBlue.lighten(93%), stroke: 0.9pt + schoolBlue)
    content((0.68, 0.96), text(size: 7.5pt)[$+$])
    content((1.32, 0.96), text(size: 7.5pt)[$-$])
    line((1.0, 0.25), (1.0, -0.05), stroke: 0.8pt + slate)
    content((1.48, 0.15), text(size: 7pt, fill: slate)[$V_("out",L)$])

    // Rechtse opamp (niet-inverterende versterker 1 + R2/R1)
    line((4.15, 1.12), (5.05, 1.12), stroke: 0.8pt + slate)
    line((5.05, 0.35), (5.05, 1.45), (6.15, 0.9), close: true, fill: schoolBlue.lighten(93%), stroke: 0.9pt + schoolBlue)
    content((5.25, 1.12), text(size: 7.5pt)[$+$])
    content((5.25, 0.68), text(size: 7.5pt)[$-$])
    line((6.15, 0.9), (6.95, 0.9), stroke: 0.8pt + slate)
    circle((6.95, 0.9), radius: 0.055, fill: white, stroke: 0.8pt + slate)
    content((7.35, 1.1), text(size: 8pt)[$V_"OUT"$])

    // R2 en R1 terugkoppeling
    line((6.45, 0.9), (6.45, 0.68), stroke: 0.8pt + slate)
    circle((6.45, 0.9), radius: 0.05, fill: slate, stroke: none)
    r-vert(6.45, 0.32, $R_2$, side: 0.9)
    line((6.45, -0.04), (6.45, -0.25), stroke: 0.8pt + slate)
    line((5.05, 0.68), (4.75, 0.68), (4.75, -0.14), (6.45, -0.14), stroke: 0.8pt + slate)
    circle((6.45, -0.14), radius: 0.05, fill: slate, stroke: none)
    r-vert(6.45, -0.52, $R_1$, side: 0.9)
    line((6.45, -0.88), (6.45, -1.0), stroke: 0.8pt + slate)
    gnd(6.45, -1.0)
    content((7.85, 2.05), text(size: 8.5pt)[$V_"OUT" = -V_B / 2 (Delta R) / R (1 + R_2 / R_1)$])
  }),
  caption: [Versterken en lineariseren in een geïntegreerd systeem (slide 15)],
  label: <fig:L16-lineariserend>,
)

== Bekabeling <sec:sc-bekabeling>

De kabels naar een sensor op afstand hebben een weerstand $R_"lead"$ die bovendien met de temperatuur meeverandert. Hoeveel fout dat geeft bij een brug (bv. $350 thin Omega$-rekstrook aan lange koperdraden van $R_"lead" = 10.5 thin Omega$ bij $+10 degree "C"$ stijging) hangt af van het aantal draden.

#table(
  columns: (auto, 1.3fr, auto, auto),
  align: (left, left, center, center),
  table.header([*Methode*], [*Werking*], [*Offsetfout*], [*Gain error*]),
  [*2 draden*], [beide $R_"lead"$ staan in serie in één brugtak. $R_"comp"$ compenseert maar bij één temperatuur], [$+23 %$], [$-0.26 %$],
  [*3 draden*], [de derde meetdraad voert geen stroom ($I = 0$). De twee stroomdraden komen in aangrenzende takken en heffen offset op], [$0 %$], [$-0.08 %$],
  [*4 draden (Kelvin)*], [gescheiden FORCE-draden voor stroom en stroomloze SENSE-draden voor spanning], [$0 %$], [$0 %$],
)

=== Twee en drie draden <sec:sc-2draad>

- *Twee draden (@fig:L16-twee-draad):* beide kabelweerstanden $R_"lead"$ staan in serie met de sensor in dezelfde brugarm. Een vaste compensatieweerstand $R_"comp"$ in de naastliggende arm heft die kabelweerstand wel op bij één begintemperatuur, maar zodra de kabeltemperatuur verandert, schuift alleen de sensorarm op. Dat veroorzaakt zowel een grote *offsetfout* ($+23 %$) als een kleine *gain error* ($-0.26 %$) door de gewijzigde totale weerstand.
- *Drie draden (@fig:L16-drie-draad):* een derde meetdraad verbindt de bruguitgang rechtstreeks met de bovenkant van de sensor. Omdat de versterkeringang hoogohmig is, loopt er geen stroom door die derde draad ($I = 0$) en valt er geen spanning over. De twee stroomvoerende kabels komen zo in twee *aangrenzende* brugarmen (boven- en onderarm aan de sensorzijde). Doordat beide kabels dezelfde temperatuurstijging ondergaan, heft hun weerstandsdrift elkaar in de spanningsdeler op en valt de *offsetfout volledig weg* ($0 %$). Enkel een kleine *gain error* ($-0.08 %$) blijft over doordat $R_"lead"$ in de noemer meespeelt.

#grid(
  columns: (1fr, 1fr),
  gutter: 0.8em,
  align: horizon,
  figure(
    image("assets/L16-twee-draad.png", width: 100%),
    caption: [Twee draden: grote offset- en gain-fout bij temperatuurverandering (slide 17)],
    label: <fig:L16-twee-draad>,
  ),
  figure(
    image("assets/L16-drie-draad.png", width: 100%),
    caption: [Drie draden: offset valt weg, kleine gain-fout blijft (slide 18)],
    label: <fig:L16-drie-draad>,
  ),
)

=== Vier draden (Kelvin) <sec:sc-4draad>

Het basisprincipe van de vierdraadsmeting voor één weerstand ($R = U \/ I$) staat in @sec:kabelweerstand. Bij een brug (@fig:L16-vier-draad) sturen de *FORCE*-draden de voedingsstroom en meten de *SENSE*-draden de spanning direct op de brug. Opamps regelen de FORCE-spanning bij tot de brug exact $V_B$ krijgt, ondanks het spanningsverlies over $R_"lead"$. Samen met de twee stroomloze uitgangsdraden voor $V_o$ geeft dat een 6-lead brug zonder kabelweerstandsfout.

#figure(
  fig-canvas({
    import cetz.draw: *
    // Horizontale zigzag-weerstand helper
    let r-horiz(xc, y, lbl: none, dy: 0.28) = {
      let span = 0.68
      let n = 6
      let x0 = xc - span / 2
      let pts = ((x0, y),)
      for i in range(n) {
        let sgn = if calc.rem(i, 2) == 0 { 1 } else { -1 }
        pts.push((x0 + (i + 0.5) * span / n, y + 0.1 * sgn))
      }
      pts.push((x0 + span, y))
      for i in range(pts.len() - 1) {
        line(pts.at(i), pts.at(i + 1), stroke: 0.85pt + slate)
      }
      if lbl != none {
        content((xc, y + dy), text(size: 7.5pt)[#lbl])
      }
    }

    // 6-lead brug links
    let cx = 1.2
    let cy = 2.1
    let r = 0.95
    line((cx - r, cy), (cx, cy + r), (cx + r, cy), (cx, cy - r), close: true, stroke: 0.9pt + slate)
    circle((cx, cy + r), radius: 0.05, fill: slate, stroke: none)
    circle((cx, cy - r), radius: 0.05, fill: slate, stroke: none)
    circle((cx - r, cy), radius: 0.05, fill: slate, stroke: none)
    circle((cx + r, cy), radius: 0.05, fill: slate, stroke: none)
    content((0.55, 3.25), text(size: 7.5pt, weight: "bold")[6-lead \ brug])

    // 6 kabelweerstanden binnen stippel-ellips
    line((cx, cy + r), (cx, 3.7), (3.7, 3.7), stroke: 0.8pt + slate)
    line((cx, cy + r), (3.7, 3.05), stroke: 0.8pt + slate)
    line((cx - r, cy), (1.3, 2.1), (1.7, 2.28), (3.7, 2.28), stroke: 0.8pt + slate)
    line((cx + r, cy), (2.4, 1.92), (3.7, 1.92), stroke: 0.8pt + slate)
    line((cx, cy - r), (3.7, 1.15), stroke: 0.8pt + slate)
    line((cx, cy - r), (cx, 0.5), (3.7, 0.5), stroke: 0.8pt + slate)

    for (yc, lbl, dy) in ((3.7, $R_"lead"$, -0.28), (3.05, none, 0), (2.28, none, 0), (1.92, none, 0), (1.15, none, 0), (0.5, $R_"lead"$, 0.28)) {
      rect((3.66, yc - 0.14), (4.42, yc + 0.14), fill: white, stroke: none)
      r-horiz(4.04, yc, lbl: lbl, dy: dy)
    }

    // Draden door naar rechts en opamps
    line((4.42, 3.7), (6.5, 3.7), stroke: 0.8pt + slate)
    line((4.42, 3.05), (5.5, 3.05), (5.5, 2.75), (8.4, 2.75), (8.4, 3.35), (7.95, 3.35), stroke: 0.8pt + slate)
    line((4.42, 2.28), (8.1, 2.28), stroke: 0.8pt + slate)
    line((4.42, 1.92), (8.1, 1.92), stroke: 0.8pt + slate)
    fig-pijl-lijn((7.8, 2.28), (8.3, 2.28), dubbel: false)
    fig-pijl-lijn((7.8, 1.92), (8.3, 1.92), dubbel: false)
    content((8.75, 2.1), text(size: 8.5pt, weight: "bold")[$V_o$])

    line((4.42, 1.15), (5.5, 1.15), (5.5, 1.45), (8.4, 1.45), (8.4, 0.85), (7.95, 0.85), stroke: 0.8pt + slate)
    line((4.42, 0.5), (6.5, 0.5), stroke: 0.8pt + slate)

    // Bovenste opamp (+V_B)
    line((7.95, 3.05), (7.95, 4.35), (6.5, 3.7), close: true, fill: schoolBlue.lighten(93%), stroke: 0.9pt + schoolBlue)
    content((7.7, 3.95), text(size: 7.5pt)[$+$])
    content((7.7, 3.35), text(size: 7.5pt)[$-$])
    line((7.95, 3.95), (8.4, 3.95), stroke: 0.8pt + slate)
    content((8.8, 3.95), text(size: 8pt, weight: "bold")[$+V_B$])

    // Onderste opamp (GND)
    line((7.95, -0.15), (7.95, 1.15), (6.5, 0.5), close: true, fill: schoolBlue.lighten(93%), stroke: 0.9pt + schoolBlue)
    content((7.7, 0.85), text(size: 7.5pt)[$-$])
    content((7.7, 0.25), text(size: 7.5pt)[$+$])
    line((7.95, 0.25), (8.4, 0.25), (8.4, 0.0), stroke: 0.8pt + slate)
    line((8.2, 0.0), (8.6, 0.0), (8.4, -0.25), close: true, fill: white, stroke: 0.8pt + slate)

    // Labels force/sense + stippelkader rond R_lead
    rect((3.45, 0.1), (4.65, 4.15), radius: 0.55, stroke: (paint: schoolOrange, thickness: 0.8pt, dash: "dashed"))
    content((2.35, 3.9), text(size: 7pt, fill: slate)[+FORCE])
    content((2.35, 3.22), text(size: 7pt, fill: slate)[+SENSE])
    content((2.35, 0.98), text(size: 7pt, fill: slate)[−SENSE])
    content((2.35, 0.3), text(size: 7pt, fill: slate)[−FORCE])
  }),
  caption: [Vier draden (Kelvin): $R_"lead"$ gecompenseerd door opamps (slide 19)],
  label: <fig:L16-vier-draad>,
)

== Filtering en ruis <sec:sc-filtering>

Een filter laat de frequenties van het signaal door en verzwakt de rest. Zo onderdruk je ruis en interferentie en voorkom je aliasing.

=== Ruis en interferentie <sec:sc-ruis>

*Ruis* is een willekeurige verstoring die over een breed frequentiegebied verdeeld is. Het soort ruis volgt uit de vermogensspectraaldichtheid (power spectral density, PSD) $S(f)$, die zegt hoeveel vermogen er rond elke frequentie $f$ zit. Witte ruis is op elke frequentie even sterk, met $S(f) = k$ en $k$ een constante. Roze ruis of $1 \/ f$-ruis neemt af volgens $S(f) = 1 \/ f$, en bruine ruis nog sneller volgens $S(f) = 1 \/ f^2$.

*Interferentie* is een stoorsignaal van een bepaalde bron, dat als piek in het spectrum verschijnt. Het net geeft bijvoorbeeld pieken bij $50$ en $100 "Hz"$ en Optitrack-camera's bij $120 "Hz"$. Beweging van een proefpersoon zit onder $6 "Hz"$, verkeer en trillingen zitten tussen $0$ en $20 "Hz"$. Soms blijft de bron onbekend, zoals bij een piek op $21 "Hz"$.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L16-ruis.png", width: 100%),
    caption: [Witte, roze en bruine ruis (slide 24)],
    label: <fig:L16-ruis>,
  ),
  figure(
    image("assets/L16-interferentie.png", width: 100%),
    caption: [Interferentie in een spectrum (slide 25)],
    label: <fig:L16-interferentie>,
  ),
)

=== Anti-aliasing <sec:sc-antialiasing>

Een anti-aliasingfilter is een laagdoorlaatfilter dat het analoge signaal begrenst tot de halve sampling frequency $f_s \/ 2$. Bij het samplen herhaalt het spectrum zich rond elk veelvoud van $f_s$. Door de begrenzing overlappen die kopieën niet (@sec:nyquist en @sec:aliasing). Het filter staat vóór de sampler en quantizer, omdat aliasing bij het samplen zelf ontstaat.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    let vul = schoolBlue.lighten(88%)
    let lijn = 0.9pt + schoolBlue
    let as_(x, y, w) = {
      fig-pijl-lijn((x - w, y), (x + w, y), dubbel: false)
      fig-pijl-lijn((x, y), (x, y + 1.15), dubbel: false)
      content((x + w + 0.15, y), $f$)
    }
    let trap(x, y) = line((x - 0.6, y), (x - 0.3, y + 0.65), (x + 0.3, y + 0.65), (x + 0.6, y), fill: vul, stroke: lijn)
    let nyq(x, y) = {
      content((x - 0.45, y - 0.27), text(size: 7pt)[$-f_s \/ 2$])
      content((x + 0.45, y - 0.27), text(size: 7pt)[$f_s \/ 2$])
    }
    // ingangsspectrum
    trap(1.1, 2.3); as_(1.1, 2.3, 1.0)
    content((1.1, 3.75), text(size: 7.5pt)[Input spectrum])
    // gefilterd spectrum
    line((6.0, 2.3), (6.0, 2.77), (6.12, 2.95), (6.68, 2.95), (6.8, 2.77), (6.8, 2.3), fill: vul, stroke: lijn)
    as_(6.4, 2.3, 1.0); nyq(6.4, 2.3)
    content((6.4, 3.75), text(size: 7.5pt)[Filtered spectrum])
    // herhaald spectrum
    for dx in (-1.2, 0, 1.2) { trap(12.1 + dx, 2.3) }
    as_(12.1, 2.3, 2.0); nyq(12.1, 2.3)
    content((12.1, 3.75), text(size: 7.5pt)[Replicated spectrum])
    // blokschema
    content((0.5, 0.9), text(size: 8pt)[Analog \ signal])
    fig-pijl-lijn((1.3, 0.9), (2.9, 0.9), dubbel: false)
    fig-blok((2.9, 0.3), (5.1, 1.5), text(size: 8pt)[Ideal \ low-pass filter], "lp", vul: vul)
    fig-pijl-lijn((5.1, 0.9), (8.5, 0.9), dubbel: false)
    content((6.8, 1.25), text(size: 7.5pt)[Band-limited signal])
    fig-blok((8.5, 0.3), (10.7, 1.5), text(size: 8pt)[Sampler and \ quantizer], "sq", vul: vul)
    fig-pijl-lijn((10.7, 0.9), (12.4, 0.9), dubbel: false)
    content((13.2, 0.9), text(size: 8pt)[Digital \ signal])
    // filterkarakteristiek
    rect((3.55, -1.35), (4.45, -0.65), fill: vul, stroke: lijn)
    as_(4.0, -1.35, 1.0); nyq(4.0, -1.35)
  }),
  caption: [Laagdoorlaatfilter vóór de sampler en quantizer (slide 26)],
  label: <fig:L16-anti-aliasing>,
)

=== Een filter kiezen <sec:sc-filterkeuze>

Een filter kiezen begint bij het signaal, omdat je moet weten waar de nuttige en de storende frequenties zitten.

+ Bepaal de PSD van het signaal.
+ Leg vast wat je wilt wegfilteren.
+ Kies het type filter (laagdoorlaat, hoogdoorlaat, banddoorlaat of notch).
+ Kies de relevante frequenties, zoals de afsnijfrequentie en de doorlaatband.

Een laagdoorlaat houdt de lage frequenties over en een hoogdoorlaat de hoge. Een banddoorlaat laat alleen een band door, terwijl een notch juist een smalle band wegneemt.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    let paneel(x, y, titel, kleur, ..punten) = {
      fig-pijl-lijn((x, y), (x + 4.3, y), dubbel: false)
      fig-pijl-lijn((x, y), (x, y + 2.1), dubbel: false)
      content((x + 2.1, y + 2.15), text(weight: "bold", fill: kleur)[#titel])
      line(..punten.pos().map(q => (x + q.at(0), y + q.at(1))), stroke: 1.4pt + kleur)
      content((x + 4.3, y - 0.25), text(size: 7pt)[$f$])
      content((x - 0.35, y + 1.9), text(size: 7pt)[$|H|$])
    }
    paneel(0, 3.0, "Low pass", schoolBlue, (0, 1.5), (2.2, 1.5), (3.9, 0))
    paneel(5.6, 3.0, "High pass", schoolOrange, (0, 0), (1.7, 1.5), (3.9, 1.5))
    paneel(0, 0, "Band pass", schoolGreen.darken(15%), (0, 0), (1.1, 1.5), (2.8, 1.5), (3.9, 0))
    paneel(5.6, 0, "Notch", deepblue, (0, 1.5), (0.6, 1.5), (1.7, 0), (2.4, 0), (3.5, 1.5), (3.9, 1.5))
  }),
  caption: [Laagdoorlaat, hoogdoorlaat, banddoorlaat en notch (slide 31)],
  label: <fig:L16-filtertypes>,
)

=== Bodediagram <sec:sc-bode>

Elk filter is een systeem met een *transferfunctie* $H(s)$, de verhouding van uitgang tot ingang in het Laplace-domein. Vul je $s = j omega$ in (met $omega = 2 pi f$), dan krijg je per frequentie een complex getal. De grootte $|H(j omega)|$ zegt hoeveel een sinus van die frequentie versterkt of verzwakt wordt (amplitude response). De hoek $angle H(j omega)$ zegt hoeveel die sinus in fase verschuift (phase response).

Het bodediagram zet beide uit tegen een logaritmische frequentie-as, de versterking in dB:
$ |H|_"dB" = 20 log_10 |H(j omega)| $
Zo lees je af hoe het systeem op een ingang reageert. Een piek in de amplitude is een *resonantie*, want rond die frequentie wordt de ingang extra versterkt. Zo'n piek kan vanaf een tweede-orde systeem voorkomen, niet bij een eerste-orde filter.

Voor DAQ volstaat het dat je het diagram kan lezen. Hoe je het uit $H(s)$ opstelt en tekent, wordt herhaald en uitgediept in Systeem- en regeltechniek (Bode- en Nyquistplots).

In de passband region gaat het signaal bijna onverzwakt door. De *afsnijfrequentie* (passband frequency) is de grens daarvan, waar de versterking $3 "dB"$ gedaald is en de uitgang nog $0.707 V_"in"$ bedraagt.

Daarboven ligt de transition region, waar een eerste-orde laagdoorlaatfilter daalt met $-20 "dB/decade"$. Vanaf de stopband frequency is de stopband attenuation bereikt en spreek je van de stopband region. De fase begint al te draaien bij $0.1$ keer de afsnijfrequentie $f_c$. Ze daalt met $-45 degree$ per decade van $0 degree$ over $-45 degree$ op de afsnijfrequentie tot $-90 degree$ bij $10$ keer die frequentie.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    fig-canvas(length: 0.92cm, {
      import cetz.draw: *
      // Passband regio
      rect((0.8, 1.92), (3.1, 3.45), fill: schoolGreen.lighten(88%), stroke: (paint: schoolGreen, thickness: 0.6pt, dash: "dashed"))
      content((1.95, 2.98), text(size: 7.5pt, fill: schoolGreen.darken(20%), style: "italic")[Passband \ region])

      // Assen
      fig-pijl-lijn((0.8, 0.35), (6.1, 0.35), dubbel: false)
      fig-pijl-lijn((0.8, 0.35), (0.8, 3.55), dubbel: false)
      content((5.5, 0.1), text(size: 7.5pt)[Frequentie [Hz]])
      content((0.25, 3.25), text(size: 7.5pt)[$|H(s)|$ \ [dB]])

      // Bode-curve (-3 dB knikpunt op x=3.1, y=1.92)
      line((0.8, 2.28), (2.8, 2.28), (3.1, 1.92), (5.05, 0.35), stroke: 1.1pt + schoolBlue)
      line((0.8, 1.92), (3.1, 1.92), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
      line((3.1, 1.92), (3.1, 0.35), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
      circle((3.1, 1.92), radius: 0.06, fill: schoolOrange, stroke: none)

      content((0.35, 1.92), text(size: 7pt)[$-3 "dB"$])
      content((3.1, 0.1), text(size: 7.5pt)[$f_c$])

      // Callout
      fig-pijl-lijn((3.65, 2.38), (3.18, 1.98), dubbel: false)
      fig-blok((3.65, 2.08), (6.5, 3.08), text(size: 7.5pt)[Afsnijfrequentie \ $-3 "dB" = 0.707 V_"in"$], "fc", kleur: schoolBlue, vul: schoolBlue.lighten(93%))
    }),
    caption: [Afsnijfrequentie bij $-3 "dB"$ $= 0.707 V_"in"$ (slide 28)],
    label: <fig:L16-bode>,
  ),
  figure(
    fig-canvas(length: 0.92cm, {
      import cetz.draw: *
      let stip = (paint: slate, thickness: 0.6pt, dash: "dashed")
      rect((1.2, 2.5), (3.3, 3.55), fill: schoolGreen.lighten(85%), stroke: none)
      rect((4.9, 0.35), (7.0, 1.22), fill: schoolOrange.lighten(80%), stroke: none)
      content((2.25, 3.1), text(size: 7pt)[Passband \ region])
      content((6.3, 0.75), text(size: 7pt)[Stopband \ region])
      fig-pijl-lijn((1.2, 0.35), (7.3, 0.35), dubbel: false)
      fig-pijl-lijn((1.2, 0.35), (1.2, 3.75), dubbel: false)
      content((1.2, 4.0), text(size: 7pt)[$|H(s)|$ [dB]])
      content((7.35, 0.1), text(size: 7pt)[$f$ [Hz]])
      line((1.2, 2.8), (3.0, 2.8), (5.9, 0.35), stroke: 1.2pt + schoolBlue)
      line((1.2, 2.5), (3.355, 2.5), stroke: stip)
      line((1.2, 1.22), (4.9, 1.22), stroke: stip)
      line((3.355, 2.5), (3.355, 0.35), stroke: stip)
      line((4.87, 1.22), (4.87, 0.35), stroke: stip)
      content((0.55, 2.5), text(size: 6.5pt)[Passband \ attenuation])
      content((0.55, 1.22), text(size: 6.5pt)[Stopband \ attenuation])
      content((3.3, -0.1), text(size: 6.5pt)[Passband \ frequency])
      content((4.95, -0.1), text(size: 6.5pt)[Stopband \ frequency])
      content((5.15, 2.15), text(size: 7pt)[Transition region \ $-20 "dB/decade"$])
    }),
    caption: [Passband, transition en stopband region (slide 29)],
    label: <fig:L16-bode-amp>,
  ),
)

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    let stip = (paint: slate, thickness: 0.6pt, dash: "dashed")
    fig-pijl-lijn((1.0, 0), (8.6, 0), dubbel: false)
    fig-pijl-lijn((1.0, 0), (1.0, 3.3), dubbel: false)
    content((1.0, 3.55), $angle H(s)$)
    content((9.4, 0), text(size: 7.5pt)[$f$ [Hz], log])
    line((1.0, 2.8), (2.8, 2.8), (6.4, 0.6), (8.2, 0.6), stroke: 1.3pt + schoolBlue)
    for (y, l) in ((2.8, $0 degree$), (1.7, $-45 degree$), (0.6, $-90 degree$)) {
      line((0.9, y), (1.1, y), stroke: 0.7pt + slate)
      content((0.5, y), text(size: 7.5pt, l))
    }
    for (x, y, l) in ((2.8, 2.8, $0.1 f_c$), (4.6, 1.7, $f_c$), (6.4, 0.6, $10 f_c$)) {
      line((x, y), (x, 0), stroke: stip)
      circle((x, y), radius: 0.06, fill: schoolOrange, stroke: none)
      content((x, -0.3), text(size: 7.5pt, l))
    }
    content((5.7, 2.1), text(size: 7.5pt)[$-45 degree$/decade])
  }),
  caption: [Faserespons: $-45 degree$/decade (slide 30)],
  label: <fig:L16-bode-fase>,
)

== Galvanische isolatie <sec:sc-isolatie>

*Galvanische isolatie* scheidt twee schakelingen elektrisch, zonder geleidende verbinding. Je stuurt het signaal over met licht, met een transformator of capacitief. Zo steekt de informatie over, maar niet de spanning zelf. Een overspanning of een vereffeningsstroom tussen twee massa's (aardlus) kan dus niet door, wat mens en machine beschermt. Een transformator kan op die manier ook vermogen overdragen. Isolatie wordt verder besproken in Ontwerp van een industriële sturing (OIS).

#figure(
  image("assets/L16-isolatie.png", width: 9cm),
  caption: [Galvanische isolatie in een USB-hub (slide 33)],
  label: <fig:L16-isolatie>,
)

#block(breakable: false, grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    *Capacitief*
    - moduleert het signaal, stuurt het over een condensator en demoduleert het
    - snel, compact, lage vertraging, geschikt voor kleine signalen
    - toepassingen: DC-DC/SMPS, RS-485, I2C, SPI, CAN, isolatie sturing--actuator
  ],
  figure(
    image("assets/L16-isolatie-cap.png", width: 100%),
    caption: [Capacitief (slide 34)],
    label: <fig:L16-isolatie-cap>,
  ),
))

#block(breakable: false, grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    *Optisch*
    - stuurt het signaal met licht van een infrarood-LED naar een fotodiode of -transistor
    - snel, groot spanningsbereik, goede CMRR laag/midden
    - *beperkte analoge bandbreedte*
    - toepassingen: voeding-feedback, trage digitale bussen (RS-232/485, CAN, I2C), motoraandrijvingen, veiligheid
  ],
  figure(
    image("assets/L16-isolatie-opt.png", width: 85%),
    caption: [Optisch (slide 35)],
    label: <fig:L16-isolatie-opt>,
  ),
))

#block(breakable: false, grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    *Inductief*
    - koppelt twee spoelen magnetisch, zoals een transformator
    - hoge spanning ($> 1 "kV"$), blokkeert EMI, beschermt tegen pieken
    - efficiënte energieoverdracht
    - toepassingen: voedingen, industriële netwerken (RS-485, ethernet), telecom
  ],
  figure(
    image("assets/L16-isolatie-ind.png", width: 100%),
    caption: [Inductief (slide 36)],
    label: <fig:L16-isolatie-ind>,
  ),
))

#examenvraag("25-26 vraag 11", [Welk type galvanische isolatie gebruik je voor een hoogfrequent, laagvermogen analoog signaal met minimale vertraging?],
  opties: (
    [geen van de andere],
    [capacitief],
    [optisch],
    [inductief],
  ),
  juist: "B",
)[Capacitieve isolatie is snel, compact en heeft een lage vertraging voor kleine signalen. Optische isolatie heeft een beperkte analoge bandbreedte, en inductieve isolatie dient vooral voor hoge spanning en vermogensoverdracht.]

== Transmitters <sec:sc-transmitters>

Een *transmitter* zet het sensorsignaal om in een industrieel standaardsignaal en stuurt het als *process variable* naar de controller. De controller vergelijkt die met het *set point* en stuurt de actuator bij.

=== 4--20 mA stroomlus en smart transmitter (HART) <sec:sc-4-20>

De transmitter stuurt zijn meting als stroom tussen $4$ en $20 "mA"$. Omdat de stroom in een gesloten lus overal gelijk is, verstoort de kabelweerstand het signaal niet. Het nulpunt op $4 "mA"$ (*live zero*) maakt een kabelbreuk ($0 "mA"$) meteen zichtbaar en voedt bij een *tweedraadstransmitter* de elektronica over dezelfde twee draden (een vierdraadstransmitter heeft aparte voedingsdraden). Een *smart transmitter* stuurt via het *HART*-protocol ook digitale gegevens (tag, kalibratie, diagnose) over diezelfde lus mee.

#grid(
  columns: (1fr, 1fr),
  gutter: 0.9em,
  align: horizon,
  figure(
    image("assets/L16-transmitter.png", width: 98%),
    caption: [Regelkring met transmitter (slide 38)],
    label: <fig:L16-transmitter>,
  ),
  figure(
    image("assets/L16-transmitter-draden.png", width: 98%),
    caption: [Vier- en tweedraadstransmitter (slide 41)],
    label: <fig:L16-transmitter-draden>,
  ),
)

#figure(
  image("assets/L16-smart.png", width: 8.5cm),
  caption: [Smart transmitter met HART (slide 42)],
  label: <fig:L16-smart>,
)

=== Voorbeeld: Pt100-transmitter <sec:sc-voorbeeld>

Een tweedraads Pt100-transmitter voedt de sensor (2-, 3- of 4-draads, $-200$ tot $850 degree "C"$) met een constante stroombron $I_c$, digitaliseert en lineariseert het signaal en stuurt een $4$--$20 "mA"$-stroom uit. Bij een sensorbreuk valt de stroom buiten het meetbereik zodat de PLC het alarm ziet.

#figure(
  fig-canvas(length: 0.85cm, {
    import cetz.draw: *
    fig-blok((0.0, 0.2), (1.7, 1.3), text(size: 7.5pt)[Pt100 \ (+ $I_c$)], "pt", kleur: schoolOrange, vul: schoolOrange.lighten(90%))
    fig-blok((2.15, 0.2), (3.45, 1.3), text(size: 7.5pt)[EMC], "e1", vul: white)
    fig-blok((3.9, 0.2), (5.55, 1.3), text(size: 7.5pt)[MUX + \ ADC], "adc", vul: schoolBlue.lighten(93%))
    fig-blok((6.0, 0.2), (8.2, 1.3), text(size: 7.5pt)[$mu$C \ (linearisatie)], "uc", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    fig-blok((8.65, 0.2), (10.55, 1.3), text(size: 7.5pt)[DAC + \ $U \/ I$], "dac", vul: schoolBlue.lighten(93%))
    fig-blok((11.0, 0.2), (12.3, 1.3), text(size: 7.5pt)[EMC], "e2", vul: white)
    for (x0, x1) in ((1.7, 2.15), (3.45, 3.9), (5.55, 6.0), (8.2, 8.65), (10.55, 11.0)) {
      fig-pijl-lijn((x0, 0.75), (x1, 0.75), dubbel: false)
    }
    fig-pijl-lijn((12.3, 0.75), (13.1, 0.75), dubbel: false)
    content((13.3, 1.15), text(size: 7.5pt, weight: "bold")[4--20 mA])
  }),
  caption: [Blokschema van een Pt100-transmitter (slide 45)],
  label: <fig:L16-voorbeeld>,
)

Meer examenvragen over signal conditioning staan in @ch:examenvragen.
