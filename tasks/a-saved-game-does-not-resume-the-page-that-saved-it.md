---
name: "A saved game does not resume the page that saved it"
description: "An OpenSaveMenu in the middle of a page saves the game but not where the page was; loading it, RM2k goes on with the next command and the console never does, so what the page had left —in Vampires Dawn, the tint that brings the screen back— never happens"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-03T19:38:48-03:00
created: 2026-12-03T17:07:47-03:00
assignee: taro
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

### 2026-12-03, Calandria: the design

From the-advocate `2e683d85` and the ports `db5d5798`, on branches
`calandria-resume-saved-page` of both.

What the foreground interpreter needs to go on is what the custom menu
already keeps around a body (`cm_before` in `runtime/custom_menu.s`):
`code_ptr`, `ev_cur`, `ev_running`, `call_depth` and `call_stack`, plus
`CARRY_MAP` —a page that came from another map with a `Teleport` reads
that map's bytecode, decompressed into `CODE_CARRY`, which is Vampires
Dawn's case: `EV0008` of map 27 saves on map 16— and the face it holds
(`MSG_FACE`, which `face_forget` clears at the page's end). `ev_waiting`
is zero at an `OpenSaveMenu`.

They do not go into `save_table` as they are: loading writes the save
before `enter_map`, and `enter_map` with a page running runs
`code_carry_before`, which would read the page's bytecode from a WRAM
that does not hold it yet. So a block of their own in far RAM,
`FG_ACTIVE`…`FG_CALLS` in `runtime/save_game.s`, one line of
`save_table`: `fg_capture` fills it in `save_game` right before the copy
—"none" unless `ev_active` and `pair_ev` = `$FF`, the foreground—, and
`fg_resume`, at the end of boot with the map loaded (the title's or not),
puts it back and decompresses the carried bytecode. `op_save` leaves Y in
`ev_cur`, the command after it. The block is cleared by boot, by
`save_game` after the copy and by `fg_resume`, so only a load sets it.

### 2026-12-03, Calandria: far RAM does not have the room, so BSS

`just space` before, with `advocate` installed from `2e683d85`: far RAM
has 65 bytes left in ABL's `release` and 1,055 in Vampires Dawn's; the
main checkout's last build of Desert Nightmare says 4, with 102 bytes
left in `FAR2` and 13 in `FAR3`. A 54-byte block in far RAM —the first
design above— does not fit there, so:

* the copies are 13 bytes of `BSS` —`FG_ACTIVE`, `FG_CODE`, `FG_CUR`,
  `FG_RUNNING`, `FG_CARRY`, `FG_FACE`—, declared in
  `runtime/common_events.s` right before `call_depth` and `call_stack`,
  and the save carries the 54 bytes of both as one line of `save_table`;
  the call stack is loaded as it is, since nothing reads it with no page
  running, and `enter_map` does not touch it;
* the capture is in `save_menu`, which only `op_save` calls, and it takes
  the cursor from Y; `save_menu` moved from `FAR3` to `FAR4`, with
  `fg_resume`, so `FAR3` has more room than before, not less. `FAR3`
  only gets boot's clearing of `FG_ACTIVE` and its `jsl f:fg_resume`;
* `FG_ACTIVE` is 1 only between the capture and the end of `save_menu`,
  and between a load and `fg_resume`, so a save from the pause menu says
  "none" and a new game finds none.

#### The tests, red before the fix

* `tests/test_vampires_dawn_saved_in_the_intro.py` in the ports, on both
  cores: the save through the slot screen, the reset, Continue and slot
  1. Red with the tools of `2e683d85`: "1200 ticks after loading,
  switches (38, 140) are [False, True]: the page that saved did not go
  on (ev_active 1, tint [0, 0, 0, 100])" —`ev_active` is `EV0017`'s
  message, waiting for A—.
* The test game's `test_a_page_that_saved_goes_on_after_loading`, in
  `test-game/tests/test_save.py`, with two new tester cases in "Events":
  `saved-mid-page`, on the meadow, and `saved-after-a-teleport`, to the
  garden, whose page goes on in carried bytecode. Each sets variable 2700
  to 1, saves, and sets it to 2 and switch 1980 on. Red with the runtime
  of `2e683d85`, on snes9x: "variable 2700 is 1 and switch 1980 off".
  bsnes skipped, like the other save tests.

### 2026-12-03, Calandria: green, and the room

With the fix (the-advocate `2287e9fc`, ports merged with `main` at
`4201fd8d`): both tests green, the ports' on both cores. Also green: the
test game's `test_save.py`, `test_save_slots.py`, `test_variables.py`,
`test_leader_name.py`, `test_map_permissions.py` and `test_hub.py` (193
passed, 20 skipped), `just test` (31 passed), `just lint-runtime`, and
the ports' `just boot -k vampires` (30 passed), which built every game.

ABL's whole suite, `just tests` in `abl/` with the merged ports: 666
passed, 2 skipped. `abl.sfc` sha256 `3c0b2e76f151624c…`.

The save grows by 54 bytes in every game. `just space`, bytes left, with
`advocate` from `2e683d85` and then from `2287e9fc`, over the ports at
`db5d5798`:

| | ABL before | ABL after | VD before | VD after |
|---|---|---|---|---|
| bank 1 | 739 | 735 | 144 | 140 |
| `$C1` (FAR3) | 2,057 | 2,074 | 2,826 | 2,843 |
| `$FF` (FAR4) | 26,928 | 26,754 | 25,025 | 24,851 |
| BSS | 77 | 64 | 73 | 60 |
| far RAM | 65 | 65 | 1,055 | 1,055 |

Bank 1 loses the 4 bytes of the `save_table` line; `$C1` gains 17,
since `save_menu` left it; `$FF` takes 174 of code; BSS 13. ABL's
numbers are the same after merging the ports' `main` —its phasing was
already on—. After the merge, with phasing in every game, the tightest
are Desert Nightmare's: 30 bytes in `$C1` (37 before both changes: the
phasing took 24, this gave back 17), 102 in `$C0`, 4 of far RAM, 63 of
BSS; every game has 59 to 64 bytes of BSS left, VD the least.

### 2026-12-03, Calandria: to `testing`

Branches `calandria-resume-saved-page` in the-advocate (`8cb9bded` the
test, `2287e9fc` the fix), the ports (`611842ef` the test, merged with
`main`) and the book (`225c0a0`: Vampires Dawn's known issue goes, and
the face's and the save's divergences say what now travels; merged with
`main`). **Nothing to reinstall when merging**: no Rust changed, and the
runtime is assembled from the checkout. What to look at playing: Vampires
Dawn's intro, saved after Valnar falls and loaded from the title; the
screen comes back and the party changes as without loading.

Not done, on purpose: the events' parallel pages still start over after
loading (the divergence "The save does not keep the events" says so). It
was not free: each would be its `code_ptr`, cursor and wait, per event,
in RAM that is not there. A save from a page a custom menu runs before
its own cannot happen: the compiler refuses `OpenSaveMenu` there
(`before_commands`).

### 2026-12-03, Hornero: delivered

Merged, and delivered from the ports `48d4bd5a` and the-advocate
`cea05da5` to every game's builds folder but ABL's: to be played from
the intro's save on Irrenhaus, loaded from the title.

### 2026-12-03, Hornero: done

taro played the delivered build and confirmed it: the intro's save loads
with the map seen.
