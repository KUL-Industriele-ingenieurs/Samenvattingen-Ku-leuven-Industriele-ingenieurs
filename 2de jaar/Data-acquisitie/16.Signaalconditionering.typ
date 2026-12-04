#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/16.signal_conditioning.pdf | examenvragen 25-26 | oefenvragen E1-E4

= Signaalconditionering <ch:signaalconditionering>

== Types signaalconditionering <sec:sc-types>

Signaalconditionering maakt van het ruwe, ruizige sensorsignaal een signaal dat goed gedigitaliseerd kan worden. Ze zit in de meetketen tussen de sensor en de ADC. De software verwerkt daarna de digitale waarden.

- De Wheatstonebrug maakt van een weerstandsverandering een spanning (@sec:sc-excitatie).
- Versterking maakt een klein signaal groot genoeg (@sec:sc-versterking).
- Een aangepaste bekabeling beperkt de fout door kabelweerstand (@sec:sc-bekabeling).
- AC-excitatie van de brug haalt offsetfouten weg (@sec:sc-ac).
- Filtering onderdrukt ongewenste frequenties (@sec:sc-filtering).
- Galvanische isolatie scheidt circuits elektrisch (@sec:sc-isolatie).
- De transmitter is de industriële component die het signaal doorstuurt (@sec:sc-transmitters).

== Excitatie: bron en brug <sec:sc-excitatie>

Een Wheatstonebrug zet een kleine weerstandsverandering om in een spanning $V_o$ (@sec:wheatstonebrug). Als alleen $R_2$ een beetje verandert, verandert $V_o$ bij benadering evenredig mee. Een stijgende $R_2$ doet $V_o$ dalen. De uitgang $V_o$ is het verschil tussen de middelpunten van de twee spanningsdelers die door de brugspanning $V_B$ gevoed worden:

$ V_o = V_B (R_1 / (R_1 + R_4) - R_2 / (R_2 + R_3)) = (R_1 \/ R_4 - R_2 \/ R_3) / ((1 + R_1 \/ R_4)(1 + R_2 \/ R_3)) V_B $

met:
- $V_o$ --- uitgangsspanning van de brug [V]
- $V_B$ --- brugspanning [V]
- $R_1$ tot $R_4$ --- de vier brugweerstanden [$Omega$]

De brug is in evenwicht ($V_o = 0$) als $R_1 \/ R_4 = R_2 \/ R_3$, omdat de teller dan nul is. De weerstanden op @fig:L16-brug zijn anders genummerd dan in @sec:brugformule. Het principe is hetzelfde.

