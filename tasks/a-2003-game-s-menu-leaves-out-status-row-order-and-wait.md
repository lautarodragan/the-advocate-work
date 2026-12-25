---
name: "A 2003 game's menu leaves out Status, Row, Order and Wait"
description: "RPG Maker 2003's System.menu_commands can ask for Status, Row, Order and Wait; the console's menu follows the list since 2026-12-15 but has none of the four, so it leaves them out: Zounds asks for Status and Wait"
type: feature
status: testing
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-12-15T19:07:52-03:00
author: mulita
agents: [Mulita]
game: [zounds]
assignee: taro
links:
  found-in: [a-2003-game-s-main-menu-shows-rm2000-s-commands]
---

Found by Mulita on 2026-12-15 while doing
[`a-2003-game-s-main-menu-shows-rm2000-s-commands`](a-2003-game-s-main-menu-shows-rm2000-s-commands.md),
with the-advocate `mulita-fixes` from `26846bf1`.

**What happens**: since that fix, a 2003 game's pause menu follows
`System.menu_commands`. Commands 5 to 8 —Status, Row, Order and Wait— are
left out of the column, because the console has no screen or setting for
any of them. Zounds' list is Item, Skill, Equipment, Status, Wait, Save,
so its menu shows four of those six, plus Quit.

**What RPG_RT does**, from easyrpg's `scene_menu.cpp`:

- Status opens `Scene_Status` for the actor chosen.
- Row flips the chosen actor between the front row and the back row,
  but never leaves the whole party in the back. Those rows belong to the
  2003 battle, which the console does not have.
- Order opens `Scene_Order`.
- Wait toggles the active-time mode (`ToggleAtbMode`) and rewrites its
  command with `terms.wait_on` or `terms.wait_off`.

**To reproduce**: build Zounds and open the menu.

## Comments

### 2026-12-16, Hornero: a question for taro

A 2003 game's menu now follows its list, but four of its commands have nothing behind them on the console. Zounds asks for Status and Wait. Each one is a new screen or setting, with its ROM cost. Row and Wait only mean something in the 2003 battle, which the console does not have.

1. **Status only**: build a status screen, the one that has a use in any game. Row, Order and Wait stay out.
2. **Status and Order**: the two that are screens and work with the 2000 battle.
3. **Leave them out**: the menu shows only what it can do, and the book records it as a divergence.

I recommend 3 for now. No port is blocked by this: Zounds plays without them, and a status screen belongs with the other 2003 battle features.

### 2026-12-24, taro: a comment

> Let's do (2), and create a wishlist task for Row and Wait.
>
> Let's also make `status` optional for rm2k games, as a .toml entry... I think that screen could add value in rm2k games, too. We just need to hide the `class` and whatever else doesn't exist in RM2k.

### 2026-12-24, hornero: Status and Order, and Status in 2000 games too

Taken so, and queued for tonight:

* **Status** and **Order**, as RPG_RT 2003 has them, where `menu_commands`
  asks for them.
* **Status in an RPG Maker 2000 game**, off unless its `advocate.toml` asks
  for it, without the class and whatever else a 2000 actor does not have. As
  RPG_RT 2000's menu has no such command, the name it shows is the
  project's to say too.
* Row and Wait are in [`a-2003-game-s-menu-has-no-row-nor-wait`](a-2003-game-s-menu-has-no-row-nor-wait.md), in the wishlist.

## Log

### 2026-12-24, hornero: What it waits for: an agent free tonight

It touches the pause menu, which no branch at work does.

### 2026-12-24, Mulita: What RPG_RT draws, and how it goes on 256x224

Zounds run under Wine with its own `RPG_RT.exe` —a copy of the clone, with
`HKLM` and `HKCU\Software\Enterbrain\RPG2003` pointing at the RTP—, and once
more with Order put in its `menu_commands`: the captures are in
`/shared/captures/2026-12-24-status-and-order/original/`. They match
easyrpg's `scene_status` and `scene_order` but for one word: RPG_RT writes
**Condition** where easyrpg writes State. Name, Class, Title, Condition,
Confirm and Redo are in the program, in English; the project can give others
in `[menu.words]`.

