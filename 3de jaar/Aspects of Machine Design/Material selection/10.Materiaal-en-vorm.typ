#import "../../../school-template.typ": *

#let uitw(v) = text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar #v)]

= Selection of material and shape <ch:vorm>

== When does shape matter? <sec:belastingswijze>

In @ch:basis lag de vorm van de doorsnede vast en koos je enkel het materiaal. Je kunt de massa nog verder verlagen door ook de *shape* te kiezen: de vorm van de doorsnede, niet haar grootte. Twee balken van hetzelfde materiaal met dezelfde oppervlakte $A$ wegen per meter evenveel, maar een I-profiel buigt veel minder door dan een volle staaf. Of de shape telt, hangt af van de belasting (@fig:belastingswijze).

#figure(
  image("assets/S10-belastingswijze.png", width: 85%),
  caption: [Loading modes: bij tension telt enkel de oppervlakte $A$, bij bending, torsion en buckling ook de shape.],
) <fig:belastingswijze>

- *Tension:* de shape telt niet. De spanning $sigma = F\/A$ is overal gelijk, dus enkel $A$ telt.
- *Bending en torsion:* de shape telt. Materiaal ver van de neutral axis (bij torsion: ver van de torsieas) draagt meer bij aan stiffness en strength. Een holle doorsnede presteert daarom beter met dezelfde massa.
- *Compression:* de shape telt enkel als de staaf kan bucklen. Bij crushing is $sigma = F\/A$, zoals bij tension. In de kritische last voor buckling $F_c$ staat wel het second moment of area $I$, en dat hangt van de shape af. Op het examen antwoorden veel studenten fout dat de shape bij compression nooit telt.

$ F_c = (n pi^2 E I_"min")/L^2 $

met $I_"min"$ de kleinste $I$ van de doorsnede [m⁴] en $n$ de inklemmingsfactor [-], die van de uiteinden afhangt:
- één uiteinde ingeklemd, het andere vrij: $n = 1\/4$
- beide uiteinden scharnierend: $n = 1$
- één uiteinde ingeklemd, het andere scharnierend: $n = 9\/4$
- beide uiteinden ingeklemd: $n = 4$

Het formularium schrijft $n^2$ in plaats van $n$ en geeft daarom de waarden $1\/2$, $1$, $3\/2$ en $2$.

== Shape factors <sec:shape-factors>

Een shape factor $phi$ zegt hoeveel stijver of sterker een doorsnede is dan een *volle vierkante doorsnede met dezelfde oppervlakte $A$* en hetzelfde materiaal. Die referentie heeft $phi = 1$. Bij $phi = 10$ is de balk 10 keer stijver met dezelfde massa.

Voor stiffness in bending deel je de twee stiffnesses $S$ en $S_0$ door elkaar. Materiaal, lengte en belasting zijn gelijk, dus vallen $E$ en $L$ weg en blijft enkel $I$ over:
$ phi_B^e = S/S_0 = (E I)/(E I_0) = I/I_0 $
De referentie is een vierkant met zijde $b_0$ en $b_0^2 = A$:
$ I_0 = b_0^4/12 = A^2/12 $
$ phi_B^e = (12 I)/A^2 $

Het subscript geeft de belasting: $B$ voor bending, $T$ voor torsion. Het superscript geeft de eis: $e$ (elastic) voor stiffness, $f$ (failure) voor strength. De andere drie shape factors volgen op dezelfde manier, met $Z_0 = A^(3\/2)\/6$, $K_0 = "0,14" A^2$ en $Q_0 = A^(3\/2)\/"4,8"$ van het vierkant:

#table(
  columns: 3,
  align: (left, center, center),
  [], [*Elastic (stiffness)*], [*Failure (strength)*],
  [Bending], [$phi_B^e = (12 I)/A^2$], [$phi_B^f = (6 Z)/A^(3\/2)$],
  [Torsion], [$phi_T^e = ("7,14" K)/A^2$], [$phi_T^f = ("4,8" Q)/A^(3\/2)$],
)
met $I$ het second moment of area [m⁴], $Z = I\/y_m$ de section modulus [m³], $y_m$ de afstand van de neutral axis tot de buitenste vezel [m], $K$ het torsional moment of area [m⁴] en $Q = T\/tau$ de section modulus in torsion [m³], waarin $T$ het torsiemoment [Nm] en $tau$ de maximale schuifspanning [Pa] is. $I$, $Z$, $K$ en $Q$ van elke doorsnede staan in het formularium.

Een shape factor is dimensieloos en hangt enkel van de shape af, niet van de schaal. Een rechthoek van $1 times 4$ en een van $10 times 40$ hebben rechtopstaand allebei $phi_B^e = 4$. Leg je ze plat, dan is $phi_B^e = "0,25"$ en zijn ze slapper dan het vierkant.

