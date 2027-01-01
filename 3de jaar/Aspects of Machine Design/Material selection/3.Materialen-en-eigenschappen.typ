#import "../../../school-template.typ": *

= Materials and their properties <ch:eigenschappen>

Een turbineschoep moet heet gas verdragen en een fietszadel moet meeveren. Geen enkel materiaal kan beide goed. Om te kiezen moet je dus weten welke materiaalfamilies er bestaan en in welke eigenschappen ze verschillen.

== Families of engineering materials <sec:families>

@fig:Families-van-verschillende-engineering-materialen toont de zes families: metals, ceramics, glasses, polymers, elastomers en hybrids. Elke familie heeft voor- en nadelen, dus soms moet je materialen combineren om de gevraagde functie te halen.

#figure(
  image("assets/Families-van-verschillende-engineering-materialen.png", width: 10cm),
  caption: [De zes families van engineering materials, met voorbeelden.],
  label: <fig:Families-van-verschillende-engineering-materialen>,
)

De leden van één familie lijken op elkaar in hun *properties*, in de *processes* waarmee je ze vormgeeft en in hun *applications*.

=== Metals

- *Stiff.* De stiffness $S = F slash delta$ [N/m] is de kracht $F$ die nodig is per meter doorbuiging $delta$.
- *Relatief hoge elastic moduli*: zowel de Young's modulus $E$ (weerstand tegen uitrekken) als de shear modulus $G$ (weerstand tegen afschuiven).
- *Ductile*: metals kunnen plastisch (blijvend) vervormen vóór ze breken. Daardoor kun je ze makkelijk smeden en bewerken tot het gewenste profiel.
- *Lage fatigue strength*: bij een wisselende belasting breken ze al bij een relatief lage spanning (zie @sec:mech-andere).
- *Breed bereik in density*: van lithium (530 kg/m³) tot osmium (22 600 kg/m³).
- *Minst bestand tegen corrosion* van alle families. Verf, een heat treatment of legeringselementen verbeteren dat.

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  figure(
    image("assets/Metalen-voorbeelden.png", width: 100%),
    caption: [Metals: brass, aluminium, cast iron, bronze, steel en copper.],
  ),
  figure(
    image("assets/Metalen-corrosie.png", width: 100%),
    caption: [Corrosion van een metaal.],
  ),
)


=== Ceramics

- *Hoge $E$*, maar ook *hard en brittle*: een slag kan een breuk geven.
- *Breed bereik in strength.* In compression zijn ze *10 à 15 keer sterker* dan in tension.
- *Geen ductility.* Een gat of een (micro)scheur geeft een stress concentration, en het materiaal kan die niet opvangen door plastisch te vervormen. De scheur groeit dus makkelijk verder. Daardoor is ontwerpen met ceramics *moeilijker* dan met metals. De maat voor die scheurgevoeligheid is de fracture toughness (@sec:mech-andere).
- *Abrasion-resistant*, omdat ze stijf en hard zijn. Daarom gebruik je ze voor cutting tools (een keramische coating op een hardmetalen insert) en voor bearings.
- *Goede eigenschappen bij hoge temperatuur en goede corrosion resistance.* Op een turbineschoep isoleert een coating van ZrO#sub[2] van 0,1 tot 0,4 mm het metaal van het hete gas. In @fig:thermische-barriere zakt de temperatuur sterk over die coating, zodat het metaal erachter koeler blijft.

#figure(
  image("assets/Keramiek-thermische-barriere.png", width: 8cm),
  caption: [Thermal barrier coating (ZrO#sub[2]) op een turbineschoep.],
  label: <fig:thermische-barriere>,
)

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  figure(image("assets/Keramiek-bougie.png", width: 100%, height: 3cm), caption: [Spark plug met keramische isolator.]),
  figure(image("assets/Keramiek-onderdelen.png", width: 100%, height: 3cm), caption: [Technical ceramics.]),
)


