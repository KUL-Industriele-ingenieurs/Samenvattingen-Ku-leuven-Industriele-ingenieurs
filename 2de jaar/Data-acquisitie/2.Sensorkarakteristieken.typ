#import "../../school-template.typ": *

// BRON: Slides/2.Sensoren_karakteristieken.pdf | Samenvatting DAQ p.5-9
//       Samenvatting 2024-2025 p.7-11 | voorbeeldexamen 2024 vraag 9

= Sensorkarakteristieken <ch:karakteristieken>

Geen enkele sensor meet perfect. Om sensoren te vergelijken en meetfouten te berekenen, leg je hun afwijkingen vast in getallen. Als doorlopend voorbeeld gebruiken we de *Pt100*, een platinaweerstand van $100 thin Omega$ bij $0 degree"C"$.

== Statische karakteristieken <sec:systematisch>

Statische of *systematische* karakteristieken beschrijven hoe de sensoruitgang afhangt van de ingang in rust, exact uitdrukbaar met een formule of grafiek. Het proces heeft een *werkelijke waarde* en het meetsysteem geeft een *gemeten waarde*. Beide verschillen altijd licht.

=== Bereik, span en ideale rechte <sec:ideale-rechte>

- *Bereik* (range): werkinterval van $I_"min"$ tot $I_"max"$ (ingang $I$) en $O_"min"$ tot $O_"max"$ (uitgang $O$).
- *Span*: breedte van dat bereik, gelijk aan $I_"max" - I_"min"$ (ingang) en $O_"max" - O_"min"$ (uitgang).

De *ideale rechte* is het ideale lineaire verband door de eindpunten $(I_"min", O_"min")$ en $(I_"max", O_"max")$. Haar helling is dus de uitgangsspan gedeeld door de ingangsspan.

#frm(
  "Ideale rechte",
  $O_"ideal" = K I + a  \ "met" quad K = (O_"max" - O_"min") / (I_"max" - I_"min")  \ "en" quad a = O_"min" - K I_"min"$,
  [De ideale rechte door de twee eindpunten van het bereik.],
)

met $O$ de uitgang [eenheid van uitgang], $I$ de ingang [eenheid van ingang], $K$ de ideale helling [uitgang/ingang] en $a$ de *offset* bij $I = 0$ [eenheid van uitgang].

Neem als voorbeeld een druksensor van $0$ tot $10^4 "Pa"$ en $4$ tot $16 "mA"$. Zijn gevoeligheid is $K = (16 - 4) / 10^4 = 1.2 times 10^(-3) "mA/Pa"$ en zijn *offset* is $a = 4 "mA"$.

#examenbox[Voor een ideaal lineair model volstaan de twee eindpunten (de span). Een derde punt dient alleen voor de niet-lineariteit. Oefenvraag: zie @sec:ex-mc-karakteristieken.]

=== Niet-lineariteit <sec:niet-lineariteit>

In werkelijkheid wijkt de uitgang $O(I)$ af van de ideale rechte $K I + a$. De *niet-lineariteit* $N(I)$ is het verschil tussen beide. De grootste afwijking $hat(N)$ druk je uit als percentage van de volle schaal (*f.s.d.*, *full scale deflection*), zoals in de grafiek hieronder. Zo vergelijk je sensoren met verschillende bereiken.

#frm(
  "Niet-lineariteit",
  $N(I) = O(I) - (K I + a) \  "max. niet-lineariteit" = hat(N) / (O_"max" - O_"min") dot 100 %$,
  [Afwijking van de ideale rechte, en de grootste afwijking als percentage van de volle schaal (f.s.d., full scale deflection).],
)

met $N(I)$ de niet-lineaire term [eenheid van de uitgang] en $hat(N)$ de grootste waarde van $|N(I)|$ over het bereik [eenheid van de uitgang].

#align(center)[
  #cetz.canvas({
    import cetz.draw: *
    plot.plot(
      size: (7, 4.5),
      x-label: [$I$],
      y-label: [$O$],
      x-min: 0,
      x-max: 10,
      y-min: 0,
      y-max: 10,
      x-tick-step: none,
      y-tick-step: none,
      x-grid: true,
      y-grid: true,
      legend: "inner-north-west",
      {
        plot.add(
          domain: (0, 10),
          x => x,
          style: (stroke: (paint: schoolGray, dash: "dashed", thickness: 1.2pt)),
          label: [ideaal $K I + a$],
        )
        plot.add(
          domain: (0, 10),
          x => x - 0.08 * x * (10 - x),
          style: (stroke: schoolBlue + 1.5pt),
          label: [werkelijk $O(I)$],
        )
        plot.add(((5, 3), (5, 5)), style: (stroke: schoolRed + 1.5pt), label: [max. afwijking $hat(N)$])
      },
    )
  })
]

#waarschuwing[Lineariteit heeft alleen betekenis tegenover een referentie. "Deze sensor is 1 % lineair" zegt niets als je niet weet ten opzichte van welke rechte.]

Een Pt100 is niet perfect lineair. Boven $0 degree"C"$ volgt zijn weerstand volgens IEC-60751 de vergelijking van *Callendar-Van Dusen* $R = R_0 (1 + A T + B T^2)$, en onder $0 degree"C"$ komt er $C T^3 (T - 100)$ bij tussen de haakjes. Daarin is $R_0 = 100 thin Omega$ de weerstand bij $0 degree"C"$, terwijl $A$, $B$ en $C$ materiaalconstanten van platina zijn. Door die hogere machten wijkt een Pt100 tussen $-200$ en $850 degree"C"$ tot ongeveer $16.5 thin Omega$ af van de ideale rechte, met het maximum rond $300 degree"C"$.

