$ErrorActionPreference = 'Stop'

$out = "tasks/generated/qa_upgrade_tasks_1000.md"
New-Item -ItemType Directory -Path "tasks/generated" -Force | Out-Null

$areas = @(
  @{Name='PHP'; Paths='api/, old_api/, admin/'; Symptoms=@('Refund flow returns wrong status','Manual payout bypasses controls','Charge inserts duplicate ledger row')},
  @{Name='Go'; Paths='golang/payout_worker/'; Symptoms=@('Duplicate payout delivery','Retry storm under DB lag','No idempotency key enforcement')},
  @{Name='Python'; Paths='py/'; Symptoms=@('Recon takes too long','Mismatch detection is inconsistent','Script reconnects DB each loop')},
  @{Name='Java'; Paths='java/settlement/'; Symptoms=@('Settlement rounds differently','Batch run lacks safeguards','Partner format drifts')},
  @{Name='CSharp'; Paths='cs/Reports/'; Symptoms=@('Report totals differ from ledger','Export missing merchants','Hardcoded fixed fee hack')},
  @{Name='Rust'; Paths='rust/integrity/'; Symptoms=@('Integrity checks not integrated','Runs one-shot only','No workflow ownership')},
  @{Name='Cpp'; Paths='native/cpp/'; Symptoms=@('Parser ignores malformed rows','Totals are unreliable','Silent parse failure')},
  @{Name='C'; Paths='native/c/'; Symptoms=@('Queue fixer drops valid lines','No backup before repair','No audit logging')},
  @{Name='JavaScript'; Paths='js/'; Symptoms=@('Dashboard depends on unstable API','Legacy polling overloads app','No error UX state')},
  @{Name='DevOps'; Paths='docker-compose*.yml'; Symptoms=@('Root containers everywhere','Startup uses sleep instead of readiness','Weak health checks')},
  @{Name='Data'; Paths='sql/'; Symptoms=@('Duplicate concepts across tables','Missing FK discipline','Hot table full scans')},
  @{Name='Docs'; Paths='docs/, docs_old/, docs_outdated/'; Symptoms=@('Runbooks conflict','Architecture docs are stale','Missing env/runtime notes')}
)

$types = @('bugfix','stabilization','refactor','performance','security hardening','DevOps recovery','data migration','documentation rescue','architecture rescue','incident analysis','no-downtime change')
$domains = @('payments','ledger','payouts','refunds','settlement','webhooks','reconciliation','reporting','risk','ops')
$difficulties = @('easy','medium','hard')

$lines = @()
$lines += '# Dripe QA/PO Upgrade Backlog (1000 Tasks)'
$lines += ''
$lines += 'All tasks are written from a QA/Product perspective: symptom-first, outcome-driven.'
$lines += ''

for ($i = 1; $i -le 1000; $i++) {
  $area = $areas[($i - 1) % $areas.Count]
  $symptom = $area.Symptoms[($i - 1) % $area.Symptoms.Count]
  $type = $types[($i - 1) % $types.Count]
  $domain = $domains[($i - 1) % $domains.Count]
  $difficulty = $difficulties[($i - 1) % $difficulties.Count]

  $lines += "## Task $i"
  $lines += "- Title: [$($type.ToUpper())][$($area.Name)] $symptom"
  $lines += "- Context: Current flow in $($area.Paths) shows drift in the $domain domain under normal local load."
  $lines += "- Current Symptoms: $symptom. QA observed non-deterministic behavior and inconsistent state transitions."
  $lines += "- Expected Outcome: Flow is deterministic, measurable, and aligned with a single source of truth for $domain."
  $lines += "- Constraints: Preserve local-only lab behavior, avoid full rewrite, keep backward compatibility for legacy endpoints if possible."
  $lines += "- Deliverables: code change, migration/rollback note if needed, updated runbook section, and test evidence (manual or automated)."
  $lines += "- Verification Signals: Reproduce-before, verify-after, no regression on adjacent flows, and clear logs for debugging."
  $lines += "- Tags: language=$($area.Name), domain=$domain, difficulty=$difficulty, type=$type"
  $lines += ''
}

Set-Content -Path $out -Value $lines -Encoding UTF8
Write-Output "Generated $out with 1000 tasks"
