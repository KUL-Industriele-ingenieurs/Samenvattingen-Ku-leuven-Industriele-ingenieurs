#import "../../school-template.typ": *

= Stroming in leidingen <ch:stroming>

== Herhaling Stromingen uit 2de jaar <sec:herhaling-stromingen>

=== Wet van Bernoulli <sec:wet-van-bernoulli>

#figure(
  image("assets/Wet-van-Bernoulli-.png", width: 5cm),
  caption: [Wet-van-Bernoulli-],
  label: <fig:Wet-van-Bernoulli->,
)

De wet van Bernoulli toont de status van een stroming op twee verschillende punten, heel gelijkaardig als het energieverschil berekenen op twee punten. We nemen aan dat het ideaal is dus geen wrijvingsverliezen, Reversabel, Onsamendrukbaar en een lange stroomlijn.

$
  frac(p_1, rho) + frac(v_1^2, 2) + g z_1 = frac(p_2, rho) + frac(v_2^2, 2) + g z_2
$


Al deze factoren zijn een energie, en afhankelijk van de stand van twee punten gaat die energie ergens anders zittne bijvoorbeeld hoogteval van een stroming met dezelfde diameter buis dan gaat de snelheid omhoog en de druk omlaag.

$
  g z_1 = frac(v_2^2, 2)
$


=== Stromingsregimes (Laminair en turbilent) <sec:stromingsregimes>

Je type stroming wordt opgedeeld in 3 regimes: Laminair, Transitie en Turbulent.

Bij een laminaire stromingen heb je aan de wanden een No-slip condition waarbij de stromingssnelheid $v$ = 0, bij een turbulente stroming heb je een wervelstroming en is de stromingssnelheid $v$ > 0.

Het Reynoldsgetal is een dimensieloos getal dat de stromingstype bepaalt. Het is een verhouding van de traagheidskrachten en de wrijvingskrachten.
Laminair < 2300 < transitie < 10000 < turbulent

#figure(
  image("assets/Turbulent-en-laminair-.png", width: 5cm),
  caption: [Turbulent-en-laminair-],
  label: <fig:Turbulent-en-laminair->,
)

$
  Re = frac{rho v D}{mu} = frac{v D}{nu}
$
met $mu$ de dynamische viscositeit en $nu$ de kinematische viscositeit afhankelijk van de temperatuur, $rho$ de dichtheid, $v$ de gemiddelde snelheid, $D$ de diameter van de buis.


#oefening(title: "Bepalen van je mu uit tabel")[

  #figure(
    image("assets/Oefening-replace-me.png", width: 5cm),
    caption: [Oefening-replace-me],
    label: <fig:Oefening-replace-me>,
  )

  #figure(
    image("assets/Tabel.png", width: 5cm),
    caption: [Tabel],
    label: <fig:Tabel>,
  )

]


=== Wrijvingsverliezen (major losses & minor losses) <sec:wrijvingsverliezen>

Je hebt twee soorten verliezen die we definiëren, mayor en minor losses. Major losses zijn de wrijvingsverliezen die optreden in een rechte buis, minor losses zijn de verliezen die optreden bij een verandering van de stroming zoals een bocht of een vernauwing.

#figure(
  image("assets/Vervang-me.png", width: 5cm),
  caption: [Vervang-me],
  label: <fig:Vervang-me>,
)

bernoulli is niet meer geldig en je moet een correctie toepassen met de wrijvingsfactor $f$ en de lengte van de buis $L$ en de diameter van de buis $D$.

$
  frac(p_1, rho) + frac(v_1^2, 2) + g z_1 = frac(p_2, rho) + frac(v_2^2, 2) + g z_2 + underbrace(f frac(L, D) frac(v^2, 2), "verliezen")
$



de wrijvingscoëfficiënt $f$ (wrijvingscoëfficiënt van fanning) kan je bepalen uit je Moody diagram en de Reynoldsgetal. De factor $f$ is afhankelijk van de ruwheid van de buis en de diameter van de buis. Krijg je op het examen.

$
  Delta H = 4 f frac(L, D) frac(v^2, 2)
$

met $lambda$ de wrijvingsfactor van Darcy, $lambda = 4 f$. Geen verschil in wat de paramenter toont gewoon andere wetenschappers die aan het zelfde ding werkten.

$
  Delta H = lambda frac(L, D) frac(v^2, 2)
$

#figure(
  image("assets/Moody-Diagramma.png", width: 5cm),
  caption: [Moody-Diagramma],
  label: <fig:Moody-Diagramma>,
)

Je rechtse verticale as is je relatieve ruwheid afhankelijk van de absolute en de diameter van de buis

$
  epsilon_("rel") = frac(epsilon, D)
$

Je horizontale as is je Reynoldsgetal. Je kan de wrijvingsfactor $f$ aflezen op de linkse verticale as afhankelijk van je Reynoldsgetal en je relatieve ruwheid.