#figure(
  fig-canvas({
    import cetz.draw: *
    let r-diag(p0, p1, lbl, dx_lbl) = {
      let mx = (p0.at(0) + p1.at(0)) / 2
      let my = (p0.at(1) + p1.at(1)) / 2
      let dx = p1.at(0) - p0.at(0)
      let dy = p1.at(1) - p0.at(1)
      let L = calc.sqrt(dx * dx + dy * dy)
      let ux = dx / L
      let uy = dy / L
      let vx = -uy
      let vy = ux
      let n = 6
      let span = 0.78
      let start = (-span / 2)
      let pts = ((mx + start * ux, my + start * uy),)
      for i in range(n) {
        let sgn = if calc.rem(i, 2) == 0 { 1 } else { -1 }
        let t = start + (i + 0.5) * span / n
        pts.push((mx + t * ux + 0.12 * sgn * vx, my + t * uy + 0.12 * sgn * vy))
      }
      pts.push((mx + (span / 2) * ux, my + (span / 2) * uy))
      line(p0, pts.at(0), stroke: 0.8pt + slate)
      for i in range(pts.len() - 1) {
        line(pts.at(i), pts.at(i + 1), stroke: 0.9pt + slate)
      }
      line(pts.last(), p1, stroke: 0.8pt + slate)
      content((mx + dx_lbl.at(0), my + dx_lbl.at(1)), text(size: 8.5pt)[#lbl])
    }

    let top = (2.1, 3.8)
    let bot = (2.1, 0.4)
    let left = (0.4, 2.1)
    let right = (3.8, 2.1)
    r-diag(left, top, $R_4$, (-0.55, 0.35))
    r-diag(top, right, $R_3$, (0.55, 0.35))
    r-diag(left, bot, $R_1$, (-0.55, -0.35))
    r-diag(bot, right, $R_2$, (0.55, -0.35))

    line(top, (2.1, 4.25), stroke: 0.8pt + slate)
    content((2.1, 4.48), text(size: 8.5pt, weight: "bold")[$V_B$])
    line(bot, (2.1, 0.1), stroke: 0.8pt + slate)
    line((1.82, 0.1), (2.38, 0.1), (2.1, -0.25), close: true, fill: white, stroke: 0.8pt + slate)

    line(left, (1.55, 2.1), stroke: 0.8pt + slate)
    line((2.65, 2.1), right, stroke: 0.8pt + slate)
    circle((1.55, 2.1), radius: 0.055, fill: white, stroke: 0.8pt + slate)
    circle((2.65, 2.1), radius: 0.055, fill: white, stroke: 0.8pt + slate)
    content((1.4, 2.4), text(size: 8pt, weight: "bold")[$+$])
    content((2.8, 2.4), text(size: 8pt, weight: "bold")[$-$])
    content((2.1, 2.1), text(size: 8.5pt, weight: "bold")[$V_o$])
    for pt in (top, bot, left, right) {
      circle(pt, radius: 0.05, fill: slate, stroke: none)
    }
  }),
  caption: [Wheatstonebrug met uitgang $V_o$ (slide 6)],
  label: <fig:L16-brug>,
)

=== Spanningsbron of stroombron <sec:sc-bron>

Een stroombron $I$ kan ook één enkele sensorweerstand voeden. De spanning $V_"OUT"$ over de sensor volgt dan uit de wet van Ohm:

$ V_"OUT" = I (R + Delta R) $

met:
- $I$ --- voedingsstroom [A]
- $R$ --- weerstand van de sensor in rust [$Omega$]
- $Delta R$ --- weerstandsverandering door de meetgrootheid [$Omega$]

De stroom $I$ warmt de sensor op, wat de meting verstoort. Daarom kan je de stroom in pulsen sturen. De sensor krijgt dan alleen stroom tijdens de pulsbreedte $T_w$ van elke periode $T$, waardoor de gemiddelde stroom $I_"gem"$ laag blijft:

$ I_"gem" = I T_w / T $

met:
- $I$ --- stroom tijdens de puls [A]
- $T_w$ --- pulsbreedte [s]
- $T$ --- periode [s]

Ook een brug kan je voeden met een spanningsbron $V_B$ of een stroombron $I_B$. In opstelling A verandert één element. In B veranderen twee diagonaal tegenover elkaar liggende elementen met $+Delta R$. In C veranderen twee elementen in dezelfde tak tegengesteld, en in D veranderen alle vier de elementen (@sec:brugtypes).

#table(
  columns: 5,
  align: (left, center, center, center, center),
  table.header[Spanningsbron][A: 1 element][B: 2 elementen (1)][C: 2 elementen (2)][D: alle elementen],
  [$V_o$], [$V_B / 4 dot (Delta R) / (R + Delta R \/ 2)$], [$V_B / 2 dot (Delta R) / (R + Delta R \/ 2)$], [$V_B / 2 dot (Delta R) / R$], [$V_B dot (Delta R) / R$],
  [Lineariteitsfout], [$0.5 %\/%$], [$0.5 %\/%$], [$0$], [$0$],
)

#table(
  columns: 5,
  align: (left, center, center, center, center),
  table.header[Stroombron][A: 1 element][B: 2 elementen (1)][C: 2 elementen (2)][D: alle elementen],
  [$V_o$], [$(I_B R) / 4 dot (Delta R) / (R + Delta R \/ 4)$], [$I_B / 2 dot Delta R$], [$I_B / 2 dot Delta R$], [$I_B dot Delta R$],
  [Lineariteitsfout], [$0.25 %\/%$], [$0$], [$0$], [$0$],
)

