#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/7.capacitive.pdf | Samenvatting DAQ p.25-27 | examenvragen 23-24, 25-26

= Capacitieve sensoren <ch:capacitief>

Een capacitieve sensor meet een verplaatsing $x$ via de capaciteit $C$ tussen twee platen. Ze werkt contactloos en is geschikt voor precisiemetingen. Zo meet ze de positie of dikte van een geleidend voorwerp, of de dikte van een niet-geleidend materiaal. De capaciteit van een plaatcondensator hangt af van de afstand $x$ tussen de platen, hun overlap $A$ en het materiaal ertussen:

#frm(
  "Plaatcondensator",
  $C = (epsilon_0 epsilon_r A) / x$,
  [De capaciteit verandert als de afstand $x$, de overlappende oppervlakte $A$ of het diëlektricum $epsilon_r$ verandert.],
)

met:
- $C$ --- capaciteit [F]
- $epsilon_0 = 8.85 dot 10^(-12) "F/m"$ --- permittiviteit van vacuüm [F/m]
- $epsilon_r$ --- relatieve permittiviteit (diëlektrische constante) van het materiaal tussen de platen [-]
- $A$ --- overlappende oppervlakte van de platen [m#super[2]]
- $x$ --- afstand tussen de platen [m]

Elk van de drie veranderlijke grootheden kan het meetprincipe zijn. De enkelvoudige en de differentiële sensor gebruiken de *afstand* $x$. De lineaire brug gebruikt de *oppervlakte* $A$. Bij materiaaldetectie met een monopolaire sensor verandert de *permittiviteit* $epsilon_r$.

== Enkelvoudige capacitieve sensor <sec:cap-enkelvoudig>

De capaciteit is omgekeerd evenredig met de afstand ($C tilde 1 \/ x$) en is dus *niet lineair* in $x$. Dat los je op door de sensorcondensator $C_x$ in de *terugkoppeling* van een opamp te plaatsen, met een vaste condensator $C_i$ aan de ingang. Aan de ingang van de schakeling staat een sinus van $50 "kHz"$. Een inverterende versterker versterkt met de verhouding van de terugkoppelimpedantie en de ingangsimpedantie, en elke condensator heeft een impedantie $1 \/ (j omega C)$:

$ V_o / V_i = - Z_f / Z_i = - (1 \/ (j omega C_x)) / (1 \/ (j omega C_i)) = - C_i / C_x $

met:
- $Z_f$, $Z_i$ --- impedantie in de terugkoppeling en aan de ingang [$Omega$]
- $omega$ --- hoekfrequentie van de excitatie [rad/s]

Invullen van $C_x = epsilon_0 epsilon_r A \/ x$ zet de afstand $x$ in de teller, en de amplitude $|V_o|$ wordt:

#frm(
  "Capacitieve sensor in de terugkoppeling",
  $|V_o| = (C_i V_i) / (epsilon_0 epsilon_r A) x = K x$,
  [Doordat $C_x$ in de noemer van de versterking staat, wordt de uitgang lineair in $x$.],
)

met:
- $V_i$, $V_o$ --- in- en uitgangsamplitude [V]
- $C_i$ --- vaste ingangscondensator [F]
- $x$ --- plaatafstand [m]
- $A$ --- plaatoppervlakte [m#super[2]]
- $K$ --- gevoeligheid [V/m]

De uitgang is een sinus van $50 "kHz"$ waarvan de amplitude met $x$ meebeweegt (amplitudemodulatie). Een demodulator en een laagdoorlaatfilter halen er de verplaatsing $x$ uit.

#figure(
  image("assets/L7-enkelvoudig.png", width: 8cm),
  caption: [Enkelvoudige capacitieve sensor $C_x$ in de terugkoppeling, met demodulator en filter (slide 3)],
  label: <fig:L7-enkelvoudig>,
)

== Differentiële condensator <sec:cap-differentieel>

=== Principe <sec:cap-diff-principe>

Een beweegbare middenplaat zit tussen twee vaste platen, elk op afstand $d$. Schuift de middenplaat over $x$, dan wordt de ene spleet $d - x$ en de andere $d + x$:

