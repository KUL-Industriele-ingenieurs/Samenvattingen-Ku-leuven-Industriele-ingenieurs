#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/10.accel.pdf (slide 2-19) | Samenvatting DAQ p.40-44 | examenvragen 2016, 2017, 25-26, oefenvraag E19

= Accelerometers <ch:versnelling>

Een accelerometer meet de versnelling $a$ van een voorwerp, in [m/s$""^2$]. Een relatieve meting berekent die versnelling uit een positie- of snelheidssignaal. Een absolute meting gebruikt een seismische massa in de sensor zelf.

== Relatieve versnelling <sec:rel-versnelling>

Een relatieve versnelling $a$ volgt uit differentiatie van een snelheids- of positiesignaal. Versnelling is immers de mate waarin de snelheid verandert.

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

De genormaliseerde bewegingsvergelijking wordt dan:

$ 1 / omega_n^2 dot.double(x)_0 + (2 zeta) / omega_n dot(x)_0 + x_0 = 1 / omega_n^2 dot.double(x)_i $

Voor een sinusvormige versnelling $dot.double(x)_i$ met pulsatie $omega$ geeft dit de amplituderespons tussen relatieve uitwijking $x_0$ en versnelling $dot.double(x)_i$.

#frm(
  "Amplituderespons van de accelerometer",
  $(x_0 (omega)) / (dot.double(x)_i (omega)) = 1 / (omega_n^2 sqrt([1 - (omega / omega_n)^2]^2 + 4 zeta^2 (omega / omega_n)^2))$,
  [Ver onder $omega_n$ is de verhouding vlak en gelijk aan $1 \/ omega_n^2$.],
)

met:
- $x_0$ --- relatieve verplaatsing gemeten door de opnemer [m]
- $dot.double(x)_i$ --- versnelling van de behuizing [m/s#super[2]]
- $omega$ --- pulsatie van de versnelling [rad/s]

=== Twee werkingsgebieden <sec:seismisch-gebieden>

De amplituderespons kent twee nuttige werkingsgebieden rond de resonantie $omega_n$: ver onder $omega_n$ werkt de sensor als *accelerometer* ($omega << omega_n$), en ver erboven als *seismometer* ($omega >> omega_n$).

#figure(
  image("assets/L10-bode.png", width: 8.5cm),
  caption: [Amplituderespons met resonantie rond $omega_n$ en afnemende respons erboven (slide 10)],
  label: <fig:L10-bode>,
)

- *Ruim onder $omega_n$ ($omega << omega_n$, vuistregel $f <= f_n \/ 5$):* de wortel is ongeveer $1$, dus $x_0 approx dot.double(x)_i \/ omega_n^2$. Statisch geldt immers:
  $ M a = K_s x_0 arrow.r.double x_0 / a = M / K_s = 1 / omega_n^2 $
  Een slappere veer geeft dus een grotere gevoeligheid, maar verlaagt $omega_n$ en verkleint zo het bruikbare frequentiebereik.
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

De relatieve uitwijking $x_0$ van de seismische massa kan je met verschillende verplaatsingsopnemers meten: een potentiometer, (un)bonded rekstrookjes, een LVDT, een condensator of een piëzokristal. Hieronder staan eerst de rekstrook- en de capacitieve uitvoering; de piëzo-elektrische variant komt na de piëzo-elektrische theorie aan bod (@sec:piezo).

==== Rekstrook-accelerometer <sec:rekstrook-accelerometer>

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Bij *bonded rekstrookjes* hangt de seismische massa aan buigveren waarop vier rekstrookjes zijn gelijmd in een volledige Wheatstonebrug (@sec:brugtypes). Bij versnelling buigen de veren door, waardoor de weerstandsverandering een spanning geeft die evenredig is met $x_0$ en dus met de versnelling.
  ],
  figure(
    image("assets/L10-rekstrook.png", width: 95%),
    caption: [Seismische massa met rekstrookjes op de veer (slide 12)],
    label: <fig:L10-rekstrook>,
  ),
)

==== Capacitieve accelerometer <sec:capacitieve-accelerometer>

Bij een *capacitieve accelerometer* beweegt een spiraalvormig seismisch element tussen twee vaste elektroden (gescheiden door isolerende spacers), waardoor een differentiële condensator ontstaat (@ch:capacitief). Gaatjes in de bewegende massa laten lucht door en bepalen zo de demping: meer of grotere gaatjes geeft minder luchtdemping.

#figure(
  image("assets/L10-capacitief.png", width: 12.5cm),
  caption: [Capacitieve accelerometer: elektroden, spacers en seismisch element (slide 13)],
  label: <fig:L10-capacitief>,
)

== Piëzo-elektrische sensoren <sec:piezo>

