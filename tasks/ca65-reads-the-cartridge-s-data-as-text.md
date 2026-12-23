---
name: "ca65 reads the cartridge's data as text"
description: "The converter writes the ROM's data into `mapdata.inc` as `.byte $xx,…` lines —33 MB of text for 7.3 MB of bytes in Vampires Dawn—, and `ca65`, which runs alone at the end of the build, spends about 33 of its 43 s parsing them; the same bytes through `.incbin` take a tenth of a second"
type: optimization
game: vampires-dawn
status: done
status-changed: 2026-12-06T00:30:33-03:00
created: 2026-12-04T11:04:30-03:00
assignee: taro
author: carpintero
agents: [Carpintero]
links:
  found-in: [where-a-cold-build-spends-its-time]
  relates: [a-field-level-map-of-the-rom-s-data]
---

Measured by Carpintero on 2026-12-04, doing
[`where-a-cold-build-spends-its-time`](where-a-cold-build-spends-its-time.md),
on the-advocate `0b9a27d1` and the ports `300d21d1`.

**What is seen**: after the converter, `ca65` assembles the cartridge
(`rm2k-snes/cartridge/src/assemble.rs:374`) on one core: 43 s in a cold
build of Vampires Dawn on an idle machine. Its object is cached by the
content of what it reads, so a build whose `mapdata.inc` did not change
skips it; a cold one, or one where any map changed, does not.

Vampires Dawn's `mapdata.inc` is 574,031 lines and 39 MB; 464,306 of
the lines are literal bytes (`.byte $01,$01,…`, written by
`rm2k-snes/mapdata/`), 33.5 MB of text for 7,267,899 bytes.

**Measured**: those lines alone, as one `.s`, take `ca65` 33.2 s; the
same bytes as one `.incbin`, 0.09 s. That was while the machine was in
use (one or two cores busy, on a laptop), so the clean number is
somewhat lower; the ratio is the point.

**What it would take**: the blocks with no label inside them written as
binary files beside `mapdata.inc` and included with `.incbin`. The bank
packing (`banks::resolve`) and the ROM-data parsers
(`asm::numeric_bytes`) read the text today and count a piece's bytes
from it, so they would have to read the binary too.

## Comments

### 2026-12-06, Hornero: a question for taro

Hurón measured it on 2026-12-05: ca65 takes 4.4 s on Vampires Dawn's
build, against 47–50 s with the data as text, and the ROMs are the same.
What holds it back: the book's decision "The binary emitter ships with a
sourcemap" (yours, September) says that the day the data goes as
`.incbin` it ships with a map from each offset of the `.bin` to the field
it is —"born with the emitter or not at all"—, and this went without it.
Carpintero left that reading for Hornero to judge and nobody answered.

What the map gives: a red test or a pointer read from RAM says which piece
of data it is, instead of the `.inc`'s comments, which `.incbin` lost.

Options:
1. **Add the sourcemap now**, as a task of its own: the `Inc` writers
   already know at which offset they write each field, so it is still
   "with the emitter", only late; this one closes.
2. **Change the decision**: binary without the map, the comments lost.
3. **Undo the binary**: back to 50 s of ca65 per cold build.

Recommendation: 1. The reasons of the decision still hold, the writers
were made one place for every table, and the speed-up stays.

### 2026-12-06, taro: the three proposals

In the chat, on 2026-12-06, to Hornero's proposals (close this, rewrite
the decision as where a map by field would be born, the map to wishlist
as its own task):

> Oki. Vamos con tus 3 propuestas. Creo sí prefiero dejar esto en
> wishlist, solo para no olvidarlo, por si algún día lo queremos.

### 2026-12-06, Hornero: the three, done

Done as taro asked, on 2026-12-06 (`85432f1f`): this task closed, the book decision rewritten as where a map by field would be born (`src/decisions/the-binary-emitter-ships-with-a-sourcemap.md`, now "A map of the data by field is born where the tables are written"), and the map itself kept as wishlist in [`a-field-level-map-of-the-rom-s-data`](a-field-level-map-of-the-rom-s-data.md).

## Log

### 2026-12-04, Hornero: promoted to `todo`

Promoted by Hornero when merging: measured (the ratio, if not the clean
seconds), the bytes are the same, and the ROM must come out byte for
byte the same.

### 2026-12-04, Hornero: taken for Carpintero

At taro's request, to shorten the build further.

### 2026-12-04, Carpintero: the approach, and a prototype

On the-advocate `28a430d7` and the ports `300d21d1`, branch
`carpintero-incbin` in both.