$ C_1 = (epsilon_0 epsilon_r A) / (d - x) quad quad C_2 = (epsilon_0 epsilon_r A) / (d + x) $

met:
- $C_1$, $C_2$ --- capaciteit tussen de middenplaat en elke vaste plaat [F]
- $d$ --- afstand tot elke vaste plaat in de middenstand [m]
- $x$ --- verplaatsing van de middenplaat [m]

Elke capaciteit apart is niet lineair in $x$. Deel je hun verschil door hun som, dan valt de gemeenschappelijke factor $epsilon_0 epsilon_r A$ weg. Daarna vermenigvuldig je teller en noemer met $(d - x)(d + x)$:

$ (C_1 - C_2) / (C_1 + C_2) = (1 \/ (d - x) - 1 \/ (d + x)) / (1 \/ (d - x) + 1 \/ (d + x)) = ((d + x) - (d - x)) / ((d + x) + (d - x)) = x / d $

#frm(
  "Differentiële condensator",
  $x / d = (C_1 - C_2) / (C_1 + C_2)$,
  [Exact lineair en onafhankelijk van $epsilon_r$ en $A$, dus ook ongevoelig voor temperatuur en vocht in het diëlektricum.],
)

#figure(
  fig-canvas({
    import cetz.draw: *
    // Vaste platen en verplaatsbare middenplaat
    rect((0.6, 2.75), (3.6, 3.2), fill: schoolGray.lighten(40%), stroke: 0.8pt + slate)
    rect((0.6, 0.4), (3.6, 0.85), fill: schoolGray.lighten(40%), stroke: 0.8pt + slate)
    line((0.6, 1.8), (3.6, 1.8), stroke: (paint: slate, thickness: 0.6pt, dash: "dashed"))
    line((0.6, 2.15), (4.85, 2.15), stroke: 1.1pt + schoolBlue)

    // Verplaatsing x en tussenafstanden d
    fig-pijl-lijn((3.95, 1.8), (3.95, 2.15), dubbel: false)
    content((4.18, 1.98), text(size: 8pt, fill: schoolBlue)[$x$])
    fig-pijl-lijn((0.35, 1.8), (0.35, 2.75), dubbel: true)
    content((0.15, 2.28), text(size: 8pt)[$d$])
    fig-pijl-lijn((0.35, 0.85), (0.35, 1.8), dubbel: true)
    content((0.15, 1.32), text(size: 8pt)[$d$])

    // Uitgangen C1 en C2
    line((2.1, 3.2), (2.1, 3.6), (5.55, 3.6), stroke: 0.8pt + slate)
    line((4.85, 2.15), (4.85, 2.65), (5.55, 2.65), stroke: 0.8pt + slate)
    line((4.85, 2.15), (4.85, 1.35), (5.55, 1.35), stroke: 0.8pt + slate)
    line((2.1, 0.4), (2.1, 0.0), (5.55, 0.0), stroke: 0.8pt + slate)
    for pt in ((5.55, 3.6), (5.55, 2.65), (5.55, 1.35), (5.55, 0.0)) {
      circle(pt, radius: 0.05, fill: white, stroke: 0.8pt + slate)
    }
    content((5.55, 3.12), text(weight: "bold", fill: schoolBlue)[$C_1$])
    content((5.55, 0.68), text(weight: "bold", fill: schoolBlue)[$C_2$])
  }),
  caption: [Differentiële condensator: middenplaat op afstand $d plus.minus x$ van de vaste platen (slide 5)],
  label: <fig:L7-differentieel>,
)

=== In een brug <sec:cap-diff-brug>

De condensatoren $C_1$ en $C_2$ vormen een tak van een brug en $C_3$ en $C_4$ de andere. $C_3$ wordt getrimd tot $C_3 = C_4$, zodat die tak op $V_i \/ 2$ staat. De uitgang is het verschil tussen de twee spanningsdelers, elk met impedanties $1 \/ (j omega C)$. In de breuk valt $j omega$ weg:

$ V_o = V_i (1 / 2 - (1 \/ (j omega C_1)) / (1 \/ (j omega C_1) + 1 \/ (j omega C_2))) = V_i (1 / 2 - C_2 / (C_1 + C_2)) = V_i (C_1 - C_2) / (2 (C_1 + C_2)) $

De laatste breuk bevat $(C_1 - C_2) \/ (C_1 + C_2) = x \/ d$, dus:

#frm(
  "Differentiële condensator in een (halve) brug",
  $V_o = V_i / (2 d) x$,
  [Lineair in $x$. Met twee differentiële condensatoren in een volle brug verdubbelt dit tot $V_i x \/ d$.],
)

met:
- $V_i$, $V_o$ --- excitatie- en uitgangsspanning van de brug [V]
- $x$ --- verplaatsing van de middenplaat [m]
- $d$ --- afstand tot elke vaste plaat in de middenstand [m]

#figure(
  image("assets/L7-differentieel-brug.png", width: 8cm),
  caption: [Differentiële condensator $C_1$-$C_2$ in een brug met $C_3 = C_4$ (slide 6)],
  label: <fig:L7-differentieel-brug>,
)

Is de verplaatsing $x$ negatief, dan wordt $V_o$ negatief. Omdat de uitgang een AC-signaal is, betekent dat dat de *fase* $180 degree$ draait. Net als bij de LVDT (@sec:lvdt-fase) heb je dus synchrone detectie nodig om de richting te kennen.

In de praktijk ligt de excitatie op $50$ tot $100 "kHz"$. De verplaatsingen $x$ gaan van $10^(-3)$ tot $10 "mm"$ en de capaciteiten $C$ van $1$ tot $100 "pF"$.

#examenvraag("25-26 vraag 21", [Twee differentiële condensatoren zitten in een volledige Wheatstonebrug, met $V_"exc"$ de excitatie, $x$ de verplaatsing en $d$ de afstand tussen de vaste platen (bedoeld als de rustafstand $d$ tussen de bewegende middenplaat en elke vaste buitenplaat). Het uitgangssignaal is ...],
  opties: ([$2 V_"exc" x \/ d$], [geen van deze formules], [$V_"exc" x \/ (2 d)$], [$V_"exc" x \/ d$]),
  juist: "D",
)[Eén differentiële condensator in een brug geeft $V_"exc" x \/ (2d)$ (de tweede tak staat vast op $V_"exc"\/2$). Met twee differentiële condensatoren beweegt ook de tweede tak, tegengesteld:
  $ V_o / V_"exc" = (d + x) / (2 d) - (d - x) / (2 d) = x / d $
  Bij rekstroken zie je hetzelfde patroon, want daar geeft een halve brug $Delta R \/ (2R)$ en een volle brug $Delta R \/ R$.
  - *A* is fout, daar is twee keer verdubbeld.
  - *C* is de halve brug.]

=== Eigenschappen <sec:cap-eigenschappen>

#table(
  columns: (1fr, 1fr),
  table.header([*Voordelen*], [*Nadelen*]),
  [kleine massa \ breed frequentiespectrum \ lineair \ kleine hysteresis \ statische én dynamische metingen \ lage temperatuurgevoeligheid],
  [AC-excitatie nodig \ elektronische verwerking nodig \ hoge uitgangsimpedantie \ beperkt temperatuurbereik],
)

Door de kleine massa en het brede frequentiebereik komt de differentiële condensator terug in MEMS-versnellingssensoren (@ch:mems). Daar zit een bewegende massa in een kamstructuur tussen vaste vingers.

#figure(
  image("assets/L7-kamstructuur.png", width: 7cm),
  caption: [Differentiële condensator als kamstructuur met een spleet van $1.3 thin mu"m"$ (slide 8)],
  label: <fig:L7-kamstructuur>,
)

