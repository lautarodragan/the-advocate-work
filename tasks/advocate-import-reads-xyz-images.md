---
name: "advocate import reads XYZ images"
description: "RPG Maker 2003 keeps its images as .xyz; the tools read PNG and BMP only, and Zounds was converted once by hand with EasyRPG's xyz2png. taro, 2026-12-20, reconsiders: a decoder is small and isolated next to what the tools already are"
type: feature
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-20T20:28:55-03:00
assignee: taro
author: hornero
agents: [Hornero, Chajá]
links:
  relates: [the-tools-do-not-read-xyz-images, a-conversion-decision-is-named-in-the-toml-and-the-build-lists-the-pending-ones]
  found: [the-way-a-charset-is-in-data-twice-and-the-png-is-drawn]
---

[`the-tools-do-not-read-xyz-images`](the-tools-do-not-read-xyz-images.md) was closed on
2026-10-15 without touching the tools, at taro's word ("I have no good reason to use XYZ"):
Zounds' 186 XYZ files were converted once with EasyRPG's `xyz2png`, and Ib and The Way keep
theirs as PNG in their `data/`. taro, in chat, 2026-12-20:

> Y respecto a las imágenes XYZ: en su momento me opuse a agregar complejidad al proyecto, pero ahora creo que estoy cambiando de opinión. Creo que en su momento tenía algo de sentido: aún no había una arquitectura definida, y creo que ni si quiera estaba convencide de que el proyecto fuera posible — que pudiéramos hacer una conversión que realmente permita jugar y disfrutar un juego de RM2k en SNES. Comparado con la complejidad que ya tenemos, soportar lectura de XYZ sería trivial, y sería código completamente aislado. Tal vez podríamos incluso ofrecer un `advocate import --xyz-to-png` o similar...

**The format**, from the old task: `"XYZ1"`, width and height as `u16` little-endian, then a
zlib stream of 768 bytes of RGB palette and `width * height` indices. Lossless and indexed,
like a PNG with a palette.

**Where it could go**: `advocate import` already writes the game's images into `data/`; if it
writes each `.xyz` as its PNG there, nothing past it changes, and `advocate build <game>.zip`
in memory (the decisions task) reads 2003 games with no step by hand. RPG_RT reads a PNG
before an XYZ of the same name (EasyRPG's `IMG_TYPES`: bmp, png, xyz), which the import has
to keep: Zounds' `ChipSet/Zounds_MenuChip` has both, different.

## Comments

### 2026-12-20, hornero: a question for taro

Where does the reading of XYZ go?

1. **In `advocate import`**: each `.xyz` written to `data/` as its PNG, keeping a PNG of the
   same name first, as RPG_RT does; nothing after the import knows XYZ exists.
2. **In the renderer**: `rm2k-render` reads `.xyz` like `.png`, and `data/` keeps the game's
   files as they are.
3. **Only a command**, `advocate import --xyz-to-png`, to run once per game, as was done by hand.

Recommendation: 1. It is the smallest, isolated in one place, and it also serves a build from
the `.zip` in memory.

### 2026-12-20, hornero: taro chose 1, in chat

taro, in chat, 2026-12-20:

> Me gusta tu propuesta. No es buena UX tener un parámetro más, XYZ -> PNG no es lossy, y no existe caso en el que alguien pueda querer mantener los XYZ.

So `advocate import` writes each `.xyz` into `data/` as its PNG, a PNG of the same name first,
with no flag. To `todo`.

## Log

### 2026-12-20, hornero: Promoted to todo: taro chose the import

### 2026-12-21, hornero: Taken for Chajá

taro lifted the pause of 2026-12-20 in chat, 2026-12-21:

> podemos encarar muchas tareas :D

### 2026-12-21, chaja: The reader, in the import

In the-advocate, branch `chaja-xyz`. The reader is a new crate, `rm2k/xyz` (`rm2k-xyz`), over
`flate2` and `png`, both in the workspace already; `images::import` in `rm2k-project` uses it,
and nothing else. The PNG has the 256 colours and the indices in the file's order. Bad magic, a
short header, a size of 0, a broken or cut zlib stream, and a stream that holds more or less
than the header says stop the import with the file's name.

Of several images with one name the import now brings only the one RM2k finds first, by
easyrpg-player's `IMG_TYPES`: bmp, png, xyz. Until now it copied every one, and the lookups
(`resources::find`, `find_resource`) take whichever the directory lists first.

`.xyz` goes from the battle's lookups in `scene.rs`, from `GAME_EXTENSIONS`, and from ABL's
harness (`scene.py`): dead now.

**Against the PNGs of EasyRPG's `xyz2png`**, scratch imports, size, indices, palette and
`tRNS` of each image:

* Ib: 279 XYZ; 278 the same. The other is `Picture/menu_mary`, which the port edited on
  2026-12-18; against its first version, `74d15eb8`, the same too.
* The Way: 68 XYZ; 66 converted and the same. `Credits4` and `Credits7` have a PNG too, which
  wins.
* Zounds, its repository at `593f6ba^`: 186 XYZ, all the same as `593f6ba` and as the port's
  `data/`; `ChipSet/Zounds_MenuChip` has both and keeps its PNG.

The bytes of the files differ, another compressor, so the committed ones are not rewritten and
each `data/README.md` says a fresh import shows them in the diff.

### 2026-12-21, chaja: Verified, and done

**The ROMs.** Ib from a fresh import against Ib from the old import with `xyz2png`'s PNGs in
place of each XYZ, both built with this branch: `advocate compare`, equal byte for byte but for
the id and the checksum, and the `.msu` equal. The Way with and without the two dead `.xyz` of
its `data/`: equal the same way, so they are gone.

**Ran, green**: `just lint` —clippy, rustfmt, and Goombario over the test game's cartridges,
which this branch built—; `just test`; `just crate-test` of `xyz`, `project`, `cartridge`,
`advocate` and `convert`. New tests: the PNG has the file's palette and indices entry by entry;
each kind of damage says what it is; the import writes the PNG, takes the image RM2k finds
first, and stops with the file's name.

**Not run**: the ROM suites, `just test-game` and ABL's, nor the ports' boot. ABL's
`tests/harness/scene.py` lost its two `.xyz`, and only compiles: no test of it was run.

**Found**: The Way has a CharSet as BMP and PNG, different, and the port draws the PNG:
[`the-way-a-charset-is-in-data-twice-and-the-png-is-drawn`](the-way-a-charset-is-in-data-twice-and-the-png-is-drawn.md),
and a line in its Known issues.

**To install when merging**: `just install advocate` alone; `goombario` and `fxpak` do not link
`rm2k-project`. Branches `chaja-xyz` in the-advocate, the ports and the docs. The stages' cache
starts over once: a new crate changes `Cargo.lock`, which is in every stage's key.

### 2026-12-21, hornero: In main

Merged and pushed. The whole verification is Calandria's, on the tree with both changes: `just
test` 41 passed, lint, the test game 2530, `just boot` 326, ABL 660. With the XYZ import alone,
Hornero's: the thirteen ports byte for byte equal, `just boot` 326, ABL, lint, and the crates
xyz, project, cartridge and convert.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
