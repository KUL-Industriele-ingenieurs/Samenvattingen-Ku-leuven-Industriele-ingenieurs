#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/13.force.pdf | Samenvatting DAQ p.28-29, p.49-54 | examenvragen 2016, 2017, 23-24, 25-26 | oefenvraag E21

= Kracht- en torsiesensoren <ch:kracht>

== Meetprincipes <sec:kracht-principes>

Een kracht $F$ meet je indirect, door ze om te zetten in een grootheid die je wel kunt uitlezen. Meestal laat men de kracht een elastisch element vervormen, omdat je die vervorming eenvoudig omzet in een spanning $V$.

#table(
  columns: (auto, 1fr, auto),
  align: (left, left, left),
  table.header([*Principe*], [*Werking*], [*Keten*]),
  [balanceren], [de kracht in evenwicht brengen met de zwaartekracht op een bekende massa $m$], [$F = m g$],
  [versnelling], [de versnelling $a$ meten die de kracht aan een bekende massa geeft], [$F = m a$],
  [druk], [de kracht op een oppervlak zetten en de druk $P$ meten (hydraulische of pneumatische load cell)], [$F arrow P arrow V$],
  [elasticiteit], [de verplaatsing of rek $epsilon$ van een elastisch element meten], [$F arrow epsilon arrow V$],
)

#figure(
  image("assets/L13-hydraulisch-lvdt.png", width: 100%),
  caption: [Kracht via druk (hydraulische en pneumatische load cell) en kracht via een veer met LVDT (slide 3)],
  label: <fig:L13-hydraulisch-lvdt>,
)

Een elastische krachtopnemer gedraagt zich als een massa-veer-demping-systeem. De kracht $F$ verplaatst de massa $M$ over een afstand $x$. Een relatieve verplaatsingstransducer, meestal een rekstrook of een LVDT (Linear Variable Differential Transformer), leest $x$ uit. Omdat de massa traag is en de demping $B$ energie opneemt, hangt de verhouding tussen $x$ en $F$ af van de frequentie.

#grid(
  columns: (1fr, 1.3fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-elastisch.png", width: 100%),
    caption: [Elastische krachtopnemer: massa, veer $K_s$, demping $B$ en verplaatsingstransducer (slide 4)],
    label: <fig:L13-elastisch>,
  ),
  [
    #frm(
      "Overdracht kracht naar verplaatsing",
      $(x(j omega)) / (F(j omega)) = K / ((j omega / omega_n)^2 + 2 zeta (j omega) / omega_n + 1)$,
      [Een tweede-orde-systeem, de verplaatsing volgt de kracht tot ongeveer $omega_n$.],
    )
  ],
)

met:
- $x$ --- verplaatsing van de massa [m]
- $F$ --- aangelegde kracht [N]
- $K = 1 \/ K_s$ --- statische gevoeligheid [m/N]
- $omega_n = sqrt(K_s \/ M)$ --- ongedempte eigenpulsatie [rad/s]
- $zeta = B \/ (2 sqrt(K_s M))$ --- dempingscoëfficiënt [-]
- $K_s$ --- veerstijfheid [N/m]
- $M$ --- massa [kg]
- $B$ --- dempingsconstante [N s/m]

Rond de eigenpulsatie $omega_n$ ontstaat een resonantiepiek. Hoe meer demping, hoe lager die piek. Het bodediagram wordt besproken in @sec:seismisch-model.

== Force transducers <sec:force-transducers>

=== Load cell op trek of druk <sec:loadcell-trek>

Een load cell op trek of druk is een metalen staaf of zuil met vier rekstroken in een volle brug (@sec:brugformule). De strookjes 1 en 3 liggen in de lengterichting en meten de rek $epsilon$. De strookjes 2 en 4 liggen er dwars op. Een staaf die langer wordt, wordt ook smaller, dus meten die de dwarsrek $-nu epsilon$. Een verstijving rond de zuil vangt zijdelingse krachten op.

