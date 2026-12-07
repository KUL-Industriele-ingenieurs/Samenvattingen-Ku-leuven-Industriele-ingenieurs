#import "../../../school-template.typ": *

= Spanningstransformatie in het vlak <ch:bw-spanningstransformatie>

// Bron: eigen uitwerking (Excalidraw) + "Alle Bewijzen DIMA.pdf" p. 1-2 (hoofdspanningen, $tau_max$)
// Gecontroleerd 2026-12-06: de afleiding van $sigma_x'$, $tau_(x' y')$ en $sigma_y'$ klopt; fouten uit de
// eerste versie (tensor als "som", teken van $sigma_x$ in $F'_y$, $sin^2$-formule) zijn hersteld.

Een klein stuk uit een opstelling wordt genomen. Bij een as onder buiging en torsie is dat bijvoorbeeld een element met lengte $d ell$, hoogte $d r$ en hoek $d theta$, waarop $sigma_max$ en $tau_max$ werken.

#figure(
  image("../assets/bewijzen/as-element.png", width: 11cm),
  caption: [Een klein element uit een as, genomen op de plaats waar we de spanningen willen kennen],
) <fig:bw-as-element>

== Tensor <sec:bw-tensor>

Een willekeurig vlak in de ruimte wordt bepaald door zijn normaal, de richting loodrecht op dat vlak. Noem die normaal $arrow(n) = (l, m, n)$ (de richtingscosinussen). De spanning op dat vlak is een vector $arrow(t) = (t_x, t_y, t_z)$.

De spanningstensor is niet de som van alle spanningen. Hij is de afbeelding die elke normaal $arrow(n)$ koppelt aan de spanningsvector $arrow(t)$ op het vlak met die normaal. Alle normaal- en schuifspanningen op de zijden van het kubusje (@fig:bw-spanning-3d) zitten erin.

#figure(
  image("../assets/bewijzen/spanningstoestand-3d.png", width: 8cm),
  caption: [Spanningstoestand in een punt: normaalspanningen en schuifspanningen op de zijden van een kubusje],
) <fig:bw-spanning-3d>

Om de normaal- en schuifspanning op het vlak met normaal $arrow(n)$ te berekenen, ontbind je $arrow(t)$ in de component langs $arrow(n)$ en de component in het vlak:

$ arrow(sigma) = (arrow(t) dot arrow(n)) arrow(n) #h(3em) arrow(tau) = arrow(t) - (arrow(t) dot arrow(n)) arrow(n) $

Het evenwicht van een tetraëder (drie zijden langs de assen, één schuin vlak met normaal $arrow(n)$, @fig:bw-tetraeder) geeft dan:

#figure(
  image("../assets/bewijzen/tetraeder-cauchy.png", width: 8cm),
  caption: [Tetraëder met het schuine vlak (normaal $arrow(n)$) en de spanningsvector $arrow(t)$ erop],
) <fig:bw-tetraeder>

#math.equation(
  block: true,
  numbering: "(1)",
  $
    mat(t_x; t_y; t_z) = mat(sigma_x, tau_(y x), tau_(z x); tau_(x y), sigma_y, tau_(z y); tau_(x z), tau_(y z), sigma_z) mat(l; m; n)
  $,
) <eq:bw-cauchy>

De matrix is symmetrisch ($tau_(x y) = tau_(y x)$ enzovoort), want het momentenevenwicht van het kubusje eist dat.

== Spanningen op een gedraaid vlak <sec:bw-gedraaid>

We willen weten wat er gebeurt als we een klein deel van een systeem nemen en dat deel draaien. Een willekeurig element wordt genomen met deze spanningen erop. Draait dat element over een hoek $theta$, dan zijn de spanningen niet meer dezelfde door die oriëntatie: $sigma_x eq.not sigma_x'$.

