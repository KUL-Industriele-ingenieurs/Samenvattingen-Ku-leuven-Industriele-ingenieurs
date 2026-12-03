#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/13.force.pdf | Samenvatting DAQ p.28-29, p.49-54 | examenvragen 2016, 2017, 23-24, 25-26 | oefenvraag E21

= Kracht- en torsiesensoren <ch:kracht>

== Meetprincipes <sec:kracht-principes>

#concept(title: "Kracht meten")[
  Een kracht wordt indirect gemeten: ze wordt omgezet in een grootheid die uitleesbaar is. Er zijn vier manieren. De belangrijkste is een kracht die een elastisch element vervormt.
]

- *Balanceren:* de kracht in evenwicht brengen met een bekende massa, $F = m g$.
- *Versnelling:* de versnelling van een bekende massa meten, $F = m a$.
- *Druk:* de kracht over een oppervlak verdelen en de druk meten (hydraulische of pneumatische load cell), $F arrow P arrow V$.
- *Elasticiteit:* de vervorming van een elastisch element meten, $F arrow epsilon arrow V$.

#figure(
  image("assets/L13-hydraulisch-lvdt.png", width: 100%),
  caption: [Kracht via druk (hydraulische en pneumatische load cell) en kracht via een veer met LVDT (slide 3)],
  label: <fig:L13-hydraulisch-lvdt>,
)

Een elastische krachtopnemer is een massa-veer-demping-systeem. De kracht $F$ verplaatst de massa over $x$. Een relatieve verplaatsingstransducer (meestal een rekstrook of een LVDT) leest $x$ uit.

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
- $K = 1 \/ K_s$ --- statische gevoeligheid [m/N]
- $omega_n = sqrt(K_s \/ M)$ --- ongedempte eigenpulsatie [rad/s]
- $zeta = B \/ (2 sqrt(K_s M))$ --- dempingscoëfficiënt [--]
- $K_s$ --- veerstijfheid [N/m], $M$ --- massa [kg], $B$ --- demping [N s/m]

Hoe meer demping, hoe lager de resonantiepiek. De bodediagram-analyse staat in @sec:seismisch-model.

== Force transducers <sec:force-transducers>

=== Load cell op trek of druk <sec:loadcell-trek>

Een load cell op trek of druk is een metalen staaf of zuil met vier rekstroken in een volle brug. Twee strookjes (1 en 3) liggen in de rekrichting. Twee (2 en 4) liggen er dwars op en verkorten met $-nu epsilon$.

#grid(
  columns: (1fr, 1.2fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-loadcell.png", width: 80%),
    caption: [Load cell met rekstroken 1 tot 4 en de bijhorende brug (slide 5)],
    label: <fig:L13-loadcell>,
  ),
  [
    Met $R_1 = R_3 = R + Delta R$ en $R_2 = R_4 = R - nu Delta R$ geeft de brugformule
    $ V_o / V_("ex") = (R + Delta R) / (2 R + Delta R (1 - nu)) - (R - nu Delta R) / (2 R + Delta R (1 - nu)) approx (Delta R (1 + nu)) / (2 R) $
    De noemer mag worden vereenvoudigd, want $2 R >> Delta R (1 - nu)$.
  ],
)

Met $Delta R \/ R = "GF" epsilon$ en $epsilon = sigma \/ E = F \/ (A E)$ volgt de gevoeligheid.

#frm(
  "Gevoeligheid van een load cell op trek of druk",
  $S = V_o / F = "GF" (V_("ex") (1 + nu)) / (2 A E)$,
  [Een dikke staaf (grote $A$) geeft een lage gevoeligheid maar een hoge maximale last.],
)

met:
- $S$ --- gevoeligheid [V/N]
- $"GF"$ --- gage factor [--]
- $V_("ex")$ --- excitatiespanning van de brug [V]
- $nu$ --- constante van Poisson [--]
- $A$ --- doorsnede van de staaf [m$""^2$]
- $E$ --- elasticiteitsmodulus [Pa]

