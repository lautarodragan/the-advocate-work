---
name: "The games and the RTP live outside the ports repo"
description: "Each port's original .zip and Don Miguel's RTP are read from this machine's ~/juegos and ~/assets; taro: commit them to the-advocate-ports, so a fresh clone builds and a CI can"
type: tooling
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-12T19:25:08-03:00
assignee: taro
author: hornero
agents: [Chajá]
links:
  relates: [abl-s-gaden-is-a-rip-and-the-soundfont-lives-outside-the-repo]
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

### 2026-12-12, Chajá: started: worktrees and the builds from before

Worktrees `~/scratch/chaja/games/{ports,docs}`, branches `chaja-games`,
from ports 83498637 and docs 116c797; the-advocate not touched, global
tools. Every port built at 83498637 (root `just build` and ABL's) as the
"before" side of `advocate compare`.

Zounds is not a `.zip`: its `GAME_DIR` is `games / "zounds"`, a clone of
taro's own repository (269 MB on disk, with a `.git`), as its README says.
It stays as it is, read from `games`; only the nine `.zip` ports and the
RTP move.

### 2026-12-12, Chajá: the zips in, and what is still read from outside

Ports, branch `chaja-games`: one commit with the nine `.zip` beside each
port's `justfile` and `rtp.zip` at the root, their sha256 in the message,
equal to `~/juegos` and `~/assets`; another pointing `GAME_DIR`
(`justfile_directory() / "<port>.zip"`) and `RTP_DIR`
(`source_directory() / "rtp.zip"`, in `machine.just`) at them, the
variables still winning. `games` stays only for Zounds. READMEs of the
root and of each port, and ABL's `harness/resources.py` comment, updated.
Book (`chaja-games`): `ports/README.md`, `ports/abl/README.md`,
`ports/abl/rtp.md`, `reference/rpgmaker/rtp.md`. AGENTS.md here.

#### What a build or a test still reads from outside the repo

Measured 2026-12-12, sizes on disk, licenses as found:

* **The SoundFont**, `SOUNDFONT`: `~/assets/soundfonts/Microsoft GS
  Wavetable Synth.sf2`, 3.1 MB. Microsoft's, not free (the book's
  research on the test game says so); its samples go into every cartridge,
  and every port's audio goldens were taken with it. The rest of
  `soundfonts/` (dozens, up to 1 GB) is not read by any build.
* **ABL's MSU-1 replacements**, `msu_replacements` in `machine.just`, no
  variable: `~/assets/msu/`, one file, `Gaden.mp3`, 5.7 MB. Its tags:
  "At the End of the Deep World", Albert Odyssey: Legend of Eldean, Naoki
  Kodaka, © Sunsoft 1996: a soundtrack rip, not ours. Only ABL's build,
  which always renders its tracks; `msu-retired/` is not read.
* **Zounds' game**, `games / "zounds"`: `~/juegos/zounds`, a clone of
  `lautarodragan/zounds` (269 MB, 199 MB of it `.git`); taro's own game,
  no license file in the clone; with `EasyRPG-RTP/` inside it.
* **`easyrpg-rtp`** (10.6 MB zip, 13 MB unzipped, CC BY 4.0), **`rtpe/`**
  (28 MB) and **`mutopia-vivaldi/`** (1.5 MB): no build or test of the
  ports reads them (grep over the ports' recipes and Python).
* **The libretro cores**: `/usr/lib/libretro/snes9x_libretro.so` and
  `bsnes_libretro.so`, Arch's `libretro-snes9x` 1:20260816 and
  `libretro-bsnes` 1:20260812 (pacman: snes9x "GPL-2.0-or-later LGPL-2.1-only LicenseRef-custom", bsnes "GPL-3.0-only");
  their paths written in several of ABL's tests. `AUDIT_CORE` and
  `MESEN2_CORE` in `/usr/local/lib/libretro/`, built by ABL's recipes;
  only one test uses the audit core, and it skips without it.
* **The tools**, from the PATH: `advocate` and the harness it installs,
  `ca65`/`ld65` (cc65, zlib license); `just`, pytest, pytest-xdist.
* **The cache**, `CACHE`, `~/.cache/advocate`: an optimisation, rebuilt
  if missing.

What a CI for the ports would need of this, and taro's question about the
SoundFont and the replacement, in the draft
[a-ci-for-the-ports](a-ci-for-the-ports.md).

### 2026-12-12, Chajá: every port's ROMs equal before and after

Before: every port built at 83498637 (root `just build`, ABL's `just
build`). After: the same, with `--force`, at the second ports commit;
`build/advocate.json` shows `game_dir` and `rtp_dir` given as the repo's
`.zip` (Zounds' still `~/juegos/zounds`). `advocate compare` on each of
the ten ports' `release` —`.sfc` and `.msu`—: all "equal byte for byte but
for the id … and the header's checksum", the `.msu` equal up to its tail.
Log in `~/scratch/chaja/games/compare.log`. Only `release` is built by
`just build`, in every port, ABL's included.

### 2026-12-12, Chajá: suites green; to testing

On ports `b89b3470` (branch `chaja-games`, main has not moved since
83498637), global tools (the-advocate 4023d3b1): root `just boot` 262
passed; ABL's `just tests` 659 passed, 2 skipped. `abl.sfc` sha256
a413ef09…, build `4023d3b1 / b89b3470`. Book `chaja-games` one commit;
nothing to install when merging (no tool touched).

Not covered: Zounds still needs `~/juegos/zounds`; a fresh clone still
needs the SoundFont and ABL's `Gaden.mp3` —the draft
[a-ci-for-the-ports](a-ci-for-the-ports.md) asks taro—. No build from a
clean clone elsewhere was tried: the builds ran in this machine's
worktree, with this machine's SoundFont and cache. When pushing,
GitHub will warn about `vampires-dawn.zip` (67.6 MB, over 50 MB).

### 2026-12-12, Hornero: merged and verified

Merged: ports 02552389, docs ef5f488. Verified on the merged tree (with El Dorado's maps 2 and 3 from main): the ports' just build, just boot (262), ABL's just tests (659, 2 skipped); build/advocate.json reads abl/abl.zip and rtp.zip from the repo. GitHub warned on vampires-dawn.zip (64.5 MB), and took it.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
