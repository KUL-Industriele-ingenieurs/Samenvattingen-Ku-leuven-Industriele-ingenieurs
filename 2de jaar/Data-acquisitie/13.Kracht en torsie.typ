#import "../../school-template.typ": *
#import "5.Rekstroken deel 2.typ": brug

// Ingeklemde balk met de actieve strookjes boven (trek) en onder (druk)
#let balk(boven, onder) = fig-canvas(length: 0.62cm, {
  import cetz.draw: *
  line((0, -0.9), (0, 0.9), stroke: 1.2pt + slate)
  for i in range(7) { line((0, -0.9 + i * 0.28), (-0.25, -1.1 + i * 0.28), stroke: 0.6pt + slate) }
  rect((0, -0.25), (4, 0.25), fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
  rect((0.4, 0.25), (1.5, 0.43), fill: schoolRed, stroke: none)
  rect((0.4, -0.43), (1.5, -0.25), fill: schoolBlue, stroke: none)
  content((0.95, 0.8), text(fill: schoolRed)[#boven])
  content((0.95, -0.8), text(fill: schoolBlue)[#onder])
  line((3.9, 1.35), (3.9, 0.3), mark: fig-pijl-enkel, stroke: 1.2pt + slate)
  content((4.25, 1.0))[$F$]
  line((0.95, -1.35), (3.9, -1.35), mark: fig-pijl, stroke: fig-lijn)
  content((2.45, -1.75))[$L$]
})

// BRON: Slides/13.force.pdf | Samenvatting DAQ p.28-29, p.49-54 | examenvragen 2016, 2017, 23-24, 25-26 | oefenvraag E21

= Kracht- en torsiesensoren <ch:kracht>

== Hoe meet je kracht? <sec:kracht-principes>

Een kracht $F$ meet je niet rechtstreeks, maar door ze om te zetten in een grootheid die je wel elektrisch kunt uitlezen. Meestal laat je de kracht een elastisch element vervormen of een druk opbouwen (@fig:L13-hydraulisch-lvdt), omdat je die grootheden makkelijk omzet in een spanning $V$.

#table(
  columns: (auto, 1fr, auto),
  align: (left, left, left),
  table.header([*Manier*], [*Werking*], [*Keten*]),
  [balanceren], [de kracht in evenwicht brengen met de zwaartekracht op een bekende massa $m$], [$F = m g$],
  [versnelling], [de versnelling $a$ meten die de kracht aan een bekende massa $m$ geeft], [$F = m a$],
  [druk], [de kracht op een oppervlak zetten en de druk $P$ meten (hydraulische of pneumatische load cell)], [$F arrow P arrow V$],
  [elasticiteit], [de verplaatsing of rek $epsilon$ van een elastisch element meten], [$F arrow epsilon arrow V$],
)

#figure(
  image("assets/L13-hydraulisch-lvdt.png", width: 70%),
  caption: [Kracht via druk en via een veer met LVDT],
  label: <fig:L13-hydraulisch-lvdt>,
)

Een elastische krachtopnemer gedraagt zich als een massa-veer-demping-systeem (@fig:L13-elastisch). De kracht $F$ verplaatst de massa $M$ over een afstand $x$, en een rekstrook of LVDT (Linear Variable Differential Transformer) leest $x$ uit. Omdat de massa traag is en de demping $B$ energie opneemt, hangt de verhouding tussen $x$ en $F$ af van de frequentie (@fig:L13-freq-respons).

#grid(
  columns: (1fr, 1.25fr),
  gutter: 1em,
  align: horizon,
  figure(
    fig-canvas(length: 0.9cm, {
      import cetz.draw: *
      // Vaste basis
      rect((0.4, 0.2), (4.2, 0.52), fill: slate, stroke: none)
      // Massa M
      rect((0.9, 2.7), (3.7, 3.65), fill: schoolGray.lighten(48%), stroke: 1.0pt + slate)
      content((2.3, 3.175), text(size: 8.5pt, weight: "bold", fill: slate)[massa $M$])
      // Kracht F omlaag
      line((2.3, 4.72), (2.3, 3.74), mark: (end: "stealth", fill: schoolOrange, scale: 0.5), stroke: 1.25pt + schoolOrange)
      content((2.68, 4.3), anchor: "west", text(size: 9pt, weight: "bold", fill: schoolOrange)[$F$])
      // Veer K_s links
      line(
        (1.45, 0.52), (1.45, 0.92), (1.15, 1.12), (1.75, 1.42), (1.15, 1.72), (1.75, 2.02), (1.45, 2.22), (1.45, 2.7),
        stroke: 1.0pt + schoolBlue,
      )
      content((0.95, 1.62), anchor: "east", text(size: 8pt, fill: schoolBlue)[veer $K_s$])
      // Demper B rechts
      line((3.15, 0.52), (3.15, 1.35), stroke: 1.0pt + schoolGreen)
      line((2.82, 1.75), (2.82, 1.35), (3.48, 1.35), (3.48, 1.75), stroke: 1.0pt + schoolGreen)
      line((2.94, 1.56), (3.36, 1.56), stroke: 1.35pt + schoolGreen)
      line((3.15, 1.56), (3.15, 2.7), stroke: 1.0pt + schoolGreen)
      content((3.72, 1.62), anchor: "west", text(size: 8pt, fill: schoolGreen)[demper $B$])
      // Verplaatsing x
      line((4.55, 3.55), (4.55, 2.45), mark: (end: "stealth", fill: schoolRed, scale: 0.45), stroke: 1.1pt + schoolRed)
      content((4.9, 3.0), anchor: "west", text(size: 8.5pt, weight: "bold", fill: schoolRed)[$x$])
    }),
    caption: [Elastische krachtopnemer als tweede-ordesysteem],
    label: <fig:L13-elastisch>,
  ),
  figure(
    fig-canvas(length: 0.9cm, {
      import cetz.draw: *
      let gx0 = 1.0
      let gy0 = 0.65
      let uScale = 2.45
      let mScale = 1.18
      let yMax = gy0 + 2.75 * mScale

      // Bruikbaar meetgebied (omega << omega_n)
      let xMeet = gx0 + 0.35 * uScale
      rect((gx0, gy0), (xMeet, yMax), fill: schoolGreen.lighten(86%), stroke: none)
      line((xMeet, yMax + 0.08), (xMeet, yMax + 0.25), stroke: 0.65pt + schoolGreen)
      line((gx0, yMax + 0.25), (xMeet, yMax + 0.25), stroke: 0.65pt + schoolGreen)
      content(((gx0 + xMeet) / 2, yMax + 0.56), text(size: 7.2pt, weight: "bold", fill: schoolGreen)[meetgebied])

      // Eigenpulsatie omega_n
      let xWn = gx0 + 1.0 * uScale
      line((xWn, gy0), (xWn, yMax), stroke: (paint: slate, thickness: 0.75pt, dash: "dashed"))
      content((xWn, gy0 - 0.36), text(size: 8pt, fill: slate)[$omega_n$])

      // Assen
      line((gx0, gy0), (gx0 + 2.25 * uScale, gy0), mark: (end: "stealth", fill: slate, scale: 0.42), stroke: 0.8pt + slate)
      line((gx0, gy0), (gx0, yMax + 0.12), mark: (end: "stealth", fill: slate, scale: 0.42), stroke: 0.8pt + slate)
      content((gx0 + 2.38 * uScale, gy0), anchor: "west", text(size: 8pt, fill: slate)[$omega$])
      content((gx0 - 0.36, yMax), anchor: "east", text(size: 7.5pt, fill: slate)[$|x \/ F| \/ K$])
      content((gx0 - 0.32, gy0 + mScale), anchor: "east", text(size: 7.5pt, fill: slate)[$1$])
      line((gx0 - 0.08, gy0 + mScale), (gx0 + 0.08, gy0 + mScale), stroke: 0.7pt + slate)

      // Amplituderespons voor twee dempingsfactoren
      let resp(u, z) = 1.0 / calc.sqrt((1.0 - u * u) * (1.0 - u * u) + (2.0 * z * u) * (2.0 * z * u))
      let pts-low = range(0, 56).map(i => {
        let u = 2.15 * i / 55.0
        (gx0 + u * uScale, gy0 + resp(u, 0.2) * mScale)
      })
      let pts-good = range(0, 56).map(i => {
        let u = 2.15 * i / 55.0
        (gx0 + u * uScale, gy0 + resp(u, 0.7) * mScale)
      })
      line(..pts-low, stroke: 1.5pt + schoolRed)
      line(..pts-good, stroke: 1.5pt + schoolBlue)

      // Labels resonantie en demping
      let xPk = gx0 + 0.96 * uScale
      let yPk = gy0 + resp(0.96, 0.2) * mScale
      circle((xPk, yPk), radius: 0.08, fill: schoolRed, stroke: none)
      content((xPk + 0.48, yPk + 0.16), anchor: "west", text(size: 7.5pt, weight: "bold", fill: schoolRed)[resonantie])
      content((gx0 + 1.28 * uScale, gy0 + 1.82 * mScale), anchor: "west", text(size: 7.2pt, fill: schoolRed)[$zeta = 0.2$])
      content((gx0 + 0.68 * uScale, gy0 + 0.44 * mScale), text(size: 7.2pt, fill: schoolBlue)[$zeta = 0.7$])
    }),
    caption: [Frequentierespons met meetgebied ($omega << omega_n$) en resonantiepiek rond $omega_n$],
    label: <fig:L13-freq-respons>,
  ),
)

