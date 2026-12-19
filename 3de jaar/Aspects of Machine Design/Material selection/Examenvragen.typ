#import "../../../school-template.typ": *

#let uitw(v) = text(size: 0.85em, fill: gray.darken(30%))[(uitwerken naar #v)]

= Examen <ch:examen>

== Vraagvorm <sec:vraagvorm>

Je krijgt meestal een *case study*, in een van twee vormen:
- *Met een gegeven grafiek:* bepaal objective(s) en constraints, welke stap en welke aanpak (multiple constraints, conflicting objectives, shape factor), de schaal, de assen, de lijnen en wat je met de grafiek doet.
- *Zonder grafiek* ("zoek een materiaal voor een as op torsie"): doe translation, screening, ranking en documentation, soms met een schets van de grafiek.

Het formularium van Material selection is toegelaten. Material selection kwam in 2024 niet op het examen, maar kan altijd.

== Werkwijze <sec:werkwijze>

+ *Translation:* function, objective(s), constraints, free variables als bullets.
+ *OF* in de vrije variabele, *CF* oplossen naar die vrije variabele, invullen in de OF.
+ Splits in *extensief* (gegeven) en *intensief* $= M$ (materiaal). Minimaliseer $M$ of maximaliseer $M^* = 1\/M$.
+ *Aanpak kiezen:*
  - één objective, meerdere constraints: $tilde(m) = max(m_1, m_2)$, coupling line
  - twee objectives: trade-off curve en penalty function $Z$ met $alpha$
  - bending, torsion of knik: shape factor $phi$ in de index
+ *Grafiek:* log-log-assen, de lijn $M$ = constant heeft een vaste helling. Schuif ze naar de kant van de betere $M$ en rangschik *alle* kandidaten boven de lijn.
+ *Screening* van de eigenschappen zonder getal (corrosie, temperatuur) en *documentation*: past het in de realiteit?

#waarschuwing[Een penalty function op een vraag met multiple constraints (of omgekeerd) geeft nul punten. Verwar ook stiffness ($E$) en strength ($sigma_f$) nooit.]

== Case studies <sec:cases>

=== Spiegel voor een grote telescoop
  - *Objective:* minimale massa $m$
  - *Constraints:* doorbuiging $delta < 10 thin mu"m"$, $R = 3 thin "m"$, geen creep: $alpha < 20 dot 10^(-6) "/K"$, $T_m > 500 degree"C"$
  - *Free:* dikte $t$ en materiaal

  $ "OF:" quad m = pi R^2 t rho $
  $ "CF:" quad delta = (3 m g R^2)/(4 pi E t^3) $
  $ => quad m = underbrace(((3 g)/(4 delta))^(1\/2) pi R^4, "extensief") dot underbrace((rho/E^(1\/3))^(3\/2), "intensief") quad arrow.r.double quad M^* = E^(1\/3)/rho "maximaliseren" $

  $alpha$, $T_m$ en creep gaan naar de screening.

=== Materiaal voor veren
  - *Objective:* zoveel mogelijk elastische energie per volume of per massa
  - *Constraint:* niet bezwijken, $sigma <= sigma_f$
  - *Free:* materiaal

  $ W_V = sigma^2/(2 E) <= sigma_f^2/(2 E) quad arrow.r.double quad M_1 = sigma_f^2/E quad ("kleine veren") quad quad M_2 = sigma_f^2/(E rho) quad ("lichte veren") $

  #grid(columns: (1.15fr, 1fr), gutter: 10pt, align: horizon,
    image("assets/S6-veren.png", width: 100%),
    [
      Op de modulus-strength chart is $M_1$ = constant een lijn van *helling 2*:
      $ log E = 2 log sigma_f - log M_1 $
      Schuif ze naar rechtsonder. Daar liggen:
      - rubber: $M_1 = 20$ tot $50 "MJ/m"^3$, maar grote verliesfactor
      - Ti alloys: 4 tot 12, duur
      - CFRP: 6 tot 10
      - spring steel: 3 tot 7, de klassieke keuze
    ],
  )