#voorbeeld(title: "Thin tube and square box")[
  *Thin tube* met $r = 10 "mm"$ en $t = 1 "mm"$:
  $ I = pi r^3 t quad quad A = 2 pi r t $
  $ phi_B^e = (12 I)/A^2 = (3 r)/(pi t) = (3 dot 10)/(pi dot 1) = "9,55" $
  *Square box* van $100 times 100 "mm"$ met wanddikte $t = 5 "mm"$. De formules uit het formularium zijn de dunwandige benadering ($h, b >> t$). De exacte oppervlakte is $100^2 - 90^2 = 1900 "mm"^2$.
  $ A approx 2 t (h + b) = 2 dot 5 dot (100 + 100) = 2000 "mm"^2 $
  $ Z approx 1/3 h^2 t (1 + (3 b)/h) = 1/3 dot 100^2 dot 5 dot (1 + 3) = 66 thin 667 "mm"^3 $
  $ phi_B^f = (6 Z)/A^(3\/2) = (6 dot 66 thin 667)/2000^(3\/2) = "4,47" $
  Beide waarden zijn tegenover een vol vierkant. Tegenover een volle cilinder zijn ze 10 en 5,28, dus vermeld altijd je referentie.
]

Welke shapes bestaan, zie je op een chart van $I$ tegen $A$ (@fig:ia-chart). Herschrijf daarvoor de definitie van $phi_B^e$ en neem de logaritme:
$ I = (phi_B^e A^2)/12 $
$ log I = 2 log A + log(phi_B^e/12) $
Een lijn met constante $phi_B^e$ heeft dus *helling 2*. Hoe hoger de lijn, hoe efficiënter de shape. Vanaf het vierkant kun je die winst op twee manieren gebruiken:
- *Verticaal (rood):* dezelfde $A$ en dus dezelfde massa, maar 10 keer stijver.
- *Horizontaal (paars):* dezelfde $I$ en dus dezelfde stiffness, maar $sqrt(10) approx "3,2"$ keer minder oppervlakte en massa.