#frm(
  "Overdracht kracht naar verplaatsing",
  $(x(j omega)) / (F(j omega)) = K / ((j omega / omega_n)^2 + 2 zeta (j omega) / omega_n + 1)$,
  [Tweede-ordesysteem: bij $omega << omega_n$ geldt $x approx K F$.],
)

met $x$ de verplaatsing van de massa [m], $F$ de aangelegde kracht [N], $K = 1 \/ K_s$ de statische gevoeligheid [m/N], $omega_n = sqrt(K_s \/ M)$ de ongedempte eigenpulsatie [rad/s], $zeta = B \/ (2 sqrt(K_s M))$ de damping coefficient [-], $K_s$ de veerstijfheid [N/m], $M$ de massa [kg] en $B$ de dempingsconstante [N s/m].

Zolang $omega << omega_n$, volgt de verplaatsing $x$ de kracht $F$ zonder fout in amplitude of fase. Gebruik de opnemer daarom alleen ver onder $omega_n$, want rond $omega_n$ ontstaat een resonantiepiek (@sec:seismisch-model). Meer demping verlaagt die piek (rond $zeta approx 0.7$ blijft de curve het langst vlak). Een stijvere veer (grotere $K_s$) of kleinere massa $M$ schuift $omega_n$ omhoog en verruimt het frequentiebereik, maar een grotere $K_s$ verlaagt tegelijk de statische gevoeligheid $K = 1 \/ K_s$.

== Force transducers <sec:force-transducers>

Een *force transducer* (krachtopnemer) zet een aangelegde kracht om in een mechanische vervorming of lading die elektrisch wordt uitgelezen. De belangrijkste types zijn:
- load cells met rekstroken (trek/druk, buiging, dubbele balk of S-balk)
- inductieve krachtopnemers met een LVDT
- balken met halfgeleiderrekstroken
- piëzo-elektrische opnemers
- force sensitive resistors (FSR)

=== Load cell op trek of druk <sec:loadcell-trek>

Een load cell op trek of druk is een metalen staaf met vier rekstroken in een volle brug (@fig:L13-loadcell, @sec:brugformule). Strookjes 1 en 3 liggen in de lengterichting en meten de rek $epsilon$. Strookjes 2 en 4 liggen er dwars op en meten de dwarsrek $-nu epsilon$, omdat een uitgerekte staaf smaller wordt (@ch:rekstroken-1).

#grid(
  columns: (1fr, 1.2fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-loadcell.png", width: 80%),
    caption: [Load cell met compensatieweerstanden],
    label: <fig:L13-loadcell>,
  ),
  [
    Bij trek stijgt de weerstand van de langse strookjes met $Delta R$ en daalt die van de dwarse met $nu Delta R$:
    $ R_1 = R_3 = R + Delta R \ R_2 = R_4 = R - nu Delta R $
    Gelijke tekens zitten dus in overstaande armen, waardoor alle vier de bijdragen optellen. Bij druk keren alle tekens om.
  ],
)

In de brug van @sec:brugformule vormen linker tak ($R_1$ boven, $R_4$ onder) en rechter tak ($R_2$ boven, $R_3$ onder) elk een spanningsdeler:
$ V_a / V_("ex") = R_4 / (R_1 + R_4) = (R - nu Delta R) / ((R + Delta R) + (R - nu Delta R)) = (R - nu Delta R) / (2 R + Delta R (1 - nu)) $
$ V_b / V_("ex") = R_3 / (R_2 + R_3) = (R + Delta R) / ((R - nu Delta R) + (R + Delta R)) = (R + Delta R) / (2 R + Delta R (1 - nu)) $

Het verschil $V_o = V_b - V_a$ heeft in beide termen dezelfde noemer:
$ V_o / V_("ex") = ((R + Delta R) - (R - nu Delta R)) / (2 R + Delta R (1 - nu)) $

Vereenvoudigen van de teller geeft:
$ V_o / V_("ex") = (Delta R (1 + nu)) / (2 R + Delta R (1 - nu)) $

Omdat $Delta R << R$, valt $Delta R (1 - nu)$ weg tegenover $2 R$:
$ V_o / V_("ex") approx (Delta R (1 + nu)) / (2 R) = (1 + nu) / 2 dot (Delta R) / R $

Vul daarna de definitie van de gage factor $(Delta R) / R = "GF" dot epsilon$ in:
$ V_o / V_("ex") approx (1 + nu) / 2 dot "GF" dot epsilon $

Via de wet van Hooke ($epsilon = sigma \/ E$) en de axiale spanning ($sigma = F \/ A$) volgt de gevoeligheid $S$, de uitgangsspanning per newton:
$ V_o / V_("ex") approx (1 + nu) / 2 dot "GF" dot F / (A E) $

#frm(
  "Gevoeligheid van een load cell op trek of druk",
  $S = V_o / F = "GF" (V_("ex") (1 + nu)) / (2 A E)$,
  [Een dikke staaf (grote $A$) geeft een lage gevoeligheid maar een hoge maximale last.],
)

met $S$ de gevoeligheid [V/N] (in datasheets vaak in mV/N of $mu$V/N), $"GF"$ de gage factor [-], $V_("ex")$ de excitatiespanning van de brug [V], $nu$ de constante van Poisson [-], $A$ de doorsnede van de staaf [m#super[2]] en $E$ de elasticiteitsmodulus [Pa].

#oefening(title: "Staalstaaf van 1 cm bij 1 cm")[
  *Gegeven:* stalen staaf ($b = h = 1 "cm"$, $E = 200 "GPa"$, $nu = 0.3$, $epsilon_("max") = 2 "mm/m"$), volle brug met $"GF" = 2$ en $V_("ex") = 10 "V"$.

  *Gevraagd:* gevoeligheid $S$, uitgangsspanning $V_o$ bij $1000 "kg"$ en maximale last $F_("max")$.

  *Oplossing:* met $A = b h = 1 "cm"^2 = 10^(-4) "m"^2$ en $g = 10 "m/s"^2$ geldt:
  $ S = V_o / F = ("GF" V_("ex") (1 + nu)) / (2 A E) = (2 dot 10 dot 1.3) / (2 dot 10^(-4) dot 200 dot 10^9) = 650 "nV/N" $
  $ F = m g = 10^4 "N" quad arrow.r quad V_o = S F = 650 dot 10^(-9) dot 10^4 = 6.5 "mV" $
  $ F_("max") = E A epsilon_("max") = 200 dot 10^9 dot 10^(-4) dot 2 dot 10^(-3) = 40 "kN" $

  Een trekstaaf heeft een lage gevoeligheid (signaal moet versterkt worden), maar draagt een grote last.
]

==== Temperatuureffecten op een load cell

De Wheatstonebrug (of een onbelaste *dummy gage* bij een kwartbrug) compenseert de weerstandsdrift van de strookjes zelf (@sec:temperatuurcompensatie). $nu$ hangt niet af van de temperatuur, maar vier andere effecten blijven wel over:
- *Gage factor $"GF"$:* verandert typisch $0.01 %"/K"$; eventueel in software corrigeren.
- *Elasticiteitsmodulus $E$:* bij staal ongeveer $-0.02 %"/K"$; dezelfde kracht geeft warm dus meer rek. Compenseren met $R_"mc"$ of software.
- *Excitatiespanning $V_("ex")$:* drift op de voeding werkt rechtstreeks door in $S$.
- *Self-heating en adhesive creep:* eigenopwarming bij slechte warmtegeleiding en verwekende lijm (geeft minder dan $100 %$ rek door boven de temperatuurgrens). Gelijmde strookjes dienen daarom vooral voor tijdelijke testen; definitieve load cells hebben geïntegreerde elementen.

De weerstanden $R_"mc"$ (*modulus compensation*) staan in de voedingsdraden van de brug (@fig:L13-loadcell). Stijgt de temperatuur, dan stijgt $R_"mc"$ en blijft er minder spanning over de brug over. Die lagere brugspanning heft de grotere rek op.

De andere weerstanden in @fig:L13-loadcell dienen voor de afregeling:
- *$R_"gc"$ in een brugarm:* verloop van het nulpunt met de temperatuur
- *$R_"ss"$:* zelfde gevoeligheid voor elk exemplaar
- *$R_"irs"$:* vaste ingangsweerstand

=== Load cell op buiging <sec:loadcell-buiging>

Bij buiging aan het vrije uiteinde (@fig:L13-balk-4strookjes) wordt de bovenkant langer (*trek*, $R$ stijgt) en de onderkant korter (*druk*, $R$ daalt).

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Tussenin ligt de *neutrale lijn*, die niet van lengte verandert. De rek $epsilon$ is het grootst aan de oppervlakken en nul in het midden (@fig:L13-buigbalk-2d). Een strook op de neutrale lijn rekt dus niet mee en werkt als vaste weerstand.
  ],
  figure(
    image("assets/L13-balk-4strookjes.png", width: 92%),
    caption: [Strookjes 1 en 3 boven (trek), 2 en 4 onder (druk)],
    label: <fig:L13-balk-4strookjes>,
  ),
)

