#import "../../school-template.typ": *

// BRON: slides 17.Sampling_theorem | lesvideo 10 (NL en Eng) | examenvragen E2, E6, E7

= Sampling en aliasing <ch:sampling>

Een ADC (@ch:adc) leest het continue signaal $S(t)$ alleen op vaste tijdstippen en levert zo de *samples* $S_i$ (@fig:L19-sampling). Wat het signaal tussen twee samples doet, weet de computer niet. Hoe sneller het signaal verandert, hoe vaker je dus moet samplen.

#figure(
  image("assets/L19-sampling.png", width: 8.0cm),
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

#examenbox[Op het examen is de voorwaarde *strikt* groter: $f_s > 2 f_"bw,in"$. Bij exact $2 f_"bw,in"$ kun je namelijk net op alle nuldoorgangen samplen en dan overal nul meten. Oefenvraag: zie @sec:ex-mc-sampling.]

In de praktijk kies je $f_s$ ruim hoger, volgens de docent *3 tot 5 keer* de hoogste frequentie. Een echt filter snijdt namelijk niet scherp af (@sec:anti-alias). Veel hoger kost snellere en duurdere hardware.

== Aliasing <sec:aliasing>

Stel dat je een sinus van $950 "Hz"$ samplet met $f_s = 1000 "Hz"$, dus met amper meer dan één sample per periode. De samples vormen dan een trage sinus van $50 "Hz"$, het verschil van beide frequenties. Die *aliasing* is een dubbel probleem: je ziet de $950 "Hz"$ niet meer én er verschijnt een frequentie die nooit in het signaal zat. Op dezelfde manier lijkt een $900 "Hz"$-sinus op $100 "Hz"$ (@fig:L19-alias).

#figure(
  fig-canvas(length: 1cm, {
    import cetz.draw: *
    // x: 10 ms over 12 cm
    let golf(f, teken, kleur, dik) = line(
      ..range(0, 601).map(i => {
        let t = i / 600 * 10
        (t * 1.2, teken * calc.sin(2 * calc.pi * f * t * 1rad))
      }),
      stroke: dik + kleur,
    )
    line((0, 0), (12.4, 0), mark: (end: ">", fill: black), stroke: 0.6pt)
    content((12.7, 0), $t$)
    golf(0.9, 1, schoolGray, 0.6pt)
    golf(0.1, -1, schoolRed, 1.4pt)
    for n in range(0, 11) {
      circle((n * 1.2, calc.sin(2 * calc.pi * 0.9 * n * 1rad)), radius: 0.09, fill: black)
    }
    content((2.6, -1.5), text(size: 8pt, fill: schoolGray)[echt signaal: $900 "Hz"$])
    content((6.2, -1.5), text(size: 8pt)[● samples])
    content((9.6, -1.5), text(size: 8pt, fill: schoolRed)[wat je denkt te zien: $100 "Hz"$])
  }),
  caption: [Aliasing van $900 "Hz"$ naar $100 "Hz"$ bij $f_s = 1000 "Hz"$],
  label: <fig:L19-alias>,
)

=== Tijddomein en frequentiedomein <sec:alias-tijd>

Aliasing zie je zowel in de samples zelf als in het spectrum. Eerst de samples, voor vier sinussen (@fig:L19-alias-tijd):

#figure(
  image("assets/L19-alias-tijd.png", width: 9.5cm),
  caption: [Vier sinussen gesampled met $f_s = 50 "Hz"$],
  label: <fig:L19-alias-tijd>,
)

Bij $f_s = 50 "Hz"$ is de Nyquist-frequentie $25 "Hz"$. In de figuur zijn de sinussen van 5, 10 en 20 Hz daarom nog uit hun samples te herkennen, maar die van $60 "Hz"$ oogt als $10 "Hz"$.

De samples vallen op $t = n \/ f_s$, met $n$ het volgnummer van de sample. Tussen de frequenties $f$ en $f - k f_s$, met $k$ een geheel getal, verschilt de fase op zo'n tijdstip:

$ 2 pi f n / f_s - 2 pi (f - k f_s) n / f_s = 2 pi k n $

Dat is een geheel aantal periodes, dus leveren beide sinussen dezelfde samples. De computer kan ze daarom niet onderscheiden. Komt $f - k f_s$ negatief uit, dan keert enkel het teken van de sinus om ($180 degree$ verschoven), dus telt de absolute waarde.

In het spectrum betekent dat: samplen kopieert het spectrum $X(f)$ van het signaal rond elk veelvoud van $f_s$. Het resultaat is $Y(f)$ (@fig:L19-alias-freq).

