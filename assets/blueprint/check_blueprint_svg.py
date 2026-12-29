#!/usr/bin/env python3
"""Check that qimono-blueprint-base.svg renders pixel-identical to the PNG.

Run from the repository root (needs uv; it fetches Pillow and resvg itself):
    uv run --with pillow --with resvg-py python3 assets/blueprint/check_blueprint_svg.py

To check a Figma render instead, pass its PNG export (1240 x 1754) as the first argument.
Exit code 0 = identical, 1 = different.
"""
import io
import sys
from pathlib import Path

from PIL import Image

HERE = Path(__file__).parent
REFERENCE = HERE / "qimono-blueprint-base.png"


def render_svg():
    import resvg_py
    svg = (HERE / "qimono-blueprint-base.svg").read_text()
    # Render at the PNG's pixel size instead of the printed 210 x 297 mm.
    svg = svg.replace('width="210mm"', 'width="1240"').replace('height="297mm"', 'height="1754"')
    return Image.open(io.BytesIO(bytes(resvg_py.svg_to_bytes(svg_string=svg))))


def main():
    candidate = Image.open(sys.argv[1]) if len(sys.argv) > 1 else render_svg()
    a, b = candidate.convert("RGB"), Image.open(REFERENCE).convert("RGB")
    if a.size != b.size:
        print(f"size differs: {a.size} vs {b.size}")
        return 1
    pa, pb = a.load(), b.load()
    diff = sum(pa[x, y] != pb[x, y] for y in range(b.height) for x in range(b.width))
    print(f"differing pixels: {diff}")
    return 0 if diff == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