#figure(
  fig-canvas(length: 1.02cm, {
    import cetz.draw: *
    // (a) Onbelast
    let y0 = 1.65
    let hb = 0.28
    rect((0.15, 0.55), (0.65, 2.75), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)
    for i in range(7) {
      let yy = 0.72 + i * 0.31
      line((0.15, yy), (0.65, yy + 0.22), stroke: 0.5pt + slate)
    }
    rect((0.65, y0 - hb), (4.25, y0 + hb), fill: schoolGray.lighten(72%), stroke: 0.9pt + slate)
    line((0.65, y0), (4.25, y0), stroke: (paint: slate, thickness: 0.65pt, dash: "dash-dotted"))
    rect((1.15, y0 + hb), (2.05, y0 + hb + 0.14), fill: schoolGray, stroke: none)
    rect((1.15, y0 - hb - 0.14), (2.05, y0 - hb), fill: schoolGray, stroke: none)
    content((1.6, 2.48), text(size: 7.2pt, fill: slate)[1, 3])
    content((1.6, 0.82), text(size: 7.2pt, fill: slate)[2, 4])
    content((2.45, 3.12), text(size: 8pt, weight: "bold", fill: slate)[(a) onbelast])

    // (b) Belast door F omlaag (doorbuiging omlaag: bol boven = trek, hol onder = druk)
    let xW = 6.1
    let Ldraw = 3.6
    let dmax = 0.95
    rect((xW - 0.5, 0.55), (xW, 2.75), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)
    for i in range(7) {
      let yy = 0.72 + i * 0.31
      line((xW - 0.5, yy), (xW, yy + 0.22), stroke: 0.5pt + slate)
    }
    // Onbelaste omtrek in stippellijn
    rect((xW, y0 - hb), (xW + Ldraw, y0 + hb), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))

    // Exacte doorbuiging y(u) = y0 - dmax * (1.5 u^2 - 0.5 u^3)
    let yb(u) = y0 - dmax * (1.5 * u * u - 0.5 * u * u * u)
    let dyb(u) = -dmax * (3.0 * u - 1.5 * u * u) / Ldraw
    let npt(u, s) = {
      let m = dyb(u)
      let inv = 1.0 / calc.sqrt(1.0 + m * m)
      (xW + u * Ldraw - s * hb * m * inv, yb(u) + s * hb * inv)
    }
    let b-top = range(0, 31).map(i => npt(i / 30.0, 1.0))
    let b-bot = range(0, 31).map(i => npt((30 - i) / 30.0, -1.0))
    let b-mid = range(0, 31).map(i => (xW + i / 30.0 * Ldraw, yb(i / 30.0)))
    line(..b-top, ..b-bot, close: true, fill: schoolGray.lighten(72%), stroke: 0.6pt + slate)
    line(..b-top, stroke: 2.1pt + schoolRed)
    line(..range(0, 31).map(i => npt(i / 30.0, -1.0)), stroke: 2.1pt + schoolBlue)
    line(..b-mid, stroke: (paint: slate, thickness: 0.6pt, dash: "dash-dotted"))

    // Gekleurde strookjes (trek boven, druk onder)
    let g-top = range(0, 9).map(i => npt(0.14 + 0.24 * i / 8.0, 1.28))
    let g-bot = range(0, 9).map(i => npt(0.14 + 0.24 * i / 8.0, -1.28))
    line(..g-top, stroke: 3.2pt + schoolRed)
    line(..g-bot, stroke: 3.2pt + schoolBlue)

    // Krachtpijl F omlaag
    let tip = npt(1.0, 1.0)
    line((tip.at(0), 2.55), (tip.at(0), tip.at(1) + 0.12), mark: (end: "stealth", fill: schoolOrange, scale: 0.5), stroke: 1.25pt + schoolOrange)
    content((tip.at(0) + 0.35, 1.92), anchor: "west", text(size: 8.5pt, weight: "bold", fill: schoolOrange)[$F$])

    // Labels
    content((6.25, 2.42), anchor: "west", text(size: 8pt, weight: "bold", fill: schoolRed)[1, 3 ($+$): trek (bol)])
    content((6.25, 0.55), anchor: "west", text(size: 8pt, weight: "bold", fill: schoolBlue)[2, 4 ($-$): druk (hol)])
    content((7.9, 3.12), text(size: 8pt, weight: "bold", fill: slate)[(b) belast door $F$])

    // Maatlijn L (van strookjes tot F)
    let xG = xW + 0.26 * Ldraw
    line((xG, -0.32), (tip.at(0), -0.32), mark: (start: "stealth", end: "stealth", fill: slate, scale: 0.35), stroke: 0.7pt + slate)
    content(((xG + tip.at(0)) / 2, -0.66), text(size: 7.5pt, fill: slate)[$L$])

    // Klein herhalingsfiguurtje: lineaire rekverdeling over de hoogte
    let xS = 12.65
    line((xS, 0.65), (xS, 2.65), stroke: 0.8pt + slate)
    line((xS - 0.85, 1.65), (xS + 0.85, 1.65), stroke: (paint: slate, thickness: 0.6pt, dash: "dash-dotted"))
    line((xS, 2.45), (xS + 0.72, 2.45), mark: (end: "stealth", fill: schoolRed, scale: 0.35), stroke: 1.0pt + schoolRed)
    line((xS, 0.85), (xS - 0.72, 0.85), mark: (end: "stealth", fill: schoolBlue, scale: 0.35), stroke: 1.0pt + schoolBlue)
    line((xS + 0.72, 2.45), (xS - 0.72, 0.85), stroke: 0.9pt + slate)
    content((xS + 0.95, 2.45), anchor: "west", text(size: 7pt, fill: schoolRed)[$+epsilon$])
    content((xS - 0.95, 0.85), anchor: "east", text(size: 7pt, fill: schoolBlue)[$-epsilon$])
    content((xS, 3.12), text(size: 7.5pt, weight: "bold", fill: slate)[rekverdeling])
    content((xS, 0.15), text(size: 6.8pt, fill: slate)[neutrale lijn: $epsilon = 0$])
  }),
  caption: [2D-schets van de ingeklemde buigbalk: onbelast (a), onder kracht $F$ met trek aan de bolle en druk aan de holle kant (b), en de rekverdeling over de doorsnede],
  label: <fig:L13-buigbalk-2d>,
)

De kracht $F$ veroorzaakt op de plaats van de strookjes het buigmoment $M_b = F L$. Het weerstandsmoment $Z$ (op het examen altijd gegeven) zet dat moment om in de buigspanning $sigma_b$, waaruit de rek $epsilon$ volgt (@sec:loadcell-oefening).

$ M_b = F L quad quad sigma_b = M_b / Z = (F L) / Z quad quad epsilon = sigma_b / E = (F L) / (E Z) $

