#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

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

== Waarover gaat dit hoofdstuk? <sec:sc-types>

Een sensor geeft een analoge spanning, maar een computer rekent alleen met getallen. De *ADC* (analog-to-digital converter, @ch:adc) doet die omzetting. Hij vergelijkt de ingangsspanning $V_"in"$ met een vaste, gekende spanning: de *referentiespanning* $V_"ref"$. Het getal dat eruit komt zegt dus welk deel van $V_"ref"$ je meet.

Een ADC met $N$ bits verdeelt zijn bereik, hier van $0$ tot $V_"ref"$, in $2^N$ gelijke stappen. Eén stap (1 LSB) is de kleinste verandering die hij ziet:

$ q = V_"ref" / 2^N $

met:
- $q$ --- stapgrootte of resolutie [V]
- $V_"ref"$ --- referentiespanning van de ADC [V]
- $N$ --- aantal bits [-]

Een ADC van 10 bit met $V_"ref" = 5 "V"$ heeft stappen van

$ q = (5 "V") / 2^10 approx 4.9 "mV" $

Een brug geeft vaak maar enkele mV. Zonder versterking is dat ongeveer één stap, dus je ziet bijna niets. *Signal conditioning* is alles tussen de sensor en de ADC dat dit oplost: het signaal opwekken, groter maken en zuiver houden.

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

Dit hoofdstuk volgt die keten:

- de sensor voeden: excitatie (@sec:sc-excitatie) en AC-excitatie (@sec:sc-ac)
- het signaal groter maken: versterking (@sec:sc-versterking)
- fouten van de kabels vermijden: bekabeling (@sec:sc-bekabeling)
- ruis wegnemen: filtering (@sec:sc-filtering)
- schakelingen elektrisch scheiden: galvanische isolatie (@sec:sc-isolatie)
- het signaal over lange afstand versturen: transmitters (@sec:sc-transmitters)

== Excitatie: bron en brug <sec:sc-excitatie>

Bij een RTD of rekstrook verandert alleen de weerstand. Zo'n sensor geeft zelf geen spanning (in deze cursus een *actieve sensor*, @sec:passief-vs-actief), en een ADC kan geen weerstand meten. Je zet er daarom een bron op, de *excitatie*, zodat de weerstandsverandering een spanning wordt.

Deze sectie beantwoordt twee vragen:

+ Welke bron gebruik je, een spanningsbron of een stroombron?
+ Hoe haal je de ongewenste offset uit de meting?

=== Spanningsbron of stroombron <sec:sc-bron>

*Eén sensorweerstand* kan je voeden met een constante stroombron $I$. De spanning volgt dan uit de wet van Ohm en verandert lineair mee met $Delta R$:

$ V_"OUT" = I (R + Delta R) $

De stroom warmt de sensor zelf op (self-heating). Daarom kan je de stroom in korte pulsen sturen, met pulsbreedte $T_w$ en periode $T$. De gemiddelde stroom blijft dan laag:

$ I_"gem" = I T_w / T $

*Een Wheatstonebrug* (@sec:wheatstonebrug) kan je voeden met een spanningsbron $V_B$ of een stroombron $I_B$. Er zijn vier opstellingen (@sec:brugtypes):

- A: één element verandert ($+Delta R$)
- B: twee overstaande elementen veranderen (beide $+Delta R$)
- C: twee elementen in dezelfde tak veranderen ($+Delta R$ en $-Delta R$)
- D: alle vier de elementen veranderen

#figure(
  vier-bruggen,
  caption: [De vier opstellingen, gevoed met $V_B$ of $I_B$],
  label: <fig:L16-brug-spanning>,
)

De tabel geeft per opstelling de uitgangsspanning $V_o$ en de lineariteitsfout:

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

Een fout van $0.5 %\/%$ betekent dat de lineariteitsfout $0.5 %$ is per $1 %$ weerstandsverandering $Delta R \/ R$. De fout ontstaat wanneer $Delta R$ in de noemer van $V_o$ blijft staan:

- *C en D*: in elke tak stijgt de ene weerstand evenveel als de andere daalt. De totale weerstand per tak blijft $2R$, dus beide bronnen geven een lineaire uitgang.
- *B*: elke tak gaat van $2R$ naar $2R + Delta R$. Met een spanningsbron daalt daardoor de stroom per tak, wat niet lineair is. Een stroombron blijft elke tak $I_B \/ 2$ geven, omdat beide takken gelijk zijn. De uitgang is dan exact lineair.
- *A*: maar één tak verandert, dus ook met een stroombron verschuift de stroomverdeling een beetje. De fout halveert wel, van $0.5 %\/%$ naar $0.25 %\/%$.

=== AC-excitatie <sec:sc-ac>

*Probleem.* De brug geeft maar enkele mV. Onderweg komt daar een kleine vaste DC-spanning bij, de offset $E_"OS"$, van de opamps en van soldeer- en klemverbindingen (thermospanningen, Seebeck-effect). Je meet dus de som $V_o + E_"OS"$ en weet niet welk deel van de sensor komt.

*Oplossing.* Meet twee keer en wissel tussendoor plus en min van de brugvoeding om. Het signaal $V_o$ wordt dan negatief, want het komt van de voeding. De offset $E_"OS"$ blijft gelijk, want die komt niet van de voeding.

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

Trek de tweede meting af van de eerste. De offset staat in beide en valt dus weg:

$ M_1 - M_2 = 2 V_o $

In het voorbeeld is $M_1 - M_2 = 4 "mV"$, dus $V_o = 2 "mV"$. De voeding wisselt zo voortdurend van teken, vandaar de naam *AC-excitatie*.

== Versterking <sec:sc-versterking>

De brug geeft nu een spanning, maar die is maar enkele mV. De ADC heeft stappen van dezelfde grootte, dus je moet het signaal eerst versterken. Dat gaat in stappen:

+ de verschilversterker, die het signaal van de brug versterkt
+ CMRR, de maat voor hoe goed hij ongewenste spanning negeert
+ de instrumentatieversterker, de betere versie
+ versterken en tegelijk lineair maken

=== Verschilversterker <sec:sc-verschil>

Een brug heeft twee uitgangsdraden, en geen van beide ligt aan massa. Het signaal is het *verschil* tussen die twee spanningen. Een *verschilversterker* versterkt precies dat verschil tussen zijn ingangen $V_1$ en $V_2$. Hij wordt ook gebruikt om differentiële signalen te ontvangen, zoals bij USB en CAN.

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
  caption: [Verschilversterker met opamp],
  label: <fig:L16-verschilversterker>,
)

=== Common mode en CMRR <sec:sc-cmrr>

De twee uitgangen van een brug liggen allebei rond de helft van de voeding. Bij $V_B = 10 "V"$ is dat bijvoorbeeld:

$ V_1 = 5.0025 "V" quad V_2 = 4.9975 "V" $

Die twee spanningen bestaan uit twee delen:

- het *verschil* $V_1 - V_2 = 5 "mV"$: dit is je meetsignaal
- het *gemeenschappelijke deel* van $5 "V"$ op beide draden: de *common-modespanning* $V_(c m)$, die niets over de sensor zegt

Je wilt het verschil versterken en $V_(c m)$ negeren. Ook ruis die op beide draden even sterk binnenkomt, hoort bij $V_(c m)$. Een echte versterker laat toch een beetje van $V_(c m)$ door. Hij heeft dus twee versterkingen, $A_(d m)$ voor het verschil en $A_(c m)$ voor het gemeenschappelijke deel:

$ V_"out" = A_(d m) (V_1 - V_2) + A_(c m) V_(c m) $

Met $A_(d m) = 1000$ en $A_(c m) = 0.01$ wordt dat:

$ V_"out" = 1000 dot 5 "mV" + 0.01 dot 5 "V" = 5 "V" + 50 "mV" $

De $5 "V"$ is signaal, de $50 "mV"$ is fout. De *CMRR* (common mode rejection ratio) zegt hoeveel keer sterker de versterker het verschil versterkt dan het gemeenschappelijke deel. Hier is dat $100 thin 000$ keer, of $100 "dB"$:

#frm(
  "CMRR",
  $"CMRR" = abs(A_(d m) / A_(c m)), quad "CMRR"_"dB" = 20 log_10 abs(A_(d m) / A_(c m))$,
  [Hoe groter de CMRR, hoe beter de versterker common mode onderdrukt.],
)

met:
- $A_(d m)$ --- differentiële versterking [-]
- $A_(c m)$ --- common-mode versterking [-]

Hoe hoger de CMRR, hoe kleiner de fout. Een ideale versterker heeft $A_(c m) = 0$ en dus een oneindige CMRR. In de praktijk:

- De CMRR hangt af van het ontwerp, met zijn opamps en weerstanden.
- De CMRR daalt bij hoge frequenties, onder meer omdat de twee ingangen niet dezelfde capaciteit hebben.
- Een datasheet geeft de CMRR bij één frequentie ($N$ dB bij $X$ Hz) of als grafiek.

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
  caption: [Common-modesignaal op beide ingangen],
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
  caption: [CMRR daalt met de frequentie door onvolkomenheden in de versterker],
) <fig:L16-cmrr-frequentie>

#examenvraag("oefenvraag E1", [Een instrumentatieversterker heeft een CMRR van $100 "dB"$. Het brugsignaal is $5 "mV"$ en er staat $2 "V"$ common-mode ruis op beide draden. Hoe groot is de fout aan de uitgang, uitgedrukt aan de ingang?],
  opties: ([$2 "mV"$], [$20 mu"V"$], [$200 mu"V"$], [$2 mu"V"$]),
  juist: "B",
)[De versterker geeft de common-modespanning CMRR keer zwakker door dan het nuttige signaal. De fout aan de ingang $V_"fout"$ is dus
  $ V_"fout" = V_(c m) / "CMRR" = V_(c m) / 10^("CMRR"_"dB" / 20) $
  Invullen geeft $V_"fout" = (2 "V") / 10^(100 / 20) = 20 mu"V"$. Vergeleken met het brugsignaal $V_"brug"$ is dat
  $ V_"fout" / V_"brug" = (20 mu"V") / (5 "mV") = 0.4 % $]

=== Instrumentatieversterker <sec:sc-inamp>

Een *instrumentatieversterker* (inamp) is een betere verschilversterker, gemaakt om een brug uit te lezen:

- hoge ingangsweerstand, dus hij belast de brug niet
- versterking (GAIN) nauwkeurig instelbaar met één weerstand $R_g$
- zeer goede CMRR
- nadelen: duurder en een niet-lineaire uitgang

De inamp vermenigvuldigt de brugspanning met GAIN. Bij een brug met één veranderend element is de uitgang:

$ V_"OUT" = V_B / 4 (Delta R) / (R + (Delta R) / 2) dot "GAIN" $

met:
- $V_B$ --- brugspanning [V]
- $R$ --- nominale brugweerstand [$Omega$]
- $Delta R$ --- weerstandsverandering van de sensor [$Omega$]
- GAIN --- versterking van de inamp [-]

De niet-lineariteit komt van de brug zelf, door de term $Delta R \/ 2$ in de noemer. De inamp vermenigvuldigt alleen, dus de fout blijft in de uitgang zitten.

#figure(
  image("assets/L16-inamp.png", width: 11cm),
  caption: [Instrumentatieversterker met brug en $R_g$],
  label: <fig:L16-inamp>,
)

#examenbox[Herken het schema van de instrumentatieversterker (@fig:L16-inamp). Je hoeft het op het examen niet uit het hoofd te tekenen.]

=== Versterken en lineariseren

Een brug met één actief element is niet lineair, omdat de stroom door de sensor mee verandert met $Delta R$. Neem je opamps *in* de brug op, dan blijft die stroom constant en wordt de uitgang exact lineair. Het nadeel is dat brug en versterker dan één geheel vormen.

Voor beide schakelingen (@fig:L16-lineariserend) gebruik je de ideale opampregels: er loopt geen stroom in de ingangen, en door de tegenkoppeling is $V^- = V^+$.

*Methode 1, één opamp.* De linkse spanningsdeler legt de plusingang vast:

$ V^+ = V_B / 2 $

