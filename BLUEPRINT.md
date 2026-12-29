# Blueprint

The blueprint base layer is the technical-drawing paper of Qimono: a dark sheet with a two-level grid and a magenta frame. Draw diagrams, plans and architecture sketches on it.

![Qimono blueprint base](assets/blueprint/qimono-blueprint-base.png)

- File: [`assets/blueprint/qimono-blueprint-base.png`](assets/blueprint/qimono-blueprint-base.png) (raster)
- Vector: [`assets/blueprint/qimono-blueprint-base.svg`](assets/blueprint/qimono-blueprint-base.svg), printed size 210 × 297 mm. Rendered at 1240 × 1754 px it is pixel-identical to the PNG. Regenerate it with `python3 assets/blueprint/generate_blueprint_svg.py` (standard library only); the script holds the grid geometry and colors. Prove the match with `uv run --with pillow --with resvg-py python3 assets/blueprint/check_blueprint_svg.py`.
- Figma vector: [`qimono-blueprint-base (vector)`](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=12-3) in section [Blueprint base (SVG)](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=12-2). Its four layers are bound to the Qimono Palette variables, and it renders pixel-identical to the PNG.
- Size: 1240 × 1754 px, A4 portrait at 150 dpi (59 px = 1 cm)
- Figma: [Qimono Blueprint Base v2](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=1-2) — the base layer as frame `qimono-blueprint-base`
- Colors: the Blueprint Set of [Qimono Palette 004](skills/qimono-palette/SKILL.md#blueprint-set)

## Atoms

The base layer is built from four atoms. Use them one by one when you need only part of the blueprint look, for example a single divider line on a slide.

| Atom | What it is | Color | Size |
|------|------------|-------|------|
| [`blueprint/paper`](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=11-12) | The background, a filled square with no line | Carbon Ink #1A1A2E | Any size |
| [`blueprint/line-minor`](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=11-17) | Thin grid line | Lead Slate #3D4A5C | 1 px |
| [`blueprint/line-major`](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=11-23) | Thick grid line | Titanium Silver #A0AEC0 | 2 px |
| [`blueprint/line-frame`](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=11-29) | Border line of the sheet | Neon Magenta #E65BB2 | 3 px |

Lines are always drawn on `blueprint/paper`.

### In Figma

All four atoms are sampled as components in the section [Blueprint atoms](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=11-7) of the Qimono Blueprint Base v2 file. Each sample is 236 × 236 px (4 cm at 150 dpi). Their colors are bound to the variable collection **Qimono Palette**:

| Figma variable | Hex | CSS code syntax | Scopes |
|----------------|-----|-----------------|--------|
| `blueprint/Carbon Ink` | #1A1A2E | `var(--qimono-carbon-ink)` | frame and shape fill |
| `blueprint/Lead Slate` | #3D4A5C | `var(--qimono-lead-slate)` | stroke |
| `blueprint/Titanium Silver` | #A0AEC0 | `var(--qimono-titanium-silver)` | stroke, text |
| `core/Neon Magenta` | #E65BB2 | `var(--qimono-neon-magenta)` | stroke, text, shape fill |

Change a color in this document and in the Figma variable together.

## Grid

| Measure | Value at 150 dpi | Real size |
|---------|------------------|-----------|
| Minor line spacing | 11.8 px | 2 mm |
| Major line spacing | 59 px | 1 cm (every 5th line) |
| Frame inset from the page edge | 35 px | 6 mm |
| Grid area | x 40 → 1200 px | inside the frame |

Spacing on blueprint surfaces should follow 2 mm steps (≈ 12 px) so drawn content lines up with the grid.

## Rules

1. Use the Blueprint Set only on blueprint surfaces; elsewhere use the Core Palette.
2. Never put text in Lead Slate: it has 1.9 : 1 contrast on Carbon Ink.
3. Text on blueprint: Titanium Silver (7.6 : 1) or Neon Magenta (5.3 : 1) for highlights.
4. Keep the line weights 1 / 2 / 3 px: the weight tells the reader the line's rank.
