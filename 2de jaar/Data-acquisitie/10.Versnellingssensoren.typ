#import "../../school-template.typ": *

// BRON: Samenvatting DAQ p.40-44 | examenvragen 2016, 2017, 25-26, oefenvraag E19

= Accelerometers <ch:versnelling>

Een accelerometer meet de versnelling $a$ van een voorwerp, in m/s#super[2]. Je kan dat op twee manieren doen. Bij een *relatieve* meting meet je de positie of snelheid ten opzichte van een vast punt, en reken je daaruit de versnelling. Bij een *absolute* meting zit er in de sensor zelf een beweeglijke massa, de *seismische massa*. Die massa blijft achter als de sensor versnelt, en die achterstand meet je. Je hebt dan geen vast punt buiten de sensor nodig.

== Relatieve versnelling <sec:rel-versnelling>

Versnelling zegt hoe snel de snelheid verandert. Meet je al een snelheid of positie, dan vind je de versnelling dus door dat signaal af te leiden.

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

Het nadeel is ruis, zoals bij de snelheidssensoren (@ch:snelheid). Ruis verandert heel snel en heeft dus een hoge pulsatie $omega_"ruis"$. Eén keer afleiden vermenigvuldigt de amplitude van de ruis met $omega_"ruis"$, twee keer afleiden met $omega_"ruis"^2$. Twee keer een positie afleiden werkt daardoor bijna nooit. Eén keer een glad snelheidssignaal afleiden lukt soms wel (@fig:L10-ruis).

#figure(
  image("assets/L10-ruis.png", width: 9.5cm),
  caption: [1 % ruis op de positie geeft een bruikbare snelheid en een sterk verstoorde versnelling],
  label: <fig:L10-ruis>,
)


== Seismische versnellingsmeter <sec:seismisch>

Een seismische versnellingsmeter is een absolute meter. In de behuizing hangt een massa $M$ aan een veer en een demper (@fig:L10-seismisch). De behuizing maak je vast aan het voorwerp dat beweegt. Versnelt de behuizing, dan blijft de massa door haar traagheid achter. De veer rekt uit tot de veerkracht groot genoeg is om de massa mee te versnellen. Hoe groter de versnelling, hoe groter dus de uitwijking $x_0$ tussen massa en behuizing. De sensor meet die uitwijking.

De seismische versnellingsmeter is de belangrijkste opnemer voor trillingen, schokken en andere absolute bewegingen. Snelheid $v$ en verplaatsing $x$ vind je door het signaal te integreren. Integreren versterkt ruis niet en is daarom nauwkeuriger dan differentiëren. Let wel op: de massa maakt geen verschil tussen een versnelling en de zwaartekracht, omdat de zwaartekracht haar evengoed doet uitwijken.

Er bestaan twee types. Bij een *deflection type* laat je de massa uitwijken en meet je die uitwijking. Bij een *null-balance (servo) type* duwt een regeling de massa terug naar haar nulstand (@sec:servo).

=== Deflection type: bewegingsvergelijking <sec:seismisch-model>

#grid(
  columns: (1fr, 1.35fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L10-seismisch.png", width: 92%),
    caption: [Deflection-type accelerometer: massa $M$, veer $K_s$ en demper $B$],
    label: <fig:L10-seismisch>,
  ),
  [
    De behuizing verplaatst over $x_i$ en de massa over $x_M$. De opnemer meet het verschil $x_0 = x_i - x_M$. Alleen de veer en de demper duwen of trekken aan de massa. De veerkracht is $K_s x_0$ en de dempkracht $B dot(x)_0$, dus zegt de tweede wet van Newton:
    $ M dot.double(x)_M = K_s x_0 + B dot(x)_0 $
    Vervang je $x_M$ door $x_i - x_0$ en breng je $M dot.double(x)_0$ naar de andere kant, dan krijg je:
    $ M dot.double(x)_i = M dot.double(x)_0 + B dot(x)_0 + K_s x_0 $
  ],
)

Twee grootheden vatten het gedrag samen. De *natural frequency* $f_n$ is de frequentie waarmee de massa vrij blijft trillen als er geen demping is. De bijhorende pulsatie is de eigenpulsatie $omega_n = 2 pi f_n$. De *damping ratio* $zeta$ zegt hoe sterk de demper dat natrillen afremt.

#frm(
  "Natural frequency en damping ratio",
  $omega_n = sqrt(K_s / M) quad f_n = 1 / (2 pi) sqrt(K_s / M) quad zeta = B / (2 sqrt(K_s M))$,
  [De natural frequency volgt uit veer en massa, de damping ratio ook uit de demper.],
)

