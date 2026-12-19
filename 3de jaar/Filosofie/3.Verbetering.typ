#import "../../school-template.typ": *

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
    Het concept verbetering gaat over het gebruik van bepaalde producten om beter te presteren, bijvoorbeeld koffie: de cafeïne verhoogt je cognitief vermogen.

    We doen dit omdat we beter willen presteren dan normaal. Zo drink je een koffie om je beter te concentreren op school of op het werk.
  ]
]

Stel dat je dit uitbreidt en iemand neemt cocaïne of Adderall om beter te presteren. De meeste mensen gaan dit niet oké vinden, maar waarom?

Het hoofdstuk heeft vier delen: inleidende opmerkingen, algemene argumenten, specifieke argumenten en aannames.

== Inleiding tot enhancement <sec:inleiding-enhancement>

=== Vooruitgang door technologie <sec:vooruitgang>

In 2026 leven we goed vergeleken met vroeger. Toch zei Leibniz in de 17de eeuw al: "_We leven in de best mogelijke van alle werelden._"

Na de aardbeving en tsunami van Lissabon (1755) schreef Voltaire _Candide_, een kritiek op Leibniz' kritiekloze vooruitgangsoptimisme. Veel van die oude ongemakken zijn intussen verdwenen. Denk aan meer politieke stabiliteit, democratie en het afschaffen van slavernij. Ook technologie en gezondheidszorg verbeterden ons leven sterk. We kunnen dus optimistisch zijn over de toekomst.

De daling van extreme armoede in de wereld toont dat goed:

#figure(
  image("assets/Trend-van-extreme-armoede-van-1820-tot-2018.png", width: 70%),
  caption: [Aandeel van de wereldbevolking in extreme armoede, 1820–2018 (Our World in Data)],
)

#block(sticky: true)[Ook de levensverwachting is sterk gestegen en de kindersterfte sterk gedaald. De oude cijfers van de levensverwachting zijn wel vertekend: de hoge kindersterfte haalde het gemiddelde naar beneden, en een volwassen mens kon toen ook 50 à 60 jaar oud worden. Toch is de stijging enorm:]
#grid(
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
)


Daarbij zijn er nog technische verbeteringen: antibiotica, vaccins, ...

Er zijn dus veel redenen om *techno- en toekomstoptimistisch* te zijn.

Dat is niet hetzelfde als *techno-naïef zijn*: problemen van vandaag kunnen ook door technologie ontstaan, zoals klimaatverandering en de opkomst van AI.

Een interessante video rond dit onderwerp: #link("https://www.youtube.com/watch?v=CGmdvdXoJ-8")[_The world is awful. The world is much better. The world can be much better._] (Rational Animations)

=== Wat is enhancement? <sec:wat-is-enhancement>

We kunnen hier wat onderscheiden maken:

+ *Genezen* (_to cure_, therapie): MRI-scans voor de behandeling van tumoren om ziekten te verhelpen en gezond te worden.
+ *Voorkomen* (_to prevent_, therapie): een injectie tegen griep als preventie van een mogelijke ziekte in de nabije toekomst.
+ *Verbeteren* (_to enhance_, niet-therapeutisch): gezonde mensen fysiek of cognitief sterker maken.

Genezen en voorkomen zijn nog geen enhancement: dat zijn technologieën om mensen te helpen hun gezonde toestand te herstellen of te behouden. Enhancement is het verbeteren van cognitieve en fysieke prestaties. Het gaat dus verder dan het normale of natuurlijke menselijke vermogen, en het gebeurt met (bio)technologie. Normaal betekent hier statistisch normaal: wat de meeste mensen kunnen (bv. een IQ van 100). Denk aan een pil die je IQ verhoogt, of een behandeling die je veel sterker maakt.

#figure(
  text(size: 0.85em, fletcher.diagram(
    spacing: (24mm, 9mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node-inset: 6pt,
    fletcher.node((1.5, 0), [*Technologische ingrepen*]),
    fletcher.node((0.5, 1), [*Therapie*]),
    fletcher.node((3, 1), [*Enhancement*]),
    fletcher.node((0, 2), [*Genezen*]),
    fletcher.node((1, 2), [*Voorkomen*]),
    fletcher.node((3, 2), [*Verbeteren*]),
    fletcher.node((0, 3), text(fill: schoolGray)[MRI-scans bij \ tumoren], stroke: none),
    fletcher.node((1, 3), text(fill: schoolGray)[griepinjectie], stroke: none),
    fletcher.node((3, 3), text(fill: schoolGray)[pil voor hoger IQ, \ steroïden, CRISPR], stroke: none),
    fletcher.edge((1.5, 0), (0.5, 1), "-|>"),
    fletcher.edge((1.5, 0), (3, 1), "-|>"),
    fletcher.edge((0.5, 1), (0, 2), "-|>"),
    fletcher.edge((0.5, 1), (1, 2), "-|>"),
    fletcher.edge((3, 1), (3, 2), "-|>"),
  )),
  caption: [Therapie (genezen, voorkomen) versus enhancement (verbeteren), met voorbeelden],
  label: <fig:therapie-enhancement>,
)

