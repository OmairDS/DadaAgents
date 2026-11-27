# Agents - pick an agent, pick a task, it runs on the folder you are currently in.
$root   = $PSScriptRoot
$config = Get-Content (Join-Path $root "agents.json") -Raw -Encoding UTF8 | ConvertFrom-Json
$agents = @($config.agents)
$target = (Get-Location).Path

function Find-Python {
    foreach ($c in "python", "py") {
        if (Get-Command $c -ErrorAction SilentlyContinue) {
            try {
                $v = & $c --version 2>&1
                if ($LASTEXITCODE -eq 0 -and "$v" -match "Python 3") { return $c }
            } catch {}
        }
    }
    return $null
}
$python = Find-Python
if (-not $python) { Write-Host "Python was not found. Install Python and tick 'Add to PATH'." -ForegroundColor Red; return }

function Read-Choice($prompt, $max) {
    while ($true) {
        $answer = Read-Host $prompt
        if ([string]::IsNullOrWhiteSpace($answer)) { return $null }
        $n = 0
        if ([int]::TryParse($answer, [ref]$n) -and $n -ge 1 -and $n -le $max) { return $n }
        Write-Host "Please enter a number from 1 to $max." -ForegroundColor Yellow
    }
}

while ($true) {
    Write-Host ""
    Write-Host "=== AGENTS ===" -ForegroundColor Cyan
    Write-Host "Working folder: $target" -ForegroundColor DarkGray
    for ($i = 0; $i -lt $agents.Count; $i++) {
        Write-Host ("{0}) {1,-8} - {2}" -f ($i + 1), $agents[$i].name, $agents[$i].description)
    }
    $a = Read-Choice "`nSelect an agent # (or press Enter to exit)" $agents.Count
    if ($null -eq $a) { break }
    $agent = $agents[$a - 1]
    $tasks = @($agent.tasks)

    while ($true) {
        Write-Host ""
        Write-Host "=== $($agent.name.ToUpper()) - TASKS ===" -ForegroundColor Cyan
        for ($j = 0; $j -lt $tasks.Count; $j++) {
            Write-Host ("{0}) {1}" -f ($j + 1), $tasks[$j].name) -ForegroundColor Yellow
            Write-Host ("     {0}" -f $tasks[$j].description) -ForegroundColor Gray
        }
        $t = Read-Choice "`nSelect a task # (or press Enter to go back)" $tasks.Count
        if ($null -eq $t) { break }
        $task   = $tasks[$t - 1]
        $script = Join-Path $root $task.script
        Write-Host "`nRunning $($task.name)..." -ForegroundColor Cyan
        $sw = [Diagnostics.Stopwatch]::StartNew()
        & $python $script $target
        if ($LASTEXITCODE -eq 0) {
            Write-Host ("{0} done in {1:N2}s." -f $task.name, $sw.Elapsed.TotalSeconds) -ForegroundColor Green
        } else {
            Write-Host "$($task.name) failed (exit code $LASTEXITCODE)." -ForegroundColor Red
        }
    }
}
