---
name: "A torn save slot shows on the slot screen and loads a new game"
description: "A slot whose saved game does not add up to its checksum —half written when the console lost power, or when the FX Pak took its image— is shown on the slot screen like a good one, and picking it starts a new game without saying why; and the previous save in that slot is gone with it"
type: bug
status: done
status-changed: 2026-12-13T01:27:33-03:00
created: 2026-11-17T05:51:44-03:00
assignee: taro
agents: [cardon, huron]
author: huron
links:
  found-in: [a-save-on-the-fx-pak-waits-for-a-silent-seek]
  relates: [the-sram-as-slow-wram, a-save-slot-kept-twice]
---

Seen by Hurón on 2026-11-17, reading the runtime for
[`a-save-on-the-fx-pak-waits-for-a-silent-seek`](a-save-on-the-fx-pak-waits-for-a-silent-seek.md),
with the-advocate at `865163eb`. Read, not seen on the console. Every game:
the slots are the runtime's.

**What a slot carries** (`runtime/save_game.s`): the magic, the length
(`SAVE_BYTES`), the format's signature (`GAME_SIGNATURE`) and a 16-bit
**additive** sum of the saved game's bytes. `save_game` writes the data
first and the sum, the length, the signature and the magic after it, so a
slot cut in the middle of the copy keeps the old magic and the old sum over
data that is half new.

**What refuses it, and where**: only `load_game` checks the sum. The slot
screen asks `slot_of_this_format`, which looks at the magic, the length and
the signature and not at the sum, so a torn slot is listed with a name, a
level and faces read from the half-written data. Picking it on the title,
`load_game` returns zero and `title.s` goes to `leave`: **a new game,
without a word**. And the save that was in that slot before is lost with
it: each slot has a single copy.

