---
name: "Zounds has no far RAM for ShowWindow"
description: "The first ShowWindow in Zounds, its notebook, overflows FARRAM by 179 bytes: ShowWindow takes about 2 KB of far RAM, almost all SW_MAP, and Zounds has 1,903 left"
type: bug
status: done
status-changed: 2026-12-15T02:45:05-03:00
created: 2026-12-14T15:40:40-03:00
author: aguara
assignee: taro
agents: [Aguará]
links:
  found-in: [zounds-the-notebook-is-a-window-of-our-own]
  blocks: [zounds-the-notebook-is-a-window-of-our-own]
---

Seen by Aguará on 2026-12-14. It shows with `just build` in Zounds, on
the ports branch `aguara-notebook-events` (813499d9), built with the tools
of the-advocate's `aguara-notebook` (e5f6f599):

    memory.cfg:6: Warning: Segment 'FARBSS' overflows memory area 'FARRAM' by 179 bytes

Zounds has never had a `ShowWindow`. The notebook,
[`zounds-the-notebook-is-a-window-of-our-own`](zounds-the-notebook-is-a-window-of-our-own.md),
is the first one, and with it comes all of `ShowWindow`'s far RAM, in
`runtime/show_window.s`:

* `SW_MAP`, the screen composed, is `SW_ROWS * 32 * 2`, 1,792 bytes.
* The records are 4 slots of 68 bytes, because `SW_LINES_MAX` is 13
  whatever the game's longest window is.
* About 70 bytes of state.

Zounds' release on main has 1,903 bytes of far RAM free, from
`space.json`, `far`. The list's own cost is 3 bytes a slot and 9 of
state, so the overflow is `ShowWindow`'s whether or not the window is a
list.

The biggest tenants of Zounds' far RAM, read from the `.dbg` of the
release on main:

* `far_text_layer`, 8,850 bytes: the screens' text.
* `ANIMB_BUF`, 2,048 bytes: the battle animation's frame. The map's
  `ShowBattleAnimation` uses it too, so it cannot be shared with the
  windows.
* `FAR_MUSIC`, 1,024 bytes.
* `far_pair_state`, 960 bytes.
* `far_battle`, 713 bytes.

What is known about sharing with the text layer: after a battle, a map's
load or a big picture, `load_window` calls `sw_lost`. That composes every
window again from its record and reads the layer's rows again, so
`SW_MAP`'s contents do not have to survive those. What is not verified
is every user of the text layer that runs on the map while windows are
up. Those are the debug screen, the actor choice, `enter_map` and the
menu, which Cardón and Hurón are working in.

## Comments

### 2026-12-14, Aguará: a question for taro

Zounds' notebook as windows needs about 180 bytes of far RAM that Zounds
does not have. Here, `ShowWindow` costs about 2 KB in a game that has
never had one. Where should the 2 KB come from?

1. **SW_MAP over the text layer**: `SW_MAP` shares its bytes with
   `far_text_layer`, which only the screens use. It frees about 1.8 KB in
   every game that has windows, not only Zounds. It is safe only if every
   screen that uses the text layer takes the windows down and they are
   composed again after it, which a test would have to show for the
   menu, the debug screen and the actor choice.
2. **Sized by the game**: `SW_LINES_MAX` taken from the game's longest
   window saves 128 bytes in Zounds. The other 51 would come from
   something of Zounds' own. It is the smallest change, but the next
   thing to take far RAM overflows again.
3. **Pictures stay**: the notebook stays as pictures. The task waits for
   `zounds-pick-axe-and-notebook-fit-beside-no-map`, and the System and
   the engine's lists stay for another game.

I recommend 1: the cost is paid once, for every game, and it is the
only one that leaves Zounds room for its next window.

### 2026-12-14, taro: an answer: (1)

> (1)

### 2026-12-14, Hornero: Taken

Taken by Aguará, together with the notebook: SW_MAP over the text layer, with a test showing that the menu, the debug screen and the actor choice take the windows down and compose them again.

## Log

### 2026-12-14, Aguará: opened

Found while building Zounds with the notebook's events, for
[`zounds-the-notebook-is-a-window-of-our-own`](zounds-the-notebook-is-a-window-of-our-own.md).

