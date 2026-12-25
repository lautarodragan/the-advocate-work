---
name: "The letters of a bare message go on black over a panorama"
description: "On a map whose panorama is BG2 —mode 3—, a message without its background shows the panorama beside its letters but not under them: each letter's cell is black where the map has no ground. A Blurred Line's farewell to Lashe City, map 64, and the beach, 205"
type: feature
status: testing
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-12-23T01:09:25-03:00
author: calandria
assignee: taro
agents: [Calandria, Cardón]
game: abl
links:
  found-in: [a-panorama-is-black-behind-a-message-without-its-background]
  relates: [ib-the-floor-is-black-behind-return-to-title-where-it-is-the-panorama]
---

RM2k writes the text straight over the sky. The console shows the sky beside
the letters since
[`a-panorama-is-black-behind-a-message-without-its-background`](a-panorama-is-black-behind-a-message-without-its-background.md),
and the cells the letters are in go over black.

![Map 64 as it is now, and with the sky composed under the letters](images/the-letters-of-a-bare-message-go-on-black-over-a-panorama/now-and-with-the-sky-under-the-letters.png)

**What was tried** (right, above): the way message_layer.s puts the layer above
under the letters, over the panorama's tiles. It breaks in two places:

* **The sky comes out in front of the wall.** A letter's cell has priority, to
  be over the ground, and what is composed into it has it too; the panorama is
  behind the ground. It would serve only in cells where the ground draws
  nothing, which the console would have to find out cell by cell.
* **The sky's palettes are full.** To leave the text its five colours, map 64's
  merges 25 of its own, up to three steps of 31 apart and some losing their
  tint: past what the layer above may lose today, and all over the map, with a
  message or without. Map 205's merges 20, one step apart at most.

The attempt also left some letters' cells black that should have had the sky,
and why was not looked into.

**Who has it**: of the ports whose boxes type no colour, A Blurred Line's maps
64 —3 boxes— and 205 —8—, and The Frozen World's 138 —1—. Counted over their
`data/`, played only on 64. On maps 13, 241 and 303 the panorama scrolls on
its own, and the whole line is still black, as on Lisa's 42, whose sky does.

## Comments

### 2026-12-23, Calandria: a question for taro

What to do with the cells under the letters:

1. **Leave them black**: as it is now. Nothing is lost on the map, and the
   patch is as wide as the words.
2. **The sky under the letters where there is no ground**: the way above,
   with the ground looked at cell by cell. The sky loses shades on the whole
   map, 25 on 64, and it costs code and vblank that are not measured.

I recommend the first: it is three scenes, and the second pays with the sky
of the whole map.

### 2026-12-24, taro: a comment

> Showing them as they are is not good enough. If there's no way out, it's better to show it as a normal text box (fully opaque), and log a warning instead. We should at least be able to statically detect these cases and log them.
>
> But, looking at ABL's map 64, why can't we flatten everything down to bg1 (both rpg maker background layers and the panorama), keeping the events in the object layer and only the text in bg2?
>
> In the case of map 205, the beach scene, I suspect the panorama never really shows at all. `Map 0236 "Kersh On The Overlook", event 0002 "EV0002" at (0, 0), page 1, line 65: Teleport: 0205:Beach Scene (10,14)` takes you to the beach scene at position (10, 4). I'm not sure but I think the top 6 rows (grass and the panorama) are never actually seen. Hard to detect statically, but if you can confirm this with the original, we can just edit the data and remove the panorama from that map. (If this is so, we also don't need the grass tiles, and there's a weird event with a graphic of fire, EV0001, which we also do not need, and doesn't make a ton of sense anyway — probably leftover stuff).
>
> In TFW's map 128, "Second Lag" of the "Temple of the Sky", can the panorama be seen at all? In the editor, it looks like it's always covered, 100%, and I don't see the events changing the chipset.
>
> Map 13, Breach Cave 2's panorama is just a black image. I think we could just turn it off and nothing would really change. It look like it's there just to render the transparent tiles black instead of magenta. Or did you mean ABL's 13? The Hover-Tram scene? If it's the "TALAN received BUSINESS CARD" message you're talking about, that one shows perfectly fine, because the panorama isn't showing on those rows. See bug-reports-etc/abl/hover-tram-txt/.
>
> ABL's maps 241 and 303 seem to be the same map, copy-pasted, to be used in different scenes. Map 241 doesn't seem to have any transparent ShowMessage. except `Map 0241 "Tram to Prima", event 0001 "EV0001" at (0, 0), page 1, line 46: Message Options: Transp, Center, Fixed, Halt Processes`, which is followed by a `Map 0241 "Tram to Prima", event 0001 "EV0001" at (0, 0), page 1, line 47: Tint Screen: (R0,G0,B0,S100), 1.0s (Wait)` that makes the screen completely black. Same goes for `Map 0303 "Tram to Prima", event 0001 "EV0001" at (0, 0), page 1, line 4: Tint Screen: (R0,G0,B0,S100), 0.0s`. I just looked at those two maps in the original under wine, and no "transparent" message is seen at all, because both show over complete black. I guess these two cases are just false positives, and that's OK, although we might be losing colors needlessly in them. Should be fairly mechanical to statically detect these cases (at least the trivial ones, ignoring parallel events etc).
>
> I haven't seen Ib's one.

