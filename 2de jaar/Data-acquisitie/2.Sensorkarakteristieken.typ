#import "../../school-template.typ": *

// BRON: Slides/2.Sensoren_karakteristieken.pdf | Samenvatting DAQ p.5-9
//       Samenvatting 2024-2025 p.7-11 | voorbeeldexamen 2024 vraag 9

= Sensorkarakteristieken <ch:karakteristieken>

Geen enkele sensor meet perfect. Om sensoren te vergelijken en meetfouten te berekenen, leg je hun afwijkingen vast in getallen. Als doorlopend voorbeeld gebruiken we de *Pt100*, een platinaweerstand van $100 thin Omega$ bij $0 degree"C"$.

== Statische karakteristieken <sec:systematisch>

Statische of *systematische* karakteristieken beschrijven hoe de sensoruitgang afhangt van de ingang in rust, exact uitdrukbaar met een formule of grafiek. Het proces heeft een *werkelijke waarde* en het meetsysteem geeft de waarnemer een *gemeten waarde*. Beide verschillen altijd licht.

=== Bereik, span en ideale rechte <sec:ideale-rechte>

- *Bereik* (range): werkinterval van $I_"min"$ tot $I_"max"$ (ingang $I$) en $O_"min"$ tot $O_"max"$ (uitgang $O$).
- *Span*: breedte van dat bereik, dus $I_"max" - I_"min"$ (ingang) en $O_"max" - O_"min"$ (uitgang).

De *ideale rechte* is het ideale lineaire verband door de eindpunten $(I_"min", O_"min")$ en $(I_"max", O_"max")$. Haar helling is dus de uitgangsspan gedeeld door de ingangsspan.

#frm(
  "Ideale rechte",
  $O_"ideal" = K I + a  \ "met" quad K = (O_"max" - O_"min") / (I_"max" - I_"min")  \ "en" quad a = O_"min" - K I_"min"$,
  [De ideale rechte door de twee eindpunten van het bereik.],
)

met:
- $O$ --- uitgang van de sensor [eenheid van de uitgang]
- $I$ --- ingang, de te meten grootheid [eenheid van de ingang]
- $K$ --- helling van de ideale rechte [uitgang/ingang]
- $a$ --- *offset* (nulpunt, snijpunt met de as $I = 0$) [eenheid van de uitgang]

Omdat twee punten een rechte vastleggen, heb je voor een ideaal lineaire sensor genoeg aan de span van in- en uitgang. Hetzelfde verband schrijf je ook als
$ O - O_"min" = (O_"max" - O_"min") / (I_"max" - I_"min") (I - I_"min") $

#oefening(title: "Druksensor met 4–16 mA-uitgang")[
  *Gegeven:* een druksensor met een ingangsbereik van $0$ tot $10^4 "Pa"$ en een uitgang van $4$ tot $16 "mA"$.

  *Gevraagd:* de ideale rechte.

  *Oplossing:* de ideale rechte gaat door de eindpunten $(I_"min", O_"min")$ en $(I_"max", O_"max")$.
  $ O = (O_"max" - O_"min") / (I_"max" - I_"min") (I - I_"min") + O_"min" $
  $ O = (16 - 4) / (10^4 - 0) (I - 0) + 4 = 1.2 times 10^(-3) thin I + 4 quad ["mA"] $

  De helling $K = 1.2 times 10^(-3) "mA/Pa"$ is de gevoeligheid. De *offset* $a = 4 "mA"$ is de uitgang bij nul druk.
]

#examenbox[Voor een ideaal lineair model volstaan de twee eindpunten (de span); een derde punt dient alleen voor de niet-lineariteit. Oefenvraag: zie @sec:ex-mc-karakteristieken.]

=== Niet-lineariteit <sec:niet-lineariteit>

In werkelijkheid wijkt de uitgang $O(I)$ af van de ideale rechte $K I + a$. De *niet-lineariteit* $N(I)$ is het verschil tussen beide. Om sensoren met verschillende bereiken te vergelijken, druk je de grootste afwijking $hat(N)$ uit als percentage van de volle schaal (*f.s.d.*, *full scale deflection*), zoals de grafiek hieronder toont.

#frm(
  "Niet-lineariteit",
  $N(I) = O(I) - (K I + a) \  "max. niet-lineariteit" = hat(N) / (O_"max" - O_"min") dot 100 %$,
  [Afwijking van de ideale rechte, en de grootste afwijking als percentage van de volle schaal (f.s.d., full scale deflection).],
)

met:
- $N(I)$ --- niet-lineaire term [eenheid van de uitgang]
- $hat(N)$ --- grootste waarde van $|N(I)|$ over het bereik [eenheid van de uitgang]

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

