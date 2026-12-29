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

Een sensor levert zelden een signaal dat rechtstreeks bruikbaar is voor een computer. *Signal conditioning* omvat daarom alles tussen de sensor en de *ADC* dat het ruwe sensorsignaal omzet, versterkt en zuiver houdt (@fig:L16-keten). In dit hoofdstuk komen vijf blokken aan bod: de Wheatstonebrug, versterking (*amplification*), het bekabelingssysteem (*wiring system*), wisselstroomexcitatie (*AC excitation*) en filteren (*filtering*). In de industrie zitten die functies vaak samen in één *transmitter*.

Waarom je dat nodig hebt, zie je bij de *ADC* (@ch:adc). Een ADC zet een ingangsspanning $V_"in"$ om in een digitaal getal tegenover een *referentiespanning* $V_"ref"$. Met $N$ bits verdeelt de ADC het bereik van $0$ tot $V_"ref"$ in $2^N$ gelijke stappen van 1 *LSB* (*least significant bit*):

$ q = V_"ref" / 2^N $

met:
- $q$ --- stapgrootte of resolutie [V]
- $V_"ref"$ --- referentiespanning [V]
- $N$ --- aantal bits [-]

Bij 10 bit en $V_"ref" = 5 "V"$ is één stap $q = 5 / 2^10 approx 4.9 "mV"$. Geeft een Wheatstonebrug (@sec:wheatstonebrug) bijvoorbeeld maar $0$ tot $10 "mV"$, dan ziet de ADC daar slechts twee à drie verschillende stappen in en verlies je bijna alle detail. Versterk je dat kleine signaal eerst zodat het het bereik van $0$ tot $5 "V"$ vult, dan benut je alle $2^10 = 1024$ stappen.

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

== Excitatie: bron en brug <sec:sc-excitatie>

Een RTD of rekstrook verandert alleen van weerstand en wekt zelf geen spanning op (een *actieve sensor*, @sec:passief-vs-actief). Een voedingsbron (*excitatie*) zet die weerstandsverandering om in een spanning voor de ADC.

=== Spanningsbron of stroombron <sec:sc-bron>

Met een constante stroombron $I$ verandert uitgangsspanning $V_"OUT"$ lineair met weerstandsverandering $Delta R$:

$ V_"OUT" = I (R + Delta R) $

met:
- $V_"OUT"$ --- uitgangsspanning [V]
- $I$ --- constante stroom [A]
- $R$, $Delta R$ --- nominale weerstand en weerstandsverandering [$Omega$]

De stroom warmt de sensor op (*self-heating*, $P = I^2 R$), wat een meetfout geeft. Een kleinere stroom verkleint $V_"OUT"$ te veel, en een stroombron is bovendien duurder en temperatuurgevoeliger dan een spanningsbron.

De oplossing is een gepulste stroom (*PWM*, *pulse width modulation*, @sec:pwm) met kleine *duty cycle* $D = T_w \/ T$. Tijdens de korte puls vloeit de volle stroom $I$ en meet je gesynchroniseerd, zodat de gemiddelde stroom $I_"gem"$ laag blijft:

$ I_"gem" = I dot D = I dot T_w / T $

met:
- $I_"gem"$ --- gemiddelde stroom [A]
- $D$ --- duty cycle [-]
- $T_w$, $T$ --- pulsbreedte en periode [s]

#examenbox[Maak de excitatie niet zo klein mogelijk, want dan verdwijnt het signaal in de ruis. Meet een variërende excitatie continu mee (ratiometrisch, @sec:poti-excitatie). Gebruik korte stroompulsen in plaats van een continue stroom om *self-heating* of batterijverbruik te beperken. Vierdraadsmeting (@sec:sc-4draad) lost alleen de kabelweerstand op.]

=== Voeding van een Wheatstonebrug <sec:sc-brugexcitatie>

Eén sensor met een stroombron geeft een kleine verandering $I Delta R$ bovenop een grote vaste spanning $I R$. Een *Wheatstonebrug* (@sec:wheatstonebrug) trekt die vaste spanning af, zodat in rust $V_o = 0$. De brug lost self-heating niet op, want er loopt nog steeds stroom door de brugarmen. Met een stroombron $I_B$ hoef je bovendien niet door $R$ te delen, waardoor het uitgangssignaal groter is en de gevoeligheid stijgt.

