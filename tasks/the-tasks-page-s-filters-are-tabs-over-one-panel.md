---
name: "The tasks page's filters are tabs over one panel"
description: "Type, project and author were a row of buttons each, long enough to scroll sideways; they become tabs on the line of `waiting for you`, over one panel that opens in the page and covers nothing"
type: feature
status: done
status-changed: 2026-12-24T16:01:47-03:00
created: 2026-12-24T14:38:48-03:00
author: taro
assignee: hornero
agents: [Hornero]
---

taro, 2026-12-24, in chat:

> La filta de estado la podríamos mantener como está, porque la uso bastante, y que solo haga falta un click está bueno.
>
> Las demás, creo que podríamos comprimirlas en usa sola fila, donde cada filtro tiene su dropdown o similar.
>
> conceptualmente, puedo imaginarme a los botones de filtros como pestañas de un panel de pestañas, que está colapsado normalmente, y se abre cuando hacés click en cualquiera de las pestañas.

Hornero's change to it: the panel is in the page's flow and moves the list
down instead of floating over it. So nothing is covered, the list is seen
changing, and a click outside has nothing to close; Esc and the same tab close
it. On a phone it is the same panel, with its buttons on as many lines as they
need.

**A trial for taro to try**, on the branch `hornero-filter-panel`, not merged:
`/shared/captures/2026-12-24-tasks-page-filters/index.html`.

## Log

### 2026-12-24, hornero: On the page: taro tried it, and yes

After three rounds on the trial. What it became, besides the tabs:

* **The states fold into groups**, taro's idea: in progress, pending and
  closed, one open at a time, the others one button with their total. Opening
  one shows all its tasks, and a state of it narrows.
* **The buttons travel** to their group's pile and out of it, moved with the
  Web Animations API from where they were seen, so a click in the middle goes on
  from there.
* `waiting for you` after the tabs; Esc leaves an empty search.

> ay lo amo!
>
> dale, pasalo a la página de verdad
