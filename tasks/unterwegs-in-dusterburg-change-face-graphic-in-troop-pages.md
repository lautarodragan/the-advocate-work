---
name: "Unterwegs in Düsterburg: ChangeFaceGraphic leaves its troop pages out"
description: "1,348 ChangeFaceGraphic in the game's troop pages, the battle's talk, leave 570 pages out —521 for that alone—: of the 866 troop pages, 200 compile"
type: feature
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-18T21:41:00-03:00
created: 2026-12-16T10:14:19-03:00
assignee: taro
author: chaja
agents: [Chajá, Calandria]
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
  found: [a-battle-s-box-draws-no-colour-and-does-no-wait, a-battle-s-line-past-52-letters-loses-its-end]
---

Found by Chajá on 2026-12-15 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take.

**What is seen**, in the build's `culprits.json` (`just culprits`):

    troops: 866 pages, 200 compile, 87 with a trigger the ROM cannot look at, 0 stop at the page as a whole
       10130 ChangeFaceGraphic              1348    570     1348    521      49        0
       13210 ChangeBattleBG                   45     15       45      7       8        0
       13310 ConditionalBranchB             1732    304       58      0      40        0

The game's bosses and story fights talk: a troop page sets the speaker's
face and shows a message, turn after turn. On map pages `ChangeFaceGraphic`
compiles —20,458 of them, the game's every line—; in a troop page it is
the culprit of 570 pages, 521 of them for nothing else. So most of the
battle's dialogue is not there. `ChangeBattleBG`, 45 uses on 15 pages, is
the next.

**What is right**: RM2k shows the face in the battle's message as it does
on the map; what the engine's battle box does with a face is what needs
deciding first, if it has room for one.

