#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/15.temperature.pdf | examenvragen 2016, 2017, 2019, 23-24, 25-26 | oefenvragen E14-E16

= Temperatuursensoren <ch:temperatuur>

Temperatuur is een van de meest gemeten grootheden in de industrie en de meetwereld. Omdat temperatuursensoren sterk verschillen in bereik, lineariteit, reactiesnelheid en meetprincipe, bespreken we in dit hoofdstuk achtereenvolgens mechanische thermometers, weerstandsthermometers (RTD's), halfgeleidersensoren (thermistoren en junctiesensoren), contactloze stralingsthermometers (pyrometers) en thermokoppels.

== Mechanische thermometers <sec:mech-thermometer>

Een mechanische thermometer zet temperatuur $T$ zonder elektronica om in uitzetting, buiging of druk, maar reageert traag.

- *Kwikthermometer:* kwik zet bij opwarming uit volgens $Delta V = beta_p V_0 (T - T_0)$, met $beta_p = 18 dot 10^(-5) "K"^(-1)$ de uitzettingscoëfficiënt van kwik, $V_0$ het beginvolume [$"m"^3$] en $T - T_0$ het temperatuurverschil [K]. Een dun reservoir versnelt de meting en een dun capillair verhoogt de gevoeligheid. Het bereik is $0$ tot $300 degree "C"$ (tot $750 degree "C"$ met stikstof op $30 "bar"$), maar de vertraging van $30$ tot $60 "s"$ maakt hem ongeschikt voor een regelkring.
- *Bimetal thermometer:* twee metalen met verschillende uitzettingscoëfficiënt zitten op elkaar en buigen bij opwarming. De strip schakelt een thermostaat volledig aan of uit (*bang-bang*-regeling) of draait een wijzer, maar reageert in minuten en schiet daardoor voorbij het setpoint (*overshoot*). Een kleine *anticipation resistance* warmt de thermostaat licht voor, zodat hij iets vroeger uitschakelt en de overshoot kleiner wordt.
- *Fluid- en vapor-pressure thermometer:* een gesloten voeler met vloeistof (kwik, ether, petroleum) of verzadigde damp (methaan, ether, kwik) bouwt bij opwarming druk $P$ op, die een Bourdon-buis omzet in een wijzerstand of klepbeweging (bv. een thermostatische klep).

#grid(
  columns: (1.6fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L15-bimetaal.png", width: 96%),
    caption: [Bimetal thermostat en spiraalvormige thermometer (slide 6)],
    label: <fig:L15-bimetaal>,
  ),
  figure(
    image("assets/L15-anticipatie.png", width: 85%),
    caption: [Overshoot verkleinen met een anticipation resistance (slide 7)],
    label: <fig:L15-anticipatie>,
  ),
)

*Afkortingen in regelschema's (ISA-tags):* in proces- en regelschema's staat *TT* voor temperatuurtransmitter, *TC* voor regelaar, *TV* voor relais en *TCV* voor regelklep.

== Weerstandsthermometers (RTD) <sec:rtd>

Een RTD (resistance temperature detector) meet temperatuur $T$ via de weerstand $R$ van een zuiver metaal. Die weerstand stijgt met de temperatuur. Het verband wordt beschreven met een veelterm, waarin de hogere termen de kromming weergeven:

#frm(
  "Weerstand van een RTD",
  $R(T) = R_0 (1 + alpha T + beta T^2 + dots)$,
  [Algemeen model voor een metaal. Platina is het populairst.],
)

met:
- $R_0$ --- weerstand bij $0 degree "C"$ [$Omega$]
- $alpha$, $beta$ --- materiaalconstanten [$1 \/ degree "C"$], [$1 \/ degree "C"^2$]
- $T$ --- temperatuur [$degree "C"$]

De opbouw bepaalt het maximale bereik van een platina-RTD. Een dunne film gaat tot $300 degree "C"$, een wire-wound draad tot $660 degree "C"$ en een opgerolde draad (*coiled*) tot $850 degree "C"$.

