# AGENTS.md — how to work on STILo

STILo is the design system of **Qimono**, the startup. Read this first in every new session, whoever you are (Claude Code, another MCP client, a person).

## Before you start

1. Connect the Figma MCP server: [FIGMA-MCP-SETUP.md](FIGMA-MCP-SETUP.md). STILo work is done in the repo **and** in Figma.
2. Read [FIGMA.md](FIGMA.md): the Figma plan limits files, so you draw in sections on one existing canvas.
3. Agents with Figma skills: load `figma-use` before any `use_figma` call, and also `figma-generate-library` when you create variables or components.

## Map of the repo

| Path | What it holds |
|------|---------------|
| [DESIGN-SYSTEM.md](DESIGN-SYSTEM.md) | Standing design decisions (low-poly, Liquid Glass, palette rule) |
| [skills/qimono-palette/SKILL.md](skills/qimono-palette/SKILL.md) | The palette (004): 14 core colors + 3 Blueprint Set colors. Its [CHANGELOG](skills/qimono-palette/CHANGELOG.md) |
| [BLUEPRINT.md](BLUEPRINT.md) | Blueprint base layer, its 4 atoms, grid geometry, Figma links |
| `assets/blueprint/` | Blueprint PNG and SVG, `generate_blueprint_svg.py`, `check_blueprint_svg.py` |
| [FIGMA.md](FIGMA.md) | Figma limits, rules, and a table of everything on the canvas |
| `skills/` | Other knowledge skills (slides, mascots, stickers) |
| `journal/` | Implementation journals |

## Rules

1. **Do not invent colors.** Every color has a two-word element name (element + color word, e.g. *Carbon Ink*, symbol C) and lives in the palette skill. To add one, pick an element not yet used, add it to the palette table, bump the palette version and write the CHANGELOG.
2. **Atoms live in two places.** A design atom is done only when it is documented in this repo *and* drawn in Figma, with the repo linking to the Figma node (`?node-id=…`).
3. **Colors in Figma come from variables.** Bind fills and strokes to the variable collection **Qimono Palette**; never type hex into a fill. When a color changes, change the doc and the variable together.
4. **Commit and push to `trunk`** after each meaningful step. Work that is not pushed, or not drawn in Figma, is not done.
5. **Verify, don't assume.** After drawing, take a screenshot. For the blueprint, prove pixel identity with `check_blueprint_svg.py`.

## Figma state (as of 2026-12-29)

File: [Qimono Blueprint Base v2](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2), file key `Ez1s3nFzMPqVRV8l7CP88U`, team "QiMono Team" (Starter plan). Everything is on **Page 1** (`0:1`), laid out left to right:

| Node ID | Name | Type |
|---------|------|------|
| `1:2` | `qimono-blueprint-base` | Frame with the PNG as image fill (x 0) |
| `11:7` | Blueprint atoms | Section (x 1440) |
| `11:12` / `11:17` / `11:23` / `11:29` | `blueprint/paper`, `line-minor`, `line-major`, `line-frame` | Components, 236 × 236 px |
| `12:2` | Blueprint base (SVG) | Section (to the right of the atoms) |
| `12:3` | `qimono-blueprint-base (vector)` | The SVG as 4 vector layers, colors bound |

Variable collection **Qimono Palette** (`VariableCollectionId:11:2`), one mode `Value`:

| Variable | ID | Hex | Code syntax (WEB) |
|----------|----|-----|-------------------|
| `blueprint/Carbon Ink` | `VariableID:11:3` | #1A1A2E | `var(--qimono-carbon-ink)` |
| `blueprint/Lead Slate` | `VariableID:11:4` | #3D4A5C | `var(--qimono-lead-slate)` |
| `blueprint/Titanium Silver` | `VariableID:11:5` | #A0AEC0 | `var(--qimono-titanium-silver)` |
| `core/Neon Magenta` | `VariableID:11:6` | #E65BB2 | `var(--qimono-neon-magenta)` |

IDs can change if someone edits the file: look nodes up by name if an ID is missing, and update this table.

## Open items

- The other 13 core colors are not yet Figma variables; add them as `core/<Name>` in **Qimono Palette** when first needed.
- Pantone matches for Carbon Ink, Lead Slate and Titanium Silver are "not matched yet": they need a Pantone reference, not a guess.
- The Figma frame `1:2` still holds the raster PNG; the vector twin is `12:3`. Decide with the team which one new work should start from.
