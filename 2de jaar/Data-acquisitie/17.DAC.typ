#import "../../school-template.typ": *
#import "slidefiguur.typ": slide

// BRON: Slides/15.DAC (L17-*) | transcript NL 7, Eng 10 (vanaf 1:49) | examenvragen 25-26 vraag 4, E11

= DAC -- Digital to Analog Conversion <ch:dac>

Een *DAC* (*digital-to-analog converter*) zet een binair getal om in een spanning of stroom, bijvoorbeeld de codes van een MP3-bestand in het signaal voor je luidspreker. Je ziet hem vóór de ADC, omdat meerdere ADC-types een DAC in hun binnenste hebben (@ch:adc). @fig:L17-opbouw toont wat erin zit.

#figure(
  slide("L17-opbouw.png", 9cm, boven: 12pt, (1, -5, [grootste foutbron, zie onder], schoolRed), pijlen: ((10, -1, 9, 7, schoolRed),)),
  caption: [Schakelaars sturen volgens de bits een weerstandsnetwerk, een opamp maakt van de stroom een spanning],
) <fig:L17-opbouw>

#wrap-figure(
  slide("L17-schakelaar.png", 5.4cm),
  caption: [1-bit DAC],
  label: <fig:L17-schakelaar>,
  width: 5.6cm,
)[
  De eenvoudigste DAC heeft 1 bit: een schakelaar verbindt de uitgang met $V_"ref"$ (bit 1) of met ground (bit 0). Alle andere types bouwen op die schakelaar, die in werkelijkheid een transistor is (@fig:L17-schakelaar).
]

== Van code naar spanning <sec:dac-fractie>

Een DAC maakt van de referentiespanning een fractie $D$, en de code bepaalt welke. De linkse bit $b_1$ is het *MSB* (most significant bit) en telt voor $1\/2$. Elke volgende bit telt voor de helft van de vorige, tot het *LSB* (least significant bit) $b_n$.

#frm(
  "DAC-uitgang",
  $A = K V_"ref" D quad "met" D = b_1 / 2^1 + b_2 / 2^2 + dots + b_n / 2^n$,
  [met $A$ de analoge uitgang [V of A], $K$ de schaalfactor (versterking) [-], $V_"ref"$ de referentiespanning [V], $b_1 dots b_n$ de bits (0 of 1) en $D$ de binaire fractie van het ingangswoord [-].],
)

Voor code $101$ is $D = 1\/2 + 0\/4 + 1\/8 = 0.625$. Met $n$ bits kun je ook de code als geheel getal door $2^n$ delen ($5\/8$). Zelfs met alle bits op 1 haalt $D$ niet 1, maar $1 - 1\/2^n$.

#oefening(title: "Code omzetten naar spanning")[
  *Gegeven:* code $1010$ en $K V_"ref" = 10 "V"$.

  *Gevraagd:* de uitgang $A$.

  *Oplossing:* tel de gewichten van de enen op en vermenigvuldig.
  $ D = 1 / 2 + 0 / 4 + 1 / 8 + 0 / 16 = 0.625 $
  $ A = K V_"ref" D = 10 "V" dot 0.625 = 6.25 "V" $
]

Meestal is $V_"ref"$ vast. Hang je er een veranderlijk signaal $V_"input"$ aan, bijvoorbeeld muziek, dan regelt de code welke fractie doorkomt. Zo'n *multiplying DAC* is een digitale potentiometer:
$ A = K V_"input" D $

== 1 LSB en dynamisch bereik <sec:dac-bereik>

#wrap-figure(
  slide("L17-lsb.png", 7.2cm),
  caption: [Elke code hoger geeft één stap hoger],
  label: <fig:L17-lsb>,
  width: 7.4cm,
)[
  De uitgang kan niet elke waarde aannemen. Tel je 1 bij de code, dan springt ze één trede omhoog (@fig:L17-lsb). Die kleinste trede heet *1 LSB*, naar de bit die ze veroorzaakt, en is de *resolutie* van de DAC:

  $ 1 "LSB" = V_"FS" / 2^N $

  met $V_"FS"$ de volle schaal [V] (bij $K = 1$ is dat $V_"ref"$) en $N$ het aantal bits. Een 3-bit DAC op $8 "V"$ heeft dus treden van $8 \/ 2^3 = 1 "V"$ en haalt hoogstens $7 "V"$, één LSB onder de volle schaal.
]