met:
- $omega_n$, $f_n$ --- eigenpulsatie [rad/s] en natural frequency [Hz]
- $K_s$, $M$, $B$ --- veerconstante [N/m], seismische massa [kg] en dempingsconstante [N/(m/s)]
- $zeta$ --- damping ratio [-]

Deel je de bewegingsvergelijking door de veerconstante $K_s$, dan kan je ze met $omega_n$ en $zeta$ schrijven:

$ 1 / omega_n^2 dot.double(x)_0 + (2 zeta) / omega_n dot(x)_0 + x_0 = 1 / omega_n^2 dot.double(x)_i $

Stel dat de behuizing sinusvormig trilt met pulsatie $omega$. De amplituderespons zegt dan hoe groot de uitwijking $x_0$ is per eenheid versnelling $dot.double(x)_i$. Voor een goede sensor blijft die verhouding binnen het meetbereik constant.

#frm(
  "Amplituderespons van de accelerometer",
  $(x_0 (omega)) / (dot.double(x)_i (omega)) = 1 / (omega_n^2 sqrt([1 - (omega / omega_n)^2]^2 + 4 zeta^2 (omega / omega_n)^2))$,
  [Ver onder $omega_n$ is de verhouding vlak en gelijk aan $1 \/ omega_n^2$.],
)

met:
- $x_0$ --- relatieve verplaatsing gemeten door de opnemer [m]
- $dot.double(x)_i$ --- versnelling van de behuizing [m/s#super[2]]
- $omega$ --- pulsatie van de versnelling [rad/s]


=== Wat de sensor meet hangt af van de frequentie <sec:seismisch-gebieden>

Dezelfde massa en veer meten iets anders naargelang de pulsatie $omega$ ver onder, rond of ver boven de eigenpulsatie $omega_n$ ligt (@fig:L10-bode).

#figure(
  image("assets/L10-bode.png", width: 10cm),
  caption: [Amplituderespons met resonantie rond $omega_n$ en afnemende respons erboven],
  label: <fig:L10-bode>,
)

*Ver onder $omega_n$ ($omega << omega_n$): accelerometer.* De trilling is traag, dus de massa kan de behuizing goed volgen. De veer moet de massa dan de versnelling $a$ geven:
$ M a = K_s x_0 quad arrow.r.double quad x_0 = M / K_s a = a / omega_n^2 $
De uitwijking $x_0$ is dus evenredig met de versnelling. Als vuistregel geldt dit tot $f_n \/ 5$. Een slappere veer rekt verder uit en geeft dus een hogere gevoeligheid, maar ze verlaagt ook $omega_n$, waardoor het bruikbare frequentiebereik kleiner wordt.

*Rond $omega_n$: resonantie.* De massa wijkt veel verder uit dan bij een trage trilling, waardoor de meting niet meer klopt. Hoe kleiner de damping ratio $zeta$, hoe hoger deze piek.

*Ver boven $omega_n$ ($omega >> omega_n$): seismometer.* De behuizing trilt nu te snel voor de massa, dus de massa blijft door haar traagheid bijna stilstaan ($x_M approx 0$). Het verschil $x_0$ is dan gelijk aan de verplaatsing $x_i$ van de behuizing. De sensor meet dus een verplaatsing in plaats van een versnelling.

De curve in @fig:L10-bode daalt boven $omega_n$, hoewel $x_0$ daar niet kleiner wordt. De y-as toont namelijk $x_0$ gedeeld door de versnelling. Bij dezelfde verplaatsing $x_i$ groeit de versnelling met $omega^2$, dus daalt de verhouding met $1 \/ omega^2$.

#examenbox[Valkuil: als versnellingsmeter gebruik je de sensor slechts tot $f_"max" approx f_n \/ 5$ (niet tot $f_n$, waar de resonantiepiek zit). Oefenvraag: zie @sec:ex-mc-accelerometers.]

=== Opnemers voor de verplaatsing <sec:seismisch-opnemers>

Om de uitwijking $x_0$ te meten, kan je bijna elke verplaatsingsopnemer gebruiken: een potentiometer, (un)bonded rekstrookjes, een LVDT, een condensator of een piëzokristal (@sec:piezo-accelerometer).

==== Rekstrook-accelerometer <sec:rekstrook-accelerometer>

Hier hangt de seismische massa aan buigveren waarop vier rekstrookjes gelijmd zijn (*bonded*), die samen een volledige Wheatstonebrug vormen (@fig:L10-rekstrook, @sec:brugtypes). Bij een versnelling buigen de veren door en rekken de strookjes mee. Hun weerstand verandert, dus geeft de brug een spanning. Die spanning is evenredig met $x_0$ en dus met de versnelling.

