#import "../../school-template.typ": *
#import "slidefiguur.typ": slide

// BRON: Slides/16.ADC.pdf | lesvideo's 8, 9 en Eng 10-11 | examenvragen

= ADC -- Analog to Digital Conversion <ch:adc>

Een *ADC* (analog-to-digital converter) zet een analoge spanning om in een binair getal van $N$ bits, zodat een computer de meting kan verwerken. Rond de eigenlijke omzetter staan nog andere blokken (@fig:L18-blokschema).

#figure(
  slide("L18-blok.png", 11.5cm),
  caption: [Blokschema van een basis-ADC],
  label: <fig:L18-blokschema>,
)

De *multiplexer* verbindt om de beurt één van de ingangen met de omzetter. Zo volstaat één dure ADC voor meerdere sensoren, maar die moeten de tijd dan wel delen. De *sample-and-hold* houdt het gekozen signaal vast tijdens de omzetting. De *output latches* zijn een geheugen dat het resultaat bewaart, en de stuurlogica bepaalt wanneer elk blok werkt.

== Het sensorsignaal klaarmaken <sec:signaalconditionering>

Tussen sensor en ADC zit *signal conditioning*. Een Wheatstonebrug (@sec:wheatstonebrug) geeft vaak maar enkele mV, terwijl 1 LSB van een 10-bit ADC op 5 V al 4.9 mV is. Een signaal van 10 mV beslaat dan maar twee stappen. Daarom versterk je het eerst. De *GAIN* is het getal waarmee de versterker de spanning vermenigvuldigt, en je kiest hem zo dat het grootste sensorsignaal het ADC-bereik vult.

Om 1 µV te onderscheiden op een 10 V-ADC heb je $10^7$ stappen nodig, dus *24 bit*. Versterk je eerst 1000 keer, dan wordt die 1 µV aan de ingang 1 mV en volstaan $10^4$ stappen, dus *14 bit*.

=== Common mode en de instrumentatieversterker <sec:sc-inamp>

Voed je de brug met $V_"ex" = 10$ V, dan staat op *beide* uitgangsdraden ongeveer 5 V (@fig:L18-inamp). De meting zit enkel in het kleine verschil, bijvoorbeeld $V_1 = 5.0025$ V en $V_2 = 4.9975$ V. Het niveau dat beide draden delen, zegt niets over de sensor en heet de *common-mode-spanning*:

$ V_"cm" = (V_1 + V_2) / 2 $

#figure(
  slide("L16-inamp.png", 10cm, onder: 14pt,
    (23, 1.5, [$V_"ex" = 10$ V], schoolBlue),
    (5, 39, [≈ 5 V], schoolOrange),
    (29, 56, [≈ 5 V], schoolOrange),
    (0, 101, [$V_"cm" ≈ 5$ V, verschil tussen de knopen: enkele mV], schoolRed),
  ),
  caption: [Brug met instrumentatieversterker (de figuur noemt de brugvoeding $V_B$)],
  label: <fig:L18-inamp>,
)

De versterker moet het verschil versterken en $V_"cm"$ negeren. Zijn twee ingangen zijn nooit exact gelijk, waardoor toch een deel van $V_"cm"$ naar de uitgang lekt:

$ V_"out" = A_"dm" (V_1 - V_2) + A_"cm" V_"cm" $

met $A_"dm"$ de versterking van het verschil [-] en $A_"cm"$ die van het gedeelde niveau [-]. De *CMRR* (common mode rejection ratio) zegt hoeveel keer sterker het verschil versterkt wordt:

#frm(
  "CMRR",
  $"CMRR"_"dB" = 20 log_10 abs(A_"dm" / A_"cm"), quad V_"fout,in" = V_"cm" / "CMRR"$,
  [met $"CMRR"_"dB"$ de CMRR in decibel, $"CMRR"$ de verhouding $abs(A_"dm" \/ A_"cm")$, $A_"dm"$ en $A_"cm"$ de versterking van het verschil en van de common mode, $V_"fout,in"$ de fout omgerekend naar de ingang en $V_"cm"$ de common-mode-spanning.],
)

