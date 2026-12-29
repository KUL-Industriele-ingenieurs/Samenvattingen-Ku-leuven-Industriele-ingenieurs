#import "../../school-template.typ": *
#import "slidefiguur.typ": slide

// BRON: Slides/13.flow | transcript Eng 9 (0:00-1:04) | examenvragen 2015, 2016, 2017 | oefenvragen E17, E18

= Debietsensoren <ch:debiet>

Een debietsensor meet hoeveel vloeistof of gas per seconde door een leiding stroomt. Bij doorsnede $A$ en gemiddelde snelheid $v$ is het volumedebiet:

$ Q = A v $

met $Q$ in [m#super[3]/s]. De doorsnede ligt vast, dus volstaat het om $v$ te meten.

== Thermische anemometer <sec:anemometer>

#wrap-figure(
  slide("L14-hotwire.png", 6.6cm,
    pijlen: ((66, 22, 50.5, 16, schoolBlue),),
    (67, 20.5, [stroming koelt], schoolBlue), (15, 64, [$I^2$ lineair in $sqrt(v)$], schoolOrange)),
  caption: [Hot-wire: draad, brug en ijkkromme ($V$ is de stroomsnelheid)],
  label: <fig:L14-hotwire>,
  width: 6.6cm,
)[
  Blaas je over een verwarmde draad, dan koelt hij af, en hoe sneller de stroming, hoe sterker. Een *hot-wire anemometer* is zo'n heel dunne wolfraamdraad ($R_w approx 1 thin Omega$) dwars op de stroming, in één arm van een Wheatstonebrug (@fig:L14-hotwire).

  Door de afkoeling daalt $R_w$ en raakt de brug uit evenwicht. Je verhoogt dan de stroom $I$ met $R_I$ tot de galvanometer weer nul aanwijst. Die stroom $I$ is de maat voor $v$, en $I^2$ uitgezet tegen $sqrt(v)$ is een rechte.

  Ook de temperatuur van het medium koelt of verwarmt de draad. Een *tweede, identieke draad* in een andere arm hangt in hetzelfde medium, maar uit de stroming, en compenseert dat.

  *Voordelen:*
  - *Lage debieten:* meetbaar, in tegenstelling tot de meeste andere

  *Nadelen:*
  - *Niet-lineair:* rekenwerk nodig
  - *Nauwkeurigheid:* slechts 3 à 5 % van de aflezing
  - *Niet voor heel hoge debieten*
]

== Drukverschilmeters <sec:dp-debiet>

Een gloeidraad is te kwetsbaar voor de meeste industriële leidingen. Een *obstruction meter* (variable-pressure-drop meter) vernauwt daarom de leiding en meet het drukverschil $Delta P = P_1 - P_2$ met een differentiële druksensor.

=== Waarom de druk daalt <sec:orifice>

In de vernauwing moet per seconde evenveel vloeistof door een kleinere doorsnede, dus gaat ze daar *sneller*. Om te versnellen is een nettokracht in de stroomrichting nodig. Die komt van een hogere druk ervóór dan erin, dus is de statische druk in de vernauwing *lager*.

De eenvoudigste is de *orifice plate*, een plaat met scherpe opening (@fig:L14-orifice).

#figure(
  slide("L14-orifice.png", 9.4cm,
    pijlen: ((66, 39, 50, 53.5, schoolRed), (64, 73, 50.5, 61, schoolOrange)),
    (66.5, 36, [vena contracta: \ smalste straal], schoolRed), (62, 74, [wervels: \ energie weg], schoolOrange)),
  caption: [Orifice plate met het verloop van de statische druk],
) <fig:L14-orifice>

Na de plaat vertraagt de stroming en stijgt de druk weer. De wervels achter de scherpe rand zetten een deel van de energie om in warmte, waardoor de druk maar gedeeltelijk herstelt. Wat ontbreekt, is het *blijvende drukverlies* (permanent pressure loss).

