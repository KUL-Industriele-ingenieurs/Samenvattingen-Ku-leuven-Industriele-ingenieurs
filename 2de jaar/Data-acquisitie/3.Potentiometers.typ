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
    caption: [Weerstand van een wire wound potentiometer stijgt in trapjes],
    label: <fig:L3-wirewound-resolutie>,
  ),
  figure(
    image("assets/L3-conductive-plastic.png", width: 80%),
    caption: [Potentiometers met geleidend plastic],
    label: <fig:L3-conductive-plastic>,
  ),
)

Het tweede probleem is *wrijving*. De loper schuurt over het element, waardoor het slijt en er een wrijvingskracht op het gemeten systeem werkt. Ook hier presteert geleidend plastic het best. Die wrijving veroorzaakt samen met mechanische speling en *stick-slip*-wrijving (het afwisselend kleven en doorschieten van de loper) bovendien *hysteresis*: bij omkeren van bewegingsrichting blijft de loper iets achter. Daarnaast wekt de wisselende contactweerstand van de schuivende loper een *ruisspanning* op.

Samengevat combineert een onbelaste potentiometer ideale *lineariteit* met een *groot bereik* voor relatief grote verplaatsingen, maar staan daar *wrijving*, *slijtage*, *hysteresis* en *contactruis* tegenover.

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

In de praktijk kies je een spanning $e_"ex"$ die groot genoeg is voor een goed signaal en klein genoeg om de opwarming te beperken. Omdat de uitgang $e_"ex" dot x_"in" \/ x_"tot"$ is, komt elke variatie van $e_"ex"$ rechtstreeks in de meting terecht.

#examenbox[Valkuil: elke drift op $e_"ex"$ komt één op één in de uitgang terecht; meet $e_"ex"$ dus mee voor een ratiometrische meting. Oefenvraag: zie @sec:ex-mc-potentiometers.]

== Belastingseffect en niet-lineair gedrag <sec:poti-belasting>

De ideale lineaire formule geldt alleen zolang er geen stroom uit de loper wegvloeit. Hangt er een meetinstrument met ingangsweerstand $R_m$ aan de loper, dan staat $R_m$ *parallel* over het onderste deel van de potentiometer. Daardoor daalt de vervangingsweerstand $R_"onder"$ van dat deel en zakt de uitgangsspanning $e_"uit"$. Omdat de grootte van die daling afhangt van de loperpositie, is het verband niet meer lineair.

Met de belasting $R_m$ parallel aan het onderste deel $(x_"in" \/ x_"tot") R_"pot"$ zakt de uitgangsspanning $e_"uit"$ door volgens de belaste spanningsdeler:

#frm(
  "Belaste potentiometer",
  $e_"uit" / e_"ex" = 1 / (x_"tot" / x_"in" + R_"pot" / R_m (1 - x_"in" / x_"tot"))$,
  [Voor $R_"pot" \/ R_m -> 0$ (onbelast) krijg je het lineaire verband $e_"uit" \/ e_"ex" = x_"in" \/ x_"tot"$ terug.],
)

met:
- $R_"pot"$ --- totale weerstand van de potentiometer [$Omega$]
- $R_m$ --- ingangsweerstand van het meetinstrument [$Omega$]

Hoe kleiner $R_m$ tegenover $R_"pot"$, hoe sterker de kromme doorzakt (@fig:L3-belasting a). Aan beide uiteinden klopt de meting altijd, omdat de loper daar rechtstreeks op $0$ of $e_"ex"$ staat. De grootste absolute fout ligt rond twee derde van de slag. Voor een kleine verhouding $R_"pot" \/ R_m$ kun je de formule namelijk herschrijven als $e_"uit" \/ e_"ex" = x \/ (1 + (R_"pot" \/ R_m) x (1 - x)) approx x - (R_"pot" \/ R_m) x^2 (1 - x)$, met $x = x_"in" \/ x_"tot"$. De fout is dus ongeveer evenredig met $x^2 (1 - x)$, en die uitdrukking is maximaal bij $x = 2 \/ 3$.

Je kunt de fout verkleinen met een compensatieweerstand $R_"lin" = R_m$ parallel over het bovenste deel. In het midden ($x_"in" = x_"tot" / 2$) staat dan over beide helften van de potentiometer dezelfde weerstand $R_m$ parallel. De spanningsdeler is daar dus weer symmetrisch. De fout wordt daardoor ook in het midden nul. Er blijft alleen een kleinere, S-vormige fout over (@fig:L3-belasting b). Je kunt de gekende kromme ook corrigeren in een computer.

De beste oplossing is een meetinstrument met een *zo hoog mogelijke ingangsweerstand* ($R_m >> R_"pot"$), omdat je bij meten maximale *spanningsoverdracht* wilt (niet $R_m$ gelijk aan de uitgangsweerstand $R_"out"$ van de sensor, dat geldt voor maximale vermogensoverdracht).

#figure(
  image("assets/L3-belasting.png", width: 9.5cm),
  caption: [(a) Belaste potentiometer met doorzakkende curve, (b) compensatie met $R_"lin"$],
  label: <fig:L3-belasting>,
)

== Rekenvoorbeeld: foutenvoortplanting <sec:poti-oefening>

Een PLC-ingangskaart die een potentiometer uitleest, zet de weerstand om in een geheel getal tussen $0$ en $N_"max"$. Ze geeft zo een hoek $theta_m$ met een onzekerheid. Die onzekerheid bereken je met de foutenvoortplanting uit @sec:normale-verdeling.