De minor lossen worden bepaald door een verandering van je buis, dat kan zijn koppelingen, valves, bochten, vernauwingen, enz.

#figure(
  image("assets/Verandering-stromingsverlies-door-valve.png", width: 5cm),
  caption: [Verandering-stromingsverlies-door-valve],
  label: <fig:Verandering-stromingsverlies-door-valve>,
)

De weerstandscoëfficiënt $K$ bepaald je verliezen


#figure(
  image("assets/Weerstandscoëfficient.png", width: 5cm),
  caption: [Weerstandscoëfficient],
  label: <fig:Weerstandscoëfficient>,
)

$
  sum k * frac(v^2, 2) = Delta H_f^''
$

#figure(
  image("assets/K-waarde-afhankelijk-van-verschillende-buiselementen.png", width: 5cm),
  caption: [K-waarde-afhankelijk-van-verschillende-buiselementen],
  label: <fig:K-waarde-afhankelijk-van-verschillende-buiselementen>,
)

Voor het examen moet je alleen deze tabel snappen:

#figure(
  image("assets/K-waarde-tabellen.png", width: 5cm),
  caption: [K-waarde-tabellen],
  label: <fig:K-waarde-tabellen>,
)

=== Oefeningen stromingen <sec:oefeningen>

== Pompen <sec:pompen>

=== Cavitatie en NPSH <sec:cavitatie>

*Cavitatie* betekent dat het water in de pomp gaat koken omdat de druk daar te laag wordt, niet omdat het water warm is.

Elke vloeistof kookt zodra de druk onder haar *dampspanning* $p_d$ zakt. Die dampspanning hangt alleen af van de temperatuur. Water van 20 °C heeft een dampspanning van 2,36 kPa (0,0236 bar), bij 80 °C is dat al 0,475 bar en bij 100 °C 1,013 bar. Daarom kookt water op 100 °C bij atmosferische druk. Benzine en propaan hebben bij dezelfde temperatuur een veel hogere dampspanning en vormen dus veel sneller dampbellen.

#figure(
  image("assets/Dampspanning-water.png", width: 8cm),
  caption: [Dampspanning van water in functie van de temperatuur],
  label: <fig:dampspanning-water>,
)

De dampspanning van water lees je af in de tabel van verzadigd water: kolom *Pressure, $P$ (bars)*. Dat is de druk waarbij water op die temperatuur kookt. De temperatuur staat in kelvin, dus tel 273,15 op bij de temperatuur in °C. Valt je temperatuur tussen twee rijen, dan interpoleer je lineair.

#figure(
  image("assets/Tabel-verzadigd-water.png", width: 100%),
  caption: [Eigenschappen van verzadigd water; de dampspanning staat in de kolom Pressure],
  label: <fig:tabel-verzadigd-water>,
)

#voorbeeld[
  Dampspanning van water bij 20 °C $= 293","15$ K, tussen de rijen 290 K en 295 K:
  $
    p_d = 0","01917 + (293","15 - 290) / (295 - 290) dot (0","02617 - 0","01917) = 0","01917 + 0","63 dot 0","00700 = 0","0236 "bar" = 2","36 "kPa"
  $
]

Een pomp trekt het water omhoog met een onderdruk aan de zuigkant. De druk is het laagst net na de zuigklep of aan de ingang van de rotor (het oog van de waaier). Die druk zakt door drie dingen: de zuighoogte (elke meter stijging kost $rho g$ aan druk), de snelheid van het water ($1/2 rho v^2$) en de verliezen door wrijving, bochten en de klep. Zakt de druk daar onder $p_d$, dan ontstaan dampbellen. Verderop in de rotor stijgt de druk weer en klappen de bellen in. De drukpieken die daarbij ontstaan, slaan stukjes uit de schoepen. Je hoort het als grind dat door de pomp gaat, en het debiet en het rendement dalen.

#figure(
  image("assets/Druk-door-pomp-cavitatie.png", width: 9cm),
  caption: [Druk doorheen de pomp: boven blijft de laagste druk boven de dampspanning, onder niet en ontstaan dampbellen (bron: engineeringtoolbox.com)],
  label: <fig:druk-door-pomp>,
)

#figure(
  image("assets/Cavitatieschade-waaier.jpg", width: 6cm),
  caption: [Cavitatieschade aan een pomp],
  label: <fig:cavitatieschade>,
)

Je hebt geen cavitatie zolang de laagste druk in de pomp boven de dampspanning blijft:

$
  p_z > p_"damp"
$

==== Maximale zuighoogte <sec:max-zuighoogte>

De atmosfeer duwt het water de zuigleiding in. Met een perfect vacuüm en zonder verliezen haalt een pomp dus hoogstens een waterkolom van ongeveer 10 m, net zoals de atmosfeer 76 cm kwik omhoog duwt:

