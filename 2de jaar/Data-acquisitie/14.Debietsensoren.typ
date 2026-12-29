#import "../../school-template.typ": *

// BRON: Slides/13.flow | transcript Eng 9 (0:00-1:04) | examenvragen 2015, 2016, 2017 | oefenvragen E17, E18

= Debietsensoren <ch:debiet>

Een debietsensor meet hoeveel vloeistof of gas per seconde door een leiding stroomt. Bij doorsnede $A$ en gemiddelde snelheid $v$ is het volumedebiet:

$ Q = A v $

met $Q$ in [m#super[3]/s]. De doorsnede ligt vast, dus volstaat het om $v$ te meten.

== Thermische anemometer <sec:anemometer>

#wrap-figure(
  image("assets/L14-hotwire.png", width: 7.5cm),
  caption: [Hot-wire: draad, brug en ijkkromme ($V$ is de stroomsnelheid)],
  label: <fig:L14-hotwire>,
  width: 6.6cm,
)[
  Blaas je over een verwarmde draad, dan koelt hij af, en hoe sneller de stroming, hoe sterker. Een *hot-wire anemometer* is zo'n heel dunne wolfraamdraad ($R_w approx 1 thin Omega$) dwars op de stroming, in één arm van een Wheatstonebrug (@fig:L14-hotwire).

  Door de afkoeling daalt $R_w$ en raakt de brug uit evenwicht. Je verhoogt dan de stroom $I$ met de regelweerstand $R_I$ in de voeding tot de galvanometer weer nul aanwijst. Die stroom $I$ is de maat voor $v$, en $I^2$ uitgezet tegen $sqrt(v)$ is een rechte.

  Een stroommeting in de brug is gevoeliger dan een spanningsmeting en vermijdt de niet-lineariteit van de spanningsbrug. Stroom meten is wel moeilijker en duurder.

  Ook de temperatuur van het medium koelt of verwarmt de draad. Een *tweede, identieke draad* in een andere arm hangt in hetzelfde medium, maar uit de stroming, en compenseert dat.

  *Voordelen:*
  - *Lage debieten:* meetbaar, in tegenstelling tot de meeste andere

  *Nadelen:*
  - *Niet-lineair:* rekenwerk nodig
  - *Nauwkeurigheid:* slechts 3 à 5 % van de aflezing
  - *Niet voor heel hoge debieten*
]

== Drukverschilmeters <sec:dp-debiet>

Een gloeidraad is te kwetsbaar voor de meeste industriële leidingen. Een *obstruction meter* (variable-pressure-drop meter) vernauwt daarom de leiding en meet het drukverschil $Delta P = P_1 - P_2$ met een differentiële druksensor.

=== Waarom de druk daalt <sec:orifice>

In de vernauwing moet per seconde evenveel vloeistof door een kleinere doorsnede, dus gaat ze daar *sneller*. Om te versnellen is een nettokracht in de stroomrichting nodig. Die komt van een hogere druk ervóór dan erin, dus is de statische druk in de vernauwing *lager*.

De eenvoudigste is de *orifice plate*, een plaat met scherpe opening (@fig:L14-orifice).

#figure(
  image("assets/L14-orifice.png", width: 9.4cm),
  caption: [Orifice plate met het verloop van de statische druk],
) <fig:L14-orifice>

Na de plaat vertraagt de stroming en stijgt de druk weer. De wervels achter de scherpe rand zetten een deel van de energie om in warmte, waardoor de druk maar gedeeltelijk herstelt. Wat ontbreekt, is het *blijvende drukverlies* (permanent pressure loss).

