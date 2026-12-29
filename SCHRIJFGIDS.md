# Schrijfgids — van skelet naar uitgewerkte samenvatting

Deze gids beschrijft *hoe* we een samenvatting opbouwen, niet hoe je Typst/LaTeX
installeert (zie [TYPST.md](TYPST.md) en [LATEX.md](LATEX.md)) of hoe git werkt
(zie [README.md](README.md)).

De kern: **bouw eerst de volledige structuur (het skelet), werk daarna pas de
inhoud uit — les per les.** Zo blijft een samenvatting georganiseerd en kun je
met meerdere mensen aan verschillende hoofdstukken werken zonder chaos.

---

## <img src="https://api.iconify.design/material-symbols/route.svg?color=gray" height="20"> De methode in het kort

```
slides  ─►  Stap 1: SKELET      ─►  Stap 2: UITWERKEN
            (headers + labels)       (inhoud per sectie, les per les)
```

1. **Skelet** = alle hoofdstukken en (sub)secties als lege headers met labels,
   afgeleid uit de structuur van de slides/cursus.
2. **Uitwerken** = die secties één voor één vullen met tekst, formules, figuren
   en kaders.

Een skelet is in een uur klaar en geeft meteen overzicht; het uitwerken kan dan
in stukjes, in willekeurige volgorde, door wie maar wil.

---

## <img src="https://api.iconify.design/material-symbols/alt-route.svg?color=gray" height="20"> Stap 0 — Branch + oude inhoud bewaren

- Werk je als externe bijdrager? Maak dan altijd een **branch** aan (bv. `herstructureer-<vak>`). De beheerder werkt rechtstreeks op `MAIN`.
- Ga je een bestaande samenvatting grondig herwerken? **Gooi de oude inhoud niet
  weg** — verplaats ze naar een map `_OLD/` met `git mv`. Ze valt buiten de
  compile (wordt niet ge-`#include`d) maar blijft als referentie beschikbaar om
  uit te hergebruiken.

```bash
mkdir _OLD
git mv "3.Oud hoofdstuk.typ" "_OLD/3.Oud hoofdstuk.typ"
```

---

## Welke bronnen gebruik je?

Gebruik nooit enkel de slides. Een goede uitleg staat vaak ergens anders:

- **Slides:** begrippen, notatie en formules. Bij tegenspraak winnen ze.
- **Lesopnames en transcripts:** hoe de docent het uitlegt en wat die belangrijk noemt. Een transcript bevat hoorfouten, dus controleer getallen en namen.
- **Voorbeeldexamens en examenvragen:** wat je moet kunnen. Een hoofdstuk dat vaak gevraagd wordt, verdient meer uitleg.
- **Oefenzittingen en uitwerkingen:** rekenvoorbeelden.
- **Andere samenvattingen:** een betere uitleg of figuur. Neem geen fouten over.

---

## <img src="https://api.iconify.design/material-symbols/account-tree-outline.svg?color=gray" height="20"> Stap 1 — Het skelet bouwen

### Eén hoofdstuk per les

Volg de structuur van de cursus (bv. het semesteroverzicht uit de eerste les).
Maak per lesweek één `.typ`-bestand en groepeer ze logisch in de master-file.

### Headers met labels

Gebruik de Typst-headerniveaus en geef **elke** chapter en sectie een label, zodat
je er later naar kunt verwijzen (`@ch:...`, `@sec:...`):

```typst
#import "../../school-template.typ": *

= Inleiding, systemen en transferfuncties <ch:inleiding>

== Transferfunctie, polen en nullen <sec:transferfunctie>

=== DC-gain, polen en nullen
```

| Niveau | Markup | Betekenis | Label-conventie |
|--------|--------|-----------|-----------------|
| 1 | `=`   | Hoofdstuk | `<ch:korte-naam>` |
| 2 | `==`  | Sectie    | `<sec:korte-naam>` |
| 3 | `===` | Subsectie | (label optioneel) |

