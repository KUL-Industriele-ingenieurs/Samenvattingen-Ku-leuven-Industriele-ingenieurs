# Handoff Global Challenges (stand 2026-12-01)

Map: `Unif/Samenvattingen-Ku-leuven-Industriele-ingenieurs/3de jaar/Global Challenges/`. Typst, branch `MAIN`. **Niet committen of pushen**: Ruben leest zelf na.
Compile (vanuit repo-root): `typst compile --root . --font-path fonts "3de jaar/Global Challenges/Global Challenges Samenvatting.typ" /tmp/gc.pdf`, daarna de PDF wissen. Laatste compile: 173 pagina's, geen fouten.

## Backup
`~/Personal Projects/gc-backup-2026-12-01/`
- `huidig-werkboom/`: volledige map zoals ze nu is (met de herschreven H5–H11 en het oude HANDOFF.md).
- `HEAD-origineel-jouw-tekst/`: Rubens tekst uit HEAD (`95633e1 ongelijkheid af`), per bestand.
- `volledige-diff.patch`: `git diff HEAD` van de hele map.

## Wat al gedaan is (behouden)
- `examenvraag.typ` (helper, gewoon blok zonder EXAMENTIP, optioneel `figuur:` en `breedte:`) en `Examenvragen.typ`: 32 vragen in gemengde volgorde plus 3 quizvragen met figuur (module 3, 9, 1). Ingevoegd in de master vóór `15.Eindpagina.typ`.
- `9.Mobility.typ`: alinea over de y-as die niet bij nul begint (+9 % totaal, +23 % bestelwagens, transcript 9.1).
- H0–H4 en H12–H14: niet aanraken.

## Probleem dat nu opgelost moet worden
De builders herschreven H5–H11 volledig naar mijn stijl (35–45 % minder woorden), zonder regel om onaangeroerde zinnen te laten staan. Dat is fout:
- Rubens eigen tekst is vaak overzichtelijker en moet blijven staan.
- Zijn "Persoonlijk note" (Nestlé, H11) is verdwenen. Regel `obsidian-vault.md`: persoonlijke notes blijven staan.
- Er zijn verzonnen zinnen bijgekomen in H11 ("bij de armste groepen", "controversieel thema in het armoedebeleid").
- Bevestigd verloren: "vrijheid" naast democratie (H11), "collectief oplosbaar, niet individueel" (H11, nu impliciet), Spanje/Portugal (H8).
- Onbevestigd, nog controleren met `rg`: CO2-tax-zin (H9), Schengen/WOI/WOII en "0,334 %" (H7), extension services en dieet-stuk (H6), Alston en Nestlé (H11), decoupling-definities en Physical/Human capital (H10).

## Opdracht van Ruben (letterlijk de bedoeling)
"Corrigeren, aanvullen, verbeteren en verkorten betekent niet volledig herschrijven: vul aan wat mist, corrigeer het bestaande en verkort als mogelijk."

## Aanpak
1. Per hoofdstuk H5–H11: start van Rubens tekst (`HEAD-origineel-jouw-tekst/`), niet van de herschreven versie.
2. Wijzig alleen:
   - zinnen onder een ALL-CAPS-notitie (opdracht uitvoeren, notitie wissen), vindbaar met `rg -n '[A-Z]{5,}[A-Z ,.:!?-]{4,}'`;
   - echte fouten: typfouten, ruwe Engelse copy-paste, foute cijfers (check tegen transcripts in `Unif/3_1/Ingenieur en duurzaamheid/Globale uitdagingen/Video transcripts/`);
   - lichte inkorting waar echt overbodig of dubbel (zinnen verwijderen of samenvoegen, niet herformuleren).
3. Rubens formuleringen, volgorde, voorbeelden en persoonlijke notes blijven staan. Engelse vaktermen letterlijk.
4. Behoud de legitieme toevoegingen uit de herschreven versie (waar een notitie "HIER TOEVOEGEN" vroeg), maar in Rubens toon en kort. Niets verzinnen: elke toegevoegde zin moet in een transcript staan.
5. Figuren met placeholdernamen (`...DELETE-ME`, `ZELF-MAKEN`, `RENAMEME`, `EIGEN-LIJST-MAKEN...`) zijn notities van Ruben. Bekijk wat de herschreven versie daarmee deed (zie `huidig-werkboom/`) en neem alleen over wat klopt.
6. Compile na elk hoofdstuk. Controleer met `rg` dat er geen ALL-CAPS-notities of `IDK` overblijven.

## ALL-CAPS-notities in Rubens tekst (HEAD), voor de aanpak
- H7 Migration (regel): 126 policies WOI/WOII, 179 framework perceptie, 241 video, 255 crucial info, 297 nummers, 315 EU directive 2001, 396 stages, 402 irreguliere migratie.
- H8 Buildings: 153 figuur-eigen-lijst, 158 impact kort, 179 Engels of vertalen, 194 analyse belijsten, 198, 209, 215 herhaling samenvatten.
- H9 Mobility: 133 vertalen, 273 eigen grafiek, 291 quote-delete-me, 322 MOOC-kennisvragen, 361 pros en cons tabel.
- H10 Economics: 34, 54, 94 Kuznets-curve zelf maken, 102 causaliteit ≠ correlatie, 110, 191, 224, 264, 306 tabel zelf maken, 317, 360 (15 ton BAU), 393, 429, 460.
- H11 Inequality: 18, 30, 36 capabilities, 48 Oxford-NGO, 185, 195, 205–209 neoliberalisme, 257 Persoonlijk note Nestlé (blijft staan, alleen de bronverwijzing nog invullen), 293, 334 vijf argumenten.
- H5 en H6: geen ALL-CAPS-notities. Daar enkel echte fouten verbeteren en eventueel licht inkorten.

## Afspraken
- Taal en stijl: Belgisch-Nederlands, korte gewone zinnen, geen em-dashes, geen dubbelpunt als verbinder, oorzaak voor gevolg (skill `writing-style`).
- Delegatie alleen via `caveman:cavecrew-*` met expliciet model. Builder-prompt moet de regel bevatten: "Laat elke zin staan die niet onder een notitie valt of een echte fout bevat."
- Vakstatus staat in `.claude/rules/vakstatus.md` (repo-root).
