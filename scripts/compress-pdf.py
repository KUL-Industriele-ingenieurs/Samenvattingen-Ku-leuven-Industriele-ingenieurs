#!/usr/bin/env python3
"""Verkleint een PDF ter plaatse: compress-pdf.py BESTAND.pdf

1. Ghostscript brengt de afbeeldingen lossless naar hoogstens 300 dpi.
2. cjpegli (Google) zet elke afbeelding om naar JPEG, tenzij lossless kleiner is.

Nodig: gs, cjpegli (in PATH of via $CJPEGLI), pikepdf en pillow.
Faalt er iets, dan blijft het bestand onaangeroerd en is de exitcode niet 0.
"""

import os
import subprocess
import sys
import tempfile
from pathlib import Path

import pikepdf
from PIL import Image

# Butteraugli-afstand: lager is beter en groter. 1.0 is de standaard van cjpegli.
DISTANCE = "1.4"
CJPEGLI = os.environ.get("CJPEGLI", "cjpegli")

# -dAutoRotatePages=/None: anders draait gs sommige landscape-pagina's.
GS = """gs -q -dNOPAUSE -dBATCH -dSAFER -sDEVICE=pdfwrite -dCompatibilityLevel=1.7 -dAutoRotatePages=/None
-dDownsampleColorImages=true -dColorImageResolution=300 -dColorImageDownsampleThreshold=1.2
-dAutoFilterColorImages=false -dColorImageFilter=/FlateEncode
-dDownsampleGrayImages=true -dGrayImageResolution=300 -dGrayImageDownsampleThreshold=1.2
-dAutoFilterGrayImages=false -dGrayImageFilter=/FlateEncode
-dDetectDuplicateImages=true""".split()


def channels(colorspace):
    """1 (grijs) of 3 (RGB), of None voor alles wat we met rust laten (CMYK, Indexed, ...)."""
    if isinstance(colorspace, pikepdf.Name):
        return {"/DeviceGray": 1, "/DeviceRGB": 3}.get(str(colorspace))
    if str(colorspace[0]) == "/ICCBased":
        n = int(colorspace[1].N)
        return n if n in (1, 3) else None
    return {"/CalGray": 1, "/CalRGB": 3}.get(str(colorspace[0]))


def recompress(pdf, tmp):
    images = [o for o in pdf.objects if isinstance(o, pikepdf.Stream) and o.get("/Subtype") == "/Image"]
    masks = {o.SMask.objgen for o in images if "/SMask" in o}  # transparantie blijft lossless
    for i, image in enumerate(images):
        if image.objgen in masks or image.get("/BitsPerComponent") != 8:
            continue
        if "/Mask" in image or "/Decode" in image or "/ColorSpace" not in image:
            continue
        n = channels(image.ColorSpace)
        size = (int(image.Width), int(image.Height))
        if n is None or min(size) < 8:
            continue
        try:
            pixels = image.read_bytes()
        except pikepdf.PdfError:  # al JPEG (gs geeft die ongemoeid door) of onbekend filter
            continue
        if len(pixels) != size[0] * size[1] * n:
            continue
        source, target = tmp / f"{i}.{'pgm' if n == 1 else 'ppm'}", tmp / f"{i}.jpg"
        Image.frombytes("L" if n == 1 else "RGB", size, pixels).save(source)
        subprocess.run(
            [CJPEGLI, source, target, "-d", DISTANCE, "--chroma_subsampling=444"],
            check=True, capture_output=True,
        )
        jpeg = target.read_bytes()
        if len(jpeg) < len(image.read_raw_bytes()):
            image.write(jpeg, filter=pikepdf.Name.DCTDecode)
        source.unlink()
        target.unlink()


def main():
    path = Path(sys.argv[1]).resolve()
    with tempfile.TemporaryDirectory() as d:
        tmp = Path(d)
        lossless = tmp / "lossless.pdf"
        subprocess.run([*GS, "-o", lossless, "-f", path], check=True)
        # Naast het origineel wegschrijven, zodat replace() atomair is.
        out = path.with_suffix(".jpegli.tmp")
        with pikepdf.open(lossless) as pdf:
            recompress(pdf, tmp)
            pdf.save(out, object_stream_mode=pikepdf.ObjectStreamMode.generate)
    if out.stat().st_size < path.stat().st_size:
        out.replace(path)
    else:
        out.unlink()


if __name__ == "__main__":
    main()
