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

met:
- $e_"uit"$ --- spanning tussen loper en ground [V]
- $e_"ex"$ --- excitatiespanning over de volledige potentiometer [V]
- $x_"in"$ --- positie van de loper (lengte of hoek) [m of °]
- $x_"tot"$ --- totale slag van de potentiometer [m of °]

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

=== Materialen en modellen <sec:poti-materialen>

Het materiaal van het weerstandselement bepaalt de resolutie, de wrijving en de levensduur.

#table(
  columns: (auto, 1fr),
  table.header([*Type*], [*Eigenschappen*]),
  [Koolstof (carbon)], [goedkoop, maar beperkte precisie en kortere levensduur],
  [Wire wound], [nauwkeuriger en duurzamer, groot bereik, maar de uitgang gaat in *trapjes*],
  [Geleidend plastic (conductive plastic)], [hoge resolutie, weinig wrijving, lange levensduur, duurst],
)

Bij de wire wound potentiometer springt de loper van winding naar winding. De weerstand verandert daardoor in stapjes (@fig:L3-wirewound-resolutie), wat de *resolutie* beperkt (@sec:resolutie). Koolstof en geleidend plastic (@fig:L3-conductive-plastic) hebben dat probleem niet.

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

Het tweede probleem is *wrijving*. De loper schuurt over het element, waardoor het slijt en er een wrijvingskracht op het gemeten systeem werkt. Geleidend plastic presteert hier het best.

Als de loper afwisselend kleeft en doorschiet, heet dat *stick-slip*. Wrijving, mechanische speling en *stick-slip* veroorzaken samen *hysteresis*: bij omkeren van richting blijft de loper iets achter. De wisselende contactweerstand van de schuivende loper wekt *ruisspanning* op.

*Voordelen:*
- ideale *lineariteit* (onbelast)
- *groot bereik*, ook voor relatief grote verplaatsingen

*Nadelen:*
- *wrijving* en *slijtage*
- *hysteresis*
- *contactruis*
- wire wound: *resolutie* beperkt door de trapjes

=== Maximale excitatiespanning <sec:poti-excitatie>

Een grotere excitatiespanning $e_"ex"$ geeft een groter signaal en dus een betere signaal-ruisverhouding. De weerstand $R_"pot"$ warmt dan wel meer op, omdat hij het vermogen $P = e_"ex"^2 \/ R_"pot"$ dissipeert. Stel je $P$ gelijk aan het toegelaten maximum $P_"max"$, dan volgt de hoogste spanning:

#frm(
  "Maximale excitatiespanning",
  $e_"ex" = sqrt(P_"max" R_"pot")$,
  [Boven deze spanning dissipeert de potentiometer meer dan toegelaten.],
)

met:
- $P_"max"$ --- maximaal toegelaten vermogen van de potentiometer [W]
- $R_"pot"$ --- totale weerstand van de potentiometer [$Omega$]

In de praktijk kies je een spanning $e_"ex"$ die groot genoeg is voor een goed signaal en klein genoeg om de opwarming te beperken.

#examenbox[Valkuil: elke drift op $e_"ex"$ komt één op één in de uitgang terecht. Meet $e_"ex"$ dus continu mee en deel erdoor (*ratiometrische meting*). Dan vallen variaties weg en geldt er geen vaste grens zoals $1 %$. Oefenvraag: zie @sec:ex-mc-potentiometers.]

== Belastingseffect en niet-lineair gedrag <sec:poti-belasting>

De ideale lineaire formule geldt alleen zolang er geen stroom uit de loper wegvloeit. Hangt er een meetinstrument met ingangsweerstand $R_m$ aan de loper, dan staat $R_m$ *parallel* over het onderste deel van de potentiometer. Daardoor daalt de vervangingsweerstand $R_"onder"$ van dat deel en zakt de uitgangsspanning $e_"uit"$. Omdat de grootte van die daling afhangt van de loperpositie, is het verband niet meer lineair.

