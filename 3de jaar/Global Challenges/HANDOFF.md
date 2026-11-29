# Handoff — Global Challenges Samenvatting fixen en afwerken

## Context & doel
Dit is mijn Nederlandse samenvatting voor het KU Leuven-vak *Ingenieur en duurzaamheid: Global Challenges* (zelfstudie van de Engelstalige edX MOOC *Global Challenges for a Sustainable Society*, campus-meerkeuze-examen met giscorrectie in het Engels).

Laad eerst `/writing-style` en `/samenvatting-check` en inspecteer de bronbestanden van `Global_Challenges_Samenvatting` (LaTeX/Typst) plus waar de MOOC-studiewijzers en inhoudsverzamelingen (transcripties) staan. Blijf eerst in Plan Mode en leg kort voor in welke bestanden je per fase gaat werken.

## Taalregel (belangrijk voor het Engelstalige examen)
- **Uitleg in vloeiend, eenvoudig Belgisch-Nederlands** volgens `/writing-style` (conclusie/mechanisme eerst, volledige oorzaak-gevolgzinnen, scanbaar met tabellen bij ≥3 parallelle items).
- **Engelse vak- en examentemen uit de MOOC letterlijk behouden** (bv. *planetary boundaries, radiative forcing, carbon budget, evil quintet, land sparing/sharing, absolute/structural/geopolitical scarcity, static/dynamic depletion index, waste hierarchy, midpoint/endpoint indicators, functional unit, decoupling, food gap, yield gap, stunting, wasting, enteric fermentation, eutrophication, IPM, stock vs. flow, aspirations-capabilities framework*).
- Gebruik bij de eerste vermelding waar nuttig `Nederlandse uitleg (English exam term)` zodat ik de Engelse formulering direct herken op het examen. Vervang enkel onnodige Engelse tussenwoorden die geen vakterm zijn (zoals *prosperity* of anglicismen zoals *Rauwe materialen*).

## Fase 1 — Concrete fouten en redactie in H1–H8 (H1–H6 inhoudelijk intact laten)
Herschrijf H1–H6 **niet** opnieuw; die zijn al sterk. Fix uitsluitend onderstaande fouten (verifieer inhoudelijke cijfers eerst tegen de MOOC-transcripties/slides):

### Inhoudelijke & cijferfouten (hoogste prioriteit)
1. **Promille vs. procent (`5.2.4` en `5.2.5`):** In `5.2.4` staat `30 %%`, `25%` en `10%`, terwijl het rekenvoorbeeld terecht met promille rekent (`1/0,025 = 40 jaar` en `1/0,01 = 100 jaar`). Ook in `5.2.5` staat voor het geboortecijfer `35% naar 20 %%`. Corrigeer overal naar promille (`‰`, per 1000 inwoners).
2. **Verbruik elektrische auto (`6.3.2`):** Er staat *"rijdt ongeveer 400 km met 15 kWh"*. Check de MOOC-transcriptie van module *Energy* en corrigeer (waarschijnlijk ~15 kWh/100 km, dus ~60 kWh voor 400 km).
3. **LPI-cijfer vs. figuur (`4.3.2`):** De tekst meldt `69%` daling, terwijl Figuur 4.8 direct eronder `-68%` toont (WWF 2020). Check of het om 2020 vs. 2022 gaat en maak tekst en bijschrift consistent.
4. **Verkeerd bijschrift Figuur 4.11 (`4.3.2`):** Bijschrift zegt *"Aandeel bedreigde soorten per groep"*, maar de grafiek toont *Total species assessed* vs. *Total threatened species* doorheen de tijd (2000–2022). Pas het bijschrift aan.

### Structuur-, opmaak- en spelfouten in H1–H8
5. **Kapotte nummering:**
   - `7.4.2.1` (*Waste hierarchy*): stap 5 herstart bij `1. Disposal` → fix naar `5. Disposal`.
   - `8.2.1.0.1` (*Populatiegroei in relatie met voedselproductie*) en `8.5.0.1`–`8.5.0.3` (*Gezondheid / Omgeving / Sociaal*): overgeslagen kopniveau (`.0.`) fixen.
