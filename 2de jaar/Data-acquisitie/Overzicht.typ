#import "../../school-template.typ": *

= Overzicht en examenvalkuilen <ch:overzicht>

== Master-overzicht sensoren <sec:master-overzicht>

#figure(
  {
    set text(size: 8.5pt)
    table(
      columns: (1.35fr, auto, auto, auto, 1.5fr),
      align: (left, center, center, center, left),
      table.header([*Sensor*], [*Actief / Passief*], [*Excitatie*], [*Statisch?*], [*Kernprincipe & opmerking*]),
      [Potentiometer (@ch:potentiometer)], [actief], [DC / AC], [ja], [$R_m >> R_"pot"$ voor spanningsoverdracht],
      [Rekstrook (@ch:rekstroken-1)], [actief], [DC / AC], [ja], [$Delta R \/ R = "GF" dot epsilon$, brug compenseert $T$],
      [LVDT / Resolver (@ch:inductief)], [actief], [AC], [ja], [fase $0 degree \/ 180 degree$ geeft richting (PSD)],
      [Capacitief (diff.) (@ch:capacitief)], [actief], [AC], [ja], [$(C_1 - C_2)\/(C_1 + C_2) = x \/ d$, onafhankelijk van $epsilon_r$],
      [Hall-sensor (@ch:hall)], [actief], [DC], [ja], [meet fluxdichtheid $B$, werkt vanaf $0 "rpm"$],
      [VR-sensor (@ch:snelheid)], [passief], [geen], [nee], [$e = -N thin d Phi \/ d t$, enkel bij beweging],
      [Optische encoder (@ch:optisch)], [actief], [DC], [ja], [incrementeel (A/B in kwadratuur) of absoluut (Gray-code)],
      [Piëzo-elektrisch (@ch:versnelling)], [passief], [geen], [nee], [$q = d F$, hoogdoorlaatfilter ($f_0$) lekt DC weg],
      [IEPE-accelerometer (@ch:versnelling)], [actief (versterker)], [DC (constante stroom)], [nee], [blijft piëzo: meet geen DC of zwaartekracht],
      [Piëzoresistief (@ch:mems, @ch:druk)], [actief], [DC / AC], [ja], [weerstand in brug, meet ook statische druk/versn.],
      [Hot-wire anemometer (@ch:debiet)], [actief], [DC], [ja], [verhitte draad in brug, $I^2 prop sqrt(v)$, ook lage debieten],
      [Orifice / Venturi (@ch:debiet)], [actief (verschildruk)], [DC / AC], [ja], [vernauwing geeft $Q prop sqrt(Delta p)$, klein bereik],
      [Ultrasoon transit-time (@ch:debiet)], [actief], [AC (puls)], [ja], [looptijdverschil $Delta T$, geen Doppler, $c(T, P)$ is foutbron],
      [Elektromagnetisch (@ch:debiet)], [actief], [AC (trapezium)], [ja], [$e = B l v$, geen drukverlies, vloeistof $>= 5 thin mu"S/cm"$],
      [RTD / Pt100 (@ch:temperatuur)], [actief], [DC / puls], [ja], [pulsen tegen self-heating; 4-draads tegen kabel-$R$],
      [NTC / PTAT (@ch:temperatuur)], [actief], [DC], [ja], [NTC in kelvin; PTAT $= (k T \/ q) ln N$],
      [Thermokoppel (@ch:temperatuur)], [passief], [geen], [ja (verschil)], [meet $T_1 - T_2$; tel $T_2$ altijd bij],
    )
  },
  caption: [Overzicht van alle sensortypes (@ch:potentiometer -- @ch:temperatuur)],
)

== Top 12 examenvalkuilen <sec:top-valkuilen>

+ *0.5 LSB vs. 1 LSB:* maximale kwantiseringsfout is $0.5 "LSB"$; de maximaal toegelaten aperture error is ook $0.5 "LSB"$. Enkel de stap tussen twee codes is $1 "LSB"$.
+ *Shunt $C$ vs. shunt $R$ bij piëzo:* extra parallelle $C_"sh"$ verlaagt $f_0 = 1 \/ (2 pi R C_T)$ (en verlaagt $K_v$); extra parallelle weerstand verkleint de totale weerstand $R$ en *verhoogt* $f_0$.
+ *RTD self-heating vs. kabelweerstand:* self-heating ($I^2 R$) beperk je met *stroompulsen*; kabelweerstand elimineer je met *4-draadsmeting (Kelvin)* (verandert stroom niet).
+ *Ingeklemd membraan (@ch:druk):* lineair enkel voor kleine *verplaatsing/dikte*-verhouding ($y_c \/ t$), niet verplaatsing/diameter.
+ *Rekstrookjes op membraan:* *radiale* strookjes meten aan de *rand* (grootste rek); *tangentiële* strookjes meten in het *midden*.
+ *Capacitieve sensor:* vereist *AC-excitatie* (DC loopt niet door $C$), maar meet wél *statische* verplaatsingen omdat de excitatie wisselt.
+ *IEPE-accelerometer:* heeft een constante-stroomvoeding nodig voor de ingebouwde versterker, maar blijft een piëzo-kristal en meet dus *geen DC of zwaartekracht*.
+ *Ultrasone debietmeter (@ch:debiet):* transit-time meet looptijdverschil $Delta T$ en gebruikt *geen* Doppler-effect; grootste foutbron is $c^2$ (afhankelijk van $T, P$).
+ *MEMS-gyroscope (@ch:mems):* gebruikt een *trillende* massa (Corioliskracht $F_C = 2 m (v times omega)$), geen draaiende schijf (onmogelijk op micrometerschaal).
+ *Nyquist ($f_s > 2 f_"max"$):* strikt groter dan $2 f_"max"$, omdat je bij exact $2 f_"max"$ op alle nuldoorgangen kunt samplen en overal $0$ meet.
+ *Potentiometer belasting:* kies $R_m >> R_"pot"$ voor maximale *spanningsoverdracht* (niet $R_m = R_"out"$, dat is voor vermogensoverdracht).
+ *Load cell:* controleer op de tekening welke strookjes actief zijn (neutrale lijn = inactief!), negeer afleiders ($nu$ bij buiging, totale lengte, $R$), en haal het teken uit $V_+ - V_-$.