### 2026-12-24, hornero: taken, with your order of preference

Cardón takes it, in the order you give:

* **Map 64 flattened into BG1**: from its data, the map is one screen, 20x15,
  and its panorama neither scrolls nor loops, so the panorama and the map can
  be one picture. What it costs in tiles and colours is measured first.
* **Map 205**: whether its first rows are ever seen is confirmed with the
  original. If they are not, the panorama, the grass and EV0001 leave the
  port's `data/`.
* **The Frozen World's 128 or 138**: the task named 138; both are looked at.
* **Map 13** is A Blurred Line's Hover-Tram, and by your captures its message
  is fine. **241 and 303**: false positives, as you say. The three have to
  come out of the count, 241 and 303 because the screen is black.
* **Where there is no way out**: an opaque box, and a warning in the build.

### 2026-12-24, taro: a comment

> > The Frozen World's 128 or 138: the task named 138; both are looked at.
>
> 138 is `Second Leg`, so I guess my 128 was a typo but I actually looked at the right map in RM. 128 is `Desolation Plains 8e`, which doesn't have a panorama, so it was my mistake.

### 2026-12-24, hornero: 138, then, and what Cardón has found so far

Thanks: 138, "Second Leg". From Cardón's notes, on a branch not merged yet:

* **138's sky is seen** in the original, over half of the map. What looks
  covered in the editor are the ChipSet's transparent tiles. The map scrolls
  and the sky does not, so they cannot be one picture, and its message gets
  an opaque box and a warning.
* **Map 64 goes as one picture, as you proposed**, and its sky keeps more
  colours than it does today.
* **Map 205's first rows are seen**: near the start of the scene the camera
  pans up over the grass, the sky and the fire, for four boxes. So its data
  stays as it is.
* **241 and 303 are over black**, as you said, and so are 268 and 301.

It was cut by the usage limit with the code written and its tests half way.
It goes on after the bugs you reported today.

## Log

### 2026-12-23, Calandria: Opened

Found doing the cells beside the letters.

### 2026-12-24, Cardón: the facts, before any code

**Map 205: the first rows are seen.** The original in Wine (the 2015
runtime, the game started on the map where 236 leaves the hero): lines 28
and 29 of event 3's first page put the camera back and pan it up fifteen
rows, and "Do you still have it?" and the three boxes after it are over the
grass, the sky and the fire, until line 49 pans down again. The fire,
EV0001, is on the horizon there. So **the data stays as it is**. And the
bare boxes of the map, the end of the scene and the bucket's, are with the
camera at rows 13 to 29, where there is no sky: they were never over it.

![The original: 205 panned up, 205's bare box, and The Frozen World's 138](images/the-letters-of-a-bare-message-go-on-black-over-a-panorama/the-original-205-and-frozen-world-138.png)