Bij een draaipotentiometer is de *mechanische rotatie* de fysieke draaihoek van de as, terwijl de *elektrische rotatie* $theta_"max"$ het kleinere deel daarvan is waarover de weerstand echt verandert (door dode zones aan de uiteinden, in het voorbeeld hieronder $theta_"max" = 265 degree$).

#oefening(title: "Draaipotentiometer op een weerstandsingang (Induction)")[
  *Gegeven:* een draaipotentiometer op een weerstandsingangskaart geeft een deelweerstand $R_2 = (R_"pot" + K_M Delta T) (1 - theta \/ theta_"max")$ (het onderste deel tussen loper en ground). Daarbij is $R_"pot" = 6000 thin Omega$ (met $sigma_(R_"pot") = 0.1 thin Omega$ na kalibratie, voordien foutband $plus.minus 2000 thin Omega$) en is $K_M = 10^(-4) thin Omega"/°C"$ hier de temperatuurcoëfficiënt van $R_"pot"$. Verder gelden $Delta T = 20 degree"C"$ ($sigma_(Delta T) = 0.1 degree"C"$), $sigma_theta = 0$, elektrische hoek $theta_"max" = 265 degree$ met foutband $plus.minus 5 degree$ ($sigma_(theta_"max") = 5 degree \/ sqrt(3)$), een foutband door kaartresolutie $a$ van $plus.minus 0.2 thin Omega$ ($overline(a) = 0$, $sigma_a = 0.2 \/ sqrt(3) = 0.115 thin Omega$) en het maximaal aantal digitale telstappen $N_"max" = 25000$.

  *Gevraagd:* de onzekerheid $sigma_(R_2)$ en de hoekonzekerheid $sigma_(theta_m)$ in de PLC.

  *Oplossing:*
  De foutenvoortplanting (@sec:normale-verdeling) telt alle onzekerheden kwadratisch op (er is geen $sigma_theta$-term omdat $sigma_theta = 0$, en $K_M$ heeft geen eigen onzekerheid en werkt alleen via $sigma_(Delta T)$):
  $ sigma_(R_2)^2 = ((theta (R_"pot" + K_M Delta T)) / theta_"max"^2)^2 sigma_(theta_"max")^2 + (1 - theta / theta_"max")^2 sigma_(R_"pot")^2 + (K_M (1 - theta / theta_"max"))^2 sigma_(Delta T)^2 $

  Bij $theta = 0$ overheerst de weerstandstolerantie ($sigma_(R_2) approx sigma_(R_"pot") = 2000 \/ sqrt(3) = 1155 thin Omega$ ongekalibreerd, tegenover $0.1 thin Omega$ na kalibratie). Bij $theta = theta_"max"$ overheerst de hoekonzekerheid:
  $ sigma_(R_2) = (R_"pot" + K_M Delta T) / theta_"max" sigma_(theta_"max") = (6000 + 10^(-4) dot 20) / 265 dot 5 / sqrt(3) = 65.4 thin Omega $

  De kaart telt de resolutiefout $a$ op tot $R_3 = R_2 + a$. De omrekenfactor $K_1 = N_"max" \/ R_"pot"$ zet $R_3$ om naar digitale telstappen, en de PLC-schaalfactor $K_2 = theta_"max" \/ N_"max"$ rekent die om naar de gemeten hoek $theta_m = K_2 K_1 (R_2 + a)$. In het product valt $N_"max"$ weg: $K_2 K_1 = theta_"max" \/ R_"pot" = 265 \/ 6000 = 0.04417 thin degree"/"Omega$, waarmee:
  $ sigma_(theta_m) = K_2 K_1 sqrt(sigma_(R_2)^2 + sigma_a^2) = 0.04417 dot sqrt(65.4^2 + 0.115^2) = 2.89 degree $

  Merk op dat $R_2$ daalt als $theta$ stijgt. Met deze formules is $theta_m$ dus eigenlijk de resterende hoek $theta_"max" - theta$.

  *Kerninzicht:* de resolutie van de kaart ($0.115 thin Omega$) is verwaarloosbaar. De fout komt uit de sensor: eerst kalibreer je $R_"pot"$, daarna blijft de tolerantie op de elektrische hoek $theta_"max"$ over.
]

== Speciale modellen <sec:poti-speciaal>

Naast de standaard enkel- en meerslagmodellen bestaan er uitvoeringen voor specifieke geometrieën. Een *lineaire potentiometer* (translatiepotentiometer) meet een *rechtlijnige* beweging. Het woord "lineair" slaat hier op die beweging en niet op een lineair verband tussen in- en uitgang. Bij belasting is ook zo'n potentiometer niet-lineair (@sec:poti-belasting). Je kunt lineaire potentiometers op de gewenste lengte bestellen (*length by demand*, @fig:L3-lineaire-potentiometers).
#figure(
  image("assets/L3-lineaire-potentiometers.png", width: 8.5cm),
  caption: [Lineaire potentiometers op maat],
  label: <fig:L3-lineaire-potentiometers>,
)

Een *joystick* combineert twee potentiometers die loodrecht op elkaar staan. Elke potentiometer meet de uitwijking van de hendel langs één as (@fig:L3-joysticks).
#figure(
  image("assets/L3-joysticks.png", width: 7.5cm),
  caption: [Joystickmodules met twee potentiometers],
  label: <fig:L3-joysticks>,
)

De andere examenvragen staan bij de examenvragen (@ch:examenvragen).