Bij één element is de uitgang niet lineair, omdat $Delta R$ ook in de noemer staat. Met een stroombron is die term $Delta R \/ 4$ in plaats van $Delta R \/ 2$, waardoor de lineariteitsfout halveert van $0.5 %\/%$ naar $0.25 %\/%$. In opstelling B is de brug met een stroombron wel lineair en met een spanningsbron niet. Beide takken houden dan dezelfde totale weerstand, dus elke tak krijgt altijd de helft van $I_B$. In C en D blijft de totale weerstand van elke tak constant, waardoor ook een spanningsbron een lineaire uitgang geeft.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L16-brug-spanning.png", width: 100%),
    caption: [Brug met spanningsbron: vier configuraties (slide 7)],
    label: <fig:L16-brug-spanning>,
  ),
  figure(
    image("assets/L16-brug-stroom.png", width: 100%),
    caption: [Brug met stroombron: vier configuraties (slide 8)],
    label: <fig:L16-brug-stroom>,
  ),
)

=== AC-excitatie <sec:sc-ac>

AC-excitatie haalt de offsetfouten uit de meting door de voeding van de brug afwisselend om te keren. De som van alle offsetfouten is $E_"OS"$. Het brugsignaal $V_o$ keert mee om met de voeding. De offset $E_"OS"$ zit in het meetpad achter de brug en keert dus niet om.

Noem de meting bij normale voeding $V_A$ en de meting bij omgekeerde voeding $V_B$. Hier is $V_B$ dus een meetwaarde en niet de brugspanning.

$ V_A = V_o + E_"OS" quad quad V_B = -V_o + E_"OS" $

Als je beide metingen van elkaar aftrekt, valt de offset weg en blijft het dubbele signaal over:

$ V_A - V_B = (V_o + E_"OS") - (-V_o + E_"OS") = 2 V_o $

met:
- $V_A$, $V_B$ --- gemeten spanning bij normale en omgekeerde voeding [V]
- $V_o$ --- uitgangsspanning van de brug [V]
- $E_"OS"$ --- som van alle offsetfouten [V]

#figure(
  image("assets/L16-ac-excitatie.png", width: 8cm),
  caption: [Normale en omgekeerde voeding van de brug (slide 21)],
  label: <fig:L16-ac-excitatie>,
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
- $R_1$, $R_2$ --- ingangsweerstand en terugkoppelweerstand van de opamp (@fig:L16-verschilversterker) [$Omega$]

#figure(
  image("assets/L16-verschilversterker.png", width: 8cm),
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

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L16-common-mode.png", width: 100%),
    caption: [Common-modesignaal op beide ingangen (slide 11)],
    label: <fig:L16-common-mode>,
  ),
  figure(
    image("assets/L16-cmrr.png", width: 100%),
    caption: [Definitie van de CMRR (slide 12)],
    label: <fig:L16-cmrr>,
  ),
)

#figure(
  image("assets/L16-cmrr-frequentie.png", width: 9cm),
  caption: [CMRR daalt met de frequentie door onvolkomenheden in de versterker (slide 13)],
  label: <fig:L16-cmrr-frequentie>,
)

#examenvraag("oefenvraag E1", [Een instrumentatieversterker heeft een CMRR van $100 "dB"$. Het brugsignaal is $5 "mV"$ en er staat $2 "V"$ common-mode ruis op beide draden. Hoe groot is de fout aan de uitgang, uitgedrukt aan de ingang?],
  opties: ([$2 "mV"$], [$20 mu"V"$], [$200 mu"V"$], [$2 mu"V"$]),
  juist: "B",
)[De versterker geeft de common-modespanning CMRR keer zwakker door dan het nuttige signaal. De fout aan de ingang $V_"fout"$ is dus
  $ V_"fout" = V_(c m) / "CMRR" = V_(c m) / 10^("CMRR"_"dB" \/ 20) $
  Invullen geeft $V_"fout" = 2 "V" \/ 10^(100 \/ 20) = 20 mu"V"$. Vergeleken met het brugsignaal $V_"brug"$ is dat
  $ V_"fout" / V_"brug" = (20 mu"V") / (5 "mV") = 0.4 % $]

=== Instrumentatieversterker <sec:sc-inamp>

Een *instrumentatieversterker* (inamp) versterkt de uitgang $V_o$ van de brug nauwkeurig. Beide ingangen hebben een hoge ingangsweerstand, waardoor hij de brug niet belast. De versterking (GAIN) stel je nauwkeurig in met de weerstand $R_g$ en de CMRR is zeer goed. Daar staan een hogere prijs en een niet-lineaire uitgang tegenover.

Bij een brug met één veranderend element is de uitgang $V_"OUT"$:

$ V_"OUT" = V_B / 4 (Delta R) / (R + Delta R \/ 2) dot "GAIN" $

