#import "../../school-template.typ": *

// BRON: Slides/11.mems.pdf (slide 2-18) | Samenvatting DAQ p.45-48 | examenvragen 2019, oefenvraag E20

= MEMS <ch:mems>

MEMS (Micro-Electro-Mechanical Systems) combineren mechanische en elektrische onderdelen van enkele micrometer groot op één siliciumchip. Ze worden gemaakt door micromachining, een techniek die silicium bewerkt tot kleine mechanische structuren. Zo ontstaan sensoren en actuatoren die vaak als één component verpakt zijn. Een condensator kan veel kleiner gemaakt worden dan een weerstand of een spoel, dus is de capacitieve uitlezing het meest gebruikt.

== Capacitieve MEMS-accelerometer <sec:mems-cap>

Een capacitieve MEMS-accelerometer meet versnelling $a$ met een heel kleine differentiële condensator. Het is de seismische massa-veer-demper uit @ch:versnelling, maar dan uit silicium. De massa hangt aan veren en heeft _fingers_ die tussen vaste fingers grijpen (@fig:L11-kam-rust en @fig:L11-kam-structuur). Elke bewegende finger vormt met de vaste fingers aan weerszijden twee condensatoren.

#figure(
  image("assets/L11-kam-rust.png", width: 9.5cm),
  caption: [Kamstructuur in rust en onder versnelling],
  label: <fig:L11-kam-rust>,
)

#figure(
  image("assets/L11-kam-structuur.png", width: 10.5cm),
  caption: [Seismische massa met sensing fingers],
  label: <fig:L11-kam-structuur>,
)

Bij een versnelling $a$ blijft de massa achter, waardoor elke bewegende finger dichter bij de ene vaste finger komt en verder van de andere. De ene capaciteit stijgt dus en de andere daalt, zoals bij elke differentiële condensator (@sec:cap-differentieel).

Omdat een blijvende versnelling een blijvende uitwijking geeft, meet de sensor ook *constante* versnelling (inclusief zwaartekracht). De signalen zijn zeer klein:
- *ADXL50:* $42$ fingers met een spleet van $2 thin mu"m"$ en een totale capaciteit van $0.1 "pF"$. De versterker meet toch een verplaatsing van $20 "pm"$.
- *Crashdetectie (airbags):* bereik van $50 g$ tot $500 g$ en een instelbare bandbreedte van $100$ tot $800 "Hz"$.

@fig:L11-cap-doorsnede toont een tweede opbouw, waarin de massa loodrecht op de chip beweegt. Ze hangt aan een *cantilever*, een balkje dat maar aan één kant vastzit. Boven en onder de massa zit een plaat van *Pyrex* (een glassoort) met een elektrode, op afstand gehouden door *spacers*. De massa vormt zo met de bovenste plaat de capaciteit $C_1$ en met de onderste plaat $C_2$.

Bij een versnelling wordt de ene spleet $d_0 - Delta d$ en de andere $d_0 + Delta d$. Omdat $C = epsilon A \/ d$, vallen permittiviteit en oppervlak weg in de verhouding, zodat die rechtstreeks de verschuiving geeft:

$ (C_1 - C_2) / (C_1 + C_2) = (Delta d) / d_0 $

met:
- $C_1$, $C_2$ --- capaciteit boven en onder de massa [F]
- $d_0$ --- spleet in rust [m]
- $Delta d$ --- verschuiving van de massa [m]

#figure(
  image("assets/L11-cap-doorsnede.png", width: 9cm),
  caption: [Doorsnede met $C_1$ en $C_2$],
  label: <fig:L11-cap-doorsnede>,
)

Een *2-assige accelerometer* plaatst kamstructuren aan alle vier de zijden van de massa, zodat hij versnellingen in twee orthogonale richtingen tegelijk uitleest (@fig:L11-2as).

#figure(
  image("assets/L11-2as.png", width: 8.5cm),
  caption: [2-assige accelerometer],
  label: <fig:L11-2as>,
)

Een *MEMS-vibratiesensor* (@fig:L11-vibratie) meet trillingen met een beweegbare structuur in silicium. Om die structuur los te maken, legt men er bij de productie een tijdelijke laag onder (een *sacrificial layer*) en etst die daarna weg. Het bewegende deel hangt dan vrij aan een veer en kan heen en weer trillen in de *sensing direction*.

Aan weerszijden zitten _fingers_ die tussen de vaste _fingers_ van de *sensorelektroden* schuiven, en elk paar vormt een condensator. De beweging loopt evenwijdig met de _fingers_, waardoor niet de spleet $d$ verandert maar het *overlappende oppervlak* $A$. Beweegt het deel naar rechts, dan schuiven de rechtse _fingers_ dieper in en de linkse verder uit. Rechts stijgt de capaciteit dus en links daalt ze.