=== Glasses

Glasses lijken op ceramics: ze zijn *hard*, *brittle* en *gevoelig voor stress concentrations*. Het verschil zit in de microstructuur. Glas is een *amorphous* vaste stof, dus de atomen liggen niet in een regelmatig rooster zoals bij een crystalline materiaal (@fig:kristallijn-amorf). Metals zijn wel crystalline.

#figure(
  image("assets/Kristallijn-vs-amorf.png", width: 6cm),
  caption: [Crystalline en amorphous solid.],
  label: <fig:kristallijn-amorf>,
)

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  figure(image("assets/Glas-lamp.png", width: 100%, height: 3cm), caption: [Glas in een halogeenlamp.]),
  figure(image("assets/Glas-flessen.png", width: 100%, height: 3cm), caption: [Glazen flessen.]),
)


=== Polymers

Polymers bestaan uit lange ketens. Die ketens liggen deels door elkaar (*amorphous*) en deels geordend (*crystalline*). Een polymeer is altijd een mengsel van beide, en de verhouding bepaalt de eigenschappen.

#table(
  columns: (auto, 1fr, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
  inset: (x: 5pt, y: 4pt),
  [], [*Amorphous*], [*(Semi-)crystalline*],
  [Structuur], [ketens door elkaar ("spaghetti")], [ketens geordend],
  [Licht], [meestal transparent], [meestal opaque],
  [Mechanisch], [zacht, buigzaam, makkelijk te vormen], [harder en meer brittle],
  [Temperatuur], [glass transition temperature $T_g$], [melting temperature $T_m$],
)

De laatste rij verschilt omdat enkel een crystalline materiaal echt smelt: bij $T_m$ gaat het van vast naar vloeibaar. Een amorphous materiaal heeft zo'n faseovergang niet. Het is onder $T_g$ *glassy* en stijf, en wordt boven $T_g$ *rubbery* en zacht. Daarom zie je in @fig:tm-tg een sprong bij $T_m$, maar enkel een knik bij $T_g$.

#figure(
  cetz.canvas(length: 0.9cm, {
    import cetz.draw: *
    let assen(x0, titel) = {
      line((x0, 0), (x0 + 4.4, 0), mark: (end: "stealth"))
      line((x0, 0), (x0, 3.4), mark: (end: "stealth"))
      content((x0 + 4.4, -0.35), [$T$])
      content((x0 - 0.35, 3.3), [$Q$])
      content((x0 + 2.2, 3.8), titel)
    }
    // kristallijn: sprong bij Tm
    assen(0, [*Crystalline*])
    line((0, 0.2), (2, 1.0), (2, 2.2), (4, 3.0), stroke: 1.2pt + schoolBlue)
    line((2, 0), (2, 1.0), stroke: (dash: "dashed", paint: gray))
    content((2, -0.35), [$T_m$])
    content((1.0, 1.25), text(size: 8pt)[solid])
    content((3.1, 2.25), text(size: 8pt)[liquid])
    // amorf: knik bij Tg
    assen(6, [*Amorphous*])
    line((6, 0.2), (8, 1.0), (10, 3.0), stroke: 1.2pt + schoolRed)
    line((8, 0), (8, 1.0), stroke: (dash: "dashed", paint: gray))
    content((8, -0.35), [$T_g$])
    content((6.9, 1.15), text(size: 8pt)[glassy])
    content((9.6, 1.5), text(size: 8pt)[rubbery])
  }),
  caption: [Toegevoerde warmte $Q$ tegenover temperatuur $T$ (bordtekening).],
  label: <fig:tm-tg>,
)

Los daarvan deel je polymers in volgens de verbinding tussen de ketens. Bij een *thermoplastic* liggen de ketens los van elkaar. Bij een *thermoset* zitten ze met knopen aan elkaar vast (*crosslinked*), waardoor het materiaal sterker en stabieler is, maar niet opnieuw kan smelten.

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  figure(image("assets/Thermoplast-ketens.png", width: 4.5cm), caption: [Thermoplastic: losse ketens.]),
  figure(image("assets/Thermoset-crosslinked.png", width: 4.5cm), caption: [Thermoset: ketens verbonden via knopen.]),
)

