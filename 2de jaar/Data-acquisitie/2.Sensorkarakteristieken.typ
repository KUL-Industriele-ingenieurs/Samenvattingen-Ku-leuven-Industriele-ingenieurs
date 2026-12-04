#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/2.Sensoren_karakteristieken.pdf | Samenvatting DAQ p.5-9
//       Samenvatting 2024-2025 p.7-11 | voorbeeldexamen 2024 vraag 9

= Sensorkarakteristieken <ch:karakteristieken>

Een sensor is nooit perfect. Statische en statistische karakteristieken leggen zijn afwijkingen vast in getallen. Met kalibratie bepaal je die getallen. Een veelgebruikte temperatuursensor is de *Pt100*, een platinaweerstand van $100 thin Omega$ bij $0 degree"C"$.

== Statische karakteristieken <sec:systematisch>

Statische of *systematische* karakteristieken beschrijven hoe de uitgang van de sensor afhangt van de ingang als alles stilstaat. Je kan ze exact uitdrukken met een formule of een grafiek. Het meetsysteem zit tussen het proces (de *werkelijke waarde* van de grootheid) en de waarnemer (de *gemeten waarde*).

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
- $a$ --- snijpunt met de as $I = 0$ [eenheid van de uitgang]

Omdat twee punten een rechte vastleggen, heb je voor een ideaal lineaire sensor genoeg aan de span van in- en uitgang. Hetzelfde verband schrijf je ook als
$ O - O_"min" = (O_"max" - O_"min") / (I_"max" - I_"min") (I - I_"min") $

#oefening(title: "Druksensor met 4–16 mA-uitgang (slide 13)")[
  *Gegeven:* een druksensor met een ingangsbereik van $0$ tot $10^4 "Pa"$ en een uitgang van $4$ tot $16 "mA"$.

  *Gevraagd:* de ideale rechte.

  *Oplossing:* de ideale rechte gaat door de eindpunten $(I_"min", O_"min")$ en $(I_"max", O_"max")$.
  $ O = (O_"max" - O_"min") / (I_"max" - I_"min") (I - I_"min") + O_"min" $
  $ O = (16 - 4) / (10^4 - 0) (I - 0) + 4 = 1.2 times 10^(-3) thin I + 4 quad ["mA"] $

  *Kerninzicht:* de helling $K = 1.2 times 10^(-3) "mA/Pa"$ is de gevoeligheid. Het snijpunt $a = 4 "mA"$ is de uitgang bij nul druk.
]

De Pt102 is een platinasensor die werkt van $14 "K"$ tot $873 "K"$, met een weerstand van ongeveer $2 thin Omega$ tot $250 thin Omega$. Zijn ideale rechte volgt op dezelfde manier uit de eindpunten:
$ O = O_"min" + (O_"max" - O_"min") / (I_"max" - I_"min") (I - I_"min") = 2 + (250 - 2) / (873 - 14) (I - 14) = 2 + 0.289 thin (I - 14) quad [Omega] $
De echte curve buigt af van deze rechte, vooral bij lage temperatuur. Dat verschil is de niet-lineariteit.

#examenvraag(
  "voorbeeldexamen 2024 vraag 9",
  [Een ideaal lineair sensormodel heeft ...],
  opties: (
    [minstens 3 meetpunten nodig om de lineaire relatie te bepalen],
    [een gevoeligheid die afhangt van het bereik],
    [enkel de span van in- en uitgang nodig om de parameters te bepalen],
    [geen betekenis, want dit komt nooit voor],
  ),
  juist: "C",
)[Twee punten leggen een rechte vast: $(I_"min", O_"min")$ en $(I_"max", O_"max")$ geven meteen $K$ en $a$. Een derde punt (A) heb je pas nodig om de niet-lineariteit te bepalen. 
  - *B* is fout, bij een lineair model is $K$ overal dezelfde.
  - *D* is fout, een perfect lineaire sensor bestaat niet, maar het model is wel de referentie waartegen je de afwijkingen meet.]

=== Niet-lineariteit <sec:niet-lineariteit>

In werkelijkheid wijkt de uitgang $O(I)$ af van de ideale rechte. De *niet-lineariteit* $N(I)$ is het verschil tussen beide. Om sensoren te vergelijken druk je de grootste afwijking $hat(N)$ uit als percentage van de volle schaal (f.s.d., full scale deflection).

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

Een platinaweerstand is niet perfect lineair. De vergelijking van *Callendar-Van Dusen* beschrijft zijn weerstand als $R = R_0 (1 + A T + B T^2)$ boven $0 degree"C"$ en als $R = R_0 [1 + A T + B T^2 + C T^3 (T - 100)]$ eronder.

met:
- $R_0$ --- weerstand bij $0 degree"C"$, $100 thin Omega$ voor een Pt100 [$Omega$]
- $T$ --- temperatuur [°C]
- $A = 3.9083 times 10^(-3)$ [°C$""^(-1)$], $B = -5.775 times 10^(-7)$ [°C$""^(-2)$] en $C = -4.183 times 10^(-12)$ [°C$""^(-4)$] --- constanten

