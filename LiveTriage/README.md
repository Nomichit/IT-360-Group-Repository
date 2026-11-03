# IT 360 - Windows Live Triage Tool

## Overview

This project is a PowerShell-based live triage tool for Windows systems. It collects system artifacts, exports them to CSV files, and will use AI-assisted analysis to flag activity that may need further investigation.

The goal is to support the initial investigation of a Windows computer, not to automatically determine whether it is compromised.

**Course:** IT 360  
**Project deadline:** December 4, 2026  
**Platform:** Windows 10/11  
**Language:** PowerShell  
**Status:** In development

## Project Goals

The completed project is intended to:

1. Collect running processes.
2. Collect TCP network connections and listening endpoints.
3. Collect scheduled tasks.
4. Identify recently modified files.
5. Collect Windows Prefetch information.
6. Collect Registry Run keys.
7. Export the collected artifacts to structured CSV files.
8. Generate an AI-assisted summary of potentially suspicious findings and next steps.

## Current Progress

| Component | Status | Initial test |
| --- | --- | --- |
| Windows 11 VirtualBox test VM | Set up | Clean snapshot saved |
| Running process collector | Working | 163 processes collected |
| TCP network collector | Working | 118 entries collected |
| Scheduled task collector | Working | 250 tasks collected |
| Recently modified files | Not started | — |
| Windows Prefetch | Not started | — |
| Registry Run keys | Not started | — |
| AI analysis | Not started | — |
| Integrated testing | Not started | — |

These counts come from initial tests in the Windows 11 VM. The scripts completed without reporting errors, but their output still needs detailed validation.

## Project Structure

```text
IT-360-Group-Repository/
├── .gitignore
├── README.md
└── LiveTriage/
    ├── README.md
    ├── Scripts/
    │   ├── Collect-Processes.ps1
    │   ├── Collect-Network.ps1
    │   └── Collect-ScheduledTasks.ps1
    ├── Documentation/
    │   ├── PROJECT_STATUS.md
    │   ├── SETUP_AND_USAGE.md
    │   └── TEST_PLAN.md
    ├── Tests/
    └── Output/                   # Local evidence; excluded from Git
```

## Requirements

- Windows 10 or 11
- Windows PowerShell 5.1 or later
- Administrator privileges recommended for more complete artifact access
- Permission to examine the system being tested

## How to Run

Open Windows PowerShell as Administrator and navigate to the `LiveTriage\Scripts` folder in your local repository.

Run each collector separately:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-Processes.ps1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-Network.ps1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-ScheduledTasks.ps1
```

The scripts currently create these files in `LiveTriage\Output`:

- `processes.csv`
- `network_connections.csv`
- `scheduled_tasks.csv`

Each script can overwrite its corresponding CSV on a subsequent run. Preserve any results you need before running it again.

## Planned AI Analysis

After the remaining collectors are complete, we plan to use AI to review selected CSV output and produce a summary of unusual findings and recommended investigative steps. AI output will be treated as guidance and checked against the collected evidence, not as proof of malicious activity.

## Security and Privacy

- Run the tool only on systems you are authorized to examine.
- Do not commit collected CSV files, logs, credentials, or API keys to GitHub.
- Review and minimize data before sending it to an external AI service.
- Do not use the tool to remove or alter suspicious files automatically.
- Use the Windows 11 VM for development and testing.

## Next Steps

1. Build the recently modified files collector.
2. Add Prefetch and Registry Run key collection.
3. Test and integrate all collection modules.
4. Build and verify AI-assisted analysis.
5. Complete documentation, error testing, and the final demonstration.

**Final presentation deadline:** December 4, 2026.