Dus is ook $V^- = V_B \/ 2$. Over de bovenste weerstand $R$ rechts staat daardoor altijd $V_B \/ 2$, wat een constante stroom $I$ geeft:

$ I = V_B / (2 R) $

Die stroom loopt verder door de sensor naar de uitgang:

$ V_"OUT" = V_B / 2 - I (R + Delta R) = -V_B (Delta R) / (2 R) $

*Methode 2, twee opamps.* De linkse opamp houdt de knoop onder de sensor op $0 "V"$ (virtuele massa). Door de sensor loopt dus een constante stroom:

$ I = V_B / R $

De uitgang van de linkse opamp wordt daardoor:

$ V_("out",L) = -I (R + Delta R) = -V_B (R + Delta R) / R $

Rechts staan twee gelijke weerstanden tussen $V_B$ en $V_("out",L)$. De plusingang van de rechtse opamp krijgt het gemiddelde van die twee:

$ V^+ = (V_B + V_("out",L)) / 2 = -V_B (Delta R) / (2 R) $

De rechtse opamp is een niet-inverterende versterker met versterking $1 + R_2 \/ R_1$:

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
  caption: [Versterken en lineariseren in een geïntegreerd systeem],
  label: <fig:L16-lineariserend>,
)

== Bekabeling <sec:sc-bekabeling>

Een sensor op afstand hangt aan lange draden. Die draden hebben zelf een weerstand $R_"lead"$, die verandert met de temperatuur. De brug kan dat niet onderscheiden van een verandering van de sensor.

De tabel geeft de fout voor een rekstrook van $350 thin Omega$ met $R_"lead" = 10.5 thin Omega$, als de draden $10 degree "C"$ warmer worden. De *offsetfout* verschuift de nulwaarde, de *gain error* verandert de helling van de meting.

#block(breakable: false, table(
  columns: (auto, 1.3fr, auto, auto),
  align: (left, left, center, center),
  table.header([*Methode*], [*Werking*], [*Offsetfout*], [*Gain error*]),
  [*2 draden*], [beide draden in dezelfde brugarm als de sensor], [$+23 %$], [$-0.26 %$],
  [*3 draden*], [één draad in elk van twee aangrenzende armen, derde draad zonder stroom], [$0 %$], [$-0.08 %$],
  [*4 draden (Kelvin)*], [aparte draden voor stroom (FORCE) en voor spanning meten (SENSE)], [$0 %$], [$0 %$],
))

=== Twee en drie draden <sec:sc-2draad>

*Twee draden* (@fig:L16-twee-draad). Beide draden staan in serie met de sensor, in dezelfde brugarm. Een compensatieweerstand $R_"comp"$ in de arm ernaast heft hun weerstand op, maar alleen bij de begintemperatuur. Worden de draden warmer, dan stijgt enkel de weerstand van de sensorarm. Dat geeft een grote offsetfout en een kleine gain error.

*Drie draden* (@fig:L16-drie-draad). De derde draad dient alleen om de spanning aan de sensor te meten. De versterkeringang is hoogohmig, dus door die draad loopt geen stroom en valt er geen spanning over. De twee andere draden zitten nu in twee *aangrenzende* brugarmen. Ze warmen even veel op, dus hun veranderingen heffen elkaar op en de offsetfout verdwijnt. Er blijft een kleine gain error, omdat $R_"lead"$ nog in serie staat met de sensor.

#grid(
  columns: (1fr, 1fr),
  gutter: 0.8em,
  align: horizon,
  figure(
    image("assets/L16-twee-draad.png", width: 100%),
    caption: [Twee draden: grote offset- en gain-fout bij temperatuurverandering],
    label: <fig:L16-twee-draad>,
  ),
  figure(
    image("assets/L16-drie-draad.png", width: 100%),
    caption: [Drie draden: offset valt weg, kleine gain-fout blijft],
    label: <fig:L16-drie-draad>,
  ),
)

=== Vier draden (Kelvin) <sec:sc-4draad>

Bij de vierdraadsmeting stuur je de stroom door andere draden dan die waarmee je de spanning meet (voor één weerstand: @sec:kabelweerstand). Zo doet het spanningsverlies in de stroomdraden niet mee.

