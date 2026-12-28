# MARKO

**The brand of Qimono (TM): how it looks (STILo) and how it tells stories (RAKONTU).**

> The artwork is on its way: [QIM-49](https://linear.app/qimono-workspace/issue/QIM-49) adds `assets/marko-mascots.png`.

The chameleon paints the palette onto a phone screen while the parrot, perched on its easel, narrates a storyboard film strip; the chameleon curls its tail around the strip.

A MARKO group of Qimono (TM): one Linear initiative, one monorepo, one wiki.

- **Linear initiative:** [MARKO](https://linear.app/qimono-workspace/initiative/marko-f2ea25e567bf)
- **Rules:** [FUNDAMENTO](https://github.com/qimono-repos/fundamento)

## What lives here

| Folder | Member | What it is | Mascot | Linear project |
|---|---|---|---|---|
| [`stilo/`](stilo/) | STILo | design system and UX/UI guidelines: palette, materials, mascots | Chameleon | [STILo](https://linear.app/qimono-workspace/project/stilo-67c75015ba31) |
| [`rakontu/`](rakontu/) | RAKONTU | command-line tool that turns a video into a storyboard | Parrot (proposed) | [RAKONTU](https://linear.app/qimono-workspace/project/rakontu-f51ef67094bf) |

Each member keeps its own README, `AGENTS.md` and `wiki/` in its folder. Their
full Git history came along: `git log -- <folder>` shows it.

## The name

**MARKO** is Esperanto for *mark* or *brand*. The wink is the (TM) we write
after every Qimono.

## The mascots

- **Chameleon** (STILo): the adapter, with faceted color skin.
- **Parrot** (RAKONTU): the storyteller. Proposed on 2026-12-21; confirm it in STILo.

FUNDAMENTO (the tortoise) stays its own repository: it uses SHA-256 Git objects and holds knowledge, not code.

## How this repository works

- **One monorepo per group.** No submodules, no subtrees: every member is a
  plain folder with its history merged in.
- **Agents start at** [AGENTS.md](AGENTS.md), then the [wiki](wiki/index.md).
- **Work is tracked in Linear**, never in a file (FUNDAMENTO P13). Put the
  issue key in the branch name (`qim-12-short-title`) and `Fixes QIM-12` in the
  pull request.
- **Anti-web** (FUNDAMENTO P8): every product here ships on a
  non-conventional screen, mobile first.

## Licence

Each member keeps the licence in its folder. New Qimono (TM) code and documents:
AGPL-3.0-or-later.
