# IT 360 - Basic Triage Analysis (MVP)

$OutputDir = Join-Path $PSScriptRoot "..\Output"

$Files = @(
    "processes.csv",
    "network_connections.csv",
    "scheduled_tasks.csv",
    "recent_files.csv",
    "prefetch.csv",
    "registry_run_keys.csv"
)

$ReportPath = Join-Path $OutputDir "triage_summary.txt"

$Report = @(
    "Windows Live Triage - Security Summary"
    "Generated: $(Get-Date)"
    "----------------------------------------"
)

foreach ($File in $Files) {
    $Path = Join-Path $OutputDir $File

    if (Test-Path $Path) {
        $Records = @(Import-Csv -Path $Path)

        $Report += "${File}: $($Records.Count) records"
    }
    else {
        $Report += "${File}: MISSING"
    }
}

$Report += ""
$Report += "Analysis Status: Collection summary generated."
$Report += "Note: Record counts do not indicate malicious activity."
$Report += "Detailed security findings require further analysis."

# Basic Registry Run key analysis
$RegistryPath = Join-Path $OutputDir "registry_run_keys.csv"

$Report += ""
$Report += "Potential Security Findings"
$Report += "----------------------------------------"

if (Test-Path $RegistryPath) {
    $RegistryEntries = Import-Csv $RegistryPath

    $Suspicious = @(
        $RegistryEntries | Where-Object {
            $_.ValueData -match '(?i)\\AppData\\Local\\Temp\\|\\Windows\\Temp\\'
        }
    )

    if ($Suspicious.Count -gt 0) {
        foreach ($Entry in $Suspicious) {
            $Report += "REVIEW: Startup entry $($Entry.ValueName) references a temporary directory."
        }
    }
    else {
        $Report += "No startup entries referencing common temporary directories detected."
    }
}
else {
    $Report += "Registry Run key data unavailable."
}

$Report | Set-Content -Path $ReportPath

Write-Host "Analysis summary generated."
Write-Host "Report saved to: $ReportPath"