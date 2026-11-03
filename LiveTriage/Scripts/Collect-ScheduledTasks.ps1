
# IT 360 Live Triage
# Module 3: Scheduled Task Collection

$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"

$projectFolder = Split-Path $PSScriptRoot -Parent
$outputFolder = Join-Path $projectFolder "Output"

New-Item -Path $outputFolder -ItemType Directory -Force | Out-Null

$outputFile = Join-Path $outputFolder "scheduled_tasks.csv"

try {
    $tasks = @(
        Get-ScheduledTask -ErrorAction Stop |
            ForEach-Object {
                $task = $_

                [PSCustomObject]@{
                    ComputerName   = $env:COMPUTERNAME
                    CollectionTime = $timestamp
                    TaskName       = $task.TaskName
                    TaskPath       = $task.TaskPath
                    State          = $task.State
                    Author         = $task.Author
                    RunAsUser      = $task.Principal.UserId
                    Actions        = ($task.Actions | ForEach-Object {
                        "$($_.Execute) $($_.Arguments)"
                    }) -join "; "
                    Triggers       = ($task.Triggers | ForEach-Object {
                        $_.StartBoundary
                    }) -join "; "
                }
            }
    )

    $tasks | Export-Csv -Path $outputFile -NoTypeInformation -Encoding UTF8 -ErrorAction Stop

    Write-Host "Scheduled task collection completed successfully." -ForegroundColor Green
    Write-Host "Tasks collected: $($tasks.Count)"
    Write-Host "Results saved to: $outputFile"
}
catch {
    Write-Host "Scheduled task collection failed: $($_.Exception.Message)" -ForegroundColor Red
}
