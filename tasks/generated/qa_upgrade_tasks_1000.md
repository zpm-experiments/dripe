# Dripe QA/PO Upgrade Backlog (1000 Tasks)

All tasks are written from a QA/Product perspective: symptom-first, outcome-driven.

## Task 1
- Title: [BUGFIX][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=bugfix

## Task 2
- Title: [STABILIZATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=stabilization

## Task 3
- Title: [REFACTOR][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=refactor

## Task 4
- Title: [PERFORMANCE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=performance

## Task 5
- Title: [SECURITY HARDENING][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=security hardening

## Task 6
- Title: [DEVOPS RECOVERY][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=DevOps recovery

## Task 7
- Title: [DATA MIGRATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=data migration

## Task 8
- Title: [DOCUMENTATION RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=documentation rescue

## Task 9
- Title: [ARCHITECTURE RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=architecture rescue

## Task 10
- Title: [INCIDENT ANALYSIS][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=incident analysis

## Task 11
- Title: [NO-DOWNTIME CHANGE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=no-downtime change

## Task 12
- Title: [BUGFIX][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=bugfix

## Task 13
- Title: [STABILIZATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=stabilization

## Task 14
- Title: [REFACTOR][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=refactor

## Task 15
- Title: [PERFORMANCE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=performance

## Task 16
- Title: [SECURITY HARDENING][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=security hardening

## Task 17
- Title: [DEVOPS RECOVERY][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=DevOps recovery

## Task 18
- Title: [DATA MIGRATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=data migration

## Task 19
- Title: [DOCUMENTATION RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=documentation rescue

## Task 20
- Title: [ARCHITECTURE RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=architecture rescue

## Task 21
- Title: [INCIDENT ANALYSIS][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=incident analysis

## Task 22
- Title: [NO-DOWNTIME CHANGE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=no-downtime change

## Task 23
- Title: [BUGFIX][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=bugfix

## Task 24
- Title: [STABILIZATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=stabilization

## Task 25
- Title: [REFACTOR][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=refactor

## Task 26
- Title: [PERFORMANCE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=performance

## Task 27
- Title: [SECURITY HARDENING][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=security hardening

## Task 28
- Title: [DEVOPS RECOVERY][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=DevOps recovery

## Task 29
- Title: [DATA MIGRATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=data migration

## Task 30
- Title: [DOCUMENTATION RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=documentation rescue

## Task 31
- Title: [ARCHITECTURE RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=architecture rescue

## Task 32
- Title: [INCIDENT ANALYSIS][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=incident analysis

## Task 33
- Title: [NO-DOWNTIME CHANGE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=no-downtime change

## Task 34
- Title: [BUGFIX][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=bugfix

## Task 35
- Title: [STABILIZATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=stabilization

## Task 36
- Title: [REFACTOR][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=refactor

## Task 37
- Title: [PERFORMANCE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=performance

## Task 38
- Title: [SECURITY HARDENING][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=security hardening

## Task 39
- Title: [DEVOPS RECOVERY][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=DevOps recovery

## Task 40
- Title: [DATA MIGRATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=data migration

## Task 41
- Title: [DOCUMENTATION RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=documentation rescue

## Task 42
- Title: [ARCHITECTURE RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=architecture rescue

## Task 43
- Title: [INCIDENT ANALYSIS][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=incident analysis

## Task 44
- Title: [NO-DOWNTIME CHANGE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=no-downtime change

## Task 45
- Title: [BUGFIX][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=bugfix

## Task 46
- Title: [STABILIZATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=stabilization

## Task 47
- Title: [REFACTOR][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=refactor

## Task 48
- Title: [PERFORMANCE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=performance

## Task 49
- Title: [SECURITY HARDENING][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=security hardening

## Task 50
- Title: [DEVOPS RECOVERY][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=DevOps recovery

## Task 51
- Title: [DATA MIGRATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=data migration

## Task 52
- Title: [DOCUMENTATION RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=documentation rescue

## Task 53
- Title: [ARCHITECTURE RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=architecture rescue

## Task 54
- Title: [INCIDENT ANALYSIS][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=incident analysis

## Task 55
- Title: [NO-DOWNTIME CHANGE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=no-downtime change

## Task 56
- Title: [BUGFIX][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=bugfix

## Task 57
- Title: [STABILIZATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=stabilization

## Task 58
- Title: [REFACTOR][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=refactor

## Task 59
- Title: [PERFORMANCE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=performance

## Task 60
- Title: [SECURITY HARDENING][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=security hardening

## Task 61
- Title: [DEVOPS RECOVERY][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=DevOps recovery

## Task 62
- Title: [DATA MIGRATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=data migration

## Task 63
- Title: [DOCUMENTATION RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=documentation rescue

## Task 64
- Title: [ARCHITECTURE RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=architecture rescue

## Task 65
- Title: [INCIDENT ANALYSIS][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=incident analysis

## Task 66
- Title: [NO-DOWNTIME CHANGE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=no-downtime change

## Task 67
- Title: [BUGFIX][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=bugfix

## Task 68
- Title: [STABILIZATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=stabilization

## Task 69
- Title: [REFACTOR][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=refactor

## Task 70
- Title: [PERFORMANCE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=performance

## Task 71
- Title: [SECURITY HARDENING][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=security hardening

## Task 72
- Title: [DEVOPS RECOVERY][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=DevOps recovery

## Task 73
- Title: [DATA MIGRATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=data migration

## Task 74
- Title: [DOCUMENTATION RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=documentation rescue

## Task 75
- Title: [ARCHITECTURE RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=architecture rescue

## Task 76
- Title: [INCIDENT ANALYSIS][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=incident analysis

## Task 77
- Title: [NO-DOWNTIME CHANGE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=no-downtime change

## Task 78
- Title: [BUGFIX][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=bugfix

## Task 79
- Title: [STABILIZATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=stabilization

## Task 80
- Title: [REFACTOR][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=refactor

## Task 81
- Title: [PERFORMANCE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=performance

## Task 82
- Title: [SECURITY HARDENING][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=security hardening

## Task 83
- Title: [DEVOPS RECOVERY][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=DevOps recovery

## Task 84
- Title: [DATA MIGRATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=data migration

## Task 85
- Title: [DOCUMENTATION RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=documentation rescue

## Task 86
- Title: [ARCHITECTURE RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=architecture rescue

## Task 87
- Title: [INCIDENT ANALYSIS][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=incident analysis

## Task 88
- Title: [NO-DOWNTIME CHANGE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=no-downtime change

## Task 89
- Title: [BUGFIX][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=bugfix

## Task 90
- Title: [STABILIZATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=stabilization

## Task 91
- Title: [REFACTOR][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=refactor

## Task 92
- Title: [PERFORMANCE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=performance

## Task 93
- Title: [SECURITY HARDENING][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=security hardening

## Task 94
- Title: [DEVOPS RECOVERY][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=DevOps recovery

## Task 95
- Title: [DATA MIGRATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=data migration

## Task 96
- Title: [DOCUMENTATION RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=documentation rescue

## Task 97
- Title: [ARCHITECTURE RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=architecture rescue

## Task 98
- Title: [INCIDENT ANALYSIS][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=incident analysis

## Task 99
- Title: [NO-DOWNTIME CHANGE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=no-downtime change

## Task 100
- Title: [BUGFIX][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=bugfix

## Task 101
- Title: [STABILIZATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=stabilization

## Task 102
- Title: [REFACTOR][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=refactor

## Task 103
- Title: [PERFORMANCE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=performance

## Task 104
- Title: [SECURITY HARDENING][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=security hardening

## Task 105
- Title: [DEVOPS RECOVERY][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=DevOps recovery

## Task 106
- Title: [DATA MIGRATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=data migration

## Task 107
- Title: [DOCUMENTATION RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=documentation rescue

## Task 108
- Title: [ARCHITECTURE RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=architecture rescue

## Task 109
- Title: [INCIDENT ANALYSIS][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=incident analysis

## Task 110
- Title: [NO-DOWNTIME CHANGE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=no-downtime change

## Task 111
- Title: [BUGFIX][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=bugfix

## Task 112
- Title: [STABILIZATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=stabilization

## Task 113
- Title: [REFACTOR][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=refactor

## Task 114
- Title: [PERFORMANCE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=performance

## Task 115
- Title: [SECURITY HARDENING][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=security hardening

## Task 116
- Title: [DEVOPS RECOVERY][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=DevOps recovery

## Task 117
- Title: [DATA MIGRATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=data migration

## Task 118
- Title: [DOCUMENTATION RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=documentation rescue

## Task 119
- Title: [ARCHITECTURE RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=architecture rescue

## Task 120
- Title: [INCIDENT ANALYSIS][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=incident analysis

## Task 121
- Title: [NO-DOWNTIME CHANGE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=no-downtime change

## Task 122
- Title: [BUGFIX][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=bugfix

## Task 123
- Title: [STABILIZATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=stabilization

## Task 124
- Title: [REFACTOR][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=refactor

## Task 125
- Title: [PERFORMANCE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=performance

## Task 126
- Title: [SECURITY HARDENING][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=security hardening

## Task 127
- Title: [DEVOPS RECOVERY][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=DevOps recovery

## Task 128
- Title: [DATA MIGRATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=data migration

## Task 129
- Title: [DOCUMENTATION RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=documentation rescue

## Task 130
- Title: [ARCHITECTURE RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=architecture rescue

## Task 131
- Title: [INCIDENT ANALYSIS][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=incident analysis

## Task 132
- Title: [NO-DOWNTIME CHANGE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=no-downtime change

## Task 133
- Title: [BUGFIX][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=bugfix

## Task 134
- Title: [STABILIZATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=stabilization

## Task 135
- Title: [REFACTOR][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=refactor

## Task 136
- Title: [PERFORMANCE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=performance

## Task 137
- Title: [SECURITY HARDENING][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=security hardening

## Task 138
- Title: [DEVOPS RECOVERY][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=DevOps recovery

## Task 139
- Title: [DATA MIGRATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=data migration

## Task 140
- Title: [DOCUMENTATION RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=documentation rescue

## Task 141
- Title: [ARCHITECTURE RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=architecture rescue

## Task 142
- Title: [INCIDENT ANALYSIS][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=incident analysis

## Task 143
- Title: [NO-DOWNTIME CHANGE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=no-downtime change

## Task 144
- Title: [BUGFIX][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=bugfix

## Task 145
- Title: [STABILIZATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=stabilization

## Task 146
- Title: [REFACTOR][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=refactor

## Task 147
- Title: [PERFORMANCE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=performance

## Task 148
- Title: [SECURITY HARDENING][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=security hardening

## Task 149
- Title: [DEVOPS RECOVERY][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=DevOps recovery

## Task 150
- Title: [DATA MIGRATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=data migration

## Task 151
- Title: [DOCUMENTATION RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=documentation rescue

## Task 152
- Title: [ARCHITECTURE RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=architecture rescue

## Task 153
- Title: [INCIDENT ANALYSIS][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=incident analysis

## Task 154
- Title: [NO-DOWNTIME CHANGE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=no-downtime change

## Task 155
- Title: [BUGFIX][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=bugfix

## Task 156
- Title: [STABILIZATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=stabilization

## Task 157
- Title: [REFACTOR][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=refactor

## Task 158
- Title: [PERFORMANCE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=performance

## Task 159
- Title: [SECURITY HARDENING][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=security hardening

## Task 160
- Title: [DEVOPS RECOVERY][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=DevOps recovery

## Task 161
- Title: [DATA MIGRATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=data migration

## Task 162
- Title: [DOCUMENTATION RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=documentation rescue

## Task 163
- Title: [ARCHITECTURE RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=architecture rescue

## Task 164
- Title: [INCIDENT ANALYSIS][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=incident analysis

## Task 165
- Title: [NO-DOWNTIME CHANGE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=no-downtime change

## Task 166
- Title: [BUGFIX][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=bugfix

## Task 167
- Title: [STABILIZATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=stabilization

## Task 168
- Title: [REFACTOR][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=refactor

## Task 169
- Title: [PERFORMANCE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=performance

## Task 170
- Title: [SECURITY HARDENING][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=security hardening

## Task 171
- Title: [DEVOPS RECOVERY][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=DevOps recovery

## Task 172
- Title: [DATA MIGRATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=data migration

## Task 173
- Title: [DOCUMENTATION RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=documentation rescue

## Task 174
- Title: [ARCHITECTURE RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=architecture rescue

## Task 175
- Title: [INCIDENT ANALYSIS][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=incident analysis

## Task 176
- Title: [NO-DOWNTIME CHANGE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=no-downtime change

## Task 177
- Title: [BUGFIX][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=bugfix

## Task 178
- Title: [STABILIZATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=stabilization

## Task 179
- Title: [REFACTOR][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=refactor

## Task 180
- Title: [PERFORMANCE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=performance

## Task 181
- Title: [SECURITY HARDENING][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=security hardening

## Task 182
- Title: [DEVOPS RECOVERY][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=DevOps recovery

## Task 183
- Title: [DATA MIGRATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=data migration

## Task 184
- Title: [DOCUMENTATION RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=documentation rescue

## Task 185
- Title: [ARCHITECTURE RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=architecture rescue

## Task 186
- Title: [INCIDENT ANALYSIS][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=incident analysis

## Task 187
- Title: [NO-DOWNTIME CHANGE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=no-downtime change

## Task 188
- Title: [BUGFIX][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=bugfix

## Task 189
- Title: [STABILIZATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=stabilization

## Task 190
- Title: [REFACTOR][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=refactor

## Task 191
- Title: [PERFORMANCE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=performance

## Task 192
- Title: [SECURITY HARDENING][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=security hardening

## Task 193
- Title: [DEVOPS RECOVERY][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=DevOps recovery

## Task 194
- Title: [DATA MIGRATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=data migration

## Task 195
- Title: [DOCUMENTATION RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=documentation rescue

## Task 196
- Title: [ARCHITECTURE RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=architecture rescue

## Task 197
- Title: [INCIDENT ANALYSIS][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=incident analysis

## Task 198
- Title: [NO-DOWNTIME CHANGE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=no-downtime change

## Task 199
- Title: [BUGFIX][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=bugfix

## Task 200
- Title: [STABILIZATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=stabilization

## Task 201
- Title: [REFACTOR][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=refactor

## Task 202
- Title: [PERFORMANCE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=performance

## Task 203
- Title: [SECURITY HARDENING][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=security hardening

## Task 204
- Title: [DEVOPS RECOVERY][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=DevOps recovery

## Task 205
- Title: [DATA MIGRATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=data migration

## Task 206
- Title: [DOCUMENTATION RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=documentation rescue

## Task 207
- Title: [ARCHITECTURE RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=architecture rescue

## Task 208
- Title: [INCIDENT ANALYSIS][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=incident analysis

## Task 209
- Title: [NO-DOWNTIME CHANGE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=no-downtime change

## Task 210
- Title: [BUGFIX][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=bugfix

## Task 211
- Title: [STABILIZATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=stabilization

## Task 212
- Title: [REFACTOR][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=refactor

## Task 213
- Title: [PERFORMANCE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=performance

## Task 214
- Title: [SECURITY HARDENING][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=security hardening

## Task 215
- Title: [DEVOPS RECOVERY][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=DevOps recovery

## Task 216
- Title: [DATA MIGRATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=data migration

## Task 217
- Title: [DOCUMENTATION RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=documentation rescue

## Task 218
- Title: [ARCHITECTURE RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=architecture rescue

## Task 219
- Title: [INCIDENT ANALYSIS][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=incident analysis

## Task 220
- Title: [NO-DOWNTIME CHANGE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=no-downtime change

## Task 221
- Title: [BUGFIX][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=bugfix

## Task 222
- Title: [STABILIZATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=stabilization

## Task 223
- Title: [REFACTOR][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=refactor

## Task 224
- Title: [PERFORMANCE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=performance

## Task 225
- Title: [SECURITY HARDENING][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=security hardening

## Task 226
- Title: [DEVOPS RECOVERY][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=DevOps recovery

## Task 227
- Title: [DATA MIGRATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=data migration

## Task 228
- Title: [DOCUMENTATION RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=documentation rescue

## Task 229
- Title: [ARCHITECTURE RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=architecture rescue

## Task 230
- Title: [INCIDENT ANALYSIS][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=incident analysis

## Task 231
- Title: [NO-DOWNTIME CHANGE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=no-downtime change

## Task 232
- Title: [BUGFIX][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=bugfix

## Task 233
- Title: [STABILIZATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=stabilization

## Task 234
- Title: [REFACTOR][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=refactor

## Task 235
- Title: [PERFORMANCE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=performance

## Task 236
- Title: [SECURITY HARDENING][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=security hardening

## Task 237
- Title: [DEVOPS RECOVERY][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=DevOps recovery

## Task 238
- Title: [DATA MIGRATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=data migration

## Task 239
- Title: [DOCUMENTATION RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=documentation rescue

## Task 240
- Title: [ARCHITECTURE RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=architecture rescue

## Task 241
- Title: [INCIDENT ANALYSIS][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=incident analysis

## Task 242
- Title: [NO-DOWNTIME CHANGE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=no-downtime change

## Task 243
- Title: [BUGFIX][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=bugfix

## Task 244
- Title: [STABILIZATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=stabilization

## Task 245
- Title: [REFACTOR][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=refactor

## Task 246
- Title: [PERFORMANCE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=performance

## Task 247
- Title: [SECURITY HARDENING][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=security hardening

## Task 248
- Title: [DEVOPS RECOVERY][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=DevOps recovery

## Task 249
- Title: [DATA MIGRATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=data migration

## Task 250
- Title: [DOCUMENTATION RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=documentation rescue

## Task 251
- Title: [ARCHITECTURE RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=architecture rescue

## Task 252
- Title: [INCIDENT ANALYSIS][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=incident analysis

## Task 253
- Title: [NO-DOWNTIME CHANGE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=no-downtime change

## Task 254
- Title: [BUGFIX][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=bugfix

## Task 255
- Title: [STABILIZATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=stabilization

## Task 256
- Title: [REFACTOR][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=refactor

## Task 257
- Title: [PERFORMANCE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=performance

## Task 258
- Title: [SECURITY HARDENING][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=security hardening

## Task 259
- Title: [DEVOPS RECOVERY][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=DevOps recovery

## Task 260
- Title: [DATA MIGRATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=data migration

## Task 261
- Title: [DOCUMENTATION RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=documentation rescue

## Task 262
- Title: [ARCHITECTURE RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=architecture rescue

## Task 263
- Title: [INCIDENT ANALYSIS][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=incident analysis

## Task 264
- Title: [NO-DOWNTIME CHANGE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=no-downtime change

## Task 265
- Title: [BUGFIX][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=bugfix

## Task 266
- Title: [STABILIZATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=stabilization

## Task 267
- Title: [REFACTOR][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=refactor

## Task 268
- Title: [PERFORMANCE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=performance

## Task 269
- Title: [SECURITY HARDENING][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=security hardening

## Task 270
- Title: [DEVOPS RECOVERY][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=DevOps recovery

## Task 271
- Title: [DATA MIGRATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=data migration

## Task 272
- Title: [DOCUMENTATION RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=documentation rescue

## Task 273
- Title: [ARCHITECTURE RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=architecture rescue

## Task 274
- Title: [INCIDENT ANALYSIS][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=incident analysis

## Task 275
- Title: [NO-DOWNTIME CHANGE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=no-downtime change

## Task 276
- Title: [BUGFIX][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=bugfix

## Task 277
- Title: [STABILIZATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=stabilization

## Task 278
- Title: [REFACTOR][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=refactor

## Task 279
- Title: [PERFORMANCE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=performance

## Task 280
- Title: [SECURITY HARDENING][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=security hardening

## Task 281
- Title: [DEVOPS RECOVERY][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=DevOps recovery

## Task 282
- Title: [DATA MIGRATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=data migration

## Task 283
- Title: [DOCUMENTATION RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=documentation rescue

## Task 284
- Title: [ARCHITECTURE RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=architecture rescue

## Task 285
- Title: [INCIDENT ANALYSIS][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=incident analysis

## Task 286
- Title: [NO-DOWNTIME CHANGE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=no-downtime change

## Task 287
- Title: [BUGFIX][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=bugfix

## Task 288
- Title: [STABILIZATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=stabilization

## Task 289
- Title: [REFACTOR][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=refactor

## Task 290
- Title: [PERFORMANCE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=performance

## Task 291
- Title: [SECURITY HARDENING][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=security hardening

## Task 292
- Title: [DEVOPS RECOVERY][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=DevOps recovery

## Task 293
- Title: [DATA MIGRATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=data migration

## Task 294
- Title: [DOCUMENTATION RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=documentation rescue

## Task 295
- Title: [ARCHITECTURE RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=architecture rescue

## Task 296
- Title: [INCIDENT ANALYSIS][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=incident analysis

## Task 297
- Title: [NO-DOWNTIME CHANGE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=no-downtime change

## Task 298
- Title: [BUGFIX][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=bugfix

## Task 299
- Title: [STABILIZATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=stabilization

## Task 300
- Title: [REFACTOR][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=refactor

## Task 301
- Title: [PERFORMANCE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=performance

## Task 302
- Title: [SECURITY HARDENING][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=security hardening

## Task 303
- Title: [DEVOPS RECOVERY][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=DevOps recovery

## Task 304
- Title: [DATA MIGRATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=data migration

## Task 305
- Title: [DOCUMENTATION RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=documentation rescue

## Task 306
- Title: [ARCHITECTURE RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=architecture rescue

## Task 307
- Title: [INCIDENT ANALYSIS][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=incident analysis

## Task 308
- Title: [NO-DOWNTIME CHANGE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=no-downtime change

## Task 309
- Title: [BUGFIX][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=bugfix

## Task 310
- Title: [STABILIZATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=stabilization

## Task 311
- Title: [REFACTOR][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=refactor

## Task 312
- Title: [PERFORMANCE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=performance

## Task 313
- Title: [SECURITY HARDENING][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=security hardening

## Task 314
- Title: [DEVOPS RECOVERY][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=DevOps recovery

## Task 315
- Title: [DATA MIGRATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=data migration

## Task 316
- Title: [DOCUMENTATION RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=documentation rescue

## Task 317
- Title: [ARCHITECTURE RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=architecture rescue

## Task 318
- Title: [INCIDENT ANALYSIS][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=incident analysis

## Task 319
- Title: [NO-DOWNTIME CHANGE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=no-downtime change

## Task 320
- Title: [BUGFIX][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=bugfix

## Task 321
- Title: [STABILIZATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=stabilization

## Task 322
- Title: [REFACTOR][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=refactor

## Task 323
- Title: [PERFORMANCE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=performance

## Task 324
- Title: [SECURITY HARDENING][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=security hardening

## Task 325
- Title: [DEVOPS RECOVERY][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=DevOps recovery

## Task 326
- Title: [DATA MIGRATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=data migration

## Task 327
- Title: [DOCUMENTATION RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=documentation rescue

## Task 328
- Title: [ARCHITECTURE RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=architecture rescue

## Task 329
- Title: [INCIDENT ANALYSIS][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=incident analysis

## Task 330
- Title: [NO-DOWNTIME CHANGE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=no-downtime change

## Task 331
- Title: [BUGFIX][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=bugfix

## Task 332
- Title: [STABILIZATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=stabilization

## Task 333
- Title: [REFACTOR][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=refactor

## Task 334
- Title: [PERFORMANCE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=performance

## Task 335
- Title: [SECURITY HARDENING][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=security hardening

## Task 336
- Title: [DEVOPS RECOVERY][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=DevOps recovery

## Task 337
- Title: [DATA MIGRATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=data migration

## Task 338
- Title: [DOCUMENTATION RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=documentation rescue

## Task 339
- Title: [ARCHITECTURE RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=architecture rescue

## Task 340
- Title: [INCIDENT ANALYSIS][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=incident analysis

## Task 341
- Title: [NO-DOWNTIME CHANGE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=no-downtime change

## Task 342
- Title: [BUGFIX][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=bugfix

## Task 343
- Title: [STABILIZATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=stabilization

## Task 344
- Title: [REFACTOR][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=refactor

## Task 345
- Title: [PERFORMANCE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=performance

## Task 346
- Title: [SECURITY HARDENING][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=security hardening

## Task 347
- Title: [DEVOPS RECOVERY][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=DevOps recovery

## Task 348
- Title: [DATA MIGRATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=data migration

## Task 349
- Title: [DOCUMENTATION RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=documentation rescue

## Task 350
- Title: [ARCHITECTURE RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=architecture rescue

## Task 351
- Title: [INCIDENT ANALYSIS][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=incident analysis

## Task 352
- Title: [NO-DOWNTIME CHANGE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=no-downtime change

## Task 353
- Title: [BUGFIX][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=bugfix

## Task 354
- Title: [STABILIZATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=stabilization

## Task 355
- Title: [REFACTOR][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=refactor

## Task 356
- Title: [PERFORMANCE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=performance

## Task 357
- Title: [SECURITY HARDENING][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=security hardening

## Task 358
- Title: [DEVOPS RECOVERY][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=DevOps recovery

## Task 359
- Title: [DATA MIGRATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=data migration

## Task 360
- Title: [DOCUMENTATION RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=documentation rescue

## Task 361
- Title: [ARCHITECTURE RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=architecture rescue

## Task 362
- Title: [INCIDENT ANALYSIS][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=incident analysis

## Task 363
- Title: [NO-DOWNTIME CHANGE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=no-downtime change

## Task 364
- Title: [BUGFIX][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=bugfix

## Task 365
- Title: [STABILIZATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=stabilization

## Task 366
- Title: [REFACTOR][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=refactor

## Task 367
- Title: [PERFORMANCE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=performance

## Task 368
- Title: [SECURITY HARDENING][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=security hardening

## Task 369
- Title: [DEVOPS RECOVERY][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=DevOps recovery

## Task 370
- Title: [DATA MIGRATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=data migration

## Task 371
- Title: [DOCUMENTATION RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=documentation rescue

## Task 372
- Title: [ARCHITECTURE RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=architecture rescue

## Task 373
- Title: [INCIDENT ANALYSIS][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=incident analysis

## Task 374
- Title: [NO-DOWNTIME CHANGE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=no-downtime change

## Task 375
- Title: [BUGFIX][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=bugfix

## Task 376
- Title: [STABILIZATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=stabilization

## Task 377
- Title: [REFACTOR][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=refactor

## Task 378
- Title: [PERFORMANCE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=performance

## Task 379
- Title: [SECURITY HARDENING][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=security hardening

## Task 380
- Title: [DEVOPS RECOVERY][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=DevOps recovery

## Task 381
- Title: [DATA MIGRATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=data migration

## Task 382
- Title: [DOCUMENTATION RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=documentation rescue

## Task 383
- Title: [ARCHITECTURE RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=architecture rescue

## Task 384
- Title: [INCIDENT ANALYSIS][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=incident analysis

## Task 385
- Title: [NO-DOWNTIME CHANGE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=no-downtime change

## Task 386
- Title: [BUGFIX][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=bugfix

## Task 387
- Title: [STABILIZATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=stabilization

## Task 388
- Title: [REFACTOR][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=refactor

## Task 389
- Title: [PERFORMANCE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=performance

## Task 390
- Title: [SECURITY HARDENING][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=security hardening

## Task 391
- Title: [DEVOPS RECOVERY][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=DevOps recovery

## Task 392
- Title: [DATA MIGRATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=data migration

## Task 393
- Title: [DOCUMENTATION RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=documentation rescue

## Task 394
- Title: [ARCHITECTURE RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=architecture rescue

## Task 395
- Title: [INCIDENT ANALYSIS][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=incident analysis

## Task 396
- Title: [NO-DOWNTIME CHANGE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=no-downtime change

## Task 397
- Title: [BUGFIX][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=bugfix

## Task 398
- Title: [STABILIZATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=stabilization

## Task 399
- Title: [REFACTOR][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=refactor

## Task 400
- Title: [PERFORMANCE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=performance

## Task 401
- Title: [SECURITY HARDENING][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=security hardening

## Task 402
- Title: [DEVOPS RECOVERY][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=DevOps recovery

## Task 403
- Title: [DATA MIGRATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=data migration

## Task 404
- Title: [DOCUMENTATION RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=documentation rescue

## Task 405
- Title: [ARCHITECTURE RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=architecture rescue

## Task 406
- Title: [INCIDENT ANALYSIS][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=incident analysis

## Task 407
- Title: [NO-DOWNTIME CHANGE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=no-downtime change

## Task 408
- Title: [BUGFIX][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=bugfix

## Task 409
- Title: [STABILIZATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=stabilization

## Task 410
- Title: [REFACTOR][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=refactor

## Task 411
- Title: [PERFORMANCE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=performance

## Task 412
- Title: [SECURITY HARDENING][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=security hardening

## Task 413
- Title: [DEVOPS RECOVERY][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=DevOps recovery

## Task 414
- Title: [DATA MIGRATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=data migration

## Task 415
- Title: [DOCUMENTATION RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=documentation rescue

## Task 416
- Title: [ARCHITECTURE RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=architecture rescue

## Task 417
- Title: [INCIDENT ANALYSIS][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=incident analysis

## Task 418
- Title: [NO-DOWNTIME CHANGE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=no-downtime change

## Task 419
- Title: [BUGFIX][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=bugfix

## Task 420
- Title: [STABILIZATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=stabilization

## Task 421
- Title: [REFACTOR][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=refactor

## Task 422
- Title: [PERFORMANCE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=performance

## Task 423
- Title: [SECURITY HARDENING][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=security hardening

## Task 424
- Title: [DEVOPS RECOVERY][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=DevOps recovery

## Task 425
- Title: [DATA MIGRATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=data migration

## Task 426
- Title: [DOCUMENTATION RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=documentation rescue

## Task 427
- Title: [ARCHITECTURE RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=architecture rescue

## Task 428
- Title: [INCIDENT ANALYSIS][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=incident analysis

## Task 429
- Title: [NO-DOWNTIME CHANGE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=no-downtime change

## Task 430
- Title: [BUGFIX][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=bugfix

## Task 431
- Title: [STABILIZATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=stabilization

## Task 432
- Title: [REFACTOR][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=refactor

## Task 433
- Title: [PERFORMANCE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=performance

## Task 434
- Title: [SECURITY HARDENING][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=security hardening

## Task 435
- Title: [DEVOPS RECOVERY][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=DevOps recovery

## Task 436
- Title: [DATA MIGRATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=data migration

## Task 437
- Title: [DOCUMENTATION RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=documentation rescue

## Task 438
- Title: [ARCHITECTURE RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=architecture rescue

## Task 439
- Title: [INCIDENT ANALYSIS][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=incident analysis

## Task 440
- Title: [NO-DOWNTIME CHANGE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=no-downtime change

## Task 441
- Title: [BUGFIX][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=bugfix

## Task 442
- Title: [STABILIZATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=stabilization

## Task 443
- Title: [REFACTOR][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=refactor

## Task 444
- Title: [PERFORMANCE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=performance

## Task 445
- Title: [SECURITY HARDENING][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=security hardening

## Task 446
- Title: [DEVOPS RECOVERY][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=DevOps recovery

## Task 447
- Title: [DATA MIGRATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=data migration

## Task 448
- Title: [DOCUMENTATION RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=documentation rescue

## Task 449
- Title: [ARCHITECTURE RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=architecture rescue

## Task 450
- Title: [INCIDENT ANALYSIS][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=incident analysis

## Task 451
- Title: [NO-DOWNTIME CHANGE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=no-downtime change

## Task 452
- Title: [BUGFIX][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=bugfix

## Task 453
- Title: [STABILIZATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=stabilization

## Task 454
- Title: [REFACTOR][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=refactor

## Task 455
- Title: [PERFORMANCE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=performance

## Task 456
- Title: [SECURITY HARDENING][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=security hardening

## Task 457
- Title: [DEVOPS RECOVERY][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=DevOps recovery

## Task 458
- Title: [DATA MIGRATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=data migration

## Task 459
- Title: [DOCUMENTATION RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=documentation rescue

## Task 460
- Title: [ARCHITECTURE RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=architecture rescue

## Task 461
- Title: [INCIDENT ANALYSIS][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=incident analysis

## Task 462
- Title: [NO-DOWNTIME CHANGE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=no-downtime change

## Task 463
- Title: [BUGFIX][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=bugfix

## Task 464
- Title: [STABILIZATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=stabilization

## Task 465
- Title: [REFACTOR][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=refactor

## Task 466
- Title: [PERFORMANCE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=performance

## Task 467
- Title: [SECURITY HARDENING][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=security hardening

## Task 468
- Title: [DEVOPS RECOVERY][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=DevOps recovery

## Task 469
- Title: [DATA MIGRATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=data migration

## Task 470
- Title: [DOCUMENTATION RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=documentation rescue

## Task 471
- Title: [ARCHITECTURE RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=architecture rescue

## Task 472
- Title: [INCIDENT ANALYSIS][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=incident analysis

## Task 473
- Title: [NO-DOWNTIME CHANGE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=no-downtime change

## Task 474
- Title: [BUGFIX][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=bugfix

## Task 475
- Title: [STABILIZATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=stabilization

## Task 476
- Title: [REFACTOR][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=refactor

## Task 477
- Title: [PERFORMANCE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=performance

## Task 478
- Title: [SECURITY HARDENING][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=security hardening

## Task 479
- Title: [DEVOPS RECOVERY][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=DevOps recovery

## Task 480
- Title: [DATA MIGRATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=data migration

## Task 481
- Title: [DOCUMENTATION RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=documentation rescue

## Task 482
- Title: [ARCHITECTURE RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=architecture rescue

## Task 483
- Title: [INCIDENT ANALYSIS][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=incident analysis

## Task 484
- Title: [NO-DOWNTIME CHANGE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=no-downtime change

## Task 485
- Title: [BUGFIX][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=bugfix

## Task 486
- Title: [STABILIZATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=stabilization

## Task 487
- Title: [REFACTOR][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=refactor

## Task 488
- Title: [PERFORMANCE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=performance

## Task 489
- Title: [SECURITY HARDENING][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=security hardening

## Task 490
- Title: [DEVOPS RECOVERY][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=DevOps recovery

## Task 491
- Title: [DATA MIGRATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=data migration

## Task 492
- Title: [DOCUMENTATION RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=documentation rescue

## Task 493
- Title: [ARCHITECTURE RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=architecture rescue

## Task 494
- Title: [INCIDENT ANALYSIS][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=incident analysis

## Task 495
- Title: [NO-DOWNTIME CHANGE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=no-downtime change

## Task 496
- Title: [BUGFIX][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=bugfix

## Task 497
- Title: [STABILIZATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=stabilization

## Task 498
- Title: [REFACTOR][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=refactor

## Task 499
- Title: [PERFORMANCE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=performance

## Task 500
- Title: [SECURITY HARDENING][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=security hardening

## Task 501
- Title: [DEVOPS RECOVERY][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=DevOps recovery

## Task 502
- Title: [DATA MIGRATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=data migration

## Task 503
- Title: [DOCUMENTATION RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=documentation rescue

## Task 504
- Title: [ARCHITECTURE RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=architecture rescue

## Task 505
- Title: [INCIDENT ANALYSIS][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=incident analysis

## Task 506
- Title: [NO-DOWNTIME CHANGE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=no-downtime change

## Task 507
- Title: [BUGFIX][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=bugfix

## Task 508
- Title: [STABILIZATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=stabilization

## Task 509
- Title: [REFACTOR][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=refactor

## Task 510
- Title: [PERFORMANCE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=performance

## Task 511
- Title: [SECURITY HARDENING][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=security hardening

## Task 512
- Title: [DEVOPS RECOVERY][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=DevOps recovery

## Task 513
- Title: [DATA MIGRATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=data migration

## Task 514
- Title: [DOCUMENTATION RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=documentation rescue

## Task 515
- Title: [ARCHITECTURE RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=architecture rescue

## Task 516
- Title: [INCIDENT ANALYSIS][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=incident analysis

## Task 517
- Title: [NO-DOWNTIME CHANGE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=no-downtime change

## Task 518
- Title: [BUGFIX][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=bugfix

## Task 519
- Title: [STABILIZATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=stabilization

## Task 520
- Title: [REFACTOR][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=refactor

## Task 521
- Title: [PERFORMANCE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=performance

## Task 522
- Title: [SECURITY HARDENING][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=security hardening

## Task 523
- Title: [DEVOPS RECOVERY][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=DevOps recovery

## Task 524
- Title: [DATA MIGRATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=data migration

## Task 525
- Title: [DOCUMENTATION RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=documentation rescue

## Task 526
- Title: [ARCHITECTURE RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=architecture rescue

## Task 527
- Title: [INCIDENT ANALYSIS][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=incident analysis

## Task 528
- Title: [NO-DOWNTIME CHANGE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=no-downtime change

## Task 529
- Title: [BUGFIX][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=bugfix

## Task 530
- Title: [STABILIZATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=stabilization

## Task 531
- Title: [REFACTOR][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=refactor

## Task 532
- Title: [PERFORMANCE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=performance

## Task 533
- Title: [SECURITY HARDENING][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=security hardening

## Task 534
- Title: [DEVOPS RECOVERY][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=DevOps recovery

## Task 535
- Title: [DATA MIGRATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=data migration

## Task 536
- Title: [DOCUMENTATION RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=documentation rescue

## Task 537
- Title: [ARCHITECTURE RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=architecture rescue

## Task 538
- Title: [INCIDENT ANALYSIS][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=incident analysis

## Task 539
- Title: [NO-DOWNTIME CHANGE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=no-downtime change

## Task 540
- Title: [BUGFIX][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=bugfix

## Task 541
- Title: [STABILIZATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=stabilization

## Task 542
- Title: [REFACTOR][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=refactor

## Task 543
- Title: [PERFORMANCE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=performance

## Task 544
- Title: [SECURITY HARDENING][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=security hardening

## Task 545
- Title: [DEVOPS RECOVERY][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=DevOps recovery

## Task 546
- Title: [DATA MIGRATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=data migration

## Task 547
- Title: [DOCUMENTATION RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=documentation rescue

## Task 548
- Title: [ARCHITECTURE RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=architecture rescue

## Task 549
- Title: [INCIDENT ANALYSIS][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=incident analysis

## Task 550
- Title: [NO-DOWNTIME CHANGE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=no-downtime change

## Task 551
- Title: [BUGFIX][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=bugfix

## Task 552
- Title: [STABILIZATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=stabilization

## Task 553
- Title: [REFACTOR][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=refactor

## Task 554
- Title: [PERFORMANCE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=performance

## Task 555
- Title: [SECURITY HARDENING][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=security hardening

## Task 556
- Title: [DEVOPS RECOVERY][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=DevOps recovery

## Task 557
- Title: [DATA MIGRATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=data migration

## Task 558
- Title: [DOCUMENTATION RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=documentation rescue

## Task 559
- Title: [ARCHITECTURE RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=architecture rescue

## Task 560
- Title: [INCIDENT ANALYSIS][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=incident analysis

## Task 561
- Title: [NO-DOWNTIME CHANGE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=no-downtime change

## Task 562
- Title: [BUGFIX][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=bugfix

## Task 563
- Title: [STABILIZATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=stabilization

## Task 564
- Title: [REFACTOR][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=refactor

## Task 565
- Title: [PERFORMANCE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=performance

## Task 566
- Title: [SECURITY HARDENING][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=security hardening

## Task 567
- Title: [DEVOPS RECOVERY][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=DevOps recovery

## Task 568
- Title: [DATA MIGRATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=data migration

## Task 569
- Title: [DOCUMENTATION RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=documentation rescue

## Task 570
- Title: [ARCHITECTURE RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=architecture rescue

## Task 571
- Title: [INCIDENT ANALYSIS][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=incident analysis

## Task 572
- Title: [NO-DOWNTIME CHANGE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=no-downtime change

## Task 573
- Title: [BUGFIX][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=bugfix

## Task 574
- Title: [STABILIZATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=stabilization

## Task 575
- Title: [REFACTOR][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=refactor

## Task 576
- Title: [PERFORMANCE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=performance

## Task 577
- Title: [SECURITY HARDENING][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=security hardening

## Task 578
- Title: [DEVOPS RECOVERY][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=DevOps recovery

## Task 579
- Title: [DATA MIGRATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=data migration

## Task 580
- Title: [DOCUMENTATION RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=documentation rescue

## Task 581
- Title: [ARCHITECTURE RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=architecture rescue

## Task 582
- Title: [INCIDENT ANALYSIS][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=incident analysis

## Task 583
- Title: [NO-DOWNTIME CHANGE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=no-downtime change

## Task 584
- Title: [BUGFIX][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=bugfix

## Task 585
- Title: [STABILIZATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=stabilization

## Task 586
- Title: [REFACTOR][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=refactor

## Task 587
- Title: [PERFORMANCE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=performance

## Task 588
- Title: [SECURITY HARDENING][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=security hardening

## Task 589
- Title: [DEVOPS RECOVERY][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=DevOps recovery

## Task 590
- Title: [DATA MIGRATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=data migration

## Task 591
- Title: [DOCUMENTATION RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=documentation rescue

## Task 592
- Title: [ARCHITECTURE RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=architecture rescue

## Task 593
- Title: [INCIDENT ANALYSIS][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=incident analysis

## Task 594
- Title: [NO-DOWNTIME CHANGE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=no-downtime change

## Task 595
- Title: [BUGFIX][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=bugfix

## Task 596
- Title: [STABILIZATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=stabilization

## Task 597
- Title: [REFACTOR][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=refactor

## Task 598
- Title: [PERFORMANCE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=performance

## Task 599
- Title: [SECURITY HARDENING][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=security hardening

## Task 600
- Title: [DEVOPS RECOVERY][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=DevOps recovery

## Task 601
- Title: [DATA MIGRATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=data migration

## Task 602
- Title: [DOCUMENTATION RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=documentation rescue

## Task 603
- Title: [ARCHITECTURE RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=architecture rescue

## Task 604
- Title: [INCIDENT ANALYSIS][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=incident analysis

## Task 605
- Title: [NO-DOWNTIME CHANGE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=no-downtime change

## Task 606
- Title: [BUGFIX][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=bugfix

## Task 607
- Title: [STABILIZATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=stabilization

## Task 608
- Title: [REFACTOR][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=refactor

## Task 609
- Title: [PERFORMANCE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=performance

## Task 610
- Title: [SECURITY HARDENING][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=security hardening

## Task 611
- Title: [DEVOPS RECOVERY][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=DevOps recovery

## Task 612
- Title: [DATA MIGRATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=data migration

## Task 613
- Title: [DOCUMENTATION RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=documentation rescue

## Task 614
- Title: [ARCHITECTURE RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=architecture rescue

## Task 615
- Title: [INCIDENT ANALYSIS][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=incident analysis

## Task 616
- Title: [NO-DOWNTIME CHANGE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=no-downtime change

## Task 617
- Title: [BUGFIX][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=bugfix

## Task 618
- Title: [STABILIZATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=stabilization

## Task 619
- Title: [REFACTOR][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=refactor

## Task 620
- Title: [PERFORMANCE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=performance

## Task 621
- Title: [SECURITY HARDENING][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=security hardening

## Task 622
- Title: [DEVOPS RECOVERY][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=DevOps recovery

## Task 623
- Title: [DATA MIGRATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=data migration

## Task 624
- Title: [DOCUMENTATION RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=documentation rescue

## Task 625
- Title: [ARCHITECTURE RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=architecture rescue

## Task 626
- Title: [INCIDENT ANALYSIS][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=incident analysis

## Task 627
- Title: [NO-DOWNTIME CHANGE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=no-downtime change

## Task 628
- Title: [BUGFIX][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=bugfix

## Task 629
- Title: [STABILIZATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=stabilization

## Task 630
- Title: [REFACTOR][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=refactor

## Task 631
- Title: [PERFORMANCE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=performance

## Task 632
- Title: [SECURITY HARDENING][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=security hardening

## Task 633
- Title: [DEVOPS RECOVERY][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=DevOps recovery

## Task 634
- Title: [DATA MIGRATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=data migration

## Task 635
- Title: [DOCUMENTATION RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=documentation rescue

## Task 636
- Title: [ARCHITECTURE RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=architecture rescue

## Task 637
- Title: [INCIDENT ANALYSIS][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=incident analysis

## Task 638
- Title: [NO-DOWNTIME CHANGE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=no-downtime change

## Task 639
- Title: [BUGFIX][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=bugfix

## Task 640
- Title: [STABILIZATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=stabilization

## Task 641
- Title: [REFACTOR][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=refactor

## Task 642
- Title: [PERFORMANCE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=performance

## Task 643
- Title: [SECURITY HARDENING][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=security hardening

## Task 644
- Title: [DEVOPS RECOVERY][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=DevOps recovery

## Task 645
- Title: [DATA MIGRATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=data migration

## Task 646
- Title: [DOCUMENTATION RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=documentation rescue

## Task 647
- Title: [ARCHITECTURE RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=architecture rescue

## Task 648
- Title: [INCIDENT ANALYSIS][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=incident analysis

## Task 649
- Title: [NO-DOWNTIME CHANGE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=no-downtime change

## Task 650
- Title: [BUGFIX][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=bugfix

## Task 651
- Title: [STABILIZATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=stabilization

## Task 652
- Title: [REFACTOR][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=refactor

## Task 653
- Title: [PERFORMANCE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=performance

## Task 654
- Title: [SECURITY HARDENING][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=security hardening

## Task 655
- Title: [DEVOPS RECOVERY][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=DevOps recovery

## Task 656
- Title: [DATA MIGRATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=data migration

## Task 657
- Title: [DOCUMENTATION RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=documentation rescue

## Task 658
- Title: [ARCHITECTURE RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=architecture rescue

## Task 659
- Title: [INCIDENT ANALYSIS][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=incident analysis

## Task 660
- Title: [NO-DOWNTIME CHANGE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=no-downtime change

## Task 661
- Title: [BUGFIX][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=bugfix

## Task 662
- Title: [STABILIZATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=stabilization

## Task 663
- Title: [REFACTOR][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=refactor

## Task 664
- Title: [PERFORMANCE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=performance

## Task 665
- Title: [SECURITY HARDENING][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=security hardening

## Task 666
- Title: [DEVOPS RECOVERY][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=DevOps recovery

## Task 667
- Title: [DATA MIGRATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=data migration

## Task 668
- Title: [DOCUMENTATION RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=documentation rescue

## Task 669
- Title: [ARCHITECTURE RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=architecture rescue

## Task 670
- Title: [INCIDENT ANALYSIS][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=incident analysis

## Task 671
- Title: [NO-DOWNTIME CHANGE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=no-downtime change

## Task 672
- Title: [BUGFIX][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=bugfix

## Task 673
- Title: [STABILIZATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=stabilization

## Task 674
- Title: [REFACTOR][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=refactor

## Task 675
- Title: [PERFORMANCE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=performance

## Task 676
- Title: [SECURITY HARDENING][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=security hardening

## Task 677
- Title: [DEVOPS RECOVERY][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=DevOps recovery

## Task 678
- Title: [DATA MIGRATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=data migration

## Task 679
- Title: [DOCUMENTATION RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=documentation rescue

## Task 680
- Title: [ARCHITECTURE RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=architecture rescue

## Task 681
- Title: [INCIDENT ANALYSIS][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=incident analysis

## Task 682
- Title: [NO-DOWNTIME CHANGE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=no-downtime change

## Task 683
- Title: [BUGFIX][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=bugfix

## Task 684
- Title: [STABILIZATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=stabilization

## Task 685
- Title: [REFACTOR][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=refactor

## Task 686
- Title: [PERFORMANCE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=performance

## Task 687
- Title: [SECURITY HARDENING][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=security hardening

## Task 688
- Title: [DEVOPS RECOVERY][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=DevOps recovery

## Task 689
- Title: [DATA MIGRATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=data migration

## Task 690
- Title: [DOCUMENTATION RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=documentation rescue

## Task 691
- Title: [ARCHITECTURE RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=architecture rescue

## Task 692
- Title: [INCIDENT ANALYSIS][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=incident analysis

## Task 693
- Title: [NO-DOWNTIME CHANGE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=no-downtime change

## Task 694
- Title: [BUGFIX][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=bugfix

## Task 695
- Title: [STABILIZATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=stabilization

## Task 696
- Title: [REFACTOR][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=refactor

## Task 697
- Title: [PERFORMANCE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=performance

## Task 698
- Title: [SECURITY HARDENING][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=security hardening

## Task 699
- Title: [DEVOPS RECOVERY][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=DevOps recovery

## Task 700
- Title: [DATA MIGRATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=data migration

## Task 701
- Title: [DOCUMENTATION RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=documentation rescue

## Task 702
- Title: [ARCHITECTURE RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=architecture rescue

## Task 703
- Title: [INCIDENT ANALYSIS][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=incident analysis

## Task 704
- Title: [NO-DOWNTIME CHANGE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=no-downtime change

## Task 705
- Title: [BUGFIX][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=bugfix

## Task 706
- Title: [STABILIZATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=stabilization

## Task 707
- Title: [REFACTOR][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=refactor

## Task 708
- Title: [PERFORMANCE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=performance

## Task 709
- Title: [SECURITY HARDENING][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=security hardening

## Task 710
- Title: [DEVOPS RECOVERY][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=DevOps recovery

## Task 711
- Title: [DATA MIGRATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=data migration

## Task 712
- Title: [DOCUMENTATION RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=documentation rescue

## Task 713
- Title: [ARCHITECTURE RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=architecture rescue

## Task 714
- Title: [INCIDENT ANALYSIS][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=incident analysis

## Task 715
- Title: [NO-DOWNTIME CHANGE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=no-downtime change

## Task 716
- Title: [BUGFIX][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=bugfix

## Task 717
- Title: [STABILIZATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=stabilization

## Task 718
- Title: [REFACTOR][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=refactor

## Task 719
- Title: [PERFORMANCE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=performance

## Task 720
- Title: [SECURITY HARDENING][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=security hardening

## Task 721
- Title: [DEVOPS RECOVERY][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=DevOps recovery

## Task 722
- Title: [DATA MIGRATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=data migration

## Task 723
- Title: [DOCUMENTATION RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=documentation rescue

## Task 724
- Title: [ARCHITECTURE RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=architecture rescue

## Task 725
- Title: [INCIDENT ANALYSIS][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=incident analysis

## Task 726
- Title: [NO-DOWNTIME CHANGE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=no-downtime change

## Task 727
- Title: [BUGFIX][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=bugfix

## Task 728
- Title: [STABILIZATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=stabilization

## Task 729
- Title: [REFACTOR][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=refactor

## Task 730
- Title: [PERFORMANCE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=performance

## Task 731
- Title: [SECURITY HARDENING][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=security hardening

## Task 732
- Title: [DEVOPS RECOVERY][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=DevOps recovery

## Task 733
- Title: [DATA MIGRATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=data migration

## Task 734
- Title: [DOCUMENTATION RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=documentation rescue

## Task 735
- Title: [ARCHITECTURE RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=architecture rescue

## Task 736
- Title: [INCIDENT ANALYSIS][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=incident analysis

## Task 737
- Title: [NO-DOWNTIME CHANGE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=no-downtime change

## Task 738
- Title: [BUGFIX][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=bugfix

## Task 739
- Title: [STABILIZATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=stabilization

## Task 740
- Title: [REFACTOR][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=refactor

## Task 741
- Title: [PERFORMANCE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=performance

## Task 742
- Title: [SECURITY HARDENING][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=security hardening

## Task 743
- Title: [DEVOPS RECOVERY][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=DevOps recovery

## Task 744
- Title: [DATA MIGRATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=data migration

## Task 745
- Title: [DOCUMENTATION RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=documentation rescue

## Task 746
- Title: [ARCHITECTURE RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=architecture rescue

## Task 747
- Title: [INCIDENT ANALYSIS][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=incident analysis

## Task 748
- Title: [NO-DOWNTIME CHANGE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=no-downtime change

## Task 749
- Title: [BUGFIX][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=bugfix

## Task 750
- Title: [STABILIZATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=stabilization

## Task 751
- Title: [REFACTOR][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=refactor

## Task 752
- Title: [PERFORMANCE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=performance

## Task 753
- Title: [SECURITY HARDENING][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=security hardening

## Task 754
- Title: [DEVOPS RECOVERY][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=DevOps recovery

## Task 755
- Title: [DATA MIGRATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=data migration

## Task 756
- Title: [DOCUMENTATION RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=documentation rescue

## Task 757
- Title: [ARCHITECTURE RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=architecture rescue

## Task 758
- Title: [INCIDENT ANALYSIS][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=incident analysis

## Task 759
- Title: [NO-DOWNTIME CHANGE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=no-downtime change

## Task 760
- Title: [BUGFIX][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=bugfix

## Task 761
- Title: [STABILIZATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=stabilization

## Task 762
- Title: [REFACTOR][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=refactor

## Task 763
- Title: [PERFORMANCE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=performance

## Task 764
- Title: [SECURITY HARDENING][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=security hardening

## Task 765
- Title: [DEVOPS RECOVERY][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=DevOps recovery

## Task 766
- Title: [DATA MIGRATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=data migration

## Task 767
- Title: [DOCUMENTATION RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=documentation rescue

## Task 768
- Title: [ARCHITECTURE RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=architecture rescue

## Task 769
- Title: [INCIDENT ANALYSIS][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=incident analysis

## Task 770
- Title: [NO-DOWNTIME CHANGE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=no-downtime change

## Task 771
- Title: [BUGFIX][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=bugfix

## Task 772
- Title: [STABILIZATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=stabilization

## Task 773
- Title: [REFACTOR][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=refactor

## Task 774
- Title: [PERFORMANCE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=performance

## Task 775
- Title: [SECURITY HARDENING][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=security hardening

## Task 776
- Title: [DEVOPS RECOVERY][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=DevOps recovery

## Task 777
- Title: [DATA MIGRATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=data migration

## Task 778
- Title: [DOCUMENTATION RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=documentation rescue

## Task 779
- Title: [ARCHITECTURE RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=architecture rescue

## Task 780
- Title: [INCIDENT ANALYSIS][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=incident analysis

## Task 781
- Title: [NO-DOWNTIME CHANGE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=no-downtime change

## Task 782
- Title: [BUGFIX][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=bugfix

## Task 783
- Title: [STABILIZATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=stabilization

## Task 784
- Title: [REFACTOR][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=refactor

## Task 785
- Title: [PERFORMANCE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=performance

## Task 786
- Title: [SECURITY HARDENING][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=security hardening

## Task 787
- Title: [DEVOPS RECOVERY][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=DevOps recovery

## Task 788
- Title: [DATA MIGRATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=data migration

## Task 789
- Title: [DOCUMENTATION RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=documentation rescue

## Task 790
- Title: [ARCHITECTURE RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=architecture rescue

## Task 791
- Title: [INCIDENT ANALYSIS][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=incident analysis

## Task 792
- Title: [NO-DOWNTIME CHANGE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=no-downtime change

## Task 793
- Title: [BUGFIX][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=bugfix

## Task 794
- Title: [STABILIZATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=stabilization

## Task 795
- Title: [REFACTOR][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=refactor

## Task 796
- Title: [PERFORMANCE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=performance

## Task 797
- Title: [SECURITY HARDENING][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=security hardening

## Task 798
- Title: [DEVOPS RECOVERY][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=DevOps recovery

## Task 799
- Title: [DATA MIGRATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=data migration

## Task 800
- Title: [DOCUMENTATION RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=documentation rescue

## Task 801
- Title: [ARCHITECTURE RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=architecture rescue

## Task 802
- Title: [INCIDENT ANALYSIS][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=incident analysis

## Task 803
- Title: [NO-DOWNTIME CHANGE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=no-downtime change

## Task 804
- Title: [BUGFIX][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=bugfix

## Task 805
- Title: [STABILIZATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=stabilization

## Task 806
- Title: [REFACTOR][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=refactor

## Task 807
- Title: [PERFORMANCE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=performance

## Task 808
- Title: [SECURITY HARDENING][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=security hardening

## Task 809
- Title: [DEVOPS RECOVERY][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=DevOps recovery

## Task 810
- Title: [DATA MIGRATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=data migration

## Task 811
- Title: [DOCUMENTATION RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=documentation rescue

## Task 812
- Title: [ARCHITECTURE RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=architecture rescue

## Task 813
- Title: [INCIDENT ANALYSIS][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=incident analysis

## Task 814
- Title: [NO-DOWNTIME CHANGE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=no-downtime change

## Task 815
- Title: [BUGFIX][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=bugfix

## Task 816
- Title: [STABILIZATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=stabilization

## Task 817
- Title: [REFACTOR][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=refactor

## Task 818
- Title: [PERFORMANCE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=performance

## Task 819
- Title: [SECURITY HARDENING][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=security hardening

## Task 820
- Title: [DEVOPS RECOVERY][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=DevOps recovery

## Task 821
- Title: [DATA MIGRATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=data migration

## Task 822
- Title: [DOCUMENTATION RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=documentation rescue

## Task 823
- Title: [ARCHITECTURE RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=architecture rescue

## Task 824
- Title: [INCIDENT ANALYSIS][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=incident analysis

## Task 825
- Title: [NO-DOWNTIME CHANGE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=no-downtime change

## Task 826
- Title: [BUGFIX][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=bugfix

## Task 827
- Title: [STABILIZATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=stabilization

## Task 828
- Title: [REFACTOR][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=refactor

## Task 829
- Title: [PERFORMANCE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=performance

## Task 830
- Title: [SECURITY HARDENING][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=security hardening

## Task 831
- Title: [DEVOPS RECOVERY][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=DevOps recovery

## Task 832
- Title: [DATA MIGRATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=data migration

## Task 833
- Title: [DOCUMENTATION RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=documentation rescue

## Task 834
- Title: [ARCHITECTURE RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=architecture rescue

## Task 835
- Title: [INCIDENT ANALYSIS][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=incident analysis

## Task 836
- Title: [NO-DOWNTIME CHANGE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=no-downtime change

## Task 837
- Title: [BUGFIX][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=bugfix

## Task 838
- Title: [STABILIZATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=stabilization

## Task 839
- Title: [REFACTOR][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=refactor

## Task 840
- Title: [PERFORMANCE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=performance

## Task 841
- Title: [SECURITY HARDENING][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=security hardening

## Task 842
- Title: [DEVOPS RECOVERY][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=DevOps recovery

## Task 843
- Title: [DATA MIGRATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=data migration

## Task 844
- Title: [DOCUMENTATION RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=documentation rescue

## Task 845
- Title: [ARCHITECTURE RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=architecture rescue

## Task 846
- Title: [INCIDENT ANALYSIS][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=incident analysis

## Task 847
- Title: [NO-DOWNTIME CHANGE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=no-downtime change

## Task 848
- Title: [BUGFIX][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=bugfix

## Task 849
- Title: [STABILIZATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=stabilization

## Task 850
- Title: [REFACTOR][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=refactor

## Task 851
- Title: [PERFORMANCE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=performance

## Task 852
- Title: [SECURITY HARDENING][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=security hardening

## Task 853
- Title: [DEVOPS RECOVERY][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=DevOps recovery

## Task 854
- Title: [DATA MIGRATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=data migration

## Task 855
- Title: [DOCUMENTATION RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=documentation rescue

## Task 856
- Title: [ARCHITECTURE RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=architecture rescue

## Task 857
- Title: [INCIDENT ANALYSIS][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=incident analysis

## Task 858
- Title: [NO-DOWNTIME CHANGE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=no-downtime change

## Task 859
- Title: [BUGFIX][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=bugfix

## Task 860
- Title: [STABILIZATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=stabilization

## Task 861
- Title: [REFACTOR][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=refactor

## Task 862
- Title: [PERFORMANCE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=performance

## Task 863
- Title: [SECURITY HARDENING][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=security hardening

## Task 864
- Title: [DEVOPS RECOVERY][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=DevOps recovery

## Task 865
- Title: [DATA MIGRATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=data migration

## Task 866
- Title: [DOCUMENTATION RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=documentation rescue

## Task 867
- Title: [ARCHITECTURE RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=architecture rescue

## Task 868
- Title: [INCIDENT ANALYSIS][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=incident analysis

## Task 869
- Title: [NO-DOWNTIME CHANGE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=no-downtime change

## Task 870
- Title: [BUGFIX][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=bugfix

## Task 871
- Title: [STABILIZATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=stabilization

## Task 872
- Title: [REFACTOR][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=refactor

## Task 873
- Title: [PERFORMANCE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=performance

## Task 874
- Title: [SECURITY HARDENING][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=security hardening

## Task 875
- Title: [DEVOPS RECOVERY][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=DevOps recovery

## Task 876
- Title: [DATA MIGRATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=data migration

## Task 877
- Title: [DOCUMENTATION RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=documentation rescue

## Task 878
- Title: [ARCHITECTURE RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=architecture rescue

## Task 879
- Title: [INCIDENT ANALYSIS][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=incident analysis

## Task 880
- Title: [NO-DOWNTIME CHANGE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=no-downtime change

## Task 881
- Title: [BUGFIX][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=bugfix

## Task 882
- Title: [STABILIZATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=stabilization

## Task 883
- Title: [REFACTOR][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=refactor

## Task 884
- Title: [PERFORMANCE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=performance

## Task 885
- Title: [SECURITY HARDENING][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=security hardening

## Task 886
- Title: [DEVOPS RECOVERY][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=DevOps recovery

## Task 887
- Title: [DATA MIGRATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=data migration

## Task 888
- Title: [DOCUMENTATION RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=documentation rescue

## Task 889
- Title: [ARCHITECTURE RESCUE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=architecture rescue

## Task 890
- Title: [INCIDENT ANALYSIS][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=incident analysis

## Task 891
- Title: [NO-DOWNTIME CHANGE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=no-downtime change

## Task 892
- Title: [BUGFIX][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=bugfix

## Task 893
- Title: [STABILIZATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=stabilization

## Task 894
- Title: [REFACTOR][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=refactor

## Task 895
- Title: [PERFORMANCE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=performance

## Task 896
- Title: [SECURITY HARDENING][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=security hardening

## Task 897
- Title: [DEVOPS RECOVERY][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=DevOps recovery

## Task 898
- Title: [DATA MIGRATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=data migration

## Task 899
- Title: [DOCUMENTATION RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=documentation rescue

## Task 900
- Title: [ARCHITECTURE RESCUE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=architecture rescue

## Task 901
- Title: [INCIDENT ANALYSIS][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=incident analysis

## Task 902
- Title: [NO-DOWNTIME CHANGE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=no-downtime change

## Task 903
- Title: [BUGFIX][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=bugfix

## Task 904
- Title: [STABILIZATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=stabilization

## Task 905
- Title: [REFACTOR][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=refactor

## Task 906
- Title: [PERFORMANCE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=performance

## Task 907
- Title: [SECURITY HARDENING][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=security hardening

## Task 908
- Title: [DEVOPS RECOVERY][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=DevOps recovery

## Task 909
- Title: [DATA MIGRATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=data migration

## Task 910
- Title: [DOCUMENTATION RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=documentation rescue

## Task 911
- Title: [ARCHITECTURE RESCUE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=architecture rescue

## Task 912
- Title: [INCIDENT ANALYSIS][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=incident analysis

## Task 913
- Title: [NO-DOWNTIME CHANGE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=no-downtime change

## Task 914
- Title: [BUGFIX][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=bugfix

## Task 915
- Title: [STABILIZATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=stabilization

## Task 916
- Title: [REFACTOR][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=refactor

## Task 917
- Title: [PERFORMANCE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=performance

## Task 918
- Title: [SECURITY HARDENING][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=security hardening

## Task 919
- Title: [DEVOPS RECOVERY][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=DevOps recovery

## Task 920
- Title: [DATA MIGRATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=data migration

## Task 921
- Title: [DOCUMENTATION RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=documentation rescue

## Task 922
- Title: [ARCHITECTURE RESCUE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=architecture rescue

## Task 923
- Title: [INCIDENT ANALYSIS][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=incident analysis

## Task 924
- Title: [NO-DOWNTIME CHANGE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=no-downtime change

## Task 925
- Title: [BUGFIX][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=bugfix

## Task 926
- Title: [STABILIZATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=stabilization

## Task 927
- Title: [REFACTOR][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=refactor

## Task 928
- Title: [PERFORMANCE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=performance

## Task 929
- Title: [SECURITY HARDENING][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=security hardening

## Task 930
- Title: [DEVOPS RECOVERY][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=DevOps recovery

## Task 931
- Title: [DATA MIGRATION][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=data migration

## Task 932
- Title: [DOCUMENTATION RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=documentation rescue

## Task 933
- Title: [ARCHITECTURE RESCUE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=architecture rescue

## Task 934
- Title: [INCIDENT ANALYSIS][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=incident analysis

## Task 935
- Title: [NO-DOWNTIME CHANGE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=no-downtime change

## Task 936
- Title: [BUGFIX][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=bugfix

## Task 937
- Title: [STABILIZATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=stabilization

## Task 938
- Title: [REFACTOR][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=refactor

## Task 939
- Title: [PERFORMANCE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=performance

## Task 940
- Title: [SECURITY HARDENING][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=security hardening

## Task 941
- Title: [DEVOPS RECOVERY][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payments domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payments, difficulty=medium, type=DevOps recovery

## Task 942
- Title: [DATA MIGRATION][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ledger, difficulty=hard, type=data migration

## Task 943
- Title: [DOCUMENTATION RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payouts, difficulty=easy, type=documentation rescue

## Task 944
- Title: [ARCHITECTURE RESCUE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=refunds, difficulty=medium, type=architecture rescue

## Task 945
- Title: [INCIDENT ANALYSIS][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the settlement domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=settlement, difficulty=hard, type=incident analysis

## Task 946
- Title: [NO-DOWNTIME CHANGE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the webhooks domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=webhooks, difficulty=easy, type=no-downtime change

## Task 947
- Title: [BUGFIX][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=reconciliation, difficulty=medium, type=bugfix

## Task 948
- Title: [STABILIZATION][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=reporting, difficulty=hard, type=stabilization

## Task 949
- Title: [REFACTOR][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the risk domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=risk, difficulty=easy, type=refactor

## Task 950
- Title: [PERFORMANCE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ops domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ops, difficulty=medium, type=performance

## Task 951
- Title: [SECURITY HARDENING][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payments domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payments, difficulty=hard, type=security hardening

## Task 952
- Title: [DEVOPS RECOVERY][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ledger, difficulty=easy, type=DevOps recovery

## Task 953
- Title: [DATA MIGRATION][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=payouts, difficulty=medium, type=data migration

## Task 954
- Title: [DOCUMENTATION RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the refunds domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=refunds, difficulty=hard, type=documentation rescue

## Task 955
- Title: [ARCHITECTURE RESCUE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=settlement, difficulty=easy, type=architecture rescue

## Task 956
- Title: [INCIDENT ANALYSIS][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=webhooks, difficulty=medium, type=incident analysis

## Task 957
- Title: [NO-DOWNTIME CHANGE][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=reconciliation, difficulty=hard, type=no-downtime change

## Task 958
- Title: [BUGFIX][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the reporting domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=reporting, difficulty=easy, type=bugfix

## Task 959
- Title: [STABILIZATION][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the risk domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=risk, difficulty=medium, type=stabilization

## Task 960
- Title: [REFACTOR][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ops domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ops, difficulty=hard, type=refactor

## Task 961
- Title: [PERFORMANCE][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payments domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payments, difficulty=easy, type=performance

## Task 962
- Title: [SECURITY HARDENING][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=ledger, difficulty=medium, type=security hardening

## Task 963
- Title: [DEVOPS RECOVERY][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=payouts, difficulty=hard, type=DevOps recovery

## Task 964
- Title: [DATA MIGRATION][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=refunds, difficulty=easy, type=data migration

## Task 965
- Title: [DOCUMENTATION RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=settlement, difficulty=medium, type=documentation rescue

## Task 966
- Title: [ARCHITECTURE RESCUE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=webhooks, difficulty=hard, type=architecture rescue

## Task 967
- Title: [INCIDENT ANALYSIS][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=reconciliation, difficulty=easy, type=incident analysis

## Task 968
- Title: [NO-DOWNTIME CHANGE][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=reporting, difficulty=medium, type=no-downtime change

## Task 969
- Title: [BUGFIX][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the risk domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=risk, difficulty=hard, type=bugfix

## Task 970
- Title: [STABILIZATION][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ops domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ops, difficulty=easy, type=stabilization

## Task 971
- Title: [REFACTOR][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payments domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payments, difficulty=medium, type=refactor

## Task 972
- Title: [PERFORMANCE][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the ledger domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=ledger, difficulty=hard, type=performance

## Task 973
- Title: [SECURITY HARDENING][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=payouts, difficulty=easy, type=security hardening

## Task 974
- Title: [DEVOPS RECOVERY][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=refunds, difficulty=medium, type=DevOps recovery

## Task 975
- Title: [DATA MIGRATION][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=settlement, difficulty=hard, type=data migration

## Task 976
- Title: [DOCUMENTATION RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=webhooks, difficulty=easy, type=documentation rescue

## Task 977
- Title: [ARCHITECTURE RESCUE][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=reconciliation, difficulty=medium, type=architecture rescue

## Task 978
- Title: [INCIDENT ANALYSIS][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the reporting domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=reporting, difficulty=hard, type=incident analysis

## Task 979
- Title: [NO-DOWNTIME CHANGE][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the risk domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=risk, difficulty=easy, type=no-downtime change

## Task 980
- Title: [BUGFIX][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ops domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ops, difficulty=medium, type=bugfix

## Task 981
- Title: [STABILIZATION][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payments domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payments, difficulty=hard, type=stabilization

## Task 982
- Title: [REFACTOR][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the ledger domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=ledger, difficulty=easy, type=refactor

## Task 983
- Title: [PERFORMANCE][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the payouts domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=payouts, difficulty=medium, type=performance

## Task 984
- Title: [SECURITY HARDENING][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the refunds domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=refunds, difficulty=hard, type=security hardening

## Task 985
- Title: [DEVOPS RECOVERY][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=settlement, difficulty=easy, type=DevOps recovery

## Task 986
- Title: [DATA MIGRATION][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=webhooks, difficulty=medium, type=data migration

## Task 987
- Title: [DOCUMENTATION RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=reconciliation, difficulty=hard, type=documentation rescue

## Task 988
- Title: [ARCHITECTURE RESCUE][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=reporting, difficulty=easy, type=architecture rescue

## Task 989
- Title: [INCIDENT ANALYSIS][CSharp] Export missing merchants
- Context: Current flow in cs/Reports/ shows drift in the risk domain under normal local load.
- Current Symptoms: Export missing merchants. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=CSharp, domain=risk, difficulty=medium, type=incident analysis

## Task 990
- Title: [NO-DOWNTIME CHANGE][Rust] No workflow ownership
- Context: Current flow in rust/integrity/ shows drift in the ops domain under normal local load.
- Current Symptoms: No workflow ownership. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Rust, domain=ops, difficulty=hard, type=no-downtime change

## Task 991
- Title: [BUGFIX][Cpp] Parser ignores malformed rows
- Context: Current flow in native/cpp/ shows drift in the payments domain under normal local load.
- Current Symptoms: Parser ignores malformed rows. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payments.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Cpp, domain=payments, difficulty=easy, type=bugfix

## Task 992
- Title: [STABILIZATION][C] No backup before repair
- Context: Current flow in native/c/ shows drift in the ledger domain under normal local load.
- Current Symptoms: No backup before repair. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ledger.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=C, domain=ledger, difficulty=medium, type=stabilization

## Task 993
- Title: [REFACTOR][JavaScript] No error UX state
- Context: Current flow in js/ shows drift in the payouts domain under normal local load.
- Current Symptoms: No error UX state. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for payouts.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=JavaScript, domain=payouts, difficulty=hard, type=refactor

## Task 994
- Title: [PERFORMANCE][DevOps] Root containers everywhere
- Context: Current flow in docker-compose*.yml shows drift in the refunds domain under normal local load.
- Current Symptoms: Root containers everywhere. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for refunds.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=DevOps, domain=refunds, difficulty=easy, type=performance

## Task 995
- Title: [SECURITY HARDENING][Data] Missing FK discipline
- Context: Current flow in sql/ shows drift in the settlement domain under normal local load.
- Current Symptoms: Missing FK discipline. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for settlement.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Data, domain=settlement, difficulty=medium, type=security hardening

## Task 996
- Title: [DEVOPS RECOVERY][Docs] Missing env/runtime notes
- Context: Current flow in docs/, docs_old/, docs_outdated/ shows drift in the webhooks domain under normal local load.
- Current Symptoms: Missing env/runtime notes. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for webhooks.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Docs, domain=webhooks, difficulty=hard, type=DevOps recovery

## Task 997
- Title: [DATA MIGRATION][PHP] Refund flow returns wrong status
- Context: Current flow in api/, old_api/, admin/ shows drift in the reconciliation domain under normal local load.
- Current Symptoms: Refund flow returns wrong status. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reconciliation.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=PHP, domain=reconciliation, difficulty=easy, type=data migration

## Task 998
- Title: [DOCUMENTATION RESCUE][Go] Retry storm under DB lag
- Context: Current flow in golang/payout_worker/ shows drift in the reporting domain under normal local load.
- Current Symptoms: Retry storm under DB lag. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for reporting.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Go, domain=reporting, difficulty=medium, type=documentation rescue

## Task 999
- Title: [ARCHITECTURE RESCUE][Python] Script reconnects DB each loop
- Context: Current flow in py/ shows drift in the risk domain under normal local load.
- Current Symptoms: Script reconnects DB each loop. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for risk.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Python, domain=risk, difficulty=hard, type=architecture rescue

## Task 1000
- Title: [INCIDENT ANALYSIS][Java] Settlement rounds differently
- Context: Current flow in java/settlement/ shows drift in the ops domain under normal local load.
- Current Symptoms: Settlement rounds differently. QA observed non-deterministic behavior and inconsistent state transitions.
- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for ops.
- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible.
- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated).
- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging.
- Tags: language=Java, domain=ops, difficulty=easy, type=incident analysis