#examenvraag("23-24 vraag 2, 25-26 vraag 13, voorbeeldexamen 2024", [Een differentiële capacitieve verplaatsingssensor ...],
  opties: (
    [kan enkel met gelijkspanning als excitatie werken om statische metingen uit te voeren],
    [heeft geen Wheatstonebrug nodig om een nauwkeurige meting uit te voeren],
    [kan enkel dynamische metingen uitvoeren],
    [kan nauwkeurig kleine verplaatsingen ($< "mm"$) meten aan een hoge frequentie ($> 1 "kHz"$)],
  ),
  juist: "D",
)[Door de kleine massa en het brede frequentiespectrum volgt de sensor kleine, snelle verplaatsingen.
  - *A* is fout, een condensator heeft AC-excitatie nodig, met DC loopt er geen stroom.
  - *C* is fout, hij meet ook statisch, want de *excitatie* wisselt en de verplaatsing mag constant zijn. Niet verwarren met de piëzo.
  - *B* is fout, hij wordt net in een brug gezet.]

== Monopolaire capacitieve sensor <sec:cap-monopolair>

Een *monopolaire* sensor heeft maar één elektrode, verbonden met een coaxkabel. Het geleidende *doelobject* vormt de tweede plaat, waardoor je de afstand tot een voorwerp meet zonder het aan te raken. Ook de *permittiviteit* kan veranderen. Een niet-geleidend materiaal tussen elektrode en doel verandert $epsilon_r$, en dus de capaciteit $C$. Precisiesensoren van dit type hebben een meetbereik van $50$ tot $100 thin mu"m"$ met een resolutie van $0.001 %$ van dat bereik.

Een probleem zijn de *parasitaire capaciteiten*, omdat de elektrode niet alleen het doel "ziet" maar ook de behuizing en de kabel. Een *driven shield* lost dat op. Dat is een scherm rond de elektrode dat een buffer (volger) op dezelfde spanning houdt als de elektrode. Tussen elektrode en scherm is er dan geen spanningsverschil en dus geen veld $E$, waardoor het veld van de elektrode enkel naar het doel gaat.

#grid(
  columns: (1fr, 1.4fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L7-monopolair.png", width: 100%),
    caption: [Monopolaire sensor: het doel is de tweede plaat (slide 9)],
    label: <fig:L7-monopolair>,
  ),
  figure(
    image("assets/L7-driven-shield.png", width: 100%),
    caption: [Driven shield via een volger (slide 9)],
    label: <fig:L7-driven-shield>,
  ),
)

== Lineaire capacitieve brugsensor <sec:cap-lineaire-brug>

Bij de lineaire brugsensor verandert niet de afstand maar de *overlappende oppervlakte* $A$. De vaste plaat heeft vier rechthoekige elementen ($K$, $M$, $N$, $S$) en de bewegende plaat twee ($P$, $Q$), op een constante afstand $d$. Verschuift de bewegende plaat over $x$, dan groeit de overlap met het ene vaste element en krimpt die met het andere. Tussen de platen zit lucht, dus $epsilon_r approx 1$. Voor de groeiende en de krimpende overlap geeft de plaatcondensatorformule:

$ C_1 = (epsilon_0 b (L \/ 2 + x)) / d quad quad C_2 = (epsilon_0 b (L \/ 2 - x)) / d $

met:
- $b$ --- breedte van een element [m]
- $L$ --- lengte van een element [m]
- $d$ --- constante afstand tussen de platen [m]
- $x$ --- verplaatsing van de bewegende plaat [m]

Deel je het verschil door de som, dan vallen de gemeenschappelijke factoren $epsilon_0$, $b$ en $d$ weg:

$ (C_1 - C_2) / (C_1 + C_2) = ((L \/ 2 + x) - (L \/ 2 - x)) / ((L \/ 2 + x) + (L \/ 2 - x)) = (2 x) / L $

Omdat de capaciteit $C$ lineair afhangt van de overlappende oppervlakte $A$, is ook de uitgangsspanning $V_o$ van de brug exact lineair in $x$:

#frm(
  "Lineaire capacitieve brugsensor",
  $V_o = V_i (2 x) / L$,
  [De vier capaciteiten vormen een brug en een synchrone detector geeft het teken.],
)

met:
- $V_i$, $V_o$ --- excitatie- en uitgangsspanning van de brug [V]
- $x$ --- verplaatsing van de bewegende plaat [m]
- $L$ --- lengte van een element [m]