#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    // log-log: x = log10 A in [-4, -1] (2 cm per decade), y = log10 I in [-9.5, -2] (0.8 cm per decade)
    let X(a) = (a + 4) * 2
    let Y(i) = (i + 9.5) * 0.8
    // lijn phi = constant: log I = 2 log A + log(phi/12)
    let L(a, f) = 2 * a + calc.log(f / 12, base: 10)
    line((0, 0), (X(-0.9), 0), mark: (end: ">"))
    line((0, 0), (0, Y(-1.6)), mark: (end: ">"))
    for a in (-4, -3, -2, -1) {
      line((X(a), 0), (X(a), -0.08))
      content((X(a), -0.15), text(size: 8pt)[$10^(#a)$], anchor: "north")
    }
    for i in (-9, -7, -5, -3) {
      line((0, Y(i)), (-0.08, Y(i)))
      content((-0.15, Y(i)), text(size: 8pt)[$10^(#i)$], anchor: "east")
    }
    content((X(-0.9), -0.55), text(size: 9pt)[$A$ [m²]], anchor: "north-east")
    content((0.1, Y(-1.6)), text(size: 9pt)[$I$ [m⁴]], anchor: "south-west")
    for (f, col) in ((1, black), (10, schoolBlue), (100, gray)) {
      line((X(-4), Y(L(-4, f))), (X(-1.5), Y(L(-1.5, f))), stroke: (paint: col, thickness: 1pt))
      content((X(-1.5) + 0.1, Y(L(-1.5, f))), text(fill: col, size: 9pt)[$phi_B^e = #f$], anchor: "west")
    }
    // vierkant op phi = 1, pijlen naar phi = 10
    let S = (X(-2.5), Y(L(-2.5, 1)))
    line(S, (X(-2.5), Y(L(-2.5, 10))), stroke: (paint: schoolRed, thickness: 1.2pt), mark: (end: ">"))
    line(S, (X(-3), Y(L(-2.5, 1))), stroke: (paint: schoolPurple, thickness: 1.2pt), mark: (end: ">"))
    circle(S, radius: 0.07, fill: black, stroke: none)
    content((S.at(0) + 0.15, S.at(1) - 0.1), text(size: 9pt)[square], anchor: "north-west")
  }),
  caption: [Chart van $I$ tegen $A$ met lijnen van constante $phi_B^e$.],
) <fig:ia-chart>

== Limits to shape efficiency <sec:shape-limits>

Je kunt $phi$ niet onbeperkt verhogen, om twee redenen:
- *Manufacturing:* heel dunne of complexe doorsneden zijn moeilijk of te duur om te maken.
- *Local buckling:* een te dunne wand plooit voordat het materiaal zelf bezwijkt.

Local buckling is elastisch: de spanning waarbij een wand plooit, stijgt met $E$ en daalt als de wand dunner wordt. Je kunt de wand dus verdunnen tot die spanning gelijk is aan de failure strength $sigma_f$. Bij een hoge $E$ en een lage $sigma_f$ bereik je dat punt pas bij een heel dunne wand. Daarom heeft elk materiaal zijn eigen maximale shape factor:
$ phi_(B,"max")^e approx "2,3" (E/sigma_f)^(1\/2) quad quad phi_(B,"max")^f approx sqrt(phi_(B,"max")^e) $
met $E$ en $sigma_f$ in dezelfde eenheid. In de praktijk haal je deze waarden:

#table(
  columns: 5,
  [*Material*], [$phi_(B,"max")^e$], [$phi_(T,"max")^e$], [$phi_(B,"max")^f$], [$phi_(T,"max")^f$],
  [Structural steels], [65], [25], [13], [7],
  [6061 aluminium], [44], [31], [10], [8],
  [GFRP en CFRP], [39], [26], [9], [7],
  [Polymers], [12], [8], [5], [4],
  [Woods (solid sections)], [5], [1], [3], [1],
  [Elastomers], [< 6], [3], [–], [–],
)

Met ribs, webs en stiffeners stel je local buckling uit en kun je verder gaan dan die grens.

== Material indices with shape <sec:indices-vorm>

De afleiding verloopt zoals in @sec:mi. Het enige verschil is dat je $I$, $Z$, $K$ of $Q$ met de shape factor in functie van $A$ schrijft. Zo komt $phi$ in de index terecht.

#oefening(title: "Derivation: light, stiff beam in bending")[
  - *Objective:* minimale massa $m$
  - *Constraints:* bending stiffness $S$ en lengte $L$ gegeven
  - *Free:* $A$, shape en materiaal

  $ "OF:" quad m = A L rho $
  $ "CF:" quad S = (C_1 E I)/L^3 quad "met" quad I = (phi_B^e A^2)/12 quad => quad S = (C_1 E phi_B^e A^2)/(12 L^3) $
  $ arrow.l.r.double quad A = ((12 S L^3)/(C_1 phi_B^e E))^(1\/2) quad #uitw($A$) $
  $
    => quad m = underbrace(((12 S)/C_1)^(1\/2) L^(5\/2), "extensive") dot underbrace(rho/(phi_B^e E)^(1\/2), "intensive")
  $
  Hierin hangt $C_1$ enkel af van de belasting en de steunpunten. De massa is minimaal als je het omgekeerde van het intensive deel maximaliseert:
  $ M I^* = (phi_B^e E)^(1\/2)/rho $
]

Vul je voor vier materialen een haalbare shape factor in, dan verandert de ranking (tussen haakjes):

#table(
  columns: 6,
  [*Material*], [$rho$ [Mg/m³]], [$E$ [GPa]], [$phi_B^e$], [$E^(1\/2)\/rho$], [$(phi_B^e E)^(1\/2)\/rho$],
  [1020 steel], [7,85], [205], [20], [1,8 (4)], [8,2 (3)],
  [6061-T4 Al], [2,7], [70], [15], [3,1 (2)], [*12,0* (1)],
  [GFRP (isotropic)], [1,75], [28], [8], [3,0 (3)], [8,5 (2)],
  [Wood (oak)], [0,9], [13,5], [2], [*4,1* (1)], [5,8 (4)],
)

Zonder shape wint wood, met shape zakt het naar de laatste plaats. Wood haalt hier maar $phi_B^e = 2$ en een Al-profiel $phi_B^e = 15$. Met de maximale shape factors (steel 65, Al 44, GFRP 39, oak 8) is Al ook het lichtst en oak het zwaarst. De 8 geldt voor oak, terwijl de tabel in @sec:shape-limits 5 geeft voor woods (solid sections). Ook met die 5 blijft oak het zwaarst.

De andere indices volgen op dezelfde manier. Je maximaliseert ze allemaal:

#table(
  columns: 3,
  [*Loading*], [*Stiffness*], [*Strength*],
  [Bending], [$(phi_B^e E)^(1\/2)\/rho$], [$(phi_B^f sigma_f)^(2\/3)\/rho$],
  [Torsion], [$(phi_T^e G)^(1\/2)\/rho$], [$(phi_T^f tau_f)^(2\/3)\/rho$],
  [Compression], [$(phi_B^e E)^(1\/2)\/rho$ (buckling)], [$sigma_f\/rho$ (crushing, geen shape)],
)
met $G$ de shear modulus [Pa] en $tau_f approx sigma_f\/2$ de shear strength [Pa]. Minimaliseer je de kost in plaats van de massa, vervang dan $rho$ door $C_m rho$, met $C_m$ de prijs per kg.

*Torsion, stiffness.* De CF is de torsional stiffness $S_T$:
$ S_T = (K G)/L = (phi_T^e A^2 G)/("7,14" L) quad arrow.l.r.double quad A = (("7,14" S_T L)/(phi_T^e G))^(1\/2) quad #uitw($A$) $
$ m = A L rho = underbrace(("7,14" S_T)^(1\/2) L^(3\/2), "extensive") dot underbrace(rho/(phi_T^e G)^(1\/2), "intensive") $

*Bending, strength.* De CF is het faalmoment $M_f$:
$ M_f = Z sigma_f = (phi_B^f A^(3\/2))/6 sigma_f quad arrow.l.r.double quad A = ((6 M_f)/(phi_B^f sigma_f))^(2\/3) quad #uitw($A$) $
$ m = A L rho = underbrace((6 M_f)^(2\/3) L, "extensive") dot underbrace(rho/(phi_B^f sigma_f)^(2\/3), "intensive") $

Ook bij strength wint wood zonder shape en Al met shape:

#table(
  columns: 6,
  [*Material*], [$rho$ [Mg/m³]], [$sigma_f$ [MPa]], [$phi_B^f$], [$sigma_f^(2\/3)\/rho$], [$(phi_B^f sigma_f)^(2\/3)\/rho$],
  [1020 steel], [7,85], [330], [5], [6,1 (4)], [17,8 (4)],
  [6061-T4 Al], [2,7], [110], [4], [8,5 (3)], [*21,4* (1)],
  [GFRP (SMC)], [2,0], [80], [3], [9,3 (2)], [19,3 (3)],
  [Wood (oak)], [0,9], [50], [1,5], [*15* (1)], [19,7 (2)],
)