#figure(
  image("assets/L10-rekstrook.png", width: 7.5cm),
  caption: [Seismische massa met rekstrookjes op de veer],
  label: <fig:L10-rekstrook>,
)

==== Capacitieve accelerometer <sec:capacitieve-accelerometer>

Hier is de seismische massa een plaatje met spiraalvormige veren, tussen twee vaste elektroden (@fig:L10-capacitief). Isolerende spacers houden de drie delen uit elkaar. Het plaatje vormt met elke elektrode een condensator. Beweegt het, dan stijgt de ene capaciteit en daalt de andere: een differentiële condensator (@ch:capacitief). De lucht tussen de platen dempt de beweging. Ze moet door gaatjes in de massa stromen, en meer of grotere gaatjes geven dus minder demping.

#figure(
  image("assets/L10-capacitief.png", width: 12.5cm),
  caption: [Capacitieve accelerometer: elektroden, spacers en seismisch element],
  label: <fig:L10-capacitief>,
)

== Piëzo-elektrische accelerometer <sec:piezo-accelerometer>

Hier drukt de seismische massa $M$ op een piëzokristal. Zo'n kristal geeft elektrische lading af als je erop duwt. Bij een versnelling $a$ duwt de massa met kracht $F = M a$, dus is de lading een maat voor de versnelling. De sensor is passief (hij heeft geen excitatie nodig) en levert een groot signaal.

De werking van het kristal en zijn elektronica verklaart waarom deze sensor geen constante versnelling kan meten. Dezelfde theorie geldt voor de piëzo-elektrische krachtopnemer (@sec:force-piezo) en druksensor (@sec:druk-piezo).

=== Piëzo-elektrisch effect <sec:piezo-effect>

