# Working in this repo

## Solution files are never edited by an agent

Never modify solution files (`AoC-*/day-*.py`, `.hs`, `.kt`, `.sh` and the rest) and never run a formatter or autofixer over them. They are a personal record of how each puzzle was solved at the time, so only handwritten edits belong in their history. The showcase app in `scratch-app` also reads this source code as input.

Tooling must be additive. Harnesses, configs and Makefile targets go alongside the solutions and are scoped so they cannot rewrite them:

- scope formatter targets to agent-written directories only (`ruff format harness`, never `ruff format .`), as `AoC-2022/Makefile` does
- lint with read-only checks
- when a day's output is inconvenient, record that in a manifest instead of normalizing the solution