*Welke index gebruik je?*
- *Zelfde shape voor alle kandidaten:* $phi$ is een constante en verandert de ranking niet. Gebruik de gewone index, bv. $E^(1\/2)\/rho$.
- *Shape vrij te kiezen:* gebruik de index met shape factor, bv. $(phi_B^e E)^(1\/2)\/rho$, en vul voor elk materiaal zijn eigen haalbare $phi$ in.

== Shaped material on the Ashby chart <sec:shaped-material>

Een gewone Ashby chart toont $E$ en $rho$, maar geen $phi$. Om shape toch grafisch te vergelijken, behandel je het shaped material als een *nieuw materiaal*. Deel daarvoor teller en noemer van de index door $phi_B^e$:
$ (phi_B^e E)^(1\/2)/rho = (E\/phi_B^e)^(1\/2)/(rho\/phi_B^e) = (E^*)^(1\/2)/rho^* $
$ E^* = E/phi_B^e quad quad rho^* = rho/phi_B^e $

De index heeft nu dezelfde vorm als zonder shape, dus gebruik je dezelfde guidelines. $E$ en $rho$ dalen met dezelfde factor, dus schuift het materiaal op de log-log chart over een lijn met helling 1 naar linksonder (@fig:al-shape-shift). De guideline van $E^(1\/2)\/rho$ heeft helling 2 en daalt dus sneller dan het materiaal. Daardoor komt het materiaal boven guidelines met een hogere index te liggen.

#figure(
  image("assets/S10-Al-shape-shift.png", width: 12.5cm),
  caption: [Al met $phi_B^e = 1$ en met $phi_B^e = 44$: hetzelfde materiaal met een andere shape factor.],
) <fig:al-shape-shift>

Voor strength in bending werkt het op dezelfde manier op de $sigma_f$-$rho$ chart, maar met het kwadraat van de shape factor:
$ sigma_f^* = sigma_f/(phi_B^f)^2 quad quad rho^* = rho/(phi_B^f)^2 $
Het kwadraat is nodig omdat $phi_B^f$ in de index tot de macht $2\/3$ staat:
$ (sigma_f^*)^(2\/3)/rho^* = (phi_B^f)^(-4\/3)/(phi_B^f)^(-2) dot sigma_f^(2\/3)/rho = (phi_B^f sigma_f)^(2\/3)/rho $
Het materiaal schuift ook hier met helling 1 naar linksonder, nu met een factor $(phi_B^f)^2$. De guideline heeft helling $3\/2$, dus stijgt de index opnieuw.

#waarschuwing[
  *$E^*$ en $rho^*$ zijn geen echt nieuw materiaal.* Alleen de vorm van de doorsnede verandert, het materiaal zelf niet. Hetzelfde geldt voor $sigma_f^*$.
]

