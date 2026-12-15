---
name: "The runtime cites events.py, a file of ABL's harness"
description: "Some thirty comments in the-advocate's runtime/, the emission's header and the audio's emit.rs send the reader to `X in events.py` for a why: that file is `abl/tests/harness/events.py` in the private ports, and four of the names cited are not in it any more"
type: docs
game: advocate
status: doing
author: carpintero
assignee: tijereta
agents: [Tijereta]
links:
  found-in: [the-python-s-last-traces-in-the-tools]
  relates: [names-still-in-spanish-in-the-code]
---

Seen by Carpintero on 2026-12-05, reviewing
[`the-python-s-last-traces-in-the-tools`](the-python-s-last-traces-in-the-tools.md)
at the-advocate `206750ce` and the ports `31bc8e74`. That task left these
citations "Not done" on purpose —"moving them to the event crate is the
job its docstring describes"—, and no task holds that job.

**What is seen**: `grep -rn "events\.py" runtime rm2k-snes --include=*.s
--include=*.rs` in the-advocate gives 33 lines; about 30 send the reader
to a note there in the present tense —`runtime/interpreter_keys_and_waits.s:12`
"OP_KEY in events.py, which is where the reason lives",
`runtime/rain.s:6`, `runtime/variables.s:41`, `runtime/party.s:270`,
`rm2k-snes/mapdata/src/emit/header.rs` 150-302 (which goes into every
`mapdata.inc`), `rm2k-snes/rm2k-snes-audio/src/emit.rs:536`…—. The file is
`abl/tests/harness/events.py` in the-advocate-ports, a private repo, while
the-advocate is public and its tools know nothing of a game.

Four of the names cited are not in that file today (`grep -c`):
`PASO_POR_VELOCIDAD` (`runtime/bank1.s:85`), `RUTA_DIAGONALES`
(`runtime/bank1.s:172`), `VAR_RANURA_MAX` (`runtime/variables.s:47`) and
`ENC_SEED` (`emit/header.rs:228`): the first three are Spanish names from
before the move to English.

The file's own docstring says the notes stay there "until those citations
point at the crate, … with its copy there".

## Log

### 2026-12-05, Hornero: promoted to todo

A public repo citing a private file, four of the names gone: the citations point to what holds the value in the-advocate. Nothing to choose.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Tijereta

The documentation batch, with Tijereta.
