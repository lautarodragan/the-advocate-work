---
name: "ABL's release loses its test pages"
description: "ABL's release still carries 107 cases of tests/cases/ as test pages; the engine's move to the test game as real situations, and ABL's own tests stop needing a page to reach their place"
type: test
game: test-game
status: doing
assignee: carpintero
agents: [carpintero]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
---

After the move's three rounds ABL builds `release` alone, but `release`
still carries `tests/cases/` —107 cases on 2026-11-30, the-advocate-ports
`71a7d23b`— as test pages behind ABL's remaining tests. taro, on
2026-11-30:

> vamos con step-to-3, y las páginas de pruebas de abl release (pasarlos al test game)

**The first step is the classification of the 107**, case by case: which
test asks for each (by a quoted name or one built in code, like
`party-11-in-%d`), and of which kind —an engine test whose state is built
by the page (it moves to the test game now, as a real situation, by the
first rounds' rules), an engine path found on ABL's own maps, A Blurred
Line's own content, a check over the whole cartridge, or a case no test
asks for (it goes now)—. How ABL's own tests reach their place without a
page is a question for taro in the parent's comments.

## Log