Een Pt100 is niet perfect lineair. Zijn weerstand volgt de vergelijking van *Callendar-Van Dusen*: boven $0 degree"C"$ is dat een licht kwadratische curve, en onder $0 degree"C"$ komt er een vierdegraadscorrectie bij.
$ R = R_0 (1 + A T + B T^2) quad (T >= 0 degree"C") \ R = R_0 [1 + A T + B T^2 + C T^3 (T - 100)] quad (T < 0 degree"C") $

met:
- $R_0$ --- weerstand bij $0 degree"C"$ ($100 thin Omega$ voor een Pt100) [$Omega$]
- $T$ --- temperatuur [$degree"C"$]
- $A, B, C$ --- materiaalconstanten van platina (vastgelegd in norm IEC-60751) [resp. $degree"C"^(-1)$, $degree"C"^(-2)$, $degree"C"^(-4)$]

Tussen $-200$ en $850 degree"C"$ wijkt een Pt100 daardoor tot ongeveer $16.5 thin Omega$ af van de ideale rechte, met het maximum rond $300 degree"C"$.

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
- *backlash* (tandwielspeling bij het omkeren van de bewegingsrichting, @fig:L2-backlash);
- kwantisatie in discrete stappen bij een ADC (@ch:adc);
- het springen tussen afzonderlijke windingen bij een wire-wound potentiometer (@ch:potentiometer).

#figure(
  image("assets/L2-backlash.png", width: 11cm),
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
  Een *modifying ingang* $I_M$ verandert de *helling* van de karakteristiek ($K_M I_M I$). Een *interfering ingang* $I_I$ *verschuift* de hele karakteristiek met een vaste offset $K_I I_I$, onafhankelijk van $I$ (bv. een magneetveld op een Pt100 bij zeer lage temperatuur).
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

met:
- $I_M$, $K_M$ --- modifying ingang en de bijhorende gevoeligheid [uitgang/(ingang $dot$ eenheid $I_M$)]
- $I_I$, $K_I$ --- interfering ingang en de bijhorende gevoeligheid [uitgang/eenheid $I_I$]

=== Gevoeligheid <sec:gevoeligheid>

De *gevoeligheid* (sensitivity) $S = (d O) / (d I)$ geeft aan hoeveel de uitgang $O$ verandert per eenheid verandering van de ingang $I$. Leid je het generieke sensormodel af naar $I$, dan vallen de constante termen $a$ en $K_I I_I$ weg:

#frm(
  "Gevoeligheid",
  $S = (d O) / (d I) approx (Delta O) / (Delta I) = K + (d N(I)) / (d I) + K_M I_M$,
  [Bij een lineaire sensor zonder modifying effect blijft enkel $K$ over.],
)

Bij een niet-lineaire sensor hangt de gevoeligheid af van het werkpunt (@fig:L2-gevoeligheid). Bij een thermokoppel bedraagt ze bijvoorbeeld $35 thin mu"V/"degree"C"$ rond $100 degree"C"$, tegenover $42 thin mu"V/"degree"C"$ rond $200 degree"C"$. Voor een Pt100 is $S = (d R) / (d T) approx 0.4 thin Omega"/K"$ boven $80 "K"$.

De *dimensieloze gevoeligheid* $S_d$ vergelijkt de relatieve weerstandsverandering met de relatieve temperatuurverandering:
$ S_d = (T / R) (d R) / (d T) = (d R \/ R) / (d T \/ T) $
Bij hogere temperaturen nadert $S_d$ naar $1$.

#figure(
  image("assets/L2-gevoeligheid.png", width: 11.5cm),
  caption: [Helling van een thermokoppelcurve per werkpunt],
  label: <fig:L2-gevoeligheid>,
)

=== Repeteerbaarheid, reproduceerbaarheid en precisie <sec:precisie>

#concept(title: "Nauwkeurigheid en repeteerbaarheid")[
  - *Nauwkeurigheid (bias):* de systematische fout, oftewel hoe dicht het gemiddelde $overline(O)$ bij de werkelijke waarde ligt ($overline(O) - "werkelijke waarde"$).
  - *Repeteerbaarheid (precisie):* de toevallige fout, oftewel hoe dicht herhaalde metingen onder dezelfde omstandigheden bij elkaar liggen (kleine spreiding).
]

Beide eigenschappen zijn onafhankelijk van elkaar (@fig:L2-precisie-schijven): een sensor kan nauwkeurig zijn zonder repeteerbaar te zijn, en omgekeerd. *Reproduceerbaarheid* is de spreiding als waarnemer, toestel, kalibratie, omgeving of tijdstip veranderen.