#table(
  columns: (auto, 1fr, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
  inset: (x: 5pt, y: 4pt),
  [], [*Thermoplastic*], [*Thermoset*],
  [Ketens], [niet crosslinked], [crosslinked],
  [Opnieuw smelten], [ja], [nee],
  [Mechanisch], [zachter], [sterker, harder, meer brittle],
  [Temperatuur], [gevoelig], [hogere thermal stability],
  [Chemicaliën], [minder bestand], [goede chemical resistance],
)

Alle polymers hebben deze eigenschappen gemeen:
- *Lage elastic modulus*: gemiddeld 50 keer lager dan die van metals. Ze rekken dus makkelijk uit.
- *Temperature-sensitive*: een thermoplastic wordt brittle in de diepvries en zacht in de oven.
- *Corrosion resistant*: daarom gebruik je ze in verf, pipes en bottles.
- *Lage friction coefficient*: polymers glijden over elkaar zonder veel slijtage.
- *Makkelijk te vormen*, bv. met injection molding, zonder nabewerking.
- *Lage creep resistance.* *Creep* is vervorming die in de tijd toeneemt onder een constante last. In @fig:kruip hangt altijd dezelfde massa $m$ aan de staaf, en toch wordt de staaf langer.

#figure(
  cetz.canvas(length: 0.8cm, {
    import cetz.draw: *
    line((-0.5, 4), (9.5, 4), stroke: 1.2pt)
    for (i, (x, l, t)) in ((0.5, 2.0, [$t = 0$]), (4, 2.5, [1 dag]), (7.5, 3.0, [1 maand])).enumerate() {
      rect((x, 4), (x + 0.5, 4 - l), fill: luma(220))
      line((x + 0.25, 4 - l), (x + 0.25, 4 - l - 0.3))
      rect((x - 0.1, 4 - l - 0.3), (x + 0.6, 4 - l - 0.9), fill: luma(150))
      content((x + 0.25, 4 - l - 0.6), text(fill: white, size: 8pt)[$m$])
      content((x + 1.3, 4 - l / 2), [$L_#i$])
      content((x + 0.25, 4.4), t)
    }
  }),
  caption: [Creep: dezelfde last, alleen de tijd verandert. $L_2 > L_1 > L_0$ (bordtekening).],
  label: <fig:kruip>,
)

#figure(image("assets/Polymeren-onderdelen.png", width: 6cm), caption: [Polymeeronderdelen uit injection molding.])


=== Elastomers

*Elastomers* (rubbers) zijn *polymers met lange, amorphous ketens* (@fig:elastomeer). Ze vormen een aparte familie omdat hun eigenschappen ver van die van de andere polymers liggen. In de grafieken van @sec:bar-property krijgen ze daarom een eigen kleur: lichtblauw, naast donkerblauw voor polymers.

#figure(
  image("assets/Elastomeer-ketens.png", width: 4.5cm),
  caption: [Lange amorphous ketens van een elastomer.],
  label: <fig:elastomeer>,
)

- *Zacht en rubbery bij kamertemperatuur*, want hun $T_g$ ligt lager dan de kamertemperatuur.
- *Niet opnieuw te smelten*, net als thermosets: ze verbranden.
- *Zeer lage $E$ en $G$*: ongeveer 100 000 keer lager dan bij metals. Hun $E$ stijgt als de temperatuur stijgt, terwijl ze bij de meeste vaste stoffen daalt.
- *Enorme elastische rek* (rek die bij ontlasten weer verdwijnt): daarom dienen ze bv. voor een telefoonhoes of een fietszadel.

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  figure(
    image("assets/Elastomeer-telefoonhoes.png", width: 100%, height: 3cm),
    caption: [Siliconen telefoonhoes.],
  ),
  figure(image("assets/Elastomeer-zadel.png", width: 100%, height: 3cm), caption: [Fietszadel.]),
)


