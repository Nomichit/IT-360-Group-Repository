# IT 360 - AI-Assisted Triage Analysis
#
# Reads the CSV files produced by Start-LiveTriage.ps1, reduces each one to the
# fields that matter, and asks a locally running language model (Ollama) to
# point out entries that deserve manual review.
#
# The model runs on this computer. No collected evidence leaves the machine.
# AI output can be wrong: every finding must be verified by an examiner.
#
# Usage (from the Scripts directory, after Start-LiveTriage.ps1):
#   powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Analyze-TriageAI.ps1
#   powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Analyze-TriageAI.ps1 -Model llama3.2   (smaller, faster, less accurate)

param(
    [string]$OutputDir = (Join-Path $PSScriptRoot "..\Output"),
    [string]$Model = "llama3.1:8b",
    [string]$OllamaUrl = "http://localhost:11434",
    [int]$MaxRows = 120,
    [int]$ContextTokens = 8192,
    [int]$TimeoutSec = 900
)

$ErrorActionPreference = "Stop"
$ReportPath = Join-Path $OutputDir "ai_triage_report.txt"

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------

function Get-Rows {
    param([string]$FileName)
    $Path = Join-Path $OutputDir $FileName
    if (Test-Path $Path) { return @(Import-Csv -Path $Path) }
    return $null
}

function Limit-Text {
    param([string]$Text, [int]$Max = 300)
    if ($null -eq $Text) { return "" }
    $Clean = ($Text -replace '\s+', ' ').Trim()
    if ($Clean.Length -gt $Max) { return $Clean.Substring(0, $Max) + "..." }
    return $Clean
}