Een piëzo-elektrisch kristal geeft een lading $q$ af als je het vervormt (direct effect). Omgekeerd vervormt het als je er een spanning op zet. Bij kwarts ($"SiO"_2$) verschuiven de atomen onder een kracht $F_x$, waardoor er langs de $y$-as lading ontstaat (@fig:L13-kwarts-atomen). Om die lading op te vangen, zet je het kristal tussen twee elektroden. Dat geheel is ook een condensator met capaciteit $C = epsilon_p A \/ t$ (@fig:L13-piezo-laag). De lading op die condensator geeft een spanning $e = q \/ C$.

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
- $e$ --- spanning over het kristal [V]
- $C$ --- capaciteit van het kristal [F]
- $d$ --- piëzo-elektrische constante [C/N] ($2.3 "pC/N"$ voor kwarts, $140 "pC/N"$ voor bariumtitanaat)
- $F$, $x$ --- kracht [N] en verplaatsing [m], met ladingsgevoeligheid $K$ [C/m]
- $t$, $A$, $epsilon_p$ --- dikte [m], elektrodeoppervlak [m#super[2]] en permittiviteit [F/m] van het kristal

Mechanisch is het kristal een heel stijve veer ($F = k x$, met veerconstante $k$). De lading is daarom ook evenredig met de vervorming $x$, dus $q = K x$. Het kristal bepaalt alleen hoeveel lading er vrijkomt. Welke spanning daarbij hoort, hangt af van alle capaciteiten die eraan hangen. Daarom noem je de sensor een *ladingsgenerator* en geen spanningsgenerator.

=== Equivalent circuit <sec:piezo-circuit>

Je sluit het kristal via een kabel aan op een versterker. In het vervangschema (@fig:L13-piezo-circuit) staat alles parallel:
- een stroombron $i_s = d q \/ d t$, omdat een veranderende lading een stroom is
- de capaciteit $C_p$ van het kristal
- de capaciteit $C_c$ van de kabel en de versterkeringang
- de ingangsweerstand $R$ van de versterker

Parallelle capaciteiten tellen op tot de totale capaciteit $C_T$. Dezelfde lading $q$ over een grotere capaciteit geeft minder spanning. Een langere kabel verhoogt dus $C_c$ en verlaagt de spanningsgevoeligheid $K_v$.

#figure(
  fig-canvas(length: 0.95cm, {
    import cetz.draw: *
    // Bovenste en onderste rail
    line((1.4, 2.4), (9.2, 2.4), stroke: 0.9pt + slate)
    line((1.4, 0.4), (9.2, 0.4), stroke: 0.9pt + slate)

    // 1. Stroombron i_s = dot(q)
    line((1.4, 2.4), (1.4, 1.8), stroke: 0.9pt + schoolRed)
    line((1.4, 1.0), (1.4, 0.4), stroke: 0.9pt + schoolRed)
    circle((1.4, 1.4), radius: 0.4, fill: white, stroke: 1.1pt + schoolRed)
    line((1.4, 1.12), (1.4, 1.68), mark: (end: "stealth", fill: schoolRed, scale: 0.5), stroke: 1.0pt + schoolRed)
    content((0.85, 1.4), anchor: "east", text(size: 8.5pt, fill: schoolRed)[$i_s = dot(q)$])

    // 2. Kristalcapaciteit C_p
    circle((3.6, 2.4), radius: 0.045, fill: slate, stroke: none)
    circle((3.6, 0.4), radius: 0.045, fill: slate, stroke: none)
    line((3.6, 2.4), (3.6, 1.52), stroke: 0.9pt + schoolBlue)
    line((3.6, 1.28), (3.6, 0.4), stroke: 0.9pt + schoolBlue)
    line((3.25, 1.52), (3.95, 1.52), stroke: 1.5pt + schoolBlue)
    line((3.25, 1.28), (3.95, 1.28), stroke: 1.5pt + schoolBlue)
    content((4.08, 1.4), anchor: "west", text(size: 8.5pt, fill: schoolBlue)[$C_p$])
    content((3.6, 0.05), text(size: 7.5pt, fill: slate)[kristal])

    // 3. Kabel- en ingangscapaciteit C_c
    circle((5.8, 2.4), radius: 0.045, fill: slate, stroke: none)
    circle((5.8, 0.4), radius: 0.045, fill: slate, stroke: none)
    line((5.8, 2.4), (5.8, 1.52), stroke: 0.9pt + schoolBlue)
    line((5.8, 1.28), (5.8, 0.4), stroke: 0.9pt + schoolBlue)
    line((5.45, 1.52), (6.15, 1.52), stroke: 1.5pt + schoolBlue)
    line((5.45, 1.28), (6.15, 1.28), stroke: 1.5pt + schoolBlue)
    content((6.28, 1.4), anchor: "west", text(size: 8.5pt, fill: schoolBlue)[$C_c$])
    content((5.8, 0.05), text(size: 7.5pt, fill: slate)[kabel])

    // 4. Ingangsweerstand R (zigzag)
    circle((7.8, 2.4), radius: 0.045, fill: slate, stroke: none)
    circle((7.8, 0.4), radius: 0.045, fill: slate, stroke: none)
    line((7.8, 2.4), (7.8, 1.95), (7.62, 1.85), (7.98, 1.67), (7.62, 1.49), (7.98, 1.31), (7.62, 1.13), (7.98, 0.95), (7.8, 0.85), (7.8, 0.4), stroke: 1.0pt + schoolGreen)
    content((8.1, 1.4), anchor: "west", text(size: 8.5pt, fill: schoolGreen)[$R$])
    content((7.8, 0.05), text(size: 7.5pt, fill: slate)[versterker])

    // Uitgangsklemmen v_o
    circle((9.2, 2.4), radius: 0.06, fill: white, stroke: 0.9pt + slate)
    circle((9.2, 0.4), radius: 0.06, fill: white, stroke: 0.9pt + slate)
    content((9.2, 2.08), text(size: 8.5pt, fill: schoolOrange)[$+$])
    content((9.2, 0.72), text(size: 8.5pt, fill: schoolOrange)[$-$])
    content((9.2, 1.4), text(size: 9pt, weight: "bold", fill: schoolOrange)[$v_o$])
  }),
  caption: [Vervangschema: stroombron $i_s = dot(q)$, kristalcapaciteit $C_p$, kabelcapaciteit $C_c$ en ingangsweerstand $R$],
  label: <fig:L13-piezo-circuit>,
)

#frm(
  "Gevoeligheid van een piëzo-elektrische sensor",
  $C_T = C_p + C_c quad quad v_o = q / C_T quad quad K_v = K / C_T$,
  [Hoe groter de totale capaciteit $C_T$, hoe kleiner de uitgangsspanning bij dezelfde lading.],
)

met:
- $v_o$ --- uitgangsspanning [V]
- $q$ --- lading [C]
- $C_p$, $C_c$, $C_T$ --- capaciteit van kristal, kabel/versterker en totaal [F]
- $K$, $K_v$ --- ladingsgevoeligheid [C/m] en spanningsgevoeligheid [V/m]