#figure(
  image("assets/L19-alias-freq.png", width: 10.5cm),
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
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    let vul = schoolBlue.lighten(88%)
    let lijn = 0.9pt + schoolBlue
    let as_(x, y, w) = {
      fig-pijl-lijn((x - w, y), (x + w, y), dubbel: false)
      fig-pijl-lijn((x, y), (x, y + 1.15), dubbel: false)
      content((x + w + 0.15, y), $f$)
    }
    let trap(x, y) = line((x - 0.6, y), (x - 0.3, y + 0.65), (x + 0.3, y + 0.65), (x + 0.6, y), fill: vul, stroke: lijn)
    let nyq(x, y) = {
      content((x - 0.45, y - 0.27), text(size: 7pt)[$-f_s \/ 2$])
      content((x + 0.45, y - 0.27), text(size: 7pt)[$f_s \/ 2$])
    }
    // ingangsspectrum
    trap(1.1, 2.3); as_(1.1, 2.3, 1.0)
    content((1.1, 3.75), text(size: 7.5pt)[Input spectrum])
    // gefilterd spectrum
    line((6.0, 2.3), (6.0, 2.77), (6.12, 2.95), (6.68, 2.95), (6.8, 2.77), (6.8, 2.3), fill: vul, stroke: lijn)
    as_(6.4, 2.3, 1.0); nyq(6.4, 2.3)
    content((6.4, 3.75), text(size: 7.5pt)[Filtered spectrum])
    // herhaald spectrum (kopieën van het gefilterde spectrum binnen [-f_s/2, +f_s/2])
    let filt(x, y) = line((x - 0.4, y), (x - 0.4, y + 0.47), (x - 0.28, y + 0.65), (x + 0.28, y + 0.65), (x + 0.4, y + 0.47), (x + 0.4, y), fill: vul, stroke: lijn)
    for dx in (-1.1, 0, 1.1) { filt(12.1 + dx, 2.3) }
    as_(12.1, 2.3, 2.0); nyq(12.1, 2.3)
    content((12.1, 3.75), text(size: 7.5pt)[Replicated spectrum])
    // blokschema
    content((0.5, 0.9), text(size: 8pt)[Analog \ signal])
    fig-pijl-lijn((1.3, 0.9), (2.9, 0.9), dubbel: false)
    fig-blok((2.9, 0.3), (5.1, 1.5), text(size: 8pt)[Ideal \ low-pass filter], "lp", vul: vul)
    fig-pijl-lijn((5.1, 0.9), (8.5, 0.9), dubbel: false)
    content((6.8, 1.25), text(size: 7.5pt)[Band-limited signal])
    fig-blok((8.5, 0.3), (10.7, 1.5), text(size: 8pt)[Sampler and \ quantizer], "sq", vul: vul)
    fig-pijl-lijn((10.7, 0.9), (12.4, 0.9), dubbel: false)
    content((13.2, 0.9), text(size: 8pt)[Digital \ signal])
    // filterkarakteristiek
    rect((3.55, -1.35), (4.45, -0.65), fill: vul, stroke: lijn)
    as_(4.0, -1.35, 1.0); nyq(4.0, -1.35)
  }),
  caption: [Laagdoorlaatfilter vóór de sampler en quantizer],
  label: <fig:L19-anti-aliasing>,
)

De *cutoff frequency* van het filter ligt op $f_s \/ 2$ of lager. Audio tot $20 "kHz"$ filter je dus op $20 "kHz"$ en sample je met minstens 40 kS/s.

Het ideale filter laat alles onder de cutoff frequency door en niets erboven, maar dat bestaat alleen wiskundig. Een echt filter dempt geleidelijk, waardoor er nog frequenties boven de cutoff doorkomen. Daarom moet $f_s$ groter zijn naarmate het filter slechter is.

- *RC-filter:* goedkoop, maar flauwe overgang en meestal onvoldoende.
- *Chebyshev-filter met op-amps:* veel steiler, met rimpel en toch niet perfect.

Elk filter vertraagt ook het signaal, dus filteren zonder vertraging bestaat niet.

Welke cutoff frequency je nodig hebt, haal je uit een frequentieanalyse (Fourier, power spectrum) van het gemeten signaal. Ze toont tot waar het nuttige signaal reikt en waar stoorpieken zitten. Daarop kies je een low-pass, high-pass (alleen hoge frequenties, zoals trillingen bovenop een trage beweging), band-pass (alleen een band) of notch (één band wegnemen), zoals in @fig:L19-filtertypes. Een *notch* filter snijdt één smalle stoorpiek weg, zoals $50 "Hz"$-netbrom, zonder de rest van het signaal aan te tasten.

#figure(
  fig-canvas(length: 0.9cm, {
    import cetz.draw: *
    let paneel(x, y, titel, kleur, ..punten) = {
      fig-pijl-lijn((x, y), (x + 4.3, y), dubbel: false)
      fig-pijl-lijn((x, y), (x, y + 2.1), dubbel: false)
      content((x + 2.1, y + 2.15), text(weight: "bold", fill: kleur)[#titel])
      line(..punten.pos().map(q => (x + q.at(0), y + q.at(1))), stroke: 1.4pt + kleur)
      content((x + 4.3, y - 0.25), text(size: 7pt)[$f$])
      content((x - 0.35, y + 1.9), text(size: 7pt)[$|H|$])
    }
    paneel(0, 3.0, "Low pass", schoolBlue, (0, 1.5), (2.2, 1.5), (3.9, 0))
    paneel(5.6, 3.0, "High pass", schoolOrange, (0, 0), (1.7, 1.5), (3.9, 1.5))
    paneel(0, 0, "Band pass", schoolGreen.darken(15%), (0, 0), (1.1, 1.5), (2.8, 1.5), (3.9, 0))
    paneel(5.6, 0, "Notch", deepblue, (0, 1.5), (0.6, 1.5), (1.7, 0), (2.4, 0), (3.5, 1.5), (3.9, 1.5))
  }),
  caption: [Laagdoorlaat, hoogdoorlaat, banddoorlaat en notch],
  label: <fig:L19-filtertypes>,
)
