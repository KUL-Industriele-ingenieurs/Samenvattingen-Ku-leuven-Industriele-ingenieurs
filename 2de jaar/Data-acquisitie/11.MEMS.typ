#import "../../school-template.typ": *

// BRON: Slides/11.mems.pdf (slide 2-18) | Samenvatting DAQ p.45-48 | examenvragen 2019, oefenvraag E20

= MEMS <ch:mems>

MEMS (Micro-Electro-Mechanical Systems) combineren mechanische en elektrische onderdelen van enkele micrometer groot op één siliciumchip. Ze worden gemaakt door micromachining, waarbij silicium bewerkt wordt tot kleine mechanische structuren. Zo ontstaan sensoren en actuatoren die vaak als één component verpakt zijn. Een condensator kan veel kleiner gemaakt worden dan een weerstand of een spoel, dus is de capacitieve uitlezing het meest gebruikt.

== Capacitieve MEMS-accelerometer <sec:mems-cap>

Een capacitieve MEMS-accelerometer meet versnelling $a$ met een heel kleine differentiële condensator. Het is de seismische massa-veer-demper uit @ch:versnelling, maar dan uit silicium. De massa hangt aan veren en heeft vingers die tussen vaste vingers grijpen (@fig:L11-kam-rust en @fig:L11-kam-structuur). Elke bewegende vinger vormt met de vaste vingers aan weerszijden twee condensatoren.

#figure(
  image("assets/L11-kam-rust.png", width: 9.5cm),
  caption: [Kamstructuur in rust en onder versnelling: de massa verschuift ten opzichte van de vaste platen (slide 2)],
  label: <fig:L11-kam-rust>,
)

#figure(
  image("assets/L11-kam-structuur.png", width: 10.5cm),
  caption: [Seismische massa, veren, ankers en sensing fingers (slide 3)],
  label: <fig:L11-kam-structuur>,
)

Bij een versnelling $a$ blijft de massa achter, waardoor elke bewegende vinger dichter bij de ene vaste vinger komt en verder van de andere. De ene capaciteit stijgt dus en de andere daalt, zoals bij elke differentiële condensator (@sec:cap-differentieel).

Omdat een blijvende versnelling een blijvende uitwijking geeft, meet de sensor ook *constante* versnelling (inclusief zwaartekracht). De signalen zijn zeer klein. De ADXL50 heeft bijvoorbeeld $42$ vingers met een spleet van $2 thin mu"m"$ en samen $0.1 "pF"$. Zijn versterker kan toch een verplaatsing van $20 "pm"$ meten. Voor crashdetectie (airbags) bestaan chips met een bereik van $50 g$ tot $500 g$ en een instelbare bandbreedte van $100$ tot $800 "Hz"$.

@fig:L11-cap-doorsnede toont een tweede opbouw, waarbij de massa loodrecht op de chip beweegt. De seismische massa hangt aan een *cantilever*, een balkje dat maar aan één kant vastzit. Boven en onder de massa zit een plaat van *Pyrex* (een glassoort) met een elektrode. *Spacers* houden die platen op afstand. De massa vormt zo met de bovenste plaat de capaciteit $C_1$ en met de onderste plaat $C_2$. Bij versnelling wordt de ene spleet $d_0 - Delta d$ en de andere $d_0 + Delta d$. Daarom geeft de verhouding rechtstreeks de verschuiving, zonder invloed van permittiviteit of oppervlak:

$ (C_1 - C_2) / (C_1 + C_2) = (Delta d) / d_0 $

met:
- $C_1$, $C_2$ --- capaciteit boven en onder de massa [F]
- $d_0$ --- spleet in rust [m]
- $Delta d$ --- verschuiving van de massa [m]

#figure(
  image("assets/L11-cap-doorsnede.png", width: 9cm),
  caption: [Doorsnede met $C_1$ en $C_2$ rond de seismische massa (slide 9)],
  label: <fig:L11-cap-doorsnede>,
)

Een *2-assige accelerometer* plaatst kamstructuren aan alle vier de zijden van de massa, zodat hij versnellingen in twee orthogonale richtingen tegelijk uitleest (@fig:L11-2as).

#figure(
  image("assets/L11-2as.png", width: 8.5cm),
  caption: [Tweede generatie: 2-assige accelerometer (slide 8)],
  label: <fig:L11-2as>,
)

Een *MEMS-vibratiesensor* maakt zijn bewegende deel vrij door onderliggende offerlagen (*sacrificial layers*) weg te etsen. Anders dan bij sensoren die een spleetafstand $d$ variëren, meet dit ontwerp de verandering van het overlappende vingeroppervlak $A$ bij trilling. Het bewegende deel hangt aan een voorgespannen veer. Met een elektrische kam (*pre-stress comb drive*, @fig:L11-vibratie) stel je die voorspanning in, en daarmee de veerconstante. Zo kun je de gevoeligheid regelen. Een slappere veer geeft bij dezelfde versnelling een grotere uitwijking en dus een hogere gevoeligheid. De massa bereikt dan wel sneller haar maximale slag, wat het meetbereik verkleint.

#figure(
  image("assets/L11-vibratie.png", width: 8.5cm),
  caption: [Vibratiesensor met afstelbare veer en comb drive (slide 11)],
  label: <fig:L11-vibratie>,
)

== Piezoresistieve MEMS-accelerometer <sec:mems-piezoresistief>

