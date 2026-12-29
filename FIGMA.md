# Working in Figma

Notes for people, Claude and any other MCP client that draws in Figma for STILo. To connect your agent to Figma first, see [FIGMA-MCP-SETUP.md](FIGMA-MCP-SETUP.md).

## Limit: do not create new Figma files

The Qimono Figma team ("QiMono Team") is on the **Starter** plan. Starter allows only a small number of Figma files ("sheets"), and few pages per file (check Figma's current plan limits before relying on an exact number).

So:

1. **Do not create new Figma files** for STILo work.
2. **Do not add pages** unless a person asks for one.
3. Draw new work on the existing infinite canvas: Page 1 of [Qimono Blueprint Base v2](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=0-1).
4. Put each piece of work in its own **Section**, named after what it shows, placed in empty canvas space to the right of what is already there. Never overlap existing nodes.
5. Reuse the variable collection **Qimono Palette** for colors; do not type hex values into fills.
6. After drawing, add a link to the new section (`?node-id=…`) in the matching STILo document, so the repo and Figma stay in step.

## What is on the canvas

| Node | What it is | Documented in |
|------|------------|---------------|
| [`qimono-blueprint-base`](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=1-2) | Blueprint base layer, raster image | [BLUEPRINT.md](BLUEPRINT.md) |
| [Blueprint atoms](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=11-7) | The four atoms as components | [BLUEPRINT.md](BLUEPRINT.md#atoms) |
| [Blueprint base (SVG)](https://www.figma.com/design/Ez1s3nFzMPqVRV8l7CP88U/Qimono-Blueprint-Base-v2?node-id=12-2) | The base layer as editable vectors, colors bound to Qimono Palette | [BLUEPRINT.md](BLUEPRINT.md) |
