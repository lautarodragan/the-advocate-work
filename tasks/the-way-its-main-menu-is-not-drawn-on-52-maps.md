---
name: "The Way: its main menu is not drawn on 52 maps"
description: "The game's own main menu is five pictures picked with the arrows (common event 135); on 52 of its 53 maps the sprites have no room for them besides the map's own, and the menu opens unseen"
type: bug
status: doing
author: tijereta
assignee: chaja
agents: [Chajá]
links:
  found-in: [the-way-ported]
  relates: [the-debug-screen-cannot-be-opened-where-the-menu-is-closed, the-way-room-for-its-menu-pictures]
---

Seen by Tijereta on 2026-12-10, in `converter.log` of the-way's
`release`, with the-advocate `c7e52759` (branch `tijereta-the-way`) and
the ports' branch `tijereta-the-way`. Not played up to it.

**What the game does**: the menu is its own. Common event 134,
"CALL MAIN MENU", is parallel and turns switch 322 on. Common event 135,
"CHOICE MAIN MENU", autostarts on it, shows five pictures
(`MainMenuBladeArtPic`, `MainMenuAurasPic`, `MainMenuNotchesPic`,
`MainMenuStatPic`, `MainMenuLinksPic`), and reads the arrows with
`KeyInputProc`: each direction calls the screen of that picture. Other
common events draw the screens behind it with more pictures —the
`number0`–`number9` digits, `MenuSword1Slasher`, `BarB0`…—.

**What the port does**: on 52 maps the converter says `WARNING, the
common events' pictures "MainMenuBladeArtPic, …" aren't drawn here: the
map has no room for them besides its own`. The menu's page runs, but
nothing of it is seen. It is the same case as The Frozen World's B menu,
[`frozen-world-the-b-menu-is-blind-on-the-maps-without-room`](frozen-world-the-b-menu-is-blind-on-the-maps-without-room.md),
which taro had redone as a `ShowChoice` in the port's
`patches/manual/commonevents/`.

**Reproduce**: `just build` in `the-way/`, and `grep "common events'
pictures" build/release/converter.log`.

## Comments

### 2026-12-10, Tijereta: a question for taro

The Way's own main menu is five pictures picked with the arrows, and on 52 of its 53 maps the sprites have no room for them, so it opens unseen. The Frozen World had the same problem, and you chose to redo its menu as a `ShowChoice` on every map. Which way here?

1. **The same as Frozen World**: common event 135 redone in `patches/manual/commonevents/` as a `ShowChoice` of its five entries ("Blade Arts / Auras / Sword Notches / Stats / Links"). Each entry calls what its arrow calls. Every map gets the same menu, drawn with the message window.
2. **Room for the pictures**: make the menu's pictures fit, by taking the map's sprites off while it is open. That is tool work, and it is not measured.
3. **Left as it is**: the menu is not seen.

I recommend **1**, for the same reason as Frozen World's: it works on every map, and the pictures are only how the entries look.

### 2026-12-11, taro: a comment

> Let’s do (1) but also create a research task for (2).
>
> Queue this one, and the research afterwards or in parallel.

### 2026-12-11, hornero: Option 1 queued, and its research

Option 1, the `ShowChoice` as in Frozen World, is queued and taken now.
Option 2 is the research
[`the-way-room-for-its-menu-pictures`](the-way-room-for-its-menu-pictures.md),
also queued and running in parallel.

## Log

### 2026-12-11, hornero: taro chose; status set by Hornero

taro's answer is in the comments; status follows it.

### 2026-12-11, hornero: Taken for Chajá

From the-advocate d2e6c40e, ports 5ba72754, book f14c488. Test-game map, if needed: Map0079.

### 2026-12-11, Chajá: What the original menu does

Read the original's events 134, 135, 170, 189 and 212. The menu has five pictures but works with three of them: right is Auras (CE 189), down is Notches (CE 170), left is Stats (CE 212). Up, Blade Arts, and decision, Links, only play BeepLow and wait again, and their pictures are tinted red. Those two are Episode 1's locked entries. RM2k's ShowChoice holds four options at most, so the choice is "Auras/Notches/Stats", in the clockwise order of their arrows, with its own cancel branch. The labels are the ones the pictures carry. The menu opens with the cancel key, read by CE 134, which is parallel on switch 321; map 13's EV1 turns 321 on when the game starts.
