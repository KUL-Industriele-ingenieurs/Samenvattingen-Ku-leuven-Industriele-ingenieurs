#import "../../school-template.typ": *
#import "examenvraag.typ": examenvraag

// BRON: Slides/11.mems.pdf (slide 2-18) | Samenvatting DAQ p.45-48 | examenvragen 2019, oefenvraag E20

= MEMS <ch:mems>

MEMS (Micro-Electro-Mechanical Systems) combineren mechanische en elektrische onderdelen van enkele micrometer groot op één siliciumchip. Ze worden gemaakt door micromachining, waarbij silicium bewerkt wordt tot kleine mechanische structuren. Zo ontstaan sensoren en actuatoren die vaak als één component verpakt zijn. Een condensator kan veel kleiner gemaakt worden dan een weerstand of een spoel, dus is de capacitieve uitlezing het meest gebruikt.

== Capacitieve MEMS-accelerometer <sec:mems-cap>

Een capacitieve MEMS-accelerometer meet versnelling $a$ met een heel kleine differentiële condensator. Het is de seismische massa-veer-demper uit @ch:versnelling, maar dan uit silicium. De massa hangt aan veren en heeft vingers die tussen vaste vingers grijpen. Elke bewegende vinger vormt met de vaste vingers aan weerszijden twee condensatoren.

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L11-kam-rust.png", width: 100%),
    caption: [Kamstructuur in rust en onder versnelling: de massa verschuift ten opzichte van de vaste platen (slide 2)],
    label: <fig:L11-kam-rust>,
  ),
  figure(
    image("assets/L11-kam-structuur.png", width: 100%),
    caption: [Seismische massa, veren, ankers en sensing fingers (slide 3)],
    label: <fig:L11-kam-structuur>,
  ),
)

Bij een versnelling $a$ blijft de massa achter, waardoor elke bewegende vinger dichter bij de ene vaste vinger komt en verder van de andere. Zoals bij elke differentiële condensator (@sec:cap-differentieel) geeft de verhouding $(C_1 - C_2) \/ (C_1 + C_2) = (Delta d) \/ d_0$ rechtstreeks de verschuiving $Delta d$ zonder invloed van permittiviteit of oppervlak. Omdat een blijvende versnelling een blijvende uitwijking geeft, meet de sensor ook *constante* versnelling (inclusief zwaartekracht). De verplaatsing is heel klein, dus een nauwkeurige elektronische feedbacklus is nodig. Voor crashdetectie (airbags) bestaan chips met een bereik van $50 g$ tot $500 g$ en een instelbare bandbreedte van $100$ tot $800 "Hz"$.

#figure(
  image("assets/L11-cap-doorsnede.png", width: 9cm),
  caption: [Doorsnede met $C_1$ en $C_2$ rond de seismische massa (slide 9)],
  label: <fig:L11-cap-doorsnede>,
)

Een *2-assige accelerometer* heeft kamstructuren aan alle vier de zijden van de massa. Een *MEMS-vibratiesensor* maakt zijn bewegende deel vrij door offerlagen (*sacrificial layers*) weg te etsen en meet de verandering van het overlappende vingeroppervlak. Met een elektrisch voorgespannen kam (*pre-stress comb drive*) stel je de veerstijfheid softwarematig in: een slappere veer geeft meer gevoeligheid, maar een kleiner meetbereik.

#grid(
  columns: (1.15fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L11-2as.png", width: 92%),
    caption: [Tweede generatie: 2-assige accelerometer (slide 8)],
    label: <fig:L11-2as>,
  ),
  figure(
    image("assets/L11-vibratie.png", width: 88%),
    caption: [Vibratiesensor met afstelbare veer en comb drive (slide 11)],
    label: <fig:L11-vibratie>,
  ),
)

