**Last progress update:** October 29, 2026  
**Due:** December 4, 2026  
**Overall state:** In progress

## Completed

- Installed Oracle VirtualBox and created an authorized Windows 11 test VM.
- Installed Guest Additions and saved a clean-state snapshot.
- Set up the project folder and cloned the team's existing GitHub repository.
- Created `LiveTriage/Scripts`, `LiveTriage/Documentation`, and `LiveTriage/Tests`.
- Created an initial `.gitignore` to exclude collected output and credentials.
- Implemented `Collect-Processes.ps1` using `Get-CimInstance Win32_Process`.
- Ran the process collector successfully; the PowerShell console reported **163 processes** and a CSV export at `LiveTriage/Output/processes.csv`.

## Still to verify

- Open the generated process CSV and confirm header names, row count, and sample field values.
- Confirm `.gitignore` prevents the output CSV from appearing in GitHub Desktop's changed files.
- Confirm source files and documentation are committed and pushed to the team's remote repository.

## Next development tasks

1. Validate the process CSV and document results.
2. Implement a TCP network connection collector (including owning process IDs where available).
3. Implement scheduled-task, recently modified-file, Prefetch, and Registry Run-key collectors.
4. Standardize CSV formats, run directories, and error handling/logging.
5. Design an AI analysis workflow with privacy controls and human verification.
6. Perform end-to-end tests, resolve issues, and prepare the final demonstration.

## Project boundaries

The tool is for **authorized, live Windows triage**. It will not remove malware, delete files, perform penetration testing, image full disks, or collect memory dumps. AI conclusions will be treated as suggestions for human review.

## Known risks

- Certain artifacts require elevated permissions or may be unavailable on some Windows versions.
- Large artifact collections may require scope and time filters.
- AI results can be incorrect or overconfident.
- Evidence and possible personal information must be kept out of Git and minimized before sending to third-party AI services.