#figure(
  image("assets/L2-precisie-schijven.png", width: 11cm),
  caption: [Nauwkeurigheid als bias (dicht bij het midden) tegenover repeteerbaarheid (dicht bij elkaar)],
  label: <fig:L2-precisie-schijven>,
)

=== Foutband en total error band <sec:foutband>

Om alle meetfouten in één getal samen te vatten, geeft een fabrikant in de datasheet een *foutband* (*error band*) op rond de ideale rechte: $plus.minus Delta$ op de uitgang of $plus.minus delta$ op de ingang. In datasheets heet die maximale band meestal *accuracy* (ruimer dan alleen bias), en kalibreren versmalt ze. De *total error band* $plus.minus h$ (@fig:L2-foutband en @fig:L2-foutband-componenten) telt alle bijdragen op:
- datasheet-accuracy: niet-lineariteit, niet-repeteerbaarheid (toevallige fouten) en hysteresis
- *zero-* en *span-offset*: nulpunts- en hellingsfout
- *zero/span temp shift*: temperatuurverschuiving van nulpunt en helling.

#pad(x: -1.1cm, grid(
  columns: (1.1fr, 1fr),
  gutter: 0.8em,
  align: horizon,
  figure(
    image("assets/L2-foutband.png", width: 100%),
    caption: [Error band $plus.minus h$ en rechthoekige verdeling (@sec:tolerantie)],
    label: <fig:L2-foutband>,
  ),
  figure(
    image("assets/L2-foutband-componenten.png", width: 100%),
    caption: [Componenten van de total error band],
    label: <fig:L2-foutband-componenten>,
  ),
))

== Statistische karakteristieken <sec:statistisch>

Omdat echte metingen altijd toevallige ruis en onzekerheden bevatten, volstaan de statische formules niet. Met statistiek kies je de juiste schatter en reken je uit hoe onzekerheden zich door een volledige meetketen voortplanten.

=== Waarom statistiek? <sec:waarom-statistiek>

Stel dat je een weerstand $R$ wil bepalen door de spanning $u(k)$ en de stroom $i(k)$ elk $N$ keer te meten. Je kan die metingen op drie manieren combineren tot een schatting $hat(R)$.

$
  hat(R)_"SA" = 1/N sum_(k=1)^N (u(k)) / (i(k)) quad quad hat(R)_"LS" = (sum u(k) i(k)) / (sum i^2(k)) quad quad hat(R)_"EV" = (sum u(k)) / (sum i(k))
$

met:
- $hat(R)_"SA"$ --- gemiddelde van de verhoudingen (simple average) [$Omega$]
- $hat(R)_"LS"$ --- kleinste-kwadratenschatter (least squares) [$Omega$]
- $hat(R)_"EV"$ --- verhouding van de gemiddelden (errors in variables) [$Omega$]

Neem als voorbeeld een werkelijke weerstand van $1 thin Omega$ bij een gemiddelde stroom van $1 "A"$. Je meet $N = 10000$ keer met twee stroomsensoren. Bij sensor A is de stroomruis normaal verdeeld, waardoor een gemeten stroom bijna nul of zelfs negatief kan zijn. Bij sensor B is de stroom uniform verdeeld tussen ongeveer $0.1$ en $1.9 "A"$. Bij beide geeft *alleen $hat(R)_"EV"$ het juiste resultaat*.

#figure(
  image("assets/L2-schatters.png", width: 100%),
  caption: [De drie schatters in functie van $N$ voor sensor A (links) en B (rechts)],
) <fig:L2-schatters>

In @fig:L2-schatters blijft alleen de rode lijn $hat(R)_"EV"$ op $1 thin Omega$. $hat(R)_"LS"$ zakt naar ongeveer $0.8 thin Omega$, terwijl $hat(R)_"SA"$ bij A springt ($0.5$--$1.6 thin Omega$) en bij B op $1.65 thin Omega$ blijft. De ruis $n_u (k), n_i (k)$ heeft gemiddelde nul, maar elke schatter verwerkt die ruis anders vóór het middelen:
- *$hat(R)_"SA"$ faalt (deelt eerst):* voor $u = 1 "V"$ met $i = 0.5 "A"$ en $1.5 "A"$ is $1/2 (1/0.5 + 1/1.5) = 1.33 thin Omega$. Lage stromen trekken het gemiddelde dus omhoog (sensor B), en waarden dicht bij nul geven grote sprongen (sensor A).
- *$hat(R)_"LS"$ is te laag (kwadrateert de noemer):* voor diezelfde stromen is $(0.5^2 + 1.5^2)/2 = 1.25 "A"^2 > 1 "A"^2$. De ruis in de teller middelt weg omdat $n_u$ en $n_i$ niet samenhangen, maar $sigma_i^2$ in de noemer telt positief mee:
  $ hat(R)_"LS" -> (1 "V" dot 1 "A") / ((1 "A")^2 + sigma_i^2) $
  Bij sensor B geeft $sigma_i^2 = (1.8 "A")^2 \/ 12 = 0.27 "A"^2$ zo $hat(R)_"LS" approx 0.79 thin Omega$.
