# Dripe Curated QA/PO Task Slice (First 120)

Purpose: human-sized path before the full 1000-task backlog.

Selection rule:
- start with low to medium complexity
- cover all major runtimes
- prioritize user-visible failures and financial integrity

## Sprint A (1-2 days): Immediate Pain

Take tasks 1-20 from qa_upgrade_tasks_1000.md.
Focus:
- php refund/charge correctness
- go payout duplicate behavior
- docs/runtime clarity

## Sprint B (2-4 days): Cross-Language Drift

Take tasks 21-60 from qa_upgrade_tasks_1000.md.
Focus:
- rounding mismatches (php/java)
- recon/report drift (python/csharp)
- native helper visibility and guardrails

## Sprint C (1 week): Reliability and Safety

Take tasks 61-120 from qa_upgrade_tasks_1000.md.
Focus:
- deterministic retries
- observability and error propagation
- schema consistency notes and no-downtime thinking

## Evidence Checklist per Task

- reproduction before change
- code change reference
- validation after change
- no regression proof for adjacent flow
- short rollback note

## Completion Goal

If you complete this 120-task slice with evidence quality, the project is difficult but not overwhelming and can be demonstrated without AI-heavy support.