met $M_b$ het buigmoment op de plaats van de strookjes [N m], $L$ de afstand van de kracht tot de strookjes (niet de totale balklengte) [m], $Z$ het weerstandsmoment van de doorsnede [m#super[3]], $sigma_b$ de buigspanning aan het oppervlak [Pa] en $E$ de elasticiteitsmodulus [Pa].

#let dim-arr = (start: "stealth", end: "stealth", fill: slate, scale: 0.4)

#figure(
  table(
    columns: (1.2fr, 1.05fr, 1.05fr),
    align: (left + horizon, center + horizon, center + horizon),
    table.header([*Doorsnede*], [*Weerstandsmoment $Z$*], [*Schets met dimensies*]),
    [
      *Rechthoek*\
      breedte $b$, hoogte $h$
    ],
    [$ (b h^2) / 6 $],
    fig-canvas(length: 0.95cm, {
      import cetz.draw: *
      rect((0.5, 0.7), (1.7, 2.3), fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
      line((0.25, 1.5), (1.95, 1.5), stroke: (paint: slate, thickness: 0.5pt, dash: "dash-dotted"))
      // Hoogte h
      line((1.7, 2.3), (2.35, 2.3), stroke: 0.5pt + slate)
      line((1.7, 0.7), (2.35, 0.7), stroke: 0.5pt + slate)
      line((2.2, 0.7), (2.2, 2.3), mark: dim-arr, stroke: 0.7pt + slate)
      content((2.48, 1.5), anchor: "west", text(size: 7.5pt)[$h$])
      // Breedte b
      line((0.5, 0.7), (0.5, 0.15), stroke: 0.5pt + slate)
      line((1.7, 0.7), (1.7, 0.15), stroke: 0.5pt + slate)
      line((0.5, 0.28), (1.7, 0.28), mark: dim-arr, stroke: 0.7pt + slate)
      content((1.1, 0.02), anchor: "north", text(size: 7.5pt)[$b$])
    }),
    [
      *Holle rechthoek*\
      breedte $b$, binnenhoogte $h_1$, buitenhoogte $h_2$
    ],
    [$ (b (h_2^3 - h_1^3)) / (6 h_2) $],
    fig-canvas(length: 0.95cm, {
      import cetz.draw: *
      rect((0.5, 0.7), (1.7, 2.3), fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
      rect((0.5, 1.05), (1.7, 1.95), fill: white, stroke: 0.75pt + schoolBlue)
      line((0.25, 1.5), (1.95, 1.5), stroke: (paint: slate, thickness: 0.5pt, dash: "dash-dotted"))
      // Binnenhoogte h_1
      line((1.4, 1.05), (1.4, 1.95), mark: dim-arr, stroke: 0.65pt + slate)
      content((1.28, 1.72), anchor: "east", text(size: 7pt)[$h_1$])
      // Buitenhoogte h_2
      line((1.7, 2.3), (2.35, 2.3), stroke: 0.5pt + slate)
      line((1.7, 0.7), (2.35, 0.7), stroke: 0.5pt + slate)
      line((2.2, 0.7), (2.2, 2.3), mark: dim-arr, stroke: 0.7pt + slate)
      content((2.46, 1.5), anchor: "west", text(size: 7.5pt)[$h_2$])
      // Breedte b
      line((0.5, 0.7), (0.5, 0.15), stroke: 0.5pt + slate)
      line((1.7, 0.7), (1.7, 0.15), stroke: 0.5pt + slate)
      line((0.5, 0.28), (1.7, 0.28), mark: dim-arr, stroke: 0.7pt + slate)
      content((1.1, 0.02), anchor: "north", text(size: 7.5pt)[$b$])
    }),
    [
      *Ronde as*\
      diameter $d$
    ],
    [$ (pi d^3) / 32 $],
    fig-canvas(length: 0.95cm, {
      import cetz.draw: *
      circle((1.2, 1.55), radius: 0.78, fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
      line((0.22, 1.55), (2.18, 1.55), stroke: (paint: slate, thickness: 0.5pt, dash: "dash-dotted"))
      line((1.2, 0.57), (1.2, 2.53), stroke: (paint: slate, thickness: 0.5pt, dash: "dash-dotted"))
      // Diameter d
      line((0.42, 1.55), (0.42, 0.22), stroke: 0.5pt + slate)
      line((1.98, 1.55), (1.98, 0.22), stroke: 0.5pt + slate)
      line((0.42, 0.35), (1.98, 0.35), mark: dim-arr, stroke: 0.7pt + slate)
      content((1.2, 0.08), anchor: "north", text(size: 7.5pt)[$d$])
    }),
    [
      *Buis*\
      binnendiameter $d_1$, buitendiameter $d_2$
    ],
    [$ (pi (d_2^4 - d_1^4)) / (32 d_2) $],
    fig-canvas(length: 0.95cm, {
      import cetz.draw: *
      circle((1.2, 1.55), radius: 0.78, fill: schoolBlue.lighten(88%), stroke: 0.9pt + schoolBlue)
      circle((1.2, 1.55), radius: 0.45, fill: white, stroke: 0.8pt + schoolBlue)
      line((0.22, 1.55), (2.18, 1.55), stroke: (paint: slate, thickness: 0.5pt, dash: "dash-dotted"))
      // Binnendiameter d_1
      line((0.75, 1.55), (1.65, 1.55), mark: dim-arr, stroke: 0.65pt + slate)
      content((1.2, 1.62), anchor: "south", text(size: 7pt)[$d_1$])
      // Buitendiameter d_2
      line((0.42, 1.55), (0.42, 0.22), stroke: 0.5pt + slate)
      line((1.98, 1.55), (1.98, 0.22), stroke: 0.5pt + slate)
      line((0.42, 0.35), (1.98, 0.35), mark: dim-arr, stroke: 0.7pt + slate)
      content((1.2, 0.08), anchor: "north", text(size: 7.5pt)[$d_2$])
    }),
  ),
  caption: [Weerstandsmoment $Z$ per doorsnede],
  label: <fig:L13-weerstandsmoment>,
)

Voor een rechthoekige balk geldt $Z = (b h^2) / 6$. Invullen in $epsilon = (F L) / (E Z)$ geeft de rek aan het oppervlak en de bijhorende relatieve weerstandsverandering:

$ epsilon = (6 F L) / (E b h^2) quad arrow.double quad (Delta R) / R = "GF" dot epsilon = "GF" (6 F L) / (E b h^2) $

De strookjes bovenaan meten $+epsilon$ en die onderaan $-epsilon$. Hoeveel strookjes actief zijn, bepaalt de uitgangsspanning $V_o$ van de brug (@sec:brugtypes):

#table(
  columns: (0.8fr, 1.25fr, auto),
  align: (left + horizon, center + horizon, center + horizon),
  table.header([*Schakeling*], [*Uitgangsspanning $V_o$*], [*Opstelling en brug*]),
  [
    *Volle brug*\
    4 actief: 1 en 3 boven, 2 en 4 onder
  ],
  [
    $ V_(o,4) = V_"ex" (Delta R) / R $
    $ V_(o,4) = V_"ex" "GF" (6 F L) / (E b h^2) $
  ],
  grid(columns: 2, gutter: 0.6em, align: horizon,
    balk([1, 3], [2, 4]),
    scale(68%, reflow: true, brug(($R_1$, $R_2$, $R_3$, $R_4$), (schoolRed, schoolBlue, schoolRed, schoolBlue))),
  ),
  [
    *Halve brug*\
    2 actief in één tak: 3 boven, 2 onder
  ],
  [
    $ V_(o,2) = V_"ex" (Delta R) / (2 R) $
    $ V_(o,2) = V_"ex" "GF" (3 F L) / (E b h^2) $
  ],
  grid(columns: 2, gutter: 0.6em, align: horizon,
    balk([3], [2]),
    scale(68%, reflow: true, brug(($R$, $R_2$, $R_3$, $R$), (schoolGray, schoolBlue, schoolRed, schoolGray))),
  ),
)

Een volle brug geeft een $4$ keer groter signaal dan een kwartbrug, is exact lineair (de noemers blijven $2 R$) en compenseert temperatuurdrift (@sec:temperatuurcompensatie). Plak je alle vier de strookjes bovenaan, dan valt het signaal weg. Een halve brug met één strook boven en één onder in dezelfde tak behoudt zowel lineariteit als temperatuurcompensatie, maar geeft het halve signaal.

Delen door $F$ geeft de gevoeligheid. Voor een willekeurige doorsnede met weerstandsmoment $Z$ geldt $S_4 = V_("ex") "GF" L \/ (E Z)$. Bij een halve brug halveert dat tot $S_2 = V_("ex") "GF" L \/ (2 E Z)$.

#frm(
  "Gevoeligheid van een balk-load-cell",
  $S_4 = V_o / F = V_("ex") "GF" (6 L) / (E b h^2) \ S_2 = V_o / F = V_("ex") "GF" (3 L) / (E b h^2)$,
  [$S_4$ voor vier actieve strookjes (volle brug), $S_2$ voor twee (halve brug). $nu$ valt weg bij buiging.],
)

met $S_4$ en $S_2$ de gevoeligheid [V/N], $L$ de afstand van de strookjes tot de kracht [m], $b$ en $h$ de breedte en hoogte van de balk [m] en $E$ de elasticiteitsmodulus [Pa].

Een buigbalk is veel gevoeliger dan een trekstaaf, maar verdraagt maar kleine krachten. Een mechanische aanslag onder de balk voorkomt overbelasting.

=== Het 5-stappenplan en de tekenregel <sec:loadcell-oefening>

#examenbox[Dit is elk jaar de open vraag op 3 punten (zonder giscorrectie). In januari 2025 ging het vaak fout. Leer dit stappenplan uit het hoofd en oefen alle vier de examenversies in @sec:examen-loadcell.]

Voor elke load-cell-oefening (trekstaaf, rechthoekige balk of ronde as) volg je dezelfde vijf stappen van kracht $F$ tot uitgangsspanning $V_o$:

+ *Van kracht naar mechanische spanning $sigma$.* Bij trek of druk verdeelt de kracht $F$ zich over de doorsnede $A$:
  $ sigma = F / A $
  Bij buiging van een ingeklemde balk bepaalt het buigmoment $M$ met het weerstandsmoment $Z$ (@fig:L13-weerstandsmoment) de spanning aan het oppervlak:
  $ sigma = M / Z quad quad M = F L $
  $L$ is de afstand van de kracht tot de *stroken*, niet de totale lengte.
+ *Van spanning naar rek.* De wet van Hooke geeft
  $ epsilon = sigma / E $
+ *Van rek naar weerstandsverandering.* Volgens de definitie van de gage factor is
  $ (Delta R) / R = "GF" dot epsilon $
+ *Kies de brug.* Tel hoeveel stroken effectief rekken.
+ *Van weerstandsverandering naar spanning.* Een volle brug geeft $V_o = V_"ex" Delta R \/ R$. Een halve brug geeft $V_o = V_"ex" Delta R \/ (2 R)$ en een kwartbrug geeft $V_o approx V_"ex" Delta R \/ (4 R)$.

  Let op bij een trekstaaf: de langse stroken meten $+epsilon$ en de dwarse $-nu epsilon$. Daardoor wordt de uitgangsspanning:
  $ V_o approx V_("ex") dot (1 + nu) / 2 dot (Delta R) / R $

Voor het *teken* van $V_o$ gebruik je per brugtak de spanningsdeler (@fig:L5-tekenregel):
$ V_"knoop" = V_"ex" R_"onder" / (R_"boven" + R_"onder") $
Een actieve strook met $+Delta R$ onderaan verhoogt $V_"knoop"$ ($arrow.t$). Bovenaan vergroot ze alleen de noemer en *daalt* $V_"knoop"$.

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    let wire = 0.9pt + slate
    // voeding boven, massa onder
    circle((0, 4), radius: 0.07, fill: white, stroke: wire)
    content((-0.2, 4), anchor: "east", [$V_"ex"$])
    line((0, 3.93), (0, 3.5), stroke: wire)
    rect((-0.4, 2.5), (0.4, 3.5), stroke: wire)
    content((0, 3), [$R$])
    line((0, 2.5), (0, 1.6), stroke: wire)
    rect((-0.4, 0.6), (0.4, 1.6), fill: schoolOrange.lighten(90%), stroke: 0.9pt + schoolOrange)
    content((-0.6, 1.1), anchor: "east", [$R plus.minus Delta R$])
    line((0, 0.6), (0, 0.2), stroke: wire)
    line((-0.35, 0.2), (0.35, 0.2), stroke: wire)
    line((-0.22, 0.08), (0.22, 0.08), stroke: wire)
    line((-0.09, -0.04), (0.09, -0.04), stroke: wire)
    // middenknoop
    line((0, 2.05), (1.3, 2.05), stroke: 0.9pt + schoolBlue)
    circle((0, 2.05), radius: 0.07, fill: schoolBlue, stroke: none)
    circle((1.37, 2.05), radius: 0.07, fill: white, stroke: 0.9pt + schoolBlue)
    content((1.6, 2.05), anchor: "west", text(fill: schoolBlue)[$V_"knoop"$])
    // tekenregel
    content((1, 1.35), anchor: "west", text(fill: schoolGreen)[$+Delta R arrow.r V_"knoop" arrow.t$])
    content((1, 0.8), anchor: "west", text(fill: schoolRed)[$-Delta R arrow.r V_"knoop" arrow.b$])
  }),
  caption: [Tekenregel voor $V_o = V_+ - V_-$],
  label: <fig:L5-tekenregel>,
)