=== Hysteresis <sec:hysteresis>

Niet-lineariteit kun je nog eenduidig corrigeren in software, maar bij *hysteresis* geeft dezelfde ingang $I$ een andere uitgang bij stijgen ($I arrow.t$) dan bij dalen ($I arrow.b$, @fig:L2-hysteresis). Omdat softwarecorrectie dan ook de bewegingsrichting moet bijhouden, houd je hysteresis het best zo klein mogelijk.

#frm(
  "Hysteresis",
  $H(I) = O(I)_(I arrow.b) - O(I)_(I arrow.t) \ "max. hysteresis" = hat(H) / (O_"max" - O_"min") dot 100 %$,
  [Verschil tussen dalende en stijgende curve, met maximum $hat(H)$ als percentage van de volle schaal.],
)

#figure(
  image("assets/L2-hysteresis.png", width: 9cm),
  caption: [Hysteresislus en $H(I)$ over het bereik],
  label: <fig:L2-hysteresis>,
)

=== Resolutie <sec:resolutie>

De *resolutie* is de grootste verandering van de ingang $I$ zonder dat de uitgang $O$ verandert. Hoe kleiner die drempel, hoe fijner de resolutie. Drie oorzaken beperken de resolutie:
- *backlash* (tandwielspeling bij omkeren van de richting, @fig:L2-backlash)
- kwantisatie in discrete stappen bij een ADC (@ch:adc)
- het springen tussen windingen bij een wire-wound potentiometer (@ch:potentiometer)

#figure(
  image("assets/L2-backlash.png", width: 7.5cm),
  caption: [Backlash tussen tandwielen],
  label: <fig:L2-backlash>,
)

=== Typische modellen <sec:modellen>

Niet elke sensor is (bijna) lineair. De transferfunctie beschrijf je dan met een logaritmisch, exponentieel of machtsmodel.

#let model(titel, f, x0: 0) = cetz.canvas({
  import cetz.draw: *
  plot.plot(
    size: (3.2, 2.4),
    x-label: [$I$],
    y-label: [$O$],
    x-tick-step: none,
    y-tick-step: none,
    x-min: 0,
    x-max: 10,
    y-min: 0,
    axis-style: "left",
    {
      plot.add(domain: (x0, 10), f, style: (stroke: schoolBlue + 1.5pt))
    },
  )
  content((1.6, 2.9), titel)
})

#align(center, grid(
  columns: 4,
  column-gutter: 0.6em,
  model([lineair \ $O = a + K I$], x => 1 + 0.8 * x),
  model([logaritmisch \ $O = a + K ln(I)$], x => 1 + 3 * calc.ln(x), x0: 0.3),
  model([exponentieel \ $O = a e^(k I)$], x => calc.exp(0.25 * x)),
  model([machtsfunctie \ $O = a_0 + a_1 I^k$], x => 1 + 0.08 * calc.pow(x, 2)),
))

=== Omgevingseffecten <sec:omgevingseffecten>

Naast de gewenste ingang $I$ beïnvloedt ook de omgeving (meestal de temperatuur) de sensor (@fig:L2-omgevingseffecten).

#concept(title: "Modifying en interfering ingang")[
  Een *modifying ingang* $I_M$ verandert de helling van de karakteristiek met een factor $K_M I_M$. Een *interfering ingang* $I_I$ *verschuift* de hele karakteristiek met een vaste offset $K_I I_I$, onafhankelijk van $I$ (bv. een magneetveld bij lage temperatuur).
]

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    let plot-panel(ox, titel, lines-data, lbl-x, lbl-y, sub) = {
      // Assen
      fig-pijl-lijn((ox, 0.5), (ox + 5.4, 0.5), dubbel: false)
      fig-pijl-lijn((ox, 0.5), (ox, 4.1), dubbel: false)
      content((ox + 5.55, 0.5), text(size: 8pt)[$I$])
      content((ox, 4.35), text(size: 8pt)[$O$])
      content((ox + 2.7, -0.05), text(size: 8.5pt)[#sub])

      for (y0, y1, kl, lbl) in lines-data {
        line((ox, y0), (ox + 3.8, y1), stroke: 1.2pt + kl)
        content((ox + 3.9, y1), anchor: "west", text(size: 7.2pt, fill: kl)[#lbl])
      }
      if lbl-y != none {
        for (y, txt) in lbl-y {
          line((ox - 0.08, y), (ox + 0.08, y), stroke: 0.7pt + slate)
          content((ox - 0.16, y), anchor: "east", text(size: 7.2pt)[#txt])
        }
      }
    }

    plot-panel(
      0.8,
      [Modifying],
      (
        (0.95, 3.65, schoolRed, [30 °C, $I_M = +10$ \ helling $= K + 10 K_M$]),
        (0.95, 2.75, schoolBlue, [20 °C, $I_M = 0$ \ helling $= K$]),
        (0.95, 1.85, schoolTeal, [10 °C, $I_M = -10$ \ helling $= K - 10 K_M$]),
      ),
      $I$,
      ((0.95, $a$),),
      [(a) Modifying ingang $I_M$],
    )

    plot-panel(
      8.6,
      [Interfering],
      (
        (2.65, 3.85, schoolRed, [30 °C, $I_I = +10$ \ offset $= a + 10 K_I$]),
        (1.80, 3.00, schoolBlue, [20 °C, $I_I = 0$ \ offset $= a$]),
        (0.95, 2.15, schoolTeal, [10 °C, $I_I = -10$ \ offset $= a - 10 K_I$]),
      ),
      $I$,
      ((2.65, $a + 10 K_I$), (1.80, $a$), (0.95, $a - 10 K_I$)),
      [(b) Interfering ingang $I_I$],
    )
  }),
  caption: [(a) Modifying: helling, (b) interfering: offset (referentie $20 degree"C"$)],
  label: <fig:L2-omgevingseffecten>,
)

Alle systematische effecten samen vormen het *generieke sensormodel*.

#frm(
  "Generiek sensormodel",
  $O = K I + a + N(I) + K_M I_M I + K_I I_I$,
  [Ideale rechte + niet-lineariteit + modifying effect + interfering effect.],
)

met $I_M$ en $K_M$ de modifying ingang en gevoeligheid [uitgang/(ingang $dot$ eenheid $I_M$)], en $I_I$ en $K_I$ de interfering ingang en gevoeligheid [uitgang/eenheid $I_I$].

=== Gevoeligheid <sec:gevoeligheid>

De *gevoeligheid* $S = (d O) / (d I)$ (sensitivity) geeft aan hoe sterk de uitgang $O$ reageert op een verandering van de ingang $I$. Je vindt ze door het generieke model af te leiden naar $I$. De offset $a$ en de interfering term $K_I I_I$ vallen daarbij weg, omdat ze niet van $I$ afhangen.

#frm(
  "Gevoeligheid",
  $S = (d O) / (d I) approx (Delta O) / (Delta I) = K + (d N(I)) / (d I) + K_M I_M$,
  [Bij een lineaire sensor zonder modifying effect blijft enkel $K$ over.],
)

Bij een niet-lineaire sensor hangt de gevoeligheid af van het werkpunt (@fig:L2-gevoeligheid). Een thermokoppel haalt bijvoorbeeld $35 thin mu"V/"degree"C"$ rond $100 degree"C"$ en $42 thin mu"V/"degree"C"$ rond $200 degree"C"$. Voor een Pt100 geldt $S = (d R) / (d T) approx 0.4 thin Omega"/K"$ boven $80 "K"$.

#figure(
  image("assets/L2-gevoeligheid.png", width: 11.5cm),
  caption: [Helling van een thermokoppelcurve per werkpunt],
  label: <fig:L2-gevoeligheid>,
)

