# Dripe Architecture (Current, Messy Reality)

This is the best-effort map of what exists now.

## System Shape

Dripe is a shared-database, multi-runtime legacy platform.

- Primary legacy API/admin: PHP (`api/`, `old_api/`, `admin/`)
- Worker throughput attempt: Go (`golang/payout_worker/`)
- Reconciliation scripts: Python (`py/`)
- Settlement engine: Java (`java/settlement/`)
- Reporting utility: C# (`cs/Reports/`)
- Integrity experiment: Rust (`rust/integrity/`)
- Native helpers: C++ and C (`native/cpp/`, `native/c/`)
- Legacy dashboard/helper: JavaScript (`js/`)

All major components read/write the same PostgreSQL database.

## High-Risk Flow Areas

1. Charge processing
- Entry: `api/charge.php`
- Risk: duplicate ledger writes, no transaction boundaries

2. Manual payout path
- Entry: `admin/manual_payout.php`
- Risk: bypasses balance and policy checks

3. Payout worker
- Entry: `golang/payout_worker/main.go`
- Risk: weak idempotency and duplicate send behavior

4. Refund path
- Entry: `old_api/refund_now.php`
- Risk: legacy refund status logic diverges from other services

5. Settlement
- Entry: `java/settlement/src/Main.java`
- Risk: rounding differs from PHP logic

6. Reporting
- Entry: `cs/Reports/Program.cs`
- Risk: report totals diverge from ledger truth

7. Reconciliation
- Entry: `py/recon_job.py`
- Risk: inconsistent formulas and expensive loops

## Data Ownership Reality

No strict ownership boundaries currently exist.

- `payments`, `payouts`, `refunds`, `ledger_entries` are touched by multiple runtimes.
- Duplicate/overlapping concepts exist (`status`, `state`, `payment_status`).
- Reporting and operations both query transactional tables directly.

## Why This Is Valuable

This lab is designed for rescue skills:

- stabilize first
- reduce drift
- create safe migration steps
- avoid rewrite-first failure
