---
name: "Vampires Dawn: Asgar is not drawn"
description: "From the intro's switch to Asgar on, the hero has no graphic on Irrenhaus (16) nor on Shannar (15): he walks, talks, takes the stairs and the menu shows him as the only member, but nothing is drawn where he stands"
type: bug
game: vampires-dawn
status: doing
assignee: Aguará
author: hornero
agents: [Hornero, Aguará]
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