#grid(
  columns: (1fr, 1.2fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-loadcell.png", width: 80%),
    caption: [Load cell met rekstroken 1 tot 4 en de brug met compensatieweerstanden (slide 5)],
    label: <fig:L13-loadcell>,
  ),
  [
    Bij trek stijgt de weerstand van de langse strookjes met $Delta R$ en daalt die van de dwarse met $nu Delta R$:
    $ R_1 = R_3 = R + Delta R \ R_2 = R_4 = R - nu Delta R $
    Gelijke tekens zitten dus in overstaande armen, waardoor alle vier de bijdragen optellen. Bij druk keren alle tekens om.
  ],
)

Vul deze weerstanden in de brugformule van @sec:brugformule in:
$ V_o / V_("ex") = R_3 / (R_2 + R_3) - R_4 / (R_1 + R_4) $
Beide takken hebben dezelfde noemer $2 R + Delta R (1 - nu)$:
$ V_o / V_("ex") = (R + Delta R) / (2 R + Delta R (1 - nu)) - (R - nu Delta R) / (2 R + Delta R (1 - nu)) $
Trek de tellers van elkaar af:
$ V_o / V_("ex") = (Delta R (1 + nu)) / (2 R + Delta R (1 - nu)) $
Omdat $2 R >> Delta R (1 - nu)$, mag de tweede term in de noemer weg:
$ V_o / V_("ex") approx (Delta R) / R dot (1 + nu) / 2 $

De kracht $F$ geeft over de doorsnede $A$ de mechanische spanning $sigma = F \/ A$. De wet van Hooke en de gage factor zetten die om in een weerstandsverandering:
$ epsilon = sigma / E = F / (A E) \ (Delta R) / R = "GF" epsilon = "GF" F / (A E) $
Vul dit in de brugspanning in en deel door $F$. Zo krijg je de gevoeligheid $S$, de uitgangsspanning per newton.

#frm(
  "Gevoeligheid van een load cell op trek of druk",
  $S = V_o / F = "GF" (V_("ex") (1 + nu)) / (2 A E)$,
  [Een dikke staaf (grote $A$) geeft een lage gevoeligheid maar een hoge maximale last.],
)

met:
- $S$ --- gevoeligheid [V/N]
- $"GF"$ --- gage factor [-]
- $V_("ex")$ --- excitatiespanning van de brug [V]
- $nu$ --- constante van Poisson [-]
- $A$ --- doorsnede van de staaf [m#super[2]]
- $E$ --- elasticiteitsmodulus [Pa]

#oefening(title: "Staalstaaf van 1 cm bij 1 cm")[
  *Gegeven:* een stalen staaf met breedte $b = 1 "cm"$, diepte $h = 1 "cm"$, $E = 200 "GPa"$ en $nu = 0.3$. Vier actieve rekstroken met $"GF" = 2$ staan in een volle brug met $V_("ex") = 10 "V"$. De maximale rek is $epsilon_("max") = 2 "mm/m"$.

  *Gevraagd:* de gevoeligheid $S$, de uitgangsspanning $V_o$ bij $1000 "kg"$ en de maximale last $F_("max")$.

  *Oplossing:*

  De doorsnede is $A = b h$. Twee strookjes meten de langsrek en twee de dwarsrek, dus geldt:
  $ S = V_o / F = ("GF" V_("ex") (1 + nu)) / (2 b h E) $
  $ S = (2 dot 10 dot (1 + 0.3)) / (2 dot 0.01 dot 0.01 dot 200 dot 10^9) = 6.5 dot 10^(-7) "V/N" = 650 "nV/N" $

  De massa $m$ van $1000 "kg"$ geeft met $g approx 10 "m/s"^2$ de kracht en de uitgang:
  $ F = m g quad quad V_o = S F $
  $ F = 1000 dot 10 = 10^4 "N" quad quad V_o = 650 dot 10^(-9) dot 10^4 = 6.5 "mV" $
  Dit signaal ligt boven de ruis, maar je moet het nog versterken.

  De maximale rek begrenst de last. Uit $epsilon = F \/ (A E)$ volgt:
  $ F_("max") = E b h epsilon_("max") $
  $ F_("max") = 200 dot 10^9 dot 0.01 dot 0.01 dot 2 dot 10^(-3) = 40 "kN" $

  *Kerninzicht:* een dikke staaf op trek of druk heeft een lage gevoeligheid, maar kan een grote last dragen.
]

==== Temperatuureffecten

