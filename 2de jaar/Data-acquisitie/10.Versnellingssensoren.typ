#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/10.accel.pdf (slide 2-19) | Samenvatting DAQ p.40-44 | examenvragen 2016, 2017, 25-26, oefenvraag E19

= Versnellingssensoren <ch:versnelling>

Een versnellingssensor meet de versnelling $a$ van een voorwerp, in [m/s$""^2$]. Een relatieve meting berekent die versnelling uit een positie- of snelheidssignaal. Een absolute meting gebruikt een seismische massa in de sensor zelf.

== Relatieve versnelling <sec:rel-versnelling>

Een relatieve versnelling $a$ volgt uit differentiatie van een snelheids- of positiesignaal. Versnelling is immers de snelheid $v$ waarmee de snelheid verandert.

#frm(
  "Relatieve versnelling",
  $a = (d v) / (d t) = (d^2 x) / (d t^2)$,
  [Versnelling is de afgeleide van de snelheid, of de tweede afgeleide van de positie.],
)

met:
- $a$ --- versnelling [m/s#super[2]]
- $v$ --- snelheid [m/s]
- $x$ --- positie [m]
- $t$ --- tijd [s]

Het ruisprobleem uit @ch:snelheid wordt hier erger. Elke differentiatie vergroot een ruiscomponent met pulsatie $omega_"ruis"$ met een factor $omega_"ruis"$, dus dubbel differentiëren vergroot ze met $omega_"ruis"^2$. Daardoor lukt dubbel differentiëren zelden nauwkeurig, behalve bij zeer gladde signalen. Eén keer differentiëren van een snelheidssignaal kan soms wel.

#figure(
  image("assets/L10-ruis.png", width: 12cm),
  caption: [1 % ruis op de positie geeft een bruikbare snelheid en een sterk verstoorde versnelling (slide 5)],
  label: <fig:L10-ruis>,
)

*Traagheidsnavigatie* combineert gyroscopen en versnellingsmeters om de oriëntatie, snelheid en positie van een voertuig te volgen. De sensoren hangen op een gimbal (gimbaled) of zitten vast op het voertuig (strapdown).

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L10-gimbal.png", width: 100%),
    caption: [Gimbaled: sensoren op een mechanisch frame (slide 3)],
    label: <fig:L10-gimbal>,
  ),
  figure(
    image("assets/L10-strapdown.png", width: 100%),
    caption: [Strapdown: gyro en accelerometer geïntegreerd tot attitude, snelheid en positie (slide 4)],
    label: <fig:L10-strapdown>,
  ),
)

Een gimbal is een mechanisch frame dat de sensoren in dezelfde oriëntatie houdt ten opzichte van een vaste referentie, zoals de horizon. Daardoor is de uitlezing stabiel en direct, zonder complexe berekeningen. Het systeem is wel zwaar, duur en slijtagegevoelig.

Bij een strapdown-systeem draaien de sensoren met het voertuig mee. Een processor moet daarom de oriëntatie en versnelling digitaal berekenen en de zwaartekracht aftrekken. Het systeem is lichter, goedkoper en heeft geen bewegende delen. Het vraagt wel een krachtige processor, en de drift loopt na verloop van tijd op.

== Piëzo-elektrische sensoren <sec:piezo>

Een piëzo-elektrische sensor zet een kracht $F$ om in elektrische lading $q$. Hetzelfde effect en vervangschema gelden voor de piëzo-elektrische accelerometer (@sec:piezo-accelerometer), krachtopnemer (@sec:force-piezo) en druksensor (@sec:druk-piezo).

=== Piëzo-elektrisch effect <sec:piezo-effect>

Een piëzo-elektrisch kristal geeft een lading $q$ af als je het mechanisch vervormt. Bij kwarts ($"SiO"_2$) verschuiven de atomen onder een kracht $F$ langs de $x$-as, waardoor er langs de $y$-as een lading verschijnt.

#figure(
  image("assets/L13-kwarts-atomen.png", width: 8cm),
  caption: [Kwartskristal: (a) in rust, (b) onder een kracht $F_x$ in één richting, (c) in de andere richting, de lading verschijnt langs de $y$-as],
  label: <fig:L13-kwarts-atomen>,
)

