#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/10.accel.pdf (slide 2-19) | Samenvatting DAQ p.40-44 | examenvragen 2016, 2017, 25-26, oefenvraag E19

= Accelerometers <ch:versnelling>

Een accelerometer meet de versnelling $a$ van een voorwerp, in [m/s$""^2$]. Een relatieve meting berekent die versnelling uit een positie- of snelheidssignaal. Een absolute meting gebruikt een seismische massa in de sensor zelf.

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

Het ruisprobleem uit @ch:snelheid wordt hier erger. Omdat elke differentiatie hoogfrequente ruis vermenigvuldigt met $omega_"ruis"$, vergroot dubbel differentiëren die ruis met $omega_"ruis"^2$. Dubbel differentiëren van een positie werkt daardoor bijna nooit, terwijl één keer differentiëren van een glad snelheidssignaal soms wel lukt.

#figure(
  image("assets/L10-ruis.png", width: 9.5cm),
  caption: [1 % ruis op de positie geeft een bruikbare snelheid en een sterk verstoorde versnelling (slide 5)],
  label: <fig:L10-ruis>,
)

*Traagheidsnavigatie* combineert gyroscopes en accelerometers om oriëntatie, snelheid en positie van een voertuig te volgen. Dat gebeurt op twee manieren.

#table(
  columns: (auto, 1fr, 1fr),
  table.header([*Opbouw*], [*Voordelen*], [*Nadelen*]),
  [*Gimbaled* (sensoren op een gestabiliseerd mechanisch frame)], [stabiele en directe uitlezing zonder zware omrekening], [zwaar, duur en slijtagegevoelig],
  [*Strapdown* (sensoren vast op het voertuig)], [licht, goedkoop, geen bewegende delen], [krachtige processor nodig om oriëntatie te berekenen en zwaartekracht af te trekken, en de drift loopt op],
)

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L10-gimbal.png", width: 92%),
    caption: [Gimbaled: sensoren op een mechanisch frame (slide 3)],
    label: <fig:L10-gimbal>,
  ),
  figure(
    image("assets/L10-strapdown.png", width: 92%),
    caption: [Strapdown: gyro en accelerometer digitaal geïntegreerd (slide 4)],
    label: <fig:L10-strapdown>,
  ),
)

== Piëzo-elektrische sensoren <sec:piezo>

Een piëzo-elektrische sensor zet een kracht $F$ om in elektrische lading $q$. Hetzelfde effect en vervangschema gelden voor de piëzo-elektrische accelerometer (@sec:piezo-accelerometer), krachtopnemer (@sec:force-piezo) en druksensor (@sec:druk-piezo).

=== Piëzo-elektrisch effect <sec:piezo-effect>

Een piëzo-elektrisch kristal geeft een lading $q$ af als je het vervormt (direct effect) en vervormt omgekeerd als je er een spanning op zet. Bij kwarts ($"SiO"_2$) verschuiven de atomen onder een kracht $F_x$, waardoor er langs de $y$-as lading ontstaat. Het kristal tussen twee elektroden gedraagt zich bovendien als een condensator $C = epsilon_p A \/ t$.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-kwarts-atomen.png", width: 90%),
    caption: [Kwartskristal in rust en onder $F_x$ in beide richtingen],
    label: <fig:L13-kwarts-atomen>,
  ),
  figure(
    image("assets/L13-piezo-laag.png", width: 92%),
    caption: [Piëzo-elektrische laag tussen twee elektroden],
    label: <fig:L13-piezo-laag>,
  ),
)

#frm(
  "Lading van een piëzo-elektrisch kristal",
  $q = d F quad quad e = q / C = (d F t) / (epsilon_p A)$,
  [De lading is evenredig met de kracht. Voor een verplaatsingssensor schrijft men $q = K x$.],
)

