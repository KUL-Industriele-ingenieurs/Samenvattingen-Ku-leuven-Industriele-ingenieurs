#import "../../../school-template.typ": *

= Material property charts <ch:charts>

== Combinations of properties <sec:combinaties>

Je kent nu de families en hun eigenschappen (@ch:eigenschappen), maar je kiest zelden op één eigenschap. Meestal telt een *combinatie van eigenschappen*:
- *Bodemplaat van een racewagen*: ze moet licht zijn en mag niet veel doorbuigen, dus tellen $rho$ en $E$.
- *Heat exchanger*: het materiaal moet warmte goed geleiden en niet corroderen, dus tellen $lambda$ en corrosion resistance.
- *Spring*: ze mag niet vloeien of breken, dus tellen strength en toughness.

Daarom heb je een grafiek nodig die twee eigenschappen tegelijk toont.

== Bar charts and property charts <sec:bar-property>

Een *bar chart* toont één eigenschap per materiaal, gegroepeerd per familie (zie @sec:e-modulus). Een *material property chart* of *Ashby chart* zet twee eigenschappen tegen elkaar uit. Elke familie vormt daarin een gekleurd ovaal (@fig:e-rho).

#figure(
  image("assets/Modulus-density-chart.png", width: 9cm),
  caption: [Ashby chart van de Young's modulus $E$ tegenover de density $rho$.],
  label: <fig:e-rho>,
)

Beide assen zijn logaritmisch, om twee redenen:
- De eigenschappen lopen over veel grootteordes. Op lineaire assen worden de ovalen zo uitgerekt dat je ze niet meer herkent.
- Een machtsfunctie wordt op log-log-assen een *rechte*. Neem bv. alle materialen waarvoor $E^(1\/3) slash rho$ gelijk is aan een constante $c$:

$ E^(1\/3) / rho = c quad => quad log E = 3 log rho + 3 log c $

Dat is een rechte met helling 3. Een andere $c$ verschuift de rechte, maar verandert de helling niet. Die eigenschap gebruik je in de rankingstap (@sec:grafisch).

#examenbox[Teken je zelf een chart, schrijf dan op de assen 1, 10, 100, ... Zo is duidelijk dat ze logaritmisch zijn.]

== Modulus–density chart <sec:modulus-dichtheid>

Deze chart gebruik je als een onderdeel stijf genoeg moet zijn en zo licht mogelijk. In @fig:e-rho-detail zijn de witte ovalen de subklassen binnen een familie. Rechtsonder staan drie *guidelines for minimum mass design*. Materialen op eenzelfde guideline geven een even licht onderdeel bij dezelfde stiffness. Welke guideline je nodig hebt, hangt af van de vorm en de belasting (@sec:mi):
- *tie* (trekstang): $E slash rho$, helling 1
- *beam* (balk in buiging): $E^(1\/2) slash rho$, helling 2
- *plate* (plaat in buiging): $E^(1\/3) slash rho$, helling 3

Hoe verder je de lijn naar *linksboven* verschuift, hoe lichter het onderdeel, want daar is $E$ hoog en $rho$ laag.

#figure(
  image("assets/Modulus-density-chart-detail.png", width: 12cm),
  caption: [Modulus–density chart met subklassen en guidelines for minimum mass design. De andere stippellijnen verbinden materialen met dezelfde longitudinal wave speed $sqrt(E slash rho)$, de geluidssnelheid in het materiaal.],
  label: <fig:e-rho-detail>,
)

Waar een familie ligt, volgt uit @sec:matrix: $rho$ komt van het atomic weight en de packing, $E$ van de bond stiffness en de bond density.

== Manipulating properties <sec:manipuleren>

Ligt geen enkel materiaal waar je het nodig hebt, dan kun je $E$ en $rho$ op drie manieren veranderen:
- *Composition*: je kiest andere atomen en dus andere bonds en een andere packing.
- *Microstructure*: je verandert hoe de atomen of ketens geordend zijn, bv. de verhouding amorphous/crystalline.
- *Architecture*: je combineert materialen tot een hybrid, bv. een composite of een foam.

=== Composition and microstructure

Bij *crystalline materials* (metals en ceramics) telt vooral de composition: metallic bonds tegenover ionic en covalent bonds. Hun subklassen zijn kleine ovalen op de chart, omdat $E$ en $rho$ er amper afhangen van de microstructure.

Bij *polymers en elastomers* tellen beide. De atomen in een keten zitten vast met sterke covalent bonds, maar tussen de ketens zitten enkel zwakke hydrogen bonds. Crosslinks verbinden de ketens wel sterk, en een hogere crystallinity pakt ze dichter op elkaar.

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  align: bottom,
  figure(image("assets/Samenstelling-kristal.png", width: 75%), caption: [Crystalline materiaal (MgO).]),
  figure(image("assets/Samenstelling-polymeerbindingen.png", width: 100%), caption: [Polymer: covalent ketens, hydrogen bonds en een crosslink.]),
)
#figure(image("assets/Samenstelling-amorf-kristallijn.png", width: 6.5cm), caption: [Microstructure van een polymer: amorphous zones en crystallites.])