Tussen $-200$ en $850 degree"C"$ wijkt een Pt100 daardoor tot ongeveer $16.5 thin Omega$ af van de ideale rechte, met het maximum rond $300 degree"C"$.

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

De uitgang hangt niet alleen af van de ingang $I$. Ook de omgeving speelt mee, meestal via de temperatuur. Die invloed kan de helling veranderen of de hele karakteristiek verschuiven.

#concept(title: "Modificerende en interfererende ingang")[
  Een *modificerende ingang* $I_M$ verandert de *helling* van de karakteristiek. Een *interfererende ingang* $I_I$ *verschuift* de hele karakteristiek, los van $I$.
]

Bij een modificerende ingang wordt de gevoeligheid $K + K_M I_M$. Het effect is daardoor evenredig met de ingang $I$ zelf, dus de term in het model is $K_M I_M I$. Een interfererende ingang voegt daarentegen een bias $K_I I_I$ toe. Een magnetisch veld $B$ is bijvoorbeeld een interfererende ingang voor een platinasensor bij zeer lage temperatuur.

#figure(
  image("assets/L2-omgevingseffecten.png", width: 12cm),
  caption: [(a) Een modificerende ingang verandert de helling, (b) een interfererende ingang verschuift het nulpunt. Telkens bij 10, 20 en 30 °C (slide 20)],
  label: <fig:L2-omgevingseffecten>,
)

Het *generieke model* van een sensor telt de ideale rechte, de niet-lineariteit en beide omgevingseffecten bij elkaar op.

#frm(
  "Generiek sensormodel",
  $O = K I + a + N(I) + K_M I_M I + K_I I_I$,
  [Ideale rechte + niet-lineariteit + modificerend effect + interfererend effect.],
)

met:
- $I_M$ --- modificerende ingang, bv. een temperatuurverschil [eenheid van $I_M$]
- $K_M$ --- gevoeligheid voor de modificerende ingang [uitgang/(ingang $dot$ eenheid $I_M$)]
- $I_I$ --- interfererende ingang [eenheid van $I_I$]
- $K_I$ --- gevoeligheid voor de interfererende ingang [uitgang/eenheid $I_I$]

Het model lijkt zwaar, maar het is gewoon de som van drie rechten en één niet-lineariteitsterm $N(I)$. Als je de modificerende ingang $I_M$ en de interfererende ingang $I_I$ constant houdt, zijn dit de drie rechten in functie van $I$.
- De ideale rechte is $K I + a$.
- De modificerende rechte $(K_M I_M) I$ gaat door de oorsprong en verandert dus alleen de helling.
- De interfererende rechte $K_I I_I$ is horizontaal en verschuift dus alleen de hoogte.

De term $N(I)$ is de afwijking van de werkelijke curve ten opzichte van de ideale rechte. Tel je alles op, dan krijg je de uitgang $O$ die je in een plot ziet.

=== Gevoeligheid <sec:gevoeligheid>

De *gevoeligheid* (sensitivity) zegt hoeveel de uitgang verandert per eenheid ingang. Je vindt ze door het generieke model af te leiden naar de ingang $I$. De constante $a$ en de interfererende term $K_I I_I$ hangen niet van $I$ af en vallen dus weg.

#frm(
  "Gevoeligheid",
  $(Delta O) / (Delta I) = K + (d N(I)) / (d I) + K_M I_M$,
  [Bij een lineaire sensor zonder omgevingseffect blijft enkel $K$ over.],
)

met:
- $Delta O \/ Delta I$ --- gevoeligheid [uitgang/ingang]
- $d N(I) \/ d I$ --- helling van de niet-lineaire term [uitgang/ingang]

Hoe steiler de curve, hoe gevoeliger de sensor. Bij een niet-lineaire sensor hangt de gevoeligheid dus af van het werkpunt. Bij een thermokoppel is ze $35 thin mu"V/"degree"C"$ rond $100 degree"C"$ en $42 thin mu"V/"degree"C"$ rond $200 degree"C"$.

Bij een Pt100 is de gevoeligheid $S = d R \/ d T$ ongeveer $0.4 thin Omega"/K"$ boven $80 "K"$ en veel lager bij lage temperatuur. De dimensieloze gevoeligheid $S_d = (T\/R)(d R \/ d T)$ vergelijkt de relatieve veranderingen en nadert $1$ bij hoge temperatuur.

#figure(
  image("assets/L2-gevoeligheid.png", width: 8cm),
  caption: [De helling van een thermokoppelcurve verschilt per werkpunt (slide 22)],
  label: <fig:L2-gevoeligheid>,
)

=== Hysteresis <sec:hysteresis>

Bij *hysteresis* hangt de uitgang af van de richting waarin je de ingang verandert. Bij dezelfde waarde van $I$ meet je bij stijgende ingang ($I arrow.t$) iets anders dan bij dalende ingang ($I arrow.b$). De hysteresis $H(I)$ is het verschil tussen die twee uitgangen.