#grid(
  columns: (1.3fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L7-lineaire-brug.png", width: 100%),
    caption: [Lineaire capacitieve brugsensor: vaste en bewegende platen (slide 11)],
    label: <fig:L7-lineaire-brug>,
  ),
  figure(
    fig-canvas(length: 0.88cm, {
      import cetz.draw: *
      // Brugknooppunten (P=boven, Q=onder, K/N=links, M/S=rechts)
      let top = (2.1, 3.9)
      let bot = (2.1, 0.3)
      let left = (0.3, 2.1)
      let right = (3.9, 2.1)

      // Helper om een condensator diagonaal te tekenen
      let cap-diag(p0, p1, lbl, p_lbl, k_lbl, nx, ny) = {
        let mx = (p0.at(0) + p1.at(0)) / 2
        let my = (p0.at(1) + p1.at(1)) / 2
        let dx = p1.at(0) - p0.at(0)
        let dy = p1.at(1) - p0.at(1)
        let L = calc.sqrt(dx * dx + dy * dy)
        let ux = dx / L
        let uy = dy / L
        let vx = -uy
        let vy = ux
        let gap = 0.09
        let hw = 0.22
        line(p0, (mx - gap * ux, my - gap * uy), stroke: 0.8pt + slate)
        line((mx + gap * ux, my + gap * uy), p1, stroke: 0.8pt + slate)
        line((mx - gap * ux - hw * vx, my - gap * uy - hw * vy), (mx - gap * ux + hw * vx, my - gap * uy + hw * vy), stroke: 1.6pt + schoolBlue)
        line((mx + gap * ux - hw * vx, my + gap * uy - hw * vy), (mx + gap * ux + hw * vx, my + gap * uy + hw * vy), stroke: 1.6pt + schoolBlue)
        content((mx + nx * 0.56, my + ny * 0.56), text(size: 8pt)[#lbl])
        content((mx - nx * 0.44, my - ny * 0.44), text(size: 6pt, fill: slate)[#k_lbl])
      }

      cap-diag(left, top, $C_1$, [P], [K/P], -1, 1)
      cap-diag(top, right, $C_4$, [P], [P/M], 1, 1)
      cap-diag(left, bot, $C_2$, [Q], [N/Q], -1, -1)
      cap-diag(bot, right, $C_3$, [Q], [Q/S], 1, -1)

      // Wisselspanningsbron V_i over links-rechts
      line(left, (1.78, 2.1), stroke: 0.8pt + slate)
      line((2.42, 2.1), right, stroke: 0.8pt + slate)
      circle((2.1, 2.1), radius: 0.32, fill: white, stroke: 0.9pt + slate)
      content((2.1, 2.1), text(size: 8pt)[$tilde$])
      content((2.1, 2.6), text(size: 7.5pt)[$V_i$])

      // Versterker rechts (+ aan P, - aan Q)
      line(top, (4.35, 3.9), (4.35, 2.42), (4.7, 2.42), stroke: 0.8pt + slate)
      line(bot, (4.35, 0.3), (4.35, 1.78), (4.7, 1.78), stroke: 0.8pt + slate)
      line((4.7, 1.4), (4.7, 2.8), (5.8, 2.1), close: true, fill: schoolGray.lighten(60%), stroke: 0.9pt + slate)
      content((4.92, 2.38), text(size: 7.5pt)[$+$])
      content((4.92, 1.82), text(size: 7.5pt)[$-$])
      fig-pijl-lijn((5.8, 2.1), (6.5, 2.1), dubbel: false)
      content((6.25, 2.42), text(size: 8pt, style: "italic")[out])
    }),
    caption: [De vier capaciteiten in een brug (slide 11)],
    label: <fig:L7-lineaire-brug-schema>,
  ),
)

Een *capacitieve array-sensor* is een matrix van elektroden onder en boven een diëlektricum. Wordt het materiaal ergens ingedrukt, dan verkleint daar de plaatafstand $x$ en stijgt de capaciteit $C$. Zo zie je waar er gedrukt wordt.

Meer examenvragen over capacitieve sensoren staan met uitwerking bij de examenvragen (@ch:examenvragen).