=== Hybrids

*Hybrids* combineren twee of meer materiaalfamilies, zodat je ook hun eigenschappen combineert. Voorbeelden zijn glasvezelversterkte kunststof (GFRP) in een tennisracket en koolstofvezelcomposiet (CFRP) in vliegtuigen. De soorten zijn:
- *fiber and particulate composites* met een polymer matrix (PMC), metal matrix (MMC) of ceramic matrix (CMC)
- *sandwich structures*, *foams*, *cables* en *laminates*
- *natural materials*: wood, bone, skin en leaf

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  figure(image("assets/Hybride-CFRP.png", width: 100%, height: 3.5cm), caption: [Composite: CFRP.]),
  figure(image("assets/Hybride-metaalschuim.png", width: 100%, height: 3.5cm), caption: [Metal foam.]),
)


== General properties <sec:algemene-eigenschappen>

=== Intensive and extensive properties <sec:intensief-extensief>

Je kunt materialen pas eerlijk vergelijken als de vorm en de grootte van het onderdeel geen rol spelen. Een *intensive* property hangt enkel af van het materiaal zelf, bv. de density $rho$ en de Young's modulus $E$. Een *extensive* property hangt ook af van de hoeveelheid materiaal en de vorm. Voorbeelden zijn de massa $m = rho V$, de stiffness $S$ en de elektrische weerstand $R$.

#waarschuwing[
  $E$ is intensive, de stiffness $S$ is extensive. Een I-balk is stijver dan een ronde staaf van hetzelfde materiaal en dezelfde massa. Dit onderscheid heb je nodig om een material index op te stellen (@sec:mi).
]

=== Density <sec:dichtheid>

De *density* $rho$ [kg/m³] hangt af van drie factoren:
+ de grootte van de atomen
+ de packing van de atomen (bv. de roosterstructuur)
+ het atomic weight

De grootte en de packing verschillen weinig tussen materialen. Het atomic weight loopt wel sterk uiteen, van 1 (waterstof) tot 238 (uranium), en bepaalt dus het meest de density. @fig:bar-dichtheid toont hoe ver de materialen daardoor uit elkaar liggen.

#figure(
  image("assets/Bar-chart-dichtheid.png", width: 11cm),
  caption: [Density per materiaal (kleur = familie), met rechts twee manieren van packing.],
  label: <fig:bar-dichtheid>,
)

=== Elastic modulus <sec:e-modulus>

De *Young's modulus* $E$ [GPa] zegt hoeveel spanning je nodig hebt per eenheid elastische rek. Je rekt dan de bindingen tussen de atomen uit, dus $E$ hangt af van twee factoren:
+ de *bond stiffness*: hoe stijf één binding is. Metallic, ionic en covalent bonds zijn stijf, secondary bonds (Van der Waals, hydrogen) zijn slap.
+ de *bond density*: het aantal bindingen per volume. Hoe meer bindingen, hoe hoger $E$.

In @fig:bar-e liggen ceramics op of boven het niveau van metals, en glasses ongeveer bij de lichte metals. Polymers liggen veel lager, en elastomers nog eens enkele grootteordes daaronder.

#figure(
  image("assets/Bar-chart-E-modulus.png", width: 12cm),
  caption: [Young's modulus $E$ per familie.],
  label: <fig:bar-e>,
)


=== Overview per family <sec:matrix>

Met die factoren kun je verklaren waarom density en modulus per familie verschillen. De waarden van de bond stiffness hoef je niet van buiten te kennen.

