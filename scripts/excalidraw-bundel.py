#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = ["lzstring", "pymupdf", "playwright", "numpy"]
# ///
"""Maak van een map met .excalidraw-tekeningen één nette A4-PDF.

    uv run scripts/excalidraw-bundel.py pdf  "<map met bundel.json>"
    uv run scripts/excalidraw-bundel.py sync "<map met bundel.json>" [--force]

pdf   leest alleen de .excalidraw-bestanden (JSON). Werkt dus voor iedereen, ook na een
      aanpassing op excalidraw.com of in VS Code. Vereist Chromium of Chrome en internet
      (de Excalidraw-bibliotheek komt van unpkg).
sync  zet Obsidian-notes (Excalidraw-plugin) om naar .excalidraw en maakt daarna de PDF.
      Vereist LaTeX met dvisvgm als er formules in staan. Een tekening die in de repo zelf
      is aangepast, wordt niet overschreven, tenzij je --force meegeeft.

In git staat JSON met één element per regel, zodat een diff alleen de gewijzigde
elementen toont en de history klein blijft.

bundel.json: titel, vak, auteur, pdf (relatief pad), obsidian (bronmap, relatief pad),
tekeningen: {"01.Naam": {"bron": "note.md"}}, negeer: [notes die niet mee moeten].
De volgorde in de PDF = de bestandsnaam.
"""
import argparse, base64, hashlib, json, mimetypes, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

EXT = ".excalidraw"

# De fork van de Obsidian-plugin: de gewone npm-versie 0.18 kent de pendikte
# (strokeOptions) niet en tekent dunne pennen te dik.
UNPKG = "https://unpkg.com/"
EXCALIDRAW = UNPKG + "@zsviczian/excalidraw@0.18.156/dist/"
SCRIPTS = [UNPKG + "react@18.3.1/umd/react.production.min.js",
           UNPKG + "react-dom@18.3.1/umd/react-dom.production.min.js",
           EXCALIDRAW + "obsidian/excalidraw.production.min.js"]

# De plugin-build verwacht deze global; React 18 heeft er geen UMD-bestand voor.
JSX_JS = """window.ReactJSXRuntime = {Fragment: React.Fragment};
ReactJSXRuntime.jsx = ReactJSXRuntime.jsxs = (t, p, k) => React.createElement(t, k === undefined ? p : {...p, key: k});"""

EXPORT_JS = """async d=>(await ExcalidrawLib.exportToSvg({elements:d.elements,files:d.files||{},
appState:{exportBackground:true,exportWithDarkMode:false,viewBackgroundColor:'#ffffff'}})).outerHTML"""

# Lay-out in punten (1 pt = 1/72 inch)
A4 = (595.0, 842.0)
MARGE = 36             # titels, voettekst en boven- en onderkant
RAND = 8               # zijmarge van de tekeningen zelf: zo groot mogelijk afdrukken
KOP = 30               # hoogte van de titelbalk op de eerste pagina van een tekening
VOET = 22
SCHAAL = 0.36          # pt per Excalidraw-pixel: tekst van 28 px wordt ongeveer 9 pt
DPI = 220              # elke pagina wordt één beeld: vlot scrollen en zoomen
KNIP = 16              # vanaf zoveel lege pixels mag er een nieuwe pagina beginnen
GROEP = 55             # blokken die dichter staan, houden hun onderlinge uitlijning
MAX_WIT = 45           # grotere verticale gaten worden hiertoe ingekort


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()[:16]


def chromium(p):
    pad = os.environ.get("CHROMIUM") or next(
        (w for n in ("chromium", "chromium-browser", "google-chrome", "chrome") if (w := shutil.which(n))), None)
    return p.chromium.launch(executable_path=pad)