De weerstand $R$ veroorzaakt een tweede probleem. De lading kan via $R$ weglekken. Blijft de kracht constant, dan komt er geen nieuwe lading bij en zakt de spanning naar nul. De bronstroom $i_s = K dot(x)$ splitst zich namelijk in een stroom $C_T dot(v)_o$ door de capaciteit en een stroom $v_o \/ R$ door de weerstand:
$ K dot(x) = C_T dot(v)_o + v_o / R $
Voor een sinusvormig signaal komt afleiden naar de tijd overeen met vermenigvuldigen met $j omega$. Werk je dit uit met $K_v = K \/ C_T$, dan krijg je een *hoogdoorlaatfilter*, dat snelle signalen doorlaat en trage verzwakt:

$ (v_o (j omega)) / (x (j omega)) = K_v (j omega R C_T) / (1 + j omega R C_T) $

#frm(
  "Ondergrens van een piëzo-elektrische sensor",
  $f_0 = 1 / (2 pi R C_T)$,
  [Onder $f_0$ lekt de lading sneller weg via $R$ dan het kristal ze opbouwt.],
)

met:
- $f_0$ --- ondergrens (afsnijfrequentie) [Hz]
- $R$ --- ingangsweerstand van de versterker [$Omega$]

Bij frequentie nul is $v_o = 0$. De sensor meet dus *geen statische kracht of verplaatsing*. Voor trage signalen wil je de ondergrens $f_0$ zo laag mogelijk, dus het product $R C_T$ zo groot mogelijk. Een extra condensator $C_"sh"$ parallel (een *shuntcapaciteit*) vergroot $C_T$ en verlaagt $f_0$ (@fig:L13-piezo-hoogdoorlaat). De prijs is een lagere gevoeligheid $K_v$. Een weerstand parallel (een *shuntweerstand*) werkt omgekeerd: hij verkleint de totale weerstand en verhoogt dus $f_0$. Ook een instrumentatieversterker (@sec:sc-inamp) verandert niets aan dat RC-circuit met $R$ en $C_T$: de lading blijft weglekken via $R$, dus statisch meten blijft onmogelijk.

#figure(
  image("assets/L13-piezo-hoogdoorlaat.png", width: 14.5cm),
  caption: [Spanningsgevoeligheid $|K_v|$ (in de grafiek aangeduid als $|K_s|$) in functie van de frequentie voor twee combinaties van $R$ en $C_T$],
  label: <fig:L13-piezo-hoogdoorlaat>,
)

#oefening(title: "Kabel en shunt bij een piëzo-elektrische sensor")[
  *Gegeven:* kristal met $C_p = 400 "pF"$ en $K = 1 "pC/"mu"m"$, kabel met $C_c = 100 "pF"$ en versterker met $R = 1 "M"Omega$. Daarna voegen we een shuntcondensator $C_"sh" = 500 "pF"$ toe en verhogen $R$ tot $500 "M"Omega$.

  *Gevraagd:* ondergrens $f_0$ en spanningsgevoeligheid $K_v$ in beide gevallen.

  *Oplossing:*
  Parallelle capaciteiten tellen op. Zonder kabel zou $K_v = K \/ C_p = 1 \/ 400 = 2.5 "mV/"mu"m"$ zijn. Met kabel:
  $ C_T = C_p + C_c = 400 + 100 = 500 "pF" $
  $ f_0 = 1 / (2 pi R C_T) = 1 / (2 pi dot 10^6 dot 500 dot 10^(-12)) = 318 "Hz" quad quad K_v = K / C_T = (1 "pC/"mu"m") / (500 "pF") = 2 "mV/"mu"m" $

  Met shuntcondensator en $R = 500 "M"Omega$:
  $ C_T = C_p + C_c + C_"sh" = 1000 "pF" $
  $ f_0 = 1 / (2 pi R C_T) = 1 / (2 pi dot 500 dot 10^6 dot 1000 dot 10^(-12)) = 0.32 "Hz" quad quad K_v = K / C_T = 1 "mV/"mu"m" $

  *Kerninzicht:* de daling van $f_0$ komt hier vooral van de $500$ keer grotere $R$ en maar voor een factor $2$ van $C_"sh"$. Die condensator halveert wel de gevoeligheid $K_v$, en $f_0$ blijft boven nul.
]

=== Ladingsversterker <sec:piezo-ladingsversterker>

De shuntcondensator verlaagt dus $f_0$, maar kost gevoeligheid. Ook de kabelcapaciteit $C_c$ blijft de meting beïnvloeden. Een *ladingsversterker* lost die twee problemen op (@fig:L13-ladingsversterker).

