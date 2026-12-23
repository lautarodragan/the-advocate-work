---
name: "Sets of common pictures the cartridge carries for nothing"
description: "The common events' small pictures go in the cartridge by sets since 2026-10-20: A Blurred Line carries one for a menu nothing opens, and Desert Nightmare the same 320 tiles twice, under two sets"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-10-20T18:39:16-03:00
agents: [cardon]
author: carpintero
assignee: taro
links:
  found-in: [pictures-in-common-events-compiled-apart-are-not-shown]
  found: [common-events-that-never-run-carry-their-big-pictures, wally-stops-on-a-veil-when-a-common-event-is-copied-into-a-veiled-map]
---

Seen by Carpintero on 2026-10-20, with the-advocate's branch
`carpintero-ce-pictures` (`54cf582b`) and the ports' of the same name,
reading each game's `build/release/converter.log` after
[`pictures-in-common-events-compiled-apart-are-not-shown`](pictures-in-common-events-compiled-apart-are-not-shown.md).
Only cartridge is lost; nothing is seen wrong.

* **A Blurred Line, common event 11** (`CustomMenuHier1`, automatic on
  switch 335): its set, 192 tiles, fits on 190 of the 313 maps and is
  carried, but only item 150, `SCRATCHEDOUT`, turns 335 on, and nothing
  gives that item. `common_pages.rs` in the converter already asks "can
  something turn this switch on?" for the copies, without counting switch
  items; the sets do not ask at all. Chajá saw the same for the big
  pictures of common 16 on 2026-10-19.
* **Desert Nightmare, common events 2, 5, 7, 9, 11, 12, 13 and common 4**:
  two sets —an automatic one with what it calls, and a parallel one that
  pastes the same body— with the same two pictures, `TextboxInnen` and
  `TextboxRahmen`, so the same 320 tiles twice. Two sets with the same keys
  could be one: a parallel one's pasted pictures are compiled with its own
  set, but nothing stops that set from being another's.

How to see it: the lines "common events …: their small pictures …, go up
when shown" and "…fit on N of the M maps" in each game's converter log.

## Log

### 2026-11-24, Cardón: to todo

Only cartridge space, nothing seen: code debt with an obvious fix —a set
asks whether its switch can be turned on (switch items included, as
`common_pages.rs` should too), and two sets with the same pictures are
one—. No commit since `54cf582b` touches the sets' choice (log of
`rm2k-snes/convert/src/common_pages.rs` since 2026-10-20). The task starts
by confirming the two converter-log lines still say so.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-17, Hornero: What it waits for

Still queued on 2026-12-17: nobody is on it. It waits for an agent, after Calandria's choice and Hurón's fade, three at a time being the limit.

### 2026-12-17, Hornero: Its place in the queue

After the six taro queued on 2026-12-17.

### 2026-12-18, Cardón: What is carried, and by whom

On the-advocate `38928622` and the ports' `80fca466`, the thirteen built.
A Blurred Line still says what the task quotes (192 tiles, on 194 of its 308
maps). **Desert Nightmare no longer does**: since its messages go in the
console's window, common 2 is a `MessageOptions` and no set has
`TextboxInnen`; no port has two sets with the same pictures today.

What nothing can turn on, asked over all thirteen:

| port | sets that go | why nothing starts them | won |
|---|---|---|---|
| A Blurred Line | common 11 | switch 335: only item 150, `SCRATCHEDOUT`, which nothing gives, and commons 12 to 16 and 20, which nothing that runs calls; 16 waits for 340, which only 12 and 14 turn on | 8,968 B, no whole bank |
| Zounds | commons 36 and 68 | 36, the record player, switch 95: only item 40, which nothing gives; 68, switch 2: nothing at all | 8,507 B, which empties a bank: 49 free to 50 |

The other eleven ports come out the same byte for byte. Both games'
answers were checked apart from the tool, with a script over their `data/`.
A Blurred Line's common 16 and the bodies it calls also stop being counted
among the sets that do not fit.

### 2026-12-18, Cardón: How it is decided

* **One place says which switches can be turned on**: `switches.rs` in
  rm2k-rules, next to `reach` and `whereabouts`. A common event's commands
  count only if it can run, until nothing new runs. It errs toward turning
  on: every page, branch and troop counts; a switch, an item or a number
  of items by a variable is any; routes' `Switch ON`, switch skills and
  enemies' actions always count; an item counts if a `ChangeItems`, a shop,
  an enemy's drop or an actor's first equipment can give it.
  `common_pages.rs` reads a command with the same function instead of its
  own copy.
* **Two sets with the same pictures are one**, in `common_pictures.rs`.
* **The copies do not count switch items, against what this task asked**,
  because measured it only costs: Zounds' 21 and 29 were copied into 187 of
  189 maps and drew nothing in any, and Vampires Dawn's 3, 25 and 50 into
  426 of 438, and it did not build
  ([`wally-stops-on-a-veil-when-a-common-event-is-copied-into-a-veiled-map`](wally-stops-on-a-veil-when-a-common-event-is-copied-into-a-veiled-map.md)).
  Their sets stay, which is what shows them.
* **The debug screen does not count**: it writes any switch. Turning 95 on
  there in Zounds now slides nothing down.
* Zounds' `test_zounds_common_pictures.py` goes, with its golden: it wrote
  switch 95 into the RAM, which nothing in the game does. What it looked at
  —a set that slides in and comes back after a screen that takes the VRAM—
  is the test game's `snapshot` now.
* The big pictures are another matter, and worth a bank in A Blurred Line:
  [`common-events-that-never-run-carry-their-big-pictures`](common-events-that-never-run-carry-their-big-pictures.md).

Test game: `snapshot`, `tag` and the count of the sets, in
`test_gallery.py`, on both cores. Seen red with the tools of before —five
sets for three, and the Tag's second going up from another— and with the
items left out of the rule —the Snapshot's set missing—. Common events 460
to 464, switches 2600 to 2603, and items 302 and 303, which were free. New
goldens: `/shared/captures/2026-12-18-common-picture-sets/`.

### 2026-12-18, Cardón: Verified whole, on Tijereta's shared copies

With `main` merged —the-advocate `ad296d4a`, docs `f772a11`— and the tools
of the branch: `just lint`, `just rust-test`, `just test` (41), the test game
with FluidR3_GM as CI plays it, A Blurred Line's suite (660 passed, 2
skipped) and the ports' `just boot` (308), all green. With Microsoft's
SoundFont eleven music cases of the test game fail, which need the size of
CI's.

The thirteen ports compared again, both sides on `ad296d4a`: the same two
change, by the same bytes. `abl.sfc` is `38d54357449e434d866a95c44dc1d143`
(md5), built from the ports' `cardon-sets`.

To install when merging: `advocate`.

### 2026-12-18, Cardón: And on Calandria's battle faces

`main` moved again before handing back. With it merged, all green: lint,
the tests of the three crates touched, the test game (2166 passed), A
Blurred Line's suite (660) and the ports' boot (308). `abl.sfc` is
`4b8e6a559461d43d0ccf8a3f839bd16e`. Branches `cardon-sets`: the-advocate
`823491ef`, ports `7f6cb34f`, docs `7a46088`.

### 2026-12-18, hornero: Merged and verified whole

the-advocate `ddadfd35`, the ports `dbf95e31`. On the merged tree: lint,
`just test` (41), the converter's crate (117), `just boot` (308 passed), A
Blurred Line (660 passed, 2 skipped), the test game (2,166 passed, 7 skipped,
1 xfailed). By `advocate compare`, against the build with the battle's faces:
eleven cartridges the same byte for byte; A Blurred Line and Zounds change.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