Je voedt de brug met een spanningsbron $V_B$ of stroombron $I_B$ (@fig:L16-brug-spanning, @sec:brugtypes). Elke arm met $+Delta R$ of $-Delta R$ is een sensor en elke arm met $R$ is een vaste weerstand. Zo heeft opstelling A één sensor, B en C twee en D vier.

#figure(
  vier-bruggen,
  caption: [Vier brugopstellingen met $V_B$ of $I_B$: rood ($+Delta R$) en blauw ($-Delta R$) zijn sensoren, grijs is vast],
  label: <fig:L16-brug-spanning>,
)

#block(breakable: false, table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr),
  align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
  inset: (x: 4pt, y: 7pt),
  table.header([], [*A: 1 element*], [*B: 2 overstaand*], [*C: 2 in één tak*], [*D: 4 actief*]),
  [*$V_o$ met $V_B$*], [$ V_B / 4 dot (Delta R) / (R + Delta R \/ 2) $], [$ V_B / 2 dot (Delta R) / (R + Delta R \/ 2) $], [$ V_B / 2 dot (Delta R) / R $], [$ V_B dot (Delta R) / R $],
  [fout], [$0.5 %$ per $%$], [$0.5 %$ per $%$], [$0$], [$0$],
  table.hline(stroke: 0.5pt),
  [*$V_o$ met $I_B$*], [$ (I_B R) / 4 dot (Delta R) / (R + Delta R \/ 4) $], [$ I_B / 2 dot Delta R $], [$ I_B / 2 dot Delta R $], [$ I_B dot Delta R $],
  [fout], [$0.25 %$ per $%$], [$0$], [$0$], [$0$],
))

Of de brug exact lineair is, zie je direct aan de noemer van de breuk:
- *Niet-lineair (A met $V_B$ of $I_B$, en B met $V_B$):* in de noemer blijft $Delta R$ staan, waardoor $V_o$ niet exact evenredig groeit met $Delta R$. Bij $1 %$ weerstandsverandering geeft dat een fout van $0.5 %$ (met spanningsbron) of $0.25 %$ (met stroombron). Is de verandering heel klein ($Delta R << R$), dan valt die term in de noemer weg en is de uitgang toch bij benadering lineair.
- *Exact lineair (C en D):* elke tak houdt dezelfde somweerstand $2 R$, zodat $Delta R$ uit de noemer wegvalt.
- *Exact lineair (B met stroombron):* beide takken groeien even sterk, waardoor elke tak altijd exact de helft van de stroom $I_B$ krijgt.

=== AC-excitatie <sec:sc-ac>

Bovenop het brugsignaal komt vaak een vaste DC-*offsetspanning* $E_"OS"$ door opamps en thermospanningen aan contacten (Seebeck-effect). Om $E_"OS"$ weg te werken, meet je twee keer met omgekeerde brugvoeding $+V_B$ en $-V_B$ (*AC-excitatie*). Uitgangsspanning $V_o$ wisselt dan van teken, maar $E_"OS"$ hangt niet van de voeding af en blijft gelijk, zodat aftrekken de offset verwijdert:

$ M_1 - M_2 = (V_o + E_"OS") - (-V_o + E_"OS") = 2 V_o $

met:
- $M_1$, $M_2$ --- metingen bij $+V_B$ en $-V_B$ [V]
- $V_o$ --- zuivere bruguitgang [V]
- $E_"OS"$ --- DC-offsetspanning [V]

Neem als voorbeeld $V_o = 2 "mV"$ en $E_"OS" = 0.5 "mV"$. Je meet dan $2.5 "mV"$ en $-1.5 "mV"$, wat $M_1 - M_2 = 4 "mV"$ en dus $V_o = 2 "mV"$ oplevert.

== Versterking <sec:sc-versterking>

Om het kleine brugsignaal boven de ADC-resolutie uit te tillen, versterk je het eerst. De bouwsteen daarvoor is de *opamp* (operationele versterker): een driehoekig IC met twee ingangen ($+$ en $-$) en één uitgang $V_"out"$.

