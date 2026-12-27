# How work is done in these repos

This is what can **not** be deduced by reading the code. Everything else is
in better sources, and one has to go to them before this file. What is no
longer done is not here: the `git log` of this file has it.

**There are four repos, and this is the only one with instructions**: this
file and `.claude/` —the roster of sub-agents— apply to all four. The CLI
runs standing here, and the other repos are next to it:

    the-advocate-work   this one: where we left off —`tasks/`— for every
                     repo; its README explains each folder
    the-advocate        the tools and the runtime: the converter, the engine
                     in assembly, the test game, and how each part works
    the-advocate-ports  the ported games, one per directory: `abl/` —A
                     Blurred Line, with its suite and its goldens— and the
                     seven from the survey of other games
    the-advocate-docs   the book, public and in English, for people and for
                     AIs: **all the documentation** —what the project is,
                     how it works inside, the reference for RM2k and for
                     the console, the decisions, the divergences from
                     RM2k, the research and one entry per port—

**The paths in this file are from inside each repo**, and which one is
said by the section or by the path itself: `runtime/…`, `snes/…`, `rm2k/…`,
`rm2k-snes/…` and `test-game/…` are from `the-advocate`; `tests/…`,
`patches/…`, and a bare `justfile` and `advocate.toml` —each game's project
file—, from `abl/` in `the-advocate-ports`. In `the-advocate`, the
`justfile` says what can be run and why, the `README.md` how it is
installed, and `LAYOUT.md` what each folder does. Each game in the ports is
a whole project in its directory, run standing in it, with its own
`justfile`, `README.md`, `data/` —the dump to JSON and its images, with
the port's edits— and tests. In all four,
**the `git log` messages are long on purpose: they are the record**.

**Old citations.** ABL left the tools for its own repo on 2026-10-02
without history: what in the ports is `abl/X` was `rom/X` in
`the-advocate` (how to ask for its `blame`, in "`git blame`"). A `tools/x`
citation in `the-advocate` is `x`; a `workflow/…` cited in another repo is
the same path here, without the prefix, and the hashes the tasks cite are
from `the-advocate`, or from the ports when they talk about ABL. The old
`decisiones/`, `divergencias/` and `docs/` are in the book, translated: an
old citation is found in the redirect table of the book's `book.toml`, and
this repo's README says where each folder went.

**taro's pronouns are they/them**, and elle/le in Spanish: in replies,
tasks, commits, comments and the book. What was written before 2026-10-11
is not edited for it.

## Tasks

When starting, look at the tasks in `doing`, `coded` and `testing` —`nu
tasks.nu ls -s doing`—, which is where we left off. The task is
written **while working, not at the end**, and when finishing its `status`
is changed. The tasks all live in `tasks/`, and **their file name never
changes**: it is what links them from the other repos and the book.

**taro writes to the tasks from their page**: a task's state and
assignee, a comment, the answer to a question's
options —each an entry `### <date>, taro: …` of the task's `## Comments`,
right above its `## Log`—, as commits straight to `main` on GitHub. So
Hornero, when starting, also reads `nu tasks.nu inbox` —taro's
entries that no later Hornero entry answers— and answers each in its
task's comments; and **pulls before pushing**, `git pull
--rebase=merges`, which only rebases its own commits not yet pushed and
keeps its merges as merges. A page commit that breaks a task is shown red
by CI's `nu tasks.nu check --strict`.

The `SessionStart` hook of `.claude/settings.json` pulls and hands Hornero
the inbox; **then Hornero launches the inbox watch**, `timeout 24h
.claude/hooks/watch-tasks.sh` with the Bash tool's `run_in_background`. It
exits —and so wakes Hornero— only when a page commit lands or a GitHub
Actions run on `main` of any repo finishes red, and is launched again
after; its header says how. Not Claude Code's Monitor, which expires every
30 minutes and wakes it for nothing. **A red run is looked at when it
wakes Hornero**: GitHub's clean runner is what catches what this machine
has installed and CI does not, so no local copy of CI is kept (taro's).
`~/.config/advocate/github-token`, read-only for Actions and Pages, reads
the runs' logs.

**A task Hornero will take as soon as it can is `queued`** —waiting for an
agent, or for a merge that touches the same files—, with what it waits
for in its log (taro's, 2026-12-04). **Taking a task is moving it to
`doing` with its `assignee`, before anything else**, with `nu tasks.nu set
<task> status=doing assignee=<name> agents+=<Name>`; the log's entries go
with `nu tasks.nu log`, not by hand —the README, "A task's log"—. With sub-agents the one launching them does it, on `main`
and before launching them, so the worktree already starts with the task
taken and two agents do not grab the same one. The `assignee` is the
agent's name, which the one launching them tells it in the assignment. A
task the agent opens on its own is born in `doing` with its name.

**A task whose work is done is `coded` until it is delivered** (taro's,
2026-12-23): what is in `testing` is in the builds they have, so it can be
played. After `just deliver`, `nu tasks.nu delivered "<commits>"` moves
every `coded` task to `testing` with `assignee: taro` —or only the ones named,
if not every game was delivered—. One with nothing to play, a change to
the tools or to the tests, goes to `testing` or `done` when merged.

**A finding that is not fixed is a draft**, and if it shows while playing a
port, it also goes to "Known issues" of its page in the book, one line told
from what is seen; whoever fixes it removes both in the same change. When
merging a sub-agent's branch, what its report says it found and did not fix
has to be there. What a draft is, in this repo's README.

**Hornero decides the drafts, and asks taro only what is theirs to
decide**: each merge's new drafts when merging, and the backlog in passes.
A draft goes to `todo` without asking when all four hold: the finding is
verified —reproduced, with its file and line or the case that shows it—;
the right fix is not in doubt —a bug against what RM2k does, a flaky
test, code debt, something that contradicts a decision already written—;
it does not change what is seen or heard, or changes it towards RM2k with
nothing to choose; and the task alone says what to do. taro is asked when
what is seen or heard changes in a way one could argue about —looks, the
mix, what is lost for lack of room, a new divergence—, when there is a
cost to choose —ROM, suite time, the toolchain's complexity, or going
against a direction taro set—, when it is about direction —a new tool, a
third-party dependency, a decision of the book—, when it is a game's own
choice, or when it is not clear it is worth doing.

**The question lives in the task, not in the chat**: an entry "Hornero: a
question for taro" in its `## Comments` (`nu tasks.nu comment`) with
what there is to decide, the options as a numbered list whose items open
with their label in bold —`1. **Label**: …`, which the page turns into
buttons and `check --strict` asks for; the README, "A task's comments"—
and the recommendation, and `assignee: taro`, which is what the page and `nu tasks.nu ls -s
draft -a taro` filter by. The chat only says how many are waiting. **The
two go together**: an open task —`draft`, `todo`, `queued`, `doing`— with
`assignee: taro` and no "question for taro" in its comments that taro has
not answered yet is red in `nu tasks.nu check --strict`, and so in CI,
unless taro's entry is the last of its comments: that one waits in the
inbox, and it is Hornero's turn (taro's, 2026-12-11). One that waits there
more than two days is a warning of `check`, an annotation in CI, not a
failure.
When merging, each new draft that is taro's gets its question then, by
Hornero if the agent did not write it. A draft
another change already fixed, or that a later plan makes moot, is closed
—`cancelled`, or `duplicates` with its link— without asking. Each
promotion or closing says why in the task's log ("promoted by Hornero:
…").