#grid(
  columns: (1fr, 1.45fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L15-rtd-types.png", width: 95%),
    caption: [Dunne film, wire-wound en opgerolde draad (slide 13)],
    label: <fig:L15-rtd-types>,
  ),
  figure(
    table(
      columns: (auto, auto, auto, auto, 1fr),
      align: (left, center, right, center, left),
      table.header([*Metaal*], [*Bereik [°C]*], [*$R_0$*], [*$alpha$*], [*Eigenschappen*]),
      [Platina], [$-200$ tot $850$], [$100 thin Omega$], [$0.00385$], [uitstekende stabiliteit en corrosiebestendigheid, vrij lineair],
      [Nikkel], [$-80$ tot $260$], [$120 thin Omega$], [$0.00672$], [grotere $alpha$, maar matige stabiliteit en lineariteit],
      [Koper], [$-200$ tot $260$], [$9.035 thin Omega$], [$0.00427$], [uitstekende lineariteit, matige corrosiebestendigheid],
    ),
    caption: [Vergelijking van RTD-metalen met $R_0$ bij $0 degree "C"$ en $alpha$ in $1\/degree "C"$ (slide 14)],
    label: <fig:L15-rtd-tabel>,
  ),
)

=== Pt100 en Ni100 <sec:pt100>

Een *Pt100* is een platina-RTD met $100 thin Omega$ bij $0 degree "C"$, een bereik van $-200$ tot $850 degree "C"$ en een gevoeligheid van ongeveer $0.385 thin Omega\/degree "C"$. De sensor gedraagt zich als een eerste-ordesysteem met tijdconstante $tau = 0.1$ tot $1 "s"$ ($5$ tot $10$ keer trager met beschermbuis).

#frm(
  "Pt100",
  $R(T) = 100 + 0.390803 thin T - 5.802 dot 10^(-5) thin T^2$,
  [Niet-lineariteit van $3 %$ over $0$--$400 degree "C"$ en $7 %$ over $0$--$700 degree "C"$.],
)

Een *Ni100* heeft ook $100 thin Omega$ bij $0 degree "C"$ en een hogere gevoeligheid ($0.55 thin Omega\/degree "C"$), maar een kleiner bereik ($-60$ tot $160 degree "C"$) en een sterkere kromming.

#frm(
  "Ni100",
  $R(T) = 100 + 0.5485 thin T + 6.65 dot 10^(-4) T^2 \ + 2.805 dot 10^(-9) T^4 - 2 dot 10^(-15) T^6$,
  [Hogere machten nodig omdat nikkel minder lineair is dan platina.],
)

met:
- $R(T)$ --- weerstand van de sensor [$Omega$]
- $T$ --- temperatuur [$degree "C"$]

Je werkt het liefst in het bijna lineaire gebied, zodat de gevoeligheid constant blijft en er geen complexe veelterminterpolatie nodig is om uit $R$ de temperatuur $T$ te bepalen.

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L15-pt100.png", width: 96%),
    caption: [Gevoeligheid van een Pt100 tegenover een type S-thermokoppel (slide 15)],
    label: <fig:L15-pt100>,
  ),
  table(
    columns: (1fr, 1fr),
    table.header[*Voordelen RTD*][*Nadelen RTD*],
    [eenvoudig en universeel \ goedkoop en vervangbaar],
    [bereik stopt bij $850 degree "C"$ \ absolute nauwkeurigheid beperkt tot $0.4 degree "C"$],
  ),
)

=== Self-heating <sec:zelfopwarming>

Je meet de weerstand $R$ door een stroom $I$ door de sensor te sturen. Die stroom ontwikkelt in de weerstand $R$ een vermogen $P = I^2 R$, waardoor de sensor zichzelf opwarmt. De meting valt dus hoger uit dan de echte temperatuur $T$. Je beperkt dit met koeling, een lagere voedingsspanning of *stroompulsen* in plaats van een constante stroom.

#oefening(title: "Self-heating van een Pt100 in een brug")[
  *Gegeven:* een Wheatstonebrug (@sec:wheatstonebrug) met $R = 100 Omega$, $Delta R = 0.1 Omega$ en $V_B = 10 "V"$. Een vermogen van $10 "mW"$ in de sensor geeft $+0.3 degree "C"$ fout.

  *Gevraagd:* de meetstroom $I_R$, het vermogen $P$ in de sensor en de temperatuurfout $Delta T$.

  *Oplossing:*
  De sensor staat in serie met de andere weerstand van zijn brugtak, dus de stroom volgt uit de wet van Ohm over die tak:
  $ I_R = V_B / (2 R + Delta R) = 10 / 200.1 approx 50 "mA" $

  Die stroom ontwikkelt in de sensor een vermogen:
  $ P = I_R^2 (R + Delta R) = (0.050)^2 dot 100.1 approx 250 "mW" $

  Stel dat de opwarming evenredig is met het vermogen. Dan schaal je de gekende fout $Delta T_10$ bij $P_10 = 10 "mW"$:
  $ Delta T = P / P_10 Delta T_10 = 250 / 10 dot 0.3 = 7.5 degree "C" $

  *Kerninzicht:* een voedingsspanning die gewoon lijkt, geeft bij een Pt100 al een grote fout. Verlaag daarom $V_B$ of meet met pulsen.
]

