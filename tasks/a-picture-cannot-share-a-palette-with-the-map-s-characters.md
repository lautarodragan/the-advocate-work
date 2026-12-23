---
name: "A picture cannot share a palette with the map's characters"
description: "A picture drawn as objects only shares sprite palettes with other pictures, so on a map whose characters and battle-animation box take all eight, even a one-colour picture is not drawn: ABL's ABLrec on map 45"
type: feature
status: testing
status-changed: 2026-12-13T04:43:21-03:00
created: 2026-12-13T01:23:56-03:00
assignee: taro
author: hornero
agents: [Calandria]
links:
  found: [desert-nightmare-s-cores-part-on-a-message-s-blank-when-map-16-loads-later]
  relates: [a-picture-with-a-few-colours-too-many-is-not-drawn-at-all, desert-nightmare-the-town-map-has-no-cursor]
---

ABL's map 45, "Security Footage", has a parallel page (event 10 at (0, 1))
that blinks a "REC" in the bottom-right corner: `ShowPicture 1 'ABLrec'`
at (250, 200), 50 %, with its transparent colour. ABL's `release` does not
draw it; the converter says, on 2026-12-12:

    map 45: WARNING, the pictures "ABLrec" aren't drawn here: the map uses 7 sprite palettes and the battle animation's box one and they need 1 more

