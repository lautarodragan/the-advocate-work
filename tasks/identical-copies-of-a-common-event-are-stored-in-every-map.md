---
name: "Identical copies of a common event are stored in every map"
description: "A copied automatic common event is the same bytecode in every map it goes into, and each map carries its own: Desert Nightmare's common 14 is 7,317 bytes, one copy in each of 181 maps, and copied with 12 it pushes every map past what decompresses into WRAM"
type: feature
status: done
status-changed: 2026-12-22T22:31:37-03:00
created: 2026-11-20T02:11:22-03:00
author: carpintero
game: desert-nightmare
agents: [Carpintero, Tijereta]
assignee: taro
links:
  found-in: [desert-nightmare-the-cartridge-has-no-room-left]
  relates: [a-common-event-is-copied-only-if-its-copy-draws, desert-nightmare-common-12-is-copied-and-draws-nothing]
---

Seen by Carpintero on 2026-11-20, at the-advocate `16081af9` and the
ports `1177cbc`, for
[`desert-nightmare-the-cartridge-has-no-room-left`](desert-nightmare-the-cartridge-has-no-room-left.md).

**What was seen**: copied into the 181 maps (`common_pages` with 14 and
12, as before `[events] commons_not_copied = [14]`), the event compiler
gives common 14's copy as one bytecode, byte for byte the same in the 181
maps, and common 12's too. Each map carries its own inside its code stream:
common 14's copy is 7,317 bytes —3,243 without its seven `CallEvent`s to
common 13, which a copy pastes— and common 12's 13,833. Together they put
every one of the 181 maps over `LZ2_CAP_CODE` (19,968 bytes), so every
map's bytecode stays in the cartridge uncompressed (`code_in_rom` in
rm2k-snes-mapdata): 3,940,530 bytes of raw bytecode, against the 2,059,635
bytes the packing could still send to the `.msu`. Nothing weighs a copy
against that cap; the cartridge stops linking instead.

Copied alone, common 14 is 754,186 bytes of LZ2 over the 181 maps and the
largest map's pages are 10,021 bytes.

**To reproduce**: as in
[`desert-nightmare-common-12-is-copied-and-draws-nothing`](desert-nightmare-common-12-is-copied-and-draws-nothing.md),
with `common_pages.commons` set to `[14, 12]` and to `[14]`.

## Log

### 2026-11-22, Hornero: still so, to todo

At the ports `89f77b4` and the-advocate `0ae40e0a`, after Chajá's
[`a-common-event-is-copied-only-if-its-copy-draws`](a-common-event-is-copied-only-if-its-copy-draws.md):
the release's `converter.log` says common 12 is no longer copied (all its
pictures are big) and common 14 is copied into 181 maps and kept in 145
(36 draw nothing with it, none would keep its bytecode in the cartridge).
So nothing breaks any more, but the 145 copies of 14 are still the same
bytecode, one per map.

taro wants it in `todo`: three to seven kilobytes less per map is worth
having in general, unless it turns out very complex.

### 2026-12-15, Hornero: Queued at taro's word

> creo que esta podríamos encolarla, no? no parece tener ninguna desventaja...

Queued. The one condition taro set on 2026-11-22 still holds: whoever takes it first measures how complex sharing one copy is (where the shared bytecode lives, how a map names it), and stops to ask if it turns out to be a big change.

### 2026-12-17, Hornero: What it waits for

Still queued on 2026-12-17: nobody is on it. It waits for an agent, after Calandria's choice and Hurón's fade, three at a time being the limit.

### 2026-12-17, Hornero: Its place in the queue

After the six taro queued on 2026-12-17.

### 2026-12-18, Tijereta: what the copies cost today

Measured with the-advocate `38928622` and the ports `80fca466`, on the thirteen ports: a throwaway hook in the converter wrote each map's pages as compiled, and each map's stream was compressed again with and without the copies.

**Only Desert Nightmare has copies that a map keeps.** Ib (commons 24, 27, 28, 29) and Sunset (common 5) compile them and then drop them on every map, because they draw nothing there. The other ten have none.

| Common 14's copy | Bytes | LZ2 | Maps |
|---|---|---|---|
| the same | 3,807 | 1,853 | 125 |
| the same, other picture entries | 3,807 | 1,853 | 3 |
| the same, with more of it pasted | 11,656 | 4,317 | 17 |
| the same, other picture entries | 11,656 | 4,317 | 2 |
| one map each | 3,807 or 11,656 | | 7 |