**The Frozen World: it is 138**, "Second Leg", by its number in the map
tree; 128 is another map, with no panorama. Its sky is seen, over half of
the map: the tiles that look like a cover in the editor are the ChipSet's
transparent ones. "All HP Recovered." is over the sky in the original. The
sky stays with the screen and the map scrolls, so they are not one picture.

**Map 64 as one picture**: the converter already draws a panorama into the
map where the map is one screen and the panorama does not move, and it had
tried it here: 611 tiles at 8 bits, against the 544 a layout gives at most.
Apart, the sky's 1,182 cells are already grouped into 573, and its 133
colours are 59.

**Over black**: 241 and 303, as taro says, and in A Blurred Line also 268
and 301, read in their commands. Map 13's box is where the ground covers the sky.

**The count was short**: it left out the maps whose panorama goes
"flattened", which is BG2 all the same. A Blurred Line's 1, 95, 109 and 126
have bare boxes and are among those.

### 2026-12-24, Cardón: one picture, or a box

**Map 64 goes as one picture**, by a rule and not by its number: where a
message without its background has the panorama behind its letters, and the
panorama does not move against the map, the two are drawn together in BG1, if
that is no farther from RM2k's drawing than the panorama apart and the sprites
lose nothing by it. 64 fuses 165 of its 611 tiles, and measures 3.53 against
4.02 apart; its sky is no longer grouped in half of its cells, and its battle
animation has a row of blocks more. In the most tiles a layout gives it would
fuse 68 and measure 1.63, and the animation would have one row of its three.
At 4 bits nothing is fused, it measures 1.70 and looks worse: its clouds are
in blocks.

![The original, before and now](images/the-letters-of-a-bare-message-go-on-black-over-a-panorama/64-original-before-now.png)

**Where they cannot be one**, a box with its background, and a WARNING in the
build with the map, event, page and line. The runtime leaves the text bare on
a screen tinted black.

**Shades lost for nothing**: the layer above was arranged for the text on
every map of a game with one bare message. Now only on the maps that can show
one, followed page by page and map by map, since `MessageOptions` lasts.

### 2026-12-24, Cardón: which messages are in a box, and what was run

**In a box now**, by the build's log: A Blurred Line's 126, twice, 109, twice,
95, four times, and 1, "Stored Narration", which looks like a
leftover, not checked; The Frozen World's 138;
LISA: The First's 42; Sunset Over Imdahl's 60; The Longing Ribbon's 64 and 74;
and The Way's 7, 12, 13, 16, 20, 23, 28, 29, 31, 33, 38, 44 and 46. In 126 and
95 the whole of each line was black, with the sky gone from side to side.

![A Blurred Line's 126, 109 and 95, each before and now](images/the-letters-of-a-bare-message-go-on-black-over-a-panorama/abl-boxes-126-109-95.png)

On 109 the sky is black where the letters are, and they were fine: the box is
only the rule, which does not look at the panorama's colours.

**As one picture**, besides 64: The Longing Ribbon's 67 to 73, whose fire is
under the words now. 97 was too, and is not: its messages are a common event's.

**A choice never takes a box**, Hornero's: it carries the panorama beside its
letters, as Ib's "Return to title?" does. No golden of the ports' boot changes.

**Shades lost for nothing**: three of A Blurred Line's maps and two of The
Frozen World's no longer merge colours of their layer above. The other maps
that merge can find the window without its background, left so by a page
before.

Captures: `/shared/captures/2026-12-24-letters-over-a-panorama/`.

### 2026-12-24, Cardón: coded

Run on `cardon-bare-letters`, with `main` in: the test game, 2826; every port
builds; the ports' boot, 655, with no golden changed; A Blurred Line's suite,
660, and one red, map 64's arrival, which is this change and has its new
golden, run again with its file; just test, lint and rust-test. The new tests
were seen red with the tools before.

Not looked at on the screen: Sunset Over Imdahl's 60, whose way in the harness
does not reach, The Longing Ribbon's 64 and 74, and The Way's boxes but 29's,
33's and 7's. No test asks for a map that loops, nor for a panorama that moves
against the map without a page that swaps it.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 3baefc0e6, the ports 78c9753e.
