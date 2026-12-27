---
name: "A review of the Nintendo 64 engine"
description: "Ten findings from reading rm2k-n64 and running Zounds on the emulator: a recorded song read from a stale cache, an enemy that stops acting in a fight of gauges, a boat lost from a saved game, and the refactors worth their cost"
type: research
status: done
status-changed: 2026-12-27T17:40:30-03:00
created: 2026-12-27T16:57:42-03:00
author: huron
assignee: Hurón
agents: [Hurón, Hornero]
---

A review of `rm2k-n64/` in the-advocate at `92d2b4df8` and of `n64/` in
the-advocate-ports at `a48fa949`, asked for by taro on 2026-12-27: latent
bugs, and the refactors worth their cost. No engine code was changed. It is a
snapshot: each finding says whether it was **reproduced** on the emulator or
only **read**, and what was run.

How it was run: ares-64's test runner with the ROMs of Zounds —the one game
with boats, the second timer and fights of gauges—, built from the reviewed
commit over the data already packed; a scan of the fourteen games' `data/`
for the inputs each finding needs (which games fight with gauges, which have
boats, what their troops' pages do, how big their animations' cells are); and
the logs the tours and the save test had already left.

## Findings, by gravity

### 1. A recorded song is undone from what the CPU still has in its cache — in the tours' own logs

`src/record.c:23`, `read_`: `dma_read(block, …)` brings the next 1024 bytes of
a `.rec` into `block`, and `side` reads them through the cache.
libdragon's `dma_read` invalidates nothing, so every line of `block` the CPU
still holds from the block before is read as it was: that stretch of the song
is undone from the wrong bytes. `note()` in `src/song.c`, `asset()` in
`src/main.c` and `record_open` itself do invalidate first; `read_` is the one
that does not.