#grid(
  columns: (0.95fr, 1.35fr),
  gutter: 1em,
  align: horizon,
  [
    De opamp heeft een condensator $C_f$ in de terugkoppeling. Hij houdt zijn ingang op $V_"in" approx 0 "V"$ (virtuele ground). Over $C_p$ en $C_c$ staat dus geen spanning, waardoor ze geen lading opslaan. Alle lading $q$ gaat daarom via de inverterende ingang naar $C_f$. De uitgang hangt zo niet meer af van de kabel.
  ],
  figure(
    fig-canvas(length: 0.78cm, {
      import cetz.draw: *
      // Bovenste en onderste rail
      line((1.1, 1.7), (5.5, 1.7), stroke: 0.85pt + slate)
      line((1.1, 0.3), (4.6, 0.3), stroke: 0.85pt + slate)

      // 1. Stroombron dot(q)
      line((1.1, 1.7), (1.1, 1.32), stroke: 0.85pt + schoolRed)
      line((1.1, 0.68), (1.1, 0.3), stroke: 0.85pt + schoolRed)
      circle((1.1, 1.0), radius: 0.32, fill: white, stroke: 1.0pt + schoolRed)
      line((1.1, 0.78), (1.1, 1.22), mark: (end: "stealth", fill: schoolRed, scale: 0.45), stroke: 0.9pt + schoolRed)
      content((0.65, 1.0), anchor: "east", text(size: 8pt, fill: schoolRed)[$dot(q)$])

      // 2. Kristalcapaciteit C_p
      circle((2.4, 1.7), radius: 0.04, fill: slate, stroke: none)
      circle((2.4, 0.3), radius: 0.04, fill: slate, stroke: none)
      line((2.4, 1.7), (2.4, 1.1), stroke: 0.85pt + schoolBlue)
      line((2.4, 0.9), (2.4, 0.3), stroke: 0.85pt + schoolBlue)
      line((2.12, 1.1), (2.68, 1.1), stroke: 1.4pt + schoolBlue)
      line((2.12, 0.9), (2.68, 0.9), stroke: 1.4pt + schoolBlue)
      content((2.78, 1.0), anchor: "west", text(size: 7.5pt, fill: schoolBlue)[$C_p$])

      // 3. Kabelcapaciteit C_c
      circle((3.7, 1.7), radius: 0.04, fill: slate, stroke: none)
      circle((3.7, 0.3), radius: 0.04, fill: slate, stroke: none)
      line((3.7, 1.7), (3.7, 1.1), stroke: 0.85pt + schoolBlue)
      line((3.7, 0.9), (3.7, 0.3), stroke: 0.85pt + schoolBlue)
      line((3.42, 1.1), (3.98, 1.1), stroke: 1.4pt + schoolBlue)
      line((3.42, 0.9), (3.98, 0.9), stroke: 1.4pt + schoolBlue)
      content((4.08, 1.0), anchor: "west", text(size: 7.5pt, fill: schoolBlue)[$C_c$])

      // Ground onderaan links
      line((4.6, 0.3), (4.6, 0.05), stroke: 0.85pt + slate)
      line((4.38, 0.05), (4.82, 0.05), stroke: 0.9pt + slate)
      line((4.45, -0.04), (4.75, -0.04), stroke: 0.8pt + slate)
      line((4.52, -0.13), (4.68, -0.13), stroke: 0.7pt + slate)

      // Opamp
      line((5.5, 0.7), (5.5, 2.05), (6.85, 1.375), close: true, fill: schoolGreen.lighten(93%), stroke: 0.95pt + schoolGreen)
      content((5.74, 1.68), text(size: 8pt, fill: schoolGreen)[$-$])
      content((5.74, 1.05), text(size: 8pt, fill: schoolGreen)[$+$])

      // + ingang naar ground
      line((5.5, 1.05), (5.15, 1.05), (5.15, 0.72), stroke: 0.85pt + slate)
      line((4.95, 0.72), (5.35, 0.72), stroke: 0.9pt + slate)
      line((5.02, 0.63), (5.28, 0.63), stroke: 0.8pt + slate)
      line((5.09, 0.54), (5.21, 0.54), stroke: 0.7pt + slate)

      // Feedback condensator C_f en parallelle weerstand R_f
      circle((5.15, 1.7), radius: 0.045, fill: slate, stroke: none)
      line((5.15, 1.7), (5.15, 2.75), (6.05, 2.75), stroke: 0.85pt + schoolGreen)
      line((6.05, 2.47), (6.05, 3.03), stroke: 1.4pt + schoolGreen)
      line((6.27, 2.47), (6.27, 3.03), stroke: 1.4pt + schoolGreen)
      content((6.16, 2.25), text(size: 8pt, fill: schoolGreen)[$C_f$])
      line((6.27, 2.75), (7.2, 2.75), (7.2, 1.375), stroke: 0.85pt + schoolGreen)
      circle((7.2, 1.375), radius: 0.045, fill: slate, stroke: none)
      // R_f parallel aan C_f
      circle((5.5, 2.75), radius: 0.045, fill: slate, stroke: none)
      circle((6.85, 2.75), radius: 0.045, fill: slate, stroke: none)
      line((5.5, 2.75), (5.5, 3.55), (5.82, 3.55), (5.88, 3.69), (6.0, 3.41), (6.12, 3.69), (6.24, 3.41), (6.36, 3.69), (6.48, 3.41), (6.54, 3.55), (6.85, 3.55), (6.85, 2.75), stroke: 0.85pt + schoolGreen)
      content((6.18, 3.92), text(size: 8pt, fill: schoolGreen)[$R_f$])

      // Uitgang v_out
      line((6.85, 1.375), (7.75, 1.375), stroke: 0.85pt + slate)
      content((7.85, 1.375), anchor: "west", text(size: 8pt, weight: "bold", fill: schoolOrange)[$v_"out"$])

      // Pijl naar virtuele ground
      line((3.95, 2.85), (5.05, 1.82), mark: (end: "stealth", fill: schoolOrange, scale: 0.5), stroke: 0.9pt + schoolOrange)
      content((3.9, 3.05), anchor: "south", text(size: 7.5pt, fill: schoolOrange)[$0 "V"$ virtuele ground])
    }),
    caption: [Ladingsversterker: virtuele ground maakt $C_c$ onschadelijk],
    label: <fig:L13-ladingsversterker>,
  ),
)

