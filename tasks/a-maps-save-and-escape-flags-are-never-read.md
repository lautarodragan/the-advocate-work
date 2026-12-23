---
name: "A map's save and escape flags are never read"
description: "The tree's per-map can-save, can-escape and can-teleport tri-states are not read by anything: ABL forbids saving on 75 of its 308 maps"
type: bug
game: [dooms2, vampires-dawn]
status: testing
status-changed: 2026-10-15T03:08:45-03:00
created: 2026-10-14T19:42:48-03:00
assignee: taro
author: cardon
agents: [Mulita, Carpintero]
---

Seen by Cardón on 2026-10-14 (`what-the-compiler-ignores-silently.md`),
tools `14e200fc`, ports `f775b66`.

**What is seen**: not played. Each map of the tree has `save`, `escape` and
`teleport` set to inherit, allow or forbid, and `rm2k-rules`' tree resolves
only the music and the battle background by inheritance. Nothing reads these
three, so the pause menu's Save follows only `ChangeSaveAccess`, where RM2k
also greys it on a map that forbids it.

**How much ABL uses it**: resolved over the parents, 75 of the 308
cartridge maps forbid saving, all under "The Kingdom of Surl" (map 210:
Memnosyne's Adobe, the Surl roads and ruins), and map 105 forbids escaping.
Other games: Dooms 2 forbids saving on 88 of 92 maps; Vampires Dawn on 430
of 430, escaping on 377 and teleporting on 422.

**How to see it**: `maps.json` of the dump, `save` of node 210 is 2
(forbid) and its children inherit with 0; nothing in the Rust names the
field outside Ditto's schema. Not played: from the code, the pause menu's Save on one of those maps
follows only `ChangeSaveAccess`.

## Log

### 2026-10-15, Mulita: the work

Started from the-advocate `99140946`, ports `94e794c`, book `33e9cfe`.

**What RM2k does** (easyrpg `Game_Map::Setup`, `game_map.cpp`): each of the
three climbs the parents while it says 0, a parent 0 ends the climb as
"allowed" —the root's own values are never read—, and only 2 forbids. The
result is written **over the same `Game_System` flags** that
`ChangeSaveAccess`/`ChangeEscapeAccess`/`ChangeTeleportAccess` set: there is
no separate "map flag" that combines with the command's, the last writer
wins. `Setup` runs on a change of map and on a new game; a jump to the same
map does not set up again, and loading a save goes through `SetupFromSave`,
which keeps the save's flags.

**Two things the assignment assumed that RM2k does not do:**

* **The map's escape is not the battle's Escape command.** easyrpg's only
  reader of `GetAllowEscape` is `IsSkillUsable` (and `Game_Party`'s copy):
  the Escape skill, which teleports to the escape point. The battle's
  Escape depends only on `EnemyEncounter`'s escape mode (`allow_escape`),
  and a random encounter always allows it. So a battle on map 105 keeps
  Escape enabled, as it does in RM2k; the comment in `compile.rs` that
  called `ChangeEscapeAccess` "the permission to escape from a battle" was
  wrong and is fixed.
* **On ABL the map's save cannot be seen.** Common event 2,
  `DisableSaving` (no switch: forbids while 236 is off), and 8,
  `EnableSaving` (switch 236: allows), write the permission whenever they
  run, which in RM2k is every frame: the map's forbid is overwritten one
  frame after entering. So the "menu on a Surl map with Save greyed"
  test cannot exist without being unfaithful; the save table is tested
  against the tree instead, and the same runtime path is tested through
  the escape bit, which nobody overwrites. It shows on Dooms 2 and
  Vampires Dawn, which have no such common events (not played).

**What was done:**

* `rm2k-rules`: `Tree::access(map) -> Access { save, escape, teleport }`,
  `Setup`'s climb, with a loop guard.
* converter: `emit::access_bits` turns it into `FAR_ACCESS`'s "forbidden"
  bits —save $01 and escape $04, the ones the commands already use, and
  teleport $08, new, which only a map sets— and each map's record carries
  it as `access`.
* `rm2k-snes-mapdata`: `map_access`, one byte per map in cartridge order,
  in RODATA (not bank 0).
* runtime: `map_access_enter`, in FAR2: replaces the $0D bits of
  `FAR_ACCESS` with the map's byte and owes the pure parallel common events
  a run, so 2 and 8 put theirs back on the next frame as RM2k's every-frame
  run does. Called from `load_requested`'s load branch (not the same-map
  one) and from the two new-game paths (`title.s` `leave`, `boot.s`
  `fresh`); not from the load-a-save paths. No far RAM.

**Tests** (ports, `tests/rpgmaker/test_map_permissions.py`, five new
cases): the table against `maps.json` climbed in Python; 105 forbids
escaping on entering; a page's `ChangeEscapeAccess` 0 is given back by a
`Teleport` to a map that allows; a jump to the same map keeps it; loading a
save made on 105 after allowing it keeps it allowed; on Surl (213) with 236
on, saving stays allowed. With main's tools the first three are red —the
table's symbol is missing, and the bit— and the other three green (they
guard the paths that must not set up); with the branch's, all six green.
Rust: `rm2k-rules`' `a_map_inherits_what_it_allows_from_its_parents`,
mapdata's `each_map_carries_what_it_forbids_in_its_order`, and the two
"as the Python wrote it" checks strip the new table.

