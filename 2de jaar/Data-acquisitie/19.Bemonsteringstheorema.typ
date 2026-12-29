#import "../../school-template.typ": *
#import "slidefiguur.typ": slide

// BRON: slides 17.Sampling_theorem | lesvideo 10 (NL en Eng) | examenvragen E2, E6, E7

= Sampling en aliasing <ch:sampling>

Een ADC (@ch:adc) leest het continue signaal $S(t)$ alleen op vaste tijdstippen en levert zo de *samples* $S_i$ (@fig:L19-sampling). Wat het signaal tussen twee samples doet, weet de computer niet. Hoe sneller het signaal verandert, hoe vaker je dus moet samplen.

#figure(
  slide("L19-sampling.png", 8cm,
    (27, 4, [continu signaal], schoolGreen),
    (24.5, 10.3, [samples], schoolBlue),
    (8, 56, [sampling period], black)),
  caption: [Samples $S_i$ van een continu signaal $S(t)$],
  label: <fig:L19-sampling>,
)

De tijd tussen twee samples is de *sampling period* $T$. De *sampling frequency* $f_s$ is het aantal samples per seconde:

$ f_s = 1 / T $

== Sampling theorem <sec:nyquist>

Het *sampling theorem* (Nyquist-Shannon) zegt hoeveel samples je minstens nodig hebt om het signaal achteraf te reconstrueren: meer dan twee per periode van de hoogste frequentie.

#frm(
  "Sampling theorem",
  $f_s > 2 f_"bw,in"$,
  [met $f_s$ de sampling frequency [Hz] en $f_"bw,in"$ de bandbreedte, de hoogste frequentie in het ingangssignaal [Hz].],
)

De helft van de sampling frequency, $f_s \/ 2$, heet de *Nyquist-frequentie*. Een component onder die grens blijft juist, een component erboven veroorzaakt aliasing.

#examenbox[De slide schrijft $f_s >= 2 f_"bw,in"$, maar het examen eist strikt $f_s > 2 f_"max"$. Bij exact $2 f_"max"$ kun je namelijk net op alle nuldoorgangen samplen en dan overal nul meten. Oefenvraag: zie @sec:ex-mc-sampling.]

In de praktijk kies je $f_s$ ruim hoger, volgens de docent *3 tot 5 keer* de hoogste frequentie. Een echt filter snijdt namelijk niet scherp af (@sec:anti-alias). Veel hoger kost snellere en duurdere hardware.

== Aliasing <sec:aliasing>

Stel dat je een sinus van $950 "Hz"$ samplet met $f_s = 1000 "Hz"$, dus met amper meer dan één sample per periode. De samples vormen dan een trage sinus van $50 "Hz"$, het verschil van beide frequenties. Die *aliasing* is een dubbel probleem: je ziet de $950 "Hz"$ niet meer én er verschijnt een frequentie die nooit in het signaal zat.

=== Tijddomein en frequentiedomein <sec:alias-tijd>

#figure(
  slide("L19-alias-tijd.png", 9.5cm, onder: 12pt,
    (22, 100.5, [60 Hz geeft dezelfde punten als 10 Hz (2de grafiek)], schoolRed)),
  caption: [Vier sinussen gesampled met $f_s = 50 "Hz"$],
  label: <fig:L19-alias-tijd>,
)

Bij $f_s = 50 "Hz"$ is de Nyquist-frequentie $25 "Hz"$. In @fig:L19-alias-tijd zijn de sinussen van 5, 10 en 20 Hz daarom nog uit hun samples te herkennen, maar die van $60 "Hz"$ oogt als $10 "Hz"$.

De samples vallen op $t = n \/ f_s$, met $n$ het volgnummer van de sample. Tussen de frequenties $f$ en $f - k f_s$, met $k$ een geheel getal, verschilt de fase op zo'n tijdstip:

$ 2 pi f n / f_s - 2 pi (f - k f_s) n / f_s = 2 pi k n $

Dat is een geheel aantal periodes, dus leveren beide sinussen dezelfde samples. De computer kan ze daarom niet onderscheiden. Komt $f - k f_s$ negatief uit, dan keert enkel het teken van de sinus om ($180 degree$ verschoven), dus telt de absolute waarde.

