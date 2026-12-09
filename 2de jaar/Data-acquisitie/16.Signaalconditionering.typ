#import "../../school-template.typ": *

// vier bruggen A-D, rood = +ΔR, blauw = -ΔR, grijs = vast
#let vier-bruggen = fig-canvas(length: 0.82cm, {
  import cetz.draw: *
  let R = ($R$, schoolGray)
  let P = ($R + Delta R$, schoolRed)
  let M = ($R - Delta R$, schoolBlue)
  // volgorde: linksboven, rechtsboven, linksonder, rechtsonder
  let opstellingen = (("A", (R, R, R, P)), ("B", (P, R, R, P)), ("C", (R, M, R, P)), ("D", (P, M, M, P)))
  for (i, (naam, armen)) in opstellingen.enumerate() {
    let x = i * 4.8
    let (t, l, r, b) = ((x, 1.7), (x - 1.5, 0), (x + 1.5, 0), (x, -1.7))
    line(t, l, b, r, close: true)
    let plaatsen = ((-0.8, 0.8), (0.8, 0.8), (-0.8, -0.8), (0.8, -0.8))
    for (j, (lbl, kleur)) in armen.enumerate() {
      let (dx, dy) = plaatsen.at(j)
      rect((x + dx - 0.72, dy - 0.25), (x + dx + 0.72, dy + 0.25), fill: white, stroke: 1.1pt + kleur)
      content((x + dx, dy), text(size: 7.5pt, fill: kleur, lbl))
    }
    for q in (t, l, r, b) { circle(q, radius: 0.07, fill: black) }
    line(t, (x, 2.0))
    content((x, 2.25), [voeding])
    line(b, (x, -2.0))
    line((x - 0.2, -2.0), (x + 0.2, -2.0))
    content((x, 0), $V_o$)
    content((x, -2.4), [*#naam*])
  }
})

// BRON: Slides/16.signal_conditioning.pdf | examenvragen 25-26 | oefenvragen E1-E4

= Signal conditioning <ch:signaalconditionering>

== Wat doet signal conditioning? <sec:sc-types>

Een sensor geeft een analoge spanning, maar een computer rekent alleen met getallen. De *ADC* (analog-to-digital converter, @ch:adc) zet die spanning om in een getal. De ADC vergelijkt de ingangsspanning $V_"in"$ met een vaste, gekende *referentiespanning* $V_"ref"$. Het uitgangsgetal toont zo welk deel van referentiespanning $V_"ref"$ je meet.

Een ADC met $N$ bits verdeelt zijn bereik van $0$ tot referentiespanning $V_"ref"$ in $2^N$ gelijke stappen. Eén stap van 1 *LSB* (*least significant bit*) is de kleinste verandering die de ADC meet.

$ q = V_"ref" / 2^N $

met:
- $q$ --- stapgrootte of resolutie [V]
- $V_"ref"$ --- referentiespanning van de ADC [V]
- $N$ --- aantal bits [-]

Een ADC van 10 bit met een referentiespanning $V_"ref" = 5 "V"$ heeft stappen van

$ q = (5 "V") / 2^10 approx 4.9 "mV" $

Een meetschakeling zoals een Wheatstonebrug (@sec:wheatstonebrug) geeft vaak maar enkele millivolt. Zonder versterking is dat ongeveer één stap van de ADC, waardoor je bijna niets van het signaal ziet. *Signal conditioning* is alles tussen de sensor en de ADC dat het signaal opwekt, groter maakt en zuiver houdt (@fig:L16-keten).

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    fig-blok((0, 0), (2.2, 1.2), text(size: 8pt)[Sensor], "s", vul: white)
    fig-blok((3, 0), (5.8, 1.2), text(size: 8pt)[Signal \ conditioning], "sc", vul: schoolBlue.lighten(90%))
    fig-blok((6.6, 0), (8.8, 1.2), text(size: 8pt)[ADC], "adc", vul: white)
    fig-blok((9.6, 0), (11.8, 1.2), text(size: 8pt)[Computer], "pc", vul: white)
    fig-pijl-lijn((2.2, 0.6), (3, 0.6), dubbel: false)
    fig-pijl-lijn((5.8, 0.6), (6.6, 0.6), dubbel: false)
    fig-pijl-lijn((8.8, 0.6), (9.6, 0.6), dubbel: false)
    fig-pijl-lijn((7.7, 2.2), (7.7, 1.2), dubbel: false)
    content((7.7, 2.45), text(size: 8pt)[$V_"ref"$])
  }),
  caption: [Signal conditioning in de meetketen],
  label: <fig:L16-keten>,
)

Signal conditioning bestaat uit verschillende bouwstenen, elk met een eigen taak:

- Excitatie (@sec:sc-excitatie) en AC-excitatie (@sec:sc-ac) voeden de sensor.
- Versterking (@sec:sc-versterking) maakt het kleine signaal groter.
- Juiste bekabeling (@sec:sc-bekabeling) vermijdt fouten door de kabels.
- Filtering (@sec:sc-filtering) neemt ruis en storingen weg.
- Galvanische isolatie (@sec:sc-isolatie) scheidt schakelingen elektrisch van elkaar.
- Transmitters (@sec:sc-transmitters) sturen het signaal veilig over lange afstand.

== Excitatie: bron en brug <sec:sc-excitatie>

Bij een RTD of rekstrook verandert alleen de weerstand. Zo'n sensor wekt zelf geen spanning op (in deze cursus een *actieve sensor*, @sec:passief-vs-actief). Omdat een ADC geen weerstand meet, zet je een voedingsbron op de sensor. Die *excitatie* zet de weerstandsverandering om in een spanning.

=== Spanningsbron of stroombron <sec:sc-bron>

Je kunt één sensorweerstand voeden met een constante stroombron met stroom $I$. De uitgangsspanning $V_"OUT"$ volgt dan uit de wet van Ohm en verandert lineair met weerstandsverandering $Delta R$.

$ V_"OUT" = I (R + Delta R) $

met:
- $V_"OUT"$ --- uitgangsspanning [V]
- $I$ --- constante stroom door de sensor [A]
- $R$ --- nominale sensorweerstand [$Omega$]
- $Delta R$ --- weerstandsverandering van de sensor [$Omega$]

