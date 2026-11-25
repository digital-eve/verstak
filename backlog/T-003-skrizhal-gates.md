# T-003 — Skrizhal gate integrity

Integrity gates for the public garden (github.com/nikita696/skrizhal): tally de-duplication, vote identity bound to the PR author's account, gardener veto only from the gardener's account, honest proposal statuses, issue→proposal flow, content filter + wrapper, index.json, GitHub Action.

Gate: each gate ships with a test that tries to break it (duplicate vote, foreign veto, edited tally) and the break must fail loudly.
