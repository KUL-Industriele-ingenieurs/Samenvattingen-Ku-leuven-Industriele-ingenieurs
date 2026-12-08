#import "../../school-template.typ": *

// BRON: Slides/2.Sensoren_karakteristieken.pdf | Samenvatting DAQ p.5-9
//       Samenvatting 2024-2025 p.7-11 | voorbeeldexamen 2024 vraag 9

= Sensorkarakteristieken <ch:karakteristieken>

Geen enkele sensor meet perfect. Om sensoren te vergelijken en meetfouten te berekenen, leg je hun afwijkingen vast in getallen. Dit hoofdstuk bouwt dat stap voor stap op: eerst de *statische karakteristieken* (als alles stilstaat), daarna de *statistische karakteristieken* en *foutenvoortplanting*, gevolgd door *kalibratie* om die parameters te bepalen. Tot slot bekijken we het *dynamische gedrag* bij snelle veranderingen, de *uitgangsimpedantie en excitatie* en de industriële *veiligheidsnormen* (ATEX, IP en SIL). Doorheen dit hoofdstuk gebruiken we de *Pt100* als doorlopend voorbeeld, een platinaweerstand van $100 thin Omega$ bij $0 degree"C"$.

== Statische karakteristieken <sec:systematisch>

Statische of *systematische* karakteristieken beschrijven hoe de uitgang van de sensor afhangt van de ingang als alles stilstaat. Je kan ze exact uitdrukken met een formule of een grafiek. Het proces heeft een *werkelijke waarde* van de grootheid. Het meetsysteem geeft de waarnemer een *gemeten waarde*, en die twee verschillen altijd een beetje.

=== Bereik, span en ideale rechte <sec:ideale-rechte>

Het *bereik* (range) is het interval waarbinnen de sensor werkt. Voor de ingang $I$ loopt het van $I_"min"$ tot $I_"max"$, voor de uitgang $O$ van $O_"min"$ tot $O_"max"$. De *span* is de breedte van dat bereik, dus $I_"max" - I_"min"$ aan de ingang en $O_"max" - O_"min"$ aan de uitgang.

In het ideale geval hangt de uitgang lineair af van de ingang. De *ideale rechte* gaat door de twee eindpunten $(I_"min", O_"min")$ en $(I_"max", O_"max")$. Haar helling is dus de span van de uitgang gedeeld door de span van de ingang.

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

#oefening(title: "Druksensor met 4–16 mA-uitgang (slide 13)")[
  *Gegeven:* een druksensor met een ingangsbereik van $0$ tot $10^4 "Pa"$ en een uitgang van $4$ tot $16 "mA"$.

  *Gevraagd:* de ideale rechte.

  *Oplossing:* de ideale rechte gaat door de eindpunten $(I_"min", O_"min")$ en $(I_"max", O_"max")$.
  $ O = (O_"max" - O_"min") / (I_"max" - I_"min") (I - I_"min") + O_"min" $
  $ O = (16 - 4) / (10^4 - 0) (I - 0) + 4 = 1.2 times 10^(-3) thin I + 4 quad ["mA"] $

  *Kerninzicht:* de helling $K = 1.2 times 10^(-3) "mA/Pa"$ is de gevoeligheid. De *offset* $a = 4 "mA"$ is de uitgang bij nul druk.
]

Bij een echte sensor, zoals een platinaweerstand over een breed temperatuurbereik, buigt de gemeten curve af van de ideale rechte tussen de eindpunten. Dat verschil is de niet-lineariteit.

#examenbox[Valkuil: voor een ideaal lineair model volstaan de twee eindpunten (de span); een derde punt dient alleen voor de niet-lineariteit. Oefenvraag: zie @sec:ex-mc-karakteristieken.]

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

Een Pt100 is niet perfect lineair: boven $0 degree"C"$ volgt zijn weerstand een licht kwadratische curve ($R = R_0 (1 + A T + B T^2)$) en onder $0 degree"C"$ komt daar een vierdegraads-correctie bij ($R = R_0 [1 + A T + B T^2 + C T^3 (T - 100)]$, de vergelijking van *Callendar-Van Dusen*).

met:
- $R_0$ --- weerstand bij $0 degree"C"$ ($100 thin Omega$ voor een Pt100) [$Omega$]
- $T$ --- temperatuur [°C]
- $A, B, C$ --- materiaalconstanten van platina (vastgelegd in norm IEC-60751)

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
  caption: [Hysteresislus en het verloop van $H(I)$ over het bereik (slide 24)],
  label: <fig:L2-hysteresis>,
)