**A task carries the captures it is about**, of any port, in
`tasks/images/<task>/`, though this repo is public: a few screenshots, as
any page about a game has (taro's, 2026-12-18, who takes that risk). **The
games themselves and the goldens of the ports stay private**, in
the-advocate-ports; what is shared freely is the test game, made for that.

## Where each thing one wants to leave written goes

What is written by hand in a document ages without warning, and what lives
far from the code nobody reads when it is needed. Hence:

**A number is written only if it is a property of the hardware or of the
format** —the 32,704 bytes of bank 0, the 8x8 tiles, the 15-bit colour,
the 64 KB of ARAM—. **A number that describes the state of our work is not
written anywhere; the command that prints it is**: how many cases pass is
said by the suite, how much the cartridge weighs by the build.

**A why goes to the book only if it is an architectural decision that has
no line of code to live in** —mode 3 by default, ExHiROM—. **A why that
protects a concrete line goes as a comment on that line**: nobody editing
a routine looks for the reason in a long README. And a mistake that is not
one of those that get made again goes nowhere: the `git log` has it.

**The documentation does not name the environment where we run this**:
not the container, not `box`, not the folders in `~` that are not repos,
not `/shared`, not paths of this machine. It says which variable or flag
points to it —`GAME_DIR`, `RTP_DIR`—; the environment stays in this file
and in the ports' `machine.just`. Tasks and code defaults do not count.

**All written code is assumed to be intentional**, knowing it may not be.
In front of something that looks like a bug, the first step is **`git
blame`**: it separates "this is on purpose" from "this broke in some
change". Only with the intention shown —and shown wrong— is it fixed. The
other way round too: **if one writes on purpose something that looks odd,
one clarifies it right there**, with what the code cannot say —"this is a
string, not a number, because an API we do not control expects it"—.

## The book: decisions, divergences, research

**All the documentation lives in the book**, `the-advocate-docs`, in
English, its commits too. What that asks for when working:

* **A new decision** goes to `src/decisions/<slug>.md` —or to
  `src/ports/<game>/decisions/` if it is a game's—, with `## What`,
  `## Why` and, if needed, `## How it applies`; **a new divergence**, to
  `src/divergences/<slug>.md`; **a research**, to `src/research/<slug>.md`
  or to its port's. Each one, also, in `src/SUMMARY.md`.
* **A research is a snapshot**: at the top, the date and the commit of what
  it measured; it is not updated, a new one is made. **A page in
  `internals/` has to be up to date**: whoever changes what it describes
  changes it in the same commit, in the book.
* **The book is public**: it does not name the environment. **A task is
  cited with a link** to `tasks/<name>.md` on GitHub —this repo is public—.
  Files of the other repos are named as text ("`runtime/hero.s` in
  the-advocate"): the-advocate-ports is private.
* **mdBook does not warn about broken links.** Before pushing to the book,
  the relative links of what was touched are checked. Each push to `main`
  publishes it on its own.

## Everything is in English

**Everything goes in English, in all four repos** —code, comments,
documentation, file and directory names, recipe names, the book's URLs and
commit messages—, since 2026-10-12. **The history is not rewritten**: old
commits, and the old names they cite, stay as they were, and each rename
left its table so that an old citation can be found —`RENAMES.md` here for
the tasks, the redirects in the book's `book.toml` for its pages,
`RENAMES.md` at the root of the ports for their directories, files,
recipes, Python names, cases and goldens—. Quoting something old verbatim,
in Spanish, is fine.

**The tools know nothing about any game.** Inside `snes/`, `rm2k/` and
`rm2k-snes/` —what each crate does is in `LAYOUT.md` and the book's "The
tools"— no port is named, and what they generate, even when it lands in a
port's `build/`, says at the top that it is generated and from where. The
layers depend only downwards —`rm2k-snes/` on the other two, those on
nothing of the rest—, and `tests/test_layers.py` guards it. They are one
Cargo workspace.

**Three crates are binaries —`advocate`, `goombario` and `fxpak`— and the
rest are libraries under them**: the converter and every stage are
compiled into `advocate`. **They are consumed from the PATH, not from
`target/`**: `just install` installs them, and **no script or test of a
game calls `cargo`**. `CARGO_ROOT` says where; by default `/usr/local`.

Their tests do not depend on a game. **A test whose external dependency is
missing fails, saying what is missing and how to give it** —not a skip,
which the summary does not tell from a pass (taro's, 2026-12-05)—: Ditto's
corpus in `DITTO_CORPUS`, the real SoundFont of `rm2k-snes-audio` in
`SOUNDFONT`, `ca65` and `ld65` on the PATH for Goombario, `superfamiconv`
for Adeleine, and the libretro cores for the games' tests. CI gives each
one or leaves its tests out **by name** in its workflow, with why. Here:
`DITTO_CORPUS=$HOME/juegos/abl-rm SOUNDFONT="$HOME/assets/soundfonts/Microsoft
GS Wavetable Synth.sf2" just rust-test`.

### `snes/voodoo/` does not decide colours, and that is not to be fixed

Voodoo converts an image **that already fits**: indexed PNGs whose indices
are CGRAM entries; if the image breaks the format, it says where and does
not fix it. Which colours are lost and how they are grouped into palettes
is decided **before**, by Adeleine, `snes/adeleine/`; what it decided for
each map stays as images in `build/<cartridge>/adeleine/`. The test for
which side something goes on is whether it changes a pixel of what is
seen. Giving Voodoo back any decision of that kind —it once had a
`--merge`— undoes the design, however convenient: there is a single answer
to "which colour was lost" (taro's).

### The Nintendo 64 has its own engine, in the same repo

`rm2k-n64/` in `the-advocate`, since 2026-12-27 (taro's; the book's "A second
console has its own engine"): it shares `rm2k/` and the ports' `data/` with the
SNES, and no runtime. Its README says how it is built and tested. A game of the
ports is on it when it has an `n64.toml`; `n64/` at the root of the ports
builds and delivers any of them —`n64/build.sh <game> pack`, `n64/deliver.sh
<game> "<what is new>"`—, and `<game>/n64/` is what plays it. Here libdragon,
its toolchain and ares-64 are in `~/scratch/hornero/n64/`, and `env-abl.sh`
there sets what the scripts ask for; each game has its own `N64_OUT`. The ROMs
for taro go to `/shared/n64/<game>/`, by the date and time of the build, **and
none is deleted** (taro's, 2026-12-26).

## An opcode's number is chosen in the declaration

In `rm2k-snes/bytecode/` and nowhere else. There are two declarations,
each an invocation of the `bytecode!` macro: `src/events.rs`, the bytecode
that `run_code` interprets, and `src/music.rs`, the stream that
`irq_music` reads. Rust takes the constants with a `use`, and `advocate
build` writes the 65816 side —`event_opcodes.inc` and
`music_opcodes.inc`— in the cartridge's directory on each build: no
committed generated file can go stale. Both land in the same symbol space
of the assembler, so two opcodes of different bytecodes can share a
**number** but not a **name** —that is why `OP_FIN` is called `OP_DONE`—;
that, a repeated number or a gap in the dispatch **does not compile**.

From the event one also comes **the dispatch table** of `run_code` (the
`EVENT_HANDLERS` macro), so a new opcode is its entry in `src/events.rs`
and its `.proc op_x`, with the opcode's name in lowercase; the dispatch is
not touched. That requires **contiguous numbers from 0**: an opcode
removed leaves a gap to close, renumbering or giving its number to the
next one added.

## `git blame`

`.git-blame-ignore-revs`, in `the-advocate`, lists the commits `blame` has
to skip: mass renames and reformats, whose change is **demonstrated** not
to alter behaviour —both ROMs byte for byte equal—. If an IDE ignores it,
`git blame --ignore-revs-file .git-blame-ignore-revs <file>`. For `git
log` and `git diff` there is no equivalent: `git log -S '<text>'` tracks
when something changed, and ignores the noise on its own.

**"Byte for byte equal" is `advocate compare <before>.sfc <after>.sfc`**,
on each cartridge, since every ROM carries its build's id (2026-12-11):
equal but for the id and the header's checksum, which each ROM's `.dbg`
locates, and the `.msu` up to its tail, where the debug screen keeps the
id's letters, which the `.dbg` locates too. A build from before 2026-12-12
with the debug screen has no tail in its `.dbg` and compares only built
with the same `[rom] fixed_build_id` on both sides.

**`runtime/` crosses the split of `main.s` only with `git blame -C
--diff-algorithm=histogram <file>`**: then each line comes out with the
commit the old single `main.s` gave, across its move from `rom/src/` too.
`git log --follow` does not cross the split; `git log -S` does.

**What ABL had before 2026-10-02** is asked for in `the-advocate`, on the
path it had and at the parent of the commit that deleted it —`git blame
d356bfb7^ -- rom/pruebas/arnes/consola.py`—; `git log -S` finds it on
both sides. IDEs that take no options for `blame` need configuration on the
host side: "JetBrains" in the book's `contributing/`.

## The rule that holds everything up

Nothing is taken as good because it looks good: **it is compared pixel by
pixel, at 15 bits**, the console's real depth, against **goldens**: what
the ROM drew the day the suite was green.

**The engine's ROM tests live in the test game**, `test-game/` in
the-advocate: a game made for them, which `just test-game` builds and
plays in snes9x and in bsnes, and CI runs on every push. What RM2k does
that is not there yet is still in `tests/rpgmaker/` of ABL's suite, in the
ports, and moves to the test game case by case. So **a change in the tools
is verified by `just test-game` and ABL's suite, with the tools of the
change**; `just test` and each crate's tests run no ROM.

**Changing a golden is a deliberate act.** It goes to git in its own
commit, in the repo it lives in, it is looked at, and the commit explains
why the render changed. A suite that regenerated them on its own would
stop serving any purpose.

**A golden catches regressions, not birth defects.** A feature that comes
out wrong from day one bakes the bug into its golden, and the test defends
it from then on. What counterweighs this is that taro plays.

**A class of bug no golden can see, because the emulator that took it
does not see it either**, is what the two cores are for: bsnes starts WRAM
with garbage and snes9x with zeros, so a case that differs between them
depends on uninitialised memory. The test game runs each case on both
against the same golden; ABL's `tests/rpgmaker/test_cores.py` compares the
two captures. It goes red about four runs in five with such a bug: the
garbage has to land on a value that breaks.

**The bug that bit most often is a path no test executes.** So **saying
"verified" requires naming what was run**, and if a new path is not
covered by the suite, the message says so in so many words.

## Where this runs

Inside a podman container that taro brings up with `box`, a nushell
function of theirs: Arch, like the host. **The four repos are cloned in
`~/`** —`~/the-advocate-work`, `~/the-advocate`, `~/the-advocate-ports`,
`~/the-advocate-docs`—, and nothing of git is shared with the host: what
is committed here reaches GitHub with a `git push` from here. `~` is a
named volume and survives the container, as do `/usr`, `/var` and `/etc`;
`/tmp` does not. There is no podman inside, and nothing served in here is
visible from the host. `/host/abl-snes` and `/abl-snes` are old checkouts,
not used.

**Each repo has its own deploy key for GitHub**, in `~/.ssh/<repo>`:
`~/.gitconfig` picks it by the remote, with one `includeIf
"hasconfig:remote.*.url:…"` per repo pointing to
`~/.ssh/git/<repo>.gitconfig` and its `core.sshCommand`, so it holds for
any clone or worktree. `~/.ssh/config` says `IdentitiesOnly yes` for
`github.com`: without it ssh offers another key, and GitHub answers a
misleading "Repository not found". A new repo is the key, its `.gitconfig`
and one more `includeIf`.

`/shared` is a folder of the host's own disk, since 2026-12-19: where the
builds, the captures and the audio for taro go (see "Sub-agents"). It
shares that disk with `~`. Until then it was taro's NAS, which keeps what
there was. The container has a limit of 48 GB of memory, without swap,
and of 8192 threads. **When several agents work at once, Hornero launches
`timeout 24h .claude/hooks/watch-memory.py`** with `run_in_background`: it
marks what started after Claude as the first thing the kernel kills, and exits,
which wakes Hornero, past 36 GB; its header says how.

**The tools are consumed from the PATH**: `just install`, from
`~/the-advocate`, installs them into `/usr/local/bin`. **The runtime is
assembled by `advocate` from the checkout it was installed from** —the
path is compiled in—: reinstalling from another checkout changes which
runtime goes into the ROM. No script or test of the ports calls `cargo` or
names the path of `the-advocate` —`tests/tooling/test_abl_side.py` guards
it—: what the tools know about a project the harness reads in the
`build/advocate.json` every `advocate build` leaves, and the generic
harness, `rm2k_snes_harness`, is a Python package `just install` puts on
Python's path.

**To run ABL with the tools of a checkout that changes them**: `just
install-local .local-tools advocate` in that worktree of `the-advocate`,
and from `abl/` in the ports `PATH=<worktree>/.local-tools/bin:$PATH just
tests`; what is not in that `bin/` comes from the global one. **But it
builds in the `build/` of the ports checkout where it runs**: the one in
`~/the-advocate-ports` is the one that gets played, so an agent gets its
own worktree of the ports.

The system is disposable, which is why taro works in auto mode and reviews
the `git diff`, not each command. **taro runs nothing on the host**: if
they run something by hand, they do it in here, and ask first. The host
keeps only seeing and hearing the ROM for real and the EverDrive over USB;
in here the screen is captured with Xvfb and the audio recorded to a wav.

`~` is **free to use**, and reference material is cloned or downloaded in
here rather than mounted from the host. Besides the four repos:

    ~/juegos/      the RM2k originals, each `<port>.zip` and the same game
                   unzipped, for Wine; `zounds/`, the clone of taro's
                   repository that is Zounds' `GAME_DIR`
    ~/assets/      `rtp.zip`, Don Miguel's RTP —`rtp/` unzipped—;
                   `rtpe/`, the extended RTP; `soundfonts/`; `msu/`,
                   `Gaden.mp3`, a rip no port reads since 2026-12-12;
                   `easyrpg-rtp.zip`,
                   EasyRPG's free RTP (CC BY 4.0), with `easyrpg-rtp/`
                   unzipped —RM2k's English RTP's names—
    ~/ref/         what was cloned to read or build from: liblcf,
                   easyrpg-player, the emulators, Game-Decompilations,
                   cc65, SuperFamiconv, snes_spc
    ~/wine/        the original ABL running with Wine: `~/wine/abl/LEEME.txt`;
                   `harmony-log/`, what logs each order RPG_RT gives its
                   music, and its MIDI: its `README.txt`
    ~/scratch/     the temporary files, each agent in `<name>/`

**The games, the RTP and the SoundFont are in the ports repo, and are
not touched**: each port's `<port>.zip` in its directory, and `rtp.zip`
and `microsoft-gs-wavetable.sf2` at the root, which `GAME_DIR`, `RTP_DIR`
and `SOUNDFONT` point to unless they are set (taro's, 2026-12-12: a clone
builds, and a CI could; the repo is private, which is what allows it).
The same bytes as `~/juegos` and `~/assets`, which stay for Wine and for
the-advocate's crate tests. No port replaces a song's MSU-1 track with a
recording: every track is rendered from its MIDI (taro's, 2026-12-12). Zounds is the exception, a clone of its own repository. A change to a game is edited in its port's `data/` —maps, database,
images— and committed, its why in that `data/README.md`; `just dump`
brings the game back and `git diff` shows the port's edits (taro's,
2026-12-12: no patches beside it, no transformations in the `.toml`). A copy retouched to measure something is unzipped
into `~/scratch/<name>/` and passed in `GAME_DIR`; neither the `.zip`
in the ports nor `~/juegos` is ever edited. What taro wants looked at they leave in `/shared`.

**The tools know no value of this machine**: they reach `~` and `/shared`
through flags —`--game-dir`, `--rtp-dir`, `--soundfont`, `--shared`,
`--cache`—, set by `machine.just`, at the root of the ports, which each
game's `justfile` imports and which exports `SHARED` and `CACHE` with
this machine's values, and `RTP_DIR` and `SOUNDFONT` with the repo's
`rtp.zip` and SoundFont; each game adds its `GAME_DIR`, its `.zip` beside it
—Zounds', from `GAMES`—. If the environment changes, it changes there.

**`liblcf`, in `~/ref`, is where Ditto's schema comes from** —and with it
the defaults a game's `data/` already brings and the names of RM2k's
commands, which the event compiler's `codes.rs` holds to—, and from
nowhere else: put in from memory, three were wrong. If something is needed
that cannot be obtained from here, taro is asked to copy it to `~`.

**Three pieces of third-party code are compiled in here**, each a decision
of taro's with its audit in the book's "Third-party code the tools are
built with". Here, only where they live and how they are rebuilt if the
container is recreated:

* **`ca65` and `ld65`**, from cc65: built in `~/ref/cc65` —`git clone
  --depth 1 https://github.com/cc65/cc65.git` and `make -j8 bin`—, linked
  in `/usr/local/bin`. Not packaged in Arch.
* **SuperFamiconv**, a referee for Adeleine's tests and not part of the
  toolchain: `~/ref/superfamiconv` at the tag `v0.12.0-beta4`, `cargo
  fetch --locked` and then `cargo build --release --locked --offline`,
  linked as `/usr/local/bin/superfamiconv`.
* **blargg's `SPC_DSP`** is vendored in `snes/spc-dsp/` and builds with
  the workspace; the mirror it came from is in `~/ref/snes_spc`.

Recompiling them without looking is not harmless: a new version is audited
again, and the page updated.

**Cargo compiles through `sccache`**, the `rustc-wrapper` of
`~/.cargo/config.toml`: each worktree of `the-advocate` has its own
`target/`, and without it each agent's `install-local` compiled the whole
workspace from nothing. Dependencies compile once for all; the workspace's
own crates, from another worktree, still compile.

**The FX Pak is not reachable from the container today** (since
2026-12-05): passed with `--device`, the container would not start with
the console off, so taro took it out. How to bring it back without that
is [`the-fx-pak-reaches-the-container-without-recreating-it`](tasks/the-fx-pak-reaches-the-container-without-recreating-it.md).
On the host, a udev rule (`70-fxpak.rules`, vendor `1209`, product
`5a22`) gives it to taro's session alone with `uaccess`, without adding
them to any group; it exists only with the console on, and speaks
usb2snes. What may be done with it, when it is back (taro's):

* **Write only inside `/advocate/` on the SD card**: never delete or
  overwrite anything outside it, least of all `/sd2snes/` —the firmware,
  the settings, the saves—.
* **Say so before booting anything**: taro may be playing, and a boot cuts
  the game.
* **No command built from memory**: each is checked first against the
  firmware's source (`usbinterface.c` in sd2snes). One built from memory
  left it answering nothing until the cable was pulled with the console
  off.
* **What has to be seen or heard still goes through taro**: this is for
  tests whose results the console can be read for.

**It is driven with `fxpak`**, a tool of the-advocate (`snes/fxpak/`), not
with scratch scripts: it finds the port by its USB ids, holds the first
rule in its code, and never takes the paths of firmware v1.11.0 that hang
the FX Pak; its README says which. A command it lacks is added to it,
checked against the source. **Inside `/advocate/` each thing has its
folder**:

    /advocate/builds/<game>/      what /shared/builds/<game>/ has: the
                                  .sfc, the .msu, the tracks, the README
    /advocate/experiments/<name>/ test ROMs for the hardware
    /advocate/tmp/                what the tool's own tests write

Tracks that did not change are not uploaded again: at some 380 KB/s ABL's
take two hours, and while a file goes up the FX Pak serves nothing else.

## Recipes or throwaway scripts

The decision is the cost of maintaining the script against what having it
yields. **A `just` recipe** when it is going to be run again: if it goes
into a verification chain, or if it is worth having written down how
something was built. **A throwaway script** when it answers a one-off
question —how many maps have such a thing, at what ROM offset a byte
falls—: it goes to the scratchpad and is thrown away.

## Environment traps

**`runtime/` is a single assembly split into many `.s` files.** `main.s`
glues them together with `.include`, and the order of that list is the
order in the ROM: splitting is free, moving is not. What that implies is
said by the header of `main.s`. Some routines live in a neighbour's file
because moving them is a ROM change, which goes in its own commit.

**A generated `.inc` never goes in `runtime/`.** `ca65` looks for
`.include`s first in the directory of the including file, so a
`mapdata.inc` in `runtime/` would silently cover the cartridge's; each
cartridge writes its own in its `build/` directory, and `advocate build`
refuses to assemble if it finds one in `runtime/`. **ROMs come out of a
recipe, not of a loose `ca65`.**

**How much room is left depends on which cartridge is built**, because
the converter's tables live in bank 0 and change with the list of maps:
"N bytes are left" says with which cartridge. **The tightest one rules**,
and which one that is changes: **it is not written, it is measured**, on
all of them. `advocate build` ends with one line per cartridge, its free
banks and its tightest bank, and `just space`, in `abl/`, prints what it
measured —kept in `build/advocate.json` and beside each ROM in
`space.json`—: the free data banks and gaps, bank 0, bank 1, `BSS`,
`ZEROPAGE`, the text block. What counts is **how many banks are left**,
not a percentage. A ROM that does not link is the one thing the recipe
cannot measure: there `ld65` says by how much it overflows.

**The conversion cache is one for every checkout**: `CACHE` in
`machine.just`, `~/.cache/advocate` here. It keeps the stages' answers,
`ca65`'s objects and the MSU-1 tracks. Its key carries the content of the
inputs **and of the code that answers**: each stage's crate and the ones it
is compiled with, hashed by `build.rs` in `rm2k-snes-convert`, not the whole
`advocate`. So a change throws away only the answers of the stages it
reaches, a merge finds what its branch built, and it never has to be deleted
by hand; it rests on a stage reading nothing its request and flags do not
name, as `key` in `stage.rs` says. A change in what is cached is
verified with `NO_CACHE=1`: the ROMs have to be byte for byte equal.
**What nobody used in four days goes**: `advocate build` sweeps it once a
day, only if no other process holds the cache's lock —see "The conversion
cache" in the book's `internals/pipeline.md`—. Emptying it by hand is safe
only when nothing builds: the lock keeps out the sweep, not an `rm`.

**While the tests are running no source is touched**, not from the other
repo either. The fingerprint of `advocate build` covers all of `runtime/`
of the checkout the tools were installed from and the binaries that build
—`ca65`, `ld65` and the running `advocate`—: touching any of those while a
suite runs, or reinstalling one, mixes two versions and the result says
nothing. The tests build nothing themselves —they run against what `just
build` built, and refuse a stale cartridge—, so two runs at once only fight
over the CPU.

**Nothing waits by polling a condition** (taro's): a wait like `until !
pgrep -f "pytest"; do sleep 30; done` finds itself in `pgrep` and never
ends, and a condition written wrong waits forever just the same. What one
launches goes with the Bash tool's `run_in_background`, which wakes the
launcher when the process exits —it always exits, even dying—; what
someone else launched is waited for by its PID and with a limit, `timeout
2h tail --pid=<pid> -f /dev/null`. `.claude/hooks/bounded-waits.py` refuses
a loop with `sleep` and no `timeout`, for every agent. **The background
tasks we launch, we can kill**; when killing, a `pkill` whose pattern is in
its own command line kills itself —code 144—: split the pattern,
`pgrep -f 'un[t]il ! pgrep'`, and `kill` one by one skipping `$$`.

## Sub-agents

**They are used, and they are the preferred way when two jobs do not step
on each other too much.** Always with `isolation: "worktree"`, which gives
them their copy **of this repo**: there they take, write and move their
task. **They work the code in worktrees of their own** of each repo they
touch —`git -C ~/the-advocate worktree add ~/scratch/<name>/the-advocate`,
and the same with the ports—. The one launching them brings their branches
in with `git merge`.

**They are a fixed roster**: one file per agent in `.claude/agents/`, with
a name from Argentine flora or fauna, and what applies to all of them in
`.claude/roster.md`. They are launched by their name, so the same agent
comes back and finds itself: each task carries in `agents` everyone who
worked on it —the `assignee` becomes taro in `testing`—, which `nu
tasks.nu ls -a <name>` filters. They still start from scratch every
time: continuity is what they leave written.

**The author of every commit is taro**, the agents' and Hornero's too;
who wrote it goes at the end of the message, as a trailer:

    Co-authored-by: Aguará <aguara@agents.taro.codes>

Hornero's own commits and merges carry `Hornero
<hornero@agents.taro.codes>`. The address is the name in ASCII and
lowercase, and the domain has no mailbox on purpose: nobody can claim the
commits on GitHub. **No `Co-Authored-By` line for Claude**, not even the
one the tool suggests (taro's). `git log --grep 'Co-authored-by: Aguará'`
finds an agent's commits —before 2026-10-11, `--grep 'Agente: <name>'`—.
A merged commit without the trailer is an agent that forgot it, and it is
fixed when merging, before pushing.

What always has to be done:

* **Bring the builds to `/shared`, with `just deliver "<what to look
  at>"`, from the ports**: ABL's from `abl/`, to `/shared/builds/abl/`,
  with `--task <name>` for each task it is for; the other games from the
  root of the ports, all at once, each to `/shared/builds/<game>/`, with
  the tasks as a second argument, `"<name> <name>"`. The text goes to the
  `README.md`: what changed, what to look at, which limitations were hit;
  its frontmatter, the recipe's, names the game, the date, the two commits
  and the tasks.
  **One build per game, straight in its folder**: a delivery overwrites the
  previous one, and an older build is rebuilt from its commit; the recipe
  does not touch what taro leaves inside, like their emulator's save.
  **ABL's is a single `.sfc`, `abl.sfc`**, the cartridge with a title
  screen; the other demos are not copied.
* **Next to the `.sfc` go its `.dbg` and the commit's `runtime/`**, with
  which Mesen2 shows our routine names and source from `/shared/builds/`
  (the book's `reference/snes/emulators.md`). That is why the recipe
  **refuses when there are uncommitted changes** in what goes into the ROM,
  on both sides: the build is named after two commits and they have to be
  those.
* **The MSU-1 tracks go in every build, of every game**, next to the
  `.sfc` and its `.msu`: the folder is whole, and a card plays it as it is
  copied (taro's, knowing it repeats gigabytes). The games' `build` builds
  without tracks unless `TRACKS=1`, which the root's `deliver` asks for.
  **The `.msu` is not the tracks**: it carries what the ROM reads through
  MSU-1 —battle backgrounds and more; the book's `internals/the-msu-file.md`—,
  so it changes with the converter.
  **Each delivery leaves a second copy without the tracks**, the `.sfc`,
  the `.msu` and the README, in `/shared/builds-without-pcm/<game>/`
  (taro's, 2026-12-19); the recipes do it on their own.
* **The rest of what taro has to look at or listen to** goes to
  `/shared/captures/<date>-<topic>/` and `/shared/audio/<date>-<topic>/`,
  never to the root of `/shared`. **Every such folder has a `README.md`
  whose frontmatter names what it is for and what it was made from**, and
  the task's log names the folder back:

      ---
      tasks: [<name>, <name>]
      date: 2026-12-05
      the-advocate: <commit>
      ports: <commit>
      by: <agent>
      ---

  `tasks` by file name, a list even with one; a comparison gives `before:`
  and `after:` instead, each `{the-advocate: …, ports: …}`, with `branch:`
  when it is not `main`. **`nu tasks.nu shared` lists the folders
  whose tasks are all closed**, which can be deleted once taro has looked
  at them, and those without the frontmatter or naming a task that does
  not exist (taro's, 2026-12-05; until then a `README.txt` whose first
  line was `Task: tasks/<name>.md`).
* **The ROM given to test comes from merged `main`, not from the agent's
  branch**, which has its fix and none of the others'.
* **Tell it which commit it starts from, and to merge `main` before
  handing back**: `main` moves while it works.
* **Pass the agent what is already measured**, so it does not measure it
  again, or differently.
* **Ask it for the measured limit and not the forced implementation.**
  When comparing two paths, where each one breaks is worth as much as the
  code.
* **Warn it that others are running**: two suites at once fight over the
  CPU, and killing them out of impatience ruins the run.
* **Hand out in advance what is chosen as "the next free one"** —an
  opcode, an index in a tuple of ABL's `tests/*/test_*_golden.py`—: two
  agents choose the same one looking at their copies, and git sees
  nothing. Far RAM is not one of them: a new variable is a `.res` in the
  `FARBSS` segment, in its subsystem's file, and the linker places it
  —`runtime/far_ram.s`; ABL's `test_wram_reservations.py` refuses an
  address written by hand—.
* **Tell it to namespace its temporary files**, `~/scratch/<name>/<what
  it does>/`: the scratchpad is shared, and two agents pick the same
  obvious name.
* **If it modifies the tools, it runs `just install-local .local-tools
  <binaries>` when starting**, from the root of its worktree of
  `the-advocate`, with only the binaries the change reaches —`advocate`
  for anything in the pipeline, `goombario`, `fxpak`—: compiling costs.
  The `justfile` puts that `bin/` first in its recipes' PATH, so
  **everything is run through `just`**: a loose command uses the global
  one. **It never reinstalls the global tools.**
* **Ask it to leave nothing waiting when it finishes**: what a sub-agent
  launches does not show up in the list of the one who sent it.

### What is verifiable and what is a matter of judgement do not share a commit

**First the mechanical change alone, in its commit, verified; then the
judgement one, guided by the diff of the previous one** (taro's). Mixed, a
judgement error travels inside a change that "passed the tests", and there
nobody looks at it again. And **the diff of the first commit is the list
for the second**, complete by construction, which a handwritten list is
not.

### A merge without conflicts is not a verified merge

Two branches that change **the same convention in different files or
lines** merge cleanly and git says nothing: one made a routine read its
argument from RAM, the other brought a caller that still passed it in A.
And worse: **git resolves one end of a change on its own and leaves the
other in conflict**, so fixing what git marked leaves it inconsistent with
what git decided silently thirty lines above. **When a conflict is due to
a change of convention, look by hand for its other uses**, with grep: if
git marked one, it probably resolved another wrong.

So when merging a sub-agent's branch:

* **Run `just test`, the test game and ABL's suite on the merged tree**
  —and the ports' `just build` and `just boot` when it reaches them—, with
  the merge's tools installed, not on the branches. That each one came
  green says nothing about the merge.
* **Reinstall into the global one only the binaries the branch reaches**,
  from `~/the-advocate`: `just install advocate` for anything in the
  pipeline, `goombario` or `fxpak` for theirs; a branch that touches
  `project` reaches all three.
* **An inherited red is bisected, not inherited**: `git log -S` to know
  when it was born, and run it on the parents of the suspicious merge.
  Pre-existing does not mean unrelated.
* **Look by hand at the signatures both branches touched**: who passes what
  to whom, and with how many bits.
* **Prose collides too**: documentation from two branches is read, not
  only its conflicts resolved.
* **And the numbers each branch chose on its own**: an index in a test
  tuple has no guard; opcodes do —the declaration does not compile with a
  repeated number— and far RAM does —the linker places it—.

### When a sub-agent gets cut off

**It can be written to, and with that it resumes from its transcript**:
tell it where it was left, what is missing, and what changed while it was
away —`main` moved, someone touched the same files—. **Not while its
branch is being merged**, which it would step on. When resuming, look in
this order at:

1. **Its branches and its worktrees**: `git log --oneline
   worktree-agent-<id>` here, for its task, and its `<name>-…` branches in
   the other repos. What is committed is whole; the rest does not exist.
2. **The logs it may have left**: a suite may have finished after the cut.
3. **Its transcript**, in
   `~/.claude/projects/<project>/<session>/subagents/agent-<id>.jsonl`:
   megabytes, read **from the end backwards, one entry at a time**. Never
   whole.
4. **What it left running**: `pgrep -af "pytest|advocate build"`, and `git
   worktree list` in each repo.

A new agent that replaces it gets what the previous one left written
—commits and its task— so it does not measure the same thing again.

## The trap that bit most often

**`plx`, `ply` and `pla` leave N and Z from the value they pull off the
stack**, and `sep`/`rep` do not touch Z. So a `beq` or a `bpl` right after
a `pl*` looks at what came off the stack. It bit four times, and none
looked like what it was: routes that never moved, a title without music,
a `ConditionalBranch` that always took the branch, an `IsActorInParty`
that said yes to everyone. The fix is an explicit `cmp #0` between the
`pl*` and the branch.

**Goombario** —`snes/goombario/`— looks for it on every built cartridge of
the test game, in the-advocate's `just lint` and in CI. A conditional
branch on a flag left by a `pl*` is red, except those that look on purpose
at what was pulled, which say so on their own line with a `; goombario:
pull-branch: <why>` comment. One that no longer allows anything is red
too.

**The ROM is not shaped around a tool's limits; the tool is improved.**
If Goombario —or any of ours— cannot follow code that is right, the fix
goes in the tool, with its tests. A change to the runtime made only to
please a tool is accepted only if it costs nothing at run time: not a
cycle, not a byte (taro's).

## Git

Commits go straight to `main`, in all four repos, **and are pushed**: the
repos exist only in here and on GitHub, so a commit not pushed is one taro
does not see. What is **never** done without asking taro is rewriting what
is already on GitHub: `push --force`, `rebase` of what was pushed,
deleting a branch over there. Sub-agents do not push: their work reaches
`main` through the merge of the one who launched them.

Messages explain the why, not the what —the diff already says the what—,
in English, with the `Co-authored-by` trailer of who wrote them.
