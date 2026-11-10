
# IT 360 - Windows Live Triage Tool

## Overview

This project develops a PowerShell-based live triage tool for Windows systems. The tool collects forensic artifacts, exports structured CSV files, and generates a basic security analysis report.

It is designed to assist investigators with initial system examination by gathering information about running processes, network connections, scheduled tasks, recently modified files, Windows Prefetch files, and Registry startup entries.

The tool is intended for authorized digital forensic investigations. It does not automatically determine whether a system is compromised or perform remediation.

**Course:** IT 360  
**Deadline:** December 4, 2026  
**Platform:** Windows 10/11  
**Language:** PowerShell  
**Status:** Core MVP functional  
**Last updated:** November 10, 2026

## Project Objectives

1. Collect running processes and associated process information.
2. Collect TCP network connections.
3. Collect Windows scheduled tasks.
4. Identify recently modified files in selected directories.
5. Collect Windows Prefetch file metadata.
6. Collect Registry Run and RunOnce startup entries.
7. Export collected artifacts to structured CSV files.
8. Execute all collectors through a master PowerShell script.
9. Generate a basic security summary and identify potentially suspicious startup entries.

## Current Progress

| Component | Status | Latest Test Results |
|---|---|---|
| Windows 11 VirtualBox test VM | Complete | Clean snapshot saved |
| Process collector | Initial test passed | 158 processes |
| Network collector | Initial test passed | 104 TCP entries |
| Scheduled-task collector | Initial test passed | 249 tasks |
| Recently modified files collector | Initial test passed | 37 files |
| Windows Prefetch collector | Initial test passed | 424 Prefetch files |
| Registry Run-key collector | Initial test passed | 4 entries |
| Master collection script | Initial test passed | All 6 modules executed |
| Basic security analysis | Initial test passed | Summary report generated |
| Final testing | In progress | Additional validation pending |
| Written report | Pending | Required for submission |
| Video presentation | Pending | Required for submission |

All six collection modules successfully executed during initial integration testing.

The latest collection produced **976 records** across six CSV files.

These results demonstrate successful initial execution and report generation. Detailed forensic accuracy and error handling have not been fully validated.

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
        ├── Documentation/
        │   ├── PROJECT_STATUS.md
        │   ├── SETUP_AND_USAGE.md
        │   └── TEST_PLAN.md
        ├── Tests/
        └── Output/

The `Scripts` directory contains the PowerShell collection and analysis scripts.

The `Documentation` directory contains supporting project documentation.

The `Output` directory stores locally generated forensic evidence and should remain excluded from Git version control.

## Requirements

- Windows 10 or Windows 11
- Windows PowerShell 5.1 or later
- Administrator privileges recommended
- Authorization to examine the target system
- Sufficient storage for generated CSV files

No external PowerShell modules or Python packages are required.

Development and testing have been performed in a Windows 11 virtual machine running in Oracle VirtualBox.

## Running the Tool

### Step 1: Open PowerShell

1. Start the Windows VM or authorized target system.
2. Open Windows PowerShell as Administrator.
3. Navigate to the repository's `LiveTriage/Scripts` directory.

### Step 2: Execute All Collection Modules

Run the master script:

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Start-LiveTriage.ps1

The master script executes the six collectors sequentially:

1. Running processes
2. TCP network connections
3. Scheduled tasks
4. Recently modified files
5. Windows Prefetch
6. Registry Run keys

Each collector exports its results to a CSV file in `LiveTriage/Output/`.

### Step 3: Generate the Security Summary

After artifact collection completes, run:

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Analyze-Triage.ps1

The analysis script reads the six CSV files and generates a summary containing:

- Collection record counts
- Missing input-file notifications
- Basic Registry Run-key security findings

The security analysis currently checks Registry startup entries for references to common temporary directories.

This is a rule-based detection method, not artificial intelligence.

A flagged entry does not automatically indicate malware. Likewise, a report with no findings does not confirm that a system is secure.

## Running Individual Collectors

Each module can also be executed independently.

### Module 1 - Running Processes

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-Processes.ps1

### Module 2 - TCP Network Connections

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-Network.ps1