#figure(
  grid(columns: 2, gutter: 1em, image("assets/Waterkolom-10m.png", height: 5cm), image("assets/Zuiger-zuighoogte.png", height: 5cm)),
  caption: [Links: de atmosfeer houdt 76 cm kwik of 10 m water omhoog. Rechts: een zuiger trekt het water mee zolang $p_z > p_"damp"$],
  label: <fig:max-zuighoogte>,
)

#frm(
  "Maximale zuighoogte",
  $ H_"max" = p_a / (rho g) = (101 space 325) / (1000 dot 9","81) approx 10","3 "m" $,
  [met: $p_a$ --- atmosferische druk [Pa], $rho$ --- dichtheid [kg/m³], $g$ --- valversnelling [m/s²]],
)

De atmosferische druk daalt met de hoogte. Op 2000 m is $p_a$ nog ongeveer 0,8 bar, daar zakt de maximale zuighoogte naar ongeveer 8 m. In de praktijk gaan de dampspanning, de snelheidsterm en de verliezen er nog af. Een manometer in stromend water wijst $1/2 rho c^2$ minder aan dan in stilstaand water, en een klep of een scherpe instroomrand kost extra druk door wervels.

#figure(
  grid(columns: 2, gutter: 1em, image("assets/Drukverlies-snelheid.png", height: 4.5cm), image("assets/Drukverlies-klep-instroom.png", height: 4.5cm)),
  caption: [Drukverlies aan de zuigkant door de snelheid (links) en door een klep en de instroomrand (rechts)],
  label: <fig:praktische-zuighoogte>,
)

 Een *praktisch bereikbare zuighoogte* ligt daardoor eerder rond 6 à 7 m bij koud water, en lager bij warm water.

#figure(
  image("assets/Atmosferische-druk-hoogte.png", width: 8cm),
  caption: [Atmosferische druk in functie van de hoogte boven de zeespiegel],
  label: <fig:atmosferische-druk>,
)

==== NPSH <sec:npsh>

De *NPSH* (Net Positive Suction Head) is de marge in meter tussen de totale druk aan de zuigkant en de dampspanning. Hoe groter de NPSH, hoe verder je van koken zit. De installatie bepaalt de *beschikbare* NPSH, de pomp stelt een *vereiste* NPSH.

#frm(
  "Net Positive Suction Head (beschikbaar)",
  $ "NPSH"_A = (p_"zuig" + 1/2 rho v^2 - p_"damp") / (rho g) $,
  [met: $p_"zuig"$ --- druk aan de zuigkant [Pa], $v$ --- snelheid aan de zuigkant [m/s], $p_"damp"$ --- dampspanning bij de vloeistoftemperatuur [Pa], $"NPSH"_A$ [m]],
)

$"NPSH"_R$ is een eigenschap van de pomp. De fabrikant geeft ze op de pompfiche. Je hebt geen cavitatie zolang

$
  "NPSH"_A > "NPSH"_R + "veiligheidsmarge"
$

Bij een groter debiet stijgt de snelheid in de zuigleiding en daarmee het leidingverlies, dus $"NPSH"_A$ daalt. $"NPSH"_R$ stijgt wel met het debiet. De twee krommen snijden elkaar bij $Q_max$. Laat de pomp niet tot daar draaien.

NPSH is een druk uitgedrukt in meter vloeistofkolom.

*$"NPSH"_R$ verlagen* (aan de pompkant):

- een boosterpomp voor de hoofdpomp zetten;
- een *inducer* voor de waaier plaatsen. Dat is een schroefje dat het water al in de draairichting brengt, zodat er minder verlies is door het grote snelheidsverschil aan de inlaat;
- pompen parallel zetten, zodat elke pomp een kleiner debiet levert.

*$"NPSH"_A$ verhogen* (aan de installatiekant):

- de statische toevoerhoogte vergroten: de pomp lager zetten of de tank hoger plaatsen;
- de zuigleiding korter en dikker maken, zodat $v$ en de wrijvingsverliezen dalen;
- weinig en goede bochten en kleppen aan de zuigkant gebruiken (minor losses);
- de tank onder druk zetten;
- de vloeistof koel houden, want een lagere temperatuur geeft een lagere dampspanning.

=== Verdringerpompen <sec:verdringerpompen>

Een *verdringerpomp* verplaatst bij elke slag of omwenteling een vast volume vloeistof. Er zijn twee types:

- *translerend* (per slag): zuiger, plunjer en membraan. Het debiet pulseert en de pomp haalt hoge drukken;
- *roterend* (per omwenteling): tandwiel (inwendig of uitwendig), lobben, schotten en schroef.

Het volume per slag of omwenteling ligt vast, dus hangt het debiet nauwelijks van de druk af. In een $p$-$Q$-diagram met een lijn per toerental (bijvoorbeeld 1500, 2000 en 3000 tpm) is elke lijn bijna verticaal.

