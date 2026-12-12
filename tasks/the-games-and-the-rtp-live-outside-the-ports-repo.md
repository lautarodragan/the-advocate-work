---
name: "The games and the RTP live outside the ports repo"
description: "Each port's original .zip and Don Miguel's RTP are read from this machine's ~/juegos and ~/assets; taro: commit them to the-advocate-ports, so a fresh clone builds and a CI can"
type: tooling
status: doing
assignee: chaja
author: hornero
agents: [Chajá]
---

taro, on 2026-12-12:

> Estoy pensando en que subamos los .zip de los juegos al repo. Aunque no sé si pesan demasiado. Creo que el límite es 50mb por archivo.

and, after the numbers:

> Dale! Y encolala, o lanzala en paralelo.

Measured that day: the nine games' `.zip` weigh some 137 MB together
—Vampires Dawn's 67.6 MB, past GitHub's 50 MB warning and under its
100 MB refusal; the rest under 28 MB— against a ports `.git` of 95 MB;
`rtp.zip` 11.4 MB. Plain git, not LFS: LFS's free transfer would go in
clones. The ports repo is private, and stays so with the games inside.

What to do:

- Each game's `.zip` into its port's directory, and the RTP once at the
  root of the ports; `GAME_DIR` and `RTP_DIR` default to them (each
  `justfile`, `machine.just`), still overridable. Same bytes as in
  `~/juegos` and `~/assets` (sha256 in the commit message).
- Whatever else a build reads from outside the repo is listed, measured
  and left as it is, with a line on each in the task: the SoundFont, the
  MSU-1 replacements, `easyrpg-rtp`, anything else. Committing those is
  not part of this; what a CI for the ports would need from them is
  written as a draft with taro's question if it is theirs to decide.
- Every port's ROMs byte for byte equal before and after (`advocate
  compare`), and `just boot` and ABL's `just tests` green.
- AGENTS.md (this repo) and the book where they say where the games are;
  `~/juegos` stays for Wine and as the source of truth until this lands.

## Log

### 2026-12-12, Hornero: opened and taken for Chajá

Taken for Chajá, from the-advocate 4023d3b1, ports 83498637, docs 116c797 (the merge of Mulita's export, its chain still running).
