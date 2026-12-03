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

Not reproduced yet.

## Log

### 2026-12-03, Hornero: opened and taken for Aguará

At taro's request, in `doing` for Aguará.