#block(breakable: false)[
#table(
  columns: (auto, 1fr, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
  inset: (x: 5pt, y: 4pt),
  [*Family*], [*Density $rho$*], [*Modulus $E$*],
  [Metals],
  [hoog: hoog atomic weight en dichte packing],
  [hoog: metallic bonds (15–100 N/m) en hoge bond density],

  [Polymers en elastomers],
  [laag: licht C (12) en H (1), open of halfopen packing. Hoe meer crystalline, hoe dichter],
  [laag, met breed bereik: covalent bonds (20–200 N/m) in de ketens, maar slappe secondary bonds (0,5–2 N/m) ertussen. Bij elastomers zijn die secondary bonds al "gesmolten", want $T_g <$ kamertemperatuur],

  [Ceramics en glasses],
  [tussen polymers en metals: laag atomic weight (O, N, C), maar dichte packing],
  [hoog: covalent en ionic bonds (15–100 N/m) en hoge bond density],

  [Hybrids (bv. foams)],
  [laag: polymeer met veel lucht],
  [zeer laag: de celwanden buigen makkelijk],
)
]

=== Stress–strain curve <sec:sigma-eps>

Hoe een materiaal reageert op een toenemende last, lees je af op de stress–strain curve. Die zet de spanning $sigma = F slash A_0$ uit tegenover de rek $epsilon = delta L slash L$. @fig:sigma-eps-metaal toont de curve van een ductile metal.

#figure(
  image("assets/Spanning-rek-ductiel-metaal.png", width: 9cm),
  caption: [Stress–strain curve van een ductile metal.],
  label: <fig:sigma-eps-metaal>,
)

- De helling van het rechte, elastische stuk is $E = sigma slash epsilon$ (wet van Hooke).
- De *yield strength* $sigma_y$ is de spanning waarbij plastische vervorming begint. Die overgang is niet scherp, dus neem je bij een metaal de spanning bij 0,2 % blijvende rek (*0,2 % offset*).
- De *tensile strength* $sigma_(t s)$ (UTS) is het maximum van de curve.
- De *ductility* is hoeveel plastische rek het materiaal aankan. Je leest ze af aan de rek bij breuk $epsilon_f$.
- De *toughness* is de oppervlakte onder de curve: de energie die het materiaal opneemt tot breuk. Een hoge toughness vraagt dus strength én ductility.

Ontlast je het materiaal voorbij $sigma_y$, dan daalt de spanning evenwijdig met het elastische stuk. De rek die verdwijnt, is de elastische rek. Wat overblijft, is de plastische rek.

Bij polymers hangt de curve af van de temperatuur ten opzichte van $T_g$ (@fig:sigma-eps-polymeer):
- $T << T_g$ (bv. in de diepvries): brittle breuk.
- $T approx 0.8 T_g$: beperkte plasticiteit.
- $T = T_g$: *cold drawing*. Na het vloeien richten de ketens zich en rekt het materiaal sterk uit bij een bijna constante spanning.
- $T >> T_g$: *viscous flow*, met een lage strength en een zeer grote rek. Zo gedraagt een elastomer zich.

#figure(
  image("assets/Spanning-rek-polymeren.png", width: 8cm),
  caption: [Stress–strain curves van polymers bij verschillende temperaturen.],
  label: <fig:sigma-eps-polymeer>,
)

Ceramics breken in tension bijna zonder plastische rek, omdat scheurtjes daar meteen doorgroeien. In compression halen ze een spanning die 10 tot 15 keer hoger ligt (@fig:sigma-eps-keramiek).

#figure(
  image("assets/Spanning-rek-keramiek.png", width: 8cm),
  caption: [Stress–strain curve van brittle ceramics in compression en tension.],
  label: <fig:sigma-eps-keramiek>,
)

=== Strength <sec:sterkte>

Niet elk materiaal bezwijkt op dezelfde manier: een metaal vloeit, een ceramic breekt. De strength $sigma_f$ [MPa] krijgt daarom per familie een andere definitie. Ze hangt ook af van de manier van belasten (tension, compression of shear).