In @fig:L15-pt100-meting is deze opstelling weergegeven: de Pt100 ($R + Delta R$) staat in één tak van de brug en moet met een voldoende kleine stroom worden gevoed om self-heating te vermijden.

#figure(
  fig-canvas({
    import cetz.draw: *
    let r-diag(p0, p1, dx_lbl, lbl, var: false) = {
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
        line(pts.at(i), pts.at(i + 1), stroke: 0.9pt + if var { schoolBlue } else { slate })
      }
      line(pts.last(), p1, stroke: 0.8pt + slate)
      content((mx + dx_lbl.at(0), my + dx_lbl.at(1)), text(size: 8.5pt)[#lbl])
      if var {
        fig-pijl-lijn((mx - 0.35, my - 0.38), (mx - 0.35, my + 0.42), dubbel: false)
      }
    }

    let top = (2.1, 3.8)
    let bot = (2.1, 0.4)
    let left = (0.4, 2.1)
    let right = (3.8, 2.1)

    r-diag(left, top, (-0.55, 0.35), $R$)
    r-diag(top, right, (0.55, 0.35), $R$)
    r-diag(left, bot, (-0.55, -0.35), $R$)
    r-diag(bot, right, (0.85, -0.35), $R + Delta R$, var: true)

    // Voeding V_B en massa
    line(top, (2.1, 4.25), stroke: 0.8pt + slate)
    content((2.1, 4.48), text(size: 8.5pt, weight: "bold")[$V_B$])
    line(bot, (2.1, 0.1), stroke: 0.8pt + slate)
    line((1.82, 0.1), (2.38, 0.1), (2.1, -0.25), close: true, fill: white, stroke: 0.8pt + slate)

    // Bruguitgang V_o
    line(left, (1.5, 2.1), stroke: 0.8pt + slate)
    line((2.7, 2.1), right, stroke: 0.8pt + slate)
    circle((1.5, 2.1), radius: 0.055, fill: white, stroke: 0.8pt + slate)
    circle((2.7, 2.1), radius: 0.055, fill: white, stroke: 0.8pt + slate)
    content((2.1, 2.1), text(size: 8.5pt, weight: "bold")[$V_o$])
    for pt in (top, bot, left, right) {
      circle(pt, radius: 0.05, fill: slate, stroke: none)
    }
  }),
  caption: [Pt100 in een brug met een kleine stroom (slide 17)],
  label: <fig:L15-pt100-meting>,
)

=== Kabelweerstand <sec:kabelweerstand>

De twee kabels naar de sensor staan in serie met de Pt100. De meter telt hun weerstand dus mee en leest een te hoge temperatuur af.

#oefening(title: "Fout door kabelweerstand")[
  *Gegeven:* temperatuurcoëfficiënt $alpha = 0.00385 "1/"degree"C"$ (DIN 43760), $R_0 = 100 Omega$ en totale kabelweerstand $L_1 + L_2 = 10 Omega$.

  *Gevraagd:* de temperatuurfout $Delta T$.

  *Oplossing:*
  De gevoeligheid $S$ zegt hoeveel de weerstand per graad verandert:
  $ S = alpha R_0 = 0.00385 dot 100 = 0.385 Omega\/degree "C" $

  De meter ziet de kabelweerstand als extra sensorweerstand. Delen door de gevoeligheid zet die weerstand om in graden:
  $ Delta T = (L_1 + L_2) / (alpha R_0) = 10 / 0.385 approx 26 degree "C" $

  *Kerninzicht:* een Pt100 verandert weinig per graad, dus een kleine kabelweerstand geeft al een grote fout. Een koperkabel van $10 "m"$ met ongeveer $0.5 Omega$ geeft al meer dan $1 degree "C"$ fout.
]

