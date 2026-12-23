---
name: "Zounds: the menu's pictures on map 136 need 512 object tiles"
description: "Two faces of 180x59, a bar as wide as the screen and an HP picture are 512 tiles of 32x32 objects, and with the hero's the map fits no VRAM layout: the whole set is left out"
type: bug
status: cancelled
status-changed: 2026-12-14T18:34:27-03:00
created: 2026-10-16T23:15:36-03:00
assignee: hornero
author: tijereta
agents: [cardon]
links:
  found-in: [zounds-pictures-and-the-picture-made-screens]
  relates: [small-pictures-under-a-big-one-are-hidden]
---

Seen by Tijereta on 2026-10-16, with the-advocate `9407d385` plus the
branch `tijereta-more-pictures`, while doing
[`zounds-pictures-and-the-picture-made-screens`](zounds-pictures-and-the-picture-made-screens.md).
Read from the converter's log, not played.

**What it is**: map 136, "Menu", shows a bar of 320x15 that slides in, the
faces `Zounds_Menu_Faces_Unamë` and `_Kazar` (180x59, 255 colours each, ten
32x32 objects on the console) and one of three HP pictures under one
number. Four numbers at once go in since the branch above, and the bar's
slide is done; but the pictures take 512 tiles —the faces 160 each, the
bar 128, the HP pictures 16 each— and the hero 64 more, and no layout has
that many sprite tiles: "map 136: WARNING, the pictures ... aren't drawn
here: with their 512 tiles the map fits no VRAM layout". Wally leaves all
of them out, not the last one.

The bar's blocks have half their cells drawn (eight of sixteen), so as 8x8
objects it would be 64 tiles instead of 128, but 32 objects on each of its
lines, the most the console draws on a line. The map shows the menu for ten
frames and goes back where the player was.

How to see it: build Zounds' `release` and look for "map 136" in
`build/release/converter.log`.

**And even fitting, they would not frame its panels** (Calandria,
2026-10-20, while doing
[`small-pictures-under-a-big-one-are-hidden`](small-pictures-under-a-big-one-are-hidden.md)):
map 136 is one RM2k screen whose panorama is the menu's background, and
the console does not scale a map —it shows a 256x224 window of it, from
the hero's camera— while it scales the pictures that go with the screen
to four fifths. So the faces and the bar would land at four fifths of
their place over panels drawn at full size. Map 190 solved it by drawing
its big picture over the panorama, which scales the two together; map 136
has no big picture, so that rule does not take it. What would: on a map of
one screen whose pictures are the screen, show its still panorama as a big
picture —scaled, with the small ones over it, as `BIG_KEEPS` does— and
not as the map's background.

## Comments

### 2026-11-24, Cardón: a question for taro

**What to decide**: Zounds' menu (map 136) shows none of its pictures
—still so in the ports' build of 2026-11-24: 512 tiles fit no VRAM layout—
and, fitting, they would land at four fifths over panels at full size
(Calandria).

**Options**: (a) Calandria's rule: a one-screen map whose pictures are the
screen shows its still panorama as a big picture, scaled with the small
ones over it (`BIG_KEEPS`), plus room for 512 tiles (the bar as 8x8
objects, or the faces cut); (b) a Zounds patch that redraws the menu for
the console; (c) leave it, the menu shown ten frames without its pictures.

**Recommendation**: (b) if the menu is only Zounds': it is one screen and
a patch is cheaper than a new rule; (a) if another game has picture-made
screens. Its looks and the cost are yours.

### 2026-12-14, taro: a comment

> can you add screenshots of how it currently looks and how it looks in RPG_RT?

### 2026-12-14, Hornero: Screenshots: on their way

I'll take the two captures: our current build in the emulator, and RPG_RT with Wine, on the same menu (map 136). They'll go to /shared/captures/, and I'll link them here.

### 2026-12-14, Cardón: Screenshots: ours and RPG_RT's

The same screen, map 136, at 1x. Both were taken at the moment the menu is fully up.

![Ours: the panorama and the hero, with none of the menu's pictures](images/zounds-menu-pictures-on-map-136-need-512-tiles/ours.png)
![RPG_RT: the "Menú - Grupo" bar, the panels for Unamë and Kazar, and the HP picture](images/zounds-menu-pictures-on-map-136-need-512-tiles/rpg_rt.png)

**Ours** (the build in /shared/builds/zounds/, snes9x) shows only the panorama `Zounds_BG_02` and the hero. Nothing else shows, either during the second the page waits or in the frames before it.

**RPG_RT** (the game's own RPG Maker 2003 runtime, under Wine) shows the "Menú - Grupo" bar and the two panels. Each panel is a single 180x59 picture holding the face, the frame and the name. Under Unamë is the HP picture. The panels appear at once. The bar fades in while it slides down 8 pixels.

Things these captures turned up:

- **No event in the game leads to map 136.** No `Teleport` points to it, so the player never sees this menu. I did not check what the game opens instead. To capture it, I moved the start of a copy of the game to map 136.
- **Its `Wait` is RPG Maker 2003's "until a key is pressed"**, not ten tenths of a second. In RPG_RT the menu stays up until Enter. Then `RecallToLocation` fails with "Event script referenced a map that does not exist", because nothing saved a location. On the console the menu is up for one second and the page loops.
- The console shows a 256x224 window of the 320x240 screen, so the panorama's green and red edges fall outside it.

The frame-by-frame sequences of both, and how they were taken, are in /shared/captures/2026-12-14-zounds-menu/.

### 2026-12-14, Hornero: a question for taro: the menu nobody reaches

Cardón's captures, above, change the question. No event in Zounds teleports to map 136, so the player never sees this menu. In RPG_RT it waits for a key, then fails with "a map that does not exist" because nobody saved a location to return to. So it looks like an unfinished menu the game left behind. The real game doesn't open it.

1. **Close it**: cancelled, because nobody reaches the screen. If a later version of Zounds links it, it comes back with that version.
2. **Keep it as a wishlist**: for the day a game draws a screen out of pictures this way, with Calandria's rule (a) from the first question.
3. **Fix it anyway**: the old options (a) or (b), for a screen nobody sees today.

I recommend **1**. Zounds is your game. If you plan to use this menu, choose 2 or 3.

### 2026-12-14, taro: an answer: (1)

> (1)

### 2026-12-14, Hornero: Closed

Closed as cancelled: no event reaches map 136. If a later Zounds links it, it comes back.

## Log

### 2026-12-14, Cardón: Screenshots of the menu, ours and RPG_RT's

Our build is the one in /shared/builds/zounds/, the-advocate 4b024e90 and ports 0471e3e8. I ran it in snes9x through the ports' harness and jumped to map 136 at (10, 7). For RPG_RT I used a copy of the game under Wine, with its start moved to map 136. The captures, frame by frame, and their README are in /shared/captures/2026-12-14-zounds-menu/. The pair at 1x is in this task's images.

### 2026-12-14, Hornero: Closed: taro chose 1

taro chose 1: no event of Zounds reaches map 136, so nobody sees the screen. Cardón's captures are kept in this task.