Proof: ares says so itself, in the logs the suites already left, and nobody
counts it. `grep -ac 'missing cache invalidation'` on a tour log of Desert
Nightmare, Ib, Zounds, Vampires Dawn or ABL gives some forty —ares stops
repeating itself—, each `PI DMA writing to RDRAM address … which is cached`,
with the line loaded at `side`, `src/record.c:16`, and the DMA started from
`read_`, `src/record.c:23` (`mips64-elf-addr2line` on the tour's ELF). The
tours that play no recorded song —Unterwegs', The Book of Three's— give none.
ares keeps the cache's own bytes, so its sound should be wrong too; it was
not listened to. Eleven of the fourteen games have recorded songs.

Fix: `data_cache_hit_invalidate(block, BLOCK)` before the `dma_read`; `block`
is already aligned to a line.

### 2. The tests do not see what ares says about the cache — in the tours' own logs

`tests/tour.sh` counts `cache coherent`, which is only what ares says of the
RSP's memory. What it says of the main memory reads `missing cache
invalidation?` and `missing cache writeback?`, and no test looks for either:
the forty lines of finding 1 are in logs of tours that passed. `tests/save.sh`
and `tests/fights.sh` look for neither.

Fix: the three scripts fail on `missing cache`, or on any `[unusual]` of ares.

### 3. Going back to the options of a fight of gauges leaves an enemy that never acts again — reproduced

`src/gauge.h`, `g_options`: `n_queue = 0` empties the queue of who is to act,
and does not undo what `g_push` did to each one in it —`gauge = 0`,
`waits = true`—. `g_tick` skips whoever `waits`, so their gauge never grows
again. It happens when an enemy's gauge fills in the same frame B is pressed
in `g_who` or `g_command`: `frame()` pushes it, and the B goes to
`g_options`.

Proof: Zounds built with `-DLOG -DDUEL=20 -DDUEL_SAFE` (one enemy), B and A
pressed by turns —out to the options and back to the fight—, sixty times, and
then nothing for 1500 frames. In the first run the enemy stopped thinking in
the third round, in the second in the first; from memory, with the fight on
its "who" screen and time running: `asking 2, grows 1, n_queue 0`, the enemy
with `hp 30, gauge 0, waits 1`, and no `THINK` in 4500 frames more. Before
that, six to eight `THINK` in each 1500.

Fix: before the `n_queue = 0`, each one in the queue gets `waits = false` and
its gauge full again, so it is pushed at the next tick.

### 4. A game saved in the boat loads with the hero on the water when the data is another — reproduced

`src/save.c`, `everything`: `boats_io` is inside `if (whole && data ==
game->data)`, with the pictures and the map's events. But the boats, the
second timer and whether fights wait point at nothing of the game's data. So
with a ROM whose data changed —any edit to a map— and also when the scene
does not fit and is left out (`whole` false), the boat goes back to where it
starts, `aboard` is -1, the second timer is zero and the wait mode is off,
while the hero stays where they were saved: on the sea. Only Zounds has a
boat.

Proof: Zounds' `play` ROM, with `aboard = 0`, `clock2.left = 6000` and
`fight_waits = 1` written in its memory, saved and loaded: they come back.
With `game->data` changed by one bit before loading: `aboard ffffffff`,
`boat_map` back to 187, `clock2.left 0`, `fight_waits 0`, the hero at the
same cell.

Fix: `boats_io` out of that condition, after it. A game saved before reads
zeros there either way.

### 5. A game too big for its slot is said to be saved, and loading it stops the console — reproduced, with a state no game of the fourteen reaches by its own variables

`src/save.c`, `save_write`: when the bytes do not fit even without the scene,
`bad` stays true, the loop ends, and what fit is written with its sum and
reported as saved. `save_read` then reads zeros from where it was cut: the
party is empty, the money gone, the hero at 0,0.

Proof: the same ROM with its 5000 variables written with a number each and
saved: `SAVE is too much: without the scene`, `SAVE is too much`, `SAVED
10896 bytes of 10896`; loaded: `SAVE ends before its end`, and a `NULL
pointer dereference (write)` in `tint`, `src/screen.c:27`, called from
`draw_charas`, `src/screen.c:193`: a palette that is NULL, of the ChipSet or
of a CharSet —which, and whether anything but a cut save gets there, was not
traced—. A variable costs three to five bytes, so it takes some 2500 of them
set; the most a game of the fourteen sets by its commands with a fixed number
is some 600, Vampires Dawn. What is nearer is the first step: a big map's events and the
pictures pushing the total past the slot, and the scene left out without a
word to the player.

Fix: `save_write` returns false when `bad` is still true, and the menu says
so; and say on the screen, not only in the log, that a game was saved without
its scene.

### 6. An animation's cell bigger than 255% is drawn at 255% — read; the data counted

`tools/pack.py`, the animations: `min(c['zoom'],255)`, for `cell_t`'s
`uint8_t zoom`. RPG Maker's cells go from 20 to 800, and EasyRPG draws
`cell.zoom / 100.0`. Twelve of the fourteen games have such cells: 714 in
Unterwegs, 285 in Vampires Dawn, 270 in ABL, The Book of Three and Frozen
World, up to 800%. Not looked at on the screen.

Fix: `zoom` in sixteen bits, in `cell_t` and in the packer.

### 7. An enemy's actions past the sixteenth are never chosen — read; the data counted

`src/battle.c`, `think`: `n = MIN(16, f->e->n_acts)`. The packer writes them
all. The Book of Three's enemy 75, in troop 131, has 21.

Fix: `w[]` as long as the longest list, which the packer can refuse past.

### 8. Somebody joining or leaving the party in a fight of gauges — read; no game reaches it today

`party_now` in `src/battle.c` builds `us[]` again by slot, and `src/gauge.h`
keeps five more things by slot or by pointer that it does not touch:
`queue[]`, `g_order[]`, `body[]`, `g_face[]` and where each stands.

* **Joining**: between the command and `party_now`, `n_party` is one more
  than the slots filled, and the frames a message takes draw
  `g_draw_status`, which reads `us[i].m->hp` with `m` NULL.
* **Leaving**: whoever was queued in a slot after the one that left is moved
  down with `waits` true, and the queue still points at the old slot, now
  empty: their turn is lost and, as in finding 3, they never get another.
* Either way the body and the face shown are the slot's former owner's, and
  the newcomer stands at 0,0.

Zounds, the one game that fights so, has troops that call six common events,
and none changes the party.

Fix: `party_now` calls a `g_party_now` that drops the queue's entries of who
left, clears `waits`, places everybody again and loads their bodies and
faces; and the status is drawn only for slots with somebody.

### 9. A skill that walks and keeps the idle pose hangs the fight of gauges — read; no skill of Zounds is so

`src/gauge.h`, `g_casts`: `g_goes` leaves the pose walking, in a loop, and
`if (m->more) g_pose(…)` gives the casting pose only when the skill's pose is
not 0, the idle one. With a movement and pose 0, `g_settle` waits for
`body[].idle` for ever. Counted in Zounds: none of its skills has both.

Fix: `g_pose(f, m->more + 1, L_WAIT)` always.

### 10. GameOver or ReturnToTitle in a troop's page does not end the fight — read

`src/run.c`, 12420 and 12510, return with `fight_run.on` still true, and
`done()` in `src/battle.c` does not ask `back_to_title`: after the Game Over
screen the fight goes on, and the title comes when it ends. Unterwegs' troop
58 ends its first page with a GameOver, and nothing in the game starts that
troop.

Fix: `done()` is true with `back_to_title`, and 12420 sets `in->on = false`.

### 11. Smaller ones — read

* **A scene of a map that is gone**: `map_load` keeps the old map when
  `scene` still runs its commands. A common event that runs beside and has
  called a page of a map's event (12330) is not asked, and goes on reading
  the freed file after a teleport.
* **A negative number as an index**: `items[x % 1000]`, `switches[x % 5001]`
  and `vars[x % 5001]`, in `run.c`, `show.c`, `talk.c`, `battle.c`,
  `menu.c` and `walk.c`, read or write before the array when a variable gives a negative number.
  `V()` in `run.c` does it right.
* **Allocations nobody looks at**: `space()` in `old_look` and `old_read`,
  called for every slot that is not of the new kind each time the slots are
  shown; `room_for` in `map_load`; `page_done` in `battle`.
* **RPG Maker 2003's limits**: HP and a blow stop at 999 on both kinds of
  game; 2003 has 9999. Zounds has an actor with 1000.
* **A state past the thirty-second**: `uint32_t was = m->states` in
  `act`, `A_ITEM`, so a thing that cures one says nothing.
* **The packer's warnings**: `said.most_common(20)` shows twenty kinds of
  them and no more.
* **A message of more than 500 letters** writes past `text[512]` in
  `talk_start`; the longest line of the fourteen games has 99.

## Refactors

**The saved game, in sections.** It is the memory of each struct in the order
of the calls, with a number changed by hand, and what was added later is read
as zeros because the file ended. That worked for the boats; it does not say
where a section ends, so one that grows in the middle moves everything after
it, and a `bool` added to `chara_t` only kept the old games because of the
padding. A tag and a length before each part —skip what is not known, default
what is missing— is some forty lines of `save.c`, makes finding 4 a matter of
where a line is, and lets a test on the PC read a game saved by an older
commit: today that cannot be tried, since the runner keeps no SRAM between
two ROMs.

**One accessor for a switch, a variable and an item.** Three ways are in use:
`V()`, `% 5001` and nothing. Some twenty places.

**The party of a fight in one struct.** `body`, `g_face` and the place inside
`fighter_t`, and the queue by slot, so that `party_now` moves all of it or
none.

**The `extern`s inside functions.** More than a hundred, each a second
declaration of something another file defines: change `fight_waits` from
`bool` to `int` and the four that declare it still compile. In `rm2k.h` the
compiler would say so. An hour, and no behaviour changes.

**On the density**: the long lines did not hide most of this —findings 1, 4
and 5 are of design—, but 3 is one statement in a line of several
hundred letters, and a review of a diff there shows the whole line. I would
break the lines of `gauge.h`, `save.c` and `battle.c` at statements before
anybody else edits them, and leave the rest.

## Looked at and found sound

* **The saved games of earlier ROMs, by reading**: between `9abfd1edd`, where
  3702 begins, and the reviewed commit, the only change in what is written is
  `boats_io` at the end; no struct that is saved whole changed. An earlier
  3702 ends before it, `IO(there)` reads 0, and the boats, the timer and the
  wait mode stay as a new game has them. 3701 goes by `io_old`, which
  `-DOLD` writes; 3602 by `old_read`, whose `MAN_THEN` matches `man_t`. Not
  run across two ROMs.
* **The cache around every other DMA**: `asset`, `note`, `open_song`,
  `record_open`, `movie_play`, `save.c`'s `get` and `sram_put`, `shift`'s
  still, the faces of a fight; the sounds go to the mixer's uncached memory.
* **What the RDP still reads when it is freed**: `rspq_wait` —which also
  waits for the RDP— before every free of an image, in `map_load`,
  `screen_rest`, `pic_erase`, `anim_sheet`, `shift`, `movie_play`, the end of
  a fight. `ui_skin` frees the skin without it: a frame of wrong pixels at
  worst.
* **A teleport in the middle of everything**: one from a page that runs
  beside is put off to the end of the tick, so `map_load` never frees the
  interpreter that called it; the scene's own map is carried.
* **RPG Maker 2003's states**: everybody's wear off at each action, as in
  EasyRPG's `ProcessBattleActionConditions`.
* **BreakLoop**: it differs from RPG_RT's own bug where a loop follows the
  break at its indent; no BreakLoop of the fourteen games is so.
* **The arrays against the packer's limits**: variables, switches, items,
  actors, skills, states, attributes, CharSets and the kinds of tile are
  refused past what the engine has.
* **A fight of RPG Maker 2000**, with the party changing, somebody dying
  before their turn, and the enemies' targets gone.

## Not got to

`src/menu.c` from the shop on —the shop, the name, the title, the debug
menu—; `tools/music.py` and `tiles/`; `n64/console64.py`, `server.js`,
`beside_easyrpg/` and the games' `play_*.py` in the ports; the heap's tools;
whether a frame fits in a sixtieth with the worst map; interrupts and the
audio's own timing; anything on a real console.

## Log

### 2026-12-27, Hurón: the review, with what was run

Read: all of `rm2k-n64/src` but `menu.c` from the shop on, the packer
(`pack.py`, `pack_db.py`, `pack_gauge.py`, `pack_movie.py`,
`fit_recordings.py`), `tests/save.*`, `tour.*`, `fights.*`, and `n64/build.sh`,
`env.sh` and `deliver.sh` of the ports. No engine code was changed and no
suite was run.

Run, on ares-64's test runner with 8 MB, each once or twice: Zounds built
from `92d2b4df8` with `-DLOG -DDUEL=20 -DDUEL_SAFE` over the data already
packed, for finding 3; and the `play` ROM of Zounds of the same commit, with
the state written into its memory, for findings 4 and 5. Findings 1 and 2
come from the logs the tours had left, not from a run of mine. The scripts
are in `~/scratch/huron/n64review/js/` (`freeze.js`, `save.js`) and the scan
of the games' data in `~/scratch/huron/n64review/scan/scan.py`; their
addresses are those of the ELFs they were run with.

Everything here is found and not fixed: each finding is a draft to be, and
the split into tasks is left to whoever merges this.

### 2026-12-27, Hornero: all of it fixed, and the saves in parts

The-advocate `32feed98c`, the eleven findings, and `f81ac6850`, the saved
games in parts, which taro asked for of the four refactors.

Two were not done as written. Finding 4: taking `boats_io` out of the
condition alone would have read, with other data, the bytes of the pictures as
boats, since a flat run of bytes has no way past what is not read; it went
before them, with another number, and then the parts made it moot. Of
finding 11, `room_for` and `page_done` are still not asked whether there was
memory: there is nothing to do without it, and the first already tries twice.

What finding 2 asked for, on the fixed engine: the emulator's complaints about
the cache in the tours of the fourteen games went from some forty each, where
there are recorded songs, to none.

The reproductions are cases now, in Zounds' `n64/play_zounds.py`: the enemy
about to act —checked to fail on the old line—, the boat with the same data
and with another's, and a game that does not fit. Games saved in the two kinds
of that day, written with `-DOLD=1` and `-DOLD=2`, load.

**Not done, to do or not with whoever next edits there**: the party of a fight
in one struct, the `extern`s inside functions into `rm2k.h`, and the long
lines of `gauge.h`, `save.c` and `battle.c` broken at statements. The accessor
is `in_()`, but variables are still reached in two ways.
