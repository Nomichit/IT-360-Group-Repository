# IT 360 Group Repository

This repository contains our IT 360 group project: a Windows Live Triage Tool developed with PowerShell.

## Project Overview

The tool collects security artifacts from an authorized Windows system and exports the results to structured CSV files. A planned AI component will assist with reviewing the collected artifacts and identifying activity that may warrant further investigation.

See the [Live Triage project README](LiveTriage/README.md) for setup instructions, module details, and progress.

## Current Progress

As of November 3, 2026, **four of six artifact collection modules have passed initial execution tests** in a Windows 11 VirtualBox VM.

| Module | Initial test | Results |
| --- | --- | --- |
| Running processes | Passed | 163 processes |
| TCP network connections | Passed | 118 entries |
| Scheduled tasks | Passed | 250 tasks |
| Recently modified files | Passed | 37 files; 0 scan errors |
| Windows Prefetch | Not started | — |
| Registry Run keys | Not started | — |

The AI component, integration testing, and final documentation are still pending. These initial tests confirm that the scripts ran and exported data; they do not yet establish complete data accuracy.

## Repository Organization

- [LiveTriage](LiveTriage/) — Project files and detailed README
- [Scripts](LiveTriage/Scripts/) — PowerShell artifact collectors
- [Documentation](LiveTriage/Documentation/) — Status, setup instructions, and test plan
- [Tests](LiveTriage/Tests/) — Testing resources

Generated CSV evidence is stored locally in `LiveTriage/Output/`, which must remain excluded from Git commits.

## Project Information

- **Course:** IT 360
- **Platform:** Windows 10/11
- **Language:** PowerShell
- **Final deadline:** December 4, 2026
- **Status:** In development

## Security Note

Only run these tools on systems you are authorized to examine. Do not commit forensic artifacts, credentials, or API keys. Any AI-generated findings will require analyst review.