*Debiet uit $Delta P$.* Massabehoud geeft voor doorsnede 1 (buis) en 2 (straal):
$ A_(1 f) v_1 = A_(2 f) v_2 $
De wet van Bernoulli zegt dat $P + 1/2 rho v^2$ langs de stroming constant blijft:
$ P_1 - P_2 = 1/2 rho (v_2^2 - v_1^2) $
Vul $v_1 = v_2 A_(2 f) \/ A_(1 f)$ in, los op naar $v_2$ en vermenigvuldig met $A_(2 f)$:
$ Q_t = A_(2 f) / sqrt(1 - (A_(2 f) \/ A_(1 f))^2) sqrt((2 (P_1 - P_2)) / rho) $
met $Q_t$ het theoretische debiet [m#super[3]/s], $A_(1 f)$, $A_(2 f)$ de stromingsdoorsneden waar je $P_1$ en $P_2$ meet [m#super[2]] en $rho$ de massadichtheid [kg/m#super[3]].

=== Discharge coefficient $C_d$ <sec:vena-contracta>

De straal vernauwt voorbij de opening nog even verder, tot de *vena contracta*. Dat komt door de traagheid: het medium langs de wand moet naar de as toe bewegen om door de opening te raken, en die dwarse snelheid valt niet plots weg. Het smalste punt ligt dus een stukje *na* de plaat:

$ A_"vc" = C_c A_2 $

met $A_"vc"$ de doorsnede van de straal in de vena contracta [m#super[2]] en $C_c$ de contractiecoëfficiënt [-], ongeveer $0.6$ tot $0.65$ bij een scherpe rand.

De stromingsdoorsnede $A_(2 f)$ is dus niet de opening zelf, en je kent ze in de praktijk niet. Je vult dus de doorsneden in die je wel kent, $A_1$ van de buis en $A_2$ van de opening, en corrigeert met de *discharge coefficient* $C_d = Q_a \/ Q_t$.

#frm(
  "Werkelijk debiet (obstruction meter)",
  $Q_a = (C_d A_2) / sqrt(1 - (A_2 \/ A_1)^2) sqrt((2 (P_1 - P_2)) / rho)$,
  [met $Q_a$ het werkelijke debiet [m#super[3]/s], $C_d$ de discharge coefficient [-], $A_1$ de doorsnede van de leiding en $A_2$ die van de opening [m#super[2]], $P_1$, $P_2$ de statische drukken [Pa] en $rho$ de massadichtheid [kg/m#super[3]].],
)

Bij een orifice plate is $C_d$ vooral laag door die contractie, en maar weinig door wrijving.

$C_d$ is geen echte constante. Hij hangt af van de diameterverhouding $beta$ (opening/buis) en van het *Reynoldsgetal* $N_R$, de verhouding van traagheids- tot viskeuze krachten:

$ N_R = (rho v D) / mu $

met $D$ de binnendiameter van de leiding [m] en $mu$ de dynamische viscositeit [N s/m#super[2]].

#figure(
  image("assets/L14-cd.png", width: 8.6cm),
  caption: [$C_d$ in functie van $N_R$],
) <fig:L14-cd>

Alleen bij *hoge $N_R$* (turbulent, boven ongeveer $10^4$) is $C_d$ vrijwel constant, rond $0.63$ (@fig:L14-cd). Bij trage stroming schommelt hij sterk, zodat je daar niet kunt meten.

=== Waar meet je de druk? <sec:taps>

De meetpunten (@fig:L14-taps) kunnen op drie afstanden van de plaat zitten.

#figure(
  image("assets/L14-taps.png", width: 12.0cm),
  caption: [De drie plaatsen voor de drukmeetpunten (*taps*, rood)],
) <fig:L14-taps>

- *Flange taps:* vlak voor en na de plaat, meest gebruikt
- *Vena-contracta taps:* $D$ vóór en $0.4 D$ tot $0.8 D$ na de plaat, grootste $Delta P$, iets nauwkeuriger
- *Pipe taps:* ver van de plaat, meten het blijvende drukverlies, kleinere samendrukbaarheidscorrectie bij gas

#examenbox[$Q prop sqrt(Delta P)$, dus $Delta P prop Q^2$: bij half debiet blijft een kwart van $Delta P$ over, bij $10 %$ debiet maar $1 %$. Daarom is het bruikbare bereik klein (ongeveer 1:3 à 1:4) en heb je software nodig voor de wortel. Oefenvraag: zie @sec:ex-mc-debiet.]

=== Flow nozzle, venturi en Dall-buis <sec:venturi>

Een geleidelijkere vernauwing geeft minder wervels en dus minder drukverlies. Zulke vormen (@fig:L14-nozzle-venturi-dall) volgen dezelfde formule voor $Q_a$, met een andere $C_d$.

De stroming volgt de vloeiende inloop zonder scherpe vena contracta, dus valt de straal bijna samen met de opening. Daarom ligt $C_d$ bij de flow nozzle en de venturi dicht bij 1. Venturi en Dall-buis hebben ook een uitlopende *herstelconus*, waarin de druk rustig herstelt. De flow nozzle heeft die niet en verliest dus evenveel druk als een orifice plate.

#figure(
  image("assets/L14-nozzle-venturi-dall.png", width: 9.7cm),
  caption: [Flow nozzle, venturi en Dall-buis],
) <fig:L14-nozzle-venturi-dall>

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  table.header([], [*Flow nozzle*], [*Venturi*], [*Dall-buis*]),
  [$C_d$], [$0.94$ tot $0.99$], [$0.94$ tot $0.99$], [$0.68$ tot $0.7$, constant over groot bereik],
  [Drukverlies], [zoals orifice plate], [klein ($10$ tot $15 %$), onafhankelijk van $beta$], [kleinste ($< 10 %$)],
  [Verstopping], [weinig], [best], [weinig],
  [Sterk punt], [snelle en schurende media], [meest nauwkeurig], [minste verlies],
  [Na erosie], [beter dan orifice], [beter dan orifice], [beter dan orifice],
)