#frm(
  "Hysteresis",
  $H(I) = O(I)_(I arrow.b) - O(I)_(I arrow.t) \  "max. hysteresis" = hat(H) / (O_"max" - O_"min") dot 100 %$,
  [Verschil tussen de dalende en de stijgende curve, en het maximum als percentage van de volle schaal.],
)

met:
- $H(I)$ --- hysteresis bij ingang $I$ [eenheid van de uitgang]
- $hat(H)$ --- grootste waarde van $|H(I)|$ over het bereik [eenheid van de uitgang]

#figure(
  image("assets/L2-hysteresis.png", width: 11cm),
  caption: [Hysteresislus (links) en het verloop van $H(I)$ over het bereik (rechts) (slide 24)],
  label: <fig:L2-hysteresis>,
)

Hysteresis moet je zo klein mogelijk houden. Softwarematig corrigeren kan, maar dat is lastig omdat je moet onthouden uit welke richting de meting kwam.

=== Repeteerbaarheid, reproduceerbaarheid en precisie <sec:precisie>

#concept(title: "Nauwkeurigheid en precisie")[
  *Nauwkeurigheid* zegt hoe dicht de metingen (gemiddeld) bij de werkelijke waarde liggen. *Precisie* zegt hoe dicht de metingen bij elkaar liggen.
]

Precisie valt uiteen in twee begrippen. *Repeteerbaarheid* zegt hoe goed de sensor dezelfde uitgang levert als je een meting herhaalt *onder dezelfde omstandigheden*. *Reproduceerbaarheid* is de spreiding wanneer die omstandigheden wél veranderen, zoals een andere waarnemer, instrument, kalibratie of omgeving, of meer tijd tussen de metingen. Een sensor kan dus heel precies zijn en toch onnauwkeurig meten, omdat de meetpunten dicht bij elkaar maar ver van de werkelijke waarde liggen.

#figure(
  image("assets/L2-precisie-schijven.png", width: 12cm),
  caption: [Nauwkeurige schoten liggen dicht bij het midden, repeteerbare schoten dicht bij elkaar (slide 25)],
  label: <fig:L2-precisie-schijven>,
)

=== Resolutie <sec:resolutie>

De *resolutie* is de grootste verandering van de ingang $I$ waarbij de uitgang $O$ nog niet verandert. Ze bepaalt dus welke kleine veranderingen je niet kan detecteren. Bij tandwielen ontstaat dit door *speling* (backlash), omdat de uitgang pas beweegt als de speling overbrugd is. Een *ADC* verandert alleen in discrete stappen door de kwantisatie (@ch:adc). Bij een *gewikkelde potentiometer* springt de loper van winding naar winding (@ch:potentiometer).

#figure(
  image("assets/L2-backlash.png", width: 10cm),
  caption: [Speling tussen twee tandwielen: bij omkeren van de beweging draait de uitgang eerst niet mee (slide 27)],
  label: <fig:L2-backlash>,
)

=== Nauwkeurigheid en totale foutband <sec:foutband>

De *nauwkeurigheid* (accuracy) zegt hoe dicht de gemeten waarde bij de werkelijke waarde ligt. Je drukt ze uit als een maximale afwijking $plus.minus Delta$ op de uitgang of $plus.minus delta$ op de ingang, binnen vastgelegde grenzen rond de ideale transferfunctie. Een band rond de gemeten kalibratiecurve kan smaller zijn, dus kalibreren verbetert de nauwkeurigheid.

Alle effecten hierboven tellen mee in de afwijking. Fabrikanten geven daarom vaak één getal, de *totale foutband* $plus.minus h$. De uitgang ligt met grote waarschijnlijkheid binnen die band rond de ideale waarde.

#grid(
  columns: (1.3fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L2-foutband.png", width: 100%),
    caption: [Foutband $plus.minus h$ rond de ideale rechte, en de bijhorende rechthoekige verdeling (slide 29)],
    label: <fig:L2-foutband>,
  ),
  figure(
    image("assets/L2-foutband-componenten.png", width: 100%),
    caption: [Wat er in de totale foutband zit (slide 29)],
    label: <fig:L2-foutband-componenten>,
  ),
)

De totale foutband bevat eerst de accuracy, namelijk niet-lineariteit, niet-repeteerbaarheid en hysteresis. Daar komen de nulpuntsafwijking (zero offset) en de afwijking van de span (span offset) bij. Ook de verschuiving van nulpunt en span door temperatuur (zero en span temp shift) telt mee.

Bij een Pt100 zie je het effect van kalibratie. Een individueel gekalibreerd exemplaar haalt $plus.minus 20 "mK"$ bij $100 "K"$ en $plus.minus 35 "mK"$ bij $300 "K"$, tegenover $plus.minus 250 "mK"$ met SoftCal. Bij een niet-gekalibreerde, uitwisselbare sensor van klasse B groeit de toegelaten fout met $|T|$.

