---
name: "A battle animation on the map leaves the hero's palette wrong"
description: "In Zounds' cave (map 114), a ShowBattleAnimation on another event tints the hero while it plays, and when it ends the hero keeps wrong colours until the map is left"
type: bug
status: testing
status-changed: 2026-11-29T06:36:44-03:00
created: 2026-11-20T22:38:05-03:00
assignee: taro
agents: [chaja]
author: taro
game: zounds
links:
  relates: [flashing-hero-shares-a-palette-with-an-npc]
---

taro, on 2026-11-20, translated (66 captures, one a frame, frames 3672 to
3737, in `/shared/bug-reports-etc/zounds-flash-palette-breaks/`):

> It's Zounds, map 114, "Cueva". The event `EV0013` has:
>
> ```
> Play Sound: NAU_Mslash
> Wait: 1.0s
> Show Battle Animation: Dispel 2 (!), EV0011 (Wait)
> Control Switches: S[0206:D2-SeFuePuerta 1] ON
> ```
>
> I _think_ that `Show Battle Animation: Dispel 2 (!), EV0011 (Wait)` is
> what we see in the captures, and what causes the bug.
>
> The bug itself I can split in two:
>
> * Uname gets tinted, from `frame-3706.png` on
> * When the animation ends, his palette stays wrong until leaving the
>   map

The event, in the dump: [`EV0013` in `zounds/data/maps/Map0114.json`](https://github.com/lautarodragan/the-advocate-ports/blob/5d77d08fbe627e3c2706023e78c061272b705c0f/zounds/data/maps/Map0114.json#L1031-L1063)
(the ports are private: the link opens for taro and the agents).

Before, during (the hero tinted blue) and after (his colours wrong):

![Frame 3672: before the animation](images/a-battle-animation-on-the-map-leaves-the-hero-s-palette-wrong/frame-3672.png)
![Frame 3706: the hero tinted while it plays](images/a-battle-animation-on-the-map-leaves-the-hero-s-palette-wrong/frame-3706.png)
![Frame 3737: after it, the hero's palette wrong](images/a-battle-animation-on-the-map-leaves-the-hero-s-palette-wrong/frame-3737.png)

Maybe related, taro says, to
[`flashing-hero-shares-a-palette-with-an-npc`](flashing-hero-shares-a-palette-with-an-npc.md):
there the converter stops when a flash on the hero would reach an NPC
that shares his palette. Here the animation targets `EV0011`, not the
hero, and it is the hero who changes: a palette shared or borrowed by the
animation is the first thing to look at.

## Log

### 2026-11-29, Chajá: two causes, one already fixed, the other now

From the-advocate `e9c2f5fe` and the ports `e1fba762`, branch
`chaja-conditions` in both.

#### The tint while it plays: fixed on 2026-11-22

On `e9c2f5fe` the lever no longer touches Unamë: played from map 113's
door as `test_zounds_map_114_lever.py` does, his 16x32 is the same on every
tick of the animation and after it. `git blame` on `target_palette` and
the history of Wally say why: `221fbfab` (Calandria, 2026-11-22, two days
after taro's captures) keeps an event a battle animation falls on as an
object. Before it `EV0011`'s page 1, the rock drawn from tile 59, went into
the background (`posed`), and its row's palette bits —which of its
characters it shows— named sprite palette 0, the leaders', so the
animation's blue flash (`ANIM_FLASH` on target 11) tinted Unamë. Same bug
as A Blurred Line's rock on map 11, which the test game's anvil
(`test_animation_flash.py`) already covers.

#### His colours after it: a flash on the leaders' palette ends on the wrong ones

The second half was still there for any flash on the hero: the leaders
share one sprite palette, whose copy in the cartridge carries the colours
of the leader the converter put first, and `apply_tint` uploads the
leading one's over it from `hero_cgram`. `flash_direct` rebuilt a flashed
palette from the cartridge's copy, and its last frame, at zero strength,
is "the palette as it was": for the hero, the first leader's colours,
which stayed until the next tint or map. Reproduced in the test game: case
`flash-leader` (tester, "Hero and keys"), Alda leading and a white
`FlashSprite` on the hero; `test_flash_leader.py` was red in both cores
—after it Alda was drawn in the Hero's colours—. Fixed in
`runtime/character_flash.s`: when the slot is `hero_pal`'s and there is a
leader with colours, the flash reads `hero_cgram`. Green now.

#### Zounds' test

`test_zounds_map_114_lever.py` in the ports has a second test: under the
lever, A, and the hero's 16x32 —without the light's column on their
left, which animates— must not change on any tick of the animation nor
after it. Red with `221fbfab` reverted (a worktree of the-advocate at
`e9c2f5fe` with that commit reverted, its `advocate` in the PATH): the hero
changed on ticks 91 to 99 after the A, the flash. With the debug room's
party the colours after it were his own even then, so the second half
does not show in Zounds as played by the test; the test game's
`test_flash_leader.py` is the one that covers it. Green with this branch.

#### Space

`flash_direct` takes 30 bytes more of `FAR3`; measured with `just space`
in every port with the-advocate `chaja-conditions` (both tasks' changes):
the least left is Desert Nightmare's, 160 B of `FAR3` (and Zounds' 671).

#### What ran, to testing

Branches `chaja-conditions` in the-advocate, the ports and the book, with
`main` merged. Both tasks' changes together, with the-advocate's
`.local-tools` (`advocate`): the test game's `just test` 239 passed and 6
skipped, the-advocate's `just test` 31 passed, ABL's `just tests` 1625
passed and 2 skipped, the ports' `just boot` 211 passed; no golden moved.
`abl.sfc` `96e755aa082ac901` (sha256, before merging `main`). Nothing to
reinstall when merging: only the runtime and the test game changed, no
Rust.
