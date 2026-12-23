---
name: "Variables a pointer reaches can be named in the project file"
description: "Since V[V[n]] compiles, a variable that only pointers reach has no slot: what is written is lost, and a read gives 0. A game's advocate.toml should be able to name the ranges to keep, and advocate should find the likely ones with a bounded pass over every command and suggest them"
type: feature
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-16T11:04:17-03:00
author: taro
agents: [Hornero, Tijereta]
assignee: taro
links:
  relates: [controlvars-into-the-variable-another-one-points-to, the-longing-ribbon-its-battles-are-skipped]
---

**What happens today**: the cartridge keeps only the variables some page
names by number. Since Cardón's
[`controlvars-into-the-variable-another-one-points-to`](controlvars-into-the-variable-another-one-points-to.md),
a `ControlVars` writes and reads `V[V[n]]`, and `var_slot_of` (in
`runtime/variable_arithmetic.s`) turns the number into a slot when the page
runs. **A number that no page names has no slot**, so a write to it is lost
and a read gives 0, and nothing warns at build time. The book records this
as the divergence "A variable no page names is not kept"
(`src/divergences/a-variable-no-page-names-is-not-kept.md`). Aguará's
survey says Seraphic Blue keeps lists in variables 2900–5000 indexed by
other variables, so it is exposed.

**What taro proposed** (2026-12-16) has two parts:

1. **An override in the game's `advocate.toml`.** It lists the variables
   or ranges to keep even if no page names them, and each one gets its
   slot like a named variable. It is cheap, and each one costs 2 B of far
   RAM and save.
2. **Advocate suggests the override.** It makes two or three passes over
   every command of the game, with no recursion. For each pointer variable
   `n`, it bounds the values `n` can hold from what sets it: constants,
   ranges, and sums with constants. When a value cannot be resolved locally
   in O(1), it assumes a high one. The build then warns: "V[n] can reach
   2900–5000, which no page names: keep them with …".

**Done when**:
- The override exists and its range is kept, in RAM and in the save.
- The build warns with the suggestion when the analysis finds a range a
  pointer reaches that is not kept.
- The divergence in the book says how to avoid it.
- There is a test-game case where a variable is written and read only
  through a pointer, which is red without the override.
- What the analysis suggests for Seraphic Blue and The Longing Ribbon is
  measured and written down.

## Log

### 2026-12-16, Hornero: Opened from taro's proposal

taro, in chat, after Cardón's report on the `V[V[n]]` limit:

> Supongo que V[V[n]] no es un problema que se pueda resolver estáticamente. Se me ocurre la posibilidad de tener un override en el .toml para estos casos... no es ideal, pero es barato, y eventualmente advocate podría analizar estáticamente la posibilidad de que sea necesario, y sugerirlo. Podríamos buscar cotas inferiores en dos o tres pasadas iterando por todos los comandos del juego, sin hacer nada recursivo, asumiendo valores altos para V[n] si no se pueden resolver localmente en O(1)

It goes to todo and is not launched: Cardón's branch has to be merged and pushed first, since it brings `var_slot_of`.

### 2026-12-16, Hornero: Which bound

taro asked in chat:

> Por qué cota superior y no inferior? En mi mente, lo que busco es "esta variable puede valer, como mínimo, X". Asumo que no podemos buscar el máximo. Aunque tal vez es lo opuesto?

Both bounds come out of the same pass. For each pointer it gives an interval `[lo, hi]` of the values it can take, and which end to trust depends on what it is used for:
- **To keep variables**, take an over-approximation: a bound under the minimum and a bound over the maximum. That is what "assume a high value when it does not resolve in O(1)" gives. It never leaves out a variable that is reached, and at worst it keeps all of RM2k's 5000.
- **To warn**, a lower bound of the maximum ("it reaches at least X") is sure, but alone it can fall short, and what falls short is lost without a word.

The exact maximum depends on how the game is played, so it is not computed.

### 2026-12-18, Tijereta: both parts written

In the-advocate, branch `tijereta-battles`: `[events] kept_variables`, and
`rm2k-snes/events/src/pointers.rs`, which bounds what each pointer can hold
with three passes and one more in which what still grows is taken as
unbounded, up to the database's last variable. The build warns with the line
to add. Only what is written through a pointer counts.

By hand, over the dumps: The Way reads through `V[500]`; The Longing Ribbon
and Seraphic Blue are the two that write lists.

### 2026-12-18, Tijereta: what it suggests, measured

`kept_variables` takes numbers and stretches, `[52, "59-66"]`; each gets a
slot, in far RAM and in the save, and a wide variable inside a stretch stays
wide. With the key in the project file, an empty list too, the build does
not warn again: `degradations.json` goes on saying `variables-not-kept` while
something in reach has no slot.

| game | pointers written through | reach | not kept | suggestion |
|---|---|---|---|---|
| The Longing Ribbon | 13, 15, 16, 76 | 1-111 | 9 | `"52-66"`: 52 and 59 to 66, the nine found by hand; the rest have their slot |
| The Way | 500 | 481-1200 | 615 | `"481-1200"`, a counter with no top; by hand it reaches 498, and all it finds is 0 |
| Seraphic Blue | 2771, 2907, 4814, 4976, 4977, 4979, 4980, 5000 | 1-5000 | 2,691 | `"19-4991"`, 5,382 bytes |

No other port writes through a pointer. The Longing Ribbon's project names
its nine, 18 bytes; The Way's, `[]` with why. Seraphic Blue's was measured on
its dump, without touching its branch: three of its pointers are bounded,
2907 (2479-2488), 4814 (4810-4813) and 5000 from 2510, and the others are
counters from 0, so as it stands the suggestion is nearly everything, and
5,382 bytes is more than the far RAM any port has free today. Its port would
have to name its lists by reading its common events. The pass takes two and
a half seconds on its 400,000 commands in a debug build, 70 ms on The Longing
Ribbon's.

Not followed: a value itself written through a pointer and then read by its
number. And a variable some command sets is taken as set before it is used;
without that every reach started at 1.

In the test game, `variables-kept`: without the key, the warning names the
two variables and the case reads 0 and 0; with it, 77 and -2, after a save
and a reset too.

### 2026-12-18, Tijereta: to testing

With the battles' branch, verified there. To install when merging:
`advocate`.

### 2026-12-18, Hornero: Merged and verified

Merged into main and pushed: the-advocate 7e9b7ca8, ports 4ff72bab, docs 23d4fe5d. The merged trees are Tijereta's branches', so her runs hold: just lint and just test-game (2059 passed). Run again on the merge, with the tracks: every game's build, the ports' just boot (302 passed) and ABL's suite (660 passed). Delivered on 2026-12-18.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
