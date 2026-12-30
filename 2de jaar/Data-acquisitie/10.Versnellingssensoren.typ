#import "../../school-template.typ": *

// BRON: Samenvatting DAQ p.40-44 | examenvragen 2016, 2017, 25-26, oefenvraag E19

= Accelerometers <ch:versnelling>

Een accelerometer meet de versnelling $a$ van een voorwerp, in m/s#super[2]. Je kan dat op twee manieren doen. Bij een *relatieve* meting meet je de positie of snelheid ten opzichte van een vast punt, en reken je daaruit de versnelling.

Bij een *absolute* meting zit er in de sensor zelf een beweeglijke massa, de *seismische massa*. Die massa blijft achter als de sensor versnelt, en die achterstand meet je zonder vast punt buiten de sensor.

== Relatieve versnelling <sec:rel-versnelling>

Je vindt de versnelling door een gemeten snelheid of positie af te leiden.

#frm(
  "Relatieve versnelling",
  $a = (d v) / (d t) = (d^2 x) / (d t^2)$,
  [Versnelling is de afgeleide van de snelheid, of de tweede afgeleide van de positie.],
)

met $a$ de versnelling [m/s#super[2]], $v$ de snelheid [m/s], $x$ de positie [m] en $t$ de tijd [s].

Ruis wisselt snel en heeft een hoge pulsatie $omega_"ruis"$ (@ch:snelheid). Afleiden vermenigvuldigt die ruis met $omega_"ruis"$, en twee keer afleiden met $omega_"ruis"^2$. Twee keer een positie afleiden werkt daarom bijna nooit (@fig:L10-ruis). Eén keer een snelheid afleiden lukt soms wel.

#figure(
  image("assets/L10-ruis.png", width: 14cm),
  caption: [1 % positieruis: bruikbare snelheid, sterk verstoorde versnelling],
  label: <fig:L10-ruis>,
)


== Seismische versnellingsmeter <sec:seismisch>

In een seismische versnellingsmeter hangt een massa $M$ aan een veer en demper in een behuizing (@fig:L10-seismisch). Versnelt de behuizing, dan blijft de massa door haar traagheid achter. De veer rekt uit tot de veerkracht groot genoeg is om de massa mee te versnellen. Hoe groter de versnelling, hoe groter dus de relatieve uitwijking $x_0$ tussen massa en behuizing.

De seismische versnellingsmeter meet trillingen, schokken en andere absolute bewegingen. Door het signaal te integreren vind je snelheid $v$ en positie $x$. Integreren versterkt geen ruis, maar een kleine offset groeit wel kwadratisch met de tijd aan tot drift (na 10 s weegt ze honderd keer zwaarder dan na 1 s).

Zonder externe referentie zoals GPS kan je dus maar korte tijd integreren: op een schip een tiental seconden, in een vliegtuig enkele minuten en in de ruimtevaart enkele uren. Let op: de massa maakt geen verschil tussen versnelling en zwaartekracht, omdat de zwaartekracht haar evengoed doet uitwijken.

Een *deflection type* meet die uitwijking, terwijl een *null-balance (servo) type* de massa terugduwt (@sec:servo).

=== Deflection type: bewegingsvergelijking <sec:seismisch-model>

De behuizing verplaatst over $x_i$ en de massa over $x_M$. De opnemer meet de relatieve uitwijking $x_0 = x_i - x_M$ (@fig:L10-seismisch). Op de massa werken enkel de veerkracht $K_s x_0$ en de dempingskracht $B (d x_0) / (d t)$. De wet van Newton geeft dus:
$ M (d^2 x_M) / (d t^2) = K_s x_0 + B (d x_0) / (d t) $
Vul $x_M = x_i - x_0$ in en zet alles met $x_0$ aan één kant:
$ M (d^2 x_0) / (d t^2) + B (d x_0) / (d t) + K_s x_0 = M (d^2 x_i) / (d t^2) $

#figure(
  image("assets/L10-seismisch.png", width: 10.5cm),
  caption: [Deflection-type accelerometer],
  label: <fig:L10-seismisch>,
)

De *natural frequency* $f_n$ is de frequentie waarmee de massa zonder demping vrij trilt. De bijhorende eigenpulsatie is $omega_n = 2 pi f_n$. De *damping ratio* $zeta$ zegt hoe sterk de demper dat natrillen afremt.

#frm(
  "Natural frequency en damping ratio",
  $omega_n = sqrt(K_s / M) quad f_n = 1 / (2 pi) sqrt(K_s / M) quad zeta = B / (2 sqrt(K_s M))$,
  [De natural frequency volgt uit veer en massa, de damping ratio ook uit de demper.],
)