Zonder terugkoppeling zou een opamp het kleinste verschil tussen $V_+$ en $V_-$ bijna oneindig sterk versterken. Met een *terugkoppelweerstand* van de uitgang naar de min-ingang (*negatieve terugkoppeling*) regelt de opamp zichzelf bij en gelden twee simpele vuistregels:

1. *Geen stroom de ingang in:* de ingangsweerstand is vrijwel oneindig, dus $I_+ = I_- = 0$. De opamp belast de schakeling ervoor dus niet.
2. *Beide ingangen op dezelfde spanning:* de opamp stuurt zijn uitgang net zolang bij tot $V_+ = V_-$. Ligt de plus-ingang aan ground ($0 "V"$), dan houdt de opamp de min-ingang ook op $0 "V"$ (*virtual earth*).

Met die twee regels kun je elke opamp-schakeling hieronder direct begrijpen.

=== Verschilversterker <sec:sc-verschil>

Het nuttige brugsignaal is het *verschil* tussen de twee middenknopen ($V_1 - V_2$), die in rust beide op $V_B \/ 2$ liggen. Een *verschilversterker* gebruikt een opamp en vier weerstanden (@fig:L16-verschilversterker) om die twee spanningen van elkaar af te trekken en enkel hun verschil te versterken, zonder dat één van beide ingangen aan ground hoeft te liggen.

#frm(
  "Verschilversterker",
  $V_"out" = A_(d m) (V_1 - V_2)$,
  [Zijn beide ingangsweerstanden $R_1$ gelijk en beide weerstanden $R_2$ gelijk, dan is de differentiële versterking $A_(d m) = -R_2 \/ R_1$.],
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

Wijkt één weerstand $R_1$ of $R_2$ af, dan heffen gelijke ingangsspanningen elkaar niet meer op, waardoor de common mode mee versterkt wordt.

=== Common mode en CMRR <sec:sc-cmrr>

Je splitst de twee spanningen $V_1$ en $V_2$ op in een gedeelde *common-modespanning* $V_(c m)$ (zonder sensorinformatie) en het *verschilsignaal* $V_1 - V_2$ (@fig:L16-cm-opsplitsing):

$ V_(c m) = (V_1 + V_2) / 2 $

met:
- $V_(c m)$ --- common-modespanning [V]
- $V_1$, $V_2$ --- ingangsspanningen [V]

Omdat beide opamp-ingangen niet exact gelijk zijn, lekt een deel van $V_(c m)$ door met *common-mode versterking* $A_(c m)$ bovenop de *differentiële versterking* $A_(d m)$:

$ V_"out" = A_(d m) (V_1 - V_2) + A_(c m) V_(c m) $

met:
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
  caption: [Opsplitsing in verschilsignaal en common mode],
  label: <fig:L16-cm-opsplitsing>,
)

De *CMRR* (*common mode rejection ratio*) zegt hoeveel keer sterker de versterker het verschil versterkt dan de common mode.

#frm(
  "CMRR",
  $"CMRR" = abs(A_(d m) / A_(c m)), quad "CMRR"_"dB" = 20 log_10 abs(A_(d m) / A_(c m))$,
  [Hoe groter de CMRR, hoe beter de versterker common-modesignalen onderdrukt.],
)

Van decibel reken je terug via $"CMRR" = 10^("CMRR"_"dB" \/ 20)$, zodat elke $20 "dB"$ een factor $10$ geeft. In @fig:L16-cm-opsplitsing geeft $1000 \/ 0.01 = 10^5$, dus $100 "dB"$. Het common-mode lek werkt aan de uitgang door als een extra ingangsspanning, omdat je de verhouding $A_(c m) \/ A_(d m) = 1 \/ "CMRR"$ doorrekent naar de ingang:

$ V_"fout,in" = V_(c m) / "CMRR" = (5 "V") / 10^5 = 50 mu"V" $

met:
- $V_"fout,in"$ --- fout aan de ingang [V]
- CMRR --- verhouding [-]

Die $50 mu"V"$ op $5 "mV"$ is $1 %$ fout. Storing op beide draden ($50 "Hz"$-brom) werkt ook als common mode, zodat de versterker die mee onderdrukt.

