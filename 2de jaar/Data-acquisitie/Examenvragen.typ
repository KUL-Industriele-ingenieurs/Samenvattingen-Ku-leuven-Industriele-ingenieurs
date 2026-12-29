#import "../../school-template.typ": *
#import "examenblok.typ": examenblok, nieuwe-sectie

// Verzameling van alle #examenvraag-blokken uit de hoofdstukken, gesplitst in meerkeuze en open.
// Staat de vraag ook in een hoofdstuk? Pas ze daar dan mee aan.

#pagebreak()
= Examenvragen <ch:examenvragen>

== Meerkeuzevragen

=== Introductie <sec:ex-mc-introductie>

#examenblok(
  "23-24 vraag 8, voorbeeldexamen 2024",
  [De automatiseringspiramide geeft weer dat ...],
  opties: (
    [er verschillende lagen zijn die via gateways communiceren, elk met eigen tijdsvertraging en datapakketgrootte],
    [een IoT-systeem perfect past binnen een gelaagde piramidestructuur],
    [alle niveaus directe toegang hebben tot de ruwe sensordata],
    [een PLC enkel gebruikt wordt om sensoren uit te lezen of actuatoren aan te sturen],
  ),
  juist: "A")[Onderaan (veldniveau) gaat het om milliseconden en kleine pakketten, bovenaan (ERP) om uren en grote pakketten, en elke laag praat via een gateway met de volgende. 
  - *B* is fout, IoT is net vlakker dan de piramide (rechts in @fig:Management-Piramide).
  - *C* is fout, in een piramide ziet alleen het veldniveau de ruwe data.
  - *D* is fout, een PLC vormt het controleniveau (level 2) en voert ook besturingslogica en regelingen uit, niet enkel sensoren uitlezen of actuatoren aansturen.]

#examenblok(
  "23-24 vraag 1, 25-26 vraag 6",
  [Een transducer is ...],
  opties: (
    [een speciaal type sensor dat enkel gebruikt wordt om fysische grootheden te meten],
    [een toestel dat energieomzettingen kan uitvoeren],
    [een sensor die een gemeten verplaatsing omzet in een elektrisch signaal],
    [een optioneel onderdeel van elk type sensor],
  ),
  juist: "B")[Een transducer zet energie om van de ene vorm naar de andere, in welke vorm ook. 
  - *C* is fout, dat beschrijft een sensor, die levert altijd een elektrisch signaal.
  - *A* en *D* zijn fout, ze draaien de relatie om, want een sensor kan transducers bevatten, niet omgekeerd.]

#examenblok(
  "2019 vraag 5, 2017 vraag 6, 2016 (januari) vraag 6, 2016 (17/06) vraag 14",
  [Een passieve sensor ...],
  opties: (
    [heeft geen excitatie nodig],
    [heeft een uitgang in functie van $R$],
    [heeft een uitgang in functie van $V$],
    [heeft een uitgang in functie van $I$],
  ),
  juist: "A")[Passief betekent dat de sensor zelf zijn signaal opwekt, zonder bronspanning of -stroom. Het type uitgang zegt niets: zowel passieve sensoren (bv. een thermokoppel in spanning of een fotodiode in stroom) als actieve sensoren (bv. een silicium-temperatuursensor) kunnen een spanning $V$ (C) of een stroom $I$ (D) leveren. Een uitgang in functie van $R$ (B) wijst zelfs op een actieve sensor.]

#examenblok(
  "25-26 vraag 22",
  [Een "smart sensor" ...],
  opties: (
    [is een sensor met een digitale ingang],
    [kan geïntegreerd worden op 1 chip],
    [is een stand-alone controlesysteem],
    [is nauwkeuriger dan een basissensor],
  ),
  juist: "B", figuur: "assets/L1-slimme-sensor-opbouw.png")[Een smart sensor is sensor + versterker + ADC + microcontroller, en dat kan samen op één chip. 
  - *A* is fout, de uitgang is digitaal, niet de ingang.
  - *C* is fout, een smart sensor meet en digitaliseert enkel het signaal voor de bus en is geen zelfstandig controlesysteem met actuatoren.
  - *D* is fout, slimmer is niet nauwkeuriger, want het sensing element zelf blijft hetzelfde.]

#nieuwe-sectie()

=== Sensorkarakteristieken <sec:ex-mc-karakteristieken>

#examenblok(
  "voorbeeldexamen 2024 vraag 9",
  [Een ideaal lineair sensormodel heeft ...],
  opties: (
    [minstens 3 meetpunten nodig om de lineaire relatie te bepalen],
    [een gevoeligheid die afhangt van het bereik],
    [enkel de span van in- en uitgang nodig om de parameters te bepalen],
    [geen betekenis, want dit komt nooit voor],
  ),
  juist: "C", figuur: "assets/L2-piecewise.png")[Twee punten leggen een rechte vast: $(I_"min", O_"min")$ en $(I_"max", O_"max")$ geven meteen $K$ en $a$. Een derde punt (A) heb je pas nodig om de niet-lineariteit te bepalen. 
  - *B* is fout, bij een lineair model is $K$ overal dezelfde.
  - *D* is fout, een perfect lineaire sensor bestaat niet, maar het model is wel de referentie waartegen je de afwijkingen meet.]

#nieuwe-sectie()

=== Potentiometers <sec:ex-mc-potentiometers>

#examenblok("23-24 vraag 9, 25-26 vraag 8, voorbeeldexamen 2024", [De excitatiespanning bij resistieve verplaatsingssensoren ...],
  opties: (
    [moet een DC-spanning zijn],
    [meet je best continu om fouten bij variaties te corrigeren],
    [maak je best zo klein mogelijk],
    [mag nooit meer afwijken dan 1 %],
  ),
  juist: "B", figuur: "assets/L3-types.png")[De uitgang is $e_"ex" dot x_"in" \/ x_"tot"$, dus een drift op $e_"ex"$ zit één op één in je meting. Meet je $e_"ex"$ mee en deel je erdoor, dan valt hij weg. 
  - *A* is fout, AC mag ook.
  - *C* is fout, een kleine excitatie geeft een klein signaal dat in de ruis verdwijnt.
  - *D* is fout, er is geen vaste grens van $1 %$; zolang je $e_"ex"$ continu meet en wegdeelt, mag de spanning variëren (zonder compensatie geeft $1 %$ afwijking wel meteen $1 %$ meetfout).]

#examenblok("2016 vraag 3, juni 2016 vraag 15", [Bij een resistieve verplaatsingssensor is de ingangsweerstand van het meetsysteem best ...],
  opties: (
    [zo laag mogelijk],
    [zo hoog mogelijk],
    [onbelangrijk],
    [gelijk aan de uitgangsweerstand],
  ),
  juist: "B", figuur: "assets/L3-belasting.png")[Uit de belaste potentiometerformule $e_"uit" \/ e_"ex" = 1 \/ (1 \/ alpha + (R_"pot" \/ R_m)(1 - alpha))$ zie je dat $R_"pot" \/ R_m$ naar nul gaat als $R_m >> R_"pot"$, zodat het lineaire verband overblijft. Voor $alpha = 0.5$ en $R_"pot" = R_m = 10 thin "k"Omega$ geeft dit $e_"uit" \/ e_"ex" = 0.4$ in plaats van $0.5$ (20 % fout), terwijl $R_m = 1 thin "M"Omega$ maar $0.25 %$ fout geeft. A is fout omdat $e_"uit"$ bij een zo laag mogelijke $R_m$ helemaal wegzakt door de belasting, en C is fout omdat $R_"pot" \/ R_m$ rechtstreeks in de formule staat. D is de valstrik, want $R_m = R_"out"$ geldt voor maximale *vermogensoverdracht*, terwijl je bij meten maximale *spanningsoverdracht* wilt.]

#nieuwe-sectie()

=== Rekstroken deel 1 <sec:ex-mc-rekstroken-1>

#examenblok("2019 vraag 3, 25-26 vraag 14", [De gage factor van vloeistoffen is ...],
  opties: ([$0.5$], [$0$], [$2$], [$1$]),
  juist: "C", figuur: "assets/L4-spanning-rek.png")[
  *Gevraagd:* de gage factor $"GF"$ van een vloeistof

  *Oplossing:*
  Definitie van de gage factor:
  $ "GF" = 1 + 2 nu + ((d rho) \/ rho) / epsilon $
  Invullen voor een vloeistof ($nu = 0.5$ en geen piëzoresistief effect, $d rho = 0$):
  $ "GF" = 1 + 2 dot 0.5 + 0 = 2 $
  Een metaalfolie komt ook op ongeveer $2$ uit, maar via een andere weg: $nu approx 0.3$ geeft $1.6$, en het piëzoresistieve effect levert de rest.
  - *A* ($0.5$) is fout, want dat is $nu$ zelf en mist de factor $1 + 2 nu$.
  - *B* ($0$) is fout, want dat vergeet zowel $1$ als $2 nu$.
  - *D* ($1$) is fout, want dat vergeet $2 nu$.]

#examenblok("juni 2016 vraag 2, 2016 (januari) vraag 17", [De gage factor ...],
  opties: (
    [neemt evenredig toe met de constante van Poisson],
    [neemt evenredig af met de constante van Poisson],
    [neemt toe, maar niet evenredig],
    [neemt af, maar niet evenredig],
  ),
  juist: "A")[In $"GF" = 1 + 2 nu + dots$ staat $nu$ in de eerste macht, met positieve factor $+2$. Fysisch: een grotere $nu$ betekent dat de draad sterker dwars inkrimpt, dus dat $A$ meer daalt en $R$ extra stijgt. Daardoor neemt $"GF"$ niet af (B en D fout) en stijgt hij lineair met $nu$ ("evenredig toenemen" betekent hier "toenemen met $nu$" (A), dus C is fout).]

#examenblok("juni 2016 vraag 4", [De gage factor van rekstrookjes ...],
  opties: (
    [is nooit 0],
    [is nooit groter dan 2],
    [is onafhankelijk van de temperatuur],
    [kan negatief zijn],
  ),
  juist: "D")[Een n-type halfgeleider heeft een GF van $-100$ tot $-140$ (en nikkel $-12$ tot $-20$). 
  - *B* is fout, halfgeleiders halen meer dan $100$.
  - *C* is fout, de GF heeft zelf een temperatuurcoëfficiënt.]

#examenblok("2016 vraag 18", [De gage factor ...],
  opties: (
    [is nooit negatief],
    [is nooit nul],
    [is nooit groter dan 2],
    [is onafhankelijk van de temperatuur],
  ),
  juist: "B")[De andere drie zijn aantoonbaar fout (zie de vorige vraag). Let op: in deze versie staat "kan negatief zijn" niet tussen de opties, dus blijft "nooit nul" over.]

#nieuwe-sectie()

=== Rekstroken deel 2 <sec:ex-mc-rekstroken-2>

#examenblok("2017 vraag 15", [Bij rekstrookjes wordt het probleem van hoge transverse sensitivity opgelost door ...],
  opties: ([skinny end turns], [fat end turns], [gebruik van speciale lijm], [het strookje op een dikkere drager te kleven _(zelf aangevuld)_],),
  juist: "B", figuur: "assets/L5-folie-patronen.png")[Brede bochten hebben een grotere doorsnede en dus een kleinere weerstand. Hun aandeel in $Delta R$ wordt klein, en daarmee ook de transverse sensitivity. 
  - *A* is fout, smalle bochten hebben een hogere weerstand.
  - *C* is fout, de lijm bepaalt hoe goed de rek wordt overgedragen, niet in welke richting de strook gevoelig is.
  - *D* is fout, een dikkere drager verandert hooguit de stijfheid of rekoverdracht, maar neemt de dwarsgevoeligheid van de folie zelf niet weg.]

#examenblok("juni 2016 vraag 18, 2016 (januari) vraag 16", [Load cell op buiging: de kracht grijpt aan op het uiteinde van een staaf van $15 "cm"$, op $L = 10 "cm"$ van de rekstrookjes. Hoogte en breedte zijn $1 "cm"$, $Z = b h^2 \/ 6$, $E = 200 "GPa"$, $nu = 0.3$, $"GF" = 2$, vier identieke strookjes (2 boven, 2 onder), $V_"ex" = 10 "V"$. Wat is de gevoeligheid?],
  opties: ([$50$ -- $70 thin mu"V/N"$], [$20$ -- $49 thin mu"V/N"$], [$10$ -- $19 thin mu"V/N"$], [$5$ -- $9 thin mu"V/N"$]),
  juist: "A", figuur: "assets/L13-balk-4strookjes.png", toon-figuur: true)[
  *Gegeven:* $L = 10 "cm" = 0.10 "m"$, $b = h = 1 "cm" = 0.01 "m"$, $Z = b h^2 \/ 6$, $E = 200 "GPa" = 200 dot 10^9 "Pa"$, $"GF" = 2$, $V_"ex" = 10 "V"$, vier identieke strookjes (2 boven, 2 onder; $15 "cm"$ en $nu = 0.3$ zijn afleiders)

  *Gevraagd:* de gevoeligheid $S = V_o \/ F$

  *Oplossing:*
  Weerstandsmoment van een rechthoekige doorsnede:
  $ Z = (b h^2) / 6 $
  Invullen met eenheden:
  $ Z = (0.01 "m" dot (0.01 "m")^2) / 6 = 1.667 dot 10^(-7) "m"^3 $
  Product $Z E$:
  $ Z E = 1.667 dot 10^(-7) "m"^3 dot 200 dot 10^9 "Pa" = 3.33 dot 10^4 "N m" $
  Wet van Hooke met buigmoment $M = F L$:
  $ epsilon = sigma / E = (F L) / (Z E) $
  Substitutie voor $L$ en $Z E$:
  $ epsilon = (F dot 0.10 "m") / (3.33 dot 10^4 "N m") = 3 dot 10^(-6) "N"^(-1) dot F $
  Definitie van de gage factor:
  $ (Delta R) / R = "GF" dot epsilon $
  Invullen:
  $ (Delta R) / R = 2 dot 3 dot 10^(-6) "N"^(-1) dot F = 6 dot 10^(-6) "N"^(-1) dot F $
  Volle brug (2 boven in trek, 2 onder in druk) en gevoeligheid:
  $ S = V_o / F = V_"ex" dot ((Delta R) \/ R) / F $
  Invullen:
  $ S = 10 "V" dot 6 dot 10^(-6) "N"^(-1) = bold(60 thin mu"V/N") $
  - *B* ($30 thin mu"V/N"$) is fout, want die waarde krijg je met een halve brug (2 actieve strookjes).
  - *C* ($15 thin mu"V/N"$) is fout, want die waarde krijg je met een kwartbrug (1 actief strookje).
  - *D* is fout, want die ligt nog onder de kwartbrug.]

