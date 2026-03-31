# Dripe Stabilization Runbook

1. Use docker profile `stabilized` first for development loops.
2. Verify `db` health before testing payout flows.
3. Run smoke checks:
   - `GET /api/charge.php`
   - `GET /admin/manual_payout.php`
4. Reconciliation script output should include `MISMATCH` lines until fixed.
5. Keep this as local-only lab environment.
