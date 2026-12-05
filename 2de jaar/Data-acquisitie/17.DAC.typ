#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/17.DAC.pdf | examenvragen 25-26 (vraag 4)

= DAC -- Digital to Analog Conversion <ch:dac>

== Basisstructuur <sec:dac-basis>

Een *DAC* (digital-to-analog converter) zet een binair getal om in een spanning of stroom $A$. De eenvoudigste DAC heeft 1 bit. Een schakelaar verbindt daarin de uitgang met de referentiespanning $V_"ref"$ (bit 1) of met massa (bit 0). Elke complexere DAC is opgebouwd uit zulke schakelaars.

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L17-thermometer.png", width: 100%),
    caption: [Thermometer-DAC: een 3-naar-7 decoder sluit $n$ van de 7 schakelaars (slide 7)],
    label: <fig:L17-thermometer>,
  ),
  [
    Bij de *thermometer-DAC* (fully decoded) zet een decoder het getal om naar een rij enen: $101$ wordt $0011111$. Elke 1 sluit een schakelaar, die een stroom $V_"ref" \/ R$ toevoegt. Voor een getal $n$ geeft dat

    #frm(
      "Thermometer-DAC",
      $A = n V_"ref" / R quad "met" 0 <= n <= 7$,
      [De uitgang is evenredig met het aantal gesloten schakelaars.],
    )

    met:
    - $A$ --- uitgangsstroom [A]
    - $n$ --- aantal gesloten schakelaars [-]
    - $R$ --- weerstand per schakelaar [$Omega$]
  ],
)

Voor alle schakelaararchitecturen geldt dat elke schakelaar zich als een kleine parasitaire condensator gedraagt. Samen met de weerstand $R$ vormt die een $R C$-tijdconstante: bij elke omschakeling moeten de condensatoren op- of ontladen, waardoor meer schakelaars de omzetting vertragen.

=== Binaire fractie <sec:dac-fractie>

Een binair getal $b_1 b_2 dots b_n$ wordt gelezen als een fractie $D$ tussen 0 en 1. Het eerste bit $b_1$ is het *MSB* (most significant bit) en weegt $1\/2$. Het laatste bit $b_n$ is het *LSB* (least significant bit) en weegt $1\/2^n$.

#frm(
  "DAC-uitgang",
  $A = K V_"ref" D quad "met" D = b_1 / 2^1 + b_2 / 2^2 + b_3 / 2^3 + dots + b_n / 2^n$,
  [De uitgang is de referentie, geschaald met $K$, vermenigvuldigd met de binaire fractie $D$. Met $K = 1$ en een code $c$ van $n$ bits is $D = c \/ 2^n$, dus $V_"out" = V_"ref" dot c \/ 2^n$.],
)

met:
- $A$ --- analoge uitgang, spanning of stroom [V of A] (het symbool $A$, niet de eenheid ampère)
- $K$ --- schaalfactor van de versterking [-]
- $V_"ref"$ --- referentiespanning [V]
- $D$ --- ingangswoord als decimale fractie [-]
- $b_i$ --- bit $i$ (0 of 1), met $b_1$ het MSB [-]

Voor $101$ is $D = 1\/2 + 0\/4 + 1\/8 = 0.625$. Dat is hetzelfde als $5\/8$ voor de code $5$ bij $n = 3$.

Gewoonlijk is $V_"ref"$ een vaste referentiespanning. Een *multiplying DAC* (digitale potentiometer) gebruikt daarentegen een veranderlijke analoge ingang $V_"input"$ als referentiespanning, zodat de uitgang het product is van het analoge signaal en het digitale woord: $A = K V_"input" D$.

#oefening(title: "Binaire fractie omzetten")[
  *Gegeven:* ingangswoord $1010$ en $K V_"ref" = 10 "V"$.

  *Gevraagd:* uitgangsspanning $A$.

  *Oplossing:*
  Elke bit $b_i$ van het $n$-bit woord telt mee met gewicht $2^(-i)$:
  $ D = sum_(i=1)^n b_i / 2^i quad quad A = K V_"ref" D $
  - *Stap 1, fractie:* $D = 1\/2 + 0\/4 + 1\/8 + 0\/16 = 0.5 + 0.125 = 0.625$.
  - *Stap 2, uitgang:* $A = K V_"ref" D = 10 times 0.625 = 6.25 "V"$.
  - *Check:* code $1010 = 10$, dus $10 \/ 16 = 0.625$. Dat klopt.

  *Kerninzicht:* een digitaal woord is een fractie van de referentie, en het MSB bepaalt alleen al de helft.
]