De stroom warmt de sensor zelf op (*self-heating*), met vermogen $P = I^2 R$. Die opwarming verandert de weerstand en geeft zo een meetfout. Een kleinere stroom helpt, maar maakt ook uitgangsspanning $V_"OUT"$ kleiner.

Daarom stuur je de stroom als een *PWM*-signaal (*pulse width modulation*, @sec:pwm) met een kleine *duty cycle* $D = T_w \/ T$. Tijdens de korte puls vloeit de volle stroom $I$ en meet je een grote spanning. Daarbuiten vloeit geen stroom en koelt de sensor af. De gemiddelde stroom $I_"gem"$ en dus de opwarming blijven laag.

$ I_"gem" = I dot D = I dot T_w / T $

met:
- $I_"gem"$ --- gemiddelde stroom [A]
- $I$ --- pulsstroom [A]
- $D$ --- duty cycle [-]
- $T_w$ --- pulsbreedte [s]
- $T$ --- periode van de pulsen [s]

#examenbox[Bij resistieve sensoren houd je de excitatie zo klein mogelijk of meet je met korte stroompulsen in plaats van een continue stroom om *self-heating* te beperken. Let op: een vierdraadsmeting (@sec:sc-4draad) lost alleen de kabelweerstand op, niet de eigenopwarming.]

=== Voeding van een Wheatstonebrug <sec:sc-brugexcitatie>

Eén sensor met een stroombron geeft een kleine verandering $I Delta R$ bovenop een grote vaste spanning $I R$. Een *Wheatstonebrug* (@sec:wheatstonebrug) trekt die vaste spanning af, waardoor in rust $V_o = 0$. De brug lost self-heating niet op, want ook door de brugarmen loopt stroom.

Je voedt de brug met een spanningsbron $V_B$ of een stroombron $I_B$. Elke arm met $+Delta R$ of $-Delta R$ is een sensor, bijvoorbeeld een rekstrook. Elke arm met $R$ is een vaste weerstand. Zo heeft opstelling A één sensor, B en C twee en D vier (@fig:L16-brug-spanning, @sec:brugtypes). Bij B staan de twee sensoren in overstaande armen, bij C in dezelfde tak.

#figure(
  vier-bruggen,
  caption: [De vier opstellingen, gevoed met $V_B$ of $I_B$. Rood en blauw zijn sensoren, grijs is een vaste weerstand],
  label: <fig:L16-brug-spanning>,
)

De tabel geeft per opstelling de uitgangsspanning $V_o$ en de lineariteitsfout.

#block(breakable: false, table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr),
  align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
  inset: (x: 5pt, y: 9pt),
  table.header([], [*A: 1 element*], [*B: 2 overstaand*], [*C: 2 in één tak*], [*D: 4 actief*]),
  [*$V_o$ met $V_B$*], [$display(V_B / 4 (Delta R) / (R + Delta R \/ 2))$], [$display(V_B / 2 (Delta R) / (R + Delta R \/ 2))$], [$display(V_B / 2 (Delta R) / R)$], [$display(V_B (Delta R) / R)$],
  [fout], [$0.5 %\/%$], [$0.5 %\/%$], [$0$], [$0$],
  table.hline(stroke: 0.5pt),
  [*$V_o$ met $I_B$*], [$display((I_B R) / 4 (Delta R) / (R + Delta R \/ 4))$], [$display(I_B / 2 Delta R)$], [$display(I_B / 2 Delta R)$], [$display(I_B Delta R)$],
  [fout], [$0.25 %\/%$], [$0$], [$0$], [$0$],
))

Een fout van $0.5 %\/%$ betekent een lineariteitsfout van $0.5 %$ per $1 %$ relatieve weerstandsverandering $Delta R \/ R$. Die fout ontstaat als weerstandsverandering $Delta R$ in de noemer van uitgangsspanning $V_o$ blijft staan. Bij $(Delta R) \/ (R + Delta R \/ 2) = ((Delta R) \/ R) \/ (1 + (Delta R) \/ (2 R))$ geeft een relatieve verandering van $1 %$ een noemer van $1.005$, dus een afwijking van $0.5 %$ ($0.5 %\/%$). Met $(Delta R) \/ (4 R)$ in de noemer halveert die afwijking tot $0.25 %\/%$.

Met een spanningsbron $V_B$ werken de linker- en rechtertak als twee onafhankelijke spanningsdelers over $V_B$, met $V_o = V_"rechts" - V_"links"$:

- Bij *opstelling A* staat de linkertak vast op $V_B \/ 2$ en geeft de rechtertak $V_B (R + Delta R) \/ (2 R + Delta R)$, zodat:
  $ V_o = V_B ((R + Delta R) / (2 R + Delta R) - 1 / 2) = V_B / 4 (Delta R) / (R + Delta R \/ 2) $
- Bij *opstelling B* staat één sensor linksboven ($V_"links" = V_B R \/ (2 R + Delta R)$) en één rechtsonder ($V_"rechts" = V_B (R + Delta R) \/ (2 R + Delta R)$). Het verschil tussen beide knopen verdubbelt, maar de noemer $2 R + Delta R$ blijft staan.
- Bij *opstelling C* heeft de linkertak twee vaste weerstanden $R$ en daalt in de rechtertak de bovenste weerstand evenveel als de onderste stijgt; beide takken houden dus somweerstand $2 R$. Bij *opstelling D* stijgt in elke tak één weerstand evenveel als de andere daalt, zodat ook daar elke tak somweerstand $2 R$ houdt. Beide stroombronnen geven daardoor een uitgang die exact lineair is met de weerstand.

Met een stroombron $I_B$ verdeelt de totaalstroom zich omgekeerd evenredig met de totale takweerstanden $R_"links"$ en $R_"rechts"$:

- Bij *opstelling A* ($R_"links" = 2 R$ en $R_"rechts" = 2 R + Delta R$) krijgt de linkertak $I_B (2 R + Delta R) \/ (4 R + Delta R)$ en de rechtertak $I_B (2 R) \/ (4 R + Delta R)$. Het verschil van de spanningen over beide onderste weerstanden is:
  $ V_o = I_B (2 R (R + Delta R) - R (2 R + Delta R)) / (4 R + Delta R) = (I_B R) / 4 (Delta R) / (R + Delta R \/ 4) $
