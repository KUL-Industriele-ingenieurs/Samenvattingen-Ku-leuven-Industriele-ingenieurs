#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/15.temperature.pdf | examenvragen 2016, 2017, 2019, 23-24, 25-26 | oefenvragen E14-E16

= Temperatuursensoren <ch:temperatuur>

== Mechanische thermometers <sec:mech-thermometer>

Een mechanische thermometer zet een temperatuur $T$ om in een lengte, een hoek of een druk. Daarvoor is geen elektronica nodig, maar de meting is traag.

Een *kwikthermometer* steunt op de uitzetting van kwik. De volumetoename $Delta V$ is evenredig met de temperatuurstijging:

$ Delta V = beta_p V_0 (T - T_0) quad "met" quad beta_p = 1 / V (partial V) / (partial T) $

met:
- $Delta V$ --- volumetoename [$"m"^3$]
- $beta_p$ --- uitzettingscoëfficiënt bij constante druk, voor kwik $18 dot 10^(-5)$ [1/K]
- $V_0$, $V$ --- beginvolume en huidig volume [$"m"^3$]
- $T$, $T_0$ --- temperatuur en begintemperatuur [K]

Een dun glazen reservoir geeft een snelle respons, en een dun capillair geeft een grote gevoeligheid. Het bereik is $0$ tot $300 degree "C"$, en met stikstof op $30 "bar"$ boven het kwik tot $750 degree "C"$. Het reservoirvolume zorgt voor een vertraging van $30$ tot $60 "s"$, waardoor een kwikthermometer niet in een regelkring past.

Een *bimetal thermometer* bestaat uit twee op elkaar bevestigde metalen met een verschillende uitzettingscoëfficiënt. Bij opwarming zet de ene kant meer uit dan de andere, waardoor de strip buigt. Die buiging bedient een thermostaatschakelaar of draait de wijzer van een spiraalthermometer. De respons duurt minuten.

Een *fluid pressure thermometer* heeft een gesloten voeler met kwik, ether of petroleum. De vloeistof wil uitzetten bij opwarming, waardoor de druk $P$ stijgt. Een Bourdon-buis zet die drukstijging om in een draaiende wijzer. Een *vapor pressure thermometer* werkt op dezelfde manier met een verzadigde damp van methaan, ether of kwik.

Zulke drukelementen kunnen rechtstreeks een klep bedienen. Een thermostatische klep sluit bijvoorbeeld wanneer het warmer wordt, en een thermische regelklep past zo het debiet aan. In regelschema's staat TT voor temperatuurtransmitter, TC voor temperatuurregelaar, TV voor temperatuurrelais en TCV voor temperatuurregelklep.

#figure(
  image("assets/L15-bimetaal.png", width: 11cm),
  caption: [Bimetal thermostat en spiraalvormige bimetal thermometer (slide 6)],
  label: <fig:L15-bimetaal>,
)

Een bimetal thermostat schakelt de verwarming volledig aan of volledig uit, wat *bang-bang* regeling heet. De strip en de kamer reageren traag, waardoor de temperatuur $T$ voorbij de ingestelde waarde schiet.

Een *anticipation resistance* verkleint die overshoot. Dat is een klein verwarmingselement dat de thermostaat zelf extra opwarmt. De thermostaat is daardoor warmer dan de kamer, zodat hij de verwarming iets vroeger uitschakelt.

#figure(
  image("assets/L15-anticipatie.png", width: 5.0cm),
  caption: [Overshoot verkleinen met een anticipation resistance (slide 7)],
  label: <fig:L15-anticipatie>,
)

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

De opbouw bepaalt het maximale bereik. Een dunne film gaat tot $300 degree "C"$, een wire wound draad tot $660 degree "C"$ en een opgerolde draad tot $850 degree "C"$. Platina is zeer stabiel, goed corrosiebestendig en vrij lineair. Nikkel en koper zijn de andere materialen (@fig:L15-rtd-tabel).

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L15-rtd-types.png", width: 100%),
    caption: [Dunne film, wire wound draad en opgerolde draad (slide 13)],
    label: <fig:L15-rtd-types>,
  ),
  figure(
    image("assets/L15-rtd-tabel.png", width: 100%),
    caption: [Materialen voor RTD's (slide 14)],
    label: <fig:L15-rtd-tabel>,
  ),
)