De temperatuur $T$ verandert de *weerstand $R$ van de strookjes*, ook zonder belasting. Een juist geschakelde brug compenseert dat (@sec:temperatuurcompensatie). Bij één actieve strook zet je een dummy-strook in de plaats van een vaste weerstand in dezelfde tak, dus in een aangrenzende arm. De dummy zit op gelijkaardig materiaal dat dezelfde temperatuur volgt maar niet vervormt, waardoor ook een kwartbrug gecompenseerd is.

Ook de *gage factor* $"GF"$ hangt af van de temperatuur $T$, met typisch $0.01 %"/K"$. Dat effect is klein en kan je rekenkundig corrigeren. De *elasticiteitsmodulus* $E$ van staal daalt met ongeveer $0.02 %"/K"$, waardoor dezelfde kracht $F$ bij hogere temperatuur meer rek $epsilon$ geeft. Bij experimentele spanningsanalyse verwaarloost men dat, maar een precisieopnemer compenseert het.

Die compensatie gebeurt met temperatuurgevoelige weerstanden in de brugschakeling van @fig:L13-loadcell. Een weerstand in serie in één arm corrigeert de onbalans van de brug. Twee weerstanden in de voedingsdraden corrigeren de elasticiteitsmodulus, omdat ze de spanning over de brug mee met de temperatuur aanpassen. Een *rekenkundige correctie* kan ook, met de gemeten rek en een temperatuurmeting als ingang: $epsilon_("corr") = f(epsilon_("meas"), T)$.

De excitatie veroorzaakt *zelfopwarming*, waardoor het strookje warmer wordt dan het meetlichaam. Geleidt het meetlichaam de warmte slecht, dan wordt dat temperatuurverschil groot. Bij hoge temperatuur $T$ ontstaat ook *kleefstofkruip*. De lijm wordt zacht en draagt de rek niet meer volledig over, wat zich gedraagt als een dalende gage factor. Respecteer daarom de temperatuurgrens van de lijm.

=== Load cell op buiging <sec:loadcell-buiging>

Een load cell op buiging is een ingeklemde balk met rekstroken, belast met een kracht $F$ aan het vrije uiteinde. Duwt de kracht het uiteinde omlaag, dan wordt de bovenkant langer (*trek*) en de onderkant korter (*druk*). Een uitgerekte strook wordt smaller, waardoor haar weerstand $R$ stijgt. Een samengedrukte strook wordt dikker, waardoor haar weerstand daalt.

Tussen boven- en onderkant ligt een laag die haar lengte behoudt, de *neutrale lijn* (neutrale as). De rek $epsilon$ groeit met de afstand tot die lijn en is dus het grootst aan het boven- en onderoppervlak. Een strook halverwege de zijkant ligt op de neutrale lijn, rekt niet en werkt als een vaste weerstand.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-balk-4strookjes.png", width: 100%),
    caption: [Ingeklemde balk met strookjes 1 en 3 bovenaan, 2 en 4 onderaan (slide 17)],
    label: <fig:L13-balk-4strookjes>,
  ),
  figure(
    image("assets/L13-weerstandsmoment.png", width: 100%),
    caption: [Weerstandsmoment $Z$ voor vier doorsneden (slide 20)],
    label: <fig:L13-weerstandsmoment>,
  ),
)

De kracht $F$ geeft op de plaats van de strookjes het buigmoment $M_b$. Het weerstandsmoment $Z$ van de doorsnede zet dat moment om in de buigspanning $sigma_b$ aan het oppervlak (afleiding in @sec:loadcell-oefening). De wet van Hooke geeft daarna de rek:
$ M_b = F L \ sigma_b = M_b / Z = (F L) / Z \ epsilon = sigma_b / E = (F L) / (E Z) $
met:
- $M_b$ --- buigmoment op de plaats van de strookjes [N m]
- $L$ --- afstand van de strookjes tot de kracht [m]
- $Z$ --- weerstandsmoment [m#super[3]]
- $sigma_b$ --- buigspanning aan het oppervlak [Pa]
- $E$ --- elasticiteitsmodulus [Pa]

#table(
  columns: (auto, auto),
  align: (left, left),
  table.header([*Doorsnede*], [*Weerstandsmoment $Z$*]),
  [rechthoek, breedte $b$ en hoogte $h$], [$b h^2 \/ 6$],
  [holle rechthoek, binnenhoogte $h_1$ en buitenhoogte $h_2$], [$b (h_2^3 - h_1^3) \/ (6 h_2)$],
  [ronde as, diameter $d$], [$pi d^3 \/ 32$],
  [buis, binnendiameter $d_1$ en buitendiameter $d_2$], [$pi (d_2^4 - d_1^4) \/ (32 d_2)$],
)