Bovenaan kun je de gevoeligheid regelen. De veer is een *tunable spring*: de *pre-stress comb drive* trekt eraan met een instelbare elektrostatische kracht. Hoe harder je de veer voorspant, hoe stijver ze is, net als een strakgespannen snaar. Een lagere voorspanning geeft dus bij dezelfde versnelling een grotere uitwijking en een *hogere gevoeligheid*. De massa bereikt dan wel sneller haar maximale slag, waardoor het *meetbereik* verkleint.

#figure(
  image("assets/L11-vibratie.png", width: 8.5cm),
  caption: [Vibratiesensor met pre-stress comb drive],
  label: <fig:L11-vibratie>,
)

== Piezoresistieve MEMS-accelerometer <sec:mems-piezoresistief>

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Bij een *piëzoresistieve MEMS-accelerometer* hangt de seismische massa met dunne balkjes aan een frame. Bij versnelling buigen die balkjes, waardoor vier piëzoresistieve elementen aan de bovenzijde van de balkjes dezelfde buigrek ondervinden (@ch:rekstroken-1).

    In een *Wheatstonebrug* (@fig:L11-wheatstone, @sec:brugtypes) zouden vier identieke weerstanden elkaar dan volledig opheffen. Veranderen ze alle vier met $+Delta R$, dan verschuiven beide takken gelijk en blijft $V_o = 0$. Twee overstaande elementen moeten dus stijgen ($+Delta R$) terwijl de twee andere dalen ($-Delta R$). Dat kan bijvoorbeeld met *p-type* en *n-type* silicium, omdat hun gage factor een tegengesteld teken heeft (@sec:gf-materialen). Zo krijg je de volle-brug-uitgang $V_o = V_"ex" (Delta R) / R$.
  ],
  figure(
    image("assets/L11-piezoresistief.png", width: 95%),
    label: <fig:L11-piezoresistief>,
  ),
)

#figure(
  fig-canvas(length: 7.5mm, {
    import cetz.draw: *
    let (t, l, r, b) = ((0, 2.2), (-2.2, 0), (2.2, 0), (0, -2.2))
    line(t, l, stroke: 0.85pt + slate)
    line(l, b, stroke: 0.85pt + slate)
    line(t, r, stroke: 0.85pt + slate)
    line(r, b, stroke: 0.85pt + slate)
    let specs = (
      ((-1.1, 1.1), [$p (+Delta R)$], schoolRed),
      ((1.1, 1.1), [$n (-Delta R)$], schoolBlue),
      ((1.1, -1.1), [$p (+Delta R)$], schoolRed),
      ((-1.1, -1.1), [$n (-Delta R)$], schoolBlue),
    )
    for (pos, lbl, kl) in specs {
      let (x, y) = pos
      rect((x - 0.78, y - 0.28), (x + 0.78, y + 0.28), fill: white, stroke: kl + 1.2pt)
      content((x, y), text(size: 7.5pt, fill: kl)[#lbl])
    }
    line(t, (0, 2.7), (-3.5, 2.7), (-3.5, -2.7), (0, -2.7), b, stroke: 0.85pt + slate)
    circle((-3.5, 0), radius: 0.36, fill: white, stroke: 0.85pt + slate)
    content((-3.5, 0.14), text(size: 7pt)[$+$])
    content((-3.5, -0.16), text(size: 7pt)[$-$])
    content((-4.3, 0), text(size: 8.5pt)[$V_"ex"$])
    line((-1.92, 0), (1.92, 0), stroke: (paint: schoolGreen, dash: "dashed"), mark: (start: ">", end: ">", fill: schoolGreen, scale: 0.5))
    content((0, 0.34), text(size: 8.5pt, weight: "bold", fill: schoolGreen)[$V_o$])
    for p in (t, l, r, b) { circle(p, radius: 0.06, fill: black, stroke: none) }
    content((-2.48, 0), text(size: 8pt)[$a$])
    content((2.48, 0), text(size: 8pt)[$b$])
  }),
  caption: [Volle brug met p-type ($+Delta R$) en n-type ($-Delta R$)],
  label: <fig:L11-wheatstone>,
)

== MEMS-gyroscope <sec:mems-gyro>

Een MEMS-gyroscope meet geen lineaire versnelling, maar de hoeksnelheid $omega$. Voor de hoek moet je $omega$ integreren, waarbij fouten oplopen tot *drift*. De meting gebruikt de *Corioliskracht* $F_C$ op een *trillende* massa $m$:

#frm(
  "Corioliskracht",
  $F_C = 2 m (v times omega)$,
  [Staat loodrecht op de snelheid $v$ van de massa en op de rotatie-as $omega$.],
)

