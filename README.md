# Dripe

Dripe is a deliberately broken, legacy-first, multi-language payment disaster lab.

This repo is local-only training material. It uses fake credentials and fake integrations.

## Start Here

- Getting started: `docs/GETTING_STARTED.md`
- Current system map: `docs/ARCHITECTURE_CURRENT.md`
- Troubleshooting: `docs/TROUBLESHOOTING.md`
- Human-sized rescue path: `docs/NON_AI_RESCUE_PATH.md`
- Work execution plan: `docs/WORK_PLAN.md`

## Quick Start (broken original)

Preflight once:

```bash
powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap-local.ps1
```

```bash
docker compose -f docker-compose.original.yml up --build
```

If the first run partially fails (expected for this lab), run:

```bash
docker compose -f docker-compose.original.yml up -d
docker compose -f docker-compose.original.yml ps
docker compose -f docker-compose.original.yml logs --tail=100 legacy-php go-worker py-recon java-settlement csharp-reports
```

Legacy app endpoint examples:
- http://localhost:8080/api/charge.php
- http://localhost:8080/admin/manual_payout.php
- http://localhost:3001/

Legacy web pages:
- http://localhost:8080/public/index.html
- http://localhost:8080/web/admin_old.html

## Alternate Profiles

Stabilized-ish:

```bash
docker compose -f docker-compose.stabilized.yml up --build
```

Partial modernized experiment:

```bash
docker compose -f docker-compose.modernized.yml up --build
```

## Intentional Problems

- hardcoded secrets in code
- duplicate payout and refund logic across languages
- shared DB ownership conflicts
- outdated and conflicting docs
- weak docker and startup discipline in original profile

## Data

SQL schema and seeds are in `sql/`.

Default seed mode is small dataset via `sql/002_seed_small.sql`.

## Backlog

1000 QA/PO style upgrade tasks are generated in `tasks/generated/qa_upgrade_tasks_1000.md`.

If you want a human-sized path first (without AI-heavy workflow), start here:

- `docs/NON_AI_RESCUE_PATH.md`
- `tasks/generated/qa_upgrade_tasks_first_120.md`

## Documentation Integrity Note

Some docs are intentionally stale or conflicting for training realism:

- `docs_old/RUNME_FIRST_2019.txt`
- `docs_outdated/ARCHITECTURE_2020.md`

Use the `docs/` folder as the current source of truth for running and working the project.

## GitHub Publish and Issue Seeding

Initialize and push:

```bash
git init -b main
git add .
git commit -m "chore: initial Dripe legacy lab scaffold"
git remote add origin https://github.com/zpm-experiments/dripe.git
git push -u origin main
```

Seed all 1000 backlog tasks as GitHub issues (first-time safe):

```bash
powershell -ExecutionPolicy Bypass -File .\scripts\github\seed_issues_from_tasks.ps1 -Repo zpm-experiments/dripe
```

How one-time safety works:

- If repo already has issues, script skips by default.
- If seeded issues exist with label `seeded-backlog-v1`, script skips.
- On a fork with no inherited issues, script creates issues.
- Use `-Force` only if you intentionally want to reseed.

Optional: use Actions manual workflow `Seed GitHub Issues From Backlog` in `.github/workflows/seed-issues.yml`.