- Bij *opstelling B* gaat elke tak van $2 R$ naar $2 R + Delta R$, en bij *opstelling C en D* blijft elke tak $2 R$. Omdat beide takken altijd dezelfde totale weerstand hebben, krijgt elke tak vast $I_B \/ 2$, waardoor de uitgang exact lineair is.

=== AC-excitatie <sec:sc-ac>

De brug geeft maar enkele millivolt. Onderweg komt daar een kleine vaste DC-spanning bij, de *offsetspanning* $E_"OS"$. Die komt van de opamps en van thermospanningen aan soldeer- en klemverbindingen (Seebeck-effect). Je meet daardoor de som $V_o + E_"OS"$ en kent het aandeel van de sensor niet.

Om de offset weg te werken, meet je twee keer en wissel je tussendoor de voeding om. De uitgangsspanning $V_o$ klapt dan van teken om, omdat ze van de voeding komt. De offsetspanning $E_"OS"$ blijft gelijk, omdat ze niet van de voeding afhangt.

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: center,
    table.header([*Meting*], [*Brugvoeding*], [*Wat je meet*], [*Voorbeeld*]),
    [1], [$+V_B$], [$M_1 = +V_o + E_"OS"$], [$2 + 0.5 = 2.5 "mV"$],
    [2], [$-V_B$], [$M_2 = -V_o + E_"OS"$], [$-2 + 0.5 = -1.5 "mV"$],
  ),
  caption: [Twee metingen met $V_o = 2 "mV"$ en $E_"OS" = 0.5 "mV"$],
  label: <fig:L16-ac-excitatie>,
)

Trek daarna meting $M_2$ af van meting $M_1$. Omdat offsetspanning $E_"OS"$ in beide metingen zit, valt ze weg.

$ M_1 - M_2 = 2 V_o $

met:
- $M_1$, $M_2$ --- de twee opeenvolgende metingen [V]
- $V_o$ --- zuivere uitgangsspanning van de brug [V]

In het voorbeeld is het verschil $M_1 - M_2 = 4 "mV"$, dus de uitgangsspanning is $V_o = 2 "mV"$. De voeding wisselt zo voortdurend van teken. Vandaar de naam *AC-excitatie*.

== Versterking <sec:sc-versterking>

De brug geeft maar enkele millivolt, terwijl een stap van de ADC even groot is. Daarom versterk je het signaal eerst. De schakelingen hieronder doen in de kern allemaal hetzelfde: ze maken een klein spanningsverschil groter.

=== Verschilversterker <sec:sc-verschil>

Het signaal van een brug staat *tussen* de twee middenknopen. Beide knopen staan in rust op ongeveer $V_B \/ 2$, en alleen hun kleine verschil komt van de sensor. Een *verschilversterker* trekt daarom de twee ingangen van elkaar af en versterkt wat overblijft; geen van beide ingangen hoeft dus aan de ground te liggen. Je gebruikt hem ook om differentiële signalen te ontvangen, zoals bij USB en CAN.

#frm(
  "Verschilversterker",
  $V_"out" = A_(d m) (V_1 - V_2)$,
  [Met een opamp en weerstanden is de differentiële versterking $A_(d m) = -R_2 \/ R_1$.],
)

met:
- $V_"out"$ --- uitgangsspanning [V]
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
  caption: [Verschilversterker met opamp],
  label: <fig:L16-verschilversterker>,
)

De formule $A_(d m) = -R_2 \/ R_1$ volgt rechtstreeks uit de regels voor een ideale opamp ($V^+ = V^-$ en geen stroom in de ingangen):
- Aan de plus-ingang delen $R_1$ en $R_2$ de spanning $V_2$ naar ground: $V^+ = V_2 R_2 \/ (R_1 + R_2)$.
- Aan de min-ingang vloeit de stroom door $R_1$ verder door $R_2$, dus $(V_1 - V^-) \/ R_1 = (V^- - V_"out") \/ R_2$.
- Stel $V^- = V^+$, dan valt na vereenvoudigen het gemeenschappelijke deel weg en blijft $V_"out" = -R_2 \/ R_1 (V_1 - V_2)$ over. Wijkt een van de vier weerstanden af, dan heffen de gelijke spanningen op $V_1$ en $V_2$ elkaar niet meer volledig op.

=== Common mode en CMRR <sec:sc-cmrr>

De *CMRR* (*common mode rejection ratio*) zegt hoeveel keer sterker een versterker het verschil tussen zijn twee ingangen versterkt dan het gemeenschappelijke deel op beide ingangen. Neem een brug op $10 "V"$ met $V_1 = 5.0025 "V"$ en $V_2 = 4.9975 "V"$. Elke spanning kun je splitsen in een deel dat beide draden delen en een deel waarin ze verschillen (@fig:L16-cm-opsplitsing).

- Het gedeelde deel van $5 "V"$ is de *common-modespanning* $V_(c m)$ en zegt niets over de sensor.
- Het verschil van $5 "mV"$ is het meetsignaal.

$ V_(c m) = (V_1 + V_2) / 2 $

met:
- $V_(c m)$ --- common-modespanning [V]
- $V_1$, $V_2$ --- spanningen op de twee draden [V]

Een ideale versterker kijkt alleen naar het verschil. Bij een echte versterker zijn de twee ingangen niet exact gelijk, bijvoorbeeld door iets andere weerstanden. Daardoor heft de gemeenschappelijke spanning aan beide ingangen zichzelf niet volledig op en lekt er een beetje van $V_(c m)$ naar de uitgang. De versterker heeft dus twee versterkingen: $A_(d m)$ voor het verschil en $A_(c m)$ voor het gedeelde deel.

$ V_"out" = A_(d m) (V_1 - V_2) + A_(c m) V_(c m) $

met:
- $V_"out"$ --- uitgangsspanning [V]
- $A_(d m)$ --- differentiële versterking [-]
- $A_(c m)$ --- common-mode versterking, ideaal nul [-]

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
    vak(0, 3.4, -0.8, [common mode \ $V_(c m) = 5 "V"$], schoolRed)
    vak(4.6, 7.4, 0.6, [$times A_(d m) = 1000$], schoolBlue)
    vak(4.6, 7.4, -0.8, [$times A_(c m) = 0.01$], schoolRed)
    vak(8.6, 11.8, 0.6, [$5 "V"$ \ signaal], schoolBlue)
    vak(8.6, 11.8, -0.8, [$0.05 "V"$ \ fout], schoolRed)
    for y in (0.6, -0.8) {
      fig-pijl-lijn((3.4, y), (4.6, y), dubbel: false)
      fig-pijl-lijn((7.4, y), (8.6, y), dubbel: false)
    }
    content((10.2, -1.85), text(size: 8.5pt)[samen: $V_"out" = 5.05 "V"$])
  }),
  caption: [Het verschil wordt sterk versterkt, de common mode lekt een beetje door],
  label: <fig:L16-cm-opsplitsing>,
)