met $omega_n$ en $f_n$ de eigenpulsatie [rad/s] en natural frequency [Hz], $K_s$ de veerconstante [N/m], $M$ de seismische massa [kg], $B$ de dempingsconstante [N/(m/s)] en $zeta$ de damping ratio [-].

Deel de bewegingsvergelijking door $K_s$ en gebruik $omega_n$ en $zeta$:
$ 1 / omega_n^2 (d^2 x_0) / (d t^2) + (2 zeta) / omega_n (d x_0) / (d t) + x_0 = 1 / omega_n^2 (d^2 x_i) / (d t^2) $
Trilt de behuizing sinusvormig met pulsatie $omega$, dan volgt daaruit de amplitude van $x_0$ per frequentie. Voor een vlakke meting moet de amplituderespons binnen het meetbereik constant blijven:

#frm(
  "Amplituderespons van de accelerometer",
  $(x_0 (omega)) / ((d^2 x_i \/ d t^2)(omega)) = 1 / (omega_n^2 sqrt([1 - (omega / omega_n)^2]^2 + 4 zeta^2 (omega / omega_n)^2))$,
  [Ver onder $omega_n$ is de verhouding vlak en gelijk aan $1 \/ omega_n^2$.],
)

met $x_0$ de relatieve verplaatsing gemeten door de opnemer [m], $d^2 x_i \/ d t^2$ de versnelling van de behuizing [m/s#super[2]] en $omega$ de pulsatie van de versnelling [rad/s].


=== Wat de sensor meet hangt af van de frequentie <sec:seismisch-gebieden>

Het gedrag hangt af van de frequentie ten opzichte van $omega_n$ (@fig:L10-bode):

#figure(
  image("assets/L10-bode.png", width: 10cm),
  caption: [Amplituderespons: accelerometer (1), resonantie (2) en seismometer (3)],
  label: <fig:L10-bode>,
)

*Ver onder $omega_n$ ($omega << omega_n$, gebied 1): accelerometer.* De trilling is traag, dus volgt de massa de behuizing en levert de veer de versnelling $a = (K_s \/ M) x_0$. De uitwijking $x_0 = a \/ omega_n^2$ is daarom evenredig met $a$, met als vuistregel tot $f_n \/ 5$. Een slappere veer verhoogt de gevoeligheid maar verlaagt $omega_n$, waardoor het bereik krimpt. Voor snelle trillingen houd je ook de massa $M$ klein (enkele grammen). Onder een constante versnelling (zoals de zwaartekracht $g$) is de veer bovendien al vervormd, wat het bruikbare meetbereik nog verder verkleint.

*Rond $omega_n$ (gebied 2): resonantie.* De massa wijkt veel verder uit, waardoor de meting niet meer klopt. Hoe kleiner $zeta$, hoe hoger deze piek.

*Ver boven $omega_n$ ($omega >> omega_n$, gebied 3): seismometer.* De behuizing trilt te snel voor de massa, dus blijft de massa stilstaan ($x_M approx 0$) en meet $x_0 approx x_i$ de verplaatsing. Boven $omega_n$ blijft $x_0$ constant, terwijl de versnelling groeit met $omega^2$. Daardoor daalt de curve in @fig:L10-bode met $1 \/ omega^2$.

=== Opnemers voor de verplaatsing <sec:seismisch-opnemers>

Je meet $x_0$ met een potentiometer, rekstrookjes, LVDT, condensator of piëzokristal (@sec:piezo-accelerometer).

==== Rekstrook-accelerometer <sec:rekstrook-accelerometer>

De seismische massa hangt aan twee buigveren met vier gelijmde (*bonded*) rekstrookjes in een volledige Wheatstonebrug (@fig:L10-rekstrook, @sec:brugtypes). Bij een versnelling buigen de veren door en rekken de strookjes mee, waardoor hun weerstand verandert. De brug levert zo een spanning evenredig met $x_0$ en dus met de versnelling.

#figure(
  image("assets/L10-rekstrook.png", width: 7.5cm),
  caption: [Rekstrook-accelerometer],
  label: <fig:L10-rekstrook>,
)

==== Capacitieve accelerometer <sec:capacitieve-accelerometer>