Met de strookjes 1 en 3 bovenaan en 2 en 4 onderaan zijn de rekken even groot maar tegengesteld:
$ epsilon_1 = epsilon_3 = + epsilon \ epsilon_2 = epsilon_4 = - epsilon $
Voor een rechthoekige balk is $Z = b h^2 \/ 6$, dus:
$ epsilon = (6 F L) / (E b h^2) \ (Delta R) / R = "GF" epsilon = "GF" (6 F L) / (E b h^2) $

Vier actieve strookjes vormen een volle brug met $V_o = V_("ex") Delta R \/ R$. Twee actieve strookjes, één boven en één onder in dezelfde tak, vormen een halve brug met $V_o = V_("ex") Delta R \/ (2 R)$. Delen door $F$ geeft voor beide de gevoeligheid.

#frm(
  "Gevoeligheid van een balk-load-cell",
  $S_4 = V_o / F = V_("ex") "GF" (6 L) / (E b h^2) \  S_2 = V_("ex") "GF" (3 L) / (E b h^2)$,
  [$S_4$ voor vier actieve strookjes (volle brug), $S_2$ voor twee (halve brug).],
)

met:
- $S_4$, $S_2$ --- gevoeligheid [V/N]
- $L$ --- afstand van de strookjes tot de kracht [m]
- $b$, $h$ --- breedte en hoogte van de balk [m]
- $E$ --- elasticiteitsmodulus [Pa]

#examenvraag("oefenvraag E21", [Een rechthoekige balk op buiging heeft vier rekstrookjes: 1 en 3 bovenaan, 2 en 4 onderaan. Gegeven: $L = 20 "cm"$, $E = 200 "GPa"$, $nu = 0.3$, $h = b = 1 "cm"$, $Z = b h^2 \/ 6$, $"GF" = 2$, $V_("ex") = 5 "V"$. Bereken de gevoeligheid $V_o \/ F$.])[
  Stap 1, welke brug: vier actieve strookjes, twee in trek en twee in druk, met gelijke tekens in overstaande armen. Dat is een volle brug: $V_o \/ V_("ex") = Delta R \/ R$.

  Met $M = F L$ volgen de rek, de weerstandsverandering en de gevoeligheid:
  $ epsilon = sigma / E = (F L) / (Z E) quad quad (Delta R) / R = "GF" dot epsilon quad quad S = V_o / F = V_"ex" dot "GF" dot L / (Z E) $

  Stap 2, rek: $Z = 0.01 dot 0.01^2 \/ 6 = 1.667 dot 10^(-7) "m"^3$ en $Z E = 3.33 dot 10^4 "N m"$. Dus $epsilon = F L \/ (Z E) = F dot 0.2 \/ (3.33 dot 10^4) = 6 dot 10^(-6) F$.

  Stap 3, weerstandsverandering en uitgang: $Delta R \/ R = "GF" epsilon = 1.2 dot 10^(-5) F$. Dus $S = V_("ex") dot 1.2 dot 10^(-5) = 60 thin mu"V/N"$.

  De constante van Poisson $nu$ is niet nodig bij buiging: ze is een afleider.
]

=== Load cell met LVDT <sec:force-lvdt>

Een veer zet de kracht $F$ om in een verplaatsing $x$, die een LVDT meet (@sec:lvdt-werking). De verplaatsing is evenredig met de kracht:
$ x = F / K_s $
met:
- $x$ --- indrukking van de veer [m]
- $F$ --- kracht [N]
- $K_s$ --- veerstijfheid [N/m]
Omdat de kern van een LVDT contactloos beweegt, is er weinig wrijving en slijtage.

#figure(
  image("assets/L13-lvdt-kracht.png", width: 9cm),
  caption: [Krachtopnemer met LVDT en een schroefvormige veer (helical flexure) (slide 29)],
  label: <fig:L13-lvdt-kracht>,
)