met:
- $V_B$ --- brugspanning [V]
- $R$ --- nominale brugweerstand [$Omega$]
- $Delta R$ --- weerstandsverandering van de sensor [$Omega$]
- GAIN --- versterking van de inamp [-]

De term $Delta R \/ 2$ in de noemer komt van de kwartbrug. De inamp vermenigvuldigt alleen, dus die niet-lineariteit blijft in de uitgang zitten.

#figure(
  image("assets/L16-inamp.png", width: 11cm),
  caption: [Instrumentatieversterker met brug en $R_g$ (slide 14)],
  label: <fig:L16-inamp>,
)

#examenbox[Herken het schema van de instrumentatieversterker (@fig:L16-inamp); je hoeft het op het examen niet uit het hoofd te tekenen.]

=== Versterken en lineariseren

Opamps in de brug zelf kunnen de uitgang lineair maken. Ze houden de stroom door de sensor constant, waardoor de spanning lineair meeloopt met $Delta R$. Het nadeel is dat brug en versterker dan één geïntegreerd systeem vormen.

In de eerste methode zit de sensor in de terugkoppeling van één opamp (bovenaan in @fig:L16-lineariserend). De spanningsdeler links legt de plus-ingang op $V^+ = V_B \/ 2$. De opamp maakt de min-ingang $V^-$ daaraan gelijk. Over de weerstand tussen $V_B$ en de min-ingang staat dus $V_B \/ 2$, wat een vaste stroom $I$ geeft:

$ I = (V_B - V^+) / R = V_B / (2 R) $

Die stroom loopt verder door de sensor naar de uitgang, zodat de spanning $V_"OUT"$ daalt:

$ V_"OUT" = V^+ - I (R + Delta R) = V_B / 2 - V_B / (2 R) (R + Delta R) = -V_B (Delta R) / (2 R) $

De tweede methode gebruikt twee opamps (onderaan in de figuur). De linkse opamp houdt zijn ingangen op $V^+ = V^- = 0 "V"$ (virtuele massa). Door de weerstand boven dat punt, en dus ook door de sensor, loopt daarom de vaste stroom $I$:

$ I = V_B / R $

De uitgang $V_("out",L)$ van de linkse opamp ligt één sensorspanning onder de virtuele massa:

$ V_("out",L) = 0 - I (R + Delta R) = -V_B (R + Delta R) / R $

De plus-ingang $V^+$ van de rechtse opamp ligt in het midden van twee gelijke weerstanden tussen $V_B$ en $V_("out",L)$:

$ V^+ = (V_B + V_("out",L)) / 2 = -V_B (Delta R) / (2 R) $

De rechtse opamp versterkt die spanning $V^+$ nog met de factor $1 + R_2 \/ R_1$:

$ V_"OUT" = V^+ (1 + R_2 / R_1) = -V_B / 2 (Delta R) / R (1 + R_2 / R_1) $

met:
- $V_B$ --- brugspanning [V]
- $V^+$, $V^-$ --- spanning op de plus- en min-ingang van de opamp [V]
- $R$, $Delta R$ --- nominale brugweerstand en verandering van de sensor [$Omega$]
- $R_1$, $R_2$ --- weerstanden die de versterking van de rechtse opamp instellen [$Omega$]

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

De kabels naar een sensor in een brug hebben zelf een weerstand $R_"lead"$. Die kan een meetfout geven, net als bij de Pt100 (@sec:kabelweerstand).

=== Twee draden <sec:sc-2draad>

Bij twee draden staan beide kabelweerstanden $R_"lead"$ in serie met de sensor, in dezelfde brugtak. Een compensatieweerstand $R_"comp"$ in een andere tak kan ze bij één temperatuur opheffen. Koper verandert echter met de temperatuur, waardoor de brug daarbuiten uit evenwicht raakt.

Neem draden van 100 ft AWG30-koper met elk $R_"lead" = 10.5 Omega$ bij $25 degree "C"$ en een temperatuurcoëfficiënt $alpha = 0.385 %\/degree "C"$. De brug van $350 Omega$ krijgt $10 "V"$, $R_"comp"$ is $21 Omega$ en de sensor gaat op volle schaal (FS) van $350$ naar $353.5 Omega$. Als de temperatuur $Delta T = 10 degree "C"$ stijgt, neemt de weerstand van de twee draden samen toe met:

$ Delta R_"lead" = 2 R_"lead" alpha Delta T = 2 dot 10.5 Omega dot 0.00385 dot 10 = 0.81 Omega $

De uitgang $V_o$ loopt bij $25 degree "C"$ van $0$ tot $23.45 "mV"$ en bij $35 degree "C"$ van $5.44$ tot $28.83 "mV"$. De offsetfout $e_"offset"$ is de verschuiving van het nulpunt ten opzichte van de volle schaal:

$ e_"offset" = V_(0,35) / V_("FS",25) = (5.44 "mV") / (23.45 "mV") = +23 % $

De gain error $e_"gain"$ is de verandering van het bereik tussen nul en volle schaal. De extra serieweerstand maakt de brug iets minder gevoelig:

$ e_"gain" = ((V_("FS",35) - V_(0,35)) - V_("FS",25)) / V_("FS",25) = ((28.83 - 5.44) - 23.45) / 23.45 = -0.26 % $

met:
- $V_(0,35)$ --- uitgang in rust bij $35 degree "C"$ [mV]
- $V_("FS",25)$, $V_("FS",35)$ --- uitgang op volle schaal bij $25$ en $35 degree "C"$ [mV]

#figure(
  image("assets/L16-twee-draad.png", width: 11cm),
  caption: [Twee draden: fout door de kabelweerstand (slide 17)],
  label: <fig:L16-twee-draad>,
)

=== Drie draden <sec:sc-3draad>

Bij drie draden dient de derde draad alleen om de spanning te meten. Daar loopt geen stroom ($I = 0$), dus zijn weerstand heeft geen effect. De twee stroomvoerende draden komen in twee aangrenzende brugtakken terecht. Hun temperatuurverandering heft elkaar daardoor op in het nulpunt.

Over de stroomvoerende draad in serie met de sensor valt wel nog spanning, waardoor de gevoeligheid iets daalt. In hetzelfde voorbeeld loopt de uitgang van $0$ tot $24.15 "mV"$ bij $25 degree "C"$ en van $0$ tot $24.13 "mV"$ bij $35 degree "C"$. De offsetfout $e_"offset"$ is dus $0 %$ en de gain error $e_"gain"$:

$ e_"gain" = (V_("FS",35) - V_("FS",25)) / V_("FS",25) = (24.13 - 24.15) / 24.15 = -0.08 % $

#figure(
  image("assets/L16-drie-draad.png", width: 11cm),
  caption: [Drie draden: een restfout blijft (slide 18)],
  label: <fig:L16-drie-draad>,
)

=== Vier draden (Kelvin) <sec:sc-4draad>

De vierdraadsmeting (Kelvin) scheidt de draden die stroom voeren van de draden die spanning meten. Door de meetdraden loopt geen stroom, waardoor hun weerstand de meting niet beïnvloedt. Bij één onbekende weerstand $R_"subject"$ stuurt een bron via twee draden stroom $I$, die een ampèremeter meet. Een voltmeter meet via de twee andere draden de spanning $U$ direct over de weerstand:

$ R_"subject" = U / I $

met:
- $R_"subject"$ --- onbekende weerstand [$Omega$]
- $U$ --- aflezing van de voltmeter [V]
- $I$ --- aflezing van de ampèremeter [A]

Bij een brug (@fig:L16-vier-draad) voeren de FORCE-draden de voedingsstroom en meten de SENSE-draden de spanning op de brug zelf. Opamps regelen de FORCE-spanning bij tot de brug precies $V_B$ krijgt, ondanks het spanningsverlies over $R_"lead"$. Ook naar de meting van $V_o$ loopt geen stroom. De brug in de figuur heeft daarom zes aansluitingen.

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

Een anti-aliasingfilter is een laagdoorlaatfilter dat het analoge signaal begrenst tot de halve bemonsteringsfrequentie $f_s \/ 2$. Bij het bemonsteren herhaalt het spectrum zich rond elk veelvoud van $f_s$. Door de begrenzing overlappen die kopieën niet (@sec:nyquist en @sec:aliasing). Het filter staat vóór de sampler en quantizer, omdat aliasing bij het bemonsteren zelf ontstaat.