=== Resolutie <sec:resolutie>

Naast afwijkingen in de curve begrenst ook de *resolutie* hoe fijn een sensor meet.

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    De *resolutie* is de grootste verandering van de ingang $I$ waarbij de uitgang $O$ nog niet verandert. Hoe kleiner die drempel, hoe fijner de resolutie. Drie oorzaken beperken de resolutie:
    - *backlash* (tandwielspeling bij het omkeren van de bewegingsrichting, @fig:L2-backlash);
    - kwantisatie in discrete stappen bij een ADC (@ch:adc);
    - het springen tussen afzonderlijke windingen bij een wire-wound potentiometer (@ch:potentiometer).
  ],
  figure(
    image("assets/L2-backlash.png", width: 95%),
    caption: [Backlash tussen tandwielen (slide 27)],
    label: <fig:L2-backlash>,
  ),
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

Tot nu toe keken we enkel naar de gewenste ingang $I$, maar ook de omgeving (meestal de temperatuur) beïnvloedt een sensor. Dat gebeurt op twee manieren: de omgeving draait de helling of ze verschuift de hele curve (@fig:L2-omgevingseffecten).

#concept(title: "Modifying en interfering ingang")[
  Een *modifying ingang* $I_M$ verandert de *helling* van de karakteristiek ($K_M I_M I$). Een *interfering ingang* $I_I$ *verschuift* de hele karakteristiek met een vaste verschuiving ($K_I I_I$), los van $I$ (bv. een magneetveld op een Pt100 bij zeer lage temperatuur).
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
  caption: [(a) Modifying ingang verandert de helling, (b) interfering ingang verschuift het nulpunt (naar slide 20)],
  label: <fig:L2-omgevingseffecten>,
)

Voeg je alle systematische effecten samen, dan krijg je het *generieke sensormodel*. Dat model is de som van drie rechten plus één niet-lineariteitsterm $N(I)$: de ideale rechte ($K I + a$), de modifying rechte door de oorsprong ($(K_M I_M) I$) en de horizontale interfering rechte ($K_I I_I$).

#frm(
  "Generiek sensormodel",
  $O = K I + a + N(I) + K_M I_M I + K_I I_I$,
  [Ideale rechte + niet-lineariteit + modifying effect + interfering effect.],
)

met:
- $I_M$, $K_M$ --- modifying ingang en haar gevoeligheid [uitgang/(ingang $dot$ eenheid $I_M$)]
- $I_I$, $K_I$ --- interfering ingang en haar gevoeligheid [uitgang/eenheid $I_I$]

=== Gevoeligheid <sec:gevoeligheid>

#grid(
  columns: (1.35fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    De *gevoeligheid* (sensitivity) $S = (d O) / (d I)$ geeft aan hoeveel de uitgang $O$ verandert per eenheid verandering van de ingang $I$. Leid je het generieke sensormodel af naar $I$, dan vallen de constante termen $a$ en $K_I I_I$ weg:
    #frm(
      "Gevoeligheid",
      $S = (d O) / (d I) approx (Delta O) / (Delta I) = K + (d N(I)) / (d I) + K_M I_M$,
      [Bij een lineaire sensor zonder modifying effect blijft enkel $K$ over.],
    )
    Bij een niet-lineaire sensor hangt de gevoeligheid af van het werkpunt, zoals bij een thermokoppel ($35 thin mu"V/"degree"C"$ rond $100 degree"C"$ tegenover $42 thin mu"V/"degree"C"$ rond $200 degree"C"$, @fig:L2-gevoeligheid). Voor een Pt100 is $S = (d R) / (d T) approx 0.4 thin Omega"/K"$ boven $80 "K"$. De *dimensieloze gevoeligheid* $S_d = (T / R) (d R) / (d T) = (d R \/ R) / (d T \/ T)$ vergelijkt de relatieve weerstandsverandering met de relatieve temperatuurverandering en nadert bij hogere temperaturen naar $1$.
  ],
  figure(
    image("assets/L2-gevoeligheid.png", width: 95%),
    caption: [Helling van een thermokoppelcurve per werkpunt (slide 22)],
    label: <fig:L2-gevoeligheid>,
  ),
)