*Fysieke verbetering:* sneller en langer rennen, zware lichamelijke arbeid.

*Cognitieve verbetering:* geheugen, intelligentie, langer studeren.

Een paar voorbeelden:

- Bètablokkers om harder, sneller en langer te werken.
- Nanotechnologie om neuraal weefsel te verbinden met elektronische circuits.
- Anabole steroïden om spierweefsel op te bouwen en de lichaamsmassa te vergroten.
- CRISPR om intelligente kinderen te krijgen.

De tekst noemt ook een mooier lichaam en betere morele beslissingen (_moral enhancement_). Verwant is *medicalisering*: steeds meer toestanden medisch behandelen, zoals zwangerschap en bevalling. Daar is het doel voorkomen, niet genezen.

=== Link met duurzaamheid <sec:link-duurzaamheid>

*Individueel*: sterkere mogelijkheden geven je een hoger diploma en dus een hoger loon.

*Collectief*: productievere mensen leiden tot meer ondernemingen, meer werk, minder armoede en meer overheidsinkomsten.

Dat sluit aan bij de intragenerationele rechtvaardigheid uit @sec:sociale-voorwaarden.

=== Het onderwerp waar het over gaat <sec:onderwerp>

Het gaat hier specifiek over de mens en zijn prestaties, niet over betere computers of andere dieren. Een AI kan je helpen om een betere tekst te schrijven, maar dan gaat het om jouw prestatie die verbetert.

=== Waar het niet over gaat <sec:waar-het-niet-over-gaat>

Het gaat *niet* over:
- andere dieren
- betere huizen of computers zelf
- natuurlijke groei of onderwijs zonder technologie
- statistische normaliteit (wat de meerderheid kan, niet wat wenselijk is)
- uiterlijk, zoals blauwe ogen of blond haar

Het gaat om het verbeteren van de mens _door_ technologie.

== Evalueren van enhancement <sec:evalueren-enhancement>

Er zijn vier posities die je kunt innemen:

+ *Ontoelaatbaar* (_impermissible_): "Je mag geen technologie gebruiken." Het is moreel fout, je overtreedt een norm.
+ *Toegestaan* (_permissible_): "Het is oké om technologie te gebruiken." Dat is moreel neutraal, dus technologie is een optie die je mag gebruiken maar niet moet.
+ *Verplicht* (_obligatory_): "Je moet technologie gebruiken." Er is geen morele keuze meer, want het is meer dan optioneel.
+ *Supererogatoir*: "Het is goed om technologie te gebruiken, maar niet verplicht." Meer dan optioneel, minder dan verplicht. Je krijgt geen straf als je het niet doet, maar het is wel goed als je het doet (bv. notities naar een zieke medestudent brengen).

#figure(
  text(size: 0.85em, fletcher.diagram(
    spacing: (8mm, 6mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node-inset: 6pt,
    fletcher.node((0, 0), [*Ontoelaatbaar*]),
    fletcher.node((1, 0), [*Toegestaan*]),
    fletcher.node((2, 0), [*Supererogatoir*]),
    fletcher.node((3, 0), [*Verplicht*]),
    fletcher.edge((0, 0), (1, 0), "-|>"),
    fletcher.edge((1, 0), (2, 0), "-|>"),
    fletcher.edge((2, 0), (3, 0), "-|>"),
    fletcher.node((0, 1), text(fill: schoolGray)[Sandel \ (conservatief)], stroke: none),
    fletcher.node((1, 1), text(fill: schoolGray)[Buchanan, \ Sparrow (bijwerkingen)], stroke: none),
    fletcher.node((3, 1), text(fill: schoolGray)[Savulescu \ (liberaal)], stroke: none),
  )),
  caption: [De vier evaluatieve posities, van "mag niet" naar "moet", met de auteurs uit de literatuur],
  label: <fig:posities>,
)

=== Argumenten over enhancement <sec:argumenten-enhancement>

*Herhaling van ethiek:*

+ Deontologisch (plichtethiek, Kant): 'in principe', ongeacht de effecten. Iets is in alle gevallen goed of slecht (bv. iemand pijn doen zonder reden is altijd fout).
+ Consequentialistisch (Bentham): goede en slechte effecten (voorzien en beoogd). Je weegt de goede en slechte aspecten af en trekt daaruit een conclusie. Een voorzien effect is niet altijd bedoeld. Als je met de auto rijdt, weet je dat je uitlaatgassen uitstoot, maar dat is niet je doel.
+ Deugdethisch (Aristoteles): iets is goed of slecht omdat het een morele eigenschap uitdrukt (moed, loyaliteit, ...).