Het *dynamisch bereik* (DR) zegt hoeveel treden er in de volle schaal passen. Het hangt enkel van het aantal bits af.

#frm(
  "Dynamisch bereik",
  $"DR" = V_"FS" / (1 "LSB") = 2^N quad quad "DR"_"dB" = 20 log_10 (2^N) approx 6 N$,
  [met $"DR"$ het dynamisch bereik [-], $"DR"_"dB"$ hetzelfde in dB, $V_"FS"$ de volle schaal [V] en $N$ het aantal bits [-].],
)

Elke extra bit verdubbelt het aantal treden en geeft dus $6 "dB"$ erbij: 8 bit haalt $48 "dB"$ en 16 bit (cd, hifi) haalt $96 "dB"$. Omgekeerd vraagt een bereik van $66 "dB"$ dus $66 \/ 6 = 11$ bit.

== Types DAC <sec:dac-types>

De types verschillen in hoe ze de gewichten maken. Op een chip wijken weerstanden altijd wat af. Een DAC is *monotoon* als de uitgang bij een hogere code nooit daalt.

=== Thermometer (fully decoded) <sec:dac-thermometer>

De eenvoudigste aanpak gebruikt geen gewichten maar gelijke stappen. Een decoder zet de 3-bit code om in evenveel enen als het getal ($101$ wordt $0011111$), zoals een thermometer die volloopt. Elke 1 sluit een schakelaar, en de stromen van alle gesloten takken tellen op in een virtuele ground (@fig:L17-thermometer).

#figure(
  slide("L17-thermo-r.png", 11cm, (20, 99, [code wordt aantal enen], schoolBlue), (58, 99, [elke gesloten tak geeft $V_"ref" \/ R$], schoolOrange), onder: 10pt),
  caption: [Thermometer-DAC met weerstanden: $2^3 - 1 = 7$ gelijke takken],
) <fig:L17-thermometer>

#frm(
  "Thermometer-DAC",
  $A = n V_"ref" / R quad "met" 0 <= n <= 7$,
  [met $A$ de uitgangsstroom [A], $n$ het aantal gesloten schakelaars [-], $V_"ref"$ de referentiespanning [V] en $R$ de weerstand per tak [$Omega$].],
)

Een hogere code sluit enkel schakelaars *bij*, dus is deze DAC altijd monotoon. De prijs is het aantal takken: $2^N - 1$, of $65 thin 535$ bij 16 bit.

Hij kan ook traag zijn. Over een open schakelaar staat $V_"ref"$, dus gedraagt hij zich als een condensator die bij het sluiten eerst moet ontladen. Met stroombronnen kun je dat vermijden: elke schakelaar stuurt zijn stroom naar de uitgang of naar de tweede uitgang. Beide liggen op $0 "V"$, waardoor de spanning over de schakelaar niet verandert en er niets moet opladen (@fig:L17-thermometer-stroom).

#figure(
  slide("L17-thermo-i.png", 9.5cm, (58, -5, [stroom loopt altijd], schoolOrange), (101, 40, [wissel tussen \ twee uitgangen \ op 0 V: snel], schoolGreen), boven: 8pt),
  caption: [Thermometer-DAC met omschakelende stroombronnen],
) <fig:L17-thermometer-stroom>

=== Binary weighted <sec:dac-binary>

Geef je elke bit meteen zijn eigen gewicht, dan heb je geen decoder en maar $N$ takken nodig. De weerstanden verdubbelen vanaf het MSB ($R, 2R, 4R, 8R$), waardoor de takstromen halveren ($I, I\/2, I\/4, I\/8$). Je kunt ook stroombronnen met die waarden gebruiken (@fig:L17-binary).