*Debiet uit $Delta P$.* Massabehoud geeft voor doorsnede 1 (buis) en 2 (straal):
$ A_(1 f) v_1 = A_(2 f) v_2 $
De wet van Bernoulli zegt dat $P + 1/2 rho v^2$ langs de stroming constant blijft:
$ P_1 - P_2 = 1/2 rho (v_2^2 - v_1^2) $
Vul $v_1 = v_2 A_(2 f) \/ A_(1 f)$ in, los op naar $v_2$ en vermenigvuldig met $A_(2 f)$:
$ Q_t = A_(2 f) / sqrt(1 - (A_(2 f) \/ A_(1 f))^2) sqrt((2 (P_1 - P_2)) / rho) $
met $Q_t$ het theoretische debiet [m#super[3]/s], $A_(1 f)$, $A_(2 f)$ de stromingsdoorsneden waar je $P_1$ en $P_2$ meet [m#super[2]] en $rho$ de massadichtheid [kg/m#super[3]].

=== Discharge coefficient $C_d$ <sec:vena-contracta>

De straal vernauwt voorbij de opening nog even verder, tot de *vena contracta*. Daardoor is $A_(2 f)$ niet de opening zelf, en de stromingsdoorsneden ken je niet. Je vult dus de doorsneden in die je wel kent, $A_1$ van de buis en $A_2$ van de opening, en corrigeert met de *discharge coefficient* $C_d = Q_a \/ Q_t$.

#frm(
  "Werkelijk debiet (obstruction meter)",
  $Q_a = (C_d A_2) / sqrt(1 - (A_2 \/ A_1)^2) sqrt((2 (P_1 - P_2)) / rho)$,
  [met $Q_a$ het werkelijke debiet [m#super[3]/s], $C_d$ de discharge coefficient [-], $A_1$ de doorsnede van de leiding en $A_2$ die van de opening [m#super[2]], $P_1$, $P_2$ de statische drukken [Pa] en $rho$ de massadichtheid [kg/m#super[3]].],
)

$C_d$ is geen echte constante. Hij hangt af van de diameterverhouding $beta$ (opening/buis) en van het *Reynoldsgetal* $N_R$, de verhouding van traagheids- tot viskeuze krachten:

$ N_R = (rho v D) / mu $

met $D$ de binnendiameter van de leiding [m] en $mu$ de dynamische viscositeit [N s/m#super[2]].

#figure(
  slide("L14-cd.png", 8.6cm,
    pijlen: ((76, 44, 72, 63, schoolGreen),),
    (63, 32, [hier constant: \ meetgebied], schoolGreen)),
  caption: [$C_d$ in functie van $N_R$],
) <fig:L14-cd>

Alleen bij *hoge $N_R$* (turbulent, boven ongeveer $10^4$) is $C_d$ vrijwel constant, rond $0.63$ (@fig:L14-cd). Bij trage stroming schommelt hij sterk, zodat je daar niet kunt meten.

=== Waar meet je de druk? <sec:taps>

De meetpunten (@fig:L14-taps) kunnen op drie afstanden van de plaat zitten.

#figure(
  slide("L14-taps.png", 12cm,
    ..((14.6, 30.3), (18.6, 30.3), (54.8, 30.3), (66, 30.3), (28.8, 83.5), (55.2, 83.5)).map(((x, y)) => (x, y, rect(width: 0.3cm, height: 0.32cm, fill: schoolRed.transparentize(45%), stroke: 0.8pt + schoolRed), schoolRed))),
  caption: [De drie plaatsen voor de drukmeetpunten (*taps*, rood)],
) <fig:L14-taps>

- *Flange taps:* vlak voor en na de plaat, meest gebruikt
- *Vena-contracta taps:* grootste $Delta P$, iets nauwkeuriger
- *Pipe taps:* ver van de plaat, meten het blijvende drukverlies

#examenbox[$Q prop sqrt(Delta P)$, dus $Delta P prop Q^2$: bij half debiet blijft een kwart van $Delta P$ over, bij $10 %$ debiet maar $1 %$. Daarom is het bruikbare bereik klein (ongeveer 1:3 à 1:4) en heb je software nodig voor de wortel. Oefenvraag: zie @sec:ex-mc-debiet.]

=== Flow nozzle, venturi en Dall-buis <sec:venturi>

Een geleidelijkere vernauwing geeft minder wervels en dus minder drukverlies. Zulke vormen (@fig:L14-nozzle-venturi-dall) volgen dezelfde formule voor $Q_a$, met een andere $C_d$.

#figure(
  slide("L14-nozzle-venturi-dall.png", 7.6cm,
    pijlen: ((101, 47, 85, 49, schoolGreen),),
    (102, 43, [lange uitloop: \ druk herstelt], schoolGreen)),
  caption: [Flow nozzle, venturi en Dall-buis],
) <fig:L14-nozzle-venturi-dall>

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  table.header([], [*Flow nozzle*], [*Venturi*], [*Dall-buis*]),
  [$C_d$], [$0.94$ tot $0.99$], [$0.94$ tot $0.99$], [$0.68$ tot $0.7$, constant over groot bereik],
  [Drukverlies], [zoals orifice plate], [klein ($10$ tot $15 %$), onafhankelijk van $beta$], [kleinste ($< 10 %$)],
  [Verstopping], [weinig], [best], [weinig],
  [Sterk punt], [snelle en schurende media], [meest nauwkeurig], [minste verlies],
  [Na erosie], [beter dan orifice], [beter dan orifice], [beter dan orifice],
)