In het spectrum betekent dat: samplen kopieert het spectrum $X(f)$ van het signaal rond elk veelvoud van $f_s$. Het resultaat is $Y(f)$ (@fig:L19-alias-freq).

#figure(
  slide("L19-alias-freq.png", 10.5cm,
    (3, 10, [kopieën los], schoolGreen),
    (3, 87, [overlap: aliasing], schoolRed)),
  caption: [Spectrum na samplen voor drie waarden van $f_s$],
  label: <fig:L19-alias-freq>,
)

- *Oversampling* ($f_s > 2 f_"bw,in"$): kopieën blijven gescheiden.
- *Nyquist sampling* ($f_s = 2 f_"bw,in"$): kopieën raken elkaar juist (de *Nyquist-grens*).
- *Undersampling* ($f_s < 2 f_"bw,in"$): kopieën overlappen.

Bij overlap komt alles boven $f_s \/ 2$ gespiegeld in de meetband terecht en vermengt het zich met het echte signaal. De frequentie die je dan ziet, is de *aliasfrequentie*:

#frm(
  "Aliasfrequentie",
  $f_"alias" = |f - k f_s|$,
  [met $f_"alias"$ de schijnbare frequentie [Hz], $f$ de werkelijke frequentie [Hz], $f_s$ de sampling frequency [Hz] en $k$ het gehele getal waarvoor $f_"alias"$ tussen $0$ en $f_s \/ 2$ ligt [-].],
)

#oefening(title: "Aliasfrequentie bij 2300 Hz op 1 kHz")[
  *Gegeven:* $f = 2300 "Hz"$ en $f_s = 1000 "Hz"$.

  *Gevraagd:* de aliasfrequentie $f_"alias"$.

  *Oplossing:* de Nyquist-frequentie is $f_s \/ 2 = 500 "Hz"$. Met $k = 1$ krijg je een waarde die daar nog boven ligt:
  $ |2300 - 1 dot 1000| = 1300 "Hz" $
  Met $k = 2$ val je wel in de meetband:
  $ f_"alias" = |2300 - 2 dot 1000| = 300 "Hz" $

  Een tweede voorbeeld met $900 "Hz"$ staat in @sec:ex-mc-sampling.
]

== Anti-aliasingfilter <sec:anti-alias>

Een *anti-aliasingfilter* is een laagdoorlaatfilter (low-pass) vóór de ADC, dat alles boven $f_s \/ 2$ wegneemt (@fig:L19-anti-aliasing). Het moet vóór de ADC staan, omdat aliasing bij het samplen zelf ontstaat. Een component van $1300 "Hz"$ geeft op $1 "kHz"$ dezelfde samples als een echte $300 "Hz"$, dus een digitaal filter achteraf kan ze niet meer scheiden.

#figure(
  slide("L16-anti-aliasing.png", 10.5cm,
    (50, 82, [ideale steile flank bestaat niet], schoolRed),
    (79, 67, [sampler = ADC], schoolBlue)),
  caption: [Low-pass filter beperkt de bandbreedte vóór de sampler],
  label: <fig:L19-anti-aliasing>,
)

De *cutoff frequency* van het filter ligt op $f_s \/ 2$ of lager. Audio tot $20 "kHz"$ filter je dus op $20 "kHz"$ en sample je met minstens 40 kS/s.

Het ideale filter laat alles onder de cutoff frequency door en niets erboven, maar dat bestaat alleen wiskundig. Een echt filter dempt geleidelijk, waardoor er nog frequenties boven de cutoff doorkomen. Daarom moet $f_s$ groter zijn naarmate het filter slechter is.

- *RC-filter:* goedkoop, maar flauwe overgang en meestal onvoldoende.
- *Chebyshev-filter met op-amps:* veel steiler, met rimpel en toch niet perfect.

Elk filter vertraagt ook het signaal, dus filteren zonder vertraging bestaat niet.

Welke cutoff frequency je nodig hebt, haal je uit een frequentieanalyse (Fourier, power spectrum) van het gemeten signaal. Ze toont tot waar het nuttige signaal reikt en waar stoorpieken zitten. Daarop kies je een low-pass, high-pass (alleen hoge frequenties), band-pass (alleen een band) of notch (één band wegnemen).