#grid(
  columns: (1.35fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    De oplossing is een *4-draadsmeting* (Kelvin). Twee draden voeren de stroom $I$, en twee aparte meetdraden meten de spanning $V$ rechtstreeks over de sensor. Door die meetdraden loopt bijna geen stroom, waardoor er geen spanning over valt en de kabelweerstand volledig wegvalt uit $R = V \/ I$ (@sec:sc-bekabeling).
  ],
  figure(
    image("assets/L15-kabelweerstand.png", width: 92%),
    caption: [Invloed van de kabelweerstand en 4-draads Kelvin-meting (slide 18)],
    label: <fig:L15-kabelweerstand>,
  ),
)

#waarschuwing(title: "Valkuil bij RTD's: haal deze twee oplossingen niet door elkaar")[
  - *Self-heating ($P = I^2 R$)* beperk je met *stroompulsen*, een lagere stroom of koeling.
  - *Kabelweerstand* elimineer je met een *4-draadsmeting (Kelvin)*. De meetstroom door de sensor verandert daardoor niet, dus vier draden lossen self-heating *niet* op.
]

#examenvraag("25-26 vraag 19", [Met een RTD-temperatuursensor ...],
  opties: (
    [kan je een passieve sensor bouwen],
    [kan je de eigenopwarming beperken door met stroompulsen te meten],
    [kan je de eigenopwarming beperken met een vierdraadsmeting (Kelvin)],
    [kan je temperaturen tot $1500 degree "C"$ meten],
  ),
  juist: "B",
)[Korte stroompulsen houden het gemiddelde vermogen $I^2 R$ in de sensor laag.
  - *A* is fout, want een RTD heeft excitatie nodig en is dus actief.
  - *C* is fout, want vier draden halen alleen de kabelweerstand weg en veranderen de opwarming niet.
  - *D* is fout, want het bereik stopt bij $850 degree "C"$.]

== Halfgeleidersensoren: thermistoren en junctiesensoren <sec:thermistor>

Halfgeleidersensoren benutten de sterke temperatuurafhankelijkheid van halfgeleiders, keramiek of polymeren.

- *Siliciumweerstand:* heeft een nominale weerstand van $100 thin Omega$ tot $10 "k"Omega$ ($1$ tot $20 %$ tolerantie), een bereik van $-65$ tot $200 degree "C"$ en een lineariteit van $plus.minus 0.5 %$.
- *PTC-thermistor* (*positive temperature coefficient*): de weerstand $R$ stijgt zeer steil in een klein temperatuurgebied, waardoor hij dient als overbelastingsbeveiliging (bv. in motorwikkelingen).
- *NTC-thermistor* (*negative temperature coefficient*): de weerstand $R$ daalt exponentieel als de temperatuur $T$ stijgt. Hij is zeer gevoelig maar sterk niet-lineair en heeft een klein bereik (typisch $-40$ tot $100 degree "C"$, $R_(25) = 5$ tot $220 "k"Omega$). Een parallelweerstand $R_"linear"$ in een spanningsdeler met $R_"bias"$ maakt de uitgang rond één werkpunt bijna lineair.

#frm(
  "NTC-thermistor",
  $R = R_0 e^(beta (1 / T - 1 / T_0))$,
  [Zeer gevoelig rond één werkpunt, maar sterk niet-lineair en klein bereik.],
)

met:
- $R_0$ --- weerstand bij de referentietemperatuur $T_0$ [$Omega$]
- $beta$ --- materiaalconstante (typisch $3435$ tot $4190 "K"$) [K]
- $T$, $T_0$ --- absolute temperatuur en referentietemperatuur [K] (zet graden Celsius altijd eerst om naar kelvin!)

#figure(
  image("assets/L15-ntc.png", width: 9.5cm),
  caption: [Exponentiële NTC-curve en linearisatie met $R_"linear"$ en $R_"bias"$ (slide 26)],
  label: <fig:L15-ntc>,
)

=== Junctiesensoren <sec:junctiesensoren>

Een *junctiesensor* benut de temperatuurafhankelijkheid van de basis-emitterspanning $V_(B E)$ van een bipolaire transistor. Bij constante collectorstroom $I_c$ *daalt* $V_(B E)$ met ongeveer $-2 "mV/K"$ als de temperatuur stijgt, omdat de verzadigingsstroom $I_s$ zelf sterk toeneemt met $T$ en die stijging in de noemer van de logaritme de expliciete factor $T$ overheerst:

#frm(
  "Basis-emitterspanning",
  $V_(B E) = (k T) / q ln(I_c / I_s)$,
  [Daalt netto met $T$ door de sterke temperatuurstijging van $I_s$, die bovendien per transistor verschilt.],
)

met:
- $V_(B E)$ --- basis-emitterspanning [V]
- $T$ --- absolute temperatuur [K]
- $I_c$, $I_s$ --- collectorstroom en verzadigingsstroom [A]
- $k = 1.38 dot 10^(-23) "J/K"$ --- constante van Boltzmann
- $q = 1.602 dot 10^(-19) "C"$ --- elementaire lading

Omdat $I_s$ sterk van $T$ afhangt en per exemplaar verschilt, vergelijk je één transistor met $N$ identieke transistoren in parallel die samen dezelfde stroom $I_c$ voeren (elk krijgt $I_c \/ N$). In het verschil $Delta V_(B E) = V_(B E) - V_N$ vallen $I_c$ en $I_s$ volledig weg via de logaritmeregel, zodat pas dit spanningsverschil zuiver lineair *stijgt* met de absolute temperatuur $T$:
$ ln(I_c / I_s) - ln(I_c / (N I_s)) = ln N $

#frm(
  "PTAT-spanning",
  $Delta V_(B E) = V_(B E) - V_N = (k T) / q ln N$,
  [Proportional to absolute temperature (PTAT): hangt alleen van $T$ en bekende constanten af.],
)

met:
- $Delta V_(B E)$ --- spanningsverschil [V]
- $V_N$ --- basis-emitterspanning van elk van de $N$ parallelle transistoren [V]
- $N$ --- aantal parallelle transistoren [-]

Geïntegreerde junctiesensoren versterken $Delta V_(B E)$ tot typisch $10$ of $20 "mV"\/degree "C"$ over $-40$ tot $125 degree "C"$ (nauwkeurigheid typisch $plus.minus 2 degree "C"$, niet-lineariteit $plus.minus 0.5 degree "C"$).

#figure(
  image("assets/L15-junction.png", width: 8.5cm),
  caption: [Eén transistor tegenover $N$ parallelle transistoren (slide 27)],
  label: <fig:L15-junction>,
)

#examenbox[Herken het verschil tussen de schakeling met 1 transistor en die met $N$ parallelle transistoren (@fig:L15-junction). Je hoeft ze op het examen niet zelf te tekenen.]

== Stralingsthermometrie <sec:stralingsmeting>

Een pyrometer meet temperatuur $T$ zonder contact. Elk voorwerp straalt infrarode energie uit, en hoe warmer het is, hoe groter de totale uitgezonden stralingsenergie (stralingsflux $E$), zodat de temperatuur volgt uit $T = f(E)$. Het bijhorende uitgestraalde vermogen $P$ (de stralingsflux per tijdseenheid) stijgt volgens de wet van Stefan-Boltzmann met de vierde macht van de temperatuur:

$ P = epsilon sigma A T^4 $

met:
- $P$ --- uitgestraald vermogen [W]
- $epsilon$ --- emissiviteit van het oppervlak [-]
- $sigma = 5.67 dot 10^(-8) "W/(m"^2 "K"^4")"$ --- constante van Stefan-Boltzmann
- $A$ --- stralend oppervlak [$"m"^2$]
- $T$ --- absolute temperatuur [K]

De pyrometer rekent van $P$ terug naar $T$ en moet daarvoor $epsilon$ kennen. Een verkeerd ingestelde emissiviteit is daarom een grote foutbron. Een blank metaal heeft $epsilon approx 0.1$ en geoxideerd staal $epsilon approx 0.8$. Een blinkend oppervlak straalt dus weinig uit en is zo goed als niet te meten.

#table(
  columns: (1fr, 1fr),
  table.header[*Voordelen van een pyrometer*][*Nadelen van een pyrometer*],
  [contactloos, ook voor bewegende voorwerpen], [blinkende voorwerpen niet meetbaar],
  [tot $2500 degree "C"$], [meet alleen de oppervlaktetemperatuur],
  [kleine thermische massa], [],
)

== Thermokoppels <sec:thermokoppel>

