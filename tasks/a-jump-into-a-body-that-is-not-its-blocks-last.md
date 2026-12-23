---
name: "A jump into a body that is not its block's last leaves the page out"
description: "JumpToLabel from an else into the body above it, or from a choice's option into an earlier one, stops the page, though RM2k's answer is known: the block's other bodies are skipped. Ib's third word panel and its flower on map 33 are out for it"
type: bug
status: testing
status-changed: 2026-12-18T12:41:14-03:00
created: 2026-12-18T09:56:04-03:00
author: calandria
agents: [Calandria, Cardón]
game: ib
assignee: taro
links:
  found-in: [ib-the-word-panels-ask-for-a-name]
  found: [the-culprits-report-counts-out-a-page-the-cartridge-has]
---

Found by Calandria on 2026-12-18, at the-advocate `bcf3e762` and the ports
`ddc61b14`, doing
[`ib-the-word-panels-ask-for-a-name`](ib-the-word-panels-ask-for-a-name.md).

**What was seen.** `just culprits` in `ib/` counts three pages that "stop at
the page as a whole", with no command to blame:

* map 139, event 8, the panel that asks for "Fish": the branch on "Fish"
  has `Label 1` in its body, and its `else` asks for "fish" and "FISH" and
  jumps there. With its `EnterHeroName` changed for a `ChangeHeroName`, to
  see what is behind it, the page still stops;
* map 33, event 41, pages 1 and 2, the flower that asks for the rose: from
  the second option of a choice it jumps to a label in the first one's.

**Why it stops**: `label_targets`, in the event compiler, takes a jump into
a block only if the label is in its **last** body. After another body come
the block's others, and whether RM2k runs them depends on the sub-index the
last block at that indentation left; here they are always skipped.

**When it is known.** If the jump comes from **another body of the same
block**, that body was entered, and entering one clears the sub-index —
easyrpg's `CommandOptionGeneric`, "clear the subidx to skip all other
options"—, so the rest is skipped, which is what the ROM does. Both of
Ib's are that. A jump from outside the block is the case the rule is
right to refuse, unless something in between left the sub-index clear.

**In the other ports**, pages that stop as a whole, by each one's
`culprits.json`, not looked at one by one —a page can stop so for other
reasons—: The Way 15, 13 of them of map 47; The Longing Ribbon 14; The
Frozen World map 1 event 25; Vampires Dawn one common event, 51.

## Log

### 2026-12-18, hornero: Promoted, and Cardón takes it

Promoted by Hornero: reproduced with its two pages, and what RM2k does with a
jump between bodies of the same block is known. Only that case; a jump from
outside the block stays refused.

### 2026-12-18, Cardón: What RM2k does, asked of RPG_RT, and which pages need which rule

Worktrees in `~/scratch/cardon/bodies/`, branches `cardon-bodies`, from
the-advocate `2a757517` with `calandria-names` merged (`a091fb86`), the ports
`ddc61b14` and the docs `4f67ed1`.

**The claim above is short by one case.** A jump between two bodies of a block
finds the sub-index clear *if the first body was entered by its block*. If it
was itself jumped into past a false branch with no `else`, the leftover
travels along, and the `else` runs a second time. So every way through the
page has to be followed, not only the jump. Asked of RPG_RT, The Frozen
World's, under Wine, with test pages written by hand: it agrees with easyrpg's
source in all of it, that case too.

**Where the two part**: an indent the page has written nothing at. Easyrpg
says clear; RPG_RT reads whatever its memory had: after a common event that
left `else`s at nine indents, the next one found one at an indent it had never
been in. Ib's flower is that, on both its pages: its first option jumps into a
choice inside the other, whose indent nobody wrote. Page 1, driven on Ib's own
RPG_RT, twice in a row: "Give", then "Don't give", and the flower laughs and
the player is let go: the options after it are skipped.

**Which rule stops each page that "stops as a whole"**, over the thirteen
ports: all but one are a `JumpToLabel`.

| Pages | What they are | The sub-index |
|---|---|---|
| Ib, map 139 event 8; map 33 event 41 pages 1 and 2 | between bodies of a block | clear; on map 33, never written |
| The Longing Ribbon, 14: 4/3/4, 7/6/2, 30/1/3, 31/2/2, 34/12/6, 35/4/3, 36/8/7, 36/40/1, 37/5/6, 37/24/1, 38/12/2, 47/3/2, 52/4/2, 53/1/2 | from outside: from a branch's body into the true body of a later one | clear |
| The Way, map 47, events 70, 280 to 284, 286 and 288 to 293 | from outside: from a branch into the next battle's victory | clear |
| The Way, map 51 event 22 | from outside, back into a choice's option | clear |
| The Way, common event 40, and Vampires Dawn, 51 | from outside: from a branch into the true body of a later one | clear |
| The Frozen World, map 1 event 25 page 1 | not a jump: see its draft | — |

