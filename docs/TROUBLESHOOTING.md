# Dripe Troubleshooting

Use this when local startup or flows fail.

## 1) Docker daemon is not running

Symptom:
- `open //./pipe/dockerDesktopLinuxEngine: The system cannot find the file specified`

Fix:
1. Start Docker Desktop.
2. Wait for daemon to report healthy.
3. Retry compose command.

## 2) Services restart-loop on first boot

Likely cause:
- DB not ready when workers start (intentional weakness in original profile).

What to do:

```powershell
docker compose -f docker-compose.original.yml up -d
docker compose -f docker-compose.original.yml ps
docker compose -f docker-compose.original.yml logs --tail=150 db legacy-php go-worker py-recon java-settlement csharp-reports
```

If DB is healthy, restart noisy services:

```powershell
docker compose -f docker-compose.original.yml restart legacy-php go-worker py-recon java-settlement csharp-reports
```

## 3) PHP endpoints return DB errors

Checks:
1. Confirm `db` container is running.
2. Confirm SQL schema loaded (`sql/001_schema.sql`, `sql/002_seed_small.sql`).
3. Verify `legacy-php` logs for connection errors.

## 4) Node dashboard fails to query payments

Checks:
1. Confirm `node-legacy` and `db` are both up.
2. Verify `payments` table exists in PostgreSQL.
3. Review logs for `db connect failed` in node output.

## 5) Native containers report missing input files

Run bootstrap to recreate local temp files:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap-local.ps1
```

Expected files:
- `tmp/receipt.txt`
- `tmp/queue.txt`

## 6) Need hard reset

```powershell
docker compose -f docker-compose.original.yml down -v
Remove-Item -Recurse -Force .\tmp\db -ErrorAction SilentlyContinue
powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap-local.ps1
docker compose -f docker-compose.original.yml up --build
```

## 7) Work mode recommendation

- Use `original` for incident training and rescue stories.
- Use `stabilized` for iterative bugfix/refactor loops.
- Use `modernized` only for migration experiments.
