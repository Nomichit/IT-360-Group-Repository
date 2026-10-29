
# IT 360 Live Triage
# Module 1: Running Process Collection

$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"

# Create an output folder
$projectFolder = Split-Path $PSScriptRoot -Parent
$outputFolder = Join-Path $projectFolder "Output"
New-Item -Path $outputFolder -ItemType Directory -Force | Out-Null

$outputFile = Join-Path $outputFolder "processes.csv"

try {
    # Collect running processes
    $processes = Get-CimInstance Win32_Process -ErrorAction Stop |
        ForEach-Object {
            [PSCustomObject]@{
                ComputerName    = $env:COMPUTERNAME
                CollectionTime  = $timestamp
                ProcessName     = $_.Name
                ProcessID       = $_.ProcessId
                ParentProcessID = $_.ParentProcessId
                ExecutablePath  = $_.ExecutablePath
                CreationDate    = $_.CreationDate
            }
        }

    # Export results
    $processes | Export-Csv -Path $outputFile -NoTypeInformation -Encoding UTF8 -ErrorAction Stop

    Write-Host "Process collection completed successfully." -ForegroundColor Green
    Write-Host "Processes collected: $($processes.Count)"
    Write-Host "Results saved to: $outputFile"
}
catch {
    Write-Host "Process collection failed: $($_.Exception.Message)" -ForegroundColor Red
}
