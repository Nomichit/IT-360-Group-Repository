
# IT 360 - Windows Live Triage Tool

## Project Overview

This repository contains our IT 360 final project, a Windows Live Triage Tool developed using PowerShell.

The tool assists with digital forensic investigations by collecting Windows system artifacts and exporting them into structured CSV files for examination.

It also includes basic rule-based analysis to identify potentially suspicious Registry startup entries and generate a summary report.

An optional AI-assisted analysis uses a locally running language model to flag entries across all six artifact types for manual review.

The project is designed for authorized Windows systems and does not automatically remove malware or modify collected evidence.

**Course:** IT 360  
**Platform:** Windows 10/11  
**Language:** PowerShell  
**Deadline:** December 4, 2026  
**Status:** Core MVP functional

## Features

The tool contains six forensic collection modules:

1. **Running Processes:** Collects process information, including process IDs and executable details.
2. **Network Connections:** Collects TCP connections and associated connection information.
3. **Scheduled Tasks:** Collects Windows scheduled-task information.
4. **Recently Modified Files:** Identifies files modified within a defined time window in selected directories.
5. **Windows Prefetch:** Collects Prefetch file metadata, including filenames, sizes, and timestamps.
6. **Registry Run Keys:** Collects Registry startup entries from common Run and RunOnce locations.

Additional functionality:

- Master PowerShell script executes all six collectors.
- Each module exports results to CSV.
- Basic security analysis checks startup entries for references to temporary directories.
- A text report summarizes collected artifacts and potential security findings.
- Optional AI-assisted analysis (local Ollama model) reviews all six artifacts and writes a separate report.

## Current Test Results

The following results were recorded during testing in an authorized Windows 11 VirtualBox VM on November 10, 2026.

| Module | Records Collected | Status |
|---|---:|---|
| Running Processes | 158 | Passed |
| Network Connections | 104 | Passed |
| Scheduled Tasks | 249 | Passed |
| Recently Modified Files | 37 | Passed |
| Windows Prefetch | 424 | Passed |
| Registry Run Keys | 4 | Passed |
| **Total** | **976** | **6/6 initial tests passed** |

The tool also successfully generated `triage_summary.txt`.

Record counts may vary between executions. These results demonstrate successful initial collection and report generation; they do not establish complete forensic accuracy.

## Repository Structure

    IT-360-Group-Repository/
    ├── README.md
    ├── .gitignore
    └── LiveTriage/
        ├── README.md
        ├── Scripts/
        │   ├── Collect-Processes.ps1
        │   ├── Collect-Network.ps1
        │   ├── Collect-ScheduledTasks.ps1
        │   ├── Collect-RecentFiles.ps1
        │   ├── Get-Prefetch.ps1
        │   ├── Collect-RegistryRunKeys.ps1
        │   ├── Start-LiveTriage.ps1
        │   └── Analyze-Triage.ps1
        │   ├── Analyze-Triage.ps1
        │   └── Analyze-TriageAI.ps1
        ├── Documentation/
        │   ├── PROJECT_STATUS.md
        │   ├── SETUP_AND_USAGE.md
        │   └── TEST_PLAN.md
        ├── Tests/
        └── Output/

The `Output` directory contains locally generated forensic artifacts and is excluded from Git version control.

## Requirements

- Windows 10 or Windows 11
- Windows PowerShell 5.1 or later
- Administrator privileges recommended
- Authorization to examine the system
- No external PowerShell modules required
- Ollama with the llama3.2 model (only for AI-assisted analysis)

## Setup Instructions

1. Download or clone this GitHub repository.
2. Open Windows PowerShell as Administrator.
3. Navigate to the `LiveTriage/Scripts` directory.
4. Execute the master collection script.

From the Scripts directory, run:

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Start-LiveTriage.ps1

The script executes all six collection modules and generates CSV output files.

## Running Basic Analysis

After collecting system artifacts, run:

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Analyze-Triage.ps1

The analysis script reads the collected CSV files, summarizes record counts, and checks Registry Run-key entries for references to common temporary directories.

Results are saved to:

    LiveTriage/Output/triage_summary.txt

The basic analysis is rule-based. An optional AI-assisted analysis is described below.

A flagged entry requires manual investigation. An absence of findings does not guarantee that a system is secure.

## Running AI-Assisted Analysis

After collecting system artifacts, run:

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Analyze-TriageAI.ps1

The script reduces each CSV to its key fields and asks a locally running
language model (Ollama, default model `llama3.2`) to flag entries that
deserve manual review, with a reason and a severity for each. The model runs
on the examined machine, so no collected evidence leaves the system.

Results are saved to:

    LiveTriage/Output/ai_triage_report.txt

AI findings can be wrong. The model may flag harmless entries or miss
malicious ones, so every finding requires manual verification.

## Generated Output

The following files are created in `LiveTriage/Output/`:

- `processes.csv`
- `network_connections.csv`
- `scheduled_tasks.csv`
- `recent_files.csv`
- `prefetch.csv`
- `registry_run_keys.csv`
- `triage_summary.txt`
- `ai_triage_report.txt (only when AI-assisted analysis is run)`

Generated forensic evidence should remain local and should not be committed to a public repository.

## Documentation

Additional project documentation is available in `LiveTriage/Documentation/`.

- `PROJECT_STATUS.md` - Development progress and remaining tasks
- `SETUP_AND_USAGE.md` - Environment setup and detailed execution instructions
- `TEST_PLAN.md` - Test procedures and results

The final written report will be added to the repository before submission.

## Video Presentation

**Final project demonstration:** Link will be added before submission.

The presentation will demonstrate the tool's functionality, forensic collection process, generated outputs, and basic analysis capabilities.

## Limitations

- Some artifacts require Administrator privileges.
- Prefetch collection retrieves file metadata rather than internal execution history.
- Recently modified file collection is limited to selected directories.
- Basic analysis currently checks only one category of potentially suspicious Registry startup activity.
- The tool is intended for initial forensic triage rather than comprehensive malware detection.
- AI-assisted analysis reviews a filtered subset of each artifact (up to 120 entries) and skips most Microsoft scheduled tasks.
- AI output is not deterministic and must be verified by an examiner.

## Security and Authorization

This project is intended for educational digital forensics and authorized investigations.

Only run the tool on systems you own or have permission to examine.

Do not publicly upload collected forensic evidence, credentials, personal information, or sensitive system data.

## Project Status

As of November 10, 2026, all six collection modules, the master execution script, and the basic analysis script have passed initial functional testing.

An AI-assisted analysis script was added on November 16, 2026 and has not yet been included in the recorded test results.

Remaining tasks include final testing, documentation, the written report, and the video presentation.

**Final submission deadline: December 4, 2026.**