#voorbeeld(title: "Staalstaaf van 1 cm bij 1 cm")[
  Gegeven: breedte en diepte $1 "cm"$, staal met $E = 200 "GPa"$ en $nu = 0.3$, vier actieve strookjes met $"GF" = 2$, $V_("ex") = 10 "V"$.

  De kracht $F$ geeft op de doorsnede $A = b h$ de rek $epsilon = F \/ (A E)$. Twee strookjes meten $epsilon$ en twee meten dwars $-nu epsilon$, dus:
  $ S = V_o / F = ("GF" dot V_"ex" (1 + nu)) / (2 b h E) $
  Invullen:
  $ S = (2 dot 10 dot 1.3) / (2 dot 10^(-4) dot 200 dot 10^9) = 6.5 dot 10^(-7) "V/N" = 650 "nV/N" $

  Bij $1000 "kg"$ ($10 thin 000 "N"$) is de uitgang $6.5 "mV"$. Dat ligt boven de ruis, maar het signaal moet wel versterkt worden. De maximale rek is $2 "mm/m"$, dus de maximale last is $F_("max") = E A epsilon_("max") = 200 dot 10^9 dot 10^(-4) dot 2 dot 10^(-3) = 40 "kN"$. Deze opstelling heeft dus een lage gevoeligheid maar een hoge maximale last.
]

*Temperatuureffecten.* Vijf oorzaken geven fouten bij een load cell:
- *Weerstand van de strookjes zelf:* een brug in de juiste schakeling compenseert dit (@sec:temperatuurcompensatie). Met één strook gebruik je een dummy-strook in dezelfde arm, op een stuk gelijkaardig materiaal dat dezelfde temperatuur volgt maar niet vervormt.
- *Gage factor:* die hangt van de temperatuur af. Bij typisch $0.01 %"/K"$ is het effect klein.
- *Elasticiteitsmodulus:* die daalt voor staal met ongeveer $0.02 %"/K"$. Bij experimentele spanningsanalyse wordt dat effect genegeerd. Een precisieopnemer compenseert het met weerstanden of rekenkundig.
- *Zelfopwarming:* de excitatie verwarmt het strookje boven het meetlichaam. Geleidt het meetlichaam slecht, dan krijg je een temperatuurverschil.
- *Kleefstofkruip:* bij hogere temperatuur wordt de lijm zacht en draagt ze de rek niet meer volledig over. Dat werkt als een lagere gage factor. De temperatuurgrens van de lijm moet in acht worden genomen.

Een rekenkundige correctie combineert de gemeten rek met een temperatuurmeting: $epsilon_("corr") = f(epsilon_("meas"), T)$.

=== Load cell op buiging <sec:loadcell-buiging>

Een load cell op buiging is een ingeklemde balk met strookjes boven (trek) en onder (druk). De kracht $F$ geeft op de plaats van de strookjes het moment $F L$, met $L$ de afstand van de strookjes tot de kracht. Het stappenplan van kracht naar $V_o$, de formules en de examenvragen staan in @sec:loadcell-oefening.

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

De drie andere doorsneden uit @fig:L13-weerstandsmoment zijn de holle rechthoek $(1 \/ 6) b (h_2^3 - h_1^3) \/ h_2$, de ronde as $pi d^3 \/ 32$ en de buis $(pi \/ 32) (d_2^4 - d_1^4) \/ d_2$.

Vier actieve strookjes vormen een volle brug, twee een halve brug.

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

Een veer met een LVDT zet kracht om in een verplaatsing. De kracht drukt de veer in over $x = F \/ k$ en de LVDT meet $x$ (@sec:lvdt-werking). Een LVDT heeft weinig wrijving, dus weinig slijtage.

#figure(
  image("assets/L13-lvdt-kracht.png", width: 9cm),
  caption: [Krachtopnemer met LVDT en een schroefvormige veer (helical flexure) (slide 29)],
  label: <fig:L13-lvdt-kracht>,
)