> Tip: leid de `==`/`===` structuur af uit de **agenda-slide** ("Today's lecture
> is about…") van elke les. Die geeft meestal de exacte onderverdeling.

### Master-file

Voeg de hoofdstukken in de juiste volgorde toe met `#include` en groepeer ze met
commentaar zodat de delen van de cursus zichtbaar blijven:

```typst
// ----- DEEL I: SYS -----
#include "1.Inleiding.typ"            // W2
#include "2.Elektronische toepassingen.typ"  // W3
// ----- DEEL II: CON -----
#include "5.P-control en statische analyse.typ"  // W6
```

Tijdelijk een hoofdstuk uitsluiten? Zet de `#include`-regel in commentaar.

---

## <img src="https://api.iconify.design/material-symbols/edit-outline.svg?color=gray" height="20"> Stap 2 — Uitwerken (les per les)

Werk daarna de secties van het skelet uit. Hergebruik gerust goed materiaal uit
`_OLD/` of vorige versies. Houd je aan de conventies hieronder.

### Kaders

De template levert kaders met een balk van 2 pt links, een klein typelabel (bv. `CONCEPT`, `OEFENING`) en de eigen titel. Voor beide systemen geldt dezelfde stijl (zie `school-template.typ` en `school-macros.sty`):

| Kader | Typst-macro | LaTeX-omgeving | Kleur | Wanneer gebruiken |
|-------|-------------|----------------|-------|-------------------|
| Theorie | `#theorie(title: "...")[...]` | `\begin{theorie}[...] ... \end{theorie}` (alias `theorieblok`) | Blauw (`schoolBlue`) | kerntheorie en uitleg |
| Theorem | `#theorem(title: "...")[...]` | `\begin{theorembox}[...] ... \end{theorembox}` | Blauw (`schoolBlue`) | stelling of theorema |
| Formule | `#form(title: "...")[...]` | geen apart equivalent (gebruik `\frm`) | Blauw (`schoolBlue`) | los formulekader (komt niet in het formularium) |
| Concept | `#concept(title: "...")[...]` | `\begin{schoolconcept}[...] ... \end{schoolconcept}` (alias `conceptbox`) | Teal (`calloutTeal`) | definitie, intuïtie of nieuw begrip |
| Voorbeeld | `#voorbeeld(title: "...")[...]` | `\begin{voorbeeld}[...] ... \end{voorbeeld}` | Grijs (`calloutGray`) | uitgewerkte opgave |
| Oefening | `#oefening(title: "...")[...]` | `\begin{oefening}[...] ... \end{oefening}` (alias `oefenblok`) | Groen op wit (`calloutGreen`) | oefening of opgave |
| Oplossing | `#oplossing(title: "...")[...]` | `\begin{oplossing}[...] ... \end{oplossing}` | Groen op wit (`calloutGreen`) | uitwerking of oplossing bij een oefening |
| Waarschuwing | `#waarschuwing(title: "...")[...]` | `\begin{waarschuwing}[...] ... \end{waarschuwing}` (alias `warningbox`) | Amber (`calloutAmber`) | valkuil of let op |
| Formulariumformule | `#frm("Titel", $formule$, [uitleg])` | `\frm{Titel}{formule}{uitleg}` | Lichte blauwe band (`schoolBlue`) | titel en formule op een blauwe band, uitleg eronder; komt automatisch in het formularium |
| Examentip | `#examenbox[...]` | `\begin{examenbox}[EXAMENTIP] ... \end{examenbox}` | Blauw icoon, geen kader | korte examentip (icoon links, tekst rechtop) |
| Codeblok | `#codeblock(lang: "...", title: ...)[...]` | `\begin{codeblock}[Titel]{taal} ... \end{codeblock}` | Blauwe balk links, lichtgrijs | codefragment met regelnummers |

Tekst staat in **Fira Sans** 10 pt (wiskunde met **Fira Math** in Typst, `newtxsf` in LaTeX). De titelnummers staan blauw in de linkermarge, zonder lijnen onder titels of kopregel. Tabellen hebben een open kop zonder bovenlijn, een dikkere lijn onder de kop en dunne lijnen tussen de rijen. Te brede figuren, tabellen en vrijstaande formules worden automatisch verkleind.

### Formules en symbolen

Zet de symbolen in **één lopende zin direct onder de formule**, nooit in bullets: een lijst neemt te veel plaats in.
Begin met *met* in Nederlandse tekst en met *where* in Engelse tekst. Zet eenheden tussen vierkante haken
(`[-]` = dimensieloos). Neem enkel nieuwe of verraderlijke symbolen op, dus geen evidente zoals `$t$`, `$R$`, `$V$` en `$I$`.

```typst
$ tau = m / beta $

met $tau$ de tijdconstante [s], $m$ de massa [kg] en $beta$ de wrijvingscoëfficiënt [N·s/m].
```

In `#frm` en `\frm` komt die zin in het derde argument. Daar noem je wél elk symbool, omdat de formule ook los in het
formularium staat.

**Afleidingen** schrijf je stap voor stap: elke stap een eigen formuleregel, met in enkele woorden ervoor welke wet of
substitutie je toepast. Zet een afleiding nooit in lopende tekst.

### Uitgewerkte voorbeelden

Volg het patroon **Gegeven, Gevraagd, Oplossing**. De oplossing staat direct onder de vraag, eerst in symbolen en dan
ingevuld met eenheden:

```typst
#oefening(title: "Eerste orde: wagentje")[
  *Gegeven:* $m = 2$ kg, $beta = 4$ N·s/m

  *Gevraagd:* de tijdconstante $tau$

  *Oplossing:* de tijdconstante volgt uit de massa en de wrijving.
  $ tau = m / beta = 2 / 4 = 0.5 " s" $
]
```

Antwoorden op zelftoetsvragen staan wel apart achteraan, zodat je eerst zelf kunt antwoorden.

### Figuren en plots

- Zet elke figuur bij de alinea of bullet die haar uitlegt, niet gestapeld op het einde van een sectie. Leg uit hoe het werkt.
- Naast of onder de tekst hangt af van de leesbaarheid. Een klein, eenvoudig beeld mag ernaast. Een schakeling, een brede figuur of een beeld met veel labels komt op een eigen regel.
- Zet hoogstens 5 korte labels op de figuur zelf, plus de grenzen en zones die tellen. Elk label is leesbaar zonder zoomen.
- Een schema, equivalente kring of fasordiagram dat je op het examen moet tekenen, mag je klein herhalen waar je het nodig hebt.

- Afbeeldingen in de map `assets/`, embed met `#figure(image("assets/...png"), caption: [...]) <fig:naam>`.
- **Eigen diagrammen (blokschema, stappen, tijdlijn, lijst)**: gebruik de figuurstijl uit `school-template.typ`
  (`fig-canvas`, `fig-kader`, `fig-blok`, `fig-lijstblok`, `fig-pijl-lijn`, `fig-diagram` voor fletcher). Vlak en licht: witte
  blokken met dunne gekleurde rand, grijsblauwe pijlen, genummerde bolletjes voor volgorde, tekst 9 pt. Blauw = hoofdstappen,
  teal = resultaat, oranje = toepassing. Voorbeeld: het LCA-schema in `3de jaar/Global Challenges/5.Raw-materials-and-circular-economy.typ`.
  Maximaal ±12 cm breed. Een slide-screenshot van een eenvoudig diagram vervang je liever door zo'n eigen figuur.
- Zelf een grafiek tekenen? Gebruik CeTZ-plots. Maak ze **leesbaar**:
  voldoende groot, `grid: true`, een `legend`, en label belangrijke
  referentielijnen (bv. eindwaarde, 63 %/95 %).
- Met Excalidraw SVG files kun je deze rechtstreeks in het document zetten en met de excalidraw extensie kun je ze later nog aanpassen. 
- **Excalidraw Automatisering**: Je kunt snel een nieuwe tekening maken en invoegen via de command palette: `Tasks: Run Task` -> `New Excalidraw drawing` (of via de toolbar knop als je de `vscode-toolbar` extensie hebt).
  Wil je hier een sneltoets voor? Voeg dit dan toe aan je globale `keybindings.json`:
  ```json
  {
      "key": "ctrl+alt+e",
      "command": "workbench.action.tasks.runTask",
      "args": "New Excalidraw drawing",
      "when": "editorTextFocus && (editorLangId == 'typst' || editorLangId == 'latex' || editorLangId == 'tex')"
  }
  ```

---

## <img src="https://api.iconify.design/material-symbols/terminal.svg?color=gray" height="20"> Compileren

De template gebruikt gebundelde Fira-fonts uit `fonts/`. Compileer
daarom vanuit de repo-root met de root en het font-pad, of laat de VS Code Tinymist-preview
dat doen (die pikt `fonts/` automatisch op).

```bash
typst compile --root . --font-path fonts "2de jaar/<Vak>/<Vak>.typ"
```

---

## <img src="https://api.iconify.design/material-symbols/checklist.svg?color=gray" height="20"> Checklist per hoofdstuk

- [ ] Skelet: `= <ch:...>`, `==  <sec:...>`, `===` headers staan en kloppen met de slides
- [ ] Hoofdstuk staat (geactiveerd) in de master-file
- [ ] Nieuwe symbolen staan met eenheid in één `met`-zin onder de formule, niet in bullets
- [ ] Afleidingen staan stap voor stap, elke stap op een eigen formuleregel
- [ ] Voorbeelden volgen Gegeven, Gevraagd, Oplossing
- [ ] Verwarbare begrippen staan met hun verschil en keuzevoorwaarde naast elkaar
- [ ] Elke figuur staat bij haar uitleg en is leesbaar zonder zoomen
- [ ] Figuren in `assets/`, met caption en `<fig:...>` label
- [ ] CeTZ-plots zijn duidelijk (grid, legende, labels)
- [ ] Document compileert zonder fouten
