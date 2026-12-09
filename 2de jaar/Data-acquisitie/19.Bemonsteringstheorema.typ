#import "../../school-template.typ": *

// BRON: ENKEL SLIDES: Sampling_theorem.pdf | examenvragen (E2, E6, E7)

= Sampling en aliasing <ch:sampling>

== Sampling theorem <sec:nyquist>

Het *sampling theorem* (Nyquist-Shannon) bepaalt hoe snel je een signaal moet samplen om het nog juist te reconstrueren. In de meetketen gaat het sensorsignaal via signal conditioning naar de ADC (@ch:adc) en daarna naar de computer. De ADC leest het signaal $S(t)$ alleen op vaste tijdstippen en levert zo de *samples* $S_i$. De tijd tussen twee samples is de *sampling period* $T$. De *sampling frequency* $f_s$ is het aantal samples per seconde.

$ f_s = 1 / T $

met:
- $f_s$ --- sampling frequency [Hz]
- $T$ --- sampling period [s]

Tussen twee samples is de signaalwaarde onbekend. Omdat een snel signaal in die tussentijd sterk verandert, hangt de sampling frequency $f_s$ af van de hoogste frequentie in het signaal.

#frm(
  "Sampling theorem",
  $f_s > 2 f_"bw,in"$,
  [Sample meer dan twee keer sneller dan de hoogste frequentie in het signaal.],
)

met:
- $f_s$ --- sampling frequency [Hz]
- $f_"bw,in"$ --- bandbreedte van het ingangssignaal [Hz]

De helft van de sampling frequency $f_s$ heet de *Nyquist-frequentie*. Frequenties onder $f_s \/ 2$ blijven juist, terwijl frequenties boven $f_s \/ 2$ *aliasing* veroorzaken (@sec:aliasing).

Soms zie je de voorwaarde $f_s >= 2 f_"bw,in"$ als grenswaarde, maar voor een zuivere sinus is het strikte ongelijkheidsteken nodig. Bij exact $f_s = 2 f_"bw,in"$ neem je maar twee samples per periode. Als die samples op de nuldoorgangen vallen, dan meet je overal nul. In de praktijk kies je de sampling frequency $f_s$ ongeveer $5$ tot $10$ keer groter dan de hoogste signaalfrequentie $f_"max"$ (voor een signaal vanaf $0 "Hz"$ is dat de bandbreedte $f_"bw,in"$). Een echt anti-aliasingfilter (@ch:signaalconditionering) heeft namelijk geen oneindig steile overgang, waardoor hogere stoorfrequenties ruimte nodig hebben om uitgedempt te zijn vóór $f_s \/ 2$.

#examenbox[Valkuil: Nyquist eist strikt $f_s > 2 f_"max"$, omdat je bij exact $2 f_"max"$ op alle nuldoorgangen kunt samplen en dan overal nul meet. Oefenvraag: zie @sec:ex-mc-sampling.]

== Aliasing <sec:aliasing>

*Aliasing* treedt op als een te hoge frequentie als een lagere, valse frequentie in de samples verschijnt. Als je te traag samplet, dan passen dezelfde meetpunten namelijk op een veel tragere sinus. Je kunt het echte signaal achteraf niet meer van die valse sinus onderscheiden.

=== Tijddomein en frequentiedomein <sec:alias-tijd>

In het tijddomein (@fig:L19-alias-tijd) samplet de ADC vier sinussen met sampling frequency $f_s = 50 "Hz"$. De frequenties onder de Nyquist-frequentie $f_s \/ 2 = 25 "Hz"$ (5, 10 en 20 Hz) volgen de echte golfvorm. De 60 Hz-sinus valt echter op dezelfde meetpunten als een sinus van 10 Hz.

#figure(
  image("assets/L19-alias-tijd.png", width: 10.5cm),
  caption: [5, 10, 20 en 60 Hz gesampled op 50 Hz: 60 Hz oogt als 10 Hz],
  label: <fig:L19-alias-tijd>,
)

