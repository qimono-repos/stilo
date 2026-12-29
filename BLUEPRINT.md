# Blueprint

The blueprint base layer is the technical-drawing paper of Qimono: a dark sheet with a two-level grid and a magenta frame. Draw diagrams, plans and architecture sketches on it.

![Qimono blueprint base](assets/blueprint/qimono-blueprint-base.png)

- File: [`assets/blueprint/qimono-blueprint-base.png`](assets/blueprint/qimono-blueprint-base.png)
- Size: 1240 × 1754 px, A4 portrait at 150 dpi (59 px = 1 cm)
- Colors: the Blueprint Set of [Qimono Palette 004](skills/qimono-palette/SKILL.md#blueprint-set)

## Atoms

The base layer is built from four atoms. Use them one by one when you need only part of the blueprint look, for example a single divider line on a slide.

| Atom | What it is | Color | Size |
|------|------------|-------|------|
| `blueprint/paper` | The background, a filled square with no line | Carbon Ink #1A1A2E | Any size |
| `blueprint/line-minor` | Thin grid line | Lead Slate #3D4A5C | 1 px |
| `blueprint/line-major` | Thick grid line | Titanium Silver #A0AEC0 | 2 px |
| `blueprint/line-frame` | Border line of the sheet | Neon Magenta #E65BB2 | 3 px |

Lines are always drawn on `blueprint/paper`.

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