Het effect werkt in twee richtingen. Een vervorming geeft lading (direct effect) en een lading geeft vervorming (omgekeerd effect). Afhankelijk van de oriëntatie van het kristal meet de sensor dikteverandering, transversale compressie of afschuiving.

De lading $q$ groeit mee met de kracht $F$. Het kristal met zijn twee elektroden vormt ook een condensator, dus die lading geeft een spanning.

#frm(
  "Lading van een piëzo-elektrisch kristal",
  $q = d F quad quad e = q / C = (d F t) / (epsilon_p A)$,
  [De lading is evenredig met de kracht. De spanning tussen de elektroden volgt uit de capaciteit $C = epsilon_p A \/ t$ van het kristal.],
)

met:
- $q$ --- lading [C]
- $d$ --- piëzo-elektrische constante [C/N], $2.3 "pC/N"$ voor kwarts, $140 "pC/N"$ voor bariumtitanaat
- $F$ --- kracht [N]
- $t$ --- dikte van het kristal [m]
- $epsilon_p$ --- permittiviteit van het kristal [F/m]
- $A$ --- oppervlak van de elektroden [m$""^2$]

Bij een verplaatsingssensor wordt het verband tussen lading $q$ en verplaatsing $x$ geschreven als $q = K x$, met $K$ in C/m.

#figure(
  image("assets/L13-piezo-laag.png", width: 9cm),
  caption: [Piëzo-elektrische laag tussen twee elektroden],
  label: <fig:L13-piezo-laag>,
)

De sensor is dus een *ladingsgenerator*. Hij is geen spanningsgenerator, omdat de spanning ook van de aangesloten capaciteiten afhangt.

=== Equivalent circuit <sec:piezo-circuit>

Het vervangschema van een piëzo-elektrische sensor is een ladingsbron met parallel de capaciteiten van kristal, kabel en versterker, en de ingangsweerstand $R$ van de versterker. De lading $q = K x$ is de bron.

#figure(
  image("assets/L13-piezo-circuit.png", width: 12cm),
  caption: [Vervangschema: stroombron $i = dot(q)$, $C_p$, $C_c$ en $R$],
  label: <fig:L13-piezo-circuit>,
)

Alle capaciteiten staan parallel en tellen dus op. Dezelfde lading $q$ verdeelt zich over die totale capaciteit $C_T$, waardoor de uitgangsspanning $v_o$ daalt als $C_T$ stijgt. Een langere kabel geeft een grotere kabelcapaciteit $C_c$ en dus een lagere gevoeligheid.

#frm(
  "Gevoeligheid van een piëzo-elektrische sensor",
  $C_T = C_p + C_c \  v_o = q / C_T \  K_s = K / C_T$,
  [Hoe groter de totale capaciteit, hoe kleiner de uitgangsspanning bij dezelfde lading.],
)

met:
- $C_p$ --- capaciteit van het kristal [F]
- $C_c$ --- capaciteit van de kabel (en de versterkeringang) [F]
- $C_T$ --- totale capaciteit [F]
- $K$ --- ladingsgevoeligheid van het kristal [C/m]
- $K_s$ --- spanningsgevoeligheid [V/m]

Om het gedrag in de tijd te kennen, vervang je de ladingsbron door een stroombron $i_s$.

$ i_s = (d q) / (d t) = K (d x) / (d t) $

De versterker neemt zelf geen stroom op. De bronstroom splitst dus in een stroom $i_C$ door de capaciteit en een stroom $i_R$ door de weerstand.

$ i_s = i_C + i_R quad arrow.double quad K (d x) / (d t) = C_T (d v_o) / (d t) + v_o / R $

In het frequentiedomein wordt elke afgeleide een factor $j omega$.

$ K j omega x = (j omega C_T + 1 / R) v_o $

Vermenigvuldig beide leden met de weerstand $R$.

$ K j omega R x = (1 + j omega R C_T) v_o $