met:
- $q$ --- lading [C]
- $d$ --- piëzo-elektrische constante [C/N] ($2.3 "pC/N"$ voor kwarts, $140 "pC/N"$ voor bariumtitanaat)
- $F$, $x$ --- kracht [N] en verplaatsing [m], met ladingsgevoeligheid $K$ [C/m]
- $t$, $A$, $epsilon_p$ --- dikte [m], elektrodeoppervlak [m#super[2]] en permittiviteit [F/m] van het kristal

De sensor is dus een *ladingsgenerator* (geen spanningsgenerator), omdat de spanning ook afhangt van de aangesloten capaciteiten.

=== Equivalent circuit <sec:piezo-circuit>

In het vervangschema staan de ladingsbron $q = K x$ (als stroombron $i_s = d q \/ d t$), de kristalcapaciteit $C_p$, de kabel- en ingangscapaciteit $C_c$ en de versterkerweerstand $R$ allemaal parallel. Omdat parallelle capaciteiten optellen, verdeelt dezelfde lading $q$ zich over de totale capaciteit $C_T$. Een langere kabel verhoogt $C_c$ en verlaagt dus de spanningsgevoeligheid $K_s$.

#figure(
  image("assets/L13-piezo-circuit.png", width: 9.5cm),
  caption: [Vervangschema: stroombron $i = dot(q)$, $C_p$, $C_c$ en $R$],
  label: <fig:L13-piezo-circuit>,
)

#frm(
  "Gevoeligheid van een piëzo-elektrische sensor",
  $C_T = C_p + C_c quad quad v_o = q / C_T quad quad K_s = K / C_T$,
  [Hoe groter de totale capaciteit $C_T$, hoe kleiner de uitgangsspanning bij dezelfde lading.],
)

met:
- $C_p$, $C_c$, $C_T$ --- capaciteit van kristal, kabel/versterker en totaal [F]
- $K$, $K_s$ --- ladingsgevoeligheid [C/m] en spanningsgevoeligheid [V/m]

De bronstroom $i_s = K dot(x)$ splitst zich over de capaciteit ($C_T dot(v)_o$) en de weerstand ($v_o \/ R$). In het frequentiedomein (afleiden wordt $j omega$) geeft dat een *hoogdoorlaatfilter*:

$ (v_o (j omega)) / (x (j omega)) = K_s (j omega R C_T) / (1 + j omega R C_T) $

#frm(
  "Ondergrens van een piëzo-elektrische sensor",
  $f_0 = 1 / (2 pi R C_T)$,
  [Onder $f_0$ lekt de lading sneller weg via $R$ dan het kristal ze opbouwt.],
)

met:
- $f_0$ --- ondergrens (afsnijfrequentie) [Hz]
- $R$ --- ingangsweerstand van de versterker [$Omega$]

Bij frequentie nul is $v_o = 0$, dus de sensor meet *geen statische kracht of verplaatsing*. Een extra *shuntcapaciteit* $C_"sh"$ (parallel) vergroot $C_T$ en verlaagt $f_0$, ten koste van een lagere gevoeligheid $K_s$. Een parallelle *shuntweerstand* verkleint juist $R$ en verhoogt $f_0$. Een instrumentatieversterker verandert $R$ en $C_T$ niet en maakt statisch meten dus evenmin mogelijk.

#figure(
  image("assets/L13-piezo-hoogdoorlaat.png", width: 9cm),
  caption: [Spanningsgevoeligheid $|K_s|$ in functie van de frequentie voor twee combinaties van $R$ en $C_T$],
  label: <fig:L13-piezo-hoogdoorlaat>,
)