De CMRR moet zo groot mogelijk zijn (ideaal oneindig), maar ze daalt bij hogere frequenties en verandert met de temperatuur (@fig:L16-cmrr-frequentie). Dat komt doordat interne ingangscapaciteiten frequentie- en temperatuurafhankelijk zijn.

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

#examenbox[Vergeet bij CMRR-berekeningen niet om $V_"cm" \/ "CMRR"$ aan de ingang te vergelijken met het nuttige verschilsignaal. Oefenvraag: zie @sec:ex-mc-sc.]

=== Instrumentatieversterker <sec:sc-inamp>

Een *instrumentatieversterker* (*inamp*, @fig:L16-inamp) lost de zwakke punten van een enkele opamp op:

#table(
  columns: (1fr, 1fr),
  align: left,
  table.header([*Eén opamp*], [*Inamp*]),
  [trekt via $R_1$ stroom uit de brug en verstoort zo de meting], [hoge ingangsweerstand op beide ingangen, belast de brug niet],
  [goede CMRR vraagt vier exact passende weerstanden], [zeer goede CMRR],
  [prijs: $0.5$ tot $5$ euro], [prijs: $1$ tot $150$ euro],
)

De versterking GAIN stel je in met één weerstand $R_g$. De inamp vermenigvuldigt alleen, zodat een kwartbrug niet-lineair blijft:

$ V_"OUT" = V_B / 4 (Delta R) / (R + (Delta R) / 2) dot "GAIN" $

met:
- GAIN --- versterking van de inamp [-]

#figure(
  image("assets/L16-inamp.png", width: 11cm),
  caption: [Instrumentatieversterker met brug en $R_g$],
  label: <fig:L16-inamp>,
)

#examenbox[Herken het schema van de instrumentatieversterker (@fig:L16-inamp). Je hoeft het op het examen niet uit het hoofd te tekenen.]

=== Versterken en lineariseren

Een brug met één actief element is niet lineair, omdat de sensorstroom mee verandert met $Delta R$. Zet je een opamp *in* de brug (@fig:L16-lineariserend), dan houdt die de stroom constant, zodat de uitgang lineair wordt. Het nadeel is een vast geïntegreerd geheel met minder goede CMRR dan bij een inamp.

#table(
  columns: (auto, 1fr, auto),
  align: left + horizon,
  inset: (x: 5pt, y: 8pt),
  table.header([*Methode*], [*Hoe de stroom constant blijft*], [*Uitgang*]),
  [1 (één opamp)], [$V^- = V^+ = V_B \/ 2$, dus $I = V_B \/ (2R)$], [$display(V_"OUT" = -V_B (Delta R) / (2 R))$],
  [2 (twee opamps)], [knoop boven sensor op $0 "V"$ (*virtual earth*), dus $I = V_B \/ R$, plus versterking], [$display(V_"OUT" = -V_B / 2 (Delta R) / R (1 + R_2 / R_1))$],
)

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
  caption: [Lineariserende brugschakelingen met 1 en 2 opamps],
  label: <fig:L16-lineariserend>,
)

== Bekabeling <sec:sc-bekabeling>

Elke draad heeft een weerstand $R_"lead"$ die verandert met de temperatuur, zodat wegijken maar tijdelijk helpt. Naargelang de gewenste nauwkeurigheid kies je twee, drie of vier draden (@fig:L16-draden).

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
  caption: [Volle lijn voert stroom, stippellijn is stroomloos (geen spanningsval over $R_"lead"$)],
  label: <fig:L16-draden>,
)

De tabel toont de fout in procent volle schaal (*FS*) voor een rekstrook van $350 thin Omega$ ($R_"lead" = 10.5 thin Omega$, $+10 degree "C"$). *Offsetfout* verschuift de nulwaarde, *gain error* verandert de helling.

#block(breakable: false, table(
  columns: (auto, 1.3fr, auto, auto),
  align: (left, left, center, center),
  table.header([*Methode*], [*Idee*], [*Offsetfout*], [*Gain error*]),
  [*2 draden*], [alle draadweerstand bij sensor], [$+23 %$], [$-0.26 %$],
  [*3 draden*], [draadweerstand verdeeld over twee armen], [$0 %$], [$-0.08 %$],
  [*4 draden (Kelvin)*], [stroomloze meetdraden], [$0 %$], [$0 %$],
))

=== Twee en drie draden <sec:sc-2draad>