Hier is de seismische massa een plaatje met spiraalvormige veren, tussen twee vaste elektroden (@fig:L10-capacitief). Het plaatje vormt met elke elektrode een condensator. Beweegt het, dan stijgt de ene capaciteit en daalt de andere: een differentiële condensator (@ch:capacitief). De lucht tussen de platen stroomt door gaatjes in de massa en dempt zo de beweging. Meer gaatjes geven dus minder demping.

#figure(
  image("assets/L10-capacitief.png", width: 12.5cm),
  caption: [Capacitieve accelerometer],
  label: <fig:L10-capacitief>,
)

== Piëzo-elektrische accelerometer <sec:piezo-accelerometer>

Hier drukt de seismische massa $M$ bij versnelling met kracht $F = M a$ op een piëzokristal, dat dan lading afgeeft. De sensor is *passief* (geen excitatie) en levert een groot signaal.

Dit geldt ook voor piëzo-elektrische krachtopnemers (@sec:force-piezo) en druksensoren (@sec:druk-piezo).

=== Piëzo-elektrisch effect <sec:piezo-effect>

Een piëzo-elektrisch kristal geeft lading $q$ af bij vervorming, en vervormt omgekeerd onder spanning. Onder kracht $F_x$ verschuiven de atomen in kwarts ($"SiO"_2$), waardoor lading ontstaat (@fig:L13-kwarts-atomen). Twee elektroden vangen die lading op en vormen een condensator met capaciteit $C = epsilon_p A \/ t$ (@fig:L13-piezo-laag en @fig:L13-piezo-ladingen).

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L13-kwarts-atomen.png", width: 90%),
    caption: [Kwartskristal: rust (a), druk (b) en trek (c)],
    label: <fig:L13-kwarts-atomen>,
  ),
  figure(
    image("assets/L13-piezo-laag.png", width: 92%),
    caption: [Piëzokristal als condensator],
    label: <fig:L13-piezo-laag>,
  ),
)

#frm(
  "Lading van een piëzo-elektrisch kristal",
  $q = d F quad quad e = q / C = (d F t) / (epsilon_p A)$,
  [De lading is evenredig met de kracht. Voor een verplaatsingssensor schrijft men $q = K x$.],
)

met $q$ de lading [C], $e$ de spanning over het kristal [V], $C$ de capaciteit van het kristal [F], $d$ de piëzo-elektrische constante [C/N] ($2.3 "pC/N"$ voor kwarts, $140 "pC/N"$ voor bariumtitanaat), $F$ de kracht [N], $x$ de verplaatsing [m], $K$ de ladingsgevoeligheid [C/m], $t$ de dikte [m], $A$ het elektrodeoppervlak [m#super[2]] en $epsilon_p$ de permittiviteit [F/m] van het kristal.

Het kristal gedraagt zich als een heel stijve veer ($F = k x$), dus is de lading ook evenredig met de vervorming $x$. Het kristal bepaalt alleen de lading $q = K x$ (met ladingsgevoeligheid $K$). De spanning $e = q \/ C$ hangt af van alle aangesloten capaciteiten. Daarom is de sensor een *ladingsgenerator*, geen spannings- of stroomgenerator (@fig:L13-piezo-ladingen).

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    // Bovenste elektrode (+ lading)
    rect((1.6, 2.05), (5.2, 2.3), fill: schoolRed.lighten(78%), stroke: 0.9pt + schoolRed)
    // Piëzokristal laag (dikte t, oppervlak A)
    rect((1.6, 1.15), (5.2, 2.05), fill: schoolGray.lighten(60%), stroke: 0.9pt + slate)
    // Onderste elektrode (- lading)
    rect((1.6, 0.9), (5.2, 1.15), fill: schoolBlue.lighten(78%), stroke: 0.9pt + schoolBlue)

    // Ladingen op boven- en onderelektrode
    for x in (2.2, 2.9, 3.6, 4.3) {
      content((x, 2.175), text(size: 7.5pt, weight: "bold", fill: schoolRed)[$+$])
      content((x, 1.025), text(size: 7.5pt, weight: "bold", fill: schoolBlue)[$-$])
    }

    // Krachtpijlen F (druk van boven en reactie van onder)
    line((3.4, 3.1), (3.4, 2.42), mark: (end: "stealth", fill: schoolOrange, scale: 0.5), stroke: 1.1pt + schoolOrange)
    content((3.85, 2.82), anchor: "west", text(size: 8.5pt, fill: schoolOrange)[$F$])
    line((3.4, 0.1), (3.4, 0.78), mark: (end: "stealth", fill: schoolOrange, scale: 0.5), stroke: 1.1pt + schoolOrange)
    content((3.85, 0.4), anchor: "west", text(size: 8.5pt, fill: schoolOrange)[$F$])

    // Labels lagen en dikte t
    content((3.4, 1.6), text(size: 7.5pt, fill: slate)[piëzokristal ($epsilon_p$, $A$)])
    line((5.65, 1.15), (5.65, 2.05), mark: (start: "stealth", end: "stealth", fill: slate, scale: 0.35), stroke: 0.7pt + slate)
    content((6.05, 1.6), anchor: "west", text(size: 8.5pt, fill: slate)[$t$])

    // Aansluitdraden en klemmen links
    line((1.6, 2.175), (0.63, 2.175), stroke: 0.9pt + slate)
    line((1.6, 1.025), (0.63, 1.025), stroke: 0.9pt + slate)
    circle((0.55, 2.175), radius: 0.08, fill: white, stroke: 0.9pt + slate)
    circle((0.55, 1.025), radius: 0.08, fill: white, stroke: 0.9pt + slate)
    content((0.02, 2.175), anchor: "east", text(size: 9pt, weight: "bold", fill: schoolRed)[$+$])
    content((0.02, 1.025), anchor: "east", text(size: 9pt, weight: "bold", fill: schoolBlue)[$-$])
    content((0.08, 1.6), anchor: "east", text(size: 9pt, weight: "bold", fill: schoolOrange)[$e$])
  }),
  caption: [Ladingen $+$, $-$ en spanning $e$ over de elektroden van het piëzokristal],
  label: <fig:L13-piezo-ladingen>,
)