Bij een brug (@fig:L16-vier-draad):

- De *FORCE*-draden voeren de voedingsstroom.
- De *SENSE*-draden meten, zonder stroom, welke spanning echt op de brug staat.
- Opamps verhogen de FORCE-spanning tot de brug exact $V_B$ krijgt.

Met de twee draden voor $V_o$ erbij is dit een *6-lead brug*, zonder fout door de kabelweerstand.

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

Ook na het versterken zit er nog ruis en storing op het signaal. Die wil je wegnemen voordat de ADC meet. Daarvoor moet je eerst weten welke storing er is, en dan kies je een filter.

Een *filter* laat de frequenties van het signaal door en verzwakt de rest. Zo onderdruk je ruis en interferentie en voorkom je aliasing.

=== Ruis en interferentie <sec:sc-ruis>

Er zijn twee soorten stoorsignalen. Je herkent ze in de *PSD* (power spectral density, vermogensspectraaldichtheid) $S(f)$. Dat is een grafiek die toont hoeveel vermogen van het signaal rond elke frequentie $f$ zit.

*Ruis* is willekeurig en uitgesmeerd over een breed frequentiegebied. Er zijn drie soorten:

- witte ruis: $S(f) = k$ (constante)
- roze ruis: $S(f) = 1 \/ f$
- bruine ruis: $S(f) = 1 \/ f^2$

*Interferentie* is een stoorsignaal van één bepaalde bron. Zo'n bron werkt op een vaste frequentie of een smalle band, en geeft daarom een piek in het spectrum. Aan de frequentie van de piek kan je de bron vaak herkennen.

@fig:L16-interferentie toont als voorbeeld het spectrum van een meting in een lab met een proefpersoon. Alles wat je niet wilde meten maar toch in het signaal zit, zie je daar terug:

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

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L16-ruis.png", width: 100%),
    caption: [Witte, roze en bruine ruis],
    label: <fig:L16-ruis>,
  ),
  figure(
    image("assets/L16-interferentie.png", width: 100%),
    caption: [Interferentie in een spectrum],
    label: <fig:L16-interferentie>,
  ),
)

=== Anti-aliasing <sec:sc-antialiasing>

Bij het samplen met sampling frequency $f_s$ herhaalt het spectrum zich rond elk veelvoud van $f_s$. Zitten er frequenties boven $f_s \/ 2$ in het signaal, dan overlappen die kopieën en kan je ze niet meer scheiden (*aliasing*, @sec:nyquist en @sec:aliasing).

Een *anti-aliasingfilter* is een laagdoorlaatfilter dat alles boven $f_s \/ 2$ wegneemt. Het staat vóór de sampler, want na het samplen is het te laat.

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
  caption: [Laagdoorlaatfilter vóór de sampler en quantizer],
  label: <fig:L16-anti-aliasing>,
)

=== Een filter kiezen <sec:sc-filterkeuze>

Je moet eerst weten waar de nuttige en de storende frequenties zitten:

+ Meet het signaal en bepaal zijn PSD (power spectral density, @sec:sc-ruis). Zo zie je op welke frequenties het vermogen zit.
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
  caption: [Laagdoorlaat, hoogdoorlaat, banddoorlaat en notch],
  label: <fig:L16-filtertypes>,
)

=== Bodediagram <sec:sc-bode>

Een filter beschrijf je met zijn *transferfunctie* $H(s)$: uitgang gedeeld door ingang, in het Laplace-domein. Vul je $s = j omega$ in (met $omega = 2 pi f$), dan krijg je per frequentie een complex getal:

- de grootte $|H(j omega)|$ zegt hoeveel een sinus versterkt of verzwakt wordt (amplitude response)
- de hoek $angle H(j omega)$ zegt hoeveel die sinus in fase verschuift (phase response)

Het *bodediagram* tekent beide tegen een logaritmische frequentie-as, met de versterking in dB:

$ |H|_"dB" = 20 log_10 |H(j omega)| $

Voor DAQ moet je het diagram kunnen lezen. Hoe je het opstelt, zie je in Systeem- en regeltechniek.