Bij *twee draden* (@fig:L16-twee-draad) zitten beide $R_"lead"$ in de sensorarm. Een vaste weerstand $R_"comp" = 21 thin Omega$ herstelt het evenwicht bij $25 degree "C"$, maar bij opwarming blijft de offsetfout bestaan.

#figure(
  image("assets/L16-twee-draad.png", width: 10.5cm),
  caption: [Tweedraadsmeting: beide $R_"lead"$ in de sensorarm],
  label: <fig:L16-twee-draad>,
)

Bij *drie draden* (@fig:L16-drie-draad) zit één stroomdraad in de sensorarm en één in de arm erboven, zodat gelijke opwarming de offset opheft. Door de derde meetdraad loopt geen stroom ($I = 0$), waardoor zijn kabelweerstand niet meetelt. Een kleine gain error blijft, omdat $R_"lead"$ in serie staat met sensor $R_s$.

#figure(
  image("assets/L16-drie-draad.png", width: 10.5cm),
  caption: [Driedraadsmeting: derde meetdraad met $I = 0$],
  label: <fig:L16-drie-draad>,
)

=== Vier draden (Kelvin) <sec:sc-4draad>

Bij vier draden voeren twee *FORCE*-draden de stroom en meten twee stroomloze *SENSE*-draden de spanning, zodat het kabelverlies wegvalt (@sec:kabelweerstand). Vier draden elimineren alleen de kabelweerstand, niet de eigenopwarming (*self-heating*).

Bij een brug (@fig:L16-vier-draad) sturen twee opamps de FORCE-draden bij op basis van de SENSE-spanning, waardoor het verlies over $R_"lead"$ wegvalt. Samen met de twee draden voor $V_o$ vormt dat een *6-lead brug*.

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

Een *filter* vóór de ADC laat gewenste signaalfrequenties door en verzwakt de rest. Zo onderdruk je ruis en interferentie en voorkom je aliasing (@ch:sampling).

=== Ruis en interferentie <sec:sc-ruis>

De *PSD* (*power spectral density*) $S(f)$ is de vermogensspectraaldichtheid en toont hoeveel signaalvermogen rond elke frequentie $f$ zit (@fig:L16-ruis).

*Ruis* is willekeurig en ligt uitgesmeerd over een breed frequentiegebied (@fig:L16-ruis):
- *witte ruis* (*white noise*): constante dichtheid $S(f) = k$
- *roze ruis* (*pink noise*): neemt af als $S(f) = 1 \/ f$
- *bruine ruis* (*brown noise*): neemt sneller af als $S(f) = 1 \/ f^2$

#figure(
  image("assets/L16-ruis.png", width: 10cm),
  caption: [Witte, roze en bruine ruis],
  label: <fig:L16-ruis>,
)

*Interferentie* geeft een scherpe piek op een vaste frequentie. In @fig:L16-interferentie ligt het nuttige signaal onder $6 "Hz"$, terwijl verkeer, het net ($50$ en $100 "Hz"$) en Optitrack-camera's ($120 "Hz"$) stoorpieken geven.

#figure(
  image("assets/L16-interferentie.png", width: 9.5cm),
  caption: [Interferentie in een spectrum],
  label: <fig:L16-interferentie>,
)

=== Anti-aliasing <sec:sc-antialiasing>

Een ADC neemt $f_s$ keer per seconde één *sample*. Om een sinus te herkennen heb je meer dan twee samples per periode nodig. De hoogste signaalfrequentie $f_"max"$ moet dus onder de *Nyquist-frequentie* $f_s \/ 2$ blijven:

$ f_"max" < f_s / 2 $

met:
- $f_"max"$ --- hoogste signaalfrequentie [Hz]
- $f_s$ --- sampling frequency [Hz]

Een sneller signaal valt samen met een tragere sinus, wat *aliasing* heet (@ch:sampling). In @fig:L16-alias meet een ADC bij $f_s = 1000 "Hz"$ een $900 "Hz"$-sinus als $100 "Hz"$.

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
  caption: [Aliasing van $900 "Hz"$ naar $100 "Hz"$ bij $f_s = 1000 "Hz"$],
  label: <fig:L16-alias>,
)