Divergence: `divergences/what-a-maps-permissions-do-not-model.md` in the
book.

**One test that moved**: `tests/abl/test_debug_map.py`'s bridge test
asserted that escaping stayed forbidden in 66 after crossing under the
bridge (255's autostart forbids it). 66 allows escaping explicitly, so RM2k
gives it back on entering; the assertion was what the ROM did while nothing
read the tree. Changed in its own commit. No golden moved.

### 2026-10-15, Mulita: done, to testing

**Branches** `mulita-map-flags` in the-advocate, the ports and the book,
each with main merged (the-advocate `d5648f1e`, ports `2d6aacc`, book
`25e7f95`). **To install when merging**: `mapdata` and `convert` (convert
compiles `rules`, which gained `Tree::access`; `battle` and `rm2k-render`
compile it too but use nothing new). The runtime changes; `cartridge` needs
no reinstall.

**Verified**, on the merged tree with the branch's tools: ABL's suite,
1540 passed, 2 skipped; `just rust-test` and `just test` green. With
main's tools, three of the six new tests red (see above).

**What it costs**, `just space` on the merged `release`: bank 0 has 972 B
left (three call sites of 7 B each; the table is in RODATA), far RAM
unchanged.

**What the suite does not cover**: the map's save shown in the pause menu
—on ABL it cannot be seen, common events 2 and 8 overwrite it—; it would
show on Dooms 2 and Vampires Dawn, which were not built nor played. The
new-game path in `title.s` (`leave`) runs in every session that goes
through the title, but no test looks at the permissions right after it.

### 2026-11-22, Carpintero: what to look at

Shot on today's main (the-advocate `a30ca61d`, the ports `22c7559`),
Dooms 2's release, snes9x.

![Dooms 2, map 1 "Choose", B at the start: Save grey on the left, where the map forbids saving; red on the right, the same menu with the map's bit cleared by hand](images/a-maps-save-and-escape-flags-are-never-read/dooms2-menu-save-forbidden-and-allowed.png)

**What to look at**: in Dooms 2, B right after the start, on the black
room where Will asks whose story to hear (map 1, "Choose"): **Save is
grey**, the other options red. The map tree forbids saving there and on
every map of the game except the last four (84 "End is near" and the
three after it), so Save should stay grey wherever you open the menu, as
in RPG_RT, until the end. The right half is only there to show what an
allowed Save looks like: it was made by clearing the bit in RAM, not by
playing.

Not looked at here: Vampires Dawn, which forbids saving on all of its
maps by the same tree.