- *$hat(R)_"EV"$ werkt (middelt eerst):* de ruis valt in teller én noemer weg, zodat $hat(R)_"EV" -> 1 "V" \/ 1 "A" = 1 thin Omega$.

=== Nauwkeurigheid en repeteerbaarheid in getallen <sec:normale-verdeling>

Neem aan dat alle grootheden *normaal verdeeld* zijn. De bias uit @sec:precisie is dan het verschil tussen het gemiddelde en de werkelijke waarde. De *repeteerbaarheid* meet de toevallige fouten als spreiding rond het gemiddelde, uitgedrukt met de variantie $sigma^2$. Hoe kleiner die variantie, hoe beter.

Voor het generieke model is de uitgang dan ook normaal verdeeld, met gemiddelde $overline(O)$ uit de gemiddelde waarden.

#frm(
  "Statistisch sensormodel",
  $p(O) = 1 / (sigma_O sqrt(2 pi)) exp[-(O - overline(O))^2 / (2 sigma_O^2)]  \ "met" quad overline(O) = overline(K) overline(I) + overline(a) + N(overline(I)) + overline(K)_M overline(I)_M overline(I) + overline(K)_I overline(I)_I$,
  [De gemiddelde uitgang volgt uit het generieke model met de gemiddelde waarden.],
)

met:
- $p(O)$ --- kansdichtheid van de uitgang [1/eenheid van de uitgang]
- $overline(O)$ --- gemiddelde uitgang [eenheid van de uitgang]
- $sigma_O$ --- standaardafwijking van de uitgang [eenheid van de uitgang]

De standaardafwijking van de uitgang volgt uit de *foutenvoortplanting* van eerste orde. Elke onzekere grootheid draagt bij met haar eigen standaardafwijking $sigma$, gewogen met de partiële afgeleide van de uitgang $O$ naar die grootheid.

#frm(
  "Foutenvoortplanting",
  $sigma_O = sqrt((pdv(O, I))^2 sigma_I^2 + (pdv(O, I_M))^2 sigma_(I_M)^2 + (pdv(O, I_I))^2 sigma_(I_I)^2 + (pdv(O, K))^2 sigma_K^2 + (pdv(O, a))^2 sigma_a^2 + dots)$,
  [Elke parameter met spreiding telt mee.],
)

met:
- $sigma_I, sigma_(I_M), sigma_(I_I), sigma_K, sigma_a$ --- standaardafwijking van elke onzekere grootheid [eenheid van de bijhorende grootheid]

=== Tolerantie en error band <sec:tolerantie>

Elke parameter heeft een statistische verdeling. Bij een *tolerantie* van $plus.minus t$ keurt de fabrikant alle exemplaren af buiten het interval $"gemiddelde" plus.minus t$. Een reeks weerstanden $R_0$ met gemiddelde $100.0 thin Omega$ en $sigma = 0.1 thin Omega$ krijgt bijvoorbeeld bij een tolerantie van $plus.minus 0.15 thin Omega$ de keurgrenzen $99.85$ en $100.15 thin Omega$.

Als de fabrikant alleen een error band $plus.minus h$ geeft, benader je die als een rechthoekige (uniforme) verdeling van breedte $2h$ met kansdichtheid $p(O) = 1 / (2h)$ (@fig:L2-foutband). Die verdeling heeft de volgende standaardafwijking.

#frm(
  "Error band naar standaardafwijking",
  $sigma = h / sqrt(3)$,
  [Zo kan je een error band $plus.minus h$ uit een datasheet meenemen in de foutenvoortplanting.],
)

Vaak staan er meerdere toestellen na elkaar: de uitgang van het ene blok is de ingang van het volgende. In de vereenvoudigde *meetketen* van @fig:L2-meetketen heeft elk blok $i$ alleen een versterking $K_i$ en een error band $plus.minus h_i$, zonder offset.

#figure(
  image("assets/L2-meetketen.png", width: 100%),
  caption: [Meetketen van $n$ lineaire blokken],
) <fig:L2-meetketen>

Elk blok versterkt de spreiding die binnenkomt en voegt er zijn eigen spreiding $h_i \/ sqrt(3)$ aan toe. Je telt varianties $sigma^2$ op, en de versterking komt er in het kwadraat bij:
$ sigma_(O_i)^2 = K_i^2 sigma_(O_(i-1))^2 + h_i^2 / 3 $

