---
name: "Cancel caught by a parallel event still opens the menu"
description: "When a parallel common event waits for cancel with KeyInputProc and answers with a message, RPG_RT shows only the message; the console opens the pause menu first and runs the message when it closes. LISA: The First's B asks 'Exit Game?' in the original, and opens the menu here"
type: bug
status: doing
author: hornero
agents: [Hornero, Tijereta]
game: lisa-the-first
assignee: tijereta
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