=== Repeteerbaarheid, reproduceerbaarheid en precisie <sec:precisie>

Naast systematische afwijkingen vertoont elke sensor ook toevallige spreiding bij herhaalde metingen.

#concept(title: "Nauwkeurigheid (bias) en precisie")[
  *Nauwkeurigheid* als *bias* (systematische fout) zegt hoe dicht het gemiddelde $overline(O)$ bij de werkelijke waarde ligt ($overline(O) - "werkelijke waarde"$). *Precisie* geeft de *toevallige fouten* weer: hoe dicht herhaalde metingen bij elkaar liggen (kleine spreiding).
]

*Repeteerbaarheid* is de spreiding door toevallige fouten bij herhaalde metingen *onder dezelfde omstandigheden* (@fig:L2-precisie-schijven). *Reproduceerbaarheid* is de spreiding als waarnemer, toestel, kalibratie, omgeving of tijdstip veranderen.

#figure(
  image("assets/L2-precisie-schijven.png", width: 9.5cm),
  caption: [Nauwkeurigheid als bias (dicht bij het midden) tegenover repeteerbaarheid (dicht bij elkaar) (slide 25)],
  label: <fig:L2-precisie-schijven>,
)

=== Foutband en total error band <sec:foutband>

Datasheets gebruiken het woord *nauwkeurigheid* (accuracy) ruimer dan de bias hierboven. Daar betekent het de maximale *foutband* $plus.minus Delta$ (uitgang) of $plus.minus delta$ (ingang) rond de ideale rechte. Kalibreren versmalt die foutband. Fabrikanten bundelen alle afwijkingen vaak in één getal, de *total error band* $plus.minus h$ (@fig:L2-foutband en @fig:L2-foutband-componenten). Daarin zitten de datasheet-accuracy (niet-lineariteit, niet-repeteerbaarheid door toevallige fouten en hysteresis), de *zero- en span-offset* (nulpunts- en hellingsfout) en hun temperatuurverschuiving (*zero/span temp shift*).

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L2-foutband.png", width: 95%),
    caption: [Error band $plus.minus h$ en rechthoekige verdeling (@sec:tolerantie) (slide 29)],
    label: <fig:L2-foutband>,
  ),
  figure(
    image("assets/L2-foutband-componenten.png", width: 95%),
    caption: [Componenten van de total error band (slide 29)],
    label: <fig:L2-foutband-componenten>,
  ),
)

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

Stel dat de werkelijke weerstand $1 thin Omega$ is bij een stroom van $1 "A"$ en je meet met twee stroomsensoren, A en B, tot $N = 10000$. Bij sensor A is de ruis op de stroom normaal verdeeld, dus een gemeten stroom kan bijna nul of zelfs negatief zijn. Bij sensor B is de stroom uniform verdeeld tussen ongeveer $0.1$ en $1.9 "A"$. Bij beide geeft *alleen $hat(R)_"EV"$ het juiste resultaat*.

#table(
  columns: (auto, auto, auto),
  table.header([*Schatter*], [*Sensor A*], [*Sensor B*]),
  [$hat(R)_"SA"$], [springt grillig, ongeveer $0.5$ tot $1.6 thin Omega$], [stabiel maar fout, ongeveer $1.65 thin Omega$],
  [$hat(R)_"LS"$], [ongeveer $0.8 thin Omega$], [ongeveer $0.8 thin Omega$],
  [$hat(R)_"EV"$], [ongeveer $1 thin Omega$], [ongeveer $1 thin Omega$],
)

De schatter $hat(R)_"SA"$ deelt bij elke meting door $i(k)$. Bij sensor A is een gemeten stroom soms bijna nul, waardoor de verhouding $u\/i$ zeer groot wordt. Eén zo'n uitschieter verstoort het hele gemiddelde.

Bij sensor B komt de stroom nooit dicht bij nul, dus het resultaat is stabiel. Het is toch fout, omdat delen niet symmetrisch werkt. Een stroom van $0.1 "A"$ geeft een factor $1\/i = 10$, een stroom van $1.9 "A"$ een factor $0.53$. De te lage stromen trekken het gemiddelde dus veel sterker omhoog dan de te hoge stromen het omlaag trekken.