=== Architecture: composites

Een *composite* is een "solid–solid hybrid" van vezels in een matrix. Zijn modulus ligt tussen een boven- en een ondergrens (@fig:composieten). De bovengrens $E_u$ haal je als je trekt in de richting van de vezels, de ondergrens $E_l$ als je er loodrecht op trekt.

#figure(
  image("assets/Chart-composieten.png", width: 8cm),
  caption: [Een composite ligt tussen de matrix en de versterking, in het gebied tussen $E_l$ en $E_u$.],
  label: <fig:composieten>,
)

#frm(
  "Grenzen voor de modulus van een composite",
  $E_u = f E_f + (1 - f) E_m quad quad E_l = (f / E_f + (1 - f) / E_m)^(-1)$,
  [met: $E_u$, $E_l$ = boven- en ondergrens [GPa], $f$ = volumefractie vezels [-], $E_f$ = modulus van de vezels [GPa], $E_m$ = modulus van de matrix [GPa]],
)

=== Architecture: foams

Een *foam* is een "solid–air hybrid". De lucht verlaagt de density, maar de modulus daalt nog sneller, omdat de dunne celwanden buigen:

#frm(
  "Modulus van een foam",
  $tilde(E)_"foam" / E_"solid" = (tilde(rho)_"foam" / rho_"solid")^2$,
  [met: $tilde(E)_"foam"$, $E_"solid"$ = modulus van de foam en van het volle materiaal [GPa], $tilde(rho)_"foam"$, $rho_"solid"$ = density van de foam en van het volle materiaal [kg/m³]],
)

Een foam met een 10 keer lagere density heeft dus een 100 keer lagere modulus (@fig:schuimen).

#figure(
  image("assets/Chart-schuimen.png", width: 8cm),
  caption: [Van solid polymer naar foam: factor 10 in $rho$, factor 100 in $E$.],
  label: <fig:schuimen>,
)

=== Overview

@fig:manipuleren toont waar je met elke manier uitkomt. Composites liggen boven de polymers, foams linksonder. *Natural materials* zoals hout gebruiken composition, microstructure én architecture.

#figure(
  image("assets/Chart-samenstelling-microstructuur-architectuur.png", width: 12cm),
  caption: [Composition, microstructure en architecture bepalen samen waar een materiaal ligt.],
  label: <fig:manipuleren>,
)

== Other property charts <sec:andere-charts>

Voor andere ontwerpvragen bestaan er andere charts. Je leest ze op dezelfde manier: zoek welke eigenschappen tellen, en kijk naar welke hoek van de chart je moet.

=== Strength and stiffness

De *strength–density chart* (@fig:chart-sterkte) gebruik je als een onderdeel sterk en licht moet zijn. De hoogste strength per massa vind je door een lijn $sigma_f slash rho$ (helling 1) naar linksboven te schuiven. Dan blijven CFRP en technical ceramics over. Let op wat $sigma_f$ per familie betekent (@sec:sterkte).

De *modulus–strength chart* (@fig:chart-e-sterkte) heeft contouren met een constante $sigma_f slash E$. Dat is de rek waarbij het materiaal vloeit of breekt. *Elastic hinges* moeten ver buigen zonder schade en vragen dus een hoge $sigma_f slash E$. *Springs* moeten veel elastische energie opslaan. Per volume is die $U_max approx 1/2 sigma_max^2 slash E$ (@sec:mech-andere), en de spanning mag hoogstens $sigma_f$ zijn. Ze vragen dus een hoge $sigma_f^2 slash E$.

#figure(image("assets/Chart-sterkte-dichtheid.png", width: 13cm), caption: [Strength–density chart.], label: <fig:chart-sterkte>)
#figure(image("assets/Chart-modulus-sterkte.png", width: 13cm), caption: [Modulus–strength chart.], label: <fig:chart-e-sterkte>)

De *specific modulus–specific strength chart* (@fig:chart-specifiek) deelt beide eigenschappen door de density: $E slash rho$ tegenover $sigma_f slash rho$. Rechtsboven vind je dus een hoge stiffness én een hoge strength per kg. Daarom gebruikt de luchtvaart CFRP.

#figure(image("assets/Chart-specifiek.png", width: 9.5cm), caption: [Specific modulus–specific strength chart.], label: <fig:chart-specifiek>)

=== Fracture and damping

De *fracture toughness–modulus chart* (@fig:chart-k-e) heeft contouren met een constante toughness $G_(1c) approx K_(1c)^2 slash E$. De factor $1 + nu$ uit @sec:mech-andere valt hier weg: de Poisson's ratio $nu$ ligt meestal tussen 0 en 0,5, en dat verschil zie je amper op logaritmische assen. Polymers en technical ceramics hebben een vergelijkbare $K_(1c)$. Toch kost een scheur in een polymer veel meer energie, omdat $E$ er veel lager is en $G_(1c)$ dus hoger.

De *fracture toughness–strength chart* (@fig:chart-k-sterkte) toont of een materiaal eerst vloeit of eerst breekt. De contouren geven de grootte $d_y$ van de plastische zone aan de scheurtip:

$ d_y = K_(1c)^2 / (pi sigma_f^2) $

Linksboven is $d_y$ groot en vloeit het materiaal vóór het breekt (*yield before fracture*). Rechtsonder is $d_y$ klein en breekt het eerst (*fracture before yield*).

#figure(image("assets/Chart-K1c-E.png", width: 13cm), caption: [Fracture toughness–modulus chart.], label: <fig:chart-k-e>)
#figure(image("assets/Chart-K1c-sterkte.png", width: 13cm), caption: [Fracture toughness–strength chart.], label: <fig:chart-k-sterkte>)

De *loss coefficient–modulus chart* (@fig:chart-verlies) toont de demping $eta$. Die daalt ruwweg als $E$ stijgt. Elastomers dempen trillingen dus het best, technical ceramics het slechtst.

#figure(image("assets/Chart-verlies-E.png", width: 9.5cm), caption: [Loss coefficient–modulus chart.], label: <fig:chart-verlies>)

=== Thermal and electrical properties

In de *thermal conductivity–electrical resistivity chart* (@fig:chart-lambda-rhoe) liggen metals op één lijn. Volgens de *Wiedemann–Franz relation* geldt voor hen $lambda prop 1 slash rho_e$: wie goed warmte geleidt, geleidt ook goed stroom. Zoek je een materiaal dat warmte wel geleidt en stroom niet, bv. voor de koeling van een chip, dan kom je bij technical ceramics zoals aluminium nitride.

De *thermal conductivity–thermal diffusivity chart* (@fig:chart-lambda-a) zet steady state ($lambda$) tegenover veranderende temperaturen ($a$). Uit $a = lambda slash (rho c_p)$ volgt $lambda = (rho c_p) a$. Elke contour heeft dus een constante $rho c_p$, de warmte die 1 m³ opneemt per kelvin. Foams nemen per volume het minst op.

#figure(image("assets/Chart-lambda-rhoe.png", width: 13cm), caption: [Thermal conductivity–electrical resistivity chart.], label: <fig:chart-lambda-rhoe>)
#figure(image("assets/Chart-lambda-a.png", width: 13cm), caption: [Thermal conductivity–thermal diffusivity chart.], label: <fig:chart-lambda-a>)

De *thermal expansion–thermal conductivity chart* (@fig:chart-alpha) gebruik je als een onderdeel bij opwarming zijn vorm moet houden. Je zoekt dan rechtsonder: een kleine $alpha = 1/l (dif l)/(dif T)$ geeft weinig uitzetting, en een grote $lambda$ houdt de temperatuur gelijkmatig.

De *maximum service temperature* staat in een bar chart (@fig:chart-tmax), omdat het om één eigenschap gaat. Polymers blijven onder 300 °C, terwijl silicon carbide meer dan 1400 °C aankan.

#figure(image("assets/Chart-alpha-lambda.png", width: 13cm), caption: [Thermal expansion–thermal conductivity chart.], label: <fig:chart-alpha>)
#figure(image("assets/Chart-Tmax.png", width: 13cm), caption: [Maximum service temperature.], label: <fig:chart-tmax>)

=== Friction and wear

Twee oppervlakken raken elkaar enkel op de toppen van hun ruwheid. De echte contactoppervlakte $A_t$ is dus veel kleiner dan de nominale $A_n$ (@fig:ruwheid). Hoe harder het materiaal, hoe meer contactdruk die toppen verdragen:

$ P_max = C H $

met $P_max$ de maximale contactdruk [Pa], $C$ een constante [-] en $H$ de hardness [Pa].

#figure(
  image("assets/Wrijving-ruwheid.png", width: 6cm),
  caption: [Echte contactoppervlakte $A_t$ tegenover de nominale $A_n$. De pijl $W$ is hier de normaalkracht $F_n$, niet de wear rate.],
  label: <fig:ruwheid>,
)

De *wear rate–hardness chart* (@fig:chart-slijtage) zet daarom de Archard constant $k_a$ uit tegenover $H$. Een lage $k_a$ betekent weinig slijtage. Technical ceramics liggen rechtsonder: ze zijn hard en slijten weinig.

#figure(image("assets/Chart-slijtage-hardheid.png", width: 9.5cm), caption: [Wear rate–hardness chart.], label: <fig:chart-slijtage>)

=== Cost

De prijs staat in twee bar charts: per kg (@fig:chart-kost-kg) en per volume (@fig:chart-kost-volume). De volgorde verschilt door de density. Titanium alloys kosten bv. meer per kg dan tungsten alloys, maar per m³ is tungsten duurder omdat het veel zwaarder is.

#figure(image("assets/Chart-kost-kg.png", width: 12cm), caption: [Price per unit weight.], label: <fig:chart-kost-kg>)
#figure(image("assets/Chart-kost-volume.png", width: 12cm), caption: [Price per unit volume.], label: <fig:chart-kost-volume>)

Een chart toont waar de materialen liggen, maar niet welke eigenschappen jouw onderdeel nodig heeft. Dat leid je af uit de ontwerpeisen, met de strategie uit @ch:basis.