Met een exacte ingang komt er in blok 1 nog niets binnen, dus is $sigma_(O_1)^2 = h_1^2 \/ 3$. Daarna pas je de formule blok per blok toe tot aan de uitgang $O = O_n$. Die $sigma_O$ is ook de spreiding $sigma_E$ van de meetfout $E = O - I$.

Neem twee blokken met $h_1 = 0.3$, $K_2 = 5$ en $h_2 = 0.6$:
$ sigma_(O_1)^2 = 0.3^2 / 3 = 0.03 quad quad sigma_(O_2)^2 = 5^2 dot 0.03 + 0.6^2 / 3 = 0.87 quad quad sigma_(O_2) = 0.93 $

De gemiddelde uitgang is $overline(O) = K_1 K_2 dots.c K_n overline(I)$. Is $K_1 K_2 dots.c K_n = 1$, dan is de gemiddelde meetfout $overline(E) = overline(O) - overline(I)$ nul. Een afzonderlijke meting kan er wel naast zitten, en dat geeft $sigma_E$ weer.

In de oefening hieronder hebben de blokken ook offsets en omgevingstermen, dus pas je per blok de algemene foutenvoortplanting toe.

#oefening(title: "Temperatuurmeting met drie toestellen")[
  *Gegeven:* drie toestellen na elkaar (@fig:L2-temperatuurmeting). De $plus.minus$-waarden zijn hier al standaardafwijkingen, dus deel je ze niet door $sqrt(3)$. De ingang is exact: $T = 117.0 degree"C"$ ($sigma_T = 0$). De omgevingstemperatuur van B is $Delta T_a = -10.0 plus.minus 6.7 degree"C"$.

  #table(
    columns: (auto, 1fr, 1.5fr),
    align: left + horizon,
    inset: 7pt,
    table.header([*Blok*], [*Formule*], [*Waarden*]),
    [*A* \ Pt100],
    [$R_T = R_0 (1 + alpha T + beta T^2)$],
    [$overline(R)_0 = 100.0 thin Omega$, $sigma_(R_0) = 0.0433 thin Omega$ \
     $alpha = 3.909 dot 10^(-3) degree"C"^(-1)$ \
     $beta = -5.897 dot 10^(-7) degree"C"^(-2)$],
    [*B* \ transmitter],
    [$i = K R_T + a$ \ $quad + K_M Delta T_a R_T$ \ $quad + K_I Delta T_a$],
    [$K = 1.4134 "mA/"Omega$ \
     $K_M = 1.4134 dot 10^(-4) "mA/"(Omega thin degree"C")$ \
     $K_I = -1.637 dot 10^(-2) "mA/"degree"C"$ \
     $a = -191.76 plus.minus 0.24 "mA"$],
    [*C* \ recorder],
    [$T_M = K i + a$],
    [$K = 1.875 degree"C/mA"$ \
     $a = 92.5 plus.minus 0.1 degree"C"$],
  )

  *Gevraagd:* de gemiddelde meetfout $overline(E) = overline(T)_M - T$ en de spreiding $sigma_(T_M)$.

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

  *Oplossing:* reken blok per blok, telkens eerst het gemiddelde en dan de spreiding.

  *Blok A (Pt100)*
  $ overline(R)_T &= overline(R)_0 (1 + alpha T + beta T^2) \
    &= 100.0 (1 + 0.45735 - 0.00807) = 144.93 thin Omega $
  Alleen $R_0$ heeft spreiding:
  $ sigma_(R_T) = 1.44928 dot sigma_(R_0) = 1.44928 dot 0.0433 = 0.063 thin Omega $

  *Blok B (transmitter)*
  $ overline(i) &= K overline(R)_T + a + K_M Delta T_a overline(R)_T + K_I Delta T_a \
    &= 204.84 - 191.76 - 0.20 + 0.16 = 13.04 "mA" $
  Drie grootheden hebben spreiding: $R_T$, $Delta T_a$ en $a$. Elke bijdrage is de afgeleide van $i$ naar die grootheid, maal haar $sigma$.
  $ R_T: quad (K + K_M Delta T_a) sigma_(R_T) = 1.412 dot 0.063 = 0.089 "mA" $
  $ Delta T_a: quad (K_M overline(R)_T + K_I) sigma_(Delta T_a) = 0.0041 dot 6.7 = 0.028 "mA" $
  $ a: quad 1 dot sigma_a = 0.24 "mA" $
  $ sigma_i = sqrt(0.089^2 + 0.028^2 + 0.24^2) = 0.257 "mA" $

  *Blok C (recorder)*
  $ overline(T)_M = K overline(i) + a = 1.875 dot 13.04 + 92.5 = 116.95 degree"C" $
  $ sigma_(T_M) &= sqrt((K sigma_i)^2 + sigma_a^2) \
    &= sqrt((1.875 dot 0.257)^2 + 0.1^2) = 0.49 degree"C" $

  *Meetfout*
  $ overline(E) = overline(T)_M - T = 116.95 - 117.0 = -0.05 degree"C" $

  De spreiding ($0.49 degree"C"$) is veel groter dan de gemiddelde fout ($-0.05 degree"C"$) en komt vooral van de transmitter-offset $a$ ($0.24 "mA"$), niet van de Pt100.
]