=== Dubbele balk en S-balk <sec:force-dubbele-balk>

Een load cell met dubbele buigbalk heeft twee strookjes links (1 en 2) en twee rechts (3 en 4), samen in een volle brug. Ze meet krachten in beide richtingen. Veel commerciële weegcellen zijn zo gebouwd, bijvoorbeeld kleine staafvormige cellen van $1$ tot $10 "kg"$ met een uitgang van $0.5 "mV/V"$ (uitgangsspanning per volt excitatie), $0.1 %$ niet-lineariteit en $200 %$ veilige overbelasting. Een *S-balk* werkt ook op buiging en is geschikt voor hogere lasten, wat veel voorkomt in de machinebouw.

#figure(
  image("assets/L13-dubbele-balk.png", width: 10cm),
  caption: [Weegcel met dubbele buigbalk: strookjes 1 tot 4 en de brug (slide 25)],
  label: <fig:L13-dubbele-balk>,
)

Een balk kan ook uit halfgeleidermateriaal bestaan, met p-type rekstroken die in een n-type drager zijn gediffundeerd. Door de hoge gage factor $"GF"$ van de halfgeleider geeft zo'n opnemer een groot signaal.

=== Piëzo-elektrische krachtopnemer <sec:force-piezo>

Een piëzo-elektrische krachtopnemer klemt piëzo-elektrische schijven onder voorspanning tussen een basis en een behuizing. De kracht $F$ geeft op de schijven een lading $Q$ af (@sec:piezo-effect). De voorspanning wordt ingesteld met een schroef.

#figure(
  image("assets/L13-piezo-kracht.png", width: 8cm),
  caption: [Piëzo-elektrische krachtopnemer met schijven, geleidingspen en voorspanningsschroef (slide 31)],
  label: <fig:L13-piezo-kracht>,
)

Deze sensor meet alleen een veranderende kracht $F$, zoals een klap. Het kristal is een *passieve* ladingsbron en vormt met de versterkeringang een hoogdoorlaatfilter, waardoor een constante kracht uit het signaal verdwijnt (@sec:piezo-circuit).

#examenvraag("23-24 vraag 3, 25-26 vraag 16, voorbeeldexamen 2024", [Een piëzo-elektrische krachtsensor ...],
  opties: (
    [kan enkel een kracht opmeten via het Coriolis-effect],
    [kan enkel dynamische krachten opmeten, dus geen statische zoals de zwaartekracht],
    [heeft een seismische massa nodig om een statische kracht te meten],
    [kan alle inwerkende krachten meten behalve de zwaartekracht],
  ),
  juist: "B",
)[De ingangsweerstand $R$ en de capaciteit $C$ van de meetkring vormen een hoogdoorlaatfilter. Onder de afsnijfrequentie lekt de lading $Q$ weg (@sec:piezo-circuit).
  - *A* is fout, Coriolis hoort bij de gyroscoop.
  - *C* is fout, een massa $M$ verandert niets aan het wegvloeien van de lading $Q$.
  - *D* is fout, elke constante kracht $F$ verdwijnt uit het signaal, niet alleen de zwaartekracht.]

De bereiken lopen tot $4000 "N"$ trek en $16 thin 000 "N"$ druk, met $1 %$ nauwkeurigheid en een maximale frequentie van $10$ tot $300 "kHz"$. Een nadeel is de grote gevoeligheid voor krachten dwars op de meetas (cross-axis sensitivity, tot $10 %$).

=== Impedance head <sec:impedance-head>

Een impedance head meet in één behuizing de kracht $F$ en de versnelling $a$ op hetzelfde punt. Door de versnelling te integreren krijg je de snelheid $v$. Daarmee bepaal je de mechanische impedantie $Z$, die zegt hoeveel kracht nodig is voor een bepaalde snelheid:
$ Z = F / v $
met:
- $Z$ --- mechanische impedantie, niet het weerstandsmoment [N s/m]
- $F$ --- kracht [N]
- $v$ --- snelheid [m/s]

#figure(
  image("assets/L13-impedance-head.png", width: 8cm),
  caption: [Impedance head: een schijf onder de massa meet versnelling, een schijf aan de aangedreven zijde meet kracht (slide 33)],
  label: <fig:L13-impedance-head>,
)

