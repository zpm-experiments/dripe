# Dripe Work Plan

This document keeps project work realistic and finishable.

## Recommended Order

1. Start with `docs/NON_AI_RESCUE_PATH.md`.
2. Complete `tasks/generated/qa_upgrade_tasks_first_120.md`.
3. Expand into the full `tasks/generated/qa_upgrade_tasks_1000.md` by track.

## Pick One Track First

- PHP legacy rescue
- Go worker reliability
- Python reconciliation
- DevOps recovery
- Data migration

Do not try to solve all tracks at once.

## Definition of Done (Per Task)

- Reproduction exists (before)
- Fix implemented
- Verification exists (after)
- Adjacent regression check performed
- Rollback note documented

## Definition of Done (Per Sprint)

- At least 10 completed tasks with evidence quality
- Updated runbook notes
- Measurable reduction in one key failure type
- Clear list of deferred risks

## Suggested Timebox

- Daily: 90 to 180 minutes focused rescue work
- Weekly: one visible outcome (reliability, correctness, or docs)
- 3 weeks: portfolio-ready stabilization slice

## Evidence Artifacts to Keep

- terminal logs before/after
- screenshots of endpoint behavior
- SQL snippets showing corrected state transitions
- short incident summaries