=== Dynamisch bereik <sec:dac-bereik>

Het dynamisch bereik vergelijkt de grootste uitgang met de kleinste stap. Het is de verhouding tussen de volle schaal $V_"FS"$ en 1 LSB. Omdat een DAC met $N$ bits $2^N$ niveaus heeft, hangt die verhouding alleen van het aantal bits af.

#frm(
  "Dynamisch bereik",
  $"DR" = V_"FS" / (1 "LSB") = 2^N \ arrow.r.double quad "DR"_"dB" = 20 log(2^N) approx 6 N "dB"$,
  [Elke extra bit verdubbelt het aantal niveaus en voegt 6 dB toe.],
)

met:
- $V_"FS"$ --- volle schaal [V]
- $N$ --- aantal bits [-]

Een 8-bit DAC bereikt 48 dB, een 16-bit DAC 96 dB (hi-fi).

Voor een gewenst dynamisch bereik van $"DR"_"dB" = 66 "dB"$ heb je dus $N approx "DR"_"dB" \/ 6 = 66 \/ 6 = 11$ bits nodig.

== Types DAC <sec:dac-types>

De thermometer-DAC is van nature monotoon, maar heeft voor $N$ bits wel $2^N - 1$ schakelaars en weerstanden nodig. Voor $8$ tot $16$ bit loopt dat aantal onhaalbaar op en vertragen alle schakelcapaciteiten de omzetting; daarom bestaan er compactere architecturen.

=== Binary weighted <sec:dac-binary>

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    In een *binary-weighted DAC* schakelt elke bit een weerstandstak tussen $V_"ref"$ en een sommeeropamp (summing amplifier), die alle takstromen optelt tot één uitgang. Elke bit krijgt een weerstand tweemaal zo groot als de vorige ($R$, $2R$, $4R$, tot $2^(N-1) R$), zodat elke tak een stroom levert volgens zijn bitgewicht. Bij 8 bit loopt de reeks al tot $128 R$, wat op een chip moeilijk nauwkeurig te maken is. Wijken de verhoudingen af, dan wordt de DAC *niet monotoon*: bij de overgang $011 arrow 100$ schakelt één grote MSB-tak aan terwijl alle kleinere LSB-takken uitgaan, waardoor de uitgang zelfs kan dalen terwijl de code stijgt.
  ],
  figure(
    image("assets/L17-binary-weighted.png", width: 95%),
    caption: [Binary-weighted DAC met weerstanden of stroombronnen (slide 13)],
    label: <fig:L17-binary-weighted>,
  ),
)

=== R-2R ladder <sec:dac-r2r>

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *R-2R ladder-DAC* gebruikt maar twee weerstandswaarden, $R$ en $2R$, in een ladderschakeling. Gelijke weerstanden zijn veel nauwkeuriger op elkaar af te stemmen (te matchen) dan een reeks die over $2^N$ varieert. Daarom lost de R-2R ladder het probleem van de grote weerstandsverhoudingen op. Zijn de weerstanden niet exact $R$ en $2R$, dan kan ook deze DAC niet monotoon zijn, bijvoorbeeld bij de overgang van $011$ naar $100$.
  ],
  figure(
    image("assets/L17-r2r.png", width: 100%),
    caption: [R-2R ladder-DAC: alleen $R$ en $2R$ (slide 14)],
    label: <fig:L17-r2r>,
  ),
)

=== Segmented <sec:dac-segmented>

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Een *segmented DAC* splitst het getal in twee delen. De MSB's (bijvoorbeeld 3 bits) gaan naar een thermometer-DAC, de LSB's (bijvoorbeeld 4 bits, zoals in @fig:L17-segmented) naar een binaire of R-2R-trap. De thermometer geeft grote stappen die zeker monotoon zijn, terwijl het binaire deel de fijne stappen levert.
  ],
  figure(
    image("assets/L17-segmented.png", width: 100%),
    caption: [Segmented DAC met weerstanden of stroombronnen: 3 MSB als thermometer, 4 LSB binair (slide 15)],
    label: <fig:L17-segmented>,
  ),
)