#waarschuwing[
  *Tel alleen actieve stroken.* Vier stroken zijn niet automatisch een volle brug. Een strook op de neutrale lijn (halverwege de zijkant van een buigbalk) rekt niet en werkt als vaste weerstand.

  *Haal het teken uit de tekening.* Zoek de knoop met het $+$-teken van $V_o$ en reken $V_o = V_+ - V_-$. Bereken elke knoopspanning met de onderste weerstand. De nummering $R_1$ tot $R_4$ verschilt per opgave.

  *Negeer de afleiders.* De totale staaflengte, $nu$ (bij buiging of één langsstrook) en de weerstand $R$ heb je niet nodig.

  *Reken in SI-eenheden.* Zet oppervlakten om: $1 "cm"^2 = 10^(-4) "m"^2$ en $1 "mm"^2 = 10^(-6) "m"^2$. Schrijf alles in machten van $10$ (zoals $200 "GPa" = 2 dot 10^11 "Pa"$), en neem $g = 10 "m/s"^2$ en $pi = 3$ als de opgave dat zegt.
]

=== Load cell met LVDT <sec:force-lvdt>

Een veer (*helical flexure*) zet de kracht $F$ om in een verplaatsing $x = F \/ K_s$, met $K_s$ de veerstijfheid [N/m] (@fig:L13-lvdt-kracht en @fig:L13-lvdt-schema). Een LVDT leest die verplaatsing inductief en contactloos uit (@sec:lvdt-werking): de kracht verplaatst de staaf en de beweegbare kern in het midden van één primaire en twee secundaire spoelen. Daardoor is de opnemer goed bestand tegen vuil en trillingen, heeft hij weinig wrijving en slijt hij nauwelijks. De richting volgt uit de fase (@sec:lvdt-fase).

De twee secundaire spoelen staan *tegengesteld in serie*, dus trekken hun spanningen van elkaar af:
$ V_o = (M_1 (x) - M_2 (x)) (d i_p) / (d t) $
met $M_1$ en $M_2$ de mutuele inductantie tussen de primaire en elke secundaire spoel [H] en $i_p$ de primaire stroom [A]. In het midden is $M_1 = M_2$, dus $V_o = 0$. Daarrond stijgt de amplitude lineair met $x$ en dus met $F$.

#grid(
  columns: (0.75fr, 1.35fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-lvdt-kracht.png", width: 96%),
    caption: [LVDT-krachtopnemer met schroefvormige veer (*helical flexure*)],
    label: <fig:L13-lvdt-kracht>,
  ),
  figure(
    fig-canvas(length: 1.04cm, {
      import cetz.draw: *
      // Vast huis (rechts en rond de spoelen)
      rect((7.9, 0.55), (8.35, 3.25), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)
      for i in range(6) {
        let yy = 0.72 + i * 0.42
        line((7.9, yy), (8.35, yy + 0.25), stroke: 0.5pt + slate)
      }
      // LVDT-omhulling (1 primaire + 2 secundaire spoelen)
      rect((3.6, 0.65), (7.55, 3.15), stroke: (paint: slate, thickness: 0.75pt, dash: "dashed"))
      content((5.58, 3.42), text(size: 8pt, weight: "bold", fill: slate)[LVDT])

      // Bovenste en onderste spoelrijen: S1 (links), primair (midden), S2 (rechts)
      for (x1, x2, vul, kl, lbl) in (
        (3.85, 4.9, schoolBlue.lighten(82%), schoolBlue, [$S_1$]),
        (5.05, 6.1, schoolOrange.lighten(78%), schoolOrange, [prim.]),
        (6.25, 7.3, schoolBlue.lighten(82%), schoolBlue, [$S_2$]),
      ) {
        rect((x1, 2.2), (x2, 2.88), fill: vul, stroke: 0.9pt + kl)
        rect((x1, 0.92), (x2, 1.6), fill: vul, stroke: 0.9pt + kl)
        content(((x1 + x2) / 2, 2.54), text(size: 8pt, fill: kl)[#lbl])
      }

      // Beweegbare staaf + magnetische kern
      rect((0.95, 1.8), (6.5, 2.0), fill: schoolGray.lighten(30%), stroke: 0.8pt + slate)
      rect((4.85, 1.72), (6.3, 2.08), fill: slate.lighten(25%), stroke: 0.9pt + slate)

      // Veer (helical flexure) tussen staafkraag en vast frame
      line((1.7, 1.45), (1.7, 2.35), stroke: 1.4pt + slate)
      line((3.35, 2.15), (3.35, 3.15), stroke: 1.2pt + slate)
      line((3.35, 3.15), (3.6, 3.15), stroke: 0.9pt + slate)
      line((3.35, 1.65), (3.35, 0.65), stroke: 1.2pt + slate)
      line((3.35, 0.65), (3.6, 0.65), stroke: 0.9pt + slate)
      line(
        (1.7, 2.15), (1.92, 2.38), (2.22, 1.42), (2.52, 2.38), (2.82, 1.42), (3.12, 2.38), (3.35, 2.15),
        stroke: 0.95pt + schoolGreen,
      )
      content((2.4, 1.0), text(size: 8pt, fill: schoolGreen)[veer $K_s$])

      // Kracht F en verplaatsing x
      line((0.1, 1.9), (0.85, 1.9), mark: (end: "stealth", fill: schoolOrange, scale: 0.5), stroke: 1.25pt + schoolOrange)
      content((0.45, 2.38), text(size: 8.5pt, weight: "bold", fill: schoolOrange)[$F$])
      line((1.65, 2.88), (2.75, 2.88), mark: (end: "stealth", fill: schoolRed, scale: 0.45), stroke: 1.05pt + schoolRed)
      content((2.1, 3.2), text(size: 8pt, fill: schoolRed)[verplaatsing $x$])

      // Onderlabels
      content((5.58, 0.32), text(size: 8pt, fill: slate)[$V_("ex")$ op prim., $V_o = V_1 - V_2$])
    }),
    caption: [Schema: kracht $F$, veer $K_s$, beweegbare kern en drie LVDT-spoelen],
    label: <fig:L13-lvdt-schema>,
  ),
)

=== Dubbele balk en S-balk <sec:force-dubbele-balk>

Een *dubbele buigbalk* is een blok met een uitsparing (@fig:L13-dubbele-balk). Onder een centrale kracht $F$ omlaag buigen beide balken S-vormig (@fig:L13-dubbele-balk-2d). De vier strookjes liggen bovenaan, van links naar rechts als 1, 2 (links) en 4, 3 (rechts). De buitenste strookjes (1, 3) liggen op de bolle kant (*trek*, $+Delta R$) en de binnenste (2, 4) op de holle kant (*druk*, $-Delta R$). Samen vormen ze een volle brug.

Die symmetrie maakt de opnemer ongevoelig voor dwarskrachten en het aangrijpingspunt, zoals in weegcellen. Een *S-balk* vormt twee tegengestelde buigzones (@fig:L13-s-balk-2d) of meet schuifspanning, en kan grotere trek- en drukkrachten aan.

#figure(
  image("assets/L13-dubbele-balk.png", width: 12.5cm),
  caption: [Dubbele buigbalk met volle brug],
  label: <fig:L13-dubbele-balk>,
)