met:
- $F_C$ --- Corioliskracht [N]
- $m$, $v$ --- trillende massa [kg] en haar snelheid in het draaiende frame [m/s]
- $omega$ --- hoeksnelheid [rad/s]

Een MEMS-gyroscope is de capacitieve accelerometer met massa en _fingers_ uit @sec:mems-cap, waarvan de massa nu zelf trilt. De Corioliskracht vereist namelijk een bewegende massa, en lagers voor een continu draaiende schijf zijn op micrometerschaal niet te maken. Draait de sensor rond zijn gevoelige as, dan duwt $F_C$ de trillende massa loodrecht op haar trillingsrichting opzij (@fig:L11-gyro-coriolis).

#figure(
  image("assets/L11-gyro-coriolis.png", width: 5.5cm),
  caption: [Corioliskracht $F_C$ loodrecht op $v_"rad"$],
  label: <fig:L11-gyro-coriolis>,
)

Om die zijwaartse beweging apart te meten, zitten twee frames in elkaar (@fig:L11-gyro-nestframes):

+ De massa ① trilt aan verticale veren in een binnenframe ②, zodat ze altijd een snelheid $v$ heeft.
+ Bij rotatie rond de as loodrecht op de tekening werkt $F_C$ dwars op $v$. In de figuur gaat $v$ omhoog en is $omega$ in tegenwijzerzin, dus wijst $F_C$ naar rechts.
+ De massa duwt het binnenframe mee opzij, omdat de zijveren ③ in die richting meegeven.
+ De vingers van het binnenframe verschuiven tegenover de vaste vingers ④ van het buitenframe, waardoor de capaciteit verandert.

#figure(
  image("assets/L11-gyro-nestframes.png", width: 8cm),
  caption: [Gyroscope met twee geneste frames],
  label: <fig:L11-gyro-nestframes>,
)

Omdat de massa heen en weer gaat, wisselt $v$ van teken en $F_C$ dus ook. Het binnenframe trilt daarom zijwaarts mee, en de *amplitude* van die trilling is een maat voor $omega$. Bij stilstand is de amplitude nul.

Er bestaan drie uitvoeringen: *suspended mass*, *rotating plate* en *tuning fork*.

*Suspended mass:* een trillend *drive frame* aan veren draagt *sensing fingers* die de zijwaartse uitwijking capacitief meten (@fig:L11-gyro-frame).
#figure(
  image("assets/L11-gyro-frame.png", width: 9.5cm),
  caption: [Suspended mass-gyroscope],
  label: <fig:L11-gyro-frame>,
)

*Piëzo-elektrische stemvork (tuning fork):* twee trillende armen buigen bij rotatie uit het vlak onder invloed van de Corioliskracht (@fig:L11-gyro-vork).
#figure(
  image("assets/L11-gyro-vork.png", width: 6.5cm),
  caption: [Stemvork-gyro],
  label: <fig:L11-gyro-vork>,
)

#examenbox[Een MEMS-gyroscope gebruikt een *trillende* massa omdat roterende lagers onmogelijk zijn op micrometerschaal. Oefenvraag: zie @sec:ex-mc-mems.]

== MEMS-druksensor <sec:mems-druk>

Een MEMS-druksensor meet de doorbuiging van een dun siliciummembraan onder een druk $P$ ten opzichte van een referentieholte.

*Capacitieve versie (@fig:L11-druk-cap):* het membraan vormt één enkele condensator met de glaselektrode erboven. Doordat thermische uitzetting de spleetafstand $d_0$ verandert, is deze enkelvoudige opbouw temperatuurgevoelig zonder referentiecondensator.
#figure(
  image("assets/L11-druk-cap.png", width: 9cm),
  caption: [Capacitieve MEMS-druksensor],
  label: <fig:L11-druk-cap>,
)

*Piëzoresistieve versie (@fig:L11-druk-piezo):* vier weerstanden staan in een Wheatstonebrug en meten de druk $P$ tegenover de referentiedruk boven het membraan. Omdat een weerstandsbrug op DC werkt, meet deze sensor ook *statische* druk en is geen ladingsversterker nodig.

In de doorsnede liggen $R_1$ en $R_2$ aan de rand en $R_3$ en $R_4$ in het midden. Door tegengestelde rek dalen $R_1$ en $R_2$ bij druk, terwijl $R_3$ en $R_4$ stijgen. Omdat gelijke veranderingen in overstaande armen van de brug staan, tellen alle vier de bijdragen op.
#figure(
  image("assets/L11-druk-piezo.png", width: 9.5cm),
  caption: [Piëzoresistieve MEMS-druksensor],
  label: <fig:L11-druk-piezo>,
)