#frm(
  "CMRR",
  $"CMRR" = abs(A_(d m) / A_(c m)), quad "CMRR"_"dB" = 20 log_10 abs(A_(d m) / A_(c m))$,
  [Hoe groter de CMRR, hoe beter de versterker common-modesignalen onderdrukt.],
)

met:
- $A_(d m)$ --- differentiële versterking [-]
- $A_(c m)$ --- common-mode versterking [-]

In het voorbeeld is de CMRR gelijk aan $1000 \/ 0.01 = 10^5$, of $100 "dB"$. Als je $A_(d m)$ buiten haakjes brengt in $V_"out" = A_(d m) ((V_1 - V_2) + (A_(c m) \/ A_(d m)) V_(c m))$, zie je dat het common-mode lek overeenkomt met een schijnbaar verschil aan de ingang. Je deelt dus de common-modespanning door de CMRR en vergelijkt dat rechtstreeks met het meetsignaal.

$ V_"fout,in" = V_(c m) / "CMRR" = (5 "V") / 10^5 = 50 mu"V" $

met:
- $V_"fout,in"$ --- fout door de common mode, teruggerekend naar de ingang [V]
- CMRR --- als gewone verhouding, dus niet in dB [-]

Die $50 mu"V"$ op $5 "mV"$ is een fout van $1 %$. Een storing die op beide draden even sterk binnenkomt, zoals brom van $50 "Hz"$, is ook common mode. Een hoge CMRR onderdrukt dus ook die storing.

De CMRR daalt bij hoge frequenties, onder meer omdat de twee ingangen een verschillende capaciteit hebben. Een datasheet geeft de CMRR daarom bij één frequentie ($N$ dB bij $X$ Hz) of als grafiek (@fig:L16-cmrr-frequentie).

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
  caption: [CMRR daalt met de frequentie door onvolkomenheden in de versterker],
) <fig:L16-cmrr-frequentie>

#examenbox[Valkuil: vergeet bij CMRR-berekeningen niet om $V_"cm" \/ "CMRR"$ aan de ingang te vergelijken met het nuttige verschilsignaal. Oefenvraag: zie @sec:ex-mc-sc.]

=== Instrumentatieversterker <sec:sc-inamp>

Een *instrumentatieversterker* (*inamp*, @fig:L16-inamp) is een betere verschilversterker in één component. De versterker met één opamp heeft twee zwakke punten die de inamp oplost.

#table(
  columns: (1fr, 1fr),
  align: left,
  table.header([*Eén opamp*], [*Inamp*]),
  [trekt via $R_1$ stroom uit de brug en verstoort zo de meting], [hoge ingangsweerstand op beide ingangen, belast de brug niet],
  [goede CMRR vraagt vier exact passende weerstanden], [zeer goede CMRR],
)

De versterking GAIN stel je in met één weerstand $R_g$. De inamp is wel duurder ($1$ tot $150$ euro tegenover $0.5$ tot $5$ euro voor een gewone opamp). Hij vermenigvuldigt alleen, dus de niet-lineariteit van de brug blijft in de uitgang zitten. Voor een brug met één veranderend element geeft dat:

$ V_"OUT" = V_B / 4 (Delta R) / (R + (Delta R) / 2) dot "GAIN" $

met:
- $V_"OUT"$ --- uitgangsspanning van de inamp [V]
- $V_B$ --- brugvoeding [V]
- $R$ --- nominale brugweerstand [$Omega$]
- $Delta R$ --- weerstandsverandering van de sensor [$Omega$]
- GAIN --- versterking van de inamp [-]

#figure(
  image("assets/L16-inamp.png", width: 11cm),
  caption: [Instrumentatieversterker met brug en $R_g$],
  label: <fig:L16-inamp>,
)

#examenbox[Herken het schema van de instrumentatieversterker (@fig:L16-inamp). Je hoeft het op het examen niet uit het hoofd te tekenen.]

=== Versterken en lineariseren

Een brug met één actief element is niet lineair, omdat de stroom door de sensor mee verandert met $Delta R$. De oplossing is een opamp *in* de brug zetten die die stroom constant houdt. Bij een constante stroom is de spanningsverandering gewoon $I Delta R$, dus lineair. Beide schakelingen in @fig:L16-lineariserend gebruiken dat idee. Het nadeel is dat brug en versterker dan één vast geheel vormen.

#table(
  columns: (auto, 1fr, auto),
  align: left + horizon,
  inset: (x: 5pt, y: 8pt),
  table.header([*Methode*], [*Hoe de stroom constant blijft*], [*Uitgang*]),
  [1 (één opamp)], [$V^- = V^+ = V_B \/ 2$, dus $I = V_B \/ (2R)$], [$display(V_"OUT" = -V_B (Delta R) / (2 R))$],
  [2 (twee opamps)], [knoop boven de sensor op $0 "V"$ (*virtual earth*), dus $I = V_B \/ R$; de tweede opamp versterkt nog eens], [$display(V_"OUT" = -V_B / 2 (Delta R) / R (1 + R_2 / R_1))$],
)

met:
- $V_"OUT"$ --- uitgangsspanning [V]
- $V_("out",L)$ --- uitgangsspanning van de linkse opamp in methode 2 [V]
- $V_B$ --- brugvoeding [V]
- $V^+$, $V^-$ --- plus- en miningang van de opamp [V]
- $I$ --- stroom door de sensor [A]
- $R$, $Delta R$ --- nominale weerstand en weerstandsverandering van de sensor [$Omega$]
- $R_1$, $R_2$ --- versterkingsweerstanden van de tweede opamp [$Omega$]

De twee formules volgen rechtstreeks uit de constante sensorstroom:

- *Methode 1:* de linkertak deelt $V_B$ in tweeën, zodat $V^+ = V^- = V_B \/ 2$. Door de bovenste weerstand $R$ van de rechtertak vloeit dan een constante stroom $I = (V_B - V_B \/ 2) \/ R = V_B \/ (2 R)$ verder door de sensor $R + Delta R$ naar de uitgang:
  $ V_"OUT" = V^- - I (R + Delta R) = V_B / 2 - V_B / (2 R) (R + Delta R) = -V_B (Delta R) / (2 R) $
- *Methode 2:* de linkse opamp houdt het knooppunt boven de sensor op $V^- = V^+ = 0 "V"$. Daardoor vloeit $I = V_B \/ R$ door de sensor naar de uitgang van de linkse opamp, wat $V_("out",L) = 0 - I (R + Delta R) = -V_B (R + Delta R) \/ R$ geeft. De rechtertak deelt tussen $V_B$ en $V_("out",L)$, zodat $V^+_"rechts" = (V_B + V_("out",L)) \/ 2 = -V_B (Delta R) \/ (2 R)$. De rechtse niet-inverterende opamp vermenigvuldigt dat nog met $(1 + R_2 \/ R_1)$.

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
  caption: [Versterken en lineariseren in een geïntegreerd systeem],
  label: <fig:L16-lineariserend>,
)

== Bekabeling <sec:sc-bekabeling>

Een kabeldraad is zelf ook een weerstand, $R_"lead"$. Staat de sensor ver weg, dan meet je de sensor plus de draden. Dat zou je kunnen wegijken, maar koper verandert met de temperatuur, zodat de fout niet constant blijft. Daarom kies je tussen twee, drie of vier draden, afhankelijk van hoeveel kabelfout je wilt wegwerken (@fig:L16-draden).

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    let lead(x, y) = {
      rect((x - 0.45, y - 0.16), (x + 0.45, y + 0.16), fill: white, stroke: 0.8pt + schoolOrange)
      content((x, y + 0.38), text(size: 7pt, fill: schoolOrange)[$R_"lead"$])
    }
    let sensor(y0, y1) = {
      rect((7.7, (y0 + y1) / 2 - 0.4), (8.3, (y0 + y1) / 2 + 0.4), fill: schoolBlue.lighten(90%), stroke: 0.9pt + schoolBlue)
      content((8.75, (y0 + y1) / 2), text(size: 8pt)[$R_s$])
      line((8, y1), (8, (y0 + y1) / 2 + 0.4))
      line((8, y0), (8, (y0 + y1) / 2 - 0.4))
    }
    let draad(y, tekst, meet: false) = {
      line((3, y), (8, y), stroke: if meet { (paint: schoolBlue, dash: "dashed", thickness: 0.9pt) } else { 0.9pt + black })
      lead(5.5, y)
      content((2.8, y), text(size: 7.5pt, tekst), anchor: "east")
    }
    let titel(y, t) = content((-0.6, y), text(size: 9pt, weight: "bold", t), anchor: "west")

    // 2 draden
    titel(7.9, [2 draden])
    draad(7.3, [stroom heen])
    draad(6.2, [stroom terug])
    sensor(6.2, 7.3)
    content((9.6, 6.75), text(size: 8pt)[je meet \ $R_s + 2 R_"lead"$], anchor: "west")

    // 3 draden
    titel(5.2, [3 draden])
    draad(4.6, [arm boven])
    line((3, 3.7), (6.7, 3.7), (7.4, 4.6), stroke: (paint: schoolBlue, dash: "dashed", thickness: 0.9pt))
    lead(5.5, 3.7)
    content((2.8, 3.7), text(size: 7.5pt)[alleen meten, $I = 0$], anchor: "east")
    draad(2.8, [arm onder])
    circle((7.4, 4.6), radius: 0.07, fill: black)
    sensor(2.8, 4.6)
    content((9.6, 3.7), text(size: 8pt)[elke arm krijgt \ één $R_"lead"$], anchor: "west")

    // 4 draden
    titel(1.8, [4 draden])
    draad(1.2, [FORCE (stroom)])
    draad(0.4, [SENSE (meten)], meet: true)
    draad(-0.8, [SENSE (meten)], meet: true)
    draad(-1.6, [FORCE (stroom)])
    line((8, 1.2), (8, 0.4))
    line((8, -1.6), (8, -0.8))
    sensor(-0.8, 0.4)
    for y in (0.4, -0.8) { circle((8, y), radius: 0.07, fill: black) }
    content((9.6, -0.2), text(size: 8pt)[je meet \ alleen $R_s$], anchor: "west")
  }),
  caption: [Volle lijn voert stroom, stippellijn niet. Zonder stroom valt er geen spanning over $R_"lead"$],
  label: <fig:L16-draden>,
)

De tabel toont de fout voor een rekstrook van $350 thin Omega$ met $R_"lead" = 10.5 thin Omega$, als de draden $10 degree "C"$ opwarmen. De *offsetfout* verschuift de nulwaarde, en de *gain error* verandert de helling. Beide staan in procent van de volle schaal (*FS*, *full scale*).

#block(breakable: false, table(
  columns: (auto, 1.3fr, auto, auto),
  align: (left, left, center, center),
  table.header([*Methode*], [*Idee*], [*Offsetfout*], [*Gain error*]),
  [*2 draden*], [alle draadweerstand zit bij de sensor], [$+23 %$], [$-0.26 %$],
  [*3 draden*], [draadweerstand eerlijk verdeeld over twee armen], [$0 %$], [$-0.08 %$],
  [*4 draden (Kelvin)*], [geen stroom in de meetdraden], [$0 %$], [$0 %$],
))

=== Twee en drie draden <sec:sc-2draad>

Een brug vergelijkt twee armen met elkaar. Bij *twee draden* (@fig:L16-twee-draad) komen beide $R_"lead"$ in de arm van de sensor terecht. Een vaste compensatieweerstand $R_"comp" = 2 R_"lead" = 21 thin Omega$ in de andere arm maakt het evenwicht goed bij de begintemperatuur ($25 degree "C"$). Warmen de kabeldraden op, dan stijgt alleen de sensorarm terwijl $R_"comp"$ gelijk blijft. De brug ziet dat als rek, wat een grote offsetfout geeft.

#figure(
  image("assets/L16-twee-draad.png", width: 10.5cm),
  caption: [Twee draden: grote offset- en gain-fout bij temperatuurverandering],
  label: <fig:L16-twee-draad>,
)