De meeste argumenten hebben een consequentialistisch karakter. Een moreel argument heeft altijd deze vorm:

#argument(([Deontologisch / consequentialistisch / deugdethisch argument],), [Verbetering is (on)toegestaan of verplicht])

=== Posities in de literatuur <sec:posities-literatuur>

+ Conservatief: ontoelaatbaar (Sandel), zowel in principe als consequentialistisch (slechte effecten).
+ Liberaal:
  - Toegestaan (Buchanan).
  - Toegestaan, maar er zijn bijwerkingen (Sparrow).
  - Verplicht (Savulescu), consequentialistisch: goede effecten.

=== Wat is de rol van een filosoof hier? <sec:rol-filosoof>

- Conceptuele verduidelijking (wat is enhancement?)
- Aannames detecteren (bv. dat genezen en verbeteren duidelijk te scheiden zijn)
- Argumenten onderzoeken (kloppen de premissen?)
- Redeneringen onderzoeken (volgt de conclusie echt uit de premissen?)

In de literatuur zie je dat terug in vier soorten papers. Iemand stelt een positie en argument voor, en een ander antwoordt met kritiek. De eerste auteur reageert daarop, en een systematisch overzicht zet alle posities naast elkaar.

=== Hoe bekijken we een argument? <sec:hoe-argument>

#theorie(title: "Hoe een argument bekijken")[

+ Het argument in standaardvorm zetten: premissen (P) en conclusie (C).
+ Per premisse kijken wat voor claim het is. Een *beschrijvende* (empirische) claim zegt wat het geval is ("het regent niet") en kan je verifiëren of falsifiëren. Een *normatieve* (evaluatieve) claim zegt wat het geval zou moeten zijn ("je mag niet liegen").
+ Problemen zoeken: met een premisse, met de conclusie (volgt ze echt?) of met een *aanname*. Een aanname is iets wat je expliciet of impliciet voor waar neemt, zonder er een argument voor te geven.
]

#examenbox[
  Typische vraag: (1) leg stelling X uit, (2) geef het gevraagde argument vóór of tegen in standaardvorm, (3) leg uit waarom dat argument precies werkt (vóór of tegen X). Deel 3 is het belangrijkste.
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
    [Billijkheid], [fysieke enh.], [ontoelaatbaar], [gevolg: unfairness],
    [Welzijn], [genetische manip.], [*verplicht*], [consequentialistisch],
    [Menselijke natuur], [genetische manip.], [ontoelaatbaar], [in principe (variant van ID)],
  ),
  caption: [Overzicht van de argumenten. Enkel het welzijnsargument is een argument vóór enhancement.],
  label: <tab:overzicht-argumenten>,
)

De les noemt het derde algemene argument (gezondheid) ook het natuurargument. Het wapenwedloopargument komt uit de tekst, zie @sec:wapenwedloop-argument[sectie].

== Algemene argumenten <sec:algemene-argumenten>

Algemene argumenten gelden voor elke vorm van enhancement. Alle drie zijn het argumenten _tegen_ cognitieve en fysieke verbetering.

=== Het intelligent design-argument <sec:intelligent-design-argument>

#argument(
  ([De wereld is hiërarchisch], [Het veranderen van de hiërarchie is moreel verkeerd]),
  [Verbetering is ontoelaatbaar],
)

*(P1) De wereld is hiërarchisch* \
Beschrijvende claim: alles (God, mensen, dieren, enz.) heeft een vaste, duidelijk onderscheiden plaats. Dat leunt op *essentialisme*: alle leden van een groep delen een eigenschap die enkel zij hebben. De tekst noemt die rangorde de *Scala Naturae* (ladder van het leven). Genezen brengt je terug naar je plaats en mag, verbeteren tilt je erboven en mag niet.

*(P2) Het veranderen van de hiërarchie is moreel verkeerd* \
Normatieve claim. Ze rust op een deelargument:

#argument(
  ([De structuur van de wereld is Gods product], [Het veranderen van Gods product is respectloos]),
  [Het veranderen van de hiërarchie is moreel verkeerd],
)

Het is dus fout om de hiërarchie aan te passen, omdat je dan de goddelijke orde schendt.

*Problemen met het argument:*

