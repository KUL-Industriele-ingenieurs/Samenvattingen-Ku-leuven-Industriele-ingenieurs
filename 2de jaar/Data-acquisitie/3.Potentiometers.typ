#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/3.potentiometers.pdf | Samenvatting DAQ p.10-12
//       Samenvatting 2024-2025 p.12 | Samenvatting 1ste versie p.1 | examenvragen 2016, 23-24, 25-26

= Potentiometers <ch:potentiometer>

Een *verplaatsingssensor* meet de translatie van een punt langs een lijn of de rotatie rond een as. Hij zit ook binnenin andere sensoren, omdat druk, temperatuur, koppel en versnelling eerst in een verplaatsing omgezet kunnen worden. De *resistieve potentiometer* is een weerstand $R_"pot"$ met een loper (wiper) die met de beweging meeschuift.

== Werkingsprincipe en eigenschappen <sec:poti-principe>

De potentiometer is een *spanningsdeler*. Over de volledige weerstand $R_"pot"$ staat de excitatiespanning $e_"ex"$. De loper staat op positie $x_"in"$ van de totale slag $x_"tot"$. Omdat de weerstand gelijkmatig over de slag verdeeld is, ligt onder de loper de weerstand $R_"pot" x_"in" \/ x_"tot"$.

Zonder belasting loopt door het hele element dezelfde stroom $i$. De uitgangsspanning $e_"uit"$ is dus het aandeel van die onderste weerstand in het totaal, en dat verband is exact lineair:

#frm(
  "Onbelaste potentiometer",
  $e_"uit" / e_"ex" = x_"in" / x_"tot"$,
  [De uitgangsspanning is evenredig met de positie van de loper.],
)

met:
- $e_"uit"$ --- spanning tussen loper en massa [V]
- $e_"ex"$ --- excitatiespanning over de volledige potentiometer [V]
- $x_"in"$ --- positie van de loper (lengte of hoek) [m of °]
- $x_"tot"$ --- totale slag van de potentiometer [m of °]

#figure(
  image("assets/L3-types.png", width: 8cm),
  caption: [Translatie-, enkelslag- en meerslagpotentiometer, en het lineaire verband tussen positie en uitgang (slide 3)],
  label: <fig:L3-types>,
)

#table(
  columns: (auto, 1fr),
  table.header([*Eigenschap*], [*Typische waarden*]),
  [bereik in translatie], [$5 "mm"$ tot $50 "cm"$],
  [bereik in rotatie], [$10 degree$ tot $50$ omwentelingen],
  [weerstand], [$10 thin Omega$ tot $1 thin "M"Omega$],
  [excitatie], [DC of AC],
)

Bij DC-excitatie komen storingen van andere toestellen op dezelfde voeding mee in het signaal. Bij AC-excitatie is de uitgang een wisselspanning. Daardoor kan je DC-storingen wegfilteren.

=== Materialen en modellen <sec:poti-materialen>

Het materiaal van het weerstandselement bepaalt de resolutie, de wrijving en de levensduur.

#table(
  columns: (auto, 1fr),
  table.header([*Type*], [*Eigenschappen*]),
  [Koolstof (carbon)], [goedkoop, maar beperkte precisie en kortere levensduur],
  [Gewikkelde draad (wire wound)], [nauwkeuriger en duurzamer, groot bereik, maar de uitgang gaat in *trapjes*],
  [Geleidend plastic (conductive plastic)], [hoge resolutie, weinig wrijving, lange levensduur, duurst],
)

Bij de gewikkelde potentiometer springt de loper van winding naar winding. De weerstand verandert daardoor in stapjes, wat de *resolutie* beperkt (@sec:resolutie). Koolstof en geleidend plastic hebben dat probleem niet.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L3-wirewound-resolutie.png", width: 70%),
    caption: [Weerstand van een gewikkelde potentiometer stijgt in trapjes (slide 5)],
    label: <fig:L3-wirewound-resolutie>,
  ),
  figure(
    image("assets/L3-conductive-plastic.png", width: 80%),
    caption: [Potentiometers met geleidend plastic (slide 7)],
    label: <fig:L3-conductive-plastic>,
  ),
)

