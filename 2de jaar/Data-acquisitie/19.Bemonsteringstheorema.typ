#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: ENKEL SLIDES: Sampling_theorem.pdf | examenvragen (E2, E6, E7)

= Sampling en aliasing <ch:sampling>

== Sampling theorem <sec:nyquist>

Het *sampling theorem* (Nyquist-Shannon) bepaalt hoe snel je een signaal moet samplen om het nog juist te reconstrueren. In de meetketen gaat het sensorsignaal via signal conditioning naar de ADC (@ch:adc) en daarna naar de computer. De ADC leest signaal $S(t)$ alleen op vaste tijdstippen en levert zo de *samples* $S_i$. De tijd tussen twee samples is de *sampling period* $T$. De *sampling frequency* $f_s$ is het aantal samples per seconde.

$ f_s = 1 / T $

met:
- $f_s$ --- sampling frequency [Hz]
- $T$ --- sampling period [s]

Tussen twee samples is de signaalwaarde onbekend. Omdat een snel signaal in die tussentijd sterk verandert, hangt sampling frequency $f_s$ af van de hoogste frequentie in het signaal.

#frm(
  "Sampling theorem",
  $f_s > 2 f_"bw,in"$,
  [Sample meer dan twee keer sneller dan de hoogste frequentie in het signaal.],
)

met:
- $f_s$ --- sampling frequency [Hz]
- $f_"bw,in"$ --- bandbreedte van het ingangssignaal [Hz]

De helft van sampling frequency $f_s$ heet de *Nyquist-frequentie*. Frequenties onder $f_s \/ 2$ blijven juist, terwijl frequenties boven $f_s \/ 2$ *aliasing* veroorzaken (@sec:aliasing).

Soms zie je de voorwaarde $f_s >= 2 f_"bw,in"$ als grenswaarde, maar voor een zuivere sinus is het strikte ongelijkheidsteken nodig. Bij exact $f_s = 2 f_"bw,in"$ neem je maar twee samples per periode. Als die samples op de nuldoorgangen vallen, dan meet je overal nul. In de praktijk kies je sampling frequency $f_s$ ongeveer $5$ tot $10$ keer groter dan de hoogste signaalfrequentie $f_"max"$. Een echt anti-aliasingfilter (@ch:signaalconditionering) heeft namelijk geen oneindig steile overgang.

#examenvraag("25-26 / oefenvraag E7", [Waarom eist Nyquist $f_s > 2 f_"max"$ en niet $f_s >= 2 f_"max"$?],
  opties: (
    [om een veiligheidsmarge te hebben],
    [omdat je een sinus die exact op $f_s \/ 2$ ligt niet kunt reconstrueren: je kunt op de nuldoorgangen samplen en dan meet je overal nul],
    [omdat de ADC tijd nodig heeft],
    [omdat het filter niet ideaal is],
  ),
  juist: "B",
)[Bij exact $2 f_"max"$ bepaalt de fase waar je samplet, waardoor elk sample op een nuldoorgang kan vallen. Opties A, C en D verklaren waarom je in de praktijk $5$ tot $10 times f_"max"$ kiest, niet waarom het teken strikt moet zijn.]

== Aliasing <sec:aliasing>

*Aliasing* treedt op als een te hoge frequentie als een lagere, valse frequentie in de samples verschijnt. Als je te traag samplet, dan passen dezelfde meetpunten namelijk op een veel tragere sinus. Je kunt het echte signaal achteraf niet meer van die valse sinus onderscheiden.

=== Tijddomein en frequentiedomein <sec:alias-tijd>

In het tijddomein (@fig:L19-alias-tijd) samplet de ADC vier sinussen met sampling frequency $f_s = 50 "Hz"$. De frequenties onder Nyquist-frequentie $f_s \/ 2 = 25 "Hz"$ (5, 10 en 20 Hz) volgen de echte golfvorm. De 60 Hz-sinus valt echter op dezelfde meetpunten als een sinus van 10 Hz.

In het frequentiedomein (@fig:L19-alias-freq) herhaalt samplen het spectrum rond elk veelvoud van sampling frequency $f_s$. Bij *oversampling* ($f_s > 2 f_"bw,in"$) blijven de kopieën gescheiden, en bij de *Nyquist-grens* ($f_s = 2 f_"bw,in"$) raken ze elkaar juist. Bij *undersampling* ($f_s < 2 f_"bw,in"$) overlappen de kopieën, waardoor alles boven Nyquist-frequentie $f_s \/ 2$ terugvouwt in de meetband.

#grid(
  columns: (1.1fr, 1fr),
  gutter: 0.8em,
  align: horizon,
  figure(
    image("assets/L19-alias-tijd.png", width: 100%),
    caption: [5, 10, 20 en 60 Hz gesampled op 50 Hz: 60 Hz oogt als 10 Hz (slide 5)],
    label: <fig:L19-alias-tijd>,
  ),
  figure(
    image("assets/L19-alias-freq.png", width: 100%),
    caption: [Oversampling, Nyquist en undersampling in het spectrum (slide 6)],
    label: <fig:L19-alias-freq>,
  ),
)

Op elk sampletijdstip $t = n \/ f_s$ verschuift het aftrekken van veelvoud $k f_s$ de fase met een geheel aantal periodes ($2 pi k n$). Beide frequenties geven dus exact dezelfde samples. Een negatief verschil keert alleen de fase om, wat de absolute waarde oplost.

#frm(
  "Aliasfrequentie",
  $f_"alias" = |f - k f_s|$,
  [Kies geheel getal $k$ zo dat aliasfrequentie $f_"alias"$ tussen $0$ en $f_s \/ 2$ ligt.],
)

met:
- $f_"alias"$, $f$, $f_s$ --- aliasfrequentie, werkelijke frequentie en sampling frequency [Hz]
- $k$ --- geheel getal waarvoor $k f_s$ het dichtst bij $f$ ligt [-]

#oefening(title: "Aliasfrequentie bij 2300 Hz op 1 kHz")[
  *Gegeven:* signaalfrequentie $f = 2300 "Hz"$ en sampling frequency $f_s = 1000 "Hz"$.

  *Gevraagd:* de aliasfrequentie $f_"alias"$ in de gesamplede data.

  *Oplossing:*
  De Nyquist-frequentie is $f_s \/ 2 = 500 "Hz"$. Met geheel getal $k = 1$ geeft de formule $f_"alias" = |2300 - 1000| = 1300 "Hz"$, wat nog boven $500 "Hz"$ ligt. Met geheel getal $k = 2$ vind je het juiste resultaat.
  $ f_"alias" = |f - k f_s| = |2300 - 2 dot 1000| = 300 "Hz" $

  *Kerninzicht:* pas geheel getal $k$ aan totdat aliasfrequentie $f_"alias"$ tussen $0$ en Nyquist-frequentie $f_s \/ 2$ valt (een tweede voorbeeld met $900 "Hz"$ staat in @ch:examenvragen).
]

=== Anti-aliasingfilter <sec:anti-alias>

Een *anti-aliasingfilter* is een laagdoorlaatfilter dat alle frequenties boven Nyquist-frequentie $f_s \/ 2$ dempt vóór de sampling. Het filter moet vóór de ADC staan, omdat aliasing bij het samplen zelf ontstaat. Een component van $1300 "Hz"$ geeft op $1 "kHz"$ dezelfde samples als een echt signaal van $300 "Hz"$. Een digitaal filter na de ADC kan beide signalen dus niet meer scheiden. De werking van het filter staat in @ch:signaalconditionering.

De andere examenvragen over sampling en aliasing staan in @ch:examenvragen.