Een thermokoppel zet een temperatuur $T$ om in een spanning $V$. Twee verschillende metalen die elektrisch met elkaar verbonden zijn, vormen een *junctie*. Boven $0 "K"$ ontstaat over die junctie een spanning die van de temperatuur afhangt, het *Seebeck-effect*. Solderen is daarvoor niet nodig, een goed contact volstaat. In een klein temperatuurgebied is de spanning ongeveer evenredig met de temperatuur:

#frm(
  "Seebeck-spanning",
  $V = alpha_s T$,
  [De coëfficiënt $alpha_s$ hangt af van het metaal en van de temperatuur.],
)

met:
- $V$ --- spanning over de junctie [$mu"V"$]
- $alpha_s$ --- Seebeckcoëfficiënt [$mu"V/K"$]
- $T$ --- temperatuur [K]

De coëfficiënt $alpha_s$ verandert zelf met de temperatuur $T$. Een thermokoppel is daarom niet perfect lineair, en in de praktijk gebruik je tabellen of curves per type.

#figure(
  image("assets/L15-seebeck.png", width: 12cm),
  caption: [Seebeckcoëfficiënten van metalen en thermokoppels bij 273 K en 300 K (slide 37)],
  label: <fig:L15-seebeck>,
)

=== Meten met een thermokoppel <sec:tk-meten>

Je wilt de spanning $V_(a b)$ van de junctie tussen de metalen A en B meten. De aansluitingen van de voltmeter zijn echter van een derde metaal C. Daardoor ontstaan twee extra juncties met spanningen $V_(a c)$ en $V_(b c)$, die mee in de meting zitten.

#figure(
  fig-canvas({
    import cetz.draw: *
    let dot-blauw(pt) = circle(pt, radius: 0.07, fill: schoolBlue, stroke: 0.5pt + deepblue)

    // Boven: twee extra juncties V_ac en V_bc aan de klemmen
    content((3.1, 5.15), text(size: 8pt)[Metaal C])
    content((5.5, 5.15), text(size: 8pt)[Metaal A])
    content((3.1, 3.45), text(size: 8pt)[Metaal C])
    content((5.5, 3.45), text(size: 8pt)[Metaal B])
    line((1.4, 4.75), (6.0, 4.75), (6.45, 4.3), (6.0, 3.85), (1.4, 3.85), close: true, stroke: 0.8pt + slate)
    circle((1.4, 4.3), radius: 0.25, fill: white, stroke: 0.8pt + slate)
    content((1.4, 4.3), text(size: 8pt)[$V$])
    content((0.8, 4.3), text(size: 8.5pt)[$V_m$])
    dot-blauw((4.4, 4.75))
    content((4.4, 4.48), text(size: 7.5pt)[$V_(a c)$])
    dot-blauw((4.4, 3.85))
    content((4.4, 3.58), text(size: 7.5pt)[$V_(b c)$])
    dot-blauw((6.45, 4.3))
    content((7.25, 4.3), text(size: 8pt)[Junctie])

    // Onder: tweede meetjunctie tussen A en B zodat beide aansluitingen Metaal A zijn
    content((3.1, 2.55), text(size: 8pt)[Metaal C])
    content((5.5, 2.55), text(size: 8pt)[Metaal A])
    content((5.45, 1.25), text(size: 8pt)[Metaal B])
    content((3.1, -0.1), text(size: 8pt)[Metaal C])
    content((5.5, -0.1), text(size: 8pt)[Metaal A])
    line((1.4, 2.2), (6.0, 2.2), (6.45, 1.8), (6.0, 1.45), (4.6, 1.45), (4.6, 1.0), (6.0, 1.0), (6.45, 0.62), (6.0, 0.25), (1.4, 0.25), close: true, stroke: 0.8pt + slate)
    circle((1.4, 1.22), radius: 0.25, fill: white, stroke: 0.8pt + slate)
    content((1.4, 1.22), text(size: 8pt)[$V$])
    content((0.8, 1.22), text(size: 8.5pt)[$V_m$])
    dot-blauw((4.4, 2.2))
    content((4.4, 1.93), text(size: 7.5pt)[$T_3$])
    dot-blauw((4.4, 0.25))
    content((4.4, 0.52), text(size: 7.5pt)[$T_4$])
    dot-blauw((6.45, 1.8))
    content((7.35, 1.8), text(size: 8pt)[Junctie ($T_1$)])
    dot-blauw((6.45, 0.62))
    content((7.35, 0.62), text(size: 8pt)[Junctie ($T_2$)])
  }),
  caption: [Een extra metaal C geeft twee extra juncties (slide 35)],
  label: <fig:L15-tk-juncties>,
)