== Kalibratie <sec:kalibratie>

Via *kalibratie* bepaal je in de praktijk de parameters van het statische en statistische sensormodel.

=== Theoretische procedure <sec:kalibratie-theorie>

Om het generieke model te kalibreren:
$ O = K I + a + N(I) + K_M I_M I + K_I I_I $
meet je alle ingangen en de uitgang met nauwkeurigere *standaardinstrumenten* (@fig:L2-kalibratie-opstelling). Die instrumenten zijn via een hiërarchie herleidbaar tot de zeven SI-basiseenheden (s, m, kg, A, K, mol, cd, @fig:L2-kalibratie-standaarden).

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

Je kalibreert in drie stappen. Telkens houd je alles constant behalve wat je wil bepalen, zodat een verandering van $O$ maar één oorzaak heeft.

*Stap 1: het verband tussen $I$ en $O$ (bepaalt $K$, $a$, $N(I)$ en de hysteresis)*

Zorg dat de omgeving niet afwijkt ($I_M = I_I = 0$), dan blijft alleen $O = K I + a + N(I)$ over. Laat $I$ in stappen stijgen van $I_"min"$ tot $I_"max"$ en daarna weer dalen, en noteer telkens $O$. Uit die meetpunten haal je:
- $K$ en $a$: de ideale rechte door de eindpunten;
- $N(I)$: het verschil tussen de gemeten curve en die rechte;
- hysteresis: het verschil tussen de stijgende en de dalende curve bij dezelfde $I$ (@fig:L2-kalibratie-op-neer).

Een gebogen curve beschrijf je *stuksgewijs lineair* (@fig:L2-piecewise), of nauwkeuriger met een *polynoom* of rationale functie.

*Stap 2: de invloed van de omgeving (bepaalt $K_I$ en $K_M$)*

Breng één bekende verstoring $Delta I_(I,M)$ aan, bijvoorbeeld een temperatuurstijging, en meet hoeveel $O$ verandert bij dezelfde $I$. De verstoring werkt tegelijk op twee manieren: als $I_I$ verschuift ze de uitgang, en als $I_M$ verandert ze de helling. De totale verandering is daarom
$ (Delta O) / (Delta I_(I,M)) = K_M I + K_I $

Dat is één vergelijking met twee onbekenden, dus meet je bij twee waarden van $I$:
- *Bij $I = 0$* valt $K_M I$ weg. Wat overblijft is de verschuiving: $K_I = (Delta O) \/ (Delta I_(I,M))$.
- *Bij $I = (I_"min" + I_"max") \/ 2$* ken je $K_I$ al, dus blijft alleen $K_M$ onbekend:
$ K_M = 1 / I [(Delta O) / (Delta I_(I,M)) - K_I] = 2 / (I_"min" + I_"max") [(Delta O) / (Delta I_(I,M)) - K_I] $

Een druksensor met een bereik van $0$ tot $10 "bar"$ warm je bijvoorbeeld $20 degree"C"$ op. Bij $0 "bar"$ stijgt $O$ met $0.04 "V"$, dus $K_I = 0.04 \/ 20 = 0.002 "V/"degree"C"$. Bij $5 "bar"$ stijgt $O$ met $0.14 "V"$, dus:
$ K_M = 1 / 5 (0.14 / 20 - 0.002) = 0.001 "V/(bar" thin degree"C)" $

*Stap 3: de repeteerbaarheid (bepaalt $sigma_O$)*

Houd alle ingangen vast en meet $N$ keer. De waarden verschillen door ruis. Hun gemiddelde is $overline(O)$ en hun spreiding is de standaardafwijking $sigma_O$ (@fig:L2-histogram).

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

+ *As-found check:* controleer of de afwijking binnen de vooropgestelde grens blijft. Zo ja, dan hoef je niet bij te regelen.
+ *Corrigeren (buiten de grens):* *bijregelen* (nulpunt en gevoeligheid aanpassen) of een *softwarecorrectie* toepassen met de parameters uit @sec:kalibratie-theorie.
+ *As-left check:* bevestig na de ingreep dat de sensor weer binnen de specificaties meet.

== Dynamische karakteristieken <sec:dynamisch>