Een venturi vraagt wel veel inbouwruimte.

=== Laminar flow element <sec:laminar>

Bij laminaire stroming is $Delta P$ niet kwadratisch maar *lineair* met $Q$. Een *laminar flow element* dwingt dat af met een honingraat van smalle kanalen, tussen twee *flow straighteners* (@fig:L14-laminair).

#figure(
  slide("L14-laminair.png", 6.6cm,
    pijlen: ((101, 27, 61, 22, schoolOrange),),
    (102, 23, [smalle kanalen: \ laminair], schoolOrange)),
  caption: [Laminar flow element],
) <fig:L14-laminair>

#frm(
  "Laminair debiet",
  $Q = (pi D^4) / (128 mu L) Delta P$,
  [met $Q$ het volumedebiet [m#super[3]/s], $D$ de binnendiameter van een buisje [m], $mu$ de viscositeit [N s/m#super[2]], $L$ de buislengte tussen de taps [m] en $Delta P$ het drukverschil [Pa].],
)

De prijs voor die lineariteit is een *zeer groot drukverlies*, en deeltjes verstoppen of beschadigen de kanaaltjes.

Alle drukverschilmeters falen bij heel klein debiet, omdat de druksensor een te kleine $Delta P$ niet meer kan meten.

== Ultrasone debietmeter (transit-time) <sec:ultrasoon-debiet>

Geluid dat met de stroming meegaat, komt sneller aan dan geluid ertegenin. Een *transit-time debietmeter* zendt daarom pulsen schuin door de leiding, tussen twee transducers A en B die afwisselend zender en ontvanger zijn. Zo steekt er niets in de stroming (@fig:L14-transit-time).

#figure(
  slide("L14-looptijd.png", 14cm,
    (31.5, 45, [*$v$*], schoolBlue), (65, 102, [tijdverschil $Delta T$ is de maat voor $v$], schoolOrange),
    onder: 10pt),
  caption: [Transit-time: looptijd $T$ over de afstand $D$, onder een hoek $theta$ met de stroming],
) <fig:L14-transit-time>

Langs het geluidspad heeft de stroming de component $v cos theta$. Die telt stroomafwaarts op bij de geluidssnelheid $c$ en gaat er stroomopwaarts van af.

#frm(
  "Looptijd van een geluidspuls",
  $T = D / (c plus.minus v cos theta)$,
  [met $T$ de looptijd [s], $D$ de afstand tussen de transducers [m], $c$ de geluidssnelheid in het medium [m/s], $v$ de stroomsnelheid [m/s] en $theta$ de hoek tussen geluidspad en stroming. Plus geldt stroomafwaarts, min stroomopwaarts.],
)