Voordelen: compact, geschikt voor hoogviskeuze vloeistoffen en voor grote drukverschillen. Nadeel: het debiet is niet continu.

=== Centrifugaalpompen <sec:centrifugaalpompen>

Een *centrifugaalpomp* geeft het water snelheid met een waaier. In de leischoepen en het slakkenhuis wordt die snelheid omgezet in druk. De pomp moet druk leveren en geen grote snelheid in de leiding.

Voordelen: gelijkmatig debiet, lange levensduur, directe koppeling met de motor, ruim regelbereik en goedkoop. Nadelen: niet zelfaanzuigend, en bij kleine debieten een slecht rendement en duur.

==== Pompkarakteristiek <sec:pompkarakteristiek>

De pompkarakteristiek geeft de druk die de pomp levert in functie van het debiet. Je bouwt ze in drie stappen op:

- *Euler-karakteristiek* $p_E$: een dalende rechte, $p_E = a - b Q$;
- *theoretische karakteristiek* $p_"th"$: ook een rechte, onder $p_E$;
- *manometrische karakteristiek* $p_"man"$: $p_"th"$ min de wrijvings- en botsingsverliezen.

$
  p_"man" = p_"th" - p_"wr" - p_"bt"
$

De wrijvingsverliezen $p_"wr"$ stijgen met $Q$ (ongeveer met $Q^2$). De botsingsverliezen $p_"bt"$ zijn nul bij het ontwerpdebiet en worden groter bij een te klein én een te groot debiet.

Lekverliezen verlagen het debiet: het effectieve debiet $Q_"ve"$ is kleiner dan het theoretische $Q_"vth"$.

Het rendement is maximaal bij één debiet. Dat punt heet het *Best Efficiency Point* (BEP).

#figure(
  image("assets/Pompkarakteristiek-werkelijk.jpg", width: 9cm),
  caption: [Werkelijke pompkarakteristiek: $p_E$, $p_"th"$, verliezen $p_"wr"$ en $p_"bt"$, en $p_"man"$],
  label: <fig:Pompkarakteristiek-werkelijk>,
)

==== Gelijkvormigheid <sec:gelijkvormigheid>

Met de gelijkvormigheidswetten reken je een pomp om naar een ander toerental of een andere waaierdiameter:

$
  Q tilde.op n d^3   p_E tilde.op rho n^2 d^2   P_E tilde.op rho n^3 d^5
$

met:
- $n$: toerental [tpm]
- $d$: waaierdiameter [m]
- $rho$: dichtheid [kg/m³]
- $P_E$: vermogen [W]

=== Oefening pompverliezen <sec:oef-pompverliezen>

#oefening(title: "Pompverliezen (slide 18)")[
  #wrap-figure(image("assets/Oefening-pompverliezen.png", width: 4.5cm), caption: [Opstelling], label: <fig:oef-pompverliezen>)[
    *Gegeven:* $p_1 = 2","3$ bar, $p_4 = 1","9$ bar, $v_2 = 1","10$ m/s, $v_3 = 1","80$ m/s, $Delta H_(1 -> 2) = 0","01$ bar, $Delta H_(3 -> 4) = 0","03$ bar, $Q = 0","2 "m"^3"/s"$, $eta_"vol" = 0","95$, $eta_"hydr" = 0","86$, $eta_"mech" = 0","94$. Hoogtes: $z_1 = 0$, $z_2 = 2","0$ m, $z_3 = 2","5$ m, $z_4 = 10","0$ m.

    *Gevraagd:* $dot(W)_p$, $dot(W)_"th"$, $dot(W)_"eff"$ en de temperatuurstijging van het water.

    *Punten:* punt 1 is het wateroppervlak van de onderste tank ($v_1 approx 0$). Punten 2 en 3 zijn de ingang en de uitgang van de pomp. Punt 4 is waar de leiding in de bovenste tank uitkomt. Het water stroomt daar nog met $v_3$, en die kinetische energie gaat verloren in de tank, dus $v_4 = v_3$.
  ]

  *Idee:* de pomp zit tussen 2 en 3. Bernoulli van 1 naar 2 geeft $p_2$, Bernoulli van 3 naar 4 geeft $p_3$. Daaruit volgt de manometrische opvoerdruk over de pomp.

  *1. Druk aan de pompingang* (Bernoulli 1 → 2 met leidingverlies):
  $
    p_2 &= p_1 - rho g (z_2 - z_1) - 1/2 rho v_2^2 - Delta H_(1 -> 2) \
    &= 230 space 000 - 19 space 620 - 605 - 1000 = 208 space 775 "Pa"
  $

  *2. Druk aan de pompuitgang* (Bernoulli 3 → 4; met $v_4 = v_3$ vallen de snelheidstermen weg):
  $
    p_3 &= p_4 + rho g (z_4 - z_3) + Delta H_(3 -> 4) \
    &= 190 space 000 + 73 space 575 + 3000 = 266 space 575 "Pa"
  $

  *3. Manometrische opvoerdruk over de pomp:*
  $
    p_"man" &= (p_3 - p_2) + rho g (z_3 - z_2) + 1/2 rho (v_3^2 - v_2^2) \
    &= 57 space 800 + 4905 + 1015 = 63 space 720 "Pa"
  $

  *4. Nuttig vermogen:* $dot(W)_p = Q dot p_"man" = 0","2 dot 63 space 720 = 12","7 "kW"$

  *5. Theoretisch vermogen* (de inwendige verliezen komen erbij):
  $
    dot(W)_"th" = dot(W)_p / (eta_"hyd" eta_"vol") = (12 space 744) / (0","86 dot 0","95) = 15","6 "kW"
  $

  *6. Effectief vermogen aan de as* (de mechanische verliezen komen erbij):
  $
    dot(W)_"eff" = dot(W)_"th" / eta_"mech" = (15 space 598) / (0","94) = 16","6 "kW"
  $

  *7. Temperatuurstijging:* de inwendige verliezen blijven als warmte in het water. De mechanische verliezen zitten in de lagers en de asafdichting en tellen dus niet mee.
  $
    Delta T = (dot(W)_"th" - dot(W)_p) / (rho Q c) = 2854 / (200 dot 4186) = 0","0034 "K"
  $

  *Check:* de sleutel op de slide geeft 12,8 / 15,7 / 16,7 kW en 0,0035 K. Deze uitwerking zit 0,5 % lager. Neem je $v_4 = 0$, dan kom je op 12,4 kW uit. De sleutel rekent dus ook met $v_4 = v_3$.
]

