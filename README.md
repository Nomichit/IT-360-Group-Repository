# IT 360 Group Repository

This repository contains our IT 360 group project: a Windows Live Triage Tool built with PowerShell.

## Project Overview

The tool collects security-related artifacts from an authorized Windows system and exports them to CSV files. A planned AI analysis component will review the results and produce a summary of potentially suspicious activity and recommended investigation steps.

For the full project description, setup instructions, and progress updates, see the [Live Triage project README](LiveTriage/README.md).

## Current Progress

| Component | Status |
| --- | --- |
| Windows 11 virtual machine | Set up |
| Running process collector | Initial test passed |
| Network connection collector | Initial test passed |
| Scheduled task collector | Initial test passed |
| Recently modified files collector | Not started |
| Windows Prefetch collector | Not started |
| Registry Run key collector | Not started |
| AI-assisted analysis | Not started |
| Integration and security testing | Pending |

Initial tests collected 163 running processes, 118 TCP entries, and 250 scheduled tasks. These results still need detailed validation.

## Repository Organization

- [LiveTriage](LiveTriage/) - Main project directory
- [Scripts](LiveTriage/Scripts/) - PowerShell artifact collectors
- [Documentation](LiveTriage/Documentation/) - Setup instructions, project status, and testing plan
- [Tests](LiveTriage/Tests/) - Testing resources

Generated CSV evidence is saved locally in `LiveTriage/Output/` and is excluded from GitHub.

## Project Information

- **Course:** IT 360
- **Platform:** Windows 10/11
- **Language:** PowerShell
- **Final deadline:** December 4, 2026
- **Status:** In development

## Security Note

Only run the scripts on systems you are authorized to examine. Do not commit collected forensic data, credentials, or API keys to this repository. AI-generated findings require analyst review.