Bij *drie draden* (@fig:L16-drie-draad) zit één stroomvoerende draad in de arm van de sensor en de andere in de arm erboven. Warmen de draden evenveel op, dan stijgen beide armen evenveel en blijft de brug in evenwicht (offsetfout $0 %$). De derde draad brengt alleen de spanning terug naar de hoogohmige versterker. Er loopt geen stroom door, dus zijn weerstand doet niet mee. Een kleine gain error blijft, omdat $R_"lead"$ nog in serie staat met de sensor $R_s$. De armweerstand is dus $R_s + R_"lead"$ in plaats van $R_s$, waardoor dezelfde $Delta R$ relatief iets kleiner uitvalt.

#figure(
  image("assets/L16-drie-draad.png", width: 10.5cm),
  caption: [Drie draden: offset valt weg, kleine gain-fout blijft],
  label: <fig:L16-drie-draad>,
)

=== Vier draden (Kelvin) <sec:sc-4draad>

Bij vier draden voeren twee *FORCE*-draden de stroom en meten twee *SENSE*-draden de spanning (voor één weerstand: @sec:kabelweerstand). Door de SENSE-draden loopt geen stroom, dus ze geven de spanning door zonder verlies.

Bij een brug (@fig:L16-vier-draad) meten de SENSE-draden welke spanning echt op de brug staat. De bovenste opamp vergelijkt via +SENSE de bovenkant van de brug met $+V_B$ en stuurt zijn uitgang op +FORCE zo hoog bij dat het spanningsverlies over $R_"lead"$ verdwijnt; de onderste opamp doet hetzelfde om de onderkant op ground te houden. Met de twee draden voor $V_o$ erbij heb je zes draden, een *6-lead brug*. Ook hier heft de vierdraadsmeting alleen de kabelweerstand op, niet de eigenopwarming van de sensor.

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
  caption: [Vier draden (Kelvin): $R_"lead"$ gecompenseerd door opamps],
  label: <fig:L16-vier-draad>,
)

== Filtering en ruis <sec:sc-filtering>

Ook na het versterken zitten er vaak ruis en storingen op het signaal. Je verwijdert die vóór de ADC meet. Een *filter* laat de gewenste signaalfrequenties door en verzwakt de rest. Daarmee onderdruk je ruis en interferentie en voorkom je aliasing (@ch:sampling).

=== Ruis en interferentie <sec:sc-ruis>

Je herkent twee soorten stoorsignalen in de *PSD* (*power spectral density*, vermogensspectraaldichtheid) $S(f)$. Die grafiek toont hoeveel signaalvermogen er rond elke frequentie $f$ zit (@fig:L16-ruis).

*Ruis* is willekeurig en ligt uitgesmeerd over een breed frequentiegebied (@fig:L16-ruis). Witte ruis heeft een constante dichtheid $S(f) = k$. Roze ruis neemt daarentegen af als $S(f) = 1 \/ f$, en bruine ruis neemt nog sneller af als $S(f) = 1 \/ f^2$.

#figure(
  image("assets/L16-ruis.png", width: 10cm),
  caption: [Witte, roze en bruine ruis],
  label: <fig:L16-ruis>,
)

*Interferentie* komt van één bepaalde stoorbron op een vaste frequentie of smalle band. Daardoor zie je een scherpe piek in het spectrum. Aan de frequentie van die piek herken je vaak de stoorbron.

Een voorbeeld is een labo dat de bewegingen van een proefpersoon meet. Het spectrum van die meting (@fig:L16-interferentie) toont naast de beweging verschillende stoorpieken:

#table(
  columns: (auto, 1fr),
  align: (left, left),
  table.header([*Piek bij*], [*Bron*]),
  [$50$ en $100 "Hz"$], [het elektriciteitsnet],
  [$120 "Hz"$], [de camera's die bewegingen registreren (Optitrack)],
  [onder $6 "Hz"$], [de proefpersoon die beweegt],
  [$0$ tot $20 "Hz"$], [trillingen van het verkeer buiten],
  [$21 "Hz"$], [onbekend],
)

#figure(
  image("assets/L16-interferentie.png", width: 9.5cm),
  caption: [Interferentie in een spectrum],
  label: <fig:L16-interferentie>,
)

=== Anti-aliasing <sec:sc-antialiasing>

Een filter vóór de ADC heeft naast ruis wegnemen nog een tweede taak. Om die te begrijpen, kijk je eerst naar hoe de ADC meet.

==== De ADC neemt losse metingen

Een ADC volgt het signaal niet continu. Hij neemt $f_s$ keer per seconde één meting (een *sample*), met $f_s$ de *sampling frequency*. Wat tussen twee samples gebeurt, ziet hij niet.

==== Waarom het signaal onder $f_s \/ 2$ moet blijven

Om een sinus te herkennen heb je meer dan twee samples per periode nodig, bijvoorbeeld één op een top en één in een dal. Ligt het signaal exact op $f_s \/ 2$, dan kun je net op de nuldoorgangen samplen en meet je overal nul. De hoogste signaalfrequentie moet dus strikt onder de helft van $f_s$ liggen, de *Nyquist-frequentie*.

$ f_"max" < f_s / 2 $

met:
- $f_"max"$ --- hoogste frequentie in het signaal [Hz]
- $f_s$ --- sampling frequency [Hz]

Is het signaal sneller, dan passen de samples ook op een tragere sinus. In @fig:L16-alias meet een ADC met $f_s = 1000 "Hz"$ een sinus van $900 "Hz"$. De samples zijn exact die van een sinus van $100 "Hz"$. Dat heet *aliasing* (@ch:sampling). Achteraf kun je niet meer weten welke van de twee er was.

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    // x: 10 ms over 12 cm
    let golf(f, teken, kleur, dik) = line(
      ..range(0, 601).map(i => {
        let t = i / 600 * 10
        (t * 1.2, teken * calc.sin(2 * calc.pi * f * t * 1rad))
      }),
      stroke: dik + kleur,
    )
    line((0, 0), (12.4, 0), mark: (end: ">", fill: black), stroke: 0.6pt)
    content((12.7, 0), $t$)
    golf(0.9, 1, schoolGray, 0.6pt)
    golf(0.1, -1, schoolRed, 1.4pt)
    for n in range(0, 11) {
      circle((n * 1.2, calc.sin(2 * calc.pi * 0.9 * n * 1rad)), radius: 0.09, fill: black)
    }
    content((2.6, -1.5), text(size: 8pt, fill: schoolGray)[echt signaal: $900 "Hz"$])
    content((6.2, -1.5), text(size: 8pt)[● samples])
    content((9.6, -1.5), text(size: 8pt, fill: schoolRed)[wat je denkt te zien: $100 "Hz"$])
  }),
  caption: [Aliasing: te weinig samples maken van een snelle sinus een trage],
  label: <fig:L16-alias>,
)