#problemen(
  [(P1) de wereld is hiërarchisch], [Er is (waarschijnlijk) geen unieke en universele eigenschap die alle en enkel mensen hebben. Volgens de evolutietheorie lopen mens en dier in elkaar over.],
  [(P2) moreel verkeerd], [Het darwinisme suggereert dat er geen Intelligent Ontwerper is. Verbetering kan dus ook niet respectloos zijn tegenover die ontwerper.],
  [Aanname 1: verbetering verstoort de hiërarchie], [Niet alle verandering leidt tot een revolutie. Gewoon omdat iemand sneller gaat lopen, verandert hij niet van plaats in de hiërarchie.],
  [Aanname 2: God is conservatief], [De intentie van God kennen we niet, dus je kan niet zeggen dat God niet wil dat we ons verbeteren. Als je het omdraait en zegt dat God wél wil dat we ons verbeteren, dan draai je het argument om: dan is het respectloos om _niet_ te verbeteren.],
)

=== Het gelijkheidsargument <sec:gelijkheidsargument>

#argument(
  ([Verbetering versterkt of veroorzaakt ongelijkheid], [Ongelijkheid heeft een ongewenst maatschappelijk gevolg]),
  [Verbetering is ontoelaatbaar],
)

*(P1) Verbetering versterkt of veroorzaakt ongelijkheid* \
Empirische, niet-morele claim. Ze beschrijft de stand van zaken in de wereld, en je kan ze verifiëren of falsifiëren met data.

De tekst schetst het ergste geval. De rijken worden slimmer en sterker en de armen blijven achter. Sommigen vrezen dat we zo op termijn met twee soorten mensen overblijven: de 'posthumane' individuen en de rest.

*(P2) Ongelijkheid heeft een ongewenst maatschappelijk gevolg* \
Lijkt op zich juist, want ongelijkheid kan ongewenste gevolgen hebben voor de maatschappij. Het is een consequentialistische claim, want ongelijkheid is hier slecht _door de gevolgen_ en niet op zich.

*Problemen met (P1):*

#problemen(
  [Probleem 1], [Er is niet genoeg data om dit te zeggen: de technologieën bestaan nog niet (of niet lang genoeg). Het is ook moeilijk om de impact van verbetering op ongelijkheid te meten, omdat er veel factoren meespelen.],
  [Probleem 2], [Verbetering kan de ongelijkheid ook verminderen. Medicatie kan armere mensen bevoordelen: bv. modafinil zorgt voor meer focus, waardoor je langer en beter kan werken, een hoger loon haalt en uit de armoede raakt.],
  [Probleem 3], [De technologie kan goedkoper worden en voor iedereen beschikbaar zijn, waardoor er geen ongelijkheid ontstaat.

  _Tegenargument:_ een lagere prijs is niet gegarandeerd. Vandaag zijn heel veel technologieën nog altijd duur, dus logisch dat dat ook voor enhancement kan gelden.],
)

*Problemen met (P2):*

#problemen(
  [Probleem 1], [Ongelijkheid is niet altijd slecht voor een maatschappij. Een dokter verdient meer dan de meeste mensen. Dat is ongelijk, maar anders zou bijna niemand dokter worden. Meer dokters betekent een gezondere samenleving.],
  [Probleem 2], [De voordelen van verbetering kunnen opwegen tegen de ongelijkheid. Cognitief: bio-enhancement kan een wetenschapper helpen om sneller een therapie tegen kanker te vinden. Fysiek: je kan je verbeteren zodat je beter, langer en harder kan werken. Dan verdien je meer en is er minder armoede (_heel ideaal wereldbeeld_). Merk op: dit is zelf een consequentialistische veronderstelling.],
)

#block(sticky: true)[*Problemen met (C):* stel dat beide premissen juist zijn, is een verbod dan de oplossing?]

#problemen(
  [Probleem 1: zwarte markt], [Enhancement wordt illegaal en heel duur, zodat alleen rijken het kopen. Er ontstaat ook criminaliteit rond (zoals bij drugs) en ander crimineel gedrag (moord, manipulatie, enz.).],
  [Probleem 2: totale ban mislukt], [Mensen ontsnappen altijd aan een verbod, dus de ongelijkheid blijft toch.],
  [Probleem 3: bewaking], [Controleren botst met het recht op privacy.],
)

*Probleem met de aanname: verbetering is een product van de markt (niet van de staat).* \
De staat kijkt alleen naar de schadelijke gevolgen. Toch kan de staat verbetering ook zelf verspreiden en reguleren via gratis toegang of subsidies (zoals bij onderwijs), zodat de ongelijkheid net daalt.