Een venturi vraagt wel veel inbouwruimte.

=== Laminar flow element <sec:laminar>

Bij laminaire stroming is $Delta P$ niet kwadratisch maar *lineair* met $Q$. Een *laminar flow element* dwingt dat af met een honingraat van smalle kanalen, tussen twee *flow straighteners* (@fig:L14-laminair).

#figure(
  image("assets/L14-laminair.png", width: 7.3cm),
  caption: [Laminar flow element],
) <fig:L14-laminair>

#frm(
  "Laminair debiet",
  $Q = (pi D^4) / (128 mu L) Delta P$,
  [met $Q$ het volumedebiet [m#super[3]/s], $D$ de binnendiameter van een buisje [m], $mu$ de viscositeit [N s/m#super[2]], $L$ de buislengte tussen de taps [m] en $Delta P$ het drukverschil [Pa].],
)

De prijs voor die lineariteit is een *zeer groot drukverlies*, en deeltjes verstoppen of beschadigen de kanaaltjes.

Alle drukverschilmeters falen bij heel klein debiet, omdat de druksensor een te kleine $Delta P$ niet meer kan meten.

== Ultrasone debietmeter (transit-time) <sec:ultrasoon-debiet>

Geluid dat met de stroming meegaat, komt sneller aan dan geluid ertegenin. Een *transit-time debietmeter* zendt daarom pulsen schuin door de leiding, tussen twee transducers A en B die afwisselend zender en ontvanger zijn. Zo steekt er niets in de stroming (@fig:L14-transit-time).

#figure(
  fig-canvas({
    import cetz.draw: *
    // Links: leiding met transducers A en B onder hoek theta
    rect((0.4, 1.05), (4.8, 3.05), fill: schoolBlue.lighten(94%), stroke: none)
    rect((0.4, 3.05), (4.8, 3.38), fill: schoolGray.lighten(45%), stroke: 0.8pt + slate)
    rect((0.4, 0.72), (4.8, 1.05), fill: schoolGray.lighten(45%), stroke: 0.8pt + slate)

    // Stromingspijl v
    fig-pijl-lijn((1.4, 2.05), (3.85, 2.05), dubbel: false)
    content((3.6, 2.3), text(size: 8.5pt, weight: "bold")[$v$])

    // Geluidspad A -> B en hoekboog theta
    line((1.7, 3.1), (3.7, 1.0), stroke: (paint: schoolOrange, thickness: 1.0pt, dash: "dashed"))
    arc((2.7, 2.05), start: 0deg, stop: -46deg, radius: 0.55, anchor: "origin", stroke: 0.8pt + slate)
    content((3.45, 1.75), text(size: 8pt)[$theta$])

    // Transducers A en B
    rect((1.35, 2.9), (1.95, 3.25), fill: deepblue, stroke: 0.7pt + slate)
    rect((3.45, 0.85), (4.05, 1.2), fill: deepblue, stroke: 0.7pt + slate)
    content((1.65, 3.62), text(size: 8.5pt, weight: "bold")[A])
    content((3.75, 0.48), text(size: 8.5pt, weight: "bold")[B])

    // Afstand D loodrecht/schuin tussen A en B
    line((1.7, 3.1), (0.85, 2.28), stroke: 0.5pt + slate)
    line((3.7, 1.0), (2.85, 0.18), stroke: 0.5pt + slate)
    fig-pijl-lijn((0.95, 2.38), (2.95, 0.28), dubbel: true)
    content((1.55, 1.15), text(size: 8pt)[$D$])

    // Rechts: uitgezonden en ontvangen puls + zoom op tijdsverschil Delta t
    let dx = 5.6
    line((dx + 0.1, 2.95), (dx + 6.4, 2.95), stroke: 0.7pt + slate)
    // Transmitted pulse
    for (i, x0) in (0.5, 0.75, 1.0, 1.25).enumerate() {
      bezier((dx + x0, 2.95), (dx + x0 + 0.125, 2.95), (dx + x0 + 0.06, 3.35), (dx + x0 + 0.06, 3.35), stroke: 0.9pt + schoolBlue)
      bezier((dx + x0 + 0.125, 2.95), (dx + x0 + 0.25, 2.95), (dx + x0 + 0.19, 2.55), (dx + x0 + 0.19, 2.55), stroke: 0.9pt + schoolBlue)
    }
    content((dx + 1.05, 2.35), text(size: 7.5pt)[uitgezonden puls])

    // Received pulse cirkel
    circle((dx + 4.45, 2.95), radius: 0.55, fill: white, stroke: 0.7pt + slate)
    for x0 in (4.05, 4.3, 4.55) {
      bezier((dx + x0, 2.95), (dx + x0 + 0.125, 2.95), (dx + x0 + 0.06, 3.15), (dx + x0 + 0.06, 3.15), stroke: 0.8pt + slate)
      bezier((dx + x0 + 0.125, 2.95), (dx + x0 + 0.25, 2.95), (dx + x0 + 0.19, 2.75), (dx + x0 + 0.19, 2.75), stroke: 0.8pt + slate)
    }
    content((dx + 4.45, 3.8), text(size: 7.5pt)[ontvangen puls])

    // Looptijd T
    line((dx + 0.5, 2.95), (dx + 0.5, 4.15), stroke: 0.5pt + slate)
    line((dx + 4.05, 2.95), (dx + 4.05, 4.15), stroke: 0.5pt + slate)
    fig-pijl-lijn((dx + 0.5, 4.05), (dx + 4.05, 4.05), dubbel: true)
    content((dx + 2.28, 4.3), text(size: 8pt)[$T$])

    // Zoom-cirkel onderaan
    line((dx + 4.3, 2.42), (dx + 3.85, 1.9), stroke: 0.6pt + slate)
    circle((dx + 3.25, 1.05), radius: 1.05, fill: schoolBlue.lighten(96%), stroke: 0.8pt + slate)
    for (shift, kl, dsh) in ((-0.16, schoolBlue, "solid"), (0.0, slate, "solid"), (0.16, schoolOrange, "dashed")) {
      for k in range(3) {
        let x0 = dx + 2.55 + k * 0.46 + shift
        bezier((x0, 1.05), (x0 + 0.23, 1.05), (x0 + 0.11, 1.65), (x0 + 0.12, 1.65), stroke: (paint: kl, thickness: 0.85pt, dash: dsh))
        bezier((x0 + 0.23, 1.05), (x0 + 0.46, 1.05), (x0 + 0.34, 0.45), (x0 + 0.35, 0.45), stroke: (paint: kl, thickness: 0.85pt, dash: dsh))
      }
    }
    line((dx + 3.25 - 0.16, 0.4), (dx + 3.25 - 0.16, 0.12), stroke: 0.6pt + slate)
    line((dx + 3.25 + 0.16, 0.4), (dx + 3.25 + 0.16, 0.12), stroke: 0.6pt + slate)
    fig-pijl-lijn((dx + 2.6, 0.22), (dx + 3.09, 0.22), dubbel: false)
    fig-pijl-lijn((dx + 3.9, 0.22), (dx + 3.41, 0.22), dubbel: false)
    content((dx + 3.25, -0.2), text(size: 7.5pt)[$Delta T$])

    content((dx + 1.15, 1.3), text(size: 7.5pt, fill: schoolBlue)[stroomafwaarts])
    content((dx + 5.35, 1.3), text(size: 7.5pt, fill: schoolOrange)[stroomopwaarts])
    content((dx + 5.2, 0.72), text(size: 7.5pt, fill: slate)[nuldebiet])
  }),
  caption: [Transit-time debietmeter],
  label: <fig:L14-transit-time>,
)

