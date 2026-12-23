---
name: "The battle's item list leaves out what it cannot use"
description: "RM2k's battle lists every item the party holds and greys out the ones it cannot use there; the port's lists only the ones it can use, so the test game's Way Home and any key item or equipment are missing from it"
type: bug
status: done
status-changed: 2026-12-16T16:42:10-03:00
created: 2026-11-22T19:18:29-03:00
author: hornero
agents: [cardon, Tijereta]
links:
  found: [the-battle-greys-switch-items-and-medicines-rm2k-lets-use, screen-letters-name-catches-the-message-arrow-on-bsnes]
---

Seen by Tijereta on 2026-11-22, reconciling the test game's Latin-1 cases
with its hub: the `screen-letters-battle-items` golden shows "Poción Ácida"
and not Way Home, which the menu's items screen does list. Checked by
Hornero the same day against EasyRPG Player (`~/ref/easyrpg-player`,
`src/window_item.cpp`): `CheckInclude` takes every item the party holds,
in battle too, and `CheckEnable` greys out the ones `IsItemUsable` rejects
there. Not compared against RPG_RT itself.

**What the port does**: `item_usable_in_battle` in
`rm2k-snes/battle/src/rules.rs` decides which go in the list, and
`runtime/battle_items.s` builds `BA_ITEM_LIST` from it: only the
medicines that do something, the special items whose skill the battle
knows. Its comment already says "RM2k lists the rest too"; there is no
divergence page about it in the book.

**What a fix asks**: list every held item, greyed when not usable, which
means the list's rows carry an enabled flag and choosing a grey one does
nothing, as in the menu. Or, if it stays, a divergence page that says so.

## Log

### 2026-11-24, Cardón: to todo

Still so at the-advocate `8b069fc2`: `item_usable_in_battle` in
`rm2k-snes/battle/src/rules.rs` 319 decides the list, and its own comment says
"RM2k lists the rest too". Towards RM2k (easyrpg's `CheckInclude`/
`CheckEnable`): every held item, the unusable ones grey. Worth a look at
RPG_RT under Wine first, since only easyrpg was read.

### 2026-12-15, hornero: Taken by Tijereta

Taken by Tijereta, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-16, tijereta: Every held item listed, the unusable grey

the-advocate `07bb3af5` on `tijereta-fixes`. `ba_items_list`
(runtime/battle_items.s) walks every held item, as RM2k 2000's
`Window_Item::CheckInclude` does in battle (easyrpg's
`src/window_item.cpp`), and marks with bit 15 of its word
(`BA_ITEM_GREY`) the ones `item_battle` or the special item's
`actor_set` refuse —`CheckEnable` with `IsItemUsable`—. The window draws
them grey (`ba_item_window`), A on one leaves the list as it is
(`i_check_a`), and the converter writes every item's battle description.
The list holds `ITEM_LIST_MAX - 1`, no longer 64.

Still greyer than RM2k: a switch item with `occasion_battle`, and a
medicine that does nothing, which RM2k lets be used and the battle here
cannot use; they are grey rather than missing.

Test: `test_the_item_list_is_every_held_one` in
`test-game/tests/test_battle_items.py`, red before on both cores (only
the Potion listed); the item tests that walked by the old list's places
walk by the whole one.

### 2026-12-16, tijereta: Tests by number, and the goldens

`b5db42e2`: the item tests that walked to a fixed place in the list ask
it for the item's place —`held(number)` in `Fight.give_command`—, since a
grey item ahead of it moves it. `0e873a60`: `battle-item` and
`screen-letters-battle-items` recaptured, Way Home and the Gate Key grey;
side by side in `/shared/captures/2026-12-15-tijereta-fixes/`.

Found and left as drafts:
[`the-battle-greys-switch-items-and-medicines-rm2k-lets-use`](the-battle-greys-switch-items-and-medicines-rm2k-lets-use.md),
and, seen while running these tests,
[`screen-letters-name-catches-the-message-arrow-on-bsnes`](screen-letters-name-catches-the-message-arrow-on-bsnes.md).

### 2026-12-16, tijereta: Verified on the merged tree; to testing

`tijereta-fixes` at `6174d23d`, with the-advocate's local main
`051ba587` merged (`73e4f912`). Run with the branch's tools: `just test`,
`just lint` (rustfmt, clippy, Goombario), the touched crates' tests, `just
test-game` on both cores —1784 passed—, ABL's `just tests` —659 passed—,
every port's `just build` one at a time and the ports' boot tests —269,
one needing `AUDIT_CORE` passed when given it—.

### 2026-12-16, Hornero: Merged and verified

Tijereta's series is merged into main: the-advocate c4dc5f6c, ports 9d9d0ccd. Verified on the merged tree, with Tijereta's, Calandria's and Chajá's branches together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1804 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).

### 2026-12-16, Hornero: Done: taro saw it working

taro played ABL's build of 2026-12-16 (the-advocate c4dc5f6c) and confirmed it in chat:

> Nice. Excepto lo de las cajas antes de primer face, pude ver todo andando bien en ABL