=== Pt100 en Ni100 <sec:pt100>

Een *Pt100* is een platina RTD met $100 Omega$ bij $0 degree "C"$. Het bereik is $-200$ tot $850 degree "C"$ en de gevoeligheid ongeveer $0.385 Omega\/degree "C"$. De sensor gedraagt zich als een eerste-ordesysteem met een tijdsconstante $tau$ van $0.1$ tot $1 "s"$. Met een beschermbuis errond is $tau$ $5$ tot $10$ keer groter.

#frm(
  "Pt100",
  $R(T) = 100 + 0.390803 thin T - 5.802 dot 10^(-5) thin T^2$,
  [De niet-lineariteit is $3 %$ tussen $0$ en $400 degree "C"$ en $7 %$ tussen $0$ en $700 degree "C"$.],
)

met:
- $R(T)$ --- weerstand van de sensor [$Omega$]
- $T$ --- temperatuur [$degree "C"$]

Je werkt het liefst in het gebied waar de curve bijna lineair is. Daar volgt $T$ eenvoudig en eenduidig uit de gemeten $R$. Met een veelterm van hogere orde moet je de vergelijking oplossen naar $T$, en die heeft meerdere oplossingen.

Een *Ni100* heeft ook $100 Omega$ bij $0 degree "C"$, maar een kleiner bereik van $-60$ tot $160 degree "C"$. De gevoeligheid is met ongeveer $0.55 Omega\/degree "C"$ groter dan bij platina.

#frm(
  "Ni100",
  $R(T) = 100 + 0.5485 thin T + 6.65 dot 10^(-4) T^2 \ + 2.805 dot 10^(-9) T^4 \ - 2 dot 10^(-15) T^6$,
  [Meer termen dan bij platina, want nikkel is minder lineair.],
)

met:
- $R(T)$ --- weerstand van de sensor [$Omega$]
- $T$ --- temperatuur [$degree "C"$]

#figure(
  image("assets/L15-pt100.png", width: 11cm),
  caption: [Pt100-gevoeligheid ($Delta Omega \/ degree "C"$) tegenover een type S-thermokoppel ($mu"V" \/ degree "C"$) in functie van de temperatuur (slide 15)],
  label: <fig:L15-pt100>,
)

#table(
  columns: (1fr, 1fr),
  table.header[*Voordelen van een RTD*][*Nadelen van een RTD*],
  [eenvoudig en universeel], [bereik stopt bij $850 degree "C"$],
  [goedkoop en vervangbaar], [absolute nauwkeurigheid beperkt tot $0.4 degree "C"$],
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

De oplossing is een *4-draadsmeting* (Kelvin). Twee draden voeren de stroom, en twee andere draden meten de spanning over de sensor. Door die meetdraden loopt vrijwel geen stroom, waardoor er geen spanning over valt. De weerstand $R = V \/ I$ bevat dus geen kabelweerstand meer (@sec:sc-bekabeling).

#figure(
  image("assets/L15-kabelweerstand.png", width: 6.5cm),
  caption: [Invloed van de kabelweerstand op de meting (slide 18)],
  label: <fig:L15-kabelweerstand>,
)

#examenvraag("25-26 vraag 19", [Met een RTD-temperatuursensor ...],
  opties: (
    [kan je een passieve sensor bouwen],
    [kan je de eigenopwarming beperken door met stroompulsen te meten],
    [kan je de eigenopwarming beperken met een vierdraadsmeting (Kelvin)],
    [kan je temperaturen tot $1500 degree "C"$ meten],
  ),
  juist: "B",
)[Stroompulsen zijn kort, waardoor het gemiddelde vermogen $I^2 R$ in de sensor klein blijft.
  - *A* is fout, een RTD is actief en heeft excitatie nodig.
  - *C* is fout, een vierdraadsmeting haalt alleen de kabelweerstand weg. De stroom door de sensor, en dus de opwarming, blijft dezelfde.
  - *D* is fout, het bereik stopt bij $850 degree "C"$.]