Langs het geluidspad heeft de stroming de component $v cos theta$. Die telt stroomafwaarts op bij de geluidssnelheid $c$ en gaat er stroomopwaarts van af.

#frm(
  "Looptijd van een geluidspuls",
  $T = D / (c plus.minus v cos theta)$,
  [met $T$ de looptijd [s], $D$ de afstand tussen de transducers [m], $c$ de geluidssnelheid in het medium [m/s], $v$ de stroomsnelheid [m/s] en $theta$ de hoek tussen geluidspad en stroming. Plus geldt stroomafwaarts, min stroomopwaarts.],
)

*Stroomsnelheid uit $Delta T$.* Trek de looptijd stroomafwaarts af van die stroomopwaarts:
$ Delta T = D / (c - v cos theta) - D / (c + v cos theta) $
Zet op één noemer:
$ Delta T = (2 D v cos theta) / (c^2 - v^2 cos^2 theta) $
Omdat $v << c$, valt $v^2 cos^2 theta$ weg, en los je op naar $v$:
$ v = (c^2 Delta T) / (2 D cos theta) $

Het tijdverschil is heel klein (nanoseconden), dus meet men het als *faseverschil* tussen de ontvangen sinussen. Het teken ervan geeft de stroomrichting.

*Geen Doppler:* een Doppler-meter gebruikt de *frequentieverschuiving* van echo's op deeltjes of bellen. Transit-time meet enkel de *looptijd*, bij gelijke frequentie.