Los op naar de verhouding $v_o \/ x$ en gebruik $K = K_s C_T$.

$ (v_o (j omega)) / (x (j omega)) = K_s (j omega R C_T) / (1 + j omega R C_T) $

Dat is een hoogdoorlaatfilter. De afsnijfrequentie ligt waar $omega R C_T = 1$.

#frm(
  "Ondergrens van een piëzo-elektrische sensor",
  $f_0 = 1 / (2 pi R C_T)$,
  [Onder $f_0$ lekt de lading via $R$ weg sneller dan het kristal ze opbouwt.],
)

met:
- $f_0$ --- ondergrens (afsnijfrequentie) [Hz]
- $R$ --- ingangsweerstand van de versterker [$Omega$]

Bij frequentie nul is $v_o = 0$, dus de sensor meet geen statische kracht of verplaatsing. De ondergrens $f_0$ wordt alleen nul als $R arrow infinity$ of $C_T arrow infinity$. Een shuntcondensator of een hogere ingangsweerstand verlaagt $f_0$ dus wel, maar maakt een statische meting niet mogelijk. Een instrumentatieversterker helpt evenmin, omdat die $R$ en $C_T$ niet verandert.

#figure(
  image("assets/L13-piezo-hoogdoorlaat.png", width: 11cm),
  caption: [Spanningsgevoeligheid $|K_s|$ in functie van de frequentie voor twee combinaties van $R$ en $C_T$],
  label: <fig:L13-piezo-hoogdoorlaat>,
)

#oefening(title: "Kabel en shunt bij een piëzo-elektrische sensor")[
  *Gegeven:* een piëzokristal met capaciteit $C_p = 400 "pF"$ en ladingsgevoeligheid $K = 1 "pC/"mu"m"$, een kabel met capaciteit $C_c = 100 "pF"$ en een versterker met ingangsweerstand $R = 1 "M"Omega$.

  *Gevraagd:* de ondergrens $f_0$ en de spanningsgevoeligheid $K_s$, eerst zonder en daarna met een shuntcondensator $C_"sh" = 500 "pF"$ en $R = 500 "M"Omega$.

  *Oplossing:*

  De kabel staat parallel met het kristal, dus de capaciteiten tellen op.
  $ C_T = C_p + C_c $
  $ C_T = 400 "pF" + 100 "pF" = 500 "pF" $
  $ f_0 = 1 / (2 pi R C_T) $
  $ f_0 = 1 / (2 pi dot 10^6 dot 500 dot 10^(-12)) = 318 "Hz" $
  $ K_s = K / C_T $
  $ K_s = (1 "pC/"mu"m") / (500 "pF") = 2 "mV/"mu"m" $

  Zonder kabel was de gevoeligheid hoger.
  $ K_s = K / C_p $
  $ K_s = (1 "pC/"mu"m") / (400 "pF") = 2.5 "mV/"mu"m" $
  De kabel kost dus $20 %$ gevoeligheid.

  De shunt staat ook parallel, en de weerstand wordt $R = 500 "M"Omega$.
  $ C_T = C_p + C_c + C_"sh" $
  $ C_T = 400 "pF" + 100 "pF" + 500 "pF" = 1000 "pF" $
  $ f_0 = 1 / (2 pi R C_T) $
  $ f_0 = 1 / (2 pi dot 500 dot 10^6 dot 1000 dot 10^(-12)) = 0.32 "Hz" $
  $ K_s = K / C_T $
  $ K_s = (1 "pC/"mu"m") / (1000 "pF") = 1 "mV/"mu"m" $
  De gevoeligheid ligt nu $60 %$ lager dan zonder kabel.

  *Kerninzicht:* een shuntcondensator verlaagt de ondergrens $f_0$, maar ook de spanningsgevoeligheid $K_s$.
]

Een *ladingsversterker* maakt de uitgang onafhankelijk van de kabel. Het is een opamp met een terugkoppelcondensator $C_f$ die zijn ingang op $0 "V"$ houdt (virtuele massa). Daardoor staat er geen spanning over $C_p$ en $C_c$, zodat ze geen lading opnemen. Alle lading $q$ gaat dus naar $C_f$.