Om sensoren met verschillende bereiken of eenheden te vergelijken, gebruik je de *dimensieloze gevoeligheid* $S_d$:
$ S_d = (T / R) (d R) / (d T) = (d R \/ R) / (d T \/ T) $
met $T$ de absolute temperatuur [K]. Bij een Pt100 nadert $S_d$ naar $1$ bij hogere temperaturen, omdat $R$ daar bijna evenredig is met $T$.

=== Repeteerbaarheid, reproduceerbaarheid en precisie <sec:precisie>

#concept(title: "Nauwkeurigheid (bias) en precisie")[
  *Nauwkeurigheid* (bias) is de systematische fout: hoe dicht ligt het gemiddelde $overline(O)$ bij de werkelijke waarde ($overline(O) - "werkelijke waarde"$). *Precisie* geeft de *toevallige fouten* weer: hoe dicht herhaalde metingen bij elkaar liggen (kleine spreiding).
]

*Repeteerbaarheid* is de spreiding door toevallige fouten bij herhaalde metingen *onder dezelfde omstandigheden* (@fig:L2-precisie-schijven). *Reproduceerbaarheid* is de spreiding als waarnemer, toestel, kalibratie, omgeving of tijdstip veranderen.

#figure(
  image("assets/L2-precisie-schijven.png", width: 9.5cm),
  caption: [Nauwkeurigheid als bias (dicht bij het midden) tegenover repeteerbaarheid (dicht bij elkaar)],
  label: <fig:L2-precisie-schijven>,
)

=== Foutband en total error band <sec:foutband>

Datasheets gebruiken *nauwkeurigheid* (accuracy) ruimer dan bias: de maximale *foutband* $plus.minus Delta$ (uitgang) of $plus.minus delta$ (ingang) rond de ideale rechte. Kalibreren versmalt die foutband. De *total error band* $plus.minus h$ (@fig:L2-foutband en @fig:L2-foutband-componenten) bundelt alle afwijkingen in één getal:
- datasheet-accuracy: niet-lineariteit, niet-repeteerbaarheid (toevallige fouten) en hysteresis
- *zero-* en *span-offset*: nulpunts- en hellingsfout
- *zero/span temp shift*: temperatuurverschuiving van nulpunt en helling.

Duurdere sensoren vermelden niet-lineariteit, niet-repeteerbaarheid en hysteresis apart. Dat loont als je de sensor maar over een klein bereik gebruikt of in één richting beweegt. Een ongebruikte fout zoals hysteresis mag je dan uit de foutenberekening weglaten.

#figure(
  image("assets/L2-foutband.png", width: 10.5cm),
  caption: [Error band $plus.minus h$ en rechthoekige verdeling (@sec:tolerantie)],
  label: <fig:L2-foutband>,
)

@fig:L2-foutband-componenten toont hoe de verschillende foutbronnen samen de totale error band opbouwen.

#figure(
  image("assets/L2-foutband-componenten.png", width: 10.5cm),
  caption: [Componenten van de total error band],
  label: <fig:L2-foutband-componenten>,
)

== Statistische karakteristieken <sec:statistisch>

Met statistiek kies je de juiste schatter voor ruisrijke metingen en reken je uit hoe onzekerheden zich voortplanten.

=== Waarom statistiek? <sec:waarom-statistiek>

Je wil een weerstand $R$ bepalen uit $N$ metingen van spanning $u(k)$ en stroom $i(k)$, en kiest uit drie schatters:

$
  hat(R)_"SA" = 1/N sum_(k=1)^N (u(k)) / (i(k)) quad quad hat(R)_"LS" = (sum u(k) i(k)) / (sum i^2(k)) quad quad hat(R)_"EV" = (sum u(k)) / (sum i(k))
