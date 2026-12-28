#import "../../school-template.typ": *

// BRON: Samenvatting DAQ p.40-44 | examenvragen 2016, 2017, 25-26, oefenvraag E19

= Accelerometers <ch:versnelling>

Een accelerometer meet de versnelling $a$ van een voorwerp, in m/s#super[2]. Je kan dat op twee manieren doen. Bij een *relatieve* meting meet je de positie of snelheid ten opzichte van een vast punt, en reken je daaruit de versnelling. Bij een *absolute* meting zit er in de sensor zelf een beweeglijke massa, de *seismische massa*. Die massa blijft achter als de sensor versnelt, en die achterstand meet je. Je hebt dan geen vast punt buiten de sensor nodig.

== Relatieve versnelling <sec:rel-versnelling>

Je vindt de versnelling door een gemeten snelheid of positie af te leiden.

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

Ruis wisselt snel en heeft een hoge pulsatie $omega_"ruis"$ (@ch:snelheid). Afleiden vermenigvuldigt die ruis met $omega_"ruis"$, en twee keer afleiden met $omega_"ruis"^2$. Twee keer een positie afleiden werkt daarom bijna nooit (@fig:L10-ruis). Eén keer een snelheid afleiden lukt soms wel.

#figure(
  image("assets/L10-ruis.png", width: 9.5cm),
  caption: [1 % positieruis: bruikbare snelheid, sterk verstoorde versnelling],
  label: <fig:L10-ruis>,
)


== Seismische versnellingsmeter <sec:seismisch>

In een seismische versnellingsmeter hangt een massa $M$ aan een veer en demper in een behuizing (@fig:L10-seismisch). Versnelt de behuizing, dan blijft de massa door haar traagheid achter. De veer rekt uit tot de veerkracht groot genoeg is om de massa mee te versnellen. Hoe groter de versnelling, hoe groter dus de relatieve uitwijking $x_0$ tussen massa en behuizing.

De seismische versnellingsmeter meet trillingen, schokken en andere absolute bewegingen. Door het signaal te integreren vind je snelheid $v$ en positie $x$. Integreren versterkt geen ruis, maar een kleine offset groeit wel snel aan tot drift. Zonder externe referentie zoals GPS kan je dus maar korte tijd integreren. Let op: de massa maakt geen verschil tussen versnelling en zwaartekracht, omdat de zwaartekracht haar evengoed doet uitwijken.

Een *deflection type* meet die uitwijking, terwijl een *null-balance (servo) type* de massa terugduwt (@sec:servo).

=== Deflection type: bewegingsvergelijking <sec:seismisch-model>

#grid(
  columns: (1fr, 1.35fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L10-seismisch.png", width: 92%),
    caption: [Deflection-type accelerometer],
    label: <fig:L10-seismisch>,
  ),
  [
    De behuizing verplaatst over $x_i$ en de massa over $x_M$. De opnemer meet de relatieve uitwijking $x_0 = x_i - x_M$. Die uitwijking volgt uit het krachtenevenwicht tussen traagheid, veerkracht $K_s x_0$ en demping $B dot(x)_0$.
  ],
)

De *natural frequency* $f_n$ is de frequentie waarmee de massa zonder demping vrij trilt. De bijhorende eigenpulsatie is $omega_n = 2 pi f_n$. De *damping ratio* $zeta$ zegt hoe sterk de demper dat natrillen afremt.

#frm(
  "Natural frequency en damping ratio",
  $omega_n = sqrt(K_s / M) quad f_n = 1 / (2 pi) sqrt(K_s / M) quad zeta = B / (2 sqrt(K_s M))$,
  [De natural frequency volgt uit veer en massa, de damping ratio ook uit de demper.],
)

met:
- $omega_n$, $f_n$ --- eigenpulsatie [rad/s] en natural frequency [Hz]
- $K_s$, $M$, $B$ --- veerconstante [N/m], seismische massa [kg] en dempingsconstante [N/(m/s)]
- $zeta$ --- damping ratio [-]

Voor een vlakke meting moet de amplituderespons binnen het meetbereik constant blijven:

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

Het gedrag hangt af van de frequentie ten opzichte van $omega_n$ (@fig:L10-bode):

#figure(
  image("assets/L10-bode.png", width: 10cm),
  caption: [Amplituderespons: accelerometer (1), resonantie (2) en seismometer (3)],
  label: <fig:L10-bode>,
)