==== Het anti-aliasingfilter

Omdat je aliasing achteraf niet kunt herstellen, haal je de te hoge frequenties weg *vóór* de ADC. Een *anti-aliasingfilter* is een laagdoorlaatfilter dat alles boven $f_s \/ 2$ wegwerkt (@fig:L16-anti-aliasing). Het ingangsspectrum bevat frequenties buiten $[-f_s \/ 2, +f_s \/ 2]$, en het filter snijdt alles daarbuiten af zodat de ADC alleen frequenties krijgt die hij juist kan omzetten. In het gerepliceerde spectrum zie je dat samplen kopieën van het gefilterde signaal maakt rond elk veelvoud van $f_s$, en dankzij het filter overlappen die niet.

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
    // herhaald spectrum (kopieën van het gefilterde spectrum binnen [-f_s/2, +f_s/2])
    let filt(x, y) = line((x - 0.4, y), (x - 0.4, y + 0.47), (x - 0.28, y + 0.65), (x + 0.28, y + 0.65), (x + 0.4, y + 0.47), (x + 0.4, y), fill: vul, stroke: lijn)
    for dx in (-1.1, 0, 1.1) { filt(12.1 + dx, 2.3) }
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
  caption: [Laagdoorlaatfilter vóór de sampler en quantizer],
  label: <fig:L16-anti-aliasing>,
)

=== Een filter kiezen <sec:sc-filterkeuze>

Om een filter te kiezen, moet je eerst weten waar het signaal en de storingen liggen.

+ Meet het signaal en bepaal zijn PSD (@sec:sc-ruis), zodat je ziet op welke frequenties het vermogen zit.
+ Leg vast welke frequenties je wilt wegfilteren.
+ Kies het type filter: laagdoorlaat, hoogdoorlaat, banddoorlaat of notch (@fig:L16-filtertypes).
+ Bepaal de nodige frequentieparameters, zoals de afsnijfrequentie en de doorlaatband (*passband*).

Een *laagdoorlaatfilter* (*low pass*) laat lage frequenties door, terwijl een *hoogdoorlaatfilter* (*high pass*) hoge frequenties doorlaat. Een *banddoorlaatfilter* (*band pass*) laat één frequentieband door, terwijl een *notchfilter* juist één smalle band wegneemt.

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
  caption: [Laagdoorlaat, hoogdoorlaat, banddoorlaat en notch],
  label: <fig:L16-filtertypes>,
)

=== Bodediagram <sec:sc-bode>

Je beschrijft een filter met zijn *transferfunctie* $H(s)$, de verhouding van uitgang tot ingang in het Laplace-domein. Als je complexe frequentie $s = j omega$ invult (met hoekfrequentie $omega = 2 pi f$), dan krijg je een complex getal. De grootte $|H(j omega)|$ geeft de amplituderespons, dus hoeveel een sinus versterkt of verzwakt. De hoek $angle H(j omega)$ geeft de faserespons, dus hoeveel de sinus in fase verschuift.

Het *bodediagram* zet beide grootheden uit tegen een logaritmische frequentie-as, met de versterking $|H|_"dB"$ in decibel.

$ |H|_"dB" = 20 log_10 |H(j omega)| $

met:
- $|H|_"dB"$ --- versterking in decibel [dB]
- $H(j omega)$ --- complexe transferfunctie bij hoekfrequentie $omega$ [-]

Voor DAQ moet je het bodediagram kunnen lezen. Het opstellen leer je in Systeem- en regeltechniek. Een piek in de amplituderespons heet *resonantie*, omdat het filter rond die frequentie de ingang extra versterkt. Resonantie komt alleen voor vanaf een tweede-orde systeem, dus niet bij een eerste-orde filter.

Een eerste-orde laagdoorlaatfilter heeft drie gebieden in het amplitudediagram, gescheiden door twee kenmerkende frequenties (@fig:L16-bode, @fig:L16-bode-amp):

- In de *passband region* gaat het signaal door met hoogstens een kleine verzwakking (*passband attenuation*).
- Bij de *afsnijfrequentie* $f_c$ (*passband frequency*) is de versterking $3 "dB"$ gedaald, zodat de uitgangsspanning nog $0.707 V_"in"$ bedraagt (met ingangsspanning $V_"in"$, omdat $20 log_10(0.707) approx -3 "dB"$).
- In de *transition region* tussen de passband frequency en de *stopband frequency* heeft de versterking een helling van $-20 "dB/decade"$.
- De *stopband region* begint bij de *stopband frequency*, waar het filter minstens de gewenste *stopband attenuation* bereikt.

De faserespons (@fig:L16-bode-fase) heeft een helling van $-45 degree$ per decade rond afsnijfrequentie $f_c$. Ze gaat van $0 degree$ bij $0.1 f_c$, over $-45 degree$ bij $f_c$, naar $-90 degree$ bij $10 f_c$.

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
    caption: [Afsnijfrequentie bij $-3 "dB"$ $= 0.707 V_"in"$],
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
    caption: [Passband, transition en stopband region],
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
  caption: [Faserespons: $-45 degree$/decade],
  label: <fig:L16-bode-fase>,
)

== Galvanische isolatie <sec:sc-isolatie>

Een sensor hangt vaak aan een machine met hoge spanningen of met een andere ground dan de computer. Een rechtstreekse draad kan dan de elektronica beschadigen of een gebruiker in gevaar brengen.

*Galvanische isolatie* verbindt twee schakelingen zonder geleidende draad ertussen, zoals in de USB-hub van @fig:L16-isolatie. Het signaal steekt over via een condensator, licht of een magnetisch veld. De meetinformatie bereikt de ontvanger, maar de isolatie blokkeert overspanningen en ground loops (stromen tussen twee verschillende grounds) en beschermt zo mens en machine. Omdat er geen vereffeningsstroom tussen de netwerken loopt, blijven grounding en kabelafscherming in elk netwerk afzonderlijk correct werken. Meer details komen aan bod in Ontwerp van een industriële sturing (OIS).