Een crystalline materiaal vloeit doordat *dislocations*, fouten in het atoomrooster, zich verplaatsen. Wat die beweging hindert, verhoogt dus de strength.

#table(
  columns: (auto, auto, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
  inset: (x: 5pt, y: 4pt),
  [*Family*], [*Strength $sigma_f$*], [*Bonds en opmerking*],
  [Metals], [yield strength bij *0,2 %* offset], [metallic. Laag bij een puur metaal, hoger door legeren, cold working en heat treatment, omdat die dislocations hinderen],
  [Ceramics], [modulus of rupture (MoR)], [ionic en covalent. Hoog, want die bonds blokkeren dislocations. Compressive strength 10–15 × tensile strength],
  [Polymers], [yield strength bij *1 %* rek], [covalent, met zwakke hydrogen of Van der Waals bonds],
  [Elastomers], [tensile tear strength], [covalent, met zwakke hydrogen of Van der Waals bonds. Daardoor laag],
  [Composites], [tensile failure strength], [compressive strength 30 % lager door fiber buckling],
)

#waarschuwing[
  Staat er strength op de as van een grafiek, dan betekent $sigma_f$ dus niet voor elke familie hetzelfde. Voor metals is het de spanning bij 0,2 % offset, voor polymers die bij 1 % rek en voor elastomers de tensile tear strength.
]

De *modulus of rupture* (of flexural strength) van een ceramic meet je met een driepuntsbuigproef (@fig:mor). Het is de maximale buigspanning in de balk op het moment van breuk.

#figure(
  image("assets/Modulus-of-rupture.png", width: 6cm),
  caption: [Modulus of rupture: driepuntsbuigproef op een keramische balk.],
  label: <fig:mor>,
)

Werken er spanningen in meerdere richtingen (*multi-axial loads*), dan heeft elke familie een eigen vloeicriterium: *von Mises* voor metals, een criterium met een pressure effect voor polymers en de *Coulomb flow law* voor ceramics en glasses.

=== Other mechanical properties <sec:mech-andere>

Een onderdeel kan ook bezwijken of slecht werken terwijl de spanning onder $sigma_f$ blijft. Daarvoor dienen de volgende eigenschappen. De formules hoef je niet van buiten te kennen. Ze tonen vooral wanneer je welke eigenschap gebruikt.

*Fatigue.* Onder een cyclische belasting breekt een materiaal al bij een lagere spanning. De *endurance limit* $sigma_e$ is de spanningsamplitude waarbij het $10^7$ cycli uithoudt (@fig:vermoeiing). Dat aantal geldt als oneindig.

#figure(
  image("assets/Vermoeiing-endurance-limit.png", width: 7cm),
  caption: [Spanningsamplitude tegenover het aantal cycli tot breuk, met de endurance limit $sigma_e$.],
  label: <fig:vermoeiing>,
)

*Hardness.* De hardness $H = F slash A$ is de kracht waarmee je een harde punt of bol in het oppervlak duwt, gedeeld door de oppervlakte van de indruk (@fig:hardheid). Ze is belangrijk bij drukbelasting en bij onderdelen die over elkaar schuiven. Voor metals geldt $H approx 3 sigma_f$. Je kunt de strength dus schatten met een hardness test, bijna zonder het onderdeel te beschadigen.

#figure(
  image("assets/Hardheid.png", width: 8cm),
  caption: [Hardness: Vickers, Rockwell en Brinell.],
  label: <fig:hardheid>,
)

*Fracture toughness.* Bij impact wil je dat een bestaand scheurtje niet doorgroeit, bv. in het vizier van een helm dat een steen opvangt. De *fracture toughness* $K_(1c)$ is de weerstand tegen dat doorgroeien. De *toughness* $G_(1c)$ is de energie per oppervlakte die het doorgroeien kost. Je meet $K_(1c)$ op een proefstuk met een gekende scheur (@fig:breuktaaiheid).