#figure(
  text(size: 0.7em, fletcher.diagram(
    spacing: (4mm, 10mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node-inset: 4pt,
    let r(pos, body) = fletcher.node(pos, text(fill: schoolRed, body), stroke: schoolRed + 0.6pt),
    let re(from, to) = fletcher.edge(from, to, "-|>", stroke: schoolRed),
    r((0, 0), [Te weinig data]),
    r((1, 0), [Kan ongelijkheid \ ook verminderen]),
    r((2, 0), [Technologie wordt \ goedkoper]),
    r((3, 0), [Ongelijkheid niet \ altijd slecht]),
    r((4, 0), [Voordelen wegen op \ tegen ongelijkheid]),
    fletcher.node((1, 1), [*(P1)* Verbetering versterkt \ of veroorzaakt ongelijkheid]),
    fletcher.node((3.5, 1), [*(P2)* Ongelijkheid heeft \ een ongewenst gevolg]),
    fletcher.node((2.25, 2), [*(C)* Verbetering is \ ontoelaatbaar]),
    re((0, 0), (1, 1)), re((1, 0), (1, 1)), re((2, 0), (1, 1)),
    re((3, 0), (3.5, 1)), re((4, 0), (3.5, 1)),
    fletcher.edge((1, 1), (2.25, 2), "-|>"),
    fletcher.edge((3.5, 1), (2.25, 2), "-|>"),
    r((0.5, 3), [Zwarte markt]),
    r((1.75, 3), [Totale ban \ mislukt]),
    r((2.9, 3), [Bewaking botst \ met privacy]),
    r((4, 3), [Aanname: enkel de markt, \ de staat kan ook]),
    re((0.5, 3), (2.25, 2)), re((1.75, 3), (2.25, 2)), re((2.9, 3), (2.25, 2)), re((4, 3), (2.25, 2)),
  )),
  caption: [Het gelijkheidsargument: de premissen (P1, P2) leiden tot (C), elk rood bezwaar valt het onderdeel aan waar de pijl naartoe wijst],
  label: <fig:gelijkheidsargument>,
)

=== Het gezondheidsargument <sec:gezondheidsargument>

#argument(
  ([Enhancement heeft een onwenselijk gezondheidseffect],),
  [Enhancement is ontoelaatbaar],
)

*(P)* is een empirische claim.

#problemen(
  [(P)], [Niet waar voor alle enhancement, bv. een hoogtestage in het wielrennen, die wel toegelaten is: je lichaam maakt er meer rode bloedcellen door aan.],
  [Aanname: onwenselijke effecten zijn beslissend], [Veel risicovolle sporten zijn toch toegestaan, zoals bergbeklimmen (avontuurlijke sporten) en voetbal of tennis (contact(loze) sporten). Zolang mensen geïnformeerd zijn, weegt *autonomie* zwaarder dan risico.],
)

Stel dat iemand gezondheidsschade genoeg vindt voor een verbod op enhancement, maar niet voor een verbod op bergklimmen. Die maakt dan een uitzondering zonder te zeggen waarom. Dat is *exceptionalisme*, en dus *inconsistent*.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { (bottom: 0.3pt + luma(200)) },
    inset: (x: 5pt, y: 4pt),
    align: left,
    [], [*Gelijkheidsargument*], [*Gezondheidsargument*],
    [Conclusie], table.cell(colspan: 2)[enhancement is ontoelaatbaar (beide)],
    [Karakter], table.cell(colspan: 2)[consequentialistisch: slecht door de gevolgen (beide)],
    [Onwenselijk gevolg], [ongelijkheid in de samenleving], [schade aan de gezondheid],
    [Premissen], [(P1) empirisch, (P2) consequentialistisch], [(P) empirisch],
  ),
  caption: [Gelijkheids- vs. gezondheidsargument],
  label: <tab:gelijkheid-gezondheid>,
)

== Specifieke argumenten <sec:specifieke-argumenten>

Dit zijn argumenten die alleen gelden voor een bepaald type enhancement.

=== Billijkheidsargument (fysieke enhancement) <sec:billijkheids-argument>

#argument(
  ([Enhancement leidt tot unfairness],),
  [Enhancement is ontoelaatbaar],
)

*Probleem met (P):* enhancement kan de unfairness net verkleinen. Dat kan je zelf als argument schrijven:

#argument(
  ([Hoogtestage kan zeer duur zijn], [Sommige middelen kunnen goedkoop zijn]),
  [Middelen kunnen de kloof verkleinen],
)

In het wielrennen is een hoogtestage duur maar toegestaan. Goedkopere fysieke enhancement met hetzelfde effect maakt de sport dus net eerlijker.

*Probleem met de aanname: unfairness volstaat voor een verbod.* \
Een dure hoogtestage is ook unfair en toch toegestaan. Opnieuw *exceptionalisme – inconsistentie*.

=== Welzijnsargument (genetische manipulatie) <sec:welzijns-argument>

Van de besproken argumenten is dit het enige _vóór_ enhancement, en het gaat het verst: verbetering is verplicht (Savulescu).

#argument(
  ([Welzijn is de hoogste waarde], [Genetische manipulatie leidt tot meer welzijn]),
  [Genetische manipulatie is verplicht],
)

(P1) is normatief: je beargumenteert iets vanuit een norm. (P2) is beschrijvend: je neemt aan of beschrijft dat het zo is. Het argument werkt in twee stappen:

*1. Slechte genen* = een dispositie voor een ziekte. \
Slechte genen kunnen leiden tot genetische ziektes, kanker of hartziektes. Als we die kans kunnen wegnemen, is het immoreel om _niet_ in te grijpen (consequentialisme: welzijn). Autonomie? Niet ingrijpen blijft optioneel: iemand kan zelf kiezen om zijn genen niet te laten aanpassen.

*2. Goede genen* = geen dispositie voor een ziekte. \
Hier zit de stap van Savulescu: *consistentie*. Als welzijn de hoogste waarde is en we naar het hoogste welzijn moeten streven, dan geldt dat ook voor mensen die al gezond zijn. Ook wie goede genen heeft, moet je dan aanpassen zodat zijn welzijn (en autonomie) nog stijgt. Dus is genetische manipulatie voor iedereen verplicht.

#figure(
  text(size: 0.85em, fletcher.diagram(
    spacing: (14mm, 11mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node-inset: 6pt,
    fletcher.node((0, 0), [*(P1)* Welzijn is \ de hoogste waarde]),
    fletcher.node((2, 0), [*(P2)* Genetische manipulatie \ leidt tot meer welzijn]),
    fletcher.node((1, 1), text(fill: schoolGray)[P1 + P2], stroke: none),
    fletcher.node((0, 2), [*Slechte genen* \ niet ingrijpen is immoreel \ (dus ingrijpen)]),
    fletcher.node((2, 2), [*Goede genen* \ ook verbeteren \ (consistentie met P1)]),
    fletcher.node((1, 3.2), [*(C)* Genetische manipulatie \ is verplicht]),
    fletcher.edge((0, 0), (1, 1), "-"),
    fletcher.edge((2, 0), (1, 1), "-"),
    fletcher.edge((1, 1), (0, 2), "-|>"),
    fletcher.edge((1, 1), (2, 2), "-|>"),
    fletcher.edge((0, 2), (1, 3.2), "-|>"),
    fletcher.edge((2, 2), (1, 3.2), "-|>"),
  )),
  caption: [Het welzijnsargument van Savulescu: twee takken die samen tot "verplicht" leiden],
  label: <fig:welzijnsargument>,
)

*Probleem met (C): onwenselijk neveneffect.* \
Wie bepaalt welke genen goed zijn? Als gezonde mensen zich moeten aanpassen aan het huidige succesideaal (bv. witte mannelijke suprematie), daalt de diversiteit. Dat lijkt op eugenetica.

=== Menselijke natuur-argument (genetische manipulatie) <sec:menselijk-natuur-argument>

Dit is een seculiere variant van het intelligent design-argument: daar mocht je de hiërarchie niet aanpassen, hier de menselijke natuur niet.

#argument(
  ([Menselijke natuur veranderen is ontoelaatbaar],),
  [Genetische manipulatie is ontoelaatbaar],
)

De tekst geeft ook een variant zonder God. Onvolmaaktheid en *kwetsbaarheid maken het leven waardevol* ("Alles van waarde is weerloos", Lucebert), en dat verlies je door verbetering.

*Kritiek:* kwetsbaarheid is ook een bron van veel ellende, en verbetering maakt je maar op één vlak minder kwetsbaar, niet onkwetsbaar.

*Problemen met (P):*

#problemen(
  [Probleem 1], [Het concept "menselijke natuur" is _onduidelijk_ (alle personen?), _betwijfelbaar_ (veel variatie) en _oncontroleerbaar_. Bovendien veranderen we de natuur al eeuwen via selectieve teelt en fokkerij.],
  [Probleem 2], [We passen onze natuur al aan met haarknippen, kledingstijl en de zonnebank of tandzorg. Wie genetische manipulatie uitzondert zonder relevant verschil, doet aan *exceptionalisme*.],
  [Probleem 3 (tekst)], [Verbetering zit zelf in onze natuur: de mens gebruikt al 2 miljoen jaar technologie (stenen werktuigen van Oldowan).],
)

#block(sticky: true)[*Problemen met (C):* stel dat (P) klopt, volgt de conclusie er dan uit?]

#problemen(
  [Probleem 1], [Menselijke natuur impliceert overerfbaarheid (via genen, van generatie op generatie). Genetische manipulatie impliceert geen transfer: je kan je eigen genen aanpassen zonder dat je kinderen die aanpassing erven.],
  [Probleem 2], [Menselijke natuur is een populatieconcept, terwijl genetische manipulatie louter individueel kan zijn.],
)

*Probleem met de aanname: menselijke natuur is goed.* \
Dat klopt niet noodzakelijk: wat vroeger hielp overleven (bv. extreme gretigheid of hamsteren) is vandaag vaak schadelijk. Zulke onwenselijke eigenschappen kun je beter verbeteren.

