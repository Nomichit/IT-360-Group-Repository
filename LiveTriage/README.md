
# IT 360 - Windows Live Triage Tool

## Overview

This project develops a PowerShell-based live triage tool for Windows systems. Each collection module gathers a category of security artifacts and exports results to CSV files for further review. A planned AI-assisted analysis component will summarize potentially suspicious findings and suggest investigative next steps.

The tool is intended to support initial investigations, not to make definitive determinations of compromise or perform remediation automatically.

**Course:** IT 360  
**Deadline:** December 4, 2026  
**Platform:** Windows 10/11  
**Language:** PowerShell  
**Status:** In development  
**Last progress update:** November 5, 2026

## Project Objectives

1. Collect running processes.
2. Collect TCP network connections.
3. Collect scheduled tasks.
4. Identify recently modified files.
5. Collect Windows Prefetch information.
6. Collect Registry Run keys.
7. Export collected artifacts to structured CSV files.
8. Generate an AI-assisted security summary and recommendations.

## Current Progress

| Component | Status | Initial test results |
|---|---|---|
| Windows 11 VirtualBox test VM | Set up | Clean snapshot created |
| Process collector | Initial test passed | 163 processes |
| Network collector | Initial test passed | 118 TCP entries |
| Scheduled-task collector | Initial test passed | 250 tasks |
| Recently modified files collector | Initial test passed | 37 files, 0 scan errors |
| Windows Prefetch collector | Initial test passed | 403 Prefetch files |
| Registry Run key collector | Not started | — |
| AI analysis | Not started | — |
| End-to-end and security testing | Pending | — |

Five of the six artifact collection modules have completed initial execution tests.

The Prefetch collector successfully exported 403 records to CSV. It collects filenames, file sizes, creation timestamps, modification timestamps, and full file paths. It does not parse internal Prefetch execution history.

Detailed validation of collected CSV contents and additional error-handling tests are still required before the tool can be considered fully tested.

## Repository Structure

    IT-360-Group-Repository/
    ├── .gitignore
    ├── README.md
    └── LiveTriage/
        ├── README.md
        ├── Scripts/
        │   ├── Collect-Processes.ps1
        │   ├── Collect-Network.ps1
        │   ├── Collect-ScheduledTasks.ps1
        │   ├── Collect-RecentFiles.ps1
        │   └── Get-Prefetch.ps1
        ├── Documentation/
        │   ├── PROJECT_STATUS.md
        │   ├── SETUP_AND_USAGE.md
        │   └── TEST_PLAN.md
        ├── Tests/
        └── Output/              (locally generated, excluded from Git)

## Requirements

- Windows 10 or Windows 11
- Windows PowerShell 5.1 or later
- Administrator privileges recommended for access to some artifacts
- Authorization to examine the target system
- Sufficient local storage for exported CSV files

Development and initial testing take place in a Windows 11 virtual machine running in Oracle VirtualBox.

## Running the Current Collectors

Open Windows PowerShell as Administrator and navigate to the repository's `LiveTriage/Scripts` directory.

Run the modules separately:

### Processes

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-Processes.ps1

### TCP Network Connections

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-Network.ps1

### Scheduled Tasks

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-ScheduledTasks.ps1

### Recently Modified Files

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-RecentFiles.ps1

The recent-files collector currently scans the current user's Desktop, Documents, Downloads, and temporary folder for files modified within the last seven days. It does not perform a full-disk scan.

### Windows Prefetch

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Get-Prefetch.ps1

The Prefetch collector retrieves metadata from `.pf` files located in `C:\Windows\Prefetch`.

It exports:

- Filename
- File size in bytes
- Creation timestamp
- Last modification timestamp
- Full file path

The collector does not currently extract internal Prefetch execution counts or execution timestamps.

## Output Files

The scripts produce the following files in `LiveTriage/Output/`:

- `processes.csv`
- `network_connections.csv`
- `scheduled_tasks.csv`
- `recent_files.csv`
- `prefetch.csv`

These files contain collected system information and must not be committed to GitHub.

Re-running a collector can overwrite its corresponding CSV, so preserve any results needed for testing before running it again.

## Planned AI Analysis

After the remaining collectors are complete, the project will develop a process for submitting appropriate, minimized structured results for AI-assisted review.

The intended summary will flag unusual processes, connections, scheduled tasks, modified files, and possible persistence artifacts, along with recommended next steps.

AI output will be treated as investigative guidance rather than confirmed malicious activity. Sensitive information should be excluded or redacted before using an external analysis service.

## Security and Testing

- Use the tool only on authorized systems.
- Do not upload generated forensic data, credentials, or API keys to GitHub.
- Keep output files in an excluded local folder.
- Verify that each CSV contains expected columns and records.
- Test error handling and permission restrictions.
- Review suspicious findings manually before drawing conclusions.
- Do not automatically delete or modify system files.

## Original Project Milestones

| Milestone | Target date |
|---|---|
| Project planning | September 6, 2026 |
| Artifact research | September 13, 2026 |
| Basic PowerShell collector | September 27, 2026 |
| Expanded artifact collection | October 11, 2026 |
| Structured CSV output | October 18, 2026 |
| AI integration | November 1, 2026 |
| Integration testing | November 15, 2026 |
| Security and error testing | November 22, 2026 |
| Documentation | November 29, 2026 |
| Final demonstration | December 4, 2026 |

These are the original plan dates. Development is behind the original schedule, and the remaining work will be prioritized ahead of the final deadline.

## Next Steps

1. Build Module 6: Registry Run key collection.
2. Review output schemas and integrate the collectors into one triage workflow.
3. Implement AI-assisted summary generation.
4. Validate output, security, and error handling; document test results.
5. Prepare the final project demonstration and presentation.

**Current status:** Five of six artifact collectors have passed initial execution tests, producing 971 records across the initial collections.
