# Dripe Non-AI Rescue Path (Human-Sized)

This lab is intentionally broken, but it should be solvable in focused steps.

Target effort for one engineer:
- 1 day: make core flow observable and reproducible
- 3 to 5 days: stabilize top failures
- 2 to 3 weeks: complete a strong portfolio rescue slice

## Scope Rules

- Do not rewrite architecture.
- Do not remove broken history.
- Fix only highest impact defects first.
- Keep fake local credentials and local-only posture.

## Phase 1 (Day 1): Baseline and Repro

1. Bring up only db and php path if possible.
2. Reproduce charge, refund, manual payout from old endpoints.
3. Capture one mismatch from recon and one duplicate payout symptom.
4. Write a baseline note in docs/ with exact commands and outputs.

Exit criteria:
- You can show at least 3 reproducible bugs with steps.

## Phase 2 (Days 2-5): Top 10 Stabilization Fixes

1. Add minimal idempotency check in payout worker path.
2. Prevent double ledger writes in php charge flow.
3. Normalize one refund state transition path.
4. Add basic error logs around DB writes in php/go/python.
5. Add one health signal per core runtime (php, go, py, java).
6. Remove one high-risk admin bypass or gate it.
7. Make reconciliation output deterministic.
8. Align one rounding rule between php and java.
9. Ensure one report query matches ledger truth for one merchant.
10. Update runbook with known safe recovery path.

Exit criteria:
- Duplicate payout rate is reduced in local test runs.
- Ledger mismatch count is lower than baseline.

## Phase 3 (Week 2-3): Portfolio-Ready Improvements

1. Introduce a thin shared rule reference for amounts and statuses.
2. Add migration notes for 2 schema inconsistencies.
3. Create 10 to 20 regression tests around fixed flows.
4. Add incident writeup for one production-like failure scenario.
5. Publish a concise architecture rescue note and next steps.

Exit criteria:
- A reviewer can run your branch and verify outcomes in under 30 minutes.

## Recommended Workload

- Choose one track only for first pass: PHP, Go, Python, DevOps, or Data.
- Pick 30 tasks max from the curated list before touching the full 1000 backlog.
- Stop each day with: symptom, fix, evidence, and rollback note.