#figure(
  image("assets/L16-anti-aliasing.png", width: 12cm),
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
  image("assets/L16-filtertypes.png", width: 9cm),
  caption: [Laagdoorlaat, hoogdoorlaat, banddoorlaat en notch (slide 31)],
  label: <fig:L16-filtertypes>,
)

=== Bodediagram <sec:sc-bode>

Het bodediagram van een filter toont de versterking $|H(s)|$ en de fase $angle H(s)$ in functie van de frequentie $f$. In de passband region gaat het signaal bijna onverzwakt door. De *afsnijfrequentie* (passband frequency) is de grens daarvan, waar de versterking $3 "dB"$ gedaald is en de uitgang nog $0.707 V_"in"$ bedraagt.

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
      fig-blok((3.65, 2.08), (6.2, 3.08), text(size: 7.5pt)[Afsnijfrequentie \ $-3 "dB" = 0.707 V_"in"$], "fc", kleur: schoolBlue, vul: schoolBlue.lighten(93%))
    }),
    caption: [Afsnijfrequentie bij $-3 "dB"$ $= 0.707 V_"in"$ (slide 28)],
    label: <fig:L16-bode>,
  ),
  figure(
    image("assets/L16-bode-amp.png", width: 100%),
    caption: [Passband, transition en stopband region (slide 29)],
    label: <fig:L16-bode-amp>,
  ),
)

#figure(
  image("assets/L16-bode-fase.png", width: 8cm),
  caption: [Faserespons: $-45 degree$/decade (slide 30)],
  label: <fig:L16-bode-fase>,
)

== Galvanische isolatie <sec:sc-isolatie>

Galvanische isolatie scheidt twee delen van een schakeling elektrisch, maar laat signaal of vermogen wel door. Er is geen geleidende verbinding, waardoor overspanningen personen en machines niet bereiken. Om dezelfde reden kunnen er geen gevaarlijke vereffeningsstromen tussen verschillende massa's lopen. Zo blijven aarding en kabelafscherming in elk netwerk goed werken.

Capacitieve isolatie moduleert het signaal, stuurt het over een condensator en demoduleert het aan de andere kant. Bij optische isolatie belicht een infrarood-LED een fotodiode of fototransistor. Inductieve isolatie koppelt twee spoelen magnetisch, zoals in een transformator.

#figure(
  image("assets/L16-isolatie.png", width: 10cm),
  caption: [Galvanische, optische en inductieve isolatie in een USB-hub (slide 33)],
  label: <fig:L16-isolatie>,
)

#table(
  columns: (auto, 1fr, 1fr),
  table.header([*Techniek*], [*Eigenschappen*], [*Toepassingen*]),
  [Capacitief], [snel, compact en efficiënt, lage vertraging, geschikt voor kleine signalen], [DC-DC-omvormers, SMPS, RS-485, I2C, SPI, CAN, isolatie tussen industriële sturing en actuator],
  [Optisch], [snel, groot spanningsbereik, compact, common-mode rejection bij lage en middelhoge frequenties, beperkte analoge bandbreedte], [terugkoppeling in voedingen (AC-DC, SMPS), trage digitale communicatie (RS-232, RS-485, CAN, I2C), motoraandrijvingen, automatisering, veiligheidssystemen],
  [Inductief], [hoge spanning (meer dan 1 kV), common-mode rejection en blokkeert EMI, efficiënte energieoverdracht, beschermt tegen pieken], [voedingen, industriële netwerken (RS-485, ethernet), telefonie en datacommunicatie],
)

#grid(
  columns: (1fr, 1fr),
  gutter: 0.5em,
  align: horizon,
  figure(
    image("assets/L16-isolatie-cap.png", width: 100%),
    caption: [Capacitief (slide 34)],
    label: <fig:L16-isolatie-cap>,
  ),
  figure(
    image("assets/L16-isolatie-opt.png", width: 100%),
    caption: [Optisch (slide 35)],
    label: <fig:L16-isolatie-opt>,
  ),
  figure(
    image("assets/L16-isolatie-ind.png", width: 100%),
    caption: [Inductief (slide 36)],
    label: <fig:L16-isolatie-ind>,
  ),
)

== Transmitters <sec:sc-transmitters>

Een transmitter zet het sensorsignaal om in een industrieel standaardsignaal en stuurt het naar de regelaar. In een regelkring meet de sensor het proces en geeft de transmitter die waarde als process variable aan de controller. De controller vergelijkt ze met het set point en stuurt de actuator, die op het proces inwerkt. Er bestaan transmitters voor onder meer druk, niveau, temperatuur, debiet, positie, snelheid en pH of geleidbaarheid.

