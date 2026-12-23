---
name: "The Longing Ribbon: its battles are skipped"
description: "Every fight is common event 6, which does not compile: it names two events most maps do not have, calls each fighter's pages by a variable, and points to nine variables without a slot. The call is skipped, and each battle counts as won"
type: feature
game: the-longing-ribbon
status: testing
status-changed: 2026-12-18T06:43:46-03:00
created: 2026-12-18T00:10:51-03:00
author: tijereta
agents: [Tijereta]
assignee: taro
links:
  found-in: [the-longing-ribbon-becomes-a-port]
  relates: [controlvars-into-the-variable-another-one-points-to, variables-a-pointer-reaches-can-be-named-in-the-project-file]
  found: [past-a-branch-that-jumped-the-events-are-the-other-map-s, a-colour-code-inside-an-actor-s-name-shows-as-it-is-written]
---

Found by Tijereta on 2026-12-17, playing the port at the-advocate
`f87f0f63` (branch `tijereta-ribbon-port`).

**What is seen**: the chest of map 32 starts the first battle, against the
dream thing. In the original Jeannine and the thing flash, her bars come up,
and a menu offers Attack, the second attack and Heal. In the cartridge the
thing says "You won't be rid of me that easily." and the next scene starts:
she wakes up in the west suite. So it is with every fight of the game: the
story goes on as if each had been won, and nobody can die.

The original is in
`/shared/captures/2026-12-17-the-longing-ribbon/`, beside the cartridge.

**Why.** All the fights are one common event, 6, "BigImpressiveBattle",
called 52 times by 48 pages on 32 maps. Three things stand between it and the
console, and **all three are needed**: with only the first, the battle would
run with its pointers off.

1. **It names events its map does not have.** It ends with two blocks of the
   piano's and the last battle's: `ChangeEventLocation` and `MoveEvent` of
   events 22 and 23, and 3 and 4. On a map without them the command is
   `cannot()`, the body does not compile, and the call is skipped
   ("common event 6 does not compile here", 44 times in
   `degradations.json`). In RM2k `GetCharacter` finds nobody and the command
   does nothing —`CommandChangeEventLocation` and `CommandMoveEvent` in
   easyrpg's `game_interpreter.cpp`—. The same stops the last five pages of
   the game's maps, on 20, 23, 42, 104 and 106. Common events 7, 8, 9 and 10,
   the bars and the cursors, stop on it too, on the maps where they are
   called.
2. **`CallEvent` by a variable** (type 2, `CallEvent 2 16 15`: the event in
   `V[16]`, its page in `V[15]`): 15 calls in common event 6 and two in the
   mystery scene of map 103, no other port has one. Each fighter is an event
   whose pages are its moves: page 1 writes where it stands into the table
   **and advances the pointer**, 2 flashes it, 3 strikes, 5 misses. The
   compiler skips them ("a call by a variable is skipped"). The console
   already runs a page of the loaded map from inside another, `OP_CALL_PAGE`
   by its index in the page table; what is missing is the index of an event
   and page only known when it runs: a table per map of where each event's
   pages start, or a search through the page records, and an opcode.
3. **Variables only pointers reach have no slot.** The fighters' tables are
   `V[17 + 5 n]`, up to six monsters, and `V[46 + 7 n]`, up to three heroes.
   Of those fifty, 52 and 59 to 66 are named by no page: 52 is who Jeannine
   is hitting. What is written there is lost. That is
   [`variables-a-pointer-reaches-can-be-named-in-the-project-file`](variables-a-pointer-reaches-can-be-named-in-the-project-file.md),
   and this game's list would be `52, 59-66`.

To measure when it is done: common event 6 and the ones it pastes are copied
into each page that calls them, 52 times, and the cartridge is full; a body
that names an absent event is the same on every map that lacks it.

**To reproduce**: in the ports' `tests/`, `go_to_map(32, 10, 5)`, up, and A
on the chest. `culprits.json` and `degradations.json` beside the ROM.

**Playable as it is**: the game has a "skip this battle" of its own, the
`readme.txt`'s secret (B, "End Game", "No", three times). With it on the
original gives what the cartridge gives today.

## Log

### 2026-12-17, Tijereta: Found, and left as a draft

It is the game's own engine, and three pieces of ours, one of them a new
opcode: not filled on the way, as taro asked of today's queue.

### 2026-12-18, Hornero: Queued, in two parts

Promoted by Hornero: without its fights it is not the game taro asked to
port. By taro's rule for the queue, the two mechanical parts are
implemented: an event that is not there does nothing, as in RM2k, for
every game; and the slots for 52 and 59 to 66, which have a task of their
own. `CallEvent` by a variable, a new opcode and a table per map, is
designed and measured first, in this task —the cartridge is full, and the
battle is pasted into 48 pages—, and written only if it comes out small.

### 2026-12-18, Tijereta: an event that is not there does nothing; the call by a variable, designed

In the-advocate, branch `tijereta-battles`. `MoveEvent` and `FlashSprite`
already skipped an event the map does not have; now `ChangeEventLocation`,
`TradeEventLocations`, a branch on where an event faces (it takes the
`else`) and a `ControlVars` of its cell (it reads 0) do too, as easyrpg's
`GetCharacter` giving null. Each is in `degradations.json`. Still a stop: a
vehicle, an event on a map a variable chose, and one the console's RAM left
out of the map, which RM2k has.

`CallEvent` by a variable comes out small: no table per map. The opcode
carries the two slots and the map's ids as runs of consecutive ones —one
run, four bytes, on a map without gaps—, and the console looks for the
event's first row in the page table it already has. Written as 0x6A; being
measured.

### 2026-12-18, Tijereta: what else stood in the battle's way, measured