=== Veilige drukvaten
  - *Objective:* maximale veiligheid: yield before break (kleine vaten), leak before break (grote vaten)
  - *Constraints:* $R$, $t$ en scheurlengte $a_c$ gegeven
  - *Free:* materiaal

  Wandspanning en breukspanning bij een scheur $a_c$:
  $ sigma = (p R)/(2 t) quad quad sigma = (C K_(1c))/sqrt(pi a_c) quad => quad p <= (2 t)/R dot K_(1c)/sqrt(pi a_c) quad arrow.r.double quad M_1 = K_(1c) $
  met: $K_(1c)$ = breuktaaiheid [MPa m#super[1/2]], $C$ = geometrieconstante [-]

  $M_1$ is niet failsafe. Beter: het vat moet plastisch vervormen vóór het breekt, dus bij $sigma = sigma_y$ mag de scheur nog niet groeien.
  $ "Yield before break:" quad sigma_y <= (C K_(1c))/sqrt(pi a_c) quad arrow.l.r.double quad pi a_c <= C^2 (K_(1c)/sigma_y)^2 quad arrow.r.double quad M_2 = K_(1c)/sigma_y $
  $ "Leak before break" (a_c = t\/2, sigma_y = (p R)/(2 t)) ":" quad p <= (4 C^2)/(pi R) dot K_(1c)^2/sigma_y quad arrow.r.double quad M_3 = K_(1c)^2/sigma_y $

  #grid(columns: (1.2fr, 1fr), gutter: 10pt, align: horizon,
    image("assets/S6-drukvat.png", width: 100%),
    [
      Op de fracture toughness-strength chart:
      - $M_2 = K_(1c)\/sigma_f$: helling 1
      - $M_3 = K_(1c)^2\/sigma_f$: helling 1/2
      - $M_4 = sigma_f$: verticaal, want een hoge $sigma_y$ geeft een dunnere wand

      In het zoekgebied linksboven blijven de stalen en Cu-, Al- en Ni-legeringen over.
    ],
  )

=== Energiezuinige ovenwand
  - *Objective:* minimale energie $Q$ per stookcyclus
  - *Constraints:* $T_"max" = 1000 degree"C"$, eventueel een maximale wanddikte
  - *Free:* wanddikte $w$ en materiaal

  De energie gaat verloren door conductie door de wand ($Q_1$) en door het opwarmen van de wand zelf ($Q_2$):
  $ "OF:" quad Q = Q_1 + Q_2 = (lambda (T_i - T_0) t)/w + (C_p rho w (T_i - T_0))/2 $
  met: $t$ = stooktijd [s], $T_i$ = oventemperatuur [K], $T_0$ = buitentemperatuur [K]

  Hier is er geen constraint om $w$ te elimineren: $Q_1$ daalt en $Q_2$ stijgt met $w$, dus er is een optimum $"d"Q\/"d"w = 0$:
  $ w = ((2 lambda t)/(C_p rho))^(1\/2) = (2 a t)^(1\/2) quad #uitw($w$) $
  $ => quad Q = underbrace((T_i - T_0)(2 t)^(1\/2), "extensief") dot underbrace((lambda C_p rho)^(1\/2), "intensief") quad arrow.r.double quad M^* = (lambda C_p rho)^(-1\/2) = a^(1\/2)/lambda $
  met: $a = lambda\/(rho C_p)$ = thermische diffusiviteit [m²/s]

  #grid(columns: (1.2fr, 1fr), gutter: 10pt, align: horizon,
    image("assets/S6-ovenwand.png", width: 100%),
    [
      Op de $lambda$-$a$ chart: $log lambda = 1/2 log a - log M^*$, dus *helling 1/2*, naar rechtsonder schuiven.

      Bij $t = 3 thin "h" approx 10^4 thin "s"$:
      - polymer foam, cork: hoogste $M^*$, maar maximaal $150 degree"C"$
      - glass and carbon foams: $M^*$ tot $10^(-2)$, $w = 140 thin "mm"$
      - refractory brick, aerated concrete: $M^* approx 2 dot 10^(-3)$, $w approx 100 thin "mm"$, houden $1000 degree"C"$
    ],
  )