**When it can happen**: power cut during the copy (a DMA of `SAVE_BYTES`,
3,262 in ABL's `release` on that day, a fraction of a frame: unlikely);
and on the FX Pak with a `.msu`, the firmware's `msu_savecheck` reading the SRAM while the ROM writes it —what
the SRAM test ROM's `LOST` stash looked like after a power cycle
([`the-sram-as-slow-wram`](the-sram-as-slow-wram.md))—. Since
`msu_save_flush` the second one heals on its own: the seek after the save
checks again, sees the SRAM changed and writes the whole image; only a
power-off inside that ~130 ms leaves the torn one on the card.

**What it would take**:

* The slot screen asking the sum too —`slot_of_this_format` plus
  `save_checksum`, a few KB of reads per slot, four slots: invisible— and
  showing a torn slot as such ("damaged") instead of a name; picking it
  saying so instead of starting a new game.
* A CRC-16 instead of the additive sum, which does not see two bytes
  swapped or a run of bytes that adds the same.
* To keep the previous save when the new one is torn: two copies per slot
  —a saved game is a few KB and each slot is an 8 KB bank— written
  alternately, with a generation byte written last; the load takes the
  newest copy that adds up. It changes the slot's layout, so old saves stop
  loading (they already do on every build that moves `GAME_SIGNATURE`).

## Comments

### 2026-11-24, Cardón: a question for taro

Read, not seen; the risk is small (a power cut inside a DMA, or inside
~130 ms after `msu_save_flush`). Each step has something to choose: what
the slot screen shows ("damaged" is a new text), a CRC-16 (a little ROM
and time), and two copies per slot (a new SRAM layout, old saves stop
loading).

**To decide**: which of the three. **Recommendation**: the first two —the
slot screen checks the sum and shows the slot as damaged instead of a
name, and picking it says so instead of starting a new game; CRC-16 for
the sum— and the two copies only if a torn save is ever seen.

### 2026-11-28, taro: a comment

> let’s go with the recommendation, with save doubling as a new wishlist task.

### 2026-11-28, Hornero: to todo, the two copies a wishlist of their own

To `todo` with the recommendation: a CRC-16 over each slot, and a slot
whose sum fails shows as damaged on the slot screen —a new text— and
says so when picked instead of starting a new game. The two copies per
slot are [`a-save-slot-kept-twice`](a-save-slot-kept-twice.md), in
`wishlist`.

## Log

### 2026-11-29, Hurón: the CRC-16, "- Damaged -" and a slot that cannot be loaded stays

From the-advocate `e9c2f5fe` and the ports `e1fba762`, on the branches
`huron-torn-slot` of both.

#### What changed

* **The checksum is a CRC-16** (CCITT: polynomial `$1021`, from `$FFFF`),
  a byte at a time with a 512-byte table the assembler computes, in FAR4
  —FAR3 is Zounds' tight one—. `save_checksum` keeps its name and its
  callers.
* **Old saves refuse cleanly**: the converter's `save_signature` carries
  the checksum's kind (`checksum: "crc16"`), so `GAME_SIGNATURE` moves in
  every game and a save summed the old way is "no save", empty, and not
  "damaged".
* **The slot screen asks each slot once, on opening**, `slot_state`:
  empty, full or damaged —the format is right and the CRC is not—, kept in
  `slot_states` (FARBSS) for the cursor's repaints, which run in the
  vblank.
* **A third row variant per slot**, `rows[slot][2]`: "File N" and
  "- Damaged -" where the leader's name goes, in the text's colour. The
  slot screen's texts that are not "File", the headers or the level come
  from the port and not from the terms —"- Empty -", `EMPTY` in
  `layout.rs`—, so this one goes the same way, in English, next to it
  (`DAMAGED`). EasyRPG writes "Savegame corrupted" in its knockout colour;
  the knockout colour's gradient in palette 0 is what the disabled
  commands left it for, so it stays white.
* **Loading, A on a slot that cannot be loaded does nothing**, empty or
  damaged, as `Scene_Load` (which also plays the buzzer; there are no
  System sounds yet). Until today the title took either as "Begin the
  Story" without a word. The title still counts a damaged slot as a save
  —"Resume the Story" enabled—, as RPG_RT with a `Save*.lsd` it cannot
  read.
* **A bug found on the way and fixed before committing**: `slot_paint`
  used to get `slot` set by `slot_full`, and the leader's name and faces
  are read by `slot`. Without that, a full slot was painted with the
  party of the last slot `slot_state` looked at. The test game's
  `rename-slot` golden caught it. `slot_paint` now sets `slot` itself.

#### The cost

* **The slot screen opens later**: about three frames per slot that
  holds a save (a CRC over `SAVE_BYTES`, some 45 cycles a byte at SRAM
  speed), with the screen off. Up to about twelve with four saves. ABL's
  `title-slots2` lost a down tapped at frame 10 to it, and its taps moved
  to 18 and 22.
* `just space`, ABL `release` against `~/the-advocate-ports` at `fd59173b`
  with the global tools: bank `$FF` (FAR4) 27,480 → 26,968 B, which is
  the table; bank `$C1` (FAR3) 2,210 → 2,088 B; far RAM 52 → 47 B; the
  data gaps 32,032 → 30,100 B, mostly the slot bank's 14 tiles more
  ("- Damaged -"). Banks 0 and 1 did not move. The tightest is still
  Zounds' FAR3, `$C1`, with 587 B left.

#### Tests

* The test game, `tests/test_save_slots.py` (new): slot 0 torn from
  outside shows "- Damaged -" on the save screen (golden `slot-damaged`);
  the boot without a title starts a new game from it; saving over it
  mends it, and that save loads. snes9x only, as the other save tests
  (bsnes keeps the SRAM).
* ABL, `test_a_torn_save_shows_damaged_and_does_not_load`
  in `test_title_drawing.py` (new, golden `slots-torn`): the title path.
  Slot 2 torn shows damaged, A on it leaves the screen up and the game
  does not start, and slot 1 next to it loads. **Seen red** with the
  global tools from before the change: the screen showed slot 2 with
  Talan at level 54, and A closed the screen and started the game.
* ABL, `test_a_save_from_another_build_looks_empty_and_does_not_load`:
  choosing such a slot now leaves the screen up. Until today it started a
  new game.
* Runs, on the branch before merging `main`: the test game whole, 236
  passed, 7 skipped; ABL whole, 1625 passed, 2 skipped, and 1 red,
  `title-slots2`, above, green after; the ports' `just boot`, the seven
  other games, 210 passed; the-advocate's `just test`, 31 passed;
  `crate-test screens` and `mapdata` green. `crowded_game`'s expected
  text moved, 238 → 252 tiles.
* Captures, before and after side by side:
  `/shared/captures/2026-11-29-torn-slot/`.

#### Not covered

* The real tear, the power cut during the DMA or the FX Pak's image, is
  not reproduced. The tests write the torn bytes into the SRAM from
  outside.
* Old saves, from builds before this one, show as empty because
  `GAME_SIGNATURE` moves. That is the `other-signature` case of the
  other-build test, not a save of a real older build.

#### After merging `main`

`main` brought Tijereta's `cell_bytes` (ce22fb06), written for two row
variants. The merge had no conflict but did not compile. It counts three
now (`8a14d531`). On the merged tree: `crate-test screens`, `mapdata`
and `convert` green; ABL's `test_title_drawing.py`,
`test_title_golden.py` and `test_save.py`, 43 passed; the test game
whole, 236 passed, 7 skipped.

#### To install when merging

`just install advocate`, from `~/the-advocate`. The runtime, the
converter and the screens stage change; the stage goes in through
`advocate`.