#oefening(title: "Kabel en shunt bij een piëzo-elektrische sensor")[
  *Gegeven:* kristal met $C_p = 400 "pF"$ en $K = 1 "pC/"mu"m"$, kabel met $C_c = 100 "pF"$ en versterker met $R = 1 "M"Omega$. Daarna voegen we een shuntcondensator $C_"sh" = 500 "pF"$ toe en verhogen $R$ tot $500 "M"Omega$.

  *Gevraagd:* ondergrens $f_0$ en spanningsgevoeligheid $K_s$ in beide gevallen.

  *Oplossing:*
  Parallelle capaciteiten tellen op. Zonder kabel zou $K_s = K \/ C_p = 1 \/ 400 = 2.5 "mV/"mu"m"$ zijn. Met kabel:
  $ C_T = C_p + C_c = 400 + 100 = 500 "pF" $
  $ f_0 = 1 / (2 pi R C_T) = 1 / (2 pi dot 10^6 dot 500 dot 10^(-12)) = 318 "Hz" quad quad K_s = K / C_T = (1 "pC/"mu"m") / (500 "pF") = 2 "mV/"mu"m" $

  Met shuntcondensator en $R = 500 "M"Omega$:
  $ C_T = C_p + C_c + C_"sh" = 1000 "pF" $
  $ f_0 = 1 / (2 pi R C_T) = 1 / (2 pi dot 500 dot 10^6 dot 1000 dot 10^(-12)) = 0.32 "Hz" quad quad K_s = K / C_T = 1 "mV/"mu"m" $

  *Kerninzicht:* een shuntcondensator verlaagt $f_0$ maar halveert hier de gevoeligheid $K_s$, en $f_0$ blijft boven nul.
]

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *ladingsversterker* maakt de uitgang onafhankelijk van de kabel. Een opamp met feedback-condensator $C_f$ houdt zijn ingang op $0 "V"$ (virtuele massa). Over $C_p$ en $C_c$ staat dus geen spanning, zodat alle lading $q$ naar $C_f$ stroomt.
  ],
  figure(
    image("assets/L13-ladingsversterker.png", width: 92%),
    caption: [Ladingsversterker: virtuele massa maakt $C_c$ onschadelijk],
    label: <fig:L13-ladingsversterker>,
  ),
)

#frm(
  "Ladingsversterker",
  $v_("out") = - q / C_f quad quad f_0 = 1 / (2 pi R_f C_f)$,
  [De uitgang hangt niet meer af van $C_p$ of $C_c$, en de ondergrens volgt uit $R_f$ en $C_f$.],
)

met:
- $C_f$ --- feedback-condensator [F]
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

Een *deflection type* is een massa-veer-demper met een verplaatsingsopnemer en dient voor algemene trillings- en schokmetingen. Een *null-balance (servo) type* gebruikt feedback en haalt daardoor een zeer hoge nauwkeurigheid.

=== Deflection type: bewegingsvergelijking <sec:seismisch-model>

#grid(
  columns: (1fr, 1.35fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L10-seismisch.png", width: 92%),
    caption: [Deflection-type accelerometer: massa $M$, veer $K_s$ en demper $B$ (slide 8)],
    label: <fig:L10-seismisch>,
  ),
  [
    De behuizing verplaatst over $x_i$ en de massa over $x_M$, zodat de opnemer het verschil $x_0 = x_i - x_M$ meet. Uit de tweede wet van Newton ($M dot.double(x)_M = K_s x_0 + B dot(x)_0$) en $x_M = x_i - x_0$ volgt:
    $ M dot.double(x)_i = M dot.double(x)_0 + B dot(x)_0 + K_s x_0 $
  ],
)

Deel door de veerconstante $K_s$ en voer de eigenpulsatie $omega_n$ en de damping ratio $zeta$ in.

#frm(
  "Natural frequency en damping ratio",
  $omega_n = sqrt(K_s / M) quad f_n = 1 / (2 pi) sqrt(K_s / M) quad zeta = B / (2 sqrt(K_s M))$,
  [De natural frequency volgt uit veer en massa, de damping ratio ook uit de demper.],
)

met:
- $omega_n$, $f_n$ --- eigenpulsatie [rad/s] en natural frequency [Hz]
- $K_s$, $M$, $B$ --- veerconstante [N/m], seismische massa [kg] en dempingsconstante [N/(m/s)]
- $zeta$ --- damping ratio [-]

Voor een sinusvormige versnelling $dot.double(x)_i$ met pulsatie $omega$ geeft dit de amplituderespons tussen relatieve uitwijking $x_0$ en versnelling $dot.double(x)_i$.

