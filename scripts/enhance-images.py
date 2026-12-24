#!/usr/bin/env python3
"""Zoekt figuren met te weinig pixels voor hun afdrukbreedte en vergroot ze 2x met Real-ESRGAN x4plus.

  enhance-images.py                       lijst tonen, niets wijzigen
  enhance-images.py --upscaler PAD        vervangen (PAD = realesrgan-ncnn-vulkan, met models/ ernaast)
  --pending                               enkel de paden, gescheiden door NUL (voor optimize-png.yml)
  --limit N   hoogstens N figuren per run
  --dpi N     drempel (standaard 180)

"Slecht uitzien" kan het script niet beoordelen. Daarvoor is scripts/enhance-images.list:
  +pad/naar/figuur.png    altijd vergroten
  -pad/naar/figuur.png    nooit vergroten
Wat al vergroot is staat in scripts/enhance-images.done (hash van de pixels, zodat
lossless hercomprimeren niet tot een tweede vergroting leidt). Verwijder de regel om opnieuw te doen.
"""

import argparse
import hashlib
import re
import subprocess
import sys
import tempfile
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
LIST = ROOT / "scripts/enhance-images.list"
DONE = ROOT / "scripts/enhance-images.done"
TEXT_CM = 17.5  # tekstbreedte van school-template.typ en school-macros.sty
EXT = (".png", ".jpg", ".jpeg")

TYPST = re.compile(r'image\(\s*"([^"]+)"([^)]*)\)')
LATEX = re.compile(r"\\includegraphics\s*(?:\[([^\]]*)\])?\s*\{([^}]+)\}")


def width_cm(args, latex):
    if latex:
        if re.search(r"\b(trim|viewport|bb|scale)\s*=", args):
            return None  # hangt af van de natuurlijke grootte: niet aanraken
        m = re.search(r"\bwidth\s*=\s*([\d.]*)\s*(\\textwidth|\\linewidth|\\columnwidth|cm|mm)", args)
    else:
        m = re.search(r"\bwidth:\s*([\d.]+)\s*(%|cm|mm)", args)
    if not m:
        return None
    value = float(m[1] or 1)
    return value * {"cm": 1, "mm": 0.1, "%": TEXT_CM / 100}.get(m[2], TEXT_CM)


def resolve(source, ref):
    bases = [source.parent, source.parent / "assets", source.parent.parent / "assets", ROOT / "assets"]
    if ref.startswith("/"):
        bases, ref = [ROOT], ref[1:]
    for base in bases:
        for suffix in ("", *EXT):
            path = base / (ref + suffix)
            if path.suffix.lower() in EXT and path.is_file():
                return path.resolve()
    return None


def references():
    """figuur -> breedste afdrukbreedte in cm, of None als een verwijzing geen vaste breedte heeft."""
    widths = {}
    for source in sorted([*ROOT.rglob("*.typ"), *ROOT.rglob("*.tex")]):
        if "_OLD" in source.parts:
            continue
        latex = source.suffix == ".tex"
        comment = r"(?<!\\)%.*" if latex else r"(?m)^\s*//.*"
        text = re.sub(comment, "", source.read_text(errors="ignore"))
        for match in (LATEX if latex else TYPST).finditer(text):
            args, ref = (match[1] or "", match[2]) if latex else (match[2], match[1])
            path = resolve(source, ref)
            if not path:
                continue
            width = width_cm(args, latex)
            if width is None or (path in widths and widths[path] is None):
                widths[path] = None
            else:
                widths[path] = max(width, widths.get(path, 0))
    return widths


def pixel_hash(path):
    with Image.open(path) as im:
        return hashlib.sha256(f"{im.size}".encode() + im.convert("RGBA").tobytes()).hexdigest()


def candidates(threshold):
    rules = LIST.read_text().splitlines() if LIST.exists() else []
    include = {(ROOT / r[1:].strip()).resolve() for r in rules if r.startswith("+")}
    exclude = {(ROOT / r[1:].strip()).resolve() for r in rules if r.startswith("-")}
    done = {line.split()[0] for line in DONE.read_text().splitlines() if line} if DONE.exists() else set()
    widths = references()
    found = []
    for path in sorted(set(widths) | {p for p in include if p.is_file()}):
        if path in exclude:
            continue
        with Image.open(path) as im:
            if getattr(im, "is_animated", False):
                continue
            px = im.width
        width = widths.get(path)
        dpi = px / (width / 2.54) if width else None
        if path in include or (dpi is not None and dpi < threshold):
            if pixel_hash(path) not in done:
                found.append((dpi or 0, path))
    return sorted(found)


def enhance(path, upscaler):
    with Image.open(path) as im:
        size = (im.width * 2, im.height * 2)
    with tempfile.TemporaryDirectory() as tmp:
        out = Path(tmp) / "x4.png"
        subprocess.run(
            [upscaler, "-i", path, "-o", out, "-n", "realesrgan-x4plus", "-t", "128"],
            check=True, stdin=subprocess.DEVNULL, capture_output=True, timeout=1800,
        )
        with Image.open(out) as big:
            small = big.resize(size, Image.Resampling.LANCZOS)
    # Een kapotte Vulkan-driver levert soms een leeg of zwart beeld zonder foutcode.
    with Image.open(path) as old:
        a = old.convert("RGB").resize((64, 64))
    b = small.convert("RGB").resize((64, 64))
    error = sum(abs(x - y) for x, y in zip(a.tobytes(), b.tobytes())) / (64 * 64 * 3)
    if error > 12:
        raise RuntimeError(f"resultaat wijkt te veel af van het origineel ({error:.0f})")
    if path.suffix.lower() == ".png":
        small.save(path, optimize=True)
    else:
        small.convert("RGB").save(path, quality=92)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--upscaler", type=lambda p: str(Path(p).resolve()))
    ap.add_argument("--dpi", type=float, default=180)
    ap.add_argument("--limit", type=int)
    ap.add_argument("--pending", action="store_true")
    args = ap.parse_args()

    found = candidates(args.dpi)
    if args.pending:
        sys.stdout.buffer.write(b"".join(p.relative_to(ROOT).as_posix().encode() + b"\0" for _, p in found))
        return
    print(f"{len(found)} figuren te vergroten")
    failed = 0
    for dpi, path in found[: args.limit]:
        name = path.relative_to(ROOT).as_posix()
        print(f"{dpi:4.0f} dpi  {name}", flush=True)
        if not args.upscaler:
            continue
        try:
            enhance(path, args.upscaler)
        except (subprocess.SubprocessError, RuntimeError, OSError) as e:
            print(f"::warning::{name}: {e}", flush=True)
            failed += 1
            continue
        with DONE.open("a") as f:
            f.write(f"{pixel_hash(path)}  {name}\n")
    if failed and failed == len(found[: args.limit]):
        raise SystemExit("geen enkele figuur gelukt")


if __name__ == "__main__":
    main()