== Kalibratie <sec:kalibratie>

=== Theoretische procedure <sec:kalibratie-theorie>

Kalibreren is de parameters van het generieke model bepalen.
$ O = K I + a + N(I) + K_M I_M I + K_I I_I $
Daarvoor moet je de ingangen $I$, $I_M$ en $I_I$ en de uitgang $O$ nauwkeurig kennen. Je meet ze daarom met *standaardinstrumenten*.

#figure(
  image("assets/L2-kalibratie-opstelling.png", width: 9cm),
  caption: [Elke ingang en de uitgang wordt gemeten met een standaardinstrument (slide 32)],
  label: <fig:L2-kalibratie-opstelling>,
)

Een standaardinstrument moet nauwkeuriger zijn dan wat je wil bereiken. Daardoor ontstaat een hiërarchie waarin elk niveau gekalibreerd wordt met het niveau erboven. Bovenaan staan de zeven SI-basiseenheden, namelijk seconde, meter, kilogram, ampère, kelvin, mol en candela.

#figure(
  image("assets/L2-kalibratie-standaarden.png", width: 6.5cm),
  caption: [Kalibratiehiërarchie voor druk, van boven naar onder de primaire standaard (drukbalans van het NPL), de transferstandaard (deadweight tester), de labostandaard (standaardmanometer) en het te kalibreren element (slide 32)],
  label: <fig:L2-kalibratie-standaarden>,
)

De kalibratie van het generieke model verloopt in drie stappen.

*Stap 1* bepaalt het verband tussen $O$ en $I$ zonder omgevingseffect. Houd $I_M = I_I = 0$ en meet $O$ bij verschillende waarden van $I$. Daaruit volgen de helling $K$, het snijpunt $a$ en eventueel $N(I)$. Meet bij stijgende en bij dalende $I$, zodat je ook de hysteresis ziet.

#figure(
  image("assets/L2-kalibratie-op-neer.png", width: 9cm),
  caption: [Meetpunten bij stijgende (up) en dalende (down) ingang: (a) met hysteresis, (b) zonder (slide 34)],
  label: <fig:L2-kalibratie-op-neer>,
)

Bij een niet-lineaire sensor moet je $N(I)$ benaderen. Een *stuksgewijs lineaire* benadering deelt de curve op in rechte stukken en is eenvoudig te implementeren. Een *polynoom*, of een rationale functie (breuk van veeltermen), door de meetpunten is nauwkeuriger.

#figure(
  image("assets/L2-piecewise.png", width: 8cm),
  caption: [Stuksgewijs lineaire benadering van een niet-lineaire kalibratiecurve (slide 35)],
  label: <fig:L2-piecewise>,
)

*Stap 2* bepaalt de omgevingsgevoeligheden $K_I$ en $K_M$. Verander de omgevingsingang met een bekende hoeveelheid $Delta I_(I,M)$ en houd $I$ vast. De temperatuur is vaak tegelijk de modificerende en de interfererende ingang, dus dan geldt $Delta I_M = Delta I_I = Delta I_(I,M)$.

+ Bij $I = 0$ valt de modificerende term $K_M I_M I$ weg. Wat overblijft is het interfererende effect:
  $ K_I = (Delta O) / (Delta I_I) $
+ Bij $I = (I_"min" + I_"max") / 2$ (midden van het bereik) spelen beide effecten:
  $ Delta O = K_I Delta I_(I,M) + K_M Delta I_(I,M) (I_"min" + I_"max") / 2 $
  Met $K_I$ uit de eerste meting volgt
  $ K_M = 2 / (I_"min" + I_"max") [(Delta O) / (Delta I_(I,M)) - K_I] $

*Stap 3* bepaalt de repeteerbaarheid. Herhaal dezelfde meting $N$ keer en bereken het gemiddelde $overline(O)$ en de standaardafwijking $sigma_O$ van de uitgang.

#frm(
  "Gemiddelde en standaardafwijking",
  $overline(O) = 1/N sum_(k=1)^N O_k quad quad sigma_O = sqrt(1/N sum_(k=1)^N (O_k - overline(O))^2)$,
  [Een kleine $sigma_O$ betekent een goede repeteerbaarheid.],
)

met:
- $O_k$ --- de $k$-de meting [eenheid van de uitgang]
- $N$ --- aantal metingen [-]

#figure(
  image("assets/L2-histogram.png", width: 8cm),
  caption: [Histogram van herhaalde metingen met de normale verdeling erover (slide 37)],
  label: <fig:L2-histogram>,
)

=== Praktische kalibratie <sec:kalibratie-praktisch>

In de praktijk kijk je eerst of kalibreren nodig is, de *as-found check*. Als de afwijking binnen de toegelaten fout ligt, is de sensor in orde.

== Statistische karakteristieken <sec:statistisch>

=== Waarom statistiek? <sec:waarom-statistiek>