#concept(title: "Welke karakteristiek hoort waar?")[
  - *Statisch (systematisch):* bereik en span, ideale rechte, niet-lineariteit, hysteresis, resolutie, omgevingseffecten, gevoeligheid en foutband (@sec:systematisch).
  - *Statistisch (toevallig):* repeteerbaarheid, reproduceerbaarheid en tolerantie (@sec:statistisch).
  - *Dynamisch:* orde van het systeem, tijdconstante en stapresponsie (hieronder).
]

De statische karakteristieken gelden als de ingang stilstaat. Verandert de ingang $s(t)$ snel, dan loopt de uitgang $S(t)$ achter of vervormt ze. Hoe dat gebeurt, hangt af van de orde van het systeem (de volledige analyse hoort bij Systeemtheorie en regeltechniek). Je ziet het gedrag het best aan de *stapresponsie*: de uitgang na een plotse sprong aan de ingang.

#grid(
  columns: (1.55fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    #table(
      columns: (auto, 1fr),
      table.header([*Orde*], [*Model en gedrag*]),
      [*0#super[e] orde*], [$S(t) = a + b s(t)$: volgt direct (bv. potentiometer)],
      [*1#super[e] orde*], [$b_1 (d S)/(d t) + b_0 S = s(t)$: exponentieel, na de tijdconstante $tau$ is 63 % van de sprong bereikt (bv. temperatuursensor)],
      [*2#super[e] orde*], [$b_2 (d^2 S)/(d t^2) + b_1 (d S)/(d t) + b_0 S = s(t)$: massa-veersysteem (bv. krachtsensor), ondergedempt (slingert uit), kritisch gedempt (snelst zonder doorschot) of overgedempt (traag)],
    )
    @fig:L2-stapresponsies toont zes mogelijke antwoorden op dezelfde sprong:
    - A volgt de sprong meteen, omdat de sensor alle frequenties doorlaat.
    - B (laagdoorlaat) stijgt geleidelijk, omdat snelle veranderingen niet doorkomen.
    - C (hoogdoorlaat) springt mee en zakt terug, omdat een constante waarde niet doorkomt.
    - D (banddoorlaat) doet beide: geleidelijk stijgen en daarna terugzakken.
    - E (tweede-orde hoogdoorlaat) slingert door resonantie en eindigt op nul.
    - F (tweede-orde laagdoorlaat) slingert door resonantie en eindigt op de nieuwe waarde.

    Een piëzo-elektrische sensor (@sec:piezo-accelerometer) gedraagt zich als C. De opgewekte lading lekt weg via de ingangsweerstand van het meetcircuit en het kristal zelf. Daardoor meet de sensor geen blijvende statische belasting.
  ],
  figure(
    image("assets/L2-stapresponsies.png", width: 92%),
    caption: [Stapantwoorden],
    label: <fig:L2-stapresponsies>,
  ),
)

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
    *(A) Spanningsgestuurd:* spanningsbron $V_S$ met $Z_"out"$ in serie met $Z_"in"$. De spanningsdeler geeft spanning $V$:
    $ V = V_S Z_"in" / (Z_"in" + Z_"out") $
    Voor bijna de volledige sensorspanning moet dus $|Z_"in"| >> |Z_"out"|$.
  ],
  [
    *(B) Stroomgestuurd:* stroombron $I_S$ met $Z_"out"$ parallel aan $Z_"in"$. De stroomdeler geeft stroom $I$:
    $ I = I_S Z_"out" / (Z_"in" + Z_"out") $
    Voor bijna de volledige stroom door het meetcircuit moet dus $|Z_"in"| << |Z_"out"|$.
  ],
)

=== Excitatie <sec:excitatie>

De *excitatie* is de externe spanning of stroom die een actieve sensor nodig heeft (@sec:passief-vs-actief). Als de excitatie schommelt, verandert de transferfunctie en meet je fout. Bij een resistieve sensor zoals een Pt100 wekt de meetstroom $I$ door de weerstand $R$ het warmtevermogen $P = I^2 R$ op (*zelfopwarming*). Daardoor warmt het element boven de omgevingstemperatuur op en meet het onnauwkeurig, ook al gaat de sensor niet stuk. Voor een Pt100-weerstandsthermometer is daarom een lage meetstroom van $1 "mA"$ aanbevolen.

== Veiligheid en bescherming <sec:veiligheid>

In ruwe of explosiegevaarlijke industriële omgevingen leggen drie normeringen de veiligheid van sensoren vast: ATEX, de IP-code en SIL.

=== ATEX <sec:atex>