Bij 100 dB is de verhouding $10^5$. Met $V_"cm" = 5$ V en een signaal van 5 mV geeft dat:

$ V_"fout,in" = (5 " V") / 10^5 = 50 " µV" $

Dat is 1 % van het signaal. Storing die op beide draden evenveel binnenkomt, zoals 50 Hz-brom, is ook common mode en wordt mee onderdrukt. De CMRR moet zo groot mogelijk zijn, maar ze *daalt bij hogere frequenties* en verandert met de temperatuur door de capaciteiten in de versterker.

Een gewone versterker met één opamp haalt die CMRR moeilijk. Een *instrumentatieversterker* (inamp) is een duurdere versterker met een betere CMRR en een nauwkeurige, stabiele GAIN die je met één weerstand $R_g$ instelt. Hij lineariseert de brug niet: bij één actief element blijft $V_"out"$ niet-lineair in $Delta R$.

#examenbox[Herken het schema van de instrumentatieversterker op de brug. Oefenvraag: zie @sec:ex-mc-sc.]

=== Galvanische isolatie <sec:sc-isolatie>

*Galvanische isolatie* geeft het signaal door zonder elektrische verbinding tussen sensorkant en computerkant. Daardoor kan er geen *ground loop* ontstaan, een stroomkring via twee ground-punten. Een kortsluiting of *overvoltage* aan de ene kant vernielt de andere kant dan niet. Er zijn drie soorten:

+ *Capacitief:* het signaal gaat via een elektrisch veld over een condensator. Kies dit voor *snelle signalen met weinig vermogen en minimale vertraging*, niet voor zeer hoge spanningen.
+ *Optisch:* een LED stuurt licht naar een fotodetector. Het is goedkoop, ongevoelig voor elektromagnetische ruis en geschikt voor veiligheidssystemen, maar de LED schakelt niet snel genoeg voor een hoge analoge bandbreedte.
+ *Inductief (magnetisch):* een transformator geeft het signaal door. Kies dit voor *hoge spanningen* (kV), pieken en energieoverdracht met een hoog rendement.

Stuur je het sensorsignaal ver door, dan gebruik je een *4--20 mA-lus* (@sec:sensoren-regellus). De *live zero* van 4 mA laat je een kabelbreuk (0 mA) onderscheiden van de kleinste meetwaarde, en een weerstand van 250 Ω maakt er 1 tot 5 V van.

== Specificaties <sec:adc-specs>

=== Resolutie en quantization <sec:adc-resolutie>

*Quantization* rondt de spanning af op een van $2^N$ niveaus. De stap tussen twee niveaus is 1 LSB (@sec:dac-bereik). Meer bits geven kleinere stappen en dus een betere benadering (@fig:L18-kwantisatie).

#figure(
  image("assets/L18-kwantisatie.png", width: 9.5cm),
  caption: [Quantization van een sinus op 2 bit en 3 bit],
  label: <fig:L18-kwantisatie>,
)

#frm(
  "Resolutie en quantization error",
  $q = "FSR" / 2^N, quad e_"max" = plus.minus q / 2, quad "SNR"_"dB" = 6.02 N + 1.76$,
  [met $q$ de resolutie of 1 LSB [V], FSR (full scale range) het ingangsbereik [V], $N$ het aantal bits, $e_"max"$ de grootste afrondfout [V] en $"SNR"_"dB"$ de signaal-ruisverhouding van een ideale ADC bij een vol uitgestuurde sinus [dB].],
)

Zelfs een ideale ADC maakt die afrondfout, die je hoort of ziet als *quantization noise*. Voor 12 bit is de SNR ongeveer 74 dB.

=== Fouten van een echte ADC <sec:adc-fouten>

Ideaal loopt een rechte lijn midden door de trap van uitgangscodes. Een echte ADC wijkt daarvan af (@fig:L18-fouten), en de datasheet geeft de maximale fout.