Een piek in de amplitude heet *resonantie*: rond die frequentie wordt de ingang extra versterkt. Dat kan vanaf een tweede-orde systeem, niet bij een eerste-orde filter.

Bij een eerste-orde laagdoorlaatfilter lees je van links naar rechts (@fig:L16-bode-amp):

- *passband region*: het signaal gaat bijna onverzwakt door
- *afsnijfrequentie* $f_c$ (passband frequency): de versterking is $3 "dB"$ gedaald, de uitgang is nog $0.707 V_"in"$
- *transition region*: daling van $-20 "dB/decade"$
- *stopband region*: begint bij de stopband frequency, waar de stopband attenuation bereikt is

De fase (@fig:L16-bode-fase) daalt met $-45 degree$ per decade: $0 degree$ bij $0.1 f_c$, $-45 degree$ bij $f_c$ en $-90 degree$ bij $10 f_c$.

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

De sensor hangt vaak aan een machine met hoge spanningen of een andere massa dan de computer. Een rechtstreekse draad kan dan de elektronica beschadigen of een gebruiker in gevaar brengen.

*Galvanische isolatie* verbindt twee schakelingen zonder geleidende draad ertussen. Het signaal steekt over met licht, met een transformator of via een condensator. De informatie komt aan, maar een overspanning of een stroom tussen twee verschillende massa's (aardlus) niet. Dat beschermt mens en machine. Een transformator kan zo ook vermogen overdragen. Meer hierover in Ontwerp van een industriële sturing (OIS).

#figure(
  image("assets/L16-isolatie.png", width: 9cm),
  caption: [Galvanische isolatie in een USB-hub],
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
    caption: [Capacitief],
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
    caption: [Optisch],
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
    caption: [Inductief],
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

In een fabriek staat de sensor soms ver van de controller. Een klein spanningssignaal raakt onderweg vervormd, dus je hebt een robuustere manier nodig om de meting te versturen.

Een *transmitter* zet het sensorsignaal om in een industrieel standaardsignaal en stuurt dat naar de controller. De gemeten waarde heet de *process variable*. De controller vergelijkt die met het *set point* (de gewenste waarde) en stuurt de actuator bij.

=== 4--20 mA stroomlus en smart transmitter (HART) <sec:sc-4-20>

De transmitter stuurt de meting als een stroom tussen $4$ en $20 "mA"$:

- *Stroom in plaats van spanning:* de stroom is overal in de lus gelijk, dus de kabelweerstand verstoort het signaal niet.
- *Live zero:* de laagste meetwaarde is $4 "mA"$. Meet je $0 "mA"$, dan is de kabel gebroken.
- *Tweedraadstransmitter:* de elektronica haalt haar voeding uit die $4 "mA"$, over dezelfde twee draden.
- *Vierdraadstransmitter:* heeft aparte voedingsdraden.

Een *smart transmitter* stuurt over dezelfde lus ook digitale gegevens (tag, kalibratie, diagnose) met het *HART*-protocol.

#grid(
  columns: (1fr, 1fr),
  gutter: 0.9em,
  align: horizon,
  figure(
    image("assets/L16-transmitter.png", width: 98%),
    caption: [Regelkring met transmitter],
    label: <fig:L16-transmitter>,
  ),
  figure(
    image("assets/L16-transmitter-draden.png", width: 98%),
    caption: [Vier- en tweedraadstransmitter],
    label: <fig:L16-transmitter-draden>,
  ),
)

#figure(
  image("assets/L16-smart.png", width: 8.5cm),
  caption: [Smart transmitter met HART],
  label: <fig:L16-smart>,
)

=== Voorbeeld: Pt100-transmitter <sec:sc-voorbeeld>

Een tweedraads Pt100-transmitter (@fig:L16-voorbeeld) doet dit:

+ De sensor (2-, 3- of 4-draads, $-200$ tot $850 degree "C"$) krijgt een constante stroom $I_c$.
+ Een ADC maakt de spanning digitaal.
+ Een microcontroller lineariseert de waarde.
+ Een DAC en stroombron maken er een stroom van $4$ tot $20 "mA"$ van.

Breekt de sensor, dan gaat de stroom buiten dat bereik, zodat de PLC alarm kan geven.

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
