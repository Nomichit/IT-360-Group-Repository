
# IT 360 - Project Status

**Last progress update:** November 5, 2026  
**Due:** December 4, 2026  
**Overall state:** In progress - 5 of 6 collection modules implemented

## Completed

### Environment and Repository Setup

- Installed Oracle VirtualBox and created an authorized Windows 11 test VM.
- Installed Guest Additions and saved a clean-state snapshot.
- Set up the project folder and cloned the team's existing GitHub repository.
- Created `LiveTriage/Scripts`, `LiveTriage/Documentation`, `LiveTriage/Tests`, and `LiveTriage/Output`.
- Created an initial `.gitignore` to exclude collected output and credentials.

### Artifact Collection Modules

**Module 1 - Running Processes**
- Implemented `Collect-Processes.ps1` using `Get-CimInstance Win32_Process`.
- Successfully collected 163 processes.
- Exported results to `LiveTriage/Output/processes.csv`.

**Module 2 - TCP Network Connections**
- Implemented `Collect-Network.ps1`.
- Successfully collected 118 TCP connection records.
- Exported results to `LiveTriage/Output/network_connections.csv`.

**Module 3 - Scheduled Tasks**
- Implemented `Collect-ScheduledTasks.ps1`.
- Successfully collected 250 scheduled tasks.
- Exported results to `LiveTriage/Output/scheduled_tasks.csv`.

**Module 4 - Recently Modified Files**
- Implemented `Collect-RecentFiles.ps1`.
- Successfully collected 37 recently modified files.
- Reported zero scan errors during initial testing.
- Exported results to `LiveTriage/Output/recent_files.csv`.

**Module 5 - Windows Prefetch**
- Implemented `Get-Prefetch.ps1`.
- Verified access to `C:\Windows\Prefetch` using Administrator PowerShell.
- Successfully collected 403 Prefetch file records.
- Exported filenames, file sizes, creation timestamps, modification timestamps, and full file paths.
- Confirmed the script automatically saves results to `LiveTriage/Output/prefetch.csv`.
- The current collector gathers file metadata rather than parsing internal Prefetch execution history.

### Collection Summary

| Module | Records Collected | Status |
|---|---:|---|
| Running Processes | 163 | Initial test passed |
| TCP Network Connections | 118 | Initial test passed |
| Scheduled Tasks | 250 | Initial test passed |
| Recently Modified Files | 37 | Initial test passed |
| Windows Prefetch | 403 | Initial test passed |
| **Total** | **971** | **5 of 6 modules implemented** |

These numbers represent initial test results. They are not expected to remain constant between executions.

## Still to Verify

- Validate CSV headers, row counts, and sample field values for all five completed modules.
- Confirm `.gitignore` prevents generated CSV files from appearing in GitHub Desktop's changed files.
- Confirm all updated scripts and documentation are committed and pushed to the team's remote repository.
- Test collector behavior when Administrator permissions are unavailable.
- Verify error handling when artifact locations are inaccessible or missing.
- Test compatibility with other supported Windows environments.

## Next Development Tasks

1. Implement Module 6: Registry Run-key collection.
2. Standardize CSV formats, output directories, and error handling.
3. Integrate all six collectors into a unified PowerShell triage workflow.
4. Design and implement AI-assisted analysis with privacy controls and human verification.
5. Perform end-to-end functionality and security testing.
6. Update final documentation and prepare the project demonstration.

## Project Boundaries

The tool is for **authorized, live Windows triage**.

It will not:
- Remove malware or delete system files.
- Perform penetration testing.
- Image full disks.
- Collect memory dumps.
- Automatically determine whether a system is compromised.

AI conclusions will be treated as investigative suggestions requiring human review.

## Known Risks

- Certain artifacts require elevated permissions or may be unavailable on some Windows versions.
- Large artifact collections may require scope and time filters.
- Prefetch availability and recorded information vary depending on Windows configuration.
- AI results can be incorrect or overconfident.
- Evidence and possible personal information must be kept out of Git and minimized before sending to third-party AI services.
- The original project schedule is behind its planned milestones, requiring prioritization before the December 4 deadline.

## Current Status

As of November 5, 2026, five of the six planned artifact collection modules have been implemented and passed initial execution tests.

The next development priority is **Module 6: Registry Run-key collection**, followed by integration, AI-assisted analysis, and comprehensive testing.
