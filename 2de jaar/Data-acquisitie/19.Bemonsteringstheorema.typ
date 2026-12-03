#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: ENKEL SLIDES: Sampling_theorem.pdf | examenvragen (E2, E6, E7)

= Sampling en aliasing <ch:sampling>

== Bemonsteringstheorema <sec:nyquist>

Het *bemonsteringstheorema* (Nyquist-Shannon) zegt hoe snel je een signaal moet bemonsteren om het nog te kunnen reconstrueren. In een meetketen gaat het sensorsignaal via signaalconditionering naar een ADC (@ch:adc) en dan naar de computer. De ADC leest het signaal $S(t)$ alleen op vaste tijdstippen en geeft zo de *samples* $S_i$. De tijd tussen twee samples is de *bemonsteringsperiode* $T$. De *bemonsteringsfrequentie* $f_s$ is het aantal samples per seconde:

$ f_s = 1 / T $

met:
- $f_s$ --- bemonsteringsfrequentie [Hz]
- $T$ --- bemonsteringsperiode [s]

Tussen twee samples is de waarde onbekend. Een snel signaal verandert in die tijd veel, dus de nodige $f_s$ hangt af van de hoogste frequentie in het signaal:

#frm(
  "Bemonsteringstheorema",
  $f_s > 2 f_"bw,in"$,
  [Bemonster meer dan twee keer sneller dan de hoogste frequentie in het signaal.],
)

met:
- $f_s$ --- bemonsteringsfrequentie [Hz]
- $f_"bw,in"$ --- bandbreedte van het ingangssignaal [Hz]

De helft van $f_s$ heet de *Nyquist-frequentie*. Frequenties onder $f_s \/ 2$ blijven correct. Frequenties erboven veroorzaken aliasing (@sec:aliasing).

Het ongelijkheidsteken is strikt. Bij exact $f_s = 2 f_"bw,in"$ neem je maar twee samples per periode van de hoogste frequentie, en de fase bepaalt welke punten je raakt. Valt elk sample op een nuldoorgang, dan meet je overal 0 en kun je de sinus niet reconstrueren.

In de praktijk kies je $f_s$ ongeveer $5$ tot $10$ keer de hoogste signaalfrequentie $f_"max"$. Het anti-aliasingfilter (@ch:signaalconditionering) heeft namelijk geen oneindig steile flank. Ruim bemonsteren laat plaats voor die flank tussen de doorlaatband en $f_s \/ 2$.

#examenvraag("25-26 / oefenvraag E7", [Waarom eist Nyquist $f_s > 2 f_"max"$ en niet $f_s >= 2 f_"max"$?],
  opties: (
    [om een veiligheidsmarge te hebben],
    [omdat je een sinus die exact op $f_s \/ 2$ ligt niet kunt reconstrueren: je kunt op de nuldoorgangen bemonsteren en dan meet je overal nul],
    [omdat de ADC tijd nodig heeft],
    [omdat het filter niet ideaal is],
  ),
  juist: "B",
)[Bij exact $2 f_"max"$ bepaalt de fase of je de toppen of de nuldoorgangen raakt. Bij de nuldoorgangen is het resultaat 0 en gaat het signaal verloren. A, C en D beschrijven praktische problemen. Die verklaren waarom je in de praktijk $5$ tot $10 times f_"max"$ neemt, maar niet het strikte ongelijkheidsteken.]

== Aliasing <sec:aliasing>

*Aliasing* betekent dat een te hoge frequentie als een lagere frequentie in de bemonsterde data verschijnt. Bij te trage bemonstering passen de samples even goed op een veel tragere sinus. Achteraf weet je daardoor niet meer welke van de twee het echte signaal was.

=== Tijddomein <sec:alias-tijd>

#figure(
  image("assets/L19-alias-tijd.png", width: 10.5cm),
  caption: [Sinussen van 5, 10, 20 en 60 Hz bemonsterd op 50 Hz (slide 5). De 60 Hz-sinus geeft dezelfde samples als een sinus van 10 Hz.],
  label: <fig:L19-alias-tijd>,
)

Bij $f_s = 50 "Hz"$ hebben de sinussen van 5 Hz en 10 Hz genoeg samples per periode. De sinus van 20 Hz ligt nog onder $f_s \/ 2 = 25 "Hz"$, waardoor 2,5 samples per periode volstaan. De sinus van 60 Hz ligt erboven. Zijn samples vallen op dezelfde punten als die van een sinus van 10 Hz, dus je leest 10 Hz af.

=== Frequentiedomein <sec:alias-freq>