#figure(
  slide("L18-fouten.png", 10.5cm),
  caption: [ADC-fouten tegenover de ideale karakteristiek (A)],
  label: <fig:L18-fouten>,
)

#table(
  columns: (auto, 1fr),
  table.header([*Fout*], [*Wat je ziet*]),
  [*Gain error*], [de helling van de trap is verkeerd],
  [*Offset error*], [de hele trap is verschoven],
  [*Linearity error*], [de stappen zijn ongelijk breed, waardoor de trap kromt],
  [*Missing code*], [een code komt nooit voor als de ingang oploopt],
)

== Sample-and-hold <sec:sample-and-hold>

Een DAC reageert in nanoseconden, maar een ADC doorloopt een proces dat microseconden tot milliseconden duurt. Die tijd heet de *aperture time* $T_x$. Bij 2000 metingen per seconde mag ze hoogstens $1\/2000 = 500$ µs zijn. Verandert de ingang tijdens die tijd, dan meet je fout. Enkel integrerende types hebben daar geen last van.

Een *sample-and-hold* (S/H) lost dat op met een schakelaar, een condensator en een buffer (@fig:L18-sample-hold). Zolang de schakelaar dicht is, volgt de condensator de ingang (*sample*). Gaat de schakelaar open, dan kan de lading bijna nergens heen omdat de buffer vrijwel geen stroom trekt, zodat de spanning blijft staan (*hold*).

#figure(
  slide("L18-sh.png", 7.5cm, boven: 12pt, onder: 12pt,
    (25, -4, [condensator onthoudt de spanning], schoolRed),
    (28, 101, [uitgang blijft vlak tijdens hold], schoolGreen),
  ),
  caption: [Sample-and-hold: schakeling en signalen],
  label: <fig:L18-sample-hold>,
)

=== Aperture error <sec:aperture>

Hoe kort moet $T_x$ zijn zonder S/H? De ingang verandert tijdens de omzetting met:

$ Delta V_x = (dif V_a) / (dif t) T_x $

Het slechtste geval is een sinus $V_a = V sin(2 pi f t)$ bij zijn nuldoorgang, waar de helling het grootst is. Afleiden en de cosinus gelijk aan 1 stellen geeft:

$ Delta V_x = V 2 pi f T_x $

Die verandering mag hoogstens een *halve LSB* zijn. De sinus gebruikt het volle bereik $2V$, dus:

$ Delta V_(x,"max") = 1/2 dot (2 V) / 2^N = (2 V) / 2^(N+1) $

Gelijkstellen en oplossen naar $T_x$ laat de amplitude $V$ wegvallen:

#frm(
  "Maximale aperture time",
  $T_x = 1 / (2^(N+1) pi f)$,
  [met $T_x$ de maximale aperture time [s], $N$ het aantal bits en $f$ de frequentie van de ingangssinus [Hz].],
)

Meer bits of een hogere frequentie eisen dus een snellere omzetting.

#oefening(title: "Heb je een S/H nodig?")[
  *Gegeven:* $f = 1$ kHz, $N = 10$ bit.

  *Gevraagd:* maximale aperture time $T_x$, vergeleken met de Nyquist-eis (@sec:nyquist).

  *Oplossing:*
  $ T_x = 1 / (2^(N+1) pi f) = 1 / (2^11 dot pi dot 1000 " Hz") = 155 " ns" $
  $ T_"Nyquist" = 1 / (2 f) = 1 / (2 dot 1000 " Hz") = 500 " µs" $

  De aperture-eis is veel strenger. Geen gewone ADC zet in 155 ns om met deze nauwkeurigheid, dus plaats je een S/H ervoor.
]

#examenbox[Controleer twee dingen: is de ADC snel genoeg voor $T_x$ (anders een S/H), en sample je snel genoeg voor Nyquist?]

== Types ADC <sec:adc-types>

=== Staircase ramp <sec:adc-staircase>