#figure(
  image("../assets/bewijzen/element-gedraaid.excalidraw.svg", width: 13cm),
  caption: [Hetzelfde punt, twee oriëntaties: de spanningen op het gedraaide element ($sigma_x'$, $sigma_y'$, $tau_(x' y')$) verschillen van die op het oorspronkelijke ($sigma_x$, $sigma_y$, $tau_(x y)$)],
) <fig:bw-element-gedraaid>

Om die spanningen op het gedraaide vlak te berekenen, snijden we het element over de hoek $theta$. Dat geeft een driehoek, en daarop doen we de analyse.

#figure(
  image("../assets/bewijzen/element-snede.excalidraw.svg", width: 6.5cm),
  caption: [Snede onder de hoek $theta$ door het element],
) <fig:bw-snede>

Een rechthoekige driehoek met schuine zijde $d s$ en hoek $theta$ tussen de verticale zijde en de schuine zijde. Uit de meetkunde volgt:

$ d x = d s sin theta #h(3em) d y = d s cos theta $

#figure(
  image("../assets/bewijzen/vlak-driehoek.excalidraw.svg", width: 8cm),
  caption: [Driehoek met de krachten op elke zijde. De $x'$-as staat loodrecht op de schuine zijde ($d s$), de $y'$-as ligt langs $d s$. Alle spanningen zijn positief getekend: normaalspanningen wijzen uit het materiaal, een schuifspanning $tau_(x y)$ wijst op het $x$-vlak (links) naar beneden en op het $y$-vlak (onder) naar links.],
) <fig:bw-driehoek>

Tekenconventie: een normaalspanning is positief als ze uit het vlak wijst (trek). Een schuifspanning is positief als ze op een vlak met uitwendige normaal in de negatieve richting ook in de negatieve richting wijst, zoals getekend. Met $t$ de dikte van het element zijn de oppervlakken van de zijden:

$
  A_(x) = d y thin t = d s cos theta thin t #h(2em) A_(y) = d x thin t = d s sin theta thin t #h(2em) A_(x') = d s thin t
$

#block(inset: (left: 1em))[
  *Belangrijke geometrische functies* (nodig om $cos^2$ en $sin^2$ om te zetten naar $2 theta$):

  $
    sin 2 theta = 2 sin theta cos theta #h(2em) cos^2 theta = (1 + cos 2 theta) / 2 #h(2em) sin^2 theta = (1 - cos 2 theta) / 2
  $
]

=== Krachtenevenwicht langs $x'$ <sec:bw-fx>

Het evenwicht in de richting $x'$ ($sum F'_x = 0$): de kracht $sigma_x' A_(x')$ is gelijk aan de som van de componenten langs $x'$ van de krachten op de andere twee zijden.

$
  sigma_x' thin d s thin t = sigma_x cos theta thin underbrace(d s cos theta thin t, d y thin t) + tau_(x y) sin theta thin underbrace(d s cos theta thin t, d y thin t) + sigma_y sin theta thin underbrace(d s sin theta thin t, d x thin t) + tau_(x y) cos theta thin underbrace(d s sin theta thin t, d x thin t)
$

$d s thin t$ naar de andere kant brengen (wegdelen):

$
  sigma_x' = sigma_x cos theta cos theta + tau_(x y) sin theta cos theta + sigma_y sin theta sin theta + tau_(x y) cos theta sin theta
$

Toepassing van de geometrische functies, met $2 sin theta cos theta = sin 2 theta$:

$ sigma_x' = sigma_x (1 + cos 2 theta) / 2 + sigma_y (1 - cos 2 theta) / 2 + tau_(x y) sin 2 theta $

Haakjes uitwerken:

#math.equation(
  block: true,
  numbering: "(1)",
  $ sigma_x' = (sigma_x + sigma_y) / 2 + (sigma_x - sigma_y) / 2 cos 2 theta + tau_(x y) sin 2 theta $,
) <eq:bw-sigma-x>

=== Krachtenevenwicht langs $y'$ <sec:bw-fy>