#frm(
  "Ladingsversterker",
  $v_("out") = - q / C_f quad quad f_0 = 1 / (2 pi R_f C_f)$,
  [De uitgang hangt niet meer af van $C_p$ of $C_c$, en de ondergrens volgt uit $R_f$ en $C_f$.],
)

met:
- $v_("out")$ --- uitgangsspanning [V]
- $C_f$ --- feedback-condensator [F]
- $R_f$ --- weerstand parallel aan $C_f$ [$Omega$]

Parallel aan $C_f$ staat altijd een weerstand $R_f$. Zonder $R_f$ laadt de kleine DC-lekstroom van de opamp de condensator langzaam op, tot de uitgangsspanning haar maximum bereikt (verzadiging). Via $R_f$ lekt ook de meetlading weg, dus er blijft een hoogdoorlaatfilter met $f_0 = 1 \/ (2 pi R_f C_f)$. Je kan $f_0$ heel laag maken, maar een echt statische meting blijft onmogelijk.

#examenbox[Valkuil: een extra parallelle *shuntcapaciteit* verlaagt $f_0 = 1\/(2 pi R C_T)$, een parallelle *shuntweerstand* verhoogt $f_0$ net. Oefenvraag: zie @sec:ex-mc-accelerometers.]

=== Frequentiebereik en montage <sec:piezo-bereik>

Nu terug naar de accelerometer. Vul je $F = M a$ in bij $q = d F$, dan krijg je de lading.

#frm(
  "Lading van een piëzo-accelerometer",
  $q = d F = d M a$,
  [De lading is evenredig met de versnelling, maar alleen voor veranderende versnellingen.],
)

met:
- $q$, $d$ --- lading [C] en piëzo-elektrische constante [C/N]
- $M$, $a$ --- seismische massa [kg] en versnelling [m/s#super[2]]

Het kristal vormt zelf de veer van het massa-veersysteem. Omdat het kristal heel stijf is, ligt de natural frequency $f_n$ hoog. Het dempt bijna niet ($zeta approx 0.01$), waardoor de resonantiepiek scherp is.

Het bruikbare gebied heeft daardoor twee grenzen (@fig:L10-piezo-bereik). Onderaan lekt de lading weg onder $f_0$ (@sec:piezo-circuit). Bovenaan begint de resonantie, dus blijf je ruim onder $f_n$. Daartussen is de gevoeligheid vlak, bijvoorbeeld binnen $plus.minus 5 %$. Onder $1 "Hz"$ verstoren ook snelle temperatuurveranderingen het signaal.

#figure(
  image("assets/L10-piezo-bereik.png", width: 9.5cm),
  caption: [Frequentiebereik tussen $f_0$ en $f_n$],
  label: <fig:L10-piezo-bereik>,
)