De oorzaak is dat sinussen met verschillende frequentie dezelfde samples kunnen geven. Op sampletijdstip $t = n \/ f_s$ (met sample-index $n = 0, 1, 2, dots$) verschilt de fase $2 pi f t$ van een signaal met frequentie $f$ en die van een signaal met frequentie $f - k f_s$ precies $2 pi k n$. Dat is een geheel aantal periodes, dus beide sinussen leveren exact dezelfde samples. Een negatieve frequentie $f - k f_s$ keert alleen het teken van de sinus om ($180 degree$ faseverschuiving) maar behoudt dezelfde frequentiewaarde, en daarom telt de absolute waarde.

Omdat de samples een frequentie $f$ niet van $f plus.minus k f_s$ onderscheiden, herhaalt samplen het oorspronkelijke spectrum $X(f)$ in het gesamplede spectrum $Y(f)$ rond elk veelvoud van de sampling frequency $f_s$ ($0, plus.minus f_s, plus.minus 2 f_s, dots$). @fig:L19-alias-freq toont dat in het frequentiedomein. Bij *oversampling* ($f_s > 2 f_"bw,in"$) blijven de kopieën gescheiden, en bij de *Nyquist-grens* (*Nyquist sampling*, $f_s = 2 f_"bw,in"$) raken ze elkaar juist. Bij *undersampling* ($f_s < 2 f_"bw,in"$) overlappen de kopieën, waardoor alles boven de Nyquist-frequentie $f_s \/ 2$ terugvouwt in de meetband.

#figure(
  image("assets/L19-alias-freq.png", width: 10.5cm),
  caption: [Oversampling, Nyquist en undersampling in het spectrum],
  label: <fig:L19-alias-freq>,
)

De valse frequentie in de meetband heet de aliasfrequentie $f_"alias"$:

#frm(
  "Aliasfrequentie",
  $f_"alias" = |f - k f_s|$,
  [Kies geheel getal $k$ zo dat de aliasfrequentie $f_"alias"$ tussen $0$ en $f_s \/ 2$ ligt.],
)

met:
- $f_"alias"$, $f$, $f_s$ --- aliasfrequentie, werkelijke frequentie en sampling frequency [Hz]
- $k$ --- geheel getal waarvoor $k f_s$ het dichtst bij $f$ ligt [-]

#oefening(title: "Aliasfrequentie bij 2300 Hz op 1 kHz")[
  *Gegeven:* signaalfrequentie $f = 2300 "Hz"$ en sampling frequency $f_s = 1000 "Hz"$.

  *Gevraagd:* de aliasfrequentie $f_"alias"$ in de gesamplede data.

  *Oplossing:*
  De Nyquist-frequentie is $f_s \/ 2 = 500 "Hz"$. Met geheel getal $k = 1$ geeft de formule $f_"alias" = |f - k f_s| = |2300 - 1 dot 1000| = 1300 "Hz"$, wat nog boven $500 "Hz"$ ligt. Met geheel getal $k = 2$ vind je het juiste resultaat.
  $ f_"alias" = |f - k f_s| = |2300 - 2 dot 1000| = 300 "Hz" $

  *Kerninzicht:* pas geheel getal $k$ aan totdat de aliasfrequentie $f_"alias"$ tussen $0$ en de Nyquist-frequentie $f_s \/ 2$ valt (een tweede voorbeeld met $900 "Hz"$ staat in @ch:examenvragen).
]

=== Anti-aliasingfilter <sec:anti-alias>

Een *anti-aliasingfilter* is een laagdoorlaatfilter dat alle frequenties boven de Nyquist-frequentie $f_s \/ 2$ dempt vóór de sampling. Het filter moet vóór de ADC staan, omdat aliasing bij het samplen zelf ontstaat. Een component van $1300 "Hz"$ geeft bij een sampling frequency van $1 "kHz"$ dezelfde samples als een echt signaal van $300 "Hz"$. Een digitaal filter na de ADC kan beide signalen dus niet meer scheiden. De werking van het filter staat in @ch:signaalconditionering.

De andere examenvragen over sampling en aliasing staan in @ch:examenvragen.