=== Equivalent circuit <sec:piezo-circuit>

Je sluit het kristal via een kabel aan op een versterker. Omdat een veranderende lading een stroom is, modelleer je het kristal als een stroombron $i_s = d q \/ d t$. In het vervangschema (@fig:L13-piezo-circuit) staan vier elementen parallel:
- *Stroombron* $i_s = d q \/ d t$
- *Kristalcapaciteit* $C_p$
- *Kabel- en ingangscapaciteit* $C_c$
- *Ingangsweerstand* $R$ van de versterker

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
  caption: [Vervangschema van een piëzo-elektrische sensor],
  label: <fig:L13-piezo-circuit>,
)

#frm(
  "Gevoeligheid van een piëzo-elektrische sensor",
  $C_T = C_p + C_c quad quad v_o = q / C_T quad quad K_v = K / C_T$,
  [Hoe groter de totale capaciteit $C_T$, hoe kleiner de uitgangsspanning bij dezelfde lading.],
)

met $v_o$ de uitgangsspanning [V], $C_p$ de kristalcapaciteit [F], $C_c$ de kabel- en ingangscapaciteit [F], $C_T$ de totale capaciteit [F], $K$ de ladingsgevoeligheid [C/m] en $K_v$ de spanningsgevoeligheid [V/m].

De lading lekt weg via de ingangsweerstand $R$. De stroom van het kristal splitst zich dus over $C_T$ en $R$:
$ K dot(x) = C_T dot(v)_o + v_o / R $
In het frequentiedomein wordt dat:
$ v_o / x (j omega) = K_v (j omega R C_T) / (1 + j omega R C_T) $
Dat is een *hoogdoorlaatfilter*, dat trage signalen verzwakt en snelle signalen doorlaat (@fig:L13-piezo-hoogdoorlaat).

#frm(
  "Ondergrens van een piëzo-elektrische sensor",
  $f_0 = 1 / (2 pi R C_T)$,
  [Onder $f_0$ lekt de lading sneller weg via $R$ dan het kristal ze opbouwt.],
)

met $f_0$ de ondergrens (afsnijfrequentie) [Hz] en $R$ de ingangsweerstand van de versterker [$Omega$].

Bij frequentie nul is $v_o = 0$, dus meet de sensor *geen statische kracht, verplaatsing of versnelling*. Voor trage signalen wil je het product $R C_T$ zo groot mogelijk:
- *Shuntcapaciteit $C_"sh"$ parallel:* vergroot $C_T$ en verlaagt $f_0$, maar verlaagt ook de gevoeligheid $K_v$.
- *Shuntweerstand parallel:* verkleint de totale weerstand en *verhoogt* $f_0$ juist.
- *Instrumentatieversterker (@sec:sc-inamp):* verandert niets aan het lekpad via $R$ (statisch meten blijft onmogelijk).

#figure(
  image("assets/L13-piezo-hoogdoorlaat.png", width: 14.5cm),
  caption: [Spanningsgevoeligheid $|K_v|$ (als $|K_s|$ op de as) tegen frequentie],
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

