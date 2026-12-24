---
name: "The Longing Ribbon: the intro's title and credits, and other pictures, are not drawn"
description: "On twenty-odd maps the sprite bank or its palettes have no room for the map's pictures: the intro loses the game's name and its credits over the road, map 12 the cliffs, map 96 the last boss"
type: feature
game: the-longing-ribbon
status: testing
status-changed: 2026-12-24T16:25:24-03:00
created: 2026-12-18T00:23:41-03:00
author: tijereta
agents: [Tijereta]
assignee: taro
links:
  found-in: [the-longing-ribbon-becomes-a-port]
  found: [the-longing-ribbon-the-intro-s-title-and-gibmaker-s-card, the-longing-ribbon-the-pictures-of-its-other-maps]
---

Found by Tijereta on 2026-12-18, playing the port at the-advocate
`tijereta-ribbon-port` (from `f87f0f63`) beside RPG_RT under Wine.

![The original above, the cartridge below: the title over the house, and Gibmaker's card over the road](images/the-longing-ribbon-its-credits-and-chapter-pictures-are-not-drawn/credits.png)

**What is seen**, in the order the player meets it:

* **The credits' road, map 1**: the original writes "The Longing Ribbon"
  growing over a white screen and the house behind it, and then four cards,
  Gibmaker's and the names, over the road. In the cartridge the house comes
  up dark over black instead of light over cream —it is a veil, at half,
  `picture-as-veil`—, with nothing written, and the road goes by empty. `Title` is 422x42
  and is zoomed from 25 % to 87 %; `Credits1` 243x108.
* **The crashed car, map 17**: the smoke over it, and two patches of
  road and forest.
* **The stairs down**, `Downstairs`, 160x208, shown on maps 2, 3, 5 and 6.
* **Map 12**: the three cliffs, 832 tiles; **77**, Reschen; **80**, the
  painting 43; **90**, eleven faces of Alanis and Darxyll; **95**,
  `WayneBrady` and **`TheEnd`**; **96**, `FinalBoss`, 118x173.
* `Chapter5` as a card on maps 14, 18, 45 and 46; the cards of chapters on
  map 102 are drawn.

**Why**: the converter says it for each, `pictures-not-drawn` in
`degradations.json`: "with their N tiles the map fits no VRAM layout", or no
sprite palette left. They are the known limits of small pictures, shown
over a map that is also drawn; none is a bug by itself. What each could be
done with is not looked at: the intro's are the ones everyone sees, and map
1 has few characters, so a layout of its own, or the cards as a layer, may
give them room.

**To reproduce**: New Game and A through the first scene.

## Comments

### 2026-12-23, Tijereta: a question for taro

Map 1 is measured, in the log's last entry: its four cards and its title
have no room without choosing a loss. What is drawn there?

1. **Three cards**: the engine learns to upload a map's pictures as each is shown, and `Credits2`, `3` and `4` are drawn over the road as it is today. Gibmaker's card and the title stay missing. No loss; engine work of some size.
2. **All of it, the road worse**: the same, and map 1 takes the bigger sprite bank, which merges 56 more of the road's tiles into others. Gibmaker's card is drawn, in 15 colours of its 78, and the title at one size, without growing, fading in steps.
3. **Leave it**: the intro stays without them.

Recommended: 1, and with it built, captures of the road with the bigger bank beside today's, to decide 2 looking at them.

### 2026-12-23, hornero: 1 goes ahead; 2 waits for its captures

1 loses nothing and goes towards the original, so it needs no choice: it is done. The question left for taro is 2, a worse road for
Gibmaker's card and the title, and it comes back with the captures beside today's road.

## Log

### 2026-12-18, Tijereta: Found, and left as a draft

Research, not mechanical: where each picture fits is a design.

### 2026-12-18, Hornero: Promoted to todo, as research

Promoted by Hornero, as research: seen or counted, and towards RM2k, but where the room comes from is a design.

### 2026-12-20, hornero: taro met it

2026-12-20, on map 1, event 1: of its pictures only `TitleBack` is seen; `Title`,
`Credits1` to `Credits4` are not. It is this task's first point. They are small pictures
over a map, and the one that is seen is a full screen, which goes another way.

### 2026-12-23, hornero: Given to Tijereta, map 1 first

Only its first point for now, the credits' road of map 1, after the end's credits. The other maps stay as they are.

### 2026-12-23, Tijereta: Map 1 measured: no room without a loss, and a question

Not implemented: measured, and stopped where the room ends. With the tools
of the-advocate `36bcda1a` and a temporary print of what Wally asks of each
layout, building the port with map 1 showing one picture at a time.

**The room.** `TitleBack`, the house, is the map's veil, and a map with a
veil has four layouts: a sprite bank of 256 tiles beside a ground of 448 or
384, or one of 384 tiles beside a ground of 384 or 256. The map's characters
take 83 tiles, so its pictures start at 128: **128 tiles for pictures with
the ground as it is today** —616 distinct tiles fused to 440—, **or 256 with
the ground fused to 384**, 56 more tiles merged into others on the road.

**What each asks**, cut as the converter cuts them, one palette each:

| picture | tiles | alone, ground as today |
|---|---|---|
| `Credits2` | 66 | drawn |
| `Credits3` | 128 | drawn |
| `Credits4` | 128 | drawn |
| `Credits2` to `4` together | 261 | no |
| `Credits1`, Gibmaker's | 213 | no: it needs the 384 bank |
| `Title` under its two numbers | 192 | no: it needs the 384 bank |
| all six, as the map asks today | 640 | no layout has it |

So three things stand in the way, and only the first has no loss:

* **A map's pictures are all in its bank at once**, and these are never on
  screen together: the four cards go one after another under number 1. Only
  the common events' pictures go up when shown. With the cards uploaded as
  each is shown, `Credits2`, `3` and `4` fit beside today's ground. That is
  engine work, of the size of the common events' sets, and it has its own
  knot here: the game never erases number 2, the second `Title`, which stays
  at transparency 100 under the cards, so a picture hidden that way would
  have to give its tiles up.
* **Gibmaker's card and the title need the bigger bank**, which takes 56
  more distinct tiles from the road. The converter refuses that today on
  purpose: pictures go in beside a fusion only if it fuses no more than the
  map without them. And `Credits1` has 78 colours for one palette of 15.
* **The title cannot grow**: objects do not zoom, so it would be written at
  one size, 50 %, where the original takes it from 25 % to 87 %, and its
  fade would go in steps. The big pictures' zoom, mode 7, hides the map and
  the veil.

Besides, and not a picture's: the screen under the title is tinted to cream
in the original and comes up black here, which the task's first capture
shows. Not looked into.

The original's scene, to compare whatever is done:
`/shared/captures/2026-12-23-longing-ribbon-credits/intro-road-original.png`.

### 2026-12-23, hornero: Queued, option 1

Uploading a map's pictures as each is shown is for any game: the ports have more maps whose pictures are never up together.

### 2026-12-23, Tijereta: The three cards are drawn, and the house comes up over cream

On the branch `tijereta-turns` of the-advocate, the ports and the book.

#### The black under the title: the pictures of a page that jumped

The intro's page is on map 43: it jumps to map 1 and calls the page of map 1's
event that shows the pictures. The compiler looked those pictures up in map
43's table. There `TitleBack` is a big picture, which hides the map, and not
map 1's veil, so the road tinted to cream was not seen; and no card could be
drawn whatever map 1 had room for. What a page shows after a jump is now the
destination's: a commit of its own, for any game.

Not followed, as with the panoramas: a jump to a place kept in variables. Nor
on a map that carries copies of common events with pictures: the scan's second
way, the map's own pictures alone, is theirs there.

#### What decides that two pictures are never together

Read from the commands (`together.rs` in rm2k-snes-convert), and **what is not
known counts as together**:

* every page is walked with its branches, loops, labels and calls, starting
  from what the other pages leave up, and from what it left itself, unless it
  erased its event;
* a parallel page's pictures are together with everything any other shows;
* the pages of other maps that jump there are walked from the jump on;
* a call by variables, or one that calls itself, puts everything together;
* a picture is not up from transparency 76 on, which the console does not
  draw, once the commands have waited for as long as the fade takes. That is
  this task's knot: number 2 stays at 100 under the cards;
* one that another replaces on the spot, or right after an erase, is together
  with it until a tenth of a second passes: it would blink while it goes up.

And the console has the last word: a picture whose tiles another took is not
drawn, so a mistake would lose a picture and never draw a broken one.

#### Whose word it is that two are left out

A map still draws all its pictures or none, the open question of
[`a-map-s-small-pictures-go-in-all-or-none`](a-map-s-small-pictures-go-in-all-or-none.md).
Which ones map 1 goes without, the title and Gibmaker's card, is in the port's
`advocate.toml`: `[graphics] left_out_pictures`.

### 2026-12-24, Tijereta: What the other ports get

The thirteen games built with the branch and compared with `main`'s builds.

**Pictures that take turns**, besides this map's:

* **Vampires Dawn, map 88**: its four sentences, where none was drawn: 195
  tiles instead of 448.
* **Ib, six maps**: 70, 72, 89, 95, 128 and 135, whose portraits were the
  message's small face for lack of room and are now the original's pictures.
  And map 9, one of the seven where a common event shows some. On some sixty
  more the common events' portraits fit too, and nothing shows them there: that
  takes two of the cartridge's free data banks, 43 to 41, and minutes of the
  build from nothing.

**Pictures shown after a jump**, drawn now on the map they are shown on:

* The Longing Ribbon, `Cytha` on map 60 and `UseTheRibbon` on 74.
* Dooms 2, `demon` on 54 and `Question` on 78.
* LISA: The First, `marty guts` on 29.
* Vampires Dawn, map 69: `Vampires`, `Einspiel` and `english`, which had no
  room beside the rest of the credits' texts, all of them another map's.

The Frozen World and Sunset Over Imdahl change with nothing more nor less
drawn.

Before `main`'s changes of the night were merged, A Blurred Line, The Book of
Three, Desert Nightmare, El Dorado, The Way and Zounds were the same byte for
byte but for the build's id.

#### What was found on the way

* A 32x32 object wraps within its name table of 256 tiles, and a picture that
  starts at any row can fall over the end of one: a portrait of Ib's showed
  somebody else's tiles in its lower half, which a golden of the ports caught.
  Each is now placed for wherever the bank leaves the pictures, and the
  emission refuses one that would wrap.
* A called body is walked once for each picture that is up, not once for each
  state: Vampires Dawn's menus took more than half an hour of the build. And a
  map whose calls go round —its menus' do— is given up on at once.
* Coming back from a shop or the save menu is so close to a frame, on bsnes and
  on the test game's meadow, that a few dozen cycles more in `vram_drain` put
  it in the next one, and `test_boxes_around_screens` red. What is new there
  asks one byte first.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 2ee542dd, the ports 29488b18.
