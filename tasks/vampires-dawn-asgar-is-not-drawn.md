---
name: "Vampires Dawn: Asgar is not drawn"
description: "From the intro's switch to Asgar on, the hero has no graphic on Irrenhaus (16) nor on Shannar (15): he walks, talks, takes the stairs and the menu shows him as the only member, but nothing is drawn where he stands"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-04T12:08:42-03:00
created: 2026-12-03T19:57:39-03:00
assignee: taro
author: hornero
agents: [Hornero, Aguará]
links:
  found: [a-fresh-port-worktree-s-just-tests-says-xdist-is-missing, a-cached-build-s-converter-log-leaves-warnings-out, a-possible-leader-takes-a-palette-from-the-scenery]
---

Seen by taro on 2026-12-03, playing the build delivered that day (ports
`48d4bd5a`, the-advocate `cea05da5`):

> Asgar no parece renderizarse, ni en Irrenhaus (mapa 16) ni en Shannar
> (15). Todo lo demás anda bien, y puedo abrir el menú y ver que es
> parte de la party (y único miembro). Puedo moverme (aparentemente),
> bajar las escaleras de Shannar a Irrenhaus (EV0001, `Teleport:
> 0016:Irrenhaus (2,27)`), hablar con NPCs en Shannar, intentar salir del
> pueblo (triggerea el "I should go to the mayor to..."). Simplemente no
> tiene gráfico.

What leads there: map 27's `EV0008`, second page (switch 47), teleports
to 16 and, after the `OpenSaveMenu`, changes the party —`+2` Asgar,
`-12` the Boy— with move routes on the hero around it; then map 16's
`EV0017` (autostart) and map 17, Asgarvorstellung, before coming back.
Asgar is actor 2, CharSet `Extra2`, index 2 (`data/db/actors.json`). Not
known yet whether it happens on a new game, after loading the intro's
save, or both: taro had just tried that save.

Reproduced on 2026-12-03 by Aguará: see the log.

## Comments

### 2026-12-03, Hornero: a question for taro: the palettes the fix costs

Aguará's fix works —Asgar is drawn on 16 and 15, on a new game and
after loading; ABL's ROM comes out byte for byte the same— but it has a
cost in what is seen, and that is yours to decide. The branches
(`aguara-asgar-not-drawn` in the-advocate, the ports and the book) are
not merged yet.

The cause: the converter decides which actors can lead by playing each
map's pages from the cartridge's party, and the intro's hand-over to
Asgar is built across maps (3 → 14 → 27), so Asgar was in no actor
table and the hero had no poses. The fix plays each page also from the
party it presumes. That adds leaders: in Vampires Dawn Asgar, Vincent
and the thief (14); in The Frozen World Borto and the Dark Wizard. A
new leader that also stands on a map as an event gets a palette of its
own there, and on two places that palette is taken from something else:

* **Vampires Dawn, map 163 (Herlis)**: the roofs' shadow strips come
  out brown instead of dark green (`zoom-163.png`).
* **The Frozen World, the battle**: the Fight plate comes out a duller
  red, with a brown hilt instead of yellow; its golden
  `frozen-world-battle-fight-plate` goes red (`fw-fight-plate-side-by-side.png`).

Captures in `/shared/captures/2026-12-03-asgar-not-drawn/`.

Options:

1. **Merge as it is**: bless The Frozen World's golden, accept both
   colour losses, and open a task to win them back (a leader standing
   as an event with the same graphic could share the event's palette
   instead of taking another).
2. **Hold the merge** until that task is done, and keep Asgar invisible
   meanwhile.
3. **Merge only for Vampires Dawn's sake, without the new leaders that
   cost colours**: no, there is no clean way to choose them by hand that
   is not a list in each game's project file.

My recommendation is **1**: an invisible hero blocks playing the game
from the intro on, and two shades are a smaller loss that can be won
back afterwards.

### 2026-12-03, taro: merge it