$

met $hat(R)_"SA"$ het gemiddelde van de verhoudingen (simple average) [$Omega$], $hat(R)_"LS"$ de kleinste-kwadratenschatter (least squares) [$Omega$] en $hat(R)_"EV"$ de verhouding van de gemiddelden (errors in variables) [$Omega$].

Meet je $R = 1 thin Omega$ bij $1 "A"$ ($N = 10000$) met twee stroomsensoren, dan werkt alleen $hat(R)_"EV"$ correct (@fig:L2-schatters). Sensor A heeft normale ruis (waarden nabij nul of negatief mogelijk) en sensor B heeft uniforme ruis tussen $0.1$ en $1.9 "A"$.

#figure(
  image("assets/L2-schatters.png", width: 100%),
  caption: [De drie schatters in functie van $N$ voor sensor A (links) en B (rechts)],
) <fig:L2-schatters>

#table(
  columns: (auto, auto, auto),
  table.header([*Schatter*], [*Sensor A*], [*Sensor B*]),
  [$hat(R)_"SA"$], [grillig, $0.5$ tot $1.6 thin Omega$], [fout, ongeveer $1.65 thin Omega$],
  [$hat(R)_"LS"$], [ongeveer $0.8 thin Omega$], [ongeveer $0.8 thin Omega$],
  [$hat(R)_"EV"$], [ongeveer $1 thin Omega$], [ongeveer $1 thin Omega$],
)

*Waarom $hat(R)_"SA"$ faalt:* je deelt elke meting door $i(k)$, waardoor een stroom nabij nul de breuk $u\/i$ opblaast. Bij sensor B weegt $1\/0.1 = 10$ sterker door dan $1\/1.9 = 0.53$, zodat het gemiddelde te hoog uitkomt.

*Waarom $hat(R)_"LS"$ te laag uitkomt:* in de teller middelt de onafhankelijke ruis uit, maar in de noemer maakt $i^2(k)$ elke afwijking positief. Daardoor stijgt de gemiddelde noemer boven $1 "A"^2$, zodat de breuk te laag uitkomt.

*Waarom $hat(R)_"EV"$ werkt:* je middelt eerst $u$ en $i$ apart, zodat de ruis wegvalt vóór de deling.

=== Nauwkeurigheid en repeteerbaarheid in getallen <sec:normale-verdeling>

Hoe ver een meting ernaast zit, druk je uit met twee getallen. De *bias* (@sec:precisie) is het verschil tussen het gemiddelde $overline(O)$ en de werkelijke waarde. De *repeteerbaarheid* meet de toevallige spreiding rond dat gemiddelde met de variantie $sigma^2$. Meet je bij $20 degree"C"$ gemiddeld $19.5 degree"C"$ met $sigma = 2 degree"C"$, dan is de bias klein, maar kan één losse meting er toch ver naast zitten. Daarom middel je over meerdere metingen.

Neem aan dat alle grootheden in het generieke sensormodel *normaal verdeeld* zijn. Dan is ook de uitgang $O$ dat:

#frm(
  "Statistisch sensormodel",
  $p(O) = 1 / (sigma_O sqrt(2 pi)) exp[-(O - overline(O))^2 / (2 sigma_O^2)]  \ "met" quad overline(O) = overline(K) overline(I) + overline(a) + N(overline(I)) \ + overline(K)_M overline(I)_M overline(I) + overline(K)_I overline(I)_I$,
  [De gemiddelde uitgang volgt uit het generieke model met de gemiddelde waarden.],
)

met $p(O)$ de kansdichtheid [1/eenheid van uitgang] en $sigma_O$ de standaardafwijking [eenheid van uitgang].

De spreiding $sigma_O$ volgt uit de eerste-orde *foutenvoortplanting*. Niet elke grootheid werkt even sterk door op $O$, dus weeg je haar $sigma$ met de partiële afgeleide van $O$ naar die grootheid:

#frm(
  "Foutenvoortplanting",
  $sigma_O = sqrt((pdv(O, I))^2 sigma_I^2 + (pdv(O, I_M))^2 sigma_(I_M)^2 \ + (pdv(O, I_I))^2 sigma_(I_I)^2 + (pdv(O, K))^2 sigma_K^2 + (pdv(O, a))^2 sigma_a^2 + dots)$,
  [Elke parameter met spreiding telt mee.],
)

met $sigma_I, sigma_(I_M), sigma_(I_I), sigma_K, sigma_a$ de standaardafwijking van elke onzekere grootheid [eenheid van de bijhorende grootheid].

=== Tolerantie en error band <sec:tolerantie>

De foutenvoortplanting vraagt standaardafwijkingen, maar een datasheet geeft meestal enkel een grens:
- *Tolerantie* $plus.minus t$: de fabrikant keurt alle exemplaren buiten $"gemiddelde" plus.minus t$ af, omdat hij bijvoorbeeld nooit exact $100 thin Omega$ kan maken.
- *Error band* $plus.minus h$ (@sec:foutband): de fout blijft binnen die grens, maar je weet niet hoe ze erbinnen verdeeld is.

Omdat bij een error band elke fout tussen $-h$ en $+h$ even waarschijnlijk lijkt, benader je ze als een rechthoekige verdeling met kansdichtheid $p(O) = 1 / (2h)$ (@fig:L2-foutband). De standaardafwijking van die rechthoek is:

#frm(
  "Error band naar standaardafwijking",
  $sigma = h / sqrt(3)$,
  [Zo neem je een error band $plus.minus h$ uit een datasheet mee in de foutenvoortplanting.],
)

