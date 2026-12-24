#import "../../school-template.typ": *
#let kl(k) = (fill: k.lighten(90%), stroke: 0.9pt + k)

#show table: set par(justify: false)

// Argument in standaardvorm: premissen, streep, conclusie.
#let argument(premissen, conclusie) = block(breakable: false, above: 1em, below: 1em, inset: (left: 0.8em, y: 0.3em), stroke: (left: 1.5pt + schoolGray))[
  #table(
    columns: (auto, 1fr),
    stroke: none,
    inset: (x: 4pt, y: 3pt),
    ..if premissen.len() == 1 { ([*(P)*], premissen.at(0)) } else {
      premissen.enumerate().map(((i, p)) => ([*(P#(i + 1))*], p)).flatten()
    },
    table.hline(stroke: 0.6pt),
    [*(C)*], conclusie,
  )
]

// Problemen met een argument: waar zit het probleem, wat is het.
#let problemen(..rijen) = block(breakable: false, table(
  columns: (27%, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
  inset: (x: 5pt, y: 5pt),
  [*Probleem met*], [*Waarom*],
  ..rijen,
))

= Verbetering/Enhancement <ch:verbetering>
#concept(title: "Enhancement")[

  #wrap-figure(
    image("assets/Koffie.png", width: 6cm),
    caption: [Koffie],
    label: <fig:Koffie>,
  )[
    *Verbetering* (*enhancement*) is het gebruik van middelen of technologie om beter te presteren dan normaal.

    Een alledaags voorbeeld is koffie: cafeïne verhoogt je cognitief vermogen zodat je je beter concentreert op school of op het werk.
  ]
]

Neemt iemand cocaïne of Adderall om beter te presteren, dan vinden de meeste mensen dat niet oké. Waarom precies?

== Inleiding tot enhancement <sec:inleiding-enhancement>

=== Vooruitgang door technologie <sec:vooruitgang>

Leibniz zei in de 17de eeuw dat we in de best mogelijke wereld leven. Voltaire bekritiseerde dat blinde optimisme in _Candide_ na de aardbeving van Lissabon (1755).

Toch leven we vandaag veel beter dan vroeger. We hebben meer politieke stabiliteit, democratie, geen slavernij meer, en betere technologie en gezondheidszorg (zoals antibiotica en vaccins). De daling van extreme armoede toont dat duidelijk:

#figure(
  image("assets/Trend-van-extreme-armoede-van-1820-tot-2018.png", width: 70%),
  caption: [Aandeel van de wereldbevolking in extreme armoede, 1820–2018 (Our World in Data)],
)

#block(sticky: true)[Ook de levensverwachting steeg sterk en de kindersterfte daalde enorm. Oude gemiddelden waren wel vertekend door de hoge kindersterfte: wie volwassen werd, haalde vroeger ook 50 à 60 jaar. Toch blijft de vooruitgang indrukwekkend:]
// iets breder dan de tekstkolom, tot dicht bij de paginaranden
#pad(left: -1.6cm, right: -0.9cm, grid(
  columns: 2,
  [
    #figure(
      image("assets/Levenverwachting.png", width: 100%),
      caption: [Levensverwachting bij geboorte per continent, 1770–2021 (Our World in Data)],
    )
  ],
  [
    #figure(
      image("assets/Kindersterfte-doorheen-de-tijd.png", width: 100%),
      caption: [Kindersterfte per inkomensniveau van een land: aantal kinderen dat sterft voor de leeftijd van 5 jaar, per 1000 geboortes (Our World in Data)],
    )
  ],
))

Er zijn dus goede redenen voor *techno- en toekomstoptimisme*. Dat is iets anders dan *techno-naïef zijn*, want technologie veroorzaakt ook nieuwe problemen zoals klimaatverandering en AI-risico's.

Een interessante video rond dit onderwerp: #link("https://www.youtube.com/watch?v=CGmdvdXoJ-8")[_The world is awful. The world is much better. The world can be much better._] (Rational Animations)

=== Wat is enhancement? <sec:wat-is-enhancement>