Een *ladingsversterker* vermijdt het verlies door $C_c$ (@fig:L13-ladingsversterker).

#grid(
  columns: (0.95fr, 1.35fr),
  gutter: 1em,
  align: horizon,
  [
    De opamp heeft een condensator $C_f$ in de terugkoppeling en houdt zijn ingangsspanning $V_"in" approx 0 "V"$ (virtuele ground). Over $C_p$ en $C_c$ staat dus geen spanning, waardoor ze geen lading opslaan. Alle lading $q$ gaat naar $C_f$, zodat de uitgang niet meer afhangt van de kabel.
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

met $v_("out")$ de uitgangsspanning [V], $C_f$ de feedback-condensator [F] en $R_f$ de weerstand parallel aan $C_f$ [$Omega$].

Met $q = K x$ is de gevoeligheid $K \/ C_f$, onafhankelijk van $C_c$.

Parallel aan $C_f$ staat altijd een weerstand $R_f$, anders laadt de lekstroom van de opamp $C_f$ op tot verzadiging. Via $R_f$ lekt ook de meetlading weg, dus blijft er een hoogdoorlaatfilter met $f_0 = 1 \/ (2 pi R_f C_f)$. Echt statisch meten blijft dus onmogelijk.

=== Frequentiebereik <sec:piezo-bereik>

Bij een piëzo-accelerometer drukt de seismische massa $M$ met kracht $F = M a$ op het kristal.

#frm(
  "Lading van een piëzo-accelerometer",
  $q = d F = d M a$,
  [De lading is evenredig met de versnelling, maar alleen voor veranderende versnellingen.],
)

met $q$ de lading [C], $d$ de piëzo-elektrische constante [C/N], $M$ de seismische massa [kg] en $a$ de versnelling [m/s#super[2]].

Het stijve kristal vormt zelf de veer, dus ligt $f_n$ hoog. Omdat het bijna niet dempt ($zeta approx 0.01$), is de resonantiepiek scherp.

Het bruikbare gebied heeft daardoor twee grenzen (@fig:L10-piezo-bereik):
- *Ondergrens ($f_0$):* onder $f_0$ lekt de lading weg (@sec:piezo-circuit).
- *Bovengrens (ruim onder $f_n$):* resonantiepiek verstoort de meting.

Daartussen is de gevoeligheid vlak, bijvoorbeeld binnen $plus.minus 5 %$. Op een datasheet herken je een piëzo-sensor meteen aan de niet-nul ondergrens in frequentie, want andere sensoren meten vanaf $0 "Hz"$. Een kale piëzo heeft gevoeligheid in pC/g en vraagt een ladingsversterker, terwijl een IEPE-sensor een spanning in mV/g geeft.

#figure(
  image("assets/L10-piezo-bereik.png", width: 9.5cm),
  caption: [Frequentiebereik tussen $f_0$ en $f_n$],
  label: <fig:L10-piezo-bereik>,
)

Onder $1 "Hz"$ verstoren ook temperatuurveranderingen het signaal.

De *montage* bepaalt mee de bovengrens, want de bevestiging is een extra veer in serie met de sensor. Een slappe bevestiging verlaagt de totale stijfheid en dus $f_n$. Van slap naar stijf zijn de methodes: magneet, lijm of was, *quick-fit*-schroef en een rechtstreekse bout (*stud mounting*, @fig:L10-montage-frequentie).

#figure(
  image("assets/L10-montage-frequentie.png", width: 9.5cm),
  caption: [Invloed van de montagestijfheid op de resonantiefrequentie $f_n$ van een piëzo-accelerometer],
  label: <fig:L10-montage-frequentie>,
)

Let ook op de schoklimiet: bij te grote krachten breekt of vervormt het kristal blijvend.

=== IEPE-accelerometer <sec:piezo-iepe>

Een *IEPE-accelerometer* (Integrated Electronics Piezo-Electric, ook *ICP*) heeft een ingebouwde versterker (@fig:L10-iepe). Die zet lading om in spanning met lage uitgangsimpedantie, zodat kabelcapaciteit niet meer stoort.

De versterker heeft een externe voeding nodig: een DC-voedingsspanning met een constante-stroombron van $2$ tot $20 "mA"$. Voeding en AC-signaal delen één draad en worden gescheiden met een ontkoppelcondensator, dus zijn er maar *twee aansluitingen*. De elektronica beperkt de temperatuur tot $121 degree"C"$, of bij speciale uitvoeringen tot $175 degree"C"$. Omdat het een piëzo-sensor blijft, meet hij *geen constante versnelling en geen zwaartekracht*.