#nieuwe-sectie()

=== Inductieve sensoren <sec:ex-mc-inductief>

#examenblok("25-26 vraag 2", [Een LC-oscillator kan gebruikt worden om ...],
  opties: (
    [de afstand tussen een inductieve sensor en een voorwerp nauwkeurig op te meten],
    [de zelfinductantie te laten variëren in functie van de excitatiespanning],
    [de capacitieve waarde te laten variëren in functie van de excitatiespanning],
    [de aanwezigheid van een materiaal te meten en het resultaat draadloos door te geven],
  ),
  juist: "D", figuur: "assets/L6-lc.png")[Een naderend voorwerp verandert $L$ (of $C$) en dus de resonantiefrequentie, en die frequentie is een signaal dat je draadloos kan uitlezen (telemetrie). 
  - *A* is fout, het verband is sterk niet-lineair, dus geen nauwkeurige afstandsmeting.
  - *B* en *C* zijn fout, de excitatiespanning verandert $L$ of $C$ niet.]

#examenblok("2017 vraag 10", [Bij een mutuele-inductantiesensor met de core centraal ...],
  opties: (
    [is de uitgangsspanning maximaal],
    [stijgt de uitgangsspanning als de core naar rechts verschuift],
    [heeft de uitgangsspanning een lineair verloop], [verandert de uitgangsspanning niet als de core verschuift _(zelf aangevuld)_],),
  juist: "A", figuur: "assets/L6-mutueel.png")[Met één secundaire spoel is de koppeling maximaal als de core centraal staat (@fig:L6-mutueel). Niet verwarren met de LVDT: daar staan twee secundairen tegengesteld en is het midden net de *nulpositie*. 
  - *B* en *D* zijn fout, omdat de koppeling in het midden al maximaal is en de uitgangsspanning dus daalt zodra de core naar rechts of naar links verschuift.
  - *C* is fout, het verloop is klokvormig en niet lineair.]

#examenblok("2017 vraag 18", [Synchrone detectie ...],
  opties: (
    [heeft 3 ingangssignalen],
    [kan zowel positief als negatief zijn],
    [kan nooit een output van constant 0 V hebben],
    [kan nooit negatief zijn],
  ),
  juist: "B")[Daarvoor gebruik je ze: de fase bepaalt het teken, en zo wordt de V-vormige amplitudecurve een signaal dat door nul gaat en van teken wisselt. 
  - *A* is fout, synchrone detectie heeft twee ingangssignalen: het sensorsignaal en de excitatie als referentie.
  - *C* is fout, met de core in het midden is de uitgang $0 "V"$.
  - *D* is fout, bij $180 degree$ faseverschil wordt de uitgang net negatief.]

#examenblok("juni 2016 vraag 5", [Synchrone detectie ...],
  opties: (
    [vergelijkt de fase van de excitatiespanning met die van de sensoruitgang],
    [heeft een uitgangsspanning die niet negatief kan zijn],
    [is een dubbelzijdige gelijkrichter],
    [vergelijkt de amplitudes],
  ),
  juist: "A")[Het vermenigvuldigen met de excitatie werkt als een fasevergelijking. 
  - *B* is fout, bij $180 degree$ faseverschil is de uitgang negatief.
  - *C* is fout, een (dubbelzijdige) gelijkrichter verliest net het teken, en dus de richting.
  - *D* is fout, de schakeling vergelijkt de *fase* om het teken te vinden, niet louter de amplitudes.]

#examenblok("23-24 vraag 5, 25-26 vraag 17, voorbeeldexamen 2024", [Je kan de uitgangsspanning van een LVDT ongevoelig maken voor de amplitude van de excitatiespanning door ...],
  opties: (
    [een stroomsturing te gebruiken voor de excitatie in plaats van een spanningssturing],
    [een volledige Wheatstonebrug (4 sensoren) te gebruiken],
    [de uitgangsspanning om te vormen tot $(A - B) \/ (A + B)$, met $A$ en $B$ de twee uitgangsspanningen van de LVDT],
    [een fasedetectieschakeling te gebruiken],
  ),
  juist: "C", figuur: "assets/L6-lvdt-verschil.png")[$A$ en $B$ zijn allebei evenredig met de excitatie. In de verhouding $(A - B) \/ (A + B)$ valt die factor weg. 
  - *A* is fout, ook bij stroomsturing blijft de geïnduceerde spanning evenredig met de amplitude van de excitatie.
  - *B* is fout, een Wheatstonebrug hoort bij weerstandssensoren.
  - *D* is fout, fasedetectie geeft de *richting* (het teken), niet de ongevoeligheid voor de amplitude.]

#examenblok("juni 2016 vraag 11, 2016 vraag 4", [Een LVDT ...],
  opties: (
    [bestaat uit 2 excitatiespoelen en 1 detectiespoel],
    [verslijt niet omdat er amper wrijving is],
    [werkt zowel met wisselstroom als met gelijkstroom],
    [geen van de antwoorden is juist],
  ),
  juist: "B", figuur: "assets/L6-lvdt.png")[De core raakt de spoelen niet, dus er is bijna geen wrijving en slijtage. 
  - *A* is fout, er is één primaire (excitatie)spoel en twee secundaire (detectie)spoelen.
  - *C* is fout, zonder wisselveld is er geen inductie.]

#examenblok("2019 vraag 8, 2017 vraag 7", [$V_"out" = V sin(omega t) sin(2 pi X \/ S)$ is de formule van één van de uitgangsspanningen bij een lineaire inductosyn ...],
  opties: (
    [$V$ is de amplitude van de excitatie],
    [$X$ is de spoed van de sensor (pitch)],
    [$S$ is de verplaatsing],
    [de formule is fout],
  ),
  juist: "A", figuur: "assets/L6-inductosyn.png")[$X$ is de verplaatsing en $S$ de spoed: B en C verwisselen ze net. De formule klopt.]

#examenblok("juni 2016 vraag 1, 2016 vraag 2", [$V_"out" = V sin(omega t) sin(2 pi X \/ S)$, lineaire inductosyn ...],
  opties: (
    [$X$ is de totale lengte van de inductosyn],
    [$S$ is de verplaatsing],
    [de formule is fout],
    [$omega t$ hoort bij de frequentie van de excitatiespanning],
  ),
  juist: "D", figuur: "assets/L6-inductosyn.png")[$omega$ is de (hoek)frequentie van de excitatie, $omega t$ de bijhorende fase. $X$ is de verplaatsing (niet de totale lengte) en $S$ de spoed.]

#nieuwe-sectie()

=== Capacitieve sensoren <sec:ex-mc-capacitief>

#examenblok("25-26 vraag 21", [Twee differentiële condensatoren zitten in een volledige Wheatstonebrug, met $V_"exc"$ de excitatie, $x$ de verplaatsing en $d$ de afstand tussen de vaste platen (in de cursus bedoeld als de rustafstand $d$ tussen de bewegende middenplaat en elke vaste buitenplaat). Het uitgangssignaal is ...],
  opties: ([$2 V_"exc" x \/ d$], [geen van deze formules], [$V_"exc" x \/ (2 d)$], [$V_"exc" x \/ d$]),
  juist: "D", figuur: "assets/L7-differentieel-brug.png")[Eén differentiële condensator in een brug geeft $V_"exc" x \/ (2d)$ (de tweede tak staat vast op $V_"exc"\/2$). Met twee differentiële condensatoren beweegt ook de tweede tak, tegengesteld:
  $ V_o / V_"exc" = (d + x) / (2 d) - (d - x) / (2 d) = x / d $
  Hetzelfde patroon als bij rekstroken: halve brug $Delta R \/ (2R)$, volle brug $Delta R \/ R$. 
  - *A* is fout, daar is twee keer verdubbeld.
  - *C* is de halve brug.]

#examenblok("23-24 vraag 2, 25-26 vraag 13, voorbeeldexamen 2024", [Een differentiële capacitieve verplaatsingssensor ...],
  opties: (
    [kan enkel met gelijkspanning als excitatie werken om statische metingen uit te voeren],
    [heeft geen Wheatstonebrug nodig om een nauwkeurige meting uit te voeren],
    [kan enkel dynamische metingen uitvoeren],
    [kan nauwkeurig kleine verplaatsingen ($< "mm"$) meten aan een hoge frequentie ($> 1 "kHz"$)],
  ),
  juist: "D", figuur: "assets/L7-differentieel.png")[Kleine massa en breed frequentiespectrum: kleine verplaatsingen, snel. 
  - *A* is fout, een condensator heeft AC-excitatie nodig, met DC loopt er geen stroom.
  - *C* is fout, hij meet ook statisch, want de *excitatie* wisselt en de verplaatsing mag constant zijn. Niet verwarren met de piëzo.
  - *B* is fout, hij wordt net in een brug gezet.]

#nieuwe-sectie()

=== Hall- en ultrasone sensoren <sec:ex-mc-hall>

#examenblok("2017 vraag 3", [Een Hall-sensor ...],
  opties: (
    [werkt met DC en AC],
    [is gemaakt van piëzo-elektrisch materiaal],
    [werkt onafhankelijk van de grootte van het magnetisch veld], [meet enkel veranderende magnetische velden _(zelf aangevuld)_],),
  juist: "A", figuur: "assets/L8-hall-effect.png")[In $V_H = I B \/ (n q t)$ staat geen afgeleide naar de tijd: een constant veld geeft een constante $V_H$. 
  - *B* is fout, het is een halfgeleider, gekozen omdat $n$ daar klein is en $V_H$ dus groot.
  - *C* is fout, $V_H$ is net evenredig met $B$.
  - *D* is fout, omdat ook een constant veld een constante $V_H$ opwekt.]

#examenblok("juni 2016 vraag 16, 2016 vraag 11", [Om de richting van een tandwiel te bepalen met differentiële Hall-sensoren, hebben we nodig ...],
  opties: ([1 Hall-sensor], [2 Hall-sensoren], [3 Hall-sensoren], [4 Hall-sensoren]),
  juist: "B", figuur: "assets/L8-richting.png")[Twee differentiële sensoren in kwadratuur ($90 degree$ verschoven). Uit welk signaal eerst flankt, volgt de draairichting. Met slechts 1 sensor (A) tel je enkel pulsen zonder richtingsinformatie; 3 of 4 sensoren (C en D) zijn overbodig omdat twee signalen in kwadratuur al volstaan.]

#examenblok("25-26 vraag 5", [Een Hall-sensor gebruik je best ...],
  opties: (
    [wanneer je op betrouwbare manier de hoekpositie wenst op te meten],
    [wanneer je snel variërende ($> 100 "Hz"$) rotationele posities wenst op te meten],
    [wanneer je hoge rotatiesnelheden ($> 100 thin 000 "rpm"$) wenst op te meten],
    [wanneer je de hoekpositie met hoge nauwkeurigheid ($< 0.01 degree$) wenst op te meten],
  ),
  juist: "A", figuur: "assets/L8-rotatiesensor.png")[Een Hall-sensor meet het veld zelf, zonder contact en ook bij stilstand. Daardoor is hij een betrouwbare keuze voor de hoekpositie. De officiële sleutel rekent de extreme eisen in B, C en D fout. Voor een nauwkeurigheid onder $0.01 degree$ (D) neem je een resolver of optische encoder (@sec:resolver).]

#nieuwe-sectie()

=== Snelheidssensoren <sec:ex-mc-snelheid>

#examenblok("2017 vraag 4", [Een variabele-reluctantiesensor ...],
  opties: (
    [meet snelheid],
    [meet temperatuur],
    [is duur], [kan statische afstanden meten _(zelf aangevuld)_],),
  juist: "A", figuur: "assets/L9-vr.png")[In $e = -N d Phi \/ d t$ staat de afgeleide van de flux. Een sneller draaiend wiel geeft een grotere spanning, dus de sensor meet snelheid. 
  - *B* is fout, hij meet geen temperatuur.
  - *C* is fout, hij is net goedkoop, want het is een spoel met een magneet.
  - *D* is fout, bij stilstand is $d Phi \/ d t = 0$ en geeft de sensor geen spanning.]

