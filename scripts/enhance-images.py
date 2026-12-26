#!/usr/bin/env python3
"""Zoekt figuren met te weinig pixels voor hun afdrukbreedte en vergroot ze 2x met 4x-UltraSharpV2_Lite (4x -> 2x Lanczos).

  enhance-images.py                       lijst tonen, niets wijzigen
  enhance-images.py --model PAD           vervangen (PAD = .onnx voor de CPU, of .param van ncnn voor de GPU)
  --pending                               enkel de paden, gescheiden door NUL (voor figuren.yml)
  --limit N   hoogstens N figuren per run
  --dpi N     drempel (standaard 180)

"Slecht uitzien" kan het script niet beoordelen. Daarvoor is scripts/enhance-images.list:
  +pad/naar/figuur.png    altijd vergroten
  -pad/naar/figuur.png    nooit vergroten
Wat al vergroot is staat in scripts/enhance-images.done (hash van de pixels, zodat
lossless hercomprimeren niet tot een tweede vergroting leidt). Verwijder de regel om opnieuw te doen.

Model: 4x-UltraSharpV2_Lite van Kim2091, CC BY-NC-SA 4.0, https://huggingface.co/Kim2091/UltraSharpV2.
In een test op eigen figuren was 4x-UltraSharpV2_Lite 14,5x sneller op CPU dan HEART (4,6 s vs 67 s voor 250x368) met vrijwel gelijke kwaliteit en intacte tekst/symbolen.
"""

import argparse
import hashlib
import re
import sys
from pathlib import Path

from PIL import Image, ImageFilter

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


def load_model(path):
    """Geeft een functie (3, h, w) -> (3, 2h, 2w), float32 in 0..1."""
    import numpy as np

    if path.endswith(".onnx"):
        import onnxruntime

        session = onnxruntime.InferenceSession(path, providers=["CPUExecutionProvider"])
        entry = session.get_inputs()[0]
        dtype = np.float16 if "float16" in entry.type else np.float32
        return lambda x: session.run(None, {entry.name: x[None].astype(dtype)})[0][0].astype(np.float32)

    import ncnn

    net = ncnn.Net()
    net.opt.use_vulkan_compute = True
    if net.load_param(path) or net.load_model(path.removesuffix(".param") + ".bin"):
        raise SystemExit(f"model niet geladen: {path}")

    def run(x):
        extractor = net.create_extractor()
        extractor.input("data", ncnn.Mat(np.ascontiguousarray(x)).clone())
        code, out = extractor.extract("output")
        if code:
            raise RuntimeError(f"ncnn-fout {code}")
        return np.array(out)

    return run


def upscale(rgb, model, tile=128, pad=16, scale=4, mult=16):
    """In overlappende tegels op 4x, daarna met Lanczos terug naar 2x."""
    import numpy as np

    _, h, w = rgb.shape
    out = np.empty((3, h * scale, w * scale), np.float32)
    for y in range(0, h, tile):
        for x in range(0, w, tile):
            top, left, bottom, right = max(0, y - pad), max(0, x - pad), min(h, y + tile), min(w, x + tile)
            patch = rgb[:, top : min(h, bottom + pad), left : min(w, right + pad)]
            _, ph, pw = patch.shape
            pad_h = (mult - ph % mult) % mult
            pad_w = (mult - pw % mult) % mult
            if pad_h or pad_w:
                patch = np.pad(patch, ((0, 0), (0, pad_h), (0, pad_w)), mode="edge")
            big = model(patch)[:, : ph * scale, : pw * scale]
            out[:, y * scale : bottom * scale, x * scale : right * scale] = big[
                :, (y - top) * scale : (bottom - top) * scale, (x - left) * scale : (right - left) * scale
            ]
    big4 = Image.fromarray((out.clip(0, 1) * 255).round().astype(np.uint8).transpose(1, 2, 0), mode="RGB")
    big2 = big4.resize((w * 2, h * 2), Image.Resampling.LANCZOS)
    return np.asarray(big2, np.float32).transpose(2, 0, 1) / 255


def halve(big):
    return (big[:, 0::2, 0::2] + big[:, 1::2, 0::2] + big[:, 0::2, 1::2] + big[:, 1::2, 1::2]) / 4


def restore(big, rgb):
    """Het model wist soms lijnen van 1 pixel. Zet terug wat ontbreekt, enkel waar het afwijkt van het origineel."""
    import numpy as np

    size = (big.shape[2], big.shape[1])
    mask = ((np.abs(rgb - halve(big)).max(0) * 255 - 12) / 28).clip(0, 1)
    mask = Image.fromarray((mask * 255).astype(np.uint8)).filter(ImageFilter.MaxFilter(3))
    mask = np.asarray(mask.resize(size, Image.Resampling.BILINEAR), np.float32) / 255
    fixed = big
    for _ in range(3):
        rest = (rgb - halve(fixed)).astype(np.float32)
        fixed = (fixed + np.stack([Image.fromarray(c).resize(size, Image.Resampling.BICUBIC) for c in rest])).clip(0, 1)
    return big + (fixed - big) * mask


def enhance(path, model):
    import numpy as np

    with Image.open(path) as im:
        im = im.convert("RGBA")
    flat = Image.new("RGBA", im.size, "white")
    flat.alpha_composite(im)
    rgb = np.asarray(flat.convert("RGB"), np.float32).transpose(2, 0, 1) / 255
    big = upscale(rgb, model)
    # Een kapotte driver levert soms een leeg of zwart beeld zonder foutcode.
    error = np.abs(halve(big) - rgb).mean() * 255
    if not error < 8:
        raise RuntimeError(f"resultaat wijkt te veel af van het origineel ({error:.0f})")
    alpha = im.getchannel("A")
    if alpha.getextrema()[0] < 255:
        a = np.asarray(alpha.resize((im.width * 2, im.height * 2), Image.Resampling.LANCZOS), np.float32) / 255
        big = np.where(a > 0, (big - (1 - a)) / np.maximum(a, 1 / 255), 1).clip(0, 1)
        big = np.concatenate([big, a[None]])
    result = Image.fromarray((big * 255).round().astype(np.uint8).transpose(1, 2, 0))
    if path.suffix.lower() == ".png":
        result.save(path, optimize=True)
    else:
        result.convert("RGB").save(path, quality=92)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--model")
    ap.add_argument("--dpi", type=float, default=180)
    ap.add_argument("--limit", type=int)
    ap.add_argument("--pending", action="store_true")
    args = ap.parse_args()

    found = candidates(args.dpi)
    if args.pending:
        sys.stdout.buffer.write(b"".join(p.relative_to(ROOT).as_posix().encode() + b"\0" for _, p in found))
        return
    print(f"{len(found)} figuren te vergroten")
    model = load_model(args.model) if args.model and found else None
    failed = 0
    for dpi, path in found[: args.limit]:
        name = path.relative_to(ROOT).as_posix()
        print(f"{dpi:4.0f} dpi  {name}", flush=True)
        if not model:
            continue
        try:
            enhance(path, model)
        except (RuntimeError, OSError) as e:
            print(f"::warning::{name}: {e}", flush=True)
            failed += 1
            continue
        with DONE.open("a") as f:
            f.write(f"{pixel_hash(path)}  {name}\n")
    if failed and failed == len(found[: args.limit]):
        raise SystemExit("geen enkele figuur gelukt")


if __name__ == "__main__":
    main()