#figure(
  image("assets/L10-iepe.png", width: 10.5cm),
  caption: [IEPE-accelerometer op een 2-draads kabel],
  label: <fig:L10-iepe>,
)

== Null-balance (servo) accelerometer <sec:servo>

Een *servo-accelerometer* (of *force-balance accelerometer*) houdt de seismische massa op haar nulstand via een gesloten regelkring (@fig:L10-servo-detail). De kringloop verloopt in vier stappen:
+ Als de behuizing versnelt met $a$, blijft de massa $M$ door haar traagheid even achter en verplaatst ze zich over $x_0$ ten opzichte van de behuizing.
+ De *positiesensor* (*relative displacement sensor*) meet die kleine uitwijking $x_0$.
+ De *versterker* zet dat signaal om in een stroom $i$ door een *spoel* in het veld $B$ van een permanente magneet.
+ Die stroom wekt een lorentzkracht $F = B l i N$ op die de massa terugduwt naar haar nulstand, zodat de spoel werkt als een *elektrische veer*.

In evenwicht is die terugduwkracht even groot als de traagheidskracht op de massa. Daardoor is de stroom $i$ rechtstreeks evenredig met de versnelling $a$:

#frm(
  "Krachtenevenwicht in een servo-accelerometer",
  $F = B l i N = M a \ i = (M / (B l N)) a$,
  [Omdat de spoelstroom de massa op haar nulstand houdt, is $i$ evenredig met de versnelling $a$.],
)

met $F$ de lorentzkracht van de spoel op de massa [N], $B$ de magnetische inductie van de permanente magneet [T], $l$ de lengte van één winding in het magneetveld [m], $i$ de terugkoppelstroom door de spoel [A] en $N$ het aantal windingen [-].

Omdat de massa praktisch op haar nulstand blijft, vervormt de mechanische veer bijna niet en vallen veerfouten weg. Verwar $F = B l i N$ niet met de inductiewet $e = -N (d Phi) / (d t)$ (@sec:vr-sensor): die geldt bij veranderende flux door een spoel, terwijl de terugkoppeling hier de massa bijna stilhoudt en je de *stroom* $i$ voor het krachtenevenwicht meet. Via een aparte *calibration enable*-ingang stuur je bovendien een gekende teststroom door de spoel om de massa kunstmatig te verplaatsen en de sensorrespons te testen zonder echte versnelling.