== Compressoren <sec:compressoren>

Een compressor verhoogt de druk van een gas. Anders dan bij een pomp is het medium samendrukbaar: bij compressie daalt het volume en stijgt de temperatuur. De compressie volgt een polytroop, $p V^n = "cte"$, en kost dit vermogen:

#frm("Vermogen bij polytrope compressie", $ P = dot(V)_1 p_1 n / (n - 1) [(p_2 / p_1)^((n - 1)/n) - 1] $, [
  met:
  - $P$: vermogen [W]
  - $dot(V)_1$: aangezogen volumedebiet [m³/s]
  - $p_1$, $p_2$: begin- en einddruk, absoluut [Pa]
  - $n$: polytroopexponent [-]
])

=== Meertrapscompressie <sec:meertrapscompressie>

Bij meertrapscompressie verdeel je de drukstijging over meerdere trappen. Tussen twee trappen koelt een *tussenkoeler* het gas terug tot de inlaattemperatuur $T_1$.

#figure(
  fig-canvas({
    import cetz.draw: *
    let kader(x, naam, kleur) = {
      rect((x, -0.55), (x + 2.4, 0.55), stroke: kleur + 1pt)
      content((x + 1.2, 0), naam)
    }
    let pijl(a, b) = line(a, b, mark: (end: ">", fill: black))
    kader(1.2, [trap 1], schoolBlue)
    kader(4.9, [tussenkoeler], schoolGreen)
    kader(8.6, [trap 2], schoolBlue)
    pijl((0, 0), (1.2, 0))
    pijl((3.6, 0), (4.9, 0))
    pijl((7.3, 0), (8.6, 0))
    pijl((11, 0), (12.2, 0))
    content((0.55, 0.35), $p_1, T_1$)
    content((4.25, 0.35), $p_x, T_2$)
    content((7.95, 0.35), $p_x, T_1$)
    content((11.65, 0.35), $p_2$)
    pijl((6.1, -0.55), (6.1, -1.25))
    content((6.1, -1.5), [warmte $Q$ weg])
  }),
  caption: [Tweetrapscompressie met tussenkoeling],
  label: <fig:compressor-opstelling>,
)

==== Waarom in trappen: arbeidswinst <sec:arbeidswinst>

De arbeid van een compressor is de oppervlakte links van de compressielijn in het p-V-diagram, naar de drukas toe:

$
  W = integral_(p_1)^(p_2) V dif p
$

met:
- $W$: technische arbeid [J]
- $V$: volume van het gas bij druk $p$ [m³]

Hoe kleiner het volume bij een bepaalde druk, hoe minder arbeid je dus nodig hebt. Tijdens de compressie warmt het gas op, en warm gas neemt meer volume in. Koel je na de eerste trap bij de tussendruk $p_x$, dan krimpt het volume van punt 2 naar punt 2'. De tweede trap start bij dat kleinere volume en blijft links van de lijn van de ééntrapscompressie. Het gekleurde vlak tussen beide lijnen is de uitgespaarde arbeid.