> mergealo! los colores en las capturas cambian muy poco, y no podemos no
> mostrar el héroe

(In the chat, copied here by Hornero.)

### 2026-12-03, Hornero: merged

Merged with option 1: the-advocate `6131c125`, the ports `7be3a03f`, the
book `3f40161`. The colours go back in
[`a-possible-leader-takes-a-palette-from-the-scenery`](a-possible-leader-takes-a-palette-from-the-scenery.md).

## Log

### 2026-12-03, Hornero: opened and taken for Aguará

At taro's request, in `doing` for Aguará.

### 2026-12-03, Aguará: reproduced, and the cause

Reproduced on ports `48d4bd5a` / the-advocate `cea05da5`, on a new game
and after loading the intro's save alike: the save and the page it resumes
have nothing to do with it. With the party the intro leaves on map 27's
`EV0008` page 2 —the Boy (12) alone—, its `+2, -12` leaves Asgar alone,
and `pick_hero_graphic` (`runtime/party.s`) does not find him in the map's
actor table: `hero_poses` stays at zero and `place_hero` draws nothing.
`hero_transp` and `hero_hidden` are both 0 —map 16's `EV0017` fades him
with seven 40s and brings him back with seven 41s, and that works—.

Hornero's `repro.py` did not show it because it jumps to map 27 with the
party the new game has at that point, Valnar (1): there `+2, -12` leaves
Valnar in front, drawn.

The actor tables carry the converter's `possible_leaders`
(`rm2k-snes/convert/src/scan.rs`), and for Vampires Dawn they are
`[6, 1, 11, 12]`: no Asgar. It plays each map's pages in file order from
the cartridge's party (Unsichtbar, 6), each page alone from it, and from
an empty party if some page ends empty —none does here—. From `[6]`,
`+2, -12` leaves Unsichtbar leading. What makes Asgar lead is a chain
across maps —map 3's `EV0001` (+1 -6 +12 -6), map 14's `EV0011` (-1
+12), then this page—, which no per-map play sees. `git blame`: the
per-map reset is f804266b (the Kersh fix, 2026-09-07), the page-alone and
empty-start plays 757058ca and 701ecc3b (Dooms 2, 2026-10-16), all
deliberate and each a fix of an undrawn hero; this is one more case of
the same approximation.