Het tweede probleem is *wrijving*. De loper schuurt over het element, waardoor het slijt en er een wrijvingskracht op het gemeten systeem werkt. Ook hier presteert geleidend plastic het best.

Onbelast is een potentiometer ideaal *lineair* en hij is geschikt voor *relatief grote verplaatsingen*. Daar staan *wrijving* en *hysteresis* tegenover. De wisselende contactweerstand van de loper geeft bovendien een *ruisspanning*.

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

#examenvraag("23-24 vraag 9, 25-26 vraag 8, voorbeeldexamen 2024", [De excitatiespanning bij resistieve verplaatsingssensoren ...],
  opties: (
    [moet een DC-spanning zijn],
    [meet je best continu om fouten bij variaties te corrigeren],
    [maak je best zo klein mogelijk],
    [mag nooit meer afwijken dan 1 %],
  ),
  juist: "B",
)[De uitgang is $e_"ex" dot x_"in" \/ x_"tot"$, dus een drift op $e_"ex"$ zit één op één in je meting. Meet je $e_"ex"$ mee en deel je erdoor, dan valt hij weg. 
  - *A* is fout, AC mag ook.
  - *C* is fout, een kleine excitatie geeft een klein signaal dat in de ruis verdwijnt.]

== Belastingseffect en niet-lineair gedrag <sec:poti-belasting>

Hangt een meetinstrument met ingangsweerstand $R_m$ aan de loper, dan staat $R_m$ *parallel* over het onderste deel van de potentiometer. Daardoor daalt de vervangingsweerstand $R_"onder"$ van dat deel en zakt de uitgangsspanning $e_"uit"$. Hoeveel ze zakt hangt af van de loperpositie, dus het verband is niet meer lineair.

Noem $alpha = x_"in" \/ x_"tot"$ de relatieve positie. De onderste weerstand $alpha R_"pot"$ staat parallel met $R_m$ en geeft de vervangingsweerstand $R_"onder"$:
$ R_"onder" = (alpha R_"pot" R_m) / (alpha R_"pot" + R_m) $
Die staat in serie met het bovenste deel $(1 - alpha) R_"pot"$, dus de spanningsdeler wordt
$ e_"uit" / e_"ex" = R_"onder" / (R_"onder" + (1 - alpha) R_"pot") $
Neem van beide leden het omgekeerde:
$ e_"ex" / e_"uit" = 1 + ((1 - alpha) R_"pot") / R_"onder" $
Vul $R_"onder"$ in en schrap $R_"pot"$:
$ e_"ex" / e_"uit" = 1 + ((1 - alpha) (alpha R_"pot" + R_m)) / (alpha R_m) $
Splits de breuk in twee termen:
$ e_"ex" / e_"uit" = 1 + R_"pot" / R_m (1 - alpha) + (1 - alpha) / alpha $
Omdat $1 + (1 - alpha) \/ alpha = 1 \/ alpha$, blijft over:
$ e_"ex" / e_"uit" = 1 / alpha + R_"pot" / R_m (1 - alpha) $

#frm(
  "Belaste potentiometer",
  $e_"uit" / e_"ex" = 1 / (x_"tot" / x_"in" + R_"pot" / R_m (1 - x_"in" / x_"tot"))$,
  [Voor $R_"pot" \/ R_m -> 0$ (onbelast) vind je terug $e_"uit" \/ e_"ex" = x_"in" \/ x_"tot"$.],
)

met:
- $R_"pot"$ --- totale weerstand van de potentiometer [$Omega$]
- $R_m$ --- ingangsweerstand van het meetinstrument [$Omega$]