So the pages that jump **from outside** need it as much as Ib's, 30 of them
against 3, and for all 30 it can be proved: a jump from inside a body at that
indent, of any block, finds it clear, since going into that body cleared it.
That is the same question, asked by the same walk, so it is done here too. One
from outside that may find anything else stays refused, and no page of the
thirteen games has one.

### 2026-12-18, Cardón: It compiles, and the pages that come in play

`rm2k_rules::leftovers` says what each `else` or option finds in its indent's
number, following `whereabouts`' walk, which now knows the battle's branch
too; `label_targets` asks it. A jump into a body that is not the last compiles
if the number is clear on every way there, or if it is between two bodies of
one block and nothing wrote the indent. The walk and the runtime agree on
these jumps: both go from the end of the body to the end of the block.

**The test game**: `jump-into-a-body` and `jump-between-options`, ten jumps.
The same two pages, run on RPG_RT under Wine, left the numbers the test
expects. Seen red with the tools of before, both pages left out; green in
snes9x and in bsnes.

**Played, in the ports** (`/shared/captures/2026-12-18-jumps-between-bodies/`):

* Ib's flower: refused, given the rose, given the bouquet; as on its own
  RPG_RT, page by page. `test_ib_flower.py` in the ports plays the three.

  ![The flower of map 33 asks, Garry warns, and it asks again](images/a-jump-into-a-body-that-is-not-its-blocks-last/ib-the-flower-refused.png)
* Ib's panel of map 139, in a copy of the data with its `EnterHeroName`
  turned into a `ChangeHeroName` to "fish": it jumps to "Fish"'s answer, turns
  switch 663 on and the painting changes. In the port it still waits for the
  name screen.
* The Way, the thirteen enemies of map 47, which did nothing when touched:
  with the game's "no battles" switch on, the reward at once; with it off, the
  battle.

  ![An enemy of map 47 with the battles off, and with them on](images/a-jump-into-a-body-that-is-not-its-blocks-last/the-way-an-enemy-skipped-and-fought.png)
* The Way, map 51, the sword aura's mirror: it asks, and with no flow to
  choose it jumps back into the option and asks again.
* The Longing Ribbon, its key on maps 36 and 37, "Key does not fit." and the
  talk of the treasure hunt; and its companion's page on map 4, which now
  follows where the heroine goes, as eleven others like it.

Not seen on a screen: The Way's common event 40, the injuries of its battles.

**Found**:
[`the-culprits-report-counts-out-a-page-the-cartridge-has`](the-culprits-report-counts-out-a-page-the-cartridge-has.md),
The Frozen World's page of the list, which is in the cartridge.

### 2026-12-18, Cardón: The thirteen games, before and after

The same tools with the old rule and with the new one, every page's bytecode:

* **In**: Ib's two of map 33, The Longing Ribbon's 14, The Way's 14 of maps 47
  and 51 and its common event 40, Vampires Dawn's common event 51: the pages of
  the table and no other. Ib's panel of map 139 stays out for its
  `EnterHeroName`. None goes out.
* **Changed**: in The Way, map 12 event 10, which has common event 40 pasted
  in: 56 instructions more, its body. The rest that differs in Ib, The Way and
  The Longing Ribbon is numbers: texts, sounds, shared bodies and route
  graphics that come after the new pages'.
* **The other nine**, The Frozen World's too, give the same ROM and the same
  `.msu` byte for byte by `advocate compare`.

So The Frozen World's page of the list compiled already: only the report says
otherwise.

### 2026-12-18, Cardón: Verified, and what merging it takes

With `.local-tools` of the branch: `just lint`, `just test`, the crate tests of
`rm2k-rules`, `rm2k-snes-events`, `rm2k-snes-convert` and `wally`, the whole
test game, 2079 green on both cores, and A Blurred Line's suite, green. Ib,
The Way, The Longing Ribbon and Vampires Dawn built and played by the ports'
tests: 75 green; the six that failed ask for Desert Nightmare and Zounds,
which were not built there and whose ROMs do not change.

To merge: `cardon-bodies` of the-advocate (with `calandria-names` in it), the
ports and the docs, and `just install advocate`. No opcode, no RAM, nothing in
`runtime/`, no golden. Used of the numbers handed out: variables 2680 to 2686
and switches 2440 and 2441; variable 2699 is read and never written.

### 2026-12-18, hornero: Verified on main

the-advocate `248264ec`, ports `972bff61`, pushed: lint; `just test`, 38; the
ports' boot, 307; A Blurred Line's suite, 660 passed and 2 skipped; the test
game, 2,083 passed.