#figure(
  image("assets/L13-ladingsversterker.png", width: 9cm),
  caption: [Ladingsversterker: virtuele massa maakt $C_c$ onschadelijk],
  label: <fig:L13-ladingsversterker>,
)

#frm(
  "Ladingsversterker",
  $v_("out") = - q / C_f quad quad f_0 = 1 / (2 pi R_f C_f)$,
  [De uitgang hangt niet meer af van $C_p$ of $C_c$. De ondergrens volgt uit $R_f$ over $C_f$, niet uit de kabel.],
)

met:
- $C_f$ --- terugkoppelcondensator [F]
- $R_f$ --- weerstand parallel aan $C_f$ [$Omega$]

De weerstand $R_f$ blijft nodig om de ingang te definiëren. Daarom blijft ook hier een hoogdoorlaat over. De ladingsversterker kan de ondergrens sterk verlagen, maar een echt statische meting blijft onmogelijk. Een IEPE-accelerometer (@sec:piezo-accelerometer) heeft een versterker al ingebouwd.

#examenvraag("25-26 vraag 7", [Een piëzo-elektrische verplaatsingssensor ...],
  opties: (
    [is een actieve sensor],
    [kan statische metingen uitvoeren met een instrumentatieversterker],
    [wordt best gevolgd door een shunt-*weerstand* om $f_0$ te verkleinen],
    [wordt best gevolgd door een shunt-*capaciteit* om $f_0$ te verkleinen],
  ),
  juist: "D",
)[De ondergrens volgt uit
  $ f_0 = 1 / (2 pi R C_T) $
  Een extra capaciteit vergroot $C_T$ en verkleint dus $f_0$. De prijs is een lagere gevoeligheid $K_s$.
  - *A* is fout, omdat een piëzo zelf zijn signaal opwekt en dus *passief* is (@sec:passief-vs-actief).
  - *B* is fout, omdat een instrumentatieversterker $R$ en $C_T$ niet verandert.
  - *C* is fout, omdat een weerstand parallel de totale weerstand $R$ verkleint en $f_0$ dus verhoogt.]

== Seismische versnellingsmeter <sec:seismisch>

Een seismische (absolute) versnellingsmeter meet de absolute versnelling $a$ met een massa $M$ die via een veer en een demper aan de behuizing hangt. Versnelt de behuizing, dan blijft de massa door haar traagheid achter. De uitwijking $x_0$ tussen massa en behuizing is dus een maat voor de versnelling.

Een accelerometer is de belangrijkste opnemer voor trillingen, schokken en algemene absolute bewegingen. Verplaatsing $x$ en snelheid $v$ volgen uit zijn signaal door te integreren, en dat is nauwkeuriger dan differentiëren. Schokken meet je er ook gemakkelijker mee dan met een verplaatsings- of snelheidssensor. De massa kan wel geen onderscheid maken tussen een versnelling door een kracht en de zwaartekracht.

Een *deflection type* is een massa-veer-demper met een verplaatsingsopnemer en dient voor algemene trillings- en schokmetingen. Een *null-balance (servo) type* gebruikt terugkoppeling en haalt daardoor een zeer hoge nauwkeurigheid.

=== Deflection type: bewegingsvergelijking <sec:seismisch-model>

#figure(
  image("assets/L10-seismisch.png", width: 8cm),
  caption: [Deflection-type accelerometer: massa $M$, veer $K_s$, demper $B$ en relatieve verplaatsingsopnemer in een behuizing met verplaatsing $x_i$ (slide 8)],
  label: <fig:L10-seismisch>,
)

De behuizing verplaatst over $x_i$ en de massa over $x_M$. De opnemer meet de relatieve verplaatsing $x_0 = x_i - x_M$. Alleen de veerkracht en de dempingskracht werken op de massa, en beide hangen af van die relatieve beweging. De tweede wet van Newton geeft dus

$ M dot.double(x)_M = K_s x_0 + B dot(x)_0 $

De positie van de massa is $x_M = x_i - x_0$. Vul haar versnelling $dot.double(x)_M = dot.double(x)_i - dot.double(x)_0$ in.