De gemeten stromen hebben een gemiddelde van $1 "A"$. In de teller van $hat(R)_"LS"$ staat het product $u(k) i(k)$. De ruis op $u$ en op $i$ hangt niet samen, dus in de som van die producten middelt ze uit. In de noemer staat $i^2(k)$, de stroom maal zichzelf. Daar is de ruis wel met zichzelf verbonden. Na kwadrateren is elke ruisbijdrage positief, dus niets heft elkaar op. Het gemiddelde van $i^2$ wordt daardoor groter dan $1 "A"^2$, en de schatting komt te laag uit.

De schatter $hat(R)_"EV"$ middelt eerst $u$ en $i$ apart. De ruis valt daardoor grotendeels weg vóór de deling. Je hebt dus statistiek nodig om de juiste schatter te kiezen en de nauwkeurigheid te bepalen.

=== Nauwkeurigheid en repeteerbaarheid in getallen <sec:normale-verdeling>

Neem aan dat alle grootheden *normaal verdeeld* zijn. De bias uit @sec:precisie is dan het verschil tussen het gemiddelde en de werkelijke waarde. De *repeteerbaarheid* meet de toevallige fouten als spreiding rond het gemiddelde, uitgedrukt met de variantie $sigma^2$. Hoe kleiner die variantie, hoe beter.

Voor het generieke model is dan ook de uitgang normaal verdeeld. Haar gemiddelde $overline(O)$ vind je door de gemiddelde waarden in het model in te vullen.

#frm(
  "Statistisch sensormodel",
  $p(O) = 1 / (sigma_O sqrt(2 pi)) exp[-(O - overline(O))^2 / (2 sigma_O^2)]  \ "met" quad overline(O) = overline(K) overline(I) + overline(a) + N(overline(I)) \ + overline(K)_M overline(I)_M overline(I) + overline(K)_I overline(I)_I$,
  [De gemiddelde uitgang volgt uit het generieke model met de gemiddelde waarden.],
)

met:
- $p(O)$ --- kansdichtheid van de uitgang [1/eenheid van de uitgang]
- $overline(O)$ --- gemiddelde uitgang [eenheid van de uitgang]
- $sigma_O$ --- standaardafwijking van de uitgang [eenheid van de uitgang]

De standaardafwijking van de uitgang volgt uit de *foutenvoortplanting* van eerste orde. Elke onzekere grootheid draagt bij met haar eigen standaardafwijking $sigma$, gewogen met de partiële afgeleide van de uitgang $O$ naar die grootheid.

#frm(
  "Foutenvoortplanting",
  $sigma_O = sqrt((pdv(O, I))^2 sigma_I^2 + (pdv(O, I_M))^2 sigma_(I_M)^2 \ + (pdv(O, I_I))^2 sigma_(I_I)^2 + (pdv(O, K))^2 sigma_K^2 + (pdv(O, a))^2 sigma_a^2 + dots)$,
  [Elke parameter met spreiding telt mee.],
)

=== Tolerantie en error band <sec:tolerantie>

Elke parameter heeft een statistische verdeling. Bij een *tolerantie* van $plus.minus t$ keurt de fabrikant alle exemplaren af buiten het interval $"gemiddelde" plus.minus t$. Een reeks weerstanden $R_0$ met gemiddelde $100.0 thin Omega$ en $sigma = 0.1 thin Omega$ krijgt bijvoorbeeld bij een tolerantie van $plus.minus 0.15 thin Omega$ de keurgrenzen $99.85$ en $100.15 thin Omega$.

Als de fabrikant alleen een error band $plus.minus h$ geeft, benader je die als een rechthoekige (uniforme) verdeling van breedte $2h$ met kansdichtheid $p(O) = 1 / (2h)$ (@fig:L2-foutband). Die verdeling heeft de volgende standaardafwijking.

#frm(
  "Error band naar standaardafwijking",
  $sigma = h / sqrt(3)$,
  [Zo kan je een error band $plus.minus h$ uit een datasheet meenemen in de foutenvoortplanting.],
)

