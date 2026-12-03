#import "../../school-template.typ": *

// BRON: Slides/1.DAQ_introductie.pdf (slides 6-12) | Planning.pdf | Voorbeeldexamen 25-26.pdf
//       Examen/tip.txt | Examen/Exam(en) feedback januari 2025.md | Studforum (pub/bac2/ea/sensoren)

// Ongenummerd, zodat hoofdstuk N gelijk loopt met slidedeck N.
#set heading(numbering: none)

= Informatie over het vak <ch:informatie>

== Organisatie <sec:organisatie>

Het vak bestaat alleen uit hoorcolleges, die je live op de campus of via opnames op Toledo volgt. Prof. Peter Slaets geeft het vak sinds 2023-2024 en bouwt voort op het materiaal van zijn voorganger, prof. Luc Janssens.

De slides en animaties zijn de leidraad om te studeren. Het tekstboek bestel je via Toledo. Je gebruikt het als iets niet duidelijk is, voor afleidingen en voor extra informatie, omdat het soms veel verder gaat dan de slides.

== Inhoud <sec:inhoud>

De onderwerpen volgen de blokken van een meetsysteem (@sec:meetsysteem), van de sensor tot de data-interfacing.

#table(
  columns: (1fr, auto),
  align: (left, left),
  table.header([*Onderwerp*], [*Hoofdstukken*]),
  [Introductie en sensorkarakteristieken], [@ch:introductie, @ch:karakteristieken],
  [Verplaatsing: potentiometers, rekstroken, inductief, capacitief, Hall], [@ch:potentiometer -- @ch:hall],
  [Snelheid, versnelling en MEMS], [@ch:snelheid -- @ch:mems],
  [Optische encoders (extra)], [@ch:optisch],
  [Druk, kracht, debiet en temperatuur], [@ch:druk -- @ch:temperatuur],
  [Signaalconditionering, DAC, ADC en bemonstering], [@ch:signaalconditionering -- @ch:sampling],
  [Data-interfacing], [@ch:interfacing],
)

== Examen <sec:examen>

Het examen duurt *1,5 uur*, is schriftelijk en gesloten boek, zonder rekenmachine. Het bestaat uit meerkeuzevragen en één tot drie invulvragen (oefeningen) op 3 punten. In 25-26 waren dat 23 meerkeuzevragen en drie invulvragen.

=== Puntentelling meerkeuze

Er is altijd precies één juist antwoord. Je mag meer dan één vakje kleuren als je twijfelt, maar dat kost punten.

#table(
  columns: (1fr, auto),
  align: (left, center),
  table.header([*Wat je kleurt*], [*Score*]),
  [1 vakje, het juiste], [$1$],
  [2 vakjes, waaronder het juiste], [$1\/3$],
  [3 vakjes, waaronder het juiste], [$1\/9$],
  [1, 2 of 3 vakjes zonder het juiste], [$-1\/3$],
  [niets, alles, of ongeldig (niet donker genoeg)], [$0$],
)

De oefeningen krijgen *geen giscorrectie*. Je kleurt alleen het eindresultaat in, cijfer per cijfer, en ook het teken als daar een vakje voor is. Je rondt af op het aantal beschikbare cijfers en een foutmarge van 10 % is toegelaten. Wat je op andere bladen schrijft, telt niet mee.

#examenbox[*De meerkeuzevragen zijn makkelijk* als je de tekst goed leest: de afleiders verschillen vaak maar in één woord. *Leer de open vragen (oefeningen) bijna vanbuiten.* Ze tellen zwaar en komen elk jaar in dezelfde vorm terug. Wie daar faalt, heeft een grote kans om niet te slagen.]

#examenbox[De prof: "Er zal niets gevraagd worden dat niet in de les behandeld geweest is." Begin te studeren vanuit de slides en ga daarna dieper via het boek of de opnames.]