*Stroomsnelheid uit $Delta T$.* Trek de looptijd stroomafwaarts af van die stroomopwaarts:
$ Delta T = D / (c - v cos theta) - D / (c + v cos theta) $
Zet op één noemer:
$ Delta T = (2 D v cos theta) / (c^2 - v^2 cos^2 theta) $
Omdat $v << c$, valt $v^2 cos^2 theta$ weg, en los je op naar $v$:
$ v = (c^2 Delta T) / (2 D cos theta) $

Het tijdverschil is heel klein (nanoseconden), dus meet men het als *faseverschil* tussen de ontvangen sinussen. Het teken ervan geeft de stroomrichting.

*Geen Doppler:* een Doppler-meter gebruikt de *frequentieverschuiving* van echo's op deeltjes of bellen. Transit-time meet enkel de *looptijd*, bij gelijke frequentie.

Met een *reflector* zitten zender en ontvanger aan dezelfde kant, zodat je niet aan beide zijden moet monteren (@fig:L14-reflector, medisch bijvoorbeeld op een bloedvat of catheter).

#figure(
  slide("L14-reflector.png", 7cm),
  caption: [Transit-time met reflector],
) <fig:L14-reflector>

#block(breakable: false)[
*Andere factoren dan $v$:*
- *Geluidssnelheid $c$:* temperatuur, druk, samenstelling, staat in het kwadraat
- *Stromingsprofiel:* laminair of turbulent wijzigt de gemiddelde snelheid
- *Bellen en deeltjes:* verstrooien de bundel
- *Akoestische storing* uit de omgeving
]

*Voordelen:*
- *Geen drukverlies:* niets in de leiding

*Nadelen:*
- *Lage snelheden:* onder ongeveer 0.5 m/s is $Delta T$ te klein
- *Duur:* enkele duizenden euro

== Elektromagnetische debietmeter <sec:em-debiet>

Een geleider die door een magneetveld beweegt, wekt een spanning op (de *$B l v$-regel*, zie @sec:directe-meting). Hier is de vloeistof zelf de geleider. Spoelen maken een veld $B$ dwars op de buis, en twee elektroden die de vloeistof raken meten de spanning $e$, dwars op $B$ én op de stroming (@fig:L14-em-buis).

#figure(
  slide("L14-em-buis.png", 6cm,
    pijlen: ((-6, 58, 27.5, 56, schoolRed), (-6, 28, 51.5, 35, schoolGreen)),
    (-42, 54, [elektroden \ in de vloeistof], schoolRed), (-42, 24, [$e$ dwars op \ $v$ en $B$], schoolGreen)),
  caption: [Opbouw: stroming $V$ omhoog, veld $B$ naar rechts],
) <fig:L14-em-buis>

Het veld duwt positieve en negatieve ionen naar tegengestelde elektroden. De richting volgt de *rechterhandregel*: duim volgens $v$, wijsvinger volgens $B$, middelvinger wijst naar de $+$-elektrode. Keert de stroming om, dan keert ook het teken van $e$.

#frm(
  "Geïnduceerde spanning in een elektromagnetische debietmeter",
  $e = B l v$,
  [met $e$ de opgewekte spanning [V], $B$ de magnetische inductie [T] ($= "Wb/m"^2 = "V s/m"^2$), $l$ de afstand tussen de elektroden, dus de buisdiameter [m], en $v$ de stroomsnelheid [m/s].],
)

Het verband is *lineair*. Met $Q = A v = (pi l^2 \/ 4) v$ wordt $Q = pi l e \/ (4 B)$. Het signaal is klein: ongeveer $3 "mV"$ in een buis van $6 "cm"$ bij $400 "l/min"$.

=== Geleidbaarheid van de vloeistof <sec:em-geleiding>

Een metalen meetbuis zou de elektroden kortsluiten, dus zit er een *isolerend* (kunststof) stuk tussen de geaarde metalen buizen. De bron $e$ zit in de vloeistof achter de vloeistofweerstand $R_"fluid"$, aan elke kant de helft ($R_1 \/ 2$ op @fig:L14-em-kring).

