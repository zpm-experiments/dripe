$ErrorActionPreference = 'Stop'

Write-Output 'Bootstrapping Dripe local lab...'

New-Item -ItemType Directory -Path 'tmp' -Force | Out-Null
New-Item -ItemType Directory -Path 'tmp/db' -Force | Out-Null

if (-not (Test-Path 'tmp/receipt.txt')) {
  @(
    'ITEM_A 10.02'
    'ITEM_B 20.34'
    'BROKEN_ROW not-a-number'
    'ITEM_C 5.10'
  ) | Set-Content -Path 'tmp/receipt.txt' -Encoding UTF8
}

if (-not (Test-Path 'tmp/queue.txt')) {
  @(
    'payout:1 RETRY=1'
    'payout:2 RETRY>5'
    'payout:3 RETRY=2'
  ) | Set-Content -Path 'tmp/queue.txt' -Encoding UTF8
}

if (Test-Path 'scripts_old/gen_qa_tasks.ps1') {
  powershell -ExecutionPolicy Bypass -File '.\scripts_old\gen_qa_tasks.ps1' | Out-Null
}

Write-Output 'Bootstrap complete.'
Write-Output 'Next: docker compose -f docker-compose.original.yml up --build'