#figure(
  fig-canvas(length: 0.95cm, {
    import cetz.draw: *
    // Behuizing en bodemplaat
    rect((1.4, 0.7), (11.8, 6.2), fill: white, stroke: 1.6pt + slate)
    rect((1.0, 0.35), (12.2, 0.7), fill: schoolGray.lighten(60%), stroke: 1.0pt + slate)
    content((6.6, 6.58), text(size: 8.5pt, fill: slate)[behuizing])

    // Versnelling a (buiten links)
    line((0.55, 2.3), (0.55, 4.6), mark: (end: "stealth", fill: schoolRed, scale: 0.6), stroke: 1.5pt + schoolRed)
    content((0.55, 5.05), text(size: 9.5pt, weight: "bold", fill: schoolRed)[$a$])

    // Seismische massa M
    rect((2.5, 3.65), (6.5, 4.8), fill: schoolGray.lighten(45%), stroke: 1.2pt + slate)
    content((4.5, 4.225), text(size: 9pt, weight: "bold", fill: slate)[massa $M$])

    // Lorentzkracht F omhoog op de massa
    line((4.5, 4.9), (4.5, 5.85), mark: (end: "stealth", fill: schoolBlue, scale: 0.55), stroke: 1.5pt + schoolBlue)
    content((4.9, 5.38), anchor: "west", text(size: 8.5pt, weight: "bold", fill: schoolBlue)[$F = B l i N$])

    // Mechanische veer (verticaal tussen bodem en massa)
    line((3.0, 0.7), (3.0, 1.3), (2.78, 1.48), (3.22, 1.78), (2.78, 2.08), (3.22, 2.38), (2.78, 2.68), (3.22, 2.98), (3.0, 3.12), (3.0, 3.65), stroke: 1.0pt + slate)
    content((2.4, 2.15), anchor: "east", text(size: 8pt, fill: slate)[veer])

    // Verbindingsstang van massa naar spoeldrager
    line((5.1, 3.65), (5.1, 2.55), stroke: 1.3pt + slate)

    // Permanente magneet (vast op de bodem van de behuizing)
    rect((3.82, 0.7), (6.38, 1.05), fill: schoolGray.lighten(40%), stroke: 0.9pt + slate)
    rect((3.82, 1.05), (4.20, 2.35), fill: schoolBlue.lighten(82%), stroke: 0.9pt + schoolBlue)
    content((4.01, 1.7), text(size: 7.5pt, weight: "bold", fill: schoolBlue)[S])
    rect((4.72, 1.05), (5.48, 2.35), fill: schoolRed.lighten(82%), stroke: 0.9pt + schoolRed)
    content((5.1, 1.92), text(size: 8pt, weight: "bold", fill: schoolRed)[N])
    rect((6.00, 1.05), (6.38, 2.35), fill: schoolBlue.lighten(82%), stroke: 0.9pt + schoolBlue)
    content((6.19, 1.7), text(size: 7.5pt, weight: "bold", fill: schoolBlue)[S])

    // Veldlijnen B van N naar S
    line((4.68, 1.32), (4.25, 1.32), mark: (end: "stealth", fill: schoolGreen, scale: 0.35), stroke: 0.8pt + schoolGreen)
    line((5.52, 1.32), (5.95, 1.32), mark: (end: "stealth", fill: schoolGreen, scale: 0.35), stroke: 0.8pt + schoolGreen)
    content((5.1, 1.32), text(size: 7.5pt, weight: "bold", fill: schoolGreen)[$B$])

    // Label magneet onder bodemplaat
    line((5.1, 0.7), (5.1, 0.08), stroke: 0.6pt + slate)
    content((5.1, -0.15), text(size: 8pt, fill: slate)[magneet])

    // Spoel in de luchtspleten (doorsnede + voorste windingen)
    line((4.46, 2.35), (4.46, 2.55), (5.74, 2.55), (5.74, 2.35), stroke: 1.0pt + schoolOrange)
    rect((4.33, 1.65), (4.59, 2.35), fill: schoolOrange.lighten(80%), stroke: 0.9pt + schoolOrange)
    circle((4.46, 2.0), radius: 0.09, fill: white, stroke: 0.7pt + schoolOrange)
    line((4.4, 1.94), (4.52, 2.06), stroke: 0.7pt + schoolOrange)
    line((4.4, 2.06), (4.52, 1.94), stroke: 0.7pt + schoolOrange)

    rect((5.61, 1.65), (5.87, 2.35), fill: schoolOrange.lighten(80%), stroke: 0.9pt + schoolOrange)
    circle((5.74, 2.0), radius: 0.09, fill: white, stroke: 0.7pt + schoolOrange)
    circle((5.74, 2.0), radius: 0.03, fill: schoolOrange, stroke: none)

    // Label spoel met kort aanwijslijntje
    line((4.35, 2.86), (4.46, 2.58), stroke: 0.6pt + schoolOrange)
    content((4.15, 3.08), text(size: 8pt, fill: schoolOrange)[spoel])

    // Positiesensor rechts van de massa
    rect((7.5, 3.65), (9.8, 4.8), fill: schoolBlue.lighten(92%), stroke: 1.0pt + schoolBlue)
    content((8.65, 4.225), text(size: 8pt, fill: schoolBlue)[positie-\ sensor])
    line((6.5, 4.225), (7.5, 4.225), stroke: (paint: slate, dash: "dashed", thickness: 0.8pt))
    content((7.0, 4.65), text(size: 8pt, fill: slate)[$x_0$])

    // Signaal van positiesensor naar versterker
    line((8.65, 3.65), (8.65, 2.48), mark: (end: "stealth", fill: slate, scale: 0.45), stroke: 1.0pt + slate)

    // Versterker (driehoek naar links gericht)
    line((9.5, 1.45), (9.5, 2.85), (7.9, 2.15), close: true, fill: schoolGreen.lighten(92%), stroke: 1.0pt + schoolGreen)
    content((9.9, 2.15), anchor: "west", text(size: 8pt, fill: schoolGreen)[versterker])

    // Terugkoppeldraden van versterker naar spoel (boven de magneetpolen)
    line((7.9, 2.30), (6.65, 2.30), (6.65, 2.68), (5.74, 2.68), (5.74, 2.35), stroke: 0.95pt + schoolOrange)
    line((7.9, 2.00), (6.85, 2.00), (6.85, 2.46), (5.84, 2.46), (5.84, 2.35), stroke: 0.95pt + schoolOrange)
    line((7.55, 2.52), (6.95, 2.52), mark: (end: "stealth", fill: schoolOrange, scale: 0.45), stroke: 1.0pt + schoolOrange)
    content((7.25, 2.88), text(size: 8.5pt, weight: "bold", fill: schoolOrange)[$i$])
  }),
  caption: [Werking van de servo-accelerometer (kruis: stroom $i$ in het blad, stip: stroom $i$ uit het blad)],
  label: <fig:L10-servo-detail>,
)