* **In the cartridge**: the 154 copies are most of the game's map bytecode, 383,737 bytes of LZ2 in all. Sharing the groups of three maps or more frees some 285 KB.
* **In WRAM**: no copy is refused today for `LZ2_CAP_CODE`. The fullest map of Desert Nightmare, 163, has 12,159 bytes of 19,968. The maps over the cap are in other games —Frozen World 3, The Longing Ribbon 6, The Way 2, Vampires Dawn 1— and have no copies.
* **What differs between copies** of the same length is the entries of the map's picture table.
* **Any page the same in several maps**, not only the copies: at most 20 KB more in Vampires Dawn, 14 in The Longing Ribbon, 7 in A Blurred Line, 3 or less in the rest, and nothing in Desert Nightmare. That counts parallel pages, which cannot call. Not worth it.

### 2026-12-18, Tijereta: the ways, and the one taken

1. **The page table points at the copy in the cartridge.** It breaks on the table itself, which goes to WRAM compressed and so has to be numbers before linking; a label there would send the whole table of each of those maps back to the cartridge, raw.
2. **A block of its own, decompressed on load.** A new stream per map and a new place in WRAM: a new format, and it saves nothing the third does not.
3. **The copy is one more shared body, and the map's page is `OP_CALL` to it**, three bytes. Everything exists: `common_body_lo` already lists bodies, and a map's foreground page already calls them. Taken.

Where the third breaks, and so the copy stays in its map:

* **A parallel page**: the call stack is the foreground's. The copies are all automatic.
* **A copy that jumps to another map**: with a caller waiting, the console decompresses the whole bytecode of the map left for the caller's `OP_DONE`.
* **A copy that calls the map's pages**, whose chain nobody counts against the eight levels, and **one that asks for the decision key**, which a called frame does not have.
* **Few maps**: a body is not compressed, so two maps never pay, and three only with a long copy.

What it costs to run: one call, once each time the page starts. The bytecode reads as fast from the slow half of the cartridge as from WRAM, and faster from the other.

### 2026-12-18, Tijereta: done

the-advocate, branch `tijereta-copies`: `shared_copies.rs` in rm2k-snes-convert decides it before the maps' code is laid out, so a copy is weighed against the map's room as the call it is. No opcode was used.

* **Desert Nightmare: 27 free data banks to 32.** Two of the three bodies are 3,807 bytes and one 11,656. The gaps left in the used banks go from 44,743 bytes to 7,254.
* **The other twelve ports: the same byte for byte** with `advocate compare`, the `.msu` too.
* **Loading a map takes the same**: ten jumps over eight maps of Desert Nightmare in snes9x, before and after, differ by one frame in one of them, map 53 (75 and 76).
* **Test game**: maps 380 to 384, the card rack and four like it, carry the same copy of the Postcard; `test_shared_copies.py` plays it on both cores. The drawing is the same with the copy left in each map. Seen red with nothing shared —the copy is not called— and with the page calling the body before its own.
* Common 14 is the maps' page of Desert Nightmare's menu. Its tests, with their goldens, run the shared 3,807-byte body on maps 26 and 3, seen by reading `code_ptr`. The other 3,807-byte body and the 11,656-byte one are run by no test.

Book, branch `tijereta-copies`: the lossless events page, the calls page and the converter's stages.

### 2026-12-18, Tijereta: the whole suites, and what to install

Whole, with the branch's tools: the Rust workspace, the tools' Python tests, the lint, the ports' `just boot` (309) and ABL's suite (660) with the Microsoft SoundFont; the test game with FluidR3, which is CI's. With the Microsoft one, 11 of the test game's music tests are red (`test_msu_versions.py`, `test_music_package.py`) because the songs weigh otherwise there; with FluidR3 they pass.

When merging: `just install advocate`. No golden changes; one is new, `postcard-rack.png`.

### 2026-12-18, hornero: Merged and verified whole

the-advocate `ad296d4a`. On the merged tree: lint, `just test`
(41), the converter's crate (117), `just boot` (309 passed), A Blurred Line
(660 passed, 2 skipped), the test game (2,146 passed, 7 skipped, 1 xfailed).
By `advocate compare` twelve cartridges are the same byte for byte; Desert
Nightmare changes, with 32 free data banks. Its two less used bodies, of 17
and 3 maps, are still run by no test.

### 2026-12-18, hornero: Delivered

In `/shared/builds/` since 2026-12-18, the thirteen games, the-advocate `b0341441` and the ports `b86b2001`; every ROM and `.msu` compared with the build byte for byte.

### 2026-12-22, hornero: Played by taro, and closed

taro, in chat, naming this task among five:

> Acabo de probar un poco de DN. Creo que podemos cerrar todas estas