De belaste spanningsdeler geeft:

#frm(
  "Belaste potentiometer",
  $e_"uit" / e_"ex" = 1 / (x_"tot" / x_"in" + R_"pot" / R_m (1 - x_"in" / x_"tot"))$,
  [Voor $R_"pot" \/ R_m -> 0$ (onbelast) krijg je het lineaire verband $e_"uit" \/ e_"ex" = x_"in" \/ x_"tot"$ terug.],
)

met:
- $R_"pot"$ --- totale weerstand van de potentiometer [$Omega$]
- $R_m$ --- ingangsweerstand van het meetinstrument [$Omega$]

Hoe kleiner $R_m$ tegenover $R_"pot"$, hoe sterker de kromme doorzakt (@fig:L3-belasting a). Aan beide uiteinden klopt de meting altijd, omdat de loper daar rechtstreeks op $0$ of $e_"ex"$ staat.

De grootste absolute fout ligt rond twee derde van de slag. Met $x = x_"in" \/ x_"tot"$ en een kleine verhouding $R_"pot" \/ R_m$ kun je de formule herschrijven:
$ e_"uit" / e_"ex" = x / (1 + (R_"pot" / R_m) x (1 - x)) approx x - (R_"pot" / R_m) x^2 (1 - x) $
De fout is dus ongeveer evenredig met $x^2 (1 - x)$. Die uitdrukking is maximaal bij $x = 2 \/ 3$.

Je kunt de belastingsfout op drie manieren beperken:
- *Hoge ingangsweerstand* ($R_m >> R_"pot"$): de beste oplossing voor maximale *spanningsoverdracht*.
- *Compensatieweerstand* $R_"lin" = R_m$ parallel over het bovenste deel (@fig:L3-belasting b).
- *Softwarecorrectie*: de gekende kromme corrigeren in een computer.

Voor maximale *spanningsoverdracht* wil je een hoge $R_m$. Bij een meting wil je dus geen maximale *vermogensoverdracht*. Daarvoor moet $R_m$ gelijk zijn aan de uitgangsweerstand $R_"out"$ van de sensor.

Met een compensatieweerstand $R_"lin"$ staat in het midden ($x_"in" = x_"tot" / 2$) dezelfde $R_m$ over beide helften. De deler is daar symmetrisch en de fout is nul, maar elders blijft een kleinere, S-vormige fout over.

#figure(
  image("assets/L3-belasting.png", width: 9.5cm),
  caption: [(a) Belast (doorzakkende curve), (b) compensatie met $R_"lin"$],
  label: <fig:L3-belasting>,
)

== Rekenvoorbeeld: foutenvoortplanting <sec:poti-oefening>

Een PLC-ingangskaart die een potentiometer uitleest, zet de weerstand om in een geheel getal tussen $0$ en $N_"max"$. Ze geeft zo een hoek $theta_m$ met een onzekerheid. Die onzekerheid bereken je met de foutenvoortplanting uit @sec:normale-verdeling.

Bij een draaipotentiometer is de *mechanische rotatie* de fysieke draaihoek van de as. De *elektrische rotatie* $theta_"max"$ is het kleinere deel waarover de weerstand echt verandert. Dat verschil komt door dode zones aan de uiteinden, zoals $theta_"max" = 265 degree$ hieronder.