Stel dat je een weerstand $R$ wil bepalen door de spanning $u(k)$ en de stroom $i(k)$ elk $N$ keer te meten. Je kan die metingen op drie manieren combineren tot een schatting $hat(R)$.

$
  hat(R)_"SA" = 1/N sum_(k=1)^N (u(k)) / (i(k)) quad quad hat(R)_"LS" = (sum u(k) i(k)) / (sum i^2(k)) quad quad hat(R)_"EV" = (sum u(k)) / (sum i(k))
$

met:
- $hat(R)_"SA"$ --- gemiddelde van de verhoudingen (simple average) [$Omega$]
- $hat(R)_"LS"$ --- kleinste-kwadratenschatter (least squares) [$Omega$]
- $hat(R)_"EV"$ --- verhouding van de gemiddelden (errors in variables) [$Omega$]

Stel dat de werkelijke weerstand $1 thin Omega$ is en je meet met twee stroomsensoren, A en B, tot $N = 10000$. Bij sensor A is de ruis op de stroom normaal verdeeld, dus een gemeten stroom kan bijna nul of zelfs negatief zijn. Bij sensor B is de stroom uniform verdeeld tussen ongeveer $0.1$ en $1.9 "A"$. Bij beide geeft *alleen $hat(R)_"EV"$ het juiste resultaat*.

#table(
  columns: (auto, auto, auto),
  table.header([*Schatter*], [*Sensor A*], [*Sensor B*]),
  [$hat(R)_"SA"$], [springt grillig, ongeveer $0.5$ tot $1.6 thin Omega$], [stabiel maar fout, ongeveer $1.65 thin Omega$],
  [$hat(R)_"LS"$], [ongeveer $0.8 thin Omega$], [ongeveer $0.8 thin Omega$],
  [$hat(R)_"EV"$], [ongeveer $1 thin Omega$], [ongeveer $1 thin Omega$],
)

De schatter $hat(R)_"SA"$ deelt bij elke meting door $i(k)$. Een kleine gemeten stroom maakt $u\/i$ zeer groot, waardoor het gemiddelde verstoord raakt. De schatter $hat(R)_"LS"$ kwadrateert de stroom. Door de ruis is het gemiddelde van $i^2$ groter dan $1$ terwijl het gemiddelde van $i$ wel $1$ is, dus komt de schatting te laag uit. De schatter $hat(R)_"EV"$ middelt eerst $u$ en $i$ apart, waardoor de ruis grotendeels wegvalt vóór de deling. Je hebt dus statistiek nodig om de juiste schatter te kiezen en de nauwkeurigheid te bepalen.

=== Nauwkeurigheid en repeteerbaarheid in getallen <sec:normale-verdeling>

Neem aan dat alle grootheden *normaal verdeeld* zijn. De *nauwkeurigheid* is dan het gemiddelde min de werkelijke waarde, dus ze zegt hoe dicht het gemiddelde bij de echte waarde ligt. De *repeteerbaarheid* is de spreiding rond het gemiddelde, uitgedrukt als variantie $sigma^2$. Hoe kleiner die variantie, hoe beter.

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

De standaardafwijking van de uitgang volgt uit de *foutenvoortplanting* van eerste orde. Elke onzekere grootheid draagt bij met haar eigen $sigma$, gewogen met de partiële afgeleide van $O$ naar die grootheid.

#frm(
  "Foutenvoortplanting",
  $sigma_O = sqrt((pdv(O, I))^2 sigma_I^2 + (pdv(O, I_M))^2 sigma_(I_M)^2 \ + (pdv(O, I_I))^2 sigma_(I_I)^2 + (pdv(O, K))^2 sigma_K^2 + (pdv(O, a))^2 sigma_a^2 + dots)$,
  [Elke parameter met spreiding telt mee.],
)

=== Tolerantie en foutband <sec:tolerantie>

Elke parameter heeft een statistische verdeling. Bij een *tolerantie* van $plus.minus a$ worden alle exemplaren afgekeurd met een waarde kleiner dan gemiddelde $- a$ of groter dan gemiddelde $+ a$. Een reeks weerstanden $R_0$ met gemiddelde $100.0 thin Omega$ en $sigma = 0.1 thin Omega$ kan bijvoorbeeld de keurgrenzen $99.85$ en $100.15 thin Omega$ krijgen.

Als de fabrikant alleen een foutband $plus.minus h$ geeft, benader je die als een rechthoekige (uniforme) verdeling van breedte $2h$ met $p(O) = 1\/(2h)$. Die verdeling heeft de volgende standaardafwijking.

#frm(
  "Foutband naar standaardafwijking",
  $sigma = h / sqrt(3)$,
  [Zo kan je een foutband $plus.minus h$ uit een datasheet meenemen in de foutenvoortplanting.],
)

Een meetsysteem is vaak een ketting van $n$ elementen na elkaar, elk met een gevoeligheid $K_i$ en een foutband $plus.minus h_i$. De gemiddelde uitgang van element $i$ is $overline(O)_i = K_i overline(I)_i$ en is de ingang van het volgende element. Voor de hele ketting geldt dus
$ overline(O) = K_1 K_2 dots K_n overline(I) quad quad overline(E) = overline(O) - overline(I) $
De gemiddelde fout $overline(E)$ is nul als $K_1 K_2 dots K_n = 1$.

