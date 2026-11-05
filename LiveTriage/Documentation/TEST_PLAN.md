
# Test Plan

**Last updated:** November 5, 2026  
**Test environment:** Windows 11 VirtualBox VM  
**Project deadline:** December 4, 2026

This checklist records tests performed or planned in the authorized Windows 11 lab VM.

Mark items complete only after observing and verifying the results.

## Module 1 - Process Collector

- [x] Script runs without an error message in PowerShell (October 29, 2026).
- [x] Script reports the process count (163 in the initial run).
- [x] Script reports a CSV output path.
- [ ] Verify the CSV opens correctly.
- [ ] Verify header names and compare CSV row count to reported process count.
- [ ] Check sample process names, process IDs, parent IDs, and timestamps.
- [ ] Document how unavailable executable paths are handled.
- [ ] Test behavior when output cannot be written.

## Module 2 - Network Connection Collector

- [x] Script executes successfully in PowerShell.
- [x] Initial collection reports 118 TCP entries.
- [x] CSV export completed.
- [ ] Verify CSV headers and row count.
- [ ] Validate local and remote addresses.
- [ ] Validate local and remote ports.
- [ ] Verify TCP connection states.
- [ ] Verify owning process IDs where available.
- [ ] Test behavior when collection permissions are restricted.

## Module 3 - Scheduled Task Collector

- [x] Script executes successfully in PowerShell.
- [x] Initial collection reports 250 scheduled tasks.
- [x] CSV export completed.
- [ ] Verify CSV headers and row count.
- [ ] Validate task names and paths.
- [ ] Verify task states.
- [ ] Inspect task actions where accessible.
- [ ] Test behavior when permissions restrict task information.

## Module 4 - Recently Modified Files Collector

- [x] Script executes successfully in PowerShell.
- [x] Initial collection reports 37 recently modified files.
- [x] CSV export completed.
- [x] Initial scan reports zero errors.
- [x] Collection is limited to selected user directories and a seven-day modification window.
- [ ] Verify CSV headers and row count.
- [ ] Validate sample file paths and modification timestamps.
- [ ] Confirm files outside the configured time window are excluded.
- [ ] Test behavior when a directory is inaccessible.
- [ ] Confirm collection remains within the configured scope.

## Module 5 - Windows Prefetch Collector

- [x] Confirm `C:\Windows\Prefetch` is accessible.
- [x] Verify `.pf` files are present (401 files initially).
- [x] Inspect sample Prefetch file metadata.
- [x] Create and execute `Get-Prefetch.ps1`.
- [x] Successfully export Prefetch metadata to CSV.
- [x] Verify 403 records using `Import-Csv` and `Measure-Object`.
- [x] Confirm output saves to `LiveTriage/Output/prefetch.csv`.
- [x] Re-run the script successfully after updating the output directory.
- [ ] Verify CSV header names and sample values.
- [ ] Test behavior when Prefetch is disabled or the directory is missing.
- [ ] Test behavior without Administrator privileges.
- [ ] Verify appropriate error handling when the CSV cannot be written.

**Collection scope:** The current Prefetch module exports file metadata. It does not parse execution counts or internal execution timestamps.

## Module 6 - Registry Run-Key Collector

- [ ] Implement Registry Run-key collection.
- [ ] Collect relevant machine-level registry entries.
- [ ] Collect relevant current-user registry entries.
- [ ] Record registry source paths and value names.
- [ ] Export results to CSV.
- [ ] Verify CSV headers and sample values.
- [ ] Test behavior when registry keys are missing.
- [ ] Test behavior when permissions restrict access.

## Integration Testing

- [ ] Execute all six collectors from a unified workflow.
- [ ] Confirm each module produces the expected output filename.
- [ ] Verify CSV schemas are consistent and documented.
- [ ] Record collection timestamps.
- [ ] Confirm collection errors are logged appropriately.
- [ ] Verify one failed module does not silently prevent reporting results from other modules.
- [ ] Test repeated executions and output overwriting.
- [ ] Confirm collected evidence remains in the designated output directory.

## AI Analysis Testing

- [ ] Define the structured data provided to the AI component.
- [ ] Review data for sensitive information before submission.
- [ ] Implement AI-assisted summary generation.
- [ ] Verify AI findings reference collected evidence.
- [ ] Confirm suspicious findings are presented as potential indicators rather than confirmed threats.
- [ ] Manually validate a sample of AI-generated findings.
- [ ] Test AI behavior with empty or incomplete datasets.

## Security Testing

- [ ] Verify collectors only run against authorized systems.
- [ ] Confirm no collector automatically deletes or modifies evidence.
- [ ] Test behavior without Administrator privileges.
- [ ] Test inaccessible files and directories.
- [ ] Confirm collected output is excluded from Git.
- [ ] Verify no credentials, API keys, or sensitive logs are staged for GitHub.
- [ ] Review PowerShell scripts for unintended system modifications.

## Final Demonstration

- [ ] Start from a known-good Windows 11 VM state.
- [ ] Execute the complete triage workflow.
- [ ] Demonstrate successful artifact collection.
- [ ] Show structured CSV outputs.
- [ ] Demonstrate AI-assisted analysis.
- [ ] Explain identified limitations and potential false positives.
- [ ] Document final test results.
- [ ] Prepare final presentation before December 4, 2026.

## Test Notes

| Date | Windows Build | PowerShell Version | Module | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|---|
| 2026-10-29 | To record | To record | Processes | Collection and CSV export | 163 processes reported | Initial pass |
| 2026-11-03 | To record | To record | Network | Collection and CSV export | 118 TCP entries reported | Initial pass |
| 2026-11-03 | To record | To record | Scheduled Tasks | Collection and CSV export | 250 tasks reported | Initial pass |
| 2026-11-03 | To record | To record | Recent Files | Collection and CSV export | 37 files, 0 scan errors | Initial pass |
| 2026-11-05 | To record | To record | Prefetch | Collection and CSV export | 403 records verified; correct output location | Initial pass |

*Dates for Modules 2–4 reflect the documented progress update and should be confirmed against the actual testing history.*

## Current Testing Status

**Five of six collection modules have passed initial execution tests.**

Total records reported across initial collections: **971**.

Detailed CSV validation, error-handling tests, integration testing, and AI analysis testing remain incomplete.

The next priority is implementing Module 6, followed by validating and integrating all collection modules.