== Halfgeleidersensoren: thermistoren en junctiesensoren <sec:thermistor>

Halfgeleidersensoren gebruiken de sterke temperatuurafhankelijkheid van halfgeleiders en verwante materialen. Het kan gaan om een siliciumweerstand, een thermistor of een junctiesensor.

Een *siliciumweerstand* heeft een temperatuurcoëfficiënt $alpha = 0.7 %\/degree "C"$ en een lineariteit van $plus.minus 0.5 %$. Het bereik is $-65$ tot $200 degree "C"$. De nominale weerstand ligt tussen $10 Omega$ en $10 "k"Omega$, met een tolerantie van $1$ tot $20 %$.

Een *thermistor* is een temperatuurgevoelige weerstand uit keramiek of polymeer. Je kiest hem op basis van de weerstandswaarde, de temperatuurcoëfficiënt, de tijdsconstante en de maximale spanning. Bij een *PTC* (positive temperature coefficient) stijgt de weerstand $R$ met de temperatuur $T$, met een zeer grote $alpha$ in een beperkt bereik. Daardoor dient hij als overbelastingsbeveiliging, bijvoorbeeld in motorwikkelingen.

Bij een *NTC* (negative temperature coefficient) daalt de weerstand $R$ als de temperatuur $T$ stijgt. Dat verloop is exponentieel:

#frm(
  "NTC-thermistor",
  $R = R_0 e^(beta (1 / T - 1 / T_0))$,
  [Zeer gevoelig, maar sterk niet-lineair.],
)

met:
- $R_0$ --- weerstand bij de referentietemperatuur $T_0$ [$Omega$]
- $beta$ --- materiaalconstante [K]
- $T$, $T_0$ --- absolute temperatuur en referentietemperatuur [K]

Een typische NTC heeft bij $25 degree "C"$ een weerstand van $5$ tot $220 "k"Omega$ en een $beta$ van $3435$ tot $4190 "K"$, met een bereik van $-40$ tot $100 degree "C"$. Door de grote gevoeligheid is hij nauwkeurig rond een werkpunt, maar de kromme moet je corrigeren. Dat kan met een tabel of met een schakeling. Een weerstand $R_"linear"$ parallel over de thermistor, in een spanningsdeler met $R_"bias"$, maakt de uitgang bijna lineair.

#figure(
  image("assets/L15-ntc.png", width: 12cm),
  caption: [NTC-curve en een schakeling die de uitgang lineariseert (slide 26)],
  label: <fig:L15-ntc>,
)

Een *junctiesensor* gebruikt de basis-emitterspanning $V_(B E)$ van een transistor. Die spanning hangt af van de temperatuur $T$ en volgt uit de diodekarakteristiek:

#frm(
  "Basis-emitterspanning",
  $V_(B E) = (k T) / q ln(I_c / I_s)$,
  [Hangt ook af van $I_s$, en die verschilt per transistor.],
)

met:
- $V_(B E)$ --- basis-emitterspanning [V]
- $T$ --- absolute temperatuur [K]
- $I_c$ --- collectorstroom, $I_s$ --- verzadigingsstroom [A]
- $k = 1.38 dot 10^(-23) "J/K"$ --- constante van Boltzmann
- $q = 1.602 dot 10^(-19) "C"$ --- elementaire lading

Eén transistor is geen goede thermometer, omdat de verzadigingsstroom $I_s$ per exemplaar verschilt. Daarom vergelijk je hem met $N$ gelijke transistoren in parallel die samen dezelfde stroom $I_c$ voeren. Elk daarvan krijgt maar $I_c \/ N$, zodat hun basis-emitterspanning $V_N$ lager is:
$ V_N = (k T) / q ln(I_c / (N I_s)) $

Trek je beide spanningen van elkaar af, dan kun je $(k T) \/ q$ buiten haakjes brengen:
$ V_(B E) - V_N = (k T) / q [ln(I_c / I_s) - ln(I_c / (N I_s))] $

Een verschil van logaritmen is de logaritme van het quotiënt. In dat quotiënt vallen $I_c$ en $I_s$ weg:

#frm(
  "PTAT-spanning",
  $Delta V_(B E) = V_(B E) - V_N = (k T) / q ln N$,
  [Evenredig met de absolute temperatuur (PTAT).],
)