#figure(
  slide("L17-binary.png", 11cm),
  caption: [Binary-weighted DAC met weerstanden (A) of stroombronnen (B)],
) <fig:L17-binary>

*Nadelen:*
- *Grote weerstandsverhouding:* $8 R$ bij 4 bit, $128 R$ bij 8 bit, duur op chip
- *Niet monotoon:* als de weerstanden niet exact kloppen

Dat tweede zie je bij de overgang $011 -> 100$: drie takken gaan uit en één grote MSB-tak gaat aan. Is de MSB-weerstand iets te groot, dan levert hij minder stroom dan de drie samen deden, en de uitgang daalt terwijl de code stijgt.

=== R-2R ladder <sec:dac-r2r>

De *R-2R ladder* maakt dezelfde halverende stromen met maar twee waarden. Elke schakelaar kiest tussen de virtuele ground (bit 1) en ground (bit 0). Beide zijn $0 "V"$, dus loopt de takstroom altijd, wat de bit ook is (@fig:L17-r2r).

#figure(
  slide("L17-ladder.png", 12cm, (10, -3, [hier $V_"ref"$], schoolOrange), (29, -3, [$V_"ref" \/ 2$], schoolOrange), (45, -3, [$V_"ref" \/ 4$], schoolOrange), (63, -3, [$V_"ref" \/ 8$], schoolOrange), (40, 90, [beide lijnen 0 V], schoolGreen), boven: 8pt),
  caption: [R-2R ladder-DAC],
) <fig:L17-r2r>

Dat de stromen halveren, zie je door van rechts te beginnen. De LSB-tak ($2R$) staat parallel met de afsluitweerstand ($2R$), samen $R$. Met de $R$ in serie links ervan is dat weer $2R$, parallel met de volgende tak. Elk knooppunt ziet dus twee gelijke weerstanden $2R$, zodat de stroom er in twee gelijke helften splitst en de spanning per knooppunt halveert.

*Voordelen:*
- *Twee waarden:* gelijke weerstanden zijn op een chip goed te matchen
- *Weinig takken:* één per bit

*Nadelen:*
- *Niet gegarandeerd monotoon:* afwijkingen geven fouten bij $011 -> 100$

=== Segmented <sec:dac-segmented>

Een *segmented DAC* neemt van twee types het beste. De 3 MSB's gaan via een decoder naar 7 thermometertakken, de lagere bits (in de figuur 4) naar een R-2R ladder (@fig:L17-segmented). De grote stappen zijn zo monotoon. Een weerstandsfout in de ladder heeft weinig effect, omdat die bits weinig wegen. Voor 7 bits volstaan $7 + 4 = 11$ schakelaars in plaats van $2^7 - 1 = 127$.

#figure(
  slide("L17-segmented.png", 11.5cm, (101, 14, [grote stappen: \ thermometer \ (monotoon)], schoolBlue), (101, 38, [fijne stappen: \ ladder], schoolOrange)),
  caption: [Segmented DAC met weerstanden (A) of stroombronnen (B)],
) <fig:L17-segmented>

=== Oversampling interpolating DAC <sec:dac-oversampling>

Een DAC geeft bij elke sample een nieuwe trede, aan een tempo $f_s$. In het spectrum staan daardoor kopieën van je signaal rond $f_s$ en zijn veelvouden. Een analoog *anti-imaging filter* (laagdoorlaat) moet die wegsnijden. Zit de eerste kopie vlak naast het signaal (grafiek A), dan moet dat filter heel steil en dus duur zijn.

Daarom berekent een digitaal *interpolatiefilter* tussen twee samples extra tussenwaarden. De DAC werkt dan $K$ keer zo snel, op een klok uit een PLL (*phase-locked loop*). In grafiek B van @fig:L17-oversampling ligt de eerste kopie daardoor ver weg.

