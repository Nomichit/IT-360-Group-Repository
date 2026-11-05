# Module 6 - Registry Run Key Collection

$OutputPath = Join-Path $PSScriptRoot "..\Output\registry_run_keys.csv"

$RegistryPaths = @(
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run",
    "HKLM:\Software\Microsoft\Windows\CurrentVersion\Run",
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\RunOnce",
    "HKLM:\Software\Microsoft\Windows\CurrentVersion\RunOnce"
)

$Results = foreach ($Path in $RegistryPaths) {
    if (Test-Path $Path) {
        $Key = Get-Item -Path $Path

        foreach ($Name in $Key.GetValueNames()) {
            [PSCustomObject]@{
                RegistryPath = $Path
                ValueName    = $Name
                ValueData    = $Key.GetValue($Name)
            }
        }
    }
}

$Results | Export-Csv -Path $OutputPath -NoTypeInformation

Write-Host "Registry Run key collection complete."
Write-Host "Entries collected: $(@($Results).Count)"
Write-Host "Results saved to: $OutputPath"