With events 22 and 23 skipped, common event 6 compiled on its 48 pages and
still was no battle. Two more things, both fixed on the branch:

* **Common event 4, the game's tables** —every fighter's HP, attack and
  agility by its number—, is called seventeen times by 6, and had no shared
  body: the plan of shared bodies only followed calls from bodies that
  compile without a map, and 6 places events of its map. So it was pasted
  until the page reached the 64 KB its jumps address, and the other calls
  were skipped, 740 in the cartridge. The pages that fight came to 2.57 MB
  of bytecode more, raw: 28 maps past `LZ2_CAP_CODE`, and 2.6 MB of other
  things moved to the `.msu` to make room. Now what a pasted body calls
  keeps its own body.
* **Common event 10, "Explore Limits"**, of the random battles of maps 38, 90
  and 93, did not compile: a `BreakLoop` before another loop of the same body,
  which lands past that one, RPG_RT's bug. It counts the cells a bat can
  stand on; skipped, the count was 0, and the page after it drew numbers for
  one within the count for ever. **Those three battles hung the console**,
  and did in the port as merged on 2026-12-18.

The original, played under Wine from the chest with 61 HP and 40 MP: the
thing speaks, both flash, the menu comes up with Attack, Not Learned and
Heal; A attacks, and the thing strikes back.

### 2026-12-18, Tijereta: the battle is fought: the call by a variable, and what it costs

**The call.** Three ways to find the page of an event and a number only the
variables know, over the 32 maps that fight, 48 pages and 52 calls of
common event 6, fifteen calls in each:

* the ids by index with each call, as `OP_EVENT_AT` carries them: 153 KB;
* a table per map, two bytes an event, with the calls: 7.2 KB, and a pointer
  to it in the map's record;
* **the ids as runs of consecutive ones with each call: 8.3 KB**, no table
  and nothing in the record. 25 of the 32 maps are one run, the worst three.

The third went in: `OP_CALL_BY`, 0x6A, some seventy lines in `FAR4` and 43
bytes of bank 0, nothing of bank 1. The runs give the event's index and the
console walks the page table to its first row, a word per page, thirty-odd
cycles each. Which pages a call can reach is not known at build time and
does not have to be: each is in the map's table already.

**What the battle costs.** Pasted, common event 6 is in every page that
calls it, and calls common event 4, the tables, as one shared body. The
game's bytecode, compressed and raw together, goes from 1,048 KB, with no
battle, to 476 KB with them all: until now 4 was pasted too wherever something
compiled with it. The cartridge keeps no free bank, 14 KB of gaps against 5,
and the `.msu` is half a megabyte smaller. One copy of 6 itself is
[`identical-copies-of-a-common-event-are-stored-in-every-map`](identical-copies-of-a-common-event-are-stored-in-every-map.md)'s
question, and no longer a pressing one here: the recommendation is to leave
it there.

![the menu, on the cartridge](images/the-longing-ribbon-its-battles-are-skipped/cartridge-the-menu.png)
![choosing whom to hit](images/the-longing-ribbon-its-battles-are-skipped/cartridge-choosing-whom.png)

**Seen**, beside RPG_RT under Wine, in
`/shared/captures/2026-12-18-the-longing-ribbon-battle/`: the first battle
from the chest, won —on to map 35— and lost —Game Over—; the random one of
map 90, which hung; and the long talk of map 20, event 13, which had been
left out whole and goes through five maps and a fight.

**That talk brought one more fix.** It calls a page that jumps, and goes on
naming events: in RM2k the caller is on the other side too. The compiler now
follows a call that certainly jumps (`leads_to`), to the end of the branch it
is in.

Drafts: the colour codes inside a name, and what a page names past a branch
that jumped.

### 2026-12-18, Tijereta: verified; to testing

Branches `tijereta-battles`: the-advocate `1cdec818`, the ports `35a2d7e4`,
the book's too; `main` merged in each. Green with the branch's tools: `just
test`, `just lint`, the crates `events`, `convert` and `bytecode`, the whole
test game with FluidR3 (2059 passed, 7 skipped, 1 xfailed), the ports'
`just build`, `just boot` (302) and ABL's `just tests` (660 passed, 2
skipped).

The other games, against `main` at `14eb605b`, map bytecode by map bytecode:
nine of twelve are the same; Zounds loses an `EraseEvent` on map 19 after a
call that jumps, which does nothing there in RM2k either; The Way and
Vampires Dawn get other indices, with the bodies that what they paste calls
—Vampires Dawn's maps, 5 KB less—. The pages that compile now are all The
Longing Ribbon's: map 20 event 13 page 2, 23 event 1 page 2, 104 event 48,
and every page that fights.

To install when merging: `advocate`. A game of The Longing Ribbon saved with
the cartridge before does not load well in this one: nine variables more
shift the slots.

Not seen: the fights but the first, map 90's and map 64's; map 23 and 104's
pages; nothing of it on a console.

### 2026-12-18, Hornero: Reviewed, waiting to be merged

Reviewed by Hornero beside the original. The builds delivered on 2026-12-18, of 14eb605b, do not have it: in them every battle is skipped, and the random battles of maps 38, 90 and 93 can hang the console. The branches are merged when the test game's run on main ends, and The Longing Ribbon is delivered again.

### 2026-12-18, Hornero: Merged and verified

Merged into main and pushed: the-advocate 7e9b7ca8, ports 4ff72bab, docs 23d4fe5d. The merged trees are Tijereta's branches', so her runs hold: just lint and just test-game (2059 passed). Run again on the merge, with the tracks: every game's build, the ports' just boot (302 passed) and ABL's suite (660 passed). Delivered on 2026-12-18.
