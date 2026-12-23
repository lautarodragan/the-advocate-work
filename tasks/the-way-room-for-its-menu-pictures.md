---
name: "The Way: room for its menu's pictures"
description: "Research: what it takes for a game's picture menu to be drawn on any map, by taking the map's sprites off while it is open, against redoing it as a ShowChoice"
type: research
status: testing
status-changed: 2026-12-11T10:20:24-03:00
created: 2026-12-11T10:06:15-03:00
author: hornero
assignee: taro
agents: [Hurón]
links:
  relates: [the-way-its-main-menu-is-not-drawn-on-52-maps]
  found: [the-way-its-menu-s-screens-are-not-drawn]
---

Asked for by taro on 2026-12-11, answering
[`the-way-its-main-menu-is-not-drawn-on-52-maps`](the-way-its-main-menu-is-not-drawn-on-52-maps.md):

> Let’s do (1) but also create a research task for (2).
>
> Queue this one, and the research afterwards or in parallel.

That task's option 2. The Way's main menu (common event 135) is five
pictures picked with the arrows. On 52 of its 53 maps the sprites have
no room for them besides the map's own, so the menu opens unseen. Option
1 redoes it as a `ShowChoice`. This research measures the other path:
giving the pictures the room while the menu is open, by taking the
map's sprites (or other VRAM) off and bringing them back when it closes.

**What to measure**, generically and not only for The Way:
- what the pictures need (VRAM, palettes, OAM);
- what is free while a menu of pictures is up, and what could be freed;
- what it costs in ROM, runtime and frames to free it and bring it back;
- how the converter would know which common events are such menus.

Each path's limit counts as much as its code. Frozen World and Desert
Nightmare have picture menus too, and are worth checking.

The result is a page in the book's `research/`, with its date and commits,
and a recommendation.

## Log

### 2026-12-11, hornero: Opened by Hornero from taro's answer

Queued: taro asked for it afterwards or in parallel with option 1.

### 2026-12-11, hornero: Taken for Hurón

From the-advocate d2e6c40e, ports 5ba72754, book f14c488. Test-game map, if needed: Map0081.

### 2026-12-11, Hurón: Built the three games and read what the converter already says

Worktrees: the-advocate detached at d2e6c40e in ~/scratch/huron/menu/the-advocate (read only, and a throwaway test that cuts groups of pictures with the converter's own `for_map`, not committed); ports branch `huron-menu-room` at 5ba72754 in ~/scratch/huron/menu/ports (only built, nothing committed); book branch `huron-menu-room` at f14c488 in ~/scratch/huron/menu/docs.

Built The Way, Frozen World and Desert Nightmare there with the global tools (d2e6c40e), all from the cache. What the logs already say:

- **The Way**: common event 135 is copied into 52 of the 53 maps and its pictures are drawn on none of them ("no room besides its own", all 52). As a set going up when shown it is not even tried: the set gathers every body 135 calls, 26 common events, **1783 tiles**, past the 512 the objects name.
- **Desert Nightmare**: its menus are 320x240 pictures in the background layer (common 12: "every picture big"); the only small one is common 14's map cursor `Kartencursor`, 1 tile, copied into 181 maps and blind on some, and as a set it fits 115 of 189 maps: palettes, not tiles.
- **Frozen World**: common 15 is a `ShowChoice` since the patch (task frozen-world-the-b-menu-is-blind-on-the-maps-without-room); its original showed three pictures under one number, 320 tiles as a copy, blind on 22 maps.

The Way's menu tree: 135 shows numbers 16-20 and erases them before each screen it calls (170 notches, 189 auras, 212 stats); the screens use numbers 8-20, so never more than 13 pictures at once.

### 2026-12-11, Hurón: The research page, the draft for the screens

Book branch `huron-menu-room` (from f14c488): `src/research/2026-12-11-room-for-a-menu-of-pictures.md`, in SUMMARY and research/README, relative links checked and `mdbook build` clean; and a Known issues line in The Way's page for the screens. Ports branch `huron-menu-room`: nothing committed, only built. the-advocate: nothing committed; the throwaway test that cut the groups lives only in a detached worktree and goes with it.

#### What was measured

Cut with the converter's own `pictures::for_map` (a throwaway test in rm2k-snes-convert), keys and toned numbers as the event compiler gathers them; 135's whole tree gives the log's 1,783 tiles exactly.

- The Way's main menu (135 alone): 5 pictures, 41 objects, 71 tiles, **5 palettes** (each of its numbers is toned, so none shares). The notches screen 961 tiles / 22 palettes, the auras 1,088 / 19, the stats 64 / 1.
- Fits, main menu: beside the bank 0 of 53 (estimate), palettes lent with tiles beside the bank 37 of 53 (estimate), sprites off 53 of 53 (exact). Frozen World's old menu: sprites off 146 of 155 whole, 155 of 155 a picture at a time. Desert Nightmare's map cursor: 115 of 189 today (emission), 189 with the sprites off.
- Frames at picc_drain's 2 KB a vblank: main menu up in 2; the bank back in 1 to 8, or 2 black frames with the screen off as a big picture's erase does; the palettes only, 1 vblank.
- The screens behind the menu: a 320x240 background under number 8 and a 320x150 panel under 9 up together (the layer holds one), ~870 distinct tiles per background, 131 of 256 named picture files missing from the game.

#### Conclusion

Keep the ShowChoice; ShowWindow if the look is wanted back; freeing the sprites only for a menu of art a window cannot stand for, and palettes first. Split the sets per screen anyway. The screens are a new draft, `the-way-its-menu-s-screens-are-not-drawn`, with a question for taro.

### 2026-12-11, hornero: Merged

Merged by Hornero: the book `af6faf2` (the page `research/2026-12-11-room-for-a-menu-of-pictures.md`) and this repo. No code changed, so no suite was run. `mdbook build` is clean and the page's relative links resolve. The new draft `the-way-its-menu-s-screens-are-not-drawn` already carries its question for taro.
