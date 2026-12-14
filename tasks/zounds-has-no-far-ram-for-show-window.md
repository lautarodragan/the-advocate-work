---
name: "Zounds has no far RAM for ShowWindow"
description: "The first ShowWindow in Zounds, its notebook, overflows FARRAM by 179 bytes: ShowWindow takes about 2 KB of far RAM, almost all SW_MAP, and Zounds has 1,903 left"
type: bug
status: doing
author: aguara
assignee: aguara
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