Hetzelfde langs $y'$ ($sum F'_y = 0$), met $F'_y = tau_(x' y') d s thin t$. De $y'$-as is $x'$ een kwartslag gedraaid, dus $sigma_x$ en $tau_(x y)$ op het $x$-vlak werken er anders op dan bij $x'$: de component van $sigma_x$ langs $y'$ wijst tegen $y'$ in (min-teken).

$
  tau_(x' y') thin d s thin t = -sigma_x sin theta thin d s cos theta thin t + tau_(x y) cos theta thin d s cos theta thin t + sigma_y cos theta thin d s sin theta thin t - tau_(x y) sin theta thin d s sin theta thin t
$

Opnieuw delen door $d s thin t$:

$
  tau_(x' y') = -sigma_x sin theta cos theta + tau_(x y) cos theta cos theta + sigma_y sin theta cos theta - tau_(x y) sin theta sin theta
$

Analoog: geometrische functies toepassen,

$
  tau_(x' y') = -(sigma_x - sigma_y) / 2 sin 2 theta + tau_(x y) (1 + cos 2 theta) / 2 - tau_(x y) (1 - cos 2 theta) / 2
$

en haakjes uitwerken:

#math.equation(
  block: true,
  numbering: "(1)",
  $ tau_(x' y') = -(sigma_x - sigma_y) / 2 sin 2 theta + tau_(x y) cos 2 theta $,
) <eq:bw-tau>

=== Normaalspanning $sigma_y'$ <sec:bw-sigma-y>

Nominale spanning $sigma_x'$ en schuifspanning $tau_(x' y')$ zijn bepaald (@eq:bw-sigma-x en @eq:bw-tau). De spanning $sigma_y'$ is de normaalspanning op het vlak dat een kwartslag verder staat: we vullen $theta + pi / 2$ in @eq:bw-sigma-x in. Omdat $cos(2 theta + pi) = -cos 2 theta$ en $sin(2 theta + pi) = -sin 2 theta$:

#math.equation(
  block: true,
  numbering: "(1)",
  $ sigma_y' = (sigma_x + sigma_y) / 2 - (sigma_x - sigma_y) / 2 cos 2 theta - tau_(x y) sin 2 theta $,
) <eq:bw-sigma-y>

Optellen van @eq:bw-sigma-x en @eq:bw-sigma-y geeft $sigma_x' + sigma_y' = sigma_x + sigma_y$. De som van de normaalspanningen is dus onafhankelijk van $theta$ (een invariant), en dat is een goede controle op het resultaat.

#frm(
  "Spanningstransformatie in het vlak",
  $ sigma_x' = (sigma_x + sigma_y) / 2 + (sigma_x - sigma_y) / 2 cos 2 theta + tau_(x y) sin 2 theta $
    + $ tau_(x' y') = -(sigma_x - sigma_y) / 2 sin 2 theta + tau_(x y) cos 2 theta $
    + $ sigma_y' = (sigma_x + sigma_y) / 2 - (sigma_x - sigma_y) / 2 cos 2 theta - tau_(x y) sin 2 theta $,
  [met: $theta$ --- hoek van $x$ naar $x'$ (positief tegen de klok) [rad], $sigma_x'$, $sigma_y'$ --- normaalspanningen op het gedraaide element [MPa], $tau_(x' y')$ --- schuifspanning op het gedraaide element [MPa]],
)

== Hoofdspanningen <sec:bw-hoofdspanningen>

// Aangevuld uit "Alle Bewijzen DIMA.pdf" p. 1-2; in de eerste versie ontbrak dit deel.

De hoofdspanningen zijn de extreme waarden van $sigma_x'$ als functie van $theta$. Afleiden van @eq:bw-sigma-x naar $theta$:

$ (d sigma_x') / (d theta) = -(sigma_x - sigma_y) sin 2 theta + 2 tau_(x y) cos 2 theta = 2 tau_(x' y') $

De afgeleide is gelijk aan $2 tau_(x' y')$ (@eq:bw-tau). Een extremum van $sigma_x'$ komt dus voor waar $tau_(x' y') = 0$: op de hoofdvlakken is er geen schuifspanning. Gelijkstellen aan nul:

#math.equation(
  block: true,
  numbering: "(1)",
  $
    tan 2 theta_p = (2 tau_(x y)) / (sigma_x - sigma_y) #h(1em) arrow.l.r.double #h(1em) theta_p = 1/2 arctan (tau_(x y)) / ((sigma_x - sigma_y) slash 2)
  $,
) <eq:bw-theta-p>

Deze vergelijking heeft twee oplossingen, $theta_p$ en $theta_p + 90 degree$: de twee hoofdvlakken staan loodrecht op elkaar. Noem $delta = (sigma_x - sigma_y) slash 2$ en $R = sqrt(delta^2 + tau_(x y)^2)$. Voor één van de twee oplossingen is $cos 2 theta_p = delta slash R$ en $sin 2 theta_p = tau_(x y) slash R$. Invullen in @eq:bw-sigma-x:

$
  sigma = (sigma_x + sigma_y) / 2 + delta dot delta / R + tau_(x y) dot tau_(x y) / R = (sigma_x + sigma_y) / 2 + (delta^2 + tau_(x y)^2) / R = (sigma_x + sigma_y) / 2 + R
$

De andere oplossing (alle tekens omgekeerd) geeft $(sigma_x + sigma_y) slash 2 - R$.

#frm(
  "Hoofdspanningen",
  $ sigma_(I, I I) = (sigma_x + sigma_y) / 2 plus.minus sqrt(((sigma_x - sigma_y) / 2)^2 + tau_(x y)^2) $
    + $ theta_p = 1/2 arctan (tau_(x y)) / ((sigma_x - sigma_y) slash 2) $,
  [met: $sigma_I$, $sigma_(I I)$ --- grootste en kleinste normaalspanning [MPa], $theta_p$ --- hoek naar het hoofdvlak [rad]],
)

== Maximale schuifspanning <sec:bw-taumax>

Op dezelfde manier is $tau_max$ het extremum van $tau_(x' y')$. Afleiden van @eq:bw-tau naar $theta$ en gelijkstellen aan nul:

$
  (d tau_(x' y')) / (d theta) = -(sigma_x - sigma_y) cos 2 theta - 2 tau_(x y) sin 2 theta = 0 #h(1em) arrow.l.r.double #h(1em) theta_s = -1/2 arctan ((sigma_x - sigma_y) slash 2) / (tau_(x y))
$

Omdat $tan 2 theta_s = -1 slash tan 2 theta_p$, ligt $2 theta_s$ precies $90 degree$ van $2 theta_p$. Dus geldt $theta_s = theta_p plus.minus 45 degree$: de vlakken met maximale schuifspanning staan op $45 degree$ van de hoofdvlakken. Invullen ($cos 2 theta_s = tau_(x y) slash R$, $sin 2 theta_s = -delta slash R$) in @eq:bw-tau:

$
  tau_max = -delta dot (-delta / R) + tau_(x y) dot tau_(x y) / R = (delta^2 + tau_(x y)^2) / R = R = sqrt(((sigma_x - sigma_y) / 2)^2 + tau_(x y)^2)
$

Invullen in @eq:bw-sigma-x geeft op dat vlak $sigma' = (sigma_x + sigma_y) slash 2$. Op het vlak met $tau_max$ is de normaalspanning dus niet nul, tenzij $sigma_x + sigma_y = 0$ (zuivere torsie).

#frm(
  "Maximale schuifspanning",
  $
    tau_max = sqrt(((sigma_x - sigma_y) / 2)^2 + tau_(x y)^2) = (sigma_I - sigma_(I I)) / 2 #h(2em) theta_s = theta_p plus.minus 45 degree
  $,
  [met: $tau_max$ --- maximale schuifspanning in het vlak [MPa], $theta_s$ --- hoek naar het vlak met $tau_max$ [rad]],
)