#figure(
  slide("L17-oversampling.png", 11cm, (101, 68, [de kopie schuift \ naar $K f_s$], schoolGreen), (101, 82, [veel plaats: een \ RC-filter volstaat], schoolRed)),
  caption: [Zonder (A) en met (B) oversampling],
) <fig:L17-oversampling>

*Voordelen:*
- *Goedkoop filter:* de kopie ligt ver van het signaal
- *Hogere SNR* (*signal-to-noise ratio*): de ruis spreidt over $K$ keer meer band

De kwantisatieruis (@ch:adc) is even groot als voordien, maar loopt nu uit tot $K f_s \/ 2$. Het filter snijdt alles boven de signaalband weg, zodat er minder overblijft.

=== Sigma-delta <sec:dac-sigma-delta>

Een *sigma-delta DAC* gebruikt maar een *1-bit DAC*, die schakelt tussen $+V_"ref"$ en $-V_"ref"$. Je hebt dus geen nauwkeurig gematchte weerstanden nodig. De fijne tussenwaarden komen uit de tijd: hij schakelt zo snel en in zo'n verhouding dat het *gemiddelde* gelijk is aan de ingang.

#figure(
  slide("L17-sd-lus.png", 13cm, (10, -7, [fout = ingang $minus$ uitgang], schoolRed), (38, -7, [som van de fouten], schoolBlue), (62, -7, [som $> 0$?], schoolGreen), boven: 14pt),
  caption: [De terugkoppellus met integrator],
) <fig:L17-sigma-delta>

De lus van @fig:L17-sigma-delta herhaalt bij elke klokpuls drie stappen:
1. Het optelpunt trekt de 1-bit uitgang ($plus.minus V_"ref"$) af van de ingang.
2. De integrator telt die fout op bij de vorige.
3. De comparator stuurt $+V_"ref"$ als de som positief is, anders $-V_"ref"$.

Staat de uitgang op $+V_"ref"$ terwijl de ingang lager ligt, dan is de fout negatief. De integrator zakt tot de comparator omschakelt. Voor een ingang van $+0.5 V_"ref"$ krijg je zo $75 %$ enen en $25 %$ nullen:
$ 0.75 V_"ref" - 0.25 V_"ref" = +0.5 V_"ref" $

Rond de lus staat een interpolatiefilter dat de ingang versnelt (16 bit van $8 "kHz"$ naar ongeveer $1 "MHz"$) en een uitgangsfilter dat de bitstroom uitmiddelt tot het signaal (DC tot ongeveer $4 "kHz"$, @fig:L17-sd-keten).

#figure(
  slide("L17-sd-keten.png", 10.5cm),
  caption: [De volledige sigma-delta DAC],
) <fig:L17-sd-keten>

=== Counting / PWM <sec:dac-pwm>

Een *counting DAC* maakt een blokgolf waarvan de duty cycle (het deel van de tijd dat ze hoog is, @sec:pwm) van de code afhangt. Een laagdoorlaatfilter neemt het gemiddelde. Dat heet *PWM* (*pulse width modulation*).

#figure(
  slide("L17-pwm.png", 12cm, (58, 7, [1. LOAD zet de code in de teller], schoolBlue), (58, 15, [2. FF hoog: teller telt op], schoolOrange), (58, 23, [3. bij 11111: FF laag], schoolRed)),
  caption: [Counting / PWM-DAC met een 5-bit teller],
) <fig:L17-pwm-dac>

In @fig:L17-pwm-dac laadt de teller om de 100 klokpulsen (6 kHz) de code en gaat de flip-flop (FF) hoog. De teller telt op $600 "kHz"$ tot alle bits 1 zijn, waarna de AND-poort de FF reset. Een hogere code start dichter bij $11111$ en geeft dus een *kortere* puls: in deze schakeling is het verband omgekeerd.

*Voordelen:*
- *Strikt monotoon:* één code verschil is altijd één klokpuls
- *Eenvoudig:* teller en filter, ook met een microcontroller

*Nadelen:*
- *Trager bij meer resolutie:* elke extra bit verdubbelt de teltijd