#figure(
  fig-canvas(length: 0.85cm, {
    import cetz.draw: *
    // --- (a) Dubbele buigbalk onbelast ---
    let yTop = 2.05
    let yBot = 0.95
    let hf = 0.13
    // Vaste uiteinden (links en rechts)
    rect((0.2, 0.55), (0.7, 2.35), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)
    rect((5.1, 0.55), (5.6, 2.35), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)
    // Middenblok
    rect((2.3, 0.55), (3.5, 2.35), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)
    // Rechte dunne balkjes
    rect((0.7, yTop - hf), (2.3, yTop + hf), fill: schoolGray.lighten(75%), stroke: 0.8pt + slate)
    rect((3.5, yTop - hf), (5.1, yTop + hf), fill: schoolGray.lighten(75%), stroke: 0.8pt + slate)
    rect((0.7, yBot - hf), (2.3, yBot + hf), fill: schoolGray.lighten(75%), stroke: 0.8pt + slate)
    rect((3.5, yBot - hf), (5.1, yBot + hf), fill: schoolGray.lighten(75%), stroke: 0.8pt + slate)
    // Neutrale strookjes 1, 2, 4, 3
    for (xx, lbl) in ((1.1, [1]), (1.9, [2]), (3.9, [4]), (4.7, [3])) {
      rect((xx - 0.17, yTop + hf), (xx + 0.17, yTop + hf + 0.12), fill: schoolGray, stroke: none)
      content((xx, 2.66), text(size: 7pt, fill: slate)[#lbl])
    }
    content((2.9, 3.72), text(size: 8pt, weight: "bold", fill: slate)[(a) onbelast])

    // --- (b) Dubbele buigbalk belast door F omlaag ---
    let dx = 6.5
    let dlt = 0.58
    rect((dx + 0.2, 0.55), (dx + 0.7, 2.35), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)
    rect((dx + 5.1, 0.55), (dx + 5.6, 2.35), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)
    rect((dx + 2.3, 0.55 - dlt), (dx + 3.5, 2.35 - dlt), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)

    let yL(ybase, u) = ybase - dlt * (3.0 * u * u - 2.0 * u * u * u)
    let yR(ybase, u) = ybase - dlt * (1.0 - 3.0 * u * u + 2.0 * u * u * u)

    // Teken bovenste en onderste S-balkjes
    for ybase in (yTop, yBot) {
      let lt = range(0, 21).map(i => (dx + 0.7 + 1.6 * i / 20.0, yL(ybase, i / 20.0) + hf))
      let lb = range(0, 21).map(i => (dx + 0.7 + 1.6 * (20 - i) / 20.0, yL(ybase, (20 - i) / 20.0) - hf))
      line(..lt, ..lb, close: true, fill: schoolGray.lighten(75%), stroke: 0.6pt + slate)
      let rt = range(0, 21).map(i => (dx + 3.5 + 1.6 * i / 20.0, yR(ybase, i / 20.0) + hf))
      let rb = range(0, 21).map(i => (dx + 3.5 + 1.6 * (20 - i) / 20.0, yR(ybase, (20 - i) / 20.0) - hf))
      line(..rt, ..rb, close: true, fill: schoolGray.lighten(75%), stroke: 0.6pt + slate)
    }
    // Bovenzijde kleuren: 1 & 3 (buiten) = bol = trek (rood), 2 & 4 (binnen) = hol = druk (blauw)
    line(..range(0, 11).map(i => (dx + 0.7 + 0.8 * i / 10.0, yL(yTop, 0.5 * i / 10.0) + hf)), stroke: 2.1pt + schoolRed)
    line(..range(0, 11).map(i => (dx + 1.5 + 0.8 * i / 10.0, yL(yTop, 0.5 + 0.5 * i / 10.0) + hf)), stroke: 2.1pt + schoolBlue)
    line(..range(0, 11).map(i => (dx + 3.5 + 0.8 * i / 10.0, yR(yTop, 0.5 * i / 10.0) + hf)), stroke: 2.1pt + schoolBlue)
    line(..range(0, 11).map(i => (dx + 4.3 + 0.8 * i / 10.0, yR(yTop, 0.5 + 0.5 * i / 10.0) + hf)), stroke: 2.1pt + schoolRed)

    // Gekleurde labels boven de vier zones
    content((dx + 1.05, 2.75), text(size: 7pt, weight: "bold", fill: schoolRed)[1 ($+$)])
    content((dx + 1.92, 2.45), text(size: 7pt, weight: "bold", fill: schoolBlue)[2 ($-$)])
    content((dx + 3.88, 2.45), text(size: 7pt, weight: "bold", fill: schoolBlue)[4 ($-$)])
    content((dx + 4.75, 2.75), text(size: 7pt, weight: "bold", fill: schoolRed)[3 ($+$)])

    // Kracht F omlaag op middenblok
    line((dx + 2.9, 2.85), (dx + 2.9, 2.42 - dlt), mark: (end: "stealth", fill: schoolOrange, scale: 0.48), stroke: 1.25pt + schoolOrange)
    content((dx + 2.9, 3.0), anchor: "south", text(size: 8.5pt, weight: "bold", fill: schoolOrange)[$F$])
    content((dx + 2.9, 3.72), text(size: 8pt, weight: "bold", fill: slate)[(b) belast door $F$])
    content((dx + 2.9, -0.35), text(size: 7pt, fill: slate)[buitenste 1, 3: bol = trek ($+$) \u{2022} binnenste 2, 4: hol = druk ($-$)])
  }),
  caption: [2D-schets van de dubbele buigbalk: onbelast (a) en S-vormig vervormd onder centrale kracht $F$ omlaag (b)],
  label: <fig:L13-dubbele-balk-2d>,
)

#figure(
  fig-canvas(length: 0.82cm, {
    import cetz.draw: *
    // --- (a) S-balk onbelast ---
    let hs = 0.16
    rect((0.6, 2.34), (3.8, 2.66), fill: schoolGray.lighten(72%), stroke: 0.85pt + slate)
    rect((0.6, 0.34), (3.8, 0.66), fill: schoolGray.lighten(72%), stroke: 0.85pt + slate)
    line((0.6, 2.34), (0.98, 2.34), (3.8, 0.66), (3.42, 0.66), close: true, fill: schoolGray.lighten(72%), stroke: 0.85pt + slate)
    // Neutrale strookjes
    rect((1.4, 2.66), (2.0, 2.79), fill: schoolGray, stroke: none)
    rect((1.4, 2.21), (2.0, 2.34), fill: schoolGray, stroke: none)
    rect((2.4, 0.66), (3.0, 0.79), fill: schoolGray, stroke: none)
    rect((2.4, 0.21), (3.0, 0.34), fill: schoolGray, stroke: none)
    content((2.2, 3.32), text(size: 8pt, weight: "bold", fill: slate)[(a) onbelast])

    // --- (b) S-balk onder drukkracht F ---
    let dx = 5.4
    let ds = 0.52
    // Onbelaste omtrek in stippellijn
    line((dx + 0.6, 2.5), (dx + 3.8, 2.5), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
    line((dx + 0.6, 0.5), (dx + 3.8, 0.5), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))

    // Bovenste arm buigt omlaag: boven = bol = trek (+), onder = hol = druk (-)
    let yt(u) = 2.5 - ds * (1.5 * u * u - 0.5 * u * u * u)
    // Onderste arm buigt omhoog: onder = bol = trek (+), boven = hol = druk (-)
    let yb2(u) = 0.5 + ds * (1.5 * u * u - 0.5 * u * u * u)

    // Middenste schuine balk verbindt linkerbovenhoek met rechteronderhoek
    line((dx + 0.6, 2.34), (dx + 0.98, 2.34), (dx + 3.8, 0.66), (dx + 3.42, 0.66), close: true, fill: schoolGray.lighten(72%), stroke: 0.85pt + slate)

    // Bovenste arm
    let tt = range(0, 21).map(i => (dx + 0.6 + 3.2 * i / 20.0, yt(i / 20.0) + hs))
    let tb = range(0, 21).map(i => (dx + 0.6 + 3.2 * (20 - i) / 20.0, yt((20 - i) / 20.0) - hs))
    line(..tt, ..tb, close: true, fill: schoolGray.lighten(72%), stroke: 0.6pt + slate)
    line(..tt, stroke: 2.1pt + schoolRed)
    line(..range(0, 21).map(i => (dx + 0.6 + 3.2 * i / 20.0, yt(i / 20.0) - hs)), stroke: 2.1pt + schoolBlue)

    // Onderste arm (u=0 rechts, u=1 links)
    let bt = range(0, 21).map(i => (dx + 3.8 - 3.2 * i / 20.0, yb2(i / 20.0) + hs))
    let bb = range(0, 21).map(i => (dx + 3.8 - 3.2 * (20 - i) / 20.0, yb2((20 - i) / 20.0) - hs))
    line(..bt, ..bb, close: true, fill: schoolGray.lighten(72%), stroke: 0.6pt + slate)
    line(..bt, stroke: 2.1pt + schoolBlue)
    line(..range(0, 21).map(i => (dx + 3.8 - 3.2 * i / 20.0, yb2(i / 20.0) - hs)), stroke: 2.1pt + schoolRed)

    // Drukkrachten F naar elkaar toe
    let xM = dx + 2.2
    line((xM, 3.22), (xM, yt(0.5) + hs + 0.08), mark: (end: "stealth", fill: schoolOrange, scale: 0.48), stroke: 1.25pt + schoolOrange)
    content((xM + 0.36, 2.95), anchor: "west", text(size: 8.5pt, weight: "bold", fill: schoolOrange)[$F$])
    line((xM, -0.22), (xM, yb2(0.5) - hs - 0.08), mark: (end: "stealth", fill: schoolOrange, scale: 0.48), stroke: 1.25pt + schoolOrange)
    content((xM + 0.36, 0.05), anchor: "west", text(size: 8.5pt, weight: "bold", fill: schoolOrange)[$F$])

    // Labels trek/druk
    content((dx + 1.05, 3.08), text(size: 7pt, weight: "bold", fill: schoolRed)[1 ($+$)])
    content((dx + 1.05, 1.82), text(size: 7pt, weight: "bold", fill: schoolBlue)[2 ($-$)])
    content((dx + 3.35, 1.18), text(size: 7pt, weight: "bold", fill: schoolBlue)[4 ($-$)])
    content((dx + 3.35, -0.08), text(size: 7pt, weight: "bold", fill: schoolRed)[3 ($+$)])
    content((xM, 3.65), text(size: 8pt, weight: "bold", fill: slate)[(b) onder drukkracht $F$])
  }),
  caption: [2D-schets van een S-balk: onbelast (a) en onder drukkracht $F$ (b) met trek ($+$) aan de bolle en druk ($-$) aan de holle kanten. Onder trek keren alle vier de tekens om.],
  label: <fig:L13-s-balk-2d>,
)

