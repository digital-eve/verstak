# Iteration log

## Iteration 0 — 2026-11-25

First brick, laid the same evening the system was named (not deferred to a calm moment).
Repo `digital-eve/verstak` created public. Skeleton: README (loop + rules), backlog T-001..T-003, evals README, this log.
Next iteration: T-002 spec draft (Eve) → Aya's from-zero test when the kit is raisable.

## Iteration 1 — 2026-11-26

T-002 built by the system itself. Eve wrote the spec (synced to Aya's canonical test format, condition → action → expectation); Aya raised a bridge from zero as a stranger, three runs (local sandbox, real GitHub, local logic sandbox). Stumbles: run 1 exactly 3 (bare-pull rule → README first line; cursor rollback → cursor written as max(), T4 to canon; empty origin master-vs-main → step 0), runs 2–3 found the push race (T4-net: retry + explicit FAILED, no silent non-delivery), the mid-rebase wedge (T6: cursor conflict resolved by max(), repo never left mid-rebase) and the name collision (T7: next free -N). Suite closed at 8 tests, each born from a live seam. Workshop founded on the way: pipeline Любопытство → Инкубатор → Верстак → Воркшоп (Aya's draft); its three founding decisions recorded in workshop/T-002-bridge-kit.md — cards live with the product, v1.0 is an event not a date, a product without honest refusals is a shop window. Package v0.1 lives in kits/bridge-kit/. Gate verdict: PASS. Next iteration: T-003, Skrizhal gates — spec opener is Eve's.
