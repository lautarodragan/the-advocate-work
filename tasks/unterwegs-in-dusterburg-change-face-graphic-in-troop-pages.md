---
name: "Unterwegs in Düsterburg: ChangeFaceGraphic leaves its troop pages out"
description: "1,348 ChangeFaceGraphic in the game's troop pages, the battle's talk, leave 570 pages out —521 for that alone—: of the 866 troop pages, 200 compile"
type: feature
game: unterwegs-in-dusterburg
status: doing
assignee: calandria
author: chaja
agents: [Chajá, Calandria]
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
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

## Comments

### 2026-12-17, taro: a comment

> Implement if possible, document why we can't otherwise.

### 2026-12-17, Hornero: that way

Queued that way: it starts by looking at whether the battle's box has room for a face, in VRAM and in CGRAM, with the numbers here. If it does, it is done; if it does not, the why goes in the book's divergences. It reaches every game with a face in its troop pages, not only this one.

## Log

### 2026-12-17, Hornero: Research first

> Me parece bien empezar a implementar las mecánicas, y las que no lo son tanto, limitarlas a investigación. Lo dejo a tu criterio en todos los casos.

taro, 2026-12-17, in chat. So the room for a face in the battle's box is measured; implemented at once only if it turns out to fit with nothing to choose.