#examenblok("25-26 vraag 23", [Een variabele-reluctantiesensor ...],
  opties: (
    [is gevoelig voor de aardversnelling],
    [meet statische magnetische velden],
    [kan gebruikt worden als snelheidssensor],
    [kan gebruikt worden om statische afstanden te meten],
  ),
  juist: "C", figuur: "assets/L9-vr.png")[De spanning groeit met de snelheid, dus het is een snelheidssensor. 
  - *B* en *D* zijn fout, zonder beweging is er geen fluxverandering en dus geen signaal.
  - *A* is fout, een spoel met magneet reageert niet op de aardversnelling, dat doet een accelerometer.]

#examenblok("2016 (17/06) vraag 13", [Een gyroscope ...],
  opties: (
    [meet de rechtstreekse hoekverplaatsing],
    [meet de rechtstreekse versnelling zonder gravitatie],
    [baseert op corioliskrachten en heeft daarom altijd een ronddraaiende massa],
    [meet de rechtstreekse hoeksnelheid van een voorwerp in de ruimte],
  ),
  juist: "D", figuur: "assets/L11-gyro-coriolis.png")[Een gyroscope geeft de hoeksnelheid rechtstreeks. 
  - *A* is fout, de hoek krijg je pas door te integreren.
  - *B* is fout, hij meet geen versnelling.
  - *C* is bijna juist, een MEMS-gyroscope gebruikt de Corioliskracht, maar met een trillende massa, en niet met een ronddraaiende.]

#nieuwe-sectie()

=== Optische encoders <sec:ex-mc-optisch>

#examenblok("25-26 vraag 9", [Bij een incrementele optische encoder met 3 uitgangen (A, B, Z) ...],
  opties: (
    [kan je de absolute hoekverplaatsing bepalen],
    [moet je synchrone detectie gebruiken om de richting te bepalen],
    [moet je de drie uitgangen in kwadratuur gebruiken om de richting te bepalen],
    [kan je de richting bepalen door mode 3 te gebruiken],
  ),
  juist: "A")[Z is de indexpuls, één per omwenteling. Zodra die puls voorbijkomt, heeft de teller een vast nulpunt en ken je de hoek ten opzichte daarvan. Zonder Z ken je enkel de verandering van de hoek.
  - *B* is fout, synchrone detectie hoort bij AC-sensoren zoals de LVDT.
  - *C* is fout door het woord *drie*: enkel A en B staan in kwadratuur, Z doet niet mee aan de richting.
  - *D* is fout, er bestaat geen mode 3, alleen mode 1, 2 en 4.]

#examenblok("2017 vraag 8", [Een absolute optische encoder geeft een signaal in ...],
  opties: (
    [binaire code],
    [kwadratuurcode],
    [Gray code], [analoge spanning _(zelf aangevuld)_],),
  juist: "C")[In een Gray-code verandert er per stap precies één bit, dus de grootste fout is één positie. 
  - *A* is fout, bij binair veranderen op sommige overgangen meerdere bits tegelijk.
  - *B* is fout, kwadratuur hoort bij de incrementele encoder.
  - *D* is fout, een optische encoder levert digitale bits (blokgolven) en geen analoge spanning.]

#examenblok("2016 (17/06) vraag 19", [Een absolute optische encoder als hoekverplaatsingssensor ...],
  opties: (
    [precisie verdubbelen door mode 2],
    [nauwkeurigheid verdubbelen door mode 2],
    [kwadratuurdetectie wordt gebruikt om de richting te bepalen],
    [Gray code wordt gebruikt om het uitgangssignaal te bepalen],
  ),
  juist: "D")[Gray code is de codering van een absolute encoder. 
  - *C* is fout, kwadratuurdetectie hoort bij de incrementele encoder, en een absolute encoder kent zijn positie meteen en heeft geen richtingsdetectie nodig.
  - *A* en *B* zijn fout, de modes 1, 2 en 4 bestaan alleen bij de incrementele encoder.]

#nieuwe-sectie()

=== Accelerometers <sec:ex-mc-accelerometers>

#examenblok("oefenvraag E19", [Een seismische accelerometer heeft $m = 10$ g en $k = 10^5$ N/m. Tot ongeveer welke frequentie is hij bruikbaar als versnellingsmeter?],
  opties: (
    [tot 500 Hz],
    [tot ongeveer 100 Hz],
    [boven 500 Hz],
    [tot 5 kHz],
  ),
  juist: "B", figuur: "assets/L10-bode.png")[
  *Gegeven:* $m = 10 "g" = 0.01 "kg"$, $k = 10^5 "N/m"$

  *Gevraagd:* de bruikbare bovengrens van de frequentie $f_"max"$

  *Oplossing:*
  Eigenhoekfrequentie van een massa-veersysteem:
  $ omega_n = sqrt(k / m) $
  Invullen met eenheden:
  $ omega_n = sqrt((10^5 "N/m") / (0.01 "kg")) = 3162 "rad/s" $
  Omrekenen naar eigenfrequentie in hertz:
  $ f_n = omega_n / (2 pi) $
  Invullen:
  $ f_n = (3162 "rad/s") / (2 pi) = 503 "Hz" $
  Vuistregel voor het vlakke werkgebied ruim onder $f_n$:
  $ f_"max" approx f_n / 5 $
  Invullen:
  $ f_"max" approx (503 "Hz") / 5 approx 100 "Hz" $
  - *A* en *C* zijn fout, omdat $500 "Hz"$ op de resonantiepiek ligt.
  - *D* is fout, omdat $5 "kHz"$ ver boven $f_n$ ligt, waar de sensor als seismometer werkt.]

#examenblok("2017 vraag 9", [Een seismische massa op een piëzokristal in een behuizing: welk soort sensor is dit?],
  opties: (
    [piëzo-elektrische accelerometer],
    [piëzo-elektrische snelheidsmeter],
    [verplaatsingssensor], [krachtsensor _(zelf aangevuld)_],),
  juist: "A", figuur: "assets/L10-seismisch.png", toon-figuur: true)[De massa drukt bij versnelling op het kristal met $F = M a$, en het kristal geeft $q = d M a$. De lading is dus evenredig met de versnelling. 
  - *B* en *C* zijn fout, de lading hangt niet af van de snelheid of de verplaatsing.
  - *D* is fout, door de seismische massa meet je de traagheidskracht $F = M a$ door versnelling van de behuizing, en geen uitwendige kracht zoals bij een krachtsensor.]

#examenblok("2016 (17/06) vraag 7, 2016 (januari) vraag 15 en 25-26 vraag 10", [Een IEPE-accelerometer ...],
  opties: (
    [heeft een voedingsspanning nodig],
    [heeft slechts 3 aansluitingen],
    [meet ook constante versnelling],
    [meet ook gravitatieversnelling],
  ),
  juist: "A", figuur: "assets/L10-iepe.png")[De ingebouwde versterker heeft een constante-stroombron nodig. Voeding en signaal delen één draad, dus er zijn twee aansluitingen en B is fout.
  - *C* en *D* zijn fout, het blijft een piëzo-sensor en meet dus niets bij frequentie nul.]

#nieuwe-sectie()

=== MEMS <sec:ex-mc-mems>

#examenblok("2019 vraag 1", [Tekening van een capacitieve accelerometer. Wat is dit?],
  opties: (
    [geen van onderstaande],
    [accelerometer],
    [snelheidsmeter], [krachtsensor _(zelf aangevuld)_],),
  juist: "B", figuur: "assets/L11-cap-doorsnede.png", toon-figuur: true)[Een seismische massa hangt aan veren tussen twee sets vaste fingers. Versnelt de behuizing, dan blijft de massa achter en verandert de spleet zodat $C_1$ stijgt en $C_2$ daalt. Dat is een differentiële condensator die versnelling meet. C en D zijn fout omdat een snelheidsmeter of krachtsensor geen seismische massa tussen de fingers van een kamstructuur gebruikt (waarmee ook A vervalt).]

#examenblok("oefenvraag E20", [Waarom heeft een MEMS-gyroscope een trillende en geen draaiende massa?],
  opties: (
    [omdat draaien te veel energie kost],
    [omdat de corioliskracht alleen een snelheid nodig heeft, en een trillende massa die op een chip haalbaar maakt],
    [omdat een draaiende massa niet nauwkeurig genoeg is],
    [omdat het goedkoper is],
  ),
  juist: "B", figuur: "assets/L11-gyro-vork.png")[$F_C = 2 m (v times omega)$: er moet een snelheid $v$ zijn ten opzichte van het draaiende frame. Een trillende massa heeft die snelheid afwisselend in twee richtingen. Lagers en roterende delen zijn op micrometerschaal niet te maken. De uitwijking loodrecht op de trilling wordt capacitief uitgelezen. A (energieverbruik), C (nauwkeurigheid) en D (kostprijs) zijn niet de reden waarom een draaiende massa in een MEMS-chip ontbreekt.]

#nieuwe-sectie()

=== Druksensoren <sec:ex-mc-druk>