Beschouw een vereenvoudigde lineaire meetketen van $n$ blokken zonder offset, elk met versterking $K_i$ en error band $plus.minus h_i$. De gemiddelde uitgang is dan $overline(O) = K_1 K_2 dots.c K_n overline(I)$, en de gemiddelde meetfout is $overline(E) = overline(O) - overline(I)$. Als de totale nominale versterking $K_1 dots.c K_n = 1$ is, staan $overline(O)$ en $overline(I)$ in dezelfde eenheid en is $overline(E) = 0$. Stel dat de ingang exact is ($sigma_(I_1) = 0$). De uitgang van elk blok is de ingang van het volgende, dus $sigma_(I_i) = sigma_(O_(i-1))$. Elk blok versterkt de spreiding die binnenkomt en telt er zijn eigen variantie $h_i^2 \/ 3$ bij. Omdat de ingang exact is, komt de spreiding $sigma_E$ van de meetfout volledig van de uitgang:

$ sigma_(O_1)^2 = h_1^2 / 3 quad quad sigma_(O_i)^2 = K_i^2 sigma_(I_i)^2 + h_i^2 / 3 quad quad sigma_E = sigma_O $

In de oefening hieronder hebben de blokken wel offsets en omgevingstermen, dus pas je per blok de algemene foutenvoortplanting toe.

#oefening(title: "Temperatuurmeting met drie toestellen (slides 54-57)")[
  *Gegeven:* een Pt100 (A) meet $T = 117.0 degree"C"$ ($sigma_T = 0$), een stroomtransmitter (B) zet $R_T$ om naar stroom $i$ bij omgevingstemperatuur $Delta T_a = -10.0 plus.minus 6.7 degree"C"$, en een recorder (C) rekent $i$ terug naar $T_M$.
  - *A (Pt100):* $R_T = R_0 (1 + alpha T + beta T^2)$ met $overline(R)_0 = 100.0 thin Omega$ ($sigma = 0.0433 thin Omega$), $alpha = 3.909 dot 10^(-3) "°C"^(-1)$, $beta = -5.897 dot 10^(-7) "°C"^(-2)$.
  - *B (transmitter):* $i = K R_T + a + K_M Delta T_a R_T + K_I Delta T_a$ met $K = 1.4134 "mA/"Omega$, $K_M = 1.4134 dot 10^(-4) "mA/("Omega"°C)"$, $K_I = -1.637 dot 10^(-2) "mA/°C"$, $a = -191.76 plus.minus 0.24 "mA"$.
  - *C (recorder):* $T_M = K i + a$ met $K = 1.875 "°C/mA"$, $a = 92.5 plus.minus 0.1 degree"C"$.
  De $plus.minus$-waarden ($6.7 degree"C"$, $0.24 "mA"$ en $0.1 degree"C"$) zijn hier al standaardafwijkingen $sigma$, dus deel je ze niet door $sqrt(3)$.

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
    caption: [Meetsysteem met Pt100, transmitter en recorder (slide 57)],
    label: <fig:L2-temperatuurmeting>,
  )

  *Oplossing (element per element, gemiddelde en spreiding):*
  - *Pt100:* $overline(R)_T = overline(R)_0 (1 + alpha T + beta T^2) = 100.0 dot 1.44928 = 144.93 thin Omega$ en $sigma_(R_T) = (1 + alpha T + beta T^2) sigma_(R_0) = 0.063 thin Omega$.
  - *Transmitter:* $overline(i) = K overline(R)_T + a + K_M Delta T_a overline(R)_T + K_I Delta T_a = 13.04 "mA"$. De bijdragen van $R_T$ en $Delta T_a$ (gevoeligheid maal spreiding) zijn $(K + K_M Delta T_a) sigma_(R_T) = 1.412 dot 0.063 = 0.089 "mA"$ en $(K_M overline(R)_T + K_I) sigma_(Delta T_a) = 0.0041 dot 6.7 = 0.028 "mA"$, zodat
    $ sigma_i = sqrt(((K + K_M Delta T_a) sigma_(R_T))^2 + ((K_M overline(R)_T + K_I) sigma_(Delta T_a))^2 + sigma_a^2) = sqrt(0.089^2 + 0.028^2 + 0.24^2) = 0.257 "mA" $
  - *Recorder & meetfout:* $overline(T)_M = K overline(i) + a = 116.95 degree"C"$, $sigma_(T_M) = sqrt((K sigma_i)^2 + sigma_a^2) = 0.49 degree"C"$ en $overline(E) = overline(T)_M - T = -0.05 degree"C"$.

  *Kerninzicht:* de spreiding ($0.49 degree"C"$) is veel groter dan de gemiddelde fout ($-0.05 degree"C"$) en komt vooral van de transmitter-offset $a$ ($0.24 "mA"$), niet van de Pt100.
]