=== Dubbele balk en S-balk <sec:force-dubbele-balk>

Een load cell met een dubbele buigbalk heeft vier strookjes in een brug: 1 en 2 links, 3 en 4 rechts. Zo zijn commerciële weegcellen gebouwd. Een *S-balk* werkt volgens hetzelfde principe en haalt hogere lasten.

#figure(
  image("assets/L13-dubbele-balk.png", width: 10cm),
  caption: [Weegcel met dubbele buigbalk: strookjes 1 en 2 en 3 en 4 en de brug (slide 25)],
  label: <fig:L13-dubbele-balk>,
)

=== Piëzo-elektrische krachtopnemer <sec:force-piezo>

Een piëzo-elektrische krachtopnemer klemt piëzo-elektrische schijven onder voorspanning tussen een basis en een behuizing. De kracht geeft op de schijven een lading af (@sec:piezo-effect). De voorspanning wordt ingesteld met een schroef.

#figure(
  image("assets/L13-piezo-kracht.png", width: 8cm),
  caption: [Piëzo-elektrische krachtopnemer met schijven, geleidingspen en voorspanningsschroef (slide 31)],
  label: <fig:L13-piezo-kracht>,
)

Deze sensor meet alleen een veranderende kracht, zoals een klap. Het kristal is een *passieve* ladingsbron en vormt met de versterkeringang een hoogdoorlaatfilter (@sec:piezo-circuit).

#examenvraag("23-24 vraag 3, 25-26 vraag 16, voorbeeldexamen 2024", [Een piëzo-elektrische krachtsensor ...],
  opties: (
    [kan enkel een kracht opmeten via het Coriolis-effect],
    [kan enkel dynamische krachten opmeten, dus geen statische zoals de zwaartekracht],
    [heeft een seismische massa nodig om een statische kracht te meten],
    [kan alle inwerkende krachten meten behalve de zwaartekracht],
  ),
  juist: "B",
)[De ingangsweerstand $R$ over de capaciteit $C_T$ vormt een hoogdoorlaat, dus onder $f_0$ lekt de lading weg. 
  - *A* is fout, Coriolis hoort bij de gyroscoop.
  - *C* is fout, een massa verandert niets aan het wegvloeien van de lading.
  - *D* is fout, elke constante kracht verdwijnt uit het signaal, niet alleen de zwaartekracht.]

Typische bereiken lopen van $1000 "N"$ trek en $5000 "N"$ druk tot $4000 "N"$ trek en $16 thin 000 "N"$ druk, met een nauwkeurigheid van $1 %$ en een maximale frequentie van $10 "kHz"$ tot $300 "kHz"$. De gevoeligheid voor kruisassen is te groot (tot $10 %$).

=== Impedance head <sec:impedance-head>

Een impedance head meet in één behuizing de kracht en de versnelling aan hetzelfde punt. Met beide bepaal je de mechanische impedantie $Z = "kracht"/"snelheid"$. De snelheid volgt uit de versnelling door te integreren.

#figure(
  image("assets/L13-impedance-head.png", width: 8cm),
  caption: [Impedance head: een schijf onder de massa meet versnelling, een schijf aan de aangedreven zijde meet kracht (slide 33)],
  label: <fig:L13-impedance-head>,
)

De uitgang voor versnelling en die voor kracht zijn aparte aansluitingen. Typische gevoeligheden zijn $3 "pC" \/ ("m/s"^2)$ voor de versnelling en $370 "pC/N"$ voor de kracht, met een frequentiebereik van $1 "Hz"$ tot $6 "kHz"$.

=== Force sensitive resistor <sec:fsr>

Een force sensitive resistor (FSR) is een polymeerlaag waarvan de weerstand daalt wanneer de kracht stijgt. Een geleidende drukker duwt via een elastomeer de halfgeleidende polymeerlaag tegen verweven elektroden. Meer kracht geeft meer contact en dus minder weerstand.