Met een *reflector* zitten zender en ontvanger aan dezelfde kant, zodat je niet aan beide zijden moet monteren (@fig:L14-reflector, medisch bijvoorbeeld op een bloedvat of catheter).

#figure(
  image("assets/L14-reflector.png", width: 7.0cm),
  caption: [Transit-time met reflector],
) <fig:L14-reflector>

#block(breakable: false)[
*Andere factoren dan $v$:*
- *Geluidssnelheid $c$:* temperatuur, druk, samenstelling, staat in het kwadraat
- *Stromingsprofiel:* laminair of turbulent wijzigt de gemiddelde snelheid
- *Bellen en deeltjes:* verstrooien de bundel
- *Akoestische storing* uit de omgeving
]

*Voordelen:*
- *Geen drukverlies:* niets in de leiding

*Nadelen:*
- *Lage snelheden:* onder ongeveer 0.5 m/s is $Delta T$ te klein
- *Duur:* enkele duizenden euro

== Elektromagnetische debietmeter <sec:em-debiet>

Een geleider die door een magneetveld beweegt, wekt een spanning op (de *$B l v$-regel*, zie @sec:directe-meting). Hier is de vloeistof zelf de geleider. Spoelen maken een veld $B$ dwars op de buis, en twee elektroden die de vloeistof raken meten de spanning $e$, dwars op $B$ én op de stroming (@fig:L14-em-buis).