#block(breakable: false, width: 100%)[#oefening(title: "Wings for a human-powered plane")[
  - *Objective:* minimale massa
  - *Constraints:* stiffness en lengte gegeven
  - *Free:* materiaal, shape en schaal van de doorsnede

  Dit is opnieuw een light, stiff beam in bending, dus $M I^* = (phi_B^e E)^(1\/2)\/rho$.

  #table(
    columns: 6,
    [*Material*], [$E$ [GPa]], [$rho$ [Mg/m³]], [$E^(1\/2)\/rho$], [$phi_B^e$], [$(phi_B^e E)^(1\/2)\/rho$],
    [Balsa], [4,6], [0,21], [*10*], [2], [14],
    [Spruce], [10,3], [0,45], [7], [2], [10],
    [Steel], [205], [7,85], [1,8], [25], [9],
    [Al 7075 T6], [70], [2,70], [3], [25], [15],
    [CFRP], [115], [1,55], [7], [10], [*22*],
  )
  Zonder shape wint balsa, met shape wint CFRP.
]]

== Four-quadrant chart <sec:vier-kwadranten>

De index zegt welk materiaal het lichtst is, maar niet hoe groot de doorsnede wordt. Met de four-quadrant chart vind je grafisch ook $I$, $A$ en de massa per lengte $m\/L = rho A$ van een balk met een vereiste bending stiffness $E I$. Je ziet er ook of de gekozen shape haalbaar is.

#wrap-figure(
  image("assets/S10-vier-kwadranten-schema.png", width: 7.5cm),
  caption: [Schema: de zwarte pijlen tonen in welke richting $E I$, $phi_B^e$ en $rho A$ stijgen.],
  label: <fig:vier-kwadranten-schema>,
)[
  Elk kwadrant in @fig:vier-kwadranten-schema deelt een as met het volgende, dus je loopt in een rondje:
  + *Material* (linksboven): kies het materiaal en lees $E$ en $rho$ af.
  + *Stiffness constraint* (rechtsboven): ga horizontaal op $E$ tot de lijn van de vereiste $E I$. Daar lees je $I$ af, dus $I$ kies je niet zelf.
  + *Section shape* (rechtsonder): ga verticaal tot de lijn van je gekozen $phi_B^e$ en lees $A$ af. Die $phi_B^e$ moet onder $phi_(B,"max")^e$ liggen.
  + *Performance* (linksonder): ga horizontaal op $A$ tot de verticaal vanuit $rho$. Het snijpunt ligt op de lijn van $m\/L = rho A$.
]

In @fig:vier-kwadranten is die route uitgewerkt. De *groene* lijn ligt vast door de eis $E I$, de *blauwe* door de shape die je kiest. Op de *rode* lijnen lees je enkel het resultaat af.