#figure(
  image("assets/L19-alias-freq.png", width: 85%),
  caption: [Spectrum bij $f_s > 2 f_"bw,in"$ (oversampling), $f_s = 2 f_"bw,in"$ (Nyquist) en $f_s < 2 f_"bw,in"$ (undersampling) (slide 6).],
  label: <fig:L19-alias-freq>,
)

Bemonsteren herhaalt het spectrum van het signaal rond elk veelvoud van $f_s$, dus rond $0$, $f_s$, $2 f_s$ enzovoort. Bij $f_s > 2 f_"bw,in"$ (*oversampling*) blijft er ruimte tussen de kopieën, waardoor een ideaal laagdoorlaatfilter het oorspronkelijke signaal terugwint. Bij $f_s = 2 f_"bw,in"$ (*Nyquist*) raken de kopieën elkaar. Bij $f_s < 2 f_"bw,in"$ (*undersampling*) overlappen ze. Frequenties boven $f_s \/ 2$ vouwen dan terug in de band van $0$ tot $f_s \/ 2$ en zijn niet meer te scheiden van het echte signaal.

De frequentie die je na het terugvouwen ziet, volgt uit de samples zelf. Sample $n$ valt op $t = n \/ f_s$. Trek je van de signaalfrequentie $f$ een geheel aantal keer $f_s$ af, dan verschilt de fase op elk sample een geheel aantal periodes:

$ sin(2 pi (f - k f_s) n / f_s) = sin(2 pi f n / f_s - 2 pi k n) = sin(2 pi f n / f_s) $

Beide frequenties geven dus dezelfde samples. Een negatief verschil verschijnt als dezelfde positieve frequentie met een andere fase, vandaar de absolute waarde:

#frm(
  "Aliasfrequentie",
  $f_"alias" = |f - k f_s|$,
  [Kies $k$ zo dat $f_"alias"$ tussen 0 en $f_s \/ 2$ ligt.],
)

met:
- $f_"alias"$ --- frequentie die je in de data ziet [Hz]
- $f$ --- werkelijke frequentie van het signaal [Hz]
- $f_s$ --- bemonsteringsfrequentie [Hz]
- $k$ --- geheel getal waarvoor $k f_s$ het dichtst bij $f$ ligt [-]

#oefening(title: "Aliasfrequentie bij 900 Hz op 1 kHz")[
  *Gegeven:* $f = 900 "Hz"$, $f_s = 1000 "Hz"$.

  *Gevraagd:* de frequentie $f_"alias"$ in de data.

  *Oplossing:*
  Vergelijk eerst $f$ met de Nyquist-frequentie:
  $ f_s / 2 = 1000 / 2 = 500 "Hz" $
  Omdat $900 "Hz" > 500 "Hz"$ treedt aliasing op. Het veelvoud $k f_s$ het dichtst bij $f$ hoort bij $k = 1$:
  $ f_"alias" = |f - k f_s| = |900 - 1 dot 1000| = 100 "Hz" $
  Het resultaat ligt onder $500 "Hz"$, dus $k$ is juist gekozen.

  *Kerninzicht:* om 900 Hz correct te meten heb je $f_s > 2 f = 1800 "Hz"$ nodig.
]

#oefening(title: "Aliasfrequentie bij 2300 Hz op 1 kHz")[
  *Gegeven:* $f = 2300 "Hz"$, $f_s = 1000 "Hz"$.

  *Gevraagd:* de frequentie $f_"alias"$ in de data.

  *Oplossing:*
  Probeer de formule met $k = 1$:
  $ f_"alias" = |f - k f_s| = |2300 - 1 dot 1000| = 1300 "Hz" $
  Dat ligt nog boven $f_s \/ 2 = 500 "Hz"$, dus $k$ is te klein. Met $k = 2$ vind je:
  $ f_"alias" = |f - k f_s| = |2300 - 2 dot 1000| = 300 "Hz" $

  *Kerninzicht:* de juiste $k$ geeft altijd een resultaat tussen 0 en $f_s \/ 2$.
]

=== Anti-aliasingfilter <sec:anti-alias>

Een *anti-aliasingfilter* is een laagdoorlaatfilter dat alles boven $f_s \/ 2$ dempt vóór de bemonstering. Het moet vóór de ADC staan, omdat aliasing bij het bemonsteren zelf ontstaat. Een component van 1300 Hz geeft op 1 kHz dezelfde samples als een echt signaal van 300 Hz. Een digitaal filter na de ADC kan die twee dus niet meer scheiden. De uitwerking van het filter staat in @ch:signaalconditionering.

De andere examenvragen over sampling en aliasing staan in @ch:examenvragen.