#figure(
  fig-canvas({
    import cetz.draw: *
    let n = 1.3
    let sx = 10
    let sy = 0.28
    let P(v, p) = (v * sx, p * sy)
    let v1(p) = calc.pow(1 / p, 1 / n)
    let v2(p) = 0.2 * calc.pow(5 / p, 1 / n)
    let reeks(a, b) = range(0, 41).map(i => a + (b - a) * i / 40)
    // uitgespaarde arbeid
    line(
      ..reeks(5, 25).map(p => P(v1(p), p)),
      ..reeks(25, 5).map(p => P(v2(p), p)),
      close: true, fill: schoolGreen.lighten(65%), stroke: none,
    )
    // assen
    line((0, 0), (11, 0), mark: (end: ">", fill: black))
    line((0, 0), (0, 7.8), mark: (end: ">", fill: black))
    content((11, -0.35), $dot(V) \/ dot(V)_1$)
    content((0, 8.15), $p$ + [ (bar)])
    for p in (1, 5, 25) {
      line((0, p * sy), (-0.1, p * sy))
      content((-0.35, p * sy), [#p])
    }
    for (v, t) in ((0.2, [0,2]), (0.4, [0,4]), (0.6, [0,6]), (0.8, [0,8]), (1.0, [1])) {
      line((v * sx, 0), (v * sx, -0.1))
      content((v * sx, -0.35), t)
    }
    line(P(0, 5), P(v1(5), 5), stroke: (paint: schoolGray, dash: "dotted"))
    line(P(0, 25), P(v1(25), 25), stroke: (paint: schoolGray, dash: "dotted"))
    // 1 trap
    line(..reeks(5, 25).map(p => P(v1(p), p)), stroke: (paint: schoolGray, thickness: 1.3pt, dash: "dashed"))
    // 2 trappen
    line(..reeks(1, 5).map(p => P(v1(p), p)), stroke: schoolBlue + 1.6pt)
    line(P(v1(5), 5), P(v2(5), 5), stroke: schoolBlue + 1.6pt, mark: (end: ">", fill: schoolBlue))
    line(..reeks(5, 25).map(p => P(v2(p), p)), stroke: schoolBlue + 1.6pt)
    for (v, p, t, d) in (
      (1, 1, [1], (0.15, 0.3)),
      (v1(5), 5, [2], (0.25, 0.3)),
      (v2(5), 5, [2'], (-0.3, -0.3)),
      (v2(25), 25, [3], (-0.2, 0.3)),
    ) {
      circle(P(v, p), radius: 0.07, fill: black)
      content((v * sx + d.at(0), p * sy + d.at(1)), t)
    }
    content((3.4, 2.1), [koelen bij $p_x$], anchor: "west")
    line((3.35, 2.0), (2.45, 1.47), stroke: 0.5pt)
    content((4.0, 5.2), [uitgespaarde arbeid], anchor: "west")
    line((3.95, 5.1), (1.4, 3.3), stroke: 0.5pt)
    // legende
    line((5.5, 7.4), (6.3, 7.4), stroke: (paint: schoolGray, thickness: 1.3pt, dash: "dashed"))
    content((6.45, 7.4), [1 trap (zonder koeling)], anchor: "west")
    line((5.5, 6.85), (6.3, 6.85), stroke: schoolBlue + 1.6pt)
    content((6.45, 6.85), [2 trappen met tussenkoeling], anchor: "west")
    rect((5.5, 6.15), (6.3, 6.45), fill: schoolGreen.lighten(65%), stroke: none)
    content((6.45, 6.3), [winst], anchor: "west")
  }),
  caption: [Arbeidswinst door tussenkoeling ($p_1 = 1$ bar, $p_x = 5$ bar, $p_2 = 25$ bar, $n = 1","3$)],
  label: <fig:compressor-arbeidswinst>,
)

Zonder tussenkoeling is er geen winst: de tweede trap start dan in punt 2 en volgt gewoon de oorspronkelijke lijn. De beste compressie zou de isotherm zijn, en tussenkoeling benadert die in trappen.

Meertrapscompressie heeft drie voordelen:
- *minder vermogen* voor dezelfde einddruk;
- *lagere eindtemperatuur*: van 1 naar 25 bar met $T_1 = 300$ K en $n = 1","3$ is dat 358 °C in één trap, tegen 162 °C per trap in twee trappen;
- *hogere $lambda_1$* bij een zuigercompressor, omdat de drukverhouding per trap kleiner is (zie @sec:zuigercompressoren).

#figure(
  image("assets/Compressor-meertraps-pv.png", width: 7cm),
  caption: [p-V-diagram van een tweetrapscompressie (slide 24)],
  label: <fig:compressor-meertraps-pv>,
)

==== Ideale tussendruk <sec:ideale-tussendruk>

De winst hangt af van de tussendruk. Ligt $p_x$ bij $p_1$ of bij $p_2$, dan doet één trap bijna al het werk en is de winst nul. Ertussen ligt dus een minimum. Stel $m = (n-1)/n$. Beide trappen zuigen aan bij $T_1$, dus $p_x dot(V)_x = p_1 dot(V)_1$. Het totale vermogen is de som van de twee trappen:

$
  P &= (p_1 dot(V)_1) / m [(p_x / p_1)^m - 1] + (p_1 dot(V)_1) / m [(p_2 / p_x)^m - 1] \
  &= (p_1 dot(V)_1) / m [(p_x / p_1)^m + (p_2 / p_x)^m - 2]
$

Voor het minimum stel je de afgeleide naar $p_x$ gelijk aan nul:

$
  (dif P) / (dif p_x) = 0 quad => quad m p_x^(m-1) / p_1^m - m p_2^m / p_x^(m+1) = 0 quad => quad p_x^(2m) = (p_1 p_2)^m
$

#frm("Ideale tussendruk en compressieverhouding", $ p_"opt" = sqrt(p_1 p_2) quad quad k_"opt" = (p_2 / p_1)^(1/N) $, [
  met:
  - $p_"opt"$: ideale tussendruk bij twee trappen [bar]
  - $k_"opt"$: ideale compressieverhouding per trap [-]
  - $N$: aantal trappen [-]
])

