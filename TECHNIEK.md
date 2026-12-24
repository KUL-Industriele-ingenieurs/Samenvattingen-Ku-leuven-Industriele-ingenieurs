# Hoe het technisch werkt

Je pusht een `.tex` of `.typ`, en een paar minuten later staat de nieuwe PDF online. Dit document legt uit wat er tussenin gebeurt. Je hebt het niet nodig om mee te schrijven, daarvoor volstaan [README.md](README.md), [LATEX.md](LATEX.md) en [TYPST.md](TYPST.md).

- [Het geheel](#het-geheel)
- [De build](#de-build)
- [Caching](#caching)
- [PDF's kleiner maken](#pdfs-kleiner-maken)
- [Release en downloads](#release-en-downloads)
- [Figuren vergroten en verkleinen](#figuren-vergroten-en-verkleinen)
- [Controles](#controles)
- [Zelf bouwen](#zelf-bouwen)
- [Tools](#tools)

## Het geheel

Alles draait op [GitHub Actions](https://docs.github.com/en/actions). Een *workflow* is een bestand in [`.github/workflows/`](.github/workflows) dat zegt wat er moet gebeuren en wanneer. Een workflow bestaat uit *jobs*, en elke job krijgt een eigen, lege Linux-machine: de *runner*.

```mermaid
flowchart TD
    push["Push op MAIN"] --> build["latex-build.yml<br/>PDF's bouwen"]
    push --> pdfcheck["block-generated-pdfs.yml<br/>geen gebouwde PDF's in git"]
    push -->|"als er figuren wijzigen"| fig["figuren.yml<br/>vergroten en verkleinen"]
    build --> release["Release 'latest'<br/>en ZIP"]
    fig --> botpr["Pull request van de bot"]
    botpr -->|"merge queue"| main["MAIN"]
```

| Workflow | Wanneer | Wat |
|---|---|---|
| [latex-build.yml](.github/workflows/latex-build.yml) | push op MAIN, pull request, tag `v*` | bouwt alle LaTeX- en Typst-documenten |
| [figuren.yml](.github/workflows/figuren.yml) | nieuwe figuren, en om de 6 uur | vergroot wazige figuren en verkleint PNG's |
| [block-generated-pdfs.yml](.github/workflows/block-generated-pdfs.yml) | elke push en pull request | weigert PDF's die uit een `.tex` of `.typ` komen |
| [update-readme.yml](.github/workflows/update-readme.yml) | pull request die een vak wijzigt | werkt het vakkenoverzicht in de README bij |

## De build

```mermaid
flowchart TD
    start["Push of pull request"] --> discover["Documenten zoeken<br/>.tex met \documentclass"]
    start --> typst["Typst<br/>één job voor alle documenten"]
    discover --> a["LaTeX-document 1"]
    discover --> b["LaTeX-document 2"]
    discover --> c["LaTeX-document n"]
    a --> collect["PDF's verzamelen<br/>en comprimeren"]
    b --> collect
    c --> collect
    typst --> collect
    collect --> zip["ZIP met mappen per jaar en vak"]
    zip -->|"enkel bij een push op MAIN"| release["Release 'latest'"]
```

**LaTeX** krijgt één job per document. De job *Documenten zoeken* maakt een lijst van alle `.tex`-bestanden met `\documentclass`, en GitHub start voor elk item een eigen job (een [matrix](https://docs.github.com/en/actions/how-tos/write-workflows/choose-what-workflows-do/run-job-variations)). Zo bouwen de documenten naast elkaar en houdt een fout in één vak de andere niet tegen. Mappen met de naam `_OLD` worden overgeslagen.

**Typst** compileert zo snel dat één job alle documenten na elkaar bouwt. Een document telt mee als er `#show: project` in staat. De lettertypes komen uit [`fonts/`](fonts), dus de PDF ziet er op de runner hetzelfde uit als bij jou.

Push je twee keer kort na elkaar, dan breekt GitHub de eerste build af, want die PDF's zijn toch al verouderd.

## Caching

Een LaTeX-job die echt moet compileren, laadt eerst de [TeX Live-image](https://hub.docker.com/r/texlive/texlive) met Docker. Dat duurt lang, terwijl de meeste documenten bij een push niet veranderd zijn. Daarom bewaart elke job de gebouwde PDF met [`actions/cache`](https://github.com/actions/cache) en compileert ze enkel als er iets gewijzigd is.

```mermaid
flowchart TD
    files["Alle bestanden in de map van het document<br/>+ school-macros.sty"] --> hash["sha256-hash"]
    hash --> key["Sleutel<br/>pdf-document-hash"]
    key --> check{"Bestaat deze<br/>sleutel al?"}
    check -->|"ja"| hit["PDF uit de cache halen"]
    check -->|"nee"| docker["TeX Live-image laden"]
    docker --> latexmk["latexmk -pdf"]
    latexmk --> save["PDF bewaren onder deze sleutel"]
    hit --> upload["PDF doorgeven aan 'verzamelen'"]
    save --> upload
```

De *hash* is een vingerafdruk van de inhoud: verandert er één teken in één bestand, dan verandert de hash, en dus ook de sleutel. De oude PDF past dan niet meer en het document wordt opnieuw gebouwd.

De volledige map van het document zit in de hash, dus ook de hoofdstukken en de figuren. Vroeger telden enkel het hoofdbestand en `school-macros.sty` mee. Wijzigde je toen een hoofdstuk, dan bleef de sleutel gelijk en kreeg je de oude PDF terug.

| Wat je wijzigt | Wat opnieuw bouwt |
|---|---|
| een hoofdstuk of figuur van één LaTeX-vak | de LaTeX-documenten in de map van dat vak |
| `school-macros.sty` | alle LaTeX-documenten |
| een Typst-bestand | alle Typst-documenten (die job heeft geen PDF-cache) |
| enkel een `.md` in de root | geen enkel LaTeX-document |

Ter vergelijking, uit twee builds van 24 december 2026: *Ingenieur en economie* opnieuw bouwen duurde 134 s, dezelfde job met de PDF uit de cache 32 s.

> **Beperking:** de versie van TeX Live zit niet in de sleutel. Komt er een nieuwe image uit, dan blijft een ongewijzigd document zijn oude PDF gebruiken tot iemand het aanpast of GitHub de cache opruimt.

## PDF's kleiner maken

LaTeX en Typst nemen figuren bijna ongewijzigd over, waardoor een PDF met veel figuren tientallen MB groot wordt. [compress-pdf.py](scripts/compress-pdf.py) maakt ze kleiner nadat alles gebouwd is.

```mermaid
flowchart TD
    pdf["Gebouwde PDF"] --> gs["Ghostscript<br/>figuren naar hoogstens 300 dpi"]
    gs --> jpegli["cjpegli<br/>figuren omzetten naar JPEG"]
    jpegli --> kleiner{"Kleiner dan<br/>het origineel?"}
    kleiner -->|"ja"| nieuw["Nieuwe PDF"]
    kleiner -->|"nee"| oud["Origineel houden"]
```

[cjpegli](https://github.com/google/jpegli) maakt kleinere JPEG's dan Ghostscript bij dezelfde kwaliteit. Een figuur wordt enkel vervangen als de JPEG kleiner is, en tekst en links blijven gewoon tekst en links. Mislukt deze stap, dan comprimeert Ghostscript de PDF alleen.

## Release en downloads

[build_bundle.py](.github/build_bundle.py) zet de PDF's in mappen per jaar en vak. Bij elke push op MAIN wordt de release [`latest`](https://github.com/KUL-Industriele-ingenieurs/Samenvattingen-Ku-leuven-Industriele-ingenieurs/releases/tag/latest) opnieuw gemaakt, zodat de links in de README altijd naar de nieuwste versie gaan.

- **Losse PDF's** komen uit de release.
- **De ZIP** is een *artifact* van de build. GitHub vraagt een account om een artifact te downloaden, daarom loopt de link via [nightly.link](https://nightly.link).
- **`update.sh` en `update.ps1`** downloaden de PDF's naar je eigen computer. In `manifest.tsv` lezen ze in welke map elke PDF hoort.

## Figuren vergroten en verkleinen

Veel figuren komen uit slides en hebben te weinig pixels om scherp af te drukken. [enhance-images.py](scripts/enhance-images.py) zoekt ze: het leest in de `.typ`- en `.tex`-bestanden hoe breed een figuur gedrukt wordt en berekent daaruit de dpi. Onder 180 dpi wordt de figuur 2x vergroot.

```mermaid
flowchart TD
    img["Nieuwe figuur op MAIN"] --> dpi{"Minder dan 180 dpi<br/>en nog niet vergroot?"}
    dpi -->|"ja"| up["2x vergroten<br/>AnimeSharpV4"]
    up --> restore["Vergelijken met het origineel<br/>en verdwenen lijnen terugzetten"]
    restore --> check{"Lijkt het nog op<br/>het origineel?"}
    check -->|"nee"| keep["Origineel houden<br/>en waarschuwen"]
    check -->|"ja"| oxi["PNG verkleinen<br/>oxipng, zonder verlies"]
    dpi -->|"nee"| oxi
    oxi --> pr["Pull request van de bot"]
    pr --> queue["Merge queue"]
    queue --> main["MAIN"]
```

**Waarom dit model?** We vergeleken enkele modellen op 18 uitsneden uit onze eigen figuren, samen 663 woorden. Daarna telden we hoeveel woorden nog leesbaar waren.

| Methode | Leesbare woorden |
|---|---|
| [AnimeSharpV4](https://huggingface.co/Kim2091/2x-AnimeSharpV4) | 72% |
| Lanczos (gewoon vergroten, zonder AI) | 67% |
| [Real-ESRGAN x4plus](https://github.com/xinntao/Real-ESRGAN) (vroeger gebruikt) | 61% |

**Waarom een correctie achteraf?** Het model wist soms lijnen van 1 pixel dik, en in een schema of grafiek kan net die lijn belangrijk zijn. Het script verkleint het resultaat daarom terug naar de oude maat en vergelijkt het met het origineel. Waar die twee te veel verschillen, zet het de ontbrekende details terug. Een figuur wordt dus scherper, maar blijft trouw aan het origineel.

**Waarom eerst vergroten en dan verkleinen?** Git bewaart elke versie van een figuur voor altijd. In deze volgorde komt er maar één nieuwe versie bij.

**Hoe weet het script wat al gedaan is?** In [enhance-images.done](scripts/enhance-images.done) staat een hash van de pixels van elke vergrote figuur. De hash gaat over de pixels en niet over het bestand, omdat oxipng het bestand wel verandert maar de pixels niet.

**Zelf kiezen** kan in [enhance-images.list](scripts/enhance-images.list): `+pad/naar/figuur.png` vergroot een figuur altijd, `-pad/naar/figuur.png` nooit.

De runner heeft geen GPU, dus een run vergroot hoogstens 10 figuren. De rest volgt bij de volgende run, om de 6 uur. Op een pull request wordt enkel verkleind.

## Controles

- **Geen gebouwde PDF's in git.** Ze veranderen bij elke build en zouden de repo snel groot maken. De [pre-commit hook](.githooks/README.md) houdt ze lokaal tegen en `block-generated-pdfs.yml` doet dat op GitHub. Een PDF zonder gelijknamige `.tex` of `.typ`, zoals een formularium van de prof, mag wel.
- **Vaste downloads.** Van cjpegli, oxipng en het AI-model controleert de workflow de sha256-hash. Is het bestand veranderd, dan stopt die stap.
- **Geen `-shell-escape`.** Daarmee zou een LaTeX-document commando's kunnen uitvoeren op de runner, en geen enkel document heeft dat nodig.
- **Merge queue.** Ook de bot mag niet rechtstreeks naar MAIN pushen. Haar figuren komen binnen via een pull request.

## Zelf bouwen

```bash
# Typst, vanuit de root van de repo
typst compile --root . --font-path fonts "3de jaar/Filosofie/Filosofie Samenvatting.typ"

# LaTeX, vanuit de map van het vak
latexmk -pdf "EEGO Samenvatting.tex"

# Tonen welke figuren nog te weinig pixels hebben (wijzigt niets, vraagt Pillow)
python3 scripts/enhance-images.py
```

Wil je LaTeX niet zelf installeren, open de repo dan in VS Code met de [dev container](.devcontainer/devcontainer.json). Die gebruikt dezelfde TeX Live-image als de build. Lukt het bouwen niet, kijk dan in [Debugging-van-building.md](Debugging-van-building.md).

## Tools

| Tool | Waarvoor |
|---|---|
| [LaTeX](https://www.latex-project.org), [latexmk](https://ctan.org/pkg/latexmk), [TeX Live](https://tug.org/texlive/) | LaTeX-documenten bouwen |
| [Typst](https://typst.app), [setup-typst](https://github.com/typst-community/setup-typst) | Typst-documenten bouwen |
| [GitHub Actions](https://docs.github.com/en/actions), [actions/cache](https://github.com/actions/cache) | automatisch bouwen en PDF's bewaren |
| [Docker](https://www.docker.com) | TeX Live gebruiken zonder installatie |
| [Ghostscript](https://ghostscript.com), [cjpegli uit libjxl](https://github.com/libjxl/libjxl), [pikepdf](https://github.com/pikepdf/pikepdf) | PDF's verkleinen |
| [2x-AnimeSharpV4](https://huggingface.co/Kim2091/2x-AnimeSharpV4) van Kim2091 ([CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)) | figuren vergroten |
| [ONNX Runtime](https://onnxruntime.ai) | het model draaien op een gewone processor |
| [ncnn](https://github.com/Tencent/ncnn) | het model draaien op een GPU, voor grote hoeveelheden |
| [Pillow](https://python-pillow.org), [NumPy](https://numpy.org) | figuren lezen en bewerken |
| [oxipng](https://github.com/oxipng/oxipng) | PNG's verkleinen zonder kwaliteitsverlies |
| [nightly.link](https://nightly.link) | ZIP downloaden zonder GitHub-account |
| [Mermaid](https://mermaid.js.org) | de schema's in dit document |
