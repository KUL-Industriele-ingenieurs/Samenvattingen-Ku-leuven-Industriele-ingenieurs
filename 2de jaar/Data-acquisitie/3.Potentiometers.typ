#import "../../school-template.typ": *

// BRON: Slides/3.potentiometers.pdf | Samenvatting DAQ p.10-12
//       Samenvatting 2024-2025 p.12 | Samenvatting 1ste versie p.1 | examenvragen 2016, 23-24, 25-26

= Potentiometers <ch:potentiometer>

Een *verplaatsingssensor* meet de translatie van een punt langs een lijn of de rotatie rond een as. Je komt hem ook tegen binnenin andere sensoren, omdat druk, temperatuur, koppel en versnelling vaak eerst in een verplaatsing worden omgezet. De eenvoudigste verplaatsingssensor is de *resistieve potentiometer*: een weerstand $R_"pot"$ met een loper (wiper) die met de beweging meeschuift (@fig:L3-types).

== Werkingsprincipe en eigenschappen <sec:poti-principe>

De potentiometer is een *spanningsdeler*. Over de volledige weerstand $R_"pot"$ staat de excitatiespanning $e_"ex"$. De loper staat op positie $x_"in"$ van de totale slag $x_"tot"$. Omdat de weerstand gelijkmatig over de slag verdeeld is, ligt onder de loper de weerstand $R_"pot" x_"in" \/ x_"tot"$.

Zonder belasting loopt door het hele element dezelfde stroom $i$. De uitgangsspanning $e_"uit"$ is dus het aandeel van die onderste weerstand in het totaal, en dat verband is exact lineair:

#frm(
  "Onbelaste potentiometer",
  $e_"uit" / e_"ex" = x_"in" / x_"tot"$,
  [De uitgangsspanning is evenredig met de positie van de loper.],
)

met $e_"uit"$ de spanning tussen loper en ground [V], $e_"ex"$ de excitatiespanning over de volledige potentiometer [V], $x_"in"$ de positie van de loper (lengte of hoek) [m of °] en $x_"tot"$ de totale slag van de potentiometer [m of °].

#grid(
  columns: (1fr, 1.15fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L3-types.png", width: 95%),
    caption: [Translatie-, enkelslag- en meerslagpotentiometer],
    label: <fig:L3-types>,
  ),
  table(
    columns: (auto, 1fr),
    table.header([*Eigenschap*], [*Typische waarden*]),
    [translatie], [$5 "mm"$ tot $50 "cm"$],
    [rotatie], [$10 degree$ tot $50$ omwentelingen],
    [weerstand], [$10 thin Omega$ tot $1 thin "M"Omega$],
    [excitatie], [DC of AC (bij AC zijn DC-storingen weg te filteren)],
  ),
)

In de praktijk kies je meestal DC-excitatie omdat die het eenvoudigst is. Alleen wanneer je heel nauwkeurig moet meten, kies je voor AC-excitatie, omdat je daarmee een DC-offset van een versterker eenvoudig wegfiltert.

=== Materialen en modellen <sec:poti-materialen>

Het materiaal van het weerstandselement bepaalt de resolutie, de wrijving en de levensduur.

#table(
  columns: (auto, 1fr),
  table.header([*Type*], [*Eigenschappen*]),
  [Koolstof (carbon)], [goedkoop, maar beperkte precisie en kortere levensduur],
  [Wire wound], [nauwkeuriger en duurzamer, groot bereik, maar de uitgang gaat in *trapjes*],
  [Geleidend plastic (conductive plastic)], [hoge resolutie, weinig wrijving, lange levensduur, duurst],
)

Bij de wire wound potentiometer springt de loper van winding naar winding. De weerstand verandert daardoor in stapjes (@fig:L3-wirewound-resolutie), wat de *resolutie* beperkt (@sec:resolutie). Koolstof en geleidend plastic (@fig:L3-conductive-plastic) hebben een doorlopende film en daardoor theoretisch oneindige resolutie.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L3-wirewound-resolutie.png", width: 70%),
    caption: [Weerstand stijgt in trapjes (wire wound)],
    label: <fig:L3-wirewound-resolutie>,
  ),
  figure(
    image("assets/L3-conductive-plastic.png", width: 80%),
    caption: [Potentiometers met geleidend plastic],
    label: <fig:L3-conductive-plastic>,
  ),
)

Het tweede probleem is *wrijving*. De loper schuurt over het element, waardoor het slijt en er een wrijvingskracht op het gemeten systeem werkt. Geleidend plastic heeft de laagste wrijving en haalt tot $2$ miljoen rotaties.

Je kiest het type dus vooral op levensduur en budget:
- *Koolstof* (1 à 2 euro): draaiknoppen die je zelden verstelt.
- *Wire wound* (10 à 20 euro): hogere weerstand of groter vermogen.
- *Geleidend plastic* (100 à 200 euro): intensief gebruik.

