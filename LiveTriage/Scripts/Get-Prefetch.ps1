# Module 5 - Windows Prefetch Collection

$PrefetchPath = "C:\Windows\Prefetch"
$OutputPath = Join-Path $PSScriptRoot "..\Output\prefetch.csv"

Get-ChildItem -Path $PrefetchPath -Filter "*.pf" -ErrorAction Stop |
    Select-Object `
        Name,
        Length,
        CreationTime,
        LastWriteTime,
        FullName |
    Export-Csv -Path $OutputPath -NoTypeInformation

Write-Host "Prefetch collection complete."
Write-Host "Results saved to: $OutputPath"