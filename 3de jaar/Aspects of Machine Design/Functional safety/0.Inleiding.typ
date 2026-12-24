#import "../../../school-template.typ": *

= Inleiding <ch:inleiding>

Een machine moet produceren zonder iemand te verwonden. Als ingenieur moet je daarvoor zorgen, en je moet achteraf ook kunnen bewijzen dat je dat goed gedaan hebt. Deze samenvatting volgt de weg van de wet tot de motor die op tijd stilstaat.

== Hazard, harm en risk <sec:hazard-harm-risk>

Drie woorden komen overal terug. Stel dat iemand vastgebonden op een spoor ligt en er een trein nadert:

- *Hazard:* een mogelijke bron van harm. Hier is dat de trein.
- *Harm:* lichamelijk letsel of schade aan de gezondheid. Hier is dat wat de trein met de persoon doet.
- *Risk:* de combinatie van de kans dat de harm optreedt en de ernst ervan. Komt er op dat spoor nooit een trein, dan is het risk klein, ook al is de mogelijke harm groot.

Een hazard kun je dus soms niet wegnemen, terwijl je het risk wel kunt verlagen. Je maakt dan de kans kleiner of de gevolgen minder erg.

== Van wet tot motor <sec:overzicht>

De wet (1) eist een veilige machine en verplicht je om de risks te onderzoeken, maar legt niet uit hoe. Dat doet EN 12100 (2). Soms verlaag je een risk met een maatregel die van de sturing afhangt, en dan moet die sturing zelf ook betrouwbaar zijn. EN 13849 (3) zegt hoe betrouwbaar. Daarna kies je een architectuur (4) die een defect kan opvangen en een functie (5) die de motor veilig stopt. Alles komt in een technical file, waarmee je de CE marking (6) verantwoordt.

#figure(
  fig-canvas({
    import cetz.draw: *
    let teal = rgb("#00756A")
    fig-blok((0, 3), (4, 4.7), [Machinery Regulation], "wet", sub: [wat moet je bereiken?], nr: 1)
    fig-blok((5.4, 3), (9.4, 4.7), [EN 12100], "risk", sub: [welk risk is er en \ hoe verlaag je het?], nr: 2)
    fig-blok((10.8, 3), (14.8, 4.7), [EN 13849], "pl", sub: [hoe betrouwbaar moet \ de sturing zijn?], nr: 3)
    fig-blok((10.8, 0), (14.8, 1.7), [Architectuur], "arch", sub: [hoe vang je een \ defect op?], nr: 4)
    fig-blok((5.4, 0), (9.4, 1.7), [Drive functions], "drive", sub: [hoe stopt de motor?], nr: 5)
    fig-blok((0, 0), (4, 1.7), [Technical file en CE], "ce", sub: [hoe bewijs je het?], kleur: teal, nr: 6)
    fig-pijl-lijn("wet.east", "risk.west", dubbel: false)
    fig-pijl-lijn("risk.east", "pl.west", dubbel: false)
    fig-pijl-lijn("pl.south", "arch.north", dubbel: false)
    fig-pijl-lijn("arch.west", "drive.east", dubbel: false)
    fig-pijl-lijn("drive.west", "ce.east", dubbel: false)
  }),
  caption: [De vragen die je bij elk ontwerp beantwoordt.],
  label: <fig:overzicht>,
)

#voorbeeld(title: "Voorbeeld doorheen de samenvatting: de spil achter een deur")[
  Een machine heeft een draaiende spil achter een deur (een *movable guard*). De operator opent de deur om een werkstuk te wisselen. De spil is de hazard en een snijwonde de harm. De maatregel is dat de spil stopt zodra de deur opengaat. Maar wat als de deurschakelaar defect is, of als de spil nog uitdraait? Die vragen komen in de volgende hoofdstukken terug.
]

== Design goals <sec:design-goals>

Veiligheid staat niet los van de andere eisen aan een industriële machine. Een goed ontwerp haalt ook deze vier doelen:

- *Reliability:* de machine werkt betrouwbaar in een industriële omgeving. Je kiest dus stevige componenten met de juiste IP-graad (ingress protection) en EMC-bescherming (electromagnetic compatibility).
- *Long-term support:* onderdelen en opgeleid personeel blijven 20 jaar beschikbaar, en je beheert de documentatie.
- *Quick repair:* je gebruikt in alle machines dezelfde standaardcomponenten, werkwijze en programmeertaal (LAD, ladder diagram), zodat een defect stuk snel vervangen is.
- *Low engineering cost en flexibility:* je koopt bestaande modulaire componenten en steekt je tijd in wat de klant specifiek vraagt. Een duurder onderdeel is dan vaak aanvaardbaar.

Daarom bouwt een ingenieur geen knutseloplossing, zoals een eigen printplaat of een omgebouwde pc.