Measured with a Python model of the play over every page of each game
(without the compile filter): a global fixpoint over parties makes
Asgar, Vincent (4), Alaine (13) and the thief (14) leaders in Vampires
Dawn, but in ABL it adds eight leaders the story never puts first (the
opening after map 117's page, and the like), each a palette of its own
where they stand as events. What I take instead: **each page is also
played from the party it presumes** —the actors it removes before adding
them, in that order— and **only an actor the page itself adds counts as
its leader**. A page that removes the Boy presumes the Boy is there. That
gives Vampires Dawn 2, 4 and 14 more, The Book of Three 13 and 14, The
Frozen World 12 and 13, and nothing new for ABL, Dooms 2, Zounds, Desert
Nightmare, Sunset or El Dorado.

The red test: `tests/test_vampires_dawn_asgar_leads.py` in the ports,
red on both cores.

### 2026-12-03, Aguará: the fix, and what it moves

the-advocate, branch `aguara-asgar-not-drawn`:

* **The converter**: `possible_leaders` plays each page also from the
  party it presumes, and only an actor the page adds counts; with a unit
  test in `scan.rs` made of Vampires Dawn's three pages and ABL's map
  148 (the presumed actors do not lead for being presumed).
* **The flash check** (`convert.rs`): a page that flashes the hero on its
  own map, with a possible leader's graphic also standing there as an
  NPC, stopped the build. With the new leaders The Frozen World's map 140
  stopped it —its `EV0009` flashes the hero where Borto (12) and the
  Wizard (13) stand, and both now lead: map 3's `EV0026` and `EV0032`
  put each in and take Lutine out—. With more than one possible leader
  which one leads at the flash is not known, so it is a warning, as the
  flash after a teleport already was; a route-given graphic, or a single
  leader, still stops it.
* **The test game**: the tester's `party-full` and `party-handed-over`
  (group "Camp") and `tests/test_party_handed_over.py`, red with the
  tools before the change on both cores and green after. The hand-over
  goes before the filling on the shelf, so the file order does not find
  Fen on its own; and since the empty start is on in the test game, only
  a full party tells the presumed play apart: Alda, who does not fit, is
  the one an empty party would put first.

Ports, branch `aguara-asgar-not-drawn`: `tests/test_vampires_dawn_asgar_leads.py`,
red before on both cores and green after.

Measured, Vampires Dawn (`just space`, release): bank 1 133 B left before
and after; the data banks were already full, and the gaps in them go from
1,450 B to 705 B —the new rows of the actor tables—.

What it costs to see, Vampires Dawn, converter logs of fresh builds
(`CACHE=` empty) before and after: map 163 (Herlis) goes from 13 to 27
graphics drawn with someone else's palette and its raindrops are lent one
—the thief (14) stands there as an event, and as a leader he takes a
palette of his own—; the roofs' shadow strips, baked events, come out
brown instead of dark green. Map 87 goes from 4 to 5 (a crate), maps 6
and 239 one fewer each; a new warning, map 6, a hero flash shared with
an NPC drawn as the thief. The Book of Three: no change in the logs. The
captures, before, after and difference, of Irrenhaus, Shannar and maps
163, 87 and 6, are in `/shared/captures/2026-12-03-asgar-not-drawn/`.

### 2026-12-03, Aguará: narrowed to hand-overs, and what stays red

The first version changed ABL's cartridge: its debug room's companion
doors (map 1000, a patch) take Arden, Saldra and AG7-17 out, whichever is
there, and put one in, and played from that presumed party each one went
in first. ABL's suite stayed green (666), but the rain of maps 37, 38 and
288 lost colours. Narrowed (the-advocate `ea8ec565`): an actor counts only
if the page put him in **behind** someone and its removals then left him
in front —Asgar behind the Boy—. With it ABL's `release` is byte for byte
the one of `cea05da5` (`3c0b2e76…`), The Book of Three's too; Vampires
Dawn keeps 2, 4 and 14 new, The Frozen World 12 and 13.

**The Frozen World's golden `frozen-world-battle-fight-plate` goes red,
and is not blessed**: its battle map (1) flashes the hero, and Borto and
the Wizard, now leaders, stand there as events, so they are drawn apart
with palettes of their own (`separate_from_hero`), and the Fight plate
falls on someone else's: duller red, the hilt brown instead of yellow.
Both lead in the game (map 3's `EV0026`/`EV0032`: +12 or +13, -11
Lutine). Whether that cost, and map 163's shadows in Vampires Dawn, are
worth Asgar, Vincent and the thief drawn is taro's call; the capture is
in the `/shared` folder above (`fw-fight-plate-*`).

Runs, with `.local-tools` (`advocate`) of the branch: `just test` 31
passed; `crate-test convert` 95 passed; `cargo fmt --check` and clippy
of the converter clean; ports' `just boot` 231 passed, 1 failed (the FW
golden above); ABL's `just tests` 666 passed, 2 skipped, with the final tools too; the test game's `just
test-game` (FluidR3_GM) 1559 passed, 52 skipped, 1 xfailed.

Not mine and not explained by this: map 17's broken screen (Alaine's
picture). Hornero's `repro.py` jumped to map 27 with Valnar (1) in the
party, which is why Asgar looked drawn there.

Drafts opened: `a-fresh-port-worktree-s-just-tests-says-xdist-is-missing`,
`a-cached-build-s-converter-log-leaves-warnings-out`.

### 2026-12-03, Aguará: to `testing`

To install when merging: `advocate` (the converter is compiled into it;
`convert` is a library). Branches `aguara-asgar-not-drawn` in
the-advocate, the ports and the book.