== Kalibratie <sec:kalibratie>

Om het statische en statistische sensormodel in de praktijk te gebruiken, moet je eerst de modelparameters bepalen. Dat gebeurt via *kalibratie*.

=== Theoretische procedure <sec:kalibratie-theorie>

Kalibreren is de parameters van het generieke model bepalen.
$ O = K I + a + N(I) + K_M I_M I + K_I I_I $
Daarvoor meet je alle ingangen en de uitgang met nauwkeurigere *standaardinstrumenten* (@fig:L2-kalibratie-opstelling), die via een hiërarchie herleidbaar zijn tot de zeven SI-basiseenheden (s, m, kg, A, K, mol, cd, @fig:L2-kalibratie-standaarden).

#grid(
  columns: (1.35fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L2-kalibratie-opstelling.png", width: 95%),
    caption: [Kalibratie met standaardinstrumenten (slide 32)],
    label: <fig:L2-kalibratie-opstelling>,
  ),
  figure(
    image("assets/L2-kalibratie-standaarden.png", width: 85%),
    caption: [Kalibratiehiërarchie voor druk (slide 32)],
    label: <fig:L2-kalibratie-standaarden>,
  ),
)

De kalibratie van het generieke model verloopt in drie stappen.

+ *Stap 1 ($K$, $a$, $N(I)$ en hysteresis):* houd $I_M = I_I = 0$ en meet $O$ bij stijgende en dalende $I$ (@fig:L2-kalibratie-op-neer). Een niet-lineaire curve benader je eenvoudig *stuksgewijs lineair* (@fig:L2-piecewise) of nauwkeuriger met een *polynoom* (of rationale functie).
+ *Stap 2 ($K_I$ en $K_M$):* breng één bekende omgevingsverstoring aan, bijvoorbeeld temperatuur. Die verstoring werkt tegelijk als $I_I$ en als $I_M$. Meet eerst bij $I = 0$. Daar valt de term $K_M I_M I$ weg, zodat je direct $K_I = (Delta O) / (Delta I_I)$ vindt. Meet daarna bij een vaste ingang $I$ in het midden van het bereik, dus $I = (I_"min" + I_"max") / 2$. De totale verandering is daar $(Delta O) / (Delta I_(I,M)) = K_M I + K_I$. Trek $K_I$ daarvan af en deel door $I$:
  $ K_M = 2 / (I_"min" + I_"max") [(Delta O) / (Delta I_(I,M)) - K_I] $
+ *Stap 3 (repeteerbaarheid):* herhaal dezelfde meting $N$ keer en bereken gemiddelde $overline(O)$ en standaardafwijking $sigma_O$ (@fig:L2-histogram).

#grid(
  columns: (1.1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L2-kalibratie-op-neer.png", width: 95%),
    caption: [Stijgend vs. dalend met en zonder hysteresis (slide 34)],
    label: <fig:L2-kalibratie-op-neer>,
  ),
  figure(
    image("assets/L2-piecewise.png", width: 92%),
    caption: [Stuksgewijs lineaire benadering (slide 35)],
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
    caption: [Histogram van herhaalde metingen (slide 37)],
    label: <fig:L2-histogram>,
  ),
)

=== Praktische kalibratie <sec:kalibratie-praktisch>

In de praktijk controleer je eerst via een *as-found check* of de afwijking binnen de vooropgestelde grens blijft. Zo ja, dan hoef je niet bij te regelen en is de controle klaar. Overschrijdt de afwijking de grens, dan moet je *bijregelen* (nulpunt en gevoeligheid aanpassen) of een *softwarecorrectie* toepassen met de kalibratieparameters uit het driestappenmodel (@sec:kalibratie-theorie). Na die ingreep bevestig je met een *as-left check* dat de sensor weer binnen de specificaties meet.

== Dynamische karakteristieken <sec:dynamisch>

De statische karakteristieken gelden als de ingang stilstaat. Verandert de ingang $s(t)$ snel, dan loopt de uitgang $S(t)$ achter of vervormt ze. Hoe dat gebeurt, hangt af van de orde van het systeem (de volledige analyse hoort bij Systeemtheorie en regeltechniek). Je ziet het gedrag het best aan de *stapresponsie*: de uitgang na een plotse sprong aan de ingang.