#figure(
  image("assets/L16-isolatie.png", width: 9cm),
  caption: [Galvanische isolatie in een USB-hub],
  label: <fig:L16-isolatie>,
)

Er bestaan drie manieren om een signaal galvanisch te koppelen:

#block(breakable: false, grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    *Capacitieve isolatie* moduleert het signaal, stuurt het over een condensator en demoduleert het weer. Ze werkt snel, compact en met lage vertraging voor kleine signalen. Je gebruikt ze bij DC-DC-omzetters, digitale communicatiebussen en tussen sturing en actuator.
  ],
  figure(
    image("assets/L16-isolatie-cap.png", width: 100%),
    caption: [Capacitief],
    label: <fig:L16-isolatie-cap>,
  ),
))

#block(breakable: false, grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    *Optische isolatie* stuurt licht van een infrarood-LED naar een fotodiode of fototransistor. Ze is snel, compact en geschikt voor een groot spanningsbereik met goede CMRR bij lage en middelhoge frequenties. Het nadeel is een *beperkte analoge bandbreedte*. Ze dient voor voedingsfeedback, trage digitale communicatie, motoraandrijvingen en veiligheid.
  ],
  figure(
    image("assets/L16-isolatie-opt.png", width: 85%),
    caption: [Optisch],
    label: <fig:L16-isolatie-opt>,
  ),
))

#block(breakable: false, grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    *Inductieve isolatie* koppelt twee spoelen magnetisch, zoals een transformator. Ze houdt hoge spanningen tegen ($> 1 "kV"$), blokkeert elektromagnetische storing (EMI), beschermt tegen pieken en draagt efficiënt energie over. Je gebruikt ze in voedingen, industriële netwerken en communicatiesystemen.
  ],
  figure(
    image("assets/L16-isolatie-ind.png", width: 100%),
    caption: [Inductief],
    label: <fig:L16-isolatie-ind>,
  ),
))

#examenbox[Valkuil: voor een hoogfrequent, laagvermogen analoog signaal met minimale vertraging kies je *capacitieve* isolatie (optisch heeft een beperkte analoge bandbreedte). Oefenvraag: zie @sec:ex-mc-sc.]

== Transmitters <sec:sc-transmitters>

In een fabriek staat de sensor soms ver van de controller. Omdat een kleine spanning onderweg vervormt, heb je een storingsongevoelige manier nodig om het signaal te versturen.

Een *transmitter* zet het sensorsignaal om in een industrieel standaardsignaal en stuurt dat naar de controller (@fig:L16-transmitter). De gemeten waarde heet de *process variable*. De controller vergelijkt die met het *set point* (de gewenste waarde) en stuurt de actuator bij.

#figure(
  image("assets/L16-transmitter.png", width: 9.5cm),
  caption: [Regelkring met transmitter],
  label: <fig:L16-transmitter>,
)

=== 4--20 mA stroomlus en smart transmitter (HART) <sec:sc-4-20>

De transmitter stuurt de meting als een stroom tussen $4$ en $20 "mA"$ (@fig:L16-transmitter-draden). Stroom is beter dan spanning, omdat de stroom overal in de lus gelijk blijft en kabelweerstand het signaal niet verstoort. De laagste meetwaarde komt overeen met $4 "mA"$, de *live zero*. Meet de PLC $0 "mA"$, dan weet de PLC meteen dat de draad gebroken is.

De stroom $I$ loopt lineair met de gemeten grootheid $x$ tussen $x_"min"$ en $x_"max"$:

$ x = x_"min" + (I - I_"min") / (I_"max" - I_"min") (x_"max" - x_"min") $

met:
- $x$ --- gemeten fysische waarde op bereik $[x_"min", x_"max"]$ [eenheid van $x$]
- $I$ --- gemeten stroom ($I_"min" = 4 "mA"$, $I_"max" = 20 "mA"$) [mA]

Over een meetweerstand van $250 thin Omega$ levert die $4$--$20 "mA"$ via $U = I R$ precies $1$--$5 "V"$ op voor de ADC (zie @sec:ex-mc-sc).

Een *tweedraadstransmitter* haalt zijn eigen voeding uit die $4 "mA"$ over dezelfde twee draden. Een *vierdraadstransmitter* gebruikt aparte draden voor de voeding en voor het signaal.

#figure(
  image("assets/L16-transmitter-draden.png", width: 9.5cm),
  caption: [Vier- en tweedraadstransmitter],
  label: <fig:L16-transmitter-draden>,
)

Een *smart transmitter* (@fig:L16-smart) stuurt bovenop dezelfde stroomlus ook digitale gegevens (tag, kalibratie en diagnose) via het *HART*-protocol.

#figure(
  image("assets/L16-smart.png", width: 8.5cm),
  caption: [Smart transmitter met HART],
  label: <fig:L16-smart>,
)

=== Voorbeeld: Pt100-transmitter <sec:sc-voorbeeld>

Een tweedraads Pt100-transmitter (@fig:L16-voorbeeld) brengt veel bouwstenen van signal conditioning samen en zet een weerstandsmeting in vier stappen om naar een stroomlus:

+ De Pt100-sensor (2-, 3- of 4-draads, van $-200$ tot $850 degree "C"$) krijgt een constante stroom $I_c$, wat een sensorspanning over de weerstand oplevert.
+ Na *EMC*-beveiliging (tegen elektromagnetische storing) zetten een multiplexer (MUX) en een ADC die sensorspanning om in een digitaal getal.
+ Een microcontroller ($mu$C) lineariseert en bewaart de meetwaarde.
+ Een DAC en een spannings-naar-stroomomzetter ($U \/ I$) maken er (opnieuw via EMC-beveiliging) een stroom van $4$ tot $20 "mA"$ van.

Als de sensor breekt, dan gaat de stroom buiten dat bereik (standaard bv. $3.6 "mA"$ of $22.8 "mA"$), zodat de PLC een alarm geeft.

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
  caption: [Blokschema van een Pt100-transmitter],
  label: <fig:L16-voorbeeld>,
)

Meer examenvragen over signal conditioning staan in @ch:examenvragen.