#frm(
  "Amplituderespons van de accelerometer",
  $(x_0 (omega)) / (dot.double(x)_i (omega)) = (1 / omega_n^2) / sqrt([1 - (omega / omega_n)^2]^2 + 4 zeta^2 (omega / omega_n)^2)$,
  [Ver onder $omega_n$ is de verhouding vlak en gelijk aan $1 \/ omega_n^2$.],
)

met:
- $x_0$ --- relatieve verplaatsing gemeten door de opnemer [m]
- $dot.double(x)_i$ --- versnelling van de behuizing [m/s#super[2]]
- $omega$ --- pulsatie van de versnelling [rad/s]

=== Twee werkingsgebieden <sec:seismisch-gebieden>

#figure(
  image("assets/L10-bode.png", width: 8.5cm),
  caption: [Amplituderespons met resonantie rond $omega_n$ en afnemende respons erboven (slide 10)],
  label: <fig:L10-bode>,
)

- *Ruim onder $omega_n$ ($omega << omega_n$, vuistregel $f <= f_n \/ 5$):* de wortel is ongeveer $1$, dus $x_0 approx dot.double(x)_i \/ omega_n^2$. Statisch geldt immers $M a = K_s x_0 arrow.r.double x_0 \/ a = M \/ K_s = 1 \/ omega_n^2$: een slappere veer geeft dus een grotere gevoeligheid, maar verlaagt $omega_n$ en verkleint zo het bruikbare frequentiebereik.
- *Rond $omega = omega_n$:* resonantiepiek (hoger bij kleine demping $zeta$, lager bij grote $zeta$).
- *Ruim boven $omega_n$ ($omega >> omega_n$):* de massa blijft door haar traagheid stilstaan terwijl de behuizing trilt, zodat $x_0 approx x_i$. De sensor meet dan verplaatsing (*seismometer*). Op @fig:L10-bode zakt de curve boven $omega_n$ toch met $1 \/ omega^2$ omdat de y-as de uitwijking deelt door de versnelling $dot.double(x)_i = -omega^2 x_i$.

#examenvraag("oefenvraag E19", [Een seismische accelerometer heeft $m = 10$ g en $k = 10^5$ N/m. Tot ongeveer welke frequentie is hij bruikbaar als versnellingsmeter?],
  opties: (
    [tot 500 Hz],
    [tot ongeveer 100 Hz],
    [boven 500 Hz],
    [tot 5 kHz],
  ),
  juist: "B",
)[Bereken eerst de natural frequency uit massa $m$ en veerconstante $k$.
  $ omega_n = sqrt(k / m) = sqrt((10^5 "N/m") / (0.01 "kg")) = 3162 "rad/s" quad quad f_n = omega_n / (2 pi) = 503 "Hz" $
  Als versnellingsmeter werk je ruim onder $f_n$, waar de karakteristiek vlak is: $f_"max" approx f_n \/ 5 approx 100 "Hz"$.
  - *A* en *C* zijn fout, omdat $500 "Hz"$ op de resonantie ligt.
  - *D* is fout, omdat de sensor ver boven $f_n$ als seismometer werkt.]

=== Opnemers voor de verplaatsing <sec:seismisch-opnemers>

De uitwijking $x_0$ wordt gemeten met een potentiometer, rekstrookjes, LVDT, condensator of piëzokristal. Bij *bonded rekstrookjes* buigt de massa twee veren met vier strookjes in een brug (@sec:brugtypes). Bij een *capacitieve accelerometer* beweegt een spiraalvormig seismisch element tussen twee vaste elektroden. Gaatjes in de massa laten lucht door en bepalen de demping (meer gaatjes geeft minder demping).

#grid(
  columns: (1fr, 1.3fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L10-rekstrook.png", width: 92%),
    caption: [Seismische massa met rekstrookjes op de veer (slide 12)],
    label: <fig:L10-rekstrook>,
  ),
  figure(
    image("assets/L10-capacitief.png", width: 95%),
    caption: [Capacitieve accelerometer: elektroden, spacers en seismisch element (slide 13)],
    label: <fig:L10-capacitief>,
  ),
)

=== Piëzo-elektrische accelerometer <sec:piezo-accelerometer>

