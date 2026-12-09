#import "../../school-template.typ": *

// BRON: Slides/1.DAQ_introductie.pdf (slides 6-12) | Planning.pdf | Voorbeeldexamen 25-26.pdf
//       Examen/tip.txt | Examen/Exam(en) feedback januari 2025.md | Studforum (pub/bac2/ea/sensoren)

// Ongenummerd, zodat hoofdstuk N gelijk loopt met slidedeck N.
#set heading(numbering: none)

= Informatie over het vak <ch:informatie>

== Organisatie <sec:organisatie>

Het vak bestaat uit hoorcolleges (live en op Toledo) door prof. Peter Slaets, voortbouwend op het materiaal van prof. Luc Janssens. Slides en animaties vormen de leidraad, aangevuld met het tekstboek voor afleidingen en verdieping.

== Inhoud <sec:inhoud>

#table(
  columns: (1fr, auto),
  align: (left, left),
  table.header([*Onderwerp*], [*Hoofdstukken*]),
  [Introductie en sensorkarakteristieken], [@ch:introductie, @ch:karakteristieken],
  [Verplaatsing: potentiometers, rekstroken, inductief, capacitief, Hall], [@ch:potentiometer -- @ch:hall],
  [Snelheid, optische encoders (extra), versnelling en MEMS], [@ch:snelheid -- @ch:mems],
  [Druk, kracht, debiet en temperatuur], [@ch:druk -- @ch:temperatuur],
  [Signal conditioning, DAC, ADC, sampling en data-interfacing], [@ch:signaalconditionering -- @ch:interfacing],
)

== Examen <sec:examen>

Het examen duurt *1,5 uur*, is schriftelijk, gesloten boek en zonder rekenmachine. In 25--26 bestond het uit 23 meerkeuzevragen (1 punt, met giscorrectie) en 3 invuloefeningen op 3 punten (zonder giscorrectie, 10 % foutmarge). Kleur ook het tekenvakje in als er een is en noteer antwoorden alleen op het antwoordblad (antwoorden op andere bladen worden genegeerd).

=== Puntentelling meerkeuze

#table(
  columns: (1fr, auto),
  align: (left, center),
  table.header([*Wat je kleurt op het antwoordblad*], [*Score*]),
  [1 vakje (juist), 2 vakjes (incl. juist) of 3 vakjes (incl. juist)], [$1$, $1\/3$ of $1\/9$],
  [1, 2 of 3 vakjes zonder het juiste], [$-1\/3$],
  [niets, alles of ongeldig (niet donker genoeg)], [$0$],
)

#examenbox[Er wordt niets gevraagd buiten de behandelde lesstof. Lees meerkeuzevragen woord voor woord (afleiders verschillen vaak maar in één woord) en oefen de 3-punten-oefeningen (load cell met rekstroken in een Wheatstonebrug) vlot uit het hoofd.]