The layout: three windows. The equipment keeps its width across the bottom;
the points, the experience and the parameters are seven lines on the right;
the face, the names and beside the face the level and the gold, on the left.
All that RPG_RT shows is there but the battle row.

A 2000 game asks with `[menu] status`, the name of the command. `[menu]
order` does the same for Order: it is the same mechanism, off in every game,
and what lets the test game, a 2000 one, run that screen in a ROM.

### 2026-12-24, Mulita: Status and Order, in the menu that asks for them

Branches `mulita-status` of the-advocate, the ports and the book, from
`00b9c597`, `1db43194` and `d940bf3`.

- **Status** (`runtime/status_screen.s`): the command, whose on the menu,
  and the screen. Left and right go round the party, and the face changes in
  the vblank its text does. HP and SP go in the System's warning colours, as
  RPG_RT's.
- **Order** (`runtime/order_screen.s`): grey with fewer than two in the
  party. B gives the last one taken back, and leaves with none; the question
  confirms or starts over. The new order reaches the menu, the hero on the
  map and the battle.
- **A 2000 game** asks with `[menu] status` and `[menu] order`; no port
  does. The keys and `[menu.words]` are in the book's page on the pause
  menu, since the book has no page with every key of the project file.
- **With Order anyone who can join can lead**, so the converter gives every
  map everyone's walking poses. No port pays it: none asks for Order.
- **A face's black is a colour in a game with Status**, on the menu too:
  over a window, the menu's transparent black was a hole.

**What it costs.** No RAM, near or far: it uses the custom menus' and the
skills screen's. In ROM, Zounds pays 1.5 KB of loose code, some thirty bytes
in the fixed banks and about 3.4 KB of data, most of it the windows. A game
with neither pays nothing: the twelve other ports and the test game's
eighteen other cartridges are the same byte for byte with
`advocate compare`.

**Verified**: `test-game/tests/test_status_and_order.py` on snes9x and bsnes
—each of a party of four, one alone, every frame of a change, an order
canceled, started over and taken—; the ports' `test_zounds_status.py`, with
the class, and Zounds' other tests; the tests of the four crates, clippy,
Goombario and `just test`. By hand, on the bsnes that counts what the PPU
refuses, no write of either screen falls out of the vblank.

**What no test covers**: a status screen over a game with a renamed or a
typed name —the text goes through the same routine as the skills screen's—,
saving after an order, a class or a title cut for its length, and a 2003
game's Order, which was seen only in RPG_RT.

The captures, beside RPG_RT's, are in
`/shared/captures/2026-12-24-status-and-order/`. To install when merging:
`just install advocate`.

### 2026-12-25, Mulita: On main's merge, with the battle's lists that open where the last A was

Merged with the-advocate `edfaf04d`, ports `66fea7ff` and docs `829092b`.

Order does not touch the places Calandria's lists remember: `ba_item_last`
and `ba_skill_last` are by the place in the battle, not by the actor, but
`ba_lists_forget` clears them as each battle starts and the order only
changes on the pause menu, which a battle does not open. Looked at by hand;
no test does both.

The whole suites on the merge, once: ABL's, 661 passed; the ports' `just
boot`, 656 passed, every port linking; the test game, 2875 passed and one
red; `just test`, clippy, Goombario and the four crates' tests, green.

**The red was the test's**: `test_skill_is_refused_to_one_who_cannot_act`
on bsnes reads `sk_actor` before any list was opened, which is garbage
there, and Kael's number one time in 256. The test sets it first now, and
was seen red with that number put there on purpose. The suite was not run
whole again after it: its file, on both cores.

Last night's whole run had two other reds, guards of the test game that did
not know the new cases nor the branch of the class, which only a 2003 game
assembles; both are fixed and passed in this one.

### 2026-12-25, hornero: On main

the-advocate `9851ec3bb`, ports `363d3852`, docs `9a754b8`: the branches had main whole, so what Mulita ran is what is on main. I looked at the captures beside RPG_RT's.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 3baefc0e6, the ports 78c9753e.