function Invoke-Model {
    param([string]$SystemPrompt, [string]$UserPrompt)

    $Body = @{
        model    = $Model
        stream   = $false
        options  = @{ num_ctx = $ContextTokens; temperature = 0 }
        messages = @(
            @{ role = "system"; content = $SystemPrompt },
            @{ role = "user"; content = $UserPrompt }
        )
    } | ConvertTo-Json -Depth 6

    # Send and read as UTF-8 bytes so Windows PowerShell 5.1 does not garble text.
    $Bytes = [System.Text.Encoding]::UTF8.GetBytes($Body)
    $Response = Invoke-WebRequest -Uri "$OllamaUrl/api/chat" -Method Post -Body $Bytes `
        -ContentType "application/json; charset=utf-8" -UseBasicParsing -TimeoutSec $TimeoutSec
    $Json = [System.Text.Encoding]::UTF8.GetString($Response.RawContentStream.ToArray())
    return (($Json | ConvertFrom-Json).message.content).Trim()
}

# ---------------------------------------------------------------------------
# Check that Ollama is running and the model is installed
# ---------------------------------------------------------------------------

try {
    $Tags = Invoke-RestMethod -Uri "$OllamaUrl/api/tags" -Method Get -TimeoutSec 10
}
catch {
    Write-Host "Could not reach Ollama at $OllamaUrl." -ForegroundColor Red
    Write-Host "Install it from https://ollama.com/download, then run: ollama pull $Model"
    exit 1
}

$Installed = @($Tags.models | ForEach-Object { $_.name })
$HasModel = @($Installed | Where-Object { $_ -eq $Model -or $_ -like "$Model`:*" }).Count -gt 0
if (-not $HasModel) {
    Write-Host "Model '$Model' is not installed in Ollama." -ForegroundColor Red
    Write-Host "Run: ollama pull $Model"
    if ($Installed.Count -gt 0) { Write-Host "Installed models: $($Installed -join ', ')" }
    exit 1
}

# ---------------------------------------------------------------------------
# Reduce each artifact to a compact list the model can read
# ---------------------------------------------------------------------------

$Sections = @()

# Running processes: one line per unique name + path, unusual locations first
$Rows = Get-Rows "processes.csv"
if ($null -ne $Rows) {
    $StandardPath = '(?i)^C:\\(Windows|Program Files|Program Files \(x86\))\\'
    $Lines = @(
        $Rows | Group-Object ProcessName, ExecutablePath | ForEach-Object {
            $First = $_.Group[0]
            $ExePath = $First.ExecutablePath
            if ([string]::IsNullOrWhiteSpace($ExePath)) { $ExePath = "(path unavailable)" }
            [pscustomobject]@{
                Standard = [int]($ExePath -match $StandardPath -or $ExePath -eq "(path unavailable)")
                Line     = "$($First.ProcessName) | $(Limit-Text $ExePath) | instances: $($_.Count)"
            }
        } | Sort-Object Standard, Line | ForEach-Object { $_.Line }
    )
    $Sections += @{
        Title = "Running Processes"
        Total = $Rows.Count
        Lines = $Lines
        Scope = "Unique process name and executable path. Paths outside Windows and Program Files are listed first."
        Focus = "processes running from user-writable folders (AppData, Temp, Downloads, Public), names that imitate system processes, and system process names running from the wrong folder"
    }
}

# Network connections: remote endpoints and listening ports
$Rows = Get-Rows "network_connections.csv"
if ($null -ne $Rows) {
    $Local = @("", "0.0.0.0", "::", "127.0.0.1", "::1")
    $Remote = @(
        $Rows | Where-Object { $_.State -ne "Listen" -and $Local -notcontains $_.RemoteAddress } |
            Group-Object ProcessName, RemoteAddress, RemotePort | ForEach-Object {
                $First = $_.Group[0]
                "CONNECTION | $($First.ProcessName) | $($First.RemoteAddress):$($First.RemotePort) | $($First.State) | count: $($_.Count)"
            }
    )
    $Listening = @(
        $Rows | Where-Object { $_.State -eq "Listen" } |
            Group-Object ProcessName, LocalPort | ForEach-Object {
                $First = $_.Group[0]
                "LISTENING | $($First.ProcessName) | local port $($First.LocalPort)"
            }
    )
    $Sections += @{
        Title = "Network Connections"
        Total = $Rows.Count
        Lines = @($Remote + $Listening)
        Scope = "Connections to non-loopback remote addresses, plus listening ports, grouped by process."
        Focus = "unexpected processes making outbound connections, unusual remote ports, and unexpected listening services"
    }
}

# Scheduled tasks: everything outside \Microsoft\, plus Microsoft tasks with risky actions
$Rows = Get-Rows "scheduled_tasks.csv"
if ($null -ne $Rows) {
    $Risky = '(?i)powershell|cmd\.exe|wscript|cscript|mshta|regsvr32|\\AppData\\|\\Temp\\|\\Users\\Public\\|https?://'
    $Lines = @(
        $Rows | Where-Object { $_.TaskPath -notlike "\Microsoft\*" -or $_.Actions -match $Risky } | ForEach-Object {
            "$($_.TaskPath)$($_.TaskName) | $($_.State) | runs as: $($_.RunAsUser) | action: $(Limit-Text $_.Actions)"
        }
    )
    $Sections += @{
        Title = "Scheduled Tasks"
        Total = $Rows.Count
        Lines = $Lines
        Scope = "Tasks outside the \Microsoft\ folder, plus any task whose action uses a script host, a user-writable folder, or a URL."
        Focus = "tasks that launch scripts or encoded commands, run from user-writable folders, download content, or run as SYSTEM without an obvious vendor"
    }
}

# Recently modified files: executables and scripts first
$Rows = Get-Rows "recent_files.csv"
if ($null -ne $Rows) {
    $Priority = @(".exe", ".dll", ".ps1", ".bat", ".cmd", ".vbs", ".js", ".scr", ".msi", ".lnk", ".hta", ".jar")
    $Lines = @(
        $Rows | ForEach-Object {
            [pscustomobject]@{
                Rank = [int]($Priority -notcontains ("" + $_.Extension).ToLower())
                Line = "$(Limit-Text $_.FullPath) | modified UTC: $($_.LastModifiedUTC) | bytes: $($_.SizeBytes)"
            }
        } | Sort-Object Rank, Line | ForEach-Object { $_.Line }
    )
    $Sections += @{
        Title = "Recently Modified Files"
        Total = $Rows.Count
        Lines = $Lines
        Scope = "Recently modified files in the scanned directories. Executables and scripts are listed first."
        Focus = "new executables or scripts in user folders, double extensions, and files that look like droppers or installers the user may not expect"
    }
}

# Prefetch: unique program names, most recently written first
$Rows = Get-Rows "prefetch.csv"
if ($null -ne $Rows) {
    $Seen = @{}
    $Lines = @(
        $Rows | ForEach-Object {
            $When = [datetime]::MinValue
            [void][datetime]::TryParse($_.LastWriteTime, [ref]$When)
            [pscustomobject]@{
                Program = ($_.Name -replace '(?i)-[0-9A-F]{8}\.pf$', '')
                When    = $When
                Shown   = $_.LastWriteTime
            }
        } | Sort-Object When -Descending | ForEach-Object {
            if (-not $Seen.ContainsKey($_.Program)) {
                $Seen[$_.Program] = $true
                "$($_.Program) | prefetch last written: $($_.Shown)"
            }
        }
    )
    $Sections += @{
        Title = "Windows Prefetch"
        Total = $Rows.Count
        Lines = $Lines
        Scope = "Unique program names taken from Prefetch file names, most recently written first. Prefetch shows a program was executed; it does not show the full path."
        Focus = "admin, remote-access, credential, archiving, or cleanup tools that an ordinary user would rarely run, and oddly named executables"
    }
}

# Registry Run keys: all entries
$Rows = Get-Rows "registry_run_keys.csv"
if ($null -ne $Rows) {
    $Lines = @(
        $Rows | ForEach-Object { "$($_.RegistryPath) | $($_.ValueName) | $(Limit-Text $_.ValueData)" }
    )
    $Sections += @{
        Title = "Registry Run Keys"
        Total = $Rows.Count
        Lines = $Lines
        Scope = "All startup entries from the collected Run and RunOnce keys."
        Focus = "startup entries that point to user-writable folders, script hosts, encoded commands, or programs with no clear vendor"
    }
}

if ($Sections.Count -eq 0) {
    Write-Host "No CSV files found in $OutputDir. Run Start-LiveTriage.ps1 first." -ForegroundColor Red
    exit 1
}

# ---------------------------------------------------------------------------
# Ask the model about each artifact
# ---------------------------------------------------------------------------

$SystemPrompt = @"
You are assisting a digital forensics examiner with initial triage of a Windows computer.
Rules:
- Use only the entries provided. Never invent, rename, or guess entries.
- Flag an entry only if it clearly matches something in the "Look for" line. Fewer, well-supported findings are better than many weak ones.
- Most entries on a normal computer are benign. Never list an entry just to say it is normal. Do not flag standard Windows components or well-known software (Edge, Teams, OneDrive, Defender) running from their usual install locations.
- List at most 8 entries, most serious first. It is fine to list only one or two.
- Write each finding on one line in exactly this form:
  [High|Medium|Low] <the exact entry as written> -- <one-sentence reason based on what the entry shows>
- Use High for strong signs of compromise: executables or scripts running or starting from Temp, hidden or encoded PowerShell, system process names in the wrong folder, double file extensions such as .pdf.exe, connections on unusual ports from unknown programs.
- If nothing matches, write only: No entries stand out for review. Never write that sentence if you listed any finding.
- Finish with one sentence summarizing this artifact.
- Plain text only. No markdown.
"@

$Report = @(
    "Windows Live Triage - AI-Assisted Analysis"
    "Generated: $(Get-Date)"
    "Model: $Model (local, via Ollama at $OllamaUrl)"
    "----------------------------------------"
    "This report was written by a language model reviewing the collected CSV data."
    "It is a starting point for an examiner, not a verdict. The model can miss"
    "malicious entries and can flag harmless ones. Verify every finding manually."
    ""
)

$SectionSummaries = @()

foreach ($Section in $Sections) {
    $Title = $Section.Title
    $AllLines = @($Section.Lines)
    $Sent = @($AllLines | Select-Object -First $MaxRows)

    $Report += "== $Title =="
    $Report += "Records collected: $($Section.Total). Entries sent to the model: $($Sent.Count) of $($AllLines.Count) after filtering."
    $Report += "Filter applied: $($Section.Scope)"
    $Report += ""

    if ($Sent.Count -eq 0) {
        $Report += "No entries remained after filtering, so the model was not asked."
        $Report += ""
        continue
    }

    Write-Host "Analyzing: $Title ($($Sent.Count) entries)..."

    $UserPrompt = @"
Artifact: $Title
What this list contains: $($Section.Scope)
Look for: $($Section.Focus)

Entries:
$($Sent -join "`n")
"@

    try {
        $Answer = Invoke-Model -SystemPrompt $SystemPrompt -UserPrompt $UserPrompt
        $Report += $Answer
        $SectionSummaries += "[$Title]`n$Answer"
    }
    catch {
        $Report += "AI analysis failed for this artifact: $($_.Exception.Message)"
        Write-Host "  Failed: $($_.Exception.Message)" -ForegroundColor Yellow
    }
    $Report += ""
}

# ---------------------------------------------------------------------------
# Overall assessment across all artifacts
# ---------------------------------------------------------------------------

if ($SectionSummaries.Count -gt 0) {
    Write-Host "Writing overall assessment..."
    $OverallSystem = @"
You are assisting a digital forensics examiner. You will receive per-artifact triage notes for one Windows computer.
Write a short overall assessment in plain text, with no markdown:
1. Two or three sentences on the overall picture.
2. Up to 5 items the examiner should check first. Choose only from findings marked High, then Medium. Put first any program that appears in more than one artifact, and name the artifacts it appears in.
Use only what is in the notes. Do not invent entries. Do not include entries the notes describe as normal. Do not state that the system is clean or compromised; say what needs checking.
"@
    try {
        $Overall = Invoke-Model -SystemPrompt $OverallSystem -UserPrompt ($SectionSummaries -join "`n`n")
        $Report += "== Overall Assessment =="
        $Report += $Overall
        $Report += ""
    }
    catch {
        $Report += "== Overall Assessment =="
        $Report += "AI analysis failed: $($_.Exception.Message)"
        $Report += ""
    }
}

$Report | Set-Content -Path $ReportPath -Encoding UTF8

Write-Host "AI-assisted analysis complete."
Write-Host "Report saved to: $ReportPath"