Voor een Pt100 met error band $plus.minus 0.25 "K"$ geeft dat bijvoorbeeld $sigma = 0.25 \/ sqrt(3) approx 0.144 "K"$.

==== Onzekerheid in een meetketen

Een meetketen bestaat uit $n$ lineaire blokken na elkaar, bijvoorbeeld een sensor, transmitter en recorder (@fig:L2-meetketen).

#figure(
  image("assets/L2-meetketen.png", width: 100%),
  caption: [Meetketen van $n$ lineaire blokken],
) <fig:L2-meetketen>

Omdat de uitgang van elk blok de ingang van het volgende vormt, geldt $sigma_(I_i) = sigma_(O_(i-1))$. Elk blok $i$ vermenigvuldigt die binnenkomende variantie met $K_i^2$ en telt zijn eigen variantie $h_i^2 \/ 3$ erbij op:

$ sigma_(O_i)^2 = K_i^2 sigma_(I_i)^2 + h_i^2 / 3 $

met $K_i$ de versterking van blok $i$ [uitgang/ingang] en $plus.minus h_i$ zijn error band [eenheid van de uitgang].

Is de ingang van de keten exact ($sigma_(I_1) = 0$), dan blijft na het eerste blok enkel $sigma_(O_1)^2 = h_1^2 \/ 3$ over. De gemiddelde meetfout is $overline(E) = overline(O) - overline(I)$. Zonder offsets is $overline(O) = K_1 K_2 dots.c K_n overline(I)$. Als de totale versterking $K_1 K_2 dots.c K_n = 1$ is, dan is die gemiddelde fout nul en komt de spreiding op de fout volledig van de uitgang ($sigma_E = sigma_O$).

Je maakt die foutenvoortplanting al tijdens het ontwerp, voordat je toestellen koopt. Als de berekende onzekerheid veel kleiner is dan vereist, kun je een goedkopere sensor of transmitter kiezen die toch nog nauwkeurig genoeg meet.

In de volgende keten hebben de blokken ook offsets en omgevingstermen, dus pas je per blok de volledige foutenvoortplanting toe.

#oefening(title: "Temperatuurmeting met drie toestellen")[
  *Gegeven:* een Pt100 (A) meet $T = 117.0 degree"C"$ met $sigma_T = 0$ (@fig:L2-temperatuurmeting). Een transmitter (B) zet $R_T$ om in een stroom $i$ en een recorder (C) rekent die stroom terug naar $T_M$. De $plus.minus$-waarden zijn hier al standaardafwijkingen.
  - *A:* $R_T = R_0 (1 + alpha T + beta T^2)$ met $R_0 = 100.0 plus.minus 0.0433 thin Omega$, $alpha = 3.909 dot 10^(-3) degree"C"^(-1)$ en $beta = -5.897 dot 10^(-7) degree"C"^(-2)$
  - *B:* $i = K R_T + a + K_M Delta T_a R_T + K_I Delta T_a$ met $K = 1.4134 "mA/"Omega$, $a = -191.76 plus.minus 0.24 "mA"$, $K_M = 1.4134 dot 10^(-4) "mA/"(Omega thin degree"C")$, $K_I = -1.637 dot 10^(-2) "mA/"degree"C"$ en $Delta T_a = -10.0 plus.minus 6.7 degree"C"$
  - *C:* $T_M = K i + a$ met $K = 1.875 degree"C/mA"$ en $a = 92.5 plus.minus 0.1 degree"C"$

  #figure(
    cetz.canvas(length: 0.78cm, {
      import cetz.draw: *
      let blok(x, naam, deel) = {
        rect((x, 0), (x + 2.8, 1.3), radius: 0.15, stroke: schoolBlue + 1.1pt, fill: schoolBlue.lighten(90%), name: deel)
        content((x + 1.4, 0.65), align(center)[*#deel* \ #naam])
      }
      blok(1.2, [Pt100], "A")
      blok(5.3, [transmitter], "B")
      blok(9.4, [recorder], "C")
      for (x1, x2, sig) in ((0, 1.2, $T$), (4.0, 5.3, $R_T$), (8.1, 9.4, $i$), (12.2, 13.4, $T_M$)) {
        line((x1, 0.65), (x2, 0.65), mark: (end: ">", fill: black))
        content((((x1 + x2) / 2), 0.98), sig)
      }
    }),
    caption: [Meetsysteem met Pt100, transmitter en recorder],
    label: <fig:L2-temperatuurmeting>,
  )

  *Gevraagd:* de gemiddelde meetfout $overline(E)$ en de spreiding $sigma_(T_M)$.

  *Oplossing:* je rekent blok per blok, telkens eerst het gemiddelde en dan de spreiding. Voor de Pt100:
  $ overline(R)_T = 100.0 dot (1 + alpha T + beta T^2) = 100.0 dot 1.44928 = 144.93 thin Omega $
  $ sigma_(R_T) = 1.44928 dot 0.0433 = 0.063 thin Omega $

  Voor de transmitter dragen $R_T$, $Delta T_a$ en $a$ bij:
  $ overline(i) = K overline(R)_T + a + K_M Delta T_a overline(R)_T + K_I Delta T_a = 13.04 "mA" $
  $ sigma_i &= sqrt(((K + K_M Delta T_a) sigma_(R_T))^2 + ((K_M overline(R)_T + K_I) sigma_(Delta T_a))^2 + sigma_a^2) \
    &= sqrt(0.089^2 + 0.028^2 + 0.24^2) = 0.257 "mA" $

  Voor de recorder en de meetfout:
  $ overline(T)_M = 1.875 dot 13.04 + 92.5 = 116.95 degree"C" $
  $ sigma_(T_M) = sqrt((1.875 dot 0.257)^2 + 0.1^2) = 0.49 degree"C" $
  $ overline(E) = overline(T)_M - T = -0.05 degree"C" $

  De spreiding is dus veel groter dan de gemiddelde fout. Ze komt vooral van de offset $a$ van de transmitter ($0.24 "mA"$), niet van de Pt100.
]

