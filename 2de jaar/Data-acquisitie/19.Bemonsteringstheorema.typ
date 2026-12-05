#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: ENKEL SLIDES: Sampling_theorem.pdf | examenvragen (E2, E6, E7)

= Sampling en aliasing <ch:sampling>

== Sampling theorem <sec:nyquist>

Het *sampling theorem* (Nyquist-Shannon) zegt hoe snel je een signaal moet samplen om het nog te kunnen reconstrueren. In een meetketen gaat het sensorsignaal via signal conditioning naar een ADC (@ch:adc) en dan naar de computer. De ADC leest het signaal $S(t)$ alleen op vaste tijdstippen en geeft zo de *samples* $S_i$. De tijd tussen twee samples is de *sampling period* $T$. De *sampling frequency* $f_s$ is het aantal samples per seconde:

$ f_s = 1 / T $

met:
- $f_s$ --- sampling frequency [Hz]
- $T$ --- sampling period [s]

Tussen twee samples is de waarde onbekend. Een snel signaal verandert in die tijd veel, dus de nodige $f_s$ hangt af van de hoogste frequentie in het signaal:

#frm(
  "Sampling theorem",
  $f_s > 2 f_"bw,in"$,
  [Sample meer dan twee keer sneller dan de hoogste frequentie in het signaal.],
)

met:
- $f_s$ --- sampling frequency [Hz]
- $f_"bw,in"$ --- bandbreedte van het ingangssignaal [Hz]

De helft van $f_s$ heet de *Nyquist-frequentie*. Frequenties onder $f_s \/ 2$ blijven correct. Frequenties erboven veroorzaken aliasing (@sec:aliasing).

Soms staat $f_s >= 2 f_"bw,in"$ als grenswaarde genoteerd, maar het ongelijkheidsteken is strikt voor een zuivere sinus. Bij exact $f_s = 2 f_"bw,in"$ neem je maar twee samples per periode, zodat alle samples op de nuldoorgangen kunnen vallen en je overal $0$ meet. In de praktijk kies je $f_s$ ongeveer $5$ tot $10$ keer de hoogste signaalfrequentie $f_"max"$, omdat een echt anti-aliasingfilter (@ch:signaalconditionering) geen oneindig steile flank heeft.

#examenvraag("25-26 / oefenvraag E7", [Waarom eist Nyquist $f_s > 2 f_"max"$ en niet $f_s >= 2 f_"max"$?],
  opties: (
    [om een veiligheidsmarge te hebben],
    [omdat je een sinus die exact op $f_s \/ 2$ ligt niet kunt reconstrueren: je kunt op de nuldoorgangen samplen en dan meet je overal nul],
    [omdat de ADC tijd nodig heeft],
    [omdat het filter niet ideaal is],
  ),
  juist: "B",
)[Bij exact $2 f_"max"$ hangt het resultaat van de fase af en kan elk sample op een nuldoorgang vallen. A, C en D verklaren waarom je praktisch $5$ tot $10 times f_"max"$ kiest, niet het strikte ongelijkheidsteken.]

== Aliasing <sec:aliasing>

*Aliasing* is het verschijnen van een te hoge frequentie als een lagere, valse frequentie in de gesamplede data. Bij te traag samplen passen dezelfde meetpunten namelijk op een veel tragere sinus, zodat je achteraf het echte signaal niet meer kunt onderscheiden.

=== Tijddomein en frequentiedomein <sec:alias-tijd>

In het tijddomein (@fig:L19-alias-tijd) worden vier sinussen bemonsterd met een sampling frequency $f_s = 50 "Hz"$. De frequenties onder de Nyquist-frequentie $f_s \/ 2 = 25 "Hz"$ (5, 10 en 20 Hz) volgen de echte golf, maar de 60 Hz-sinus valt op dezelfde meetpunten als een sinus van 10 Hz. In het frequentiedomein (@fig:L19-alias-freq) herhaalt samplen het spectrum rond elk veelvoud van $f_s$. Bij *oversampling* ($f_s > 2 f_"bw,in"$) blijven de kopieën gescheiden, bij *Nyquist* ($f_s = 2 f_"bw,in"$) raken ze elkaar, en bij *undersampling* ($f_s < 2 f_"bw,in"$) overlappen ze en vouwt alles boven $f_s \/ 2$ terug in de meetband.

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

Op elk samplemoment $t = n \/ f_s$ verandert het aftrekken van $k f_s$ de fase met een geheel aantal periodes ($2 pi k n$), waardoor beide frequenties exact dezelfde samples geven. Een negatief verschil keert enkel de fase om, vandaar de absolute waarde:

#frm(
  "Aliasfrequentie",
  $f_"alias" = |f - k f_s|$,
  [Kies het gehele getal $k$ zo dat $f_"alias"$ tussen $0$ en $f_s \/ 2$ ligt.],
)

met:
- $f_"alias"$, $f$, $f_s$ --- waargenomen aliasfrequentie, werkelijke frequentie en sampling frequency [Hz]
- $k$ --- geheel getal waarvoor $k f_s$ het dichtst bij $f$ ligt [-]

#oefening(title: "Aliasfrequentie bij 2300 Hz op 1 kHz")[
  *Gegeven:* signaalfrequentie $f = 2300 "Hz"$ en sampling frequency $f_s = 1000 "Hz"$.

  *Gevraagd:* de frequentie $f_"alias"$ die in de data verschijnt.

  *Oplossing:*
  De Nyquist-frequentie is $f_s \/ 2 = 500 "Hz"$. Met $k = 1$ geeft $f_"alias" = |f - k f_s| = |2300 - 1000| = 1300 "Hz"$, nog boven $500 "Hz"$. Met $k = 2$:
  $ f_"alias" = |f - k f_s| = |2300 - 2 dot 1000| = 300 "Hz" $

  *Kerninzicht:* blijf $k$ aanpassen tot $f_"alias"$ tussen $0$ en $f_s \/ 2$ valt (een tweede voorbeeld met $900 "Hz"$ staat in @ch:examenvragen).
]

=== Anti-aliasingfilter <sec:anti-alias>

Een *anti-aliasingfilter* is een laagdoorlaatfilter dat alles boven $f_s \/ 2$ dempt vóór de sampling. Het moet vóór de ADC staan, omdat aliasing bij het samplen zelf ontstaat. Een component van 1300 Hz geeft op 1 kHz dezelfde samples als een echt signaal van 300 Hz. Een digitaal filter na de ADC kan die twee dus niet meer scheiden. De uitwerking van het filter staat in @ch:signaalconditionering.

De andere examenvragen over sampling en aliasing staan in @ch:examenvragen.
