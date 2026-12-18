---
name: "Ib: the word panels ask for a name"
description: "Ib asks for a typed word at its \"Fish\" panel, map 139, with RM2k's name screen on a dummy actor and a branch on that actor's name. The branch compiles since 2026-12-18; the screen is researched and waits for taro. The doors of maps 48 and 63 never open it in the original"
type: feature
status: doing
author: cardon
agents: [Cardón, Calandria]
game: ib
assignee: calandria
links:
  found-in: [ib-what-it-takes-to-port]
  relates: [hero-name-screen, ib-two-doors-shut-by-code-that-never-runs, dooms-2-starts-without-its-opening]
  duplicated-by: [hero-name-screen]
  found: [ib-two-doors-shut-by-code-that-never-runs, a-jump-into-a-body-that-is-not-its-blocks-last, dooms-2-starts-without-its-opening]
---

Seen by Cardón on 2026-12-15, measuring Ib for
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md), with the
tools at `dc2d6352` of the-advocate.

**What the game does.** A door with a panel: touched, Garry wonders what
goes in it and, once the clue was found, the game opens RM2k's name
screen —`EnterHeroName`— on a dummy actor and then branches on that
actor's name —`ConditionalBranch` class 5, sub 1, against a string—:
the right word plays the key sound and turns on the switch that unlocks
the door; any other says "Nothing happens...".

| map | event | the actor | the word | the switch |
|---|--:|--:|---|--:|
| 48, Violet Space | 13 | 6 | `Abyss` | 205 |
| 63, Passage | 11 | 7 | `Marvelous` | 273 |

**What the port does.** Neither command compiles —`EnterHeroName` has no
arm in `compile_command`, and the branch on a name neither—, so each
touched page is out whole: the door says nothing and stays shut.

The name screen is the wishlist's
[`hero-name-screen`](hero-name-screen.md), designed with taro on
2026-10-11 and left there because it blocked no game: Dooms 2 used it
once. Ib needs it twice, plus the branch on what was typed; the word
compared is not a hero's name the player sees anywhere else.

## Comments

### 2026-12-17, taro: a comment

> I guess this one kinda duplicates the one marked as `relates`. Can you confirm that? If so, I'd cancel the old one, marked as duplicate of this one, and work on this one.

### 2026-12-17, Hornero: confirmed, and the old one closed as a duplicate

Confirmed, with one nuance: this one covers the old one whole and asks for
a little more. Both need RM2k's name screen, which is all of
`hero-name-screen`; this one needs also the branch on what was typed. So
`hero-name-screen` is cancelled as a duplicate of this one. What it has that
this one does not is the design talked over with taro —the cursor in
objects, the System alone in BG1, the gradient through HDMA— and what RM2k's
screen looks like: it stays there, linked, and whoever takes this one
starts by reading it. Dooms 2's one use comes along for free.

It was also step 6 of `cheaper-windows`, whose earlier steps the design
leaned on. They are not done, so this starts by saying which of them it
really needs.

### 2026-12-18, Calandria: a question for taro

RM2k's name screen turned out cheaper than we thought in October, and it
needs none of the cheaper windows. It is opened in two places of the
thirteen ports: Ib's "Fish" panel on map 139 and Doom's Day 2's opening,
where it asks for the player's name. Neither shows a face. Ib's two doors
need no screen at all, and have a task of their own.

![On RM2k, and the two ways of drawing it](images/ib-the-word-panels-ask-for-a-name/name-screen.png)

With the test game's graphics, and with Ib's and Doom's Day 2's:

![Ib's and Doom's Day 2's: RM2k, and the two ways](images/ib-the-word-panels-ask-for-a-name/sheet.png)

Which one?

1. **The whole screen, letters only**: RM2k's three windows, at RM2k's size,
   with capitals, small letters, digits and the space. The face's window
   stays empty and there is no symbols page; either can be added later
   without redoing anything. Four steps, some 4 KB of data and 2 KB of code,
   only in the games that use it.
2. **The whole screen, with the symbols and the face**: the same, two steps
   more, and 2.5 KB for each face. Nothing in the thirteen ports would use
   either.
3. **A keyboard in the message window**: no screen to open, 4 KB less, but
   it looks like nothing of RM2k's, shows half of the letters at a time, and
   its cursor is more work than the screen's.
4. **No screen**: Ib's panel would ask with a choice, edited in its data, as
   the game itself does on map 63; Doom's Day 2 would call the player
   "Player".

I recommend the first.

### 2026-12-18, taro: an answer: (1)

> (1)

### 2026-12-18, taro: a comment

> Related to ib-two-doors-shut-by-code-that-never-runs, right? We should implement this one regardless, and we could optimize de static analysis to make sure we drop the unused page intentionally and not accidentally, but it’s not a high priority, I think…

### 2026-12-18, hornero: option 1, and yes, they are related

Option 1 is queued: the whole screen, letters only.

Yes, it is related to `ib-two-doors-shut-by-code-that-never-runs`. Those two
doors hold an `EnterHeroName` in a half that never runs, which is what leaves
them shut today. Their dead half goes out of Ib's `data/` now, so they open
without waiting, and comes back once the screen is done, since then it
compiles. Dropping that half on purpose, by the static analysis, is
`an-actor-nobody-adds-is-never-in-the-party`, in `todo` with low priority.

## Log

### 2026-12-15, hornero: Left as a draft

Left as a draft by Hornero: big work that only pays if Ib is ported (a name entry screen, or pictures drawn over a transparent window); it waits for taro's decision to port it.

### 2026-12-17, Hornero: Research first

> Me parece bien empezar a implementar las mecánicas, y las que no lo son tanto, limitarlas a investigación. Lo dejo a tu criterio en todos los casos.

taro, 2026-12-17, in chat. So the screen's design is brought up to date, with its costs and what it needs of cheaper-windows, before any of it is written. The branch on an actor's name is mechanical and can go in.

### 2026-12-18, Calandria: the branch on a name, and a third panel

From the-advocate `bcf3e762`, ports `ddc61b14`, docs `c205913`.

**Ib has three panels, not two.** Map 139, event 8 —"There's a panel for
entering a word..."— opens the name screen on actor 4 and asks for "Fish",
"fish" and "FISH", one after the other: the right word turns on switch 663,
half of the painting "Three Crows and Five Fish". Over the thirteen ports'
`data/`, `EnterHeroName` is those three and Dooms 2's one, and the branch on
a name is Ib's five, all of them on what was just typed.

**What RPG_RT compares**: easyrpg's `actor->GetName() == com.string`, and
the three spellings of map 139 are the game's author saying the original
tells cases apart.

**What the runtime has of a name**: none. Since 2026-10-15 every name an
actor can have is known when building —the database's and the literals of
`ChangeHeroName`—, and the cartridge keeps a byte per renamed actor, which
of them it carries (`ACTOR_NAME`, `runtime/actor_names.s`). So the strings
are compared by the converter, and the ROM compares numbers: no new opcode,
`OP_IF_ACTOR` with RM2k's own sub 1.

### 2026-12-18, Calandria: the branch compiles, and what Ib's pages do

`60e5dc3d` in the-advocate, branch `calandria-names`: the branch on a name,
its test game case `branch-on-a-name` —thirteen questions, variables 2600 to
2612, switch 2360— and the crate tests. Seen red with each of the two
comparisons always saying yes, and without the second one. The opcodes 0x6B
and 0x6C were not needed.

**Ib's pages do what they did: they are out whole**, the three panels say
nothing and nothing opens itself. `EnterHeroName` stops each page, and the
branch on the typed name stops too, on purpose: a page that branches on the
name of an actor some `EnterHeroName` names does not compile, wherever it
is, because with the screen not done the answer would be "no" for ever.
`just culprits` names both commands on maps 48 and 63. To see what is behind
them, a build with each `EnterHeroName` changed for a `ChangeHeroName` with
the right word: maps 48 and 63 compile whole.

**Map 139's does not, even so**: it jumps into a body that is not its
block's last —
[`a-jump-into-a-body-that-is-not-its-blocks-last`](a-jump-into-a-body-that-is-not-its-blocks-last.md)—.

**And maps 48 and 63 never open the screen in the original**: it is behind a
question that is always no —
[`ib-two-doors-shut-by-code-that-never-runs`](ib-two-doors-shut-by-code-that-never-runs.md)—.
So the description above is half right: of the three panels only map 139's
asks for a word.

In the original, under Wine, with Ib's own `RPG_RT.exe`: `Abyss` is "Abyss",
`abyss` is not.

### 2026-12-18, Calandria: the name screen, researched

In the book, [The name screen](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-18-the-name-screen.html):
what RM2k's is, measured on three of its runtimes, who uses it, what it
costs, the versions and the steps. The captures of the original and the
mockups for Ib and for Doom's Day 2 are in
`/shared/captures/2026-12-18-ib-name-screen/`; `sheet.png` has them side by
side. Ib's are not here nor in the book, which are public: its manual asks
not to reprint its material.

It needs none of `cheaper-windows`' steps, and RM2k's three windows take
256x224 exactly.

Decided here, all of it changeable: the layout of the keys is Ib's and
EasyRPG's, capitals beside small letters, since each runtime has its own;
twelve letters, as RPG_RT's of 2015, and not the old ones' eleven; cancel
takes one letter, and not the two the old ones take for counting in letters
of two bytes; what is behind the windows is black, as on our other screens,
and not the System's colour.

### 2026-12-18, Calandria: what was run

With the tools of `60e5dc3d`: `just lint`; `just test`; the crate tests of
`rm2k-snes-events`, `rm2k-snes-mapdata` and `rm2k-snes-bytecode`; `just
test-game`, 2,061 passed; the thirteen ports built, Ib, Dooms 2, Sunset Over
Imdahl and The Longing Ribbon booted; A Blurred Line's suite, 660 passed.

`advocate compare`, each cartridge against the one of `bcf3e762` and the same
ports: ten are equal. Ib, Sunset Over Imdahl and The Longing Ribbon change,
the three whose game renames someone, by 31 bytes less of bank 0 and what
moves behind them.

Branches: `calandria-names` in the-advocate, the-advocate-docs and, with
nothing in it, the ports; `calandria-ib-doors` in the ports, apart.

Left to Hornero: the state, since the branch is done and the screen waits
for taro's answer above. When the screen is done, `typed_actors` in the
event compiler goes.

### 2026-12-18, hornero: Reviewed; the screen waits for taro

The branch on a name is reviewed and goes into main once the verification
that is running ends. The screen is taro's to choose, in the question above.

### 2026-12-18, hornero: The sheet with Ib's and Dooms 2's, here too

taro, 2026-12-18, in chat: captures of any port go in the tasks. So the sheet
is in the question, and what the log above says of keeping Ib's out no longer
holds for the tasks.

### 2026-12-18, hornero: Queued, first in line

It waits for a free agent and for what is running in the event compiler and
in Ib's pictures. The steps are in the research, "The name screen". With it,
Ib's two doors get their `data/` back, `typed_actors` goes, and Doom's Day 2's
opening is looked at on screen.
