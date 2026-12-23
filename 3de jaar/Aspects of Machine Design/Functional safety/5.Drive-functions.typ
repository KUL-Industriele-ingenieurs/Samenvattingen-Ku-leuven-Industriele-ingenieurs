#import "../../../school-template.typ": *

= Safety functions voor drives <ch:drives>

== Stop categories <sec:stop-categories>

Er zijn drie soorten stops voor een motor met een variable frequency drive (VFD):

#table(
  columns: (auto, auto, auto, 1fr),
  align: left,
  table.header([*Cat.*], [*Type*], [*Functie*], [*Voeding naar de motor*]),
  [*0*], [Uncontrolled stop], [*STO* (Safe Torque Off)], [Stroom valt direct weg, dus de motor loopt vrij uit.],
  [*1*], [Controlled stop], [*SS1* (Safe Stop 1)], [Stroom valt pas weg na gecontroleerde stilstand.],
  [*2*], [Controlled stop], [*SS2* (Safe Stop 2)], [Stroom blijft aanwezig om de positie vast te houden.],
)

Een *emergency stop* mag enkel categorie 0 of 1 zijn. Hij heeft voorrang op alles en vraagt een *manual reset*. SS2 is daarom niet geschikt als emergency stop.

== SS1 en SS2 <sec:ss1-ss2>

#block(breakable: false, grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #figure(
      image("assets/SS1.png", width: 6cm),
      caption: [Safe Stop 1: afremprofiel gevolgd door STO.],
      label: <fig:ss1-profiel>,
    )
    SS1 remt de motor af volgens een vast profiel. Bij stilstand volgt STO, zodat de motor niet per ongeluk kan herstarten. Je kiest dit bij grote inertie, zoals bij een ventilator of zaag.
  ],
  [
    #figure(
      image("assets/SS2.png", width: 6cm),
      caption: [Safe Stop 2: afremprofiel gevolgd door SOS.],
      label: <fig:ss2-profiel>,
    )
    SS2 remt hetzelfde af, maar *Safe Operating Stop* (*SOS*) houdt daarna koppel op de motor. Dit past bij een hangende last.
  ],
))

== Iconen herkennen <sec:iconen>

#examenbox[
  Op het examen krijg je één icoon in zwart-wit zonder tekst als *multiple choice* (+2 juist, -1 fout). Let op de symbolen: $v$ = speed, $s$ = position, $M$ = torque en rood = *no-go zone* (in zwart-wit een donker vlak).
]

#table(
  columns: (auto, auto, 1fr),
  align: left + horizon,
  table.header([*Icoon*], [*Functie*], [*Herken aan / doet*]),
  [#image("assets/STO.png", width: 2.6cm)], [*STO* \ Safe Torque Off], [$v$ zakt vrij uit in een kromme. Alles rechts van $t_1$ is rood omdat de stroom wegvalt.],
  [#image("assets/SS1-diagram.png", width: 2.6cm)], [*SS1* \ Safe Stop 1], [$v$ daalt lineair naar 0. Daarna is alles rood omdat STO de stroom uitschakelt.],
  [#image("assets/SS2-diagram.png", width: 2.6cm)], [*SS2* \ Safe Stop 2], [Lijkt op SS1, maar na stilstand blijft een smalle witte strook rond $s$ voor SOS.],
  [#image("assets/SOS.png", width: 2.6cm)], [*SOS* \ Safe Operating Stop], [Na stilstand blijft $s$ in een venster tussen $s_1$ en $s_2$, met rood boven en onder.],
  [#image("assets/SLS.png", width: 2.6cm)], [*SLS* \ Safe Limited Speed], [Na $t_1$ blijft $v$ onder $v_"max"$. Het rode vlak zit enkel erboven.],
  [#image("assets/SLI.png", width: 2.6cm)], [*SLI* \ Safely Limited Increment], [$s$ en $v$ samen in één grafiek. De as mag maar één stap $Delta s$ bewegen, dus $s$ blijft tussen twee rode vlakken.],
  [#image("assets/SSR.png", width: 2.6cm)], [*SSR* \ Safe Speed Range], [$v$ blijft tussen $v_1$ en $v_2$. Rood zit boven én onder (overspeed en underspeed).],
  [#image("assets/SDI.png", width: 2.6cm)], [*SDI* \ Safe Direction], [$v$ gaat door de tijdas en rood ligt enkel erboven, dus de motor mag maar in één richting draaien.],
  [#image("assets/Safe-Limited-Position-SLP.png", width: 2.6cm)], [*SLP* \ Safely Limited Position], [Enkel $s$, geen $v$. De positie golft tussen de grenzen $s_1$ en $s_2$.],
  [#image("assets/Safe-brake-test-SBT.png", width: 2.6cm)], [*SBT* \ Safe Brake Test], [De enige met $M$. Bij stilstand duwt een koppelpuls tegen de rem om te testen of die houdt.],
  [#image("assets/Safe-Brake-Control-SBC.png", width: 2.6cm)], [*SBC* \ Safe Brake Control], [Tekst *Brake on* in het rode vlak. Na stilstand valt een externe veiligheidsrem in, die ook bij stroomuitval werkt.],
)

== Verwarparen <sec:verwarparen>

- *SS1 vs SS2:* SS1 eindigt met stroom weg (alles rood), SS2 met SOS en koppel (witte strook).
- *SLS vs SSR:* SLS bewaakt enkel de bovengrens, SSR bewaakt zowel boven- als ondergrens.
- *SOS vs SLP:* SOS houdt de as stil in een venster, SLP bewaakt een bewegende as.
- *SBT vs SBC:* SBT test de rem met een koppelpuls, SBC stuurt de rem veilig aan.