Een piëzo-elektrische sensor zet een kracht $F$ om in elektrische lading $q$. Hetzelfde effect en vervangschema gelden voor de piëzo-elektrische accelerometer (verderop in deze sectie), krachtopnemer (@sec:force-piezo) en druksensor (@sec:druk-piezo).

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

Omdat het kristal zich mechanisch als een stijve veer gedraagt ($F = k x$), is de lading ook evenredig met de vervorming $x$: $q = K x$. De sensor is dus een *ladingsgenerator* (geen spanningsgenerator), omdat de spanning ook afhangt van de aangesloten capaciteiten.

=== Equivalent circuit <sec:piezo-circuit>

In het vervangschema staan de ladingsbron $q = K x$ (als stroombron $i_s = d q \/ d t$), de kristalcapaciteit $C_p$, de kabel- en ingangscapaciteit $C_c$ en de versterkerweerstand $R$ allemaal parallel. Omdat parallelle capaciteiten optellen, verdeelt dezelfde lading $q$ zich over de totale capaciteit $C_T$. Een langere kabel verhoogt $C_c$ en verlaagt dus de spanningsgevoeligheid $K_s$.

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

Bij frequentie nul is $v_o = 0$, dus de sensor meet *geen statische kracht of verplaatsing*. Een extra *shuntcapaciteit* $C_"sh"$ (parallel) vergroot $C_T$ en verlaagt $f_0$, ten koste van een lagere gevoeligheid $K_s$. Een parallelle *shuntweerstand* verkleint juist $R$ en verhoogt $f_0$. Een instrumentatieversterker (@sec:sc-inamp) verandert $R$ en $C_T$ niet en maakt statisch meten dus evenmin mogelijk.

#figure(
  image("assets/L13-piezo-hoogdoorlaat.png", width: 14.5cm),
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

Een shuntcondensator verlaagt $f_0$ dus wel, maar dat gaat ten koste van de spanningsgevoeligheid $K_s$ en de kabelcapaciteit $C_c$ blijft invloed hebben. Een *ladingsversterker* lost beide problemen op:

#grid(
  columns: (0.95fr, 1.35fr),
  gutter: 1em,
  align: horizon,
  [
    Een opamp met feedback-condensator $C_f$ houdt zijn ingang op $V_"in" approx 0 "V"$ (virtuele massa). Over $C_p$ en $C_c$ staat dus geen spanning, zodat alle lading $q$ naar $C_f$ stroomt en de uitgang onafhankelijk wordt van de kabel.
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

      // Massa onderaan links
      line((4.6, 0.3), (4.6, 0.05), stroke: 0.85pt + slate)
      line((4.38, 0.05), (4.82, 0.05), stroke: 0.9pt + slate)
      line((4.45, -0.04), (4.75, -0.04), stroke: 0.8pt + slate)
      line((4.52, -0.13), (4.68, -0.13), stroke: 0.7pt + slate)

      // Opamp
      line((5.5, 0.7), (5.5, 2.05), (6.85, 1.375), close: true, fill: schoolGreen.lighten(93%), stroke: 0.95pt + schoolGreen)
      content((5.74, 1.68), text(size: 8pt, fill: schoolGreen)[$-$])
      content((5.74, 1.05), text(size: 8pt, fill: schoolGreen)[$+$])

      // + ingang naar massa
      line((5.5, 1.05), (5.15, 1.05), (5.15, 0.72), stroke: 0.85pt + slate)
      line((4.95, 0.72), (5.35, 0.72), stroke: 0.9pt + slate)
      line((5.02, 0.63), (5.28, 0.63), stroke: 0.8pt + slate)
      line((5.09, 0.54), (5.21, 0.54), stroke: 0.7pt + slate)

      // Feedback condensator C_f
      circle((5.15, 1.7), radius: 0.045, fill: slate, stroke: none)
      line((5.15, 1.7), (5.15, 2.75), (6.05, 2.75), stroke: 0.85pt + schoolGreen)
      line((6.05, 2.47), (6.05, 3.03), stroke: 1.4pt + schoolGreen)
      line((6.27, 2.47), (6.27, 3.03), stroke: 1.4pt + schoolGreen)
      content((6.16, 3.3), text(size: 8pt, fill: schoolGreen)[$C_f$])
      line((6.27, 2.75), (7.2, 2.75), (7.2, 1.375), stroke: 0.85pt + schoolGreen)
      circle((7.2, 1.375), radius: 0.045, fill: slate, stroke: none)

      // Uitgang v_out
      line((6.85, 1.375), (7.75, 1.375), stroke: 0.85pt + slate)
      content((7.85, 1.375), anchor: "west", text(size: 8pt, weight: "bold", fill: schoolOrange)[$v_"out"$])

      // Pijl naar virtuele massa
      line((3.95, 2.85), (5.05, 1.82), mark: (end: "stealth", fill: schoolOrange, scale: 0.5), stroke: 0.9pt + schoolOrange)
      content((3.9, 3.05), anchor: "south", text(size: 7.5pt, fill: schoolOrange)[$0 "V"$ virtuele massa])
    }),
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

