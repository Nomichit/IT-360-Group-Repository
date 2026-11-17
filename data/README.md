# Sample Evidence (Synthetic)

The CSV files in this folder are **synthetic test data**. They were written by hand for
demonstration and testing. They were not collected from a real computer, and every
host name, user name, file name and IP address in them is fictional. IP addresses use
the ranges reserved for documentation (198.51.100.0/24 and 203.0.113.0/24).

The files use the same column layout that the collection scripts produce, so the
analysis scripts can be run against them.

## Scenario

A fictional Windows 11 workstation (`DEMO-PC`, user `demo-user`) on which a user
opened a fake invoice (`invoice_scan.pdf.exe`) on the evening of November 9, 2026.
The data was "collected" the next morning. Planted indicators:

| Artifact | Indicator |
|---|---|
| Running processes | `invoice_scan.pdf.exe` in Downloads; `updater.exe` and a fake `svchost.exe` running from Temp |
| Network connections | `updater` connected to 203.0.113.45 on port 4444; fake `svchost` listening on 8443 |
| Scheduled tasks | `SystemHealthCheck` runs hidden PowerShell with an encoded command as SYSTEM; `AdobeUpdaterSvc` runs from Temp |
| Recent files | Executables, a script and `creds_export.zip` written to Temp |
| Prefetch | Dropper followed by discovery commands (`whoami`, `net`, `ipconfig`, `tasklist`) |
| Registry Run keys | `WindowsUpdateHelper` and `DriverSync` point into Temp |

The encoded PowerShell command is a harmless placeholder that only prints a line of text.

## Usage

From `LiveTriage/Scripts`:

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Analyze-TriageAI.ps1 -OutputDir ..\..\data
