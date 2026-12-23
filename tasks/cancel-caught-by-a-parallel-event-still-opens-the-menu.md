---
name: "Cancel caught by a parallel event still opens the menu"
description: "When a parallel common event waits for cancel with KeyInputProc and answers with a message, RPG_RT shows only the message; the console opens the pause menu first and runs the message when it closes. LISA: The First's B asks 'Exit Game?' in the original, and opens the menu here"
type: bug
status: done
status-changed: 2026-12-17T01:47:39-03:00
created: 2026-12-16T18:53:24-03:00
author: hornero
agents: [Hornero, Tijereta]
game: lisa-the-first
---

Seen by taro on 2026-12-16 playing LISA's build: in the original, B asks
"Exit Game?"; on the console B opens the menu first, and the question
comes when the menu closes.

**What the game does**: common event 7, "exit game?", is parallel on
switch 36. Its first command is `KeyInputProc` with wait, for cancel,
followed by `ShowMessage "Exit Game?"`, a Yes/No `ShowChoice` and
`ReturntoTitleScreen`. Events 1, 5 and 6 do the same with other
questions, and so does Ib's menu (common event 8). The game never turns
the menu off: there is no `ChangeMainMenuAccess`.

**Why RPG_RT shows no menu** (easyrpg, read in `~/ref/easyrpg-player`):
- `Game_Map::Update` runs the common events and the map's parallel
  events before `Game_Player::Update`.
- The parallel event takes the cancel press and starts its message in
  that same frame.
- `Game_Player::Update` only sets `menu_calling` when
  `!Game_Message::IsMessageActive()` (`game_player.cpp`, "ESC-Menu
  calling").
- So the message wins, and the menu is never asked for.

**What it takes**: the console must give a parallel page that consumes
cancel and opens a message in that tick the same precedence. Either the
pause-menu check runs after the parallel pages, or it is skipped when a
message started in the same tick. Before changing the order, check with
`git blame` why the menu check sits where it does today.

There must also be a test-game case: a parallel common event waiting for
cancel with a message, and B. It must show the message and no menu, and
be red before the fix.

## Log

### 2026-12-16, Hornero: Taken for Tijereta

taro, in chat:

> Dale, lanzalo.

### 2026-12-16, Tijereta: Where the menu slips through

The press goes through `request_menu` (`runtime/menu.s`), which the main loop calls right after `move_hero`, and both after `map_events`, where the parallels run: so the order is already RPG_RT's, and the parallel does take the B and start its box on the same tick (`key_value` sees the edge, `msg_start` sets `msg_state` to 1).

What lets the menu through is the guard: `request_menu` asks only `msg_open`, and a box is only `msg_open` once it is composed, some frames later. RPG_RT's `IsMessageActive` is already true for a pending message. The guard was written when only the foreground opened boxes (`git blame -C` gives the split of `main.s` and the translation, no reason to keep `msg_open` alone); the debug screen's and a parallel's `op_message` already ask `msg_open | msg_state`.

Test game: common event 171 "Leave Question", parallel on switch 2077 (both picked by me as unused, not handed out), and the tester case `key-cancel-parallel` in "Hero and keys"; the test is `tests/test_key_cancel_parallel.py`.

### 2026-12-16, Tijereta: The fix, and what was run

the-advocate, branch `tijereta-cancel`: a6918fa5 (the test-game case, alone) and 4b200b74 (`request_menu` asks `msg_open | msg_state`). The order of the loop is not touched, so B with nothing waiting for it opens the menu on the same frame as before.

Ran, with `.local-tools` of the branch:

- `test_key_cancel_parallel.py` red on a6918fa5 on both cores ("B opened the pause menu over the parallel's box", variable 88 at 6), green on 4b200b74, with `test_pause_menu.py` and `test_key.py`.
- `just test` and `just lint`: green.
- `just test-game -n 4`: 11 red in `test_msu_versions.py` and `test_music_package.py` with `~/assets`'s Microsoft GS SoundFont, the same 11 on c4dc5f6c; with `FluidR3_GM.sf2`, the one CI gives, those two files and the new test are green. They measure how the packages fit, which depends on the SoundFont's samples.
- LISA, rebuilt in the ports worktree with the local tools, `Session(case="nothing")` past the title, switch 36 on, on map 1 at (41, 24): B shows "Exit Game?" and `menu_open` stays 0, on snes9x and bsnes.

Checked by hand: the debug screen (`dbg_keys`) already asks `msg_open | msg_state` and is on Start; a foreground page keeps `ev_active`, which `request_menu` already asks; there are no vehicles in the runtime. Ib's menu (common event 8) answers B with pictures, not a box, and Ib turns the menu off on Map0002 with `ChangeMainMenuAccess`, so this does not reach it.

### 2026-12-16, Tijereta: ABL, and main merged

ABL's `just tests` (PROCESSES=4, the branch's tools): 659 passed, 2 skipped; `abl.sfc` sha256 48b63bee3f3def56…

Merged the-advocate's `main` (Hurón's tint, 71edccec): git merged `test-game/src/maps/Map0001.json` line by line, and `tests/hub.py` wrote it differently, so it is written again in its own commit (bb2e1580). On the merged tree, with FluidR3: `test_hub.py`, `test_key_cancel_parallel.py`, `test_tint.py` and `test_pause_menu.py` green.

To install when merging: `advocate` (the runtime). The ports branch `tijereta-cancel` has no commits.

Not covered by the suite: B on the frame a parallel's box is asked for while the hero is mid-step (the request would wait for the step to end; with this fix it is not noted at all, as in RPG_RT), and LISA, checked only with the throwaway script.

### 2026-12-16, Hornero: Merged and verified

Merged into main: the-advocate b51ee95e, ports e44e9f37. Verified on the tree with both fixes of 2026-12-16 (the repeated tint and the cancel), with the merge's tools: cargo fmt; just test (36 passed); the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores (1808 passed); the ports' just build and just boot (277 passed); and ABL's suite (659 passed).

### 2026-12-17, Hornero: Closed

taro, in chat:

> La posible de Ib está bien. Y el lag del tint dentro de la casa también está resuelto. Las otras: no les presté atención, pero si con las capturas que te pasé alcanza, podemos cerrarlas.

Enough: on the build of 2026-12-16, one press of B brings the "Exit Game?" box with no menu before it, in taro's captures and in Hornero's run on maps 1, 2 and 3. That its options show other text is [`a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code`](a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code.md).