#grid(
  columns: (1.55fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    #table(
      columns: (auto, 1fr),
      table.header([*Orde*], [*Model en gedrag*]),
      [*0#super[e] orde*], [$S(t) = a + b s(t)$ — volgt direct (potentiometer)],
      [*1#super[e] orde*], [$b_1 dot(S) + b_0 S = s(t)$ — exponentieel, na de tijdconstante $tau$ is 63 % van de sprong bereikt (temperatuursensor)],
      [*2#super[e] orde*], [$b_2 dot.double(S) + b_1 dot(S) + b_0 S = s(t)$ — massa-veer (krachtsensor): ondergedempt (slingert uit), kritisch gedempt (snelst zonder doorschot) of overgedempt (traag)],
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
    caption: [Stapantwoorden (slide 63)],
    label: <fig:L2-stapresponsies>,
  ),
)

== Uitgangsimpedantie en excitatie <sec:impedantie>

De sensor en het meetcircuit erachter vormen samen een spanningsdeler of een stroomdeler (@fig:L2-uitgangsimpedantie). Welke van de twee het wordt, hangt af van wat de sensor levert.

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
  caption: [(A) Spanningsgestuurd systeem, (B) stroomgestuurd systeem (slide 64)],
  label: <fig:L2-uitgangsimpedantie>,
)

Bij een *spanningsgestuurd* systeem is de sensor een spanningsbron $V_S$ met de uitgangsimpedantie $Z_"out"$ in serie met de ingangsimpedantie $Z_"in"$ van het meetcircuit. De spanningsdeler geeft de spanning $V$ over het meetcircuit.
$ V = V_S Z_"in" / (Z_"in" + Z_"out") $
Om bijna de volledige sensorspanning te meten moet dus $|Z_"in"| >> |Z_"out"|$.

Bij een *stroomgestuurd* systeem is de sensor een stroombron $I_S$ met $Z_"out"$ parallel aan $Z_"in"$. De stroomdeler geeft de stroom $I$ door het meetcircuit.
$ I = I_S Z_"out" / (Z_"in" + Z_"out") $
Om bijna de volledige stroom door het meetcircuit te sturen moet dus $|Z_"in"| << |Z_"out"|$.

=== Excitatie <sec:excitatie>

De *excitatie* is de externe spanning of stroom die een actieve sensor nodig heeft (@sec:passief-vs-actief). Als de excitatie schommelt, verandert de transferfunctie en meet je fout. Bij een resistieve sensor zoals een Pt100 wekt de meetstroom $I$ door de weerstand $R$ het warmtevermogen $P = I^2 R$ op (*zelfopwarming*). Daardoor warmt het element boven de omgevingstemperatuur op en meet het onnauwkeurig, ook al gaat de sensor niet stuk. Voor een Pt100-weerstandsthermometer is daarom een lage meetstroom van $1 "mA"$ aanbevolen (slide 66).

== Veiligheid en bescherming <sec:veiligheid>

In industriële omgevingen moeten sensoren niet alleen nauwkeurig meten, maar ook veilig blijven in ruwe of explosiegevaarlijke omstandigheden. Drie normeringen leggen dat vast: ATEX, de IP-code en SIL.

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
- het beschermingstype (`ia` intrinsiek veilig, `eb` verhoogde veiligheid, `mb` ingieten, `tb` behuizing);
- de gas- of stofgroep (`IIA` propaan, `IIB` ethyleen, `IIC` waterstof/acetyleen als strengste, en `IIIC` voor stof);
- de *temperatuurklasse* (max. oppervlaktetemperatuur onder ontsteking: T1 $450$, T2 $300$, T3 $200$, T4 $135$, T5 $100$, T6 $85 degree"C"$);
- het EPL (`Ga`, geschikt voor zones 0, 1 en 2).

*Intrinsieke veiligheid* (`ia`) beperkt de beschikbare elektrische energie (spanning, stroom en opgeslagen energie in spoelen of condensatoren) ook bij fouten strikt onder de ontstekingsgrens. Daardoor kan er geen vonk of te hete plek ontstaan die het explosieve mengsel ontsteekt.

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
  caption: [SIL-niveaus van gebouwverlichting (SIL 1) tot kerncentrales (SIL 4) (slide 73)],
  label: <fig:L2-sil>,
)

Meer oefenvragen over dit hoofdstuk staan bij de examenvragen (@ch:examenvragen).
