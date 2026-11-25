# Evals

Three layers, applied to every iteration:

1. **Deterministic tests** — scripts with pass/fail. No vibes.
2. **Scenario runs** — the built thing performs its purpose on control inputs, including hostile ones (empty input, dead token, duplicate delivery).
3. **Skeptic rubric** — a separate lens scores the result against the task's readiness criteria and argues the dump side. Its score and its strongest objection are recorded either way.

Regression set: every passed scenario joins the set and is re-run on later iterations of the same product. A regression that fails blocks the gate until understood.

Per-product suites live beside the product's backlog file. The bridge-kit suite is in `backlog/T-002-bridge-kit.md` (Aya's four tests).