== Kalibratie <sec:kalibratie>

Via *kalibratie* bepaal je in de praktijk de parameters van het statische en statistische sensormodel.

=== Theoretische procedure <sec:kalibratie-theorie>

Om het generieke model te kalibreren:
$ O = K I + a + N(I) + K_M I_M I + K_I I_I $
meet je in- en uitgang met nauwkeurigere *standaardinstrumenten* (@fig:L2-kalibratie-opstelling), herleidbaar tot de SI-basiseenheden (@fig:L2-kalibratie-standaarden).

#grid(
  columns: (1.35fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L2-kalibratie-opstelling.png", width: 95%),
    caption: [Kalibratie met standaardinstrumenten],
    label: <fig:L2-kalibratie-opstelling>,
  ),
  figure(
    image("assets/L2-kalibratie-standaarden.png", width: 85%),
    caption: [Kalibratiehiërarchie voor druk],
    label: <fig:L2-kalibratie-standaarden>,
  ),
)

De procedure verloopt in vier stappen.

*Stap 1 (lineair deel en niet-lineariteit):* houd $I_M = I_I = 0$ en meet de uitgang bij stijgende en dalende ingang (@fig:L2-kalibratie-op-neer). Zo vind je $K$, $a$, de hysteresis en $N(I)$. Een niet-lineaire curve benader je daarna *stuksgewijs lineair* (@fig:L2-piecewise) of met een *polynoom*.

#grid(
  columns: (1.1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L2-kalibratie-op-neer.png", width: 95%),
    caption: [Stijgend vs. dalend met en zonder hysteresis],
    label: <fig:L2-kalibratie-op-neer>,
  ),
  figure(
    image("assets/L2-piecewise.png", width: 92%),
    caption: [Stuksgewijs lineaire benadering],
    label: <fig:L2-piecewise>,
  ),
)

*Stap 2a ($K_I$ bij $I = 0$):* breng een bekende omgevingsverstoring $Delta I_I$ aan bij $I = 0$. Daardoor valt de term $K_M I_M I$ weg, zodat je $K_I = (Delta O) / (Delta I_I)$ vindt.

*Stap 2b ($K_M$ bij $I = (I_"min" + I_"max") / 2$):* meet nu bij de middenwaarde. Eén verstoring, zoals een hogere temperatuur, werkt vaak tegelijk als interfering en als modifying ingang, dus schrijf je ze als $Delta I_(I,M)$. Dan geldt $(Delta O) / (Delta I_(I,M)) = K_M I + K_I$. Trek daarom $K_I$ af en deel door $I$:
$ K_M = 2 / (I_"min" + I_"max") [(Delta O) / (Delta I_(I,M)) - K_I] $

*Stap 3 (repeteerbaarheid):* herhaal dezelfde meting $N$ keer voor $overline(O)$ en $sigma_O$ (@fig:L2-histogram).

#grid(
  columns: (1.35fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    #frm(
      "Gemiddelde en standaardafwijking",
      $overline(O) = 1/N sum_(k=1)^N O_k \ sigma_O = sqrt(1/N sum_(k=1)^N (O_k - overline(O))^2)$,
      [Kleine $sigma_O$ betekent goede repeteerbaarheid ($O_k$ = $k$-de meting, $N$ = aantal metingen).],
    )
  ],
  figure(
    image("assets/L2-histogram.png", width: 92%),
    caption: [Histogram van herhaalde metingen],
    label: <fig:L2-histogram>,
  ),
)

=== Praktische kalibratie <sec:kalibratie-praktisch>

Een sensor die al in gebruik is, kalibreer je periodiek opnieuw omdat zijn karakteristiek langzaam verloopt. Je bepaalt dan niet het hele model, maar controleert vóór en na het bijregelen:

+ *As-found check:* controleer of de afwijking binnen de grens blijft. Zo ja, dan regel je niet bij.
+ *Corrigeren:* bij een te grote fout pas je nulpunt en gevoeligheid aan, of gebruik je een *softwarecorrectie*.
+ *As-left check:* bevestig na de ingreep dat de sensor weer binnen de specificaties meet.

== Dynamische karakteristieken <sec:dynamisch>

Een sensor volgt een verandering nooit helemaal direct: een temperatuursensor moet bijvoorbeeld eerst zelf opwarmen. Hoe goed hij volgt, zie je aan zijn *stapresponsie*: de uitgang $S(t)$ na een plotse sprong van de ingang $s(t)$.

=== Orde van de sensor

*Nulde orde:* $S(t) = a + b s(t)$. De uitgang volgt zonder vertraging, een ideaal dat een potentiometer benadert.

*Eerste orde:* $b_1 (dif S)/(dif t) + b_0 S(t) = s(t)$, zoals een temperatuursensor. Hoe dichter de uitgang bij de eindwaarde komt, hoe trager ze nog verandert (@fig:L2-eerste-orde). De *tijdconstante* $tau = b_1 \/ b_0$ [s] is de tijd tot 63 % van de sprong. Na $2$ à $3 tau$ zit je heel dicht bij de eindwaarde, dus een kleinere $tau$ betekent een snellere sensor.

#grid(
  columns: (1fr, 1.15fr),
  gutter: 1em,
  align: bottom,
  [#figure(
    image("assets/L2-eerste-orde.png", width: 100%),
    caption: [Eerste orde: 63 % van de sprong na de tijdconstante $tau$],
  ) <fig:L2-eerste-orde>],
  [#figure(
    image("assets/L2-tweede-orde.png", width: 100%),
    caption: [Tweede orde: drie dempingen bij dezelfde sprong],
  ) <fig:L2-tweede-orde>],
)