De uitgang voor versnelling en die voor kracht zijn aparte aansluitingen. Typische gevoeligheden zijn $3 "pC" \/ ("m/s"^2)$ voor de versnelling en $370 "pC/N"$ voor de kracht, met een frequentiebereik van $1 "Hz"$ tot $6 "kHz"$.

=== Force sensitive resistor <sec:fsr>

Een force sensitive resistor (FSR, niet te verwarren met full scale range) is een sensor met een polymeerlaag waarvan de weerstand $R$ daalt als de kracht $F$ stijgt. Een geleidende drukker duwt via een elastomeer de halfgeleidende polymeerlaag tegen verweven elektroden. Meer kracht geeft meer contact, dus minder weerstand.

#figure(
  image("assets/L13-fsr.png", width: 11cm),
  caption: [FSR: opbouw met drukker en elektroden, en weerstand in functie van de kracht met verzadiging (slide 35)],
  label: <fig:L13-fsr>,
)

Een FSR is goedkoop en haar weerstand verandert over een groot bereik. Het verband met de kracht is niet lineair en de weerstand verzadigt bij grote kracht. De nauwkeurigheid is dan ook laag ($10 %$).

=== Vergelijking <sec:force-vergelijking>

#table(
  columns: (auto, 1fr, auto, 1fr),
  align: (left, left, left, left),
  table.header([*Type*], [*Bereik*], [*Nauwkeurigheid*], [*Opmerking*]),
  [Balk met halfgeleiderrekstroken], [$10 "N"$ tot $20 thin 000 "N"$ en meer], [$1 %$], [temperatuurafhankelijkheid $0.005 %$, nulverschuiving $0.01 %$],
  [LVDT], [$0.1 "N"$ tot $5000 "N"$], [$0.2 %$], [temperatuurafhankelijkheid zeer klein],
  [Piëzo-elektrisch], [tot $16 thin 000 "N"$ druk], [$1 %$], [$10 "kHz"$ tot $300 "kHz"$, kruisassen tot $10 %$],
  [FSR], [--], [$10 %$], [goedkoop, groot weerstandsbereik],
)

== Torque transducers <sec:torque>

Een torque transducer meet het moment om een as met rekstroken in een Wheatstonebrug (@sec:brugtypes).

=== Draaiarm met ongebonden draden

Bij deze uitvoering zijn de draden R1 tot R4 vrij gespannen tussen het vaste chassis en een draaiarm op de as (@sec:unbonded). Het moment verdraait de arm een beetje. Daardoor worden sommige draden langer en andere korter, wat de brug uit evenwicht brengt.

#figure(
  image("assets/L13-torque-balk.png", width: 10cm),
  caption: [Torque transducer met draaiarm, as en ongebonden draden R1 tot R4 naar het chassis (slide 37)],
  label: <fig:L13-torque-balk>,
)

=== Rekstroken onder 45° op een ronde as

Torsie rekt het asoppervlak het sterkst uit onder $45 degree$ met de aslijn. Onder $45 degree$ in de andere richting wordt het even sterk samengedrukt. Daarom kleeft men vier strookjes onder $45 degree$, met 1 en 3 op de ene diagonaal en 2 en 4 op de andere. In een volle brug zitten de strookjes met hetzelfde teken dan in overstaande armen, waardoor alle bijdragen optellen.

#figure(
  image("assets/L13-torque-45.png", width: 11cm),
  caption: [Strookjes onder $45 degree$ op een as: de vier strookjes liggen op twee diagonalen (slide 38)],
  label: <fig:L13-torque-45>,
)

Een *rozet* combineert twee of drie strookjes onder $45 degree$ op één drager. Ze vervangt losse strookjes, wat de nauwkeurigheid verhoogt en de hysterese vermindert. Er bestaan ook opnemers die kracht $F$ en moment samen meten, met bereiken van $plus.minus 1$ tot $plus.minus 20 "kN"$ en $plus.minus 2.5$ tot $plus.minus 200 "Nm"$.

#figure(
  image("assets/L13-rosette.png", width: 6.0cm),
  caption: [Rozetten onder $45 degree$ met drie en met twee elementen (slide 39)],
  label: <fig:L13-rosette>,
)

Meer oefenvragen over kracht- en torsiesensoren staan in @ch:examenvragen.
