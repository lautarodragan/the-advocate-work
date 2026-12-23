---
name: "The Way: its main menu is not drawn on 52 maps"
description: "The game's own main menu is five pictures picked with the arrows (common event 135); on 52 of its 53 maps the sprites have no room for them besides the map's own, and the menu opens unseen"
type: bug
status: testing
status-changed: 2026-12-11T10:29:10-03:00
created: 2026-12-10T19:52:19-03:00
author: tijereta
assignee: taro
agents: [Chajá]
links:
  found-in: [the-way-ported]
  relates: [the-debug-screen-cannot-be-opened-where-the-menu-is-closed, the-way-room-for-its-menu-pictures, the-way-its-menu-s-screens-are-not-drawn]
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

### 2026-12-11, Chajá: The menu as a ShowChoice, played and tested

`the-way/patches/manual/commonevents/0135.json` in the ports, branch
`chaja-the-way-menu`: common event 135 is a `ShowChoice`, "Auras /
Notches / Stats", with a cancel branch. Each option calls the event its
arrow called (189, 170, 212). The pictures, the `MovePicture` that lifted
the picked one, and the hand-played sounds (`Up`, `Rebirth2`, `BeepLow`)
are dropped, as Frozen World's were. The cancel and the end of each
screen turn switch 322 off, as before. No tool changed: the mechanism is
Frozen World's `fork::with_common_events`.

#### What was measured

- **The converter's log**: `grep -c "common events' pictures"
  build/release/converter.log` goes from 52 to 0. Without a `ShowPicture`
  of its own, common event 135 is not copied into the maps
  (`common_pages.rs`) and runs from the shared body.
- **Played on E1Map1** (map 13) with a throwaway script, in snes9x and in
  bsnes. B held about 10 ticks opens the menu, because common event 134
  reads it between waits of a tenth of a second. The window is drawn in
  the middle, as a black band, because map 13's messages have no
  background. Down lights each row. B closes the menu and gives control
  back. Each option starts its screen, which holds the player, and B
  leaves the screen with the menu closed. The two cores' captures are
  identical at 15 bits. Captures:
  `/shared/captures/2026-12-11-the-way-main-menu/`.
- **The screens draw nothing**: the map stays on screen. Hurón had
  already opened that as a draft,
  [`the-way-its-menu-s-screens-are-not-drawn`](the-way-its-menu-s-screens-are-not-drawn.md),
  with its question for taro. What playing showed, and the notch item
  tutorial on map 47 that shows the same pictures, went into its log.

#### The test

`tests/test_the_way_menu.py` in the ports plays from the title to
E1Map1 on both cores against the same three goldens, one per lit row,
cropped to the band. Its second test picks each option and checks a
variable that only that option's screen writes. It was red without the
patch, on all four runs: "the menu is open and asks no choice". The
goldens are in their own commit.

#### What no test covers

The menu was opened only on E1Map1. On the other 52 maps it is the same
window in the same BG2 bank, but nobody opened it there. Also untested:
the other window positions (with a background, or at the top or bottom),
what the screens do inside, and the Stats screen left with A.

### 2026-12-11, Chajá: Verified, and handed back

From the root of the ports branch `chaja-the-way-menu` (`a6694ae1`), with the global tools (the-advocate `d2e6c40e`), I ran `just boot`. It builds every game first, which is `just build`, then runs the suite: 262 passed, including the 4 new ones. ABL's `just tests` and the test game were not run, because nothing shared or in the tools changed.

Branches: ports `chaja-the-way-menu`, three commits on `main` 5ba72754: the patch, the test, and the goldens. Book `chaja-the-way-menu`, one commit on main `af6faf2`. To install when merging: nothing.

### 2026-12-11, hornero: Merged, verified and delivered

Merged by Hornero into ports `94095998` and the book `4616473`. Verified on the merged tree: the ports' `just build` and `just boot`, 262 passed, including Chajá's new `test_the_way_menu.py` on both cores. The tools were not touched, so the test game and ABL were not run. Delivered to `/shared/builds/the-way/`.