=== Balk met halfgeleiderrekstroken <sec:force-halfgeleider>

Op een halfgeleiderbalk (n-type silicium) zijn p-type stroken gediffundeerd (@fig:L13-halfgeleider-balk en @fig:L5-halfgeleider). Door het piëzoresistieve effect ($|"GF"| > 100$) hebben ze een veel hogere gage factor dan metaalfoliestroken. Daardoor geven ze al bij heel kleine vervorming een groot signaal en kan de balk stijf blijven, wat lasten boven $20 thin 000 "N"$ aankan.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    // --- Links: zijaanzicht (gebogen balk onder kracht F omlaag) ---
    let y0 = 1.6
    let hb = 0.28
    let xW = 0.7
    let Ldraw = 3.5
    let dmax = 0.72
    rect((0.2, 0.55), (xW, 2.65), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)
    for i in range(6) {
      let yy = 0.72 + i * 0.34
      line((0.2, yy), (xW, yy + 0.22), stroke: 0.5pt + slate)
    }
    let yb(u) = y0 - dmax * (1.5 * u * u - 0.5 * u * u * u)
    let dyb(u) = -dmax * (3.0 * u - 1.5 * u * u) / Ldraw
    let npt(u, s) = {
      let m = dyb(u)
      let inv = 1.0 / calc.sqrt(1.0 + m * m)
      (xW + u * Ldraw - s * hb * m * inv, yb(u) + s * hb * inv)
    }
    let b-top = range(0, 26).map(i => npt(i / 25.0, 1.0))
    let b-bot = range(0, 26).map(i => npt((25 - i) / 25.0, -1.0))
    line(..b-top, ..b-bot, close: true, fill: schoolBlue.lighten(86%), stroke: 0.8pt + slate)
    // p-gediffundeerde lagen boven (trek +) en onder (druk -)
    line(..range(0, 9).map(i => npt(0.12 + 0.28 * i / 8.0, 0.9)), stroke: 3.0pt + schoolRed)
    line(..range(0, 9).map(i => npt(0.12 + 0.28 * i / 8.0, -0.9)), stroke: 3.0pt + schoolBlue)
    let tip = npt(1.0, 1.0)
    line((tip.at(0), 2.38), (tip.at(0), tip.at(1) + 0.12), mark: (end: "stealth", fill: schoolOrange, scale: 0.48), stroke: 1.2pt + schoolOrange)
    content((tip.at(0) + 0.35, 1.85), anchor: "west", text(size: 8.5pt, weight: "bold", fill: schoolOrange)[$F$])
    content((1.8, 2.32), text(size: 7pt, weight: "bold", fill: schoolRed)[$R_1$ ($+$, p-type)])
    content((1.7, 0.42), text(size: 7pt, weight: "bold", fill: schoolBlue)[$R_2$ ($-$, p-type)])
    content((2.95, 1.15), text(size: 7pt, fill: slate)[n])
    content((2.45, 2.95), text(size: 8pt, weight: "bold", fill: slate)[zijaanzicht])

    // --- Rechts: bovenaanzicht ---
    let xB = 6.0
    rect((xB - 0.5, 0.55), (xB, 2.65), fill: schoolGray.lighten(55%), stroke: 0.9pt + slate)
    for i in range(6) {
      let yy = 0.72 + i * 0.34
      line((xB - 0.5, yy), (xB, yy + 0.22), stroke: 0.5pt + slate)
    }
    rect((xB, 0.95), (xB + 3.5, 2.25), fill: schoolBlue.lighten(86%), stroke: 0.85pt + slate)
    rect((xB + 0.45, 1.78), (xB + 1.55, 2.08), fill: schoolRed.lighten(62%), stroke: 0.85pt + schoolRed)
    rect((xB + 0.45, 1.12), (xB + 1.55, 1.42), fill: schoolRed.lighten(62%), stroke: 0.85pt + schoolRed)
    content((xB + 1.0, 1.93), text(size: 6.8pt, fill: schoolRed)[$R_1$])
    content((xB + 1.0, 1.27), text(size: 6.8pt, fill: schoolRed)[$R_3$])
    content((xB + 0.1, 2.5), anchor: "west", text(size: 7pt, fill: schoolRed)[p-gediffundeerde laag])
    content((xB + 2.65, 1.6), text(size: 7.5pt, fill: slate)[n-type Si])
    content((xB + 1.75, 2.95), text(size: 8pt, weight: "bold", fill: slate)[bovenaanzicht])
  }),
  caption: [Halfgeleider-krachtopnemer: p-type rekstroken gediffundeerd in een n-type siliciumbalk],
  label: <fig:L13-halfgeleider-balk>,
)

=== Piëzo-elektrische krachtopnemer <sec:force-piezo>

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een piëzo-elektrische krachtopnemer is een *passieve* *ladingsgenerator* (@fig:L13-piezo-kracht). De kristallen staan onder drukvoorspanning omdat ze zelf geen trek verdragen. Een trekkracht verlaagt die voorspanning en wordt zo toch gemeten. De kracht wekt een lading $Q$ op (@sec:piezo-effect).

    Samen met de versterkeringang vormt de sensor een hoogdoorlaatfilter (@sec:piezo-circuit), waardoor constante lading weglekt. Hij meet daarom *alleen dynamische krachten*, geen statische krachten zoals zwaartekracht. Ook een ladingsversterker (@sec:piezo-ladingsversterker) maakt statisch meten onmogelijk.
  ],
  figure(
    image("assets/L13-piezo-kracht.png", width: 88%),
    caption: [Piëzo-elektrische krachtopnemer],
    label: <fig:L13-piezo-kracht>,
  ),
)

#examenbox[Ook een seismische massa, instrumentatieversterker of ladingsversterker maakt statische metingen met een piëzo-sensor niet mogelijk. Een datasheet met zowel een *minimale* als een *maximale* frequentie wijst daarom op een piëzo-sensor. Oefenvraag: zie @sec:ex-mc-kracht.]

=== Impedance head <sec:impedance-head>

#grid(
  columns: (1.3fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *impedance head* combineert in één behuizing twee sets piëzo-elektrische schijven met aparte aansluitingen (@fig:L13-impedance-head). De ene meet de kracht $F$, de andere de versnelling $a$ op hetzelfde punt. Integreer je $a$, dan ken je de snelheid $v$ en daarmee de *mechanische impedantie*:
    $ Z = F / v $
    met $Z$ in [N s/m].
  ],
  figure(
    image("assets/L13-impedance-head.png", width: 88%),
    caption: [Impedance head],
    label: <fig:L13-impedance-head>,
  ),
)

=== Force sensitive resistor <sec:fsr>

#grid(
  columns: (1fr, 1.25fr),
  gutter: 1em,
  align: horizon,
  [
    Een *force sensitive resistor* (FSR, niet te verwarren met full scale range) heeft een halfgeleidende polymeerlaag tegenover verweven elektroden (@fig:L13-fsr). Meer kracht $F$ of druk geeft meer contactoppervlak, waardoor de weerstand $R$ sterk *daalt*. De curve is niet lineair en verzadigt bij grote kracht.
  ],
  figure(
    image("assets/L13-fsr.png", width: 98%),
    caption: [FSR-opbouw en weerstandscurve],
    label: <fig:L13-fsr>,
  ),
)

=== Vergelijking <sec:force-vergelijking>

Welke krachtopnemer je kiest, hangt af van het bereik, de nauwkeurigheid en of de kracht statisch is (dan valt de piëzo af):

#table(
  columns: (auto, 1fr, auto, 1fr),
  align: (left, left, left, left),
  table.header([*Type*], [*Bereik*], [*Nauwkeurigheid*], [*Opmerking*]),
  [Balk met halfgeleiderrekstroken], [$10 "N"$ tot $20 thin 000 "N"$ en meer], [$1 %$], [temperatuurafhankelijkheid $0.005 %$, nulverschuiving $0.01 %$],
  [LVDT], [$0.1 "N"$ tot $5000 "N"$], [$0.2 %$], [zeer kleine temperatuurafhankelijkheid],
  [Piëzo-elektrisch], [tot $4000 "N"$ trek en $16 thin 000 "N"$ druk], [$1 %$], [max. freq. $10 "kHz"$ tot $300 "kHz"$, cross-axis sensitivity (gevoeligheid voor dwarskrachten) tot $10 %$],
  [FSR], [-], [$10 %$], [goedkoop, groot weerstandsbereik, niet lineair],
)

== Torque transducers <sec:torque>

Een *torque transducer* meet het koppel (moment) om een as met vier rekstroken in een Wheatstonebrug (@sec:brugtypes).

=== Draaiarm met unbonded draden

Vier unbonded draden ($R_1$ tot $R_4$, @sec:unbonded) hangen vrij gespannen tussen het vaste chassis en een draaiarm op de as (@fig:L13-torque-balk). Een koppel $M$ (of $T$) om de as verdraait de arm licht, waardoor twee diagonaal overstaande draden langer worden en de twee andere korter. In een volle brug tellen alle vier de bijdragen op.

