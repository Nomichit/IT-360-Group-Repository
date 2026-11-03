
# IT 360 Live Triage
# Module 4: Recently Modified File Collection

$timestamp = (Get-Date).ToUniversalTime().ToString("o")
$cutoff = (Get-Date).AddDays(-7)

# Configure output folder
$projectFolder = Split-Path $PSScriptRoot -Parent
$outputFolder = Join-Path $projectFolder "Output"
New-Item -Path $outputFolder -ItemType Directory -Force | Out-Null

$outputFile = Join-Path $outputFolder "recent_files.csv"

# Locations to investigate
$folders = @(
    [Environment]::GetFolderPath("Desktop")
    [Environment]::GetFolderPath("MyDocuments")
    (Join-Path $env:USERPROFILE "Downloads")
    $env:TEMP
) | Select-Object -Unique

$scanErrors = @()

try {
    $files = @(
        foreach ($folder in $folders) {
            if (-not (Test-Path -LiteralPath $folder -PathType Container)) {
                continue
            }

            Get-ChildItem -LiteralPath $folder -File -Recurse -Force `
                -ErrorAction SilentlyContinue -ErrorVariable +scanErrors |
                Where-Object { $_.LastWriteTime -ge $cutoff } |
                ForEach-Object {
                    [PSCustomObject]@{
                        ComputerName    = $env:COMPUTERNAME
                        CollectionTime  = $timestamp
                        FileName        = $_.Name
                        FullPath        = $_.FullName
                        Extension       = $_.Extension
                        SizeBytes       = $_.Length
                        CreatedUTC      = $_.CreationTimeUtc.ToString("o")
                        LastModifiedUTC = $_.LastWriteTimeUtc.ToString("o")
                    }
                }
        }
    )

    if ($files.Count -gt 0) {
        $files |
            Sort-Object LastModifiedUTC -Descending |
            Export-Csv -Path $outputFile -NoTypeInformation `
                -Encoding UTF8 -ErrorAction Stop
    }
    else {
        "ComputerName,CollectionTime,FileName,FullPath,Extension,SizeBytes,CreatedUTC,LastModifiedUTC" |
            Set-Content -Path $outputFile -Encoding UTF8
    }

    Write-Host "Recent file collection completed successfully." -ForegroundColor Green
    Write-Host "Files collected: $($files.Count)"
    Write-Host "Scan errors or inaccessible items: $($scanErrors.Count)"
    Write-Host "Results saved to: $outputFile"
}
catch {
    Write-Host "File collection failed: $($_.Exception.Message)" -ForegroundColor Red
}