6. **Bijschriften en referenties:**
   - `3.8.1`: Project Drawdown staat als `Figuur 3.23`, maar is een tabel → maak er een echte `Tabel` van.
   - `5.1.3`–`5.2.3`: verwijder koppeltekens uit figuurbijschriften (`Populatiegroei-tegenover-de-tijd`, `The-population-bomb-book-cover`, `Superexponentiele-groei`, `Daling-van-mortaliteit-vanaf-de-industriele-revolutie`, `Maatschappelijke-structuur-vanaf-industriele-revolutie`).
   - `H8`: vervang vage verwijzingen (*"In de figuur"*) door echte kruisverwijzingen naar de juiste figuurnummers (`Figuur 8.X`).
7. **Tikfouten, duplicaten en notatie:**
   - `3.4.2`: zet `12C` en `13C` in lopende tekst consequent in superscript ($^{12}\text{C}$, $^{13}\text{C}$) en zet de verhouding netjes zonder gebroken regelafstand.
   - `7.1.1`: `Rauwe materialen` → `Grondstoffen (raw materials)`.
   - `7.6.1`: *"de grootte gro van de economie"* → schrap `gro`.
   - `7.7`: dubbele zinsdeel *"voor duurzamere energiesystemen voor duurzamere energiesystemen"* opschonen.
   - Titels corrigeren: `Industriele` → `Industriële` (`5.1.1`, `5.2.3`), `Exponentiele` → `Exponentiële` (`5.2.1`), `Populatie groei` → `Populatiegroei` (`5.1.3`), `Materiaal tekorten` → `Materiaaltekorten` (`7.3`), `scaarsheid` → `schaarste` (`7.3.1`), `Plastiek afval` → `Plastic afval` (`7.4.1.2`), `Industriele afval` → `Industrieel afval` (`7.4.1.3`), `Planten bescherming` → `Plantenbescherming` (`8.4.4`).

Commit na Fase 1 (en compileer om te verifiëren dat er geen fouten zijn).

## Fase 2 — Gerichte compressie & scanbaarheid in H7 en H8
H7 (*Raw materials and circular economy*) en H8 (*Food security*) zijn inhoudelijk volledig, maar compacter en scanbaarder te maken op het niveau van H1–H6 zonder examenstof te verliezen:
- Zet lange proza-opsommingen om naar compacte tabellen of strakke kaders waar er ≥3 parallelle categorieën zijn:
  - H7: 3 grondstofbronnen (*lithosphere, biosphere, technosphere*), 3 schaarstevormen (*absolute, structural, economic/geopolitical scarcity*), 3 generaties *biobased materials*, 4 grenzen van recyclage (*dissipation*, lage concentratie, materiaaldegradatie, complexe recyclage), *production vs. consumption perspective*.
  - H8: 3 vormen van ondervoeding (*stunting, wasting, overweight*), 4 milieu-impacten van landbouw, *synthetic vs. bio-based fertilizers*, 3 veredelingstechnieken (klassiek, GM, *genome editing*/CRISPR-Cas9), 5 stappen van *IPM*.
- Behoud alle examengevoelige cijfers, `EXAMENTIP`-kaders, figuren en Engelse vaktermen.
- Draai `/samenvatting-check` over H7–H8, compileer en commit.

## Fase 3 — H9 t.e.m. H16 afwerken (één hoofdstuk per keer)
Werk **één hoofdstuk per ronde** af en vraag tussendoor bevestiging of ik direct door wil naar het volgende hoofdstuk (zo blijft context schoon):
1. **H9 (*Migration*):** vervang de ruwe notities, typfouten, ongefilterde Engelse copy-paste en open plaatshouders (`IDK WAT DIE HIER WILT ZEGGEN`, `HIER TOEVOEGEN POLICIES...`, `IDK HIER OVER DE FRAMEWORK...`) door een volledige, schone uitwerking op basis van de MOOC-studiewijzer en -transcriptie, met behoud van bestaande figuren en de `EXAMENTIP` bij het *triangular trade system*.
2. **H10 (*Buildings*) t.e.m. H16 (*Mobility, Economics for sustainability, Social and economic inequality, Human behavior, Global governance, Cases and exam*):** werk elk hoofdstuk uit op basis van de MOOC-studiewijzer en -transcripties in dezelfde stijl als H1–H6 (met sectie-opening, definitiekaders, vergelijkingstabellen, figuren op de leesplek en `Links met andere challenges` op het einde).

## Verificatie per fase
- Compileer het document (LaTeX/Typst) zonder nieuwe fouten of kapotte referenties (`??`).
- Controleer op overgebleven plaatshouders (`IDK`, `TODO`, `HIER TOEVOEGEN`) met `rg`.
- Commit elke afgeronde fase of elk afgewerkt hoofdstuk apart.