# ---------------------------------------------------------------- sync
def tex_svg(tex):
    """LaTeX-embed naar SVG (vectoren, geen fonts nodig)."""
    tex = re.sub(r"\\\$?\s*$", "", tex.strip())    # verdwaalde \ of \$ op het einde
    with tempfile.TemporaryDirectory() as d:
        Path(d, "m.tex").write_text(
            r"\documentclass[preview,border=0pt]{standalone}\usepackage{amsmath,amssymb,xcolor}"
            r"\begin{document}$\displaystyle " + tex + r"$\end{document}")
        subprocess.run(["latex", "-interaction=nonstopmode", "m.tex"], cwd=d, capture_output=True)
        subprocess.run(["dvisvgm", "--no-fonts", "--exact-bbox", "-o", "m.svg", "m.dvi"], cwd=d, capture_output=True)
        f = Path(d, "m.svg")
        if not f.exists():
            print(f"  ! LaTeX mislukt: {tex[:70]}")
            return None
        return f.read_bytes()


def zoek_vault(p):
    for q in [p, *p.parents]:
        if (q / ".obsidian").is_dir():
            return q
    sys.exit(f"Geen Obsidian-vault gevonden boven {p}")


def lees_note(note, assets):
    from lzstring import LZString
    t = note.read_text(encoding="utf-8")
    m = re.search(r"```compressed-json\n(.*?)\n```", t, re.S)
    if m:
        data = json.loads(LZString.decompressFromBase64(m[1].replace("\n", "")))
    else:
        data = json.loads(re.search(r"```json\n(.*?)\n```", t, re.S)[1])
    data["elements"] = [e for e in data["elements"] if not e.get("isDeleted")]
    gebruikt = {e.get("fileId") for e in data["elements"]}
    files = data.setdefault("files", {})
    for fid, rest in re.findall(r"^([0-9a-f]{40}): *(.+)$", t, re.M):
        if fid not in gebruikt:
            continue
        if tex := re.match(r"\$\$(.*)\$\$\s*$", rest):
            inhoud, mime = tex_svg(tex[1]), "image/svg+xml"
        else:
            naam = re.match(r"\[\[([^\]|#]+)", rest)
            bron = assets.get(os.path.basename(naam[1])) if naam else None
            if not bron:
                print(f"  ! afbeelding niet gevonden: {rest[:70]}")
                continue
            inhoud, mime = bron.read_bytes(), mimetypes.guess_type(bron.name)[0] or "image/png"
        if inhoud:
            files[fid] = {"id": fid, "mimeType": mime, "created": 0,
                          "dataURL": f"data:{mime};base64,{base64.b64encode(inhoud).decode()}"}
    # LaTeX die per ongeluk veel te groot staat, terug naar de normale formulegrootte
    form = []
    for e in data["elements"]:
        u = files.get(e.get("fileId"), {}).get("dataURL", "")
        if u.startswith("data:image/svg+xml"):
            m = re.search(rb"width='([\d.]+)pt' height='([\d.]+)pt'", base64.b64decode(u.split(",")[1])[:600])
            if m:
                form.append((e, float(m[1]), float(m[2]), e["height"] / float(m[2])))
    if form:
        mediaan = sorted(f[3] for f in form)[len(form) // 2]
        for e, b, h, s in form:
            if s > 2.5 * mediaan:
                print(f"  ~ te grote formule verkleind op ({e['x']:.0f}, {e['y']:.0f})")
                e["y"] += (e["height"] - h * mediaan) / 2
                e["width"], e["height"] = b * mediaan, h * mediaan
    for e in data["elements"]:
        if e["type"] == "image":
            if e.get("fileId") not in files:
                print(f"  ! beeld zonder bestand op ({e['x']:.0f}, {e['y']:.0f})")
            e["status"] = "saved"
    return data


def als_json(data):
    """Deterministische .excalidraw: één element en één bestand per regel."""
    kort = lambda o: json.dumps(o, ensure_ascii=False, separators=(",", ":"))
    elementen = ",\n".join(kort(e) for e in data["elements"])
    gebruikt = {e.get("fileId") for e in data["elements"]}
    files = ",\n".join(f"{kort(k)}:{kort(v)}" for k, v in sorted(data["files"].items()) if k in gebruikt)
    return ('{"type":"excalidraw","version":2,"source":"excalidraw-bundel",\n'
            f'"elements":[\n{elementen}\n],\n'
            '"appState":{"viewBackgroundColor":"#ffffff"},\n'
            f'"files":{{\n{files}\n}}}}\n')


def sync(map_, cfg, force):
    bron = (map_ / cfg["obsidian"]).resolve()
    tek = cfg["tekeningen"]
    bekend = {v["bron"] for v in tek.values()}
    for n in sorted(bron.rglob("*.md")):            # nieuwe notes komen er vanzelf bij
        rel = str(n.relative_to(bron))
        if rel not in bekend and rel not in cfg.get("negeer", []) and "excalidraw-plugin:" in n.read_text(encoding="utf-8")[:400]:
            tek[re.sub(r"(\.excalidraw)?\.md$", "", n.name)] = {"bron": rel}
            print(f"+ nieuwe note: {rel}")
    werk = []
    for naam, v in tek.items():
        doel, n = map_ / (naam + EXT), bron / v["bron"]
        if not n.exists():
            print(f"! bron ontbreekt: {v['bron']}")
        elif doel.exists() and v.get("kopie") and sha(doel) != v["kopie"] and not force:
            print(f"! {naam}: aangepast in de repo, niet overschreven (--force om dat wel te doen)")
        elif force or not doel.exists() or sha(n) != v.get("note"):
            werk.append((naam, v, doel, n))
    if werk:
        assets = {}
        for root, dirs, fs in os.walk(zoek_vault(bron)):
            dirs[:] = [d for d in dirs if d not in ("node_modules", "Belangrijke files") and not d.startswith(".")]
            for f in fs:
                if (mimetypes.guess_type(f)[0] or "").startswith("image/"):
                    assets.setdefault(f, Path(root, f))
        for naam, v, doel, n in werk:
            data = lees_note(n, assets)
            doel.write_text(als_json(data), encoding="utf-8")
            v.pop("svg", None)
            v.update(note=sha(n), kopie=sha(doel))
            print(f"  {naam}: {len(data['elements'])} elementen, {doel.stat().st_size / 1e6:.1f} MB")
    cfg["tekeningen"] = dict(sorted(tek.items()))
    (map_ / "bundel.json").write_text(json.dumps(cfg, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


# ---------------------------------------------------------------- pdf
def blokken(page):
    """Horizontale stroken met inkt: [(x0, y0, x1, y1)] in pixels van de tekening."""
    import numpy as np, pymupdf
    f = 0.75                                         # pt per css-pixel
    pix = page.get_pixmap(matrix=pymupdf.Matrix(1 / f / 2, 1 / f / 2), colorspace="gray")
    a = np.frombuffer(pix.samples, np.uint8).reshape(pix.h, pix.stride)[:, :pix.w] < 235
    rijen = np.flatnonzero(a.any(1))
    if not len(rijen):
        return []
    uit = []
    for r in np.split(rijen, np.flatnonzero(np.diff(rijen) > KNIP / 2) + 1):
        k = np.flatnonzero(a[r[0]:r[-1] + 1].any(0))
        uit.append((k[0] * 2 - 3, r[0] * 2 - 3, k[-1] * 2 + 5, r[-1] * 2 + 5))
    return uit


def plaats(bl, schaal):
    """Verdeel de blokken over pagina's: [(pagina, x, y, schaal, blok)]."""
    breed, onder = A4[0] - 2 * RAND, A4[1] - MARGE - VOET
    groepen = []
    for q in bl:
        if groepen and q[1] - groepen[-1][-1][3] < GROEP:
            groepen[-1].append(q)
        else:
            groepen.append([q])
    rij = []                                         # (blok, linkerrand, schaal)
    for g in groepen:
        gx0, gx1 = min(q[0] for q in g), max(q[2] for q in g)
        rij += [(q, gx0, min(schaal, breed / (gx1 - gx0))) for q in g]
    plan, nr, y, top = [], 0, MARGE + KOP, MARGE + KOP
    for i, (q, gx0, s) in enumerate(rij):
        hoog = (q[3] - q[1]) * s
        wit = min(q[1] - rij[i - 1][0][3], MAX_WIT) * s if i else 0
        nodig = hoog
        if q[3] - q[1] < 90 and i + 1 < len(rij):    # titel of korte regel: samen met het volgende blok
            v, _, sv = rij[i + 1]
            extra = min(v[1] - q[3], MAX_WIT) * s + (v[3] - v[1]) * sv
            if hoog + extra < (onder - MARGE) * .6:
                nodig += extra
        if y > top and y + wit + nodig > onder:
            nr, y, top, wit = nr + 1, MARGE, MARGE, 0
        if y + wit + hoog > onder:                   # hoger dan een hele pagina
            s = (onder - y - wit) / (q[3] - q[1])
            hoog = (q[3] - q[1]) * s
        y += wit
        plan.append((nr, RAND + (q[0] - gx0) * s, y, s, q))
        y += hoog
    return plan


def samen(plan):
    """Voeg opeenvolgende blokken met dezelfde verschuiving samen. Elke plaatsing laat de
    lezer de hele tekening opnieuw tekenen, dus hoe minder, hoe sneller de PDF."""
    uit = []
    for nr, x, y, s, q in plan:
        if uit:
            vnr, vx, vy, vs, v = uit[-1]
            if nr == vnr and s == vs and abs((x - q[0] * s) - (vx - v[0] * s)) < .5 \
                    and abs((y - q[1] * s) - (vy - v[1] * s)) < .5:
                unie = (min(v[0], q[0]), v[1], max(v[2], q[2]), max(v[3], q[3]))
                uit[-1] = (nr, min(vx, x), vy, s, unie)
                continue
        uit.append((nr, x, y, s, q))
    return uit


def maak_pdf(map_, cfg):
    import pymupdf
    from playwright.sync_api import sync_playwright
    tekeningen = sorted(map_.glob("*" + EXT))
    if not tekeningen:
        sys.exit("Geen tekeningen gevonden.")
    bron, leeg = {}, []
    with sync_playwright() as p:
        br = chromium(p)
        page = br.new_page()
        lib = br.new_page()
        lib.set_content("<html></html>")
        lib.evaluate("u => window.EXCALIDRAW_ASSET_PATH = u", EXCALIDRAW + "prod/")
        for url in SCRIPTS:
            if url.startswith(EXCALIDRAW):
                lib.add_script_tag(content=JSX_JS)
            lib.add_script_tag(url=url)
        for s in tekeningen:
            data = json.loads(s.read_text(encoding="utf-8"))
            data["elements"] = [e for e in data["elements"] if not e.get("isDeleted")]
            naam = s.name[: -len(EXT)]
            if not data["elements"]:
                leeg.append(naam)
                continue
            page.set_content("<style>*{margin:0}svg{display:block}</style>" + lib.evaluate(EXPORT_JS, data))
            page.evaluate("document.fonts.ready")
            b, h = page.evaluate("(()=>{const r=document.querySelector('svg').getBoundingClientRect();return [r.width,r.height]})()")
            bron[naam] = pymupdf.open("pdf", page.pdf(width=f"{b + 2}px", height=f"{h + 2}px", print_background=True))
        br.close()

    uit = pymupdf.open()
    onder = A4[1] - MARGE - VOET
    grijs, blauw = (.45, .45, .45), (.11, .30, .50)
    begin = {}

    for naam, src in bron.items():
        bl = blokken(src[0])
        # iets kleiner (max. 12 %) als dat een bijna lege laatste pagina uitspaart
        plan = min((plaats(bl, SCHAAL * f) for f in (1, .96, .92, .88)), key=lambda p: p[-1][0])
        begin[naam] = uit.page_count + 1
        for i in range(plan[-1][0] + 1):
            pg = uit.new_page(width=A4[0], height=A4[1])
            # de hele tekening per strook opnieuw tekenen is traag in een lezer: eerst
            # samenstellen op een hulpblad en dat als beeld plaatsen
            blad = pymupdf.open()
            vel = blad.new_page(width=A4[0], height=A4[1])
            for nr, x, y, s, q in samen(plan):
                if nr == i:
                    vel.show_pdf_page(pymupdf.Rect(x, y, x + (q[2] - q[0]) * s, y + (q[3] - q[1]) * s), src, 0,
                                      clip=pymupdf.Rect(*q) * .75)
            pg.insert_image(pg.rect, stream=vel.get_pixmap(dpi=DPI).tobytes("png"))
            if i == 0:
                pg.insert_text((MARGE, MARGE + 10), titel(naam), fontsize=15, fontname="hebo", color=blauw)
                pg.draw_line((MARGE, MARGE + 18), (A4[0] - MARGE, MARGE + 18), color=blauw, width=.8)

    # voorblad met inhoud
    vb = uit.new_page(0, width=A4[0], height=A4[1])
    vb.insert_text((MARGE + 14, 110), cfg["titel"], fontsize=30, fontname="hebo", color=blauw)
    vb.insert_text((MARGE + 14, 134), f"{cfg['vak']}  ·  {cfg['auteur']}", fontsize=11, fontname="helv", color=grijs)
    vb.draw_line((MARGE + 14, 150), (A4[0] - MARGE - 14, 150), color=blauw, width=1)
    y, toc = 184, []
    stap = min(22, (onder - y) / max(1, len(bron) + len(leeg)))
    for naam in sorted([*bron, *leeg]):
        klaar = naam in bron
        rechts = str(begin[naam] + 1) if klaar else "nog te maken"
        vb.insert_text((MARGE + 14, y), titel(naam), fontsize=11.5, fontname="helv", color=(0, 0, 0) if klaar else (.6, .6, .6))
        w = pymupdf.get_text_length(rechts, "helv", 10)
        vb.insert_text((A4[0] - MARGE - 14 - w, y), rechts, fontsize=10, fontname="helv", color=grijs if klaar else (.6, .6, .6))
        if klaar:
            vb.insert_link({"kind": pymupdf.LINK_GOTO, "page": begin[naam], "to": pymupdf.Point(0, 0),
                            "from": pymupdf.Rect(MARGE, y - 12, A4[0] - MARGE, y + 5)})
            toc.append([1, titel(naam), begin[naam] + 1])
        y += stap
    for i, pg in enumerate(uit):
        if i:
            t = f"{i + 1} / {uit.page_count}"
            pg.insert_text((A4[0] - MARGE - pymupdf.get_text_length(t, "helv", 9), A4[1] - 24), t, fontsize=9, fontname="helv", color=grijs)
            huidig = [n for n in bron if begin[n] <= i][-1]
            pg.insert_text((MARGE, A4[1] - 24), titel(huidig), fontsize=9, fontname="helv", color=grijs)
    uit.set_toc(toc)
    uit.set_metadata({"title": f"{cfg['vak']}: {cfg['titel']}", "author": cfg["auteur"]})
    doel = (map_ / cfg["pdf"]).resolve()
    uit.save(doel, garbage=4, deflate=True, use_objstms=1)
    print(f"{doel}\n{uit.page_count} pagina's, {doel.stat().st_size / 1e6:.1f} MB, {len(bron)} uitgewerkt, {len(leeg)} leeg")


def titel(naam):
    m = re.match(r"(\d+[a-z]?)\.\s*(.*)", naam)
    return f"{m[1].lstrip('0')}. {m[2]}" if m else naam


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("actie", choices=["pdf", "sync"])
    ap.add_argument("map", type=Path)
    ap.add_argument("--force", action="store_true")
    a = ap.parse_args()
    cfg = json.loads((a.map / "bundel.json").read_text(encoding="utf-8"))
    if a.actie == "sync":
        sync(a.map, cfg, a.force)
    maak_pdf(a.map, cfg)


if __name__ == "__main__":
    main()