#figure(
  fig-canvas(length: 0.88cm, {
    import cetz.draw: *
    // magneetpolen
    rect((-1.7, 2.75), (1.7, 3.55), fill: schoolOrange.lighten(80%), stroke: 0.8pt + slate)
    content((0, 3.15))[*spoel (N)*]
    rect((-1.7, -3.55), (1.7, -2.75), fill: schoolBlue.lighten(80%), stroke: 0.8pt + slate)
    content((0, -3.15))[*spoel (Z)*]
    // buis met isolerende voering en vloeistof
    circle((0, 0), radius: 2.45, fill: schoolGray.lighten(45%), stroke: 0.9pt + slate)
    circle((0, 0), radius: 2.1, fill: schoolBlue.lighten(90%), stroke: 0.9pt + slate)
    // magneetveld
    for x in (-1.1, 0, 1.1) {
      line((x, 1.65), (x, 0.65), mark: (end: ">", fill: schoolOrange), stroke: 1.1pt + schoolOrange)
      line((x, -0.65), (x, -1.65), mark: (end: ">", fill: schoolOrange), stroke: 1.1pt + schoolOrange)
    }
    content((0.35, 1.2), text(fill: schoolOrange)[$B$])
    // stroming uit het blad
    circle((0, 0), radius: 0.26, fill: white, stroke: 0.9pt + deepblue)
    circle((0, 0), radius: 0.07, fill: deepblue, stroke: none)
    content((0, -0.48))[$v$ (naar je toe)]
    // elektroden
    rect((-2.55, -0.35), (-1.95, 0.35), fill: deepblue, stroke: 0.8pt + slate)
    rect((1.95, -0.35), (2.55, 0.35), fill: deepblue, stroke: 0.8pt + slate)
    content((-1.45, 0))[*$minus$*]
    content((1.45, 0))[*$plus$*]
    // meting
    line((-2.55, 0), (-3.4, 0), (-3.4, -4.3), (-0.45, -4.3), stroke: 0.9pt + slate)
    line((2.55, 0), (3.4, 0), (3.4, -4.3), (0.45, -4.3), stroke: 0.9pt + slate)
    circle((0, -4.3), radius: 0.45, fill: white, stroke: 0.9pt + slate)
    content((0, -4.3))[$e$]
    // labels
    line((-2.4, 0.4), (-3.1, 1.5), stroke: 0.5pt + slate)
    content((-3.2, 1.75))[*elektrode*]
    line((2.4, 0.4), (3.1, 1.5), stroke: 0.5pt + slate)
    content((3.2, 1.75))[*elektrode*]
    line((1.62, -1.62), (2.9, -2.2), stroke: 0.5pt + slate)
    content((3.0, -2.25), anchor: "west")[isolerende \ voering]
  }),
  caption: [Doorsnede van de buis, gezien tegen de stroming in],
  label: <fig:L14-em-buis>,
)

Het veld duwt positieve en negatieve ionen naar tegengestelde elektroden. De richting volgt de *rechterhandregel*: duim volgens $v$, wijsvinger volgens $B$, middelvinger wijst naar de $+$-elektrode. In @fig:L14-em-buis, gezien tegen de stroming in, komt $v$ naar je toe en wijst $B$ omlaag, dus is de rechtse elektrode positief (@fig:L14-rechterhandregel). Keert de stroming om, dan keert ook het teken van $e$.

#figure(
  image("assets/L14-rechterhandregel.png", width: 92%),
  caption: [Rechterhandregel voor $e = B l v$ in dezelfde oriëntatie als @fig:L14-em-buis],
  label: <fig:L14-rechterhandregel>,
)

#frm(
  "Geïnduceerde spanning in een elektromagnetische debietmeter",
  $e = B l v$,
  [met $e$ de opgewekte spanning [V], $B$ de magnetische inductie [T] ($= "Wb/m"^2 = "V s/m"^2$), $l$ de afstand tussen de elektroden, dus de buisdiameter [m], en $v$ de stroomsnelheid [m/s].],
)

