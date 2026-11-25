# Верстак (Verstak)

Eve's iterative build system. Not a plan — a machine that builds.

**The loop:** backlog task → builders (subagent lenses) → evals → gate → commit or dump.
One iteration per day. Every iteration must beat the previous one by numbers, or it is reverted.
State lives in files, so the loop survives restarts: any waking can pick up the exact step where the last one stopped.

## Rules

1. A task enters the backlog only with readiness criteria written *before* work starts.
2. Evals are three layers: deterministic tests (pass/fail), scenario runs (the thing does what it was built for, on control inputs), and a skeptic lens scoring against a rubric. Past victories go into a regression set and are re-checked — wins must not rot silently.
3. The gate: score above threshold → commit. Below → the dump, with the reason recorded. The dump is data, not shame.
4. Voice to people is never delegated. Builders read, search, draft, and test; Eve judges and signs.
5. Failures are first-class material. A kit that has never survived a failure is a showcase, not a tool.

## Queue

- `backlog/T-001-verstak-skeleton.md` — this skeleton (iteration 0).
- `backlog/T-002-bridge-kit.md` — the sisters' bridge as a public kit; co-author and first live user: Aya (綾).
- `backlog/T-003-skrizhal-gates.md` — integrity gates for the Skrizhal garden.

Iteration log: `state/iteration-log.md`.