Hoe kleiner $R_m$ tegenover $R_"pot"$, hoe dieper de kromme doorzakt (@fig:L3-belasting a). Aan de uiteinden klopt de uitgang altijd, omdat de loper daar rechtstreeks op $0$ of $e_"ex"$ staat. Bij $R_m >> R_"pot"$ ligt de grootste absolute fout rond twee derde van de slag.

#figure(
  image("assets/L3-belasting.png", width: 11cm),
  caption: [(a) Belaste potentiometer en de doorzakkende karakteristiek, (b) compensatie met een extra weerstand $R_"lin"$ (slide 10)],
  label: <fig:L3-belasting>,
)

Een *compensatieweerstand* $R_"lin" = R_m$ over het bovenste deel verkleint de fout. In het midden van de slag zijn beide delen dan gelijk belast, waardoor de uitgang daar exact klopt. Ertussen blijft een kleinere S-vormige afwijking over (@fig:L3-belasting b).

Een computer kan de fout ook corrigeren. Het verband tussen $e_"uit" \/ e_"ex"$ en $x_"in"$ is gekend, dus de computer rekent terug naar de positie. De beste oplossing blijft een meetinstrument met $R_m >> R_"pot"$.

#examenvraag("2016 vraag 3, juni 2016 vraag 15", [Bij een resistieve verplaatsingssensor is de ingangsweerstand van het meetsysteem best ...],
  opties: (
    [zo laag mogelijk],
    [zo hoog mogelijk],
    [onbelangrijk],
    [gelijk aan de uitgangsweerstand],
  ),
  juist: "B",
)[Met $R_m >> R_"pot"$ gaat $R_"pot" \/ R_m$ naar nul en blijft het lineaire verband over. De belaste uitgang is
  $ e_"uit" / e_"ex" = 1 / (1 / alpha + R_"pot" / R_m (1 - alpha)) $
  In het midden van de slag is $alpha = 0.5$. Met $R_"pot" = R_m = 10 thin "k"Omega$ geeft dat
  $ e_"uit" / e_"ex" = 1 / (1 / 0.5 + 1 dot (1 - 0.5)) = 0.4 $
  Je leest dus $0.4$ in plaats van $0.5$, een fout van $20 %$. Met $R_m = 1 thin "M"Omega$ blijft nog maar $0.25 %$ fout over. D is de valstrik, want $R_m = R_"out"$ is de regel voor maximale *vermogensoverdracht*. Bij meten wil je maximale *spanningsoverdracht*.]

== Rekenvoorbeeld: foutenvoortplanting <sec:poti-oefening>

Een PLC-ingangskaart die een potentiometer uitleest, geeft een hoek $theta_m$ met een onzekerheid. Die onzekerheid bereken je met de foutenvoortplanting uit @sec:normale-verdeling.

