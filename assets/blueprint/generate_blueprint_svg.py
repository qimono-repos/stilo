#!/usr/bin/env python3
"""Generate qimono-blueprint-base.svg, the vector twin of qimono-blueprint-base.png.

Run from the repository root:  python3 assets/blueprint/generate_blueprint_svg.py
Needs only the Python standard library. Geometry and colors: BLUEPRINT.md.
"""
from pathlib import Path

# Page: A4 portrait at 150 dpi, so 59 px = 1 cm.
W, H = 1240, 1754
GRID_LEFT, GRID_TOP, GRID_RIGHT, GRID_BOTTOM = 40, 40, 1200, 1714
MINOR = 59 / 5   # 2 mm
MAJOR = 59       # 1 cm

# Qimono Palette 004, Blueprint Set.
CARBON_INK = "#1A1A2E"       # paper
LEAD_SLATE = "#3D4A5C"       # minor line, 1 px
TITANIUM_SILVER = "#A0AEC0"  # major line, 2 px
NEON_MAGENTA = "#E65BB2"     # frame line, 3 px


def positions(start, end, step):
    """Pixel positions of grid lines after the start edge, up to the end edge."""
    out, k = [], 1
    while start + k * step <= end:
        out.append(int(start + k * step + 1e-9))
        k += 1
    return out


def lines(xs, ys, width):
    """Vertical lines at xs and horizontal lines at ys, as 1-path-per-set rectangles."""
    v = "".join(f"M{x} {GRID_TOP}h{width}V{GRID_BOTTOM + 1}h-{width}z" for x in xs)
    h = "".join(f"M{GRID_LEFT} {y}H{GRID_RIGHT + 1}v{width}H{GRID_LEFT}z" for y in ys)
    return v + h


def main():
    major_x = positions(GRID_LEFT, GRID_RIGHT, MAJOR)
    major_y = positions(GRID_TOP, GRID_BOTTOM, MAJOR)
    minor_x = [x for x in positions(GRID_LEFT, GRID_RIGHT, MINOR) if x not in major_x]
    minor_y = [y for y in positions(GRID_TOP, GRID_BOTTOM, MINOR) if y not in major_y]

    svg = f"""<svg xmlns="http://www.w3.org/2000/svg" width="210mm" height="297mm" viewBox="0 0 {W} {H}" shape-rendering="crispEdges">
  <title>Qimono blueprint base — A4, Palette 004 Blueprint Set</title>
  <rect id="blueprint-paper" width="{W}" height="{H}" fill="{CARBON_INK}"/>
  <path id="blueprint-line-minor" fill="{LEAD_SLATE}" d="{lines(minor_x, minor_y, 1)}"/>
  <path id="blueprint-line-major" fill="{TITANIUM_SILVER}" d="{lines(major_x, major_y, 2)}"/>
  <rect id="blueprint-line-frame" x="36.5" y="36.5" width="1168" height="1682" fill="none" stroke="{NEON_MAGENTA}" stroke-width="3"/>
</svg>
"""
    out = Path(__file__).with_name("qimono-blueprint-base.svg")
    out.write_text(svg)
    print(f"wrote {out} ({len(svg)} bytes; minor {len(minor_x)}x{len(minor_y)}, major {len(major_x)}x{len(major_y)})")


if __name__ == "__main__":
    main()
