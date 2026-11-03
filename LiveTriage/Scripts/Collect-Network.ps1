
# IT 360 Live Triage
# Module 2: Network Connection Collection

$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"

# Configure output location
$projectFolder = Split-Path $PSScriptRoot -Parent
$outputFolder = Join-Path $projectFolder "Output"
New-Item -Path $outputFolder -ItemType Directory -Force | Out-Null

$outputFile = Join-Path $outputFolder "network_connections.csv"

try {
    # Map process IDs to process names
    $processMap = @{}

    Get-CimInstance Win32_Process -ErrorAction Stop |
        ForEach-Object {
            $processMap[[int]$_.ProcessId] = $_.Name
        }

    # Collect TCP connections
    $connections = @(
        Get-NetTCPConnection -ErrorAction Stop |
            ForEach-Object {
                $ownerId = [int]$_.OwningProcess
                $processName = "Unknown"

                if ($processMap.ContainsKey($ownerId)) {
                    $processName = $processMap[$ownerId]
                }

                [PSCustomObject]@{
                    ComputerName   = $env:COMPUTERNAME
                    CollectionTime = $timestamp
                    LocalAddress   = $_.LocalAddress
                    LocalPort      = $_.LocalPort
                    RemoteAddress  = $_.RemoteAddress
                    RemotePort     = $_.RemotePort
                    State          = $_.State
                    ProcessID      = $ownerId
                    ProcessName    = $processName
                }
            }
    )

    # Export CSV
    $connections | Export-Csv -Path $outputFile `
        -NoTypeInformation -Encoding UTF8 -ErrorAction Stop

    Write-Host "Network collection completed successfully." -ForegroundColor Green
    Write-Host "Connections collected: $($connections.Count)"
    Write-Host "Results saved to: $outputFile"
}
catch {
    Write-Host "Network collection failed: $($_.Exception.Message)" -ForegroundColor Red
}
