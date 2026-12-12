# Feature branching

Repos here put a `dev` integration branch between feature work and `main`, and
the **feature-branching** skill owns that flow end to end: where a branch forks
from, how it's committed, how submodules are handled, and how it lands on `dev`.

Before starting a substantial chunk of development — a feature, a non-trivial
fix, a refactor spanning more than a few edits — ask whether to run it through
that skill, and wait for my answer. Don't create branches or worktrees ad hoc,
and don't assume the answer: a quick edit in place, left uncommitted for me to
review, is often what I want.
