---
name: "A saved game does not resume the page that saved it"
description: "An OpenSaveMenu in the middle of a page saves the game but not where the page was; loading it, RM2k goes on with the next command and the console never does, so what the page had left —in Vampires Dawn, the tint that brings the screen back— never happens"
type: bug
game: vampires-dawn
status: doing
assignee: Calandria
author: hornero
agents: [Hornero, Calandria]
---

Seen by taro on 2026-12-03, playing Vampires Dawn's intro; reproduced
by Hornero the same day on snes9x, with the ports at `db5d5798` and the
tools from the-advocate `2e683d85`.

Introhaus, map 27: `EV0008`'s second page, autostart on switch 47
"Valnar KO", ends like this:

    TintScreen (0,0,0,100), 5.0s, wait
    Teleport 16 (7,6)                 Irrenhaus
    OpenSaveMenu
    Wait 1.0s
    SetMoveRoute hero …
    ChangePartyMembers +2, -12
    SetMoveRoute hero …
    TintScreen (100,100,100,100), 5.0s, wait
    ControlSwitches 38 on, 140 on

So **the game is saved with the screen tinted black**, which is right:
RPG_RT saves the tint as it is. Picking a slot and going on, the page
goes on and the screen comes back. But loading that slot from the title
**the screen stays black for good**: the tint loads as (0,0,0), and the
page that was going to bring it back is not running. The messages show,
since the window is not tinted —they are map 16's `EV0017`, an
autostart of its own—, and the map does not. And it is not only the
screen: the party change and switch 38 of the same page never
happen either.

What RM2k does: its saved game carries the foreground interpreter's
state —`SaveEventExecState`, with the stack of `SaveEventExecFrame`s:
the commands, the index of the next one, the event— and loading it the
page goes on with the command after `OpenSaveMenu`
(`foreground_event_execstate` in easyrpg-player's `game_map.cpp` and
`player.cpp`; the format in liblcf's `fields.csv`). The console's
`save_table` (`runtime/bank1.s`) has no interpreter state: `code_ptr`,
`ev_active`, `ev_waiting`, the call stack of `CallEvent` and common
events, which event "this event" is. `op_save`'s comment
(`runtime/interpreter_save.s`) already says the page goes on after the
screen; it is the load that does not.

## What to do

Save, with the game, the foreground interpreter's state at the moment
of the `OpenSaveMenu`, and on loading put it back so the page goes on
with the next command, as RM2k. A code pointer into the ROM is safe to
save: a saved game from another build already does not load
(`slot_of_this_format`). A save from the pause menu runs with no page in
the foreground, so it saves "no page", as today.

Left out, on purpose, unless it turns out to be free: RM2k also saves
each map event's parallel page state; that is another task if a game
needs it.

The test: map 27 with switch 47, A until the slot screen, save to slot
1, reset, Continue, slot 1; the tint has to come back to 100 and the
switches 38 and 140 end on —the same as going on without loading—. The
scratch script that reproduced it is `~/scratch/hornero/vd-save/repro.py`,
run from the ports' `tests/` with `PYTHONPATH=.`; its captures, the
same folder.

## Log

### 2026-12-03, Hornero: reproduced, and to `todo`

After saving: map 16, tint (0,0,0,100). Going on: tint (100,100,100),
switches 38 and 140 on, the room seen. Reset and loading: map 16, tint
(0,0,0,100) a thousand ticks later, switch 38 off, the screen black
under `EV0017`'s messages. Promoted by Hornero without asking: a bug
against what RM2k does, verified, the fix is not in doubt and it only
changes what is seen towards RM2k.