$ M (dot.double(x)_i - dot.double(x)_0) = K_s x_0 + B dot(x)_0 $

Zet de opgelegde versnelling $dot.double(x)_i$ alleen in het linkerlid.

$ M dot.double(x)_i = K_s x_0 + B dot(x)_0 + M dot.double(x)_0 $

Deel door de veerconstante $K_s$.

$ M / K_s dot.double(x)_i = x_0 + B / K_s dot(x)_0 + M / K_s dot.double(x)_0 $

De verhoudingen van massa, veer en demper krijgen een eigen naam, de eigenpulsatie $omega_n$ en de dempingsfactor $zeta$.

#frm(
  "Eigenfrequentie en dempingsfactor",
  $omega_n = sqrt(K_s / M) quad f_n = 1 / (2 pi) sqrt(K_s / M) quad zeta = B / (2 sqrt(K_s M))$,
  [De eigenfrequentie volgt uit veer en massa, de dempingsfactor ook uit de demper.],
)

met:
- $omega_n$ --- eigenpulsatie, $2 pi f_n$ [rad/s]
- $f_n$ --- eigenfrequentie [Hz]
- $K_s$ --- veerconstante [N/m]
- $M$ --- seismische massa [kg]
- $B$ --- dempingsconstante [N/(m/s)]
- $zeta$ --- dempingsfactor [-]

Met $M \/ K_s = 1 \/ omega_n^2$ en $B \/ K_s = 2 zeta \/ omega_n$ wordt de bewegingsvergelijking

$ dot.double(x)_i / omega_n^2 = x_0 + (2 zeta) / omega_n dot(x)_0 + dot.double(x)_0 / omega_n^2 $

Bij een sinusvormige versnelling wordt elke afgeleide van $x_0$ een factor $j omega$.

$ dot.double(x)_i / omega_n^2 = x_0 [1 - (omega / omega_n)^2 + j 2 zeta omega / omega_n] $

De modulus van de verhouding tussen de uitwijking $x_0$ en de versnelling $dot.double(x)_i$ geeft de amplituderespons.

#frm(
  "Amplituderespons van de accelerometer",
  $ (x_0 (omega)) / (dot.double(x)_i (omega)) = (1 / omega_n^2) / sqrt([1 - (omega / omega_n)^2]^2 + 4 zeta^2 (omega / omega_n)^2) $,
  [Het quotiënt van de uitwijking en de versnelling als functie van de frequentie.],
)

met:
- $x_0$ --- relatieve verplaatsing gemeten door de opnemer [m]
- $dot.double(x)_i$ --- versnelling van de behuizing [m/s#super[2]]
- $omega$ --- pulsatie van de versnelling [rad/s]

=== Twee werkingsgebieden <sec:seismisch-gebieden>

#figure(
  image("assets/L10-bode.png", width: 10cm),
  caption: [Amplituderespons met pieken rond $omega_n$ en een afnemende respons erboven (slide 10)],
  label: <fig:L10-bode>,
)

Bij $omega << omega_n$ is de wortel ongeveer $1$, dus $x_0 approx dot.double(x)_i \/ omega_n^2$. De uitwijking $x_0$ is dan evenredig met de versnelling $a$ en het systeem werkt als *accelerometer*. De gevoeligheid is $1 \/ omega_n^2$. Een lage $omega_n$ geeft dus een grote uitwijking per eenheid versnelling, maar een klein werkingsgebied. Als vuistregel is de respons vlak tot $f_n \/ 5$.

Rond $omega = omega_n$ ontstaat resonantie. Bij een kleine dempingsfactor $zeta$ ligt de piek bij $omega_n sqrt(1 - 2 zeta^2)$, dus net onder $omega_n$. De piek is een factor $1 \/ (2 zeta sqrt(1 - zeta^2))$ hoger dan de respons bij lage frequenties. Een hogere $zeta$ verlaagt de piek.

