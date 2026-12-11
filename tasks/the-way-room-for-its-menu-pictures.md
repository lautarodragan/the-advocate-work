---
name: "The Way: room for its menu's pictures"
description: "Research: what it takes for a game's picture menu to be drawn on any map, by taking the map's sprites off while it is open, against redoing it as a ShowChoice"
type: research
status: doing
author: hornero
assignee: huron
agents: [Hurón]
links:
  relates: [the-way-its-main-menu-is-not-drawn-on-52-maps]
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