Bij de *staircase ramp ADC* telt een teller vanaf nul op, en een DAC (@ch:dac) zet elke telwaarde om in een spanning (@fig:L18-staircase). Zodra die trap de ingangsspanning $V_"in"$ bereikt, klapt de comparator om en stopt de teller. De telwaarde is het resultaat.

#figure(
  slide("L18-staircase.png", 9.5cm,
    (3, 86, [DAC maakt de trap], schoolRed),
    (74, 84, [stop bij $V_"in"$], schoolGreen),
  ),
  caption: [Staircase ramp ADC (niet-integrerend)],
  label: <fig:L18-staircase>,
)

De omzettijd hangt af van de grootte van $V_"in"$: een kleine spanning is snel klaar, een grote kan $2^N$ klokpulsen vragen. Je moet op het slechtste geval rekenen, dus het type is traag. Het is wel goedkoop en volstaat bij enkele bits.

=== Successive approximation (SAR) <sec:adc-sar>

Een *SAR ADC* (successive approximation register) zoekt binair in plaats van stap voor stap, zoals een getal raden door telkens het bereik te halveren (@fig:L18-sar).

#figure(
  slide("L18-sar-blok.png", 10cm),
  caption: [SAR ADC: S/H, comparator, register en DAC],
  label: <fig:L18-sar>,
)

+ Zet de MSB (most significant bit) op 1, zodat de DAC de helft van het bereik uitstuurt.
+ Is $V_"in"$ groter dan de DAC-spanning, dan blijft de bit 1. Anders wordt hij 0.
+ Doe hetzelfde met de volgende bit, tot en met de LSB.

@fig:L18-sar-boom toont alle paden voor 3 bit en het verloop van één 6-bit omzetting.

#figure(
  grid(columns: (1fr, 1fr), gutter: 12pt, align: horizon + center,
    slide("L18-sar-boom.png", 5.6cm),
    slide("L18-sar-tijd.png", 7cm, (42, 4, [$V_"DAC"$ nadert $V_"in"$], schoolRed)),
  ),
  caption: [Links de zoekboom voor 3 bit, rechts een 6-bit omzetting met resultaat 101000],
  label: <fig:L18-sar-boom>,
)

Elke bit kost één klokperiode, dus de omzettijd is voorspelbaar en hangt niet van $V_"in"$ af:

#frm(
  "Omzettijd SAR",
  $t_"max" = N dot T$,
  [met $t_"max"$ de omzettijd [s], $N$ het aantal bits en $T = 1\/f$ de klokperiode bij klokfrequentie $f$ [s].],
)

Met een klok van 1 MHz duurt 10 bit dus 10 µs. Je kunt vroeger stoppen en krijgt dan sneller een resultaat met minder bits. De S/H is nodig, want als $V_"in"$ halverwege verandert, kloppen de al gekozen bits niet meer. De SAR is het meest gebruikte compromis tussen snelheid en resolutie (audio, real-time DAQ).

=== Flash <sec:adc-flash>

Een *flash ADC* (parallel converter) vergelijkt $V_"in"$ in één keer met alle niveaus. Een weerstandsladder verdeelt $V_"ref"$, elk niveau heeft een eigen comparator en een *priority encoder* maakt van hun uitgangen een binaire code (@fig:L18-flash).

#figure(
  slide("L18-flash.png", 5cm,
    (28, 96, [ladder maakt de niveaus], schoolBlue),
    (42, 3, [één comparator per niveau], schoolRed),
  ),
  caption: [3-bit flash ADC],
  label: <fig:L18-flash>,
)

*Voordelen:*
- *Snelste type:* nanoseconden
- *S/H:* vaak niet nodig

*Nadelen:*
- *Schaalt slecht:* $2^N - 1$ comparatoren, al 1023 bij 10 bit
- *Resolutie:* praktisch onder 11 bit

Je ziet hem in oscilloscopen, video en camerasensoren.

=== Integrerende ADC's <sec:adc-integrerend>

