#import "../../../school-template.typ": *

= Material property charts <ch:charts>

== Combinations of properties <sec:combinaties>

Je kiest een materiaal zelden op één eigenschap. Meestal telt een *combinatie van eigenschappen*:
- *Bodemplaat van een racewagen*: ze moet licht zijn en mag niet veel doorbuigen, dus tellen $rho$ en $E$.
- *Spring*: ze mag niet vloeien of breken, dus tellen strength en toughness.

Daarom heb je een grafiek nodig die twee eigenschappen tegelijk toont.

== Bar charts and property charts <sec:bar-property>

Een *bar chart* toont één eigenschap per materiaal (zie @sec:e-modulus). Een *material property chart* of *Ashby chart* zet twee eigenschappen tegen elkaar uit (@fig:e-rho). Elk gekleurd ovaal is een familie.

#figure(
  image("assets/Modulus-density-chart.png", width: 9cm),
  caption: [Ashby chart van de Young's modulus $E$ tegenover de density $rho$.],
  label: <fig:e-rho>,
)

Beide assen zijn logaritmisch, om twee redenen:
- *De ovalen blijven herkenbaar.* De eigenschappen lopen over veel grootteordes, dus op lineaire assen zouden de ovalen heel lang uitgerekt worden.
- *Een machtsfunctie wordt een rechte.* Daardoor kun je materialen vergelijken door een lijn te verschuiven.

Neem als voorbeeld alle materialen met dezelfde waarde $c$ voor de combinatie $E^(1\/3) slash rho$. Neem van beide kanten de logaritme en zonder $log E$ af, want $E$ staat op de y-as:

$ E^(1\/3) / rho = c $
$ 1/3 log E - log rho = log c $
$ log E = 3 log rho + 3 log c $

Dat is een rechte $y = a x + b$ met $y = log E$ en $x = log rho$:
- De helling is $a = 3$. De lijn stijgt dus 3 decades in $E$ (factor 1000) per decade in $rho$ (factor 10). De helling 3 komt van de exponent $1\/3$.
- De waarde $c$ zit enkel in $b = 3 log c$. Een grotere $c$ verschuift de lijn dus evenwijdig naar boven.

#examenbox[Teken je zelf een chart, schrijf dan op de assen 1, 10, 100, ... Zo is duidelijk dat ze logaritmisch zijn.]

== Modulus–density chart <sec:modulus-dichtheid>

Deze chart gebruik je als een onderdeel stijf genoeg moet zijn en zo licht mogelijk. In @fig:e-rho-detail zijn de witte ovalen de subklassen binnen een familie. De grootte van een ovaal toont de spreiding van de eigenschappen.

#figure(
  image("assets/Modulus-density-chart-detail.png", width: 12cm),
  caption: [Modulus–density chart met subklassen en guidelines for minimum mass design. De andere stippellijnen verbinden materialen met dezelfde longitudinal wave speed $sqrt(E slash rho)$, de geluidssnelheid in het materiaal.],
  label: <fig:e-rho-detail>,
)

Rechtsonder staan drie *guidelines for minimum mass design*. Materialen op eenzelfde guideline geven een even licht onderdeel bij dezelfde stiffness. Welke je nodig hebt, hangt af van de vorm en de belasting:
- *tie* (trekstang): $E slash rho$, helling 1
- *beam* (balk in buiging): $E^(1\/2) slash rho$, helling 2
- *plate* (plaat in buiging): $E^(1\/3) slash rho$, helling 3

De afleiding staat in @sec:mi.

Zo gebruik je de chart:
+ Kies de guideline die bij je onderdeel past.
+ Verschuif ze evenwijdig naar *linksboven*. Daar is $E$ hoog en $rho$ laag, dus wordt het onderdeel lichter.
+ De materialen die de lijn het laatst raakt, zijn de beste (@sec:grafisch).

Waarom een familie op haar plaats ligt, volgt uit @sec:matrix. De density $rho$ komt van het atomic weight en de packing, de modulus $E$ van de bond stiffness en de bond density.

== Manipulating properties <sec:manipuleren>