== Welke DAC kies je? <sec:dac-vergelijking>

#figure(
  {
    set par(justify: false)
    table(
      columns: (auto, auto, auto, 1fr, 1fr),
      align: left,
      table.header([*Type*], [*Resolutie*], [*Snelheid*], [*Nauwkeurigheid*], [*Kost, complexiteit, gebruik*]),
      [R-2R ladder], [tot 16 bit], [100 kSPS tot 1 MSPS], [goed, begrensd door weerstandstolerantie], [gemiddeld: audio, embedded, eenvoudige regeling],
      [Sigma-delta], [16 tot 24 bit], [tot 1 MSPS], [uitstekend, zeer weinig vervorming], [hoog (digitale filtering): hifi, meetinstrumenten],
      [PWM], [8 tot 10 bit], [10 tot 100 kSPS], [matig, hangt van filter af], [laag: motorsturing, eenvoudige audio],
      [Binary weighted], [8 tot 10 bit], [100 kSPS], [matig, begrensd door matching], [laag: goedkope toepassingen],
    )
  },
  caption: [De DAC-types vergeleken (kSPS = duizend samples per seconde)],
) <fig:L17-overzicht>

Naast de types in @fig:L17-overzicht kijk je voor een toepassing naar:
- *Resolutie:* 8 tot 24 bit
- *Sampling rate:* kHz tot GHz, audio bv. $44.1 "kHz"$
- *Uitgangsbereik:* passend bij wat erna komt
- *Verbruik:* $1 "mW"$ tot $5 "W"$, belangrijk op batterij
- *Interface:* I2C, SPI of UART (@ch:interfacing)
- *Kost:* niet meer prestatie dan nodig

== De referentiespanning als foutbron <sec:dac-vref>

Omdat $A = K V_"ref" D$, komt een relatieve fout op $V_"ref"$ onveranderd op de uitgang terecht. Wijkt $V_"ref"$ bijvoorbeeld $1 %$ af, dan is bij een 8-bit DAC (1 LSB $approx 0.4 %$) de fout al groter dan twee treden. De toegelaten fout is *een halve LSB*, anders is de laatste bit niet meer betrouwbaar:

#frm(
  "Toegelaten fout op de referentie",
  $(Delta V_"ref") / V_"ref" < 1 / 2 dot 1 / 2^N quad quad "drift" < 1 / (2^N dot 2 dot Delta T)$,
  [met $Delta V_"ref"$ de afwijking van $V_"ref"$ [V], $N$ het aantal bits [-], $Delta T$ het temperatuurbereik [°C] en drift de relatieve verandering van $V_"ref"$ per graad [1/°C], vaak in ppm/°C ($1 "ppm" = 10^(-6)$).],
)

Een vaste afwijking regel je weg door af en toe te *trimmen*. De *temperatuurdrift* blijft, en die is daarom de echte uitdaging.

#oefening(title: "Drift bij 8 en 12 bit")[
  *Gegeven:* een temperatuur van $-50$ tot $50 "°C"$, dus $Delta T = 100 "°C"$.

  *Gevraagd:* de maximale drift van $V_"ref"$ voor 8 en 12 bit.

  *Oplossing:*
  $ 8 "bit:" quad 1 / (2^8 dot 2 dot 100) = 1 / (51 thin 200) approx 20 "ppm/°C" $
  $ 12 "bit:" quad 1 / (2^12 dot 2 dot 100) = 1 / (819 thin 200) approx 1 "ppm/°C" $
]

Een heel goede weerstand haalt al maar $50 "ppm/°C"$. Een 12-bit referentie is dus duur (soms in een verwarmde behuizing op vaste temperatuur) en kost al snel meer dan de DAC zelf.

#examenbox[De fout op $V_"ref"$ mag hoogstens $0.5 "LSB"$ zijn, dus $0.5 dot 1\/2^N$. De waarden in ppm/°C gelden enkel bij het gekozen temperatuurbereik. Oefenvraag: zie @sec:ex-mc-dac.]