**A prototype first**, over the `mapdata.inc` main's tools had left in
Vampires Dawn's `build/release/` —already packed—: every run of literal
`.byte $xx,…` lines turned into one `.incbin "mapdata.bin", start,
count`, by a throwaway script, and `ca65` + `ld65` run on both by hand.
The ROM came out byte for byte the same, and the two together went from
55.4 s to 6.8 s, with the machine in use. 10,903 runs hold the 7,258,497
bytes; the `.inc` goes from 39 MB to 6.2 MB, `ca65`'s object from 68 MB
to 22 MB and the `.dbg` from 63 MB to 20 MB —the data lines' `line` and
`span` records, 450,000 of them, are what goes—.

What `ca65` does with an `.incbin`, read in its source (`DoIncBin` in
`pseudo.c`): it opens the name **from where it runs first**, and only
then next to the file that names it; and it adds the file to its table
on every `.incbin`, which `ld65` merges into one `file` record of the
`.dbg` with one `mod` per use.

**Where the conversion goes**: in the emission, once, on the whole text
(`binary` in rm2k-snes-mapdata's `asm.rs`, called by `stage::emit`),
and not in `placed` as it writes each block. The blocks travel as text
through every domain —shared by `Materials` by their text, carried in
lists and joined—, so the offset in the binary is
only known where the text is final; writing bytes from `placed` would
mean carrying the binary through some 120 call sites. Each `.incbin`
carries its start and its count, so the packing counts and splits a
piece from the line and never opens the file, except for a piece that
goes to the `.msu`, whose bytes it has to write there.

### 2026-12-04, Carpintero: in the assembling, for every generated file

The first cold build of Vampires Dawn with the emission's conversion
gave the same ROM, and `ca65` went from 56.9 s to 15.9 s, not to the
prototype's few seconds. The `.inc` was 15.4 MB, not 6.2: **a third of
the literal bytes were the music's**, `musicdata.inc` —the SPC driver,
the samples, the song streams—, which the packing moves into
`mapdata.inc`'s banks, so the prototype, run on the packed file, had
converted them too. The 33.5 MB this task measured were both files'.

So the conversion moved to the assembling, before the packing, over
every generated file: `incbin.rs` in rm2k-snes-cartridge, each `.inc`
into a `.bin` of its name beside it —`mapdata.bin`, `musicdata.bin`—.
One place for both writers, and the stages' answers stay as they were.
It rewrites a file only when it took something from it, so running it
twice changes nothing and a file it already took from keeps its date,
which `ca65` writes into the `.dbg`. The emission's version is gone with
it.

**A run of up to four bytes stays text**: `ca65` gives an `.incbin`'s
span no type in the `.dbg`, where a `.byte`'s has one, and Mesen2 takes
an untyped span of up to four bytes for an instruction (`BuildCdlData`
in its `DbgImporter.cs`, in `~/ref/mesen2`). 89 such runs in Vampires
Dawn, 229 bytes.

### 2026-12-04, Carpintero: measured, Vampires Dawn cold

Each side with its tools installed from its own worktree —main's
`28a430d7` and this branch— and an empty cache of its own, one after
the other, `just build` in `vampires-dawn/` of a ports worktree at
`300d21d1`. The machine was shared with other agents' builds, so the
wall moves with them; `ca65`'s phase, on one core, much less.

| | wall | `ca65` | bank packing | `ld65` | load at start, end |
|---|---|---|---|---|---|
| main | 9 min 23 s (564.8 s) | 51.4 s | 1.3 s | 1.2 s | 38, 27 |
| main, an earlier run | 10 min 48 s | 56.9 s | 1.4 s | 1.2 s | 9, 25 |
| this branch | 8 min 30 s (511.3 s) | 4.9 s | 0.4 s | 0.4 s | 6, 61 |

The bank packing's 0.4 s includes taking the bytes out of the text,
and then packs files a sixth of the size they were.
The ROM and the `.msu` are the same, byte for byte, in the three runs:
`vampires-dawn.sfc` sha256 `c84b0160…`, `.msu` `02455671…`.

What the cartridge's directory has after it: `mapdata.inc` 6.2 MB and
`mapdata.bin` 12.3 MB, `musicdata.inc` 4 KB and `musicdata.bin` 2.0 MB
—the `.bin`s hold what goes to the `.msu` too, 7.1 MB in this game,
which the packing reads from them—; the `.dbg` goes from 63 MB to
20 MB.

**The `.dbg`**: every line of the 150 runtime files and the bytecodes'
`.inc`s maps to the same spans in both, and the 21,716 symbols are the
same with the same values (a throwaway script over both `.dbg`s, by
file name and line). What goes is `mapdata.inc`'s data lines —572,033
line records become 122,633—, which never reached a debugger: the
`.inc` is not delivered beside the ROM. `mapdata.bin` and
`musicdata.bin` show as one `file` record each, with no lines, which
Mesen2 does not try to load (it loads only files that lines name:
`LoadFileData` in its `DbgImporter.cs`).

### 2026-12-04, Carpintero: every cartridge the same, byte for byte

The same two sides, each with its own cache, one after the other: the
ports' root `just build` —the seven games but ABL—, ABL's `just build
--without-tracks` —its only cartridge, `release`— and the test game's
`build` —its ten cartridges, `release` and the nine under `tests/`,
with `SOUNDFONT` FluidR3—. The sha256 of every `.sfc` and `.msu` is
the same on both sides: 8 ports' 16 files, Vampires Dawn's 2 (above),
the test game's 20. Throwaway script: `build-rest.sh` in
`~/scratch/carpintero/incbin/`, which hashes them into `runs/<side>/`.

`ca65` after, as each `converter.log` says it: ABL 2.9 s (38.9 s
before), Book of Three 2.6 s, Desert Nightmare 7.7 s, Dooms2 2.0 s, El
Dorado 2.1 s, Frozen World 2.2 s, Zounds 14.3 s, Sunset 22.0 s; the
seven built at once, so those are the CPU they shared —Sunset's, run
alone by hand afterwards, takes 1.4 s—.

### 2026-12-04, Carpintero: against "the binary emitter ships with a sourcemap"

The book has a decision of taro's, [the binary emitter ships with a
sourcemap](https://github.com/lautarodragan/the-advocate-docs/blob/main/src/decisions/the-binary-emitter-ships-with-a-sourcemap.md):
"the day the converter emits the data in binary —`.incbin` instead of
`.byte` and `.word` in the `.inc`— it ships with a sourcemap", from an
offset in the `.bin` to which field of what it is. How I read it for
this change, for Hornero to judge: it is about a serializer that writes
the records —events, pages, tables— as bytes, whose comments in the
`.inc` would be lost. What goes to the `.bin` here are only the runs of
literal `$xx` lines, which carried no comment —a line with one stays
text—; the converter still writes text, and every block keeps its label
in the `.inc`, right above the `.incbin` that gives its start and count
in the `.bin`. So the map from an offset in the `.bin` to the block it
belongs to is the `.inc` itself, and the `.sym` still gives each label's
address. Nothing that said which field a byte is was there before, and
nothing of what was is lost. If taro reads the decision as covering this
too, a `mapdata.bin.map` —offset, count, label, from the same pass— is
a few lines in `incbin::binary`.

### 2026-12-04, Carpintero: done, to testing

Branches `carpintero-incbin` in the-advocate (one commit, `b472618c`,
on `28a430d7`) and in the book; the ports are untouched. **When
merging: `just install advocate`** —only the cartridge library
changed—.

The new tests: in rm2k-snes-cartridge, `incbin.rs`'s own five, six in
`tests/banks.rs` (an `.incbin`'s size, split at a bank's end and across
banks, its bytes to the `.msu`, read beside its file) and three in
`tests/assemble.rs`: `the_object_key_reads_what_the_incbins_include` and
`refuses_an_incbin_that_ca65_would_find_in_the_root`, both red against
main's `assemble.rs` before the change, and
`the_data_goes_to_a_binary_and_the_rom_is_the_same`, which assembles the
same data from text and through `.incbin`, split across banks and
between two files, and compares the ROMs.

Run with this branch's tools, all green:

* the crate tests of rm2k-snes-cartridge, -mapdata and -convert;
  `just lint-rust`; `just test` (31 passed).
* `just test-game` with `SOUNDFONT` FluidR3: 1559 passed, 52 skipped,
  1 xfailed. Goombario's counts over the ten cartridges, the same as
  main's.
* ABL's `just tests`: 666 passed, 2 skipped. `abl.sfc` sha256
  `3c0b2e76…`, the same as main's tools build.
* The ports' `just build` and `just boot`: 232 passed.
* No golden moved; both worktrees clean after the suites.

What no suite covers: an `.incbin` piece that goes to the `.msu` is
covered only by the unit test and by Vampires Dawn's build compared by
hand (its `.msu` equal); the tests read no `.dbg` in Mesen2 —the
`.dbg`'s runtime lines were compared by script, not loaded in the
emulator—.

**2026-12-06, taro**: declared done. The `.incbin` lost nothing the decision protected; the decision is rewritten in the book and the map by field is `a-field-level-map-of-the-rom-s-data`, wishlist.