**How to reproduce**: the ports' `chaja-uid`, `just build` and `just
culprits` in `unterwegs-in-dusterburg/`.

**As it is now**: the test game's battle with faces, and Vampires Dawn's
Abraxas and Aysha as they open the fight, put into it by hand on the beach.

![The test game's Council: a face on the left, on the right, the last page's, under a tint, cleared, and on the map after the battle](images/unterwegs-in-dusterburg-change-face-graphic-in-troop-pages/the-council.png)

![Vampires Dawn's bosses talking in battle, each with their face](images/unterwegs-in-dusterburg-change-face-graphic-in-troop-pages/vampires-dawn.png)

## Comments

### 2026-12-17, taro: a comment

> Implement if possible, document why we can't otherwise.

### 2026-12-17, Hornero: that way

Queued that way: it starts by looking at whether the battle's box has room for a face, in VRAM and in CGRAM, with the numbers here. If it does, it is done; if it does not, the why goes in the book's divergences. It reaches every game with a face in its troop pages, not only this one.

## Log

### 2026-12-17, Hornero: Research first

> Me parece bien empezar a implementar las mecánicas, y las que no lo son tanto, limitarlas a investigación. Lo dejo a tu criterio en todos los casos.

taro, 2026-12-17, in chat. So the room for a face in the battle's box is measured; implemented at once only if it turns out to fit with nothing to choose.

### 2026-12-18, Calandria: there is room, on every battle and with nothing to give up

Measured on the-advocate `38928622`, the ports `80fca466` and `chaja-uid`,
before writing it and then with it.

**Who has it.** `ChangeFaceGraphic` in the troops' pages, from each build's
`culprits.json`: four of the thirteen ports, and this game.

    game                  uses  pages  pages it alone keeps out
    Vampires Dawn          126     26  26, every page that has a trigger
    The Way                 21      9   9
    Dooms 2                 11      3   3
    The Longing Ribbon       2      2   0
    Unterwegs            1,348    570 521
    the other nine           0

**What RM2k does** (easyrpg-player): `Scene_Battle`'s message window is the
map's, `Window_Message`, 320x80 at the bottom, so the face is 48x48 at (16,
16) of it, on either side, and the text starts 72 pixels in. The state is the
map's one, `Game_System`'s: `Scene_Battle`'s constructor clears it, and in a
battle nothing else does —`Push` and `OnFinishStackFrame` ask for
`!IsBattleRunning()`—, so it stays from a troop's page to the next, and past
the battle for the map's page that started it. The lines of the fight are
`Window_BattleMessage`, with none.

**The text**: the band under the scene is 256x96 on every battle, with the
text where the map's window has it, so the face goes at the same place and
leaves the text the same 168 pixels of 240. It is RM2k's own cost.

**VRAM**: a face is 1,152 bytes at 4bpp, the place of 18 of the 192 tiles the
battle's windows have. Their System says how many they take, not the troop
nor the backdrop, which have a stretch of their own: 10 to 125 in the
thirteen ports (The Way's 125 the most), where two faces, 36, fit. This
game's System takes 173, so here they go off the end of the text's pairs,
219 left of 255; the lists that ask the most ask for 162.

**CGRAM**: no entry is free —text 0 to 31, backdrop 32 to 127, seven battlers
128 to 239, windows 240 on—. But on the 96 lines of the band nothing uses the
backdrop's nor the battlers', and the face starts sixteen lines under its
top: the map's trick, fifteen colours by HDMA, one a line, and back on the
fifteen after it. The battle only uses HDMA channel 5. With the `.msu`'s
backdrop, 96 colours and not 16, it is the same: the entries are a battler's.

**Objects**: the battle has none —no animation is drawn in it—, so the face
is objects, over the window, and the text layer does not know of it.

### 2026-12-18, Calandria: done, as objects, with two places

the-advocate `calandria-battle-face`. No opcode taken (0x6D is free) and none
of the numbers handed out; the test game has three new enemies, 21 to 23, and
troop 28.

**The runtime**, `battle_face.s`: the face is thirty-six 8x8 objects over the
band's window, with the tiles the map's faces have. Two places in VRAM, so the
next box's face goes up while the last one shows, and the two change in the
vblank the text does. Its colours are the map's trick on the first battler's
palette, HDMA channel 7: one a line before the face, and the battler's back
after it, as the screen has them, under a flash or a tint.

**The cost in the vblank**: 144 bytes of OAM when the face changes; 384 of
tiles in each of three for a face not in VRAM, only with room left. Measured
with eight enemies of seven drawings, both cores, with and without MSU-1: it
ends by line 251 of 261. No more frames anywhere: the tint's copy, at first in
every frame of a flash, cost `test_battle_flash.py` a frame, so it is done
only with a face up.

**The compiler**: a troop whose pages name no face has the whole line in its
boxes; one that names any has 168 pixels until a page says. And a map's page
that starts a battle no longer lays what comes after out beside the face it
had before, which the battle clears.

**What it found on the way and is fixed**: the troops' boxes kept the marks of
`\c`, `\s` and the waits, which the battle drew as two letters each, cutting
the line by as many, though the book said they were dropped. It was Zounds'
stealing, whose items are in colours, and would have been Vampires Dawn's
bosses. They are dropped now.

**Pages that compile now**: Vampires Dawn 26 of the 26 with a trigger, The Way
48 of 48, Dooms 2 4 of 4, Unterwegs 721 of 779. The Longing Ribbon's two have
other obstacles. Unterwegs was judged on `chaja-uid` with its retouched game:
its cartridge still does not link, for
`unterwegs-in-dusterburg-the-msu-sound-effect-tables-pass-a-bank` —102,908
bytes now, with the pages that came in—, so its faces were not seen.

**What is not as in RM2k**, in the book, "What faces do not model": the face
comes up when the entry's mosaic is over, not in it; it leaves before the
battle does after a `TerminateBattle`; and a face's transparent pixels have
the map's window behind, which is stretched over sixteen lines less.

**Not covered by any suite**: the faces off the end of the text's pairs, which
only Unterwegs' System asks for. `test_troop_faces.py` was run once with that
layout forced, on both cores, and passes. Nor was the original compared under
Wine: what RM2k does is read from easyrpg-player.

Captures: `/shared/captures/2026-12-18-faces-in-battle/`.

### 2026-12-18, Calandria: main merged, the whole suites; to testing

On the-advocate `21201cde`, with `main` `ad296d4a` merged, and the ports
`6ef0b6b5`, all with the tools of the branch:

- the test game whole: 2,160 passed, 7 skipped, 1 expected to fail;
- the ports' `just boot`: 309 passed;
- A Blurred Line's suite: 660 passed, 2 skipped, after one red:
  `test_jumps_between_banks.py` asks for each file's data bank, and
  `battle_face.s` was not in its list. The ports' branch,
  `calandria-battle-face`, is that and has to go in with the tools';
- `just lint`, `just test` and `just rust-test`: green. No old golden moved.

**To install when merging**: `just install advocate`. The book's branch is
`calandria-battle-face`.

### 2026-12-18, hornero: Merged and verified whole

the-advocate `b0341441`, the ports `b86b2001`. On the merged tree: lint,
`just test` (41), the converter's crate (117), `just boot` (309 passed), A
Blurred Line (660 passed, 2 skipped), the test game (2,160 passed, 7 skipped,
1 xfailed). The thirteen ROMs change, as the runtime does. That a battle
clears the face was checked in easyrpg-player, `scene_battle.cpp:63`.

### 2026-12-18, hornero: Delivered

In `/shared/builds/` since 2026-12-18, the thirteen games, the-advocate `b0341441` and the ports `b86b2001`; every ROM and `.msu` compared with the build byte for byte.