#figure(
  image("assets/L16-transmitter.png", width: 11cm),
  caption: [Van fysische grootheid naar controller (slide 38)],
  label: <fig:L16-transmitter>,
)

=== 4-20 mA stroomlus <sec:sc-4-20>

De transmitter stuurt zijn meetwaarde als een stroom van $4$ tot $20 "mA"$ naar de PLC. Een tweedraadstransmitter krijgt zijn voeding en stuurt zijn meetstroom over dezelfde twee draden. Een vierdraadstransmitter heeft aparte voedingsdraden.

#figure(
  image("assets/L16-transmitter-draden.png", width: 11cm),
  caption: [Vierdraads- en tweedraadstransmitter met $4$-$20 "mA"$ naar de PLC (slide 41)],
  label: <fig:L16-transmitter-draden>,
)

De stroom in een lus is overal even groot, waardoor de kabelweerstand het signaal niet verandert. Het bereik begint bij $4 "mA"$ in plaats van bij nul, wat *live zero* heet. Een gebroken draad geeft $0 "mA"$ en is daardoor te onderscheiden van de laagste meetwaarde. Bovendien kan een tweedraadstransmitter zich voeden uit die minimale stroom.

#examenvraag("oefenvraag E4", [Een $4$-$20 "mA"$ transmitter meet $0$-$200 degree "C"$. Je leest $12 "mA"$ af over een weerstand van $250 Omega$. Welke temperatuur en welke spanning?],
  opties: (
    [$100 degree "C"$ en $3 "V"$],
    [$120 degree "C"$ en $3 "V"$],
    [$100 degree "C"$ en $2.4 "V"$],
    [$150 degree "C"$ en $5 "V"$],
  ),
  juist: "A",
)[De stroom $I$ loopt lineair met de temperatuur $T$, en de spanning $U$ over de weerstand $R$ volgt uit de wet van Ohm:
  $ T = T_"min" + (I - I_"min") / (I_"max" - I_"min") (T_"max" - T_"min") quad quad U = I R $
  Invullen geeft
  $ T = 0 degree "C" + (12 - 4) / (20 - 4) (200 - 0) degree "C" = 100 degree "C" quad quad U = 0.012 "A" dot 250 Omega = 3 "V" $
  Over $250 Omega$ wordt $4$-$20 "mA"$ precies $1$-$5 "V"$, het standaard ingangsbereik van een ADC.]

=== Smart transmitter (HART) <sec:sc-hart>

Een smart transmitter stuurt naast de meting ook digitale informatie over dezelfde twee draden, met het HART-protocol. Zo kan de PLC de instrumentnaam (tag), de kalibratiegegevens en de sensordiagnose uitlezen.

#figure(
  image("assets/L16-smart.png", width: 10cm),
  caption: [Smart transmitter met digitale data over de lus (slide 42)],
  label: <fig:L16-smart>,
)

=== Voorbeeld: Pt100-transmitter <sec:sc-voorbeeld>

Een Pt100-transmitter zet de weerstand van de sensor om naar $4$-$20 "mA"$. Een constante stroombron $I_c$ voedt de Pt100, en de spanning gaat via een EMC-beveiliging en een multiplexer naar de A/D-omzetter. De microcontroller lineariseert de waarde en bewaart de gegevens. Een D/A-omzetter en een spanning-stroomomzetter maken er daarna de uitgangsstroom van, die via een tweede EMC-beveiliging naar buiten gaat.

Zo'n tweedraadstransmitter aanvaardt een Pt100 in 2-, 3- of 4-draadsaansluiting van $-200$ tot $850 degree "C"$ en meldt een sensorbreuk met een stroom buiten het meetbereik ($3.6$ of $22.8 "mA"$). Universele modellen voor de DIN-rail aanvaarden ook thermokoppels en spanningssignalen en isoleren in- en uitgang galvanisch.

#figure(
  image("assets/L16-voorbeeld.png", width: 11cm),
  caption: [Blokschema van een Pt100-transmitter (slide 45)],
  label: <fig:L16-voorbeeld>,
)

Meer examenvragen over signaalconditionering staan in @ch:examenvragen.