De vorige types meten de waarde op één moment. Een *integrerende ADC* middelt de ingang over een meettijd, zoals een emmer die vult met wat er in die tijd binnenkomt. Ruis met gemiddelde nul valt daardoor grotendeels weg, en een S/H is niet nodig. Daar staat tegenover dat hij traag is.

==== Voltage-to-frequency <sec:adc-vf>

Een *VCO* (voltage controlled oscillator) maakt pulsen met een frequentie die stijgt met de ingangsspanning. Een poort laat ze een vaste tijd door en een teller telt ze (@fig:L18-vf).

#figure(
  slide("L18-vf.png", 9cm),
  caption: [Voltage-to-frequency: meer spanning geeft meer pulsen per meettijd],
  label: <fig:L18-vf>,
)

De uitgang is maar *één draad*, wat handig is over lange afstand en makkelijk optisch te isoleren. Je kunt de omzetter met een integrator en comparator bouwen (@fig:L18-integrator). De integrator loopt op tot de referentiespanning $V_"ref"$, wordt dan ontladen en begint opnieuw:

#figure(
  slide("L18-integrator.png", 7cm),
  caption: [Integrator met comparator (de reset is niet getekend)],
  label: <fig:L18-integrator>,
)

#frm(
  "Voltage-to-frequency",
  $V_"int" = -(V_"in" t) / (R C), quad f_"out" = 1 / T_"int" = V_"in,mean" / (V_"ref" R C)$,
  [met $V_"int"$ de uitgang van de integrator [V], $V_"in"$ de ingang en $V_"in,mean"$ haar gemiddelde over $T_"int"$ [V], $t$ de tijd [s], $R$ en $C$ de weerstand en condensator, $T_"int"$ de tijd tot $V_"ref"$ [s], $V_"ref"$ de referentiespanning [V] en $f_"out"$ de pulsfrequentie [Hz].],
)

==== Single slope <sec:adc-single-slope>

Bij *single slope* loopt de integrator op met een vaste helling, tot hij even groot is als $V_"in"$. Een teller telt intussen klokpulsen, dus een grotere spanning geeft een hoger getal. Het probleem is dat de helling van $R$, $C$ en de klok afhangt. Vooral een condensator verandert met temperatuur en tijd, en die drift komt rechtstreeks in het resultaat.

==== Dual slope <sec:adc-dual-slope>

*Dual slope* meet met twee hellingen door dezelfde integrator, zodat die drift wegvalt. De schakeling staat in @fig:L18-dual-schema, de hellingen in @fig:L18-dual-slope.

#figure(
  slide("L18-ds-schema.png", 10cm,
    (0, 15, [kiest $V_"in"$ of $V_"ref"$], schoolBlue),
    (34, 2, [integrator], schoolRed),
  ),
  caption: [Schakeling van de dual slope ADC],
  label: <fig:L18-dual-schema>,
)

+ *Reset:* de condensator wordt ontladen en de teller staat op 0.
+ *Opladen:* de integrator integreert $V_"in"$ tot de teller overloopt bij zijn maximum MC. Die tijd $T_1$ ligt vast.
+ *Ontladen:* de schakelaar kiest $V_"ref"$, met een teken tegengesteld aan $V_"in"$. De helling is nu constant en de teller begint weer bij 0.
+ *Stop:* bij 0 V blokkeert de nuldoorgangsdetector de klok. De tellerstand is het resultaat.

#figure(
  slide("L18-ds-hellingen.png", 8cm),
  caption: [Een grotere $V_"in"$ laadt dieper op en heeft dus een langere ontlaadtijd $t_r$],
  label: <fig:L18-dual-slope>,
)

Na het opladen staat op de integrator:

$ V_o = -(V_"in" "MC") / (R C f_"clock") $

Tijdens het ontladen komt daar de referentiehelling bij, tot de uitgang nul is:

$ 0 = -(V_"in" "MC") / (R C f_"clock") + (V_"ref" "Count") / (R C f_"clock") $

De factor $R C f_"clock"$ valt weg:

#frm(
  "Dual slope",
  $"Count" = V_"in" "MC" / V_"ref"$,
  [met Count de tellerstand na het ontladen, MC de maximale tellerstand, $V_"in"$ de ingangsspanning [V] en $V_"ref"$ de grootte van de referentiespanning [V].],
)

De nauwkeurigheid hangt dus niet af van $R$, $C$ of de klok, enkel van $V_"ref"$. Daarom wordt dual slope veel gebruikt in digitale multimeters en paneelmeters.

*50 Hz-netbrom* verdwijnt als je een geheel aantal netperiodes integreert, omdat het gemiddelde van een volle sinusperiode nul is:

#frm(
  "Integratietijd tegen netbrom",
  $T_1 = n dot 20 " ms"$,
  [met $T_1$ de oplaadtijd [ms] en $n$ een geheel aantal periodes van het 50 Hz-net.],
)

Bij een net van 60 Hz neem je veelvouden van 16.67 ms.

=== Sigma-delta <sec:adc-sigma-delta>

Een *sigma-delta ADC* gebruikt enkel een 1-bit DAC en 1-bit comparator, maar werkt veel sneller dan de gevraagde datasnelheid (*oversampling*, @fig:L18-sigma-delta).

#figure(
  slide("L18-sd-schema.png", 10cm),
  caption: [Eerste-orde sigma-delta ADC],
  label: <fig:L18-sigma-delta>,
)

+ Het verschil tussen $V_"in"$ en de uitgang van de 1-bit DAC ($plus.minus V_"ref"$) gaat naar de integrator.
+ Op elke klokpuls (frequentie $K f_s$, met $K$ de oversamplingfactor en $f_s$ de uiteindelijke samplefrequentie) kijkt de comparator of de integrator boven of onder 0 V staat. Die bit stuurt ook de DAC, die de integrator zo terugduwt.
+ Door die terugkoppeling is de gemiddelde DAC-spanning gelijk aan $V_"in"$. Het *aandeel enen* in de bitstroom is dus een maat voor $V_"in"$ (@fig:L18-sd-golf).
+ Een *digital filter* middelt de bits tot een getal van $N$ bits en een *decimator* verlaagt de datasnelheid naar $f_s$.

#figure(
  slide("L18-sd-golf.png", 10cm),
  caption: [Bij $V_"in" = 0$ is de helft van de bits 1, bij $+V_"ref" \/ 2$ driekwart],
  label: <fig:L18-sd-golf>,
)

De resolutie gaat tot 32 bit, maar het type is het traagste.

== Welke ADC kies je? <sec:adc-vergelijking>

@fig:L18-overzicht zet de types naast elkaar.

#figure(
  table(
    columns: (auto, auto, auto, auto, 1fr),
    align: left,
    table.header([*Type*], [*Resolutie*], [*Snelheid*], [*Vermogen*], [*Toepassing*]),
    [Integrerend], [hoog (tot 20 bit)], [traag (> 100 µs)], [matig tot hoog], [multimeter, paneelmeter, telemetrie op afstand],
    [SAR], [matig (tot 14 bit)], [matig (> 1 µs)], [laag tot matig], [datacommunicatie, telecom, real-time DAQ, embedded],
    [Sigma-delta], [zeer hoog (tot 32 bit)], [traagst (> 1 ms)], [matig tot hoog], [audio met hoge resolutie, precisiemeting],
    [Flash], [laag (< 11 bit)], [snelst (ns)], [--], [oscilloscoop, camerasensor],
  ),
  caption: [Overzicht van de ADC-types],
  label: <fig:L18-overzicht>,
)

- *Traag signaal, veel precisie:* integrerend of sigma-delta.
- *Real-time met gewone snelheid:* SAR.
- *Zeer snel, weinig bits:* flash.

#examenbox[Een *personenweegschaal* meet een traag signaal dat schommelt terwijl je staat. Kies *integrerend (dual slope)*, dat die schommeling uitmiddelt. SAR en flash meten één moment en zijn nodeloos snel. Oefenvraag: zie @sec:ex-mc-adc.]