Een ruime fabriekstolerantie (zoals $plus.minus 20 %$ bij geleidend plastic) is geen probleem, want die werk je weg met een eenmalige kalibratie.

Wrijving, mechanische speling en *stick-slip* (afwisselend kleven en doorschieten) veroorzaken samen *hysteresis*: bij omkeren van richting blijft de loper iets achter. De wisselende contactweerstand van de schuivende loper wekt *contactruis* op.

*Voordelen:*
- *Lineariteit:* ideaal bij onbelaste uitlezing
- *Bereik:* groot, ook voor grotere verplaatsingen

*Nadelen:*
- *Slijtage:* wrijving en mechanische speling
- *Hysteresis:* loper blijft iets achter bij omkeren
- *Contactruis:* wisselende contactweerstand
- *Resolutie (wire wound):* beperkt door de wikkeltreden

=== Maximale excitatiespanning <sec:poti-excitatie>

Een grotere excitatiespanning $e_"ex"$ verhoogt de gevoeligheid ($e_"ex" \/ x_"tot"$), zodat je een sterker signaal krijgt tegenover de ruis. De weerstand $R_"pot"$ warmt dan wel meer op, omdat hij het vermogen $P = e_"ex"^2 \/ R_"pot"$ dissipeert. Stel je $P$ gelijk aan het toegelaten maximum $P_"max"$, dan volgt de hoogste spanning:

#frm(
  "Maximale excitatiespanning",
  $e_"ex" = sqrt(P_"max" R_"pot")$,
  [Boven deze spanning dissipeert de potentiometer meer dan toegelaten.],
)

met $P_"max"$ het maximaal toegelaten vermogen van de potentiometer [W] en $R_"pot"$ de totale weerstand van de potentiometer [$Omega$].

#examenbox[Elke drift op $e_"ex"$ komt één op één in de uitgang terecht. Meet $e_"ex"$ dus continu mee en deel erdoor (*ratiometrische meting*). Dan vallen variaties weg en geldt er geen vaste grens zoals $1 %$. Oefenvraag: zie @sec:ex-mc-potentiometers.]

== Belastingseffect en niet-lineair gedrag <sec:poti-belasting>

De ideale lineaire formule geldt alleen zolang er geen stroom uit de loper wegvloeit. Hangt er een meetinstrument met ingangsweerstand $R_m$ aan de loper, dan staat $R_m$ *parallel* over het onderste deel van de potentiometer. Daardoor daalt de vervangingsweerstand $R_"onder"$ van dat deel en zakt de uitgangsspanning $e_"uit"$. Omdat de grootte van die daling afhangt van de loperpositie, is het verband niet meer lineair.

De belaste spanningsdeler geeft:

#frm(
  "Belaste potentiometer",
  $e_"uit" / e_"ex" = 1 / (x_"tot" / x_"in" + R_"pot" / R_m (1 - x_"in" / x_"tot"))$,
  [Voor $R_"pot" \/ R_m -> 0$ (onbelast) krijg je het lineaire verband $e_"uit" \/ e_"ex" = x_"in" \/ x_"tot"$ terug.],
)

met $R_"pot"$ de totale weerstand van de potentiometer [$Omega$] en $R_m$ de ingangsweerstand van het meetinstrument [$Omega$].

Hoe kleiner $R_m$ tegenover $R_"pot"$, hoe sterker de kromme doorzakt (@fig:L3-belasting a). Aan beide uiteinden klopt de meting altijd, omdat de loper daar rechtstreeks op $0$ of $e_"ex"$ staat.

De grootste absolute fout ligt rond twee derde van de slag. Met $x = x_"in" \/ x_"tot"$ en een kleine verhouding $R_"pot" \/ R_m$ kun je de formule herschrijven:
$ e_"uit" / e_"ex" = x / (1 + (R_"pot" / R_m) x (1 - x)) approx x - (R_"pot" / R_m) x^2 (1 - x) $
De fout is dus ongeveer evenredig met $x^2 (1 - x)$. Die uitdrukking is maximaal bij $x = 2 \/ 3$.

Je kunt de belastingsfout op drie manieren beperken:
- *Hoge ingangsweerstand* ($R_m >> R_"pot"$): de beste keuze voor maximale *spanningsoverdracht* (niet $R_m = R_"out"$, want dat is voor maximale *vermogensoverdracht*).
- *Softwarecorrectie*: de gekende niet-lineaire kromme omkeren in een computer.
- *Compensatieweerstand* $R_"lin" = R_m$ parallel over het bovenste deel (@fig:L3-belasting b). In het midden ($x_"in" = x_"tot" \/ 2$) staat zo dezelfde $R_m$ over beide helften, waardoor de fout daar nul is en elders een kleinere, S-vormige fout overblijft.

#figure(
  image("assets/L3-belasting.png", width: 9.5cm),
  caption: [(a) Belast (doorzakkende curve), (b) compensatie met $R_"lin"$],
  label: <fig:L3-belasting>,
)