#figure(
  image("assets/Breuktaaiheid.png", width: 8cm),
  caption: [Fracture toughness: proefstukken met een scheur onder trek.],
  label: <fig:breuktaaiheid>,
)

#frm(
  "Fracture toughness en toughness",
  $K_(1c) = Y sigma^* sqrt(pi c) quad quad G_(1c) = K_(1c)^2 / (E (1 + nu))$,
  [met: $K_(1c)$ = fracture toughness [MPa·m#super[1/2]], $G_(1c)$ = toughness [kJ/m²], $Y$ = geometriefactor [-], $sigma^*$ = spanning bij breuk [MPa], $c$ = scheurlengte [m], $E$ = Young's modulus [GPa], $nu$ = Poisson's ratio, de dwarse krimp gedeeld door de rek in de trekrichting [-]],
)

*Loss coefficient.* Een materiaal dat trilt, slaat bij elke cyclus elastische energie op en verliest daar een deel van. De *loss coefficient* $eta$ vergelijkt dat verlies met de opgeslagen energie. Een hoge $eta$ dempt trillingen dus goed. In @fig:verlies is het verlies $Delta U$ de oppervlakte binnen de lus.

#figure(
  image("assets/Verliescoefficient.png", width: 8cm),
  caption: [Loss coefficient: verloren energie $Delta U$ tegenover opgeslagen energie $U_max$.],
  label: <fig:verlies>,
)

#frm(
  "Loss coefficient",
  $eta = (Delta U) / (2 pi U_max) quad "met" quad Delta U = integral.cont sigma dif epsilon quad "en" quad U_max approx 1/2 sigma_max^2 / E$,
  [met: $eta$ = loss coefficient [-], $Delta U$ = verloren energie per cyclus [J/m³], $U_max$ = maximaal opgeslagen elastische energie [J/m³], $sigma$ = spanning [Pa], $sigma_max$ = maximale spanning [Pa], $epsilon$ = rek [-], $E$ = Young's modulus [Pa]],
)

*Wear.* Schuiven twee oppervlakken over elkaar, dan slijt er materiaal af. De *wear rate* $W$ is het afgesleten volume per afgelegde afstand, dus de helling in @fig:slijtage. Die helling hangt af van de normaalkracht. Deel je $W$ door die kracht, dan krijg je de echte materiaaleigenschap: de *Archard constant* $k_a$.

#figure(
  image("assets/Slijtage.png", width: 8cm),
  caption: [Wear: afgesleten volume $V$ tegenover de glijafstand, hier $S$ genoemd.],
  label: <fig:slijtage>,
)

#frm(
  "Wear (Archard)",
  $W = k_a F_n quad quad k_a = W / F_n = Omega / P$,
  [met: $W$ = wear rate [m²], $k_a$ = Archard constant [1/Pa], $F_n$ = normaalkracht [N], $Omega = W slash A_n$ = specific wear rate [-], $A_n$ = nominal contact area [m²], $P = F_n slash A_n$ = contactdruk [Pa]],
)

=== Thermal properties <sec:thermisch>

Weet je op welke temperatuur het onderdeel moet werken, dan begrenzen vier temperaturen de keuze. De melting temperature $T_m$ en de glass transition temperature $T_g$ ken je al van de polymers. Daarnaast zijn er:
- *Maximum service temperature* $T_max$: daarboven krijg je oxidatie, een chemische verandering of te veel creep.
- *Minimum service temperature* $T_min$: daaronder wordt het materiaal brittle en dus onveilig (bv. op Antarctica).

