---
prefix: gfm
max-line-length: 100
---

# Review panel

The agents that review this repository's pull requests, through the `review-panel` skill: each in a
Herdr app space `gfm-<agent>`, working in its own worktree beside the checkout,
`grado-factorio-modpack-panel/<agent>`, detached at `origin/main`. `panel.py up` starts what is not
running.

| Agent | Command | Clear |
|---|---|---|
| codex | `codex --no-daemon` | `/clear` |
| antigravity | `agy` | `/clear` |
| fable | `claude --model claude-fable-5-2` | `/clear` |

- **Agent**: the space's suffix and the answer file's name; `a-z`, `0-9`, `-` and `_`.
- **Command**: the bare command with its model; the app wraps it in `pwsh -NoExit -Command`.
  Codex needs `--no-daemon`, or its commands run outside hc.
- **Clear**: what `panel.py reset` sends to start a new conversation; empty means `/clear`. A clear
  keeps the program and its model: after editing a Command, run `panel.py up --restart`.

**The combined comment names a branch commit by its subject, in quotes, and not by its hash**
(Truls, 2026-12-25), by [`issue-tracker.md`](issue-tracker.md)'s rule on naming one. The skill
writes hashes into its post copy and says not to edit it. Here each branch hash in it is replaced by
hand before the comment is posted, and none is switched after the merge.

The three agents and their commands are those of the panels of grado-factorio-tools (`gft`),
realistic-fusion-refreshed (`rf`) and true-nukes-refreshed (`tn`), read from their panel files on
2026-12-24. Truls had this panel added that day to review the stack of pull requests #444 to #447.