Bij $omega >> omega_n$ blijft de massa in rust ten opzichte van de ruimte, terwijl de behuizing beweegt. Daardoor is $x_0 approx x_i$ en meet de opnemer de verplaatsing zelf. Het systeem is dan een *seismometer*. Bij een sinusbeweging is $dot.double(x)_i = -omega^2 x_i$, zodat de overdracht van versnelling naar uitwijking met $1 \/ omega^2$ daalt.

Voor een accelerometer kies je $K_s$ en $M$ dus zo dat het frequentiebereik van de meting onder $omega_n$ blijft.

#examenvraag("oefenvraag E19", [Een seismische accelerometer heeft $m = 10$ g en $k = 10^5$ N/m. Tot ongeveer welke frequentie is hij bruikbaar als versnellingsmeter?],
  opties: (
    [tot 500 Hz],
    [tot ongeveer 100 Hz],
    [boven 500 Hz],
    [tot 5 kHz],
  ),
  juist: "B",
)[Bereken eerst de eigenfrequentie met massa $m$ en veerconstante $k$.
  $ omega_n = sqrt(k / m) = sqrt((10^5 "N/m") / (0.01 "kg")) = 3162 "rad/s" $
  $ f_n = omega_n / (2 pi) = 3162 / (2 pi) = 503 "Hz" $
  Een versnellingsmeter werkt ruim onder $f_n$, omdat de amplitudekarakteristiek alleen daar vlak is.
  $ f_"max" approx f_n / 5 = (503 "Hz") / 5 approx 100 "Hz" $
  - *A* en *C* zijn fout, omdat $500 "Hz"$ op de resonantie ligt en alles daarboven buiten het vlakke gebied valt.
  - *D* is fout, omdat het systeem ver boven $f_n$ een seismometer is.]

=== Opnemers voor de verplaatsing <sec:seismisch-opnemers>

De relatieve verplaatsing $x_0$ kan gemeten worden met een potentiometer, een niet-gebonden of gebonden rekstrookje, een differentiële transformator (LVDT), een capacitieve of een piëzo-elektrische opnemer.

Bij *gebonden rekstrookjes* hangt de massa aan twee veren met rekstrookjes erop. De uitwijking buigt de veren, waardoor de strookjes rekken. Vier rekstrookjes vormen samen een brug (@sec:brugtypes).

#figure(
  image("assets/L10-rekstrook.png", width: 9cm),
  caption: [Seismische massa met rekstrookjes op de veer (slide 12)],
  label: <fig:L10-rekstrook>,
)

Een *capacitieve accelerometer* meet de verschuiving van de massa als een verandering van capaciteit. De opeenvolgende lagen zijn elektrode, afstandhouder, seismisch element, afstandhouder en elektrode. De spiraal in het seismisch element werkt als veer. De lucht in de condensator moet door de gaten in de massa, waardoor die gaten voor demping zorgen.

Meer gaatjes laten de lucht gemakkelijker door en geven dus minder demping. De uitwijking $x_0$ is evenredig met de versnelling $a$, dus de capaciteit meet versnelling en geen snelheid. De uitvoering met twee capaciteiten $C_1$ en $C_2$ staat in @ch:mems.

#figure(
  image("assets/L10-capacitief.png", width: 12cm),
  caption: [Opbouw van een capacitieve accelerometer: elektrode, spacer, seismisch element, spacer, elektrode (slide 13)],
  label: <fig:L10-capacitief>,
)

=== Piëzo-elektrische accelerometer <sec:piezo-accelerometer>

Een piëzo-elektrische accelerometer zet de kracht $F$ van een seismische massa $M$ op een kristal om in elektrische lading $q$. Hij is een passieve sensor, omdat het kristal zelf zijn lading opwekt. Je gebruikt hem vooral voor trillingen en schokken. Een constante versnelling $a$ kan hij niet meten.

Bij een versnelling $a$ drukt de massa $M$ met een kracht $F = M a$ op het kristal. Die kracht vervangt $F$ in de ladingsformule.

#frm(
  "Lading van een piëzo-accelerometer",
  $q = d F = d M a$,
  [De lading is evenredig met de versnelling.],
)