*ATEX* regelt toestellen in een explosieve atmosfeer (brandbaar gas of stof met lucht) zodat ze geen vonk of hete plek veroorzaken. *Groep I* geldt voor mijnen (categorieën M1/M2, *EPL* Ma/Mb), *groep II* voor alle bovengrondse industrie (G = gas, D = stof). Het *EPL* (*Equipment Protection Level*) geeft aan voor welke zones een toestel geschikt is.

#grid(
  columns: (1.25fr, 1fr),
  gutter: 0.8em,
  align: top,
  table(
    columns: (auto, 1fr),
    table.header([*Gaszone (stof)*], [*Explosief mengsel is ...*]),
    [Zone 0 (20)], [continu, lang of vaak aanwezig],
    [Zone 1 (21)], [waarschijnlijk bij normale werking],
    [Zone 2 (22)], [onwaarschijnlijk en slechts kort],
  ),
  table(
    columns: (auto, auto, auto),
    table.header([*Cat.*], [*EPL*], [*Zones*]),
    [II 1G / 1D], [Ga / Da], [0,1,2 / 20,21,22],
    [II 2G / 2D], [Gb / Db], [1,2 / 21,22],
    [II 3G / 3D], [Gc / Dc], [2 / 22],
  ),
)

Een ATEX-markering zoals `II 1 GD, Ex ia IIC T4 Ga` bevat eerst de groep en categorie (`II 1 GD`: groep II, categorie 1, voor gas en stof). Daarna volgen vier onderdelen:
- *Beschermingstype:* `ia` intrinsiek veilig, `eb` verhoogde veiligheid, `mb` ingieten, `tb` behuizing.
- *Gas- of stofgroep:* `IIA` propaan, `IIB` ethyleen, `IIC` waterstof/acetyleen (strengste), en `IIIC` voor stof.
- *Temperatuurklasse:* max. oppervlaktetemperatuur onder de ontstekingstemperatuur (T1 $450$, T2 $300$, T3 $200$, T4 $135$, T5 $100$, T6 $85 degree"C"$).
- *EPL:* `Ga`, geschikt voor zones 0, 1 en 2.

*Intrinsieke veiligheid* (`ia`) beperkt de beschikbare elektrische energie (spanning, stroom en opgeslagen energie in spoelen of condensatoren) ook bij fouten strikt onder de ontstekingsgrens. Daardoor kan er geen vonk of te hete plek ontstaan die het explosieve mengsel ontsteekt.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    let boxen = (
      (0.0, 1.3, [CE], [Conform \ EU-richtlijnen]),
      (1.3, 2.35, [Ex], [Explosie- \ veilig]),
      (2.35, 3.25, [II], [Groep II \ industrie]),
      (3.25, 4.15, [1], [Cat. 1 \ zone 0/20]),
      (4.15, 5.2, [GD], [Gas \ & stof]),
      (5.2, 6.2, [Ex], [Norm \ IEC/EN]),
      (6.2, 7.15, [ia], [Intrinsiek \ veilig]),
      (7.15, 8.35, [IIC], [Gasgroep \ H#sub[2]/C#sub[2]H#sub[2]]),
      (8.35, 9.3, [T4], [Max. \ 135 °C]),
      (9.3, 10.3, [Ga], [EPL \ zone 0–2]),
    )
    for (i, (x0, x1, code, desc)) in boxen.enumerate() {
      let cx = (x0 + x1) / 2
      rect((x0, 2.35), (x1, 3.25), fill: schoolBlue.lighten(93%), stroke: 1.0pt + schoolBlue)
      content((cx, 2.8), text(size: 9pt, weight: "bold", fill: deepblue)[#code])
      let ly = if calc.rem(i, 2) == 0 { 1.45 } else { 0.45 }
      line((cx, 2.35), (cx, ly + 0.35), stroke: 0.7pt + schoolRed)
      content((cx, ly), text(size: 6.1pt, fill: slate)[#desc])
    }
  }),
  caption: [Opbouw van de ATEX-markering `II 1 GD, Ex ia IIC T4 Ga`],
  label: <fig:L2-atex-codes>,
)

#figure(
  image("assets/L2-atex-zones.png", width: 11.5cm),
  caption: [Voorbeeld van ATEX-zones (0, 1 en 2)],
  label: <fig:L2-atex-zones>,
)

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

#figure(
  image("assets/L2-ip-code.png", width: 11.5cm),
  caption: [Voorbeeld van de IP65-code (stof- en waterbescherming)],
  label: <fig:L2-ip-code>,
)

=== SIL <sec:sil>

#concept(title: "Safety Integrity Level (SIL)")[
  *SIL* meet de betrouwbaarheid van een volledige geautomatiseerde veiligheidsfunctie (*SIF*: sensor, logica en actuator samen, dus *niet* van één losse sensor) via de faalkans *PFD* (Probability of Failure on Demand, @fig:L2-sil).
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
