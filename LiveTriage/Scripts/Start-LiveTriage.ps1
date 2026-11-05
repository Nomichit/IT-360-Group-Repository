# IT 360 - Windows Live Triage
# Master Collection Script

$ScriptsPath = $PSScriptRoot

$Modules = @(
    "Collect-Processes.ps1",
    "Collect-Network.ps1",
    "Collect-ScheduledTasks.ps1",
    "Collect-RecentFiles.ps1",
    "Get-Prefetch.ps1",
    "Collect-RegistryRunKeys.ps1"
)

Write-Host "================================"
Write-Host " Windows Live Triage Collection"
Write-Host "================================"

foreach ($Module in $Modules) {

    $ScriptPath = Join-Path $ScriptsPath $Module

    Write-Host "`nRunning: $Module"

    if (Test-Path $ScriptPath) {
        try {
            & $ScriptPath
            Write-Host "Finished: $Module"
        }
        catch {
            Write-Warning "Error running ${Module}: $_"
        }
    }
    else {
        Write-Warning "Module not found: $Module"
    }
}

Write-Host "`nAll collection modules attempted."