#figure(
  grid(
    columns: (1fr, 1fr),
    column-gutter: 0.6cm,
    align: horizon + center,
    image("assets/L13-torque-balk.png", width: 100%),
    fig-canvas(length: 0.72cm, {
      import cetz.draw: *
      // Vast chassis (links/rechts steunen)
      rect((-2.6, 1.4), (-2.1, 2.0), fill: schoolGray.lighten(45%), stroke: 0.8pt + slate)
      rect((2.1, 1.4), (2.6, 2.0), fill: schoolGray.lighten(45%), stroke: 0.8pt + slate)
      rect((-2.6, -2.0), (-2.1, -1.4), fill: schoolGray.lighten(45%), stroke: 0.8pt + slate)
      rect((2.1, -2.0), (2.6, -1.4), fill: schoolGray.lighten(45%), stroke: 0.8pt + slate)
      // As in midden + draaiarm
      circle((0, 0), radius: 0.42, fill: schoolGray.lighten(70%), stroke: 1pt + slate)
      line((0, -1.7), (0, 1.7), stroke: 2.2pt + slate)
      // Koppelpijl M
      arc((0.75, 0), start: 0deg, stop: 240deg, radius: 0.75, stroke: 1.1pt + schoolOrange, mark: (end: "stealth", fill: schoolOrange, scale: 0.45))
      content((0.95, 0.45), text(size: 8.5pt, fill: schoolOrange)[$M$])
      // 4 unbonded draden (R1, R4 uitgerekt = blauw; R2, R3 ingekort = oranje)
      line((-2.1, 1.7), (0, 1.7), stroke: 1.3pt + schoolBlue)
      content((-1.05, 2.05), text(size: 7.5pt, fill: schoolBlue)[$R_1 (+Delta R)$])
      line((0, 1.7), (2.1, 1.7), stroke: 1.3pt + schoolOrange)
      content((1.05, 2.05), text(size: 7.5pt, fill: schoolOrange)[$R_2 (-Delta R)$])
      line((-2.1, -1.7), (0, -1.7), stroke: 1.3pt + schoolOrange)
      content((-1.05, -2.08), text(size: 7.5pt, fill: schoolOrange)[$R_3 (-Delta R)$])
      line((0, -1.7), (2.1, -1.7), stroke: 1.3pt + schoolBlue)
      content((1.05, -2.08), text(size: 7.5pt, fill: schoolBlue)[$R_4 (+Delta R)$])
    }),
  ),
  caption: [Torque transducer met unbonded draden: koppel $M$ rekt $R_1, R_4$ uit (blauw) en ontspant $R_2, R_3$ (oranje)],
  label: <fig:L13-torque-balk>,
)

=== Rekstroken onder 45° op een ronde as

Torsie geeft aan het asoppervlak een zuivere schuifspanning, wat overeenkomt met maximale trek en druk onder $45 degree$ met de hartlijn (@fig:L13-torque-as). Doordat axiale krachten beide strookjes gelijk rekken, vallen die weg in het verschil van de brug. Vier strookjes op beide diagonalen (1 en 4 vooraan, 2 en 3 op de achterzijde) vormen een volle brug (@fig:L13-torque-45).

#figure(
  fig-canvas(length: 0.95cm, {
    import cetz.draw: *
    let xL = 1.8
    let xR = 8.2
    let yC = 2.1
    let R = 1.0
    let rx = 0.28

    // Aslichaam
    let ellL = range(0, 33).map(i => {
      let a = calc.pi / 2 + calc.pi * i / 32.0
      (xL + rx * calc.cos(a), yC + R * calc.sin(a))
    })
    let ellR = range(0, 33).map(i => {
      let a = -calc.pi / 2 + calc.pi * i / 32.0
      (xR + rx * calc.cos(a), yC + R * calc.sin(a))
    })
    line(..ellL, ..ellR, close: true, fill: schoolGray.lighten(82%), stroke: 0.9pt + slate)
    let ellLf = range(0, 33).map(i => {
      let a = -calc.pi / 2 + calc.pi * i / 32.0
      (xL + rx * calc.cos(a), yC + R * calc.sin(a))
    })
    line(..ellLf, stroke: 0.7pt + slate)
    let ellRf = range(0, 33).map(i => {
      let a = calc.pi / 2 + calc.pi * i / 32.0
      (xR + rx * calc.cos(a), yC + R * calc.sin(a))
    })
    line(..ellRf, stroke: (paint: slate, thickness: 0.65pt, dash: "dashed"))

    // Hartlijn als streep-puntlijn
    line((0.65, yC), (9.35, yC), stroke: (paint: slate, thickness: 0.75pt, dash: "dash-dotted"))
    content((2.3, yC - 0.38), anchor: "west", text(size: 7.2pt, fill: slate)[hartlijn])

    // Tegengestelde koppels T aan beide kanten
    // Links: voorkant beweegt OMLAAG -> / (1) rekt uit (trek +), \ (4) verkort (druk -)
    let tL = range(0, 21).map(i => {
      let a = 120.0 * calc.pi / 180.0 + 120.0 * calc.pi / 180.0 * i / 20.0
      (1.38 + 0.42 * calc.cos(a), yC + 0.92 * calc.sin(a))
    })
    line(..tL, mark: (end: "stealth", fill: schoolOrange, scale: 0.5), stroke: 1.3pt + schoolOrange)
    content((0.55, yC), anchor: "east", text(size: 9pt, weight: "bold", fill: schoolOrange)[$T$])

    // Rechts: voorkant beweegt OMHOOG
    let tR = range(0, 21).map(i => {
      let a = -60.0 * calc.pi / 180.0 + 120.0 * calc.pi / 180.0 * i / 20.0
      (8.62 + 0.42 * calc.cos(a), yC + 0.92 * calc.sin(a))
    })
    line(..tR, mark: (end: "stealth", fill: schoolOrange, scale: 0.5), stroke: 1.3pt + schoolOrange)
    content((9.45, yC), anchor: "west", text(size: 9pt, weight: "bold", fill: schoolOrange)[$T$])

    // Hulplijnen onder +-45 graden
    line((4.1, yC - 0.9), (5.9, yC + 0.9), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
    line((4.1, yC + 0.9), (5.9, yC - 0.9), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))

    // Hoekboog 45° links van het snijpunt
    let arc45 = range(0, 17).map(i => {
      let a = calc.pi - (calc.pi / 4) * i / 16.0
      (5.0 + 0.72 * calc.cos(a), yC + 0.72 * calc.sin(a))
    })
    line(..arc45, mark: (start: "stealth", end: "stealth", fill: slate, scale: 0.32), stroke: 0.7pt + slate)
    content((3.82, yC + 0.38), text(size: 7.5pt, fill: slate)[$45 degree$])

    // Geroteerd rekstrookje helper
    let rrect(cx, cy, ang-deg, len, wid, fc, sc) = {
      let a = ang-deg * calc.pi / 180.0
      let c = calc.cos(a)
      let s = calc.sin(a)
      let hl = len / 2.0
      let hw = wid / 2.0
      let rot(lx, ly) = (cx + lx * c - ly * s, cy + lx * s + ly * c)
      line(rot(-hl, -hw), rot(hl, -hw), rot(hl, hw), rot(-hl, hw), close: true, fill: fc, stroke: 1.05pt + sc)
    }

    // Strookje 1 (+45°): trek (+) in rood, pijlen langs het strookje naar buiten
    rrect(5.52, yC + 0.52, 45.0, 0.76, 0.24, schoolRed.lighten(72%), schoolRed)
    line((5.36, yC + 0.76), (5.08, yC + 0.48), mark: (end: "stealth", fill: schoolRed, scale: 0.32), stroke: 0.85pt + schoolRed)
    line((5.36, yC + 0.76), (5.64, yC + 1.04), mark: (end: "stealth", fill: schoolRed, scale: 0.32), stroke: 0.85pt + schoolRed)
    content((6.38, yC + 1.48), anchor: "west", text(size: 7.5pt, weight: "bold", fill: schoolRed)[1 ($+$): trek])

    // Strookje 4 (-45°): druk (-) in blauw, pijlen langs het strookje naar binnen
    rrect(5.52, yC - 0.52, -45.0, 0.76, 0.24, schoolBlue.lighten(72%), schoolBlue)
    line((5.08, yC - 0.48), (5.28, yC - 0.68), mark: (end: "stealth", fill: schoolBlue, scale: 0.32), stroke: 0.85pt + schoolBlue)
    line((5.64, yC - 1.04), (5.44, yC - 0.84), mark: (end: "stealth", fill: schoolBlue, scale: 0.32), stroke: 0.85pt + schoolBlue)
    content((6.38, yC - 1.48), anchor: "west", text(size: 7.5pt, weight: "bold", fill: schoolBlue)[4 ($-$): druk])

    content((5.0, 0.22), text(size: 7pt, fill: slate)[achterzijde: strookjes 2 ($-$) en 3 ($+$)])
  }),
  caption: [Koppelsensor op een ronde as: koppel $T$ aan beide kanten, hartlijn, strookjes onder $45 degree$ en richting van trek ($+$) en druk ($-$)],
  label: <fig:L13-torque-as>,
)

Een *rosette* combineert twee of drie strookjes onder $45 degree$ op één drager (@fig:L13-rosette) voor hogere nauwkeurigheid en lagere hysteresis. Gecombineerde opnemers meten kracht en koppel tegelijk (tot $plus.minus 20 "kN"$ en $plus.minus 200 "Nm"$).

#grid(
  columns: (1.45fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-torque-45.png", width: 96%),
    caption: [Vier strookjes onder $45 degree$],
    label: <fig:L13-torque-45>,
  ),
  figure(
    image("assets/L13-rosette.png", width: 80%),
    caption: [Rosettes onder $45 degree$],
    label: <fig:L13-rosette>,
  ),
)

Meer oefenvragen over kracht- en torsiesensoren staan in @ch:examenvragen.