#figure(
  slide("L14-em-kring.png", 11cm,
    pijlen: ((100, 56, 75, 56, schoolOrange),),
    (101, 53.5, [$R_1 = R_"fluid"$], schoolOrange)),
  caption: [Meetbuis en vervangschema ($D_p = l$)],
) <fig:L14-em-kring>

#frm(
  "Weerstand van de vloeistof",
  $R_"fluid" = 1 / (sigma_"fluid" d)$,
  [met $R_"fluid"$ de vloeistofweerstand [$Omega$], $sigma_"fluid"$ de specifieke geleidbaarheid [S/m] en $d$ de diameter van de elektrode [m].],
)

De versterker met ingangsweerstand $R_"in"$ vormt met $R_"fluid"$ een spanningsdeler:

$ U_"in" = e R_"in" / (R_"in" + R_"fluid") $

Daarom moet $R_"in" >> R_"fluid"$, anders valt het meetsignaal over de vloeistof.

- *Kraanwater:* $sigma = 200 thin mu"S/cm"$, $d = 0.64 "cm"$ geeft $7800 thin Omega$
- *Ondergrens:* $sigma_"fluid" >= 5 thin mu"S/cm"$
- *Werkt niet:* benzine, mazout, olie, alcohol ($R_"fluid"$ in G$Omega$)

=== Welk magneetveld? <sec:em-veld>

Elke eenvoudige keuze heeft een probleem:
+ *DC-veld:* ionen hopen zich op aan de elektroden (*polarisatie*), na een tijd meet je niet meer
+ *Sinus 50 Hz:* geen polarisatie, maar het sterke wisselveld induceert zelf een storing
+ *Blokgolf:* grote stoorpieken bij het omschakelen

Die storing komt van de inductiewet: de meetdraden vormen een lus, en een veranderend veld wekt daarin een spanning op die evenredig is met $upright(d) B \/ upright(d) t$. De oplossing is een *trapeziumvormig* (gepulst) veld. Het wisselt van teken, dus polariseert er niets, de flanken zijn matig steil en op het vlakke stuk is $upright(d) B \/ upright(d) t = 0$. Daar meet je (@fig:L14-trapezium).

#figure(
  slide("L14-trapezium.png", 10cm,
    pijlen: ((62, 92, 46, 84, schoolRed),),
    (63, 89, [plateau: $upright(d) B \/ upright(d) t = 0$], schoolRed)),
  caption: [Trapeziumvormig magneetveld],
) <fig:L14-trapezium>

*Voordelen:*
- *Lineair en nauwkeurig:* bereik 100:1
- *Bidirectioneel*
- *Geen drukverlies, niets verstopt:* ook bloed, afvalwater

*Nadelen:*
- *Duur:* 3000 tot 4000 euro, complexe elektronica
- *Enkel geleidende vloeistoffen*
- *EM-storing:* bv. motor of chopper in de buurt
- *Niet onder ongeveer 0.1 m/s:* signaal verdwijnt in de ruis

== Welke debietmeter kies je? <sec:debiet-vergelijking>

#table(
  columns: (auto, auto, auto, 1fr),
  table.header([*Type*], [*Verband*], [*Drukverlies*], [*Kies hem voor*]),
  [Hot-wire], [$I^2 prop sqrt(v)$], [zeer klein], [kleine snelheden van gas of vloeistof],
  [Orifice plate], [$Q prop sqrt(Delta P)$], [groot], [goedkope, algemene meting],
  [Venturi, Dall], [$Q prop sqrt(Delta P)$], [klein], [laag verlies of vervuild medium, wel duurder],
  [Laminar element], [$Q prop Delta P$], [zeer groot], [lineaire meting van zuiver medium],
  [Ultrasoon], [$v prop Delta T$], [geen], [niet in de leiding mogen ingrijpen],
  [Elektromagnetisch], [$e prop v$], [geen], [geleidende vloeistof, ook met vuil; industriestandaard],
)

De examenvragen over debietmeters staan in @ch:examenvragen (@sec:ex-mc-debiet en @sec:ex-open-debiet).
