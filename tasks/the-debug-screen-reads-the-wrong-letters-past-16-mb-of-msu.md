---
name: "The debug screen reads the wrong letters, and may hang, when the .msu's pieces pass 16 MB"
description: "Its blocks of letters are found in units of 256 bytes added to a piece's unit, which is 512 once the region passes 16 MB: Unterwegs in Düsterburg's screen shows broken letters and then goes black, with the music cut"
type: bug
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-26T03:40:32-03:00
created: 2026-12-25T23:39:30-03:00
author: hornero
assignee: taro
agents: [Cardón]
---

taro, 2026-12-25, in chat, on the build `7efd9a08a` / `2840877f`:

> encontré un bug en el debug menu. capturas en bug-reports-etc/uid/debug-menu/ (corré dedup primero). creo que crashea el juego. la música deja de sonar cuando la pantalla queda negra. imagino que está relacionado con la cantidad infinita de switches que tiene este juego, porque nunca me había pasado.
>
> si querés probarlo: lo único que hice fue pasar a la siguiente página, apretando →.

![Broken digits on the pages of 301 and 401, and the frame the screen goes black on, at 701](images/the-debug-screen-reads-the-wrong-letters-past-16-mb-of-msu/frames.png)

In the frames: from the page of 1 on, right, right…; at 301 some digits are broken and stay so until 501; past 701 the picture is cut
halfway down a frame, and is black from there.

**Why, by reading the code; not reproduced yet**: `pages` and the maps' records in rm2k-snes-screens' `debug_screen.rs` write where each range's block is
as units of `UNIT`, 256 bytes, from the piece's start, and `block_load` in `runtime/debug_screen.s` adds that to the piece's own unit, from `dbg_pages`.
The piece's unit is `256 << MSU_SPILL_SHIFT`, and since the poses went to the `.msu` this game's is the first cartridge with a shift, 1. So the sum is another
place of the file. The first word there is taken as how many letters the block has, and `block_take` gives twice it to a DMA into WRAM with no limit: a big
one goes round the WRAM, which would be the hang.

**It is not the number of switches**, and no other port has it: none passes 16 MB.

**No test covers a region past 16 MB**, as `test_every_branch_is_assembled.py` lists (`PAST_16_MB`).

## Log

### 2026-12-25, Cardón: reproduced, frame by frame

On the build taro played, in snes9x: START, down twice to the range of 21, and right. The digits break at 301, and after 701 the picture is black, as in the frames.
With the range of 1 it hangs at 201 already: which page depends on what the wrong place of the file has. The explanation above holds for the letters: at 301 the
screen takes 49344 for the number of letters of a block of 130, and at 801, where it goes black, 28784 instead of 72. For the hang, see the entry of the fix.

Another one found by reading `block_take`: with no slot of the cache left it asked for a DMA of 0 bytes, which is 64 KB. Fixed too.

### 2026-12-26, Cardón: fixed, with a test past 16 MB

The explanation holds for both, and they are two things:

* **The letters**: what is inside a piece was added to its unit. Now the seek takes them apart and adds the inner one after the doubling, for any shift;
  the maps' records too. On the runtime's side, since the converter does not know the unit when it writes them. Nothing else adds an offset in 256s to
  a unit: `decompress.s`, the faces, the samples, the big pictures and the poses seek whole pieces, or go on from where the port was.
* **The hang**: the DMA of what the cache has no slot for, twice the count less the slots, in sixteen bits. Checked apart: with the DMA
  bounded and the address still wrong, the 54 pages of Düsterburg are walked without hanging, letters broken. A block that does not fit is now not read.

**The test**: `--msu-past-16-mb` puts 16 MB of zeros before the pieces of a cartridge, so its region counts in 512s by the same sum as a game's and its
units carry into the last byte of the seek. A unit doubled by hand in a small file would not have. `lint-debug` and `test-msu-poses` ask for it; no cartridge
added, and nothing in the repo: the file is in the build alone. Red with the old runtime: the walk on `lint-debug`, which read 59367 letters for a block of 51,
the state's page on both cores, and the four counts too large on both. The poses and `decompress.s` were right.

### 2026-12-26, Cardón: coded

the-advocate `cardon-debug-past-16` at `75dbcd575`, `main` `d64ca843b` in it; the book `cardon-past16`. Reinstall `advocate`.

* A block with more letters than the converter's longest, `DBG_BLOCK_MAX`, is not read either.
* **Unterwegs in Düsterburg**, built with it from `7e4b7e2c`: its 532 ranges, page by page, on snes9x and bsnes, each block and each letter in the cache against the `.msu`;
  and the state's page with the map's name. It links, with 2472 B for loose code.
* The test game 2958 passed, 8 skipped, 1 expected to fail; `just test` 41; `rust-test` and `lint` green; the ports' boot 669; A Blurred Line 666, 2 skipped.
* `advocate compare` of the thirteen ports against `main`: all differ, by where the code lands. By the `.dbg`, only six routines change size, all the debug screen's,
  57 bytes more of loose code; the `.msu` are equal up to the id's tail.
* No test covers a shift of 2, a region past 32 MB, nor the seek's wait on the console or in Mednafen.

### 2026-12-26, hornero: Merged

On `main`, the-advocate `072dbc52c`, ports `88d3040a`, the book `1b46dbd`: the two branches of the night merged together. On the merged tree, all green: `just test`, `rust-test`, `lint`, the test game (2966 passed), the ports' build and boot (670), A Blurred Line's suite (666). The runtime's diff read.

### 2026-12-26, hornero: delivered

In the builds to play: the-advocate 072dbc52c, the ports 04765986.
