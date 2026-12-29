---
name: qimono-palette
description: "Qimono official color palette with two-word element names (Oxygen Blue, Neon Magenta, etc.). Use when applying brand colors, generating design assets, creating FUNDAMENTO or other Qimono mascots, or referencing hex/RGB/Pantone values."
type: knowledge
lifecycle: active
---

# Qimono Palette — Two-Word Element Edition (004)

Official Qimono color system. Every color has a two-word name (element + descriptive color) for instant orientation, the same way car paints are named “piano black” or “ocean blue.”

Animals = projects. Two-word elements = colors.

Source: QIMONO COLOR SYSTEM chart + product logos (Document 003), plus the Blueprint Set taken from the blueprint base layer (Document 004). See CHANGELOG.md.

## Core Palette

| Role | Name | Symbol | Hex | RGB | Pantone (approx.) |
|------|------|--------|-----|-----|-------------------|
| Background | Krypton Void | Kr | #2B0642 | 43, 6, 66 | Pantone 269 C |
| Surface | Xenon Navy | Xe | #202B44 | 32, 43, 68 | Pantone 2767 C |
| Primary | Oxygen Blue | O | #477AC8 | 71, 122, 200 | Pantone 2727 C / 279 C |
| Secondary | Iodine Violet | I | #8F95CE | 143, 149, 206 | Pantone 2716 C |
| Accent | Neon Magenta | Ne | #E65BB2 | 230, 91, 178 | Pantone 239 C / Rhodamine Red C |
| Success | Nitrogen Sky | N | #71B8F4 | 113, 184, 244 | Pantone 292 C |
| Warning | Sulfur Orange | S | #F0A15A | 240, 161, 90 | Pantone 714 C / 715 C |
| Warm Highlight | Sodium Amber | Na | #FBAD78 | 251, 173, 120 | Pantone 1555 C / 148 C |
| Danger | Bromine Rose | Br | #CB9CA6 | 203, 156, 166 | Pantone 694 C |
| Glass | Silicon Glass | Si | #BCB8E9 | 188, 184, 233 | Pantone 2706 C |
| Highlight | Argon Glow | Ar | #D4D0F5 | 212, 208, 245 | Pantone 2705 C |
| Soft Warm | Calcium Peach | Ca | #F7CFBE | 247, 207, 190 | Pantone 196 C / 489 C |
| Text | Platinum Frost | Pt | #E8EEF7 | 232, 238, 247 | Pantone 656 C / Cool Gray 1 C |
| Frost | Helium White | He | #F5F8FC | 245, 248, 252 | Pantone Cool Gray 1 C |

## Blueprint Set

Colors of the blueprint base layer (`assets/blueprint/qimono-blueprint-base.png`): technical drawing paper, grid lines and frame. Added in 004. Their element names follow the same rule: an element whose look matches the color, plus the color word.

| Role | Name | Symbol | Hex | RGB | Pantone (approx.) |
|------|------|--------|-----|-----|-------------------|
| Blueprint paper | Carbon Ink | C | #1A1A2E | 26, 26, 46 | not matched yet |
| Minor grid line (1 px, every 2 mm) | Lead Slate | Pb | #3D4A5C | 61, 74, 92 | not matched yet |
| Major grid line (2 px, every 1 cm) | Titanium Silver | Ti | #A0AEC0 | 160, 174, 192 | not matched yet |
| Frame line (3 px) | Neon Magenta | Ne | #E65BB2 | 230, 91, 178 | Core Palette, unchanged |

Contrast on Carbon Ink #1A1A2E (WCAG; 4.5 : 1 is the minimum for body text):

| Color | Ratio | Use |
|-------|-------|-----|
| Lead Slate #3D4A5C | 1.9 : 1 | Lines and dividers only, never text |
| Titanium Silver #A0AEC0 | 7.6 : 1 | Lines; also safe for body text on blueprint |
| Neon Magenta #E65BB2 | 5.3 : 1 | Frame, markers, highlighted text |

The four blueprint atoms built from these colors are documented in [BLUEPRINT.md](../../BLUEPRINT.md) and sampled in Figma: [Blueprint atoms](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=11-7) (variable collection **Qimono Palette**).

## Recommended Core Set for FUNDAMENTO

| Name | Hex | Use |
|------|-----|-----|
| Krypton Void | #2B0642 | Cosmic void |
| Oxygen Blue | #477AC8 | Shell geometry + central Q + Earth |
| Neon Magenta | #E65BB2 | Secondary Qs + energy |
| Sodium Amber | #FBAD78 | Engravings + ceremonial gold |
| Silicon Glass | #BCB8E9 | Glass reflections on shell |
| Platinum Frost | #E8EEF7 | FUNDAMENTO + BY QIMONO |

## Usage Rules

1. Always use the two-word name + exact hex for brand consistency.
2. Names are internal shared language (not registered trademarks).
3. Silicon Glass and Argon Glow are decoupled for future materials / glassmorphism work.
4. Platinum Frost and Helium White are decoupled for high-contrast frost glass treatments.
5. Bromine Rose is for error states only — avoid on mascots.
6. For product logos (FIDI, TORCXO, PROXORA style): lean on Neon Magenta + Sodium Amber on Krypton Void.
7. For FUNDAMENTO: use the core set above for a more architectural / foundational feel.
8. Use the Blueprint Set only on blueprint / technical-drawing surfaces. Carbon Ink does not replace Krypton Void or Xenon Navy as a general background.
9. Lead Slate is too dark for text on Carbon Ink (1.9 : 1); use it for lines only.

## Gradients (from Color System)

- Quantum: #477AC8 → #8F95CE → #E65BB2 (Oxygen Blue → Iodine Violet → Neon Magenta)
- Sunset: #E65BB2 → #FBAD78 → #F7CFBE (Neon Magenta → Sodium Amber → Calcium Peach)
- Aurora: #71B8F4 → #BCB8E9 → #E65BB2 (Nitrogen Sky → Silicon Glass → Neon Magenta)
- Deep Space: #2B0642 → #202B44 → #477AC8 (Krypton Void → Xenon Navy → Oxygen Blue)

## When Applying

- Always state the two-word name + hex (e.g. “use Oxygen Blue #477AC8 on Krypton Void #2B0642”).
- For onboarding materials, present the 17 two-word names (14 core + 3 blueprint) as a reference card.
- Preserve the original Color System hexes; do not invent new primary brand colors.