Hoe het materiaal op warmte reageert, beschrijven vier andere eigenschappen:
- *Specific heat* $c_p$ [J/kgK]: de energie om 1 kg materiaal 1 K op te warmen.
- *Thermal conductivity* $lambda$ [W/mK]: hoe goed het materiaal warmte geleidt in steady state, dus als de temperaturen niet meer veranderen.
- *Thermal diffusivity* $a$ [m²/s]: hoe snel een temperatuurverandering in het materiaal doordringt.
- *Thermal expansion coefficient* $alpha$ [1/K]: de relatieve lengteverandering per kelvin. Ze is belangrijk als het onderdeel zijn maat moet houden.

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  align: bottom,
  figure(image("assets/Warmtecapaciteit.png", width: 100%), caption: [Specific heat $c_p$.]),
  figure(image("assets/Warmtegeleiding.png", width: 100%), caption: [Thermal conductivity $lambda$.]),
)
#figure(image("assets/Thermische-uitzetting.png", width: 8cm), caption: [Thermal expansion coefficient $alpha$.])

De diffusivity volgt uit $lambda$ en $c_p$. Een temperatuurverandering dringt snel door als het materiaal veel warmte geleidt en weinig warmte nodig heeft om op te warmen:

#frm(
  "Thermal diffusivity",
  $a = lambda / (rho c_p) quad quad X approx sqrt(2 a t)$,
  [met: $a$ = thermal diffusivity [m²/s], $lambda$ = thermal conductivity [W/mK], $rho$ = density [kg/m³], $c_p$ = specific heat [J/kgK], $X$ = afstand waarover de warmte doordringt [m], $t$ = tijd [s]],
)


=== Electrical properties <sec:elektrisch>

- *Electrical resistivity* $rho_e$ [Ωm]: hoe slecht een materiaal stroom geleidt. Ze is intensive, terwijl de weerstand $R = rho_e L slash A$ van een draad extensive is. Het bereik is enorm: van $10^(-8)$ Ωm (goede geleiders) tot $10^(16)$ Ωm (goede isolatoren).
- *Dielectric constant* $epsilon_r$ [-]: hoe sterk een isolator polariseert in een elektrisch veld. Ze is ongeveer 1 voor gassen en 2 tot 30 voor goede isolatoren.
- *Loss factor* $L = epsilon_r tan delta$ [-]: hoeveel energie een isolator verliest in een wisselend elektrisch veld. Ideaal loopt de stroom 90° uit fase met de spanning. In een echt materiaal wijkt dat een hoek $delta$ af, en die afwijking geeft het verlies. $L$ en $delta$ zijn hier dus geen lengte en geen doorbuiging.

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  align: bottom,
  figure(image("assets/Resistiviteit.png", width: 100%), caption: [Electrical resistivity $rho_e$.]),
  figure(image("assets/Dielektrische-constante.png", width: 100%), caption: [Dielectric constant $epsilon_r$.]),
)
#figure(image("assets/Dielektrisch-verlies.png", width: 8cm), caption: [Dielectric loss: de hoek tussen stroom en spanning is $pi slash 2 - delta$.])


=== Optical and eco-properties <sec:optisch-eco>

- *Refractive index* $n = v_1 slash v_2 = sin theta_1 slash sin theta_2$ [-]: hoeveel trager licht gaat in het materiaal (snelheid $v_2$) dan ervoor (snelheid $v_1$). Daardoor breekt de straal van de invalshoek $theta_1$ naar de hoek $theta_2$.
- *Embodied energy* $H_m$ [MJ/kg]: de energie om 1 kg materiaal te maken uit erts of grondstof.
- *CO#sub[2] footprint* [kg/kg]: de massa CO#sub[2] die vrijkomt bij de productie van 1 kg materiaal.

De laatste twee gaan enkel over de eerste stap van de levenscyclus, material production. Ook manufacture, use en disposal vragen energie en geven uitstoot (@fig:eco).

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  align: bottom,
  figure(
    image("assets/Brekingsindex.png", width: 90%),
    caption: [Breking van licht aan een grensvlak.],
  ),
  figure(
    image("assets/Eco-levenscyclus.png", width: 100%),
    caption: [Levenscyclus van een product, met resources en emissions.],
    label: <fig:eco>,
  ),
)
