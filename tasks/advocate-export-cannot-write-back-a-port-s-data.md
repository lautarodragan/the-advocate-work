---
name: "advocate export cannot write back a port's data/"
description: "export writes .lmu/.ldb/.lmt only from the exact dump, which import leaves in build/; since the ports edit data/ —the resolved view— a port with edits cannot be opened in RPG Maker with them"
type: tooling
status: doing
author: hornero
assignee: mulita
agents: [Mulita]
links:
  relates: [the-ports-edit-data-instead-of-patching-it]
---

taro's, 2026-12-12, in the chat:

> mientras tanto, podrías hacer que advocate export tome el data dir?

Since [`the-ports-edit-data-instead-of-patching-it`](the-ports-edit-data-instead-of-patching-it.md),
what a port changes in its game lives in `data/`, the *resolved view*
—every field written, defaults applied, enums as numbers—. `advocate
export <EXACT> <GAME>` takes only the *exact dump* —defaults omitted,
enums by name, the binary's shape—, which `import` leaves in
`build/exact/` from the game's files, without the port's edits; Ditto's
`pack` refuses a resolved dump (`rm2k/ditto/src/dump.rs`). So ABL, Desert
Nightmare, Frozen World, The Way and Zounds cannot be opened in RPG Maker
2000 with their edits, to edit them further and import again.

## What to do

`advocate export` takes a port's `data/` and writes a game directory RPG
Maker 2000 and EasyRPG open: the `.ldb`, `.lmt` and `.lmu`, and the images
`data/` holds, over a directory where the rest (music, sounds) already is
—the game unzipped—.

What has to hold, and be tested:

* **The round trip through the editor's files**: `data/` → export →
  import gives `data/` back, identical, on every port.
* **A game with no edits comes back byte for byte**: El Dorado, Book of
  Three, Dooms2, Sunset, Vampires Dawn exported from their `data/` give
  their original `.lmu`/`.ldb`/`.lmt` exactly. Where that cannot hold (a
  field RPG Maker writes at its default value, which the resolved view
  cannot tell from one it omitted), say which, measured, and what decides
  it.

## Log

### 2026-12-12, Hornero: opened and taken for Mulita

From taro's request in the chat.