*Tweede orde:* $b_2 (dif^2 S)/(dif t^2) + b_1 (dif S)/(dif t) + b_0 S(t) = s(t)$, zoals een krachtsensor met massa ($b_2$), demper ($b_1$) en veer ($b_0$). De massa heeft nog snelheid wanneer ze de eindstand bereikt, dus kan ze doorschieten. De demping bepaalt of dat gebeurt (@fig:L2-tweede-orde):
- *Ondergedempt (_underdamped_):* schiet door en slingert uit.
- *Kritisch gedempt (_critically damped_):* bereikt de eindwaarde het snelst zonder doorschot, meestal wat je wilt.
- *Overgedempt (_overdamped_):* kruipt traag naar de eindwaarde.

De datasheet geeft de *settling time*: de tijd tot de uitgang binnen 1 % van de eindwaarde blijft.

=== Sensor als filter

Een sprong bestaat uit een steile flank (hoge frequenties) en een constante waarde erna (lage frequenties). Aan de stapresponsie zie je dus welke frequenties de sensor doorlaat (@fig:L2-stapresponsies):

#grid(
  columns: (1.7fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    - *A, alle frequenties:* volgt de sprong exact.
    - *B, laagdoorlaat:* vlakt de flank af, maar de eindwaarde klopt.
    - *C, hoogdoorlaat:* laat de flank door, maar zakt terug naar nul omdat de constante waarde niet doorkomt.
    - *D, banddoorlaat:* vlakt de flank af en zakt terug naar nul.
    - *E, 2#super[e]-orde hoogdoorlaat:* slingert door resonantie en eindigt op nul.
    - *F, 2#super[e]-orde laagdoorlaat:* slingert door resonantie en eindigt op de nieuwe waarde.
  ],
  [#figure(
    image("assets/L2-stapresponsies.png", width: 92%),
    caption: [Zes antwoorden op dezelfde sprong (_stimulus_)],
  ) <fig:L2-stapresponsies>],
)

Een piëzo-elektrische sensor (@sec:piezo-accelerometer) gedraagt zich als C: zijn lading lekt weg, waardoor hij geen blijvende statische belasting kan meten.

== Uitgangsimpedantie en excitatie <sec:impedantie>

De sensor en het meetcircuit erachter vormen samen een spanningsdeler of een stroomdeler (@fig:L2-uitgangsimpedantie).

#figure(
  fig-canvas({
    import cetz.draw: *
    let rbox(cx, cy, lbl, side: 1) = {
      rect((cx - 0.18, cy - 0.42), (cx + 0.18, cy + 0.42), fill: white, stroke: 0.8pt + slate)
      content((cx + side * 0.55, cy), lbl)
    }

    // (A) Spanningsgestuurd
    content((1.15, 3.85), text(size: 8pt, style: "italic")[sensor])
    content((4.55, 3.85), text(size: 8pt, style: "italic")[interface circuit])
    rect((0.0, 0.6), (2.3, 3.55), stroke: 0.8pt + schoolBlue, fill: schoolBlue.lighten(95%), radius: 0.12)
    rect((3.4, 0.6), (5.7, 3.55), stroke: 0.8pt + slate, fill: schoolGray.lighten(70%), radius: 0.12)

    line((1.25, 1.0), (4.6, 1.0), stroke: 0.8pt + slate)
    line((1.25, 3.2), (4.6, 3.2), stroke: 0.8pt + slate)
    line((1.25, 1.0), (1.25, 3.2), stroke: 0.8pt + slate)
    line((4.6, 1.0), (4.6, 3.2), stroke: 0.8pt + slate)

    circle((1.25, 1.55), radius: 0.34, fill: white, stroke: 0.8pt + slate)
    content((1.25, 1.55), text(size: 8pt)[$V_S$])
    rbox(1.25, 2.55, text(size: 8pt)[$Z_"out"$], side: -1.1)
    rbox(4.6, 2.1, text(size: 8pt)[$Z_"in"$], side: -1.0)
    fig-pijl-lijn((2.85, 1.15), (2.85, 3.05), dubbel: true)
    content((3.12, 2.1), text(size: 8.5pt)[$V$])
    content((2.85, 0.15), [*(A)*])

    // (B) Stroomgestuurd
    let dx = 6.7
    content((dx + 1.15, 3.85), text(size: 8pt, style: "italic")[sensor])
    content((dx + 4.55, 3.85), text(size: 8pt, style: "italic")[interface circuit])
    rect((dx, 0.6), (dx + 2.3, 3.55), stroke: 0.8pt + schoolBlue, fill: schoolBlue.lighten(95%), radius: 0.12)
    rect((dx + 3.4, 0.6), (dx + 5.7, 3.55), stroke: 0.8pt + slate, fill: schoolGray.lighten(70%), radius: 0.12)

    line((dx + 0.85, 1.0), (dx + 4.6, 1.0), stroke: 0.8pt + slate)
    line((dx + 0.85, 3.2), (dx + 4.6, 3.2), stroke: 0.8pt + slate)
    line((dx + 0.85, 1.0), (dx + 0.85, 3.2), stroke: 0.8pt + slate)
    line((dx + 1.65, 1.0), (dx + 1.65, 3.2), stroke: 0.8pt + slate)
    line((dx + 4.6, 1.0), (dx + 4.6, 3.2), stroke: 0.8pt + slate)
    circle((dx + 1.65, 1.0), radius: 0.05, fill: slate, stroke: none)
    circle((dx + 1.65, 3.2), radius: 0.05, fill: slate, stroke: none)

    rbox(dx + 0.85, 2.1, text(size: 8pt)[$Z_"out"$], side: -0.95)
    circle((dx + 1.65, 2.26), radius: 0.23, fill: white, stroke: 0.8pt + slate)
    circle((dx + 1.65, 1.94), radius: 0.23, fill: none, stroke: 0.8pt + slate)
    fig-pijl-lijn((dx + 2.02, 1.75), (dx + 2.02, 2.55), dubbel: false)
    content((dx + 2.02, 2.82), text(size: 8pt)[$I_S$])

    fig-pijl-lijn((dx + 2.55, 3.2), (dx + 3.25, 3.2), dubbel: false)
    content((dx + 2.9, 2.88), text(size: 8.5pt)[$I$])
    rbox(dx + 4.6, 2.1, text(size: 8pt)[$Z_"in"$], side: -1.0)
    content((dx + 2.85, 0.15), [*(B)*])
  }),
  caption: [(A) Spanningsgestuurd systeem, (B) stroomgestuurd systeem],
  label: <fig:L2-uitgangsimpedantie>,
)