== Aannames <sec:aannames>

Wie tegen enhancement is (de conservatieve positie), steunt vaak op een van twee aannames:

+ Er is een duidelijk onderscheid tussen *genezen* en *verbeteren*.
+ Er is een duidelijk onderscheid tussen *voorkomen* en *verbeteren*.

De redenering is dan: therapie (genezen, voorkomen) is goed, verbeteren is slecht.

Let op: als je kritiek geeft op die aanname, zeg je _niet_ dat verbetering nooit een probleem is, of dat verbeteren toelaatbaar of verplicht is. Je zegt alleen dat het onderscheid geen goede basis is om over enhancement te oordelen.

=== Genezen en verbeteren <sec:genezen-verbeteren>

Ziekte is een spectrum, vergelijkbaar met een *berg zand*. Drie zandkorrels zijn geen berg en drie miljard wel, maar niemand kan precies zeggen waar de berg begint. Ook bij ziekte en gezondheid is een scherpe grens afwezig.

Een voorbeeld: een migrainemedicijn met als neveneffect +30 IQ.

#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let x(iq) = (iq - 50) / 10 * 1.4
    rect((x(66), -0.25), (x(74), 0.25), fill: luma(225), stroke: none)
    content((x(70), 0.55), text(size: 0.75em, fill: schoolGray)[grijze zone])
    line((x(50), 0), (x(140), 0), mark: (end: ">"))
    for iq in (60, 70, 90, 100, 130) {
      line((x(iq), -0.12), (x(iq), 0.12))
      content((x(iq), -0.45), text(size: 0.8em)[#iq])
    }
    content((x(140), -0.45), text(size: 0.8em)[IQ])
    line((x(60), 0.9), (x(90), 0.9), mark: (end: ">"), stroke: schoolGreen + 1.2pt)
    content((x(75), 1.25), text(size: 0.8em, fill: schoolGreen)[genezing: OK])
    line((x(100), 0.9), (x(130), 0.9), mark: (end: ">"), stroke: schoolRed + 1.2pt)
    content((x(115), 1.25), text(size: 0.8em, fill: schoolRed)[verbetering: ontoelaatbaar])
    content((x(70), -0.9), text(size: 0.75em)[grens 70 = conventie])
  }),
  caption: [Hetzelfde medicijn, +30 IQ: bij IQ 60 noemen we het genezing, bij IQ 100 verbetering],
  label: <fig:iq-grens>,
)

- Een student met IQ 100 neemt het bewust voor het neveneffect. Dat is verbetering, en voor een conservatief dus ontoelaatbaar.
- Een student met IQ 60 (cognitieve beperking) neemt hetzelfde middel om dezelfde reden. Daar heeft niemand een moreel probleem mee, want het is genezing.

Waar stopt genezing dan en begint verbetering? Handboeken leggen de grens op 70, maar dat is gewoon een afspraak (conventie). In het IQ zelf zit er geen sprong tussen 69 en 71.

Als er geen duidelijke lijn is, kan je dus niet altijd zeggen "ontoelaatbaar want verbetering" of "toelaatbaar want genezing". De aanname is geen goede basis voor ethische reflectie.

De tekst vindt het argument van de conservatieven wel correct, maar het helpt minder dan het lijkt. Daar zijn drie redenen voor:

+ Het onderscheid is enkel moreel relevant als de grens duidelijk is. Is de grens onduidelijk, dan zijn ook de implicaties onduidelijk, en kan je voor de grijze zone geen conclusie trekken.
+ De morele relevantie geldt dus alleen voor duidelijke gevallen. Je kan het onderscheid gradueel maken: hoe therapeutischer een ingreep, hoe aanvaardbaarder. Maar dat verwart een _epistemisch_ onderscheid (hoe zeker we zijn dat iets verbetering is) met een _ontologisch_ onderscheid (of het effectief verbetering is). De stelling ging over de morele relevantie van dat laatste.
+ Zelfs duidelijke verbeteringen hebben vaak een therapeutisch of preventief karakter. Een IQ van 110 naar 130 verhogen kan preventief werken, omdat negatieve gevoelens zoals frustratie en angst samenhangen met stoornissen zoals depressie.

=== Voorkomen en verbeteren <sec:voorkomen-verbeteren>

Voorkomen is goed, verbeteren is fout. Dat steunt op de aanname dat er een duidelijke grens is tussen beide.

Maar dezelfde technologie kan tegelijk verbeteren _en_ voorkomen. Neem opnieuw de student met IQ 100 die het middel neemt om slimmer te worden. Zonder het middel zou hij door de studiedruk angst en depressie krijgen, met problemen met zijn immuniteit als gevolg. Het middel verbetert hem dus, maar voorkomt tegelijk een ziekte.