### Module 3 - Scheduled Tasks

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-ScheduledTasks.ps1

### Module 4 - Recently Modified Files

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-RecentFiles.ps1

### Module 5 - Windows Prefetch

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Get-Prefetch.ps1

### Module 6 - Registry Run Keys

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-RegistryRunKeys.ps1

## Output Files

The following files are generated in `LiveTriage/Output/`:

| File | Description |
|---|---|
| `processes.csv` | Running process information |
| `network_connections.csv` | TCP connection information |
| `scheduled_tasks.csv` | Windows scheduled tasks |
| `recent_files.csv` | Recently modified files |
| `prefetch.csv` | Windows Prefetch file metadata |
| `registry_run_keys.csv` | Registry startup entries |
| `triage_summary.txt` | Collection summary and basic security findings |

The output files are generated locally and should not be committed to GitHub.

Re-running the collectors may overwrite existing CSV files. Preserve any evidence required for testing before running another collection.

## Collection Details and Limitations

### Running Processes

Collects information about currently running processes, including process identifiers and available executable information.

Some protected Windows processes may not expose all fields.

### Network Connections

Collects TCP network connection information.

Connection counts and states may change frequently as applications communicate over the network.

### Scheduled Tasks

Collects information about registered Windows scheduled tasks.

Access to some task properties may depend on permissions.

### Recently Modified Files

Searches the current user's Desktop, Documents, Downloads, and temporary directory for files modified within the previous seven days.

This is a bounded collection rather than a full-disk forensic scan.

### Windows Prefetch

Collects `.pf` file metadata from:

    C:\Windows\Prefetch

Recorded fields include:

- Filename
- File size
- Creation timestamp
- Last modification timestamp
- Full file path

The script does not parse internal Prefetch execution counts or execution timestamps.

### Registry Run Keys

Collects startup entries from:

- `HKCU\Software\Microsoft\Windows\CurrentVersion\Run`
- `HKLM\Software\Microsoft\Windows\CurrentVersion\Run`
- `HKCU\Software\Microsoft\Windows\CurrentVersion\RunOnce`
- `HKLM\Software\Microsoft\Windows\CurrentVersion\RunOnce`

Collected fields include registry path, value name, and value data.

This collection does not cover every Windows persistence mechanism.

## Testing

Initial testing was performed in an authorized Windows 11 VirtualBox VM.

### Latest Test Results

| Module | Records |
|---|---:|
| Running Processes | 158 |
| TCP Network Connections | 104 |
| Scheduled Tasks | 249 |
| Recently Modified Files | 37 |
| Windows Prefetch | 424 |
| Registry Run Keys | 4 |
| **Total** | **976** |

The master script successfully generated all six CSV files.

The analysis script also generated `triage_summary.txt` and reported no Registry Run-key entries referencing the common temporary directories checked by its detection rule.

This does not establish that the system is free of malicious activity.

Additional tests should verify CSV values, error handling, and behavior when artifacts are unavailable.

## Security Considerations

- Use the tool only on authorized systems.
- Do not upload collected forensic evidence to public repositories.
- Keep credentials, API keys, and sensitive information out of Git.
- Avoid modifying files or registry entries during collection.
- Review potential security findings manually.
- Use Administrator privileges only when necessary.
- Preserve evidence separately before re-running collectors if previous output is needed.

## Project Deliverables

The IT 360 final project requires:

1. A functional digital forensics programming project in a public GitHub repository.
2. A written report documenting the purpose, technical implementation, results, and lessons learned.
3. A 10-15 minute video presentation demonstrating the tool.
4. A video link in the root repository README.
5. Instructor collaborator access before submission.

The final submission deadline is **December 4, 2026**.

## Remaining Tasks

1. Perform final functional and error-handling tests.
2. Review scripts for code quality and accuracy.
3. Update supporting documentation to reflect the completed MVP.
4. Write the final project report.
5. Record the video demonstration.
6. Add the report and video link to the repository.
7. Verify the repository is ready for submission.

## Current Status

As of November 10, 2026, all six forensic collection modules, the master script, and the basic security analysis script have passed initial functional testing.

**The core MVP is functional.** Remaining work focuses on validation, documentation, and final submission requirements.
