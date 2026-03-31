param(
    [string]$Repo = "",
    [string]$TasksFile = "tasks/generated/qa_upgrade_tasks_1000.md",
    [switch]$Force,
    [int]$Limit = 0
)

$ErrorActionPreference = "Stop"

function Normalize-Repo([string]$Value) {
    if ([string]::IsNullOrWhiteSpace($Value)) {
        return ""
    }

    $v = $Value.Trim()
    if ($v -match '^https://github.com/([^/]+)/([^/]+?)(\.git)?$') {
        return "$($Matches[1])/$($Matches[2])"
    }
    if ($v -match '^git@github.com:([^/]+)/([^/]+?)(\.git)?$') {
        return "$($Matches[1])/$($Matches[2])"
    }
    if ($v -match '^[^/]+/[^/]+$') {
        return $v
    }

    throw "Could not parse repo value: $Value"
}

function Get-RepoFromGitRemote() {
    try {
        $url = (git remote get-url origin).Trim()
        return Normalize-Repo $url
    } catch {
        return ""
    }
}

function Ensure-Gh() {
    $cmd = Get-Command gh -ErrorAction SilentlyContinue
    if ($cmd) {
        return
    }

    $ghExe = "C:\Program Files\GitHub CLI\gh.exe"
    if (Test-Path $ghExe) {
        Set-Alias -Name gh -Value $ghExe -Scope Script
        return
    }

    throw "GitHub CLI (gh) not found. Install gh and authenticate before running this script."
}

function Get-TotalIssueCount([string]$RepoName) {
    $parts = $RepoName.Split('/')
    $owner = $parts[0]
    $name = $parts[1]

    $query = 'query($owner:String!,$name:String!){repository(owner:$owner,name:$name){issues(states:[OPEN,CLOSED]){totalCount}}}'
    $count = gh api graphql -f query=$query -F owner=$owner -F name=$name --jq '.data.repository.issues.totalCount'
    return [int]$count
}

function Get-TaskEntries([string]$Path) {
    if (-not (Test-Path $Path)) {
        throw "Tasks file not found: $Path"
    }

    $lines = Get-Content -Path $Path
    $entries = @()
    $i = 0

    while ($i -lt $lines.Count) {
        if ($lines[$i] -match '^## Task\s+(\d+)') {
            $taskNumber = [int]$Matches[1]
            $title = ""
            $bodyLines = @()
            $i++

            while ($i -lt $lines.Count -and -not ($lines[$i] -match '^## Task\s+')) {
                $line = $lines[$i]
                if ($line -match '^- Title:\s*(.+)$') {
                    $title = $Matches[1].Trim()
                } elseif (-not [string]::IsNullOrWhiteSpace($line)) {
                    $bodyLines += $line
                }
                $i++
            }

            if ([string]::IsNullOrWhiteSpace($title)) {
                $title = "Task $taskNumber"
            }

            $body = @(
                "Imported from tasks/generated/qa_upgrade_tasks_1000.md",
                "",
                "## Backlog Item",
                $bodyLines
            ) -join "`n"

            $entries += [PSCustomObject]@{
                Number = $taskNumber
                Title  = $title
                Body   = $body
            }

            continue
        }

        $i++
    }

    return $entries
}

Ensure-Gh

$Repo = Normalize-Repo $Repo
if ([string]::IsNullOrWhiteSpace($Repo)) {
    $Repo = Get-RepoFromGitRemote
}
if ([string]::IsNullOrWhiteSpace($Repo)) {
    throw "Repository not provided and could not be inferred from origin remote."
}

Write-Output "Target repository: $Repo"

$seedLabel = "seeded-backlog-v1"
$taskLabel = "task-seeded"

# Ensure labels exist; ignore errors if they already exist.
try { gh label create $seedLabel -R $Repo --color "D93F0B" --description "Created by backlog seed script" | Out-Null } catch {}
try { gh label create $taskLabel -R $Repo --color "1D76DB" --description "Issue imported from local task backlog" | Out-Null } catch {}

$seeded = @()
try {
    $seeded = gh issue list -R $Repo --state all --label $seedLabel --limit 1 --json number | ConvertFrom-Json
} catch {
    $seeded = @()
}

if ($seeded.Count -gt 0 -and -not $Force) {
    Write-Output "Seed marker already exists. Skipping issue creation."
    exit 0
}

$totalIssueCount = Get-TotalIssueCount $Repo
if ($totalIssueCount -gt 0 -and -not $Force) {
    Write-Output "Repository already has issues ($totalIssueCount)."
    Write-Output "Skipping to avoid duplicates. Use -Force to override."
    exit 0
}

$entries = Get-TaskEntries $TasksFile
if ($Limit -gt 0) {
    $entries = $entries | Select-Object -First $Limit
}

Write-Output "Preparing to create $($entries.Count) issues from $TasksFile"

$created = 0
foreach ($entry in $entries) {
    $title = "[Backlog $($entry.Number)] $($entry.Title)"
    gh issue create -R $Repo --title $title --body $entry.Body --label $seedLabel --label $taskLabel | Out-Null
    $created++
    if (($created % 25) -eq 0) {
        Write-Output "Created $created issues..."
    }
    Start-Sleep -Milliseconds 120
}

Write-Output "Done. Created $created issues in $Repo"