De spreiding bouw je element per element op. De ingang van het systeem wordt exact verondersteld, dus $sigma_(I_1)^2 = 0$. Het eerste element voegt alleen zijn eigen foutband toe, en elk volgend element versterkt de binnenkomende spreiding met $K_i$.
$ sigma_(O_1)^2 = h_1^2 / 3 quad quad sigma_(O_i)^2 = K_i^2 sigma_(I_i)^2 + h_i^2 / 3 $
Omdat $E = O - I$ en de ingang exact is, geldt $sigma_E = sigma_O$.

met:
- $overline(I)$, $overline(O)$ --- gemiddelde in- en uitgang van de ketting [eenheid van in- en uitgang]
- $sigma_(I_i)$, $sigma_(O_i)$ --- standaardafwijking aan in- en uitgang van element $i$, met $sigma_(I_i) = sigma_(O_(i-1))$ [eenheid van het signaal]
- $E$ --- meetfout van het systeem [eenheid van de ingang]

#oefening(title: "Temperatuurmeting met drie toestellen (slides 54-57)")[
  *Gegeven:* een Pt100 meet een temperatuur $T = 117 degree"C"$. Een stroomtransmitter zet zijn weerstand $R_T$ om naar een stroom $i$, en een recorder zet $i$ terug om naar een temperatuur $T_M$. De omgevingstemperatuur wijkt gemiddeld $Delta T_a = -10 degree"C"$ af, met $sigma = 6.7 degree"C"$. De andere waarden staan in de tabel.

  *Gevraagd:* de gemiddelde meetfout en de standaardafwijking.

  #figure(
    cetz.canvas({
      import cetz.draw: *
      let blok(x, naam, deel) = {
        rect((x, 0), (x + 3, 1.5), radius: 0.15, stroke: schoolBlue + 1.2pt, fill: schoolBlue.lighten(90%), name: deel)
        content((x + 1.5, 0.75), align(center)[*#deel* \ #naam])
      }
      blok(1.4, [Pt100], "A")
      blok(5.8, [transmitter], "B")
      blok(10.2, [recorder], "C")
      for (x1, x2, sig) in ((0, 1.4, $T$), (4.4, 5.8, $R_T$), (8.8, 10.2, $i$), (13.2, 14.6, $T_M$)) {
        line((x1, 0.75), (x2, 0.75), mark: (end: ">", fill: black))
        content((((x1 + x2) / 2), 1.1), sig)
      }
    }),
    caption: [Meetsysteem met Pt100, transmitter en recorder (slide 57)],
    label: <fig:L2-temperatuurmeting>,
  )

  #align(
    center,
    table(
      columns: (auto, auto, auto, auto, auto),
      align: (left, center, right, right, left),
      table.header([*Element*], [*Grootheid*], [*Gemiddelde*], [*Std.afw.*], [*Eenheid*]),
      [Ingang], [$T$], [$117.0$], [$0$], [°C],
      table.cell(rowspan: 3)[A -- Pt100], [$R_0$], [$100.0$], [$0.0433$], [$Omega$],
      [$alpha$], [$3.909 times 10^(-3)$], [$0$], [°C$""^(-1)$],
      [$beta$], [$-5.897 times 10^(-7)$], [$0$], [°C$""^(-2)$],
      table.cell(rowspan: 5)[B -- transmitter], [$K$], [$1.4134$], [$0$], [mA/$Omega$],
      [$K_M$], [$1.4134 times 10^(-4)$], [$0$], [mA/($Omega$°C)],
      [$K_I$], [$-1.637 times 10^(-2)$], [$0$], [mA/°C],
      [$Delta T_a$], [$-10.0$], [$6.7$], [°C],
      [$a$], [$-191.76$], [$0.24$], [mA],
      table.cell(rowspan: 2)[C -- recorder], [$K$], [$1.875$], [$0$], [°C/mA],
      [$a$], [$92.5$], [$0.1$], [°C],
    ),
  )
  *Oplossing:* reken element per element, telkens eerst het gemiddelde en dan de spreiding.

  Voor de Pt100 is het model $R_T = R_0 (1 + alpha T + beta T^2)$.
  $ overline(R)_T = overline(R)_0 (1 + alpha T + beta T^2) $
  $
    overline(R)_T = 100.0 (1 + 3.909 dot 10^(-3) dot 117 - 5.897 dot 10^(-7) dot 117^2) = 100.0 dot 1.44928 = 144.93 thin Omega
  $
  Alleen $R_0$ heeft spreiding.
  $ sigma_(R_T) = pdv(R_T, R_0) sigma_(R_0) = (1 + alpha T + beta T^2) sigma_(R_0) $
  $ sigma_(R_T) = 1.44928 dot 0.0433 = 0.063 thin Omega $

  De transmitter volgt het generieke model met $I = R_T$ en $I_M = I_I = Delta T_a$.
  $ overline(i) = K overline(R)_T + a + K_M Delta T_a overline(R)_T + K_I Delta T_a $
  $
    overline(i) = 1.4134 dot 144.93 - 191.76 + 1.4134 dot 10^(-4) dot (-10) dot 144.93 + (-1.637 dot 10^(-2)) dot (-10) = 13.04 "mA"
  $
  De spreiding komt van $R_T$, $Delta T_a$ en $a$.
  $ sigma_i = sqrt(((K + K_M Delta T_a) sigma_(R_T))^2 + ((K_M overline(R)_T + K_I) sigma_(Delta T_a))^2 + sigma_a^2) $
  $ sigma_i = sqrt(0.089^2 + 0.028^2 + 0.24^2) = 0.257 "mA" $

  Voor de recorder geldt $T_M = K i + a$.
  $ overline(T)_M = K overline(i) + a = 1.875 dot 13.04 + 92.5 = 116.95 degree"C" $
  $ sigma_(T_M) = sqrt((K sigma_i)^2 + sigma_a^2) $
  $ sigma_(T_M) = sqrt((1.875 dot 0.2573)^2 + 0.1^2) = 0.49 degree"C" $

  De gemiddelde meetfout is het verschil met de werkelijke temperatuur.
  $ overline(E) = overline(T)_M - T = 116.95 - 117.00 = -0.05 degree"C" $

  *Kerninzicht:* de gemiddelde fout ($-0.05 degree"C"$) is veel kleiner dan de spreiding ($0.49 degree"C"$). Die spreiding komt vooral van de offset $a$ van de transmitter ($0.24 "mA"$) en niet van de sensor zelf.
]

