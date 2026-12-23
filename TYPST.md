# Typst

Dit is alles wat je nodig hebt om met Typst te beginnen. Typst is eigenlijk gewoon een sneller alternatief voor LaTeX dat ik zelf vaak gebruik.

## <img src="https://api.iconify.design/material-symbols/help-outline.svg?color=gray" height="20"> Waarom Typst in plaats van LaTeX?

- Je hebt direct een live preview in VS Code tijdens het typen. Je hoeft niet meer te wachten op het compileren.
- Je hebt die enorme programma's zoals MiKTeX niet meer nodig op je pc.
- De code is veel leesbaarder, zonder backslashes overal tussendoor.
- Ik heb exact dezelfde theorie kaders en layout gemaakt voor Typst als in de LaTeX template. Het eindresultaat van de PDF ziet er dus gewoon hetzelfde uit.

## <img src="https://api.iconify.design/material-symbols/install-desktop.svg?color=gray" height="20"> Installatie

Open PowerShell of je Terminal en voer dit in:

<img src="https://api.iconify.design/simple-icons/windows.svg?color=gray" height="14"> **Windows**:

```powershell
winget install --id Typst.Typst
```

<img src="https://api.iconify.design/simple-icons/apple.svg?color=gray" height="14"> **macOS**:

```bash
brew install typst
```

<img src="https://api.iconify.design/simple-icons/linux.svg?color=gray" height="14"> **Linux**:

Hangt af van je distro, ik neem Ubuntu als voorbeeld. Voor andere distro's kan je de [Typst website](https://typst.app/download) checken voor de laatste installatie-instructies.

```bash
sudo apt install typst
```


## <img src="https://api.iconify.design/material-symbols/edit-document-outline.svg?color=gray" height="20"> Een samenvatting maken

Ik heb twee templates klaargezet die je gewoon kunt dupliceren om meteen in te vullen:

1. **Voor een korter document:** Kopieer `typst_templates/Typst_template-kort-document.typ`. Ideaal voor een simpele theorie samenvatting die maar 1 bestandje lang is.
2. **Voor een groot doc:** Gebruik `typst_templates/Typst_template-lang-document.typ`. Handig als je theorie of examens per hoofdstuk over meerdere mapjes wil opsplitsen via een `#include` setup.

## <img src="https://api.iconify.design/material-symbols/dashboard-outline.svg?color=gray" height="20"> Box-omgevingen gebruiken

Het overzicht van alle kaders, macro's en kleuren staat in [SCHRIJFGIDS.md](SCHRIJFGIDS.md). Bekijk [macro_usage_guide_typst.typ](typst_templates/macro_usage_guide_typst.typ) voor voorbeelden van alles wat je kunt gebruiken.

## <img src="https://api.iconify.design/material-symbols/keyboard-outline.svg?color=gray" height="20"> Snippets (Sneltoetsen)

Om het schrijven nog sneller te maken, zijn er VS Code snippets toegevoegd. Typ het trefwoord en druk op `Tab` om het volledige blok in te voegen:

| Trefwoord   | Resultaat                       | Gebruik                                   |
| ----------- | ------------------------------- | ----------------------------------------- |
| `todo`      | `#TODO[...]`                    | Voor taken die nog moeten gebeuren        |
| `oefening`  | `#oefening(title: "...")[...]`  | Een oefeningskader met titel              |
| `oe`        | `#oefening(title: "...")[...]`  | Korte versie van oefening                 |
| `sol`       | `#oplossing[...]`               | Een kader voor de uitwerking/oplossing    |
| `frm`       | `#frm("Titel", $formule$, [Uitleg])` | Een formule die in het overzicht komt     |
| `fig`       | `#figure(...)`                  | Een afbeelding met caption en label       |
| `wrapfig`   | `#wrap-figure(...)`             | Een afbeelding waar tekst omheen vloeit   |
| `theorie`   | `#theorie(title: "...")[...]`   | Een theoriekader                          |
| `voorbeeld` | `#voorbeeld(title: "...")[...]` | Een voorbeeldkader                        |

## <img src="https://api.iconify.design/material-symbols/compare-arrows.svg?color=gray" height="20"> Wat is er anders qua syntax tegenover LaTeX?

Hier nog een kort lijstje met dingen die sneller werken in Typst:

- Titels krijgen een is-gelijkteken `=` in plaats van `\section{}`.
- Je drukt iets vet met sterretjes `*tekst*` in plaats van `\textbf{}`.
- Opsommingen zijn gewoon mintekens `- stelling een`, zonder `\begin{itemize}`.
- Wiskunde staat tussen dollartekens. Zonder spaties staat de formule in de zin: `$x^2 = c$`. Met een spatie na het eerste en vóór het laatste dollarteken staat ze op een eigen regel: `$ x^2 = c $`.

_Heel erg gelijkaardig aan Markdown_