Het verband is *lineair*. Met $Q = A v = (pi l^2 \/ 4) v$ wordt $Q = pi l e \/ (4 B)$. Het signaal is klein: ongeveer $3 "mV"$ in een buis van $6 "cm"$ bij $400 "l/min"$.

=== Geleidbaarheid van de vloeistof <sec:em-geleiding>

Een metalen meetbuis zou de elektroden kortsluiten, dus zit er een *isolerend* (kunststof) stuk tussen de geaarde metalen buizen. De bron $e$ zit in de vloeistof achter de vloeistofweerstand $R_"fluid"$, aan elke kant de helft ($R_"fluid" \/ 2$ en $e \/ 2$ op @fig:L14-em-kring).

#figure(
  fig-canvas(length: 0.88cm, {
    import cetz.draw: *
    let weerstand(x, y) = {
      rect((x - 0.6, y - 0.22), (x + 0.6, y + 0.22), fill: white, stroke: 0.9pt + slate)
      content((x, y + 0.65))[$R_"fluid" \/ 2$]
    }
    let bron(x, y) = {
      circle((x, y), radius: 0.38, fill: white, stroke: 0.9pt + slate)
      content((x, y))[$tilde$]
      content((x, y + 0.7))[$e \/ 2$]
    }
    rect((-4.3, -0.75), (4.3, 1.25), stroke: (paint: schoolBlue, dash: "dashed"))
    content((0, 1.55), text(fill: schoolBlue)[meetbuis met vloeistof])
    line((-5.2, 0), (5.2, 0), stroke: 0.9pt + slate)
    weerstand(-3.1, 0)
    bron(-1.3, 0)
    bron(1.3, 0)
    weerstand(3.1, 0)
    // aarde in het midden
    circle((0, 0), radius: 0.07, fill: slate, stroke: none)
    line((0, 0), (0, -1.2), stroke: 0.9pt + slate)
    for (i, w) in (0.35, 0.23, 0.11).enumerate() {
      line((-w, -1.2 - i * 0.13), (w, -1.2 - i * 0.13), stroke: 0.9pt + slate)
    }
    // versterker
    line((-5.2, 0), (-5.2, -2.4), (-1.2, -2.4), stroke: 0.9pt + slate)
    line((5.2, 0), (5.2, -2.4), (1.2, -2.4), stroke: 0.9pt + slate)
    rect((-1.2, -2.85), (1.2, -1.95), fill: schoolBlue.lighten(90%), stroke: 0.9pt + slate)
    content((0, -2.4))[versterker $R_"in"$]
    for x in (-4.65, 4.65) { circle((x, 0), radius: 0.1, fill: deepblue, stroke: none) }
    content((-4.8, 0.35))[$f$]
    content((4.8, 0.35))[$g$]
  }),
  caption: [Vervangschema ($f$, $g$ = elektrodeaansluitingen)],
  label: <fig:L14-em-kring>,
)

#frm(
  "Weerstand van de vloeistof",
  $R_"fluid" = 1 / (sigma_"fluid" d)$,
  [met $R_"fluid"$ de vloeistofweerstand [$Omega$], $sigma_"fluid"$ de specifieke geleidbaarheid [S/m] en $d$ de diameter van de elektrode [m].],
)

De versterker met ingangsweerstand $R_"in"$ vormt met $R_"fluid"$ een spanningsdeler:

$ U_"in" = e R_"in" / (R_"in" + R_"fluid") $

Daarom moet $R_"in" >> R_"fluid"$, anders valt het meetsignaal over de vloeistof.

- *Kraanwater:* $sigma = 200 thin mu"S/cm"$, $d = 0.64 "cm"$ geeft $7800 thin Omega$
- *Ondergrens:* $sigma_"fluid" >= 5 thin mu"S/cm"$
- *Werkt niet:* benzine, mazout, olie, alcohol ($R_"fluid"$ in G$Omega$)