Hier drukt de seismische massa $M$ bij versnelling $a$ met kracht $F = M a$ rechtstreeks op een piëzokristal. De sensor is passief, levert een groot signaal en heeft een hoge natural frequency $f_n$ bij zeer kleine demping ($zeta approx 0.01$).

#frm(
  "Lading van een piëzo-accelerometer",
  $q = d F = d M a$,
  [De lading is evenredig met de versnelling, maar alleen voor veranderende versnellingen.],
)

met:
- $q$, $d$ --- lading [C] en piëzo-elektrische constante [C/N]
- $M$, $a$ --- seismische massa [kg] en versnelling [m/s#super[2]]

Het bruikbare gebied ligt tussen de hoogdoorlaat-ondergrens $f_0$ (@sec:piezo-circuit) en ruim onder de resonantie $f_n$ ($plus.minus 5 %$ nauwkeurigheid). Onder $1 "Hz"$ verstoren ook temperatuurtransiënten het signaal. Hoe stijver je de sensor monteert, hoe hoger $f_n$ en hoe breder het frequentiebereik: van laag naar hoog zijn dat magneet, lijm of was, *quick-fit*-schroef en rechtstreekse montagebout (*stud mounting*).

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L10-piezo-bereik.png", width: 95%),
    caption: [Frequentiebereik tussen $f_0$ en $f_n$ (slide 15)],
    label: <fig:L10-piezo-bereik>,
  ),
  figure(
    image("assets/L10-iepe.png", width: 95%),
    caption: [IEPE-sensor met ingebouwde versterker op één 2-draads kabel (slide 16)],
    label: <fig:L10-iepe>,
  ),
)

Een *IEPE-accelerometer* (Integrated Electronics Piezo-Electric, ook ICP genoemd) heeft een ingebouwde versterker die de lading omzet naar een laagimpedante spanning, zodat lange kabels mogelijk zijn. De versterker heeft een constante-stroomvoeding nodig ($2$ tot $10 "mA"$, tot $121 degree"C"$ of speciaal $175 degree"C"$). Voeding en signaal delen dezelfde draad, dus er zijn maar *twee aansluitingen*. Het blijft een piëzo-sensor, dus hij meet *geen constante versnelling en geen zwaartekracht*.

== Null-balance (servo) accelerometer <sec:servo>

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *servo-accelerometer* houdt de massa op haar nulstand met een tegenwerkende spoelkracht (elektrische veer). Een verplaatsingsopnemer meet de uitwijking en een versterker stuurt de nodige tegenstroom door de spoel, die meteen de versnelling geeft.

    Voordelen zijn betere lineariteit, minder hysteresis, temperatuurstabiele elektrische demping, zelfcontrole en geschiktheid voor lage frequenties (bv. in vliegtuigen, onderzeeërs en ruimtevaartuigen).
  ],
  figure(
    image("assets/L10-servo.png", width: 95%),
    caption: [Servo-accelerometer met elektrische terugkoppeling (slide 18)],
    label: <fig:L10-servo>,
  ),
)

=== Vergelijking van accelerometers <sec:acc-vergelijking>

#table(
  columns: (auto, auto, 1fr, auto, 1fr),
  align: (left, center, left, left, left),
  table.header([*Type*], [*DC / $g$?*], [*Bandbreedte*], [*Voeding*], [*Opmerking*]),
  [Rekstrook / piëzoresistief], [ja], [laag tot middel ($< f_n \/ 5$)], [brugexcitatie], [eenvoudig, robuust],
  [Capacitief (incl. MEMS)], [ja], [DC tot enkele kHz], [AC / chipvoeding], [kleine massa, crashdetectie],
  [Piëzo-elektrisch / IEPE], [nee], [hoog ($f_0$ tot $< f_n$)], [geen / 2-draads $I_c$], [hoge $f_n$, enkel dynamisch],
  [Servo (null-balance)], [ja], [DC tot laag/middel], [elektronica], [zeer nauwkeurig, lucht/ruimtevaart],
)

Meer oefenvragen over accelerometers staan in @ch:examenvragen.