met:
- $q$ --- lading [C]
- $d$ --- piëzo-elektrische constante [C/N]
- $M$ --- seismische massa [kg]
- $a$ --- versnelling [m/s#super[2]]

De sensor geeft een grote uitgangsspanning en heeft een hoge eigenfrequentie $f_n$ (@sec:seismisch-model). De veerconstante $K_s$ in die formule is hier de stijfheid van het kristal en de opstelling, niet de spanningsgevoeligheid. Er is geen aparte demping, dus de dempingsfactor is zeer klein (ongeveer 0.01). Dat is aanvaardbaar omdat de eigenfrequentie hoog is.

Het bruikbare gebied ligt tussen de ondergrens $f_0$ en de eigenfrequentie $f_n$. Onder $f_0$ lekt de lading weg via de ingangsweerstand van de versterker (@sec:piezo-circuit). Bij $f_n$ ligt de mechanische resonantie. De nauwkeurigheid is $plus.minus 5 %$ ruim onder $f_n$.

Onder $1 "Hz"$ geven temperatuurtransiënten bovendien fouten. Ze wekken een lading op die je niet van een echt trillingssignaal kunt onderscheiden.

De manier waarop je de sensor op het voorwerp bevestigt bepaalt de stijfheid van de koppeling en dus het bruikbare frequentiebereik. Een magneet veroorzaakt een luchtspleet en geeft daardoor de laagste eigenfrequentie. Kleefstof of was geeft een stijvere koppeling, gevolgd door een *quick-fit*-schroef. Een rechtstreekse montagebout (*stud mounting*) geeft de stijfste koppeling en haalt dus het breedste frequentiebereik.

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L10-piezo-bereik.png", width: 100%),
    caption: [Verhouding uitgang tot ingang in functie van de frequentie, met banden van $plus.minus 5 %$ en $plus.minus 3$ dB (slide 15)],
    label: <fig:L10-piezo-bereik>,
  ),
  figure(
    image("assets/L10-iepe.png", width: 100%),
    caption: [IEPE-sensor: versterker in de behuizing, voeding via een constante-stroombron op dezelfde kabel (slide 16)],
    label: <fig:L10-iepe>,
  ),
)

Een *IEPE-accelerometer* (Integrated Electronics Piezo-Electric, ook bekend onder de merknaam ICP) heeft een versterker in de behuizing. Die zet het hoogimpedante ladingssignaal van het kristal om in een laagimpedante spanning. Daardoor is de kabel minder kritisch en mag hij lang zijn.

De versterker heeft een voeding nodig, namelijk een constante-stroombron. Voeding en signaal delen dezelfde draad, dus de sensor heeft maar twee aansluitingen. Het blijft een piëzo-sensor, waardoor hij geen constante versnelling en dus ook geen zwaartekracht meet.

Een typische IEPE-sensor vraagt $2$ tot $10 "mA"$ en werkt tot $121 degree"C"$, speciale uitvoeringen tot $175 degree"C"$.

== Null-balance (servo) accelerometer <sec:servo>

Een servo-accelerometer houdt de massa dicht bij de nulstand met een tegenwerkende elektromagnetische kracht $F$. Een verplaatsingsopnemer meet de uitwijking. Een versterker stuurt daarop een stroom door een spoel, die een kracht evenredig met de uitwijking op de massa uitoefent. Zo vervangt een elektrische veer de mechanische.

#figure(
  image("assets/L10-servo.png", width: 9cm),
  caption: [Servo-accelerometer: massa, relatieve verplaatsingsopnemer, versterker en spoel (slide 18)],
  label: <fig:L10-servo>,
)

Een elektrische veer heeft meerdere voordelen tegenover een mechanische.
- betere lineariteit en minder hysterese
- elektrische demping, die minder temperatuurgevoelig is dan mechanische demping
- zelfcontrole mogelijk
- geschikt voor lage frequenties en algemene bewegingen

Servo-accelerometers dienen voor complexe tests en zitten in onderzeeërs, vliegtuigen en ruimtevaartuigen.

Meer oefenvragen over versnellingssensoren staan in @ch:examenvragen.