#examenblok("2017 vraag 13, 2016 (januari) vraag 8, juni 2016 vraag 9", [Bij druksensoren met een vastgeklemd membraan ...],
  opties: (
    [zitten de strookjes tangentieel aan de uiteinden en radiaal in het midden],
    [zitten de strookjes radiaal aan de uiteinden en tangentieel in het midden],
    [is de verplaatsing van het centrum evenredig met de wortel van de druk],
    [is de verplaatsing evenredig met de druk, enkel voor kleine verplaatsing/diameter],
  ),
  juist: "B", figuur: "assets/L12-membraan.png")[Aan de rand is de radiale spanning het grootst en negatief, in het midden is ze gelijk aan de tangentiële en positief. Zo krijg je $+Delta R$ en $-Delta R$ op één membraan. 
  - *A* is fout, die draait de plaatsing om.
  - *C* is fout, het verband is lineair in $y_c$ en niet wortelvormig.
  - *D* is fout, het verband is lineair voor een kleine verhouding verplaatsing\/*dikte* (zie de volgende vraag).]

#examenblok("25-26 vraag 15", [Een druksensor op basis van de verplaatsing van het midden van een ingeklemd membraan ...],
  opties: (
    [heeft een verplaatsing evenredig met de wortel van de druk],
    [heeft een verplaatsing evenredig met de druk, enkel voor kleine verplaatsing\/*dikte*-verhoudingen],
    [heeft altijd een verplaatsing evenredig met de druk],
    [heeft een verplaatsing evenredig met de druk, enkel voor kleine verplaatsing\/*diameter*-verhoudingen],
  ),
  juist: "B", figuur: "assets/L12-membraan.png")[In de formule voor $P$ staat naast de term $y_c \/ t$ ook $0.488 (y_c \/ t)^3$. Die kubieke term valt enkel weg als $y_c \/ t$ klein is, met $t$ de *dikte* van het membraan. Daarom is D fout, want de diameter staat niet in die verhouding. Het verband is ook niet altijd lineair (C) en niet wortelvormig (A).]

#examenblok("voorbeeldvraag (rosette-druksensor)", [De formule voor een druksensor op basis van een rosette is $e_0 \/ E_("ex") = 820 P R^2 (1 - nu^2) \/ (E t^2)$. Wat is $t$ in deze vergelijking?],
  opties: (
    [de dikte van de rosette-film],
    [de dikte van het membraan],
    [de breedte van de rosette-film],
    [de breedte van het membraan],
  ),
  juist: "B", figuur: "assets/L13-rosette.png")[$t$ is de dikte van het membraan: in de formules voor $P$, $S_r$ en $S_t$ staat dezelfde $t$ naast de straal $R$ van het membraan. De maten van de rosette-film (A en C) komen niet in de formule voor, en D is fout omdat een rond membraan geen breedte heeft maar een straal $R$ en een dikte $t$.]

#examenblok("23-24 vraag 6, 25-26 vraag 12, voorbeeldexamen 2024", [Fig.: optische druksensor. Welke bewering is juist?],
  opties: (
    [de uitgangsspanning is evenredig met het kwadraat van de druk],
    [de uitgangsspanning is evenredig met de wortel van de druk],
    [de referentiefotodiode realiseert synchrone detectie],
    [de referentiefotodiode compenseert de veroudering van de led],
  ),
  juist: "D", figuur: "assets/L12-optisch.png", toon-figuur: true)[Een led wordt met de jaren zwakker. De referentiefotodiode meet hoeveel licht de led uitstuurt. Door het meetsignaal erdoor te delen valt de veroudering weg (een ratiometrische meting). 
  - *A* en *B* zijn fout, voor kleine doorbuiging is de uitgang lineair in de druk.
  - *C* is fout, de referentiediode dient om te delen, niet om te demoduleren.]

#nieuwe-sectie()

=== Kracht- en torsiesensoren <sec:ex-mc-kracht>

#examenblok("23-24 vraag 3, 25-26 vraag 16, voorbeeldexamen 2024", [Een piëzo-elektrische krachtsensor ...],
  opties: (
    [kan enkel een kracht opmeten via het Coriolis-effect],
    [kan enkel dynamische krachten opmeten, dus geen statische zoals de zwaartekracht],
    [heeft een seismische massa nodig om een statische kracht te meten],
    [kan alle inwerkende krachten meten behalve de zwaartekracht],
  ),
  juist: "B", figuur: "assets/L13-piezo-kracht.png")[De ingangsweerstand $R$ over de capaciteit $C_T$ vormt een hoogdoorlaat, dus onder $f_0$ lekt de lading weg. 
  - *A* is fout, Coriolis hoort bij de gyroscope.
  - *C* is fout, een massa verandert niets aan het wegvloeien van de lading.
  - *D* is fout, elke constante kracht verdwijnt uit het signaal, niet alleen de zwaartekracht.]

#examenblok("juni 2016 vraag 8, 2016 (januari) vraag 7", [FSR (figuur 3-15, FSR 402) ...],
  opties: (
    [de uitgangsspanning is lineair met de kracht],
    [de weerstand stijgt met toenemende kracht],
    [de weerstand daalt met stijgende druk],
    [de weerstand is niet lineair],
  ),
  juist: "C", figuur: "assets/L13-fsr.png", toon-figuur: true)[FSR staat hier voor Force Sensitive Resistor en niet voor Full Scale Range. Meer kracht geeft meer contactpunten en dus een lagere weerstand (C), terwijl B het omgekeerde beweert. A is fout omdat de weerstand niet lineair verloopt met de kracht (en een FSR zelf een weerstand levert, geen rechtstreekse spanning). Hoewel het verband ook niet-lineair is (D), vraagt de opgave naar de richting waarin de weerstand verandert.]

#examenblok("2017 vraag 17", [Een piëzo-elektrische sensor is ...],
  opties: ([een ladingsgenerator], [een stroomgenerator], [een spanningsgenerator], [een inductieve sensor]),
  juist: "A", figuur: "assets/L13-piezo-laag.png")[$q = K x$: de sensor levert lading. De spanning volgt pas uit $v = q \/ C_T$ en hangt dus van je kabel af. Daarom is "spanningsgenerator" (C) fout. Het is ook geen stroombron (B), al kun je de lading omzetten in een stroom $i = d q \/ d t$ voor de analyse (@sec:piezo-circuit). Het piëzo-effect berust op kristalvervorming en is niet inductief (D fout).]

#examenblok("juni 2016 vraag 3", [Een piëzo-elektrische verplaatsingssensor ...],
  opties: (
    [doet statische metingen met een instrumentatieversterker],
    [doet statische metingen met een shuntcondensator],
    [doet statische metingen met een shuntcondensator en een hoge ingangsweerstand],
    [doet geen statische metingen],
  ),
  juist: "D", figuur: "assets/L13-piezo-circuit.png")[B en C verlagen $f_0$ wel: een shuntcondensator vergroot $C_T$ en een hogere $R$ verkleint $f_0$ nog meer. Maar $f_0 = 1 \/ (2 pi R C_T)$ wordt nooit nul (zie het voorbeeld: $0.32 "Hz"$ is nog steeds geen DC). A is fout: een instrumentatieversterker versterkt een spanningsverschil en verandert $R$ en $C_T$ niet.]

#examenblok("25-26 vraag 7", [Een piëzo-elektrische verplaatsingssensor ...],
  opties: (
    [is een actieve sensor],
    [kan statische metingen uitvoeren met een instrumentatieversterker],
    [wordt best gevolgd door een shunt-*weerstand* om $f_0$ te verkleinen],
    [wordt best gevolgd door een shunt-*capaciteit* om $f_0$ te verkleinen],
  ),
  juist: "D", figuur: "assets/L13-piezo-hoogdoorlaat.png")[$f_0 = 1 \/ (2 pi R C_T)$: een extra capaciteit vergroot $C_T$ en verkleint dus $f_0$. Een weerstand parallel verkleint $R$ en duwt $f_0$ juist omhoog (C). De prijs van D is een lagere $K_v$. 
  - *A* is fout, een piëzo wekt zelf zijn signaal op en is *passief* (@sec:passief-vs-actief).
  - *B* is fout, een instrumentatieversterker verandert $R$ en $C_T$ niet, dus $f_0$ blijft groter dan nul.]

#nieuwe-sectie()

=== Debietsensoren <sec:ex-mc-debiet>

#examenblok("2017 vraag 2", [Een differentiële druksensor als debietmeter: de snelheid is ...],
  opties: (
    [evenredig met de druk],
    [omgekeerd evenredig met de druk],
    [evenredig met het kwadraat van de druk],
    [evenredig met de wortel van de druk],
  ),
  juist: "D", figuur: "assets/L14-orifice.png")[Er geldt $v_2 = sqrt(2 Delta p \/ (rho (1 - A_2^2 \/ A_1^2))) prop sqrt(Delta p)$. De snelheid, en dus $Q = A v$, gaat met de wortel van het drukverschil. 
  - *A* en *C* volgen niet uit $Delta p prop v^2$.
  - *B* is fout, meer snelheid geeft een groter drukverschil (pressure drop), niet minder.]

#examenblok("oefenvraag E17", [Een venturi geeft bij vol debiet een drukverschil van $100 "mbar"$. Bij welk drukverschil meet je de helft van het debiet?],
  opties: ([$50 "mbar"$], [$25 "mbar"$], [$70 "mbar"$], [$10 "mbar"$]),
  juist: "B", figuur: "assets/L14-nozzle-venturi-dall.png")[
  *Gegeven:* $Delta p_1 = 100 "mbar"$, $Q_2 \/ Q_1 = 1 \/ 2$

  *Gevraagd:* het drukverschil $Delta p_2$ bij half debiet

  *Oplossing:*
  Uit het kwadratische verband $Q prop sqrt(Delta p)$ volgt:
  $ Delta p_2 = Delta p_1 (Q_2 / Q_1)^2 $
  Invullen met eenheden:
  $ Delta p_2 = 100 "mbar" dot (1 / 2)^2 = 25 "mbar" $
  Bij klein debiet wordt $Delta p$ dus heel klein en stijgt de relatieve meetfout, waardoor het bruikbare bereik beperkt blijft tot ongeveer 1:3 à 1:4.
  - *A* ($50 "mbar"$) is fout, want dat zou gelden bij een lineair verband $Q prop Delta p$.
  - *C* ($70 "mbar"$) is fout, want dat komt van $100 \/ sqrt(2)$.
  - *D* ($10 "mbar"$) is fout, want dat volgt uit geen van beide verbanden.]

#examenblok("2016 (januari) vraag 9", [Een elektromagnetische debietmeter ...],
  opties: (
    [is niet bidirectioneel],
    [vereist een isolerende vloeistof (mazout)],
    [geeft geen drukverlies (pressure loss)],
    [kan enkel met AC werken],
  ),
  juist: "C", figuur: "assets/L14-em-principe.png")[Er steekt niets in de leiding, dus er is geen drukverlies. 
  - *A* is fout, $e = B l v$ keert van teken met $v$, dus de meter meet in twee richtingen.
  - *B* is fout, de vloeistof moet net *geleiden* (zie @sec:em-geleiding).
  - *D* is fout, de basisversie werkt met een DC-veld, AC is een verbetering tegen polarisatie.]

#examenblok("juni 2016 vraag 10", [Een elektromagnetische debietmeter ...],
  opties: (
    [werkt enkel voor een isolerende vloeistof],
    [geeft geen drukverlies (pressure drop)],
    [is niet bidirectioneel],
    [werkt enkel met een wisselend magnetisch veld],
  ),
  juist: "B", figuur: "assets/L14-em-opbouw.png")[Zelfde vraag als de vorige met andere opties. Geen obstructie in de leiding betekent geen drukverlies. 
  - *A* is fout, de vloeistof moet geleiden (minimaal $5 thin mu"S/cm"$).
  - *C* is fout, de meter is bidirectioneel.
  - *D* is fout, een DC-veld kan, maar polariseert de elektroden.]

#examenblok("oefenvraag E18", [Waarom werkt een elektromagnetische debietmeter niet op mazout?],
  opties: ([mazout is te viskeus], [mazout geleidt niet], [mazout is te licht], [mazout tast de elektroden aan]),
  juist: "B")[$e = B l v$ ontstaat doordat ladingsdragers in de vloeistof door het magneetveld worden afgebogen. Zonder geleiding zijn er geen ladingsdragers en dus geen spanning. Water, zuren en pulp werken. Olie, benzine en gedestilleerd water niet. De viscositeit (A) en massadichtheid (C) spelen geen rol omdat er niets in de leiding zit, en het probleem is niet chemische aantasting (D) maar het ontbreken van ionen.]

#nieuwe-sectie()

=== Temperatuursensoren <sec:ex-mc-temperatuur>

#examenblok("2016 januari vraag 10", [Een RTD ...],
  opties: (
    [kan self-heating vermijden met de 4-draadsmethode],
    [kan self-heating vermijden met stroompulsen in plaats van een constante stroom],
    [heeft een bereik tot $1300 degree "C"$],
    [kan gebruikt worden als passieve sensor],
  ),
  juist: "B")[Stroompulsen houden het gemiddelde vermogen $I^2 R$ in de sensor klein. 
  - *A* is fout, 4-draads lost de kabelweerstand op, niet de self-heating.
  - *C* is fout, het bereik stopt bij $850 degree "C"$.
  - *D* is fout, een RTD heeft excitatie nodig.]

#examenblok("juni 2016 vraag 17", [Een RTD ...],
  opties: (
    [kan eigenwarming beperken door vierdraadsmeting],
    [kan temperaturen tot $1500 degree "C"$ meten],
    [kan gebruikt worden om een passieve sensor te bouwen],
    [kan eigenwarming beperken door stroompulsen in plaats van een continue stroom],
  ),
  juist: "D")[Stroompulsen beperken de eigenwarming. 
  - *A* is fout, 4-draads lost de kabelweerstand op.
  - *B* is fout, de grens is $850 degree "C"$.
  - *C* is fout, een RTD is actief.]

#examenblok("25-26 vraag 19", [Met een RTD-temperatuursensor ...],
  opties: (
    [kan je een passieve sensor bouwen],
    [kan je de eigenopwarming beperken door met stroompulsen te meten],
    [kan je de eigenopwarming beperken met een vierdraadsmeting (Kelvin)],
    [kan je temperaturen tot $1500 degree "C"$ meten],
  ),
  juist: "B")[Stroompulsen beperken de eigenopwarming.
  - *A* is fout, een RTD heeft excitatie nodig en is actief.
  - *C* is fout, een vierdraadsmeting (Kelvin) elimineert de kabelweerstand en beperkt de eigenopwarming niet.
  - *D* is fout, het bereik stopt bij $850 degree "C"$.]

#examenblok("oefenvraag E5", [Waarom meet je een Pt100 liefst met vier draden?],
  opties: (
    [om de self-heating te beperken],
    [omdat de meetstroom en de spanningsmeting dan gescheiden zijn, zodat de kabelweerstand wegvalt],
    [om het bereik te vergroten],
    [om sneller te kunnen meten],
  ),
  juist: "B", figuur: "assets/L16-vier-draad.png")[Twee draden voeren de stroom en twee draden meten de spanning bij een verwaarloosbare stroom. Self-heating ($P = I^2 R$ in de sensor, A) is een ander probleem dat je oplost met een kleinere stroom of met stroompulsen. Het aantal draden verandert niets aan het temperatuurbereik (C) of aan de responstijd (D) van het meetelement.]

#examenblok("oefenvraag E15", [Wat is het grootste voordeel van een thermistor (NTC) boven een Pt100, en wat het grootste nadeel?],
  opties: (
    [veel gevoeliger, maar sterk niet-lineair en beperkt bereik],
    [lineairder en groter bereik],
    [goedkoper maar trager],
    [geen excitatie nodig],
  ),
  juist: "A")[$R = R_0 e^(beta (1\/T - 1\/T_0))$ is exponentieel. Dat geeft een grote gevoeligheid rond één temperatuur, maar je hebt een tabel of een lineariserende schakeling nodig. Het bereik blijft beperkt (@fig:L15-overzicht). De Pt100 is bijna lineair van $-200$ tot $850 degree "C"$.
  - *B* is fout, een NTC is net sterker niet-lineair en heeft een kleiner bereik.
  - *D* is fout, een NTC is een weerstandssensor en heeft excitatie nodig.]

#examenblok("oefenvraag E16", [Wat is de grootste foutbron bij een stralingsthermometer (pyrometer)?],
  opties: ([de afstand tot het object], [de emissiviteit van het oppervlak], [de omgevingstemperatuur], [de responstijd]),
  juist: "B")[De pyrometer meet $P$ en rekent terug naar $T$. Daarvoor moet hij $epsilon$ kennen. Stel je die verkeerd in, dan zit je er honderden graden naast. De afstand (A) doet er niet toe, want het meetvlak groeit even snel als de intensiteit daalt. De omgevingstemperatuur (C) heeft veel minder invloed dan de emissiviteit van het warme voorwerp, en de responstijd (D) speelt alleen bij zeer snelle temperatuurschommelingen (geen systematische fout bij het terugrekenen).]

#examenblok("2017 vraag 5", [Thermokoppels ...],
  opties: (
    [hebben altijd een ijsbad nodig],
    [hebben aansluitingen op het meettoestel die dezelfde temperatuur moeten hebben], [hebben altijd een externe excitatie nodig _(zelf aangevuld)_], [meten de absolute temperatuur van de meetlas _(zelf aangevuld)_],),
  juist: "B", figuur: "assets/L15-koudelas-ijs.png")[De aansluitingen vormen de extra juncties $V_(a c)$ en $V_(b c)$. Ze heffen elkaar alleen op bij dezelfde temperatuur, bijvoorbeeld op een isotherm blok. 
  - *A* is fout, een compensatieschakeling vervangt het ijsbad.
  - *C* is fout, een thermokoppel is passief en heeft geen externe excitatie nodig.
  - *D* is fout, een thermokoppel meet alleen een *temperatuurverschil* tussen meetlas en referentiejunctie.]

#examenblok("2019 vraag 4", [Thermokoppels ...],
  opties: (
    [kunnen niet onder $0 degree "C"$ meten],
    [kunnen een temperatuur van $1000 degree "C"$ meten],
    [zijn lineair], [hebben een externe voeding nodig _(zelf aangevuld)_],),
  juist: "B")[Type K en N meten tot $1200 degree "C"$. 
  - *A* is fout, type T meet tot $-200 degree "C"$.
  - *C* is fout, S en R zijn niet lineair.
  - *D* is fout, een thermokoppel is passief en heeft geen externe voeding nodig.]

#examenblok("2016 januari vraag 5", [Thermokoppels ...],
  opties: (
    [$V_"out"$ is lineair met $V_"in"$],
    [$V_"out"$ is lineair met het temperatuurverschil aan de junctie],
    [de meetuiteinden moeten dezelfde temperatuur hebben],
    [moeten altijd een ijsbad hebben],
  ),
  juist: "B")[Seebeck: de spanning is evenredig met het temperatuurverschil. 
  - *A* is fout, een thermokoppel is passief en heeft geen $V_"in"$.
  - *C* is fout, gelijke temperatuur geldt voor de aansluitklemmen, niet voor de meetuiteinden.
  - *D* is fout, een compensatieschakeling volstaat.]

#examenblok("juni 2016 vraag 6", [Thermokoppels ...],
  opties: (
    [de uitgangsspanning is evenredig met het temperatuurverschil tussen 2 juncties],
    [de uitgangsspanning is evenredig met de excitatie],
    [er is steeds een ijsbad nodig],
    [beide aansluitingen moeten dezelfde temperatuur hebben],
  ),
  juist: "A")[Het koppel meet een verschil. Daarom is een cold junction reference nodig. 
  - *B* is fout, het koppel is passief.
  - *C* is fout, een compensatieschakeling volstaat.
  - *D* is fout: de aansluitklemmen moeten dezelfde temperatuur hebben, niet de meetjuncties.]

#examenblok("23-24 vraag 4", [Bij thermokoppels ...],
  opties: (
    [wordt ervoor gezorgd dat het temperatuurseffect van externe juncties verdwijnt],
    [is de resolutie afhankelijk van het type thermokoppel (K, L, ...)],
    [heb je altijd minstens 3 juncties nodig],
    [is de gevoeligheid onafhankelijk van de gemeten temperatuur],
  ),
  juist: "A", figuur: "assets/L15-tk-juncties.png")[Door de aansluitklemmen op dezelfde temperatuur te brengen vallen de extra juncties weg. 
  - *B* is fout, een thermokoppel is een analoge sensor zonder digitale resolutie; het type bepaalt wel de gevoeligheid en het bereik.
  - *C* is fout, twee juncties volstaan.
  - *D* is fout, $alpha_s$ hangt af van $T$ (@fig:L15-seebeck).]

#examenblok("25-26 vraag 3", [Bij thermokoppels ...],
  opties: (
    [moet je altijd per 2 thermokoppels gebruiken],
    [kunnen geen temperaturen onder $0 degree "C"$ gemeten worden],
    [moet je beide aansluitingen aan het meettoestel op gelijke temperatuur houden],
    [is de uitgangsspanning recht evenredig met de excitatiespanning],
  ),
  juist: "C")[Dezelfde reden als bij 2017 vraag 5. 
  - *A* is fout, één thermokoppel met twee juncties (of elektronische koudelascompensatie) volstaat.
  - *B* is fout, type T meet tot $-200 degree "C"$.
  - *D* is fout, een thermokoppel is passief en heeft geen excitatie.]

#examenblok("25-26 vraag 18", [Met thermokoppels ...],
  opties: (
    [kun je niet meten onder $0 degree "C"$],
    [kan je een temperatuur van $1000 degree "C"$ opmeten],
    [is de uitgangsspanning proportioneel met het temperatuurverschil tussen de twee juncties],
    [moet je altijd 2 externe juncties opmeten],
  ),
  juist: "B")[Type K en N meten tot $1200 degree "C"$.
  - *A* is fout, type T meet tot $-200 degree "C"$.
  - *C* is fout, want de Seebeck-coëfficiënt hangt zelf van de temperatuur af. De spanning is dus maar bij benadering evenredig met het temperatuurverschil.
  - *D* is fout, je hoeft alleen de temperatuur van de koudelasaansluiting te kennen, niet twee externe juncties opmeten.]

#examenblok("oefenvraag E14", [Een thermokoppel type K ($41 mu"V"\/degree "C"$) meet een oven. De cold junction zit op $25 degree "C"$ en je meet $11.3 "mV"$. Hoe warm is de oven?],
  opties: ([$275 degree "C"$], [$300 degree "C"$], [$325 degree "C"$], [$11.3 degree "C"$]),
  juist: "B", figuur: "assets/L15-koudelas-sensor.png")[
  *Gegeven:* $S = 41 mu"V"\/degree "C" = 41 dot 10^(-6) "V"\/degree "C"$, $T_"koud" = 25 degree "C"$, $U = 11.3 "mV" = 11.3 dot 10^(-3) "V"$

  *Gevraagd:* de oventemperatuur $T_"meet"$

  *Oplossing:*
  Seebeck-verband:
  $ U = S (T_"meet" - T_"koud") $
  Omvormen naar $T_"meet"$:
  $ T_"meet" = U / S + T_"koud" $
  Invullen met eenheden:
  $ T_"meet" = (11.3 dot 10^(-3) "V") / (41 dot 10^(-6) "V"\/degree "C") + 25 degree "C" = 275 degree "C" + 25 degree "C" = 300 degree "C" $
  - *A* ($275 degree "C"$) is fout, want daarbij is de koudelastemperatuur vergeten.
  - *C* ($325 degree "C"$) is fout, want daarbij zijn de $25 degree "C"$ verkeerd opgeteld (of is er een rekenfout gemaakt).
  - *D* ($11.3 degree "C"$) is fout, want dat verwart de gemeten spanning in mV met graden Celsius.]

#nieuwe-sectie()

=== Signal conditioning <sec:ex-mc-sc>

#examenblok("oefenvraag E1", [Een instrumentatieversterker heeft een CMRR van $100 "dB"$. Het brugsignaal is $5 "mV"$ en er staat $2 "V"$ common-mode ruis op beide draden. Hoe groot is de fout aan de uitgang, uitgedrukt aan de ingang?],
  opties: ([$2 "mV"$], [$20 mu"V"$], [$200 mu"V"$], [$2 mu"V"$]),
  juist: "B", figuur: "assets/L16-common-mode.png")[
  *Gegeven:* $"CMRR" = 100 "dB"$, $V_"sig" = 5 "mV"$, $V_(c m) = 2 "V"$

  *Gevraagd:* de fout $V_"fout"$ aan de uitgang, uitgedrukt aan de ingang

  *Oplossing:*
  Definitie van de CMRR:
  $ "CMRR" = 20 log_10 (A_(d m) / A_(c m)) $
  Omvormen naar de versterkingsverhouding:
  $ A_(d m) / A_(c m) = 10^("CMRR" \/ 20) $
  Invullen:
  $ A_(d m) / A_(c m) = 10^(100 \/ 20) = 10^5 $
  Common-mode fout, uitgedrukt aan de ingang:
  $ V_"fout" = V_(c m) / (A_(d m) \/ A_(c m)) $
  Invullen met eenheden:
  $ V_"fout" = (2 "V") / 10^5 = 20 mu"V" $
  Dat is $0.4 %$ van het brugsignaal van $5 "mV"$.
  - *A* ($2 "mV"$) is fout, want dat hoort bij een CMRR van $60 "dB"$ ($10^3$).
  - *C* ($200 mu"V"$) is fout, want dat hoort bij een CMRR van $80 "dB"$ ($10^4$).
  - *D* ($2 mu"V"$) is fout, want dat hoort bij een CMRR van $120 "dB"$ ($10^6$).]

#examenblok("25-26 vraag 11", [Welk type galvanische isolatie gebruik je voor een hoogfrequent, laagvermogen analoog signaal met minimale vertraging?],
  opties: (
    [geen van de andere],
    [capacitief],
    [optisch],
    [inductief],
  ),
  juist: "B", figuur: "assets/L16-isolatie.png")[Capacitieve isolatie is snel, compact en heeft een lage vertraging voor kleine signalen. Optisch heeft een beperkte analoge bandbreedte. Inductief dient voor hoge spanning en energieoverdracht.]

#examenblok("oefenvraag E3", [Waarom stuurt een industriële transmitter $4$-$20 "mA"$ en niet $0$-$20 "mA"$?],
  opties: (
    [omdat $0 "mA"$ niet kan],
    [omdat een gebroken draad ($0 "mA"$) dan te onderscheiden is van een meting van nul],
    [omdat de voeding minstens $4 "mA"$ nodig heeft],
    [om de kabelweerstand te compenseren],
  ),
  juist: "B", figuur: "assets/L16-transmitter.png")[Dat heet live zero. Bij $0$-$20 "mA"$ lijkt een kabelbreuk op een geldige meting van de laagste waarde. De sensor kan zich ook voeden uit de $4 "mA"$ (C), maar dat is een bijkomend voordeel en niet de hoofdreden. A is fout omdat $0 "mA"$ elektrisch wel mogelijk is, maar bewust wordt vermeden om draadbreuk te herkennen. Dat je stroom stuurt, vermijdt de kabelweerstand (D), want de stroom in een lus is overal gelijk.]

#examenblok("oefenvraag E4", [Een $4$-$20 "mA"$ transmitter meet $0$-$200 degree "C"$. Je leest $12 "mA"$ af over een weerstand van $250 Omega$. Welke temperatuur en welke spanning?],
  opties: (
    [$100 degree "C"$ en $3 "V"$],
    [$120 degree "C"$ en $3 "V"$],
    [$100 degree "C"$ en $2.4 "V"$],
    [$150 degree "C"$ en $5 "V"$],
  ),
  juist: "A", figuur: "assets/L16-transmitter-draden.png")[
  *Gegeven:* $I_"min" = 4 "mA"$, $I_"max" = 20 "mA"$, $T_"min" = 0 degree "C"$, $T_"max" = 200 degree "C"$, $I = 12 "mA" = 0.012 "A"$, $R = 250 Omega$

  *Gevraagd:* de temperatuur $T$ en de spanning $U$ over de weerstand

  *Oplossing:*
  Lineaire schaling van stroom naar temperatuur:
  $ T = T_"min" + (I - I_"min") / (I_"max" - I_"min") (T_"max" - T_"min") $
  Invullen met eenheden:
  $ T = 0 degree "C" + (12 "mA" - 4 "mA") / (20 "mA" - 4 "mA") (200 degree "C" - 0 degree "C") = 100 degree "C" $
  Wet van Ohm voor de spanning over de meetweerstand:
  $ U = I R $
  Invullen met eenheden:
  $ U = 0.012 "A" dot 250 Omega = 3 "V" $
  Over $250 Omega$ wordt $4$-$20 "mA"$ precies $1$-$5 "V"$, het standaard ingangsbereik van een ADC.
  - *B* is fout, want die maakt een rekenfout op de temperatuurschaal.
  - *C* is fout, want die deelt de stroom verkeerd voor de spanning.
  - *D* is fout, want die geeft de waarden bij $16 "mA"$ ($150 degree "C"$) en $20 "mA"$ ($5 "V"$).]

#nieuwe-sectie()

=== DAC -- Digital to Analog Conversion <sec:ex-mc-dac>

#examenblok("oefenvraag E11", [Waarom gebruikt een R-2R ladder-DAC maar twee weerstandswaarden?],
  opties: (
    [om plaats te besparen],
    [omdat weerstanden van dezelfde waarde veel nauwkeuriger op elkaar af te stemmen zijn dan een reeks die over $2^n$ varieert],
    [omdat het sneller is],
    [omdat er dan minder stroom loopt],
  ),
  juist: "B", figuur: "assets/L17-r2r.png")[Bij een binary-weighted DAC met 12 bit loopt de reeks van $R$ tot $2048 R$. De grootste weerstand moet even nauwkeurig zijn als de kleinste, en dat lukt niet op een chip. Het afstemmen van twee identieke weerstanden lukt wel, tot ongeveer $0.01 %$. A, C en D zijn niet de reden.]

#examenblok("25-26 vraag 4", [De aangelegde referentiespanning voor een 12-bit DAC is belangrijk omdat ...],
  opties: (
    [de maximaal toegelaten fout op deze referentiespanning kleiner moet zijn dan 1 ppm/$""^circle.small$C],
    [de maximaal toegelaten fout op deze referentiespanning kleiner moet zijn dan 20 ppm/$""^circle.small$C],
    [de maximaal toegelaten fout op deze referentiespanning kleiner moet zijn dan de resolutie $1\/2^12$ van de DAC],
    [de maximaal toegelaten fout op deze referentiespanning kleiner moet zijn dan 0,5 keer de resolutie $1\/2^12$ van de DAC],
  ),
  juist: "D")[$V_"ref"$ staat als factor in $A = K V_"ref" D$. Een relatieve fout op $V_"ref"$ komt dus onveranderd op de uitgang terecht. Eén LSB is $1\/2^12 approx 244 "ppm"$ van de volle schaal. Is de fout even groot, dan staat de uitgang een volledige stap verkeerd. Daarom is de eis een halve LSB (D). C is een factor 2 te ruim. A en B zijn waarden per graad: 1 ppm/$""^circle.small$C is het 12-bit-resultaat en 20 ppm/$""^circle.small$C het 8-bit-resultaat voor een bereik van 100 $""^circle.small$C. Ze volgen uit D door te delen door het temperatuurbereik en zijn geen algemene eis.]

#nieuwe-sectie()

=== ADC -- Analog to Digital Conversion <sec:ex-mc-adc>

#examenblok("oefenvraag E8", [Een 12-bit ADC met een bereik van 10 V. Wat is de resolutie en de theoretische SNR?],
  opties: (
    [2,44 mV en 74 dB],
    [2,44 mV en 72 dB],
    [1,22 mV en 74 dB],
    [4,88 mV en 68 dB],
  ),
  juist: "A")[
  *Gegeven:* $n = 12$ bit, $"FSR" = 10 "V"$

  *Gevraagd:* de resolutie $q$ en de theoretische signaal-ruisverhouding $"SNR"$

  *Oplossing:*
  Stapgrootte (resolutie) van een $n$-bit ADC:
  $ q = "FSR" / 2^n $
  Invullen met eenheden:
  $ q = (10 "V") / 2^12 = (10 "V") / 4096 = 2.44 "mV" $
  Theoretische signaal-ruisverhouding:
  $ "SNR" = 6.02 n + 1.76 $
  Invullen:
  $ "SNR" = 6.02 dot 12 + 1.76 = 74 "dB" $
  - *B* is fout, want die heeft de juiste resolutie maar een verkeerde SNR: $72 "dB"$ komt van $6 dot 12$, zonder de $1.76$.
  - *C* is fout, want die neemt $q \/ 2$ als resolutie, en dat is de maximale quantization error.
  - *D* is fout, want die waarden horen bij 11 bit.]

#examenblok("oefenvraag E9", [Je brugsignaal is 10 mV vol bereik en je ADC heeft een bereik van 10 V. Hoeveel bits heb je nodig voor een resolutie van 1 $mu$V?],
  opties: ([12], [16], [24, of eerst versterken], [10]),
  juist: "C")[
  *Gegeven:* $"FSR" = 10 "V"$, $q = 1 thin mu"V" = 10^(-6) "V"$, brugsignaal $10 "mV"$

  *Gevraagd:* het benodigde aantal bits $N$

  *Oplossing:*
  Benodigde aantal kwantisatiestappen:
  $ M = "FSR" / q $
  Invullen met eenheden:
  $ M = (10 "V") / (1 thin mu"V") = 10^7 $
  Aantal bits uit $2^N >= M$:
  $ N >= log_2(M) $
  Invullen:
  $ N >= log_2(10^7) approx 23.3 $
  Afronden naar boven geeft $N = 24$ bit.
  Versterk je het brugsignaal van $10 "mV"$ eerst $1000 times$ met een instrumentatieversterker tot $10 "V"$, dan dalen de nodige stappen tot $10^4$ en volstaat 14 bit.
  - *D* ($10$ bit) is fout, want op $10 "V"$ is de stapgrootte ongeveer $9.8 "mV"$, veel te grof voor $1 mu"V"$.
  - *A* ($12$ bit) is fout, want de stapgrootte is ongeveer $2.44 "mV"$, veel te grof voor $1 mu"V"$.
  - *B* ($16$ bit) is fout, want de stapgrootte is ongeveer $153 mu"V"$, veel te grof voor $1 mu"V"$.]

#examenblok("oefenvraag E10", [Waarom onderdrukt een integrerende (dual-slope) ADC netruis van 50 Hz?],
  opties: (
    [omdat hij een ingebouwd filter heeft],
    [omdat hij integreert over een veelvoud van 20 ms, en de gemiddelde waarde van een volledige sinusperiode nul is],
    [omdat hij traag is],
    [omdat hij differentieel meet],
  ),
  juist: "B", figuur: "assets/L18-dual-slope.png")[50 Hz heeft een periode van 20 ms. Integreer je over 20, 40, 60 ms enzovoort, dan is de bijdrage van de netspanning exact nul. 
  - *A* is fout, er zit geen filter in, de uitmiddeling is het filter.
  - *C* is fout, trage ADC's zonder dit integratiegedrag onderdrukken netruis niet.
  - *D* heeft er niets mee te maken. Is de netfrequentie 60 Hz, dan kies je $T_1$ als veelvoud van 16,67 ms.]

#examenblok("25-26 vraag 20", [Stel dat je een digitale personenweegschaal moet voorzien van een ADC. Welk type zou het best gebruikt worden?],
  opties: (
    [integrerende dual-slope ADC],
    [successive approximation (SAR) ADC],
    [sigma-delta ADC],
    [thermometer ADC],
  ),
  juist: "A")[Je gewicht verandert traag, maar het signaal schommelt omdat je nooit helemaal stilstaat. Een integrerende ADC neemt het gemiddelde over de meettijd, waardoor die schommeling wegvalt.
  - *B* meet één moment, dus krijg je bij elke beweging een andere waarde. Zijn snelheid heb je hier niet nodig.
  - *C* haalt tot 32 bit, maar dat is meer resolutie dan een personenweegschaal nodig heeft.
  - *D* (thermometer of flash) is razendsnel maar grof, het omgekeerde van wat hier nodig is.]

#nieuwe-sectie()

=== Sampling en aliasing <sec:ex-mc-sampling>

#examenblok("25-26 / oefenvraag E7", [Waarom eist Nyquist $f_s > 2 f_"max"$ en niet $f_s >= 2 f_"max"$?],
  opties: (
    [om een veiligheidsmarge te hebben],
    [omdat je een sinus die exact op $f_s \/ 2$ ligt niet kunt reconstrueren: je kunt op de nuldoorgangen samplen en dan meet je overal nul],
    [omdat de ADC tijd nodig heeft],
    [omdat het filter niet ideaal is],
  ),
  juist: "B", figuur: "assets/L19-alias-tijd.png")[Bij exact $2 f_"max"$ bepaalt de fase of je de toppen of de nuldoorgangen raakt. Bij de nuldoorgangen is het resultaat 0 en gaat het signaal verloren. A, C en D beschrijven praktische problemen. Die verklaren waarom je in de praktijk $3$ tot $5 times f_"max"$ neemt, maar niet het strikte ongelijkheidsteken.]

#examenblok("oefenvraag E6", [Een signaal van 900 Hz wordt gesampled op 1 kHz. Welke frequentie zie je?],
  opties: (
    [900 Hz],
    [100 Hz],
    [450 Hz],
    [1900 Hz],
  ),
  juist: "B", figuur: "assets/L19-alias-freq.png")[
  *Gegeven:* $f = 900 "Hz"$, $f_s = 1 "kHz" = 1000 "Hz"$

  *Gevraagd:* de waargenomen aliasfrequentie $f_"alias"$

  *Oplossing:*
  Aliasformule met $k$ een geheel getal zodat $f_"alias" <= f_s \/ 2$:
  $ f_"alias" = |f - k f_s| $
  Invullen met $k = 1$ en eenheden:
  $ f_"alias" = |900 "Hz" - 1 dot 1000 "Hz"| = 100 "Hz" $
  - *A* is fout, want $900 "Hz"$ is de echte frequentie, die je niet meer ziet.
  - *C* is fout, want $450 "Hz"$ is de helft van $900 "Hz"$ en komt niet uit de formule.
  - *D* is fout, want $1900 "Hz"$ is $900 + 1000$, een som in plaats van het verschil met $k f_s$.]

#examenblok("oefenvraag E2", [Waarom moet een anti-aliasingfilter vóór de ADC staan en niet erna?],
  opties: (
    [omdat een digitaal filter meer rekenkracht kost],
    [omdat aliasing bij het samplen zelf ontstaat en daarna niet meer ongedaan te maken is],
    [omdat de ADC anders in verzadiging gaat],
    [omdat de ingangsimpedantie van de ADC te laag is],
  ),
  juist: "B", figuur: "assets/L16-anti-aliasing.png")[Bij het samplen vouwt alles boven $f_s \/ 2$ terug in de band. Een component van 1300 Hz op 1 kHz verschijnt als 300 Hz en is niet te onderscheiden van een echt signaal van 300 Hz. Een digitaal filter kan die informatie niet meer terughalen. A, C en D zijn niet de reden.]

#nieuwe-sectie()

=== Data-interfacing <sec:ex-mc-interfacing>

#examenblok("oefenvraag E12", [Waarom heeft een I#super[2]C-bus pull-upweerstanden nodig?],
  opties: (
    [om de spanning te begrenzen],
    [omdat de uitgangen open-drain zijn: ze kunnen de lijn alleen laag trekken, niet hoog],
    [om reflecties te dempen],
    [om de bus te voeden],
  ),
  juist: "B")[Elk toestel kan de lijn alleen naar de ground trekken. Zou een toestel de lijn ook actief hoog kunnen duwen, dan sluit het kort met een toestel dat dezelfde lijn laag trekt. Bij open drain wint degene die laag trekt, en dat maakt de bus veilig met meerdere deelnemers. De opgaande flank komt van de pull-upweerstand die de buscapaciteit oplaadt met tijdconstante $tau = R_p C_"bus"$. Daarom is I2C trager dan een bus met actieve uitgangen. A, C en D zijn niet de reden.]

#examenblok("oefenvraag E13", [Een PWM-signaal van 24 V met een duty cycle van 30 %. Wat is de gemiddelde spanning, en waarom is PWM efficiënter dan een lineaire regeling?],
  opties: (
    [7,2 V, de schakelaar staat altijd volledig aan of volledig uit, dus er is nauwelijks dissipatie],
    [7,2 V, het rendement is gelijk aan dat van een lineaire regeling],
    [16,8 V, PWM is niet efficiënter],
    [12 V, het gemiddelde is altijd de helft],
  ),
  juist: "A")[
  *Gegeven:* $V = 24 "V"$, $D = 30 % = 0.3$

  *Gevraagd:* de gemiddelde spanning $overline(V)$

  *Oplossing:*
  Gemiddelde uitgangsspanning van een PWM-signaal:
  $ overline(V) = D dot V $
  Invullen met eenheden:
  $ overline(V) = 0.3 dot 24 "V" = 7.2 "V" $
  Bij "aan" is de spanning over de schakelaar bijna nul en bij "uit" is de stroom nul, dus er is in beide standen bijna geen verlies. Een lineaire regelaar laat het spanningsverschil vallen en zet dat om in warmte:
  $ V_"reg" = V - overline(V) $
  $ V_"reg" = 24 "V" - 7.2 "V" = 16.8 "V" $
  - *B* is fout, want die beweert het tegenovergestelde van *A*.
  - *C* is fout, want $0.7 dot 24 = 16.8 "V"$ is de gemiddelde spanning bij $70 %$.
  - *D* is fout, want $12 "V"$ geldt alleen bij $50 %$.]

#examenblok("23-24 vraag 7 / 25-26 vraag 1 / voorbeeldexamen vraag 8", [MQTT wordt omschreven als "light weight" omdat ...],
  opties: (
    [de overhead in het datapakket veel kleiner is dan bij andere protocollen],
    [publish-subscribe zorgt voor een beperkt aantal datapakketten],
    [een asynchrone datastroom een beperkte impact op het netwerk heeft],
    [een broker slechts een beperkte impact op het netwerk heeft],
  ),
  juist: "A")[Een MQTT-pakket heeft een vaste header van 2 tot 5 bytes (1 byte control header en 1 tot 4 bytes packet length). "Light weight" slaat dus op het formaat van het pakket. B, C en D zijn eigenschappen van MQTT, maar ze gaan over het aantal pakketten of de netwerkbelasting en verklaren de term niet.]

#nieuwe-sectie()

== Open vragen en oefeningen

=== Rekstroken deel 2 <sec:examen-loadcell>

#examenblok("2016 vraag 19, juni 2016 vraag 12, 2017 vraag 11", [Hoe beperk je de temperatuurgevoeligheid van een Wheatstonebrug met rekstrookjes? In welke armen plaats je de strookjes?], figuur: "assets/L16-brug.png")[Plaats twee identieke strookjes in *dezelfde tak*, dus in aangrenzende armen, met vaste weerstanden in de andere tak. Door de temperatuur nemen beide toe met dezelfde $delta$ en blijft $(R + delta) \/ (2 R + 2 delta) = 1\/2$. In *overstaande* armen werkt het niet: dan blijft er een term $delta \/ (2 R + delta)$ staan.]

#examenblok("23-24 vraag 10, 25-26 vraag 24, voorbeeldexamen 2024 (invulvraag)", [Een rekstrookje zit op een aluminium staaf in een kwartbrug (1 actief element). Aan de staaf hangt $28 "kg"$. Staaflengte $40 "cm"$, doorsnede $2 times 2 "cm"$, $E = 70 "GPa"$, $nu = 0.3$, $"GF" = 2$, $V_"ex" = 5 "V"$, $R = 25 thin Omega$. Bepaal $V_o$ in $mu"V"$.], figuur: "assets/L16-brug.png")[
  *Gegeven:* $m = 28 "kg"$, $a = 2 "cm" = 0.02 "m"$ (doorsnede $a times a$), $E = 70 "GPa" = 70 dot 10^9 "Pa"$, $"GF" = 2$, $V_"ex" = 5 "V"$, kwartbrug (1 actief element; staaflengte $40 "cm"$, $nu = 0.3$ en $R = 25 thin Omega$ zijn afleiders)

  *Gevraagd:* de bruguitgangsspanning $V_o$ in $mu"V"$

  *Oplossing:*
  Zuivere trek, geen buiging. Gewicht met $g = 10 "m/s"^2$:
  $ F = m g $
  Invullen met eenheden:
  $ F = 28 "kg" dot 10 "m/s"^2 = 280 "N" $
  Oppervlakte van de vierkante doorsnede:
  $ A = a^2 $
  Invullen met eenheden:
  $ A = (0.02 "m")^2 = 4 dot 10^(-4) "m"^2 $
  Normaalspanning:
  $ sigma = F / A $
  Invullen met eenheden:
  $ sigma = (280 "N") / (4 dot 10^(-4) "m"^2) = 7 dot 10^5 "Pa" $
  Wet van Hooke voor de rek:
  $ epsilon = sigma / E $
  Invullen met eenheden:
  $ epsilon = (7 dot 10^5 "Pa") / (70 dot 10^9 "Pa") = 10^(-5) $
  Relatieve weerstandsverandering via de gage factor:
  $ (Delta R) / R = "GF" dot epsilon $
  Invullen:
  $ (Delta R) / R = 2 dot 10^(-5) $
  Uitgangsspanning van een kwartbrug:
  $ V_o = V_"ex" (Delta R) / (4 R) $
  Invullen met eenheden:
  $ V_o = 5 "V" dot (2 dot 10^(-5)) / 4 = 2.5 dot 10^(-5) "V" = bold(25 thin mu"V") $
  Neem $g = 10 "m/s"^2$, dan komen de getallen rond uit (met $9.81 "m/s"^2$ vind je $24.5 thin mu"V"$, binnen de foutenmarge van $10 %$).
]

#examenblok("2017 vraag 12", [Rekenvraag: een balk op buiging met 4 identieke rekstrookjes. Plak en schakel ze voor maximale nauwkeurigheid en bepaal de gevoeligheid.], figuur: "assets/L13-balk-4strookjes.png", toon-figuur: true)[
  *Gevraagd:* de plaatsing, schakeling en gevoeligheid $S = V_o \/ F$

  *Oplossing:*
  - *Plaatsing:* 2 strookjes bovenaan (trek, $+Delta R$) en 2 onderaan (druk, $-Delta R$), alle vier op dezelfde afstand $L$ van het aangrijpingspunt. Zo zijn alle vier actief. Staan ze alle vier bovenaan, dan meten ze hetzelfde teken en valt het verschil in de brug weg.
  - *Schakeling:* gelijke tekens in overstaande armen, dus een volle brug.
  Spanningsdelers van een volle brug:
  $ V_o / V_"ex" = (R + Delta R) / (2 R) - (R - Delta R) / (2 R) = (Delta R) / R $
  - *Waarom maximaal nauwkeurig:* het signaal is 4 keer groter dan bij een kwartbrug. Beide noemers zijn exact $2 R$, dus de brug is lineair zonder verwaarlozing. Een temperatuurstijging geeft alle vier dezelfde $delta$ en valt weg.
  Weerstandsmoment van een rechthoekige doorsnede met $M = F L$:
  $ Z = (b h^2) / 6 $
  Wet van Hooke:
  $ epsilon = sigma / E = M / (Z E) = (6 F L) / (E b h^2) $
  Relatieve weerstandsverandering via de gage factor:
  $ (Delta R) / R = "GF" dot epsilon $
  Gevoeligheid van de volle brug:
  $ S = V_o / F = V_"ex" dot ((Delta R) \/ R) / F = V_"ex" dot "GF" dot (6 L) / (E b h^2) $
  $L$ is de afstand tot de strookjes, niet de staaflengte, en $nu$ is niet nodig. Met getallen geeft dit $60 thin mu"V/N"$ (zie juni 2016 vraag 18).
]

#examenblok("2017 vraag 14", [Beam displacement transducer: rekstrookjes in compressie en trek. Bepaal de gevoeligheid.])[
  *Gevraagd:* de gevoeligheid $S = V_o \/ F$

  *Oplossing:*
  - *Opstelling:* 1 strookje bovenaan in trek ($R + Delta R$) en 1 onderaan in druk ($R - Delta R$), op dezelfde afstand $L$. Dat is een halve brug. De twee andere armen zijn vaste weerstanden $R$.
  Buigspanning aan het oppervlak ($M = F L$, $I = b h^3 \/ 12$, $y = h \/ 2$):
  $ sigma = (M y) / I = (6 F L) / (b h^2) $
  Wet van Hooke voor de rek:
  $ epsilon = sigma / E = (6 F L) / (E b h^2) $
  Relatieve weerstandsverandering via de gage factor:
  $ (Delta R) / R = "GF" dot epsilon $
  Spanningsdelers van de halve brug ($R_(S G 1) + R_(S G 2) = 2 R$ onafhankelijk van de kracht, dus lineair; de andere tak staat altijd op $V_"ex" \/ 2$):
  $ V_o / V_"ex" = (R + Delta R) / (2 R) - R / (2 R) = 1 / 2 dot (Delta R) / R $
  Gevoeligheid van de halve brug (de helft van de volle brug uit 2017 vraag 12, met temperatuurcompensatie doordat beide strookjes in dezelfde tak zitten):
  $ S = V_o / F = V_"ex" dot "GF" dot (3 L) / (E b h^2) $
  Rekenvoorbeeld met $b = 1 "cm"$, $h = 1 "mm"$, $L = 5 "cm"$, $E = 200 "GPa"$, $"GF" = 2$ en $V_"ex" = 10 "V"$:
  $ E b h^2 = 200 dot 10^9 "Pa" dot 0.01 "m" dot (10^(-3) "m")^2 = 2000 "N m" $
  Invullen in de gevoeligheidsformule:
  $ S = 10 "V" dot 2 dot (3 dot 0.05 "m") / (2000 "N m") = 1.5 dot 10^(-3) "V/N" = bold(1.5 "mV/N") $
  Maximale kracht bij de typische bovengrens $epsilon_"max" = 1000 thin mu epsilon$ van een folierekstrook:
  $ F_"max" = (epsilon_"max" E b h^2) / (6 L) $
  Invullen met eenheden:
  $ F_"max" = (10^(-3) dot 2000 "N m") / (6 dot 0.05 "m") = 6.7 "N" $
  Een dunnere balk is gevoeliger en zwakker, want $h$ staat kwadratisch in beide formules.
]

#examenblok("25-26 vraag 25 (invulvraag)", [Load cell op buiging met 2 rekstrookjes in een brug voor maximale gevoeligheid. De kracht staat op $40 "cm"$ van de inklemming en op $30 "cm"$ van het midden van de strookjes. $b = h = 1 "cm"$, $E = 200 "GPa"$, $Z = b h^2 \/ 6$, $nu = 0.2$, $"GF" = 3$, $V_"ex" = 10 "V"$. Bereken de gevoeligheid in $mu"V/N"$.], figuur: "assets/L5-examen-balk.png", toon-figuur: true)[
  *Gegeven:* $L = 30 "cm" = 0.30 "m"$ (afstand tot het midden van de strookjes), $b = h = 1 "cm" = 0.01 "m"$, $E = 200 "GPa" = 200 dot 10^9 "Pa"$, $Z = b h^2 \/ 6$, $"GF" = 3$, $V_"ex" = 10 "V"$ ($40 "cm"$ en $nu = 0.2$ zijn afleiders)

  *Gevraagd:* de gevoeligheid $S = V_o \/ F$ in $mu"V/N"$

  *Oplossing:*
  Eén strook boven ($+Delta R$) en één onder ($-Delta R$), samen in één tak: een halve brug. Weerstandsmoment van een rechthoekige doorsnede:
  $ Z = (b h^2) / 6 $
  Invullen met eenheden:
  $ Z = (0.01 "m" dot (0.01 "m")^2) / 6 = 1.667 dot 10^(-7) "m"^3 $
  Product $Z E$:
  $ Z E = 1.667 dot 10^(-7) "m"^3 dot 200 dot 10^9 "Pa" = 3.33 dot 10^4 "N m" $
  Wet van Hooke met buigmoment $M = F L$:
  $ epsilon = (F L) / (Z E) $
  Invullen met eenheden:
  $ epsilon = (F dot 0.30 "m") / (3.33 dot 10^4 "N m") = 9 dot 10^(-6) "N"^(-1) dot F $
  Relatieve weerstandsverandering via de gage factor:
  $ (Delta R) / R = "GF" dot epsilon $
  Invullen:
  $ (Delta R) / R = 3 dot 9 dot 10^(-6) "N"^(-1) dot F = 2.7 dot 10^(-5) "N"^(-1) dot F $
  Gevoeligheid van een halve brug:
  $ S = V_o / F = V_"ex" / 2 dot ((Delta R) \/ R) / F $
  Invullen met eenheden:
  $ S = (10 "V") / 2 dot 2.7 dot 10^(-5) "N"^(-1) = 1.35 dot 10^(-4) "V/N" = bold(135 thin mu"V/N") $
  Gebruik de $30 "cm"$ (moment ter hoogte van de strookjes), niet de $40 "cm"$. Met vier strookjes was het $270 thin mu"V/N"$.
]

#examenblok("2024-2025 open vraag, 25-26 vraag 26 (invulvraag)", [Ronde as op buiging, vier rekstrookjes in een Wheatstonebrug. $F = 100 "N"$, $L_1 = L_2 = 30 "cm"$, $L_3 = 20 "cm"$, $L_4 = 1 "cm"$ (diameter), $E = 200 "GPa"$, $Z = pi d^3 \/ 32$ met $pi = 3$, $nu = 0.2$, $"GF" = 2$, $R = 100 thin Omega$ (of $1000 thin Omega$ in 25--26), $V_"ex" = 5 "V"$. Bereken $V_o$ in mV, met teken.], figuur: "assets/L5-examen-ronde-as.png", toon-figuur: true)[
  *Gegeven:* $F = 100 "N"$, $L_2 = 30 "cm" = 0.30 "m"$, $d = L_4 = 1 "cm" = 0.01 "m"$, $E = 200 "GPa" = 200 dot 10^9 "Pa"$, $Z = pi d^3 \/ 32$ met $pi = 3$, $"GF" = 2$, $V_"ex" = 5 "V"$ ($L_1$, $L_3$, $nu$ en $R$ zijn afleiders)

  *Gevraagd:* de bruguitgangsspanning $V_o$ in mV, met teken

  *Oplossing:*
  Weerstandsmoment van een ronde as:
  $ Z = (pi d^3) / 32 $
  Invullen met $pi = 3$ en eenheden:
  $ Z = (3 dot (0.01 "m")^3) / 32 = 9.375 dot 10^(-8) "m"^3 $
  Buigmoment ter hoogte van de strookjes:
  $ M = F L_2 $
  Invullen met eenheden:
  $ M = 100 "N" dot 0.30 "m" = 30 "N m" $
  Buigspanning aan het oppervlak:
  $ sigma = M / Z $
  Invullen met eenheden:
  $ sigma = (30 "N m") / (9.375 dot 10^(-8) "m"^3) = 320 "MPa" $
  Wet van Hooke voor de rek:
  $ epsilon = sigma / E $
  Invullen met eenheden:
  $ epsilon = (320 dot 10^6 "Pa") / (200 dot 10^9 "Pa") = 1.6 dot 10^(-3) $
  Relatieve weerstandsverandering via de gage factor:
  $ (Delta R) / R = "GF" dot epsilon $
  Invullen:
  $ (Delta R) / R = 2 dot 1.6 dot 10^(-3) = 3.2 dot 10^(-3) $
  Op deze tekening liggen $R_1$ en $R_2$ op de *neutrale lijn* (inactief), zodat alleen $R_4$ (boven, trek, $+Delta R$) en $R_3$ (onder, druk, $-Delta R$) in de rechtertak actief zijn: een *halve brug*. De linkertak staat op $V_"ex" \/ 2$, en de $+$-knoop van $V_o$ zit boven $R_3$:
  $ V_o = V_"ex" (R - Delta R) / (2 R) - V_"ex" / 2 = - V_"ex" (Delta R) / (2 R) $
  Invullen met eenheden:
  $ V_o = -5 "V" dot (3.2 dot 10^(-3)) / 2 = bold(-8 "mV") $
  Vier strookjes betekent dus niet automatisch een volle brug (dat zou $16 "mV"$ geven). Controleer op het examen steeds *de tekening zelf* voor welke strookjes actief zijn en waar de $+$- en $-$-knoop staan, want de nummering en het teken ($+8 "mV"$ of $-8 "mV"$) kunnen per versie verschillen.
]

#nieuwe-sectie()

=== Inductieve sensoren <sec:ex-open-inductief>

#examenblok("2017 vraag 16", [LVDT: afbeelding met de 3 spoelen en een punt om de fase aan te duiden. Wat zegt de fase?], figuur: "assets/L6-lvdt-fase-signalen.png", toon-figuur: true)[De secundaire spoel waarnaar de core beweegt krijgt de sterkste koppeling, en de fase van $V_"out"$ volgt die spoel. Beweegt de core naar de andere kant, dan groeit de amplitude even sterk maar draait de fase $180 degree$ (onderste signaal in @fig:L6-lvdt-fase-signalen). Alleen dat faseteken zegt aan welke kant van het midden de core staat.]

#examenblok("2016 (januari) vraag 1", [Wat is synchrone detectie?], figuur: "assets/L6-lvdt-fase.png")[*Phase sensitive demodulation.* Je vermenigvuldigt het uitgangssignaal van de sensor met het excitatiesignaal en filtert het product laagdoorlaat:
  $ sin(omega t) dot A sin(omega t + phi) = A / 2 [cos phi - cos(2 omega t + phi)] $
  Het laagdoorlaatfilter filtert de term op $2 omega$ weg. Er blijft $A \/ 2 dot cos phi$: de amplitude maal de cosinus van het faseverschil. Staat de sensor in fase ($phi = 0 degree$), dan is dat $+A\/2$. Draait de core naar de andere kant ($phi = 180 degree$), dan is het $-A\/2$. Een signaal dat $90 degree$ uit fase ligt, zoals de kwadratuurspanning door parasitaire capaciteiten, geeft $cos 90 degree = 0$ en valt weg. Zo krijg je in één bewerking het teken en de onderdrukking van de kwadratuurfout.]

#examenblok("2015 open vraag V1 (8 punten)", [Schakeling gegeven. Welke schakeling hoort bij het rode vraagteken? Geef de gevoeligheid. Wat zijn de voor- en nadelen?])[
  - *Schakeling:* bij een AC-gevoede sensor (LVDT, inductosyn, capacitieve sensor) staat daar een *synchrone (phase sensitive) detector*. Bij een piëzo-elektrische sensor staat daar een *ladingsversterker* (@sec:piezo-circuit).
  - *Gevoeligheid synchrone detector:* de uitgang is $A \/ 2 dot cos phi$ (met $A$ de amplitude van het sensorsignaal en $phi$ het faseverschil met de excitatie), dus evenredig met $A$ (bij een LVDT evenredig met de verplaatsing) en met het teken van de fase.
  - *Gevoeligheid ladingsversterker:* $v_"out" = - q \/ C_f$ (met $C_f$ de feedbackcapaciteit). Met $q = K x$ is de gevoeligheid $K \/ C_f$, onafhankelijk van de kabelcapaciteit.
  - *Voordelen detector:* hij geeft teken en dus richting, en onderdrukt de kwadratuurfout. Een gewone gelijkrichter verliest dat teken.
  - *Nadelen detector:* AC-excitatie en een referentiesignaal in fase zijn nodig, en dus extra circuits.
  - *Ladingsversterker, voor- en nadeel* (@sec:piezo-circuit): kabel- en sensorcapaciteit beïnvloeden de uitgang niet, maar door de feedbackweerstand $R_f$ is er een ondergrens $f_0 = 1 \/ (2 pi R_f C_f)$ en is statisch meten onmogelijk.
]

#examenblok("2019 vraag 7", [LVDT: is de gemiddelde spanning of de amplitude het hoogst? Hoe verloopt de amplitude?], figuur: "assets/L6-lvdt-fase.png", toon-figuur: true)[De *amplitude* van de wisselspanning is nul met de core in het midden en groeit symmetrisch naar beide kanten (V-vorm), terwijl de gemiddelde spanning nul blijft. De richting zit in de *fase*, die bij het nulpunt $180 degree$ omdraait, zoals te zien is op @fig:L6-lvdt-fase (het wisselspanningssignaal *vóór* phase sensitive detection). Pas daarna zet een phase sensitive detector dat wisselspanningssignaal om in een gelijkspanning die door nul gaat en van teken wisselt.]

#nieuwe-sectie()

=== Hall- en ultrasone sensoren <sec:ex-open-hall>

#examenblok("2015 open vraag (7 punten)", [Differentiële Hall-sensor: tekening, werking, uitgangssignalen, waarom beter dan een gewone Hall-sensor, incrementeel of absoluut, toepassing, draairichting bepalen.], figuur: "assets/L8-differentieel.png", toon-figuur: true)[
  - *Tekening en werking:* twee Hall-elementen naast elkaar met één permanente magneet erachter, boven een stalen tandwiel (@fig:L8-differentieel). Het ene element ziet een tand, het andere een tussenruimte; de sensor geeft het verschil.
  - *Uitgang:* een puls per tand (@fig:L8-differentieel-signalen).
  - *Beter:* gelijke storingen op beide elementen (temperatuur, stoorveld, luchtspleet) vallen weg in het verschil.
  - *Incrementeel:* hij telt tanden en kent geen absolute positie.
  - *Toepassing:* toerental en positie, bv. nokkenas of ABS-ring.
  - *Richting:* twee differentiële sensoren in kwadratuur en een D-flipflop (@fig:L8-richting).
]

#nieuwe-sectie()

=== Snelheidssensoren <sec:ex-open-snelheid>

#examenblok("2016 (januari) vraag 14", [Wat meet je met een gyroscope?], figuur: "assets/L9-gyro-assen.png")[De hoeksnelheid. Voor de hoek moet je integreren, en dan loopt de drift op. Voor een versnelling heb je een accelerometer nodig.]

#nieuwe-sectie()

=== Optische encoders <sec:ex-open-optisch>

#examenblok("2016 (januari) vraag 12", [Is de uitvoer van een absolute optische sensor gecodeerd met Gray code?])[Ja. In een Gray-code verandert er per stap precies één bit. Bij gewoon binair springen op sommige overgangen meerdere sporen tegelijk (bijvoorbeeld $0111 arrow 1000$). Omdat geen enkele sensor exact gelijk schakelt, lees je dan een willekeurige tussenwaarde.]

#nieuwe-sectie()

=== Druksensoren <sec:ex-open-druk>

#examenblok("2019 vraag 2", [Piëzoresistieve drukmeters ...], figuur: "assets/L12-piezores-brug.png")[Ze meten wél statisch. De weerstand verandert met de rek en een Wheatstonebrug leest die ook bij DC uit. De bewering dat ze enkel dynamisch zijn is fout. De bewering dat je een condensator en opamp parallel moet plaatsen beschrijft een ladingsversterker en hoort bij piëzo-*elektrische* sensoren: die leveren lading en lekken weg (@sec:piezo-circuit), een piëzoresistieve sensor levert weerstand en blijft staan.]

#examenblok("2019 vraag 6", [Optical pressure sensor], figuur: "assets/L12-optisch.png")[De druk vervormt een membraan en dat verandert de weglengte van een lichtbundel of van een Fabry-Pérot-holte. Voordelen: immuun voor EMI, bruikbaar in explosiegevaarlijke omgeving, en de uitleeselektronica mag kilometers verderop staan.]

#nieuwe-sectie()

=== Kracht- en torsiesensoren <sec:ex-open-kracht>

#examenblok("voorbeeld examenvraag, studentensamenvatting 2024-2025", [Load cell met vier rekstrookjes, doorsnede $1 times 1 "cm"$, $E = 200 "GPa"$, $nu = 0.3$, rekconstante $700 "N/cm"^2$, $R = 120 thin Omega$, $"GF" = 2$, $F = 10000 "N"$. Wat is de gevoeligheid van de load cell?])[
  *Gegeven:* $A = 1 "cm" times 1 "cm" = 10^(-4) "m"^2$, $E = 200 "GPa" = 200 dot 10^9 "Pa"$, $nu = 0.3$, $"GF" = 2$, $F = 10000 "N"$ (rekconstante $700 "N/cm"^2$ en $R = 120 thin Omega$ worden niet gebruikt)

  *Gevraagd:* de gevoeligheid per volt excitatie $S \/ V_"ex"$

  *Oplossing:*
  Axiale rek via de wet van Hooke:
  $ epsilon = F / (A E) $
  Invullen met eenheden:
  $ epsilon = (10000 "N") / (10^(-4) "m"^2 dot 200 dot 10^9 "Pa") = 5 dot 10^(-4) $
  Twee strookjes liggen in de richting van de kracht en twee dwars erop; de dwarse meten via Poisson $-nu$ keer de axiale rek, dus geeft de brug:
  $ V_o / V_"ex" approx "GF" dot epsilon dot (1 + nu) / 2 $
  Invullen:
  $ V_o / V_"ex" = 2 dot 5 dot 10^(-4) dot (1 + 0.3) / 2 = 6.5 dot 10^(-4) $
  De excitatiespanning is niet gegeven, dus de gevoeligheid geldt per volt excitatie:
  $ S / V_"ex" = (V_o \/ V_"ex") / F $
  Invullen met eenheden:
  $ S / V_"ex" = (6.5 dot 10^(-4)) / (10000 "N") = bold(0.065 thin mu"V/N per volt") $
  De bron geeft $10.83 thin mu"V/N"$, maar vult daar $Delta R = 0.001 thin Omega$ in, telt de GF dubbel en gebruikt geen $V_"ex"$. Reken dus niet op dat getal.
]

#examenblok("oefenvraag E21", [Een rechthoekige balk op buiging heeft vier rekstrookjes: 1 en 3 bovenaan, 2 en 4 onderaan. Gegeven: $L = 20 "cm"$, $E = 200 "GPa"$, $nu = 0.3$, $h = b = 1 "cm"$, $Z = b h^2 \/ 6$, $"GF" = 2$, $V_("ex") = 5 "V"$. Bereken de gevoeligheid $V_o \/ F$.], figuur: "assets/L13-balk-4strookjes.png")[
  *Gegeven:* $L = 20 "cm" = 0.20 "m"$, $E = 200 "GPa" = 200 dot 10^9 "Pa"$, $h = b = 1 "cm" = 0.01 "m"$, $Z = b h^2 \/ 6$, $"GF" = 2$, $V_("ex") = 5 "V"$ ($nu = 0.3$ is een afleider)

  *Gevraagd:* de gevoeligheid $S = V_o \/ F$

  *Oplossing:*
  Vier actieve strookjes, twee in trek en twee in druk, met gelijke tekens in overstaande armen vormen een volle brug: $V_o \/ V_("ex") = Delta R \/ R$. Weerstandsmoment van een rechthoekige doorsnede:
  $ Z = (b h^2) / 6 $
  Invullen met eenheden:
  $ Z = (0.01 "m" dot (0.01 "m")^2) / 6 = 1.667 dot 10^(-7) "m"^3 $
  Product $Z E$:
  $ Z E = 1.667 dot 10^(-7) "m"^3 dot 200 dot 10^9 "Pa" = 3.33 dot 10^4 "N m" $
  Wet van Hooke met buigmoment $M = F L$:
  $ epsilon = sigma / E = (F L) / (Z E) $
  Invullen met eenheden:
  $ epsilon = (F dot 0.20 "m") / (3.33 dot 10^4 "N m") = 6 dot 10^(-6) "N"^(-1) dot F $
  Relatieve weerstandsverandering via de gage factor:
  $ (Delta R) / R = "GF" dot epsilon $
  Invullen:
  $ (Delta R) / R = 2 dot 6 dot 10^(-6) "N"^(-1) dot F = 1.2 dot 10^(-5) "N"^(-1) dot F $
  Gevoeligheid van de volle brug:
  $ S = V_o / F = V_"ex" dot ((Delta R) \/ R) / F $
  Invullen met eenheden:
  $ S = 5 "V" dot 1.2 dot 10^(-5) "N"^(-1) = bold(60 thin mu"V/N") $
  De constante van Poisson $nu$ is niet nodig bij buiging: ze is een afleider.
]

#examenblok("2016 (januari) vraag 13", [Welk uitgangscircuit gebruik je om met een piëzo-elektrische sensor een statische meting te doen?], figuur: "assets/L13-ladingsversterker.png")[Een *ladingsversterker*: een opamp met capacitieve feedback. Die verlaagt $f_0$ sterk, maar echt DC blijft onmogelijk. Zonder $R_f$ laadt de kleine DC-lekstroom van de opamp de condensator $C_f$ op totdat de uitgang vastloopt in verzadiging; door $R_f$ blijft er een hoogdoorlaat over.]

#nieuwe-sectie()

=== Debietsensoren <sec:ex-open-debiet>

#examenblok("2015 open vraag V3 (5 punten)", [Ultrasone flowsensor zonder Doppler: tekening, werking, formule afleiden en welke factoren buiten de vloeistofsnelheid nog meespelen.], figuur: "assets/L14-transit-time.png", toon-figuur: true)[
  - *Tekening en werking:* twee transducers A en B schuin tegenover elkaar op de leiding (@fig:L14-transit-time). Een puls van A naar B gaat stroomafwaarts, een puls van B naar A stroomopwaarts. Het verschil in looptijd meet de snelheid.
  - *Afleiding:* $T_(arrow.b) = D \/ (c + v cos theta)$ en $T_(arrow.t) = D \/ (c - v cos theta)$, dus $Delta T = T_(arrow.t) - T_(arrow.b) = 2 D v cos theta \/ (c^2 - v^2 cos^2 theta) approx 2 D v cos theta \/ c^2$ en $v = c^2 Delta T \/ (2 D cos theta)$.
  - *Andere factoren:* de geluidssnelheid $c$ (temperatuur, druk, samenstelling, staat in het kwadraat, dus de grootste fout), het stromingsprofiel en bellen of vaste deeltjes.
]

#nieuwe-sectie()

=== Temperatuursensoren <sec:ex-open-temperatuur>

#examenblok("2017 vraag 1", [PTAT-sensor: welke sensor is dit?])[
  PTAT staat voor proportional to absolute temperature. De uitgangsspanning is evenredig met de absolute temperatuur, typisch $10 "mV/K"$. Ze ontstaat uit het spanningsverschil van twee junctiespanningen bij verschillende stroomdichtheid (één transistor vergeleken met $N$ parallelle identieke transistoren die samen dezelfde collectorstroom delen): $Delta V_(B E) = (k T \/ q) ln N$, met $k$ de constante van Boltzmann, $q$ de elementaire lading en $T$ de absolute temperatuur in kelvin.
]

#nieuwe-sectie()