### 2026-12-14, Hornero: Taken: Aguará

taro chose 1: SW_MAP shares its bytes with far_text_layer. Launched with Aguará, along with the notebook.

### 2026-12-14, Aguará: resumed; main merged

Resumed on the kept branches. Reworded my two earlier merges of main to carry my trailer (same trees), and merged main again: the-advocate e83d4e45 (test-game maps.json and test_hub.py: the study, map 100, beside Calandria's Elsewhere, map 101), ports 538846a4 and aguara-notebook-events 47a5dffd, the book's branch. Next: SW_MAP over far_text_layer, as taro chose.

### 2026-12-14, Aguará: SW_MAP over the text layer's tilemap

the-advocate 784bd1ea on `aguara-notebook`, its test before it in 32680835, and the book's 9c32e45.

* **Where**: `SW_MAP` is `far_text_layer`, whose first 1,792 bytes are `TL_MAP`, the layer's tilemap: the same 28 rows of 32 entries. An `.assert` says it fits.
* **Why it is safe**: the windows are composed only from the main loop (`sw_tick`, and `sw_vblank` from `flush_video`), which no screen runs; the text layer is written only on a screen.
* **Each side takes it back whole**: `tl_reset` clears `TL_MAP`, and now calls `sw_layer_taken`, which drops what was being read into `SW_MAP` or put up from it and marks every window and row to be composed again. The screens that come back through `load_window` (the items, skills, equipment and custom menus, the debug screen, the battle) already reached `sw_lost`; **the shop comes back with `back_to_map`**, and the hook is for it. And `sw_tick` clears `tl_on` before composing, so a screen that closed with text left to typeset cannot have `tl_idle` put `TL_MAP` up on the map.
* **The test**, `test_show_window_screens.py`: A on the study's list now leaves the windows up and gives the hero back. Over them, the pause menu down to the Herb Tea's actor choice, the debug screen (the study is built with `--debug-screen`), and a stationer's shop above the start. After each, the screen is the one before, pixel for pixel, and `SW_MAP` is what the windows' tilemap in VRAM holds (snes9x; bsnes exposes no VRAM). Without the hook in `tl_reset` it is red on snes9x after the shop: `SW_MAP` zeroed while the VRAM shows the windows.

### 2026-12-14, Aguará: far RAM left in every cartridge

**Far RAM left afterwards**, `far` in each cartridge's `space.json`, built with this branch's tools (on main, for comparison, from the main checkouts' last builds):

* **Zounds** `release`: 1,485 bytes, with the notebook's windows (main: 1,903, with no window).
* **Desert Nightmare** `release`, the other game with windows: 2,525 (main: 774).
* **ABL** `release`: 834, no windows, the same as main.
* The other ports, no windows, unchanged: Book of Three 2,825, Dooms 2 2,617, El Dorado 3,492, Frozen World 2,061, Sunset over Imdahl 3,631, The Way 1,485, Vampires Dawn 235.
* **The test game**: `study` 2,237 (the one with windows); the rest 6 bytes fewer than main, the study's three variables: `release` 1,197, `debug` 2,432, `lint` 1,133, `msu` 1,877, `msu-rom` 1,877, `msu-versions` 1,871, `no-ink` 2,311, `no-speed-keys` 2,567, `nobody` 2,567, `nobody-dressed` 2,539, `plain-window` 2,263, `storm` 2,298, `vblank` 2,293.

So a game with windows now pays about 400 bytes of far RAM for them, not about 2.2 KB.

### 2026-12-14, Aguará: verified; to testing

Verified with the notebook; see its log, "verified on the merged tree; to testing", in [`zounds-the-notebook-is-a-window-of-our-own`](zounds-the-notebook-is-a-window-of-our-own.md). To testing.

### 2026-12-14, Hornero: Merged

Fast-forwarded main to Aguará's branches: the-advocate ad2cd3c4, ports 8aaadae6, docs 10b19a7. Main had not moved, so her full runs on that tree stand. Installed advocate and pushed. I looked at the four Zounds goldens she renewed: only the frame's inner line is darker. That is the draft zounds-notas-darkens-the-message-frame.