Naast capacitieve uitlezing kun je een MEMS-accelerometer ook piëzoresistief uitlezen.

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Bij een *piëzoresistieve MEMS-accelerometer* hangt de seismische massa met dunne balkjes aan een frame. Bij versnelling buigen die balkjes, waardoor vier piëzoresistieve elementen aan de bovenzijde van de balkjes dezelfde buigrek ondervinden (@ch:rekstroken-1).

    In een *Wheatstonebrug* (@fig:L11-wheatstone, @sec:brugtypes) zouden vier identieke weerstanden elkaar dan volledig opheffen: veranderen ze alle vier met $+Delta R$, dan verschuiven beide takken gelijk en blijft $V_o = 0$. Twee overstaande elementen moeten dus stijgen ($+Delta R$) terwijl de twee andere dalen ($-Delta R$). Dat kan bijvoorbeeld met *p-type* en *n-type* silicium, omdat hun gage factor een tegengesteld teken heeft (@sec:gf-materialen). Zo krijg je de volle-brug-uitgang $V_o = V_"ex" (Delta R) / R$.
  ],
  figure(
    image("assets/L11-piezoresistief.png", width: 95%),
    caption: [Piëzoresistieve MEMS-accelerometer met balkjes en massa (slide 10)],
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
  caption: [Volle Wheatstonebrug met twee p-type ($+Delta R$) en twee n-type ($-Delta R$) elementen],
  label: <fig:L11-wheatstone>,
)

== MEMS-gyroscope <sec:mems-gyro>

Een MEMS-gyroscope meet geen lineaire versnelling, maar de hoeksnelheid $omega$ via de *Corioliskracht* $F_C$ op een *trillende* massa $m$. Draait de sensor rond zijn gevoelige as, dan duwt die kracht de massa loodrecht op haar trillingsrichting opzij:

#frm(
  "Corioliskracht",
  $F_C = 2 m (v times omega)$,
  [Staat loodrecht op de snelheid $v$ van de massa en op de rotatie-as $omega$.],
)

met:
- $F_C$ --- Corioliskracht [N]
- $m$, $v$ --- trillende massa [kg] en haar snelheid in het draaiende frame [m/s]
- $omega$ --- hoeksnelheid [rad/s]

De massa moet bewegen om een Corioliskracht te krijgen, maar lagers voor een continu draaiende schijf zijn op micrometerschaal niet te maken. Daarom beweegt in een MEMS-gyroscope een massa heen en weer. Draait de sensor, dan buigt de Corioliskracht $F_C$ die massa loodrecht op haar trillingsrichting opzij (@fig:L11-gyro-coriolis). Die zijwaartse uitwijking is een maat voor de hoeksnelheid $omega$.

#figure(
  image("assets/L11-gyro-coriolis.png", width: 5.5cm),
  caption: [Corioliskracht $F_C$ opzij (slide 13)],
  label: <fig:L11-gyro-coriolis>,
)

Om die zijwaartse beweging apart te meten, kun je twee frames in elkaar nesten. De massa trilt aan veren in een binnenframe. Het binnenframe hangt met veren, loodrecht op de eerste, in een buitenframe. De Corioliskracht verschuift zo het binnenframe opzij, en vaste vingers meten die verschuiving.

Er bestaan drie uitvoeringen: _suspended mass_, _rotating plate_ en _tuning fork_. Hier volgen de eerste en de laatste.

- *Suspended mass:* een *drive frame* hangt aan veren en trilt heen en weer. Het draagt *sensing fingers*, die de zijwaartse uitwijking capacitief meten (@fig:L11-gyro-frame).
#figure(
  image("assets/L11-gyro-frame.png", width: 9.5cm),
  caption: [Suspended mass met drive frame en sensing fingers (slide 15)],
  label: <fig:L11-gyro-frame>,
)

- *Piëzo-elektrische stemvork (tuning fork):* twee trillende armen buigen bij rotatie uit het vlak onder invloed van de Corioliskracht (@fig:L11-gyro-vork).
#figure(
  image("assets/L11-gyro-vork.png", width: 6.5cm),
  caption: [Stemvork-gyro (slide 16)],
  label: <fig:L11-gyro-vork>,
)

#examenbox[Valkuil: een MEMS-gyroscope gebruikt een *trillende* massa omdat roterende lagers onmogelijk zijn op micrometerschaal. Oefenvraag: zie @sec:ex-mc-mems.]

== MEMS-druksensor <sec:mems-druk>

Tot slot wordt micromachining ook veel gebruikt voor compacte druksensoren. Een MEMS-druksensor meet de doorbuiging van een dun siliciummembraan onder een druk $P$ ten opzichte van een referentieholte:

- *Capacitieve versie (@fig:L11-druk-cap):* vormt één enkele condensator tussen het membraan en de glaselektrode erboven. Doordat thermische uitzetting de spleetafstand $d_0$ verandert, is deze enkelvoudige opbouw temperatuurgevoelig zonder referentiecondensator.
#figure(
  image("assets/L11-druk-cap.png", width: 9cm),
  caption: [Capacitieve MEMS-druksensor (slide 17)],
  label: <fig:L11-druk-cap>,
)

- *Piëzoresistieve versie (@fig:L11-druk-piezo):* plaatst vier weerstanden in een brug en meet relatief ten opzichte van de referentiedruk achter het membraan. In de doorsnede liggen $R_1$ en $R_2$ aan de rand en $R_3$ en $R_4$ in het midden. Een membraan dat aan de rand vastzit, rekt aan de rand tegengesteld aan het midden. Daardoor dalen $R_1$ en $R_2$ bij druk, terwijl $R_3$ en $R_4$ stijgen.
#figure(
  image("assets/L11-druk-piezo.png", width: 9.5cm),
  caption: [Piëzoresistieve MEMS-druksensor in brug (slide 18)],
  label: <fig:L11-druk-piezo>,
)

Meer over druksensoren staat in @ch:druk en de overige examenvragen in @ch:examenvragen.