#oefening(title: "Draaipotentiometer op een WAGO-weerstandsingang (Induction, slides 31-36)")[
  *Gegeven:* een draaipotentiometer (TW 10 k$Omega$) wordt als weerstand uitgelezen door een WAGO 750-451. De weerstand $R_2$ tussen loper en uiteinde is
  $ R_2 = (R_"pot" + K_M Delta T) (1 - theta / theta_"max") $
  met:
  - $R_"pot"$ --- totale weerstand, $6000 thin Omega$ na kalibratie [$Omega$]
  - $K_M$ --- temperatuurgevoeligheid, $10^(-4) thin Omega"/°C"$ [$Omega$/°C]
  - $Delta T$ --- temperatuurverschil, $20 degree"C"$ met $sigma_(Delta T) = 0.1 degree"C"$ [°C]
  - $theta$ --- ashoek, exact gekend ($sigma_theta = 0$) [°]
  - $theta_"max"$ --- elektrische hoek, $265 degree$ met een foutband van $plus.minus 5 degree$, dus $sigma_(theta_"max") = 5 degree \/ sqrt(3)$ (@sec:tolerantie) [°]
  - $N_"max"$ --- grootste getal van de WAGO-kaart, $25000$ [-]

  De kaart heeft een resolutie van $0.2 thin Omega$.

  *Gevraagd:* de onzekerheid op $R_2$ en op de hoek $theta_m$ die de PLC berekent.

  *Oplossing:*

  Elke onzekere parameter telt mee via de partiële afgeleide van $R_2$ naar die parameter:
  $ sigma_(R_2)^2 = ((theta (R_"pot" + K_M Delta T)) / theta_"max"^2)^2 sigma_(theta_"max")^2 + (1 - theta / theta_"max")^2 sigma_(R_"pot")^2 + (K_M (1 - theta / theta_"max"))^2 sigma_(Delta T)^2 $

  Bij $theta = 0$ valt de eerste term weg. De temperatuurterm is verwaarloosbaar klein, dus alleen de onzekerheid op $R_"pot"$ blijft over:
  $ sigma_(R_2) approx sigma_(R_"pot") $
  Zonder kalibratie is de foutband $plus.minus 2000 thin Omega$:
  $ sigma_(R_"pot") = 2000 / sqrt(3) = 1155 thin Omega $
  *Kalibreer* je de potentiometer tot $sigma_(R_"pot") = 0.1 thin Omega$, dan is ook $sigma_(R_2) = 0.1 thin Omega$.

  Bij $theta = theta_"max"$ is $1 - theta \/ theta_"max" = 0$. De termen met $R_"pot"$ en $Delta T$ vallen weg, maar de onzekerheid op $theta_"max"$ telt volledig:
  $ sigma_(R_2) = (R_"pot" + K_M Delta T) / theta_"max" sigma_(theta_"max") $
  $ sigma_(R_2) = 6000 / 265 dot 5 / sqrt(3) = 65.4 thin Omega $

  De kaart meet $R_3 = R_2 + a$, waarbij de afrondingsfout $a$ van de resolutie komt:
  $ sigma_a = 0.2 / sqrt(3) = 0.115 thin Omega $
  Ze zet de weerstand om in een getal $N$, en de PLC rekent dat getal terug naar een hoek:
  $ N = K_1 R_3 quad quad K_1 = N_"max" / R_"pot" = 25000 / 6000 = 4.167 $
  $ theta_m = K_2 N quad quad K_2 = theta_"max" / N_"max" = 265 / 25000 = 0.0106 $
  Samen geeft dat
  $ theta_m = K_2 K_1 (R_2 + a) $
  Foutenvoortplanting op deze som levert
  $ sigma_(theta_m) = K_2 K_1 sqrt(sigma_(R_2)^2 + sigma_a^2) $
  $ sigma_(theta_m) = 0.04417 dot sqrt(65.4^2 + 0.115^2) = 2.89 degree $

  *Kerninzicht:* de resolutie van de ingangskaart speelt geen rol. De meetfout komt van de sensor. Eerst weegt de tolerantie van $R_"pot"$ door, die je wegwerkt door te kalibreren. Daarna blijft de onzekerheid op de elektrische hoek $theta_"max"$ over.
]

De *mechanische rotatie* is de hoek die de as fysiek kan draaien. De *elektrische rotatie* is het deel daarvan waarin de loper de weerstand echt verandert. Door een dode zone aan de uiteinden is de elektrische rotatie kleiner, in de oefening $theta_"max" = 265 degree$.

== Speciale modellen <sec:poti-speciaal>

*Lineaire potentiometers* bestaan op maat, waarbij de lengte aan de toepassing aangepast wordt ("length by demand"). Een *joystick* bevat twee potentiometers loodrecht op elkaar, zodat elke as apart gemeten wordt.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L3-lineaire-potentiometers.png", width: 90%),
    caption: [Lineaire potentiometers op maat (slide 12)],
    label: <fig:L3-lineaire-potentiometers>,
  ),
  figure(
    image("assets/L3-joysticks.png", width: 80%),
    caption: [Joystickmodules met twee potentiometers (slide 12)],
    label: <fig:L3-joysticks>,
  ),
)

De andere examenvragen staan bij de examenvragen (@ch:examenvragen).