met:
- $Delta V_(B E)$ --- spanningsverschil [V]
- $V_N$ --- basis-emitterspanning van elk van de $N$ parallelle transistoren [V]
- $N$ --- aantal parallelle transistoren [-]

De spanning $Delta V_(B E)$ hangt dus alleen af van $T$ en van gekende constanten. Ze is evenredig met de absolute temperatuur, wat PTAT (proportional to absolute temperature) heet. Een geïntegreerde schakeling versterkt dit tot een bruikbaar signaal, typisch $10 "mV/K"$.

#figure(
  image("assets/L15-junction.png", width: 11.0cm),
  caption: [Eén transistor tegenover $N$ transistoren (slide 27)],
  label: <fig:L15-junction>,
)

#examenbox[Herken het verschil tussen de schakeling met 1 transistor en die met $N$ parallelle transistoren (@fig:L15-junction); je hoeft ze op het examen niet zelf te tekenen.]

De TMP35 en TMP36 geven zo $10 "mV"\/degree "C"$ en de TMP37 $20 "mV"\/degree "C"$ (TMP35: $250 "mV"$ bij $25 degree "C"$). Samen dekken ze $-40$ tot $125 degree "C"$, met typisch $plus.minus 2 degree "C"$ fout en $plus.minus 0.5 degree "C"$ niet-lineariteit.

== Stralingsthermometrie <sec:stralingsmeting>

Een pyrometer meet temperatuur $T$ zonder contact. Elk voorwerp straalt infrarode energie uit, en hoe warmer het is, hoe meer. De temperatuur volgt dus uit de gemeten straling $E$, $T = f(E)$. Het uitgestraalde vermogen $P$ stijgt met de vierde macht van de temperatuur:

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

Hetzelfde geldt met koperdraden naar de meter. Zolang beide overgangen naar koper even warm zijn, meet je $V = V_1 - V_2$, het verschil van de twee junctiespanningen. In een gesloten lus van A en B met weerstand $R$ loopt door dat verschil een stroom $I = (V_1 - V_2) \/ R$.

=== Types <sec:tk-types>

#figure(
  image("assets/L15-tk-types.png", width: 13.0cm),
  caption: [Types thermokoppels: bereik, gevoeligheid en eigenschappen (slide 40)],
  label: <fig:L15-tk-types>,
)

Het metaalpaar bepaalt het bereik en de gevoeligheid. Type K (NiCr-NiAl, $approx 40 mu"V"\/degree "C"$) is vrij lineair en heeft een groot bereik, en type N lijkt daarop. Type T (koper-constantaan) is nauwkeurig tot $plus.minus 1 degree "C"$ en bruikbaar tot $-200 degree "C"$. Type J is goedkoop en type E het gevoeligst. De platina-types S, R en B dienen voor hoge temperaturen, maar zijn weinig gevoelig en niet lineair. Voor nog hogere temperaturen, tot ongeveer $2300 degree "C"$, bestaat type C (wolfraam-renium).

=== Cold junction reference <sec:koude-las>

Een thermokoppel meet een verschil, dus je moet de temperatuur van de referentielas (cold junction) kennen. Hieronder is $T_1$ het meetpunt en $T_2$ de referentielas.

De eenvoudigste referentie is een *ijsbad*. De referentielas ligt in smeltend ijs, dat vanzelf op $0 degree "C"$ blijft. Dat is nauwkeurig, maar onhandig in de praktijk.

#figure(
  image("assets/L15-koudelas-ijs.png", width: 10cm),
  caption: [Referentielas in een ijsbad (slide 42)],
  label: <fig:L15-koudelas-ijs>,
)

Handiger is een *isotherm blok*, een goed warmtegeleidend blok waarop beide draden eindigen, zodat de klemmen dezelfde temperatuur $T_2$ hebben. Een aparte temperatuursensor meet $T_2$. Een compensatieschakeling maakt daaruit een spanning $V_"comp" = f(T_2)$ en telt die bij het thermokoppelsignaal op:

$ V_"out" = V(T_1) - V(T_2) + V_"comp" $