#oefening(title: "Draaipotentiometer op een weerstandsingang (Induction)")[
  *Gegeven:* een draaipotentiometer op een weerstandsingangskaart geeft de onderste deelweerstand $R_2 = (R_"pot" + K_M Delta T) (1 - theta \/ theta_"max")$ (tussen loper en ground), met:
  - *Weerstand:* $R_"pot" = 6000 thin Omega$, foutband $plus.minus 2000 thin Omega$, na kalibratie $sigma_(R_"pot") = 0.1 thin Omega$
  - *Temperatuur:* $K_M = 10^(-4) thin Omega"/°C"$ (temperatuurcoëfficiënt van $R_"pot"$), $Delta T = 20 degree"C"$ ($sigma_(Delta T) = 0.1 degree"C"$)
  - *Hoek:* elektrische hoek $theta_"max" = 265 degree plus.minus 5 degree$ ($sigma_(theta_"max") = 5 degree \/ sqrt(3)$), $sigma_theta = 0$
  - *Kaart:* resolutiefout $a$ is $plus.minus 0.2 thin Omega$ ($overline(a) = 0$, $sigma_a = 0.2 \/ sqrt(3) = 0.115 thin Omega$), maximaal $N_"max" = 25000$ digitale telstappen

  *Gevraagd:* de onzekerheid $sigma_(R_2)$ en de hoekonzekerheid $sigma_(theta_m)$ in de PLC.

  *Oplossing:*
  De foutenvoortplanting (@sec:normale-verdeling) telt alle onzekerheden kwadratisch op. Er is geen $sigma_theta$-term omdat $sigma_theta = 0$. Ook $K_M$ heeft geen eigen onzekerheid en werkt alleen via $sigma_(Delta T)$:
  $ sigma_(R_2)^2 = ((theta (R_"pot" + K_M Delta T)) / theta_"max"^2)^2 sigma_(theta_"max")^2 + (1 - theta / theta_"max")^2 sigma_(R_"pot")^2 + (K_M (1 - theta / theta_"max"))^2 sigma_(Delta T)^2 $

  Bij $theta = 0$ overheerst de weerstandstolerantie: $sigma_(R_2) approx sigma_(R_"pot")$. Ongekalibreerd is dat $2000 \/ sqrt(3) = 1155 thin Omega$, na kalibratie $0.1 thin Omega$. Bij $theta = theta_"max"$ overheerst de hoekonzekerheid:
  $ sigma_(R_2) = (R_"pot" + K_M Delta T) / theta_"max" sigma_(theta_"max") = (6000 + 10^(-4) dot 20) / 265 dot 5 / sqrt(3) = 65.4 thin Omega $

  De kaart telt de resolutiefout $a$ op tot $R_3 = R_2 + a$. De factor $K_1 = N_"max" \/ R_"pot"$ zet $R_3$ om naar telstappen. Daarna rekent de PLC-schaalfactor $K_2 = theta_"max" \/ N_"max"$ die om naar de hoek $theta_m = K_2 K_1 (R_2 + a)$. In het product valt $N_"max"$ weg, zodat $K_2 K_1 = theta_"max" \/ R_"pot" = 265 \/ 6000 = 0.04417 thin degree"/"Omega$. Daaruit volgt de hoekonzekerheid:
  $ sigma_(theta_m) = K_2 K_1 sqrt(sigma_(R_2)^2 + sigma_a^2) = 0.04417 dot sqrt(65.4^2 + 0.115^2) = 2.89 degree $

  Merk op dat $R_2$ daalt als $theta$ stijgt. Met deze formules is $theta_m$ dus eigenlijk de resterende hoek $theta_"max" - theta$.

  *Kerninzicht:* de resolutie van de kaart ($0.115 thin Omega$) is verwaarloosbaar. De fout komt uit de sensor: eerst kalibreer je $R_"pot"$, daarna blijft de tolerantie op de elektrische hoek $theta_"max"$ over.
]

== Speciale modellen <sec:poti-speciaal>

Een *lineaire potentiometer* (translatiepotentiometer) meet een *rechtlijnige* beweging. Het woord "lineair" slaat hier op die beweging en niet op een lineair verband tussen in- en uitgang. Bij belasting is ook zo'n potentiometer niet-lineair (@sec:poti-belasting). Je kunt lineaire potentiometers op de gewenste lengte bestellen (*length by demand*, @fig:L3-lineaire-potentiometers).
#figure(
  image("assets/L3-lineaire-potentiometers.png", width: 8.5cm),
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