=== Oversampling en interpolerende DAC <sec:dac-oversampling>

Een *oversampling interpolating DAC* rekent met een digitaal interpolatiefilter extra tussenpunten uit. Daardoor werkt de DAC op een frequentie $K f_s$ in plaats van $f_s$, met een klok die uit een PLL (phase-locked loop) komt. Hetzelfde kwantisatieruisvermogen wordt zo uitgesmeerd over een $K$-maal bredere frequentieband; omdat het analoge filter het deel buiten de signaalband verwijdert, neemt de signaal-ruisverhouding (SNR, signal to noise ratio) toe.

Ook het laagdoorlaatfilter (anti-imaging filter) na de DAC mag eenvoudiger zijn. De spiegelspectra, kopieën van het signaalspectrum rond veelvouden van de updatefrequentie, liggen immers verder van het signaal.

#figure(
  fig-canvas(length: 0.92cm, {
    import cetz.draw: *
    // Boven: blokschema met PLL-klok K * f_s
    circle((0.35, 3.85), radius: 0.08, fill: white, stroke: 0.8pt + slate)
    content((0.05, 3.85), text(size: 7.5pt)[$N$-bits \ $@ f_s$])
    fig-pijl-lijn((0.43, 3.85), (1.35, 3.85), dubbel: false)
    line((0.72, 3.68), (0.95, 4.02), stroke: 0.7pt + slate)

    fig-blok((1.35, 3.15), (3.95, 4.55), text(size: 8pt)[Digitaal \ interpolatiefilter], "flt", vul: schoolBlue.lighten(93%))
    fig-pijl-lijn((3.95, 3.85), (5.05, 3.85), dubbel: false)
    line((4.38, 3.68), (4.62, 4.02), stroke: 0.7pt + slate)
    content((4.5, 4.32), text(size: 7pt)[$N$-bits \ $@ K f_s$])

    fig-blok((5.05, 3.15), (6.85, 4.55), text(size: 8pt)[DAC], "dac", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
    fig-pijl-lijn((6.85, 3.85), (7.6, 3.85), dubbel: false)
    fig-blok((7.6, 3.15), (9.8, 4.55), text(size: 8pt)[Anti-imaging \ filter], "aif", vul: schoolBlue.lighten(93%))
    fig-pijl-lijn((9.8, 3.85), (10.7, 3.85), dubbel: false)
    circle((10.78, 3.85), radius: 0.08, fill: white, stroke: 0.8pt + slate)
    content((11.55, 3.85), text(size: 7.5pt)[Analoge \ uitgang])

    // Kloklijn K * f_s vanaf PLL
    circle((1.15, 5.05), radius: 0.08, fill: white, stroke: 0.8pt + slate)
    content((0.75, 5.05), text(size: 7.5pt)[$K f_s$])
    line((1.23, 5.05), (5.95, 5.05), stroke: 0.8pt + slate)
    fig-pijl-lijn((2.65, 5.05), (2.65, 4.55), dubbel: false)
    fig-pijl-lijn((5.95, 5.05), (5.95, 4.55), dubbel: false)
    circle((2.65, 5.05), radius: 0.05, fill: slate, stroke: none)
    content((3.9, 5.3), text(size: 7pt, fill: slate)[uit PLL-klokvermenigvuldiger])

    // Onder links: (A) Nyquist
    let ax(x0, y0, lbl) = {
      fig-pijl-lijn((x0, y0), (x0 + 4.3, y0), dubbel: false)
      fig-pijl-lijn((x0, y0), (x0, y0 + 2.0), dubbel: false)
      content((x0 + 4.45, y0), text(size: 7.5pt)[$f$])
      content((x0 + 2.05, y0 + 2.15), text(size: 7.5pt, weight: "bold")[#lbl])
    }
    ax(0.6, 0.35, [(A) Nyquist])
    line((0.6, 1.35), (1.0, 1.35), (1.28, 0.35), stroke: 0.85pt + slate)
    line((1.72, 0.35), (2.0, 1.35), (2.8, 1.35), (3.08, 0.35), stroke: 0.85pt + slate)
    line((1.5, 0.35), (1.5, 1.85), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
    line((2.4, 0.35), (2.4, 1.85), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
    content((1.5, 0.0), text(size: 7pt)[$f_s \/ 2$])
    content((2.4, 0.0), text(size: 7pt)[$f_s$])
    // Steile filterhelling (rood)
    line((0.6, 1.65), (0.98, 1.65), (1.72, 0.35), stroke: 1.0pt + schoolRed)

    // Onder rechts: (B) Oversampling met interpolatie
    ax(6.2, 0.35, [(B) Oversampling met interpolatie])
    line((6.2, 1.35), (6.6, 1.35), (6.88, 0.35), stroke: 0.85pt + slate)
    line((8.9, 0.35), (9.18, 1.35), (9.95, 1.35), (10.22, 0.35), stroke: 0.85pt + slate)
    line((7.9, 0.35), (7.9, 1.85), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
    line((9.56, 0.35), (9.56, 1.85), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
    content((7.9, 0.0), text(size: 7pt)[$K f_s \/ 2$])
    content((9.56, 0.0), text(size: 7pt)[$K f_s$])
    // Flauwe filterhelling (rood)
    line((6.2, 1.65), (6.6, 1.65), (8.9, 0.35), stroke: 1.0pt + schoolRed)
    content((5.2, 1.85), text(size: 7pt, fill: schoolRed)[anti-imaging \ filterrespons])
  }),
  caption: [Oversampling DAC: interpolatiefilter, DAC en anti-imaging filter (slide 16)],
  label: <fig:L17-oversampling>,
)

=== Sigma-delta DAC <sec:dac-sigma-delta>

Een *sigma-delta DAC* ruilt nauwkeurige weerstanden in voor hoge snelheid: een 1-bit DAC in een terugkoppellus schakelt zo snel tussen $0$ en $1$ ($plus.minus V_"ref"$) dat de dichtheid aan enen het digitale getal weergeeft (bv. 75 % enen = $0.75 V_"ref"$). De integrator houdt de opgebouwde fout tussen doelwaarde en bitstroom bij, en een laagdoorlaatfilter strijkt de snelle pulsen glad tot het analoge signaal.

=== Counting / PWM-DAC <sec:dac-pwm>

Een *counting DAC* of *PWM-DAC* (pulse width modulated) maakt een blokgolf waarvan de duty cycle het digitale getal $D$ voorstelt. Een laagdoorlaatfilter neemt het gemiddelde. Dit ontwerp is strikt monotoon. De updatesnelheid en de resolutie zijn aan elkaar gekoppeld, omdat de teller bij meer bits langer moet tellen en de update dus trager is. De PWM zelf komt aan bod in @sec:pwm.

#grid(
  columns: (1.3fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    fig-canvas(length: 0.78cm, {
      import cetz.draw: *
      // Terugkoppellus sigma-delta modulator + 1-bit DAC
      content((0.35, 2.7), text(size: 7.5pt)[Input])
      circle((0.9, 2.7), radius: 0.07, fill: white, stroke: 0.8pt + slate)
      fig-pijl-lijn((0.97, 2.7), (1.72, 2.7), dubbel: false)
      circle((2.05, 2.7), radius: 0.33, fill: white, stroke: 0.8pt + slate)
      content((1.55, 2.92), text(size: 7.5pt)[$+$])
      content((2.28, 2.2), text(size: 7.5pt)[$-$])

      fig-pijl-lijn((2.38, 2.7), (3.1, 2.7), dubbel: false)
      line((3.1, 2.15), (3.1, 3.25), (4.25, 2.7), close: true, fill: schoolBlue.lighten(93%), stroke: 0.85pt + schoolBlue)
      content((3.45, 2.7), text(size: 9pt)[$integral$])
      content((3.65, 3.45), text(size: 7pt)[Integrator])

      line((4.25, 2.7), (4.9, 2.7), stroke: 0.8pt + slate)
      line((4.9, 2.15), (4.9, 3.25), (6.05, 2.7), close: true, fill: schoolTeal.lighten(92%), stroke: 0.85pt + schoolTeal)
      content((5.15, 2.9), text(size: 7pt)[$+$])
      content((5.15, 2.5), text(size: 7pt)[$-$])
      content((5.5, 3.45), text(size: 7pt)[Comparator])
      // Massa op comparator -
      line((4.9, 2.5), (4.6, 2.5), (4.6, 2.2), stroke: 0.7pt + slate)
      line((4.42, 2.2), (4.78, 2.2), (4.6, 1.98), close: true, fill: white, stroke: 0.7pt + slate)

      // Uitgang en bitstroom
      fig-pijl-lijn((6.05, 2.7), (7.15, 2.7), dubbel: false)
      circle((7.22, 2.7), radius: 0.07, fill: white, stroke: 0.8pt + slate)
      line((7.5, 2.55), (7.85, 2.55), (7.85, 2.95), (8.2, 2.95), (8.2, 2.55), (8.45, 2.55), (8.45, 2.95), (8.95, 2.95), (8.95, 2.55), (9.2, 2.55), stroke: 0.85pt + schoolBlue)
      content((8.35, 2.15), text(size: 7pt)[Modulator- \ uitgang])

      // 1-bit DAC terugkoppeling
      circle((6.55, 2.7), radius: 0.05, fill: slate, stroke: none)
      line((6.55, 2.7), (6.55, 1.15), (5.65, 1.15), stroke: 0.8pt + slate)
      fig-blok((3.0, 0.65), (5.65, 1.65), text(size: 7.5pt)[1-bit DAC \ (referentie)], "sd_dac", kleur: schoolOrange, vul: schoolOrange.lighten(90%))
      line((3.0, 1.15), (2.05, 1.15), stroke: 0.8pt + slate)
      fig-pijl-lijn((2.05, 1.15), (2.05, 2.37), dubbel: false)
      content((2.6, 1.48), text(size: 7pt)[$plus.minus V_"ref"$])
      content((6.85, 1.45), text(size: 7pt)[$1 \/ 0$])
    }),
    caption: [Sigma-delta DAC: 1-bit DAC met integrator in de lus (slide 17)],
    label: <fig:L17-sigma-delta>,
  ),
  figure(
    fig-canvas(length: 0.72cm, {
      import cetz.draw: *
      // D-vormige AND-poort helper
      let and-gate(x0, yc, w: 0.75, h: 0.44) = {
        let r = h / 2
        line((x0, yc - r), (x0, yc + r), (x0 + w - r, yc + r), stroke: 0.75pt + slate)
        line((x0, yc - r), (x0 + w - r, yc - r), stroke: 0.75pt + slate)
        arc((x0 + w - r, yc), start: -90deg, stop: 90deg, radius: r, anchor: "origin", stroke: 0.75pt + slate)
      }

      // Data input + 5 AND-poorten naar 5-bit teller
      content((0.9, 5.25), text(size: 7pt, weight: "bold")[DATA INPUT])
      for i in range(5) {
        let y = 4.75 - i * 0.45
        circle((0.35, y), radius: 0.06, fill: white, stroke: 0.75pt + slate)
        line((0.41, y), (1.15, y), stroke: 0.7pt + slate)
        and-gate(1.15, y, w: 0.65, h: 0.34)
        let xtap = 2.45 + i * 0.38
        line((1.8, y), (xtap, y), stroke: 0.7pt + slate)
        fig-pijl-lijn((xtap, y), (xtap, 2.52), dubbel: false)
      }
      // LOAD-lijn door de 5 poorten
      line((0.8, 1.45), (0.8, 4.62), (1.15, 4.62), stroke: 0.7pt + slate)
      for i in range(1, 5) {
        let y = 4.62 - i * 0.45
        circle((0.8, y), radius: 0.04, fill: slate, stroke: none)
        line((0.8, y), (1.15, y), stroke: 0.7pt + slate)
      }
      content((0.25, 2.05), text(size: 6.5pt)[LOAD \ 6 kHz])

      // Klok 600 kHz en delen door 100
      fig-blok((1.05, 0.75), (2.55, 1.5), text(size: 6.2pt)[CLOCK \ 600 kHz], "clk", vul: white)
      fig-blok((1.05, -0.35), (2.55, 0.35), text(size: 6.5pt)[÷ 100], "div", vul: white)
      fig-pijl-lijn((1.8, 0.75), (1.8, 0.35), dubbel: false)
      line((1.05, 1.15), (0.8, 1.15), (0.8, 0.0), (1.05, 0.0), stroke: 0.7pt + slate)
      line((2.55, 0.0), (6.05, 0.0), (6.05, 1.55), stroke: 0.7pt + slate)
      fig-pijl-lijn((6.05, 1.55), (6.35, 1.55), dubbel: false)

      // 5-bit counter
      fig-blok((2.35, 1.72), (4.25, 2.52), text(size: 7pt)[5-BIT \ COUNTER], "cnt", vul: schoolBlue.lighten(93%))
      fig-pijl-lijn((1.8, 1.5), (1.8, 2.12), dubbel: false)
      fig-pijl-lijn((1.8, 2.12), (2.35, 2.12), dubbel: false)

      // Onderste grote AND-poort
      and-gate(4.85, 0.88, w: 0.9, h: 0.76)
      for i in range(4) {
        let xc = 2.65 + i * 0.42
        let yt = 1.14 - i * 0.17
        line((xc, 1.72), (xc, yt), stroke: 0.7pt + slate)
        fig-pijl-lijn((xc, yt), (4.85, yt), dubbel: false)
      }

      // RS Flip-Flop & LPF -> Voice output
      fig-blok((6.35, 1.3), (7.35, 2.45), text(size: 7.5pt)[FF], "ff", kleur: schoolTeal, vul: schoolTeal.lighten(92%))
      content((6.52, 2.2), text(size: 6.5pt)[$R$])
      content((6.52, 1.55), text(size: 6.5pt)[$S$])
      line((5.75, 0.88), (6.05, 0.88), (6.05, 2.2), stroke: 0.7pt + slate)
      fig-pijl-lijn((6.05, 2.2), (6.35, 2.2), dubbel: false)

      line((7.35, 2.2), (7.95, 2.2), stroke: 0.75pt + slate)
      content((7.65, 2.45), text(size: 6pt)[PWM])
      // Terugkoppeling van PWM
      line((7.65, 2.2), (7.65, 3.05), (1.55, 3.05), (1.55, 2.12), stroke: 0.65pt + slate)
      circle((7.65, 2.2), radius: 0.045, fill: slate, stroke: none)

      fig-blok((7.95, 1.8), (8.95, 2.55), text(size: 7.5pt)[LPF], "lpf", vul: schoolBlue.lighten(93%))
      fig-pijl-lijn((8.95, 2.2), (9.6, 2.2), dubbel: false)
      content((9.35, 2.78), text(size: 6.5pt)[Analoge \ uitgang])
    }),
    caption: [Counting / PWM-DAC (slide 18)],
    label: <fig:L17-pwm-dac>,
  ),
)

=== Vergelijking <sec:dac-vergelijking>

Onderstaande tabel vergelijkt de besproken DAC-architecturen op haalbare resolutie, snelheid en belangrijkste beperkingen (@fig:L17-overzicht).

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: (left, left, left, left),
    table.header([*Type*], [*Resolutie*], [*Snelheid*], [*Opmerking*]),
    [R-2R ladder], [tot 16 bit], [100 kSPS tot 1 MSPS], [goed, begrensd door de weerstandstolerantie],
    [Sigma-delta], [16 tot 24 bit], [tot 1 MSPS], [zeer weinig vervorming, digitaal filter nodig],
    [PWM], [8 tot 10 bit], [10 tot 100 kSPS], [eenvoudig met een microcontroller, filter nodig],
    [Binary weighted], [8 tot 10 bit], [100 kSPS], [goedkoop, nauwkeurigheid begrensd door matching],
  ),
  caption: [Overzicht van de DAC-types (slide 23)],
  label: <fig:L17-overzicht>,
)

== Selectiecriteria <sec:dac-selectie>

Bij de keuze van een geschikte DAC voor een toepassing weeg je vooral deze drie criteria tegen elkaar af:

#table(
  columns: (auto, 1fr),
  table.header([*Criterium*], [*Typisch bereik en afweging*]),
  [Resolutie / sampling rate], [$8$ tot $24$ bit (meer precisie voor audio/metingen) en kHz tot GHz (audio bv. $44.1 "kHz"$)],
  [Uitgangsbereik / vermogen], [moet passen bij de belasting. Verbruik van $1 "mW"$ tot $5 "W"$ (cruciaal op batterij)],
  [Interface en kost], [I2C, SPI of UART (@sec:i2c). Afweging tussen nauwkeurigheid en prijs],
)

=== De referentiespanning als foutbron <sec:dac-vref>

De referentiespanning $V_"ref"$ bepaalt de schaal van de hele uitgang. Uit $A = K V_"ref" D$ volgt dat een relatieve fout op $V_"ref"$ dezelfde relatieve fout op elke uitgangswaarde geeft. Daarom moet $V_"ref"$ stabiel blijven, ook bij temperatuurverandering. Een periodiek bijregelen (trimmen) van $V_"ref"$ is mogelijk, maar de temperatuurdrift blijft.

De fout op $V_"ref"$ mag hoogstens een halve LSB zijn. Anders staat de uitgang $A$ meer dan een halve stap verkeerd en is het laagste bit betekenisloos.

#frm(
  "Toegelaten drift van de referentie",
  $Delta V_"ref" / V_"ref" < 1 / 2^N dot 1 / 2 quad arrow.r.double quad "drift" < 1 / 2^N dot 1 / (Delta T) dot 1 / 2$,
  [De halve LSB, gedeeld door het temperatuurbereik $Delta T$, geeft de toegelaten drift in ppm per graad.],
)

met:
- $N$ --- aantal bits van de DAC [-]
- $Delta T$ --- temperatuurbereik [$degree "C"$]

#oefening(title: "Drift van de referentie voor 8 bit en 12 bit")[
  *Gegeven:* temperatuurbereik van $-50 degree "C"$ tot $50 degree "C"$.

  *Gevraagd:* maximale drift van $V_"ref"$ voor een 8-bit DAC en een 12-bit DAC.

  *Oplossing:*
  De fout door drift moet over het hele bereik $Delta T$ kleiner blijven dan $1\/2$ LSB (Least Significant Bit). Relatief per graad is dat:
  $ (Delta V_"ref") / (V_"ref" Delta T) <= 1 / (2^N dot 2 dot Delta T) $
  - *Stap 1, bereik:* $Delta T = 100 degree "C"$.
  - *Stap 2, 8 bit:* $1 / (2^8 dot 100 dot 2) = 1 / 51200 approx 20 "ppm/"degree "C"$.
  - *Stap 3, 12 bit:* $1 / (2^12 dot 100 dot 2) = 1 / 819200 approx 1.2 "ppm/"degree "C"$. Afgerond is dat 1 ppm.
  - *Check:* 4 bits meer is een factor $2^4 = 16$ strengere eis. $20 \/ 16 approx 1.2$.

  *Kerninzicht:* elke extra bit en elk groter temperatuurbereik maken de eis strenger. Een referentie van 1 ppm per graad is duur, waardoor een 12-bit DAC met grote temperatuurvariatie kostbaar is.
]