De montage beïnvloedt de bovengrens. De bevestiging is een extra veer in serie met de sensor. Een slappe bevestiging verlaagt de totale stijfheid en dus ook de resonantiefrequentie $f_n$. Hoe stijver de montage, hoe breder het bruikbare frequentiebereik. Van slap naar stijf zijn de methodes: magneet, lijm of was, *quick-fit*-schroef en rechtstreekse montagebout (*stud mounting*).

=== IEPE-accelerometer <sec:piezo-iepe>

Een *IEPE-accelerometer* (Integrated Electronics Piezo-Electric, ook ICP genoemd, @fig:L10-iepe) heeft de versterker in de sensor zelf. Die zet de lading meteen om in een spanning met een lage uitgangsimpedantie. De kabelcapaciteit stoort dat signaal nauwelijks, dus lange kabels zijn mogelijk. De versterker heeft een constante-stroomvoeding van $2$ tot $10 "mA"$ nodig. Voeding en signaal delen dezelfde draad, dus er zijn maar *twee aansluitingen*. De ingebouwde elektronica beperkt de temperatuur tot $121 degree"C"$ (speciale uitvoeringen tot $175 degree"C"$). Het blijft een piëzo-sensor, dus hij meet *geen constante versnelling en geen zwaartekracht*.

#figure(
  image("assets/L10-iepe.png", width: 10.5cm),
  caption: [IEPE-sensor met ingebouwde versterker op één 2-draads kabel],
  label: <fig:L10-iepe>,
)

== Null-balance (servo) accelerometer <sec:servo>

Naast het deflection type bestaat er een tweede, uiterst nauwkeurige opbouw: de *servo-accelerometer*.

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *servo-accelerometer* laat de massa niet uitwijken (@fig:L10-servo). Een verplaatsingsopnemer detecteert de kleinste uitwijking, waarna een versterker een stroom door een spoel stuurt die de massa terugduwt naar haar nulstand. De spoel doet zo het werk van de veer (een *elektrische veer*). Hoe groter de versnelling, hoe meer stroom daarvoor nodig is. Die stroom is dus het meetsignaal.

    Omdat de massa op haar nulstand blijft, vervormt de veer bijna niet en tellen haar fouten nauwelijks mee. Voordelen zijn daardoor betere lineariteit, minder hysteresis, temperatuurstabiele elektrische demping, zelfcontrole en geschiktheid voor lage frequenties (bv. in vliegtuigen, onderzeeërs en ruimtevaartuigen).
  ],
  figure(
    image("assets/L10-servo.png", width: 95%),
    caption: [Servo-accelerometer met elektrische terugkoppeling],
    label: <fig:L10-servo>,
  ),
)

== Vergelijking van accelerometers <sec:acc-vergelijking>

De eigenschappen van alle accelerometertypes staan samengevat in de tabel hieronder (de piëzoresistieve en MEMS-varianten volgen in @ch:mems).

#table(
  columns: (auto, auto, 1fr, auto, 1fr),
  align: (left, center, left, left, left),
  table.header([*Type*], [*DC / $g$?*], [*Bandbreedte*], [*Voeding*], [*Opmerking*]),
  [Rekstrook / piëzoresistief], [ja], [laag tot middel ($< f_n \/ 5$)], [brugexcitatie], [eenvoudig],
  [Capacitief (incl. MEMS)], [ja], [DC tot enkele kHz], [AC / chipvoeding], [kleine massa, crashdetectie],
  [Piëzo-elektrisch / IEPE], [nee], [hoog ($f_0$ tot $< f_n$)], [geen (IEPE: constante stroom)], [hoge $f_n$, enkel dynamisch],
  [Servo (null-balance)], [ja], [DC tot laag/middel], [elektronica], [zeer nauwkeurig, lucht/ruimtevaart],
)

== Traagheidsnavigatie <sec:traagheidsnavigatie>

Een voertuig kan zijn positie volgen zonder punt buiten het voertuig. Dat heet *traagheidsnavigatie*. Absolute accelerometers (@sec:seismisch) meten de versnelling en gyroscopes (@sec:gyroscoop) de draaiing. Door te integreren volgen daaruit de oriëntatie, snelheid en positie. Er zijn twee opbouwen: *gimbaled* (@fig:L10-gimbal) en *strapdown* (@fig:L10-strapdown).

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
    caption: [Gimbaled: sensoren op een mechanisch frame],
    label: <fig:L10-gimbal>,
  ),
  figure(
    image("assets/L10-strapdown.png", width: 92%),
    caption: [Strapdown: gyro en accelerometer digitaal geïntegreerd],
    label: <fig:L10-strapdown>,
  ),
)

Meer oefenvragen over accelerometers staan in @ch:examenvragen.