Je kan dus niet altijd oordelen op basis van het onderscheid tussen voorkomen en verbeteren, want sommige middelen doen allebei. De aanname is opnieuw geen goede basis voor ethiek.

=== Het verschil tussen beide kritieken <sec:verschil-kritieken>

Beide kritieken zeggen dat er geen onderscheid is, maar om een andere reden:

#table(
  columns: (1fr, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt) } else { none },
  inset: (x: 5pt, y: 4pt),
  [*Genezen – verbeteren*], [*Voorkomen – verbeteren*],
  [Geen onderscheid door *onwetendheid*: we weten niet waar de grens ligt (grijze zone).], [Geen onderscheid door *kennis*: we weten net dat het middel beide effecten tegelijk heeft.],
)

== Aanvullingen uit de tekst <sec:aanvullingen-tekst>

De tekst op Toledo (hoofdstuk 9 "Verbetering") is ook leerstof. Wat in de les niet aan bod kwam en niet in de delen hierboven past, staat hier.

=== Het wapenwedloop-argument <sec:wapenwedloop-argument>

Naast de drie algemene argumenten uit @sec:algemene-argumenten[sectie] geeft de tekst nog een argument tegen (Frank, 1985):

#argument(
  ([Je verbetert jezelf vooral voor een competitief voordeel, dus sneller dan de anderen], [Doet iedereen dat, dan blijft de rangorde gelijk en verspil je middelen]),
  [Verbetering is onwenselijk],
)

Je wil dus niet slim zijn, maar slimmer dan de rest. Als iedereen dat probeert, staat iedereen op dezelfde plaats als ervoor, alleen heeft iedereen veel geld en moeite verloren.

*Probleem:* het argument steunt op empirische aannames, zoals dat de techniek bij iedereen hetzelfde werkt, dat iedereen meedoet en dat de neveneffecten per saldo negatief zijn. Die gelden niet voor elke techniek, dus werkt het niet als algemeen argument.

=== Medisch en niet-medisch verbeteren <sec:medisch-niet-medisch>

Naast de twee onderscheiden uit @sec:aannames[sectie] geeft de tekst nog een derde. Critici verwerpen meestal alleen _medische_ verbetering: de fiets willen ze niet verbieden, ook al verplaats je je ermee sneller. Dan moeten ze medisch van niet-medisch kunnen scheiden. Ook die grens is vaag, want dezelfde stof kan allebei zijn: bietensap kan je drinken om beter te presteren, maar een arts kan het je ook aanraden tegen een te hoge bloeddruk.

Critici willen vooral deze verbeteringen verbieden:

- 'smart drugs' om je concentratie en creativiteit te versterken
- cosmetische chirurgie om kraaienpootjes te verwijderen, een grote neus te verkleinen of overtollig vet weg te zuigen
- ingrijpen op het genoom om de levensverwachting te verhogen
- genetische doping voor betere atletische prestaties
- chips of andere elektronica in ons lichaam om sterker of slimmer te worden
- mensen verkleinen (embryoselectie) om hun ecologische voetafdruk te verkleinen

Je zou kunnen zeggen: medisch is alles wat oorspronkelijk tegen ziekte ontwikkeld werd. Maar of een techniek voor genezing ontwikkeld werd, is historisch toeval en zegt niets over de techniek zelf. Historische trajecten zijn bovendien onvoorspelbaar, dus je zou je indeling regelmatig moeten herzien. En er bestaat veel onduidelijkheid over wat een zieke toestand is, net zoals de grens bij de berg zand.

=== Verbetering door genezing <sec:verbetering-door-genezing>

Positieve bijwerkingen vinden tegenstanders geen probleem: een migrainepatiënt mag het migrainemiddel nemen, ook al stijgt zijn IQ erdoor. Je kan dat verdedigen met het verschil tussen een *geïntendeerd* en een *niet-geïntendeerd* effect. In het eerste geval neem je het middel om slimmer te worden, in het tweede tegen migraine.

Maar de gewone geneeskunde verbetert zelf ook. Als we ziektes genezen, verlengen we het leven, en medicijnen voor ouderen laten een oud lichaam meer doen dan statistisch normaal is. Het doel van de geneeskunde en dat van de verbeterkunde hangen dus nauw samen.

Critici waarschuwen wel voor *pathologisering*: gezonde toestanden zoals verlegenheid als ziekte labelen om behandeling vergoed te krijgen. De tekst toont ook dat techniek niet waardeneutraal is, omdat ontwerpers er eigen waarden in leggen.

#examenbox[
  Te kennen: de slides met de uitleg erbij en de tekst op Toledo (de delen met "(tekst)" en @sec:aanvullingen-tekst[sectie] komen daaruit). De literatuurlijst hoef je niet te lezen.
]