*Ver onder $omega_n$ ($omega << omega_n$, gebied 1): accelerometer.* De trilling is traag, dus volgt de massa de behuizing en levert de veer de versnelling $a = (K_s \/ M) x_0$. De uitwijking $x_0 = a \/ omega_n^2$ is daarom evenredig met $a$, met als vuistregel tot $f_n \/ 5$. Een slappere veer verhoogt de gevoeligheid maar verlaagt $omega_n$, waardoor het bereik krimpt. Voor snelle trillingen houd je ook de massa $M$ klein (enkele grammen).

*Rond $omega_n$ (gebied 2): resonantie.* De massa wijkt veel verder uit, waardoor de meting niet meer klopt. Hoe kleiner $zeta$, hoe hoger deze piek.

*Ver boven $omega_n$ ($omega >> omega_n$, gebied 3): seismometer.* De behuizing trilt te snel voor de massa, dus blijft de massa stilstaan ($x_M approx 0$) en meet $x_0 approx x_i$ de verplaatsing. Boven $omega_n$ blijft $x_0$ constant, terwijl de versnelling groeit met $omega^2$, dus daalt de curve in @fig:L10-bode met $1 \/ omega^2$.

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

Een piëzo-elektrisch kristal geeft lading $q$ af bij vervorming, en vervormt omgekeerd onder spanning. Onder kracht $F_x$ verschuiven de atomen in kwarts ($"SiO"_2$), waardoor lading ontstaat (@fig:L13-kwarts-atomen). Twee elektroden vangen die lading op en vormen een condensator met capaciteit $C = epsilon_p A \/ t$ (@fig:L13-piezo-laag).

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

met:
- $q$ --- lading [C]
- $e$ --- spanning over het kristal [V]
- $C$ --- capaciteit van het kristal [F]
- $d$ --- piëzo-elektrische constante [C/N] ($2.3 "pC/N"$ voor kwarts, $140 "pC/N"$ voor bariumtitanaat)
- $F$, $x$ --- kracht [N] en verplaatsing [m], met ladingsgevoeligheid $K$ [C/m]
- $t$, $A$, $epsilon_p$ --- dikte [m], elektrodeoppervlak [m#super[2]] en permittiviteit [F/m] van het kristal

Het kristal bepaalt alleen de lading $q = K x$ (met ladingsgevoeligheid $K$). De spanning $e = q \/ C$ hangt af van alle aangesloten capaciteiten. Daarom is de sensor een *ladingsgenerator*, geen spannings- of stroomgenerator.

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
  caption: [Vervangschema van een piëzo-elektrische sensor],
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

De lading lekt weg via de ingangsweerstand $R$. Samen met $C_T$ vormt $R$ een *hoogdoorlaatfilter* dat trage signalen verzwakt en snelle signalen doorlaat (@fig:L13-piezo-hoogdoorlaat).

#frm(
  "Ondergrens van een piëzo-elektrische sensor",
  $f_0 = 1 / (2 pi R C_T)$,
  [Onder $f_0$ lekt de lading sneller weg via $R$ dan het kristal ze opbouwt.],
)

met:
- $f_0$ --- ondergrens (afsnijfrequentie) [Hz]
- $R$ --- ingangsweerstand van de versterker [$Omega$]

Bij frequentie nul is $v_o = 0$, dus meet de sensor *geen statische kracht, verplaatsing of versnelling*. Voor trage signalen wil je het product $R C_T$ zo groot mogelijk:
- *Shuntcapaciteit $C_"sh"$ parallel:* vergroot $C_T$ en verlaagt $f_0$, maar verlaagt ook de gevoeligheid $K_v$.
- *Shuntweerstand parallel:* verkleint de totale weerstand en *verhoogt* $f_0$ juist.
- *Instrumentatieversterker (@sec:sc-inamp):* verandert niets aan het lekpad via $R$, dus statisch meten blijft onmogelijk.

#figure(
  image("assets/L13-piezo-hoogdoorlaat.png", width: 14.5cm),
  caption: [Spanningsgevoeligheid $|K_v|$ (als $|K_s|$ op de as) tegen frequentie],
  label: <fig:L13-piezo-hoogdoorlaat>,
)

*Concreet:* bij $C_T = 500 "pF"$ en $R = 500 "M"Omega$ verdubbelt een shunt $C_"sh" = 500 "pF"$ de totale capaciteit, waardoor $K_v$ halveert. Omdat $f_0 = 0.32 "Hz"$ boven nul blijft, is DC meten nog steeds onmogelijk.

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

met:
- $v_("out")$ --- uitgangsspanning [V]
- $C_f$ --- feedback-condensator [F]
- $R_f$ --- weerstand parallel aan $C_f$ [$Omega$]

Met $q = K x$ is de gevoeligheid $K \/ C_f$, onafhankelijk van $C_c$.