`share_palettes` in `rm2k-snes/convert/src/pictures.rs` (the-advocate)
lets pictures share palettes among themselves —each in the first that
takes its colours, within `NEAR`—, but every palette it answers is a new
sprite palette from the top, so the characters have to leave one. Map 45
uses six `ShowBattleAnimation`, so the eighth goes to the animation's box.
And `Picture/ABLrec.png` is **one colour**, (128, 0, 0), over index 0: a
free entry, or a red within `NEAR`, in any of the seven character palettes
would hold it. Decided debt until now
([`several-pictures-in-sprites`](several-pictures-in-sprites.md), the
book's `divergences/what-pictures-as-sprites-do-not-model.md`).

taro asked what stops it now, and, to option 1 of the answer:

> Dale, y lanzala.

What to do:

1. **Measure first**: map 45's seven character palettes —how many entries
   each leaves free, and the nearest colour to (128, 0, 0) in each—; and
   across ABL and the other ports, which maps lose a picture to "need N
   more" today, and how many would get it back with this.
2. **A picture may go in a character palette** that has room for its
   colours, or holds them within `NEAR`, before a new palette is asked
   for, as pictures share now. What blocks it is said and kept: a picture
   whose number the map tones (it tones its palette, and the characters in
   it would take the tone), a character palette that is toned or flashed
   (`FlashSprite` on map 45), anything else measured.
3. ABL's map 45 draws "REC" blinking where RPG_RT does; a test in the
   test game for the general case (its next free map is Map0086).

## Log

### 2026-12-13, Hornero: opened and taken for Calandria

Taken for Calandria, from the-advocate a6656ba8, ports d02e28a2, docs 374e00b; test-game Map0086 is hers.

### 2026-12-13, Calandria: measured: map 45's palettes, the tint, and the ports' losses

From the-advocate a6656ba8 and ports d02e28a2, with the converter
printing each map's sprite palettes where its pictures fail for want of
them (a throwaway `eprintln!`, not committed).

#### Map 45's seven character palettes

The battle animation's box takes the eighth. Free entries of the fifteen,
and the colour nearest to the "REC"'s (128, 0, 0) —(16, 0, 0) at 15 bits—,
measured as the most any channel differs (`far` in `pictures.rs`):

| palette | free | nearest to (16, 0, 0) | distance |
|---|---|---|---|
| 0, the leaders' | 0 | (7, 7, 7) | 9 |
| 1 | 0 | (8, 8, 8) | 8 |
| 2 | 0 | (15, 5, 1) | 5 |
| 3 | 0 | (12, 2, 1) | 4 |
| 4 | 1 | (10, 6, 1) | 6 |
| 5 | 13 | (31, 0, 0) | 15 |
| 6 | 12 | (6, 6, 7) | 10 |

So no palette holds the red within `NEAR` (2): it goes in a free entry
of 4, 5 or 6, as long as that one is not the Director's, which event 1
flashes six times (`FlashSprite` on event 2).

#### What else map 45 does, which decides how

Event 1's scene ends with `TintScreen (40, 40, 30, 70)`: dark and
desaturated, while the "REC" blinks over it. RM2k 2000 does not tone a
picture with the screen (easyrpg's `ShowParams::flags` for 2000 are
`1 | 32 | 64`, no `affected_by_tint`), so the "REC" stays (128, 0, 0)
there. A character's palette is tinted with the screen —`apply_tint`—, so
a picture that only moved its colours into one would come out (41, 5, 5)
or so, almost unseen. **The lent entries have to be written untinted over
the tint**, as the timer's digits already are (`upload_timer_pal`):
`pic_lent_raw`, from `apply_tint_b`, writes them from ROM into
`cgram_shadow` after the tint, which also lets a `FlashScreen` flash them
as RM2k flashes a picture. Hence only free entries, never one a character
uses even of the same colour: written untinted, the character would lose
its tint there.

The "REC" is shown at zoom 50, transparency 0: it is not mixed, so a
character's palette under 4 draws it as RM2k does.

#### Across the ports

64 "need N more" warnings in the ten `release` logs: Vampires Dawn 36,
The Way 7, Zounds 6, Sunset Over Imdahl 5, El Dorado 4, A Blurred Line 3
(maps 32 twice, 45, 207), Desert Nightmare, Dooms 2 and Frozen World one
each, The Book of Three none. Most of Vampires Dawn's are the five
`Valnar` portraits on maps whose seventh palette has 12 free entries. How
many come back is what the build says with the lending in: it is
counted there, on the branch's build, below.

### 2026-12-13, Calandria: implemented: free entries of a character's palette, untinted

On the-advocate `calandria-palettes`: 5d073e44 the tools and the
runtime, 268a9521 the test game's map 86, c92f3d87 its golden, dfdd2ad9
`test_no_game_names` letting it name People3. Docs: de4e06f.

**How.** Wally puts a picture palette's colours in the free entries of
one character palette (`lend_pictures` in `sprites/extras.rs`), only
when the characters and the box leave the pictures too few whole ones,
so no map that drew its pictures changes. Not lent: a number the map
tones or draws half transparent (the scan writes the latter down now,
`translucent`), a palette a tile of it shares with another (`lend_of`
in the converter), the leaders' palettes, and any palette a
`FlashSprite` or `ShowBattleAnimation` can flash (`flashed_palettes`).
The runtime: `PIC_LENT` ($40) in the entry's palette byte keeps
`pic_slot_palette` from writing over the character's palette, and
`pic_lent_raw` (FAR4), at the end of `apply_tint_b`, writes the lent
entries untinted from ROM, by a per-map mask in `pic_lent_table`, as
`upload_timer_pal` does the timer. All of it under `.ifdef
pic_lent_table`.

**Measured.** ABL's map 45: "ABLrec" in palette 5's free entries, five
colours, blinking (captures in `/shared/captures/2026-12-13-abl-rec/`).
The test game's monitor (map 86): a red tally light stays (25,0,0) over
`TintScreen (40,40,30,70)` while the pinwheel sharing its palette goes
dark; with the tools from before, 0 red pixels. The same capture on
snes9x and bsnes. The gallery's "REC" was not used there: scaled to the
screen its blends make fifteen colours, more than any character palette
leaves free.

**Across the ports** (`advocate compare` of the ten `release` ROMs
against `a6656ba8`/`d02e28a2`): eight equal byte for byte but for the
id. A Blurred Line changes: map 45, and the runtime the table brings in.
Desert Nightmare changes: its map cursor, "Kartencursor", is drawn now
on maps 16, 44 and 180, where the map and a common event both show it
and the converter said "the common events' pictures aren't drawn here".
"Need N more" warnings: 64 before, 63 after (ABL's 45). The rest stay
because the free entries are too few for the picture's colours (Vampires
Dawn's portraits: 15 colours, 12 free), or the open palette is a flashed
character's, or the picture is translucent (ABL's 207), or the map has
eight character palettes and no box (ABL's 32, the hover tram, which the
port draws into the map anyway).

**Room.** Bank 1 has 1 byte left in the test game's `lint` cartridge
(every flag), with the `PIC_LENT` check: `pic_lent_raw` went to FAR4 for
that. ABL's `release`: bank 1, 666 B.

### 2026-12-13, Calandria: verified, with one red: Desert Nightmare's boot

With main merged (the-advocate 146374f5, ports 80fb2736, docs 583ee0b)
and the branch's `advocate` in `.local-tools`:
`cargo fmt --check`, clippy and `cargo test --workspace` green; `just
test` green (31, after letting map 86 name People3); `just lint-runtime`
green; `just test-game` 1694 passed, 53 skipped, 1 xfailed; the ports'
`just build` green; ABL's `just tests` 659 passed, 2 skipped, with
`panorama-45-arrival` moved in its own commit (ports f7eddcfa: only the
badge's 325 pixels).

**`just boot`: 261 passed, desert-nightmare red**, green with main's
tools: snes9x and bsnes reach control sixteen ticks apart. Map 16 now
draws the map cursor and loads two frames later, and one page of the
intro's message blanks a tick later on bsnes than on snes9x, by the
vblank-room gate. A timing edge, not the tint hook (commented out, the
cores still part). The draft
`desert-nightmare-s-cores-part-on-a-message-s-blank-when-map-16-loads-later`
has the trace; it is what is left to decide before merging.

To install: `advocate`. To look at: `/shared/captures/2026-12-13-abl-rec/`
(map 45 with the "REC", and the arrival golden before and after). Not
seen by eye: Desert Nightmare's cursor on maps 16, 44 and 180.

### 2026-12-13, Calandria: Desert Nightmare's boot green; main merged again

The draft `desert-nightmare-s-cores-part-on-a-message-s-blank-when-map-16-loads-later`
is done: timing at the vblank-room gate, not WRAM garbage nor the
runtime's fault, and `test_boot` now compares both cores on the same
tick (ports 2a074325). `just boot`: 262 passed.

Main merged again (the-advocate 6e06633f, the hub's Map0001.json
regenerated; ports bdabd4d8; docs 583ee0b). On it, with `advocate`
reinstalled: `cargo test -p rm2k-snes-events`, the test game's
`picture_lent`, `party_state` and `test_hub`, and `just boot -k desert`
(45 passed), green.

### 2026-12-13, hornero: Merged, verified and pushed

Pushed the-advocate 335b2e3b, ports 7fc0d76d, docs 16a8b3e after the chain on the merged tree went green: fmt, just test, crate tests for screens, mapdata, convert and wally, lint, the test game on both cores, the ports' build and boot, and ABL's suite (1696 passed). Delivered: ABL (REC on map 45) and the ports (Desert Nightmare's Kartencursor).