Ligt geen enkel materiaal waar je het nodig hebt, dan kun je $E$ en $rho$ op drie manieren veranderen:
- *Composition*: je kiest andere atomen en dus andere bonds en een andere packing.
- *Microstructure*: je verandert hoe de atomen of ketens geordend zijn.
- *Architecture*: je combineert materialen tot een hybrid, bv. een composite of een foam.

=== Composition and microstructure

Bij *crystalline materials* (metals, ceramics) telt vooral de composition (metallic tegenover ionic en covalent bonds), terwijl de microstructure $E$ en $rho$ amper verandert zodat subklassen kleine ovalen blijven. Bij *polymers en elastomers* telt ook de microstructure, omdat de ketens enkel met zwakke hydrogen bonds vastzitten. *Cross-linking* verbindt die ketens met sterke covalent bonds, en *crystallinity* legt ze geordend dichter op elkaar.

=== Architecture: composites

Een *composite* is een "solid–solid hybrid": stijve vezels in een slappe matrix.

#frm(
  "Grenzen voor de modulus van een composite",
  $E_u = f E_f + (1 - f) E_m quad quad E_l = (f / E_f + (1 - f) / E_m)^(-1)$,
  [met: $E_u$, $E_l$ = boven- en ondergrens [GPa], $f$ = volumefractie vezels [-], $E_f$ = modulus van de vezels [GPa], $E_m$ = modulus van de matrix [GPa]],
)

Op de chart ligt elke composite van die twee materialen in het grijze gebied tussen $E_l$ en $E_u$ (@fig:composieten). Met meer vezels (grotere $f$) schuift hij van de matrix naar de versterking.

#figure(
  image("assets/Chart-composieten.png", width: 8cm),
  caption: [Composites van één matrix $m$ en één versterking $r$ (reinforcement, hier de vezels).],
  label: <fig:composieten>,
)

=== Architecture: foams

Een *foam* is een "solid–air hybrid". De lucht verlaagt de density, maar de modulus daalt nog sneller, omdat de dunne celwanden makkelijk buigen:

#frm(
  "Modulus van een foam",
  $tilde(E)_"foam" / E_"solid" = (tilde(rho)_"foam" / rho_"solid")^2$,
  [met: $tilde(E)_"foam"$, $E_"solid"$ = modulus van de foam en van het volle materiaal [GPa], $tilde(rho)_"foam"$, $rho_"solid"$ = density van de foam en van het volle materiaal [kg/m³]],
)

Een foam met een 10 keer lagere density heeft dus een $10^2 = 100$ keer lagere modulus. Door dat kwadraat schuift een foam op de $E$–$rho$-chart langs een rechte met helling 2 naar linksonder (@fig:schuimen).

#figure(
  image("assets/Chart-schuimen.png", width: 8cm),
  caption: [Van solid polymer naar foam: factor 10 in $rho$, factor 100 in $E$.],
  label: <fig:schuimen>,
)

== Other property charts <sec:andere-charts>

Voor andere ontwerpvragen bestaan er andere charts. Je leest ze telkens in dezelfde stappen:
+ Welke twee eigenschappen staan op de assen?
+ Welke combinatie is constant langs de stippellijnen?
+ Naar welke hoek verschuif je de lijn om die combinatie beter te maken?

=== Strength and stiffness

*Strength–density chart* (@fig:chart-sterkte). Ze dient voor een onderdeel dat sterk en licht moet zijn. De hoogste strength per massa vind je door een lijn $sigma_f slash rho$ (helling 1) naar linksboven te schuiven. Dan blijven CFRP en technical ceramics over.

#figure(image("assets/Chart-sterkte-dichtheid.png", width: 13cm), caption: [Strength–density chart.], label: <fig:chart-sterkte>)

*Modulus–strength chart* (@fig:chart-e-sterkte). Ze toont hoe ver een materiaal elastisch kan vervormen. Je zoekt rechtsonder, waar $sigma_f$ hoog is en $E$ laag:
- *Elastic hinges* moeten ver buigen zonder schade, dus wil je een hoge $sigma_f slash E$.
- *Springs* moeten veel elastische energie opslaan, dus wil je een hoge $sigma_f^2 slash E$.

#figure(image("assets/Chart-modulus-sterkte.png", width: 13cm), caption: [Modulus–strength chart.], label: <fig:chart-e-sterkte>)

Op @fig:chart-specifiek staan $E slash rho$ en $sigma_f slash rho$, met rechtsboven hoge stiffness en strength per kg, zoals CFRP.