#examenvraag("25-26 vraag 4", [De aangelegde referentiespanning voor een 12-bit DAC is belangrijk omdat ...],
  opties: (
    [de maximaal toegelaten fout op deze referentiespanning kleiner moet zijn dan 1 ppm/$degree "C"$],
    [de maximaal toegelaten fout op deze referentiespanning kleiner moet zijn dan 20 ppm/$degree "C"$],
    [de maximaal toegelaten fout op deze referentiespanning kleiner moet zijn dan de resolutie $1\/2^12$ van de DAC],
    [de maximaal toegelaten fout op deze referentiespanning kleiner moet zijn dan 0,5 keer de resolutie $1\/2^12$ van de DAC],
  ),
  juist: "D",
)[$V_"ref"$ staat als factor in $A = K V_"ref" D$. Een relatieve fout op $V_"ref"$ komt dus onveranderd op de uitgang terecht. Eén LSB is relatief $1\/2^N = 1\/2^12 approx 244 "ppm"$ van de volle schaal. Is de fout even groot, dan staat de uitgang een volledige stap verkeerd. Daarom is de eis een halve LSB (D). C is een factor 2 te ruim. A en B gelden alleen voor een bereik van $100 degree "C"$. Delen door dat bereik geeft ongeveer $1 "ppm/"degree "C"$ voor 12 bit en $20 "ppm/"degree "C"$ voor 8 bit, dus het zijn geen algemene eisen.]

De andere vragen over de DAC staan bij de examenvragen (@ch:examenvragen).