Aliasing ontstaat bij het samplen zelf en is achteraf niet meer van een echt laagfrequent signaal te onderscheiden. Daarom staat een *anti-aliasingfilter* (laagdoorlaatfilter) altijd *vóór* de ADC (@fig:L16-anti-aliasing). Het verwijdert alle frequenties buiten $[-f_s \/ 2, +f_s \/ 2]$, zodat de spectrale kopieën rond elk veelvoud van $f_s$ niet overlappen.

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

Een ideaal laagdoorlaatfilter met een steile afsnede bestaat fysisch niet. Echte filters, zoals een eenvoudig RC-filter of een steiler Chebyshev-filter, laten boven de afsnijfrequentie nog frequenties door. Daarom kies je $f_s$ in de praktijk drie tot vijf keer hoger dan $f_"max"$. Houd er ook rekening mee dat elk echt filter in real time een kleine vertraging veroorzaakt.

=== Een filter kiezen <sec:sc-filterkeuze>

Je kiest een filter in vier stappen:
+ Bepaal de PSD (*power spectral density*, @sec:sc-ruis) van het signaal.
+ Leg vast welke frequenties weg moeten.
+ Kies het type filter (@fig:L16-filtertypes).
+ Bepaal afsnijfrequentie en doorlaatband (*passband*).

De vier basistypes zijn:
- *low pass* (laagdoorlaat): laat lage frequenties door
- *high pass* (hoogdoorlaat): laat hoge frequenties door
- *band pass* (banddoorlaat): laat één frequentieband door
- *notch*: verwijdert één smalle frequentieband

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

De *transferfunctie* $H(s)$ is de verhouding van uitgang tot ingang. Met $s = j omega$ ($omega = 2 pi f$) geeft $|H(j omega)|$ de amplituderespons en $angle H(j omega)$ de faserespons. Het *bodediagram* zet beide uit tegen een logaritmische frequentie-as, met $|H|_"dB"$ in decibel:

$ |H|_"dB" = 20 log_10 |H(j omega)| $

met:
- $|H|_"dB"$ --- versterking [dB]
- $H(j omega)$ --- complexe transferfunctie [-]

Een piek in het bodediagram heet *resonantie* en komt pas voor vanaf een tweede-ordesysteem. Een eerste-orde laagdoorlaatfilter heeft drie gebieden, gescheiden door twee frequenties (@fig:L16-bode, @fig:L16-bode-amp):

- *Passband region:* signaal gaat door met hoogstens kleine *passband attenuation*.
- *Afsnijfrequentie* $f_c$ (*passband frequency*): versterking zakt $3 "dB"$ naar $0.707 V_"in"$ uitgangsspanning.
- *Transition region:* tussen $f_c$ en *stopband frequency* daalt de versterking met $-20 "dB/decade"$.
- *Stopband region:* vanaf de *stopband frequency*, met minstens de *stopband attenuation*.

De faserespons (@fig:L16-bode-fase) daalt van $0 degree$ bij $0.1 f_c$, over $-45 degree$ bij $f_c$, naar $-90 degree$ bij $10 f_c$ ($-45 degree$/decade).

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

Een sensor hangt vaak aan een machine met hoge spanningen of een andere ground dan de computer. Een rechtstreekse draad kan dan de elektronica beschadigen of een gebruiker in gevaar brengen.

*Galvanische isolatie* koppelt twee schakelingen zonder geleidende draad (@fig:L16-isolatie). Ze laat meetinformatie door, maar blokkeert overspanningen en *ground loops* (stromen tussen verschillende grounds) om mens en machine te beschermen. Zonder vereffeningsstroom blijven grounding en kabelafscherming in elk netwerk apart werken.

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
    *Capacitieve isolatie* moduleert het signaal, stuurt het over een condensator en demoduleert het weer.
    - snel, compact, efficiënt en lage vertraging (*low latency*)
    - voor kleine, laagvermogen signalen (*small signal isolation*)
    - gebruik: DC-DC-omzetters (SMPS), digitale bussen (RS-485, I2C, SPI, CAN), sturing naar actuator
  ],
  figure(
    image("assets/L16-isolatie-cap.png", width: 100%),
    label: <fig:L16-isolatie-cap>,
  ),
))