met:
- $V_"out"$ --- gecompenseerde uitgangsspanning [V]
- $V(T)$ --- thermokoppelspanning van een junctie op temperatuur $T$ [V]
- $V_"comp"$ --- compensatiespanning [V]

Kies de schakeling zo dat ze precies de ontbrekende spanning levert:
$ V_"comp" = V(T_2) - V(0 degree "C") $

Vul je dat in, dan valt $V(T_2)$ weg:
$ V_"out" = V(T_1) - V(0 degree "C") $

Het resultaat is dus hetzelfde als met een ijsbad.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L15-koudelas-sensor.png", width: 100%),
    caption: [Compensatie met een temperatuursensor (slide 43)],
    label: <fig:L15-koudelas-sensor>,
  ),
  figure(
    image("assets/L15-koudelas-blok.png", width: 100%),
    caption: [Draden die rechtstreeks op een isotherm blok eindigen (slide 44)],
    label: <fig:L15-koudelas-blok>,
  ),
)

#examenbox[Herken de basisopstellingen voor thermokoppels en cold junction compensation (@fig:L15-tk-twee, @fig:L15-koudelas-ijs en @fig:L15-koudelas-sensor); je hoeft ze niet uit het hoofd te tekenen.]

De compensatie kun je bouwen met een TMP35 en een opamp, wat voor type K een uitgang van $0$ tot $2.5 "V"$ over $0$ tot $250 degree "C"$ geeft. Een geïntegreerde schakeling zoals de AD594/AD595 doet de ijspuntcompensatie zelf, geeft $10 "mV"\/degree "C"$ en meldt een overbelasting met een alarm.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L15-koudelas-tmp35.png", width: 100%),
    caption: [Compensatie met TMP35 en OP193 (slide 45)],
    label: <fig:L15-koudelas-tmp35>,
  ),
  figure(
    image("assets/L15-koudelas-ad594.png", width: 100%),
    caption: [AD594/AD595 (slide 46)],
    label: <fig:L15-koudelas-ad594>,
  ),
)

#table(
  columns: (1fr, 1fr),
  table.header[*Voordelen van een thermokoppel*][*Nadelen van een thermokoppel*],
  [eenvoudig en universeel], [minder geschikt voor lage temperaturen],
  [goedkoop en vervangbaar], [nauwkeurigere bekabeling is duur],
  [tot $1700 degree "C"$, speciale types nog hoger], [],
  [explosieveilig met een transmitter in de kop], [],
)

#oefening(title: "Type K met cold junction op 25 °C (oefenvraag E14)")[
  *Gegeven:* gevoeligheid $S = 41 mu"V"\/degree "C"$, gemeten spanning $U = 11.3 "mV"$ en cold junction op $T_2 = 25 degree "C"$.

  *Gevraagd:* de temperatuur $T_1$ van het meetpunt.

  *Oplossing:*
  De gemeten spanning is evenredig met het temperatuurverschil tussen meetpunt en cold junction:
  $ U = S (T_1 - T_2) $

  Los op naar $T_1$:
  $ T_1 = U / S + T_2 = (11.3 dot 10^(-3)) / (41 dot 10^(-6)) + 25 = 275.6 + 25 approx 300 degree "C" $

  *Kerninzicht:* tel de temperatuur van de cold junction erbij. Wie dat vergeet, komt op $275 degree "C"$ uit.
]

#examenvraag("25-26 vraag 18", [Met thermokoppels ...],
  opties: (
    [kun je niet meten onder $0 degree "C"$],
    [kan je een temperatuur van $1000 degree "C"$ opmeten],
    [is de uitgangsspanning proportioneel met het temperatuurverschil tussen de twee juncties],
    [moet je altijd 2 externe juncties opmeten],
  ),
  juist: "C",
)[C beschrijft het werkingsprincipe: de spanning komt van het temperatuurverschil tussen de twee juncties. B is ook waar, want onder andere type K meet tot $1200 degree "C"$, maar C gaat voor. Lees daarom alle opties voor je kiest.
  - *A* is fout, type T meet tot $-200 degree "C"$.
  - *D* is fout, je moet de externe juncties niet opmeten. Op gelijke temperatuur vallen ze weg.]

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