#figure(image("assets/Chart-specifiek.png", width: 9.5cm), caption: [Specific modulus–specific strength chart.], label: <fig:chart-specifiek>)

=== Fracture and damping

Op @fig:chart-k-e staat $K_(1c)$ tegenover $E$, met $G_(1c) approx K_(1c)^2 slash E$ constant langs stippellijnen en groter linksboven.

#figure(image("assets/Chart-K1c-E.png", width: 10cm), caption: [Fracture toughness–modulus chart.], label: <fig:chart-k-e>)

*Fracture toughness–strength chart* (@fig:chart-k-sterkte). Ze toont of een materiaal eerst vloeit of eerst breekt. Aan de tip van een scheur vervormt een kleine zone plastisch. De stippellijnen geven de grootte $d_y$ van die zone:

$ d_y = K_(1c)^2 / (pi sigma_f^2) $

- *Linksboven* is $d_y$ groot en vloeit het materiaal vóór het breekt (*yield before fracture*). Dat is veiliger, want je ziet het onderdeel eerst vervormen.
- *Rechtsonder* is $d_y$ klein en breekt het materiaal eerst (*fracture before yield*).

#figure(image("assets/Chart-K1c-sterkte.png", width: 13cm), caption: [Fracture toughness–strength chart.], label: <fig:chart-k-sterkte>)

Op @fig:chart-verlies staat $eta$ tegenover $E$, waarbij $eta$ daalt bij hogere $E$, zodat elastomers het best dempen en technical ceramics het slechtst.

#figure(image("assets/Chart-verlies-E.png", width: 9.5cm), caption: [Loss coefficient–modulus chart.], label: <fig:chart-verlies>)

=== Thermal and electrical properties

Op @fig:chart-lambda-rhoe staat $lambda$ tegenover $rho_e$, waar metals de Wiedemann–Franz relation ($lambda prop 1 slash rho_e$) volgen en technical ceramics zoals aluminium nitride warmte geleiden zonder stroom.

#figure(image("assets/Chart-lambda-rhoe.png", width: 10cm), caption: [Thermal conductivity–electrical resistivity chart.], label: <fig:chart-lambda-rhoe>)

Op @fig:chart-lambda-a staat $lambda$ tegenover $a = lambda slash (rho c_p)$, waarbij $rho c_p$ constant blijft langs elke stippellijn.

#figure(image("assets/Chart-lambda-a.png", width: 10cm), caption: [Thermal conductivity–thermal diffusivity chart.], label: <fig:chart-lambda-a>)

Op @fig:chart-alpha staat $alpha$ tegenover $lambda$, en voor vormbehoud bij opwarming zoek je een hoge $lambda slash alpha$.

#figure(image("assets/Chart-alpha-lambda.png", width: 10cm), caption: [Thermal expansion–thermal conductivity chart.], label: <fig:chart-alpha>)

De bar chart in @fig:chart-tmax toont $T_max$ om ongeschikte materialen te schrappen.

#figure(image("assets/Chart-Tmax.png", width: 10cm), caption: [Maximum service temperature.], label: <fig:chart-tmax>)

=== Friction and wear

Op @fig:chart-slijtage staat $k_a$ tegenover $H$, en glijdende onderdelen vragen lage $k_a$ en hoge $H$, zoals technical ceramics.

#figure(image("assets/Chart-slijtage-hardheid.png", width: 9.5cm), caption: [Wear rate–hardness chart.], label: <fig:chart-slijtage>)

=== Cost

@fig:chart-kost-kg geeft de prijs per kilogram.

#figure(image("assets/Chart-kost-kg.png", width: 10cm), caption: [Price per unit weight.], label: <fig:chart-kost-kg>)

Liggen de afmetingen vast, vergelijk dan de prijs per volume (@fig:chart-kost-volume), want door $rho$ verschuift de volgorde.

#figure(image("assets/Chart-kost-volume.png", width: 10cm), caption: [Price per unit volume.], label: <fig:chart-kost-volume>)

Een chart toont waar de materialen liggen, maar niet welke eigenschappen jouw onderdeel nodig heeft. Dat leid je af uit de ontwerpeisen, met de strategie uit @ch:basis.