== Rekenvoorbeeld: foutenvoortplanting <sec:poti-oefening>

Een draaipotentiometer hangt aan de weerstandsingang van een PLC. De ingangskaart zet de weerstand om in een getal en de PLC rekent dat terug naar een hoek $theta_m$. Je wil weten hoe onzeker die hoek is (@sec:normale-verdeling). De loper raakt niet over de volledige mechanische draaiing het weerstandselement, want aan de uiteinden zit een dode zone. Daarom reken je met de *elektrische* hoek $theta_"max"$, en die heeft zelf een tolerantie.

#oefening(title: "Draaipotentiometer op een weerstandsingang")[
  *Gegeven:* de weerstand boven de loper is $R_2 = R_"pot" (1 + K_M Delta T) (1 - theta \/ theta_"max")$, met
  - $R_"pot" = 10000 plus.minus 1000 thin Omega$, dus $sigma_(R_"pot") = 1000 \/ sqrt(3) thin Omega$, na kalibratie $0.1 thin Omega$
  - $theta_"max" = 265 degree plus.minus 5 degree$, dus $sigma_(theta_"max") = 5 degree \/ sqrt(3)$
  - $K_M = 10^(-4) "/°C"$ en $Delta T = 20 degree"C"$ met $sigma_(Delta T) = 0.1 degree"C"$
  - PLC-kaart: bereik $5 "k"Omega$, dus een hoekbereik van $132.5 degree$, met een resolutiefout van $plus.minus 0.2 thin Omega$, dus $sigma_a = 0.2 \/ sqrt(3) = 0.115 thin Omega$

  *Gevraagd:* de onzekerheid $sigma_(R_2)$ bij $theta = 0$ en bij $theta = theta_"max"$, en de fout $sigma_(theta_m)$ op de gemeten hoek.

  *Oplossing:* de foutbanden zijn rechthoekig verdeeld, vandaar de deling door $sqrt(3)$ (@sec:tolerantie). De hoek $theta$ is de grootheid die je meet en krijgt dus zelf geen onzekerheid ($sigma_theta = 0$). Foutenvoortplanting op $R_2$ geeft dan drie termen:
  $ sigma_(R_2)^2 = ((theta R_"pot" (1 + K_M Delta T)) / theta_"max"^2)^2 sigma_(theta_"max")^2 + (1 - theta / theta_"max")^2 sigma_(R_"pot")^2 + (K_M R_"pot" (1 - theta / theta_"max"))^2 sigma_(Delta T)^2 $

  Bij $theta = 0$ valt de eerste term weg en overheerst de weerstandstolerantie:
  $ sigma_(R_2) = sqrt((1000 / sqrt(3))^2 + (10^(-4) dot 10000 dot 0.1)^2) = 577 thin Omega $
  Na kalibratie blijft daar $sqrt(0.1^2 + 0.1^2) = 0.14 thin Omega$ van over.

  Bij $theta = theta_"max"$ blijft enkel de eerste term, de onzekerheid op de hoek:
  $ sigma_(R_2) = (10000 + 20) / 265 dot 5 / sqrt(3) = 109 thin Omega $

  De PLC rekent de weerstand terug naar een hoek. De schaalfactor is de grootste meetbare hoek gedeeld door het bereik van de kaart:
  $ K = 132.5 / 5000 = 0.0265 thin degree"/"Omega $
  $ sigma_(theta_m) = K sqrt(sigma_(R_2)^2 + sigma_a^2) = 0.0265 dot sqrt(109^2 + 0.115^2) = 2.89 degree $
  De resolutie van de kaart telt dus amper mee. Kalibreren van $R_"pot"$ helpt enkel bij kleine hoeken, want bij $theta_"max"$ bepaalt de tolerantie op $theta_"max"$ de fout.

  Let op: $R_2$ daalt als $theta$ stijgt, dus $theta_m$ is eigenlijk de resterende hoek $theta_"max" - theta$.
]

== Speciale modellen <sec:poti-speciaal>

Een *lineaire potentiometer* (translatiepotentiometer) meet een *rechtlijnige* beweging. Het woord "lineair" slaat hier op die beweging en niet op een lineair verband tussen in- en uitgang. Bij belasting is ook zo'n potentiometer niet-lineair (@sec:poti-belasting). Je kunt lineaire potentiometers op de gewenste lengte bestellen (*length by demand*, @fig:L3-lineaire-potentiometers).

#figure(
  image("assets/L3-lineaire-potentiometers.png", width: 10cm),
  caption: [Lineaire potentiometers op maat],
  label: <fig:L3-lineaire-potentiometers>,
)

Een *joystick* combineert twee potentiometers die loodrecht op elkaar staan. Elke potentiometer meet de uitwijking van de hendel langs één as (@fig:L3-joysticks).

#figure(
  image("assets/L3-joysticks.png", width: 7.5cm),
  caption: [Joystickmodules],
  label: <fig:L3-joysticks>,
)

De examenvragen staan in @ch:examenvragen.