#block(breakable: false, grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    *Optische isolatie* stuurt licht van een infrarood-LED naar een fotodiode of fototransistor.

    *Voordelen:*
    - snel, compact en groot spanningsbereik
    - goede CMRR bij lage en middelhoge frequenties

    *Nadelen:*
    - *beperkte analoge bandbreedte* (t.o.v. capacitief en inductief)

    Gebruik: voedingsfeedback, trage digitale communicatie, motoraandrijvingen, veiligheid.
  ],
  figure(
    image("assets/L16-isolatie-opt.png", width: 85%),
    label: <fig:L16-isolatie-opt>,
  ),
))

#block(breakable: false, grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    *Inductieve isolatie* koppelt twee spoelen magnetisch, zoals een transformator.
    - hoge isolatiespanning ($> 1 "kV"$) en piekbeveiliging
    - goede CMRR en blokkeert elektromagnetische storing (EMI)
    - efficiënte energieoverdracht
    - gebruik: voedingen, industriële netwerken (RS-485, ethernet), communicatiesystemen
  ],
  figure(
    image("assets/L16-isolatie-ind.png", width: 100%),
    label: <fig:L16-isolatie-ind>,
  ),
))

#examenbox[Voor een hoogfrequent, laagvermogen analoog signaal met minimale vertraging kies je *capacitieve* isolatie (optisch heeft een beperkte analoge bandbreedte). Oefenvraag: zie @sec:ex-mc-sc.]

== Transmitters <sec:sc-transmitters>

Staat een sensor ver van de controller, dan vervormt een kleine spanning onderweg. Een *transmitter* zet het sensorsignaal om in een storingsongevoelig standaardsignaal (@fig:L16-transmitter). De controller vergelijkt die *process variable* met het *set point* (de gewenste waarde) en stuurt de actuator bij.

#figure(
  image("assets/L16-transmitter.png", width: 9.5cm),
  caption: [Signaalketen met transmitter],
  label: <fig:L16-transmitter>,
)

=== 4--20 mA stroomlus en smart transmitter (HART) <sec:sc-4-20>

De transmitter stuurt een stroom tussen $4$ en $20 "mA"$ (@fig:L16-transmitter-draden), omdat stroom overal in de lus gelijk blijft en ongevoelig is voor kabelweerstand. De laagste meetwaarde is $4 "mA"$ (*live zero*), zodat $0 "mA"$ meteen een gebroken draad meldt.

De stroom $I$ loopt lineair met grootheid $x$ tussen $x_"min"$ en $x_"max"$:

$ x = x_"min" + (I - I_"min") / (I_"max" - I_"min") (x_"max" - x_"min") $

met:
- $x$ --- gemeten fysische waarde [eenheid van $x$]
- $I$ --- gemeten stroom ($4$ tot $20 "mA"$) [mA]

Over een meetweerstand van $250 thin Omega$ geeft $4$--$20 "mA"$ precies $1$--$5 "V"$ voor de ADC (@sec:ex-mc-sc). Een *tweedraadstransmitter* voedt zichzelf uit die $4 "mA"$, terwijl een *vierdraadstransmitter* aparte voedingsdraden heeft. Een *smart transmitter* (@fig:L16-smart) stuurt bovenop die stroomlus ook digitale diagnosegegevens via *HART*.

#figure(
  image("assets/L16-transmitter-draden.png", width: 9.5cm),
  caption: [Vier- en tweedraadstransmitter],
  label: <fig:L16-transmitter-draden>,
)

#figure(
  image("assets/L16-smart.png", width: 8.5cm),
  caption: [Smart transmitter met HART],
  label: <fig:L16-smart>,
)

=== Voorbeeld: Pt100-transmitter <sec:sc-voorbeeld>

Een tweedraads Pt100-transmitter (@fig:L16-voorbeeld) stuurt een constante stroom $I_c$ door de Pt100, waardoor een sensorspanning ontstaat. Na *EMC*-beveiliging (tegen elektromagnetische storing) digitaliseren een multiplexer (MUX) en ADC die spanning. Daarna lineariseert een microcontroller en zet een DAC het resultaat om naar een $4$--$20 "mA"$-stroom. Breekt de sensor, dan valt de stroom buiten dat bereik, zodat de PLC alarm geeft.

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