== Piezoresistieve MEMS-accelerometer <sec:mems-piezoresistief>

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Hier hangt de seismische massa met dunne balkjes aan een frame. Bij versnelling buigen die balkjes, waardoor vier piëzoresistieve elementen van weerstand veranderen (@ch:rekstroken-1). Omdat vier identieke weerstandsveranderingen elkaar in een Wheatstonebrug zouden opheffen, zijn twee elementen n-type en twee p-type, zodat ze tegengesteld reageren.
  ],
  figure(
    image("assets/L11-piezoresistief.png", width: 95%),
    caption: [Piëzoresistieve MEMS-accelerometer met balkjes en massa (slide 10)],
    label: <fig:L11-piezoresistief>,
  ),
)

== MEMS-gyroscope en MEMS-druksensor <sec:mems-gyro-druk>

=== MEMS-gyroscope <sec:mems-gyro>

Een MEMS-gyroscope meet de hoeksnelheid $omega$ via de *Corioliskracht* $F_C$ op een *trillende* massa $m$. Draait de sensor rond zijn gevoelige as, dan duwt die kracht de massa loodrecht op haar trillingsrichting opzij.

#frm(
  "Corioliskracht",
  $F_C = 2 m (v times omega)$,
  [Staat loodrecht op de snelheid $v$ van de massa en op de rotatie-as $omega$.],
)

met:
- $F_C$ --- Corioliskracht [N]
- $m$, $v$ --- trillende massa [kg] en haar snelheid in het draaiende frame [m/s]
- $omega$ --- hoeksnelheid [rad/s]

De massa moet bewegen om een Corioliskracht te krijgen, maar lagers voor een continu draaiende schijf zijn op micrometerschaal niet te maken. Daarom gebruikt men een trillend *drive frame* (*suspended mass*), een trillende plaat (*rotating plate*) of een piëzo-elektrische stemvork (*tuning fork*). De zijwaartse uitwijking wordt capacitief uitgelezen.

#grid(
  columns: (0.75fr, 1.25fr, 0.85fr),
  gutter: 0.8em,
  align: horizon,
  figure(
    image("assets/L11-gyro-coriolis.png", width: 95%),
    caption: [Corioliskracht $F_C$ opzij (slide 13)],
    label: <fig:L11-gyro-coriolis>,
  ),
  figure(
    image("assets/L11-gyro-frame.png", width: 100%),
    caption: [Drive frame en sensing fingers (slide 15)],
    label: <fig:L11-gyro-frame>,
  ),
  figure(
    image("assets/L11-gyro-vork.png", width: 95%),
    caption: [Stemvork-gyro (slide 16)],
    label: <fig:L11-gyro-vork>,
  ),
)

#examenvraag("oefenvraag E20", [Waarom heeft een MEMS-gyroscope een trillende en geen draaiende massa?],
  opties: (
    [omdat draaien te veel energie kost],
    [omdat de corioliskracht alleen een snelheid nodig heeft, en een trillende massa die op een chip haalbaar maakt],
    [omdat een draaiende massa niet nauwkeurig genoeg is],
    [omdat het goedkoper is],
  ),
  juist: "B",
)[$F_C = 2 m (v times omega)$ vereist een snelheid $v$, maar draaiende lagers zijn op micrometerschaal onmogelijk te bouwen. Een trillende massa levert die snelheid afwisselend in twee richtingen. A, C en D noemen niet de eigenlijke reden.]

=== MEMS-druksensor <sec:mems-druk>

Een MEMS-druksensor meet de doorbuiging van een dun siliciummembraan boven een referentieholte. De *capacitieve* versie vormt één enkele condensator tussen membraan en elektrode, waardoor ze temperatuurinvloeden niet zonder referentie kan wegwerken. De *piëzoresistieve* versie plaatst vier weerstanden ($R_1, R_2$ groter en $R_3, R_4$ kleiner bij druk) in een brug en meet relatief ten opzichte van de referentiedruk achter het membraan.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    image("assets/L11-druk-cap.png", width: 92%),
    caption: [Capacitieve MEMS-druksensor (slide 17)],
    label: <fig:L11-druk-cap>,
  ),
  figure(
    image("assets/L11-druk-piezo.png", width: 92%),
    caption: [Piëzoresistieve MEMS-druksensor in brug (slide 18)],
    label: <fig:L11-druk-piezo>,
  ),
)

Meer over druksensoren staat in @ch:druk en de overige examenvragen in @ch:examenvragen.