We onderscheiden drie soorten technologische ingrepen:
+ *Genezen* (_to cure_, therapie): ziekten verhelpen om weer gezond te worden.
+ *Voorkomen* (_to prevent_, therapie): een mogelijke ziekte afwenden.
+ *Verbeteren* (_to enhance_, niet-therapeutisch): gezonde mensen fysiek of cognitief sterker maken.

Genezen en voorkomen zijn therapie, geen enhancement. Enhancement gaat met (bio)technologie verder dan het *statistisch normale* vermogen van de mens (wat de meeste mensen kunnen, zoals een IQ van 100).

#figure(
  text(size: 0.85em, fletcher.diagram(
    spacing: (8mm, 9mm),
    node-stroke: none,
    edge-stroke: 0.9pt + slate,
    node-corner-radius: 5pt,
    node-inset: 8pt,
    fletcher.node((1, 0), box(width: 4.4cm, align(center)[#{[*Technologische ingrepen*]}]), ..kl(schoolBlue)),
    fletcher.node((0.5, 1), box(width: 3cm, align(center)[#{[*Therapie*]}]), ..kl(schoolTeal)),
    fletcher.node((2, 1), box(width: 3cm, align(center)[#{[*Enhancement*]}]), ..kl(schoolOrange)),
    fletcher.node((0, 2), box(width: 3.6cm, align(center)[#{[*Genezen*]}]), ..kl(schoolTeal)),
    fletcher.node((1, 2), box(width: 3.6cm, align(center)[#{[*Voorkomen*]}]), ..kl(schoolTeal)),
    fletcher.node((2, 2), box(width: 3.6cm, align(center)[#{[*Verbeteren*]}]), ..kl(schoolOrange)),
    fletcher.node((0, 3), box(width: 3.6cm, align(center)[MRI-scans bij \ tumoren]), fill: schoolTeal.lighten(94%)),
    fletcher.node((1, 3), box(width: 3.6cm, align(center)[griepinjectie]), fill: schoolTeal.lighten(94%)),
    fletcher.node((2, 3), box(width: 3.6cm, align(center)[pil voor hoger IQ, \ steroïden, CRISPR]), fill: schoolOrange.lighten(94%)),
    fletcher.edge((1, 0), (0.5, 1), "-|>"),
    fletcher.edge((1, 0), (2, 1), "-|>"),
    fletcher.edge((0.5, 1), (0, 2), "-|>"),
    fletcher.edge((0.5, 1), (1, 2), "-|>"),
    fletcher.edge((2, 1), (2, 2), "-|>"),
  )),
  caption: [Therapie (genezen, voorkomen) versus enhancement (verbeteren), met voorbeelden],
  label: <fig:therapie-enhancement>,
)

Enhancement richt zich op twee domeinen:
- *Fysieke verbetering:* sneller rennen, langer volhouden, zware arbeid.
- *Cognitieve verbetering:* beter geheugen, hogere intelligentie, langer studeren.

Voorbeelden van enhancement:
- bètablokkers om harder, sneller en langer te werken;
- nanotechnologie die neuraal weefsel verbindt met elektronische circuits;
- anabole steroïden voor meer spierweefsel en lichaamsmassa;
- CRISPR om intelligentere kinderen te krijgen.

De tekst noemt ook een mooier lichaam en betere morele beslissingen (_moral enhancement_). Verwant is *medicalisering*: je behandelt steeds meer normale toestanden medisch (zoals zwangerschap en bevalling) om problemen te voorkomen.

=== Link met duurzaamheid <sec:link-duurzaamheid>

Duurzaamheid wil goed leven voor de toekomstige generaties, en dat veronderstelt ook *intragenerationele rechtvaardigheid*: vandaag moeten ieders basisbehoeften vervuld zijn (@sec:sociale-voorwaarden). Enhancement zou daarbij kunnen helpen, omdat het de welvaart kan verhogen:
- *Individueel:* met sterkere vermogens kun je beter studeren, waardoor je een hoger diploma en dus een hoger loon haalt.
- *Collectief:* mensen met sterkere vermogens ondernemen misschien sneller. Daardoor komen er meer bedrijven en meer werk, zodat de armoede daalt en de overheid meer belastingen ontvangt.

Minder armoede betekent dat meer mensen hun basisbehoeften kunnen vervullen, en zo draagt enhancement mogelijk bij aan duurzaamheid.

=== Waar enhancement over gaat <sec:onderwerp>

Enhancement gaat specifiek over de mens en zijn prestaties. Als een AI je helpt een betere tekst te schrijven, gaat het om jouw eigen prestatie die verbetert.

=== Waar enhancement niet over gaat <sec:waar-het-niet-over-gaat>

Enhancement gaat *niet* over:
- andere dieren;
- betere huizen of computers op zich;
- natuurlijke groei of onderwijs zonder technologie;
- uiterlijk, zoals blauwe ogen of blond haar (de tekst op Toledo rekent cosmetische chirurgie wel mee).

"Normaal" betekent hier *statistisch normaal* (wat de meerderheid kan), niet wat wenselijk of natuurlijk is.

Enhancement draait dus strikt om het verbeteren van de mens _door_ technologie.

== Evalueren van enhancement <sec:evalueren-enhancement>

Je kan vier morele posities innemen tegenover enhancement:
+ *Ontoelaatbaar* (_impermissible_): moreel fout, je overtreedt een norm ("je mag geen technologie gebruiken").
+ *Toegestaan* (_permissible_): moreel neutraal, een vrije optie ("je mag, maar moet niet").
+ *Supererogatoir:* goed om te doen, maar niet verplicht en zonder straf als je het laat (bv. notities brengen naar een zieke medestudent).
+ *Verplicht* (_obligatory_): geen morele keuze meer ("je moet technologie gebruiken").

#figure(
  text(size: 0.85em, fletcher.diagram(
    spacing: (7mm, 4mm),
    node-stroke: none,
    edge-stroke: 0.9pt + slate,
    node-corner-radius: 5pt,
    node-inset: 8pt,
    fletcher.node((0, 0), box(width: 3cm, align(center)[#{[*Ontoelaatbaar*]}]), ..kl(schoolRed)),
    fletcher.node((1, 0), box(width: 3cm, align(center)[#{[*Toegestaan*]}]), ..kl(schoolOrange)),
    fletcher.node((2, 0), box(width: 3cm, align(center)[#{[*Supererogatoir*]}]), ..kl(schoolTeal)),
    fletcher.node((3, 0), box(width: 3cm, align(center)[#{[*Verplicht*]}]), ..kl(schoolBlue)),
    fletcher.edge((0, 0), (1, 0), "-|>"),
    fletcher.edge((1, 0), (2, 0), "-|>"),
    fletcher.edge((2, 0), (3, 0), "-|>"),
    fletcher.node((0, 1), box(width: 3cm, align(center, text(fill: slate)[Sandel \ (conservatief)]))),
    fletcher.node((1, 1), box(width: 3cm, align(center, text(fill: slate, hyphenate: false)[Buchanan, Sparrow \ (bijwerkingen)]))),
    fletcher.node((3, 1), box(width: 3cm, align(center, text(fill: slate)[Savulescu \ (liberaal)]))),
  )),
  caption: [De vier evaluatieve posities, van "mag niet" naar "moet", met de auteurs uit de literatuur],
  label: <fig:posities>,
)

=== Argumenten over enhancement <sec:argumenten-enhancement>

Drie ethische theorieën:
+ *Deontologisch* (plichtethiek, Kant): iets is 'in principe' goed of fout, los van de gevolgen (bv. liegen is altijd fout).
+ *Consequentialistisch* (Bentham): je weegt de goede en slechte gevolgen af, zowel de voorziene als de beoogde. Een voorzien gevolg is niet altijd bedoeld (bv. uitlaatgassen bij autorijden).
+ *Deugdethisch* (Aristoteles): iets is goed of slecht omdat het een morele eigenschap toont (moed, loyaliteit, ...).

De meeste argumenten rond enhancement zijn consequentialistisch. Een moreel argument heeft altijd deze basisvorm:

#argument(([Deontologisch / consequentialistisch / deugdethisch argument (premisse)],), [Verbetering is (on)toegestaan of verplicht (conclusie)])

=== Posities in de literatuur <sec:posities-literatuur>

De posities staan in @fig:posities. Sandel (conservatief) wijst enhancement af in principe én omwille van de gevolgen. Buchanan, Sparrow en Savulescu zijn *liberaal*, al wijst Sparrow wel op bijwerkingen. Savulescu gaat het verst: door de goede gevolgen is enhancement volgens hem verplicht.

=== Wat is de rol van een filosoof hier? <sec:rol-filosoof>

Een filosoof doet vier dingen:
- begrippen verduidelijken (wat is enhancement?);
- verborgen aannames opsporen (bv. dat genezen en verbeteren scherp te scheiden zijn);
- premissen van argumenten toetsen;
- redeneringen nakijken (volgt de conclusie echt uit de premissen?).

In de literatuur zie je vier soorten papers: voorstel, kritiek, reactie en overzicht.

=== Hoe bekijken we een argument? <sec:hoe-argument>

#theorie(title: "Hoe een argument bekijken")[
+ *Standaardvorm:* zet het argument in premissen (P) en conclusie (C).
+ *Soort claim:* een *beschrijvende* claim zegt wat is ("het regent niet") en is verifieerbaar of falsifieerbaar. Een *normatieve* claim zegt wat moet ("je mag niet liegen").
+ *Zoek het probleem:* klopt een premisse niet, volgt C niet uit de premissen, of zit er een foute *aanname* in?
]

#examenbox[
  Typische vraag: (1) leg stelling X uit, (2) geef het argument vóór of tegen in standaardvorm, (3) leg uit waarom het werkt. Deel 3 telt het zwaarst.
]

#figure(
  table(
    columns: (auto, auto, auto, auto),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
    inset: (x: 5pt, y: 4pt),
    align: left,
    [*Argument*], [*Soort*], [*Conclusie*], [*Karakter*],
    [Intelligent design], [algemeen], [ontoelaatbaar], [in principe (religieus)],
    [Gelijkheid], [algemeen], [ontoelaatbaar], [consequentialistisch],
    [Gezondheid], [algemeen], [ontoelaatbaar], [consequentialistisch],
    [Wapenwedloop (tekst)], [algemeen], [onwenselijk], [consequentialistisch],
    [Billijkheid], [fysieke enh.], [ontoelaatbaar], [consequentialistisch (unfairness)],
    [Welzijn], [genetische manip.], [*verplicht*], [consequentialistisch],
    [Menselijke natuur], [genetische manip.], [ontoelaatbaar], [in principe (variant van ID)],
  ),
  caption: [Overzicht van de argumenten. Enkel het welzijnsargument is een argument vóór enhancement.],
  label: <tab:overzicht-argumenten>,
)

Het wapenwedloopargument komt uit de tekst (zie @sec:wapenwedloop-argument[sectie]).

== Algemene argumenten <sec:algemene-argumenten>

Algemene argumenten gelden voor elke vorm van enhancement. De drie uit de les pleiten _tegen_ cognitieve en fysieke verbetering.

=== Het intelligent design-argument <sec:intelligent-design-argument>

#argument(
  ([De wereld is hiërarchisch (beschrijvend)], [Het veranderen van de hiërarchie is moreel verkeerd (normatief)]),
  [Verbetering is ontoelaatbaar],
)

*(P1) De wereld is hiërarchisch*. Alles (God, mensen, dieren, enz.) heeft een vaste plaats op de *Scala Naturae* (ladder van het leven). Dat steunt op *essentialisme*: elke groep deelt een unieke eigenschap. Genezen brengt je terug naar je plaats en mag, maar verbeteren tilt je erboven en mag dus niet.

*(P2) Het veranderen van de hiërarchie is moreel verkeerd*. Die steunt op een deelargument:

#argument(
  ([De structuur van de wereld is Gods product (beschrijvend)], [Het veranderen van Gods product is respectloos (normatief)]),
  [Het veranderen van de hiërarchie is moreel verkeerd],
)

*Problemen met het argument:*

#problemen(
  [(P1) de wereld is hiërarchisch], [Er is waarschijnlijk geen unieke, universele eigenschap die enkel mensen hebben. Volgens de evolutietheorie lopen mens en dier in elkaar over.],
  [(P2) moreel verkeerd], [Het darwinisme suggereert dat er geen Intelligente Ontwerper is. Verbetering kan dan ook niet respectloos zijn tegenover hem.],
  [Aanname 1: verbetering verstoort de hiërarchie], [Niet elke verandering is een revolutie. Sneller lopen verandert je plaats in de hiërarchie niet.],
  [Aanname 2: God is conservatief], [We kennen Gods intentie niet. Als God net _wil_ dat we ons verbeteren, draait het argument om: dan is _niet_ verbeteren respectloos.],
)

=== Het gelijkheidsargument <sec:gelijkheidsargument>

#argument(
  ([Verbetering versterkt of veroorzaakt ongelijkheid (empirisch)], [Ongelijkheid heeft een ongewenst maatschappelijk gevolg (consequentialistisch)]),
  [Verbetering is ontoelaatbaar],
)

*(P1) Verbetering versterkt of veroorzaakt ongelijkheid*. Dit is toetsbaar met data. In het ergste geval worden rijken slimmer en sterker terwijl armen achterblijven. Zo ontstaan mogelijk twee soorten mensen: 'posthumane' individuen en de rest.

*(P2) Ongelijkheid heeft een ongewenst maatschappelijk gevolg*. Ongelijkheid is hier slecht _door de gevolgen_, niet op zich.

*Problemen met (P1):*

#problemen(
  [Weinig data], [Er is te weinig data omdat de technologieën nog nauwelijks bestaan. Bovendien spelen er veel andere factoren mee.],
  [Kloof verkleint], [Verbetering kan ongelijkheid ook verkleinen. Modafinil (een middel tegen slaperigheid) geeft armere mensen meer focus, waardoor ze beter werken, meer verdienen en uit armoede raken.],
  [Lagere prijs], [De technologie kan goedkoper worden en voor iedereen beschikbaar zijn. _Tegenargument:_ een lagere prijs is niet gegarandeerd, want veel technologie blijft duur.],
)

*Problemen met (P2):*

#problemen(
  [Niet altijd slecht], [Ongelijkheid is niet altijd slecht. Een dokter verdient meer dan gemiddeld, wat nodig is zodat genoeg mensen dokter worden voor een gezonde samenleving.],
  [Voordelen], [De voordelen kunnen opwegen tegen de ongelijkheid (bv. een verbeterde wetenschapper vindt sneller een kankertherapie, of fysiek sterkere mensen verdienen meer). Ook deze tegenwerping is consequentialistisch.],
)

#block(sticky: true)[*Problemen met (C):* zelfs als beide premissen kloppen, is een verbod geen goede oplossing:]

#problemen(
  [Probleem 1: zwarte markt], [Enhancement wordt illegaal en peperduur, dus enkel voor rijken. Er ontstaat criminaliteit rond, zoals bij drugs.],
  [Probleem 2: totale ban mislukt], [Mensen omzeilen een verbod altijd, dus de ongelijkheid blijft toch bestaan.],
  [Probleem 3: bewaking], [Strenge controle botst met het recht op privacy.],
)

*Probleem met de aanname (markt vs. staat):* het argument gaat ervan uit dat enkel de vrije markt enhancement aanbiedt. De staat kan het echter zelf reguleren en gratis of gesubsidieerd aanbieden (zoals onderwijs), waardoor ongelijkheid net daalt.

=== Het gezondheidsargument <sec:gezondheidsargument>

#argument(
  ([Enhancement heeft een onwenselijk gezondheidseffect (empirisch)],),
  [Enhancement is ontoelaatbaar],
)

#problemen(
  [(P)], [Geldt niet voor alle enhancement. Een hoogtestage in het wielrennen (meer rode bloedcellen) is gezond en toegelaten.],
  [Aanname: onwenselijke effecten zijn beslissend], [Risicovolle sporten zoals bergbeklimmen, voetbal en tennis zijn toch toegestaan. Zolang mensen geïnformeerd zijn, weegt *autonomie* zwaarder dan risico.],
)

Wie gezondheidsschade genoeg vindt om enhancement te verbieden, maar bergbeklimmen wel toelaat zonder goede reden, doet aan *exceptionalisme* en is *inconsistent*.

== Specifieke argumenten <sec:specifieke-argumenten>

Specifieke argumenten gelden enkel voor een bepaald type enhancement.

=== Billijkheidsargument (fysieke enhancement) <sec:billijkheids-argument>

#argument(
  ([Enhancement leidt tot unfairness (beschrijvend)],),
  [Enhancement is ontoelaatbaar],
)

*Probleem met (P):* enhancement kan unfairness net verkleinen. Een dure hoogtestage is toegestaan, terwijl goedkopere middelen met hetzelfde effect ook armere sporters kunnen helpen, wat de sport eerlijker maakt:

#argument(
  ([Hoogtestage kan zeer duur zijn (beschrijvend)], [Sommige middelen kunnen goedkoop zijn (beschrijvend)]),
  [Middelen kunnen de kloof verkleinen],
)

*Probleem met de aanname (unfairness volstaat voor een verbod):* een dure hoogtestage is ook unfair, maar wel toegestaan. Opnieuw *exceptionalisme* en *inconsistentie*.

=== Welzijnsargument (genetische manipulatie) <sec:welzijns-argument>

Dit is het enige besproken argument _vóór_ enhancement: enhancement is verplicht (Savulescu).

#argument(
  ([Welzijn is de hoogste waarde (normatief)], [Genetische manipulatie leidt tot meer welzijn (beschrijvend)]),
  [Genetische manipulatie is verplicht],
)

Het argument werkt in twee stappen:

*1. Slechte genen* (dispositie voor een ziekte, zoals kanker of hartziekten). Als we dat risico kunnen wegnemen, is niet ingrijpen immoreel (consequentialisme). Daartegenover staat autonomie: wie die laat doorwegen, vindt niet ingrijpen wel een optie.

*2. Goede genen* (geen ziektedispositie). Hier speelt *consistentie*: als we naar het hoogste welzijn moeten streven, geldt dat ook voor gezonde mensen. Ook hun genen moeten we dus verbeteren voor meer welzijn en autonomie. Genetische manipulatie wordt zo verplicht voor iedereen.

*Probleem met (C):* wie bepaalt welke genen "goed" zijn? Als gezonde mensen zich moeten aanpassen aan het huidige succesideaal (bv. witte mannelijke suprematie), daalt de diversiteit. Dat lijkt op eugenetica.

=== Menselijke natuur-argument (genetische manipulatie) <sec:menselijk-natuur-argument>

Dit is de seculiere variant van het intelligent design-argument: in plaats van de goddelijke hiërarchie mag je hier de menselijke natuur niet aanpassen.

#argument(
  ([Menselijke natuur veranderen is ontoelaatbaar (normatief)],),
  [Genetische manipulatie is ontoelaatbaar],
)

*Kwetsbaarheid (tekst):* onvolmaaktheid en *kwetsbaarheid maken het leven waardevol* ("Alles van waarde is weerloos", Lucebert). Kritiek: kwetsbaarheid veroorzaakt ook veel ellende, en verbetering maakt je maar op één vlak minder kwetsbaar, niet onkwetsbaar.

*Problemen met (P):*

#problemen(
  [Vaag begrip], ["Menselijke natuur" is _onduidelijk_ (geldt ze voor alle personen?), _betwijfelbaar_ (mensen verschillen sterk) en _oncontroleerbaar_. We veranderen de natuur bovendien al eeuwen via teelt en fokkerij.],
  [Al aangepast], [We passen onze natuur al aan met haarknippen, kleding, zonnebank of tandzorg. Genetische manipulatie uitzonderen zonder relevant verschil is *exceptionalisme*.],
  [Hoort bij ons (tekst)], [Verbetering zit zelf in onze natuur: mensen gebruiken al 2 miljoen jaar technologie.],
)

#block(sticky: true)[*Problemen met (C):* zelfs als (P) klopt, volgt de conclusie er niet uit:]

#problemen(
  [Niet overerfbaar], [De menselijke natuur geef je via je genen door aan je kinderen. Genetische manipulatie hoeft niet overerfbaar te zijn, en dan verandert ze die natuur niet.],
  [Populatieconcept], [De menselijke natuur gaat over de hele soort (een *populatieconcept*). Verander je maar één persoon, dan blijft de menselijke natuur dus dezelfde.],
)

*Probleem met de aanname (menselijke natuur is goed):* wat vroeger hielp overleven (bv. extreme gretigheid of hamsteren), is vandaag vaak schadelijk. Zulke eigenschappen verbeter je beter wel.

== Aannames <sec:aannames>

Conservatieve tegenstanders van enhancement nemen vaak aan dat er een duidelijk onderscheid is tussen *verbeteren* en therapie (*genezen* en *voorkomen*). Hun redenering is: therapie is goed, verbeteren is fout. Kritiek op die aanname betekent _niet_ dat verbetering altijd oké of verplicht is. Het toont alleen dat het onderscheid geen goede basis is voor ethiek.

=== Genezen en verbeteren <sec:genezen-verbeteren>

Ziekte is een spectrum, zoals een *berg zand*. Drie korrels zijn geen berg en drie miljard wel, maar niemand kan zeggen waar de berg precies begint. Ook tussen ziekte en gezondheid ontbreekt een scherpe grens.

*Voorbeeld:* een migrainemedicijn met als neveneffect +30 IQ.

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    let x(iq) = (iq - 50) * 0.16
    let amber = schoolOrange.lighten(55%)
    let groen = schoolTeal.lighten(65%)
    // spectrum zonder scherpe grens tussen ziekte en gezondheid
    rect((x(50), -0.3), (x(140), 0.3), radius: 0.3, stroke: none,
      fill: gradient.linear((amber, 0%), (amber, 12%), (groen, 34%), (groen, 100%)))
    content((x(51.5), 0), anchor: "west", [ziekte])
    content((x(138.5), 0), anchor: "east", [gezondheid])
    line((x(70), -0.45), (x(70), 0.45), stroke: (paint: slate, thickness: 0.8pt, dash: "dashed"))
    content((x(70), -0.95), text(size: 8pt, fill: slate)[grens 70 = conventie])
    for iq in (60, 90, 100, 130) {
      line((x(iq), -0.3), (x(iq), -0.42), stroke: 0.6pt)
      content((x(iq), -0.65), [IQ #iq])
    }
    for (van, kleur, titel, oordeel) in (
      (60, schoolGreen, [genezing], [aanvaardbaar]),
      (100, schoolRed, [verbetering], [ontoelaatbaar]),
    ) {
      bezier((x(van), 0.4), (x(van + 30), 0.4), (x(van + 8), 1.3), (x(van + 22), 1.3),
        stroke: 1.3pt + kleur, mark: (end: ">", fill: kleur))
      circle((x(van), 0.4), radius: 0.07, fill: kleur, stroke: none)
      content((x(van + 15), 1.35), text(fill: kleur)[+30 IQ])
      content((x(van + 15), 1.8), text(fill: kleur)[*#titel*: #oordeel])
    }
  }),
  caption: [Hetzelfde medicijn, +30 IQ: bij IQ 60 noemen we het genezing, bij IQ 100 verbetering],
  label: <fig:iq-grens>,
)

- Een student met IQ 100 neemt het voor het neveneffect: volgens conservatieven verbetering en dus ontoelaatbaar.
- Een student met IQ 60 (cognitieve beperking) neemt hetzelfde middel: genezing en dus aanvaardbaar.

Handboeken leggen de grens op IQ 70, maar dat is louter een afspraak (*conventie*). Tussen 69 en 71 zit geen echte sprong. Zonder duidelijke lijn is dit onderscheid geen goede ethische basis.

Volgens de tekst is het conservatieve argument op zich wel geldig, maar praktisch weinig bruikbaar om drie redenen:
+ Bij een vage grens zijn morele implicaties vaag: in de grijze zone kan je niet oordelen.
+ Wie het onderscheid gradueel maakt, verwart *epistemisch* (hoe zeker we zijn) met *ontologisch* (of het echt verbetering is).
+ Zelfs duidelijke verbeteringen werken vaak preventief (zie @sec:voorkomen-verbeteren).

=== Voorkomen en verbeteren <sec:voorkomen-verbeteren>

Dezelfde technologie kan tegelijk verbeteren én voorkomen. Neem de student met IQ 100 die het middel neemt om slimmer te worden. Zonder het middel zou studiedruk hem angst, depressie en immuunproblemen geven.

Het middel verbetert hem dus, maar voorkomt tegelijk een ziekte. Daarom volstaat ook dit onderscheid niet voor ethische oordelen.

=== Het verschil tussen beide kritieken <sec:verschil-kritieken>

Beide kritieken verwerpen het onderscheid, maar om een andere reden:

#table(
  columns: (1fr, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { none },
  inset: (x: 5pt, y: 4pt),
  [*Genezen – verbeteren*], [*Voorkomen – verbeteren*],
  [Geen onderscheid door *onwetendheid*: we weten niet waar de grens ligt (grijze zone).], [Geen onderscheid door *kennis*: we weten net dat het middel beide effecten tegelijk heeft.],
)

== Aanvullingen uit de tekst <sec:aanvullingen-tekst>

Hoofdstuk 9 ("Verbetering") op Toledo voegt drie onderwerpen toe aan de les.

=== Het wapenwedloop-argument <sec:wapenwedloop-argument>

Naast de algemene argumenten uit @sec:algemene-argumenten[sectie] geeft de tekst het wapenwedloop-argument van econoom Robert Frank:

#argument(
  ([Je verbetert jezelf vooral voor een competitief voordeel, dus sneller dan de anderen (beschrijvend)], [Doet iedereen dat, dan blijft de rangorde gelijk en verspil je middelen (beschrijvend)]),
  [Verbetering is onwenselijk],
)

Je wil dus niet gewoon slim zijn, maar slimmer dan de rest. Als iedereen meedoet, blijft iedereen op dezelfde plaats, maar verspilt iedereen geld en moeite.

*Probleem:* het argument steunt op empirische aannames (de techniek werkt bij iedereen gelijk, iedereen doet mee, neveneffecten zijn negatief). Die gelden niet voor elke techniek, dus werkt het niet als algemeen argument.

=== Medisch en niet-medisch verbeteren <sec:medisch-niet-medisch>

Critici verwerpen meestal enkel _medische_ verbetering (een fiets willen ze niet verbieden). Ook die grens is vaag: bietensap kan je drinken voor betere sportprestaties, maar ook op doktersadvies tegen hoge bloeddruk.

Critici willen vooral deze verbeteringen verbieden:
- 'smart drugs' (concentratie, creativiteit);
- cosmetische chirurgie;
- het genoom aanpassen voor een hogere levensverwachting;
- genetische doping;
- chips of elektronica in het lichaam;
- kleinere mensen via embryoselectie (ecologische voetafdruk).

"Medisch" definiëren als "oorspronkelijk tegen ziekte ontwikkeld" werkt niet. Waarvoor iets oorspronkelijk ontwikkeld werd, is historisch toeval en zegt niets over de techniek zelf. Je moet die indeling dan ook voortdurend herzien, en "ziekte" blijft even vaag als de berg zand.

=== Verbetering door genezing <sec:verbetering-door-genezing>

Positieve bijwerkingen zijn meestal geen probleem: een migrainepatiënt mag het migrainemiddel nemen, ook al stijgt zijn IQ. Dat steunt op het verschil tussen een *geïntendeerd* effect (migraine genezen) en een *niet-geïntendeerd* effect (slimmer worden).

Toch verbetert de gewone geneeskunde zelf ook. Ziektes genezen verlengt het leven, en medicijnen voor ouderen laten een oud lichaam meer doen dan statistisch normaal is. Geneeskunde en verbeterkunde lopen dus in elkaar over.

Critici waarschuwen wel voor *pathologisering*: gezonde toestanden zoals verlegenheid als ziekte labelen om behandeling terugbetaald te krijgen. De tekst toont ook dat techniek niet waardeneutraal is, omdat ontwerpers er eigen waarden in leggen.

#examenbox[
  Te kennen: de slides met de uitleg erbij en de tekst op Toledo (de delen met "(tekst)" en @sec:aanvullingen-tekst[sectie] komen daaruit). De literatuurlijst hoef je niet te lezen.
]