De oplossing is een tweede junctie tussen A en B, zodat beide aansluitdraden naar de voltmeter uit metaal A bestaan. De kring telt dan vier juncties: twee meetjuncties op $T_1$ en $T_2$, en twee klemmen op $T_3$ en $T_4$. De voltmeter meet hun som:
$ V_m = V_(c a)(T_3) + V_(a b)(T_1) + V_(b a)(T_2) + V_(a c)(T_4) $

De twee klemmen zijn dezelfde metaalovergang in omgekeerde volgorde. Houd je ze op dezelfde temperatuur ($T_3 = T_4$), dan is $V_(c a) = -V_(a c)$ en vallen ze tegen elkaar weg:

#frm(
  "Gemeten spanning",
  $V_m = V_(a b) + V_(b a)$,
  [De spanning hangt af van het temperatuurverschil tussen de twee juncties, niet van de absolute temperatuur van één junctie.],
)

met:
- $V_m$ --- spanning die de voltmeter meet [V]
- $V_(a b)$, $V_(b a)$ --- spanning van de junctie A naar B en van de junctie B naar A [V]

Deze som is in werkelijkheid een verschil. De tweede junctie staat omgekeerd in de kring, van B naar A, dus $V_(b a)(T_2) = -V_(a b)(T_2)$. Invullen geeft:
$ V_m = V_(a b)(T_1) - V_(a b)(T_2) $

Zijn beide juncties even warm ($T_1 = T_2$), dan is $V_m = 0$. Je kent de temperatuur van het meetpunt dus pas als je die van de andere junctie, de referentie, kent. In de klassieke opstelling zit de referentiejunctie in een ijsbad van $0 degree "C"$. In de figuur hieronder neem je daarvoor junctie $T_1$.

#figure(
  image("assets/L15-tk-twee.png", width: 10cm),
  caption: [Thermokoppel met twee juncties en twee aansluitklemmen (slide 36)],
  label: <fig:L15-tk-twee>,
)

Hetzelfde geldt met koperdraden naar de voltmeter: zolang beide overgangen naar koper even warm zijn, heffen hun spanningen elkaar op en meet de voltmeter $V = V_1 - V_2$, het verschil van de twee junctiespanningen. Sluit je daarentegen de twee metalen A en B zonder hoogohmige voltmeter rechtstreeks in een gesloten lus met totale weerstand $R$, dan drijft datzelfde spanningsverschil een kringstroom $I = (V_1 - V_2) / R$ aan.

=== Types <sec:tk-types>

Thermokoppels worden gestandaardiseerd aangeduid met een lettercode per metaalcombinatie. @fig:L15-tk-types geeft een overzicht van de belangrijkste types, hun temperatuurbereik en hun gevoeligheid.

#figure(
  image("assets/L15-tk-types.png", width: 13.0cm),
  caption: [Types thermokoppels: bereik, gevoeligheid en eigenschappen (slide 40)],
  label: <fig:L15-tk-types>,
)

Het metaalpaar bepaalt het bereik en de gevoeligheid. Type K (NiCr-NiAl, $approx 40 mu"V"\/degree "C"$) is vrij lineair en heeft een groot bereik, en type N lijkt daarop. Type T (koper-constantaan) is nauwkeurig tot $plus.minus 1 degree "C"$ en bruikbaar tot $-200 degree "C"$. Type J is goedkoop en type E het gevoeligst. De platina-types S, R en B dienen voor hoge temperaturen, maar zijn weinig gevoelig en niet lineair. Voor nog hogere temperaturen, tot ongeveer $2300 degree "C"$, bestaat type C (wolfraam-renium).

=== Cold junction reference <sec:koude-las>

Een thermokoppel meet alleen het temperatuurverschil tussen meetpunt $T_1$ en referentielas (*cold junction*) $T_2$. Je moet $T_2$ dus altijd kennen, en beide aansluitklemmen op het meettoestel moeten exact even warm blijven zodat parasitaire juncties elkaar opheffen.