Parallel aan $C_f$ staat altijd een weerstand $R_f$, anders laadt de lekstroom van de opamp $C_f$ op tot verzadiging. Via $R_f$ lekt ook de meetlading weg, dus blijft er een hoogdoorlaatfilter met $f_0 = 1 \/ (2 pi R_f C_f)$. Echt statisch meten blijft dus onmogelijk.

=== Frequentiebereik <sec:piezo-bereik>

Bij een piëzo-accelerometer drukt de seismische massa $M$ met kracht $F = M a$ op het kristal.

#frm(
  "Lading van een piëzo-accelerometer",
  $q = d F = d M a$,
  [De lading is evenredig met de versnelling, maar alleen voor veranderende versnellingen.],
)

met:
- $q$, $d$ --- lading [C] en piëzo-elektrische constante [C/N]
- $M$, $a$ --- seismische massa [kg] en versnelling [m/s#super[2]]

Het stijve kristal vormt zelf de veer, dus ligt $f_n$ hoog. Omdat het bijna niet dempt ($zeta approx 0.01$), is de resonantiepiek scherp.

Het bruikbare gebied heeft daardoor twee grenzen (@fig:L10-piezo-bereik). Onderaan lekt de lading weg onder $f_0$ (@sec:piezo-circuit). Bovenaan begint de resonantie, dus blijf je ruim onder $f_n$. Daartussen is de gevoeligheid vlak, bijvoorbeeld binnen $plus.minus 5 %$. Op een datasheet herken je een piëzo-sensor meteen aan de niet-nul ondergrens in frequentie, want andere sensoren meten vanaf $0 "Hz"$. Een kale piëzo heeft gevoeligheid in pC/g en vraagt een ladingsversterker, terwijl een IEPE-sensor een spanning in mV/g geeft.

#figure(
  image("assets/L10-piezo-bereik.png", width: 9.5cm),
  caption: [Frequentiebereik tussen $f_0$ en $f_n$],
  label: <fig:L10-piezo-bereik>,
)

Let ook op de schoklimiet: bij te grote krachten breekt of vervormt het kristal blijvend.

=== IEPE-accelerometer <sec:piezo-iepe>

Een *IEPE-accelerometer* (Integrated Electronics Piezo-Electric, ook *ICP*) heeft een ingebouwde versterker (@fig:L10-iepe). Die zet lading om in spanning met lage uitgangsimpedantie, zodat kabelcapaciteit niet meer stoort.

De versterker heeft een externe voeding nodig: een DC-voedingsspanning met een constante-stroombron van $2$ tot $10 "mA"$. Voeding en AC-signaal delen één draad en worden gescheiden met een ontkoppelcondensator, dus zijn er maar *twee aansluitingen*. De elektronica beperkt de temperatuur tot $121 degree"C"$, of bij speciale uitvoeringen tot $175 degree"C"$. Omdat het een piëzo-sensor blijft, meet hij *geen constante versnelling en geen zwaartekracht*.

#figure(
  image("assets/L10-iepe.png", width: 10.5cm),
  caption: [IEPE-accelerometer op een 2-draads kabel],
  label: <fig:L10-iepe>,
)

== Null-balance (servo) accelerometer <sec:servo>

#grid(
  columns: (1.25fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *servo-accelerometer* houdt de massa op haar nulstand (@fig:L10-servo). Een verplaatsingsopnemer detecteert elke uitwijking, waarna een spoelstroom de massa terugduwt als een *elektrische veer*. Die stroom is evenredig met de versnelling. Omdat de massa op haar nulstand blijft, vervormt de veer bijna niet en vallen veerfouten weg.

    *Voordelen:*
    - hoge nauwkeurigheid, betere lineariteit en minder hysteresis
    - temperatuurstabiele elektrische demping en zelfcontrole
    - geschikt voor lage frequenties (vliegtuigen, onderzeeërs, ruimtevaart)
  ],
  figure(
    image("assets/L10-servo.png", width: 95%),
    caption: [Servo-accelerometer met elektrische terugkoppeling],
    label: <fig:L10-servo>,
  ),
)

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

== Traagheidsnavigatie <sec:traagheidsnavigatie>

*Traagheidsnavigatie* volgt de positie van een voertuig zonder vast punt erbuiten. Absolute accelerometers (@sec:seismisch) meten de versnelling en gyroscopes (@sec:gyroscoop) de draaiing. Door te integreren volgen daaruit de oriëntatie, snelheid en positie. Dat kan *gimbaled* (@fig:L10-gimbal) of *strapdown* (@fig:L10-strapdown).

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