== Dynamische karakteristieken <sec:dynamisch>

Als de ingang snel verandert, volgt de uitgang niet altijd meteen. Een differentiaalvergelijking tussen de ingang $s(t)$ en de uitgang $S(t)$ beschrijft dat gedrag. De volledige analyse hoort bij het vak Systeemtheorie en regeltechniek.

Een sensor van *nulde orde* volgt de ingang meteen, zoals een potentiometer.
$ S(t) = a + b thin s(t) $
Een sensor van *eerste orde* slaat energie op, zoals warmte in een temperatuursensor. Na een sprong nadert hij exponentieel de eindwaarde en haalt hij 63 % na één tijdconstante $tau$.
$ b_1 (d S(t)) / (d t) + b_0 S(t) = s(t) $
Een sensor van *tweede orde* gedraagt zich als een massa-veersysteem, zoals een krachtsensor met veer.
$ b_2 (d^2 S(t)) / (d t^2) + b_1 (d S(t)) / (d t) + b_0 S(t) = s(t) $

met:
- $s(t)$ --- ingang in functie van de tijd [eenheid van de ingang]
- $S(t)$ --- uitgang in functie van de tijd [eenheid van de uitgang]
- $a$, $b$, $b_0$, $b_1$, $b_2$ --- constanten van de sensor [eenheid volgt uit de vergelijking]

Afhankelijk van de demping is een tweede-ordesysteem ondergedempt, kritisch gedempt of overgedempt. Ondergedempt slingert de uitgang uit rond de eindwaarde. Kritisch gedempt bereikt ze de eindwaarde zo snel mogelijk zonder doorschot, en overgedempt kruipt ze er traag naartoe.

#grid(
  columns: (1fr, auto),
  gutter: 1em,
  align: horizon,
  [
    Een *hoogdoorlaatsensor* kan geen constante waarde meten, omdat zijn uitgang na een sprong terug naar nul zakt (C in @fig:L2-stapresponsies). Dat geldt voor de piëzo-elektrische sensor (@sec:piezo-accelerometer). Vorm A heeft een onbeperkte frequentierespons, B is laagdoorlaat en D is banddoorlaat. E en F zijn een tweede-orde hoog- en laagdoorlaat met ondergedempte resonantie.
  ],
  [
    #figure(
      image("assets/L2-stapresponsies.png", width: 4cm),
      caption: [Stapantwoorden (slide 63)],
    ) <fig:L2-stapresponsies>
  ],
)

== Uitgangsimpedantie en excitatie <sec:impedantie>

De sensor en het meetcircuit erachter vormen samen een spanningsdeler of een stroomdeler. Welke van de twee hangt af van wat de sensor levert.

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

De *excitatie* is de externe spanning of stroom die een actieve sensor nodig heeft (@sec:passief-vs-actief). Als de excitatie schommelt, verandert de transferfunctie en meet je fout. Te veel excitatie warmt de sensor op, waardoor hij minder nauwkeurig meet, ook al gaat hij niet stuk. Voor de Pt102 is daarom een meetstroom van $1 "mA"$ aanbevolen (slide 66).

== Veiligheid en bescherming <sec:veiligheid>

=== ATEX <sec:atex>

