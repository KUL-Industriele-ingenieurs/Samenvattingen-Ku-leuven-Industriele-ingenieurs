#import "../../../school-template.typ": *

= Inleiding <ch:inleiding>

Als ingenieur moet je een machine veilig ontwerpen, en je moet achteraf kunnen bewijzen dat je dat gedaan hebt.

== Hazard, harm en risk <sec:hazard-harm-risk>

Neem een machine met een draaiend snijgereedschap:

- *Hazard:* een mogelijke bron van harm. Hier is dat het draaiende gereedschap.
- *Harm:* lichamelijk letsel of schade aan de gezondheid. Hier is dat een snijwonde.
- *Risk:* de combinatie van de kans dat de harm optreedt en de ernst ervan. Komt er bijna nooit iemand bij het gereedschap, dan is het risk klein, ook al is de mogelijke harm groot.

Een hazard kun je niet altijd wegnemen, maar het risk kun je wel verlagen door de kans of de ernst te verkleinen.

== Van wet tot motor <sec:overzicht>

De wet (1) eist een veilige machine en verplicht je om de risks te onderzoeken, maar legt niet uit hoe. Dat doet EN 12100 (2). Soms verlaag je een risk met een maatregel die van de sturing afhangt, en dan moet die sturing zelf ook betrouwbaar zijn. EN 13849 (3) zegt hoe betrouwbaar. Daarna kies je een architectuur (4) die een defect kan opvangen en een drive function (5) die de motor veilig stopt of zijn beweging begrenst. Alles komt in een technical file, waarmee je de CE marking (6) verantwoordt.

#figure(
  fig-canvas({
    import cetz.draw: *
    let teal = rgb("#00756A")
    fig-blok((0, 3), (4, 4.7), [Machinery Regulation], "wet", sub: [wat moet je bereiken?], nr: 1)
    fig-blok((5.4, 3), (9.4, 4.7), [EN 12100], "risk", sub: [welk risk is er en \ hoe verlaag je het?], nr: 2)
    fig-blok((10.8, 3), (14.8, 4.7), [EN 13849], "pl", sub: [hoe betrouwbaar moet \ de sturing zijn?], nr: 3)
    fig-blok((10.8, 0), (14.8, 1.7), [Architectuur], "arch", sub: [hoe vang je een \ defect op?], nr: 4)
    fig-blok((5.4, 0), (9.4, 1.7), [Drive functions], "drive", sub: [hoe stop of begrens \ je de motor?], nr: 5)
    fig-blok((0, 0), (4, 1.7), [Technical file en CE], "ce", sub: [hoe bewijs je het?], kleur: teal, nr: 6)
    fig-pijl-lijn("wet.east", "risk.west", dubbel: false)
    fig-pijl-lijn("risk.east", "pl.west", dubbel: false)
    fig-pijl-lijn("pl.south", "arch.north", dubbel: false)
    fig-pijl-lijn("arch.west", "drive.east", dubbel: false)
    fig-pijl-lijn("drive.west", "ce.east", dubbel: false)
  }),
  numbering: none,
)

#voorbeeld(title: "Voorbeeld doorheen de samenvatting: de frees achter een deur")[
  Een freesmachine snijdt materiaal weg met een *frees*, een snel draaiend snijgereedschap. De frees zit achter een deur (een *movable guard*). De operator opent de deur om een werkstuk te wisselen. De draaiende frees is de hazard en een snijwonde de harm. De maatregel is dat de frees stopt zodra de deur opengaat.
]

== Design goals <sec:design-goals>

Naast veiligheid moet een industriële machine vier doelen halen:

- *Reliability:* de machine werkt betrouwbaar in een industriële omgeving. Je kiest dus stevige componenten met de juiste IP-graad (ingress protection) en EMC-bescherming (electromagnetic compatibility).
- *Long-term support:* onderdelen en opgeleid personeel blijven 20 jaar beschikbaar, en je beheert de documentatie.
- *Quick repair:* je gebruikt in alle machines dezelfde standaardcomponenten, werkwijze en programmeertaal (LAD, ladder diagram), zodat een defect stuk snel vervangen is.
- *Low engineering cost en flexibility:* je koopt bestaande modulaire componenten en steekt je tijd in wat de klant specifiek vraagt. Een duurder onderdeel mag, als je er ontwerpuren mee bespaart.