De klassieke referentie is een *ijsbad* op $0 degree "C"$. In de praktijk laat men beide draden eindigen op een goed warmtegeleidend *isotherm blok* (gelijke klemtemperatuur $T_2$). Een aparte temperatuursensor meet $T_2$, en een compensatieschakeling (bv. een opamp-circuit of een geïntegreerde compensatiechip) telt de ontbrekende spanning $V_"comp" = V(T_2) - V(0 degree "C")$ bij het thermokoppelsignaal op.

$ V_"out" = V(T_1) - V(T_2) + V_"comp" = V(T_1) - V(0 degree "C") $

met:
- $V_"out"$ --- gecompenseerde uitgangsspanning, identiek aan meten met een ijsbad [V]
- $V(T)$ --- thermokoppelspanning bij temperatuur $T$ [V]
- $V_"comp"$ --- compensatiespanning uit de sensor op het isotherme blok [V]

#grid(
  columns: (1fr, 1fr),
  gutter: 0.9em,
  align: horizon,
  figure(
    image("assets/L15-koudelas-ijs.png", width: 98%),
    caption: [Referentielas in een ijsbad (slide 42)],
    label: <fig:L15-koudelas-ijs>,
  ),
  figure(
    image("assets/L15-koudelas-sensor.png", width: 98%),
    caption: [Compensatie met aparte sensor (slide 43)],
    label: <fig:L15-koudelas-sensor>,
  ),
)

#figure(
  image("assets/L15-koudelas-blok.png", width: 8cm),
  caption: [Draden op een isotherm blok (slide 44)],
  label: <fig:L15-koudelas-blok>,
)

#examenbox[Herken het basisprincipe en de opstellingen voor cold junction compensation (@fig:L15-tk-twee, @fig:L15-koudelas-ijs en @fig:L15-koudelas-sensor). Vergeet bij berekeningen nooit $T_2$ op te tellen: $T_1 = U / S + T_2$ (bv. $(11.3 "mV") / (41 thin mu"V/"degree"C") + 25 degree"C" approx 300 degree"C"$).]

#table(
  columns: (1fr, 1fr),
  table.header[*Voordelen van een thermokoppel*][*Nadelen van een thermokoppel*],
  [eenvoudig, universeel, goedkoop en vervangbaar \ tot $1700 degree "C"$ (speciale types hoger) \ explosieveilig met transmitter in de kop],
  [minder geschikt voor lage temperaturen \ nauwkeurige bekabeling is duur],
)

#examenvraag("25-26 vraag 18", [Met thermokoppels ...],
  opties: (
    [kun je niet meten onder $0 degree "C"$],
    [kan je een temperatuur van $1000 degree "C"$ opmeten],
    [is de uitgangsspanning proportioneel met het temperatuurverschil tussen de twee juncties],
    [moet je altijd 2 externe juncties opmeten],
  ),
  juist: "C",
)[C beschrijft het werkingsprincipe, want de spanning komt van het temperatuurverschil tussen de twee juncties. B is ook waar (type K meet tot $1200 degree "C"$), maar C gaat voor.
  - *A* is fout, want type T meet tot $-200 degree "C"$.
  - *D* is fout, want op een gelijke klemtemperatuur vallen de externe juncties vanzelf weg.]

== Vergelijking van temperatuursensoren <sec:temp-vergelijking>

#figure(
  {
    set par(justify: false)
    table(
      columns: 5,
      align: (left, center, center, center, center),
      table.header[][Thermistor][RTD][Thermokoppel][Halfgeleider],
      [Bereik [$degree "C"$]], [$-55$ tot $125$], [$-200$ tot $850$], [$-200$ tot $2000$], [$-50$ tot $150$],
      [Lineariteit], [exponentieel], [vrij lineair], [vrij lineair], [best],
      [Gevoeligheid], [hoog], [laag], [middel], [hoogst],
      [Respons], [snel], [traag], [snel tot traag], [traag],
      [Excitatie], [nodig], [nodig], [niet nodig], [nodig],
      [Stabiliteit op lange termijn], [laag], [hoog], [hoog], [middel],
      [Self-heating], [ja], [ja], [nee], [ja],
      [Kost], [laag], [laag (film) tot \ hoog (draad)], [middel tot hoog], [laag tot middel],
    )
  },
  caption: [Vergelijking van temperatuursensoren: thermistor, RTD, thermokoppel en halfgeleidersensor (slide 49)],
  label: <fig:L15-overzicht>,
)

De overige examenvragen over temperatuursensoren staan in @ch:examenvragen.