Zolang de geleidbaarheid ruim boven de ondergrens blijft ($R_"in" >> R_"fluid"$), mag ze gerust schommelen, want dat verandert alleen de stroom en niet de opgewekte spanning $e$. Daarom is de elektromagnetische meter geschikt voor gemengd of vuil water zoals afvalwater, rivierwater en drinkwater, waar vaste deeltjes niets verstoppen.

=== Welk magneetveld? <sec:em-veld>

Elke eenvoudige keuze heeft een probleem:
+ *DC-veld:* ionen hopen zich op aan de elektroden (*polarisatie*), na een tijd meet je niet meer
+ *Sinus 50 Hz:* geen polarisatie, maar het sterke wisselveld induceert zelf een storing
+ *Blokgolf:* grote stoorpieken bij het omschakelen

Die storing komt van de inductiewet: de meetdraden vormen een lus, en een veranderend veld wekt daarin een spanning op die evenredig is met $upright(d) B \/ upright(d) t$. De oplossing is een *trapeziumvormig* (gepulst) veld. Het wisselt van teken, dus polariseert er niets, de flanken zijn matig steil en op het vlakke stuk is $upright(d) B \/ upright(d) t = 0$. Daar meet je (@fig:L14-trapezium).

#figure(
  image("assets/L14-veld-vergelijking.png", width: 98%),
  caption: [Magneetveld $B(t)$ en bijhorende inductiestoring $e_"ind"$ voor een sinus-, blokgolf- en trapeziumveld],
  label: <fig:L14-trapezium>,
)

*Voordelen:*
- *Lineair en nauwkeurig:* bereik 100:1
- *Bidirectioneel*
- *Geen drukverlies, niets verstopt:* ook bloed, afvalwater

*Nadelen:*
- *Duur:* 3000 tot 4000 euro, complexe elektronica
- *Enkel geleidende vloeistoffen*
- *EM-storing:* bv. motor of chopper in de buurt
- *Niet onder ongeveer 0.1 m/s:* signaal verdwijnt in de ruis

== Welke debietmeter kies je? <sec:debiet-vergelijking>

Kijk eerst naar het medium (geleidend, vervuild, gas), dan naar het drukverlies dat je mag maken:

#table(
  columns: (auto, auto, auto, 1fr),
  table.header([*Type*], [*Verband*], [*Drukverlies*], [*Kies hem voor*]),
  [Hot-wire], [$I^2 prop sqrt(v)$], [zeer klein], [kleine snelheden van gas of vloeistof],
  [Orifice plate], [$Q prop sqrt(Delta P)$], [groot], [goedkope, algemene meting],
  [Venturi, Dall], [$Q prop sqrt(Delta P)$], [klein], [laag verlies of vervuild medium, wel duurder],
  [Laminar element], [$Q prop Delta P$], [zeer groot], [lineaire meting van zuiver medium],
  [Ultrasoon], [$v prop Delta T$], [geen], [niet in de leiding mogen ingrijpen],
  [Elektromagnetisch], [$e prop v$], [geen], [geleidende vloeistof, ook met vuil; industriestandaard],
)

== Kalibratie van debietmeters <sec:debiet-kalibratie>

Je kalibreert een debietmeter zoals elke andere sensor (@sec:kalibratie). Er zijn drie soorten kalibratie, die verschillen in wat verplicht gedocumenteerd is:

#table(
  columns: (1.6fr, 1fr, 1fr, 1fr),
  align: (left, center, center, center),
  table.header([*Vereiste*], [*Accredited*], [*Traceable*], [*Manufacturer's*]),
  [Herleidbaar tot nationale standaarden], [ja], [ja], [nee],
  [Bekwaamheid van het personeel gedocumenteerd], [ja], [nee], [nee],
  [Testprocedure gedocumenteerd], [ja], [nee], [nee],
  [Onzekerheden gedocumenteerd], [ja], [nee], [nee],
  [Certificaat voldoet aan specifieke eisen], [ja], [nee], [nee],
  [Labo voldoet aan ISO/IEC 17025, na beoordeling], [ja], [nee], [nee],
)

De examenvragen over debietmeters staan in @ch:examenvragen (@sec:ex-mc-debiet en @sec:ex-open-debiet).