#grid(
  columns: (1fr, 1fr),
  gutter: 1.5em,
  [
    *(A) Spanningsgestuurd:* bron $V_S$ met $Z_"out"$ in serie met $Z_"in"$ vormt een spanningsdeler:
    $ V = V_S Z_"in" / (Z_"in" + Z_"out") $
    Omdat je spanningsverlies over $Z_"out"$ wil vermijden, moet $|Z_"in"| >> |Z_"out"|$.
  ],
  [
    *(B) Stroomgestuurd:* bron $I_S$ met $Z_"out"$ parallel aan $Z_"in"$ vormt een stroomdeler:
    $ I = I_S Z_"out" / (Z_"in" + Z_"out") $
    Omdat je bijna alle stroom door $Z_"in"$ wil sturen, moet $|Z_"in"| << |Z_"out"|$.
  ],
)

Een versterker met hoge ingangsimpedantie is veel makkelijker en goedkoper te bouwen dan een met lage ingangsimpedantie, die ook ruisgevoeliger is. Daarom zijn de meeste sensoren spanningsgestuurd en komen stroomgestuurde systemen minder vaak voor.

=== Excitatie <sec:excitatie>

Een actieve sensor heeft een externe *excitatie* (spanning of stroom) nodig (@sec:passief-vs-actief). Schommelt die excitatie, dan verandert de transferfunctie en meet je fout. Bij resistieve sensoren zoals een Pt100 wekt de meetstroom $I$ warmte $P = I^2 R$ op (*zelfopwarming*), zodat het element boven de omgevingstemperatuur opwarmt en fout meet. Daarom is voor een Pt100 een lage meetstroom van $1 "mA"$ aanbevolen.

== Veiligheid en bescherming <sec:veiligheid>

In ruwe of explosiegevaarlijke industriële omgevingen leggen drie normeringen de veiligheid van sensoren vast: ATEX, de IP-code en SIL.

=== ATEX <sec:atex>

ATEX regelt toestellen in explosieve gas- of stofatmosferen: *groep I* voor mijnen en *groep II* voor bovengrondse industrie, opgedeeld in zones. Kies hier bij voorkeur *passieve* of *intrinsiek veilige* sensoren, omdat die geen externe energiebron nodig hebben of de energie onder de ontstekingsgrens houden. De gedetailleerde ATEX-code hoef je niet te kennen, maar zoek je bij ontwerp op.

=== IP-code <sec:ip>

De *IP-code* (Ingress Protection) geeft de dichtheid tegen vaste deeltjes (1#super[e] cijfer, 0--6) en water (2#super[e] cijfer, 0--8). Zo betekent *IP65* volledig stofdicht en bestand tegen waterstralen.

#table(
  columns: (auto, 1fr, 1fr),
  table.header([*Cijfer*], [*1#super[e]: vaste deeltjes*], [*2#super[e]: water*]),
  [1 / 2], [$> 50 "mm"$ / $> 12.5 "mm"$], [verticaal druppelend / schuin druppelend],
  [3 / 4], [$> 2.5 "mm"$ / $> 1 "mm"$], [sproeiwater / spatwater uit elke richting],
  [5 / 6], [stofbeschermd / volledig stofdicht], [waterstralen / krachtige waterstralen],
  [7 / 8], [-], [onderdompeling tot $1 "m"$ (30 min) / dieper dan $1 "m"$],
)

=== SIL <sec:sil>

#concept(title: "Safety Integrity Level (SIL)")[
  *SIL* meet de betrouwbaarheid van een volledige veiligheidsfunctie (_SIF_, _Safety Instrumented Function_): sensor, logica en actuator samen, dus nooit van één losse sensor. De norm gebruikt daarvoor de faalkans *PFD* (Probability of Failure on Demand, @fig:L2-sil).
]

#align(center, table(
  columns: (auto, auto, auto),
  align: (center, center, left),
  table.header([*SIL*], [*PFD#sub[avg]*], [*Kans op falen*]),
  [1], [$10^(-1)$ -- $10^(-2)$], [1 op 10 tot 100],
  [2], [$10^(-2)$ -- $10^(-3)$], [1 op 100 tot 1000],
  [3], [$10^(-3)$ -- $10^(-4)$], [1 op 1000 tot 10 000],
  [4], [$10^(-4)$ -- $10^(-5)$], [1 op 10 000 tot 100 000],
))

#figure(
  image("assets/L2-sil.png", width: 11.5cm),
  caption: [SIL-niveaus van gebouwverlichting (SIL 1) tot kerncentrales (SIL 4)],
  label: <fig:L2-sil>,
)
