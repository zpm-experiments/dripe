# Dripe Getting Started

This guide is for actually using the lab, not cleaning it up.

## What Dripe Is

Dripe is a deliberately broken payment platform training lab.

- It is local-only.
- It uses fake credentials and fake payment behavior.
- It is intentionally inconsistent across languages.

## Prerequisites

- Docker Desktop (or Docker Engine) running
- PowerShell 7+ or Windows PowerShell
- 8 GB RAM minimum recommended
- 10 GB free disk recommended

## First Run

1. Bootstrap local files:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap-local.ps1
```

2. Start original profile:

```powershell
docker compose -f docker-compose.original.yml up --build
```

3. If some services fail (expected in this lab), keep stack running and inspect:

```powershell
docker compose -f docker-compose.original.yml up -d
docker compose -f docker-compose.original.yml ps
docker compose -f docker-compose.original.yml logs --tail=150 legacy-php go-worker py-recon java-settlement csharp-reports
```

## Smoke Checks

When `legacy-php` is up:

- http://localhost:8080/api/charge.php
- http://localhost:8080/admin/manual_payout.php
- http://localhost:8080/old_api/refund_now.php?payment_id=1&hours=12

When `node-legacy` is up:

- http://localhost:3001/

## Profiles

- `original`: most broken, worst defaults, educational pain.
- `stabilized`: fewer startup problems, better day-to-day loop.
- `modernized`: partial rewrite experiment path only.

Commands:

```powershell
docker compose -f docker-compose.stabilized.yml up --build
```

```powershell
docker compose -f docker-compose.modernized.yml up --build
```

## Reset Environment

Full reset (destructive to local lab data):

```powershell
docker compose -f docker-compose.original.yml down -v
Remove-Item -Recurse -Force .\tmp\db -ErrorAction SilentlyContinue
powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap-local.ps1
```

## Known Limits

- Exact startup order is intentionally weak in `original`.
- Some services can be noisy or unstable under initial cold boot.
- Data quality is intentionally inconsistent.