De weerstand $R_f$ blijft nodig om de ingang te definiëren. Daarom blijft ook hier een hoogdoorlaat over. De ladingsversterker kan de ondergrens sterk verlagen, maar een echt statische meting blijft onmogelijk. Een IEPE-accelerometer (zie hieronder, @sec:piezo-accelerometer) heeft een versterker al ingebouwd.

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

=== Piëzo-elektrische accelerometer <sec:piezo-accelerometer>

Bij een *piëzo-elektrische accelerometer* drukt de seismische massa $M$ bij versnelling $a$ met kracht $F = M a$ rechtstreeks op een piëzokristal. De sensor is passief en levert een groot signaal. Omdat het piëzokristal zelf fungeert als een zeer stijve veer met minimale interne demping, is de natural frequency $f_n$ hoog en blijft de demping zeer klein ($zeta approx 0.01$).

#frm(
  "Lading van een piëzo-accelerometer",
  $q = d F = d M a$,
  [De lading is evenredig met de versnelling, maar alleen voor veranderende versnellingen.],
)

met:
- $q$, $d$ --- lading [C] en piëzo-elektrische constante [C/N]
- $M$, $a$ --- seismische massa [kg] en versnelling [m/s#super[2]]

Het bruikbare gebied ligt tussen de hoogdoorlaat-ondergrens $f_0$ (@sec:piezo-circuit) en ruim onder de resonantie $f_n$ ($plus.minus 5 %$ nauwkeigheid). Onder $1 "Hz"$ verstoren ook temperatuurtransiënten het signaal. De bevestiging staat mechanisch als een extra veer in serie met de sensor, waardoor een minder stijve montage de totale stijfheid en dus ook $f_n$ verlaagt. Hoe stijver je de sensor monteert, hoe hoger $f_n$ en hoe breder het frequentiebereik: van laag naar hoog zijn dat magneet, lijm of was, *quick-fit*-schroef en rechtstreekse montagebout (*stud mounting*).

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
    Een *servo-accelerometer* houdt de massa op haar nulstand met een tegenwerkende spoelkracht (elektrische veer). Een verplaatsingsopnemer meet de uitwijking en een versterker stuurt de nodige tegenstroom door de spoel; die stroom is rechtstreeks evenredig met de versnelling.

    Voordelen zijn betere lineariteit, minder hysteresis, temperatuurstabiele elektrische demping, zelfcontrole en geschiktheid voor lage frequenties (bv. in vliegtuigen, onderzeeërs en ruimtevaartuigen).
  ],
  figure(
    image("assets/L10-servo.png", width: 95%),
    caption: [Servo-accelerometer met elektrische terugkoppeling (slide 18)],
    label: <fig:L10-servo>,
  ),
)

== Vergelijking van accelerometers <sec:acc-vergelijking>

Onderstaande tabel vat de belangrijkste eigenschappen van de besproken accelerometertypes samen.

#table(
  columns: (auto, auto, 1fr, auto, 1fr),
  align: (left, center, left, left, left),
  table.header([*Type*], [*DC / $g$?*], [*Bandbreedte*], [*Voeding*], [*Opmerking*]),
  [Rekstrook / piëzoresistief], [ja], [laag tot middel ($< f_n \/ 5$)], [brugexcitatie], [eenvoudig, robuust],
  [Capacitief (incl. MEMS)], [ja], [DC tot enkele kHz], [AC / chipvoeding], [kleine massa, crashdetectie],
  [Piëzo-elektrisch / IEPE], [nee], [hoog ($f_0$ tot $< f_n$)], [geen / 2-draads $I_c$], [hoge $f_n$, enkel dynamisch],
  [Servo (null-balance)], [ja], [DC tot laag/middel], [elektronica], [zeer nauwkeurig, lucht/ruimtevaart],
)

== Traagheidsnavigatie <sec:traagheidsnavigatie>

Omdat differentiëren bij relatieve metingen ruis sterk versterkt, gebruiken voertuigen in de praktijk *absolute* accelerometers (@sec:seismisch) samen met gyroscopes (@sec:gyroscoop). *Traagheidsnavigatie* integreert hun signalen om oriëntatie, snelheid en positie te volgen, en gebeurt op twee manieren.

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

Meer oefenvragen over accelerometers staan in @ch:examenvragen.