*ATEX* gaat over het gevaar van een *explosieve atmosfeer* op de werkplek, dus brandbaar gas of stof gemengd met lucht. Een sensor in zo'n omgeving mag geen vonk of hete plek veroorzaken. Gaszones heten 0, 1 en 2, stofzones 20, 21 en 22.

#table(
  columns: (auto, 1fr),
  align: (left, left),
  table.header([*Zone (gas)*], [*Explosieve atmosfeer is ...*]),
  [Zone 0], [continu, lang of vaak aanwezig],
  [Zone 1], [waarschijnlijk bij normale werking],
  [Zone 2], [onwaarschijnlijk bij normale werking, en dan maar kort],
)

*Groep I* is materieel voor mijnen, met de categorieën M1 en M2 (EPL Ma en Mb). *Groep II* is materieel voor alle andere plaatsen bovengronds. De categorie en het beschermingsniveau EPL (Equipment Protection Level) bepalen in welke zones een toestel van groep II mag staan, met G voor gas, damp of nevel en D voor stof (dust).

#table(
  columns: (auto, auto, auto),
  table.header([*Categorie*], [*EPL*], [*Toegelaten zones*]),
  [II 1G], [Ga], [0, 1, 2],
  [II 2G], [Gb], [1, 2],
  [II 3G], [Gc], [2],
  [II 1D], [Da], [20, 21, 22],
  [II 2D], [Db], [21, 22],
  [II 3D], [Dc], [22],
)

Op een ATEX-gekeurde sensor staat een code, bijvoorbeeld `II 1 GD, Ex ia IIC T4 Ga`. Het deel `Ex ia` geeft het type bescherming, hier intrinsieke veiligheid. Andere types zijn `eb` (verhoogde veiligheid), `mb` (ingieten) en `tb` (bescherming door de behuizing). De *gasgroep* is IIA (propaan), IIB (ethyleen) of IIC (waterstof en acetyleen, het gevaarlijkst). Voor stof duidt IIIC op vezels en op niet-geleidend en geleidend stof.

De *temperatuurklasse* is de maximale oppervlaktetemperatuur van het toestel. Die moet onder de ontstekingstemperatuur van het gas blijven.

#table(
  columns: 7,
  table.header([*Klasse*], [*T1*], [*T2*], [*T3*], [*T4*], [*T5*], [*T6*]),
  [Max. °C], [450], [300], [200], [135], [100], [85],
)

=== IP-code <sec:ip>

Een *IP-code* (Ingress Protection) geeft aan hoe goed een behuizing beschermt tegen indringen van stof en water. Het eerste cijfer (0--6) gaat over vaste deeltjes en stof, het tweede (0--8) over water. *IP65* is stofdicht en bestand tegen waterstralen.

#table(
  columns: (auto, 1fr, 1fr),
  table.header([*Cijfer*], [*1#super[e]: vaste deeltjes*], [*2#super[e]: water*]),
  [1], [groter dan 50 mm], [verticaal druppelend water],
  [2], [groter dan 12,5 mm], [druppelend water bij schuine stand],
  [3], [groter dan 2,5 mm], [sproeiwater],
  [4], [groter dan 1 mm], [spatwater uit elke richting],
  [5], [gedeeltelijk stofvrij], [waterstralen],
  [6], [volledig stofdicht], [krachtige waterstralen],
  [7], [---], [onderdompeling tot 1 m (30 min)],
  [8], [---], [onderdompeling dieper dan 1 m],
)

=== SIL <sec:sil>

#concept(title: "Safety Integrity Level (SIL)")[
  *SIL* is een relatieve maat voor de betrouwbaarheid van een geautomatiseerde veiligheidsfunctie. Het is *geen* eigenschap van één sensor, maar van de volledige veiligheidsfunctie (SIF, Safety Instrumented Function), dus van sensor, logica en actuator samen.
]

SIL wordt uitgedrukt met de *PFD* (Probability of Failure on Demand). Dat is de kans dat de veiligheidsfunctie faalt op het moment dat ze nodig is.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  table(
    columns: (auto, auto, auto),
    align: (center, center, left),
    table.header([*SIL*], [*PFD#sub[avg]*], [*Kans op falen*]),
    [1], [$10^(-1)$ -- $10^(-2)$], [1 op 10 tot 100],
    [2], [$10^(-2)$ -- $10^(-3)$], [1 op 100 tot 1000],
    [3], [$10^(-3)$ -- $10^(-4)$], [1 op 1000 tot 10 000],
    [4], [$10^(-4)$ -- $10^(-5)$], [1 op 10 000 tot 100 000],
  ),
  figure(
    image("assets/L2-sil.png", width: 100%),
    caption: [SIL-niveaus en typische toepassingen, van gebouwverlichting (SIL 1) tot kerncentrales (SIL 4) (slide 73)],
    label: <fig:L2-sil>,
  ),
)

Meer oefenvragen over dit hoofdstuk staan bij de examenvragen (@ch:examenvragen).