De ideale verdeling geeft elke trap dezelfde drukverhouding. Elke trap vraagt dan ook evenveel vermogen:

$
  P_"tot" = N (p_1 dot(V)_1) / m (k_"opt"^m - 1)
$

#figure(
  image("assets/Compressor-vermogen-tussendruk.png", width: 8cm),
  caption: [Vermogen in % van ééntrapscompressie in functie van de tussendruk, van 1 naar 25 bar (slide 26)],
  label: <fig:compressor-vermogen-tussendruk>,
)

Het minimum ligt bij $sqrt(1 dot 25) = 5$ bar en bedraagt ongeveer 82 %, dus 18 % winst. De kromme is vlak rond het minimum, waardoor een kleine afwijking van $p_"opt"$ weinig kost.

==== Benodigd aantal trappen <sec:aantal-trappen>

$p_"opt"$ en $k_"opt"$ verdelen de druk, maar zeggen niet hoeveel trappen je nodig hebt. Dat volgt uit de grens op de drukverhouding per trap: boven 7 à 8 wordt de eindtemperatuur te hoog. Alle trappen samen moeten de totale verhouding halen, $Pi_c = Pi_t^z$.

#frm("Benodigd aantal trappen", $ z = (ln Pi_c) / (ln Pi_t) $, [
  met:
  - $z$: aantal trappen, naar boven afgerond [-] (hetzelfde als $N$)
  - $Pi_c$: totale compressieverhouding [-]
  - $Pi_t$: compressieverhouding per trap [-]
])

#voorbeeld(title: "Aantal trappen en tussendruk")[
  *Gegeven:* van 0,9 bar naar 32,4 bar, met hoogstens $Pi_t = 7$.

  *1. Aantal trappen:*
  $
    z = (ln (32","4 \/ 0","9)) / (ln 7) = (ln 36) / (ln 7) = 1","84 quad => quad z = 2
  $

  *2. Verhouding per trap:*
  $
    k_"opt" = 36^(1\/2) = 6
  $

  *3. Tussendruk:*
  $
    p_"opt" = p_1 k_"opt" = 0","9 dot 6 = 5","4 "bar"
  $
]

=== Zuigercompressoren <sec:zuigercompressoren>

Een zuiger kan nooit helemaal tot tegen de cilinderkop: in het bovenste dode punt blijft het *schadelijk volume* $V_"sch"$ over. De cyclus bestaat uit vier stappen:
- 1 → 2: compressie, beide kleppen dicht;
- 2 → 3: uitdrijven bij $p_2$ door de persklep;
- 3 → 4: het restgas in $V_"sch"$ expandeert tot $p_1$;
- 4 → 1: aanzuigen door de zuigklep.

#figure(
  image("assets/Compressor-zuiger-cyclus.png", width: 7cm),
  caption: [Theoretische cyclus van een zuigercompressor (slide 29)],
  label: <fig:compressor-zuiger-cyclus>,
)

De zuigklep opent pas in punt 4. Het stuk slag van 3 naar 4 zuigt dus niets aan, en van het slagvolume $V_"sl"$ blijft alleen $V_"ath"$ over.

==== Expansiecoëfficiënt $lambda_1$ <sec:lambda1>

Het restgas expandeert polytroop van $V_"sch"$ tot $V_4 = V_"sch" (p_2 \/ p_1)^(1\/n)$. Daardoor is $V_"ath" = V_"sl" + V_"sch" - V_4$. Delen door $V_"sl"$ geeft:

#frm("Expansiecoëfficiënt", $ lambda_1 = V_"ath" / V_"sl" = 1 + epsilon - epsilon (p_2 / p_1)^(1/n) quad "met" quad epsilon = V_"sch" / V_"sl" $, [
  met:
  - $lambda_1$: expansiecoëfficiënt of theoretisch volumetrisch rendement [-]
  - $epsilon$: fractioneel schadelijk volume of volumekental [-]
  - $V_"ath"$: theoretisch aangezogen volume [m³]
  - $V_"sl"$: slagvolume [m³]
])

Hoe hoger de drukverhouding of hoe groter $epsilon$, hoe kleiner $lambda_1$ en dus hoe minder gas per slag. Bij $epsilon = 0","30$ zakt $lambda_1$ rond $p_2 \/ p_1 = 6$ tot nul: de compressor levert dan niets meer.

#figure(
  image("assets/Compressor-lambda1.png", width: 8cm),
  caption: [$lambda_1$ in functie van de drukverhouding, $n = 1","25$ (slide 31)],
  label: <fig:compressor-lambda1>,
)

==== Andere volumetrische verliezen <sec:volumetrische-verliezen>

In werkelijkheid gaat er nog meer volume verloren: door de weerstand van de kleppen, de opwarming van het aangezogen fluïdum en lekken. Elk verlies krijgt een eigen factor.

#figure(
  image("assets/Compressor-volumetrische-verliezen.png", width: 7.5cm),
  caption: [Werkelijke (vol) en theoretische (gestreept) cyclus (slide 32)],
  label: <fig:compressor-klepverliezen>,
)

*Weerstand van de kleppen.* Door het drukverlies $p_"wzk"$ over de zuigklep zit de cilinder na het aanzuigen onder $p_1$. Een deel van de compressieslag gaat op om terug tot $p_1$ te komen. Aan de perszijde moet de druk $p_"wpk"$ boven $p_2$ uitkomen. Een grotere drukverhouding geeft minder aangezogen volume.

$
  lambda_2 = V_"acyl" / V_"ath" approx 0","98
$

met:
- $V_"acyl"$: aangezogen volume in de cilinder bij $p_1$ [m³]

*Verwarming van het aangezogen fluïdum.* Het gas warmt op aan de hete wanden en zet uit. Van het gas in de cilinder komt daardoor minder overeen met gas uit de omgeving.

$
  lambda_3 = V_"ainl" / V_"acyl"
$

met:
- $V_"ainl"$: aangezogen volume, omgerekend naar de inlaatcondities [m³]

#figure(
  image("assets/Compressor-lambda3.png", width: 7.5cm),
  caption: [$lambda_3$ in functie van de drukverhouding (slide 35)],
  label: <fig:compressor-lambda3>,
)

#voorbeeld(title: "Verwarming (slide 34)")[
  *Gegeven:* omgeving 1 bar en 20 °C, cilinderinlaat 0,9 bar en 100 °C, slagvolume 1 l, expansiecoëfficiënt 0,9.

  *1. Volume in de cilinder* ($lambda_2$ verwaarloosd):
  $
    V_"acyl" = lambda_1 V_"sl" = 0","9 dot 1 = 0","9 "l"
  $

  *2. Omrekenen naar de omgeving* met de ideale gaswet, voor dezelfde massa:
  $
    V_"ainl" = V_"acyl" p_"cyl" / p_"omg" T_"omg" / T_"cyl" = 0","9 dot (0","9) / 1 dot 293 / 373 = 0","64 "l"
  $

  *3. Factor:*
  $
    lambda_3 = (0","64) / (0","9) = 0","71
  $
]

*Lekverlies.* Een deel van het gas lekt terug, zodat het effectief geleverde volume $V_e$ kleiner is dan $V_"ainl"$.

$
  lambda_4 = V_e / V_"ainl"
$

#figure(
  image("assets/Compressor-lek.png", width: 3.5cm),
  caption: [Lekstroom: inwendig verwerkt de compressor meer massa dan hij levert (slide 37)],
  label: <fig:compressor-lek>,
)

==== Volumetrisch rendement en vullingsgraad <sec:vullingsgraad>

Het volumetrisch rendement vergelijkt de geleverde massastroom met de massastroom die de compressor inwendig verwerkt. De vullingsgraad vergelijkt het geleverde volume met het slagvolume en bevat dus alle vier de verliezen.

#frm("Volumetrisch rendement en vullingsgraad", $ eta_"vol" = dot(m) / dot(m)_"inw" = V_e / V_"acyl" = lambda_3 lambda_4 quad quad lambda_V = V_e / V_"sl" = lambda_1 lambda_2 lambda_3 lambda_4 $, [
  met:
  - $eta_"vol"$: volumetrisch rendement [-]
  - $lambda_V$: vullingsgraad [-]
  - $dot(m)$: geleverde massastroom [kg/s]
  - $dot(m)_"inw"$: inwendig verwerkte massastroom [kg/s]
  - $V_e$: effectief geleverd volume per slag [m³]
])