*Voordelen:*
- *Nauwkeurigheid:* betere lineariteit en minder hysteresis.
- *Elektrische demping:* temperatuurstabiel en zelfcontrole mogelijk.
- *Lage frequenties:* geschikt voor vliegtuigen, onderzeeërs en ruimtevaart.

*Nadelen:*
- *Kostprijs:* duurder (1500 tot 5000 euro, bv. GEOfba200).

== Vergelijking van accelerometers <sec:acc-vergelijking>

De piëzoresistieve en MEMS-varianten volgen in @ch:mems.

#table(
  columns: (auto, auto, 1fr, auto, 1fr),
  align: (left, center, left, left, left),
  table.header([*Type*], [*DC / $g$?*], [*Bandbreedte*], [*Voeding*], [*Opmerking*]),
  [Rekstrook / piëzoresistief], [ja], [laag tot middel ($< f_n \/ 5$)], [brugexcitatie], [eenvoudig],
  [Capacitief (incl. MEMS)], [ja], [DC tot enkele kHz], [AC / chipvoeding], [kleine massa, crashdetectie],
  [Piëzo-elektrisch / IEPE], [nee], [hoog ($f_0$ tot $< f_n$)], [geen (IEPE: constante stroom)], [hoge $f_n$, enkel dynamisch],
  [Servo (null-balance)], [ja], [DC tot laag/middel], [elektronica], [zeer nauwkeurig, lucht/ruimtevaart],
)

Op datasheets staat de ruisdichtheid in $g \/ sqrt("Hz")$ omdat witte ruis op elke frequentie evenveel vermogen heeft (een constante vermogensdichtheid in $g^2 \/ "Hz"$). Om de ruis in versnellingseenheden te vinden, vermenigvuldig je die waarde met de wortel van je filterbandbreedte (bij $100 "Hz"$ dus met factor $10$).

Je herkent het sensortype aan een paar vaste aanwijzingen op de datasheet. Een niet-nul ondergrens in frequentie en strenge kabelvoorschriften wijzen op een piëzo-sensor. Een kale piëzo haalt een ruimer temperatuurbereik dan een capacitieve sensor. Capacitieve types meten vanaf $0 "Hz"$ maar hebben een beperkter temperatuurbereik, terwijl rekstrooksensoren weerstandswaarden op de datasheet vermelden.

== Traagheidsnavigatie <sec:traagheidsnavigatie>

*Traagheidsnavigatie* volgt de positie van een voertuig zonder vast punt erbuiten. Absolute accelerometers (@sec:seismisch) meten de versnelling en gyroscopes (@sec:gyroscoop) de draaiing. Door te integreren volgen daaruit de oriëntatie, snelheid en positie. Dat kan *gimbaled* (@fig:L10-gimbal) of *strapdown* (@fig:L10-strapdown).

*Gimbaled* (sensoren op een gestabiliseerd mechanisch frame, @fig:L10-gimbal) houdt de sensoren fysiek horizontaal, zodat je rechtstreeks uitleest.

*Voordelen:*
- *Directe uitlezing:* stabiele meting zonder zware omrekening

*Nadelen:*
- *Mechaniek:* zwaar, duur en slijtagegevoelig

*Strapdown* (sensoren vast op het voertuig, @fig:L10-strapdown) vervangt het frame door digitale verwerking.

*Voordelen:*
- *Bouw:* licht, goedkoop en geen bewegende delen

*Nadelen:*
- *Rekenkracht:* krachtige processor nodig voor oriëntatie en zwaartekracht
- *Drift:* fouten lopen op door integratie

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L10-gimbal.png", width: 92%),
    caption: [Gimbaled opbouw],
    label: <fig:L10-gimbal>,
  ),
  figure(
    image("assets/L10-strapdown.png", width: 92%),
    caption: [Strapdown: gyro en accelerometer digitaal geïntegreerd],
    label: <fig:L10-strapdown>,
  ),
)

Meer oefenvragen over accelerometers staan in @ch:examenvragen.