#figure(
  image("assets/L13-fsr.png", width: 11cm),
  caption: [FSR: opbouw met drukker en elektroden, en weerstand in functie van de kracht met verzadiging (slide 35)],
  label: <fig:L13-fsr>,
)

Kenmerken: groot dynamisch bereik van de weerstand, lage kostprijs en lage nauwkeurigheid ($10 %$). De weerstand verzadigt bij grote kracht.

#examenvraag("juni 2016 vraag 8, 2016 (januari) vraag 7", [FSR (figuur 3-15, FSR 402) ...],
  opties: (
    [de uitgangsspanning is lineair met de kracht],
    [de weerstand stijgt met toenemende kracht],
    [de weerstand daalt met stijgende druk],
    [de weerstand is niet lineair],
  ),
  juist: "C",
)[FSR staat hier voor Force Sensitive Resistor en niet voor Full Scale Range. Meer kracht geeft meer contactpunten en dus meer parallelle paden, dus een lagere weerstand (C). B is het omgekeerde. A en D gaan over de lineariteit: het verband is sterk niet-lineair (D is op zich waar), maar C beschrijft de gevraagde eigenschap, de *richting* van de verandering.]

=== Vergelijking <sec:force-vergelijking>

#table(
  columns: (auto, 1fr, auto, 1fr),
  align: (left, left, left, left),
  table.header([*Type*], [*Bereik*], [*Nauwkeurigheid*], [*Opmerking*]),
  [Rekstrook-balk], [$10 "N"$ tot $20 thin 000 "N"$ en meer], [$1 %$], [temperatuurafhankelijkheid $0.005 %$, nulverschuiving $0.01 %$],
  [LVDT], [$0.1 "N"$ tot $5000 "N"$], [$0.2 %$], [temperatuurafhankelijkheid zeer klein],
  [Piëzo-elektrisch], [tot $16 thin 000 "N"$ druk], [$1 %$], [$10 "kHz"$ tot $300 "kHz"$, kruisassen tot $10 %$],
  [FSR], [--], [$10 %$], [goedkoop, groot weerstandsbereik],
)

== Torque transducers <sec:torque>

Een torque transducer meet een moment om een as met rekstroken in een Wheatstonebrug (@sec:brugtypes). Er zijn twee uitvoeringen.

*Draaiarm met balkjes.* Een draaiarm op de as zet het moment om in een kracht op balkjes. Op die balkjes zitten de strookjes R1 tot R4.

#figure(
  image("assets/L13-torque-balk.png", width: 10cm),
  caption: [Torque transducer met draaiarm, as en strookjes R1 tot R4 op het chassis (slide 37)],
  label: <fig:L13-torque-balk>,
)

*Strookjes onder 45° op de as.* Vier strookjes liggen onder $45 degree$ met de aslijn, strookjes 1 en 3 op de ene diagonaal en 2 en 4 op de andere. Ze vormen een volle brug.

#figure(
  image("assets/L13-torque-45.png", width: 11cm),
  caption: [Strookjes onder $45 degree$ op een as: de vier strookjes liggen op twee diagonalen (slide 38)],
  label: <fig:L13-torque-45>,
)

Een *rozet* zet strookjes onder $45 degree$ samen op één drager, met drie of met twee elementen. Een rozet vervangt losse strookjes om de nauwkeurigheid te verhogen en hysterese te verminderen.

#figure(
  image("assets/L13-rosette.png", width: 6.0cm),
  caption: [Rozetten onder $45 degree$ met drie en met twee elementen (slide 39)],
  label: <fig:L13-rosette>,
)

Bij de load cell op een ronde as (25-26 vraag 26) is de brug als volgt opgebouwd. Twee van de vier strookjes liggen op de neutrale lijn en rekken niet, dus de brug is een halve brug. De uitwerking staat in @sec:loadcell-oefening.