=== Frame van een precisietoestel
  - *Objective:* minimale vervorming (maximale positienauwkeurigheid)
  - *Constraints:* moet een warmteflux $q$ en trillingen verdragen
  - *Free:* materiaal

  Een warmteflux $q = -lambda thin "d"T\/"d"x$ geeft een temperatuurgradiënt en dus een rekgradiënt $epsilon = alpha (T - T_0)$. Die gradiënt is klein bij een grote $lambda$ en een kleine $alpha$. Trillingen blijven klein als de eigenfrequentie hoog is, zoals bij een lichte, stijve balk:
  $ M_1 = lambda/alpha quad quad M_2 = E^(1\/2)/rho quad "(beide maximaliseren)" $

  Silicium en SiC scoren het best op beide. Al-legeringen zijn de goedkoopste keuze die makkelijk te vormen is.

=== Materiaal voor een warmtewisselaar
  - *Objective:* maximale warmtestroom per oppervlak (minimaal volume)
  - *Constraints:* drukverschil $Delta p$ dragen, bestand tegen chloride (zeewater), tot $150 degree"C"$, beperkte kost
  - *Free:* wanddikte $t$ en materiaal

  Met twee vloeistoffen is de geleiding door de wand beperkend (conduction limited). Met een gas is de convectie beperkend, en daar helpen vinnen meer dan het materiaal.
  $ "OF:" quad Q = q A = (A lambda)/t Delta T $
  $ "CF:" quad sigma = (Delta p thin r)/t <= sigma_y quad arrow.l.r.double quad t = (Delta p thin r)/sigma_y quad #uitw($t$) $
  $ => quad Q = underbrace((A Delta T)/(r Delta p), "extensief") dot underbrace(lambda sigma_y, "intensief" = M) quad "maximaliseren" $

  #grid(columns: (1.1fr, 1fr), gutter: 10pt, align: horizon,
    image("assets/S6-warmtewisselaar.png", width: 100%),
    [
      Op de $lambda$-$sigma_y$ chart is $M$ = constant een lijn van *helling −1*. Naar rechtsboven schuiven geeft Cu- en Al-legeringen.

      De screening op zeewater houdt koperlegeringen over: brass, phosphor bronze, aluminium bronze, nickel-aluminium bronze.
    ],
  )

== Theorievragen <sec:theorievragen>

=== Je krijgt een Ashby chart. Leg uit wat je ziet.
*Antwoord:* Beide assen zijn logaritmisch en tonen elk één materiaaleigenschap. Elk ovaal is een materiaalklasse, met de spreiding van die eigenschappen. De kleur geeft de familie aan. De gestippelde guidelines zijn lijnen met $M$ = constant: alle materialen op één lijn presteren even goed. De helling volgt uit de exponenten in de index, bv. 1 voor $E\/rho$, 2 voor $E^(1\/2)\/rho$ en 3 voor $E^(1\/3)\/rho$.

=== Rangschik je van hoog naar laag of van laag naar hoog?
*Antwoord:* Dat hangt af van de vorm van de index. Bij $M$ (bv. $rho\/E$, de massa) rangschik je van laag naar hoog, want je minimaliseert. Bij $M^* = 1\/M$ rangschik je van hoog naar laag.

=== Wat is het verschil tussen multiple constraints en conflicting objectives?
*Antwoord:* Bij multiple constraints is er één objective (bv. massa) en meerdere constraints. Elke constraint geeft een eigen massa, en de grootste is de actieve: $tilde(m) = max(m_1, m_2)$. Bij conflicting objectives zijn er twee objectives (bv. massa en kost). Die combineer je in een penalty function $Z = C + alpha m$ en je kiest op de trade-off curve.

=== Waarom is de documentation-stap nodig als de index al het beste materiaal geeft?
*Antwoord:* De index bevat alleen de constraints die je hebt opgeschreven. Een glazen baseballbat scoort goed op stijfheid en sterkte per massa, maar breekt bij de eerste slag door de lage breuktaaiheid. Documentation controleert of je geen constraint vergeten bent.
