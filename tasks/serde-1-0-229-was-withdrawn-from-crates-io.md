---
name: "serde 1.0.229, which Cargo.lock fixes, was withdrawn from crates.io"
description: "The version of serde the-advocate builds with was yanked: it still builds, with a warning, and nobody has looked at why it was withdrawn; 1.0.230 is out"
type: refactor
status: todo
author: hornero
agents: [Cardón]
---

Cardón's `just install-local` warned of it on 2026-12-19. A yanked version is
still served to a `Cargo.lock` that names it, so CI and every build go on.

**What to do**: read why it was withdrawn, and the difference between the two
versions, before updating; then `cargo update -p serde`, with whatever of its
family has to move with it and nothing else; the whole chain, and the thirteen
ports byte for byte equal with `advocate compare`. If the reason touches what
we were building with, say it here.

## Log

### 2026-12-19, hornero: Opened

Not urgent: nothing fails. The update of a dependency is looked at before it is
taken.