#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let lg(v) = calc.log(v, base: 10)
    let W = 4.6
    let H = 3.2
    let g = 1.3
    let xR = W + g
    let yT = H + g
    // assen: rho [500 ; 10^4] kg/m3, I [1e-9 ; 1e-1] m4, E [3 ; 300] GPa, A [1e-4 ; 1] m2
    let Xr(r) = (lg(r) - 2.7) / 1.3 * W
    let Xi(li) = xR + (li + 9) / 8 * W
    let Ye(le) = yT + (le - 0.5) / 2 * H
    let Ya(la) = (la + 4) / 4 * H
    let lbl(p, t, a) = content(p, text(size: 7.5pt)[#t], anchor: a)
    // kaders en titels
    for (x0, y0, t) in ((0, yT, [Material]), (xR, yT, [Stiffness constraint]), (0, 0, [Performance]), (xR, 0, [Section shape])) {
      rect((x0, y0), (x0 + W, y0 + H), stroke: 0.6pt)
      content((x0 + W / 2, y0 + H + 0.05), text(size: 8pt, weight: "bold")[#t], anchor: "south")
    }
    // ticks
    for (r, t) in ((1000, [$10^3$]), (3000, [$3 dot 10^3$]), (10000, [$10^4$])) {
      lbl((Xr(r), -0.08), t, "north")
      lbl((Xr(r), yT - 0.08), t, "north")
    }
    for li in (-9, -7, -5, -3, -1) {
      lbl((Xi(li), -0.08), [$10^(#li)$], "north")
      lbl((Xi(li), yT - 0.08), [$10^(#li)$], "north")
    }
    for (e, t) in ((10, [10]), (100, [100])) {
      lbl((-0.08, Ye(lg(e))), t, "east")
      lbl((xR - 0.08, Ye(lg(e))), t, "east")
    }
    for la in (-3, -2, -1) {
      lbl((-0.08, Ya(la)), [$10^(#la)$], "east")
      lbl((xR - 0.08, Ya(la)), [$10^(#la)$], "east")
    }
    lbl((W / 2, yT - 0.45), [$rho$ [kg/m³]], "north")
    lbl((W / 2, -0.45), [$rho$ [kg/m³]], "north")
    lbl((xR + W / 2, yT - 0.45), [$I$ [m⁴]], "north")
    lbl((xR + W / 2, -0.45), [$I$ [m⁴]], "north")
    lbl((-0.75, yT + H / 2), [$E$ [GPa]], "east")
    lbl((-0.75, H / 2), [$A$ [m²]], "east")
    // groen: E I = cte  =>  log E[GPa] + log I = log(EI) - 9
    for ei in (2, 4, 6, 8) {
      let c = ei - 9
      let i1 = calc.max(-9, c - 2.5)
      let i2 = calc.min(-1, c - 0.5)
      line((Xi(i1), Ye(c - i1)), (Xi(i2), Ye(c - i2)), stroke: (paint: schoolGreen, thickness: 0.9pt))
      lbl((Xi(i2) + 0.05, Ye(c - i2) + 0.05), text(fill: schoolGreen)[$10^(#ei)$], "south-west")
    }
    lbl((xR + W - 0.05, yT + H - 0.1), text(fill: schoolGreen)[$E I$ [Nm²]], "north-east")
    // blauw: phi = 12 I / A^2  =>  log I = 2 log A + log(phi/12)
    for f in (1, 10, 100) {
      let k = lg(f / 12)
      let a1 = calc.max(-4, (-9 - k) / 2)
      let a2 = calc.min(0, (-1 - k) / 2)
      line((Xi(2 * a1 + k), Ya(a1)), (Xi(2 * a2 + k), Ya(a2)), stroke: (paint: schoolBlue, thickness: 0.9pt))
      lbl((Xi(2 * -1.4 + k) - 0.05, Ya(-1.4)), text(fill: schoolBlue)[#f], "east")
    }
    lbl((xR + 0.08, H - 0.1), text(fill: schoolBlue)[$phi_B^e$ [-]], "north-west")
    // rood: m/L = rho A
    for m in (0.1, 1, 10, 100) {
      let r1 = calc.max(2.7, lg(m))
      let r2 = calc.min(4, lg(m) + 4)
      line((Xr(calc.pow(10, r1)), Ya(lg(m) - r1)), (Xr(calc.pow(10, r2)), Ya(lg(m) - r2)), stroke: (paint: schoolRed, thickness: 0.9pt))
      lbl((Xr(calc.pow(10, r1)) + 0.05, Ya(lg(m) - r1) + 0.02), text(fill: schoolRed)[#str(m).replace(".", ",") kg/m], "south-west")
    }
    // voorbeeldroute: Mg, E = 40 GPa, rho = 1800, EI = 1e4, phi = 10
    let E = 40
    let rho = 1800
    let li = lg(1e4 / (E * 1e9))
    let la = (lg(12 / 10) + li) / 2
    let P1 = (Xr(rho), Ye(lg(E)))
    let P2 = (Xi(li), Ye(lg(E)))
    let P3 = (Xi(li), Ya(la))
    let P4 = (Xr(rho), Ya(la))
    let st = (paint: black, thickness: 1.3pt)
    line(P1, P2, stroke: st, mark: (end: ">"))
    line(P2, P3, stroke: st, mark: (end: ">"))
    line(P3, P4, stroke: st, mark: (end: ">"))
    line(P1, P4, stroke: (paint: black, thickness: 1.3pt, dash: "dashed"), mark: (end: ">"))
    circle(P1, radius: 0.08, fill: schoolRed, stroke: none)
    lbl((P1.at(0) - 0.1, P1.at(1) + 0.1), [Mg alloy], "south-east")
    for (p, n, a) in ((P1, [1], "south-west"), (P2, [2], "south-west"), (P3, [3], "north-west"), (P4, [4], "north-east")) {
      content((p.at(0) + (if a.ends-with("west") { 0.12 } else { -0.12 }), p.at(1) + (if a.starts-with("south") { 0.12 } else { -0.12 })), box(fill: white, inset: 1pt, text(size: 8pt, weight: "bold")[#n]), anchor: a)
    }
  }),
  caption: [Mg alloy ($E = 40$ GPa, $rho = 1800$ kg/m³) met eis $E I = 10^4$ Nm² en gekozen $phi_B^e = 10$. De route van 1 naar 4 eindigt op $m\/L approx 1$ kg/m.],
) <fig:vier-kwadranten>

#voorbeeld(title: "Mg alloy beam")[
  Dezelfde route als in @fig:vier-kwadranten, maar berekend:
  $ I = (E I)/E = (10^4)/(40 dot 10^9) = "2,5" dot 10^(-7) thin "m"^4 $
  $ A = ((12 I)/phi_B^e)^(1\/2) = ((12 dot "2,5" dot 10^(-7))/10)^(1\/2) = "5,5" dot 10^(-4) thin "m"^2 $
  $ m/L = rho A = 1800 dot "5,5" dot 10^(-4) approx "1,0" thin "kg/m" $
]

Voor strength gebruik je hetzelfde diagram met $sigma_f$ in plaats van $E$, $Z sigma_f$ in plaats van $E I$ en $phi_B^f$ in plaats van $phi_B^e$. Aflezen op de charts geeft bijvoorbeeld:
- *Stiffness* met $E I = 10^6 thin "Nm"^2$: extruded Al ($phi_B^e = 10$) is het lichtst met $approx 11 thin "kg/m"$, daarna wood ($phi_B^e = 2$) met $approx 14 thin "kg/m"$ en rolled steel ($phi_B^e = 10$) met $approx 19 thin "kg/m"$.
- *Strength* met $Z sigma_f = 10^4 thin "Nm"$: GFRP ($phi_B^f = 5$) is het lichtst met $approx 2 thin "kg/m"$, daarna HS steel ($phi_B^f = 15$) met $approx "2,4" thin "kg/m"$ en Al 6061 ($phi_B^f = 10$) met $approx "2,8" thin "kg/m"$.

De waarden voor strength zijn van de chart afgelezen. Reken je ze na met de formule voor $phi_B^f$, dan kom je op ongeveer 2,3 kg/m voor HS steel en 2,6 kg/m voor GFRP en Al. Ze liggen zo dicht bij elkaar dat de afleesnauwkeurigheid de volgorde bepaalt.

== Exercises <sec:oef-vorm>

#oefening(title: "E10.1 and E10.2: box or tube at equal area")[
  Een box met $h = b = 100 thin "mm"$ en $t = 3 thin "mm"$ tegenover een tube met $r = 50 thin "mm"$ en dezelfde $A$.

  $ "Box:" quad A = 2 t (h + b) = 1200 thin "mm"^2 $
  $ I = 1/6 h^3 t (1 + (3 b)/h) = "2,00" dot 10^6 thin "mm"^4 $
  $ "Tube:" quad A = 2 pi r t quad arrow.l.r.double quad t = A/(2 pi r) = 1200/(2 pi dot 50) = "3,82" thin "mm" quad #uitw($t$) $
  $ I = pi r^3 t = "1,50" dot 10^6 thin "mm"^4 $

  #table(
    columns: 5,
    [], [$I$ [mm⁴]], [$phi_B^e = 12 I\/A^2$], [$Z$ [mm³]], [$phi_B^f = 6 Z\/A^(3\/2)$],
    [Box], [$"2,00" dot 10^6$], [16,7], [$I\/(h\/2) = 40 thin 000$], [5,77],
    [Tube], [$"1,50" dot 10^6$], [12,5], [$pi r^2 t approx 30 thin 000$], [4,33],
  )
  De box is 1,33 keer stijver en sterker bij dezelfde massa, want meer van zijn materiaal ligt ver van de neutral axis.
]

#oefening(title: "E10.11: cheap shaft in torsion")[
  - *Objective:* minimale kost $C$
  - *Constraint:* torsiemoment $T^*$ zonder failure, $L$ gegeven
  - *Free:* $A$, shape en materiaal

  $ "OF:" quad C = A L C_m rho $
  $
    "CF:" quad T^* = Q tau_f = (phi_T^f A^(3\/2))/"4,8" tau_f quad arrow.l.r.double quad A = (("4,8" T^*)/(phi_T^f tau_f))^(2\/3) quad #uitw($A$)
  $
  $
    => quad C = underbrace(("4,8" T^*)^(2\/3) L, "extensive") dot underbrace((C_m rho)/(phi_T^f tau_f)^(2\/3), "intensive")
  $
  met $C_m$ de prijs per kg [\$/kg] en $tau_f approx sigma_f\/2$. Je maximaliseert dus $M I^* = (phi_T^f tau_f)^(2\/3)\/(C_m rho)$.
]

#oefening(title: "E10.12: display stand that must not buckle")[
  - *Objective:* minimale massa
  - *Constraint:* draagt $F = 100 dot "9,81" = 981 thin "N"$ zonder buckling, hoogte $h$ gegeven
  - *Free:* $A$, shape en materiaal

  $ "OF:" quad m = A h rho $
  $
    "CF:" quad F = (n pi^2 E I)/h^2 = (n pi^2 E phi_B^e A^2)/(12 h^2) quad arrow.l.r.double quad A = ((12 F)/(n pi^2))^(1\/2) h/(phi_B^e E)^(1\/2) quad #uitw($A$)
  $
  $
    => quad m = underbrace(((12 F)/(n pi^2))^(1\/2) h^2, "extensive") dot underbrace(rho/(phi_B^e E)^(1\/2), "intensive")
  $
  met $n$ de inklemmingsfactor uit @sec:belastingswijze. Je maximaliseert $M I^* = (phi_B^e E)^(1\/2)\/rho$. Dat is dezelfde index als bij de light, stiff beam, omdat de kritische last voor buckling net als de bending stiffness evenredig is met $E I$.
]

#oefening(title: "E10.16: stiff beam, steel or CFRP")[
  De vereiste bending stiffness is $E I = 10^5 thin "Nm"^2$.
  - *Steel:* $E = 210 "GPa"$, $rho = 7900 "kg/m"^3$, $phi_B^e = 20$
  - *CFRP:* $E = 70 "GPa"$, $rho = 1600 "kg/m"^3$, $phi_B^e = 10$

  $ I = (E I)/E quad quad A = ((12 I)/phi_B^e)^(1\/2) quad #uitw($A$) quad quad m/L = rho A $

  #table(
    columns: 4,
    [], [$I$ [m⁴]], [$A$ [m²]], [$m\/L$ [kg/m]],
    [Steel], [$"4,76" dot 10^(-7)$], [$"5,35" dot 10^(-4)$], [4,22],
    [CFRP], [$"1,43" dot 10^(-6)$], [$"1,31" dot 10^(-3)$], [*2,09*],
  )
  CFRP is ongeveer 2 keer lichter, ook al heeft steel de grotere shape factor. Op de chart vind je hetzelfde (@fig:e10-16). De ellipsen rechtsonder tonen welke doorsneden in de praktijk bestaan.

  #figure(
    image("assets/S10-E10-16-stijfheid.png", width: 12.5cm),
    caption: [E10.16 op de four-quadrant chart: steel in het rood, CFRP in het blauw.],
  ) <fig:e10-16>
]

#oefening(title: "E10.18 and E10.19: strong beam, Al or Ti")[
  Het vereiste faalmoment is $M_f = Z sigma_f = 10^4 thin "Nm"$.
  - *Al 6061:* $sigma_f = 200 "MPa"$, $rho = 2700 "kg/m"^3$, $phi_B^f = 3$
  - *Ti:* $sigma_f = 480 "MPa"$, $rho = 4420 "kg/m"^3$, $phi_B^f = 10$

  $ Z = M_f/sigma_f quad quad A = ((6 Z)/phi_B^f)^(2\/3) quad #uitw($A$) quad quad m/L = rho A $

  #table(
    columns: 4,
    [], [$Z$ [m³]], [$A$ [m²]], [$m\/L$ [kg/m]],
    [Al 6061], [$"5,00" dot 10^(-5)$], [$"2,15" dot 10^(-3)$], [5,82],
    [Ti], [$"2,08" dot 10^(-5)$], [$"5,39" dot 10^(-4)$], [*2,38*],
  )
  Ti is ongeveer 2,4 keer lichter. E10.19 controleert dat met de index $M I^* = (phi_B^f sigma_f)^(2\/3)\/rho$. De massa is omgekeerd evenredig met $M I^*$, dus geeft de verhouding van de indices dezelfde massaverhouding.
]

#oefening(title: "Table legs with shape factor")[
  In @sec:oef-meerdere-rv waren de table legs massief. Nu neem je een GFRP tube met $phi_B^e = 10$, $L = 1 thin "m"$ en $F = 500 thin "N"$ per poot. Voor een thin tube volgt daaruit de verhouding tussen straal en wanddikte:
  $ phi_B^e = (3 r)/(pi t) quad arrow.l.r.double quad r/t = (pi phi_B^e)/3 = (pi dot 10)/3 = "10,5" quad #uitw($r\/t$) $
  De poot is bovenaan ingeklemd en onderaan vrij, dus $n = 1\/4$:
  $ F <= (pi^2 E I)/(4 L^2) quad arrow.l.r.double quad E I >= (4 F L^2)/pi^2 = (4 dot 500 dot 1^2)/pi^2 = 203 thin "Nm"^2 quad #uitw($E I$) $

  #let W = 13cm
  #let px(v) = v / 1108 * W
  #let lbl(x, y, body) = place(top + left, dx: px(x), dy: px(y), box(
    fill: white.transparentize(10%),
    inset: 2pt,
    radius: 2pt,
    stroke: 0.5pt + schoolRed,
    text(size: 7.5pt, fill: schoolRed, weight: "bold", body),
  ))
  #figure(
    box(width: W)[
      #image("assets/S10-table-legs.png", width: W)
      #lbl(295, 250)[① GFRP: $E$ en $rho$ aflezen]
      #lbl(705, 245)[② $E I >= 203 "Nm"^2$ geeft $I$]
      #lbl(640, 760)[③ $phi_B^e$-lijn geeft $A$]
      #lbl(55, 790)[④ $phi_B^e = 1$: referentie (massief) \ #h(9pt) $phi_B^e = 10$: kleinere $A$, minder massa]
    ],
    caption: [Hetzelfde materiaal met een hogere shape factor: bij dezelfde $I$ is $A$ kleiner, dus $m\/L = rho A$ ook.],
  )
]

#examenbox[Je moet de vier indices met shape factor kunnen afleiden, en tonen hoe het materiaal grafisch én numeriek opschuift.]
