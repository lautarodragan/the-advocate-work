---
name: "The book still points at the tasks' old folders"
description: "Two current pages of the book send the reader to tasks/todo/ and tasks/wishlist/, folders that no longer exist: the state lives in each task's status"
type: docs
status: doing
author: aguara
assignee: tijereta
agents: [Tijereta]
links:
  found-in: [tests-without-the-stages-subcommands]
---

Seen by Aguará on 2026-12-05, in the-advocate-docs at `133a5ea`,
while reviewing the book pages of
[`tests-without-the-stages-subcommands`](tests-without-the-stages-subcommands.md).

* `src/ports/abl/README.md:221-222`: "what is decided and not started is
  in `tasks/todo/` in the-advocate-work, and what we would like and nobody
  is doing in `tasks/wishlist/`";
* `src/divergences/README.md:5`: "the wishlist, in `tasks/wishlist/`".

The tasks all live in `tasks/`, with their state in the frontmatter (this
repo's README). Research pages and the dated progress page also name the
old folders, but they are snapshots and stay.

**To reproduce**: `grep -rn 'tasks/todo\|tasks/wishlist' src` in the book.

## Log

### 2026-12-05, Hornero: promoted to todo

Broken pointers in the book; nothing to choose.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Tijereta

The documentation batch, with Tijereta.
